---
property: metacompact
value: true
status: lean
lean: TopologyByExample.MetacompactRefinement.metacompactSpace
lean_proof: "TopologyByExample.MetacompactRefinement.metacompactSpace X"
---
Let $\mathcal U$ be an open cover of $X_{\mathcal M}$. For every $x\in X$ choose $U_x\in\mathcal U$ with $x\in U_x$, and let $W_x=\{x\}\cup(U_x\setminus A_x)$. We have $W_x\subseteq U_x$. Every point $z\in W_x$ is in the open set $U_x$, so there are an open subset $O$ of $X$ with $z\in O$ and $E\in\mathcal M$ with $O\setminus E\subseteq U_x$. Then $O\setminus(E\cup A_x)\subseteq W_x$ and $E\cup A_x\in\mathcal M$. So $W_x$ is open in $X_{\mathcal M}$. The sets $W_x$ cover $X$. If $y\in W_x$, then $x=y$ or $y\notin A_x$, which means $x\in f(y)$. So $y$ is in $W_x$ for only finitely many $x$, and the family of all $W_x$ is point finite. $\blacksquare$
