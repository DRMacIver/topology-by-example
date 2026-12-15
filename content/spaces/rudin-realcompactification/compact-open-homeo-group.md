---
value: false
status: lean
lean: TopologyByExample.RudinRealcompactification.not_compactOpenHomeoGroup
---
Compact sets are finite, since the space is a $T_1$ P-space. Let $x(1) = \omega_1$ and $x(n) = \omega_2$ for $n \ge 2$. Given a basic neighbourhood $(a, x]$, put $\beta = a(2) + \omega_1$, and let $y$ agree with $x$ except that $y(2) = \beta$. The clopen boxes $U = \{z \le x : z(n) > \beta \text{ for } n \ge 2\}$ and $W = \{w \le y : a(2) < w(2) \text{ and } w(n) > \beta \text{ for } n \ge 3\}$ are disjoint, and every point of $W$ has $w(2) = \beta$, because $\beta$ is the only ordinal of uncountable cofinality in $(a(2), \beta]$. Shifting the coordinates $n \ge 2$ up by one and inserting $\beta$ in coordinate $2$ maps $U$ homeomorphically onto $W$, so swapping $U$ and $W$ gives a homeomorphism sending $x$ to $y$, a point of $(a, x]$ different from $x$. Hence every neighbourhood of a point of the orbit of $x$ meets the orbit in infinitely many points, so the orbit escapes every compact set; in a totally separated space this makes inversion discontinuous in the compact-open topology. $\blacksquare$
