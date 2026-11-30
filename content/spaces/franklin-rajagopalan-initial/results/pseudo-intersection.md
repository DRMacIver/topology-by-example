---
name: 'If $\mathfrak{t} \ne \aleph_1$, an infinite set of natural numbers meets each $C_\alpha$, $\alpha < \omega_1$, in a finite set'
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_infinite_forall_finite_inter_cotower
axioms: [~tower-number-aleph-one]
order: 4
---
## Statement

If $\mathfrak{t} \ne \aleph_1$, there is an infinite set $S \subseteq \mathbb{N}$ such
that $S \cap C_\alpha$ is finite for every $\alpha < \omega_1$.

## Proof

Suppose not. Since $C_\alpha = \mathbb{N} \setminus T_{\alpha + 1}$, every infinite
$S \subseteq \mathbb{N}$ then has $S \setminus T_{\alpha + 1}$ infinite for some
$\alpha < \omega_1$. So the family $(T_{\alpha + 1})_{\alpha < \omega_1}$ has no infinite
pseudo-intersection. Its members are infinite, and for $\alpha < \beta < \omega_1$
we have $T_{\beta + 1} \subseteq^* T_{\alpha + 1}$ with $T_{\alpha + 1} \setminus T_{\beta + 1}$
infinite, since $\alpha + 1 < \beta + 1 < \tau$. So it is a tower indexed by
$\omega_1$, and $\mathfrak{t} \le \aleph_1$, by the definition of the
[tower number](../../../axioms/tower-number-aleph-one.md). Since
[the tower number is uncountable](../../../theorems/tower-number-uncountable.md),
$\mathfrak{t} = \aleph_1$, a contradiction. $\blacksquare$

Such a set $S$ is closed and discrete in $X_1$. Every natural number is isolated.
A countable index $\alpha$ has the neighbourhood $D_\alpha$, whose natural numbers
are those of $C_\alpha$, so $D_\alpha$ contains only finitely many points of $S$, and
removing them gives a neighbourhood of $\alpha$ missing $S$.
