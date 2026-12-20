---
value: true
status: lean
lean: instance
---
Fix $y$ in a [basic neighbourhood](index.md) $B(x,\varepsilon)$
and take a matching of bound $r<\varepsilon$ from $x$ to $y$.
For a particle at position $p$ matched to one at position $q$,
use at time $t$ the position
$$
p_t(s)=
\begin{cases}
q(s)&s<t,\\
p(s)&s\ge t.
\end{cases}
$$
At the same time interpolate the two labels linearly, keeping the
original live particles live. Compatibility is preserved because
the same cut is used for every particle. Each position stays within
$r$ of its start and moves by at most $|t-u|$ between times $t$ and
$u$. Only finitely many labels change, each by at most $r|t-u|$
between those times. This gives a continuous path in the neighbourhood.

At its endpoint it remains only to freeze some particles and add
frozen particles. This is a [path between comparable configurations](path-connected.md)
using just that endpoint and $y$. Thus every point in the neighbourhood
can be joined to $x$ within it. $\blacksquare$
