---
name: 'Each positive incidence rank gives the same test as its leading power of $\omega$'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Overlap.halfFor_log
---
## Statement

Let $H_\alpha(x)$ denote
[cofinite selection at incidence rank $\alpha$](alpha-incidence-addition.md).
For $\alpha>0$, let $\omega^\xi$ be the greatest power of $\omega$
at most $\alpha$. Then $H_\alpha(x)$ is equivalent to
$H_{\omega^\xi}(x)$.

## Proof

*The leading power suffices.* The exponent exists since ordinal
exponentiation with base $\omega$ is increasing and continuous at
limits, and $\omega^\eta\ge\eta$. By maximality,
$$
\alpha<\omega^{\xi+1}=\omega^\xi\cdot\omega
=\sup_{n<\omega}\omega^\xi\cdot n.
$$
Choose $n$ with $\alpha<\omega^\xi\cdot n$. Apply the
[addition theorem](alpha-incidence-addition.md) finitely many
times to get $H_{\omega^\xi\cdot n}(x)$. This includes the test
at $\alpha$.

*The full rank suffices.* Every assignment of ranks below
$\omega^\xi$ already uses ranks below $\alpha$. $\blacksquare$
