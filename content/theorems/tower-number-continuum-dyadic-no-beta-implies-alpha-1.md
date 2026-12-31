---
name: 'Under $\mathfrak t=\mathfrak c$, dyadic compacta without $\beta\mathbb N$ have $\alpha_1$'
kind: implication
hypotheses: [dyadic, ~contains-beta-nat]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_one_of_no_beta
lean_proof: "@TopologyByExample.CompactHausdorff.dyadic_one_of_no_beta X t h1 h2 (TopologyByExample.Alpha.bounding_of_tower a1)"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [dyadic](../properties/dyadic.md) space containing no
[copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The inequalities [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md) give
$\mathfrak b=\mathfrak c$. Suppose $\alpha_1$ fails. The
[weight criterion](dyadic-alpha-weight-criterion.md) gives weight at
least $\mathfrak b$. Since $\mathfrak b$ is
[regular](bounding-number-regular.md) and
[uncountable](bounding-number-bounds.md), the space contains a
[copy of $2^{\mathfrak b}$](regular-weight-dyadic-cube.md). This cube
[contains $\beta\mathbb N$](power-copy-beta-nat.md) because
$\mathfrak b=\mathfrak c$, a contradiction. $\blacksquare$
