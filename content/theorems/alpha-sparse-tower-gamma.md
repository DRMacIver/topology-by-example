---
name: The γ property of sparse towers of length 𝔭 = 𝔟
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.Alpha.SparseScale.gamma
references:
  - {source: orenshtein-tsaban-2011, locator: "Theorem 3.6 and Lemma 3.7"}
---
## Statement

Assume that the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
Let $(x_\alpha)_{\alpha<\mathfrak b}$
be a [sparse tower](alpha-unbounded-sparse-tower.md).
Identify subsets of $\mathbb N$ with points of
[Cantor space](../spaces/cantor-set/index.md).
The union $B$ of the tower and the set $D$ of finite supports satisfies
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).

## Proof

An open [$\omega$-cover](gamma-and-omega-covers.md) of $B$ has a
countable $\omega$-subcover $\mathcal U$, by second countability of
each finite power. We extract a $\gamma$-cover.

We use the following observation twice. Let $S\subseteq B$ have size
less than $\mathfrak p$ and let $P_n(U)$ be increasingly restrictive
conditions on $U\in\mathcal U$. Suppose that for every $n$ and finite
$F\subseteq S$ some $U$ contains $F$ and satisfies $P_n$. Then one can
choose $U_n$ satisfying $P_n$ and covering each point of $S$ eventually.
Indeed, on $\mathcal U\times\mathbb N$ impose the conditions $P_n$
and the membership conditions for each point of $S$. These fewer than
$\mathfrak p$ sets have infinite finite intersections, so an infinite
pseudo-intersection provides choices satisfying each condition eventually.
Pass to a subsequence to have $P_n$ at step $n$.

Fix $\alpha$ and put $S_\alpha=D\cup\{x_\xi:\xi<\alpha\}$.
Apply the observation to $S_\alpha$ with $P_n(U)$ requiring that for
some $r>n$, all tower members missing $(n,r)$ lie in $U$. To achieve
this together with a prescribed finite set, cover also all subsets
of $\{0,\ldots,n\}$. A common length $r>n$ for basic neighbourhoods
of these finitely many points suffices.

Write $r(n)$ for the resulting endpoints and iterate $r$ starting at
zero. Some $x_\beta$ with $\beta>\alpha$ misses infinitely many of the
successive intervals. Thus for any $k$ and any finite $F\subseteq S_\alpha$
there is a $U\in\mathcal U$ covering $F$ and all $x_\xi$ with
$x_\xi\setminus x_\beta\subseteq[0,k)$. Use a missed interval starting
at $n\ge k$ late enough that $F\subseteq U_n$.

Iterate this passage to form $\alpha_0<\alpha_1<\cdots$ and put
$\lambda=\sup_j\alpha_j<\mathfrak b$, using
[regularity](bounding-number-regular.md). Apply the observation to
$S_\lambda$ with $P_k(U)$ requiring coverage of all $x_\xi$ with
$x_\xi\setminus x_\lambda\subseteq[0,k)$. Given $F$, take $j$ with
$F\subseteq S_{\alpha_j}$ and increase $k$ enough to pass the finite
difference $x_\lambda\setminus x_{\alpha_{j+1}}$. The preceding
conclusion then gives the required $U$.

The choices cover $S_\lambda$ eventually and the conditions $P_k$
give eventual coverage of each later tower member by almost decrease.
Since all the choices are proper, their range is infinite and forms
a $\gamma$-cover. $\blacksquare$
