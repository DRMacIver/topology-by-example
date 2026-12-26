---
name: A long chain with increasing tails
kind: general
status: lean
lean: TopologyByExample.KojmanShelah.exists_fastChain
references:
- {source: kojman-pcf, locator: "§§2–4, club guessing, approachability and exact upper bounds"}
---
## Statement

Put $\lambda=\omega_{\omega+1}$ and $P=\prod_{n<\omega}\omega_{n+1}$.
Write $f<^*g$ when $f(n)<g(n)$ for all but finitely many $n$.
There is a $<^*$-increasing sequence $(f_\alpha)_{\alpha<\lambda}$ in $P$
with the following property. For each $m<\omega$ and $b:\lambda\to\lambda$,
there are increasing indices $(\alpha_i)_{i<\omega_{m+1}}$ such that for $i<j$
$$
 b(\alpha_i)<\alpha_j,\qquad
 f_{\alpha_i}(n)<f_{\alpha_j}(n)\quad\text{for every }n>m.
$$

## Proof

Fix $m$ and set $\kappa=\omega_{m+1}$, $\theta=\omega_{m+2}$ and
$\tau=\omega_{m+3}$. We use these initial ordinals also as cardinals.

**Guessing clubs.** There are strictly increasing maps $c_t:\kappa\to\tau$
for $t<\tau$ such that every closed unbounded subset of $\tau$ contains
the range of some $c_t$. For each $\delta<\tau$ of cofinality $\kappa$
fix a strictly increasing cofinal sequence $d_\delta:\kappa\to\delta$.
Given a club $E$ containing $0$, project each $d_\delta(i)$ to the last
point of $E$ at or below it. When possible, choose an increasing
$\kappa$-sequence of positive points among these projections. Otherwise
choose any strictly increasing $\kappa$-sequence of positive ordinals in $\tau$.

Suppose this family fails for every $E$. For $j<\theta$ apply the construction
to $E_j=\bigcap_{i<j}F_i$, starting with $E_0=\tau$, and choose a club $F_j$
containing none of the chosen ranges. Adjoin $0$ to $F_j$. The intersection
$F$ of all the $F_j$ is club by regularity of $\tau$. Take $\delta$ to be the
supremum of a strictly increasing $\kappa$-sequence in $F$. Each projection
of $d_\delta(i)$ to $E_j$ stabilizes as $j$ increases, since it cannot
decrease infinitely often. As $\kappa<\operatorname{cf}(\theta)$, there is
one $j$ at which all projections have stabilized. Their values lie in $F$
and are cofinal in $\delta$ since $F\cap\delta$ is cofinal there. Thus the
chosen range for $\delta$ at stage $j$ lies in $F_j$, a contradiction.

**Remembering predecessors.** We construct sets $A_m(\alpha)\subseteq\alpha$
of size at most $\kappa$ so that for every $b$ there are indices as in the
statement with $\alpha_i\in A_m(\alpha_j)$ for $i<j$. For every
$\delta<\lambda$ of cofinality $\tau$ choose an increasing cofinal map
$g_\delta:\tau\to\delta$, and put $G_\delta(\xi)=\sup_{\eta<\xi}g_\delta(\eta)$.
Consider all sequences
$$
  (G_\delta(c_t(j)))_{j\le i}\qquad (i<\kappa,\ t<\tau).
$$
There are at most $\lambda$ such sequences. Assign each a distinct code
below $\lambda$ exceeding its last entry, by recursion of length at most
$\lambda$. At a code $\alpha$ put into $A_m(\alpha)$ the codes below
$\alpha$ of all nonempty successor-length initial segments. Take the
other $A_m(\alpha)$ empty.

Given $b$, recursively choose a strictly increasing $f:\tau\to\lambda$.
When choosing $f(\xi)$, we know $F(\zeta)=\sup_{\eta<\zeta} f(\eta)$ for
$\zeta\le\xi$. For every $c_t(i)=\xi$ consider $(F(c_t(j)))_{j\le i}$.
If it has a code $\alpha$, require $f(\xi)$ to exceed both $\alpha$ and
$b(\alpha)$. Regularity of $\lambda$ allows all these choices. Put
$\delta=\sup_{\xi<\tau}f(\xi)$. On a club in $\tau$ we have
$F(\xi)=G_\delta(\xi)$. Indeed, take limit ordinals closed under two maps
which, for each entry of either cofinal sequence, give the index of a larger
entry of the other. Such ordinals form a club by taking successive closures
under both maps and passing to the supremum. Choose $c_t$ with range in this
club. The codes $\alpha_i$ of the corresponding sequences satisfy
$$
 \max\{\alpha_i,b(\alpha_i)\}< f(c_t(i))\le F(c_t(j))<\alpha_j
 \quad(i<j).
$$
The initial segment condition puts $\alpha_i$ in $A_m(\alpha_j)$.

**The recursion.** Having chosen the sets for all $m$, at stage
$\alpha<\lambda$ take an injection $e:\alpha\to\omega_\omega$.
Choose $f_\alpha(n)<\omega_{n+1}$ above $f_\beta(n)$ for all $\beta$
with $e(\beta)<\omega_n$ and all $\beta\in\bigcup_{m<n}A_m(\alpha)$.
There are at most $\aleph_n$ requirements, so regularity suffices.
Every earlier $\beta$ is covered eventually by the first condition.
The second gives the asserted uniform inequalities. $\blacksquare$
