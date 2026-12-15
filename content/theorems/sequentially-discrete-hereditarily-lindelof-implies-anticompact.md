---
name: Hereditarily Lindelöf sequentially discrete spaces are anticompact
kind: implication
hypotheses: [sequentially-discrete, hereditarily-lindelof]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [anticompact](../properties/anticompact.md).

## Proof

Let $X$ be sequentially discrete. We use two facts.

*(a) Every point $p$ has an open neighbourhood missing infinitely many points of a given infinite set $A$.* Otherwise every neighbourhood of $p$ contains all but finitely many points of $A$, so an injective sequence in $A$ converges to $p$ without being eventually constant. Applying (a) to the points of a finite set $E$ one at a time, each time to the points of $A$ not yet covered, gives an open set containing $E$ and missing infinitely many points of $A$.

*(b) If $F_0 \supseteq F_1 \supseteq \cdots$ are infinite closed sets and $F_0$ is compact, then $\bigcap_n F_n$ is infinite.* Suppose $E = \bigcap_n F_n$ is finite, and choose $k_n \in F_n \setminus E$. Infinitely many of the $k_n$ are distinct, since a point equal to $k_m$ for infinitely many $m$ would lie in every $F_n$, hence in $E$. By (a) some open $O \supseteq E$ misses infinitely many of the points $k_n$. The compact sets $F_n \setminus O$ decrease and have empty intersection, so some $F_N \setminus O$ is empty, that is $F_N \subseteq O$. Then $k_n \in O$ for every $n \ge N$, so $O$ misses only finitely many of the points $k_n$, a contradiction.

Now let $K$ be a compact subspace; it is again hereditarily Lindelöf and sequentially discrete. Suppose $K$ is infinite. Order the infinite closed subsets of $K$ by inclusion and let $\mathcal C$ be a chain of them. The complement of $\bigcap \mathcal C$ is covered by the complements of the members of $\mathcal C$, so by the Lindelöf property countably many of them suffice, and since $\mathcal C$ is a chain, $\bigcap \mathcal C$ is the intersection of a decreasing sequence of members of $\mathcal C$, or of a least member. By (b) it is infinite. Zorn's lemma therefore gives a minimal infinite closed subset $F$ of $K$. Take $p \in F$; by (a) it has an open neighbourhood $U$ missing infinitely many points of $F$. Then $F \setminus U$ is an infinite closed set strictly smaller than $F$, contradicting minimality. So $K$ is finite. $\blacksquare$
