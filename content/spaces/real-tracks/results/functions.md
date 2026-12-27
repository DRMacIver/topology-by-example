---
name: Continuous maps into T₁ spaces
order: 1
status: lean
lean: TopologyByExample.RealTracks.functions
---
## Statement

Define $\pi(r_x)=x$ and $\pi(v_{t,b})=t(b)$. A map $g$ from the
space of tracks to a $T_1$ space is continuous if and only if
$g=f\circ\pi$ for a continuous map $f$ on the ordinary real line.

## Proof

*Continuity of $f\circ\pi$ for continuous $f$.*
The inverse image under $\pi$ of an open set restricts to an open set
on each track and contains the root of every vertex it contains.
Thus $\pi$ is continuous, so every such composite is continuous.

*Factorisation of continuous $g$.*
Each vertex $v_{t,b}$ belongs to the
closure of $\{r_{t(b)}\}$. Since singletons in the target are closed,
$g(v_{t,b})=g(r_{t(b)})$. Hence $g=f\circ\pi$ for $f(x)=g(r_x)$.

To show that $f$ is continuous, let $F$ be closed in the target and
take $x_n\to x$ with $f(x_n)\in F$ for all $n$. Put $t(n)=x_n$ and
$t(p)=x$. This gives a track since the ultrafilter contains every
cofinite set. The closed set $g^{-1}(F)$ contains all the $v_{t,n}$
and therefore $v_{t,p}$, by density of $\mathbb N$ in $B$.
Thus $f(x)\in F$. Sequential closedness in the real line is
closedness, as required. $\blacksquare$
