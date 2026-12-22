---
value: true
status: lean
lean: TopologyByExample.PerfectSetLayers.stronglyChoquetSpace
---
Let the first player mark a point $p$ in an open set $U$. If $p=x\in C$, choose $n$ with $[x|n]\subseteq U$, and let the second player reply with
$V=U\cap[x|n]^{*}$, in the notation of (2) in the description. If $p=q_{(m,s)}$, let $G=U\cap[s]$, and let the reply be
$V=\{p\}\cup(U\cap G^{*})$. This set is open, because $P_{(m,s)}\subseteq[s]$. In both cases

- $V\cap C$ is contained in a clopen set $B\subseteq C$, where $B=[x|n]\subseteq U$ if $p=x$, and $B=[s]$ if $p=q_{(m,s)}$, and
- if $q_{(m',s')}\in V$ is different from $p$, then $[s']\subseteq U$.

Let $p_k\in U_k$ be the moves of the first player. If $p_{k+1}=p_k$ for all large $k$, then this point belongs to all the sets $U_k$. Otherwise there
are infinitely many $j$ with $p_{j+1}\ne p_j$. For such $j$ let $B$ be the clopen set for the reply to $p_{j+1}\in U_{j+1}$. If $p_{j+1}\in C$, then $B\subseteq U_{j+1}\subseteq U_j$. If
$p_{j+1}=q_{(m,s)}$, then $B=[s]\subseteq U_j$ by the second property of the reply to $p_j$. Since $U_{j+2}\cap C\subseteq B$, the closure of
$U_{j+2}\cap C$ in $C$ is contained in $U_j$.

Every nonempty open set meets $C$, since the sets $P_d$ are uncountable. So the closures of the sets $U_k\cap C$ in $C$ form a decreasing sequence of nonempty compact
sets. A point of their intersection belongs to all $U_k$. $\blacksquare$
