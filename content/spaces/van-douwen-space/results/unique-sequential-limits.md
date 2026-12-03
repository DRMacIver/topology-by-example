---
name: Unique sequential limits
status: lean
lean: TopologyByExample.VanDouwen.unique_sequential_limits
---
## Statement

If a sequence in $X$ converges to $x$ and to $y$, then $x=y$.

## Proof

If the sequence has finite range $R$, convergence to $x$ and the
[T₁](../t1.md) axiom imply that it is eventually equal to $x$: the complement
of the finite closed set $R\setminus\{x\}$ is a neighbourhood of $x$.
An eventually constant sequence can converge only to its eventual value
in a T₁ space. Hence $y=x$.

Suppose instead that the range is infinite. Maximality gives
$A\in\mathcal A$ meeting the range infinitely. Any limit $z$ must equal
$L(A)$. Otherwise
$K=(A\setminus\{z\})\cup\{L(A)\}$ is closed and avoids $z$, so all
sufficiently late terms lie outside $K$. Every term in $A$ after that
point must equal $z$. Thus the range meets $A$ in only finitely many
points, a contradiction. Applying this to $x$ and $y$ proves equality.
$\blacksquare$
