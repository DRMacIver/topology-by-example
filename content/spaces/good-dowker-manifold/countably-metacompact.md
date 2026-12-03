---
value: false
status: lean
lean: TopologyByExample.GoodManifold.not_countablyMetacompactSpace
lean_proof: by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace
  required_pos_club_2d_guessing_2d_star
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11
---
## Proof

Put $O=\{o_\alpha:0<\alpha<\omega_1\}$ and give $O$ its subspace topology.
Write $O_n=\{o_\alpha:\ell(\alpha)=n\}$.

*The origin set is closed.* In an attachment, the origins outside the
insertion plane form a closed set fixed by the attaching map. Inside that
plane the old origins are exactly the union of the compact origin traces of
the selected neighbourhoods. These traces, together with the new origin,
form a compact set: every neighbourhood
of the new origin contains all sufficiently late traces. Thus the origins
are closed in each plane stage, by induction. Closedness on every open stage
gives closedness of $O$ in $X$.

The construction also gives every origin a neighbourhood whose other origins
have smaller level. At a limit ordinal $\alpha$, every neighbourhood of
$o_\alpha$ contains all sufficiently late ladder origins
$o_{r_\alpha(j+1)}$ satisfying
$\ell(r_\alpha(j+1))+1=\ell(\alpha)$.

*Uncountability propagates to higher levels.* Suppose $F$ is closed in $O$
and $F\cap O_n$ is uncountable. Club guessing gives a club $C$ such that,
for every $\alpha\in C\cap S_{n+1}$, the ladder at $\alpha$ meets the
indices of $F\cap O_n$ cofinally. The neighbourhood property just described
puts $o_\alpha$ in $\overline F=F$. Thus $F$ contains the origins indexed
by $C\cap S_{n+1}$, an uncountable set. Repeating this argument propagates
uncountability through every later level.

Consequently, a closed set contained in finitely many lower levels is
countable. Otherwise it would meet one of those levels uncountably, and
propagation would force it to meet higher levels. The same argument shows
that two uncountable closed subsets of $O$ intersect: propagate both to a
common level $k$, then intersect their next-level clubs with $S_{k+1}$.

Now let
$$
F_n=\bigcup_{m\ge n}O_m.
$$
The lower-level neighbourhood property makes $F_n$ closed in $O$. These sets
decrease to the empty set. Every open $U_n\supseteq F_n$ has countable
complement, because $O\setminus U_n$ is closed and confined to levels below
$n$. Since $O$ is uncountable, countably many such complements cannot cover
$O$; hence $\bigcap_n U_n\ne\varnothing$. This contradicts the
[decreasing-closed-set consequence of countable metacompactness](../../theorems/countably-metacompact-decreasing-closed-sets.md).

Since [countable metacompactness passes to closed subspaces](../../theorems/closed-subspace-countably-metacompact.md)
and the closed subspace $O$ is not countably metacompact, neither is $X$.
$\blacksquare$
