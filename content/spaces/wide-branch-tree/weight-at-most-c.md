---
value: false
status: lean
lean: TopologyByExample.WideBranchTree.not_weight
---
Each neighbourhood $V$ of $p$ misses only finitely many whole branches.
Indeed, choose $U_F\subseteq V$. If $b\notin F$, choose for each
$c\in F$ a coordinate where $b$ and $c$ differ. At any level at least
as large as all these finitely many coordinates, the node on $B_b$
belongs to $U_F$. Hence $V$ can miss $B_b$ only if $b\in F$.

Let $\mathcal{B}$ be a neighbourhood base at $p$. For each
$b\colon\kappa\to\{0,1\}$ the complement of $B_b$ is an open
neighbourhood of $p$, so some $V\in\mathcal{B}$ misses $B_b$.
Thus the finite sets $\{b:V\cap B_b=\emptyset\}$ for
$V\in\mathcal{B}$ cover all $2^\kappa$ functions.
Since $2^\kappa>\mathfrak{c}$, it follows that
$|\mathcal{B}|>\mathfrak{c}$. Every basis for $X$ contains a
neighbourhood base at $p$, giving the required bound. $\blacksquare$
