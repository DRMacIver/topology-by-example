---
name: Linearly orderable spaces with the countable chain condition are first countable
kind: implication
hypotheses: [linearly-orderable, countable-chain-condition]
conclusion: first-countable
axioms: []
status: lean
lean: TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc
references:
  - source: engelking
    locator: "3.12.4(a)"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[first countable](../properties/first-countable.md).

## Proof

Let $<$ be a linear order inducing the topology of $X$. It suffices to show that for
every $a \in X$, the initial segment $\{x \in X : x < a\}$ has a countable cofinal
subset; applying the same argument to the reversed order gives a countable coinitial
subset of $\{x \in X : x > a\}$, and the open intervals with endpoints in these two
countable sets form a countable neighbourhood base at $a$.

Fix $a \in X$. If $\{x : x < a\}$ has a greatest element $m$, then $\{m\}$ is a
countable cofinal subset. Otherwise, for every $b < a$ there exist $c, d$ with
$b < c < d < a$, so the open interval $(b, d)$ is nonempty and lies below $a$. By
Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{S}$ of nonempty open
intervals $(u, v)$ with $v < a$. By the countable chain condition, $\mathcal{S}$ is
countable, so the set $E$ of right endpoints $v$ of intervals in $\mathcal{S}$ is a
countable subset of $\{x : x < a\}$. If some $b < a$ lay strictly above every point of
$E$, choosing $b < c < d < a$ would yield a nonempty open interval $(b, d)$ disjoint
from every member of $\mathcal{S}$, contradicting maximality. Hence $E$ is cofinal in
$\{x : x < a\}$. $\blacksquare$
