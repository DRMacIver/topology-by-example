---
value: true
status: lean
lean: TopologyByExample.Ellentuck.instBaireSpace
---
Let $U_n$ be dense open sets, and begin with a nonempty basic neighbourhood
$[s_0,A_0]$. Recursively choose finite stems $s_n$ and infinite reservoirs $A_n$
with $s_n\subseteq A_n$, increasing stems and decreasing reservoirs, so that
$[s_{n+1},A_{n+1}]\subseteq U_n$. At each step density supplies a point in
$U_n\cap[s_n,A_n]$, and openness supplies a finite stem for a neighbourhood
contained in $U_n$. Enlarge that stem to contain $s_n$ and an element greater
than $n$ of the chosen infinite reservoir.

The union $B=\bigcup_n s_n$ is infinite, since the stems contain arbitrarily
large integers. It contains every $s_n$ and is contained in every $A_n$: earlier
stems are contained in $s_n$, while later stems lie in later reservoirs, which
are contained in $A_n$. Thus $B\in[s_n,A_n]$ for every $n$, so $B$ belongs to
the initial neighbourhood and to every $U_n$. The intersection of the $U_n$ is
therefore dense. $\blacksquare$
