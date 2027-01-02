---
name: 'A hitting criterion for exactly nine joint profiles'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.nine_iff_hitting
---
## Statement

Suppose the [bounding number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak b=\mathfrak c$. Exactly nine
[joint profiles](transversal-spectrum.md) of the five
$\alpha$-properties and two transversal dichotomies occur at
points if and only if every [$\omega$-hitting family](alpha-hitting-comparison.md)
of infinite subsets of $\mathbb N$ has a hitting subfamily of size
below $\mathfrak b$.

## Proof

In the [counting formula](transversal-spectrum.md) $9+e_1+e_2$
the indicators satisfy $e_1\le e_2$. Thus the count is nine
exactly when $e_2=0$, meaning every
[$\alpha_2$](../properties/alpha-2.md) space has
[$\alpha_1$](../properties/alpha-1.md). Under
$\mathfrak b=\mathfrak c$ the [hitting criterion](alpha-hitting-two.md)
identifies this implication with the stated subfamily condition.
$\blacksquare$

The [five assertions from the string iteration](alpha-hitting-strings.md)
give $\mathfrak b=\mathfrak c$ with
[exactly ten profiles](alpha-hitting-ten.md).
