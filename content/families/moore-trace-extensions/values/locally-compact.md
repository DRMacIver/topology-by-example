---
property: locally-compact
when: [local]
value: true
status: lean
lean: instance
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.6, p. 154'
---
Given $x\in X$ and $B^k$ containing $x$, choose a compact
neighbourhood $K$ in $X$ and $C\in\mathcal B$ with
$x\in C\subseteq K\subseteq B$. Choose $m$ with $C^m\subseteq B^k$.
Then $K\cup C^m$ is [compact](../results/piece.md)
and lies in $B^k$. At an integer use its singleton. $\blacksquare$
