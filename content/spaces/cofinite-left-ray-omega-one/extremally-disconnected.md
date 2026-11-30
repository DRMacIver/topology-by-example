---
value: false
status: lean
lean: TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
---
Each finite ordinal $n$ is isolated: $\{n\} = [0, n] \setminus \{0, \dots, n - 1\}$. So the set $E$ of
even finite ordinals is open. Let $\beta < \omega_1$ be an upper bound of the finite ordinals. Every
neighbourhood of $\beta$ contains $[0, \beta] \setminus F$ for a finite set $F$, hence points of $E$;
so $\beta$ lies in the closure of $E$. If the closure of $E$ were open, it would contain some
$[0, \beta] \setminus F$ with $F$ finite, and so an odd finite ordinal $m$. But $\{m\}$ is an open set
containing $m$ and missing $E$, so $m$ is not in the closure of $E$. Hence the closure of the open set
$E$ is not open. $\blacksquare$
