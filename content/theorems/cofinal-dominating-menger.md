---
name: 'Menger finite powers at the cofinality of the dominating number'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_sFinite_omega_omega_cardinal_cof
references:
  - source: tsaban-2011-selection-survey
    locator: §3.1
---
## Statement

There is a subspace of $\mathbb R$ of cardinality
$\operatorname{cf}(\mathfrak d)$ satisfying
[$S_{\mathrm{fin}}(\Omega,\Omega)$](selection-principles.md),
with every finite power Menger. It contains no nonempty perfect
subset and is not $\sigma$-compact.

## Proof

Choose a [dominating family](bounding-dominating-splitting-numbers.md)
$(d_\alpha)_{\alpha<\mathfrak d}$. We construct strictly increasing
$f_\alpha:\mathbb N\to\mathbb N$. Require for each finite set
$P$ of indices that infinitely many $n$ satisfy
$$
 f_\beta(n)>\max(f_\alpha(n),d_\alpha(n))
 \qquad(\alpha<\beta,\ \alpha,\beta\in P).
$$
Call these $n$ good for $P$.

At stage $\beta$ and for each finite $P\subseteq\beta$, choose
$n(P,k)\geq k$ good for $P$. Form the function of $k$ whose value
is the maximum of the $f_\alpha$ and $d_\alpha$ for $\alpha\in P$
at $n(P,k)$, using zero for the empty maximum. There are fewer
than $\mathfrak d$ functions. Take a strictly increasing $f_\beta$
exceeding each infinitely often. Since $f_\beta(n(P,k))\geq f_\beta(k)$,
this gives infinitely many good indices for $P\cup\{\beta\}$.

The good sets together with the cofinite sets generate a free
filter $\mathcal F$, since goodness for a union suffices for each
part. Order functions by comparison on a member of $\mathcal F$.
The $f_\alpha$ are strictly increasing and cofinal in this order.
Pass to a cofinal subsequence of length
$\kappa=\operatorname{cf}(\mathfrak d)$. Every family of fewer
than $\kappa$ functions is bounded in this order, by choosing a
common later term.

Use the ranges of this subsequence together with all finite
subsets of $\mathbb N$ as a subspace of the Cantor set.
The space has cardinality $\kappa$. We show by induction that
each continuous Baire image of a finite power is bounded modulo
$\mathcal F$. The zeroth power is immediate. Use the
[finite-support argument](bounding-scale-hurewicz-powers.md)
to obtain $g$ such that the $n$-th output is at most $g(n)$
whenever every input has at most $n$ positions below $g(n)$.
On a tail of the subsequence all enumerations exceed $g$ modulo
$\mathcal F$. Thus for each tuple from this tail and the finite
sets the sparsity test holds on a member of $\mathcal F$.
The remaining tuples have a coordinate equal to one of fewer
than $\kappa$ earlier terms. Fixing that coordinate and using
induction gives fewer than $\kappa$ further bounds, which have
a common bound modulo $\mathcal F$.

A bound modulo $\mathcal F$ plus one escapes eventual domination
by every output, so the [image criterion](selection-continuous-images.md)
gives Menger. Apply the [finite-power equivalence](selection-finite-powers.md).
Finally a compact subset of the Cantor space avoiding all finite
sets has pointwise bounded increasing enumerations, by continuity.
It meets fewer than $\kappa$ of the scale points. This proves
[concentration](bounding-scale-concentration.md), so the
[compact subsets are countable](compact-subsets-concentrated.md).
The cofinality $\kappa$ is uncountable, since any countable family
is eventually bounded. Hence the set is not $\sigma$-compact.
A nonempty perfect subset would contain a compact Cantor set. $\blacksquare$
