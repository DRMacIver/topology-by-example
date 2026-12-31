---
name: Extremally disconnected pseudoradial spaces have connected quasicomponents
kind: implication
hypotheses:
  - extremally-disconnected
  - pseudoradial
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.connectedQuasicomponents_of_extremallyDisconnected_of_pseudoradial
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [pseudoradial](../properties/pseudoradial.md) space has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Fix $x_0 \in X$, and let $Q$ be the quasicomponent of $x_0$, that is, the intersection of all clopen sets containing $x_0$. We show that $Q$ is clopen and connected, whence $Q$ is contained in the connected component of $x_0$.

Let $\mathcal{F}$ be the collection of all clopen subsets of $X$ disjoint from $Q$. By Zorn's lemma, choose a maximal pairwise disjoint subfamily $\mathcal{M} \subseteq \mathcal{F}$, and set $M_0 = \bigcup \mathcal{M}$. Then $M_0$ is open as a union of open sets.

*Claim 1: $M_0$ is closed.* Because $X$ is pseudoradial, it suffices to show that no well-ordered net (or transfinite sequence) $(x_i)_{i \in I}$ in $M_0$ converges to a point $z \notin M_0$. Suppose for a contradiction that such a net converges to $z \notin M_0$. For each $i \in I$, choose $f(i) \in \mathcal{M}$ with $x_i \in f(i)$. Since $z \notin M_0$ and each $f(i)$ is closed, $X \setminus f(i)$ is an open neighbourhood of $z$; hence eventually $x_j \notin f(i)$, so eventually $f(j) \neq f(i)$.

For each $i \in I$, choose $b(i) \in I$ such that $f(r) \neq f(i)$ for all $r \ge b(i)$ (necessarily $b(i) > i$, since $b(i) \le i$ would give $f(i) \neq f(i)$). Set $J(i) = [i, b(b(i))]$. By Zorn's lemma, pick a maximal pairwise disjoint subfamily $\mathcal{N}$ of $\{J(i) : i \in I\}$, and put $A = \{f(i) : J(i) \in \mathcal{N}\}$. We verify that both $\{i : f(i) \in A\}$ and $\{i : f(i) \notin A\}$ are cofinal in $I$:
- Given $k \in I$, maximality of $\mathcal{N}$ gives $i$ with $J(i) \in \mathcal{N}$ and $k \le b(b(i))$, and then $j$ with $J(j) \in \mathcal{N}$ and $b(b(b(i))) \le b(b(j))$. Because $J(i)$ and $J(j)$ are distinct and disjoint while $b(b(i)) \in J(i)$, we must have $b(b(i)) < j$, so $j \ge k$ and $f(j) \in A$.
- For this same $j$, consider $b(j) > j \ge k$. If $f(b(j)) \in A$, say $f(b(j)) = f(\ell)$ with $J(\ell) \in \mathcal{N}$, then $\ell < b(b(j))$ (by definition of $b(b(j))$). If $j < \ell < b(b(j))$, then $\ell \in J(j) \cap J(\ell)$, so disjointness forces $J(j) = J(\ell)$ and hence $j = \min J(j) = \min J(\ell) = \ell$, a contradiction. Otherwise $\ell \le j$: if $\ell = j$ this contradicts $f(b(j)) \neq f(j)$; if $\ell < j$, then disjointness of $J(j)$ and $J(\ell)$ forces $b(b(\ell)) < j$, so $b(\ell) < b(b(\ell)) < j < b(j)$, contradicting $f(b(j)) \neq f(\ell)$. Thus $f(b(j)) \notin A$.

Now let $V = \bigcup (\mathcal{M} \cap A)$. Then $V$ is open, and cofinality of $\{i : f(i) \in A\}$ implies $z \in \overline{V}$. By extremal disconnectedness, $\overline{V}$ is open, so eventually $x_i \in \overline{V}$. By cofinality of $\{i : f(i) \notin A\}$, there exists $i$ with $x_i \in \overline{V}$ and $f(i) \notin A$. As $f(i)$ is an open neighbourhood of $x_i$, it must meet $V$, so it meets some $U \in \mathcal{M} \cap A$. Because $f(i) \neq U$, this contradicts pairwise disjointness of $\mathcal{M}$. Hence $M_0$ is closed, and therefore clopen.

*Claim 2: $Q = X \setminus M_0$.* Every member of $\mathcal{M}$ is disjoint from $Q$, so $Q \subseteq X \setminus M_0$. Conversely, suppose $w \notin Q$ and $w \notin M_0$. Then there exists a clopen set $K$ with $x_0 \in K$ and $w \notin K$. The set $D = (X \setminus K) \cap (X \setminus M_0)$ is clopen, disjoint from $Q$, and disjoint from every member of $\mathcal{M}$. By maximality of $\mathcal{M}$, we have $D \in \mathcal{M}$, contradicting $w \in D$ and $w \notin M_0$. Thus $Q = X \setminus M_0$, so $Q$ is clopen.

*Claim 3: $Q$ is connected.* Suppose $Q \subseteq U \cup V$ with $U, V$ open in $X$ and $Q \cap U$, $Q \cap V$ nonempty and disjoint. Exchanging $U$ and $V$ if necessary, assume $x_0 \in U$. Since $Q$ is clopen and $Q \cap U = Q \setminus V$, the set $Q \cap U$ is clopen in $X$ and contains $x_0$. By definition of the quasicomponent, $Q \subseteq Q \cap U$, contradicting $Q \cap V \neq \emptyset$. Therefore $Q$ is connected, so it lies in the connected component of $x_0$. $\blacksquare$
