---
name: The product of a well order in which countable sets are bounded with its one-point extension is not normal
kind: general
status: lean
lean: TopologyByExample.not_normalSpace_prod_withTop
concerns:
  properties: [normal, linearly-orderable]
  operators: [product]
---
## Statement

Let $W$ be a nonempty set with a linear order $<$ in which every nonempty subset
has a least element, there is no greatest element, and every countable subset has
an upper bound, and give $W$ the order topology. Let $W^{\top} = W \cup \{\top\}$
be $W$ with a new greatest element $\top$ added, with its order topology. Then
$W \times W^{\top}$ is not [normal](../properties/normal.md).

## Proof

We apply the theorem that
[a product is not normal when a map's graph cannot be separated from a horizontal line](graph-plank-not-normal.md),
with $X = W$, $Y = W^{\top}$, $e$ the inclusion and $y = \top$. The space
$W^{\top}$ is Hausdorff, by the theorem that
[linearly orderable spaces are Hausdorff](linearly-orderable-implies-t2.md). The
inclusion is continuous: the preimage in $W$ of a ray $\{s : s < q\}$ or
$\{s : s > q\}$ of $W^{\top}$ is $W$ or $\emptyset$ when $q = \top$, and the
corresponding ray of $W$ otherwise. It never takes the value $\top$.

Every neighbourhood $N$ of $\top$ contains all $j \in W$ above some $b \in W$: it
contains an open interval, a ray or the whole space containing $\top$. Since $\top$
is greatest, this set is either a ray $\{s : s > c\}$ with $c < \top$, so $c \in W$,
and then take $b = c$; or the whole space, and then take any $b \in W$.

Let $(N_x)_{x \in W}$ be neighbourhoods of $\top$, and choose $b(x) \in W$ such that
$N_x$ contains every $j \in W$ with $j > b(x)$. Choose $u_0 \in W$, and given $u_n$,
choose $u_{n+1} \in W$ greater than both $u_n$ and $b(u_n)$, which is possible since
$W$ has no greatest element. Then $u_{n+1} \in N_{u_n}$ for every $n$, and
$u_0 < u_1 < \cdots$. The countable set $\{u_n\}$ has an upper bound, so its set of
upper bounds is nonempty and has a least element $z$, the least upper bound. The
sequence converges to $z$: a basic open set containing $z$ is an interval $(c, d)$
or a ray containing $z$, or $W$. If it has a lower end $c < z$, then $c$ is not an
upper bound, so $u_n > c$ for some $n$ and then for all larger $n$; and every
$u_n \le z$, so if it has an upper end $d > z$, then $u_n < d$. So the sequence
eventually lies in it. The hypothesis of the theorem therefore holds, and
$W \times W^{\top}$ is not normal. $\blacksquare$
