---
name: Compact-open homeomorphism groups after adjoining an indiscrete factor
kind: transfer
operator: product
clauses:
  - [~arg1.t0, ~arg1.compact-open-homeo-group, ~arg2.indiscrete, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.compactOpenHomeoGroup_prod_of_indiscreteTopology
lean_proof: "fun _ _ _ ↦ TopologyByExample.compactOpenHomeoGroup_prod_of_indiscreteTopology"
---
## Statement

Suppose $X$ is $T_0$ and $Y$ is [indiscrete](../properties/indiscrete.md).
If $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
so does $X\times Y$.

The same holds with the two factors exchanged.

## Proof

If $Y$ is empty, the group is trivial. Otherwise fix $y_0\in Y$.
The fibres of the projection $p:X\times Y\to X$ are precisely the
classes of topologically indistinguishable points. Every homeomorphism
$f$ of the product therefore induces a homeomorphism $\bar f$ of $X$,
given by $\bar f(x)=p(f(x,y_0))$, with inverse induced by $f^{-1}$.

The compact-open topology upstairs is induced by $f\mapsto\bar f$.
Indeed every open set in the product has the form $p^{-1}(U)$ with
$U$ open in $X$. For compact $K$ in the product the condition
$f(K)\subseteq p^{-1}(U)$ says exactly that $\bar f(p(K))\subseteq U$.
The image $p(K)$ is compact, and every compact subset of $X$ arises
this way by using the section $x\mapsto(x,y_0)$. Since the map on
homeomorphism groups is a homomorphism, continuity of multiplication
and inversion follows.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
