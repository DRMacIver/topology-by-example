---
name: 'From full transversals to tails of every row using a family of converging sets'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, second-countable, completely-baire, baire]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.of_positive
---
## Statement

Fix $x\in X$ and $D\subseteq X$. Write $A\to x$ if each
neighbourhood of $x$ misses only finitely many points of $A$.
Let $(S_i)_{i\in\mathbb N}$ be pairwise disjoint countably infinite
subsets of $D$ converging to $x$. Suppose every
[thinning of the rows](../properties/full-transversal-dichotomy.md)
admits a full transversal converging to $x$.

Let $P$ be [second countable](../properties/second-countable.md)
and [completely Baire](../properties/completely-baire.md). Suppose
a family $(C_p)_{p\in P}$ of subsets of $X$ satisfies the following
conditions.

* Each $C_p$ converges to $x$.
* For each $z\in D$ the set $\{p\in P\mid z\in C_p\}$ is open.
* Every countable subset of $D$ converging to $x$ lies in some $C_p$.

Then a single set converging to $x$ contains all but finitely
many points of every $S_i$.

## Proof

Write $C(V)=\bigcup_{p\in V}C_p$ for $V\subseteq P$. We first
give two facts about the parameters that use only the hypotheses
on $P$ and the openness of the membership sets. We then use them
to decide which points to remove from the rows.

*A closed remainder.* Let $\mathcal W$ be any family of subsets
of $P$ with no countable subfamily covering $P$. Remove the union
$G$ of all open sets covered by countably many members of
$\mathcal W$. This union is itself covered by countably many
members. Indeed, fix a countable base and take just the basic open
sets covered in this way. Their union is still $G$. Hence
$K=P\setminus G$ is nonempty and closed. No nonempty relatively
open part $V$ of $K$ lies in a member of $\mathcal W$. To see
this, write $V=K\cap U$ with $U$ open in $P$. Such a member
together with the countable cover of $G$ would cover $U$, forcing
$U\subseteq G$.

*Finite intersections on an open set.* Let $K$ be any nonempty
closed subset of $P$ and let $T\subseteq D$ be countable. Suppose
$T\cap C_p$ is finite for every $p\in K$. Then some nonempty
relatively open $V\subseteq K$ has $T\cap C(V)$ finite. Indeed,
for each finite $F\subseteq T$ the set
$$
 \{p\in K\mid T\cap C_p\subseteq F\}
$$
is closed in $K$, since its complement is the union of the open
membership sets for $z\in T\setminus F$, restricted to $K$.
These countably many closed sets cover $K$. Since $K$ is a
[Baire space](../properties/baire.md), one has nonempty interior.

*Choosing the remainder.* Call $E\subseteq X$ *large* if it meets
infinitely many rows in infinite sets. Take
$$
 \mathcal W=\{W\subseteq P\mid X\setminus C(W)\text{ is large}\}.
$$
Suppose a countable subfamily covers $P$. Since the empty set
converges to $x$, the third hypothesis ensures $P$ is nonempty.
List the cover as $(W_j)$, with repetitions if necessary. By
[simultaneous selection](transversal-simultaneous.md), some subset
of $\bigcup_i S_i$ converges to $x$ and meets each $X\setminus C(W_j)$
infinitely. This subset is countable, so it lies in some $C_p$.
Choose $j$ with $p\in W_j$. Our subset then misses
$X\setminus C(W_j)$ entirely, a contradiction.

Take the closed remainder $K$ from the first observation. List a
base of nonempty relatively open sets in $K$ as $(V_j)$, repeating
members if the base is finite. For each $j$ the set
$E_j=X\setminus C(V_j)$ meets only finitely many rows infinitely,
since otherwise $V_j$ itself would belong to $\mathcal W$.

*Keeping tails of all rows.* Apply the [trimming lemma](transversal-trimming.md)
to the $E_j$. It gives $A\subseteq\bigcup_i S_i$ containing almost
all of each row and meeting a set $T$ only finitely whenever $T$
meets each row finitely and $T\setminus E_j$ is finite for some $j$.

For a neighbourhood $U$ of $x$, take $T=(\bigcup_i S_i)\setminus U$.
This set is countable and meets every row and every $C_p$ finitely.
By the second observation there is a nonempty relatively open
$V\subseteq K$ with $T\cap C(V)$ finite. Choose $V_j\subseteq V$.
Then $T\setminus E_j=T\cap C(V_j)$ is finite. Thus $A\setminus U$
is finite, proving $A\to x$. $\blacksquare$
