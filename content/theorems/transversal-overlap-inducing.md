---
name: The full transversal dichotomy on all induced topologies
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [indiscrete-countable-prod, kolmogorov-quotient]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFull_iff_all_inducing
---
## Statement

A space $Y$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md) if and only if
every space $X$ admitting a map $f:X\to Y$ that
[induces the topology](transversal-row-lift.md) of $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

*From overlapping rows to induced topologies.* Fix $x\in X$.
By the [fibre multiplicity test](transversal-full-fibres.md),
the full dichotomy at $x$ asks for the unrestricted test at $f(x)$
on just those rows $S_n$ that satisfy
$$
 |\{n:z\in S_n\}|\le |f^{-1}\{z\}|\qquad(z\in Y).
$$
The hypothesis on $Y$ covers all these rows.

*From induced topologies to overlapping rows.* Use the
[countable indiscrete product](../operators/indiscrete-countable-prod.md)
$Y\times I_{\aleph_0}$, with $I_{\aleph_0}$ the natural numbers
in the indiscrete topology. The open sets of the product are exactly
the sets $V\times I_{\aleph_0}$ for $V$ open in $Y$, so the first
projection induces its topology. For any $y\in Y$ apply the fibre
multiplicity test to the full dichotomy at $(y,0)$. Each fibre
is infinite and a point occurs in at most countably many rows.
Thus every sequence of rows converging to $y$ is allowed. This gives
the unrestricted full dichotomy at $y$. $\blacksquare$

## Consequences

The proof gives a single test space. The full dichotomy holds on
$Y\times I_{\aleph_0}$ exactly when the unrestricted full dichotomy
holds on $Y$. The same condition on $Y$ can also be tested using
[the square $Y\times Y$](transversal-full-square.md) or
[finite sets of copies over countably many points](transversal-overlap-finite.md).

More generally, suppose $f:X\to Y$ induces the topology of $X$ and
every fibre is infinite. The same multiplicity argument gives the
full dichotomy at $x$ if and only if the unrestricted full dichotomy
holds at $f(x)$.

The unrestricted full dichotomy itself passes from $Y$ to $X$
along every inducing map $f:X\to Y$. Indeed, if $g:Z\to X$
induces the topology of $Z$, so does $f\circ g$. The theorem gives
the full dichotomy on every such $Z$. Applying it again gives the
unrestricted full dichotomy on $X$.

If $f$ is onto, choose a section $s:Y\to X$. Since
$s^{-1}(f^{-1}(V))=V$ for each open $V$ of $Y$, the section
induces the topology of $Y$. This gives the converse. In particular
the unrestricted full dichotomy holds on $X$ exactly when it holds
on its [Kolmogorov quotient](../operators/kolmogorov-quotient.md),
since every open set of $X$ is a union of indistinguishability
classes.
