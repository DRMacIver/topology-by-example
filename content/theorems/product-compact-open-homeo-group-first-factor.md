---
name: The compact-open group property passes to the first factor of a Hausdorff product with nonempty second factor
kind: transfer
operator: product
clauses:
  - [~arg1.t2, ~arg2.t2, ~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_left
lean_proof: "fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_left (Y := Y)"
---
## Statement

If $X$ and $Y$ are Hausdorff, $Y$ is nonempty and $X \times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $X$.

## Proof

Give both homeomorphism groups the compact-open topology. Extend each homeomorphism $f$ of
$X$ to the homeomorphism $E(f)$ of $X \times Y$ given by $E(f)(x,y)=(f(x),y)$.
This group homomorphism is a topological embedding.

*Continuity.* Suppose $E(f)$ maps a compact set $K$ into an open set $U$.
For each $p \in K$ choose an open rectangle $V_p \times W_p$ containing $E(f)(p)$
and contained in $U$. Since $K$ is compact Hausdorff, $p$ has a closed neighbourhood
in $K$ mapped into this rectangle by $E(f)$. Finitely many of these neighbourhoods
$K_1,\dots,K_n$ cover $K$. Write $V_i \times W_i$ for their respective rectangles.

The projections $\pi_X(K_i)$ are compact, so the conditions
$g(\pi_X(K_i)) \subseteq V_i$ for all $i$ define a compact-open neighbourhood of $f$.
For such a $g$, each $E(g)(K_i)$ lies in $V_i \times W_i$, since the second coordinate
is unchanged. Thus $E(g)(K) \subseteq U$.

*The inverse on the image.* Fix $y_0 \in Y$. We recover $f(x)$ as the first
coordinate of $E(f)(x,y_0)$, so $E$ is injective. For compact $L \subseteq X$ and open
$V \subseteq X$, the condition $f(L) \subseteq V$ is equivalent to
$E(f)(L \times \{y_0\}) \subseteq V \times Y$. The latter condition defines an open set
in the compact-open topology, proving continuity of the inverse on the image.

Composition and inversion on $\mathrm{Homeo}(X)$ are therefore continuous, as they
correspond under $E$ to the restrictions of continuous operations to a subgroup.
$\blacksquare$
