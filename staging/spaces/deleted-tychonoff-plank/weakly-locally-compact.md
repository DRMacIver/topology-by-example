---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
---
We show that every point $p$ of $D$ has a compact neighbourhood in $D$.

*Case $p = (x, k)$ with $x$ a countable ordinal.* The set $[0, x]$ is
[compact](../omega-one/results/closed-initial-segments-compact.md) and
[open](../omega-one/results/closed-initial-segments-open.md) in $\omega_1$, hence compact and open
in $[0, \omega_1]$, in which $\omega_1$ is an open subspace. The space $[0, \omega]$ is compact, as a
convergent sequence together with its limit. So $K = [0, x] \times [0, \omega]$ is compact and open
in $T$; it misses the corner, so it lies in $D$, and it is a compact neighbourhood of $p$ in $D$.

*Case $p = (\omega_1, n)$ with $n$ a natural number.* The set $K = [0, \omega_1] \times \{n\}$ is
compact, as a copy of the compact space $[0, \omega_1]$, and open in $T$, since $n$ is isolated in
$[0, \omega]$. It misses the corner, so it is a compact neighbourhood of $p$ in $D$. $\blacksquare$
