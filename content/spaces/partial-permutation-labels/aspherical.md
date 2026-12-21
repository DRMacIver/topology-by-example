---
value: true
status: lean
lean: TopologyByExample.PartialPermutationLabels.aspherical
---
The argument works for any group $G$. Prescribing a single value
gives an open set disjoint from all its nonidentity translates.
Such sets cover $E$, so the orbit projection is a covering map.

For a contraction, set $c_n=1/(n+2)$. At time $t$ retain the old value
at $n$ while $t<c_n$, leave the position blank at $t=c_n$, and for
$c_n<t$ apply the following rule. At zero put the identity. At positive
$n$ copy the original entry at $n-1$, including a blank, until time
one, when all positive positions are blank.

Before time one each original label survives either in place or one
position further along, since $c_{n+1}<c_n$. At time one just the
identity at zero remains. Each prescribed value holds on an open set
of pairs of times and inputs, by the strict inequalities in the rule.
Thus this is a continuous contraction. The higher homotopy groups agree
with those of the contractible covering space. $\blacksquare$
