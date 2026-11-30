---
name: The nested rectangles form a closed subset of the plane
status: lean
lean: TopologyByExample.NestedRectangles.isClosed_nestedRectangles
order: 1
---
## Statement

The set $N$ is closed in the plane.

## Proof

Let $W = \{1\} \cup \{k/(k + 1) : k \ge 1\}$. It is a sequence converging to $1$ together with its
limit, so it is compact and hence closed in $\mathbb{R}$. The set $\{1, 2, 3, \dots\}$ of positive
integers is closed in $\mathbb{R}$. We show that $N = A \cup B$, where
$$A = \{(x, y) : |x| \in W,\ |y|(1 - |x|) \le |x|\}, \qquad
B = \{(x, y) : |y| \in \{1, 2, \dots\},\ |x|(|y| + 1) \le |y|\}.$$
Both are closed, being defined by closed conditions on continuous functions of $(x, y)$, so $N$ is
closed.

A point with $|x| = 1$ lies in $A$, since then $|y|(1 - |x|) = 0 \le 1$; conversely a point of $A$
with $|x| = 1$ lies on $L_1$ or $L_2$. For $|x| = k/(k + 1)$ we have $1 - |x| = 1/(k + 1)$, so the
inequality defining $A$ reads $|y| \le k$: the points of $A$ with $|x| = k/(k + 1)$ are exactly the
points of the vertical sides of $R_k$. For $|y| = k$ the inequality defining $B$ reads
$|x| \le k/(k + 1)$: the points of $B$ with $|y| = k$ are exactly the points of the horizontal
sides of $R_k$. Hence $A \cup B = N$. $\blacksquare$
