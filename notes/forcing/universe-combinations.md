# Which combinations of the thirteen properties occur?

23 December 2026

This continues [Topological properties of a universe](universe-properties.md). Thirteen of
the properties chosen there have exact set-theoretic translations, and the known implications
leave 101 assignments. The task is to find universes realising them.

**Lean proves that 97 of the 101 occur.** Among the [eight capture
constructions](eight-models/README.md), the four with a Souslin tree have
Lean proofs. The other four still rely on informal forcing arguments.
They are the three assignments of cell 2 with Souslin's hypothesis and
the assignment of cell 6 with both Souslin's hypothesis and an uncountable $Q$-set.

Nine of the library models were added for this note. Models 9a to 9e add
[random reals](#adding-many-random-reals), and 11a, 13a, A1 and B1
[raise the power of $\aleph_1$](#raising-the-power-of-aleph_1).

**Lean proves complete assignments, with all thirteen values, for the entries with a `lean` field in the
[data file](universe-combinations.yaml).** The theorems are called
`realised_…`, most of them in the files `Realised*.lean` of
[`Forcing/Universe`](../../lean/TopologyByExample/Forcing/Universe/Realised.lean), and
`tools/universe_properties.py coverage` checks that they match the table. Everything else new here is an
ordinary mathematical argument or a citation, not a Lean proof. The
[sources section](#how-far-each-source-was-checked) says which publications I read.

**What these theorems say.** Each states, without any hypothesis, that some countable transitive
model of ZFC has all thirteen given values
([definitions](../../lean/TopologyByExample/Forcing/Universe/Properties.lean)). Two points need care.

* The values are those of the set-theoretic translations, read inside the model. Not every
  translation is itself proved in Lean. The parts of X, Z, Co, O and Pa which rest on ordinary arguments
  or citations are listed in the [previous note](universe-properties.md#thirteen-properties-with-exact-translations).
  In Lean the property for Pa is about closed partitions of Cantor space, not of $[0,1]$. The two are equivalent by a
  theorem of Miller, which the library
  [cites but does not prove](../../content/axioms/interval-aleph-one-closed-partition.md).
* Lean's logic proves that countable transitive models of ZFC exist, which ZFC does not prove if it is consistent. So
  the theorems are not formal proofs of consistency relative to ZFC alone. For that one adds the usual
  argument with finitely many axioms at a time. No large cardinal is used.

## The 101 assignments

Five are special.

| | With a Souslin tree | Souslin's hypothesis |
|---|---|---|
| CH | models 1, 5a | $R$ |
| $\mathfrak t>\aleph_1$ | models 6b, 7a | [mixed iteration](#the-mixed-iteration), without $\mathrm{MA}(\aleph_1)$ |
| $\mathrm{MA}(\aleph_1)$ | impossible | models 4, 6, 8, 10, 12 |

In the other 96 both CH and $\mathrm{MA}(\aleph_1)$ fail and $\mathfrak t=\aleph_1$. They form
sixteen cells of six. The cell fixes $\mathfrak s,\mathfrak b,\mathfrak d$ and the two category
numbers, each either $\aleph_1$ (written 1) or larger (written $>$). Where these leave
Borel's conjecture or the partition of $[0,1]$ open, that is fixed too. Within a cell there are
three possible rows for cardinal arithmetic:

* **power**, where $2^{\aleph_1}>\mathfrak c$,
* **plain**, where $2^{\aleph_1}=\mathfrak c$ and there is no uncountable $Q$-set,
* **$Q$**, where there is an uncountable $Q$-set, and hence $2^{\aleph_1}=\mathfrak c$.

Each may come with a Souslin tree (T) or without one (S, for Souslin's hypothesis).
An entry names a model. A dagger marks an [informal construction](eight-models/README.md).

| Cell | $\mathfrak s$ | $\mathfrak b$ | $\mathfrak d$ | cov | non | | power T | power S | plain T | plain S | $Q$ T | $Q$ S |
|---|:-:|:-:|:-:|:-:|:-:|---|---|---|---|---|---|---|
| 1 | > | > | > | > | > | | 7b | Mathias, Cohen/$R$ | tree | coherent tree | avoiding, Laver–Prikry | the same, trees |
| 2 | > | > | > | 1 | > | not Borel | capture | capture, mixed † | collapse of power T | collapse of power S † | capture, coding | capture, coding, trees † |
| 2B | > | > | > | 1 | > | Borel | Mathias | Mathias/$R$ | Mathias | Mathias/$R$ | creature, tower | the same, trees |
| 3 | > | 1 | > | > | > | | FS | big, Cohen/$R$ | FS, tree | big, Cohen/$R$ | $Q$/Canjar | $Q$/Canjar, trees |
| 4 | > | 1 | > | 1 | > | | big | big/$R$ | big | big/$R$ | creature, good | the same, trees |
| 5 | 1 | > | > | > | > | | Hechler | Hechler/$R$ | Hechler | Hechler, coherent tree | avoiding | avoiding, trees |
| 6 | 1 | > | > | 1 | > | not Borel | 9e | r/MA | 9d | r/MA | one random real over 2 $Q$ T | capture, coding, trees, signs † |
| 6B | 1 | > | > | 1 | > | Borel | 11a | Laver/$R$ | 11 | Laver/$R$ | measured, Laver | the same, trees |
| 7 | 1 | 1 | > | > | > | | A1 | narrow/$R$ | A | narrow, trees | narrow/$Q$ | narrow/$Q$, trees |
| 8 | 1 | 1 | > | > | 1 | | 5b | Cohen/$R$ | 2, 3 | Cohen, trees | Cohen/$Q$ | Cohen/$Q$, trees |
| 9 | 1 | 1 | > | 1 | > | | 9c | r/rMA | 9b | r/rMA | creature, Miller | the same, trees |
| 10 | 1 | 1 | > | 1 | 1 | | 13a | Miller/$R$ | 13 | Miller/$R$ | slaloms, Miller | the same, trees |
| 11 | 1 | 1 | 1 | 1 | > | no partition | all partitions, wide trees | the same/$R$ | wide trees | all partitions, wide trees/$R$ | coding, wide trees | the same, trees |
| 11P | 1 | 1 | 1 | 1 | > | partition | 9a | wide trees/$R$ | 9 | wide trees/$R$ | coding, lines, wide trees | the same, trees |
| 12 | 1 | 1 | 1 | 1 | 1 | no partition | all partitions | all partitions/$R$ | partition posets | all partitions/$R$ | coding | coding, trees |
| 12P | 1 | 1 | 1 | 1 | 1 | partition | B1, short | Sacks/$R$ | B, short | Sacks/$R$ | coding, lines | the same, trees |

Here r/MA means many random reals over a model of Martin's axiom, r/rMA the same over a model of the
restricted axiom described below, FS is the Fischer–Steprāns model, and
*big* is the poset with big families, *creature* is the poset of trees with large norms, *good* is the poset with good families of finite sets, *lines* is the partition built with a sequence $B_i$, and *tree* and *short* refer to the constructions below.

## Changing one thing at a time

### Raising the power of $\aleph_1$

Suppose a model is obtained over CH by a forcing of size at most $\aleph_2$ which has the $\aleph_2$
chain condition, preserves $\aleph_1$ and makes $\mathfrak c=\aleph_2$. Start instead with
$$
\mathrm{CH}+\diamondsuit+2^{\aleph_1}=\aleph_3.
$$
Such a ground is obtained from $L$ by adding $\aleph_3$ subsets of $\omega_1$ with countable
conditions. Now $2^{\aleph_1}=\aleph_3>\mathfrak c$ in the end.

This works for any construction that needs only CH and handles at most $\aleph_2$ tasks. In particular
it covers countable-support iterations of length $\omega_2$ of definable proper posets of size
continuum, such as Mathias, Laver and Miller forcing. The chain condition and the reflection of sets of
$\aleph_1$ reals use only CH. It also covers finite-support iterations of length
$\omega_2$ of definable ccc posets and measure algebras. It fails for iterations that
must treat every subset of $\omega_1$, such as those for Martin's axiom or for $Q$-sets.

**In Lean.** [`LargePower/Models.lean`](../../lean/TopologyByExample/Forcing/LargePower/Models.lean) does this for
the finite-support iteration of random forcing (A1) and the countable-support iterations of
Sacks (B1), Laver (11a) and Miller forcing (13a). In each it proves
$\mathfrak c=\aleph_2<2^{\aleph_1}$ and that a Souslin tree survives. For A1 and B1 it also gives all five
cardinals of the table. For 11a it gives Borel's conjecture and $\mathfrak b>\aleph_1$, and for 13a
$\mathfrak b=\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak d$. Further theorems give $\mathfrak s=\aleph_1$ in 11a and
$\operatorname{non}(\mathcal M)=\aleph_1$ in 13a. They also give the partition of $[0,1]$ for iterated
Sacks forcing over a model of diamond, with either value of $2^{\aleph_1}$.

### Removing $Q$-sets

There are four convenient ways to have no uncountable $Q$-set when $2^{\aleph_1}=\mathfrak c$.
It is enough to treat a set $X$ of size $\aleph_1$, since subsets of $Q$-sets are $Q$-sets.
Subsets of $X$ which are relatively $F_\sigma$ are of the form $X\cap F_c$, with a real code $c$.

In the first three methods, work in the ground model with names $x_\xi$, $\xi<\omega_1$, for the
members of $X$. In each case a subset $A$ of $X$ is defined from bits at distinct coordinates. If it is
relatively $F_\sigma$, fix a condition $p_0$ and a name $c$ such that $p_0$ forces
$A=X\cap F_c$. We find a $\xi$ for which some $p\le p_0$ decides whether $x_\xi\in F_c$, and so
decides the bit for $\xi$, but $p$ carries no information about that coordinate. This is a contradiction,
since $p$ can be strengthened to give the bit the other value.

1. **Add at least $\aleph_1$ Cohen reals, or at least $\aleph_1$ random reals**, by the usual
   product or measure algebra. Each name $x_\xi$ has a countable support $S_\xi$. Choose distinct
   coordinates $\gamma_\xi\notin S_\xi$ and let $A=\{x_\xi:r_{\gamma_\xi}(0)=1\}$. Let $S$ be a
   countable support for both $c$ and $p_0$, and take $\xi$ with $\gamma_\xi\notin S$. The deciding
   condition $p$ can be found with support in $S\cup S_\xi$. In the measure algebra it meets both values
   of the bit in positive measure, by independence.

2. **A finite-support iteration of length $\omega_1$** that adds a Cohen real $c_\beta$ at
   uncountably many stages. By the countable chain condition each $x_\xi$ is a name at a countable stage, and so
   is $c$. Choose distinct $\beta_\xi$ such that $x_\xi$ is a name at stage $\beta_\xi$, and use
   $A=\{x_\xi:c_{\beta_\xi}(0)=1\}$. Take $\xi$ with $\beta_\xi$ beyond the stage of $c$ and the support of
   $p_0$. Then $p$ can be found below stage $\beta_\xi$.

2. **A finite-support iteration of length $\omega_2$ of ground-model Suslin ccc posets**, meaning
   ccc posets on sets of reals whose order and incompatibility are analytic with ground parameters. We
   require a definable bit at each stage which the trivial condition leaves undecided. For Hechler
   forcing take the parity of the first value of the generic function, and for random forcing the first bit. For
   $S\subseteq\omega_2$ the iteration $P_S$ using only stages in $S$ is a complete suborder, and every
   real has a name in $P_S$ for some countable $S$. Choose $S_\xi$ for $x_\xi$ and distinct stages
   $\beta_\xi\notin S_\xi$. Let $S$ serve for both $c$ and $p_0$, and take $\xi$ with $\beta_\xi\notin S$. Now
   $p$ can be found in $P_{S\cup S_\xi}$, and so it says nothing about stage $\beta_\xi$.

3. **Force with a Souslin tree**, by
   [Moore, Hrušák and Džamonja, Theorems 6.15 and 6.16](https://arxiv.org/abs/math/0608641).
   This also makes $\mathfrak t=\aleph_1$. The same paper shows in Theorems 6.6 and 6.16 that
   there are no $Q$-sets in the usual countable-support models of length $\omega_2$, such as the
   Sacks, Miller, Laver and Mathias models. The relevant diamond is for an invariant with a finite value.

### Forcing with one of two Souslin trees

Suppose that $S$ and $T$ are Souslin trees and $S\times T$ is ccc. Force with $S$. The first three
points hold for any Souslin tree.

* No reals are added. As $T$ is ccc of size $\aleph_1$, each family of $\aleph_1$ reals in the
  extension is contained in such a family in $V$. Therefore each of $\mathfrak s$, $\mathfrak b$,
  $\mathfrak d$, $\operatorname{cov}(\mathcal M)$ and $\operatorname{non}(\mathcal M)$ is greater
  than $\aleph_1$ after forcing exactly when it was before.
* The values of $\mathfrak c$ and $2^{\aleph_1}$ do not change if $\mathfrak c\ge\aleph_2$.
* There are no uncountable $Q$-sets, and $\mathfrak t=\aleph_1$.
* The tree $T$ remains, because $S\times T$ is ccc.
* Borel's conjecture fails afterwards if it failed before. If $\mathfrak b>\aleph_1$ and it held before,
  it still holds.
* A partition of $[0,1]$ into $\aleph_1$ disjoint nonempty closed sets is still one.

Diamond gives two such trees, and they can be coded by a single Souslin tree $W$. In any larger model
with the same $\omega_1$ in which $W$ is still Souslin, the two trees decoded from $W$ are Souslin with ccc product.
So every forcing which keeps $\omega_1$ and the ground Souslin trees keeps such a pair. This turns each model with
$2^{\aleph_1}=\mathfrak c$ over diamond into a **plain T** model with the same values of the cardinals, whether or
not it had uncountable $Q$-sets. Two entries are obtained only in this way.

* **Cell 1, plain T.** Begin with diamond and GCH, and iterate $\sigma$-centred posets of size $\aleph_1$ to
  get $\mathrm{MA}(\sigma\text{-centred})$ with $\mathfrak c=2^{\aleph_1}=\aleph_2$ and such a pair.
  All the cardinals in the cell are then $\aleph_2$. Force with one of the trees.
* **Cell 3, plain T.** Do the same over the
  Fischer–Steprāns model (Fund. Math. 201 (2008), 283–293) described below.

**In Lean.** [`SouslinPairIn.exists_extension`](../../lean/TopologyByExample/Forcing/SouslinExtension/Profile.lean)
proves all of these points, and
[`diamondIn_exists_souslin_pair`](../../lean/TopologyByExample/Forcing/SouslinPair/Diamond.lean) constructs the pair.

A coherent Souslin tree gives cell 1, plain S, and no large cardinal is needed. Let $S$ be a coherent
Souslin tree over a model of GCH. In a finite-support iteration of length $\omega_2$ treat every poset $P$ of size $\aleph_1$
such that $P\times S$ is ccc. Then $S$ is still Souslin, and Martin's axiom holds for $\aleph_1$ dense sets in all such posets.
In particular it holds for $\sigma$-centred posets, so all the cardinals in the cell are above $\aleph_1$.

Now force with $S$. The cardinals are unchanged and there is no uncountable $Q$-set. Suppose that $\dot T$
names a Souslin tree. Coherence gives an uncountable set of pairs $(s,t)$, where $s$ forces that $t$ is in
$\dot T$, and a poset which divides it into countably many pieces that $S$ forces to be antichains. Its product with $S$ is ccc because
$S$ forces $\dot T$ to be Souslin. So the axiom applies to it, and $\dot T$ is not Souslin after all. This argument is
[proved in Lean](../../lean/TopologyByExample/Forcing/CoherentTree/Models.lean).

**With Hechler forcing.** Use only Hechler forcing and the posets which divide the trees $\dot T$ into antichains. Then
$\mathfrak s=\aleph_1$ in the end. Under CH there are sets $a_\xi$ for $\xi<\omega_1$ such that every infinite $x\subseteq\omega$ is
split by $a_\xi$ for all large $\xi$, and we show that this is preserved.
Hechler forcing keeps it, by the argument for the Hechler model. The other posets $P$ have *countable traces*: for
a countable elementary submodel $K$, there are only countably many sets of the form
$\{q\in P\cap K:q\text{ is compatible with }p\}$. Let $\dot x\in K$ name an infinite set. For $p\in P$ let $E_p$ be the set of $j$ such that
some $q\in P\cap K$ compatible with $p$ forces $j\in\dot x$. There are only countably many sets $E_p$, all infinite, so all large $a_\xi$ split
all of them. If $p$ forced $a_\xi$ not to split $\dot x$, then $a_\xi$ would not split $E_p$. This gives **cell 5, plain S**, also
[proved in Lean](../../lean/TopologyByExample/Forcing/HechlerSouslin/Model.lean).

### Adding many random reals

Let $\lambda\ge\aleph_2$ and add $\lambda$ random reals to $V$ with the measure algebra.

* Every new function is dominated by an old one. So $\mathfrak b$ and $\mathfrak d$ are greater than
  $\aleph_1$ exactly when they were in $V$.
* The first $\aleph_1$ random reals form a nonnull set, as a null set has a countable support. Hence
  $\mathfrak s$ and $\operatorname{cov}(\mathcal M)$, which are at most
  $\operatorname{non}(\mathcal N)$, are $\aleph_1$.
* Any $\aleph_1$ null sets are avoided by a further random real. Hence
  $\operatorname{non}(\mathcal M)\ge\operatorname{cov}(\mathcal N)>\aleph_1$.
* There is no uncountable $Q$-set if $2^{\aleph_1}=\mathfrak c$, by the first method above.
* Old Souslin trees survive, since measure algebras have property K.
* Old strong measure zero sets keep strong measure zero, since every new sequence of positive numbers is
  bounded below by an old one.

The result depends only on $\mathfrak b$ and $\mathfrak d$ in the ground.

* **Cell 6**: ground with $\mathfrak b>\aleph_1$. For T take model 7a for the plain row (9d) and 7b for the
  power row (9e). All sets of size $\aleph_1$ in these grounds have
  strong measure zero because $\operatorname{cov}(\mathcal M)>\aleph_1$, so Borel's conjecture fails
  after adding the random reals.
* **Cell 9**: ground with $\mathfrak b=\aleph_1<\mathfrak d$. Take the Cohen model (9b), or add the Cohen reals
  to model 5a (9c).
* **Cell 11P**: ground CH. Take $L$ (model 9) or model 5a (9a). Here $[0,1]$ is a union of $\aleph_1$ disjoint nonempty closed sets by a
  [theorem of Miller](../../content/axioms/interval-aleph-one-closed-partition.md).

**In Lean.** [`exists_random_extension`](../../lean/TopologyByExample/Forcing/RandomExtension/Model.lean)
takes any countable transitive model of $\mathfrak c\le\aleph_2$ with a binary Souslin tree, and adds $\aleph_2$
random reals. In the extension it proves
$$
\mathfrak c=\aleph_2,\quad \mathfrak s=\mathfrak t=\operatorname{cov}(\mathcal M)=\aleph_1<
\operatorname{non}(\mathcal M),
$$
with a Souslin tree and a Sierpiński set. It also proves that $\mathfrak b=\aleph_1$ and
$\mathfrak d=\aleph_1$ hold exactly when they did before, and that $2^{\aleph_1}=\mathfrak c$ holds
exactly when the ground has $2^{\aleph_1}\le\aleph_2$. Models 9a to 9e follow. Borel's conjecture is
shown to fail in all of them. In 9b and 9d Lean removes any uncountable $Q$-sets by a further forcing with a Souslin
tree. It also proves that
adding random reals to a model of CH gives the partition of $[0,1]$.

For Souslin's hypothesis use **Laver's theorem** that a measure algebra adds no Souslin tree over
$\mathrm{MA}(\aleph_1)$. Take the ground with $\mathfrak c=2^{\aleph_1}=\aleph_2$ and GCH from
$\aleph_2$ upwards. Again $\mathfrak b>\aleph_1$ and uncountable sets of strong measure zero survive.

* With $\lambda=\aleph_2$ we get cell 6, plain S.
* With $\lambda=\aleph_{\omega_1}$ we have $\mathfrak c=\lambda$ and
  $2^{\aleph_1}=\lambda^{\aleph_1}=\lambda^+$. This is cell 6, power S, so Souslin's hypothesis holds
  with $\aleph_1<\mathfrak c<2^{\aleph_1}$.

Lean proves [both rows](../../lean/TopologyByExample/Forcing/RandomSouslin/Models.lean), including Laver's theorem. For the power row it
uses the supremum $\lambda$ of an increasing $\omega_1$-sequence of cardinals, each larger than the power set of the
previous ones. Then $\lambda^{\aleph_0}=\lambda$ without any assumption on cardinal arithmetic, and
$2^{\aleph_1}>\lambda=\mathfrak c$ by König's theorem.

### A short iteration giving the partition

This gives a universe with $\mathfrak d=\operatorname{non}(\mathcal M)=\aleph_1$ in which
$[0,1]$ splits into $\aleph_1$ closed sets, over **any** ground.
[Fischer and Schembecker, Theorem 3.14](https://arxiv.org/abs/2312.09994) have a similar ccc
construction. Here is a version for Cantor space. It suffices by a theorem of Brian, quoted in that
paper, that the possible sizes of partitions into closed sets are the same for all uncountable
Polish spaces.

Suppose we have countably many disjoint closed sets $C_n\subseteq 2^\omega$. A condition consists of
finitely many disjoint clopen sets $W_0,\ldots,W_{m-1}$, with $W_i$ disjoint from
$C_0,\ldots,C_{m-1}$, and finite sets $F_i\subseteq W_i\setminus\bigcup_nC_n$. To strengthen it, shrink the $W_i$,
enlarge the $F_i$ within them, and increase $m$. We allow empty $W_i$, and pad the list of $C_n$ with empty sets if
necessary. We can always increase $m$: shrink the old $W_i$ around the finite sets $F_i$ to avoid the closed set $C_m$, and
add an empty piece. Conditions with the same clopen sets are
compatible, so the poset is $\sigma$-centred. Let $K_i$ be the intersection of
the sets $W_i$ in the generic filter.

The $K_i$ are closed, disjoint from one another and from every $C_n$. Each ground point $x$ outside
$\bigcup_nC_n$ lies in some $K_i$. For if $x$ is not in any $F_i$, first shrink the $W_i$ around the finite sets
$F_i$ to avoid $x$, and then add a new piece containing $x$ with $x$ in its finite set. New pieces
must avoid the first few $C_n$, which is possible as $x$ is in none of them.

Iterate $\omega_1$ times with finite supports, adding the new $K_i$ to the list of $C_n$ each time.
Every real appears at a countable stage, so it is covered at the next one. Dropping empty sets
leaves a partition into closed sets. Each piece is nowhere dense, since a condition can be strengthened to leave out a clopen part of any
given basic open set. So the partition is uncountable by Baire's theorem, and it has exactly $\aleph_1$ pieces. This makes
$\mathfrak d=\aleph_1$ by the [earlier argument](universe-properties.md). The Cohen
reals added at limit stages form a nonmeagre set. The iteration has size at most $\mathfrak c$, keeps ground Souslin trees and
changes neither $\mathfrak c$ nor $2^{\aleph_1}$. There are no uncountable $Q$-sets, by the
second method. Over a ground with a Souslin tree and $\mathfrak c=\aleph_2$ this is **cell 12P**, in the power or the
plain row according to $2^{\aleph_1}$ in the ground.

### Making one ground set a $Q$-set

This gives **cell 8, $Q$ T**. Start with GCH and a Souslin tree. Fix a set $X\subseteq2^\omega$ of size
$\aleph_1$. First add $\aleph_1$ Cohen reals $c_\beta$. Then iterate $\omega_2$ times with finite
supports. At stage $\delta$ take a subset $Y_\delta$ of $X$ and force with finite sets of requirements of
the forms
$$
[s]\subseteq U_n,\qquad x\notin U_n\ (x\in Y_\delta),
$$
where no $s$ and $x$ in requirements for the same $n$ have $x\in[s]$. Then
$X\cap\bigcap_nU_n=X\setminus Y_\delta$. Bookkeeping treats all subsets of $X$, so $X$ is a
$Q$-set in the end. The posets are $\sigma$-centred and the Souslin tree survives. Cohen
reals appear cofinally, so $\operatorname{cov}(\mathcal M)=\mathfrak c=\aleph_2$.

It remains to see that the $c_\beta$ form a nonmeagre set. Then
$\mathfrak s$, $\mathfrak b$ and $\operatorname{non}(\mathcal M)$ are all $\aleph_1$.
A dense set of conditions have the form $(q,r)$, where $q$ is a finite piece of the Cohen part and each
$r(\delta)$ is an actual finite set of requirements, with membership in $Y_\delta$ forced by the
earlier part. Two of these are compatible exactly when their coordinatewise union is
consistent, and then the union is a condition. Let $(K_n)$ be names for closed nowhere dense sets. There is a
countable set $\Sigma$ of such conditions such that, for every $n$ and basic open $u$, whenever $K_n$ misses some basic
$v\subseteq u$ this is forced for one such $v$ by a member of $\Sigma$ in the generic filter. Choose
$\beta$ not mentioned in $\Sigma$. Suppose $p$ forces $c_\beta\in K_n$, and let $u$ be the part of
$c_\beta$ specified by $p$. In a generic extension containing $p$ find $v\supseteq u$ and
$p'\in\Sigma$ in the filter forcing $K_n\cap[v]=\varnothing$. The union of $p$ and $p'$ is a condition that says no more
about $c_\beta$ than $p$ does. Extend it by $v\subseteq c_\beta$. This contradicts the choice of $p$.
Hence $c_\beta$ lies in no $K_n$.

Lean proves a [version of this](../../lean/TopologyByExample/Forcing/QSetIteration/Model.lean). There $X$ is the set of all
reals of the first model, and the bookkeeping treats a whole class of posets which includes the ones above.

**Without a Souslin tree.** Add stages which force with each Souslin tree. They add no reals, and the Cohen reals
stay nonmeagre. This gives **cell 8, $Q$ S**, also proved in Lean.

### Cohen reals and Souslin trees

Iterate $\omega_2$ times over GCH with finite supports, adding Cohen reals and forcing with each Souslin tree. The first
Cohen reals stay nonmeagre, so all the cardinals are as in cell 8, and there are no Souslin trees.

There is no uncountable $Q$-set either. Suppose $X=\{x_\xi:\xi<\omega_1\}$ is a set of reals at some stage. CH holds there, so
there is an uncountable $A\subseteq\omega_1$ such that a closed set of that stage which contains uncountably many $x_\xi$
with $\xi\in A$ also contains some $x_\xi$ with $\xi\notin A$. This property of $A$ is preserved. Forcing with a Souslin tree adds no closed
sets. If a Cohen name for a closed set contains uncountably many such points, one condition forces this for uncountably many of them,
and the closure of those points is an old closed set. At limits of cofinality $\omega$ one earlier stage decides uncountably many of the points.
In the end $\{x_\xi:\xi\in A\}$ is not a relative $F_\sigma$ subset of $X$: one of the closed sets would contain uncountably many of its points,
and hence some other point of $X$. This is **cell 8, plain S**, and it is
[proved in Lean](../../lean/TopologyByExample/Forcing/SouslinFree/Model.lean).

### Random reals over a restricted Martin's axiom

For cell 9 the ground model must have $\mathfrak b=\aleph_1<\mathfrak d$, so it cannot satisfy $\mathrm{MA}(\aleph_1)$. Over GCH fix a
$<^*$-increasing unbounded family $B$ of length $\omega_1$. Iterate $\omega_2$ times, with finite supports, all ccc posets of size at most $\aleph_1$ which keep $B$
unbounded. The result satisfies Martin's axiom for exactly these posets, and $\mathfrak b=\aleph_1$, $\operatorname{cov}(\mathcal M)=\mathfrak c=\aleph_2$.

Suppose that adding random reals to this model gave a Souslin tree. In the argument for $\mathrm{MA}(\aleph_1)$, a ccc poset $Q$ of finite approximations
yields an uncountable antichain. It is enough to show that $Q$ keeps $B$ unbounded. Give each point of a condition of $Q$ its own rational threshold
for the measure which must remain. Then any $\aleph_1$ conditions have $\aleph_1$ extensions with the following property: for each member $z$ of a
given countable set, if $z$ is compatible with one of the extensions, then it is compatible with all of the original conditions they extend. So the possible values of a
name for a function can be read off in the ground model, and no function dominates $B$. This gives **cell 9, plain S**, and over the model with $\kappa$ a strong limit of cofinality
$\omega_1$ it gives **cell 9, power S**. Both are
[proved in Lean](../../lean/TopologyByExample/Forcing/RandomSouslin/Bounding/Realised.lean).

### Narrow sets

Call a set $Y$ of finite binary sequences *narrow* if for some $k$ it has at most $k$ members of each length. A condition is
a pair $(s,Y)$, where $s$ is a finite sequence of finite binary sequences and $Y$ is narrow. To strengthen it, extend $s$ by
sequences not in $Y$ and enlarge $Y$. The generic sequence $g$ has only finitely many terms which are initial segments of a given
old real, so the old reals become meagre. The first bits of its terms form a Cohen real. So adding such sequences
$\omega_2$ times with finite supports makes $\operatorname{cov}(\mathcal M)$ and $\operatorname{non}(\mathcal M)$ larger than $\aleph_1$.

Fix $s$ and $k$. The sets of width $k$ form a compact space, so a sequence of conditions with these parameters has a cluster point $q$, and
every condition below $q$ is compatible with infinitely many of them. By this argument the iteration keeps two kinds of families
from the earlier stages: the first $\aleph_1$ Cohen reals still witness that $\mathfrak b=\mathfrak s=\aleph_1$, and the sets $A$ of the
last section still show that there is no uncountable $Q$-set. Stages which force with Souslin trees may be included. This gives **cell 7, plain S**.
If the $Q$-set posets are included, the first $\aleph_1$ Cohen reals still witness that $\mathfrak b=\mathfrak s=\aleph_1$. This gives
**cell 7, $Q$ T and $Q$ S**. All three are
[proved in Lean](../../lean/TopologyByExample/Forcing/RandomTreeIteration/QSet.lean).

### The mixed iteration

This gives $\mathfrak t>\aleph_1$ and Souslin's hypothesis without $\mathrm{MA}(\aleph_1)$, and the whole argument is
[proved in Lean](../../lean/TopologyByExample/Forcing/MixedIteration/Model.lean). Start with GCH.

Call $f\colon\omega_1\times\omega\to\omega$ *filling* if for every uncountable $S\subseteq\omega_1$ there are arbitrarily
large $n$ such that every $v<n$ is $f(\xi,n)$ for some $\xi\in S$. The ground model has a filling function by CH.

* If $\mathrm{MA}(\aleph_1)$ holds, no function is filling. Consider the finite sets $F\subseteq\omega_1$ such that for each $n>0$
  some $v<n$ is not of the form $f(\xi,n)$ with $\xi\in F$. They form a ccc poset, and a sufficiently generic filter
  gives an uncountable set which is a counterexample.
* Forcing with a $\sigma$-centred poset keeps $f$ filling, and so does forcing with a Souslin tree, which adds no reals.
* The posets of size $\aleph_1$ which keep $f$ filling can be iterated with finite supports, and the iteration keeps $f$
  filling.

In an iteration of length $\omega_2$ treat all posets of size $\aleph_1$ which keep $f$ filling. Then
$\mathrm{MA}(\sigma\text{-centred})$ holds for $\aleph_1$ dense sets in the end, so $\mathfrak t>\aleph_1$. Every Souslin tree
has been given an uncountable branch, so there are none left. As $f$ is still filling, $\mathrm{MA}(\aleph_1)$ fails.

## The remaining named models

* **Mathias (2B).** Here $\mathfrak h=\aleph_2$, so $\mathfrak s$ and $\mathfrak b$ are large. The
  Laver property gives $\operatorname{cov}(\mathcal M)=\aleph_1$. Borel's conjecture holds by
  [Laver](https://doi.org/10.1007/BF02392416). Ground Souslin trees survive a single step: Mathias
  forcing is a $\sigma$-closed poset followed by a $\sigma$-centred one. For a $\sigma$-closed poset, an
  uncountable antichain in the tree would be traced by a decreasing $\omega_1$-sequence of conditions deciding
  its members, so it would already exist in the ground. Miyamoto's theorem on countable-support
  iterations finishes the argument. All the values in both rows are
  [proved in Lean](../../lean/TopologyByExample/Forcing/Mathias/Realised.lean), by a fusion argument like the ones
  [below](#souslin-trees-under-laver-and-miller-forcing).
* **Laver (6B).** These are models 11 and 11a. Lean proves that a countable-support iteration of
  Laver or Miller forcing keeps every Souslin tree of the ground, by the argument
  [below](#souslin-trees-under-laver-and-miller-forcing).
* **Fischer–Steprāns (3).** Their Theorem 6.5 with $\kappa=\aleph_1$ gives
  $\mathfrak b=\aleph_1<\mathfrak s=\aleph_2$ by a finite-support iteration of length $\omega_2$. Its steps
  add Cohen reals or are $\sigma$-centred, so $\operatorname{cov}(\mathcal M)=\aleph_2$ and a pair of ground
  Souslin trees with ccc product keeps this property. Also $\operatorname{non}(\mathcal M)\ge\mathfrak s$. For $\kappa=\aleph_1$ the induction uses
  only CH at intermediate stages, so the ground may have $2^{\aleph_1}=\aleph_3$. This gives the power row.
  Lean proves [both rows](../../lean/TopologyByExample/Forcing/CanjarIteration/Realised.lean), with a direct construction
  under CH of the ultrafilters used.
* **Hechler (5).** The finite-support iteration of Hechler forcing of length $\omega_2$ has
  $\operatorname{add}(\mathcal M)=\aleph_2$, and $\mathfrak s=\aleph_1$ by Baumgartner and Dordal. The posets
  are $\sigma$-centred and Suslin, so the third method removes $Q$-sets. Lean proves both rows
  [completely](../../lean/TopologyByExample/Forcing/HechlerIteration/Model.lean).
* **Iterated random forcing (7).** These are models A and A1.
* **Miller (10).** These are models 13 and 13a. Here too a ground Souslin tree survives.
* **Sacks (12P).** Model B has the partition by Theorems 6.6 and 7.6 of the same paper. The first note left
  this blank.

### Souslin trees under Laver and Miller forcing

Let $S$ be a Souslin tree and $D$ a dense set of pairs $(q,x)$, where $q$ is a condition and $x\in S$. Suppose
that $D$ is closed under extending $x$. Given a condition $p$, a fusion level $n$ and a node $x_0$, we want an
$x\ge x_0$ and a $q\le_np$ such that the conditions $c$ with $(c,x)\in D$ are predense below $q$. Such a $q$ can be
improved by the usual fusion argument to make countably many of these $c$ enough. An iteration of any length up to $\omega_2$
then keeps $S$ Souslin, by induction on its length.

A Souslin tree is $\omega$-distributive. So for countably many upward closed subsets of $S$, some
$x\ge x_0$ settles all of them: either $x$ is in the subset, or no extension of $x$ is.

* **Miller forcing.** There are countably many cones of $p$ in which a stronger tree may be chosen freely at level $n$.
  In each cone the nodes $x$ paired in $D$ with some tree form a dense upward closed set. Take $x$ in all of
  these sets and graft the trees together.
* **Laver forcing.** For a node $t$ of $p$ let $W_t$ be the set of $x$ such that some tree below $p$ with stem $t$ has the
  conditions paired with $x$ predense below it. Let $x$ settle all the sets $W_t$. If $x\notin W_t$ then $x\notin W_u$ for all but
  finitely many successors $u$ of $t$ in $p$, since otherwise the trees for the successors could be joined. So if $x\notin W_t$ for a node $t$ past the stem,
  there is a tree $r\le p$ with stem $t$ such that $x\notin W_u$ for every node $u$ of $r$ past $t$. Take $(q,y)\in D$ with
  $q\le r$ and $y\ge x$, and let $u$ be the stem of $q$. Then $y\in W_u$, contradicting the choice of $x$. So $x$ lies in every
  $W_t$, and finitely many trees with the stems needed at level $n$ can be joined.

### A Hechler real which avoids some branches

This is a variant of a poset of Dow, used by [Brendle](https://cambridge.org/core/journals/canadian-mathematical-bulletin/article/dows-principle-and-qsets/E71FF3E112AD4F4A77557CB3CA35BF94)
to obtain $Q$-sets. Let $A\subseteq X\subseteq2^\omega$, and code finite binary sequences by numbers. Let $b_x$ be the set of
codes of initial segments of $x$. Call $c\subseteq\omega$ *small* if every infinite subset of $c$ meets some $b_x$
with $x\in A$ in an infinite set. A condition is a pair $(s,f)$, where $s$ is a finite sequence of numbers and $f$ assigns a
small set to each finite sequence. An extension of $s$ must choose each next value outside the set assigned to the sequence so far. The set of values of
the generic sequence has finite intersection with $b_x$ for $x\in A$ and infinite intersection with $b_x$ for $x\in X\setminus A$. So $X\setminus A$ becomes a relative
$G_\delta$. When $A$ is empty this is Hechler forcing.

Conditions with the same first coordinate are compatible, and the argument for Hechler forcing shows that these posets preserve sets $a_\xi$
of which all late ones split any given infinite set. Iterate them with Hechler forcing over GCH, with finite supports, until each subset of one set $X$ of
size $\aleph_1$ has been treated. This gives **cell 5, $Q$ T**. A Souslin tree has countable traces, so stages which force with Souslin
trees also preserve the sets $a_\xi$, and adding them gives **cell 5, $Q$ S**. Both are
[proved in Lean](../../lean/TopologyByExample/Forcing/HechlerQSet/Realised.lean).

### Destroying partitions

[Miller's posets](https://doi.org/10.1017/jsl.2022.68) destroy a partition of $2^\omega$ into $\aleph_1$ closed sets. A
condition is a perfect set in which every piece is nowhere dense. The new real is in no piece. The posets have the Sacks property and
keep Souslin trees, so over a model of diamond a countable-support iteration of length $\omega_2$ gives $\mathfrak d=\operatorname{non}(\mathcal M)=\aleph_1$, no
partition, and two Souslin trees with ccc product.

To remove uncountable $Q$-sets we force with one of the trees $S$. This might add a partition, so the iteration must do more. Call a family of
$\aleph_1$ closed sets *point-countable* if every point is in only countably many. The same posets treat any point-countable family whose members are
all nowhere dense in some perfect set $F$: they add a point of $F$ outside all of them. Let $S$ add a partition. The sets which some $s\in S$ forces to be
a piece form a point-countable family, since $S$ is ccc. Remove from $2^\omega$ all basic open sets which are covered by countably many of
them. In what is left, each of them is nowhere dense. So some old point is in none of them, which is a contradiction. This gives **cell 12, plain T**, and it is
[proved in Lean](../../lean/TopologyByExample/Forcing/PartitionForcing/Model.lean).

For cell 11 we alternate these posets with *wide trees*: trees of finite sequences $s$ with $s(n)\le n$ in which the number of successors of a
node tends to infinity with its level. The generic sequence is eventually different from each old sequence with the same bound, so the old reals
become meagre. The poset is proper, $\omega^\omega$-bounding and keeps Souslin trees, so $\mathfrak d=\aleph_1<\operatorname{non}(\mathcal M)$ at the end.
The last step is the same as before. This gives **cell 11, plain T**, and it is
[proved in Lean](../../lean/TopologyByExample/Forcing/PartitionForcing/Different/Model.lean).

### Splitting reals and $Q$-sets with $\mathfrak b=\aleph_1$

For cell 3 with a $Q$-set we iterate, with finite supports, the $Q$-set posets for sets $Y\subseteq X$, countable posets, and
Mathias–Prikry posets for ultrafilters built under CH. The last kind makes $\mathfrak s>\aleph_1$. An increasing unbounded family $B$ of length
$\omega_1$ must survive, so $X$ cannot be the set of all reals of the ground model $M$. For let $Y=X\setminus C$, with $C$ countable and dense. The $Q$-set poset covers
$Y$ by countably many compact sets which miss $C$, and this gives a function dominating all functions in $M$. Instead let $M=M_0[g]$, with $g$ a
sequence of $\omega_1$ Cohen reals, and let $X$ be the set of reals of $M_0$.

The property preserved is that $B$ is *unbounded with labels*. A condition of the $Q$-set posets mentions finitely many points of $X$. So a name
for a function gives a family of relations, indexed by finite sets of points, which are the labels. One member of $B$ must escape all of these
relations which are total. The ultrafilters are built by a recursion of length $\omega_1$ which treats each name once.
Here compactness of the set of finite partitions of $\omega$ shows that a single promise deals with all labels at once. This gives **cell 3, $Q$ T**, and with stages forcing with
Souslin trees it gives **cell 3, $Q$ S**. Both are
[proved in Lean](../../lean/TopologyByExample/Forcing/CanjarQSet/Model.lean).

### Splitting reals which keep a tower

For cell 1 with a $Q$-set we need $\mathfrak s,\mathfrak b,\operatorname{cov}(\mathcal M)>\aleph_1$ but $\mathfrak t=\aleph_1$, as $\mathfrak t>\aleph_1$ gives another row.
Fix a tower $T_\xi$, $\xi<\omega_1$, in a model of GCH. We add to the posets for cell 5 with a $Q$-set the Laver–Prikry posets for
ultrafilters $U$. A condition is a finite sequence of numbers and an assignment of sets in the dual ideal of $U$ to finite sequences, and each new value must avoid the set assigned
to the sequence so far. The range of the generic sequence is almost contained in each member of $U$, so it is not split by old sets.

Under CH choose $U$ such that for every $h:\omega\to\omega$ there is a member of $U$ on which $h$ is constant, or which $h$ maps into
$\omega\setminus T_\xi$ for some $\xi$. If the $T_\xi$ form a tower at a stage, then a recursion of length $\omega_1$ gives such a $U$. The argument for
the avoiding posets, with this property in place of the ideal of small sets, shows that no new infinite set is almost contained in all $T_\xi$. So they still form a tower.
The other posets keep it as well. This gives **cell 1, $Q$ T**, and with stages forcing with Souslin trees it gives **cell 1, $Q$ S**. Both are
[proved in Lean](../../lean/TopologyByExample/Forcing/TowerQSet/Realised.lean).

### Coding a $Q$-set with small $\mathfrak d$

This follows [Judah and Shelah](https://shelah.logic.at/files/95365/336.pdf). Under CH there is a sequence $B_i$, $i<\omega_1$, of infinite subsets of $\omega$,
decreasing modulo finite sets, whose gaps eventually outgrow any given function. Put $A_i=B_i\setminus B_{i+1}$. For $Y\subseteq\omega_1$ a condition is a partial function
$\omega\to2$, undefined on almost all of some $B_i$, which on each $A_j$, $j<i$, is almost constant with value $1$ if $j\in Y$ and $0$ if not. The
generic function makes $\{A_i:i\in Y\}$ a relative $F_\sigma$ in $\{A_i:i<\omega_1\}$. The poset is proper, has the Sacks property and keeps Souslin trees. We iterate these
posets and the partition posets with countable supports, and treat every $Y$ and every point-countable family. In the result $\{A_i:i<\omega_1\}$ is a $Q$-set,
$\mathfrak d=\operatorname{non}(\mathcal M)=\aleph_1$, a Souslin tree of the ground model survives, and there is no partition. This gives **cell 12, $Q$ T**, and it is
[proved in Lean](../../lean/TopologyByExample/Forcing/BoundedQSet/Realised.lean).

If wide trees are used at the remaining stages, the old reals become meagre again and again, and all posets are still $\omega^\omega$-bounding. The sequence $B_i$
keeps its property, as every new function is dominated by an old one. This gives **cell 11, $Q$ T**, also
[proved in Lean](../../lean/TopologyByExample/Forcing/BoundedQSet/Uniformity.lean).

Souslin trees can also be used as posets at some of the stages, one at a time. They add no reals, and each is destroyed by its own generic branch. This gives
**cells 11 and 12, $Q$ S**, [proved in Lean](../../lean/TopologyByExample/Forcing/BoundedQSet/SouslinFree.lean).

### A partition which survives the coding

For cell 12P the $Q$-set posets have to be iterated without destroying some partition of $2^\omega$ into $\aleph_1$ closed sets. Assume $\diamondsuit$ in the first model, and
build the partition together with the sequence $B_i$. At a limit $\delta<\omega_1$ let $b(1),b(2),\dots$ enumerate $\delta$. The model guessed at $\delta$ provides
countably many functions $\Phi$ on finite sequences of pairs. Choose $h_1<z_1<h_2<z_2<\cdots$ so that each of these functions is at most $h_{n+1}$ at the sequence
$(b(1),z_0),\dots,(b(n+1),z_n)$, for almost all $n$. Put $B_\delta=\{z_n:n<\omega\}$.

Let $e_n(x)$ be the least $l$ for which $x\restriction l$ shows that $x$ is not in the closed set numbered $b(n+1)$. The new closed sets describe the points $x$ in none
of the earlier sets with $e_n(x)\leq h_{n+1}$ for almost all $n$, one for each list of finitely many exceptions with their values. They are pairwise disjoint, and disjoint from the earlier ones. If a real $x$ of an extension is in none of the
earlier sets, then the function $\Phi$ which gives $e(x,\cdot)$ is bounded in this way at some $\delta$, provided the extension preserves the guessing. So $x$ is in a new set.

The property preserved is that every function $\Phi$ computed from a new real is bounded at $\delta$ for suitable countable models. The coding posets preserve it, because the numbers $z_n$ are chosen after the bounds
$h_n$, so they can be kept outside the domain of the condition. Posets which add no reals, such as Souslin trees, preserve it too, and so do countable supports. This gives
**cell 12P with a $Q$-set**, with and without a Souslin tree, [proved in Lean](../../lean/TopologyByExample/Forcing/PartitionQSet/Realised.lean).

Posets with a suitable fusion, such as Sacks forcing and the wide trees, also preserve the property. If wide trees are used at some of the stages, then $\operatorname{non}(\mathcal M)>\aleph_1$.
This gives **cell 11P with a $Q$-set**, with and without a Souslin tree, [proved in Lean](../../lean/TopologyByExample/Forcing/PartitionQSet/Uniformity.lean).

The same partition can be used without a $Q$-set. The poset $R$ adds no reals, so it preserves the property. Alternating $R$ with Sacks forcing gives **cell 12P, power S and plain S**,
[proved in Lean](../../lean/TopologyByExample/Forcing/PartitionTight/SouslinFree.lean), and alternating it with the wide trees gives **cell 11P, power S and plain S**,
[proved in Lean](../../lean/TopologyByExample/Forcing/PartitionTight/SouslinFreeWide.lean).

### Trees with large norms

For a $Q$-set with $\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak d$ the coding must add no Cohen real. In a model $M$ of GCH choose a fast sequence $k_j$ and finite
families $\Omega_j$ of subsets of $2^{k_j}$, in which every pattern of values on a few points is realised by many members. Choose distinct $x_\xi\in2^\omega$ for
$\xi<\omega_1$ such that for each small slalom $S$ of $M$, all but countably many $x_\xi$ satisfy $x_\xi\restriction k_j\notin S(j)$ for almost all $j$.

For $Y\subseteq\omega_1$, a condition of the poset $Q_Y$ is a finitely branching tree of sequences $(D_0,\dots,D_{j-1})$ with $D_i\in\Omega_i$. The successors of a node must
realise all patterns on more and more points, outside a small set of points whose values are already determined. For each $\xi$, at almost all levels, if the value at
$x_\xi\restriction k_j$ is determined, it must be 1 if $\xi\in Y$ and 0 otherwise. The generic sequence satisfies $x_\xi\restriction k_j\in D_j$ for almost all $j$
if $\xi\in Y$, and for only finitely many $j$ otherwise. So after countably supported iteration $\{x_\xi:\xi<\omega_1\}$ is a $Q$-set.

A colouring of the successors with few colours has a colour which still realises all patterns after a few more values have been determined. It follows that $Q_Y$ is proper and
bounding, preserves Souslin trees, and that each new function below a suitable bound lies in a small slalom of $M$. Countable supports preserve the last property. It gives $\operatorname{cov}(\mathcal M)=\aleph_1$
and keeps the choice of the $x_\xi$ good, so the next $Q_Y$ can be used.

* The poset $Q_Y$ also makes the old reals meagre. Alternating it with Miller forcing, which makes $\mathfrak d$ large and keeps the same localization property, gives **cell 9 with a $Q$-set**, [proved in Lean](../../lean/TopologyByExample/Forcing/CreatureModel/Final.lean).
* For cell 2B, dominating reals are needed. Alternate with Mathias forcing below a tower $T_\alpha$, $\alpha<\omega_2$, of generic sets, and let the trees branch only at the levels in the current
  $T_\alpha$. The bounds at later stages are then given by the elements of $T_\alpha$, and the argument for Borel's conjecture in the Mathias model still works. This gives
  **cell 2B with a $Q$-set**, [proved in Lean](../../lean/TopologyByExample/Forcing/CreatureTower/Final.lean).

In both cases a Souslin tree of $M$ survives. If Souslin trees are also used as iterands, none is left at the end.

### Good families of finite sets

In cell 4 with a $Q$-set we alternate $Q_Y$ with a poset which adds a set not split by any set of the model. This poset must not add Cohen reals, must keep the old functions unbounded, and must
have the same localization property as $Q_Y$. The norm of a finite family of finite subsets of $\omega$ is defined by recursion. If the norm is large, and the points of the sets and the sets themselves are coloured, there is a subfamily of
norm only one smaller on which all colours are constant. For a sequence of colourings with a rapidly growing number of colours, the subfamily shows only a few of the colours of each. A family is *good* if it contains finite
families of arbitrarily large norm arbitrarily far out.

A condition is a good family $Z$ with a tree of finite sets, in which each node can be continued into almost all members of $Z$. The generic set is not split, since one side of any partition of $\omega$ contains a good family.
For every name of a function there is one function $g$ of the model, such that for every infinite set $A$ some extension of the condition bounds the name by $g$ at infinitely many elements of $A$. So the functions of
the first model remain unbounded in countable support iterations, and $\mathfrak b=\aleph_1$. The poset is proper and preserves Souslin trees. This gives **cell 4 with a $Q$-set**, with and without
a Souslin tree, [proved in Lean](../../lean/TopologyByExample/Forcing/FiniteNorm/Instance.lean).

### Big families of finite sets

For cell 4 we want $\mathfrak s>\aleph_1$ and $\mathfrak b=\operatorname{cov}(\mathcal M)=\aleph_1$. Call a family $Z$ of nonempty finite subsets of $\omega$ *big* if for
each finite colouring of $\omega$ it has members with arbitrarily large minimum on which the colouring is constant. A condition is a
pair $(Z,S)$, where $Z$ is big and $S$ is a tree of finite sets ordered by end-extension, with a stem. For each $s\in S$ and each $z\in Z$ above $s$ some nonempty $x\subseteq z$ must
satisfy $s\cup x\in S$. In a stronger condition $S$ is smaller, and each member of the new family contains a member of the old one. The union of the
stems is a new set which no old set splits.

The poset is proper, keeps Souslin trees and preserves $P$-points. An iteration of length $\omega_2$ with countable supports over CH then keeps a
$P$-point with a base of size $\aleph_1$, so $\mathfrak b$ and $\operatorname{cov}(\mathcal M)$ stay $\aleph_1$, while $\mathfrak s$ becomes $\aleph_2$. This gives **cell 4, power T**, and
**plain T** by the collapse below. The method is close to the models of $\mathfrak u<\mathfrak s$ of Blass and Shelah and of
[Guzmán and Kalajdzievski](https://arxiv.org/abs/2012.02306). Both rows are
[proved in Lean](../../lean/TopologyByExample/Forcing/FilterMiller/Realised.lean).

### Coding with small slaloms of the ground model

For cell 10 with a $Q$-set we need $\mathfrak d>\aleph_1$ and $\operatorname{non}(\mathcal M)=\aleph_1$. Assume CH in the ground model $V$, and let $k_j=j^2$. A *small slalom* is a sequence $S\in V$ of sets $S(j)\subseteq 2^{k_j}$ with
$\sum_j|S(j)|2^{-k_j}<\infty$. Choose $X=\{x_\alpha:\alpha<\omega_1\}$ in $V$ such that $x_\alpha$ is random over the model of the earlier points, so that $x_\alpha\restriction k_j\in S(j)$ for only finitely many $j$ if $S$ is an earlier small slalom.

For $Y\subseteq X$ a condition is a tree of finite sequences $s$ with $s(j)\in2^{k_j}$. Some nodes have one successor. The others omit only a part of $2^{k_j}$ whose measure tends to $0$ along the tree, and every branch passes through infinitely many of them. The
single successors and the omitted points of level $j$ all lie in $S(j)$, for one small slalom $S$. If $x\in Y$, then $x\restriction k_j$ is omitted for only finitely many $j$, and if $x\in X\setminus Y$, it is a single successor for only finitely many $j$. The generic
sequence $f$ then satisfies $f(j)=x\restriction k_j$ for infinitely many $j$ if $x\in Y$, and for only finitely many $j$ if $x\in X\setminus Y$. So $Y$ is a $G_\delta$ set in $X$. Conditions are ordered by inclusion, and the poset is alternated with Miller forcing.

Let $N$ be a countable elementary submodel. We keep a pair $(y,S)$ of the ground model such that $y$ is random over $N[G]$, and such that every sequence in $N[G][y]$ of small slaloms $T^i\in V$ of weight at most $2^{-i}$ has infinitely many $T^i$ contained in $S$. Miller forcing, the coding poset and
Souslin trees each preserve this for suitable generic conditions, and so do countable support iterations. The slaloms $S$ of the ground model give a set of $\aleph_1$ reals which is not meagre, so $\operatorname{non}(\mathcal M)=\aleph_1$. The points $y$ show that the old reals are not null, so
$\operatorname{cov}(\mathcal M)=\aleph_1$. Every subset of $X$ is coded at some stage, and Miller forcing gives $\mathfrak d=\aleph_2$. This gives **cell 10 with a $Q$-set**. If one Souslin tree of the ground model is kept, there is a Souslin tree in the last model, and if Souslin trees are used as iterands there are none
([proved in Lean](../../lean/TopologyByExample/Forcing/RandomGuess/Final.lean)).

### Measured creatures and Borel's conjecture

For cell 6B with a $Q$-set we alternate Laver forcing with the coding posets of cells 2B and 9, but we also need $\mathfrak s=\aleph_1$. Assume CH in the ground model. A label of level $j$ is a subset of $2^{k_j}$. We now take only labels
which contain nearly the expected proportion of the sets with any prescribed trace on few points. A creature is a set of labels which has positive density among those with a prescribed trace, and its norm measures this density. So a subset of a creature with a fixed proportion of its labels contains a creature
with a norm smaller by one. The coding of $Q$-sets, properness, and $\operatorname{cov}(\mathcal M)=\aleph_1$ are as before.

**Random reals.** For a countable elementary submodel $N$ we keep a pair $(a,S)$ of the ground model such that $a$ is random over $N[G]$, and such that $F(a)(j)\subseteq S(j)$ for almost all $j$ whenever $F\in N[G]$ assigns narrow sets to reals continuously. The uniform measures on the
creatures give a measure on the branches of a condition. By Fubini's theorem most branches avoid a given null set of pairs at $a$, and a condition can be thinned to such branches. Laver forcing has no such measure, but the values of a name along a Laver tree have limits, and the same is
proved with these. In the last model the old reals are not null, so $\operatorname{non}(\mathcal N)=\aleph_1$ and $\mathfrak s=\aleph_1$.

**Borel's conjecture.** Let $Z$ be a set of $\aleph_1$ reals of an intermediate model, and let $l$ be the next Laver real. For each sequence of sets $S(j)\subseteq 2^{l(j)}$ in the extension by $l$ with $|S(j)|\leq2^{k_j^q}$ and $q<1$, all but countably many
$x\in Z$ satisfy $x\restriction l(j)\notin S(j)$ for almost all $j$. The later iterands preserve this for *one* point $x$ and a submodel $N$, again by measure, because a probability on $2^{l(j)}$ has few points of large mass. So no sequence of strings of lengths $l(j)$ in the last model
meets every point of $Z$, and $Z$ does not have strong measure zero.

This gives **cell 6B with a $Q$-set**, with a Souslin tree if one of the ground model is kept, and without Souslin trees if they are used as iterands
([proved in Lean](../../lean/TopologyByExample/Forcing/MeasuredModel/Final.lean)).

### Destroying all Souslin trees at once

If $2^{\aleph_1}>\aleph_2$ then a model of CH may have more than $\aleph_2$ Souslin trees, so an iteration of length $\omega_2$ cannot destroy them one at a
time. We use a single proper poset $R$ which destroys all of them. A *node* is a pair $(T,x)$ with $T$ a Souslin tree and $x\in T$. Two nodes are
related if they belong to the same tree and are comparable in it. A condition is a countable set $a$ of pairwise unrelated
nodes with a countable set of promises. A promise is a family of finite sets of nodes, in which each member has extensions at all higher
levels. The condition must leave room for it: at some level above $a$ it has members which avoid any given finite set and are unrelated
to the nodes in $a$. Each tree with a node in $a$ must be covered by a promise. The order is reverse inclusion.

The generic set contains an uncountable antichain of each Souslin tree of the model. Given a countable elementary submodel $K$ and
$\delta=K\cap\omega_1$, a generic sequence of conditions in $K$ can avoid countably many given branches of length $\delta$, and then it has a lower
bound. So $R$ is proper and adds no reals. For isomorphic $K_1$, $K_2$ one lower bound serves both sequences. By Shelah's argument, a
countable-support iteration of length $\omega_2$ over CH, in which $R$ alternates with proper posets satisfying the same isomorphism condition,
has the $\aleph_2$-chain condition. If the other posets add reals then $\mathfrak c=\aleph_2$ in the end. There are no Souslin trees, and $2^{\aleph_1}$ is still larger
than $\aleph_2$ if it was at the start.

Take Cohen forcing for the other posets. A nonmeagre set of reals stays nonmeagre, both for Cohen forcing and for $R$, and this is preserved by
countable supports. This gives **cell 8, power S**, which is
[proved in Lean](../../lean/TopologyByExample/Forcing/ProperModels/CohenModel.lean).

If $R$ is iterated alone, with countable supports and length $\omega_2$ over a model of CH, then no new countable sets of old elements appear, so CH
still holds. The proof takes a countable elementary submodel $K$ and an increasing sequence of larger models. By induction on the stages, a filter generic over $K$ has an
extension to each later stage that works for all lower bounds of the filter which are generic for the larger models. This gives **CH with Souslin's hypothesis**, a theorem of Jensen,
[proved in Lean](../../lean/TopologyByExample/Forcing/NoNewReals/Main.lean).

Other posets give other cells, and by the collapse below each power row also gives the plain row.

* Mathias reals at some stages and Cohen reals at others make all five cardinals larger than $\aleph_1$. This is **cell 1, power S**.
* Mathias forcing alone gives **cell 2B, power S and plain S**. The Laver property holds between any two stages of the
  iteration: it holds for Mathias forcing, holds trivially for $R$, and is preserved by countable supports. So $\operatorname{cov}(\mathcal M)=\aleph_1$, and
  Borel's conjecture holds by the usual argument.
* Miller forcing gives **cell 10, power S and plain S**. Here a nonmeagre set of size $\aleph_1$ is preserved, and the Laver property again gives
  $\operatorname{cov}(\mathcal M)=\aleph_1$.

* The poset with big families of the last section gives **cell 4, power S and plain S**. Each $P$-point of the ground model still generates an
  ultrafilter, since this holds for the poset, holds trivially for $R$, and is preserved by countable supports.

* Laver forcing gives **cell 6B, power S and plain S**, and Hechler forcing gives **cell 5, power S**. Here $\mathfrak s=\aleph_1$: a
  sequence of $\aleph_1$ sets of the ground model, whose late members split any given set, keeps this property at each step and at limits.
* The poset with narrow sets gives **cell 7, power S**. The preservation argument must be changed: for a new set $H$ of numbers, the poset may
  force the generic sequence to avoid $H$, even if $H$ meets every infinite set of the ground model. So we use only sets $H$ of intervals on which a given old set is
  constant, which are closed under shrinking the intervals.

* The poset with big families of finite sets, alternated with Cohen forcing, gives **cell 3, power S and plain S**. It does not preserve
  every table of the ground model, but it preserves the regions below the graphs of functions. So the old functions remain unbounded, and $\mathfrak b=\aleph_1$.

These are also
[proved in Lean](../../lean/TopologyByExample/Forcing/Universe/RealisedSouslinFree.lean).

### Lowering the power of $\aleph_1$

Suppose that $\mathfrak c=\aleph_2<2^{\aleph_1}$. Force with the partial functions of size at most $\aleph_1$ from $\omega_2$ to the power
set of $\omega_1$. No new sequences of length $\omega_1$ are added, and $2^{\aleph_1}=\aleph_2=\mathfrak c$ afterwards. All thirteen
properties except $2^{\aleph_1}>\mathfrak c$ depend only on sets of size $\aleph_1$ of reals and countable ordinals, so they do not change. In particular
there is still no uncountable $Q$-set. So **every power row with $\mathfrak c=\aleph_2$ gives the plain row** of the same cell, with or without a
Souslin tree. This is [proved in Lean](../../lean/TopologyByExample/Forcing/PowerCollapse/Realised.lean).

### No partition into $\aleph_1$ closed sets when $2^{\aleph_1}>\mathfrak c$

An iteration of length $\omega_2$ cannot list $2^{\aleph_1}>\aleph_2$ partitions. Instead, one poset deals with all of them. A condition is a pair
$(T,F)$ of a perfect tree and a set $F$ of closed sets, none of which contains the branches of $T$ through any node, and the generic branch
avoids every member of $F$. Suppose the last model had a partition into $\aleph_1$ closed sets. By the $\aleph_2$-chain condition the whole
partition lies in an intermediate model. Remove from the space the open sets covered by countably many pieces. A perfect set $T$ remains, and no
piece contains a nonempty open part of it. So $T$ with the whole partition is a condition at each later stage, and by density the generic
filter uses such a condition at some stage. The point added there lies in no piece, a contradiction.

The poset has the Sacks property and it preserves Souslin trees. So a countable support iteration gives **cell 12, power T**
([proved in Lean](../../lean/TopologyByExample/Forcing/PartitionPromise/Model.lean)). Alternating with $R$ gives **cell 12, power S and plain S**
([proved in Lean](../../lean/TopologyByExample/Forcing/PartitionPromise/SouslinFree.lean)). If wide trees are used at some of the stages, the
old reals become meagre and $\mathfrak d$ is still $\aleph_1$. This gives **cell 11, power T, power S and plain S**
([proved in Lean](../../lean/TopologyByExample/Forcing/PartitionPromise/Uniformity.lean)).

## Eight models for cells 2 and 6

The [four Lean theorems](../../lean/TopologyByExample/Forcing/CaptureModels/Trees.lean)
cover 2 power T, 2 plain T, 2 $Q$ T and 6 $Q$ T.
The [formalisation notes](eight-models/lean.md) detail the remaining work for S.
The [constructions and arguments](eight-models/README.md) give an uncountable
strong measure zero set $U$ with $\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b$.
One can have an uncountable $Q$-set at the same time, even with
$\mathfrak s>\aleph_1$ and either value of Souslin's hypothesis.

At a capture step an ultrafilter tree adds a dominating real and covers $U$
at a prescribed speed. The same ultrafilter at every node gives an unsplit
real. [Coherent choices on countable supports](eight-models/supports.md)
keep the countable chain condition and place each new word in a narrow
ground list eventually. This gives the small category cover. To keep
$\mathfrak s=\aleph_1$ instead, use different ultrafilters at the nodes
and [preserve a family of signs](eight-models/transfer.md). In the
presence of a Souslin tree one can also pass from 2 $Q$ T to 6 $Q$ T
by adding [one random real](eight-models/one-random.md).

For a $Q$-set use a second family of points and
[finite sign tables](eight-models/coding.md) to code its subsets.
To obtain Souslin's hypothesis in these models one can handle trees
[one at a time](eight-models/extensions.md#choosing-a-step).
When $2^{\aleph_1}>\mathfrak c$, the [mixed iteration](eight-models/towers.md)
handles many at once. The same collapse as above gives the plain assignments.

### Constraints on possible constructions

See also [Strong measure zero in cells 2 and 6](open-cell-obstructions.md).
The union of the countable sections of a closed relation over a strong measure zero
set of size $\aleph_1$ can meet a $Q$-set only countably in these cells. The note
gives the Lean results and explains why one forcing that preserves capture and adds
an unsplit real also adds a Cohen real. A separate argument rules out
[sparse predictions](open-cell-obstructions.md#sparse-predictions-after-a-mathias-or-laver-step)
with freely chosen lists at infinitely many levels after a Mathias or Laver step.

The theorems marked *Lean* are proved in [`OpenCells.lean`](../../lean/TopologyByExample/Forcing/Universe/OpenCells.lean). The rest of this
section describes attempts at forcing constructions. It rests on paper arguments, which a second reader has checked, but not on Lean proofs.

**Unions of small sets of reals** (*Lean*: `not_isQSet_of_increasing_union`). Suppose the reals are an increasing union of proper subsets $R_\xi$, $\xi<\omega_1$, each closed under finite joins and arithmetical definability. Then **there is no uncountable $Q$-set**. For let $x_\alpha$,
$\alpha<\omega_1$, be distinct reals, and let $b_\xi$ code the sequence of the $x_{\omega\xi+n}$. Choose $\zeta(\xi)\geq\xi$ with $b_\xi\in R_{\zeta(\xi)}$ and a real
$r_\xi\notin R_{\zeta(\xi)}$, and let $Y$ contain $x_{\omega\xi+n}$ if and only if $r_\xi(n)=1$. If $d$ codes an $F_\sigma$ set whose trace is $Y$, take $\xi$ with $d\in R_\xi$. Then $r_\xi$ is arithmetical in
$d$ and $b_\xi$, so it is in $R_{\zeta(\xi)}$, a contradiction. So $\aleph_1$ random reals over a model of Martin's axiom, which give the other rows of cell 6, cannot give the $Q$ rows of cells 2 and 6.

**Cell 2 from a model with large $\mathfrak b$ and $\mathfrak s$.** One may try to extend a model of $\mathfrak b,\mathfrak s>\aleph_1$ by $\aleph_1$ reals $x_\xi$ which make
$\operatorname{cov}(\mathcal M)=\aleph_1$ but split no more than the old reals. If the last forcing is built together
with an iteration, and does not change at a stage which adds a Cohen real $z$, then $z$ is still Cohen over the model with all the $x_\xi$. If this happens cofinally often, then
$\operatorname{cov}(\mathcal M)>\aleph_1$. Random reals do not help either, because $\aleph_1$ of them make $\mathfrak s=\aleph_1$.

In the rest of this section $\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b$, and $X'$ is an uncountable set of strong measure zero. A *guess* of $X'$ is a sequence of strings $s_i$ such that every point of $X'$ extends infinitely
many of them, and $X'$ is *captured* along $f$ if there are sets $S_n$ of at most $n$ strings of length $f(n)$ such that for every $u\in X'$ we have $u\restriction f(n)\in S_n$ for almost all $n$.

**Such sets are thin** (*Lean*: `IsStrongMeasureZero.isSigmaScattered`). Let $f$ be increasing. Call a set $Y$ *fat* if some initial segment $v$ of a member of $Y$ has this property: every initial segment $w\supseteq v$ of a member of $Y$ has two extensions of length
$f(|w|)$ which are initial segments of members of $Y$. If $\operatorname{cov}(\mathcal M)<\mathfrak b$ and $|X'|<\mathfrak b$, then $X'$ is covered by countably many closed sets $K_n$ such that no
$X'\cap K_n$ has a fat subset. Otherwise, counting how often a member of $X'$ meets a fast guess gives a function which agrees infinitely often with every member of a family that witnesses $\operatorname{cov}(\mathcal M)$. This does not refute
the cells: in the model with $\aleph_1$ random reals over Martin's axiom, the old sets of size $\aleph_1$ are captured along every function.

**A joint condition** (*Lean*: `measure_limsup_strongMeasureZero_eq_zero`). Let $Z$ be a set of fewer than $\mathfrak b$ reals, and for every $u$ let $C_j(u)$ be clopen of measure at most $2^{-j}$ and depend on finitely many bits of $u$. Then the set of $z\in Z$ which, for some $u\in X'$, lie in $C_j(u)$ for
infinitely many $j$ is null. For each such $z$ choose $u_z$ and the infinite set $D_z$ of these $j$. There is an interval partition $(I_i)$ such that each $D_z$ meets almost all $I_i$. Let $f(i)$ bits of $u$ determine $C_j(u)$ for $j\in I_i$, and take a guess with $|s_i|=f(i)$. Then each $z$ is
in infinitely many of the sets $\bigcup_{j\in I_i}C_j(s_i)$, whose measures have a finite sum. There is a similar statement for the narrow sets used in the coding of $Q$-sets. Both follow from `exists_diagonal_guess` in the same file. So if the $Q$-set $X$ comes from the coding forcings used for the other cells, $X$ has to be generic over $X'$, and not conversely.

**Iterations.** Consider an iteration which adds dominating reals and codes all subsets of a set $X$ of size $\aleph_1$ with the coding forcing of cells 2B and 9.

* Laver forcing alone, or followed by guesses which treat the points of $X'$ uniformly in pairs, does not work. Such guesses at fast enough speeds, repeated cofinally often after Laver steps, make $\operatorname{cov}(\mathcal M)=\aleph_2$.
* The coding must not come too early. Suppose that, for disjoint blocks $B_j$ of $k_j$ levels each, every narrow sequence of sets is avoided on infinitely many whole blocks by some point of $X'$. After one step of the coding forcing, no
  extension that preserves $\omega_1$ has $\mathfrak b>\aleph_1$, $X'$ of strong measure zero, and $X$ still avoiding narrow sets. If $X'$ is captured along every function first, then the coding step keeps the joint condition for continuous functions.
* Creature posets with measures do not capture $X'$ in the following case: the labels are functions, the legal values are inherited by subcreatures, few points are fixed, and every subset of large measure of a creature contains a creature. A condition can then force $X'$ to be captured
  only if the model already captures it.
* The obstruction is not general. Let the inner model satisfy Martin's axiom, and let the points of $X$ carry distinct old points on a thin set of places and random reals elsewhere. Then ccc steps add dominating reals, capture $X'$, and code every subset of
  $X$ indexed by a set of the inner model, while $X$ still avoids narrow sets. But this $X$ is not a $Q$-set. Codes for all its subsets would compute points of $X$ from other points of $X$, and this method gives no such codes.

**A stronger requirement** on such an iteration over models of CH would
be to capture $X'$ along every function of the extension at each step,
while adding a dominating real and keeping $X$ away from narrow sets,
and to preserve this through limits with countable supports. The
[eight constructions](eight-models/README.md#choosing-the-steps) only
need a later capture step for each earlier speed. The properties
preserved at every cut concern Borel relations and lists on finite
powers of $U$.

## How far each source was checked

* **Read for the statements used**: Fischer–Steprāns, Fischer–Schembecker, Guzmán–Kalajdzievski (Section 5), the paper of
  Cruz-Chapital, Fischer, Guzmán and Šupina on partition forcing (introduction), Judah–Shelah on $Q$-sets
  (introduction), Miller on MAD $Q$-sets, Moore–Hrušák–Džamonja, and Switzer. Switzer also
  states Laver's theorem on random reals with a sketch of the proof. I could not access
  Laver's paper. Brian's theorem and Miller's partition posets are quoted from the papers above.
* **Used as standard, not looked up**: Baumgartner–Dordal,
  Judah–Shelah on Suslin forcing, and Miyamoto's
  iteration theorem for the Mathias model.

The [data file](universe-combinations.yaml) lists every entry. `uv run tools/universe_properties.py
coverage` checks that the cells contain each of the 101 assignments exactly once, that no assignment
is counted twice, computes how many more the partial results must add, and that all library models are placed consistently with their known values.

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
