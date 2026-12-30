---
name: 'Sequential closures of compact-finite families in $\alpha_4$ spaces'
kind: general
concerns:
  properties: [alpha-4, t1]
status: lean
lean: TopologyByExample.Alpha.pointFinite_seqClosure
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space with
[property $\alpha_4$](../properties/alpha-4.md). Let $(A_i)_{i\in I}$
be a compact-finite family, meaning that for every compact set $K$
there are only finitely many $i$ with $K\cap A_i\ne\varnothing$.

Then the sequential closures of the $A_i$ form a point-finite
family. In other words, for each $x$ only finitely many $A_i$
admit a sequence converging to $x$.

## Proof

Suppose $x$ is in infinitely many sequential closures. Only
finitely many $A_i$ meet $\{x\}$. Choose distinct indices $i_n$
among the rest and sequences in $A_{i_n}$ converging to $x$.
Each range $S_n$ is infinite, since finite sets are closed and
$x\notin A_{i_n}$.

Property $\alpha_4$ gives a set $S$ converging to $x$ and meeting
infinitely many $S_n$. But $S\cup\{x\}$ is compact, since any
neighbourhood of $x$ leaves only finitely many points to cover.
This contradicts compact-finiteness. $\blacksquare$
