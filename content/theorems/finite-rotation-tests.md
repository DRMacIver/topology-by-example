---
name: 'A single frequency for all open targets and moduli'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.finite_rotation_tests
concerns:
  properties: [compact]
  spaces: [circle]
references:
  - {source: farhangi-katznelson-2026, locator: 'Free phases theorem', note: 'The arithmetic input, specialised to linear tests'}
---
## Statement

On $\mathbb T=\mathbb R/\mathbb Z$ put
$\|x+\mathbb Z\|=\min_{n\in\mathbb Z}|x-n|$. Use the maximum
of these norms on finite powers. For each $d\geq1$ there is
an integer $D$ as follows. For each $p$ and $\mu>0$ there is
$\theta\in\mathbb T^p$ with $\|\theta\|<\mu$ having this property.

Let $O\subseteq\mathbb T^p$ be open and meet the image modulo one
of every real linear subspace of $\mathbb R^p$ of codimension at
most $D$. Given $Q\geq1$ and $\eta>0$, there is a finite set $S$
of positive multiples of $Q$ with $s\theta\in O$ for all $s\in S$,
and for each $\alpha\in\mathbb T^d$ some $s\in S$ satisfies
$\|s\alpha\|<\eta$.

## Proof

Use the free phases theorem with $d+1$ angles. In its linear case,
for a suitable $D$ and $\theta$ as above, every
$\beta\in\mathbb T^{d+1}$ gives a real subspace $L$ of codimension
at most $D$ such that each open set meeting its image modulo one
contains $s\theta$ for some positive $s$ with $\|s\beta\|$
arbitrarily small. This specialization uses the linear functions
$s\mapsto a_i s$ with $a_i\in[-1/2,1/2]$ representing $\beta_i$,
each of complexity one. The complexity of a monomial $as^k$ is
$\max(\lceil|a|\rceil,k)$. Thus $d+2$ bounds both the number and
the complexity of the tests.

For $\beta=(\alpha,1/Q)$ require $\|s\beta\|<\min(\eta,1/Q)$.
The last coordinate forces $Q\mid s$. Thus the open sets
$\{\alpha:\|s\alpha\|<\eta\}$ for the allowed multiples cover the
[compact](../properties/compact.md) torus. Take a finite subcover. $\blacksquare$
