---
value: true
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.semiregularSpace
---
We show that every point $x$ and every open set $O$ containing it admit a regular open set $V$
with $x \in V \subseteq O$; so the regular open sets form a base.

*Case $x = 0$.* The set $O$ contains $(-\varepsilon, \varepsilon) \setminus A$ for some
$\varepsilon > 0$, and this set is [regular open](results/regular-open-neighbourhoods-of-zero.md)
and contains $0$.

*Case $x \ne 0$.* Since [away from $0$ the topology agrees with the Euclidean topology](results/euclidean-away-from-zero.md),
$O$ is a Euclidean neighbourhood of $x$, so it contains $(x - \delta, x + \delta)$ for some $\delta$
with $0 < \delta < |x|$. Let $b = x - \delta$ and $c = x + \delta$; both are nonzero. We show that
$(b, c)$ is regular open. It is open, so $(b, c) \subseteq \operatorname{int} \overline{(b, c)}$.
The interval $[b, c]$ is Euclidean closed, hence closed, so
$\operatorname{int} \overline{(b, c)} \subseteq [b, c]$. The point $b \ne 0$ is not in the
interior of $[b, c]$: a neighbourhood of $b$ is a Euclidean neighbourhood, and contains points less
than $b$. Likewise $c$ is not. So $\operatorname{int} \overline{(b, c)} = (b, c)$. $\blacksquare$
