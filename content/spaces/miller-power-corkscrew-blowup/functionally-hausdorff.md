---
value: false
status: lean
lean: TopologyByExample.MillerPowerCorkscrewBlowUp.not_functionallyHausdorffSpace
lean_proof: TopologyByExample.MillerPowerCorkscrewBlowUp.not_functionallyHausdorffSpace required_pos_ch
---
## Proof

It suffices to show that every continuous $f:K\to\mathbb R$ agrees at the two ends, since $K$ embeds into the fibre of $X(D)$. If the values differed, rescaling $f$ would give $f(a^+)=0$ and $f(a^-)=1$. Choose levels $N>M$ on which $f<1/4$ and $f>3/4$, respectively. Choose $\varepsilon>0$ with $(N-M)\varepsilon<1/2$.

Suppose $f\le c$ on the anti-diagonal above an open interval $I$ in one level. The gluing gives the same bound one level down at the coordinates of $C\cap I$, where $C$ is either $A$ or $B$. At each such coordinate $x$, continuity gives a square $[x,x+1/n)\times[-x,-x+1/n)$ on which $f<c+\varepsilon$. Since $C\cap I$ is non-meagre, for some fixed $n$ the coordinates with such a square are dense in a nonempty open subinterval $J\subseteq I$. For $y\in J$, every square neighbourhood of $(y,-y)$ meets one of these squares. Indeed, choose such an $x<y$ sufficiently close to $y$ and use the point $(y,-x)$. Thus $f(y,-y)\le c+\varepsilon$ in the lower level.

Starting in level $N$ and repeating this argument $N-M$ times yields a nonempty interval in level $M$ where $f\le 1/4+(N-M)\varepsilon<3/4$. This contradicts the choice of $M$. $\blacksquare$
