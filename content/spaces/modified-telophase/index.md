---
name: Modified telophase space
aliases: [modified telophase topology, modified interval with two right endpoints]
cross_ids:
  pi-base: S000192
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ModifiedTelophase"
  module: TopologyByExample.Spaces.ModifiedTelophase
forms:
  subject: the modified telophase space
---
## Definition

Let $E = \{0, 2, 4, \dots\}$ and $D = \{1, 3, 5, \dots\}$ be the even and the odd natural numbers.
The **modified telophase space** is the set $X = [0, \infty) \cup \{\infty_E, \infty_D\}$, where
$\infty_E$ and $\infty_D$ are two new points, with the following neighbourhoods. The points of
$[0, \infty)$ have their usual neighbourhoods in $[0, \infty)$; the sets
$$\{\infty_E\} \cup \big((a, \infty) \setminus E\big), \qquad a \ge 0,$$
form a neighbourhood base at $\infty_E$; and the sets
$\{\infty_D\} \cup ((a, \infty) \setminus D)$, $a \ge 0$, form one at $\infty_D$. These are the
neighbourhood bases of a topology: each basic set is a neighbourhood of each of its points, since
$E$ and $D$ are closed subsets of $[0, \infty)$. Write $U_E(a)$ and $U_D(a)$ for these basic
neighbourhoods.

Equivalently, a set $U$ is open when $U \cap [0, \infty)$ is open in $[0, \infty)$ and, if $U$
contains $\infty_E$ (or $\infty_D$), it contains some $U_E(a)$ (or $U_D(a)$). The inclusion of
$[0, \infty)$ is therefore a homeomorphism onto an open subset of $X$.

## Description

The space is obtained from $[0, \infty)$ with two points at infinity by making the even numbers
invisible from $\infty_E$ and the odd ones from $\infty_D$. It is [T₁](t1.md),
[compact](compact.md), [second countable](second-countable.md) and [connected](connected.md):
$[0, \infty)$ is a dense connected subset. But no path leaves a point at infinity, so it is
[not path connected](path-connected.md), and the gaps at the natural numbers make it
[not locally connected](locally-connected.md) at the points at infinity.
[The closure of every neighbourhood of $\infty_E$ is a neighbourhood of $\infty_D$](results/closures-of-neighbourhoods.md),
although the two points do not have the same punctured neighbourhoods; so they have no disjoint
neighbourhoods, and the space is [not semiregular](semiregular.md). It is
[not strongly connected](strongly-connected.md) and
[not totally path disconnected](totally-path-disconnected.md).
