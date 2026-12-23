---
name: The initial segments are clopen
status: lean
lean: TopologyByExample.GapSheets.isClopen_segment
order: 1
---
## Statement

For every countable ordinal $\alpha$ the set
$$D_\alpha=\{e_\xi:\xi\le\alpha\}\cup(A_\alpha\times\{0,1\})$$
is clopen.

## Proof

Let $0<\xi\le\alpha$. Since $A_\xi\setminus A_\alpha$ is finite, the set $F=(A_\xi\setminus A_\alpha)\times\{0,1\}$ is finite, and $N(0,\xi,F)\subseteq D_\alpha$. The other points of $D_\alpha$ are isolated, so $D_\alpha$ is open.

For $\xi>\alpha$ the set $N(\alpha,\xi,\emptyset)$ is disjoint from $D_\alpha$. It remains to consider an apex $\infty_l$. The set $A_\alpha$ meets every $B_\beta$ in a finite set. To see this, let $\gamma$ be the larger of $\alpha$ and $\beta$. Then $A_\alpha\setminus A_\gamma$ and $B_\beta\setminus B_\gamma$ are finite and $A_\gamma\cap B_\gamma=\emptyset$. Hence $V_l(A_\alpha)$ is a neighbourhood of $\infty_l$, and it is disjoint from $D_\alpha$. So $D_\alpha$ is closed. $\blacksquare$
