---
value: false
status: lean
lean: TopologyByExample.SeparableLevels.not_regularSpace
---
## Proof

Let $x$ be the ordinary point of label $u$ at level $(0,0)$ and $i$ the coordinate for $(u,u)$
at this level. The set $U$ of points at which $i$ is defined and equal to $1$ is an open
neighbourhood of $x$. We show that no open set $V$ with $x\in V$ has its closure inside $U$.

Take $V$ open with $x\in V$, and a basic open set $B\subseteq V$ containing $x$, prescribing
bits $p$ on a finite set $F$ of coordinates. Let $w$ be a boundary point at level $(0,0)$ whose
bits above $(0,0)$ agree with $p$ on the coordinates of $F$ above $(0,0)$. Such a point exists
because the boundary points at level $(0,0)$ realise every finite prescription above it.
The point $w$ lies in the closure of $B$. A basic open set around $w$ prescribes only
coordinates above $(0,0)$, since every bit at level $(0,0)$ is undefined at $w$, and it agrees
with $p$ on the coordinates it shares with $F$. By independence of the columns, some ordinary
point of level $(0,0)$ realises the union of the two prescriptions, since no bit is forced to
vanish at the lowest level. This ordinary point lies in $B$ and in the given
basic open set.

However $w\notin U$, because the coordinate $i$ is undefined at $w$. So the closure of $V$ is
not contained in $U$. $\blacksquare$
