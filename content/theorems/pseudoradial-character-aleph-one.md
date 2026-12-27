---
name: 'Pseudoradiality at character at most the first uncountable cardinal'
kind: general
concerns: {properties: [pseudoradial, sequentially-compact, countably-compact, regular]}
status: lean
lean: TopologyByExample.MartinPower.pseudo_iff
---
## Statement

A [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md)
space of character at most $\aleph_1$ is
[pseudoradial](../properties/pseudoradial.md) if and only if
it is [sequentially compact](../properties/sequentially-compact.md).

## Proof

*Sufficiency.* Suppose the space is sequentially compact. Let
$A$ contain the limits of all its convergent transfinite
sequences. Then $A$ is sequentially compact, since any sequence
in $A$ has a convergent subsequence whose limit must lie in $A$.
Thus $A$ is countably compact.

At $x\in\overline A$ choose a local base indexed by a subset of
$\omega_1$. Inside each basic neighbourhood take a closed
neighbourhood $C_\xi$ of $x$. For every $\alpha<\omega_1$ the
$C_\xi$ with $\xi\leq\alpha$ form a countable family whose
finite intersections meet $A$. Countable compactness gives a
point $x_\alpha\in A$ in all of them. The transfinite sequence
$(x_\alpha)_{\alpha<\omega_1}$ converges to $x$, so $x\in A$.
Hence $A$ is closed.

*Necessity.* Every
[countably compact pseudoradial space is sequentially compact](countably-compact-pseudoradial-sequentially-compact.md).
$\blacksquare$
