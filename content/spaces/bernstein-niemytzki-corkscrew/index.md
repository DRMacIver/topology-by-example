---
name: Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinNiemytzkiCorkscrew.Space
  module: TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
forms:
  subject: the Bernstein–Niemytzki corkscrew
---
## Definition

Let $N$ be the [Niemytzki plane](../niemytzki-plane/index.md), whose underlying set is the closed upper half-plane $\{(x, y) \in \mathbb{R}^2 : y \ge 0\}$ with $x$-axis $L = \{(x, 0) : x \in \mathbb{R}\}$.

First construct a subset $B \subseteq \mathbb{R}$ by transfinite recursion of length $\mathfrak{c}$. Let $\mathcal{T}$ be the family of all sets of the form $\bigl(\bigcap_{k=0}^\infty U_k\bigr) \cap (p, q)$, where each $U_k \subseteq \mathbb{R}$ is open and dense in the Euclidean topology and $p < q$ are rational numbers. Because $\mathbb{R}$ has a countable base, there are at most $\mathfrak{c}$ open subsets of $\mathbb{R}$, hence at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ sequences of dense open sets and at most $\mathfrak{c}$ sets in $\mathcal{T}$. Every $T \in \mathcal{T}$ has cardinality $\mathfrak{c}$: recursively splitting $(p, q)$ into disjoint closed subintervals contained in $U_0, U_1, \dots$ produces a binary tree whose branches have distinct intersections in $T$. Enumerating $\mathcal{T}$ as $\{T_\alpha : \alpha < \mathfrak{c}\}$, choose at each stage $\alpha < \mathfrak{c}$ two distinct points $b_\alpha, c_\alpha \in T_\alpha$ outside $\{b_\beta, c_\beta : \beta < \alpha\}$, and set $B = \{b_\alpha : \alpha < \mathfrak{c}\}$. Then $B$ and $\mathbb{R} \setminus B$ are disjoint and nonempty, and every countable intersection of dense open subsets of $\mathbb{R}$ meets both $B$ and $\mathbb{R} \setminus B$ in a Euclidean-dense subset of $\mathbb{R}$.

Set $H = \{(x, 0) : x \in B\}$ and $K = \{(x, 0) : x \in \mathbb{R} \setminus B\}$. Because $L$ is a closed discrete subspace of $N$, both $H$ and $K$ are disjoint nonempty closed subsets of $N$.

Form an unglued auxiliary space $Z$ from disjoint copies $N_n = \{n\} \times N$ indexed by $n \in \mathbb{Z}$ together with two additional points $a^-$ and $a^+$ (the *ends*). A subset $U \subseteq Z$ is open if $U \cap N_n$ is open in $N_n$ for every $n \in \mathbb{Z}$, $a^+ \in U$ implies $\bigcup_{n \ge N_0} N_n \subseteq U$ for some $N_0 \in \mathbb{Z}$, and $a^- \in U$ implies $\bigcup_{n \le N_0} N_n \subseteq U$ for some $N_0 \in \mathbb{Z}$. This collection contains $\emptyset$ and $Z$, is closed under arbitrary unions, and is closed under finite intersections by taking the maximum of upper tail indices and the minimum of lower tail indices, so it defines a topology on $Z$.

Now identify adjacent copies in $Z$ alternately along $H$ and $K$: for each integer $n$, identify $(2n, y) \in N_{2n}$ with $(2n + 1, y) \in N_{2n + 1}$ for every $y \in H$, and identify $(2n - 1, y) \in N_{2n - 1}$ with $(2n, y) \in N_{2n}$ for every $y \in K$. Since $H$ and $K$ are disjoint, each equivalence class has size $1$ or $2$, and $a^-$ and $a^+$ are identified with no other points. The **Bernstein–Niemytzki corkscrew** is the resulting quotient space $X$ with the quotient topology induced by the quotient map $q : Z \to X$. Write $a^-$ and $a^+$ for $q(a^-)$ and $q(a^+)$, and for each $n \in \mathbb{Z}$ write $q_n : N \to X$ for $y \mapsto q(n, y)$.

## Description

The Bernstein–Niemytzki corkscrew is [regular](regular.md) and [Hausdorff](t2.md), yet [not functionally Hausdorff](functionally-hausdorff.md) (and therefore not completely regular, since [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)): every continuous real-valued function on $X$ [takes the same value at both ends](results/ideal-values.md).

It is [connected](connected.md), [locally path connected](locally-path-connected.md), [countably metacompact](countably-metacompact.md), and [not strongly connected](strongly-connected.md). Since [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), it is both injectively path connected and locally injectively path connected; because [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md), it is not biconnected.
