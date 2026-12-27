---
name: 'Weight and $\pi$-weight'
order: 26
status: lean
lean: TopologyByExample.MichaelScale.Scale.weights
---
## Statement

The weight and $\pi$-weight of $M_s^I$ both equal
$\max(\mathfrak b,|I|)$.

## Proof

The [size](finite-size.md) and first countability of one factor
give a base of size at most $\mathfrak b$. Use finitely supported
cylinders for the upper bound in the product. A $\pi$-base must
refine the $\mathfrak b$ disjoint cylinders specifying an isolated
range in one coordinate. Also, the supports of basic cylinders chosen
inside its members must cover $I$, since otherwise a restriction
on a fresh coordinate would contain none of them. $\blacksquare$
