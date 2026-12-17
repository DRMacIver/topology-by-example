---
name: Perfect normality in extremally disconnected completely normal spaces
origin: here
literature_search: 'We checked the question recorded by Swardson, related work on weak perfect normality and constructions of extremally disconnected S-spaces, without finding an unconditional example or a model excluding all examples.'
properties: [regular, t1, extremally-disconnected, completely-normal, perfectly-normal, below-measurable]
combinations: [[regular, t1, extremally-disconnected, completely-normal, ~perfectly-normal]]
status: open
axioms: [diamond]
references:
  - {source: swardson-1984-closed-sets, locator: 'Remark 6.8, p. 56', note: 'Records the question with a restriction on the cardinality.'}
  - {source: wage-1976-extremally-disconnected, locator: 'pp. 181–185', note: 'Construction under the club principle and the one-point extension on p. 185.'}
---
## Statement

Can one construct in ZFC a regular T₁ space which is
[extremally disconnected](../properties/extremally-disconnected.md)
and [completely normal](../properties/completely-normal.md)
but fails to be [perfectly normal](../properties/perfectly-normal.md)?

## The role of cardinality

A related question asks for such a space of
[cardinality below every measurable cardinal](../properties/below-measurable.md).
That restriction eliminates an easy conditional example. Given a free
countably complete ultrafilter on a set, isolate the points of the set
and add one point with neighbourhoods given by the ultrafilter, as in
the [single ultrafilter space](../spaces/single-ultrafilter/index.md).
The basic neighbourhoods of the new point are clopen. Every subspace
is normal since at most one point is nonisolated. Disjoint open sets
cannot both accumulate at the new point, by the ultrafilter property.
But the new point is not a $G_\delta$ by countable completeness.

## An example under diamond

Under [diamond](../axioms/diamond.md), Wage’s construction gives a
regular Hausdorff extremally disconnected hereditarily separable space
$M$ on $\omega_1$ with countable open initial segments cofinal in
$\omega_1$. Every uncountable subset has closure containing a final
segment. Add a point $p$ with neighbourhoods consisting of $p$ together
with a cocountable open subset of $M$.

Every countable closed subset of $M$ is contained in a countable clopen
set. Indeed it is contained in a countable open initial segment.
Shrink around the closed set by normality of $M$, then take the
closure, which is open by extremal disconnectedness. This gives a
clopen base at $p$ and each old point retains a base of
clopen neighbourhoods of countable cardinality.

An open subset of $M$ accumulates at $p$ exactly when its closure in
$M$ is uncountable. Two disjoint open subsets of $M$ cannot both do so,
since then their disjoint closures in $M$ would both contain final
segments. Thus the extension remains extremally disconnected.
It is Lindelöf by the neighbourhood description at $p$, hence normal.
It is also hereditarily separable, so it has countable tightness.
The [separation theorem](../theorems/normal-regular-extremally-disconnected-countably-tight-completely-normal.md)
now gives complete normality. Yet $p$ is not a $G_\delta$ because
countably many of its neighbourhoods still contain all but countably
many points of $M$.
