---
value: true
status: lean
lean: TopologyByExample.LowerTubes.powerfullyLindelof
---
Give $Y=E\times\mathbb N$ the ordinary product topology with
$\mathbb N$ discrete. Every neighbourhood in $X$ of $s(x,n)=(x,n+1)$
contains an ordinary neighbourhood of $(x,n)$ in $Y$.

Given an open cover of $X^{\mathbb N}$, take the interiors of its
members in $Y^{\mathbb N}$. These interiors cover. Indeed, for a
sequence $z$ choose a cover member containing $s\circ z$. A basic
neighbourhood of $s\circ z$ inside this member restricts only finitely
many coordinates. Applying the observation in each of these coordinates
gives an ordinary product neighbourhood of $z$ inside the member.

Now $Y^{\mathbb N}$ is second countable. A countable subcover by these
interiors gives one by the original members. $\blacksquare$
