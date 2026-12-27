---
property: completely-regular
when: [nested]
value: true
status: lean
lean: TopologyByExample.MooreTraces.Data.completely_regular
lean_proof: 'by have := TopologyByExample.MooreTraces.cuts_nontrivial; exact TopologyByExample.MooreTraces.Data.completely_regular M h_nested'
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.5, p. 154'
    note: 'Here finite corrections are made at each interpolation step.'
---
At an integer the characteristic function of its clopen
complement separates it from any closed set missing it.

For $x\in X$ take an open neighbourhood $U$ and
$x\in B^k\subseteq U$. Let $(V_r)$ be a nested family
inside $B$ at $x$. Say that a closed $C$ inside an open $O$
is *admissible* if there are $r<s$ with
$C\subseteq\overline{V_r^0}$ apart from finitely many
integers and $V_s^m\subseteq O$ for some $m$.
Starting with $O=U$, first trim $V_s$ into $B^k$,
then [trim the lift of $V_r$](../results/trimming.md)
so its closure $C$ lies in that lift of $V_s$. This starts
an admissible pair with $x\in C$.

For any admissible pair $(C,O)$ choose $r<t<s$.
Trim $V_t$ so that its lift has closure in $V_s^m$.
This lift misses only finitely many integers of $C$
by the [interpolation argument](../results/interpolation.md).
Adding those integers gives an open $W$ with
$C\subseteq W\subseteq\overline W\subseteq O$, and
$(C,W)$ and $(\overline W,O)$ are both admissible.

Apply the usual dyadic construction, inserting such a $W$
between the inner closed and outer open sets at each step.
The resulting opens $W_d$ for dyadic $0<d<1$ contain
the initial $C$, lie in $U$ and satisfy
$\overline{W_d}\subseteq W_e$ for $d<e$.
The infimum of $\{d:y\in W_d\}\cup\{1\}$ is continuous
in $y$. Its strict lower level sets are unions of $W_d$
and its strict upper level sets are unions of complements
of $\overline{W_d}$ for thresholds inside the unit interval.
This function vanishes at $x$ and is one off $U$. $\blacksquare$
