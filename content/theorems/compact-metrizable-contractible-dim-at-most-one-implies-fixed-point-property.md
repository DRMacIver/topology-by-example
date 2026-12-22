---
name: Contractible compact metrizable spaces of dimension at most one have the fixed-point property
kind: implication
hypotheses: [compact, metrizable, contractible, dim-at-most-one]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.OpenProblems.Resolved.ContractibleCurveFixedPoints.fixedPointProperty_of_contractible_dimAtMostOne
---
## Statement

Every [compact](../properties/compact.md) [metrizable](../properties/metrizable.md) [contractible](../properties/contractible.md) space of [dimension at most one](../properties/dim-at-most-one.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $X$ be such a space. It is path connected, hence connected. A *subcontinuum* is a nonempty compact connected subset of $X$.

*Claim 1: the intersection of two subcontinua is connected or empty.* Suppose that $A\cap B$ is the union of disjoint nonempty closed sets $P$ and $Q$, where $A$ and $B$ are subcontinua. Take a continuous $u:X\to[0,1]$ that is $0$ on $P$ and $1$ on $Q$. Define $g:A\cup B\to S^1$ by $g=e^{2\pi iu}$ on $A$ and $g=1$ on $B$. The definitions agree on $A\cap B$, so $g$ is continuous. Since $\dim X\le1$, it [extends to a continuous map $X\to S^1$](circle-extension-dimension-one.md). This map is homotopic to a constant because $X$ is contractible, so by lifting the homotopy it has the form $e^{2\pi iG}$ with $G:X\to\mathbb R$ continuous. The functions $G-u$ on $A$ and $G$ on $B$ are continuous and integer-valued on connected sets, hence constant. For $x\in P$ and $y\in Q$ this gives $G(x)=G(y)-1$ and $G(x)=G(y)$, a contradiction.

*Arcs.* Any two points $x\ne y$ of the path connected Hausdorff space $X$ are the endpoints of an arc. If $K$ is a subcontinuum containing $x$ and $y$, then the intersection of the arc with $K$ is connected and contains both endpoints, so $K$ contains the arc. In particular the arc is unique. Denote it by $[x,y]$, and put $[x,x]=\{x\}$. Every subcontinuum containing $x$ and $y$ contains $[x,y]$, and so every subcontinuum is path connected.

Fix $p\in X$ and write $x\le y$ if $x\in[p,y]$. This is a partial order, and on each arc $[p,y]$ it is the linear order of the arc from $p$ to $y$. The intersection of $[p,x]$ and $[p,y]$ is an arc $[p,a]$, possibly a single point.

*Claim 2: if $C$ is a nonempty chain for $\le$, then $R=\bigcup_{x\in C}[p,x]$ is contained in an arc $[p,e]$.* This is clear if $C$ has a largest member. Otherwise, for $x\in R$ let $R_x=\{y\in R:x\le y\}$. This is a union of nested arcs starting at $x$, so $\overline{R_x}$ is a subcontinuum. The intersection $E$ of these nested subcontinua is a subcontinuum. Take $e\in E$, and suppose that $R\not\subseteq[p,e]$. There is $a\in R$ such that $[p,e]\cap[p,x]=[p,a]$ for all $x\in R$ above some point of $R\setminus[p,e]$. So no $y\in R$ with $y>a$ lies in $[p,e]$. For $y<x$ in $R$ the set $[p,e]\cup\overline{R_x}$ is a subcontinuum containing $p$ and $x$, so it contains $y\in[p,x]$. If $y>a$, then $y\in\overline{R_x}$. This holds for all $x>y$ in $R$, so $y\in E$. Hence $E=\overline{R_y}$ for every $y>a$ in $R$.

Fix such a point $o>a$. Suppose that $E=A\cup B$ for subcontinua $A$ and $B$. By Claim 1, $A\cap[o,x]$ and $B\cap[o,x]$ are connected or empty for each $x\in R_o$, so $A\cap R_o$ and $B\cap R_o$ are order-convex. They cover $R_o$, which has no largest element, so one of them, say $A\cap R_o$, is cofinal in $R_o$ and contains $R_y$ for some $y\in R_o$. Then $A\supseteq\overline{R_y}=E$. Thus $E$ is not the union of two proper subcontinua. It has more than one point, and a nondegenerate metrizable continuum with this property is [not path connected](indecomposable-not-path-connected.md). This contradicts the previous paragraph on arcs.

*The fixed point.* Suppose that $f:X\to X$ is continuous and has no fixed point. Let $S$ be the set of $x\in X$ such that $y\le f(y)$ for every $y\le x$. It contains $p$. By Zorn’s lemma take a maximal chain $C$ in $S$. By Claim 2 the set $R=\bigcup_{x\in C}[p,x]$ is a connected subset of an arc $[p,e]$ containing $p$. Its closure is therefore $[p,q]$ for some $q$, and $y\le f(y)$ for every $y<q$.

*We show that $q\le f(q)$.* Suppose not, so $q\ne p$. Then $[p,q]\cap[p,f(q)]=[p,a]$ with $a<q$. Let $a<y<q$. Since $y\le f(y)$, the point $y$ lies on $[p,f(y)]$, but it does not lie on $[p,f(q)]$. As $[p,f(y)]\subseteq[p,f(q)]\cup[f(q),f(y)]$, the point $y$ lies on $[f(q),f(y)]$. The subcontinuum $f([y,q])$ contains this arc, so $f(z)=y$ for some $z\in[y,q]$. Let $y$ tend to $q$ along $[p,q]$. Then $z$ tends to $q$, and by continuity $f(q)=q$, a contradiction.

Hence $q\in S$, and $q<f(q)$. Choose $b$ on $[q,f(q)]$ different from both endpoints. The closed set $[q,b]$ does not contain $f(q)$. By continuity there is $r\in[q,b]$ with $r\ne q$ such that $f([q,r])$ is disjoint from $[q,b]$. Let $z\in[q,r]$. Then $z\in[p,f(q)]\subseteq[p,f(z)]\cup[f(z),f(q)]$. The arc $[f(z),f(q)]$ is contained in the subcontinuum $f([q,z])$, so it does not contain $z\in[q,b]$. Thus $z\in[p,f(z)]$, that is, $z\le f(z)$. It follows that $r\in S$. Every member of $C$ is at most $q<r$, so $C\cup\{r\}$ is a larger chain in $S$, a contradiction. $\blacksquare$
