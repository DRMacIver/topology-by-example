---
name: Sequentially discrete
aliases: []
cross_ids:
  pi-base: P000167
lean: TopologyByExample.SequentiallyDiscreteSpace X
lean_invariant: TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.sequentiallyDiscreteSpace_iff]
forms:
  adjective: sequentially discrete
  predicate: is sequentially discrete
  negation: is not sequentially discrete
  plural: are sequentially discrete
  plural_negation: are not sequentially discrete
---
## Definition

A space $X$ is **sequentially discrete** if every convergent sequence is
eventually equal to its limit: whenever a sequence $(x_n)$ converges to a point
$x$, there is an $N$ with $x_n = x$ for all $n \ge N$.

## Motivation

Sequentially discrete spaces are those in which sequences cannot detect non-trivial convergence, so from the viewpoint of sequences alone they look [discrete](discrete.md). Every [P-space](p-space.md) that is [T₁](t1.md) is sequentially discrete, as are cocountable spaces and the Stone–Čech compactification $\beta\mathbb{N}$, whereas a [sequential](sequential.md) space is sequentially discrete if and only if it is discrete. The property highlights the gap between sequential convergence and general net or filter convergence.
