---
name: 'A finite family capturing every sequence at an $\alpha_4$ point'
kind: general
concerns:
  properties: [alpha-4]
status: lean
lean: TopologyByExample.Alpha.Absorber.finite_tests
---
## Statement

Fix a point $x$ of an [$\alpha_4$](../properties/alpha-4.md) space
$X$ and subsets $K_0,K_1,\ldots$ of $X$. Suppose that for every
sequence converging to $x$ there is some $K_i$ containing infinitely
many terms, counted with repetitions. Then for some $m$ every sequence
converging to $x$ is eventually in $\bigcup_{i\le m}K_i$.

## Proof

Otherwise, for each $m$ take a sequence converging to $x$ with
infinitely many terms outside $\bigcup_{i\le m}K_i$. Pass to a
subsequence entirely outside this union. By
[diagonal selection](alpha-4-subsequence-diagonal.md), we may choose
one term from each of infinitely many of these sequences so that the
chosen terms, in order of increasing $m$, converge to $x$. For fixed
$i$, only those choices with $m<i$ can lie in $K_i$. This contradicts
the hypothesis. $\blacksquare$
