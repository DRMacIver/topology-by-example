---
name: Tagged products from a Luzin set
construction: base
requires: [exists-luzin-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.QuasiTwins.Example required_pos_exists_2d_luzin_2d_set
  module: TopologyByExample.Theorems.DomainQuasiLuzin
forms:
  subject: the space of tagged products from a Luzin set
---
## Definition

Assume the [existence of a Luzin set](../../axioms/exists-luzin-set.md).
For $i=0,1,\ldots$ let $E_i$ be an alphabet of size $(i+2)^{i+1}+1$.
Choose an [uncountable set of labels](../../theorems/luzin-thin-product-labels.md)
$A\subseteq\prod_i E_i$ meeting each product of proper subsets of the
$E_i$ in a countable set.

A point $x$ consists of three pieces of data.

- A real parameter $0\le t_x<1$.
- Nonempty sets $T_i(x)\subseteq E_i$ with
  $|T_i(x)|\le c_i(t_x)$, where
  $$c_i(t)=(i+2)^{\lfloor(i+1)t\rfloor}.$$
- A set of tags $R(x)\subseteq A\times\{0,1\}$. For each
  $(a,b)\in R(x)$ we require $a_i\in T_i(x)$ for every $i$.
  All tags at $x$ must have the same second coordinate.
  The empty set of tags is allowed.

Basic neighbourhoods of $x$ consist of the points $y$ satisfying
$$
t_y<r,\qquad T_i(y)\subseteq T_i(x)\quad(i<n),\qquad
R(y)\cap F=\varnothing ,
$$
where $r>t_x$, $n\in\mathbb N$ and $F$ is a finite set of tags
disjoint from $R(x)$.

## Description

At $t=0$ each letter set is a singleton. For every $a\in A$ there
are two points with these letters and a tag, one of each colour.
An open subset of this level can
[separate only countably many of these pairs](convergently-strongly-choquet.md).
At positive parameters the bounds $c_i(t)$ allow unions of letter
sets. Such unions supply the chains that give the
[Scott topology](scott.md).

The space is [first countable](first-countable.md),
[locally compact](locally-compact.md) and [coherent](coherent.md).
In its [specialisation order](results/order.md) it is a
[dcpo](d-space.md). It has
[no convergent strong Choquet strategy](convergently-strongly-choquet.md).
[Martin’s axiom at $\aleph_1$ rules out](../../theorems/ma-aleph-one-first-countable-locally-compact-scott-d-space-implies-convergently-strongly-choquet.md)
this combination of properties.
