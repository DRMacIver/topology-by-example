---
name: 'A model of the row bounds with a small nonmeagre set and a large covering number'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.model_with_category
---
## Statement

Let $2^{<\omega}$ be the set of finite binary strings. For
$T\subseteq 2^{<\omega}$ write $[T]$ for the set of $x\in 2^\omega$
all of whose finite initial segments belong to $T$. Use as *codes*
those $T$ for which every finite binary string has an extension
outside $T$.

There is a countable transitive model of ZFC in which all the
following hold.

* The [row bounds principle](alpha-scheduled-bounds.md) holds.
* There is an injection $\mathcal P(\omega)\to\omega_2$.
* Some $Y\subseteq 2^\omega$ of size at most $\aleph_1$ is
  covered by no countable family of sets $[T]$ for codes $T$.
* No family of at most $\aleph_1$ codes has its sets $[T]$
  covering $2^\omega$.

## Proof

We add Cohen reals after forcing the row bounds. Interchanging the
factors gives the principle, while the Cohen reals give the two
assertions about codes.

*The two forcings.* Take the ground model $M$, lists $e$ and
extension $L=M[G]$ from the
[construction of the row bounds model](alpha-bounds-model.md).
Write $\kappa=\omega_2^M=\omega_2^L$. Over $L$ take a
[generic filter](../glossary/forcing.md) $H$ for the Cohen order
of finite partial functions $\kappa\times\omega\rightharpoonup 2$,
ordered by extension. This gives another countable transitive
model $K=L[H]$ of ZFC. The order belongs to $M$ and has exactly
the same conditions and ordering in $L$, by finiteness.
It has the [countable chain condition](cohen-countable-support.md)
in both models. The [interchange theorem](alpha-bounds-commute.md)
gives the row bounds principle in $K$.

*Counting names.* In $L$ the continuum is at most $\aleph_2$.
Each $\omega$-sequence in $\kappa$ is bounded below $\kappa$ and for
each bound there are at most
$$
 \aleph_1^{\aleph_0}\le\mathfrak c^{\aleph_0}
 =\mathfrak c\le\aleph_2
$$
such sequences. Hence $\aleph_2^{\aleph_0}=\aleph_2$ in $L$.
The Cohen order has size $\aleph_2$ there, since it consists
of finite partial assignments and allows an assignment at
each coordinate. Thus the
[same count of names](alpha-bounds-model.md) gives an injection
$\mathcal P(\omega)\to\kappa$ in $K$, where $\omega_2^K=\kappa$.

*Avoiding codes.* This part works over any countable transitive
ground $L$ when adding $\omega_2^L$ Cohen reals. In the extension
write $x_\alpha$ for the real given by the generic bits at
$\alpha<\kappa$. This real is defined at every argument since
the conditions assigning a bit there form a dense set. For a
sequence $(T_\xi)_{\xi<\lambda}$ of codes with $\lambda=\omega$
or $\omega_1$, take a name for the relation $t\in T_\xi$ on
$\lambda\times 2^{<\omega}$. This domain is unchanged by the
forcing, since $\omega_1$ is preserved and the strings are finite.
In $L$ choose antichains witnessing membership for all these pairs
as in the [countable support argument](cohen-countable-support.md).
For each $\xi$ only countably many coordinates occur, since there
are countably many strings and the antichains are countable. Their
union over $\xi$ gives one set $S\in L$ of at most $|\lambda|$
coordinates supporting all the codes.

For $\alpha\notin S$ the real $x_\alpha$ is Cohen generic over the
model obtained by restricting $H$ to $S$. Indeed, the forcing
factors as the product on $S$, on $\{\alpha\}$ and on the remaining
coordinates. Projecting preserves genericity, since dense sets
lift to dense sets, and the [product argument](alpha-bounds-commute.md)
gives genericity of the single coordinate over the first factor.
The antichains use only coordinates in $S$, so each $T_\xi$ can
be read in that intermediate model. The code condition concerns
only finite strings, so holds there too.
It is dense to put an initial segment of $x_\alpha$ outside
$T_\xi$. Extend a finite assignment to a string, then extend
that string outside $T_\xi$. Thus $x_\alpha$ avoids every
$[T_\xi]$.

For $\lambda=\omega$, choose $\alpha\in\omega_1\setminus S$.
This shows that $Y=\{x_\alpha:\alpha<\omega_1\}$ works. For
$\lambda=\omega_1$, choose $\alpha\in\kappa\setminus S$ to
rule out a cover of the whole space. Smaller families can be
padded with the empty code. $\blacksquare$
