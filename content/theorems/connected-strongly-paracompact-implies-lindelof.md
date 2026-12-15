---
name: 'Connected strongly paracompact spaces are Lindelöf'
kind: implication
hypotheses: [connected, strongly-paracompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.SatM.lindelofSpace_of_preconnected_stronglyParacompact
---
## Statement

Every [connected](../properties/connected.md) [strongly paracompact](../properties/strongly-paracompact.md)
space is [Lindelöf](../properties/lindelof.md).

## Proof

Let $X$ be connected and strongly paracompact. It suffices to show that every star-finite open cover
$\mathcal V$ of $X$ by nonempty sets is countable. Given an arbitrary open cover $\mathcal U$, take a
star-finite open refinement and discard its empty members. If the resulting cover is countable, then
choosing for each of its members a member of $\mathcal U$ containing it gives a countable subcover.

So let $\mathcal V$ be a star-finite open cover of $X$ by nonempty sets, and fix $V_0 \in \mathcal V$.
Put $\mathcal B_0 = \{V_0\}$ and let $\mathcal B_{n+1}$ consist of $\mathcal B_n$ together with all members
of $\mathcal V$ meeting some member of $\mathcal B_n$. By star-finiteness each $\mathcal B_n$ is finite.
Let $C = \bigcup_n \bigcup \mathcal B_n$. The set $C$ is open, being a union of open sets. It is also
closed. Indeed, let $x \notin C$ and choose $W \in \mathcal V$ with $x \in W$. If $W$ met $C$, say in a
point of some $B \in \mathcal B_n$, then $W$ would belong to $\mathcal B_{n+1}$ and so $x \in C$. Hence
$W$ is a neighbourhood of $x$ disjoint from $C$.

As $C \supseteq V_0 \neq \emptyset$ and $X$ is connected, $C = X$. Now every $W \in \mathcal V$ is nonempty,
so it contains a point of $C$, hence meets some member of some $\mathcal B_n$ and lies in
$\mathcal B_{n+1}$. Thus $\mathcal V = \bigcup_n \mathcal B_n$ is a countable union of finite sets, and is
countable. $\blacksquare$
