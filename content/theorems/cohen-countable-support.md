---
name: Countable support for nice Cohen names
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenSymmetry.countable_nice_name
---
## Statement

Let $M$ be a countable transitive model of ZFC. For $\kappa\in M$
let $P$ be the Cohen forcing of finite partial functions from
$\kappa\times\omega$ to $\{0,1\}$, ordered by extension. Let $D\in M$
be countable in $M$ and let $\tau\in M$ be a $P$-name.

There is a family $(A_d)_{d\in D}$ in $M$ of antichains of $P$ such
that for every $M$-generic filter $G$ and every $d\in D$,
$$
d\in\tau^G\quad\Longleftrightarrow\quad G\cap A_d\ne\varnothing.
$$
This family is a *nice name* for the part of $\tau^G$ lying in $D$.
Its *support* consists of all $\alpha\in\kappa$ such that some
condition in some $A_d$ assigns a bit at $(\alpha,m)$ for some $m$.
The support belongs to $M$ and is countable there.

## Proof

In $M$ choose $A_d$ maximal among antichains of conditions forcing
$\check d\in\tau$. A generic filter meeting $A_d$ gives membership.
Conversely, membership gives a condition in the filter forcing it.
Below this condition the extensions of members of $A_d$ are dense by
maximality, so the filter meets $A_d$.

Work inside $M$. Cohen forcing has the countable chain condition, even
without the continuum hypothesis. Indeed, an uncountable
antichain would have uncountably many distinct finite domains. Thin
them to a $\Delta$-system, so any two domains have the same intersection.
There are only finitely many assignments on that intersection. Two
conditions agreeing there would be compatible. Hence in $M$ the union
of the $A_d$ is countable. Each of its conditions contributes only
finitely many coordinates to the support. $\blacksquare$
