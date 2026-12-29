---
name: The union of the supports of a compact set is compact
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [compact]
status: lean
lean: TopologyByExample.FiniteSupportExtension.isCompact_supports
---
## Statement

If $K$ is a compact subset of the
[finite support extension](../operators/finite-support-extension.md)
$F(X)$, then
$$
S(K)=\bigcup_{z\in K}\operatorname{supp}(z)
$$
is a compact subset of $X$.

## Proof

Let $\mathcal U$ cover $S(K)$ by open subsets of $X$.
For each finite $\mathcal V\subseteq\mathcal U$ put
$$
W_{\mathcal V}=\{z\in F(X):\operatorname{supp}(z)\subseteq\bigcup\mathcal V\}.
$$
This set is open. Its trace on $X$ is $\bigcup\mathcal V$, and
whenever it contains a vertex it contains every point whose support
is contained in that vertex's support.

The sets $W_{\mathcal V}$ cover $K$ because each support is finite.
Take a finite subcover of $K$. The union of the corresponding
subfamilies $\mathcal V$ is a finite subcover of $S(K)$. $\blacksquare$
