---
value: true
status: lean
lean: instance
---
(1) The space $P$ is semiregular. Let $W$ be open in $P$. We show that each point of $W$ has an open neighbourhood $B\subseteq W$ that is the interior of its closure. For $o$ we can take $B=P$. For the point $q_{m,n}$ we take $B=\{q_{m,n}\}$, and for the other points we take a set $B=B_J$ or $B=B_J\cup\{\omega\}$ with
$$
B_J=\{e\}\cup\{p_{m,n},q_{m,n}:(m,n)\in J\},\qquad J\subseteq\mathbb N\times\mathbb N,\ J\neq\mathbb N\times\mathbb N.
$$
For $e$ let $J=\emptyset$ and $B=B_J$, and for $p_{m,n}$ let $J=\{(m,n)\}$ and $B=B_J$. For $\omega$ let $J$ be the set of pairs $(m,n)\neq(0,0)$ with $p_{m,n},q_{m,n}\in W$, and let $B=B_J\cup\{\omega\}$. These sets are open and contained in $W$.

Let $G$ be an open set contained in the closure of $B$. If $q_{m,n}\in G$, then $q_{m,n}\in B$, because this point is open. Suppose first that $B=\{q_{m,n}\}$. The set $\{e\}$ is open and disjoint from $B$, so $e\notin G$. Then $G$ contains only points $q_{k,l}$, and $G\subseteq B$. Now suppose that $B=B_J$ or $B=B_J\cup\{\omega\}$. The point $e$ belongs to $B$. If
$p_{m,n}\in G$, then $q_{m,n}\in G$, so $(m,n)\in J$ and $p_{m,n}\in B$. We have $o\notin G$, because otherwise $G=P$ and $J=\mathbb N\times\mathbb N$. If $\omega\in G$, then for all but finitely many $m$ we have $(m,n)\in J$ for all but finitely many $n$. This is not the case for the sets $J$ chosen for $e$ and
$p_{m,n}$, so $B$ is the set chosen for $\omega$, and $\omega\in B$. Hence $G\subseteq B$.

(2) The space $X$ is metrizable, so it is [regular](../../theorems/metrizable-implies-regular.md) and hence [semiregular](../../theorems/regular-implies-semiregular.md). The claim follows from the theorem on
[refining along a map with dense fibres to a semiregular space](../../theorems/dense-fibre-refinement-semiregular.md). $\blacksquare$
