# Eight models with a small category cover and an uncountable strong measure zero set

These notes give forcing constructions for the eight assignments
in [the table of universes](../universe-combinations.md) not realised by
the countable-support iterations of the library. All eight have [Lean proofs](lean.md). For 6 $Q$ T the
formal proof uses one random real. The Lean statements concern the thirteen
Boolean properties. The exact cardinal values below give further information
about the constructions.

## Result

Relative to ZFC, each line of the following table is consistent.
In all eight models
$$
 \mathfrak t=\operatorname{cov}(\mathcal M)=\aleph_1
 <\mathfrak b=\mathfrak d=\operatorname{non}(\mathcal M)=
 \mathfrak c=\aleph_2,
$$
and there is an uncountable strong measure zero set. In the table
$Q$ means there is an uncountable $Q$-set, T means there is a
Souslin tree and S means Souslin's hypothesis holds. The model names
specify the choices in the construction below.

| Assignment | $\mathfrak s$ | $2^{\aleph_1}$ | $Q$ | Souslin tree | Construction |
|---|---|---|---|---|---|
| 2 power T | $\aleph_2$ | $>\aleph_2$ | no | yes | Capture |
| 2 power S | $\aleph_2$ | $>\aleph_2$ | no | no | Capture with the mixed iteration |
| 2 plain T | $\aleph_2$ | $\aleph_2$ | no | yes | Collapse of 2 power T |
| 2 plain S | $\aleph_2$ | $\aleph_2$ | no | no | Collapse of 2 power S |
| 2 $Q$ T | $\aleph_2$ | $\aleph_2$ | yes | yes | Capture and coding |
| 2 $Q$ S | $\aleph_2$ | $\aleph_2$ | yes | no | Capture, coding and tree steps |
| 6 $Q$ T | $\aleph_1$ | $\aleph_2$ | yes | yes | Capture and coding with signs, or [one random real over 2 $Q$ T](one-random.md) |
| 6 $Q$ S | $\aleph_1$ | $\aleph_2$ | yes | no | Capture, coding and tree steps with signs |

In particular both questions at the end of the original table have
affirmative answers. One can combine an uncountable $Q$-set with
failure of Borel's conjecture and
$\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b$. One can
also have failure of Borel's conjecture with the same inequalities
and $\mathfrak s>\aleph_1$. In fact one can do both at once, with
either value of Souslin's hypothesis.

## How the constructions work

The simplest case is 2 power T. We want a small set $U$ which keeps
getting covers even at speeds introduced by later forcing. An
ultrafilter tree can put the next cover into the generic branch
and at the same time add a dominating real and an unsplit real.
There are two difficulties. The ultrafilter must be chosen so that
no word in a certain product of finite alphabets escapes all the
old narrow lists. And after many steps the set $U$ must still be
suitable for choosing the next ultrafilter.

The solution uses **one fixed family of perfect trees** throughout.
The points of $U$ in sufficiently late positions behave, in finite
tuples, like generic branches over countable models. A Borel test
on the points can therefore be studied by adding a few extra
generic branches to the iteration. With the right ultrafilters
the actual forcing still supplies generics for these enlarged
orders over the models. This is what brings the hypotheses on
$U$ back at each cut.

There is a second use of the extra branches. If they can destroy
a proposed Souslin tree, adding them is itself an available step.
Otherwise forcing with the tree works also in the enlarged orders.
This gives the S variants with $Q$-sets. For the large-power S
variant there are too many trees to treat separately. There we
use a different forcing which adds antichains to many trees at once.

The difference between cells 2 and 6 comes from a choice at the
nodes of the ultrafilter trees. In cell 2 use the **same** ultrafilter
at every node of a given step. In cell 6 use different ultrafilters
arranged to preserve a sequence of splitting sets. A bounded degree
polynomial in signs can test both splitting and how much of a finite
set of choices is left after imposing a coding requirement.

### Reading order

* The common construction uses [the initial set and trees](vertices.md),
  [ultrafilter guides](guides.md), [countable supports and pure
  decisions](supports.md) and [the induction with extra vertices](extensions.md).
  For 2 power T only the ordinary alphabet and the ultrafilter tree
  steps are needed. The proof does not require the sections on coding,
  signs or the mixed iteration.
* For a $Q$-set add [the coding alphabet](coding.md). For Souslin's
  hypothesis in these models use also the tree and additional-vertex
  steps of [the induction](extensions.md#choosing-a-step).
* For the two assignments of cell 6 use [polynomials in signs](polynomials.md),
  [labels for germs](labels.md), [the simultaneous finite intersection
  proof](signs.md) and [transfer at limits](transfer.md). For 6 $Q$ T
  alone, [one random real](one-random.md) gives a shorter proof.
* For 2 power S use [conditional promises](promises.md),
  [the tower and trace argument](towers.md) and [the chain condition
  and permutation argument](alignment.md). This part uses only
  countable guide alphabets.

We give the choice of ground model, bookkeeping and final computations
here. We use the usual forcing convention that stronger conditions are
smaller. All arguments can be carried out over a countable transitive
ground model, or as forcing arguments in ZFC starting in the constructible
universe for the relative consistency assertions.

* [Details](details.md) has the arguments which these notes use without writing them out, and
  the general theorem behind the mixed iteration. [The note on a single countable-support
  iteration](short-iteration.md) shows why the usual method does not give these models.

### What is available at a cut

There are two recursions in the common construction. The first builds
the forcing one coordinate at a time. The second proves pure decisions
for its segments. The following notation and order of proof distinguish
what is assumed from what must be recovered at a limit.

| Object | Role |
|---|---|
| $V$ | Ground model containing the perfect tree order $J$, the set $U$ to be covered and, when needed, the set $X$ to be coded |
| $A_i$ | Countably closed preparation on the first $i$ coordinates, after the optional sign preparation |
| $W$ | Universe after the preparations, before adding the reals |
| $P_i$, $W_i$ | Forcing through the coordinates below $i$ and its extension of $W$ |
| $\Theta_{i,n}$ | Auxiliary version of $P_i$ starting with $n$ generic branches of $J$, with $\Theta_{i,0}=P_i$ |
| $C_n$ | Quotient of $\Theta_{i,n}$ over $P_i$, described in $W_i$ by Borel tests on $U^n$ |
| $T_i$ | Order of patterns of guides from $i$ onwards, used to decide names without changing those guides |
| $H_i$ | Extra forcing over $W_i$ used only for the large-power construction with Souslin's hypothesis |

At a completed cut the section and localization properties of $U$
and the description of $C_n$ are available. Use them to choose
the ultrafilters for the next coordinate and to lift that coordinate
to the auxiliary orders. In cell 6 use the sign inequality at the
completed cut in making this choice. At a limit the support argument
uses only the properties of the individual coordinates. It gives
the chain condition, pure decisions and narrow lists first. The
extension argument then recovers the two properties of $U$ and
the quotient description. In cell 6 the transfer argument recovers
the sign inequality. No step needs an ultrafilter chosen in the
extension by that same step.

The $H_i$ construction can be read last. The entire chain of $P_i$
is fixed before defining any $H_i$. This is why the extra forcing
needs to preserve the chain condition of the remaining pattern order.

## Choosing the steps

Put $\kappa=\omega_2$. For the $Q$-set models start with
$\diamondsuit$ and $2^{\aleph_1}=\kappa$, for example in $L$.
For the power models use $\diamondsuit$ and $2^{\aleph_1}=\aleph_3$.
For the latter, over $L$ add $\aleph_3$ subsets of $\omega_1$
with countable conditions. This is countably closed and $\kappa$-cc
by CH and the $\Delta$-system lemma. Counting names gives the
desired power. To see diamond directly, reserve on one coordinate
a row of $\alpha$ bits for each $\alpha<\omega_1$ by reindexing.
Given names for a subset of $\omega_1$ and a club, take a descending
sequence deciding successively longer initial segments of the subset
and successively higher points of the club. At each step pass all row
indices and ordinals used so far. Their common countable supremum
$\delta$ is forced into the club and its row is untouched. At the
lower bound prescribe that row to agree with the decided subset
through all indices below $\delta$. This proves the required density.

Construct $U,J$ and when needed $X$ as in [the initial note](vertices.md).
Also fix a normal splitting Souslin tree from diamond for the T cases.
For example, split each node in two at successor levels. At a countable
limit, put in a countable family of branches covering all earlier nodes.
When diamond guesses a maximal antichain of the tree so far, choose
every such branch through that antichain. This is possible since any
earlier node is comparable with a member, and the tree so far is
extendible. Code nodes by countable blocks of ordinals, one block per
level. For a final maximal antichain, on a club the coding restricts
to the initial tree and the antichain restricts to a maximal one,
by closing under a choice of comparable member for each node. A correct
guess there bounds the antichain. A cofinal branch would give an
uncountable antichain by splitting off it, so the tree is Souslin.

For cell 6 perform the countably closed [row preparation](labels.md)
now. Use the coherent preparation $A_\kappa$ and the iteration $P_\kappa$
of [the support lemma](supports.md). In advance allocate disjoint sets
of $\kappa$ stages to each kind of step required in the following list.
Each set is unbounded. Mark the stages for individual tree destruction
as having $\omega_1$ guides, the others countably infinitely many.
Use fixed enumerations to identify the countable alphabets with
$\omega$, including the stems of any step whose letters are chosen
later. The order and interpretation of the actual choices are
as follows.

1. **Capture** occurs in every construction. For each earlier speed
   $f\in\omega^\omega$ use [the pairs of lengths and lists](guides.md#obtaining-the-small-set)
   at a later ultrafilter tree step, increasing the speed first if
   needed.
2. **Coding** occurs only for the $Q$ assignments. For each earlier
   subset of $\omega_1$ use the corresponding [finite tables](coding.md)
   at a later ultrafilter tree step, on the same fixed $X$ throughout.
3. **Individual tree destruction** occurs for the $Q$ assignments
   with S. For each earlier candidate normal splitting tree, if it
   is still Souslin, use [the choice rule](extensions.md#choosing-a-step)
   with its guides. Otherwise use a trivial step.
4. **Discrete choices** occur in 2 power S. Use the prescribed letter
   as the whole condition on that coordinate. These choices allow
   the pattern permutations in [the large-power argument](alignment.md#permuting-the-remaining-coordinates).

Fill unused tasks of a given kind by a fixed instance, or a trivial
step with the allotted guides. For cell 2 fix one ultrafilter for
all fans of each ultrafilter tree step. In cell 6 do the guide
constructions separately, with the [sign requirements](labels.md#the-row-step-during-the-construction-of-a-guide).
The [extension induction](extensions.md) and, in cell 6, the
[transfer induction](transfer.md) justify the choices through all
proper cuts. At a row index one may always discard a failed list
of extra requests, so the prescription defines a construction
before selecting any good models. The proof shows that precisely
the successes we need are guaranteed.

Here is the bookkeeping in more detail. Work after the optional
row preparation, which preserves CH and $2^{\aleph_1}=\kappa$ in
the cases using it, by closure, size and the chain condition. The
recipe through $i$ is defined over $A_i$. Over this shorter
preparation the order $P_i$ for $i<\kappa$ has a dense set of
size at most $\aleph_1$. The two-step order $A_i*P_i$ also has
such a dense set, using names for an enumeration of that size.
It is a complete prefix of $A_\kappa*P_\kappa$ by commutation with
the remaining preparation and the complete prefix embeddings.

At each proper cut we can schedule at most $\kappa$ tasks whose
interpretations exhaust the objects in every generic extension.
For speeds, fix an $A_i$-name for the enumeration of the dense
set of $P_i$. Schedule each old countable code of antichains on
these indices, with a default where the code is invalid. A nice
$P_i$-name for an integer sequence in the $A_i$ extension has such
a code, since countable sequences of indices below $\omega_1$ are
old. There are only $\aleph_1$ codes by CH. The code for a given
two-step name can depend on the preparation generic. For subsets of
$\omega_1$ and trees we use these tasks only with $2^{\aleph_1}=\kappa$, when
nice names over the two-step order suffice. Allocate later tasks
by an injection of the pairs (cut, index) into the corresponding
set of stages above the cut, possible by recursion of length
$\kappa$. At a cut where its enumeration is made use the index
already assigned for it.

Every relevant object in the final $P_\kappa$ extension appears
at such a cut. Forcing with $P_\kappa$ is ccc and the union of its
proper prefixes, so a name for at most $\aleph_1$ ordinals uses
at most $\aleph_1$ conditions at bounded cuts. To see that the
preparation data are bounded too, use nice names over
$A_\kappa*P_\kappa$, which is $\kappa$-cc. In the dense presentation
choosing each $P$ condition by an earlier name, all the needed
preparation conditions and cuts are bounded together in $\kappa$.
Consequently a final Souslin tree would have occurred before its
destruction task and would still have been Souslin there. Loss of
the property persists under the cardinal-preserving tail. This
proves Souslin's hypothesis in the two cases using individual
tree destruction.

## Computing the values

We use the construction with signs for both rows of cell 6 here.
The [one-random-real alternative](one-random.md) has its own
calculation of the covering, splitting and tower numbers.

In the extension by $A_\kappa*P_\kappa$ the continuum is $\kappa$.
For the upper bound use CH after the preparation and countable
antichain names over an order of size at most $\kappa$. For the
lower bound the capture steps add dominating reals at unboundedly
many stages. Every family of at most $\aleph_1$ reals in this
extension is bounded in stage, so $\mathfrak b=\kappa$. In cell 2
every such family of subsets of $\omega$ fails to split the range
at a later capture step, so $\mathfrak s=\kappa$. In cell 6 the
[sign proof](transfer.md#applying-the-transfer) gives
$\mathfrak s=\aleph_1$.

Every speed has its cover, so $U$ has strong measure zero and still
has size $\aleph_1$. A uniformly continuous embedding of Cantor
space in the real line supplies the counterexample to Borel's
conjecture. For the $Q$ assignments every subset of $X$ has been
coded relatively $F_\sigma$ together with its complement. Thus
$X$ is a $Q$-set of size $\aleph_1$ and $2^{\aleph_1}=\mathfrak c$
by counting Borel codes. In the power cases $\aleph_3$ remains
a cardinal by the chain condition, giving $2^{\aleph_1}>\mathfrak c$.
In particular no uncountable $Q$-set exists, since its subsets of
size $\aleph_1$ would themselves be $Q$-sets.

The [list theorem](supports.md#lists-along-the-iteration) with no
extra vertices places every word of $\prod_j m_j$ eventually in
a ground list of width $\lfloor\sqrt{m_j}\rfloor$. There are at
most $\aleph_1$ such ground lists, each giving a meagre set, since
the requirement of membership at every position beyond any given
index is closed nowhere dense. This product is a Cantor space,
so $\operatorname{cov}(\mathcal M)=\aleph_1$.

For T the original Souslin tree survives. Countably closed
preparations preserve ccc of the old tree, and at the actual
iteration use the product assertion for countable guides in
[the support lemma](supports.md#the-chain-condition-with-uncountable-guide-alphabets).
A branch would destroy ccc of this splitting tree.

### The two further operations

In 2 power S now use $H_\kappa$ of [the mixed iteration](towers.md).
By [the final argument](alignment.md) there is no Souslin tree
afterwards. The order preserves $\omega_1$, is $\kappa$-cc and adds
no reals. Thus the continuum, power inequality, strong measure
zero witness and cover by meagre sets are preserved. There are
no new small unbounded or splitting families either. Any name for
an $\omega_1$-sequence of reals has its range covered by an old
set of at most $\aleph_1$ reals, using no new reals and a maximal
antichain of size at most $\aleph_1$ for each term.

To pass from either power assignment to the corresponding plain one,
force with partial functions of size at most $\aleph_1$ from $\kappa$
to $\mathcal P(\omega_1)$, ordered by extension. The union is a
surjection and the forcing adds no sequences of ordinals of length
$\le\omega_1$ by closure. So $\mathfrak c=\kappa=2^{\aleph_1}$
afterwards. All the other assertions persist. In particular any
$Q$-set of size $\aleph_1$ would be old and its old witnesses to
failure would still lack Borel codes. The trees, branches and
antichains relevant to Souslin's hypothesis are coded by subsets
of $\omega_1$. This is the same
[power collapse](../universe-combinations.md#lowering-the-power-of-aleph_1)
used elsewhere in the table.

### The other entries of the thirteen-property assignment

For clarity we include the deductions of all remaining entries.
CH fails. Also $\mathrm{MA}(\aleph_1)$ fails, since in the countable
forcing of finite binary strings its dense set assertion would
give a point outside the $\aleph_1$ meagre sets. We have
$\mathfrak d\ge\mathfrak b$ and
$\operatorname{non}(\mathcal M)\ge\mathfrak b$, the latter because
eventually bounded sets of Baire space are meagre.

Here is a direct argument for $\mathfrak t=\aleph_1$. On the
countable union of the disjoint blocks $\{j\}\times m_j$ take, for
each list in the above cover, the set of pairs outside that list.
The family of these sets has infinite finite intersections by
the width bound, and has no infinite pseudointersection. From one
we could select a word agreeing with its pairs on infinitely many
blocks, contrary to eventual coverage. Build a decreasing tower
modulo finite, refining each of these sets in turn, maintaining
infinite finite intersections of the tower so far with the whole
family. At any stage enumerate the countably many previous tower
terms and take decreasing finite intersections $D_n$ of them,
including also the next prescribed set. For each finite intersection
$F$ of the original family let $g_F(n)$ be the least integer at
least $n$ in $D_n\cap F$, using a fixed numbering of the pairs.
A common eventual bound $g$ exists since $\mathfrak b>\aleph_1$.
The union of $D_n\cap[n,g(n)]$ over $n$ is almost contained in
each previous term and meets every $F$ infinitely. This continues
the recursion. The resulting tower has no pseudointersection.
If necessary pass to a strictly decreasing cofinal subsequence,
since it cannot be eventually constant modulo finite.

Finally neither $[0,1]$ nor Cantor space admits a partition into
$\aleph_1$ disjoint nonempty closed sets. Otherwise remove all open sets covered by
countably many pieces, whose union is itself so covered by second
countability. In the remaining nonempty compact set $K$ every
piece meets $K$ in a nowhere dense set by the definition of the
removed open set. Remove from $K$ countably many such intersections
with dense union. What remains is a dense Polish subspace $B$,
zero dimensional (in the real line it contains no interval), with no compact
neighborhood since both it and its complement are dense in $K$.
It is homeomorphic to Baire space. Indeed in a complete compatible
metric partition each nonempty clopen set into countably infinitely
many nonempty clopen sets of arbitrarily small diameter. Use a
countable clopen cover of small mesh with no finite subcover by
noncompactness and disjointify. Iterating with mesh tending to zero
identifies the branches with the points by completeness. Yet $B$
is covered by the remaining $\aleph_1$ compact intersections. Each
compact set in Baire space has a pointwise bound, contradicting
$\mathfrak d>\aleph_1$.

Under the [translations of the thirteen properties](../universe-properties.md#thirteen-properties-with-exact-translations)
the common positive entries are Hu, Me and M. The common negative
entries are BN, C, R, Z, Co and Pa. The four remaining entries are
determined as follows.

| Entry | True exactly in |
|---|---|
| X | The two power models |
| D | The two models of cell 6 |
| E | The power and plain models |
| O | The four S models |


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
