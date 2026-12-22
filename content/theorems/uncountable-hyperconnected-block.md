---
name: Rigidity of the uncountable hyperconnected block
kind: general
concerns: {properties: [rigid, hyperconnected, countable-sets-closed]}
status: lean
lean: TopologyByExample.LargeBlockTrees.classify_block
---
## Statement

Take $A,P,D$ and the [ultrafilters $u_x$](uncountable-ultrafilter-separation.md)
as above. Since $|P|=|D|$ is infinite, choose a bijection
$c:P\times D\to P$. Call $c(x,d)$ a child of $x$ with letter $d$.
A subset $U$ of $P$ is *large at* $x$ if
$$
\{d\in D:c(x,d)\in U\}\in u_x.
$$
Declare the empty set open, and a nonempty set $U$ open if it is
large at each of its points and at all but finitely many points of $P$.

Every continuous self-map of this block is constant or the identity.

## Proof

The ultrafilter conditions are preserved by finite intersections
and the conditions for a nonempty union follow from those for its
members. Countable subsets are closed, since their complements are
large everywhere. Two nonempty open sets are large at some common
point and therefore intersect.

Let $f$ be continuous, and suppose $f(x)=y\ne x$. Map $d$ to the
letter of $f(c(x,d))$, and take the separating set $B$ for this
function and $u_x$. Form a neighbourhood of $y$ by taking all
points with letter in $B$, removing $x$ and its children, then
adding $y$. It is open because it omits $x$ and is large everywhere
else. By continuity its preimage is large at $x$. Since the image
letters lie outside $B$ for $u_x$-many $d$, the fibre over $y$ is
large at $x$.

This fibre is infinite, and the same argument makes it large at
each of its points other than $y$. Its complement is open by the
closedness of singletons and continuity. If nonempty, this
complement must be large at all but finitely many points, which
is impossible. Thus $f$ is constant. $\blacksquare$
