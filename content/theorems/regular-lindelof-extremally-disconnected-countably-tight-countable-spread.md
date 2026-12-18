---
name: Regular Lindelöf extremally disconnected spaces of countable tightness have countable spread
kind: implication
hypotheses: [regular, extremally-disconnected, countable-tightness, lindelof]
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_extremallyDisconnected_countablyTight
---
## Statement

A regular extremally disconnected Lindelöf space of countable tightness
has countable spread.

## Proof

Let $A$ be a discrete subspace. At each $x\in\overline A$ choose countable
$C\subseteq A$ with $x\in\overline C$. Discreteness of $A$ makes $C$ and
$A\setminus C$ separated. Their closures are disjoint by the
[separation argument for countably tight extremally disconnected spaces](normal-regular-extremally-disconnected-countably-tight-completely-normal.md).
Thus $x$ has an open neighbourhood meeting $A$ only in $C$. Points outside
$\overline A$ have neighbourhoods missing $A$ entirely. Taking a countable
subcover gives countability of $A$. $\blacksquare$
