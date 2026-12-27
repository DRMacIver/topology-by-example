---
name: 'Finitely many parameters for a prescribed multiplier'
status: lean
lean: TopologyByExample.finite_parameters_of_multiplier
order: 19
---
## Statement

Fix $p\ge1$ and $\mu\in\mathbb C$. There are only finitely many
parameters $c$ with some $z$ satisfying
$f_c^p(z)=z$ and $(f_c^p)'(z)=\mu$.

## Proof

Use the resultant in $z$ of $f_c^p(z)-z$ and $(f_c^p)'(z)-\mu$.
This is a polynomial in $c$. The first polynomial is monic of
degree $2^p$, so after specialisation the resultant is the product
of the second polynomial over its roots, counted with multiplicity.
Thus its zeros are exactly the desired parameters.

Take $R=\max(1,|\mu|)$ and $|c|>\max(8,2R^2)$.
The [parameter bound](parameter-bound.md) forces every point
of $K_c$ to have modulus greater than $R$. Every periodic orbit
lies in $K_c$, so every factor of its derivative product has
modulus greater than $2R$. Thus no multiplier is $\mu$ for this
parameter. The resultant is a nonzero polynomial and has finitely
many roots. $\blacksquare$
