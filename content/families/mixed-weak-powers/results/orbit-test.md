---
name: 'Recognizing two points in the same orbit'
order: 13
status: lean
lean: TopologyByExample.WeakProduct.Switch.orbit_iff
---
## Statement

Suppose $L$ is finite and write $A(x)$ for the active coordinates
of $x$. Two points $x,y$ of $M(G,I,L)$ are in the same homeomorphism
orbit if and only if $G^{|A(x)|}$ and $G^{|A(y)|}$ are homeomorphic.

## Proof

*From the powers to an ambient homeomorphism.* Write $A=A(x)$ and
$B=A(y)$. Both sets are finite since each differs from $L$ in
finitely many coordinates. Choose a homeomorphism $h:G^A\to G^B$,
following it by a translation on $G^B$ so that $h(x|_A)=y|_B$.

In the finite set $A\cup B$, prescribing that exactly the coordinates
in $A$ be active gives a clopen set. Map it onto the corresponding
clopen set for $B$ by applying $h$ to the active tuple, writing
$\star$ in the other positions of $A\cup B$, and leaving all remaining
coordinates unchanged. This is a homeomorphism of the two sets, with
inverse given by $h^{-1}$. For $A\ne B$ the sets are disjoint, so use
this map and its inverse to swap them. For $A=B$ use just the map on
the common set. Extend by the identity elsewhere. The resulting
homeomorphism takes $x$ to $y$, as both are inactive outside $A\cup B$.

*From an ambient homeomorphism to the powers.* A homeomorphism taking
$x$ to $y$ carries the [component](components.md) of $x$ onto that
of $y$. These components are copies of $G^A$ and $G^B$, since all
inactive coordinates are forced and the active entries vary freely. $\blacksquare$
