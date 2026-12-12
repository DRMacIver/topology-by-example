# Removing compact separators from all subcandidates

This informal observation complements the
[finite packing argument](two-core-finite-packing.md). The compact
separator lemmas used below are formalized, the deduction here is not.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, called a candidate. Suppose there is a finite bound $m$ on the
number of pairwise disjoint countable dispersion sets in any Polish
subcandidate. There is a Polish subcandidate $Y$ with the following
property.

For **any** nondegenerate connected $C\subseteq Y$ without a dispersion
point and any countable compact $K\subseteq Y$, the difference
$C\setminus K$ is connected, nondegenerate and has no dispersion
point. Neither closedness of $C$ nor compactness of $C\cap K$ is
required. In particular this applies to every nondegenerate connected
subset after the normalization in the finite packing argument.

## Finding the subcandidate

Suppose every subcandidate has a further subcandidate $Z$ admitting
a compact countable separator $L$. By the
[compact separator lemmas](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReductionCompact.lean)
$L$ disperses $Z$, and in any partition of $L$ into two compact
pieces one piece disperses $Z$. There is a
[point](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReductionPoint.lean)
$p\in L$ common to all compact countable dispersion sets of $Z$.
Thus every neighbourhood of $p$ contains a compact dispersion subset
of $L$. Take a clopen neighbourhood in $L$ inside it by cutting at
a radius missed by the countably many distances from $p$. The other
piece cannot disperse $Z$ since it misses $p$.

Choose $Z_i,L_i,p_i$ this way for $1\le i\le m+1$, each time
starting the next search inside $Z_i\setminus\{p_i\}$, a candidate
by [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
The points are distinct. Only now choose pairwise disjoint
neighbourhoods in $X$ and shrink each $L_i$ inside its corresponding
neighbourhood as above. Restricting the resulting dispersion sets
to $Z_{m+1}$ gives $m+1$ pairwise disjoint countable dispersion
sets, impossible. Thus some $Y$ has no Polish subcandidate with
a compact countable separator.

## Recovering compactness at missing points

If $C\setminus K$ had a separation, its sides would lie in disjoint
open sets $U,V$ of $Y$, by comparing distances to the two sides.
Take the closure $W$ of $C$ in $(U\cup V)\cup K$. This ambient
space is Polish as a finite union of relative $G_\delta$ sets in
$Y$. Thus $W$ is a Polish subcandidate, since it is connected and
deleting any point still leaves a nondegenerate connected subset.
Now $W\cap K$ is compact since it is closed in $K$. Its complement
in $W$ meets both disjoint open sets and lies in their union, giving
the forbidden compact countable separator.

Finally $C$ is uncountable by taking distances from a point, and
the same connectivity conclusion holds for $K\cup\{x\}$ for
every $x\in C$. Hence the difference is nondegenerate and has no
dispersion point.

In particular a countable dispersion set of any such $C$ must
contain a sequence with no convergent subsequence in $Y$ if it is
contained in a closed countable set of $Y$. Otherwise its closure
in $Y$ would be compact and countable. This still allows dispersion
sets with traces escaping every compact subset.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
