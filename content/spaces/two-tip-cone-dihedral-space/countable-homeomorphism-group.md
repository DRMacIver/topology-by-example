---
value: true
status: lean
lean: instance
---
Write $X$ for the cone-dihedral space and $Z$ for the extension.
If $K\subseteq Z$ is compact, its trace $K\cap X$ is compact. Indeed,
if this trace contains a point $x$, the retraction onto $X$ that sends
each added point to $x$ is continuous and maps $K$ onto its trace.

For any $x\in X$, the punctured space $X\setminus\{x\}$ is noncompact.
Otherwise prescribing the image $h(x)=y$ would be an open condition on
$\operatorname{Homeo}(X)$, since this asks that $h$ map
$X\setminus\{x\}$ into the open set $X\setminus\{y\}$.
By [unique homogeneity](../cone-dihedral-space/uniquely-homogeneous.md)
this would make the compact-open topology discrete, contrary to the
[failure of the topological group property](../cone-dihedral-space/compact-open-homeo-group.md).

Thus deleting an original point from $Z$ leaves a noncompact space by
the trace argument. Deleting an added point leaves a compact space,
as $X$ is compact. Hence every homeomorphism restricts to a
homeomorphism of $X$. There are [countably many](../cone-dihedral-space/countable-homeomorphism-group.md)
choices for this restriction and only finitely many permutations of the
added points. $\blacksquare$
