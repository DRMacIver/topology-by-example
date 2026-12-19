---
value: true
status: lean
lean: TopologyByExample.UnitPseudocircle.fixedPoint
---
Write $x\ge y$ if every open neighbourhood of $y$ contains $x$.
On $C$ this is the [pseudocircle order](../pseudocircle/index.md),
since any upper set in $C$ becomes open in $X$ on adjoining all of $T$.
Each $t_\alpha$ lies above $a_0$ and no other point of $C\cup\{e\}$.
Indeed $X\setminus(\{a_0\}\cup\{t_\beta:\beta\le\alpha\})$ is open.
The $t_\alpha$ are maximal since they are isolated, and $e$ is
incomparable with every other point since $X\setminus\{e\}$ and
$\{e\}\cup T$ are open and each individual $t_\alpha$ can be omitted
from a neighbourhood of $e$.

Suppose a continuous self-map $f$ has no fixed point. It preserves the
order, so $x\ge f(x)$ would give a descending orbit. Every descending
chain stabilises, which would yield a fixed point. In particular
$f(a_0)\ne a_0$. If $f(t_\alpha)=t_\beta$, then $t_\beta\ge f(a_0)$
forces $f(a_0)=t_\beta$. Now $f(t_\beta)\ge t_\beta$, contradicting
maximality and the absence of fixed points.

Thus $f(T)\subseteq C\cup\{e\}$. For each $x$ in this finite set there
is an open neighbourhood of $f(x)$ omitting $x$, since $x\not\ge f(x)$.
Its inverse image contains $x$ and hence a tail of $T$. On the common
tail the map $f$ omits every point of $C\cup\{e\}$, a contradiction.
$\blacksquare$
