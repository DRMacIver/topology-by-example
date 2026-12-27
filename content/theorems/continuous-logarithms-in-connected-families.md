---
name: Continuous logarithms in connected families
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.HasContinuousLog.slice
---
## Statement

Let $X$ be [connected](../properties/connected.md), let $Y$ be
[compact](../properties/compact.md), and let
$f:X\times Y\to\mathbb C\setminus\{0\}$ be continuous. If one
section $f(a,\cdot)$ has a continuous logarithm, so does every
section $f(x,\cdot)$. A continuous logarithm of $u$ is a continuous
complex function $v$ on the same space with $\exp v=u$.

## Proof

Fix $x_0\in X$. The ratio $f(x,y)/f(x_0,y)$ is $1$ on
$\{x_0\}\times Y$. By compactness of $Y$ there is a neighbourhood
$U$ of $x_0$ on which, simultaneously for all $y$, the ratio has
positive real part. Indeed, take a finite cover of the slice by
open rectangles where this holds and intersect their first factors.

The principal logarithm of the ratio is continuous on $U\times Y$.
Adding its section at $x$ to a logarithm at $x_0$ gives a logarithm
at $x$. Subtracting takes a logarithm at $x$ back to one at $x_0$.
Thus the set of parameters admitting logarithms is clopen. It
contains $a$, so connectedness gives the result. $\blacksquare$
