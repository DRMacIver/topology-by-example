---
name: Markov Rothberger spaces without countable tightness have a nontrivial convergent sequence
kind: implication
hypotheses:
  - markov-rothberger
  - ~countable-tightness
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.hasNontrivialConvergentSequence_of_markovRothberger_of_not_countableTightness
lean_proof: "@TopologyByExample.hasNontrivialConvergentSequence_of_markovRothberger_of_not_countableTightness _ _ h1 h2"
---
## Statement

Every [Markov Rothberger](../properties/markov-rothberger.md) space that fails [countable tightness](../properties/countable-tightness.md) [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Because every countable space has countable tightness (every subset $A \subseteq X$ is itself countable), $X$ is uncountable (and in particular nonempty). Fix a Markov winning strategy $F$ for the second player in the Rothberger game, so that at round $n$ the set $F(W_0, \dots, W_n)$ depends only on the turn number $n$ and the current open cover $W_n$, and chooses a single member $p(n, W_n)$ of $W_n$.

For each $n \in \mathbb{N}$, define
$$S_n = \bigcap_{W} p(n, W),$$
where $W$ ranges over all open covers of $X$.

*Claim 1: $\bigcup_{n \in \mathbb{N}} S_n = X$.* If some $y \in X$ lay in no $S_n$, then for each $n$ we could pick an open cover $W_n$ with $y \notin p(n, W_n)$. The sequence of covers $(W_n)_{n \in \mathbb{N}}$ would then defeat the strategy $F$ at the point $y$, a contradiction.

*Claim 2: some $S_n$ is infinite.* If every $S_n$ were finite, then $X = \bigcup_{n \in \mathbb{N}} S_n$ would be countable, contradicting uncountability. Fix $n$ with $S_n$ infinite.

*Claim 3: some $a \in X$ has $S_n$ contained in every open neighbourhood of $a$.* Otherwise, for each $z \in X$ there would be an open neighbourhood $G_z$ of $z$ with $S_n \not\subseteq G_z$. The open cover $W_0 = \{G_z : z \in X\}$ would satisfy $S_n \subseteq p(n, W_0) = G_{z_0}$ for some $z_0$, a contradiction.

Enumerating an injective sequence $(g_k)_{k \in \mathbb{N}}$ in the infinite set $S_n$ yields an injective sequence converging to $a$, since every open neighbourhood of $a$ contains all of $S_n$. $\blacksquare$
