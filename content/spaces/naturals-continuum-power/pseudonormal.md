---
value: false
status: lean
lean: TopologyByExample.NaturalsContinuumPower.not_pseudonormal
---
Write $I=[0,1]$. For $a\in I$ let $d_a$ be the [distance code](closed-discrete-continuum.md)
with $d_a(a)=0$ and $d_a(t)=\lceil 1/|a-t|\rceil+1$ for $t\ne a$.
Fix a countable dense set $D\subseteq I$. The set $F=\{d_a:a\in D\}$
is countable and closed, being part of a closed discrete set. The set
$G$ of functions positive at every coordinate is closed and disjoint
from $F$.

Suppose $U,V$ are disjoint open sets containing $F,G$ respectively.
For each $a\in D$ take a basic neighbourhood of $d_a$ contained in $U$.
Together these neighbourhoods restrict only countably many coordinates.
Choose a coordinate $b$ outside this collection, and take a sequence
$a_n\in D$ tending to $b$. Changing the value of $d_{a_n}$ at $b$ to
$1$ gives a point $x_n\in U$.

For each fixed $t\ne b$, the numbers $1/|a_n-t|$ are eventually defined
and converge to $1/|b-t|$. Thus $x_n(t)$ is bounded and eventually
positive, as is $x_n(b)$. The sequence lies in a product of finite sets,
so compactness gives a cluster point. Each coordinate of this point
is positive, hence it belongs to $G\subseteq V$. This contradicts the
fact that $V$ is open and disjoint from $U$. $\blacksquare$
