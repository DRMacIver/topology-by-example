---
name: A Menger non-Hurewicz real set of size d
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
references:
- source: tsaban-2017-selection
  locator: Theorem 5.3, Lemma 5.4 and Theorem 5.5
- source: tsaban-zdomskyy-2010-scales
  locator: §3
---
## Statement

There is a subset $A \subseteq \mathbb{R}$ of cardinality equal to the
[dominating number](bounding-dominating-splitting-numbers.md) $\mathfrak{d}$
that satisfies [$S_1(\Gamma, \mathcal{O})$](selection-principles.md) and is
Menger, but is neither Hurewicz nor
[$\sigma$-compact](../properties/sigma-compact.md).

## Proof

We construct a subset $B$ of Cantor space $2^{\mathbb{N}}$ and then embed it
into the ternary Cantor set in $\mathbb{R}$. Put $Q = [\mathbb{N}]^{<\omega}$
(identified with the eventually zero sequences in $2^{\mathbb{N}}$). Since
$\mathfrak{b} \le \mathfrak{d}$, there are two cases.

*Case $\mathfrak{b} = \mathfrak{d}$.* In the
[bounding-scale recursion](bounding-scales.md), use a dominating family of size
$\mathfrak{d} = \mathfrak{b}$ as the prescribed functions. This yields a
dominating family $(f_\alpha)_{\alpha < \mathfrak{b}}$ that is strictly
increasing for eventual domination $\le^*$. For each $\alpha < \mathfrak{b}$,
choose the subset $a_\alpha \subseteq \mathbb{N}$ given by the
[complementary-escape construction](complementary-enumeration-escape.md) for
$f_\alpha$, and set $B = Q \cup \{a_\alpha : \alpha < \mathfrak{b}\}$.

The set $B$ is $\mathfrak{b}$-concentrated on $Q$: if $U \supseteq Q$ is open,
a [compact support bound](compact-support-bounds.md) gives a function $g$
bounding the increasing enumerations of all infinite sets outside $U$. Choose
$\alpha < \mathfrak{b}$ with $g \le^* f_\alpha$. For $\beta \ge \alpha$, the
enumeration of $a_\beta$ cannot be bounded by $g$, since that would put it
eventually below $f_\beta$. Thus fewer than $\mathfrak{b}$ points $a_\beta$
lie outside $U$, and the
[concentration theorem](concentrated-gamma-selection.md) gives
$S_1(\Gamma, \mathcal{O})$.

Every member of $B$ has infinite complement. Sending each element to the
increasing enumeration of its complement defines a continuous map
$B \to \mathbb{N}^{\mathbb{N}}$, since each value is determined by a finite
prefix of the characteristic function. Its image is unbounded: if $g$ bounded
it, choosing $\alpha$ with $g \le^* f_\alpha$ would put the complementary
enumeration of $a_\alpha$ eventually below $f_\alpha$, a contradiction. The
[continuous-image criterion](selection-continuous-images.md) therefore shows
that $B$ is not Hurewicz. Its cardinality is at most $\mathfrak{b}$, while the
unbounded continuous image forces $|B| \ge \mathfrak{b}$, so
$|B| = \mathfrak{b} = \mathfrak{d}$.

*Case $\mathfrak{b} < \mathfrak{d}$.* Take an unbounded set
$F \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\mathfrak{b}$ and a
[$\mathfrak{d}$-scale](dominating-scales.md) $(f_\alpha)_{\alpha < \mathfrak{d}}$.
Put $C = Q \cup \{\operatorname{range}(f_\alpha) : \alpha < \mathfrak{d}\}$.
The ranges $\operatorname{range}(f_\alpha)$ are distinct by the defining
non-domination condition, so $|C| = \mathfrak{d}$. Moreover, $C$ is
$\mathfrak{d}$-concentrated on $Q$: for an open $U \supseteq Q$ and a compact
support bound $g$ outside $U$, choose $\alpha < \mathfrak{d}$ with
$g \le^* f_\alpha$; any scale point outside $U$ with index $\beta > \alpha$
would satisfy $f_\beta \le g \le^* f_\alpha$, a contradiction.

Embed $F$ into $2^{\mathbb{N}}$ using the
[Baire-space code](selection-critical-cardinals.md). Prepend the digit $0$ to
each point of this image of $F$, and prepend $1$ to each point of $C$. Their
union $B \subseteq 2^{\mathbb{N}}$ is homeomorphic to the disjoint sum
$F \sqcup C$ (since the first-coordinate pieces are clopen) and has cardinality
$\mathfrak{b} + \mathfrak{d} = \mathfrak{d}$. Because the tagged copy of $C$ is
$\mathfrak{d}$-concentrated on the tagged copy of $Q$ and adjoining fewer than
$\mathfrak{d}$ points preserves $\mathfrak{d}$-concentration, $B$ satisfies
$S_1(\Gamma, \mathcal{O})$. Mapping the copy of $F$ by its inclusion into
$\mathbb{N}^{\mathbb{N}}$ and the copy of $C$ to the constant zero function
defines a continuous map $B \to \mathbb{N}^{\mathbb{N}}$ with unbounded image,
so $B$ is not Hurewicz.

In both cases, $S_1(\Gamma, \mathcal{O})$
[implies the Menger property](basic-selection-implications.md), since subspaces
of Cantor space are Lindelöf. Embedding $2^{\mathbb{N}}$ onto the ternary
Cantor set in $\mathbb{R}$ preserves cardinality, selection properties, and
the unbounded continuous image, yielding $A \subseteq \mathbb{R}$. Finally,
$A$ is not $\sigma$-compact because
[$\sigma$-compact spaces are Hurewicz](sigma-compact-hurewicz.md).
$\blacksquare$
