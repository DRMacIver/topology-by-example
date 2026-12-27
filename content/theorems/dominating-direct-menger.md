---
name: 'A direct Menger construction at the dominating number'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_sOne_gamma_open_direct
references:
  - source: tsaban-2011-selection-survey
    locator: §3.2, paragraph following Update 3
  - source: tsaban-2017-selection
    locator: Theorem 5.5 and Lemma 5.6
---
## Statement

There is a set of reals of size
[$\mathfrak d$](bounding-dominating-splitting-numbers.md) satisfying
[$S_1(\Gamma,\mathcal O)$](selection-principles.md) and Menger,
but failing Hurewicz and $\sigma$-compactness. It has no nonempty
perfect subset. If $\mathfrak d$ is regular, the same set satisfies
$S_{\mathrm{fin}}(\Omega,\Omega)$ and has Menger finite powers.

## Proof

Use the [filter construction](cofinal-dominating-menger.md)
of length $\mathfrak d$, retaining the whole sequence. We arrange
also that each range is coinfinite and the increasing enumeration
of its complement exceeds $d_\beta$ infinitely often at stage $\beta$.

At that stage start with a strictly increasing $s$ above $d_\beta$
and above a function escaping all the tests for earlier finite sets
of indices $P$ in the filter construction. Put $e_0=0$ and
$e_{j+1}=s(e_j)+1$. There are three candidates, each the union
of the intervals $[e_j,e_{j+1})$ in one residue class modulo three.
Each complementary enumeration exceeds $s$ at the left endpoints
of the chosen intervals.

At any $n\in[e_j,e_{j+1})$ the enumeration of the candidate with
residue $j+2$ modulo three exceeds $s(n)$ at index $n$, since it
omits the two intervals starting at $e_j$ and $e_{j+1}$. For each
$P$ there are infinitely many good $n$ where $s(n)$ beats the
earlier values, by the choice of $s$ and its monotonicity. Thus
some candidate gives infinitely many good indices for the
extension of $P$. One candidate works for all $P$. Otherwise
take the union of three finite witnesses to failure. Good indices
for its extension would also work for each of those witnesses.

The ranges together with the finite sets are
[$\mathfrak d$-concentrated](bounding-scale-concentration.md)
on the finite sets, since compact sets avoiding these have
pointwise bounded enumerations and the sequence is strictly
increasing and cofinal modulo the filter. This gives
[single gamma-to-open selection](concentrated-gamma-selection.md)
and thus [Menger](large-finite-selection.md). All
[compact subsets are countable](compact-subsets-concentrated.md),
excluding both a nonempty perfect subset and $\sigma$-compactness.

Complementary enumeration is continuous since every complement
is infinite. Its range is unbounded, by the choice at stage
$\beta$ for each member $d_\beta$ of the dominating family.
The [image criterion](selection-continuous-images.md) rules
out Hurewicz. When $\mathfrak d$ is regular the whole sequence
has the required cofinal length for the
[finite-power argument](cofinal-dominating-menger.md). $\blacksquare$
