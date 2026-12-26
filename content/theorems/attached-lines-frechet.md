---
name: Fréchet–Urysohn spaces with attached lines
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
  - [~arg1.discrete, result.frechet-urysohn]
status: lean
lean: TopologyByExample.AttachedLines.frechet_iff_discrete
lean_proof: >-
  ⟨fun ht hf ↦ by have := ht; exact TopologyByExample.AttachedLines.frechet_iff_discrete.mp hf,
   fun hd ↦ by have := hd; exact TopologyByExample.AttachedLines.frechet_iff_discrete.mpr hd⟩
---
## Statement

Attaching [a line at each point](../operators/attached-lines.md) of a
[discrete](../properties/discrete.md) space gives a
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space. The converse
holds for [$T_1$](../properties/t1.md) spaces.

## Proof

Over a discrete space the result is a disjoint sum of lines.
Conversely, let $x$ be nonisolated in $X$ and take
$$
A=\{(y,t):y\ne x,\ t\ne0\}.
$$
Its closure contains the origins over $X\setminus\{x\}$ and hence
$(x,0)$. If a sequence in $A$ converged to $(x,0)$, its base
coordinates would converge to $x$. Since $X$ is $T_1$, each base
coordinate other than $x$ occurs only finitely often. On each line
choose an open interval about its origin omitting all terms on that
line. The union of these intervals contains the zero section and is
open by the definition of the topology. It misses the entire sequence,
a contradiction. $\blacksquare$
