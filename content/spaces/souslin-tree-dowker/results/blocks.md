---
name: Choosing the blocks
status: lean
lean: TopologyByExample.SouslinDowker.Point.exists_blocks
references:
- {source: rudin-1955-dowker, locator: "§§2–3", note: "The tree construction is refined here by taking finite unions of earlier compact clopen neighbourhoods."}
---
## Statement

Blocks satisfying the four requirements in the definition exist for
each normal binary Souslin tree.

## Proof

Proceed by recursion, ordering the pairs of height and rank lexicographically.
At equal height and rank the choices can be made independently.

We first record a separation fact about the earlier points. Two distinct
points with basic sets already assigned have disjoint basic neighbourhoods.
For unequal height or rank use the avoidance requirement. For a tie at limit
height use disjoint strict cones above incompatible initial segments. Other
ties are isolated. Moreover, each earlier basic set can be avoided by a
basic neighbourhood of any earlier point outside it. For $U(q,k)$ first
separate the outside point from a tail $U(q,l)$ with $l\ge k$. The finitely
many remaining blocks are finite unions of basic sets with earlier centres,
so induction on the centre and a finite increase of the neighbourhood index
suffice. At an inside point there is a basic neighbourhood contained in
$U(q,k)$, by the same induction using the block containing it, or the set
itself at $q$.

Take empty blocks at nonlimit heights. Otherwise let $p=(x,n)$ have height
$\alpha$ and let $(\alpha_i)$ increase strictly to $\alpha$. For the $i$th
block take as targets the points $(x\!\upharpoonright\!\beta,n)$ with
$\alpha_i<\beta\le\alpha_{i+1}$. If $n>0$, add one point $(y_i,n-1)$ at
height $\alpha$ where $y_i$ extends $x\!\upharpoonright\!\alpha_i$ and
differs from $x$. Splitting and normality of the tree give this choice.

For every earlier $q$, the targets eventually miss $U(q,0)$. This follows
by height when $q$ is lower. At height $\alpha$ its rank is below $n$.
Only the additional target could meet $U(q,0)$, and then it must equal
$q$ since the other points there of the same height have lower rank.
The $y_i$ eventually differ from every fixed node of height $\alpha$. They differ from $x$ by choice. Any
other fixed node disagrees with $x$ below $\alpha_i$ for all sufficiently
large $i$.

There are countably many earlier centres since each level is a countable
antichain. Exhaust them by increasing finite sets $F_i$. Require the
$i$th block to avoid every $U(q,0)$ for $q\in F_i$ which misses all
the targets for this block. Around each target take an earlier basic
set satisfying these finitely many restrictions and lying in the strict
cone above $x\!\upharpoonright\!\alpha_i$. This is possible by the
separation fact and the cone requirement. Finitely many of these sets
cover the vertical interval of targets. Indeed, a set at its top covers
a final segment by the vertical requirement, or just the top at a
successor height, leaving at most an interval with strictly smaller top.
Induction on the top ordinal finishes the cover. Add the chosen set for
the extra target when present. Their union has the required bounds on
height and rank. The successive intervals give the vertical convergence,
and the increasing $F_i$ ensure eventual avoidance.
For any proper initial segment $s$ of $x$, all sufficiently late cuts
$\alpha_i$ exceed its height, so the associated blocks and the entire
corresponding tail lie in $C_s$. $\blacksquare$
