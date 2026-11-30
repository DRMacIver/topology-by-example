---
name: A closed set of isolated points is bounded
status: lean
lean: TopologyByExample.OmegaOne.bddAbove_of_isClosed
order: 7
---
## Statement

Let $C \subseteq \omega_1$ be closed, and suppose that every point of $C$ is
isolated in $\omega_1$. Then $C$ has an upper bound in $\omega_1$.

## Proof

Suppose that $C$ has no upper bound. Then $C$ is nonempty, and above every
point of $\omega_1$ there is a point of $C$. Choose $c_0 \in C$ and, given $c_n$,
a point $c_{n+1} \in C$ with $c_{n+1} > c_n$. Since
[countable sets are bounded above](countable-sets-bounded.md), the set
$\{c_n : n \in \mathbb{N}\}$ has a least upper bound $l \in \omega_1$. Since
$c_n < c_{n+1} \le l$, no $c_n$ equals $l$.

We show that $c_n \to l$. A neighbourhood of $l$ contains a set
$\{s : \beta < s < \gamma\}$ with $\beta < l < \gamma$, or $\{s : s < \gamma\}$
with $l < \gamma$; in the first case some $c_n$ exceeds $\beta$, as $l$ is the
least upper bound, and then so do all later terms. In either case all but
finitely many $c_n$ lie in the neighbourhood, since every $c_n$ is at most $l$.

So $l \in C$, as $C$ is closed. But every neighbourhood of $l$ contains points
$c_n \ne l$, so $l$ is not isolated, a contradiction. $\blacksquare$
