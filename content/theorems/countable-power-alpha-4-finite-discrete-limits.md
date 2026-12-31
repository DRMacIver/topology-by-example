---
name: 'Finitely many sequences reach the closure of a countable set when discrete subspaces are finite and the countable power has $\alpha_4$'
kind: general
concerns:
  properties: [alpha-4, no-infinite-discrete-subspace, frechet-urysohn]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Joint.finite_sequences_of_no_infinite_discrete
---
## Statement

Let $X$ have [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
and suppose its [countable power](../operators/countable-power.md)
has [$\alpha_4$](../properties/alpha-4.md).
For every countable $S\subseteq X$, finitely many sequences in
$S$ have sets of limits whose union covers $\overline S$.

## Proof

Choose a [dense Noetherian subspace](no-infinite-discrete-subspace-dense-noetherian.md)
$D$ of $S$. The countable power of $D$ embeds in that of $X$,
so it [inherits $\alpha_4$](alpha-properties-hereditary.md).
By the [Noetherian case](countable-power-alpha-4-noetherian-limits.md)
there are finitely many sequences in $D$ whose limits cover $D$.

Regard these sequences as sequences in $X$. The set of limits in
$X$ of each sequence is closed. Indeed, if $x$ is not a limit,
some open neighbourhood of $x$ fails to contain a tail of the
sequence. That neighbourhood contains no limit. Thus the union of
the finitely many sets of limits is closed, so it contains
$\overline D=\overline S$. $\blacksquare$
