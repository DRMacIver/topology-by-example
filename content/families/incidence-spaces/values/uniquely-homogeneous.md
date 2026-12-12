---
property: uniquely-homogeneous
value: true
status: lean
lean: TopologyByExample.Spaces.Incidence.unique
lean_proof: "TopologyByExample.Spaces.Incidence.unique M.sharp"
---
Left translations permute the blocks and are homeomorphisms. To see
that every homeomorphism permutes the blocks, recall that distinct
blocks [meet finitely](hyperconnected.md). Hence each block is proper
and closed. Moreover any closed set meeting a block infinitely contains
it, by the open set condition on that block.

The image of a block under a homeomorphism $f$ is infinite, proper
and closed. It is covered by finitely many blocks and finitely many
points, so it meets some block infinitely and contains that block.
The inverse image of the latter is an infinite closed subset of the
original block, hence the whole block.

For distinct $x,y$, blocks $gS$ containing both correspond bijectively
to pairs $s,t\in S$ with $s^{-1}t=x^{-1}y$, via $s=g^{-1}x$ and
$t=g^{-1}y$. The number of such blocks is $m(x^{-1}y)$, so
$$
f(x)^{-1}f(y)\in\{x^{-1}y,y^{-1}x\}.
$$
Compose with a left translation to arrange $f(1)=1$. Each $x$ is now
fixed or sent to $x^{-1}$. This proves the assertion for Boolean groups.

If $f$ moves $x$ and fixes $y$, the displayed formula forces
$xy=y^{-1}x$, since $xy=x^{-1}y$ would imply $x=x^{-1}$.
In an abelian group every fixed $y$ would therefore be its own inverse,
making $f$ inversion on all of $G$. This would take $S$ onto a block
$gS$, contrary to the asymmetry condition with $a=g^{-1}$.

Finally, suppose $a,b$ are noncommuting involutions. Both are fixed,
so every moved point commutes with both. In particular $ab$ must be
fixed since it does not commute with $a$. Any moved $x$ would commute
with $ab$ and satisfy $x(ab)=(ab)^{-1}x$, giving $ab=(ab)^{-1}=ba$,
a contradiction. Thus the normalized map is the identity, and exactly
one left translation carries any given point to any prescribed point. $\blacksquare$
