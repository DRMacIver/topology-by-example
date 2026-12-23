---
name: Identified pairs of points
aliases: [space with identified pairs of points]
topics: [basics, connectedness]
summary: A space that arises from another space by identifying the two points of each pair in a family of disjoint pairs, with a topology that is finer than the quotient topology in general.
---
## Definition

Let $L$ be a space, and let $(x_i,y_i)$ for $i\in I$ be pairs of points of $L$ such that all points $x_i$ and $y_i$ with $i\in I$ are different. Let $X$ be the set that arises from $L$ when $x_i$ and $y_i$ are identified for every $i\in I$. So a point of $X$ has one representative in $L$ if it belongs to no pair, and it has the two representatives $x_i$ and $y_i$ if it is given by the pair with the index $i$. For $W\subseteq L$ let $W^\circ$ be the set of all points of $X$ all of whose representatives belong to $W$.

The space $X$ **with identified pairs** has the topology with the base $\{W^\circ: W\subseteq L\text{ open}\}$. This is the base of a topology, because $V^\circ\cap W^\circ=(V\cap W)^\circ$ and $L^\circ=X$.

Every set that is open in the quotient topology is open in $X$. For if the set $O\subseteq L$ of all representatives of the points of a set $U\subseteq X$ is open, then $U=O^\circ$. The converse can fail for infinitely many pairs. For example, let $L=\mathbb R$ with the pairs $(1/n,n)$ for $n\ge2$, and let $W=(-1,1)$. Then $0\in W^\circ$, but no point $1/n$ is a representative of a point of $W^\circ$. So the set of all representatives of the points of $W^\circ$ is not open in $\mathbb R$.

## First properties

- The points of $L$ that belong to no pair have the same topology in $X$ as in $L$, since the sets $W^\circ$ and $W$ contain the same points of this kind.
- If $L$ is Hausdorff, then $X$ is Hausdorff. For two different points of $X$ have disjoint finite sets of representatives, and these sets have disjoint open neighbourhoods $V$ and $W$ in $L$. The sets $V^\circ$ and $W^\circ$ are disjoint.
- If $L$ is second countable, then $X$ is second countable. For let $\mathcal B$ be a countable base of $L$. The sets $(A\cup B)^\circ$ with $A,B\in\mathcal B$ form a base of $X$, because every point of $X$ has at most two representatives.
- Suppose that the points of $L$ that belong to no pair are dense in $L$. If $W\subseteq L$ is open and $x_i\in W$ or $y_i\in W$, then the point given by the pair $(x_i,y_i)$ belongs to the closure of $W^\circ$. For let $V$ be an open set with $x_i,y_i\in V$. The set $V\cap W$ is open and not empty, so it contains a point that belongs to no pair. This point belongs to $V^\circ\cap W^\circ$.
