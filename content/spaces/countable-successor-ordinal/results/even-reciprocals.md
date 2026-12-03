---
name: An open subset whose closure is not open
status: lean
lean: TopologyByExample.BookIllustrations.even_reciprocals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

In $H_0 = \{0\} \cup \{1/n : n \ge 1\}$ with the subspace topology of $\mathbb{R}$, the set
$$E = \{1/(2n + 2) : n \in \mathbb{N}\}$$
is open and has closure $E \cup \{0\}$ in $H_0$, and this closure is not open in $H_0$.

## Proof

Every nonzero point $1/m$ of $H_0$ is isolated in $H_0$, so $E$ is open in $H_0$. The sequence
$(1/(2n + 2))_{n \in \mathbb{N}}$ converges to $0$, so $0 \in \overline{E}$. Conversely,
$E \cup \{0\}$ is compact (any open set containing $0$ contains all but finitely many terms of
$E$) and hence closed in the Hausdorff space $H_0$; thus $\overline{E} = E \cup \{0\}$.

Finally, the sequence $(1/(2n + 1))_{n \in \mathbb{N}}$ of odd reciprocals also converges to $0$
in $H_0$ while lying entirely outside $E \cup \{0\}$. Hence $E \cup \{0\}$ contains no
neighbourhood of $0$ in $H_0$, so $\overline{E}$ is not open in $H_0$. $\blacksquare$
