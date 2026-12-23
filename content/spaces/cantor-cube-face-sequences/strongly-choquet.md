---
value: true
status: lean
lean: inferInstance
---
We describe the replies of the second player. Let $x_i\in U_i$ be the $i$th move of the first player, and let
$U_{-1}=X$. The reply is an open set $V_i$ with $x_i\in V_i\subseteq U_i$ such that

1. $F_{n,m}\subseteq V_i$ for all $z_{n,m}\in V_i$ with $z_{n,m}\ne x_i$, and
2. if $x_i\in C$, or if $x_i=z_{n,m}$ with $F_{n,m}\subseteq U_{i-1}$, then the closure of $V_i\cap C$ in $C$ is
   contained in $U_{i-1}$.

*Such replies exist.* If $x_i\in C$, choose an open and closed subset $O$ of $C$ with $x_i\in O\subseteq U_i$. Let
$V_i$ consist of $O$ and all $z_{n,m}\in U_i$ with $F_{n,m}\subseteq O$. Let $x_i=z_{n,m}$. If
$F_{n,m}\subseteq U_{i-1}$, there is an open set $O\subseteq C$ with
$F_{n,m}\subseteq O\subseteq\overline O\subseteq U_{i-1}$. Otherwise let $O=C$. As all points $b_{n,m,k}(l)$ lie in
$F_{n,m}$, the open set $T=O\cap U_i$ contains almost all members of each of these sequences. Let $V_i$ consist of
$T$, $z_{n,m}$ and all $z_{k,j}\in U_i$ with $F_{k,j}\subseteq T$.

*The second player wins.* Suppose first that $x_{i+1}=x_i$ for all large $i$. Then this point lies in all $U_i$.

Now let $x_{i+1}\ne x_i$ for infinitely many $i$. For such $i$ the closure of $V_{i+1}\cap C$ is contained in $U_i$.
This follows from (2) if $x_{i+1}\in C$. If $x_{i+1}=z_{n,m}$, then $z_{n,m}\in U_{i+1}\subseteq V_i$ and
$z_{n,m}\neq x_i$, so $F_{n,m}\subseteq V_i\subseteq U_i$ by (1), and (2) applies again. All $U_i\cap C$ are nonempty,
since an open set containing $z_{n,m}$ meets $F_{n,m}$. As $C$ is compact, there is a point $y$ in the closures of all
the sets $U_i\cap C$. For infinitely many $i$ it lies in the closure of $U_{i+2}\cap C\subseteq V_{i+1}\cap C$ and
hence in $U_i$. As the sets $U_i$ decrease, $y\in\bigcap_iU_i$. $\blacksquare$
