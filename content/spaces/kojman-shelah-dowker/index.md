---
name: The Kojman–Shelah Dowker space
aliases: []
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KojmanShelah.Space
  module: TopologyByExample.Spaces.KojmanShelah
forms:
  subject: the Kojman–Shelah Dowker space
references:
- {source: kojman-shelah-dowker, locator: "§§2–3", note: "We keep the scale on its infinite set of coordinates and fix the remaining ones."}
---
## Definition

Write $R$ for [Rudin’s Dowker space](../rudin-dowker-space/index.md) and
$\lambda=\omega_{\omega+1}$. Choose a
[normalized scale](../../theorems/kojman-shelah-scale.md)
$(f_\alpha)_{\alpha<\lambda}$ on an infinite set $S$ of integers greater than one.
Each $f_\alpha$ belongs to $\prod_{k\in S}\omega_k$. The functions are strictly
increasing modulo finite sets, and cofinally many have all coordinates of
cofinality $\aleph_1$.

Let $Y$ consist of those $x\in R$ for which $x(k)=f_\alpha(k)$ for all but
finitely many $k\in S$, for some $\alpha<\lambda$. This $\alpha$ is unique
and is called the *rank* of $x$. The **Kojman–Shelah Dowker space** is
$$
 X=\{x\in Y:x(k)=\omega_1\text{ for every positive integer }k\notin S\},
$$
with the subspace topology. Thus the basic neighbourhoods at $x$ are the
sets of $z\in X$ satisfying $a(k)<z(k)\le x(k)$ at every coordinate, for
a choice of ordinals $a(k)<x(k)$.

## Description

The scale supplies [exactly $\aleph_{\omega+1}$ points](results/cardinality.md).
The space is a [closed subspace](results/closed.md) of $R$, hence a
[Hausdorff](t2.md), [collectionwise normal](collectionwise-normal.md)
[P-space](p-space.md). It fails even [countable metacompactness](countably-metacompact.md).
Consequently its [product with the unit interval](results/interval-product.md)
fails to be normal.

The [weight](results/weight.md) equals the cardinality, whereas the
[character](results/character.md) is $\aleph_\omega$.
