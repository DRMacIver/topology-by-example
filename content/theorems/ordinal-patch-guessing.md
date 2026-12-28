---
name: 'Eligible stages from diamond'
kind: general
axioms: [diamond]
status: lean
lean: TopologyByExample.OrdinalPatches.Construction.diamond_guesses
---
## Statement

Let $(D_\alpha)$ be a [diamond sequence](../axioms/diamond.md)
on $\Omega=\omega_1$. For any [table of labels](../families/ordinal-patches/index.md)
and every uncountable $E\subseteq\Omega$ there is an
[eligible stage](ordinal-patch-rows.md) $\alpha$ with
$D_\alpha\subseteq E$.

## Proof

*An infinite pattern.* Write $P_\beta=\{i:f_i(\beta)=\beta\}$.
For each finite $p\subseteq\mathbb N$ let
$E(p)=\{\beta\in E:p\subseteq P_\beta\}$.
Remove the countable sets $E(p)$ from $E$.
Only countably many points are removed. For a remaining
$\beta$ put $I=P_\beta$. This is infinite and each
$E_n=E(I\cap[0,n])$ is uncountable.

*Simultaneous reflection.* For every $\xi<\omega_1$ and every
$n$ choose $u_n(\xi)\in E_n$ above $\xi$.
An uncountable set is unbounded since
[initial segments are countable](../spaces/omega-one/results/initial-segments-countable.md).
Choose a [countable bound](../spaces/omega-one/results/countable-sets-bounded.md)
$g(\xi)$ for the $u_n(\xi)$.
The positive $\alpha$ such that $g(\xi)<\alpha$ whenever
$\xi<\alpha$ form a closed unbounded set. The condition persists
at limit points. To see unboundedness, start above any prescribed
ordinal, successively exceed all the $g$-values up to the current
ordinal, and take the supremum after countably many steps.

*Choosing the ladder.* Diamond gives such an $\alpha$ with
$D_\alpha=E\cap[0,\alpha)$. Each $E_n$ is cofinal below $\alpha$
by the points $u_n(\xi)$ for $\xi<\alpha$. List the predecessors
of $\alpha$ with repetitions allowed. At step $n$ choose
$s_n\in E_n$ below $\alpha$, above the next listed predecessor
and above all previous choices. This is a ladder in $D_\alpha$.
For each $i\in I$, all $n\ge i$ satisfy $f_i(s_n)=s_n$,
giving eligibility. $\blacksquare$
