---
name: Miller attachment of Todorčević’s strong S-space
aliases: []
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nonempty required_pos_ch
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch
  module: TopologyByExample.Spaces.BingHConnectedSpaces
forms:
  subject: the Miller attachment of Todorčević’s strong S-space
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26, Theorems 2.4–2.5
  note: source for the attached remainder space
- source: steen-seebach-2e
  locator: Example 131, pp. 148–150
  note: source for Miller’s biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be
[Miller’s biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, and
fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$ used in its construction. Set
$M^{\circ} = M \setminus \{p_0\}$ with the subspace topology inherited from $M$. Choose a second
point $q_0 \in M^{\circ}$ and put $d_0 = d(p_0, q_0) > 0$. For each $j \in \mathbb{N}$, define
the open annulus
$$
A_j = \left\{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\right\}.
$$
Because $M$ is connected and $d(\cdot, p_0)$ takes the values $0$ and $d_0$, each annulus $A_j$ is
nonempty. Choose a point $c_j \in A_j$ and a positive radius $r_j > 0$ such that the closed ball
$\overline{B}_M(c_j, 2 r_j)$ is contained in $A_j$.

Since the continuum hypothesis implies [$\mathfrak{b} = \aleph_1$](../../axioms/bounding-number-aleph-one.md),
let $D$ be [Todorčević’s strong S-space](../todorcevic-strong-s-space/index.md), which is
separable, Hausdorff, zero-dimensional, and perfectly normal, yet not fully T₄. Fix a dense
sequence $(d_n)_{n \in \mathbb{N}}$ in $D$, and use the Cantor pairing
$\langle n, k \rangle \in \mathbb{N}$ to index the annuli by pairs $(n, k) \in \mathbb{N}^2$.

The underlying set of the **Miller attachment of Todorčević’s strong S-space** is the disjoint union
$$
X = M^{\circ} \sqcup D.
$$
For an open set $U \subseteq D$, a positive number $\varepsilon > 0$, and $s \in (0, 1]$, define
the *collar*
$$
C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U}}
  \bigl(B_M(p_0, \varepsilon) \cap B_M(c_{\langle n, k \rangle},\, s\, r_{\langle n, k \rangle})\bigr)
  \subseteq X.
$$
A subset $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and for
every $x \in W \cap D$ there exist an open neighbourhood $U \subseteq D$ of $x$, a radius
$\varepsilon > 0$, and a scale $s \in (0, 1]$ such that $C(U, \varepsilon, s) \subseteq W$. Because
the annuli $A_j$ are pairwise disjoint and shrink to $p_0$, this family is closed under finite
intersections and arbitrary unions, defining a topology on $X$ in which $M^{\circ}$ is an open
dense metrizable subspace and $D$ embeds as a closed subspace.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the Miller attachment of Todorčević’s strong
S-space is [Hausdorff](t2.md), [perfectly normal](perfectly-normal.md),
[biconnected](biconnected.md), and [dispersion-free](has-dispersion-point.md), yet
[not paracompact](paracompact.md).

Because it is perfectly normal and Hausdorff, it is completely normal, normal, completely regular,
regular, functionally Hausdorff, Urysohn, and countably metacompact (via
[perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md)
and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)).
Being nontrivial, biconnected, and functionally Hausdorff, it is connected (by
[biconnected spaces are connected](../../theorems/biconnected-implies-connected.md)), totally path
disconnected (by
[biconnected Hausdorff spaces are totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md)),
not locally connected (by
[biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)),
and not strongly connected (by
[strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)).
