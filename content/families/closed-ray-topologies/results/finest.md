---
name: The finest topology in which the closure of each point is the ray below it
status: lean
lean: TopologyByExample.ClosedRayTopologies.isLeast_upperSet
order: 1
---
## Statement

Let $X$ be a set with a preorder $\le$ (a reflexive and transitive relation), for instance a
linear order. The topology on $X$ whose open sets are the upper sets is one in which, for all
$a, b \in X$, the point $b$ lies in the closure of $\{a\}$ if and only if $b \le a$; and it is
finer than every other topology on $X$ with this property.

## Proof

In the upper set topology the closed sets are the lower sets, and the smallest lower set
containing $a$ is $\{b : b \le a\}$; so this is the closure of $\{a\}$.

Now let $\mathcal{T}$ be any topology on $X$ in which the closure of each $\{a\}$ is
$\{b : b \le a\}$, and let $U$ be open in $\mathcal{T}$. We show that $U$ is an upper set, so that
$U$ is open in the upper set topology. Let $a \in U$ and $a \le b$. If $b \notin U$, then $b$ lies
in the closed set $X \setminus U$, which therefore contains the closure of $\{b\}$, that is, every
point below $b$; in particular it contains $a$, a contradiction. So $b \in U$. $\blacksquare$
