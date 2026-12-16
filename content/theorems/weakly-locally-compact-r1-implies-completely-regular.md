---
name: 'Complete regularity from compact neighbourhoods'
kind: implication
hypotheses: [weakly-locally-compact, r1]
conclusion: completely-regular
status: lean
lean: TopologyByExample.completelyRegular_of_weak_r1
cross_ids:
  pi-base: [T000027]
---
## Statement

Every weakly locally compact $R_1$ space is completely regular.

## Proof

Let $U$ be an open neighbourhood of $x$. Choose a compact
neighbourhood $K$ of $x$, and enlarge it to the union of all classes
of topologically indistinguishable points that meet it. This preserves
compactness, since the same open sets cover it. The enlarged $K$ is
closed. Indeed, any point outside it can be separated from each point
of $K$ by disjoint open neighbourhoods, hence from all of $K$ by a
finite subcover argument.

Similarly, $x$ can be separated from the compact set $K\setminus U$ by
disjoint open neighbourhoods, since every point of that set is
distinguishable from $x$. Intersecting the neighbourhood of $x$ with
the interior of $K$ gives an open neighbourhood whose closure lies
in $U$.

Now apply [complete regularity of regular weakly locally compact spaces](regular-weakly-locally-compact-implies-completely-regular.md).
$\blacksquare$
