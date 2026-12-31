---
name: 'Completely normal $\sigma$-discrete $R_0$ spaces of pointwise countable type have $\alpha_3$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, pointwise-countable-type]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_discrete_type_r0
lean_proof: "@TopologyByExample.Alpha.three_of_discrete_type_r0 X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[completely normal](kolmogorov-quotient-completely-normal.md),
[$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md) and of
[pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
It suffices to prove [$\alpha_3$ there](kolmogorov-quotient-alpha-3.md).

In the quotient let an ultrafilter $p$ containing a countable set $C$
converge to $x$. By the [discrete layer argument](sigma-discrete-ultrafilter.md),
on each discrete layer of $\overline C$ countably many closed members
of $p$ exclude all points other than $x$. This part of the argument
uses only complete normality, $T_1$ and the countability of $C$.

Combine these families and add $\overline C$. Their intersection is
contained in $\{x\}$. The [closed member criterion](pointwise-countable-type-closed-filter-members.md)
now applies. Thus $p$ contains decreasing sets refining all neighbourhoods
of $x$, as required by the
[ultrafilter test for $\alpha_3$](alpha-3-countable-ultrafilter-test.md).
$\blacksquare$
