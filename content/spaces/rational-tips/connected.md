---
value: true
status: lean
lean: TopologyByExample.RationalTips.preconnected
---
Every continuous real function $f$ satisfies $f(g_q)=f(t_q)$ for
each rational $q$. Indeed, the inverse image of any open interval
about $f(g_q)$ contains $g_q$ and hence $t_q$. Thus $f=h\circ p$,
where $h(x)=f(g_x)$ is continuous on the real line.

Apply this to the characteristic function of a clopen set $U$.
Then $U=p^{-1}(\{x:g_x\in U\})$. The trace $\{x:g_x\in U\}$
is clopen in the real line, which is
[path connected](../real-line/path-connected.md) and hence
[connected](../../theorems/path-connected-implies-connected.md).
It is empty or the whole line, and the same alternatives hold for $U$.
$\blacksquare$
