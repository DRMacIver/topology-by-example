---
value: true
status: lean
lean: TopologyByExample.FuzzyFranklin.sequentialSpace
---
Every point $x \in X$ has countable excess support $E(x) = \{A \in \mathcal{A} : x(A) > \sum_{n \in A} x(n)\}$. Given a sequentially closed subset $S \subseteq X$ and a point $x \in \overline{S}$, one can extract a sequence $(y_k)$ in $S$ converging to $x$ on $\mathbb{N}$ and on the countable union of all $E(y_k)$ together with $E(x)$; sequential compactness then produces a subsequence converging to a point $z \in S$ matching $x$ on $\mathbb{N} \cup E(x)$, and repeating this process shows that $x$ itself is a sequential limit of points in $S$. $\blacksquare$
