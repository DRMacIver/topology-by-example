---
name: The coarse topology of a rich colouring
order: 6
status: lean
lean: TopologyByExample.PeriodicMotion.Space.coarse_topology
---
## Statement

Let $c$ be a [rich colouring](../index.md) of $X$. In its coarse topology $X$ is
Hausdorff and every motion is continuous. If $g\ne 1$ is a motion and $U,U'$ are nonempty
open sets, then $\overline U\cap\overline{U'}$ contains infinitely many points
$x$ with $gx\ne x$.

## Proof

*The sets $N_F(x)$ are open.* Let $y\in N_F(x)$. If $g\in F$ and $c_1(gx)\ne 2$,
then $c_1(gy)=c_1(gx)\ne 2$, so $c_1(gz)=c_1(gx)$ for all $z\in N_F(y)$. Hence
$N_F(y)\subseteq N_F(x)$.

*Motions are continuous.* If $g$ is a motion and $z\in N_{Fg}(x)$, where
$Fg=\{fg:f\in F\}$, then $gz\in N_F(gx)$.

*The topology is Hausdorff.* Let $x\ne y$. There are points $x',y'$ with colours
$(0,0)$ and $(1,0)$. By [double transitivity](double-transitivity.md) some motion $g$ has
$gx=x'$ and $gy=y'$. The open sets $N_{\{g\}}(x)$ and $N_{\{g\}}(y)$ are disjoint,
since $c_1(gz)$ is $0$ on the first and $1$ on the second.

*Closures meet.* Let $N_F(x)\subseteq U$ and $N_{F'}(x')\subseteq U'$. Richness gives
infinitely many points $z$ with $c_1(hz)=2$ for all $h\in F\cup F'\cup\{1,g\}$,
$c_2(z)=0$ and $c_2(gz)=1$. Then $gz\ne z$. We show that
$z\in\overline{N_F(x)}$. The argument for $N_{F'}(x')$ is the same. Let $E$ be a finite set of motions.
There is a point $w$ with $c(hw)=c(hx)$ for $h\in F$ and $c(hw)=c(hz)$ for
$h\in E\setminus F$. Then $w\in N_F(x)$. Moreover $w\in N_E(z)$, because for
$h\in E\cap F$ we have $c_1(hz)=2$ and the definition of $N_E(z)$ imposes no condition at $h$.
$\blacksquare$
