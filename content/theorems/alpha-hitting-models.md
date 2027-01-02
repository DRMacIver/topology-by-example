---
name: 'Ten joint profiles with either value of $\mathfrak b$ at continuum $\aleph_2$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.ten_both
---
## Statement

For each hypothesis in the table there is a closed sentence of
set theory equivalent to it in the ambient universe and satisfied
by a countable transitive model of ZFC.

Each hypothesis implies the indicated cardinal values and exactly
the same ten [joint profiles](transversal-spectrum.md) at points,
all rows of the [table of eleven](transversal-eleven-profiles.md)
except row 2.

| Hypothesis | [Bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$ | Continuum $\mathfrak c$ |
| --- | --- | --- |
| [Cohen trace hypothesis](../axioms/cohen-row-traces.md) | $\aleph_1$ | $\aleph_2$ |
| [Five assertions from the string iteration](alpha-hitting-strings.md) | $\mathfrak c$ | $\aleph_2$ |

## Proof

*Certificates.* Start with a countable transitive model of ZFC
and pass to its constructible universe to obtain [GCH](../axioms/gch.md).
In the trace clause code the rows by a subset of $\omega_2\times\omega$
and the tests by a subset of $\omega\times\omega$. An injection into
$\omega$ witnesses countability of the trace family. Reading sections
recovers the rows and tests. Include the continuum and category clauses
as in the [sentence for the string iteration](alpha-hitting-certificate.md).
The [Cohen extension](cohen-row-traces-extension.md) satisfies this
conjunction, as in the [three spectra theorem](transversal-spectrum-models.md).

The [certificate for the string iteration](alpha-hitting-certificate.md)
gives a single model of all five assertions in the second hypothesis.

*Consequences.* The Cohen trace hypothesis gives
[$\mathfrak b=\aleph_1$](cohen-traces-bounding.md) and includes
$\mathfrak c=\aleph_2$. The [Cohen profile theorem](transversal-ten-profiles.md)
gives the stated ten profiles.

The second hypothesis gives
[$\mathfrak b=\mathfrak c=\aleph_2$](alpha-hitting-strings.md).
The [profile theorem for the string iteration](alpha-hitting-ten.md)
gives precisely the same ten profiles. $\blacksquare$
