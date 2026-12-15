import Mathlib

/-- The existing stack is listed from top to bottom. A push creates a
`3-12` occurrence exactly when an adjacent ascent lies below the new top
and both entries of that ascent are smaller than the new top. -/
def zhaoA007317Pair2BlocksThreeTwelve (next : ℕ) (stack : List ℕ) : Bool :=
  (stack.zip stack.tail).any fun (first, second) =>
    decide (first < second ∧ second < next)

/-- A new `12-3` occurrence starts at the new top and the old top. -/
def zhaoA007317Pair2BlocksTwelveThree (next : ℕ) : List ℕ → Bool
  | [] => false
  | top :: below => decide (next < top) && below.any (fun later => decide (top < later))

/-- Push the pending entry when both restrictions allow it. Each recursive
step pops the top to the output and retries the same pending entry. The
result gives the updated stack and the entries emitted during the push. -/
def zhaoA007317Pair2PushGreedily (next : ℕ) : List ℕ → List ℕ × List ℕ
  | [] => ([next], [])
  | top :: below =>
      if zhaoA007317Pair2BlocksThreeTwelve next (top :: below) || zhaoA007317Pair2BlocksTwelveThree next (top :: below) then
        let (updated, popped) := zhaoA007317Pair2PushGreedily next below
        (updated, top :: popped)
      else
        (next :: top :: below, [])

/-- Process the input from left to right and drain the stack once the input is exhausted. -/
def zhaoA007317Pair2StackSort : List ℕ → List ℕ → List ℕ
  | [], stack => stack
  | next :: rest, stack =>
      let (updated, popped) := zhaoA007317Pair2PushGreedily next stack
      popped ++ zhaoA007317Pair2StackSort rest updated

/-- Look for the second and third entries of a classical `231` occurrence
whose first entry is `first`. -/
def zhaoA007317Pair2Completes231 (first : ℕ) : List ℕ → Bool
  | [] => false
  | second :: rest =>
      (decide (first < second) && rest.any (fun third => decide (third < first))) ||
        zhaoA007317Pair2Completes231 first rest

def zhaoA007317Pair2Contains231 : List ℕ → Bool
  | [] => false
  | first :: rest => zhaoA007317Pair2Completes231 first rest || zhaoA007317Pair2Contains231 rest

/-- List the permutation's zero-based images in input order. -/
def zhaoA007317Pair2IsSortable {n : ℕ} (p : Equiv.Perm (Fin n)) : Bool :=
  let input := (List.finRange n).map fun i => (p i).val
  !(zhaoA007317Pair2Contains231 (zhaoA007317Pair2StackSort input []))

/-- Zhao, arXiv:2410.17057v1, Section 5, Table 4, A007317 row, second pair. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    (Finset.univ.filter (fun p : Equiv.Perm (Fin n) => zhaoA007317Pair2IsSortable p = true)).card =
      ∑ i ∈ Finset.range n, Nat.choose (n - 1) i * catalan i
