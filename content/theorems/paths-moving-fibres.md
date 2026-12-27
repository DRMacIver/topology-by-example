---
name: 'A path component meets all the moving fibres'
kind: general
concerns: {properties: [path-connected, connected]}
status: lean
lean: TopologyByExample.exists_joinedIn_of_locally_movesFibres
---
## Statement

Let $G\subseteq P\times X$ and let $A\subseteq P$ be connected.
For each $a\in A$ suppose there is a path connected set $D\subseteq P$
containing a neighbourhood of $a$ in $A$. Suppose homeomorphisms
$H_b:X\to X$ for $b\in D$ carry a fixed $S=S_D\subseteq X$ onto $G_b=\{x:(b,x)\in G\}$. Assume that both $H_b(x)$
and $H_b^{-1}(x)$ are jointly continuous there. Every path component of $G$
meeting one fibre over $A$ meets all of them.

## Proof

For $b,d\in D$ follow a path $p$ from $b$ to $d$ in $D$.
The point $(b,x)$ with $x\in G_b$ travels along
$t\mapsto(p(t),H_{p(t)}(H_b^{-1}(x)))$. Thus the set of path
components of $G$ meeting the fibre is locally constant on $A$.
It is constant by connectedness. $\blacksquare$
