---
value: false
status: lean
lean: TopologyByExample.RadialPlane.not_frechetUrysohnSpace
---
Let $A$ be the set of points $(a, \sqrt{2} + r)$ with $a, r$ rational and $a \neq 0$. It is dense,
by the argument for [separability](separable.md) with $D_1 = \mathbb{Q} \setminus \{0\}$ and
$D_2 = \sqrt{2} + \mathbb{Q}$; so the origin $o$ lies in its closure. It does not contain $o$, since
$\sqrt{2} + r \neq 0$.

Each line through $o$ contains at most one point of $A$. If $(a, \sqrt{2} + r)$ and
$(a', \sqrt{2} + r')$ lie on one line through $o$, then $a(\sqrt{2} + r') = a'(\sqrt{2} + r)$, so
$(a - a')\sqrt{2} = a'r - ar'$ is rational, and $a = a'$ since $\sqrt{2}$ is irrational; the two
points then have the same nonzero first coordinate on a line through $o$, so they coincide.

Suppose a sequence $(u_n)$ in $A$ tends to $o$, and let $S$ be its set of terms. The sequence also
tends to $o$ in the Euclidean plane, since [the topology is finer](results/finer-than-euclidean.md),
so $S \cup \{o\}$ is Euclidean closed. Then $S$ is closed: a line through $o$ meets it in at most
one point, and a line $L$ missing $o$ meets it in $L \cap (S \cup \{o\})$, which is closed in $L$.
So $o \in S$, a contradiction. Hence $o$ is in the closure of $A$ but is not the limit of a sequence
in $A$. $\blacksquare$
