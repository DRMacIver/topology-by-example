---
property: compact-open-homeo-group
value: false
when: [nonempty-deletion]
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_compactOpenHomeoGroup
---
We show that composition is not continuous at the pair of identity maps in the [compact-open topology](../../../glossary/compact-open-topology.md). Let $x\ne z$ be points of $Y$. The homeomorphisms $f$ with $f(x)\ne z$ form a neighbourhood of the identity, since $Y\setminus\{z\}$ is open. We show that for every neighbourhood
$\mathcal N$ of the identity there are $e,f\in\mathcal N$ with $f(e(x))=z$.

The neighbourhood $\mathcal N$ contains all homeomorphisms $f$ with $f(K_i)\subseteq U_i$ for $i=1,\dots,l$, where the $K_i$ are compact, the $U_i$ are open and $K_i\subseteq U_i$. We may assume that the $K_i$ are not empty. Then the sets $Y\setminus U_i$ are closed and have empty interior in the group topology. The sets $K_i$ [are finite](../results/compact-sets.md). So
$B=\bigcup_i(K_i\cup(Y\setminus U_i))$ is closed and has empty interior in the group topology.

*Claim. Let $f$ be a homeomorphism such that for every $u\in Y$ with $f(u)\ne u$ at least one of $u$ and $f(u)$ does not belong to $B$. Then $f\in\mathcal N$.* Let $u\in K_i$. Then $u\in B$. So $f(u)=u\in U_i$, or $f(u)\notin B$ and therefore $f(u)\in U_i$.

Choose $y\in Y\setminus(B\cup\{x,z\})$. By (G) in the [definition](../index.md), with $M=Y$ and $N=Y\setminus B$, there is a homeomorphism $e$ of the group topology with $e(x)=y$ such that for every moved point $u$ one of $u$ and $e(u)$ belongs to $Y\setminus B$. In the same way there is $f$ with $f(y)=z$. These maps are [homeomorphisms of the space](../results/homeomorphisms.md). By the claim they belong to
$\mathcal N$, and $f(e(x))=z$. $\blacksquare$
