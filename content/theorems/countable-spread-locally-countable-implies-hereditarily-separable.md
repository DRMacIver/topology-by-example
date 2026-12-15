---
name: 'Locally countable spaces of countable spread are hereditarily separable'
kind: implication
hypotheses: [countable-spread, locally-countable]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.SatG.countableSpread_locallyCountable_hereditarilySeparable
---
## Statement

Every locally countable space of countable spread is hereditarily separable. No separation axiom is
assumed.

## Proof

Suppose some subspace $Y$ is not separable. For a countable set $T \subseteq Y$ the closure of $T$ does not
contain $Y$, so we may choose recursively, for $\alpha < \omega_1$, a point
$y_\alpha \in Y \setminus \overline{\{y_\beta : \beta < \alpha\}}$; each initial segment is countable. The
points $y_\alpha$ are distinct. Each $y_\alpha$ has a countable neighbourhood $N_\alpha$ in $X$; put
$V_\alpha = \operatorname{int} N_\alpha \setminus \overline{\{y_\beta : \beta < \alpha\}}$, an open
neighbourhood of $y_\alpha$ that is countable and contains no earlier $y_\beta$. Let
$f(\alpha) = \{\beta > \alpha : y_\beta \in V_\alpha\}$, a countable set.

Choose an uncountable free set $D$ for $f$, that is, a set with $\beta \notin f(\alpha)$ whenever
$\alpha \neq \beta$ lie in $D$. Such a set exists by a maximal-set argument: a maximal free set $D$ cannot be
countable, since the countable set formed by $D$ and all $f(\delta)$, $\delta \in D$, is bounded by some
$\gamma < \omega_1$, and any $\alpha > \gamma$ can be added (it avoids every $f(\delta)$, and $f(\alpha)$ lies
above $\alpha$). For $\alpha < \beta$ in $D$ we have $y_\beta \notin V_\alpha$ because $\beta \notin f(\alpha)$,
and $y_\alpha \notin V_\beta$ because $V_\beta$ misses the earlier points. Hence $V_\alpha$ meets
$\{y_\delta : \delta \in D\}$ only in $y_\alpha$, so this set is an uncountable discrete subspace, contradicting
countable spread. $\blacksquare$
