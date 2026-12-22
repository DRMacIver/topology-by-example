---
value: true
status: lean
lean: TopologyByExample.DualPermutationLabels.aspherical
---
For a finite labelling, the set of its nonempty restrictions is
disjoint from every nonidentity translate. Indeed, any common
restriction would have a label fixed by the translation. The projection
is therefore a covering.

Set $c_n=1/(n+2)$. Keep the original entry at $n$ through time
$c_{n+1}$, then leave it blank until time $c_n$. From $c_n$ onward,
put the original entry at $n-1$ there if $n>0$, and the identity if
$n=0$. Each old label is copied just as it is about to disappear,
so the labelling remains nonempty.

To check continuity at $(t,x)$, restrict the input to a restriction
of $x$. Only the positions in its original finite domain, their
successors and position zero can contribute. Each contribution is
enabled on a closed interval. Choose a neighbourhood of $t$ avoiding
all these finitely many intervals that miss $t$. Every output nearby
is then a restriction of the output at $(t,x)$.

At the end every labelling contains the identity at zero. Keeping
only this entry at every positive time of a second homotopy is
continuous because opens are closed under restriction. This contracts
the covering space, so the higher homotopy groups vanish. $\blacksquare$
