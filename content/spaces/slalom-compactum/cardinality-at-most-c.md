---
value: true
status: lean
lean: TopologyByExample.SlalomChain.cardinal_bound
---
Fix all membership bits of a point $p$ and call $\alpha$ eligible when
$A_\alpha\subseteq B_p$, where $B_p(n)=\{i:p(n,i)=1\}$. Only eligible
tests can be positive. If $\alpha<\beta$ are eligible and $p(\beta)=1$,
then $p(\alpha)=1$. Indeed, $A_\alpha$ has only finitely many entries
outside $A_\beta$. Prescribing the presence of those entries and the
positive $\beta$-test forces the positive $\alpha$-test on all codes
$p_B$ and hence on their closure.

Thus it suffices to specify the first eligible negative test, allowing
one extra possibility if there is none. There are at most $\mathfrak c$
choices since $\kappa\le|\mathbb N^{\mathbb N}|$. There are also at most
$\mathfrak c$ choices for the countable list of membership bits.
$\blacksquare$
