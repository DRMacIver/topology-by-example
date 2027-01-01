---
name: Countable supports with an adjoined top
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableSupportTop.Space
  module: TopologyByExample.Theorems.QuasiScottSupports
forms:
  subject: the space of countable supports with an adjoined top
---
## Definition

Let $J=\mathcal{P}(\omega_1)$, where $\omega_1$ is the
[first uncountable ordinal](../../glossary/ordinal-and-cofinality.md).
Take the space $X$ of all countable subsets of $J$ together with $J$ itself.
A base consists of the sets
$$U_F=\{A\in X:F\subseteq A\}$$
for finite $F\subseteq J$. Indeed, $U_\varnothing=X$ and
$U_F\cap U_G=U_{F\cup G}$.

Equivalently, take the power of the
[Sierpiński space](../sierpinski-space/index.md) indexed by $J$.
Identify each tuple with its *support*, the set of coordinates taking
the open value. Then $X$ is the subspace of tuples of countable or full
support, since a basic open cylinder requires the open value at finitely
many coordinates.

## Description

The [specialisation order is inclusion](results/order.md). Unions of
increasing sequences give a [convergent strong Choquet strategy](convergently-strongly-choquet.md).
Yet the countable supports form a dense proper subset closed under limits
of transfinite sequences, so the space [fails to be pseudoradial](pseudoradial.md).
They also have closed inverse image under every continuous map from a
compact Hausdorff space, so the space is
[not a $k_2$-space](k2-space.md). It is nevertheless a $k_1$-space, since
[convergently strongly Choquet spaces are $k_1$-spaces](../../theorems/convergently-strongly-choquet-implies-k1-space.md).
This [coherent](coherent.md) [$B$-space](b-space.md) is
[neither quasi-sober](quasi-sober.md) [nor well-filtered](well-filtered.md).
