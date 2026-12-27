---
name: 'Finite unions and finite domination'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.uFinite_omega_iff_continuous_images_not_finitely_dominating
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1 and Problem 2.1
    note: Context for the selection property.
---
## Statement

A family in $\mathbb N^{\mathbb N}$ is *finitely dominating*
if its finite pointwise maxima form a
[dominating family](bounding-dominating-splitting-numbers.md).

For a zero-dimensional Lindelöf space $X$,
[$U_{\mathrm{fin}}(\mathcal O,\Omega)$](selection-principles.md)
holds if and only if no continuous image of $X$ in
$\mathbb N^{\mathbb N}$ is finitely dominating.

## Proof

Suppose first that $X$ satisfies the selection principle and
$f:X\to\mathbb N^{\mathbb N}$ is continuous. If the image is
pointwise bounded we are done. Otherwise fix an unbounded coordinate
$r$. For each $n\geq r$ take the increasing cover
$$
 U_{n,k}=\{x:(\forall j\leq n)\ f(x)(j)\leq k\},\qquad k\in\mathbb N.
$$
No finite subfamily covers. Bound each finite selection by a
single $U_{n,k(n)}$. For any finite $F\subseteq X$ there are
arbitrarily large $n$ with $F\subseteq U_{n,k(n)}$. Indeed we may
enlarge $F$ by one point outside each of finitely many initial
unions and apply the $\omega$-cover condition. Thus $k(n)+1$,
extended arbitrarily before $r$, escapes every finite maximum.

Conversely, take a sequence of open covers without finite
subcovers. Refine each by countably many clopen sets and send
$x$ to the sequence of its first membership indices. This map
is continuous. A function escaping every finite maximum of its
image gives a finite initial part of each refinement such that
each finite set lies in the union of one of these parts. Return
to the corresponding original members. Each such union is proper
by the absence of finite subcovers. $\blacksquare$
