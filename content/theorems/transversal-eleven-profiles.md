---
name: 'The eleven joint profiles of the $\alpha$-properties and the transversal dichotomies'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.eleven
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Exactly eleven assignments of truth values to the following seven
conditions occur at points of topological spaces.

The first five columns record
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md).
The last two record the [full](../properties/full-transversal-dichotomy.md)
and [partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

| $\alpha_1$ | $\alpha_{1.5}$ | $\alpha_2$ | $\alpha_3$ | $\alpha_4$ | Full | Partial |
| --- | --- | --- | --- | --- | --- | --- |
| Yes | Yes | Yes | Yes | Yes | Yes | Yes |
| No | Yes | Yes | Yes | Yes | Yes | Yes |
| No | No | Yes | Yes | Yes | No | Yes |
| No | No | No | Yes | Yes | Yes | Yes |
| No | No | No | Yes | Yes | No | Yes |
| No | No | No | No | Yes | Yes | No |
| No | No | No | No | Yes | No | No |
| No | No | No | No | No | Yes | Yes |
| No | No | No | No | No | Yes | No |
| No | No | No | No | No | No | Yes |
| No | No | No | No | No | No | No |

## Proof

*Counting the possibilities.* By the necessary part of the
[criterion for seven prescribed values](transversal-profile-criterion.md),
the first five entries consist of an initial string of negative
answers followed by positive ones. Either string may be empty.

When $\alpha_2$ holds, the full dichotomy has the same truth value
as $\alpha_{1.5}$. Otherwise it is free. When $\alpha_4$ holds,
the partial dichotomy has the same truth value as $\alpha_3$.
Otherwise it too is free. Thus the six choices for the first five
columns, in order of increasing number of negative answers, give
$$
 1+1+1+2+2+4=11
$$
possibilities. This upper bound holds without a cardinal hypothesis.

*Attaining the bound.* Each row in the table satisfies the
implications and both equivalences of the criterion. Under
$\mathfrak p=\mathfrak c$ its sufficient direction supplies a
point realising that row. The rows are distinct, giving exactly
eleven profiles. $\blacksquare$

See also the [bounds in ZFC and under the Laver principles](transversal-profile-bounds.md).

In ZFC the [exact number realised](transversal-spectrum.md)
is nine plus the number of positive answers to two existence
questions.
