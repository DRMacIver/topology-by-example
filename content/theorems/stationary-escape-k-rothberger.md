---
name: 'A $k$-Rothberger example of size and compact cofinality $\aleph_1$'
kind: general
concerns:
  properties: [k1-space, k-rothberger, omega-choose-groupable, strategically-menger, cardinality-aleph-one]
status: lean
lean: TopologyByExample.LabelledLadders.StationaryEscape.smallCounterexample
---
## Statement

Assume [stationary escape](stationary-escape-bounding.md) and
[$\operatorname{cov}(\mathcal M)>\aleph_1$](../axioms/meagre-covering-aleph-one.md).
There is a [compactly coherent](../properties/k1-space.md)
[$k$-Rothberger](../properties/k-rothberger.md) space $X$ of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with a cofinal family of compact subsets indexed by $\omega_1$.
Every sequence in $X$ has [countably generated compact traces](compact-traces-analytic.md).
Some open $\omega$-cover has [no groupable subcover](../properties/omega-choose-groupable.md),
and $X$ is [not strategically Menger](../properties/strategically-menger.md).

## Proof

Use the [finite approximation construction](stationary-escape-k-menger.md).
Its hypotheses hold because stationary escape gives $\mathfrak b=\aleph_1$
and [$\mathfrak d=\aleph_1$ would give $\operatorname{cov}(\mathcal M)=\aleph_1$](dominating-number-aleph-one-implies-meagre-covering-aleph-one.md).
The points are precisely the countable ordinals. Finite unions of the
compact ladder pieces are [cofinal among compact sets](ladder-compact-cofinality.md),
and there are at most $\aleph_1$ of them. No smaller family suffices
by the [lower bound from the ungroupable cover](compact-cofinality-groupable.md).
The space is $k$-Lindelöf, so this cofinal family gives
[single selections](k-rothberger-small-compact-cofinality.md).
The same construction gives the asserted traces and failure of an ordinary
Menger strategy. $\blacksquare$

The [Cohen model](cohen-finite-tests.md) supplies the covering inequality
together with a condition [implying stationary escape](finite-tests-stationary-escape.md).
Both also hold in a [model where the two category invariants are
large](iterated-random-finite-tests.md).
Martin's axiom at $\aleph_1$ also
[raises the covering number](martins-axiom-aleph-one-implies-not-meagre-covering-aleph-one.md),
but it [raises the bounding number](martins-axiom-aleph-one-implies-not-bounding-number-aleph-one.md)
as well. Then the [same lower bound](compact-cofinality-groupable.md)
precludes such a space, since a $k$-Rothberger space is
[$k$-Menger](k-rothberger-implies-k-menger.md) and hence
[$k$-Lindelöf](k-menger-implies-k-lindelof.md).
