---
name: 'Small diagonals on compacta of size $\aleph_1$'
kind: implication
hypotheses: [compact, t2, small-diagonal, cardinality-aleph-one]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_aleph_one
references:
- source: dow-pavlov-2006
  locator: Proposition 4
  note: The authors attribute the result for weight at most $\aleph_1$ to Hušek.
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with a [small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

Put $P=X^2\setminus\Delta_X$. Every open cover of $P$ has a subcover
of size at most $\aleph_1$, since $|P|=\aleph_1$. The same conclusion
holds whenever $X$ has a base of size at most $\aleph_1$, since then
$P$ has such a base.

We show that any such subcover has a countable subcover. Otherwise
write it as $(U_\alpha)_{\alpha<\omega_1}$. Choose $p_\alpha\in P$
outside $\bigcup_{\beta\leq\alpha}U_\beta$. Each particular point
can occur at only countably many indices, so the chosen points form
an uncountable set.

A small diagonal gives an uncountable subset whose closure in $X^2$
lies in $P$. That closure is compact, so finitely many $U_\alpha$
cover it. This is impossible, since the chosen points with indices
greater than all these $\alpha$ miss their union.

Thus $P$ is Lindelöf. A compact Hausdorff space with a
[Lindelöf deleted square is metrizable](lindelof-deleted-square-compacta.md).
$\blacksquare$
