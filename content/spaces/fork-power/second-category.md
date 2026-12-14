---
value: false
status: lean
lean: TopologyByExample.ForkPower.meagre
lean_proof: "fun h => h TopologyByExample.ForkPower.meagre"
---
For each $n$, let $G_n$ be the set of points taking the value $b$ at $n$ or more coordinates. It is open: a point of $G_n$ with the value $b$ at $\alpha_1, \dots, \alpha_n$ has all points agreeing with it there inside $G_n$. It is dense: a basic open set about $x$ constrains only countably many coordinates, and setting $n$ further coordinates of $x$ to $b$ gives a point of $G_n$ inside it. No point lies in every $G_n$, since each point differs from $a$ at only finitely many coordinates. So the space is the union of the nowhere dense closed sets $X \setminus G_n$, and it is meagre in itself. $\blacksquare$
