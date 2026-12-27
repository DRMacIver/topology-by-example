---
property: countably-metacompact
when: [countably-paracompact]
value: true
status: lean
lean: TopologyByExample.EscapingTraces.Data.countably_metacompact
lean_proof: 'TopologyByExample.EscapingTraces.Data.countably_metacompact M'
---
Let $C_n$ be decreasing closed subsets of $Y$ with empty intersection.
By the [open envelope criterion](../../../theorems/countably-metacompact-open-envelopes-converse.md)
it suffices to find opens $W_n\supseteq C_n$ with empty intersection.

Apply [countable paracompactness](../../../theorems/countably-paracompact-decreasing-closed-sets.md)
in $X$ to obtain decreasing open $U_n\supseteq C_n\cap X$
with $\bigcap_n\overline{U_n}=\varnothing$.
Let $W_n$ be the union of the following sets.

* All $P(B,n)$ with $B\subseteq U_n$ and $B\cap U_m=\varnothing$
  for some $m$.
* The tails $T(i,n)$ for $z_i\in C_n$.
* Singletons of the integers in $C_n$.

Each $x\in U_n$ misses some $\overline{U_m}$, so the first family
covers $U_n$ and $W_n$ contains $C_n$. No point of $X$ lies in
all $W_n$, and each integer eventually lies outside both $C_n$
and every patch or tail used at level $n$.

If $z_i$ lay in every $W_n$, then for every sufficiently large $n$
it would have to lie in a patch from the first family, since
$z_i\notin C_n$ eventually. Thus $p_i$ would contain $U_n$ for
all large $n$, and also some $B$ disjoint from $U_m$ for one $m$.
As the $U_n$ decrease, this is impossible. $\blacksquare$
