---
name: A T₁ space with coherent Alexandroff duplicate has unique sequential limits
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~result.coherent, arg1.unique-sequential-limits]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_of_coherent
lean_proof: "fun _ ↦ TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_of_coherent"
---
## Statement

If $X$ is [T₁](../properties/t1.md) and its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) is
[coherent](../properties/coherent.md), then $X$ has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Suppose a sequence $(x_n)$ in $X$ converges to distinct points $x,y$.
It eventually avoids $x$ since $X\setminus\{x\}$ is a neighbourhood of
$y$, and likewise eventually avoids $y$. Thus the sequence of outer
points $o(x_n)$ converges to both inner points $i(x)$ and $i(y)$ by
the description of neighbourhoods in the duplicate.

Let $S$ be the range of this outer sequence. The sets $S\cup\{i(x)\}$
and $S\cup\{i(y)\}$ are compact, and they are saturated because the
[duplicate is T₁](alexandroff-duplicate-t1.md). Their intersection $S$
is discrete and infinite. Indeed, a finite range would be closed and
could not have $i(x)$ in its closure. This contradicts coherence.
$\blacksquare$
