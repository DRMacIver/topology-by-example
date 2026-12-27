---
name: Logarithms for a connected family moving a subcontinuum
status: lean
lean: TopologyByExample.PseudoArcConstruction.LocalFold.log_family
---
## Statement

Take a [local fold](local-fold.md) in $B\subseteq P$ at scales
$0<\delta\le\eta$. Use the [field $W$ and component $D$](fold-winding.md)
of the folded chart. Let $T$ be connected and
$H:T\times P\to P$ continuous. Write $H_b(s)=H(b,s)$ and suppose
that $d(s,t)<\delta$ implies $d(H_b(s),H_b(t))<\eta$ for every
$b\in T$. If $d(H_c(s),t)\ge\eta$ for some $c\in T$ and all
$s,t\in B$, then for every $b\in T$ the function
$$
(s,t)\longmapsto W(H_b(s),H_b(t))
$$
has a continuous logarithm on $D$.

## Proof

A pair $(s,t)\in D$ has $|u(s)-u(t)|\le5a$, since truncating at
$a$ changes each of the two values by a number in $[0,a]$ and
the truncated values differ by at most $4a$. Thus $d(s,t)<\delta$.

On the whole pseudo-arc the formulas for the fold imply
$$
v(x)=1-a\ \Longrightarrow\ u(x)=1-a,\qquad
v(y)=2-3a\ \Longrightarrow\ u(y)=a.
$$
Hence $W(x,y)=0$ implies $d(x,q)<\delta$ and $d(y,p)<\delta$,
where $p,q$ are the chosen ends of the chart. Since
$d(p,q)>3\eta$, this forces $d(x,y)>\eta$. The displayed family
therefore never vanishes on $D$.

At $c$ even its imaginary part never vanishes, since this would
put $H_c(t)$ at distance less than $\delta$ from $p\in B$. The
principal logarithm works at $c$. The component $D$ is compact,
so [existence of logarithms passes through the family](../../../theorems/continuous-logarithms-in-connected-families.md).
$\blacksquare$
