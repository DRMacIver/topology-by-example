---
value: true
status: lean
lean: instance
---
## Proof

For $x$ in the space and a countable ordinal $\beta$, let $C(x, \beta)$ be the set of points agreeing with $x$ at every $\alpha \le \beta$; every neighbourhood of $x$ contains some $C(x, \beta)$, as in the proof that the space is a [P-space](p-space.md). For $\alpha < \omega_1$ and $z \in \mathbb{Z}$, write $z e_\alpha$ for the function with value $z$ at $\alpha$ and $0$ elsewhere.

Let $\mathcal{U}$ be an open cover. We show by induction on $n$ that for every point $x$, countably many members of $\mathcal{U}$ cover all points $x + t$ with $t$ supported on at most $n$ ordinals. For $n = 0$ one member containing $x$ suffices. For the step, choose $U \in \mathcal{U}$ containing $x$ and $\beta$ with $C(x, \beta) \subseteq U$. If $t$ vanishes on $[0, \beta]$, then $x + t \in U$. Otherwise $t(\alpha) \ne 0$ for some $\alpha \le \beta$, and $x + t = (x + t(\alpha) e_\alpha) + t'$ with $t' = t - t(\alpha) e_\alpha$ supported on at most $n$ ordinals. By induction, for each of the countably many pairs $(\alpha, z)$ with $\alpha \le \beta$ and $z \in \mathbb{Z}$, countably many members cover the points $x + z e_\alpha + t'$ with $t'$ supported on at most $n$ ordinals. Together with $U$, these countably many members do what is required. Taking $x = 0$ and the union over all $n$ gives a countable subcover. $\blacksquare$
