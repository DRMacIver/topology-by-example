---
name: 'Quasicontinuity to arbitrary targets'
order: 7
status: lean
lean: TopologyByExample.ThinDeletion.quasicontinuous_iff
references:
  - source: njastad-1965-nearly-open
    locator: 'Proposition 9, p. 966'
    note: 'Quasicontinuity within an α-class.'
---
## Statement

A map $f:X\to Y$ is quasicontinuous if for every $x$, every
neighbourhood $U$ of $x$ and every neighbourhood $W$ of $f(x)$,
some nonempty open subset of $U$ maps into $W$.
This property is equivalent to quasicontinuity on $X_\kappa$,
with no separation assumption on $Y$.

## Proof

In either topology the required condition for $x,W$ is exactly
$x\in\overline{\operatorname{int} f^{-1}(W)}$. The
[closure of the interior](alpha-class.md) agrees in the two
topologies. $\blacksquare$
