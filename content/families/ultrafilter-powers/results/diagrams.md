---
name: 'A countable closed obstruction'
order: 16
when: [not-p-point]
status: lean
lean: TopologyByExample.Canjar.closed_obstruction
references:
  - source: kunen-medini-zdomskyy-2015-p-filters
    locator: 'Theorem 10, implication (6) to (1), p. 7'
    note: 'The construction of a closed countable crowded subspace from a failed pseudointersection.'
---
## Statement

If $p$ is not a $P$-point, each nonempty power of $p$ contains a
countable closed subspace that fails to be Baire.

## Proof

Take $A_i\in p$ with no pseudointersection in $p$, and put
$$
 r(k)=\min\bigl(\{k\}\cup\{i:k\notin A_i\}\bigr).
$$
Each $T_n=\{k:r(k)\ge n\}$ belongs to $p$, since it contains
$[n,\infty)\cap\bigcap_{i<n} A_i$. Every $D\in p$ meets some
level of $r$ infinitely. Otherwise $D\setminus A_i$ would be
finite for every $i$, since it can only meet levels up to $i$.

Let $Q$ consist of the sets $D\in p$ satisfying
$$
 k\in D,\quad j\le k,\quad r(j)\ge r(k)\quad\Longrightarrow\quad j\in D.
$$
Each failure is witnessed by two entries, so $Q$ is closed in $p$.
It contains every $T_n$. For $D\in Q$ let $i$ be the first level
it meets infinitely. Then $D$ contains $T_i$, since for any $j\in T_i$
one may use a $k\ge j$ at level $i$ in $D$. Only finitely many
points of $D$ lie outside $T_i$. Hence $Q$ is countable.

For any $m$ replace $D$ by $D\cap([0,m]\cup T_{i+1})$. This set
still satisfies the implication and contains $T_{i+1}$, so lies
in $Q$. It agrees with $D$ through $m$ but omits infinitely many
points at level $i$. Thus $Q$ is crowded. Its countably many
open dense complements of singletons have empty intersection.

The constant arrays give a closed embedding of $p$ into every
nonempty power, and carry $Q$ to the required subspace. $\blacksquare$
