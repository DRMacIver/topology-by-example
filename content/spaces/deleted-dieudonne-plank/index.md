---
name: "Deleted Dieudonné plank"
aliases: ['$[0, \omega_1] \times [0, \omega] \setminus \{(\omega_1, \omega)\}$ with the Dieudonné topology']
cross_ids:
  steen-seebach: [89]
  pi-base: S000087
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DeletedDieudonnePlank"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
references:
  - {source: steen-seebach-2e, locator: "Example 89, p. 108", note: "calls this space the Dieudonné plank"}
forms:
  subject: the deleted Dieudonné plank
---
## Definition

Let $F$ be the [fortissimo space](../../families/fortissimo-spaces/index.md) on the set $\omega_1$
of countable ordinals: the set $\omega_1 \cup \{p\}$, where $p$ is a new point, in which every
countable ordinal is isolated and the neighbourhoods of $p$ are the sets containing $p$ whose
complement is countable. Let $[0, \omega] = \mathbb{N} \cup \{\omega\}$, in which every natural
number is isolated and the neighbourhoods of $\omega$ are the sets containing $\omega$ and all but
finitely many natural numbers. The product $T = F \times [0, \omega]$ is the
[Dieudonné plank](../dieudonne-plank-aleph-one/index.md) on $\omega_1$, and its *corner* is the point
$(p, \omega)$. The
**deleted Dieudonné plank** is the subspace
$$D = T \setminus \{(p, \omega)\}.$$

The *right edge* is $\{p\} \times \mathbb{N}$ and the *top edge* is $\omega_1 \times \{\omega\}$.
For $x \in \omega_1$ the *column* of $x$ is $\{x\} \times [0, \omega]$.

Equivalently, write $\omega_1$ for $p$, so that the points of $D$ are the pairs $(x, k)$ with
$x \le \omega_1$ and $k \le \omega$ other than $(\omega_1, \omega)$. Then every point $(x, n)$ with
$x < \omega_1$ and $n < \omega$ is isolated; the sets $\{(y, n) : a < y \le \omega_1\}$, for
$a < \omega_1$, form a neighbourhood base at $(\omega_1, n)$; and the sets
$\{(x, k) : m < k \le \omega\}$, for $m < \omega$, form a neighbourhood base at $(x, \omega)$.
Indeed, a basic neighbourhood of $(\omega_1, n)$ in the product is $N \times \{n\}$ with $N$ a
neighbourhood of $p$ in $F$, and a set of countable ordinals has countable complement in $\omega_1$
exactly when it contains every ordinal above some countable ordinal, because
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md)
and the ordinals below a countable ordinal form a countable set; the other two cases are those of
the product.

## Description

The plank $T$ is a product of two zero-dimensional spaces, and $D$ is
[zero-dimensional](zero-dimensional.md) and [scattered](scattered.md). The subset $F \times \{0\}$
is a closed copy of $F$, which is not weakly locally compact, so $D$ is
[not weakly locally compact](weakly-locally-compact.md), and it maps onto $F$, so it does
[not satisfy the countable chain condition](countable-chain-condition.md).

The right edge and the top edge are disjoint closed sets without disjoint neighbourhoods, so $D$ is
[not normal](normal.md), and the tails of the right edge show that it is
[not countably paracompact](countably-paracompact.md); both follow from the theorem on
[products with one point removed](../../theorems/deleted-product-not-normal.md). The
[deleted Tychonoff plank](../deleted-tychonoff-plank/index.md) is
[pseudocompact](../deleted-tychonoff-plank/pseudocompact.md), but $D$ is
[not pseudocompact](pseudocompact.md): the neighbourhoods of $p$ omit only countably many points, so
for distinct countable ordinals $x_0, x_1, x_2, \dots$ the function equal to $m$ on the column of
$x_m$, and to $0$ elsewhere, is continuous and unbounded. It is
[not sequential](sequential.md): no sequence of points of $\omega_1 \times \{0\}$ converges to
$(p, 0)$, though that point lies in the closure of $\omega_1 \times \{0\}$.
