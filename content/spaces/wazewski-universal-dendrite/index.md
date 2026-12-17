---
name: Ważewski's universal dendrite
aliases: [universal dendrite, '$D_\omega$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniversalDendriteConstruction.Space
  module: TopologyByExample.Spaces.UniversalDendrite
references:
  - {source: nadler-continuum-theory, locator: "10.37, pp. 181–185; characterization on p. 185"}
forms:
  subject: the universal dendrite
---
## Definition

A *dendrite* is a nonempty compact connected metrizable locally connected
space containing no simple closed curve. A *branch point* of a dendrite is
a point whose removal leaves more than two connected components.

Put $I = [0, 1]$ and fix a sequence $q : \mathbb{N} \to I$ whose range is
$\mathbb{Q} \cap I$. To schedule infinitely many interval attachments at
every point in a countable dense set, use the pairing bijection
$\pi : \mathbb{N}^2 \to \mathbb{N}$ defined by
$$\pi(a, b) =
\begin{cases} b^2 + a, & a < b, \\ a^2 + a + b, & b \le a, \end{cases}$$
which satisfies $\pi(a, b) \ge \max(a, b)$ for all $a, b \in \mathbb{N}$.

Construct recursively a sequence of compact spaces $X_n$ together with a
sequence $q_n : \mathbb{N} \to X_n$ of *ports* (the points available for
future attachments). Start with $X_0 = I$ and $q_0 = q$. Given $X_n$ and
$q_n$, write $n = \pi(k, \pi(i, j))$; the pairing inequality ensures
$k \le n$. Set $p_n = q_n(2^{n-k} i)$ and attach a copy of $I$ at $p_n$ by
defining
$$X_{n+1} = \{(x, t) \in X_n \times I : t = 0 \text{ or } x = p_n\},$$
with the subspace topology from $X_n \times I$.

Let $f_n : X_{n+1} \to X_n$ be the first-coordinate projection
$(x, t) \mapsto x$, and let $j_n : X_n \to X_{n+1}$ be the inclusion
$x \mapsto (x, 0)$. Define the next port sequence
$q_{n+1} : \mathbb{N} \to X_{n+1}$ by interleaving the retained ports with
rational points on the newly attached interval:
$$q_{n+1}(2r) = (q_n(r), 0), \qquad
q_{n+1}(2r + 1) = (p_n, q(r)).$$
By induction, the composite inclusion $j_{n-1} \circ \dots \circ j_k$
carries $q_k(i)$ to $q_n(2^{n-k} i) = p_n$. Since $j$ ranges over all of
$\mathbb{N}$ for each pair $(k, i)$, every port of every stage is scheduled
for attachment at arbitrarily late stages.

**Ważewski's universal dendrite** is the inverse limit
$$D_\omega = \left\{(x_n)_{n \ge 0} \in \prod_{n \ge 0} X_n :
f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\},$$
with the subspace topology from $\prod_{n \ge 0} X_n$. For each $n$, the
*retained inclusion* $\iota_n : X_n \to D_\omega$ maps $x \in X_n$ to the
unique point of $D_\omega$ whose $n$-th coordinate is $x$, whose earlier
coordinates are obtained by applying the projections $f_m$, and whose later
coordinates are obtained by repeatedly applying the inclusions $j_m$. Call
$\iota_n(X_n)$ the *retained $n$-th stage*, and write
$$P = \bigcup_{n \ge 0} \{\iota_n(q_n(i)) : i \in \mathbb{N}\}$$
for the set of *retained ports*.

## Description

The space $D_\omega$ is [compact](compact.md), [metrizable](metrizable.md),
[infinite](finite.md), and in fact a nondegenerate
[dendrite](results/dendrite.md). It contains a
[closed embedded copy of every dendrite](results/universal.md) and admits a
[closed embedding in the plane](results/planar.md). Its branch points are
[exactly the points of $P$](results/branch-points.md); they form a
countable set meeting
[every nondegenerate subcontinuum](results/branch-points-continuumwise-dense.md),
and every branch point has
[countably infinite neighbourhood-boundary order](results/branch-point-order.md).

The space is [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), and it is
[not biconnected](biconnected.md).
