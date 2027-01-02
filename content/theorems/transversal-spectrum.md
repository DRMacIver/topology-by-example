---
name: 'Counting the joint profiles by two existence questions'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.exact_count
---
## Statement

A *profile* is the list of truth values of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies, denoted by $F$ and $P$.

For each of the following two conditions put $e_i=1$ if some
space satisfies it, and $e_i=0$ otherwise.

| $i$ | Condition on a space |
| --- | --- |
| 1 | $\alpha_{1.5}$ holds and $\alpha_1$ fails. |
| 2 | $\alpha_2$ holds and $\alpha_1$ fails. |

The number of different profiles realised at points is exactly
$$
 9+e_1+e_2.
$$

## Proof

[Every global profile occurs at a point](transversal-profile-point.md).
Conversely start the [countable model construction](transversal-countable-model.md)
at the given point. It preserves the seven answers there and makes
every other point isolated. Thus the count for whole spaces agrees
with the local count.
The chain and the two factorisations
$$
 \alpha_{1.5}\iff\alpha_2\land F,\qquad
 \alpha_3\iff\alpha_4\land P
$$
leave [eleven candidates](transversal-eleven-profiles.md) in ZFC.
The [nine unconditional examples](transversal-nine-profiles.md)
account for all but rows 2 and 3 of that table.

* In row 2 the strongest true $\alpha$-property is $\alpha_{1.5}$.
  This is exactly the first condition, since both dichotomies are forced.
* In row 3 it is $\alpha_2$. This implies the second condition.
  Conversely take any space satisfying the second condition. Its
  [countable power still has $\alpha_2$](countable-power-alpha-2.md)
  but [fails $\alpha_{1.5}$](countable-power-alpha-1-5.md).
  The factorisations force failure of $F$ and truth of $P$ there.

These add two distinct profiles when available. Since $\alpha_{1.5}$
implies $\alpha_2$, we have $e_1\le e_2$. This determines
[exactly when the count is ten](transversal-spectrum-ten.md). $\blacksquare$

The [three sets of profiles](transversal-profile-cases.md) are
each realised under a [consistent hypothesis](transversal-spectrum-models.md).

When $\mathfrak b=\mathfrak c$, having just nine profiles is
[equivalent to a small hitting subfamily condition](alpha-hitting-nine.md).
