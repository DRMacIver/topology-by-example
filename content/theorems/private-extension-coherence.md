---
name: Coherence of a private extension
kind: transfer
operator: private-extension
clauses:
  - [~arg1.t2, result.coherent]
  - [~arg1.t1, ~result.coherent, arg1.unique-sequential-limits]
status: lean
lean: TopologyByExample.PrivateExtension.coherent
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.coherent,
  fun h k ↦ by let := h; exact Classical.byContradiction fun hn ↦
  TopologyByExample.PrivateExtension.not_coherent hn k⟩
---
## Statement

The [private extension](../operators/private-extension.md) of a Hausdorff
space is coherent. If $X$ is $T_1$ and its private extension is coherent,
then limits of sequences in $X$ are unique.

## Proof

Suppose $X$ is Hausdorff. An ultrafilter containing the intersection of
two compact sets has a limit in each. If either limit is a leaf, its
singleton belongs to the ultrafilter and the leaf lies in both sets.
Otherwise the two limits lie in $X$ and agree by projecting the
ultrafilter to $X$. Thus the intersection is compact.

Now suppose $X$ is $T_1$ and a sequence $u_n$ converges to distinct
points $a,b$. The leaves $(u_n)_0$ converge to both as well. Adjoin $a$
to their range and take the saturation, and do the same with $b$. Both
sets are compact, since a convergent sequence together with its limit is
compact and saturation preserves compactness. Their intersection consists
only of isolated points, as each original singleton is closed. It contains
infinitely many leaves since a sequence with finite range in a $T_1$
space cannot have distinct limits. Thus coherence fails. $\blacksquare$
