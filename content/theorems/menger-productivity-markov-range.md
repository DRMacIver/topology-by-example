---
name: Metrizable images of a Markov free group on a Menger space
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.markov_range
concerns:
  properties: [menger, omega-menger, metrizable, separable]
  operators: [free-topological-group, product]
---
## Statement

Let $G$ be a group equipped with a topology. A map $i\colon X\to G$
has the *Markov extension property for Hausdorff groups* if every
continuous map $u\colon X\to H$ to a Hausdorff topological group
extends uniquely along $i$ to a continuous homomorphism $p\colon G\to H$,
so $p\circ i=u$.

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. If $X$ is Menger
and $i\colon X\to G$ is continuous with this extension property,
then every continuous homomorphism $\varphi\colon G\to H$ to a
metrizable topological group has Menger image with the subspace
topology.

## Proof

Replace $H$ by the subgroup $\varphi(G)$, so $\varphi$ is onto.
Put $S=\varphi(i(X))$ and let $f\colon X\to S$ be the resulting map.
The [continuous image](selection-countable-continuous-images.md) $S$
is Menger. Being metrizable, it is
[$\omega$-Menger under the product hypothesis](menger-productivity-omega.md).
Thus its [free topological group is Menger](free-topological-group-menger.md).

Write $\iota\colon S\to F(S)$ for the generator map. Being metrizable,
$S$ is [Hausdorff](metrizable-implies-t2.md) and
[regular](metrizable-implies-regular.md), hence
[completely regular](regular-locally-pseudometrizable-implies-completely-regular.md)
since its metric is also a pseudometric. Thus $S$ is
[Tychonoff](../properties/tychonoff-space.md), so its
[Markov free group](markov-free-topological-group.md) $F(S)$ is
Hausdorff. Extend $\iota\circ f$ along $i$ to a continuous
homomorphism $p\colon G\to F(S)$. The inclusion $S\to H$ extends
along $\iota$ to a continuous homomorphism $q\colon F(S)\to H$.

Now $q\circ p$ and $\varphi$ agree on $i(X)$. They must coincide by
uniqueness for the Hausdorff target $H$. As $\varphi$ is onto, $q$
is onto as well. Hence $H$ is a
[continuous image of a Menger space](selection-countable-continuous-images.md)
and is Menger. $\blacksquare$
