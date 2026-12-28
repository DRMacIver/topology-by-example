---
name: Countable pracompactness reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.countably-pracompact, arg1.has-isolated-point, arg1.countably-pracompact]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_countablyPracompact
lean_proof: fun ht h ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.KatetovExtension.reflect_countablyPracompact _ _ ht hi h
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space without
[isolated points](../properties/has-isolated-point.md).
If its [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$ is [countably pracompact](../properties/countably-pracompact.md),
then so is $X$.

## Proof

Suppose a sequence in $X$ has no cluster point in $X$. Its range $S$
is locally finite, since each point has a neighbourhood containing only
finitely many terms. Thus $S$ is closed in $X$ because finite sets are
closed. It has empty interior. Otherwise some interior point has an open
neighbourhood contained in $S$ and containing only finitely many terms, hence
a finite one. In a $T_1$ space each point of a finite open set is isolated. Hence $X\setminus S$ is dense
open and belongs to every added trace. This makes $S$ closed in
$\kappa(X)$ as well, so the sequence has no cluster point there either.

Let $D$ witness countable pracompactness in $\kappa(X)$. Since
[$X$ is open](katetov-extension-embedding.md), $D\cap X$ is dense in
$X$. Every sequence in $D\cap X$ has a cluster point in $\kappa(X)$
and therefore one in $X$ by the preceding argument. $\blacksquare$
