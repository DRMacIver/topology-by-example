---
value: true
status: lean
lean: TopologyByExample.UnitPseudocircle.hSpace
---
Give $X$ a commutative multiplication with unit $e$. For $x,y\in C$
and $\alpha,\beta<\omega_1$ put
$$
xy=a_0,\qquad
t_\alpha t_\beta=t_{\min(\alpha,\beta)},\qquad
t_\alpha x=
\begin{cases}
a_0 & x=a_0,\\
t_\alpha & x\ne a_0.
\end{cases}
$$
To check joint continuity, consider the following cases up to symmetry.

* If the product is $a_0$ and neither factor is $e$, take the open
  neighbourhood $X\setminus\{e\}$ of each factor. Their products all
  lie in $\{a_0\}\cup T$, which is contained in every neighbourhood
  of $a_0$.
* A pair in $T\times T$ is isolated. If one factor is $t_\alpha$ and
  the other lies in $(C\setminus\{a_0\})\cup\{e\}$, take
  $\{t_\alpha\}$ and the open set obtained from $X$ by removing $a_0$
  and the $t_\beta$ with $\beta<\alpha$. All products equal $t_\alpha$.
* At $(e,x)$ with $x\in C\cup\{e\}$, let $U$ be an open neighbourhood
  of $x$. Then $\{e\}\cup(U\cap T)$ is an open neighbourhood of $e$.
  Its product with $U$ lies in $U$, since each such product equals
  one of its factors and multiplication by $e$ fixes the other factor.

Both unit laws hold exactly, so the required homotopies are constant
in time. $\blacksquare$
