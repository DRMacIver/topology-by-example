---
name: 'Sequential closures of compact-finite families in $T_1$ spaces with property $\alpha_4$ are point-finite'
kind: general
concerns:
  properties: [alpha-4, t1]
status: lean
lean: TopologyByExample.Alpha.pointFinite_seqClosure
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space with
[property $\alpha_4$](../properties/alpha-4.md). Let $(A_i)_{i\in I}$
be a compact-finite family of subsets of $X$, meaning that for every
compact set $K$ there are only finitely many $i$ with
$K\cap A_i\ne\varnothing$.

The *sequential closure* of $A_i$ is the set of all limits of
sequences in $A_i$. The sequential closures of the sets $A_i$ form a
point-finite family. In other words, for each $x$ only finitely many
$A_i$ contain a sequence converging to $x$.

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
