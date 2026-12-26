---
property: compact-open-basis
value: true
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.prespectralSpace
lean_proof: 'D.prespectralSpace'
---
All [basic neighbourhoods](../results/neighbourhoods.md) in $Y$ are
compact.

*Ordinary points.* Let an ultrafilter contain $O(x;a,b)$. It has a
limit $y$ in the [compact segment](../results/segments.md) $K(a,b)$.
If $\pi(y)\ne x$, then $y\in O(x;a,b)$. Otherwise the projected
ultrafilter converges to $x$. Since $O(x;a,b)$ contains only the
ordinary $x$ over this coordinate, the ultrafilter contains every
$O(x;c,d)$ with $c<x<d$. Hence the ordinary $x$ is a limit.

*Ultrafilter points.* An ultrafilter $\mathcal F$ containing $W(x,s,A)$
either contains the part in $F^s(x)$ or contains the union of the bands
indexed by $A$. The former part is a clopen subset of a
[compact fibre](../results/fibres.md).

In the latter case, choose for each point of the union an index $n\in A$
of a band containing it. The image ultrafilter on $\mathbb{N}$ contains
$A$. If this image is principal, $\mathcal F$ contains a single compact
band and has a limit there. If the image is a free ultrafilter $p$,
then for each $B\in p$ the set of
points whose index belongs to $B$ belongs to $\mathcal F$. Hence
$W(x,s,B)\in\mathcal F$, giving the limit $(x,s,p)\in W(x,s,A)$.

This proves compactness of the neighbourhoods. Since $Y(U)$ is open,
those lying in $Y(U)$ form a basis there. $\blacksquare$
