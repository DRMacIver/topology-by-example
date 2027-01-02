---
name: 'Exactly ten joint profiles under the assertions from the string iteration'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.ten_strings
---
## Statement

Assume the [five assertions from the string iteration](alpha-hitting-strings.md)
on small splitting and hitting subfamilies and cardinal
characteristics. Exactly ten [joint profiles](transversal-spectrum.md)
of the five $\alpha$-properties and the full and partial transversal
dichotomies occur at points. They are all rows of the
[table of eleven](transversal-eleven-profiles.md) except row 2.

## Proof

The [two conclusions about spaces](alpha-hitting-implications.md)
give the [criterion for ten profiles](transversal-spectrum-ten.md).
Every $\alpha_{1.5}$ space has $\alpha_1$, and some $\alpha_2$
space fails $\alpha_1$. Of the [three possible sets of profiles](transversal-profile-cases.md)
the unique set of size ten omits just row 2.
$\blacksquare$

The [same set occurs under two hypotheses](alpha-hitting-models.md)
giving different values of $\mathfrak b$.
