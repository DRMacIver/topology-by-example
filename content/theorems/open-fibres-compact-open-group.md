---
name: The compact-open topology on fibre actions
kind: general
concerns:
  properties: [t2, compact-open-homeo-group]
status: lean
lean: TopologyByExample.OpenFibres.reflects
---
## Statement

Let $X,Y$ be [Hausdorff spaces](../properties/t2.md) and $U$ a
nonempty open subset of $X$. Write $Y^{\triangledown}$ for the
[open extension](../operators/open-extension.md) with new point $p$.
Give
$$Z=(U\times Y)\cup((X\setminus U)\times\{p\})$$
the subspace topology from $X\times Y^{\triangledown}$.

If the [compact-open topology makes the homeomorphism group](../properties/compact-open-homeo-group.md)
of $Z$ a topological group, it does so for $Y$.

## Proof

Each homeomorphism $g$ of $Y$ acts on $Z$ by changing the
$Y$-coordinate in each fibre and fixing the points outside
$U\times Y$. This is a homeomorphism since $g$ extends to $Y^{\triangledown}$
fixing $p$. The action identifies the homeomorphism group of $Y$
with a subgroup of that of $Z$.

Consider a compact-open test $g[K]\subseteq W$ with $K$ compact
and $W$ open in $Y$. Choose $u\in U$. The corresponding test
on $Z$ uses the compact set $\{u\}\times K$ and open set $U\times W$.

Conversely consider a test on $Z$ with compact set $L$ and open
target $A$, satisfied by the action of $g$. Cover $L$ by inverse
images under this action of relatively open rectangles
$(B\times C)\cap Z$ contained in $A$, where $B$ is open in $X$
and $C$ open in $Y^{\triangledown}$. The space $Z$ is Hausdorff, since two
distinct points separate in the first coordinate or in $Y$. Thus
$L$ is compact Hausdorff. Take a finite subcover and shrink it to
a finite closed cover of $L$.

For each compact piece in this cover, the first coordinate stays
in $B$ under every action. If $C$ contains $p$, it is all of $Y^{\triangledown}$.
Otherwise the piece projects to a compact subset of $Y$, and
requiring its image to lie in $C$ is a compact-open test on $Y$.
The finitely many tests obtained this way together ensure the test
on $Z$. The subgroup therefore has exactly the compact-open topology
of the homeomorphism group of $Y$, so both group operations restrict
continuously. $\blacksquare$
