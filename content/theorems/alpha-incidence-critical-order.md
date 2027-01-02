---
name: 'The hereditary tests recover the order of critical ordinals'
kind: general
concerns:
  properties: [alpha-1]
status: lean
lean: TopologyByExample.Alpha.Overlap.Critical.le_iff
---
## Statement

Let points $x,y$, possibly in different spaces, have
[critical ordinals](alpha-incidence-critical.md) $\kappa,\lambda$.
Then $\kappa\le\lambda$ if and only if every
[hereditary incidence test](alpha-incidence-labels.md) that holds
at $x$ holds at $y$. Here the families contain $\varnothing$.

## Proof

*The ordinal inequality suffices.* For each family $\mathcal R$,
[persistence](alpha-incidence-family-test.md) at $\lambda$ implies
persistence at $\kappa$. Thus if the family test fails at $y$,
it also fails at $x$ by the
[critical ordinal criterion](alpha-incidence-family-test.md).

*The tests imply the inequality.* If $\lambda<\kappa$, then
$\lambda$ is countable since $\kappa\le\omega_1$. Use a
[universal family at $\lambda$](alpha-incidence-universal.md).
Its [test is exactly the rank $\lambda$ test](alpha-incidence-universal-test.md),
which succeeds at $x$ and fails at $y$. $\blacksquare$
