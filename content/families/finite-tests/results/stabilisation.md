---
name: 'Stabilising tests along the countable ordinals'
order: 18
when: [stabilising]
status: lean
lean: TopologyByExample.FiniteTests.Data.Stabilises.meet
---
## Statement

Let $(y_\alpha)_{\alpha<\omega_1}$ be distinct tips such that
each test is eventually constant. Let $A\subseteq\omega_1$ be
unbounded. Choose a neighbourhood $W_\alpha$ of $y_\alpha$ for
each $\alpha\in A$. There are ordinals $\alpha_n\in A$ and a
bound $\beta<\omega_1$ such that every neighbourhood of each
$y_\gamma$ with $\gamma>\beta$ meets all but finitely many
$W_{\alpha_n}$.

## Proof

For each $i$ fix $b_i<\omega_1$ beyond which its answers are
constant. Shrink $W_\alpha$ to a basic neighbourhood with test
set $J_\alpha$. Choose $\alpha_n$ in $A$ successively so that
$\alpha_{n+1}>\alpha_n$ and $\alpha_{n+1}>b_i$ for every
$i\in J_{\alpha_n}$. Take a countable upper bound $\beta$ of the
chosen ordinals.

Fix $\gamma>\beta$ and a basic neighbourhood at $y_\gamma$ with
test set $L$. For a conflict with the chosen neighbourhood at
$y_{\alpha_n}$, a common test $i\in L$ must satisfy
$$
\alpha_n\le b_i<\alpha_{n+1}.
$$
The intervals are disjoint and $L$ is finite. The
[conflict criterion](conflicts.md) gives the conclusion. $\blacksquare$
