---
name: The Gerlits–Nagy theorem on pointwise convergence
kind: general
concerns: {properties: [completely-regular, frechet-urysohn, omega-lindelof]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_iff_gerlitsNagy
references:
  - {source: sakai-2003-function-spaces, locator: 'Theorem 2, p. 44 (Tychonoff case)'}
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md).
The [space of continuous real functions with pointwise convergence](../operators/pointwise-function-space.md)
$C_p(X)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if
$X$ has the [selection property](gamma-cover-diagonal-selection.md)
$S_1(\Omega,\Gamma)$.

## Proof

*The covering property.* Suppose $C_p(X)$ is Fréchet–Urysohn. Given an open
[$\omega$-cover](gamma-and-omega-covers.md) $\mathcal U$, let $A$
consist of all continuous real functions equal to one off some member
of $\mathcal U$. For every finite set, choose a member containing it.
Complete regularity gives a function zero on that set and one off
the chosen member, by multiplying finitely many functions separating
the individual points from the complement.

Thus zero belongs to $\overline A$. Take a sequence $f_n$ from $A$
converging pointwise to zero and choose $U_n\in\mathcal U$ with $f_n=1$
off $U_n$. Each point belongs to $U_n$ eventually, so these sets form
a $\gamma$-cover. The [diagonal selection theorem](gamma-cover-diagonal-selection.md)
gives the desired selection property.

*The Fréchet–Urysohn property.* Take $f\in\overline A$ for $A\subseteq C_p(X)$. For each
positive integer $n$, the open sets
$$
G_{n,g}=\{x:|g(x)-f(x)|<1/n\},\qquad g\in A,
$$
contain every finite set in some member. If one of these sets is $X$,
repeat its function throughout row $n$. Otherwise extract a
$\gamma$-subcover and list functions giving distinct members of it.
In each row every point eventually belongs to the corresponding sets.

The [diagonal argument](gamma-cover-diagonal-selection.md) gives one
function $g_n$ per row with each point eventually in $G_{n,g_n}$.
Thus $g_n\to f$ pointwise. $\blacksquare$
