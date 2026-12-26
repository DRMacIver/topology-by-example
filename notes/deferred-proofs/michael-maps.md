# Michael's countable compact-covering question

There is a subset of the unit square with compact vertical sections whose
first projection is countable-compact-covering and fails to be compact-covering.
This answers Question 1.1(a) and the corresponding part of Remark 1.3 in
E. Michael's chapter of *Open Problems in Topology*, p. 273.

The `MichaelMaps` theory has endpoint `Example`. Only the adapter `OpenProblems.Resolved.MichaelMaps` imports
open-problem modules. Its adapters `OpenProblems.Solutions.tbeOp2216`
and `OpenProblems.Solutions.tbeOp2662` refute the exact two catalogue
propositions in ZFC. This construction does not settle part (b).

## Source check

Jean Saint Raymond's [2007 author's preprint](https://webusers.imj-prg.fr/~jean.saint-raymond/preprints/CCC-preserve.dvi),
*Preservation of the Borel class under countable-compact-covering mappings*,
Topology Appl. 154 (2007), 1714–1725, introduction, cites two counterexamples
by Gabriel Debs and Jean Saint Raymond. The earlier has compact fibers
with at most one accumulation point, in *Compact covering and game determinacy*,
Topology Appl. 68 (1996), 153–185. The later has finite fibers,
*Compact-covering-properties of finite-to-one mappings*, Topology Appl.
81 (1997), 55–84. I verified the report but could not access those two
earlier papers directly. This proof uses a separate explicit construction.
I make no finite-to-one assertion. The square example has full interval
fibers outside the Cantor set.

## Construction

Read a binary sequence as the characteristic functions of two sets A and B
via even and odd digits. Heights are the nonnegative integers with one
extra limit point at infinity. The conditions at a point (A,B) are as follows.

* Allow height zero if B is nonempty or A is finite.
* Allow infinity if B is empty.
* Allow i+1 if i=0 or i−1 belongs to A, provided also that A meets
  [i,∞) and B misses [0,i).

Thus each fiber is finite or contains the only possible accumulation
height. Given a countable compact set K, enumerate its points having
infinite A and empty B. For the n-th point pick an eligible i≥n and
a witness j≥i in A. For each i choose a finite upper bound h(i) on
the associated witnesses. Testing for a witness in [i,h(i)] now gives
a clopen subset of the row at height i+1. Over K keep these parts of
the positive isolated rows and put all remaining points at height zero.
Keep every allowed limit height over K. The graph is compact, since
a digit in B bounds the nearby heights by an initial finite segment,
and each isolated row is closed.

If a compact subgraph covered the entire Cantor base, take the points
with B empty, A finite and no positive isolated height in the subgraph.
The pair of empty sets lies in this collection. Around any point of
it, turning on one sufficiently late digit still avoids every positive
isolated height. Indeed only finitely many positions need checking,
because a new high row would need two new digits. Turning on an odd
digit forces height zero, so the original point also has height zero.
Turning on an even digit stays inside the collection. In its closure
the condition that A meets [n,∞) is therefore open dense for each n.
Baire's theorem gives a point with A infinite in the closure. It has
B empty and height zero, a contradiction.

Finally embed both coordinate spaces in the interval and fill in all
the new fibers. The compact lift on the old part of a countable compact
set extends to its new part by taking every value above every nearest
old point. If the old part is empty take a constant lift. Any lift of
the whole interval would restrict to one of the entire Cantor space.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
