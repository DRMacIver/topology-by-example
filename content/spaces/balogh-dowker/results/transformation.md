---
name: The transformation exists
order: 1
status: lean
lean: TopologyByExample.Balogh.exists_symmetric_diagonal
---
## Statement

Let $I=\mathcal P(\mathbb N)$. There is a map $d:\mathcal P(I)\to\mathcal P(I)$ that satisfies the diagonal condition, avoids countable sets and is symmetric, in the sense of the definition of [Balogh's Dowker space](../index.md).

## Proof

**A map for countable sets of exclusions.** We first construct a map $d_0$ that satisfies the diagonal condition even when the sets $h(a)$ are only required to be countable. A catalogue is a pair $k=(E,T)$ of a countable set $E\subseteq I$ and a countable set $T$ of pairs $(t,a)$, where $t\subseteq E$ and $a\in I$. Since $|I|^{\aleph_0}=|I|=\mathfrak c$, there are at most $\mathfrak c$ catalogues, and there is an injective map $c$ from the set of the pairs $(k,j)$ of a catalogue $k$ and an element $j\in I$ to $I$. For $S\subseteq I$ let $d_0(S)$ be the set of the elements $b=c(k,j)$, with $k=(E,T)$, such that

* there is $a\in S$ with $(S\cap E,a)\in T$, or
* there is no $a\in I$ with $(S\cap E,a)\in T$, and $b\in S$.

Let $f$, $g$ and $h$ be given, with $g(a)$ finite and $h(a)$ countable. By the result on [countably many representatives](../../../theorems/countable-predicate-catalogues.md), applied to $f$, $g$ and empty sets of exclusions, there are countable sets $A\subseteq X\subseteq I$ and a countable family $M$ of subsets of $I$ such that the families $g(a)\setminus M$ for $a\in A$ are pairwise disjoint, and for every $b\notin X$ some $a\in A$ has $f(a)=f(b)$ and $a\in S\Leftrightarrow b\in S$ for all $S\in g(a)\cap M$.

The family $M\cup\bigcup_{a\in A}g(a)$ is countable. So there is a countable set $E\subseteq I$ such that distinct members of this family have distinct intersections with $E$. Let $T$ be the set of the pairs $(S\cap E,a)$ with $a\in A$ and $S\in g(a)\setminus M$, and let $k=(E,T)$. The set $X\cup\bigcup_{a\in A}h(a)$ is countable, and the elements $c(k,j)$ with $j\in I$ are distinct. So we can choose $j$ such that $b=c(k,j)$ lies outside this set. Let $a\in A$ be as above for $b$. Then $f(a)=f(b)$ and $b\notin h(a)$, and $a\ne b$ since $a\in X$.

Let $S\in g(a)$. If $S\notin M$, then $(S\cap E,a)\in T$, and $a$ is the only index with this property. Indeed, if $(S\cap E,a')\in T$, then $S\in g(a')\setminus M$ by the choice of $E$, so $a'=a$ by disjointness. So $b\in d_0(S)\Leftrightarrow a\in S$. If $S\in M$, then there is no pair in $T$ with first entry $S\cap E$, again by the choice of $E$. So $b\in d_0(S)\Leftrightarrow b\in S\Leftrightarrow a\in S$.

**Removing countable sets.** Let $d_1(S)=d_0(S)\cap S$ if $I\setminus S$ is countable, and $d_1(S)=d_0(S)$ otherwise.

**Doubling.** Since there is a bijection between $I$ and $I\times\{0,1\}$, it suffices to construct a map $d$ with the three properties for the set $I\times\{0,1\}$ in place of $I$. For $S\subseteq I\times\{0,1\}$ let $S_0=\{x\in I:(x,0)\in S\}$ and $d(S)=d_1(S_0)\times\{0,1\}$.

*Symmetry.* Let $\sigma(x,i)=(x,1-i)$ and $A=I\times\{1\}$.

*Avoidance of countable sets.* Let $C\subseteq I\times\{0,1\}$ be countable and let $a=(x,i)$. Let $B$ be the set of the first coordinates of the points of $C$, without $x$, and let $S=(I\setminus B)\times\{0,1\}$. Then $a\in S$. Since $I\setminus S_0=B$ is countable, $d_1(S_0)\subseteq I\setminus B$. So $d(S)\cap C\subseteq\{(x,0),(x,1)\}$.

*Diagonal condition.* Let $f$, $g$ and $h$ be given on $I\times\{0,1\}$. For $x\in I$ let $h'(x)$ consist of the $y\in I$ with $(y,0)\in h(x,0)$ and of all points of the countable sets among the sets $I\setminus S_0$ with $S\in g(x,0)$. This is a countable set. Apply the property of $d_0$ to $x\mapsto f(x,0)$, the finite families $\{S_0:S\in g(x,0)\}$ and $h'$. This gives distinct $x,y\in I$ with $f(x,0)=f(y,0)$ and $y\notin h'(x)$ such that $y\in d_0(S_0)\Leftrightarrow x\in S_0$ for all $S\in g(x,0)$. If $I\setminus S_0$ is countable, then $y\in S_0$ since $y\notin h'(x)$. So $y\in d_1(S_0)\Leftrightarrow y\in d_0(S_0)$ in all cases. The points $a=(x,0)$ and $b=(y,0)$ are as required. $\blacksquare$
