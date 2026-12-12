---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_countablyTightSpace
references:
  - {source: pi-base, locator: "S000109, P000081"}
---
## Proof

Partition $\mathbb{N}$ into infinite sets $R_0,R_1,\ldots$, called rows.
For every infinite $T\subseteq\mathbb{N}$, the construction selects a point
of $P$ in the closure of $\{\hat{m}:m\in T\}$, hence in $\widehat{T}$.
In particular, choose $c_n\in P\cap\widehat{R_n}$ for each $n$. These points
are distinct because the rows are disjoint. Apply the construction once more
to obtain $p\in P$ in the closure of $\{c_n:n\in\mathbb{N}\}$ but distinct
from every $c_n$.

Call a subset of $\mathbb{N}$ *thin* if it meets each row in a finite set.
No thin set $T$ belongs to $p$. Indeed, $T\cap R_n$ is finite and $c_n$ is
nonprincipal, so $T\notin c_n$. The clopen set $\widehat{T}$ thus misses
every $c_n$ and hence misses $p$.

Let $A$ consist of the points of $P$ containing some thin set.
For $E\in p$, the neighbourhood $\widehat{E}$ contains infinitely many
$c_n$, since removing finitely many of them leaves a neighbourhood of $p$.
Thus $E$ meets infinitely many rows. Choosing one point in each nonempty
intersection $E\cap R_n$ gives an infinite thin set $T\subseteq E$.
Some point of $P$ contains $T$, so $\widehat{E}$ meets $A$. This proves
$p\in\overline{A}$.

For any nonempty countable subset of $A$, list its points as $q_0,q_1,\ldots$,
allowing repetitions. Choose thin sets $S_i\in q_i$ and put
$$
T=\bigcup_{n\in\mathbb{N}}\left(R_n\cap\bigcup_{i\le n}S_i\right).
$$
This set is thin. For each $i$, the set $S_i\setminus T$ is finite, since
it meets only the first $i$ rows and $S_i$ is thin. Hence $T\in q_i$ by
nonprincipality. The closed set $\widehat{T}\cap X$ contains every $q_i$
and misses $p$. Thus no countable subset of $A$ has $p$ in its closure.
$\blacksquare$
