---
name: Compact Hausdorff hereditarily paracompact spaces are Fréchet–Urysohn
kind: implication
hypotheses: [compact, t2, hereditarily-paracompact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $x \in \overline{S} \setminus S$. The open subspace $Y = X \setminus \{x\}$ is locally compact, Hausdorff, and paracompact, so it decomposes into pairwise disjoint clopen $\sigma$-compact subspaces $Y = \bigsqcup_{\alpha} Y_\alpha$. If $S$ meets infinitely many summands $Y_{\alpha_n}$, choosing $s_n \in S \cap Y_{\alpha_n}$ yields a sequence converging to $x$, because every compact subset of $Y$ meets only finitely many summands. Otherwise $S$ lies in a finite union $Z$ of summands, which is $\sigma$-compact and clopen in $Y$; writing $Z = \bigcup_{n=0}^{\infty} K_n$ as an increasing union of compact subsets of $Y$, each $S \setminus K_n$ is nonempty because $x \in \overline{S} \setminus K_n$, and any choice $s_n \in S \setminus K_n$ converges to $x$. $\blacksquare$
