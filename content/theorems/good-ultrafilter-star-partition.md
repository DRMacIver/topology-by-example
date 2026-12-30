---
name: Good ultrafilter spaces split into dense star-compact pieces with the same Stone–Čech compactification
kind: general
concerns: {properties: [star-compact, omega-resolvable, countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.resolution
---
## Statement

Let $X$ be the [good ultrafilter space](good-ultrafilter-large-intersections.md)
given by an uncountable regular cardinal $\kappa$, a nonempty
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space
$K$ with $|K|\le\kappa$ and a map $g:A\to K\times 2^J$. Put
$\lambda=2^{2^\kappa}$ and $e(q)=\lim_q g$ for $q\in X$.

There is a partition of $X$ into $2^\lambda$ dense
[star-compact](../properties/star-compact.md) subspaces $D$ such that
$e|_D$ has [full projections up to $\lambda$](boolean-full-projection-extension.md)
and there is a homeomorphism from the
[Stone–Čech compactification](../glossary/stone-cech-compactification.md)
$\beta D$ onto $K\times 2^J$ whose composite with the canonical map
$D\to\beta D$ is $e|_D$.

## Proof

Write $\mu=2^\lambda=|A|$, and call the elements of $A$ *atoms*.
A prescription consists of a point of $K$ and values for at most
$\lambda$ bits. There are at most $\mu$ prescriptions, since
$|J|=\mu$ and $\mu^\lambda=\mu$. Each has $\mu$ realizations among
the atoms, by varying another $\lambda$ coordinates as in the
[intersection bound](good-ultrafilter-large-intersections.md).

Use $\mu$ colours and well-order the pairs of a colour and a
prescription in order type $\mu$. At each step choose a fresh atom
realizing that prescription. This gives disjoint sets $A_i$ of
atoms, one per colour, each realizing every prescription.

Distinguish a colour $0$. For $i\ne0$, let $D_i$ consist of the
ultrafilters containing $A_i$. Let $D_0$ consist of the ultrafilters
containing $A_j^c$ for every $j\ne0$. These sets partition $X$.
The principal ultrafilters from $A_i$ lie in $D_i$, so each $D_i$
retains all the small projections. This gives density and the
[compactification](boolean-full-projection-stone-cech.md).

Apply the [star-compactness criterion](star-compact-disjoint-supports.md)
as in the construction of $X$. The cellularity and small-support
bounds still hold by the full projections. The only additional
point is that every test defining $D_i$ asks for a fixed set of
atoms to belong to the ultrafilter. Such a condition passes to an
[ultrafilter sum](good-ultrafilter-disjoint-sum.md) of points that
all pass it. Thus the required limits remain in $D_i$. $\blacksquare$

Since $|X|=2^\lambda$, no partition of $X$ has more parts.
