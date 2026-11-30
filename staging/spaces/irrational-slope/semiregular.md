---
value: false
status: lean
lean: TopologyByExample.IrrationalSlope.not_semiregularSpace
---
Let $t = (0, 1)$. We show that no regular open set $V$ satisfies $t \in V \subseteq N_1(t)$;
since $N_1(t)$ is open, the regular open sets then do not form a base, and $X$ is not
[semiregular](../../properties/semiregular.md).

Suppose that $V$ is such a set, and choose $\delta > 0$ with $N_\delta(t) \subseteq V$ and a
rational $\eta$ with $0 < \eta < \delta / 2$. Let $q = (\eta, 1)$, so $\pi_i(q) = \pi_i(t) + \eta$
for $i = 0, 1$. We show that $N_{\delta/2}(q) \subseteq \overline{N_\delta(t)}$. An axis point
$(r, 0)$ of $N_{\delta/2}(q)$ has $|r - \pi_i(q)| < \delta / 2$ for some $i$, so
$|r - \pi_i(t)| < \delta / 2 + \eta < \delta$, and it lies in $N_\delta(t)$. The point $q$ itself
lies in the closure of $N_\delta(t)$ because
[a point with a projection within $\delta$ of a projection of $t$ lies in the closure of $N_\delta(t)$](results/closure-of-neighbourhoods.md),
and $|\pi_0(q) - \pi_0(t)| = \eta < \delta$.

So the open set $N_{\delta/2}(q)$ lies in $\overline{N_\delta(t)} \subseteq \overline{V}$, and $q$ is
in the interior of $\overline{V}$, which is $V$. But $V \subseteq N_1(t)$, whose only point off the
axis is $t \ne q$. This contradiction proves the claim. $\blacksquare$
