---
value: true
status: lean
lean: TopologyByExample.AntipodalIncidence.privateCompactOpen
---
Write $X\subseteq Y$ for the original space of antipodal pairs.
Every homeomorphism of $Y$ preserves $X$ because it is the
[only nonsingleton path component](../antipodal-incidence/aspherical.md).

Given an open set $U\subseteq X$, take the two markers
$p=(\mathrm{id},\varnothing)$ and $q=U$. A point $x\in X$ lies in
$U$ exactly when $x,p,q$ have three neighbourhoods with empty
common intersection. Indeed, for $x\in U$ take $U$, $\{p\}$ and
$\{q\}$, each enlarged by all incident edges. No edge can belong
to all three sets. For $x\notin U$ there are uncountably many
edges with precisely these three endpoints, and each neighbourhood
of any endpoint misses only countably many of them. Consequently
every homeomorphism of $Y$ fixing $p,q$ preserves $U$.

A compact set $K\subseteq Y$ contains only finitely many edges.
Otherwise it contains a countably infinite set of edges, which is
closed and discrete since its complement is basic open. After
removing the edges the remainder of $K$ is compact in the sum
of $X$ and two discrete spaces. It therefore contains only finitely
many markers. Thus if $K\subseteq W$ with $W$ open in $Y$, fixing
$K\setminus X$ and the two markers for $W\cap X$ suffices to
send $K$ into $W$.

A homeomorphism of the extension preserves $Y$, the set of
nonisolated points, and respects the attachment of leaves. Indeed,
the closure of each leaf in the extension meets $Y$ only at its
point of attachment, by the [$T_1$ property](../antipodal-incidence/t1.md).
For any family of homeomorphisms whose values on individual leaves
are locally constant, the restrictions to $Y$ therefore have locally
constant values at each point. These restrictions vary continuously
in the compact-open topology. For a restriction $f$ with $f(K)\subseteq W$,
require another restriction $g$ to agree with $f$ on the finite set
above for $K$ and $f^{-1}(W)$. Then $f^{-1}g$ maps $K$ into $f^{-1}(W)$.

By the [continuity test for private extensions](../../theorems/private-extension-compact-open.md),
the entire family is continuous. Apply this to composition and
inversion. In the compact-open topology images of individual leaves
are locally constant since the leaves are isolated. For composition
fix the two successive images of a given leaf. For inversion fix
the image of its preimage. $\blacksquare$
