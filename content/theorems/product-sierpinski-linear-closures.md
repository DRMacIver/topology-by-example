---
name: Recognising the Sierpiński levels from linearly ordered closures
kind: general
concerns:
  properties: [t0, alexandrov, connected, has-closed-point, rigid,
    finite-homeomorphism-group, abelian-homeomorphism-group]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.vertical_action
---
## Statement

Let $X$ be a connected [Alexandrov](../properties/alexandrov.md)
[T₀](../properties/t0.md) space. Write $x\le y$ if
$y\in\overline{\{x\}}$. Suppose some point has no closed point
in its closure, and the closure of every such point is linearly
ordered by $\le$.

Every homeomorphism of $X\times S$, where $S$ is the Sierpiński
space, is $f\times\mathrm{id}_S$ for some homeomorphism $f$ of $X$.

## Proof

Write $0<1$ in $S$, so that $\{0\}$ is open and $\{1\}$ closed.
Let $U$ be the set of points in $X$ with no closed specialisation.
The corresponding set in the product is $U\times S$.
For $x\in U$ there is some $y>x$ since $x$ is not closed. The
closure of $(x,1)$ is a chain, whereas the closure of $(x,0)$
contains the incomparable points $(x,1)$ and $(y,0)$. Thus a
homeomorphism $e$ preserves the second coordinate over $U$.

Let $A$ consist of the $x\in X$ for which $e$ preserves the
second coordinate at both $(x,0)$ and $(x,1)$. For $x\in A$
the two images agree in the first coordinate. Otherwise their
order interval would contain the other corners of a rectangle,
but the original interval contains just the two endpoints.

Suppose $x\le y$ and one of $x,y$ belongs to $A$. From
$(x,i)\le(y,i)$ for $i=0,1$, and the equality of the first
coordinates on the known pair, the first coordinate of $e(x,1)$
is at most that of $e(y,0)$. Yet $(x,1)\not\le(y,0)$, so
$e(x,1)$ must be at level $1$ and $e(y,0)$ at level $0$. The
two inequalities on equal levels now give $x,y\in A$.

Thus $A$ is both upward and downward closed, hence clopen.
It contains $U$, so connectedness gives $A=X$. The restriction
to either level gives the same homeomorphism $f$ of $X$.
$\blacksquare$
