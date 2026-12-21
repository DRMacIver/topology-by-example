---
value: true
status: lean
lean: TopologyByExample.RankAlternating.localContractible
---
In $E$ take a nonempty basic open set prescribing labels $a_i$
at the positions of a nonempty finite set $T$. Let $m=\min T$.
Erase all positions before $m$. Every input has a level at most
$m$, so the old ranks are available at level $m$ after extending
$c$ arbitrarily. Erasure is continuous and specialises each word.
Use the original word until time one and the erased word at time
one for a homotopy within the open set.

At each $n\ge m$ the target label is $a_{j(n)}$, where $j(n)$ is
the last prescribed position at or before $n$. Replace the entries
in increasing order. At the transition at $n$, keep its old entry
if this already equals the target label and use a blank otherwise.
All prescribed entries remain fixed.

To check validity, use the original ranks $l,h$ of the erased word
and set both ranks at a replaced position $i$ to $l_{j(i)}$.
These ranks increase weakly and are at most $l_i$. For a transitional
blank use lower rank $l_{j(n)}$ and upper rank $h_n$. They differ
since equality would force $l_n=h_n=l_{j(n)}$, giving the target
label already.

Make the transition at position $n$ at time $1-1/(n+2)$, ending
at the fixed target word at time one. A test at $n$ holds
before its transition if it holds on the input, afterwards if it
holds on the target and at the transition if it holds on both.
This gives open preimages, including at time one. Thus each such
basic set contracts in itself. It projects [homeomorphically](t0.md)
onto its image, giving the required basis. $\blacksquare$
