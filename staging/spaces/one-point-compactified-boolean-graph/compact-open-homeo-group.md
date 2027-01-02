---
value: false
status: lean
lean: TopologyByExample.SharpGraphs.OnePointGraph.not_compactOpen
---
For $p\in\mathbb N\times\mathbb N$ let $S_p$ and $T_p$ be the homeomorphisms of $A$ in the
[proof for quadratic transversal graphs](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md). It is shown there that
$\|\upsilon(S_p(T_p(0)))\|=1$ for all $p$, and that every neighbourhood of the identity in the compact-open topology on $\mathrm{Homeo}(A)$ contains $S_p$ and $T_p$ for some common $p$. All homeomorphisms of $A$ are
[involutions](torsion-homeomorphism-group.md). Write $f^*$ for the [extension](results/homeomorphisms.md) of a homeomorphism $f$ of $A$ to $A^*$.

*Claim: let $K\subseteq A^*$ be compact and $U\subseteq A^*$ open with $K\subseteq U$. Then there is a neighbourhood $N$ of the identity in $\mathrm{Homeo}(A)$ such that $f^*(K)\subseteq U$ for all $f\in N$.*

If $\infty\notin U$, then $K$ is a compact subset of $A$ and $U$ is open in $A$. We can take the set of all $f$ with $f(K)\subseteq U$.

Let $\infty\in U$. Then $Z=A\setminus U$ is compact. We show that $K\cap A$ is closed in $A$. Let $(x_n)$ be a sequence in $K\cap A$ that converges to a point $x\in A$. As $K$ is compact, the sequence has a cluster point $y\in K$ in $A^*$. The set
$\{x\}\cup\{x_n:n\in\mathbb N\}$ is compact and closed in $A$, so its complement in $A^*$ is a neighbourhood of $\infty$, and $y\ne\infty$. So $y$ is a cluster point of $(x_n)$ in the Hausdorff space $A$, and $y=x$. Hence $x\in K$. Since $A$ is
[metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), $K\cap A$ is closed in $A$.

Let $N$ be the set of all $f$ with $f(Z)\subseteq A\setminus K$. It is a neighbourhood of the identity, because $Z\cap K=\varnothing$. Let $f\in N$ and $x\in K\cap A$. If $f(x)\in Z$, then $x=f(f(x))\notin K$, which is false. So $f(x)\in U$. Also $f^*(\infty)=\infty\in U$. This
proves the claim.

Suppose that composition is continuous on $\mathrm{Homeo}(A^*)$. Since $f\mapsto f(0)$ is continuous, there is a neighbourhood $N^*$ of the identity such that $f(g(0))$ belongs to the open set $\{x\in A:\|\upsilon(x)\|<1\}$ for all $f,g\in N^*$. By the claim
there is a neighbourhood $N$ of the identity in $\mathrm{Homeo}(A)$ with $f^*\in N^*$ for all $f\in N$. Choose $p$ with $S_p,T_p\in N$. Then $\|\upsilon(S_p(T_p(0)))\|<1$, a contradiction. $\blacksquare$
