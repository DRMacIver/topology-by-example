---
value: false
status: lean
lean: TopologyByExample.SharpGraphs.JoinedGraph.not_compactOpen
---
For $p\in\mathbb N\times\mathbb N$ let $S_p$ and $T_p$ be the homeomorphisms of $A_2$ in the [proof for quadratic transversal graphs](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md). It is shown there that
$\|\upsilon(S_p(T_p(0)))\|=1$ for all $p$, and that every neighbourhood of the identity in the compact-open topology on $\mathrm{Homeo}(A_2)$ contains $S_p$ and $T_p$ for some common $p=(n,l)$. Here $n$ can be any sufficiently large number, so we can choose $n\ge1$.
Then $S_p$ and $T_p$ do not change the row with index $0$, and so
$$
\varphi(S_p(x))=\varphi(T_p(x))=\varphi(x)\qquad(x\in A_2).
$$
For a homeomorphism $f$ of $A_2$ let $f^*$ be the [homeomorphism of $X$](results/homeomorphisms.md) that extends $f$ and is the identity on $A_3\cup\{o\}$.

*Claim: let $C\subseteq X$ be compact and $O\subseteq X$ open with $C\subseteq O$. Then there is a neighbourhood $N$ of the identity in $\mathrm{Homeo}(A_2)$ such that $f^*(C)\subseteq O$ for all $f\in N$ with $\varphi\circ f=\varphi$.* There is an $\varepsilon>0$ such that the set
$G=\{o\}\cup\{x\in A:\varphi(x)<\varepsilon\}$ is contained in $O$ or disjoint from $C$, according to whether $o\in O$ or not. The set $C'=\{x\in C\cap A_2:\varphi(x)\ge\varepsilon\}=C\cap(A_2\cup\{o\})\setminus G$ is compact. Let $N$ be the set of all $f$ with
$f(C')\subseteq O\cap A_2$. Let $f\in N$ with $\varphi\circ f=\varphi$ and let $x\in C$. If $x\in C'$ or $x\notin A_2$, then $f^*(x)\in O$. Otherwise $x\in A_2$ and $\varphi(x)<\varepsilon$. Then $G$ meets $C$, so $G\subseteq O$. Since $\varphi(f(x))=\varphi(x)<\varepsilon$, we have
$f^*(x)\in G\subseteq O$.

Suppose that composition is continuous on $\mathrm{Homeo}(X)$. Since $f\mapsto f(0)$ is continuous for $0\in A_2$, there is a neighbourhood $N^*$ of the identity such that $f(g(0))$ belongs to the open set $\{x\in A_2:\|\upsilon(x)\|<1\}$ for all $f,g\in N^*$. By the claim there is a neighbourhood $N$ of the
identity in $\mathrm{Homeo}(A_2)$ with $f^*\in N^*$ for all $f\in N$ with $\varphi\circ f=\varphi$. Choose $p=(n,l)$ with $n\ge1$ and $S_p,T_p\in N$. Then $\|\upsilon(S_p(T_p(0)))\|<1$, a contradiction. $\blacksquare$
