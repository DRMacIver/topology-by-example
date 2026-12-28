---
name: 'Avoiding all pieces simultaneously'
order: 18
status: lean
lean: TopologyByExample.RankedSigma.avoidance
---
## Statement

Let $T\subseteq\Gamma_\sigma^{\mathbb N}$. There is a set $C$
of at most $\mathfrak c$ labels such that if some sequence in
$T$ avoids $C$, then for each $B\in X_\sigma$ some sequence
in $T$ has all entries in $C\setminus B$.

## Proof

For each $\theta<\mathfrak c^+$ choose the
[approximation set](cutoff.md) $C_\theta$. For each countable
set $K$ of labels choose $h(K)<\mathfrak c^+$ strictly above
all their ranks. By the [closure lemma](hull.md) take $C$
of size at most $\mathfrak c$ with $C_{h(K)}\subseteq C$
for every countable $K\subseteq C$.

Suppose a sequence in $T$ avoids $C$. Fix $B\in X_\sigma$
and a [countable cover by pieces](pieces.md). For each piece
with cutoff $\delta$ choose a label in $C$ of rank at least
$\delta$ if there is one. Let $K$ be the set of these choices
and put $\theta=h(K)$. Thus for each cutoff $\delta$ either
all labels in $C$ have rank below $\delta$, or $\theta\ge\delta$.

Since $C_\theta\subseteq C$, obtain the labels $b_i\in C_\theta$
from the approximation property. For each piece and each $i$
with $r(b_i)$ below its cutoff, choose a sparsity test at $b_i$.
Take $H$ to be the union of these countably many countable tests.
Obtain $u\in T$ approximating the $b_i$ on $H$.

For a piece with cutoff $\delta$, if $r(b_i)<\delta$ then
agreement on the sparsity test would force $u_i$ into $H$ if
it were in this piece. Yet $u_i$ avoids $H$. If $r(b_i)\ge\delta$
then $\theta\ge\delta$ and equality of the truncated ranks forces
$r(u_i)\ge\delta$, again excluding membership. Thus all $u_i$
are in $C\setminus B$. $\blacksquare$
