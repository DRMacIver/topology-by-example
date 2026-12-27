---
name: 'Strict Schwarz lemma for a noninjective map'
kind: general
concerns: {properties: [simply-connected]}
status: lean
lean: TopologyByExample.norm_deriv_lt_one_of_not_injOn
---
## Statement

Let $f$ be a holomorphic self-map of a proper simply connected plane
domain $\Omega$. If $f$ is not injective, then $|f'(z)|<1$ at every
fixed point $z\in\Omega$.

## Proof

By the Riemann mapping theorem there is a conformal bijection from $\Omega$
to the unit disc taking $z$ to zero. Conjugating by it preserves the derivative
at the fixed point by the chain rule. The Schwarz lemma bounds the modulus
of that derivative by one. Equality would make the disc map a rotation,
contradicting failure of injectivity. $\blacksquare$
