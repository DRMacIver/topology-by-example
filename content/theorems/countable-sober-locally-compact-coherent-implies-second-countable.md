---
name: Countable sober locally compact coherent spaces are second countable
kind: implication
hypotheses: [countable, sober, locally-compact, coherent]
conclusion: second-countable
status: lean
lean: TopologyByExample.countable_sober_locallyCompact_coherent_secondCountable
---
## Statement

Every [countable](../properties/countable.md), [sober](../properties/sober.md), [locally compact](../properties/locally-compact.md), [coherent](../properties/coherent.md) space is [second countable](../properties/second-countable.md).

## Proof

Adjoin a new top point $\top$ to $X$ whose only open neighbourhood is $X \cup \{\top\}$, forming the [open extension](../operators/open-extension.md) $X^*$. The open extension is compact, and it preserves countability, sobriety, local compactness, and coherence. Thus $X^*$ is a countable, compact, sober, locally compact, coherent space, hence second countable. Since $X$ is an open subspace of $X^*$, it inherits second countability. $\blacksquare$
