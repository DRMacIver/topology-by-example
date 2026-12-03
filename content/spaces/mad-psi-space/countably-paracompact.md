---
value: false
status: lean
lean: TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
references:
- source: gillman-jerison
  locator: Problem 5I, p. 79
---
## Proof

The set $P$ of added points is closed (its complement $\mathbb{N}$ is open) and discrete (each $\{p_A\} \cup A$ meets $P$ only at $p_A$), and contains one point for each infinite binary sequence, so $|P| \ge \mathfrak{c}$. The space is [separable](separable.md). By the theorem that [a separable space with a closed discrete subspace of size continuum is not countably paracompact](../../theorems/jones-lemma-countably-paracompact.md), the space is not countably paracompact. $\blacksquare$
