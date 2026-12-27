---
property: weakly-volterra
value: false
status: lean
lean: TopologyByExample.IdealPoint.Ranked.function_not_weaklyVolterra
lean_proof: 'TopologyByExample.IdealPoint.Ranked.function_not_weaklyVolterra G'
---
Take distinct marked labels $d_n$ [converging to $p$](not-second-category.md)
and a nonempty open set $V\subseteq G$ whose closure misses $0$.
Let $U_n$ consist of the functions with $f(d_n)-f(p)\in V$.
Each $U_n$ is open with $G_\delta$ complement by metrizability
of $G$, and every function belongs to only finitely many $U_n$.

For $i=0,1$ take the set on which there is a last successful test
and its index has parity $i$. It equals
$$
 \left(\bigcup_n U_n\right)\cap
 \bigcap_n\left(U_n^c\cup\bigcup_{\substack{m\ge n\\m\equiv i\pmod 2}}U_m\right),
$$
a $G_\delta$. Both sets are dense. In any basic open cylinder
in [difference coordinates](../results/coordinates.md), choose
a later untested index of the desired parity, give it a value in
$V$ and put zero at all remaining free coordinates. The two sets
are disjoint. $\blacksquare$
