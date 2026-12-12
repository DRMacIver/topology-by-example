# A countable closed cover from two disjoint cores

This informal reduction uses both cores. It continues the
[separation certificates](archive/n-two-core-certificates.md) and treats
a loss of connectedness at a limit as a source of a cover. It applies
to both cases of the [opposite-core argument](two-core-crosses.md).

Call a nontrivial Polish biconnected space without a dispersion point
a candidate. Suppose $X$ is a candidate with disjoint closed countable
dispersion sets $A,B$.

**Conclusion.** There is a closed candidate $C\subseteq X$ and a set
$F\subseteq C$ of at most two points such that the candidate
$Y=C\setminus F$ has the following structure. Choose $D$ to be one of
$A\cap Y,B\cap Y$. There is a finite or countable closed cover of $Y$
by totally disconnected sets $E_i$ with
$$
E_i\cap E_j=D\qquad (i\ne j),\qquad D\subseteq E_i\quad\text{for all }i.
$$
The opposite core is still closed, countable, disjoint from $D$ and
disperses $Y$. More precisely, we obtain one of these outcomes.

1. There are two pieces.
2. At most one point was deleted. Every finite union of pieces is
   totally disconnected. The pieces can be indexed by a countable
   ordinal with a last element, with $E_i\setminus D$ clopen in
   $(Y\setminus D)\setminus\bigcup_{j<i}E_j$ at every stage.

In the second case every nondegenerate connected subset must use
infinitely many pieces outside the core. The order condition allows
relative clopens at limit stages. It does not say all the differences
are open in $Y\setminus D$.

## The finite union step

Call a closed subset of $X$ large if it contains a nondegenerate connected
subset without a dispersion point. A large set contains a closed candidate.
Indeed, take the closure of the witness. It is connected and inherits
biconnectedness. A dispersion point of the closure would belong to the
witness and disperse it. A closed set that is not large becomes totally
disconnected after deleting at most one point, since it has at most one
nondegenerate component and any such component has a dispersion point.

Every finite puncture of a candidate is again a candidate by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
In particular a dispersion point in the puncture is impossible since
one further deletion still leaves a nontrivial connected space.

Suppose the first outcome does not occur anywhere in $X$ with either
choice of core. Fix $D_0=A$ or $B$. Among closed sets containing $D_0$,
two sets that are not large and intersect exactly in $D_0$ have union
that is not large. Otherwise take a closed candidate $C$ in the union,
and delete the at most two points needed to make the two sets totally
disconnected, ignoring points outside $C$. Intersecting the two sets
with this punctured candidate gives exactly the first outcome.
Induction gives the same rule for finite unions of sets with pairwise
intersection $D_0$.

## Cutting with the first core

Start with the large closed set $W=X$ containing $A$. Split $W\setminus A$
into nonempty relatively clopen sides and put $A$ back on both, obtaining
two closed children covering $W$ with intersection $A$. Such a split
exists since $W$ contains a closed candidate, hence uncountably many
points, and $X\setminus A$ is totally disconnected.

At least one child is large by the finite union step. If both are large,
stop this process and use the next section. Otherwise record the other
child as a piece and continue inside the large child. At a limit take
the intersection of all the retained sets. If it is not large, record
it as the last piece and finish. Otherwise keep cutting.

This cannot continue through all countable ordinals. Each successor
removes a nonempty relatively open part of the current closed set.
A basic open set meeting the current set and missing the retained child
cannot serve again. Thus there are only countably many such steps.

If the process finishes at a limit, the recorded pieces cover $X$.
Every point outside the final intersection exited at a successor, by
the definition at limits. The pieces have pairwise intersection $A$,
and off $A$ they are successively clopen in what remains. None is
large. In this case take $C=X$ and proceed to the final puncture below.

## A split with two large children forces alignment at the other core

Otherwise let $L_0,L_1$ be the two large children, with
$L_0\cap L_1=A$. Start a second process with $W=X$, now retaining
$B$ in every piece. Continue while both $L_i\cap W$ are large.
Split $W\setminus B$ as before, giving closed children $W_0,W_1$
meeting exactly in $B$.

In the two-by-two array $L_i\cap W_j$, **each row has a large cell**.
To see this, adjoin $B$ to both cells in a row and apply the finite
union step with core $B$. Adjoining $B$ needs care here because some
points of $B$ can be outside $L_i$. For a closed set $K$, adjoining a
countable closed set cannot turn it from nonlarge to large. Any closed
candidate in the union has at most countably many points outside $K$,
a relatively open subset which must be empty by Baire category and
crowdedness. Thus the large cell already exists before adjoining $B$.

Opposite cells are disjoint since $A\cap B=\varnothing$. They cannot
both be large by biconnectedness. Hence there is exactly one column
with large cells, and both its cells are large. Record the other child
$W_j$ and retain the child in the large column.

Again take intersections at limits. The same countable base argument
forces a countable limit at which some $L_i\cap W$ ceases to be large,
since a successor always preserves both rows. Choose this $i$, and a
closed candidate $C\subseteq L_i$. Intersect all recorded children and
the final $W$ with $C$. They cover $C$, are closed, and meet pairwise
exactly in $B\cap C$. Each is contained in a nonlarge cell of the
chosen row, including the last piece. Their successive clopen property
off $B$ follows by restriction.

## One puncture works for every finite union

In either limit case write $D_0$ for the core used in that descent.
Adjoin all of $D_0$ to the closed pieces in $C$ for the purpose of
applying the finite union step. As just shown this preserves nonlargeness.
Every finite union of the original pieces is therefore nonlarge.

If some such union contains a nondegenerate component, fix one and
let $p$ be its dispersion point. Any other nondegenerate component
from any finite union meets it by biconnectedness. Together they
lie in a single nondegenerate component of a larger finite union.
That component has a dispersion point, which must disperse both of
the smaller connected sets and belong to both. By
[uniqueness of dispersion points](two-core-restoration.md#testing-one-core)
this point equals $p$. Thus deletion of $p$ makes every finite union
totally disconnected. If none had such a component no deletion is
needed. Restricting the cover to the resulting candidate preserves
the order and intersection conditions.

The full countable union is connected in the second case. Replacing
finite unions by that union in the finite union step would assume
the very continuity property still missing from this argument.
The reduction does not exclude either kind of cover.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
