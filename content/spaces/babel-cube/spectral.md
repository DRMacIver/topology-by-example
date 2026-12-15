---
value: true
status: lean
lean: TopologyByExample.BabelCube.spectralSpace
---
We show that $\mathcal{B}$ is compact and sober, that its compact open sets form a base, and that
the intersection of two compact open sets is compact.

*Compact.* Each factor is finite, hence compact, so the product is compact by
[Tychonoff's theorem](../../theorems/tychonoff.md).

*T₀.* Let $x \neq y$. They differ in some coordinate $X$, and $X$ is T₀, so some open set
$W \subseteq X$ contains exactly one of $x_X$ and $y_X$. Its preimage under the projection onto
$X$ is an open set of $\mathcal{B}$ containing exactly one of $x$ and $y$. So distinct points have
distinct closures, and a closed set has at most one generic point.

*Sober.* It remains to show that every nonempty irreducible closed set $F \subseteq \mathcal{B}$
has a generic point. First let $G$ be a nonempty irreducible closed subset of a finite T₀ space.
Then $G = \bigcup_{a \in G} \overline{\{a\}}$ is a finite union of closed subsets of $G$, so by
irreducibility $G = \overline{\{a\}}$ for some $a \in G$. Now for each $X \in \mathcal{F}$ the
projection $\pi_X(F)$ is irreducible, as a continuous image of an irreducible set, so its closure
$G_X$ is a nonempty irreducible closed subset of $X$; let $g_X$ be a point with
$G_X = \overline{\{g_X\}}$, and $g = (g_X)_X$. Then $\overline{\{g\}} = \prod_X G_X$, which
contains $F$. Conversely $g \in F$: since $F$ is closed it is enough that every basic open set
$W = \{y : y_X \in U_X \text{ for } X \in E\}$ containing $g$, with $E$ finite and each $U_X$
open, meets $F$. For $X \in E$, $U_X$ is a neighbourhood of $g_X \in \overline{\pi_X(F)}$, so it
meets $\pi_X(F)$, and $\{y \in F : y_X \in U_X\}$ is a nonempty open subset of $F$. In an
irreducible space any two nonempty open subsets meet, hence so do any finitely many, and $F$
itself is nonempty; so $W \cap F \neq \emptyset$. Therefore
$\overline{\{g\}} \subseteq F \subseteq \overline{\{g\}}$, and $g$ is a generic point of $F$.

*Compact open sets.* Call a *cylinder* a set $\{y : y_X \in U_X \text{ for } X \in E\}$ with
$E \subseteq \mathcal{F}$ finite and each $U_X$ open in $X$. Cylinders form a base, and each is
compact by Tychonoff's theorem, being a product of finite spaces. So the compact open sets form a
base. A compact open set is covered by the cylinders it contains, so it is a finite union of
cylinders. The intersection of two cylinders is a cylinder (intersect the restrictions
coordinatewise on the union of the two finite sets), so the intersection of two compact open sets
is a finite union of cylinders, hence compact. $\blacksquare$
