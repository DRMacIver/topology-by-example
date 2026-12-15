---
name: Every nonempty separable Hausdorff space is a closed retract of a rigid space
kind: general
concerns:
  properties: [separable, t2, rigid, countable-pi-weight, t0, t1]
status: lean
lean: TopologyByExample.RigidRetraction.rigid_retraction
---
## Statement

Every nonempty [separable](../properties/separable.md)
[Hausdorff](../properties/t2.md) space $X$ is a closed retract of a
[rigid](../properties/rigid.md) space $Y$ with
[countable $\pi$-weight](../properties/countable-pi-weight.md).
The space $Y$ is [$T_0$](../properties/t0.md) and fails
[$T_1$](../properties/t1.md).

## Construction

Choose a sequence $(d_n)_{n\ge 0}$ with dense range in $X$, allowing
repetitions. Adjoin to $X$ pairwise disjoint chains
$C_n=\{(n,0),\ldots,(n,n)\}$, ordered by their second coordinate.
A subset $U$ of the resulting set $Y$ is open if

* $U\cap X$ is open in $X$,
* $U\cap C_n$ is upward closed in $C_n$ for every $n$, and
* $d_n\in U$ implies $C_n\subseteq U$.

## Proof

These conditions hold for the empty set and the whole space and are
preserved by arbitrary unions and finite intersections. The inclusion of
$X$ is continuous, as is the map $r\colon Y\to X$ that fixes $X$ and
sends $C_n$ to $d_n$. Thus $X$ embeds as a retract, and it is closed
because each $C_n$ is open.

The least open neighbourhood of $(n,i)$ is the final segment of $C_n$
starting at $(n,i)$. Consequently the chain maxima are isolated.
Every open set meeting a chain contains its maximum, and every open set
meeting $X$ contains a term of the dense sequence and hence a whole
chain. The singletons of these maxima form a countable $\pi$-base.

The points of $X$ are closed in $Y$. On the other hand,
$$
\overline{\{(n,i)\}}=\{d_n\}\cup\{(n,j):0\le j\le i\}.
$$
Indeed, every neighbourhood of $d_n$ contains $C_n$, and continuity
of $r$ excludes all other points of $X$ from this closure. For the
chain points the formula follows from their least open neighbourhoods.
In particular $Y$ fails $T_1$.

Any homeomorphism of $Y$ onto itself preserves the set $X$ of closed
points. For each remaining point, the sizes $i+2$ of its closure and
$n+1-i$ of its least open neighbourhood determine both $i$ and $n$.
Hence it fixes every chain point, and therefore also the unique closed
point $d_n$ in the closure of each such singleton. Its restriction to
$X$ agrees with the identity on a dense set, hence everywhere since $X$
is Hausdorff. This proves rigidity, which
[implies $T_0$](rigid-implies-t0.md). $\blacksquare$
