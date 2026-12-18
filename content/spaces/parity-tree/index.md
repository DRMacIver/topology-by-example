---
name: Parity tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ParityTree.Space
  module: TopologyByExample.Spaces.ParityTreePoints
forms:
  subject: the parity tree
---
## Definition

Use the finite words over $\mathbb N$ as addresses, with root
$o$. Write $w[j]$ for child $j$ of $w$. At each address
take points $p_w,q_w,r_w^0,r_w^1$ and links $e_{w,j}$ for $j\in\mathbb N$.
The **cone** $C_w$ consists of all points and links at $w$ and its
descendants. Write $Y_w=C_w\setminus\{q_w\}$. Let $\epsilon(j)$ equal
$1$ for even $j$ and $0$ for odd $j$.

A set $U$ is open when it satisfies the following rules at all addresses.

* If $q_w\in U$ then $C_w\subseteq U$.
* If $p_w\in U$ then $Y_{w[j]}\subseteq U$ for all sufficiently large $j$.
* If $r_w^b\in U$ then $p_w\in U$ and $q_{w[j]}\in U$ for all sufficiently
  large $j$ with $\epsilon(j)=b$.
* If either $p_{w[j]}$ or $q_{w[j+1][0]}$ belongs to $U$, so does $e_{w,j}$.

The rules are preserved by arbitrary unions and finite intersections.
In particular each link is isolated. It joins the limit point of one
child to the focal point of the zeroth child of its successor.

## Description

The root point $q_o$ is [focal](has-focal-point.md).
Removing it leaves an open subspace. The two parity conditions ensure
that a neighbourhood of either lower point can omit infinitely many
child focal points, even though the union of neighbourhoods of the two
lower points covers all sufficiently late child cones.
