---
name: 'The product of two translated refinements has closed discrete tail relations'
kind: general
concerns:
  properties: [countable-extent, countable-spread]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.closed_discrete_relations
---
## Statement

Let $S$ be any subset of [Baire space](../spaces/baire-space/index.md)
$\mathbb N^{\mathbb N}$ and let $r,s$ be free ultrafilters on $\mathbb N$.
Consider the [translated refinements](translated-nodec-traces.md)
$X_r(S)$ and $X_s(S)$. There is $d\in\{0,1\}$ such that for every
$k\in\mathbb N$ the set
$$
R_{d,k}=\{(x,y)\in S\times S:x(n+d)=y(n)\text{ for every }n\geq k\}
$$
is closed and discrete in $X_r(S)\times X_s(S)$. If $r=s$, one can take $d=1$.

## Proof

Closedness follows from continuity of the ordinary coordinates.
For any $A\in r$ each $x$ has a neighbourhood such that all other
points there first differ from $x$ at an index in $A$. Take the
trace of the union of the corresponding
[shells](branch-shell-ultrafilters.md) at $x$. It contains $x$ by
the choice at zero and translation. All its labels lie in the
ordinary closure of that union, which can add only $x$ since the
individual shells are clopen. The same argument applies to $s$.

Each ultrafilter contains exactly one parity class. If the chosen
classes agree, as they do for $r=s$, put $d=1$. Otherwise put $d=0$. Discard indices
below $k+d$ in the first class and below $k$ in the second. The
remaining sets $A,B$ still belong to $r,s$, and $n\in B$ implies
$n+d\notin A$.

Use the corresponding neighbourhoods about any $(x,y)\in R_{d,k}$.
Another point in their product and in the relation would have to
differ in both coordinates, since all entries before the thresholds
agree. Its first difference from $y$ at index $n\in B$ would
give exactly the first difference from $x$ at index $n+d\in A$,
which is impossible. $\blacksquare$
