---
value: false
status: lean
lean: TopologyByExample.HomotopyMore.longLine
---
Every countable set is bounded above, there is no last point, and every nonempty set bounded above has a supremum. It follows that countably many closed sets unbounded above have common points arbitrarily high. Indeed, start above any prescribed point and at each step choose a larger point in each set, then take an upper bound for all the choices as the next term. The supremum of the terms belongs to every set since the points chosen in each converge to it.

Suppose $F(t,x)$ contracts the identity to $a$. Take a countable dense set of times $D$. For each $t\in D$ for which some set $\{x:F(t,x)\le b_t\}$ is unbounded above, choose one such closed set. Let $c$ bound $a$ and all the chosen $b_t$ from above, and choose $c<d<e$. At each remaining time in $D$ the set $\{x:F(t,x)\le e\}$ is bounded above. Choose a common point $x$ of the selected closed sets above $e$ and above all these latter bounds. Then $F(t,x)$ avoids $(c,e)$ for $t\in D$, hence for all times by continuity. But the path from $x$ to $a$ must pass through $d$. $\blacksquare$
