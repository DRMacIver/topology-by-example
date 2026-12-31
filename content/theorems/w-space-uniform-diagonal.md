---
name: Uniform control near a closed cofinal set of diagonal points
kind: general
concerns: {properties: [w-space, regular, linearly-orderable, separable]}
status: lean
lean: TopologyByExample.ChartWGroup.reflect_diagonal
---
## Statement

Let $L$ be a nonempty linear order without a greatest element, with
the [order topology](../properties/linearly-orderable.md). Suppose
each nonempty set bounded above has a supremum, every countable set
is bounded above, and there is a dense $D\subseteq L$ with
$D\cap(-\infty,b)$ countable for every $b$.

Let $T$ be [separable](../properties/separable.md) and $Y$ a
[regular](../properties/regular.md) [$W$-space](../properties/w-space.md).
Suppose $f:L\times L\times T\to Y$ is continuous and $f(x,x,t)=y$
for every $x,t$. There exists a closed cofinal $C\subseteq L$ such
that for every $c\in C$ and neighbourhood $U$ of $y$ there is $b<c$
with
$$
f\bigl((b,c)\times(b,c)\times T\bigr)\subseteq U.
$$

## Proof

Take a countable dense $E\subseteq T$ and set $M=D\times D\times E$.
For $m=(x,z,t)\in M$ let $\lambda(m)=\min(x,z)$ and
$\rho(m)=\max(x,z)$. There are only countably many $m$ of bounded
$\rho$-rank.

For each $t\in E$ and open neighbourhood $V$ of $y$, the inverse
image of $V$ under $f(-,-,t)$ contains a
[final square](long-order-final-square.md). For fixed $V$ we may take
one square working for all $t\in E$, since countable sets are bounded above. Thus $f|_M$ converges to $y$
along $\lambda$. Apply [reflection of convergence](w-space-convergence-on-initial-segments.md).

For $c\in C$ and a neighbourhood $U$ of $y$, choose a closed
neighbourhood $W\subseteq U$ by regularity. Reflection gives $b<c$
so that all points of $M$ in the displayed open box map into $W$.
They are dense there, so by continuity the whole box maps into $W$. $\blacksquare$
