---
name: Every nondegenerate subcontinuum contains a branch point
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.subcontinuum_contains_branch
references:
  - {source: nadler-continuum-theory, locator: "10.37 and the characterization following it, pp. 181–185"}
---
## Statement

Every nondegenerate subcontinuum of $D_\omega$ contains a branch point.

## Proof

Let $C \subseteq D_\omega$ be a nondegenerate subcontinuum (a compact
connected subset with at least two points), and for each $m \in \mathbb{N}$
let $C_m \subseteq X_m$ be the image of $C$ under the $m$-th coordinate
projection. Since $C$ has at least two points, some $C_n$ is nondegenerate.
Because $f_m(C_{m+1}) = C_m$, every $C_m$ with $m \ge n$ is also
nondegenerate.

We first show that for every $m \ge n$ and every $y \in C_m$, the retained
point $(y, 0)$ lies in $C_{m+1}$. If $y \ne p_m$, the fibre $f_m^{-1}(y)$
is the singleton $\{(y, 0)\}$, so $(y, 0) \in C_{m+1}$. If $y = p_m$ and
$(p_m, 0) \notin C_{m+1}$, then $C_{m+1}$ splits into the two closed
subsets $C_{m+1} \cap (X_m \times \{0\})$ and
$C_{m+1} \cap (\{p_m\} \times I)$, which are disjoint because
$(X_m \times \{0\}) \cap (\{p_m\} \times I) = \{(p_m, 0)\}$ and
$(p_m, 0) \notin C_{m+1}$. Since $C_m = f_m(C_{m+1})$ contains both
$p_m$ and another point, both pieces are nonempty, contradicting the
connectedness of $C_{m+1}$.

By induction, for every $y \in C_n$ and every $m \ge n$, the $m$-th
coordinate of $\iota_n(y)$ lies in $C_m$. Every basic open neighbourhood of
$\iota_n(y)$ in $\prod_{m \ge 0} X_m$ restricts only coordinates $m \le M$
for some $M \ge n$; choosing $z \in C$ whose $M$-th coordinate equals that
of $\iota_n(y)$ makes $z$ agree with $\iota_n(y)$ in every coordinate
$m \le M$ by compatibility with the bonding projections $f_m$, so $z$ lies
in the neighbourhood. Because $C$ is compact (hence closed in the Hausdorff
product $\prod_{m \ge 0} X_m$), this gives $\iota_n(y) \in C$. Thus
$\iota_n(C_n) \subseteq C$.

Each finite stage $X_n$ is covered by finitely many copies of $I$ (the
initial interval and the $n$ attached intervals) on which the ports $q_n$
include all rational points. By the
[rational-coordinate density theorem](../../../theorems/countable-linear-cover-continuumwise-dense.md),
the nondegenerate subcontinuum $C_n$ contains some port $q_n(i)$. Its
retained image $\iota_n(q_n(i))$ lies in $\iota_n(C_n) \subseteq C$ and in
$P$, so it is a [branch point](branch-points.md). $\blacksquare$

In particular, applying this result to every closed subarc shows that the
branch points are dense in every nondegenerate arc of $D_\omega$.
