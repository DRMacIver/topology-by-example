---
name: Adjoining isolated points and a strict unit at a closed point
kind: general
concerns: {properties: [h-space, has-closed-point]}
status: lean
lean: TopologyByExample.UnitTips.hSpace
---
## Statement

For a space $C$ with a chosen point $p$, form $X(C,p)$ by adjoining
an isolated point $t_\alpha$ for each countable ordinal $\alpha$ and
one more point $e$. Put $T=\{t_\alpha:\alpha<\omega_1\}$. A set $U$
is open if its trace on $C$ is open, it contains all of $T$ whenever
$p\in U$, and it contains a tail of $T$ whenever it meets $C\cup\{e\}$.
These conditions hold for the empty set and the whole space. They pass to
unions and finite intersections, since finitely many tails have a common tail.

If $\{p\}$ is closed in $C$, then $X(C,p)$ admits an
[H-space structure](../properties/h-space.md).

## Proof

Use the commutative operation with unit $e$ given by
$$
xy=p,\qquad t_\alpha t_\beta=t_{\min(\alpha,\beta)},\qquad
t_\alpha x=
\begin{cases}
p & x=p,\\
t_\alpha & x\ne p
\end{cases}
\quad (x,y\in C).
$$
For joint continuity it suffices by commutativity to check the
following cases.

* When neither factor is $e$ and the product is $p$, both factors
  belong to the open complement of $\{e\}$. Its square maps into
  $\{p\}\cup T$, contained in every neighbourhood of $p$.
* A pair of isolated points is isolated. If one factor is $t_\alpha$
  and the other lies in $(C\setminus\{p\})\cup\{e\}$, take the
  neighbourhoods $\{t_\alpha\}$ and
  $(C\setminus\{p\})\cup\{e\}\cup\{t_\beta:\beta\ge\alpha\}$.
  The latter is open because $\{p\}$ is closed in $C$.
  Every such product equals $t_\alpha$.
* At $(e,x)$ with $x\in C\cup\{e\}$ take an open neighbourhood $U$ of
  $x$. Then $\{e\}\cup(U\cap T)$ is an open neighbourhood of $e$.
  Its product with $U$ lies in $U$, since multiplying by a point of
  $T$ gives one of the two factors.

Both unit laws hold strictly, so constant homotopies suffice. $\blacksquare$
