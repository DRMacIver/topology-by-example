---
value: true
status: proved
---
## Proof

Let $\mathcal{B}$ consist of the intervals $(p, q)$ and the sets
$(p, q) \setminus K$ with $p < q$ rational. It is countable, and its members are
open: $(p, q) = (p, q) \setminus \emptyset$ and
$(p, q) \setminus K = (p, q) \setminus ((p, q) \cap K)$ are of the form
$U \setminus B$ with $B \subseteq K$.

It is a base. Let $W = U \setminus B$ be open and $x \in W$. Choose rationals
$p < x < q$ with $(p, q) \subseteq U$.

- If $x \notin K$, then $x \in (p, q) \setminus K \subseteq U \setminus B$, since
  $B \subseteq K$.
- If $x \in K$, say $x = 1/n$, then $x$ is isolated in $K$ in the Euclidean
  topology, so shrinking we may take $(p, q) \cap K = \{x\}$. As $x \in W$,
  $x \notin B$, so $(p, q) \cap B = \emptyset$ and
  $x \in (p, q) \subseteq U \setminus B$.

In both cases a member of $\mathcal{B}$ contains $x$ and lies in $W$.
$\blacksquare$

First countability, separability and the Lindelöf property follow.
