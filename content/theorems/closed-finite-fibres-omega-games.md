---
name: 'The ω-Rothberger and ω-Menger properties lift through closed maps with finite fibres'
kind: general
concerns:
  properties: [omega-menger, omega-rothberger]
status: lean
lean: TopologyByExample.SplitLuzin.transfer
---
## Statement

Let $p:X\to Y$ be a closed map with finite fibres. The
[ω-Rothberger](../properties/omega-rothberger.md) and
[ω-Menger](../properties/omega-menger.md) properties pass from $Y$
to $X$. In the corresponding games a winning strategy for the
selector on $Y$ gives one on $X$ with the same memory restriction,
including Markov and two-move strategies. Neither continuity nor
surjectivity is required.

## Proof

Replace each member $U$ of an open ω-cover of $X$ by
$$
U^*=\{y:p^{-1}(y)\subseteq U\}=Y\setminus p(X\setminus U).
$$
This is open and is proper whenever $U$ is proper. The sets $U^*$
form an ω-cover since every finite subset of $Y$ has finite inverse
image. For each cover fix one representative $U$ for each $U^*$.

Play the translated covers on $Y$ and return the chosen
representatives on $X$. This preserves the number of permitted
choices. If $F\subseteq X$ is finite, some selected $U^*$ contains
$p(F)$, so the representative contains $F$. Translation in either
direction uses only the current move and response. The argument
also works when the selector sees the entire sequence in advance. $\blacksquare$
