---
name: Antidiagonals are closed
status: lean
lean: TopologyByExample.SorgenfreyLine.isClosed_antidiagonal
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

For every $c \in \mathbb{R}$, the antidiagonal
$L_c = \{(x, y) : x + y = c\}$ is closed in $\mathbb{S} \times \mathbb{S}$.

## Proof

The set $L_c$ is the preimage of $\{c\}$ under addition
$\mathbb{S} \times \mathbb{S} \to \mathbb{S}$, which is
[continuous](../../sorgenfrey-line/results/continuous-addition.md). The point
$c$ is closed in $\mathbb{S}$, since $\mathbb{S}$ is
[Hausdorff](../../sorgenfrey-line/t2.md). So $L_c$ is closed. $\blacksquare$
