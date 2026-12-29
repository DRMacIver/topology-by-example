---
name: Continuous selection on a compact interval
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.ArcAvoidance.selection
---
## Statement

Let $Y$ be a topological space and $R$ an open subset of
$\mathbb R\times Y$. Suppose every section
$R_t=\{y:(t,y)\in R\}$ is nonempty and
[path connected](../properties/path-connected.md).
For any closed bounded interval $[a,b]$ there is a continuous
$f\colon\mathbb R\to Y$ with $f(t)\in R_t$ for $a\le t\le b$.

## Proof

Call $x\in[a,b]$ reachable if there is such a choice up to $x$.
The point $a$ is reachable by a constant choice. Each parameter
has a neighbourhood interval $J$ on which some fixed $c$ is
an allowed choice, by openness.

Let $x<y$ lie in $J\cap[a,b]$. Reachability of $y$ implies that
of $x$. Conversely, take a continuous choice $f$ up to $x$
and a path in $R_x$ from $f(x)$ to $c$. Its image is compact.
By the tube lemma this same path lies in every $R_t$ for $t$
sufficiently close to $x$. Follow $f$ up to $x$, traverse the
path on a short interval $[x,x+\delta]$ with $x+\delta<y$,
then use $c$ thereafter. This proves reachability of $y$.

Reachability is thus locally constant and holds throughout
$[a,b]$ by connectedness. $\blacksquare$
