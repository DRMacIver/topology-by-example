---
name: 'Avoiding escaping ultrafilters and the $G_\delta$ property'
order: 25
status: lean
lean: TopologyByExample.EscapingTraces.Data.old_gdelta
---
## Statement

Say that *avoidance* holds if there are open neighbourhoods
$W_n(x)$ of each $x\in X$, for $n\in\mathbb N$, such that every
escaping $i$ has some $n$ with $W_n(x)\notin p_i$ for all $x$.
Then $X$ is a $G_\delta$ in $Y$ if and only if avoidance holds.

## Proof

*From avoidance.* Choose basic $x\in B_n(x)\subseteq W_n(x)$.
Put $U_n=\bigcup_{x\in X}P(B_n(x),n+1)$. These opens all contain
$X$. The integer $n$ is absent from $U_n$, and every $z_i$ is
absent from $U_n$ at a level which avoids $p_i$.
Thus $\bigcap_n U_n=X$.

*From a $G_\delta$ representation.* Write $X=\bigcap_n U_n$
with $U_n$ open in $Y$. At each $x\in X$ choose a patch
$P(B_n(x),k_n(x))$ through $x$ inside $U_n$.
If $z_i\notin U_n$, none of the $B_n(x)$ belongs to $p_i$.
Thus the $B_n(x)$ witness avoidance. $\blacksquare$
