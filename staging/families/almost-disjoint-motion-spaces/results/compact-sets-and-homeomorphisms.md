---
name: Compact sets and homeomorphisms
order: 6
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.topology_properties
---
## Statement

1. A set $K\subseteq X$ is compact if and only if $K\cap A$ is finite for every thin set $A$.
2. If $f$ is a homeomorphism of $X$ and $D\in\mathcal D$, then $f(D)\in\mathcal D$.
3. Every $g\in G$ acts on $X$ as a homeomorphism.

## Proof

We use the properties of [the system and the reserved set](system.md). Small sets and thin sets are closed.

*Claim. Let $D\in\mathcal D$, let $C$ be small and $A$ thin, and suppose $D\not\subseteq C\cup A$. Then $D\cap(C\cup A)$ is finite.* The set $C$ is the union of a finite set and of finitely many members of $\mathcal D$, all different from $D$. They meet $D$ in finite sets. Also $D\cap A\subseteq D\cap E$ is finite.

*If $K$ is compact and $A$ is thin, then $K\cap A$ is finite.* All subsets of $A$ are thin and hence closed. So $K\cap A$ is a closed subset of $K$ on which the topology is discrete. It is compact and discrete, and therefore finite.

*A criterion.* Suppose that for each $x\in K$, each small $C$ and each thin $A$ with $x\notin C\cup A$ all subsets of $K\cap(C\cup A)$ are compact. Then $K$ is compact. If $K$ is empty, this is clear. Otherwise let $\mathcal U$ be an open cover of $K$, and choose $x\in K$ and $U\in\mathcal U$ with $x\in U$. By the definition of the
topology there are a small $C$ and a thin $A$ with $X\setminus U\subseteq C\cup A$ and $x\notin C\cup A$. Then $K\setminus U$ is compact, and it is covered by finitely many members of $\mathcal U$.

*If $K\cap A$ is finite for every thin $A$, then $K$ is compact.* First let $K\subseteq D$ for some $D\in\mathcal D$. If $x\in K$ and $x\notin C\cup A$, then $D\cap(C\cup A)$ is finite by the claim. So $K$ is compact by the criterion. In the general case consider a subset of $K\cap(C\cup A)$. It is the union of a finite set, of finitely many subsets of members of $\mathcal D$ and of a subset
of the finite set $K\cap A$. Hence it is compact, and the criterion applies to $K$.

*Assertion 2.* If $D\in\mathcal D$ and $F$ is a closed set for which $D\cap F$ is infinite, then $D\subseteq F$. Otherwise choose $x\in D\setminus F$ and a small $C$ and a thin $A$ with $F\subseteq C\cup A$ and $x\notin C\cup A$. Then $D\cap F$ is finite by the claim.

Let $f$ be a homeomorphism and $D\in\mathcal D$. The set $f(D)$ is closed and infinite, and $f(D)\ne X$ since $D\ne X$. So there are a small $C$ and a thin $A$ with $f(D)\subseteq C\cup A$. By assertion 1 $D$ is compact, since $D\cap E$ is finite. So $f(D)$ is compact, and $f(D)\cap A$ is finite. Therefore one of the finitely many members of
$\mathcal D$ that make up $C$, say $D'$, has an infinite intersection with $f(D)$. Since $f(D)$ is closed, $D'\subseteq f(D)$. The closed set $f^{-1}(D')$ has an infinite intersection with $D$, and so $D\subseteq f^{-1}(D')$. Hence $f(D)=D'$.

*Assertion 3.* Let $g\in G$, let $C$ be small and $A$ thin. We show that $g(C\cup A)$ is a union of a small set and a thin set. The same then holds for $g^{-1}$, and $g$ is a homeomorphism. The set $gC$ is small. Since $gx=\rho_0(g)x$ for all but finitely many $x\in E$, the set $gA\setminus\rho_0(g)A$ is finite. The set $\rho_0(g)A$ is thin, and so is its subset
$gA\cap\rho_0(g)A$. $\blacksquare$
