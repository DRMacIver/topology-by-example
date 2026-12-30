---
name: Dense star-compact pieces with the same Stone–Čech compactification
kind: general
concerns: {properties: [star-compact, omega-resolvable, countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.resolution
---
## Statement

In the [good ultrafilter construction](compact-open-image-star-compact-weak-p.md)
one can partition $X$ into $|X|$ dense star-compact subspaces.
Each piece realizes every pattern on $K$ and at most $\lambda=2^{2^\kappa}$
Boolean coordinates. Each has the same Stone–Čech compactification
$K\times 2^J$ as $X$, with the identification given by the original map
on the piece.

## Proof

Write $\mu=2^\lambda=|X|$ and let $A$ be the set of $\mu$ atoms.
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
atoms to belong to the ultrafilter. Such a test passes to an
[ultrafilter sum](good-ultrafilter-disjoint-sum.md) of points that
all pass it. Thus the required limits remain in $D_i$. $\blacksquare$
