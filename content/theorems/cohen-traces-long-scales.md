---
name: 'Countable traces rule out eventually strictly increasing sequences of length $\omega_2$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.no_long_scale
references:
  - source: juhasz-soukup-szentmiklossy-1996-cohen
    locator: '§4, Theorem 4.1 and Corollary 4.2'
    note: 'The related obstruction to long chains modulo finite sets, attributed to Kunen.'
---
## Statement

Assume the first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
There is no sequence $(f_\xi)_{\xi<\omega_2}$ in
[Baire space](../spaces/baire-space/index.md) such that for
each $\xi<\eta$ we have $f_\xi(n)<f_\eta(n)$ for all sufficiently
large $n$.

## Proof

Suppose such a sequence exists. Baire space is second countable.
Take a cut $\beta$ beyond the bound in the
[closed cover theorem for cuts](cohen-closed-cuts.md). The sets
$$
 L_j=\{f:\forall n\ge j,\ f(n)<f_\beta(n)\},
 \qquad R_j=\{f:\forall n\ge j,\ f(n)\ge f_\beta(n)\}
$$
are closed by continuity of coordinate evaluation. Together they
cover the range. Each $L_j$ can contain only terms with index below
$\beta$, and each $R_j$ only terms with index at least $\beta$.
This contradicts the choice of the cut. $\blacksquare$
