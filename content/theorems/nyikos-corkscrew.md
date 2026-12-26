---
name: From a pair of points to a space with only constant real functions
kind: general
status: lean
lean: TopologyByExample.Nyikos.rigid_from_pair
concerns:
  properties: [regular-hausdorff, first-countable, separable, strongly-connected]
---
## Statement

Let $Z$ be a [regular Hausdorff](../properties/regular-hausdorff.md),
[first countable](../properties/first-countable.md),
[separable](../properties/separable.md) space of
[weight](nyikos-weight.md) less than $\mathfrak c$. Suppose there are
distinct $a,b\in Z$ with $f(a)=f(b)$ for every continuous $f:Z\to\mathbb R$.
Then $Z$ embeds in a regular Hausdorff first countable separable space
of weight less than $\mathfrak c$ on which
[every continuous real function is constant](../properties/strongly-connected.md).

## Proof

*The sequences.* Take all sequences $x=(x_i)_{i\in\mathbb N}$ in
$Z$ that are eventually $a$. Let $s(x)$ be the largest $i$ with
$x_i=b$, or $0$ if there is none. On this set $L$ take as basic
neighbourhoods at $x$ the sets
$$
B(s(x),U)=\{y\in L:y_i\in U_i\text{ for all }i\ge s(x)\}.
$$
Here each $U_i$ for $i\ge s(x)$ is open and contains $x_i$, the
sets $U_i$ are eventually the same, and $b\notin U_i$ for $i>s(x)$.
These neighbourhoods exist since $a\ne b$ and singletons are closed.
They are closed under finite intersections at $x$. For
$y\in B(s(x),U)$ we have $s(y)\le s(x)$, so we can keep the
conditions from $s(x)$ onwards and add open conditions from $s(y)$,
excluding $b$ at indices above $s(y)$. This gives a basic neighbourhood
of $y$ inside the given one.

*Regularity and size.* Shrink the open sides to closed neighbourhoods
$C_i\subseteq U_i$, making the same choice on the constant tail
where $x_i=a$. The resulting box is a neighbourhood of $x$ and is
closed. To see closedness, write $k=s(x)$. A point $y$ outside
the box fails some condition $y_i\in C_i$ with $i\ge k$. If
$i\ge s(y)$, a basic neighbourhood at $y$ can require avoidance
of $C_i$. If $i<s(y)$ then $y_{s(y)}=b\notin C_{s(y)}$, so use
that coordinate instead. Thus $L$ is regular.

For first countability choose sides from countable neighbourhood
bases at the finitely many exceptional coordinates and a countable
base at $a$ for the common tail. There are countably many choices
of where the tail begins. Taking sides from a fixed base of $Z$
of size $\kappa<\mathfrak c$ instead gives a base of $L$ of size
at most $\max\{\aleph_0,\kappa\}$. In both cases the sides past
$s(x)$ can be chosen inside $Z\setminus\{b\}$.

For each $k$ the map $Z^k\to L$ appending an infinite tail of
$a$'s is continuous. The inverse image of a basic box is either empty
or specified by open conditions on finitely many coordinates.
Each finite power is separable, using the finite power of a
countable dense set. The images cover $L$, so their countable
dense subsets together are dense in $L$.

*Constancy.* Let $h:L\to\mathbb R$ be continuous and take $x$ with
$x_i=a$ for $i\ge k$. Replacing $x_k$ by a variable point of $Z$
gives a continuous map $Z\to L$ by the finite power construction.
Thus replacing $x_k$ by $b$ leaves $h(x)$ unchanged. With $b$ in
that position, every choice of the first $k$ coordinates gives the
same neighbourhoods and hence the same value of $h$. Replace the
first $k$ coordinates by $a$ and then change the $b$ back to $a$.
This proves $h(x)=h((a,a,\ldots))$.

*The Hausdorff space.* The map $z\mapsto(z,a,a,\ldots)$ is an
embedding. Its image points all have start $0$, so every open
condition on the first coordinate can be imposed with constant side
$Z\setminus\{b\}$ thereafter. Pass to the
[Kolmogorov quotient](../glossary/t0-quotient.md) of $L$. It has
the same open sets under inverse image, preserving regularity, first
countability and the weight bound. It is Hausdorff because regularity
lets us shrink a neighbourhood distinguishing two points to one whose
closure misses the other. The displayed copy still embeds because its
points are already distinguished by open sets. Separability passes to
the quotient by continuity, and every continuous real function on it
pulls back to a constant function on $L$. $\blacksquare$
