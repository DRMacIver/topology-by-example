---
name: Vanishing of higher homology over a common open set and finitely many closed points
kind: general
concerns:
  properties: [aspherical, torsion-free-homology]
status: lean
lean: TopologyByExample.higher_homology_common
---
## Statement

Let $f\colon E\to X$ be continuous, and suppose $X\setminus O$
consists of finitely many closed points. Suppose
$H_j(f^{-1}(S);\mathbb Z)=0$ for all $j\ge 1$ whenever $S$ is
$O$ or is obtained from $O$ by adding one point.

Then $H_n(E;\mathbb Z)=0$ for all $n\ge 2$.

## Proof

Fix $n\ge 2$. We show that $H_n(f^{-1}(O\cup D);\mathbb Z)=0$
by induction on the size of $D\subseteq X\setminus O$. The case
$D=\varnothing$ holds by assumption. To add a point $x\notin O\cup D$,
consider the open sets
$$
U=f^{-1}(O\cup D),\qquad V=f^{-1}(O\cup\{x\}).
$$
Indeed, the sets whose inverse images we take each omit only
finitely many closed points. In the Mayer–Vietoris exact sequence
$$
H_n(U)\oplus H_n(V)\longrightarrow H_n(U\cup V)
\longrightarrow H_{n-1}(U\cap V)
$$
with integral coefficients, the first group vanishes by induction
and hypothesis. The last vanishes because $U\cap V=f^{-1}(O)$
and $n-1>0$. Thus the middle group vanishes, completing the
induction. Take $D=X\setminus O$. $\blacksquare$
