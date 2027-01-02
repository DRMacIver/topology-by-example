---
name: 'Prescribing the five $\alpha$-properties and both transversal dichotomies at a point'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.possible_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Prescribe truth values for the five conditions
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and for the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
$F$ and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
$P$.

There is a point of a space with exactly these seven truth values
if and only if they satisfy the following implications and equivalences.
$$
 \alpha_1\Longrightarrow\alpha_{1.5}\Longrightarrow
 \alpha_2\Longrightarrow\alpha_3\Longrightarrow\alpha_4,
$$
$$
 \alpha_{1.5}\Longleftrightarrow(\alpha_2\land F),
 \qquad
 \alpha_3\Longleftrightarrow(\alpha_4\land P).
$$

## Proof

*From a point to the rules.* The [implications between the five
local conditions](alpha-profile-point.md) give the first line.
For the second, $\alpha_{1.5}$
[implies the full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md),
and [the full dichotomy together with $\alpha_2$ gives $\alpha_{1.5}$](alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md).
Likewise $\alpha_3$ [implies the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md),
and [the partial dichotomy together with $\alpha_4$ gives $\alpha_3$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).
Each of these arguments uses only selections at the given point.
This direction needs no cardinal hypothesis.

*From the rules to a point.* The prescribed true $\alpha$-conditions
form a final segment of the list, possibly empty. We consider four
cases.

1. **$\alpha_2$ holds.** Apply the [realisation theorem for final
   segments and triples of ideals](alpha-triple-profiles.md) under
   $\mathfrak p=\mathfrak c$. Prescribe the same triple
   $(U,U,U)$ at every index, where $U=\mathcal P(\mathbb N)$.
   It passes [all five tests](alpha-triple-tests.md), since every
   subunion belongs to $U$ and $\mathbb N$ meets every infinite
   subset infinitely. At the resulting point exactly the prescribed
   $\alpha$-conditions hold. Since $\alpha_2$ holds, the first
   equivalence forces $F$ to agree with $\alpha_{1.5}$. Also
   $\alpha_3$ holds, so the second forces $P$ to hold. Thus both
   dichotomies already have the required values.

2. **$\alpha_3$ holds and $\alpha_2$ fails.** Here $P$ must hold
   and either value of $F$ is allowed. Under $\mathfrak p=\mathfrak c$
   take the [point satisfying $F$ and $\alpha_3$ where $\alpha_2$
   fails](transversal-third-point.md). If $F$ is to fail, use the
   [construction preserving the other six values](transversal-drop-full.md).

3. **$\alpha_4$ holds and $\alpha_3$ fails.** Here $P$ must fail
   and either value of $F$ is allowed. Under $\mathfrak p=\mathfrak c$
   take the [space satisfying $F$ and $\alpha_4$ where $\alpha_3$
   fails](transversal-fourth-model.md). Its only nonisolated point
   witnesses the failure, since no countably infinite set converges
   to an isolated point. At that point $\alpha_2$ fails as well,
   so the same construction gives the other choice of $F$.

4. **$\alpha_4$ fails.** All five $\alpha$-conditions fail, and
   [all four choices for the dichotomies](transversal-independence.md)
   occur at such points.

These cases exhaust the possibilities. $\blacksquare$
