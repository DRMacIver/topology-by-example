---
name: 'Four $\alpha$-properties from the image and the fibres of a closed map'
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, alpha-4, t2]
status: lean
lean: TopologyByExample.Alpha.image_fibres_iff
---
## Statement

Let $f:X\to Y$ be a closed continuous surjection from a
[Hausdorff](../properties/t2.md) space. Suppose $f$ is finite-to-one
on the [first derivative](../glossary/cantor-bendixson-derivative.md)
$X'$ of $X$. Write $F_y=f^{-1}\{y\}$.

For $k\in\{1,2,3,4\}$,
$$
X\text{ has }\alpha_k
\quad\Longleftrightarrow\quad
Y\text{ and every }F_y\text{ have }\alpha_k.
$$

## Proof

*From the domain to the image and fibres.* Apply
[descent](alpha-closed-map-descent.md) and
[heredity](alpha-properties-hereditary.md).

*From the image and fibres to the domain.* It suffices to work
at $x\in X$, writing $y=f(x)$ and $F=F_y$.

**Singleton fibre.** Suppose $F=\{x\}$. Let $S_n$ be countably
infinite sets converging to $x$. Each row meets each fibre in a
finite set. Indeed every fibre is closed since $f$ is continuous
and each singleton in the image has the form $f[\{z\}]$, which
is closed. Apart from $F$ these fibres miss $x$.

Enumerate the countable set $\bigcup_n f[S_n]$. Delete from $S_n$
all points over the first $n$ values, giving $T_n$. Each deletion
is finite, and now $T=\bigcup_n T_n$ meets each fibre in a finite
set. For $B\subseteq T$,
$$
B\longrightarrow x\quad\Longleftrightarrow\quad f[B]\longrightarrow y.
$$
For the reverse implication and an open neighbourhood $U$ of $x$,
$f[X\setminus U]$ is closed and misses $y$, so only finitely many
values in $f[B]$ can have preimages outside $U$. Each has only
finitely many preimages in $T$.

Apply $\alpha_k$ to $f[T_n]$ and take in $T$ the full preimage of
the resulting set. Finite-to-one maps preserve infinitude in both
directions. They also turn finite exceptional sets into finite
exceptional sets under both image and preimage. This proves each
required conclusion, even after restoring the finite deletions.
The excluded case [$\alpha_{1.5}$](../properties/alpha-1-5.md)
has an extra hypothesis on the rows, disjointness, which projection
can destroy.

**General fibre.** At an isolated $x$ there is nothing to prove.
Otherwise choose a closed neighbourhood $D$ of $x$ missing the
other finitely many points of $F\cap X'$. Delete from $D$ all
members of $F$ isolated in $X$, leaving a closed set $C$ with
$C\cap F=\{x\}$. The singleton argument applies to $f|_C$, using
$\alpha_k$ at $y$ in the subspace $f[C]$. The spaces $C$ and $F$
both have $\alpha_k$ at $x$ and their union contains $D$.
Apply the [finite local cover theorem](alpha-finite-local-cover.md).
$\blacksquare$

In particular, for a finite-to-one map the properties are equivalent
on $X$ and $Y$. The same holds for compact fibres under the stated
finiteness assumption on $X'$, since such fibres
[always have $\alpha_1$](alpha-small-derivative.md).
