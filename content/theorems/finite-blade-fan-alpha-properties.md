---
name: 'The $\alpha$-properties of the finite blade fan'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [finite-blade-fan]
status: lean
lean: TopologyByExample.Alpha.Refinement.cantor_blades_iff
---
## Statement

For $k=1,2,3,4$, the [finite blade fan](../operators/finite-blade-fan.md)
over $X$ has $\alpha_k$ if and only if $X$ does. It has
$\alpha_{1.5}$ if and only if $X$ has $\alpha_1$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

Write $C=\{0,1\}^{\mathbb N}$ for the Cantor space. The fan refines
the uniform-height cone $K$ over $X\times C$ by deleting sets in
the ideal $\mathcal J$ of subsets of finitely many blades bounded
away from the apex.

First assume the required property of $X$. The Cantor space is first
countable, and the sequences having a single $1$ converge to the zero
sequence as the exceptional position increases. The
[cylinder criterion](alpha-cylinder-criterion.md) and the
[uniform cone theorem](uniform-cone-alpha-properties.md) therefore
give the desired $\alpha$-property of $K$.

A countable subset $D$ of $K$ meets at most countably many blades.
For each of those blades take its parts at height at least $1/n$ for
$n\ge1$. These countably many sets belong to $\mathcal J$, and the
trace on $D$ of any $E\in\mathcal J$ lies in a finite union of them.
The [small trace criterion](alpha-ideal-refinement.md) thus gives the
same property in the fan.

Conversely, the height-one slice of $K$ is homeomorphic to
$(X\times C)\times C$, by splitting the Cantor coordinates into
even and odd positions. Each member of $\mathcal J$ meets that slice
in only finitely many points. Hence the
[reflection criterion](alpha-ideal-refinement-cylinder.md) recovers
the fan's $\alpha$-property on $X\times C$. Apply the
[cylinder criterion](alpha-cylinder-criterion.md) to recover the
stated condition on $X$. $\blacksquare$
