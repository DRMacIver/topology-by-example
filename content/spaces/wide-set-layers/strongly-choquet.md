---
value: true
status: lean
lean: TopologyByExample.WideSetLayers.stronglyChoquetSpace
---
Let $p_k\in U_k$ be the moves of the first player in the strong Choquet game, with open sets $U_k$. The second player replies with the following sets $V_k$.

- If $p_k=x\in C$, choose a finite set $F$ with $[x|F]\subseteq U_k$, and let $V_k=U_k\cap[x|F]^{*}$, in the notation of (2) in the description.
- Let $p_k=q_d$. If $k>0$ and $P_d\subseteq U_{k-1}$, choose a clopen set $B\subseteq C$ with $P_d\subseteq B\subseteq U_{k-1}$. Otherwise let $B=C$. Let
  $V_k=\{q_d\}\cup(U_k\cap(U_k\cap B)^{*})$. This set is open, because $P_d\setminus V_k=P_d\setminus U_k$.

In both cases, if $q_d\in V_k$ is different from $p_k$, then $P_d\subseteq U_k$.

If $p_{k+1}=p_k$ for all large $k$, then this point belongs to all the sets $U_k$. Otherwise there are infinitely many $j$ with $p_{j+1}\ne p_j$. For such $j$ the closure of
$U_{j+2}\cap C$ in $C$ is contained in $U_j$: if $p_{j+1}=x\in C$, then $U_{j+2}\cap C$ is contained in a clopen set $[x|F]\subseteq U_{j+1}\subseteq U_j$. If $p_{j+1}=q_d$, then $q_d\in V_j$ is
different from $p_j$, so $P_d\subseteq U_j$, and $U_{j+2}\cap C$ is contained in the clopen set $B\subseteq U_j$ of the reply $V_{j+1}$.

Every nonempty open set meets $C$, since the sets $P_d$ are not small. So the closures of the sets $U_k\cap C$ in $C$ form a decreasing sequence of nonempty compact
sets. A point of their intersection belongs to all $U_k$. $\blacksquare$
