---
name: K-topology on the real line
aliases: [Smirnov's deleted sequence topology, K-topology]
cross_ids:
  steen-seebach: [64]
  pi-base: S000056
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.KTopology
  module: TopologyByExample.Spaces.KTopology
references:
  - {source: steen-seebach-2e, locator: "Example 64", note: "as Smirnov's deleted sequence topology"}
forms:
  subject: the K-topology on the real line
---
## Definition

Let $K = \{1/n : n = 1, 2, 3, \dots\}$. The **K-topology** on $\mathbb{R}$ is the
topology whose open sets are the sets $U \setminus B$ with $U$ open in the
Euclidean topology and $B \subseteq K$.

These sets form a topology. The sets $\emptyset$ and $\mathbb{R}$ are of this
form, and
$$(U_1 \setminus B_1) \cap (U_2 \setminus B_2) = (U_1 \cap U_2) \setminus (B_1 \cup B_2).$$
For a union, $\bigcup_i (U_i \setminus B_i) = U \setminus B$ with
$U = \bigcup_i U_i$ and $B = U \setminus \bigcup_i (U_i \setminus B_i)$, where
$B \subseteq K$ because a point of $U_i$ outside $U_i \setminus B_i$ lies in
$B_i \subseteq K$.

Equivalently, the K-topology is the coarsest topology on $\mathbb{R}$ in which
every Euclidean open set and the set $\mathbb{R} \setminus K$ are open. These
sets are of the form $U \setminus B$ (take $B = \emptyset$, and $U = \mathbb{R}$,
$B = K$). Conversely, let $\sigma$ be a topology in which they are all open, and
let $x \in U \setminus B$. If $x \notin K$, then
$x \in U \cap (\mathbb{R} \setminus K) \subseteq U \setminus B$, and
$U \cap (\mathbb{R} \setminus K)$ is in $\sigma$. If $x = 1/n$, choose a
Euclidean open interval $J$ with $x \in J \subseteq U$ that contains neither
$1/(n+1)$ nor, for $n \ge 2$, $1/(n-1)$; then $J \cap K = \{x\}$ and
$x \notin B$, so $J \subseteq U \setminus B$. So $U \setminus B$ is a union of
members of $\sigma$, and is in $\sigma$.

## Description

The K-topology is finer than the Euclidean topology (take $B = \emptyset$), so it
is [Hausdorff](t2.md). The intervals $(p, q)$ and the sets $(p, q) \setminus K$
with $p < q$ rational form a countable base, so it is
[second countable](second-countable.md). The set $K$ is closed, but it and the
point $0$ have no disjoint open neighbourhoods, so the space is
[not regular](regular.md). Hence it is not metrizable, since
[metrizable spaces are regular](../../theorems/metrizable-implies-regular.md),
and a Hausdorff second countable space need not be regular.

The space is nevertheless [Urysohn](urysohn.md), so an Urysohn space need not be
regular.

The space is [connected](connected.md), like the Euclidean line, but
[not path connected](path-connected.md): no path joins $0$ to $1$. It is also
[not locally connected](locally-connected.md) at $0$. So a connected, second countable
Hausdorff space need not be path connected.
