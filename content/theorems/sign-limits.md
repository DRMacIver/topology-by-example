---
name: An ultrafilter operation separating positive and negative values
kind: general
concerns: {properties: [connected, zero-set-f-space]}
status: lean
lean: TopologyByExample.SignLimits.exists_data
---
## Statement

There are a set $J$ of size at most $\aleph_1$, a
[free ultrafilter](../glossary/filter-and-ultrafilter.md) $D$ on $J$,
a set $X$ of size at most $2^{\aleph_1}$ and an operation
$L:X^J\to X$ with the following properties. Say that a function $f$
from $X$ to a Hausdorff space *preserves limits* if
$$
\lim_D f(x_i)=f(L((x_i)_{i\in J}))
$$
for every family $(x_i)$ in $X$. This means that for each neighbourhood
of the value on the right, the set of indices $i$ with $f(x_i)$ in that
neighbourhood belongs to $D$.

* Every function to the discrete two-point space preserving limits is constant.
* Some real function preserving limits is nonconstant.
* For each real function $f$ preserving limits there is a real function
  $g$ preserving limits which equals $1$ where $f>0$ and $-1$ where $f<0$.

## Proof

Write $\Omega=\omega_1$ for the
[first uncountable ordinal](../glossary/ordinal-and-cofinality.md),
$\lambda=2^{\aleph_1}$ and $I=[0,1]$. Take
$J$ to consist of the pairs $(s,n)$ where $s$ is a finite subset of
$\Omega$ and $n$ is a natural number. Choose $D$ containing all tails
for the product order. The second coordinate tends to infinity, so
$D$ is free. Use ordinary $D$-limits on $I$, which exist and are unique
by compactness and the Hausdorff property. A function on $I$ preserving
limits is continuous. Indeed, a point in the closure of the inverse
image of a closed set is a limit of a sequence in that inverse image.
Read the sequence at $(s,n)$ by its $n$th term. The point maps into
the closed set by preservation of limits. In particular a binary
function on $I$ preserving limits is constant.

*Adding one coordinate.* Suppose $Y$ has size at most $\lambda$
and an operation $M:Y^J\to Y$. Let $F$ be the family of all real functions
on $Y$ preserving limits. Call a vector $v\in I^F$ *admissible* at $y$ when
$v_f=1$ if $f(y)>0$ and $v_f=0$ if $f(y)<0$. Take one initial vector
at each $y$ by choosing $0$ at all unconstrained entries. Close these
vectors under line segments and coordinatewise $D$-limits to form $T$.

Then $|T|\le\lambda$. Each expression formed by these operations is
a tree with no infinite branch. A node is labelled by a point of $Y$, a segment
parameter in $I$ or the limit operation, and has respectively zero,
two or $|J|$ children. Its address is a finite list of child indices.
There are at most $\aleph_1$ addresses, so there are at most
$\lambda^{\aleph_1}=\lambda$ trees.

Let $Y'$ consist of the pairs $(y,v)$ with $v\in T$ admissible at $y$.
Take limits on $Y'$ by $M$ on the first coordinate and ordinary
coordinatewise limits on the second. Admissibility is preserved,
since whenever $f$ has positive or negative value at the limit the
same strict inequality holds on a member of $D$. The new coordinate
$2v_f-1$ thus gives the required sign function for the lift of $f$.
The projection onto $Y$ is surjective and commutes with taking limits.

Any binary function preserving limits on $Y'$ is constant on each
fibre. Join two labels over $y$ by the segment $v(t)$, $t\in I$.
The restriction along $t\mapsto(y,v(t))$ preserves limits. Indeed
the family $(y,v(t_i))$ has the same designated limit as the constant
family at $(y,v(\lim_D t_i))$. The interval argument applies.

*Iteration.* Start at $X_0=I$. Use the extension above at each
successor stage. At a limit stage $\delta\le\omega_1$ take the set of
all compatible tuples of earlier points, with limits coordinatewise.
All projections are surjective by successive lifting. Each stage has
size at most $\lambda$ since $\lambda^{\aleph_1}=\lambda$. Set
$X=X_{\omega_1}$. The first projection is a nonconstant real function
preserving limits.

At every limit stage a binary function preserving limits factors
through an earlier projection. Otherwise for $i=(s,n)$ choose a pair
of points labelled $0$ and $1$ respectively which agree through
the largest ordinal in $s\cap\delta$, using stage $0$ if it is empty.
At every fixed earlier stage the two projected families agree on
a member of $D$, so their designated limits coincide in every
coordinate. This contradicts their distinct labels. Here all the
operations respect equality on a member of $D$, by their construction.

When a function preserving limits factors through a projection, its
factor also preserves limits. Lift any family along the surjection
and use that the operation commutes with projection. Induction now
gives constancy of binary functions, by the fibre argument at successors
and factorisation at limits.

For a real function $f$ preserving limits on $X$ and any $\varepsilon>0$,
some earlier stage forces $|f(x)-f(y)|<\varepsilon$ whenever $x,y$
agree there. Otherwise use the same pairs with values differing by
at least $\varepsilon$, contradicting their common limit. The bounds
for $\varepsilon=1/(n+1)$ have a common countable ordinal upper bound.
Thus $f$ factors at that stage and the very next stage gives a sign
separator. Pull it back to $X$. $\blacksquare$
