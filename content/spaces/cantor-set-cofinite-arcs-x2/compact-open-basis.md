---
value: true
status: lean
lean: TopologyByExample.CantorCofiniteArcs.prespectralSpace
---
Let $U \subseteq X$ be open and $x \in U$.

*Case $x \notin K$.* Then $x \in G(x)$ and $W = U \cap G(x)$ has finite complement in $G(x)$. Because $G(x)$ is open in the Euclidean topology on $I$ and contains no points of $K$, the set $W$ is open in $X$. Every open cover of $W$ has a member covering some point of $W$, which misses only finitely many points of $G(x)$ by the second openness condition, so $W$ is compact.

*Case $x \in K$.* Since $U$ is open in the Euclidean topology on $I$, there is $r > 0$ such that every $z \in I$ with $|z - x| < r$ belongs to $U$. Because $L$ is dense in $\mathbb{R}$, we may choose $a \le x \le b$ in $I$ with $[a, b] \subseteq U$ such that either $a = 0$ (when $x = 0$) or $a \in L$ with $a < x$, and either $b = 1$ (when $x = 1$) or $b \in L$ with $x < b$. Set $B = [a, b] \cup G(a) \cup G(b)$.

If $a \in L$, then $\sup G(a) \in [a, x] \subseteq U$ lies in the Euclidean closure of $G(a)$ outside $G(a)$, so $G(a) \subseteq U$ by the third openness condition; similarly $G(b) \subseteq U$ if $b \in L$. Thus $x \in B \subseteq U$. The set $B$ is open in the Euclidean topology on $I$ and contains the entire gap of every point it meets, so $B$ is open in $X$. Finally, $B$ is compact in $X$: any open cover of $B$ has a finite subcollection covering the Euclidean-compact set $[a, b]$, and the members of this subcollection covering $\sup G(a)$ (when $a \in L$) and $\inf G(b)$ (when $b \in L$) already contain $G(a)$ and $G(b)$ by the third openness condition. $\blacksquare$
