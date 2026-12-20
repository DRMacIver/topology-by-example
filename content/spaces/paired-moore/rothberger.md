---
value: true
status: lean
lean: TopologyByExample.PairedMoore.rothberger
---
We show that a single choice from each cover suffices to cover either
summand. Assigning alternate covers to the two summands then gives
the result.

*Lindelöfness.* The first summand is
[hereditarily Lindelöf](../moore-zfc-l-space/hereditarily-lindelof.md).
The same proof applies to the second. Indeed, Moore's oscillation
theorem provides finite strings of ordinals along which the
oscillation counts increase by one at each specified coordinate.
Adding one to all the counts preserves these increments. The
simultaneous translations in the proof therefore have the same
steps, and the bound from the uniform Kronecker theorem applies
to every starting tuple.

*Countably many projections.* Fix $i$ and write $p_\beta=p^i_\beta$.
For each $\delta<\omega_1$, only countably many restrictions
$p_\beta\!\upharpoonright[0,\delta]$ occur. Proceed by induction
on $\delta$. At a single coordinate there are only countably many
values, which gives the initial and successor steps.

Suppose $\delta$ is a nonzero limit. There are only countably many
$\beta\le\delta$, so take $\beta>\delta$. For some $\gamma<\delta$,
$$
L(\alpha,\beta)=L(\delta,\beta)\cup L(\alpha,\delta)
\qquad(\gamma<\alpha<\delta).
$$
Indeed, in the finite walk down to $\delta$, each $C_\eta$ meets
$[0,\delta)$ in only finitely many points. Choose $\gamma\in C_\delta$
above them all. For $\gamma<\alpha<\delta$ the walk to $\alpha$
therefore reaches $\delta$ by the same steps with the same records.
The next record is at least $\gamma$, so the remaining running
maxima are exactly those obtained by starting at $\delta$.

On $(\gamma,\delta)$ the coordinates are thus determined by
$L(\delta,\beta)$ and the restriction of $e_\beta$ to $[0,\delta)$.
The former is a finite set of countable ordinals below $\delta$,
and the latter differs only finitely from $e_\delta$. Both have
only countably many possibilities. There are countably many choices
of $\gamma$, countably many earlier restrictions through $\gamma$
by induction, and countably many values at $\delta$. This proves
the claim.

*Making the selections.* Refine each cover on the summand to basic
open sets, each specified by finitely many coordinates, and take a
countable subcover of that refinement. All coordinates used in these
countably many subcovers [have a common countable
bound](../omega-one/results/countable-sets-bounded.md) $\delta$.
List the restrictions through $\delta$, with repetitions if needed.
From the $n$th subcover take a set containing a representative of
the $n$th restriction. It contains every point with that restriction.
Choosing an original cover member containing this basic set on the
summand therefore covers the whole summand over the course of the
sequence. $\blacksquare$
