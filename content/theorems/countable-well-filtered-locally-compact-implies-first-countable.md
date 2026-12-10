---
name: Countable well-filtered locally compact spaces are first countable
kind: implication
hypotheses:
  - countable
  - well-filtered
  - locally-compact
conclusion: first-countable
status: lean
lean: TopologyByExample.OpenProblemTheorems.firstCountableTopology_of_countable_wellFiltered_locallyCompact
---
## Statement

Every [countable](../properties/countable.md), [well-filtered](../properties/well-filtered.md), [locally compact](../properties/locally-compact.md) space is [first countable](../properties/first-countable.md).

## Proof

Fix $x \in X$ and enumerate $X = \{e_n : n \in \mathbb{N}\}$. For each $n$, set $V_n = X$ if $x \in \overline{\{e_n\}}$ and $V_n = X \setminus \overline{\{e_n\}}$ otherwise; each $V_n$ is an open neighbourhood of $x$. Since $X$ is locally compact and the saturation of a compact set is compact and stays inside any open set containing it, every neighbourhood of $x$ contains a compact saturated neighbourhood of $x$. Recursively choose compact saturated neighbourhoods $K_0 \supseteq K_1 \supseteq \cdots$ of $x$ with $K_{n+1} \subseteq K_n \cap V_n$. Given any open neighbourhood $O$ of $x$, every $y \notin O$ equals some $e_n$ with $x \notin \overline{\{e_n\}}$, so $y \notin V_n$ and hence $y \notin K_{n+1}$. Thus $\bigcap_{n \in \mathbb{N}} K_n \subseteq O$. By well-filteredness, $K_n \subseteq O$ for some $n$. Therefore $\{K_n : n \in \mathbb{N}\}$ is a countable neighbourhood base at $x$. $\blacksquare$
