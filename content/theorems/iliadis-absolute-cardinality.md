---
name: Cardinality bound for Iliadis absolutes of ccc spaces of continuum weight
kind: transfer
operator: iliadis-absolute
clauses:
  - [~arg1.t2, ~arg1.countable-chain-condition, ~arg1.weight-at-most-c, result.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.IliadisAbsolute.card_le_two_to_c
lean_proof: "fun _ hccc hw ↦ TopologyByExample.IliadisAbsolute.card_le_two_to_c hccc hw"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), satisfies the [countable chain condition](../properties/countable-chain-condition.md), and has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), then its [Iliadis absolute](../operators/iliadis-absolute.md) $E(X)$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis $\mathcal{B}$ of $X$ with $|\mathcal{B}| \le \mathfrak{c}$. By Zorn's lemma and the countable chain condition, each regular open set $A \in \mathrm{RO}(X)$ contains a countable pairwise disjoint subfamily $\mathcal{D}_A \subseteq \mathcal{B}$ whose union is dense in $A$. Since $A = \operatorname{int}(\overline{\bigcup \mathcal{D}_A})$, the map $A \mapsto \mathcal{D}_A$ injects $\mathrm{RO}(X)$ into the set of countable subfamilies of $\mathcal{B}$, giving $|\mathrm{RO}(X)| \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$. Because $E(X)$ embeds into $S(\mathrm{RO}(X)) \subseteq \{0, 1\}^{\mathrm{RO}(X)}$, it follows that $|E(X)| \le 2^{\mathfrak{c}}$. $\blacksquare$
