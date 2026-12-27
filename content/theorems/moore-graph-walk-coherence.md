---
name: 'Bounded differences of walk lengths'
kind: general
status: lean
lean: TopologyByExample.SquareSequence.rho2_coherent
---
## Statement

Let $(C_\beta)_{\beta<\omega_2}$ be a
[square sequence](../axioms/square-omega-one.md). For
$\xi\le\beta$ walk from $\beta$ to $\xi$ by replacing the
current ordinal $y>\xi$ with $\min(C_y\setminus\xi)$,
the first member of $C_y$ at least $\xi$. Let
$\rho(\xi,\beta)$ be the number of steps.

For any $\alpha,\beta<\omega_2$ there is a finite bound on
$|\rho(\xi,\alpha)-\rho(\xi,\beta)|$ over all
$\xi\le\min(\alpha,\beta)$.

## Proof

The walk terminates by strict descent. Induct on the larger
starting ordinal $\beta$. Equality of the starting points is
immediate, so assume $\alpha<\beta$.

Let $\lambda\le\alpha$ be the last accumulation point of
$C_\beta$ up to $\alpha$, allowing $0$. It exists since the
supremum of such accumulation points has the same property.
The intersection $C_\beta\cap[\lambda,\alpha)$ is finite.
Otherwise the supremum of its first $\omega$ members would be
an accumulation point strictly above $\lambda$ and at most
$\alpha$.

Below $\lambda$, coherence gives the same first step from
$\beta$ as from $\lambda$. The lengths from $\lambda$ and
$\alpha$ have bounded differences by induction. For
$\lambda\le\xi<\alpha$, the first step from $\beta$ lands
either in the finite intersection above or at
$\min(C_\beta\setminus\alpha)$. Each possible landing point
is below $\beta$, so apply induction to it and $\alpha$,
taking the maximum of the finitely many bounds and adding
one. The remaining target $\xi=\alpha$ contributes a single
finite difference. $\blacksquare$
