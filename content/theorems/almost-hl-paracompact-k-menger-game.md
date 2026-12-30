---
name: 'Hemicompactness from the $k$-Menger game in almost hereditarily Lindelöf paracompact spaces'
kind: implication
hypotheses: [almost-hereditarily-lindelof, paracompact, strategically-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.AlmostLindelofGames.hemi_of_paracompact
---
## Statement

Every [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
[paracompact](../properties/paracompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md) space
is [hemicompact](../properties/hemicompact.md).

## Proof

We may assume $X$ is noncompact. Fix a winning strategy. At a finite
history $s$, write $R(s,\mathcal V)$ for the union of the strategy's
response to a $k$-cover $\mathcal V$. Put
$$
K_s=\bigcap_{\mathcal V}\overline{R(s,\mathcal V)}.
$$

For every open cover $\mathcal U$ of $X$, the closure of the union of
some finite subfamily contains $K_s$. Indeed, in the absence of a finite
subcover, take $\mathcal V$ to consist of all finite unions from
$\mathcal U$. This is a $k$-cover, and its finitely many selected sets
involve only finitely many members of $\mathcal U$. Thus $K_s$ is
[compact by paracompactness](paracompact-compact-finite-closures.md).

The open sets $X\setminus\overline{R(s,\mathcal V)}$ cover
$X\setminus K_s$. Retain countably many next covers so that the
**closures** of the corresponding open sets still cover this complement.
Each such closure misses $R(s,\mathcal V)$, since the latter is open.
So every point outside $K_s$ is missed by a retained response.

Starting with the empty history, this gives a countable tree of
histories. If a compact set $C$ lay in none of the $K_s$, at each node
we could pick a point of $C\setminus K_s$ and continue with a cover
whose response misses that point. No selected member on this branch
would contain $C$, contradicting the winning strategy. Thus the compact
sets $K_s$ are cofinal. $\blacksquare$
