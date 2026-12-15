# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhao’s Catalan binomial sum for the 3-12 and 12-3 stack

## Original statement

    Let $\operatorname{SC}_{3\underline{12},\,\underline{12}3}$ be the right-greedy stack-sorting map whose stack avoids both vincular patterns $3\underline{12}$ and $\underline{12}3$. Let $\operatorname{Sort}_n(\operatorname{SC}_{3\underline{12},\,\underline{12}3})$ be its sorting class of length $n$, consisting of the permutations in $\mathfrak{S}_n$ whose output avoids the classical pattern $231$. Does the following identity hold for every positive integer $n$?
    
    $$
    \left|\operatorname{Sort}_n(\operatorname{SC}_{3\underline{12},\,\underline{12}3})\right|=\sum_{i=0}^{n-1}\binom{n-1}{i}C_i
    $$
    
    Here $C_i$ is the $i$-th Catalan number with $C_0=1$. Zhao identifies these counts with OEIS A007317.

## Source or original work

    William Zhao, Stack-sorting with stacks avoiding vincular patterns, arXiv:2410.17057v1 (2024). Section 5, Table 4, A007317 row, second pair, and the conjecture sentence below the table (printed and PDF page 21).

## Definitions and assumptions

    Read the input from left to right and the stack from top to bottom. Push the next entry if the resulting stack avoids both patterns. If the push would introduce either pattern, pop the top entry to the output and retry with the same input entry. When the input is exhausted, pop the remaining stack to the output. The underline in $3\underline{12}$ requires adjacency of positions two and three. The underline in $\underline{12}3$ requires adjacency of positions one and two. Classical $231$ has no adjacency requirement.
