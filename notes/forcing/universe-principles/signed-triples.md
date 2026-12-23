# Witnesses for signed triples involving sequential compactness

The [draft model entries](values-signed-triples.yaml) have had no second reading. In particular the proofs concerning $V$ below
use the argument of [Joint values 1, §3](joint-values-1.md), with the
[repairs in its review](joint-values-check-1.md). The [audit](../universe-implications.md)
counts only the constructions with completed Lean proofs at the Lean level.

## 1. The Menger product in the two large Martin models

Let $\kappa=\aleph_3$. Both `martin-aleph3-V` and `nsv-martin-aleph3-V`
have $\mathfrak c=\kappa$ and use a finite-support ccc iteration of length
$\kappa$ with cofinally many Cohen stages. In the final model any family of
fewer than $\kappa$ infinite subsets of $\omega$ is contained in an intermediate
model in the sense that each member belongs to that model. Indeed each real
appears at a bounded stage by ccc, and $\kappa$ is regular. A later Cohen real
splits all these sets, and the splittings persist. Thus
$\mathfrak r=\mathfrak c\geq\mathfrak d$. This gives $\neg Mp$ by
`dominatingNumber_le_reapingNumber_imp_not_Mp` in the
[universe rules](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Rules.lean).
It works for both grounds, so we obtain $V,\neg Mp$ together with each of
$\neg D,C,Co,K,N,\neg J$. The last sign uses the NSV tower in the second ground.

## 2. The same size bound with a Souslin tree and a failure of J

Use the ground of case (b) of Joint values 1, §3, namely Model 6b built over
$L$. It has a Souslin tree, a $\sigma$-centred NSV tower,
$2^{\aleph_1}=\aleph_2$ and $2^{\aleph_2}=\kappa$. The last equality uses
the construction, as explained in E3 of the review.

Run the iteration of that section with one restriction. Bookkeep orders on
$\omega_1$ equipped with a colouring by $\omega$ into centred pieces, using a
trivial order if the code is invalid. Include the witnesses for finite
compatibility, or simply test the colouring in the intermediate extension.
Validity involves only the coded order, colouring and finite sets of ordinals.
Each name uses at most $\aleph_1$ coordinates after closing under earlier
dependencies. Reserve $\aleph_2$ independent Cohen stages below $\omega_2$ and
cofinally many throughout. There are only $\kappa$ nice names to treat,
since $\kappa^{\aleph_1}=\kappa$, and each can be treated cofinally often.

This gives Martin's axiom for $\aleph_1$ dense sets in $\sigma$-centred
orders of size at most $\aleph_1$. In particular $\mathfrak p>\aleph_1$.
Indeed for an $\aleph_1$-sized centred family of infinite sets with infinite
finite intersections, use finite stems with finite lists of requirements,
extending the stem inside the intersection of the listed sets. Conditions
with the same stem are centred. Require arbitrary lengths and the inclusion
of each requirement. This also proves $C$. The iteration keeps the Souslin
tree, since at successors a $\sigma$-centred poset preserves its ccc, and
at limits the product with the tree is ccc by the finite support argument
(apply the delta system lemma to the supports and use the ccc below a bound
on the root). Thus $\neg O$. The tower remains a $\sigma$-centred NSV tower
by [Compact convergence, §5.5](compact-convergence.md), since the extension
is ccc. The rules $C,NS\Rightarrow NM$ and $NM\Rightarrow\neg J$ apply.

Counting names gives $\mathfrak c=2^{\aleph_2}=\kappa$. Every real is
supported by a closed set of at most $\aleph_1$ coordinates. A reserved
Cohen coordinate outside that set splits the real if it is an infinite
subset of $\omega$, by the product lemma for closed sets in §3.1.
Thus $\mathfrak s=\aleph_2$. Section 1 above gives $\neg Mp$.
Section 3.2 of Joint values 1 gives $V$. Its use of Martin's axiom is
precisely the pseudointersection of at most $\aleph_1$ sets, supplied above.
The other ingredients are the support, product and cardinal arithmetic
facts just checked.

## 3. Keeping V when the tower number falls

Start instead with the GCH ground with a pair of normal binary Souslin
trees $S,T$ whose level product is Souslin, as in
`exists_ctm_gch_souslinPair`. Use the iteration $P$ of §2, omitting the
claim about an NSV tower. It preserves the product as well as each tree.
Write $W$ for the resulting model. Force over $W$ with $S$. The tree $T$
remains Souslin by the product criterion. The last forcing adds no reals,
since countably many maximal antichains are bounded in height. It keeps
$2^{\aleph_2}=\mathfrak c=\kappa$ by counting names.

Here are the details that allow the proof of $V$ to survive. They matter
because the last forcing destroys the pseudointersection hypothesis.

**Extracting pairs in $W$.** Fix in $W$ an enumeration of the reals of
length $\kappa$, and let $C_i$ denote its initial segments. Suppose that a
condition in $S$ forces a counterexample $X$ to $V$, with dense sequence
$(d_n)$. For $x$ outside that sequence let $L(x)$ be the filter of sets
containing the trace on the sequence of some neighbourhood of $x$. It
contains the cofinite sets. Distinct points have neighbourhoods with
disjoint closures. In the extension choose $x$ such that for every $i$
some other $y_i$ has the same filter trace on $C_i$. Indeed at most
$\sum_{i<\kappa}2^{|i|}=\kappa$ points are isolated by any one of these
initial segments. Fix names for the points and pairs
$A_i\in L(x), B_i\in L(y_i)$ with disjoint closures of their corresponding
sets of sequence terms.

In $W$, for each $i$ choose a stronger condition deciding both $A_i,B_i$,
possible since $S$ adds no reals. One condition $s$ works for unboundedly
many $i$, since $|S|<\operatorname{cf}(\kappa)$. Reindex those pairs
in increasing order in $W$, retaining agreement at least up to the new
index. Let $F$ in $W$ consist of the reals forced by $s$ to belong to
$L(x)$. This is a free filter containing the cofinite sets. We now have
in $W$, for each $i$,
$$
 A_i\in F,\qquad B_i\subseteq B\in C_i\ \Longrightarrow\ B\in F.
$$
Also every infinite $M$ has an infinite subset $H$ such that no pair
$A_i,B_i$ both meet $H$ infinitely. This holds below $s$ by taking a
convergent subsequence indexed in $M$ and using disjointness of the
closures. The assertion is absolute back to $W$, as the pairs are fixed,
there are no new subsets of $\omega$, and the index set is unchanged.

**Contradiction in $W$.** We spell out how to use the closed supports of
Joint values 1, §§3.1–3.2. In the ground of $P$ fix a condition forcing
these properties of names for $F$ and the reindexed pairs. Recursively
choose $\kappa$ indices $i_v$ increasing, and closed supports $D_v$ of size
at most $\aleph_1$ for their pair names including the condition's support.
Choose $i_v$ large enough that $C_{i_v}$ contains all reals in the extension
on $\bigcup_{w<v}D_w$. There are at most $\aleph_2$ such nice names and
the ccc bounds their indices. Thin the supports to a delta system of size
$\kappa$ with root $R$, with isomorphic supported iterations and pair names
fixing $R$ pointwise. This uses $\aleph_2^{\aleph_1}=\aleph_2$ and at most
$2^{\aleph_1}$ possible codes. Discard its first member. All reals of the
root extension now lie in each selected $C_{i_v}$.

In the root extension let $Q$ be the common quotient on a petal. For each
$p\in Q$ let $A_p^*,B_p^*$ be the sets of integers which some extension of
$p$ forces into the respective names. Some copy of $p$ belongs to the
generic filter, by density using a fresh petal and the product lemma.
Thus $A_p^*$ contains that copy's $A_{i_v}$ and $B_p^*$ contains its
$B_{i_v}$. Both are in $F$ by the displayed property. In $W$ we still have
$\mathfrak p>\aleph_1$, so the at most $\aleph_1$ such sets have an infinite
pseudointersection $M$. Take $H\subseteq M$ as above. A closed support of
size at most $\aleph_1$ for $H$ together with the root misses some petal.
The corresponding copy of $Q$ is generic over this support. For each
$p$ and each bound there is a larger integer in $H\cap A_p^*$, and some
extension of $p$ forces it into the first set of the pair. The same holds
for the second. Hence $H$ meets both sets of that pair infinitely, a
contradiction. This proves $V$ in the tree extension.

**The other signs.** The last forcing gives $WB$ by
[Perfect normality 11, Proposition 1.2(d)](perfect-normality-11.md).
It also gives $SE,\neg UC$ by the separation and unpredictability theorems
for [tree extensions](../../../lean/TopologyByExample/Forcing/TreeNormality/Extension.lean).
Thus $F,Hp,E,J$ hold. The remaining tree gives $\neg O$, hence $\neg A,\neg N$
by the rules for $WB$, and therefore $\neg C$. A family of $\aleph_1$
reals in the extension is contained in a family of that size in $W$, by
ccc and the absence of new reals. This keeps $\mathfrak s>\aleph_1$ and
$\mathfrak b>\aleph_1$, and likewise $R$ using Borel meagre hulls.
The same argument with $\aleph_2$ in place of $\aleph_1$ keeps
$\mathfrak r=\kappa$, hence $\neg Mp$. The old splitting family still
works. In particular $V$ holds with $\mathfrak t=\aleph_1<\mathfrak s$.

### 3.1. A coherent tree, giving L together with V and F

In the constructible ground choose a coherent binary Souslin tree $S$
by diamond as in the [coherent tree construction](../../../lean/TopologyByExample/Forcing/CoherentTree/Models.lean).
In the iteration before the last step, bookkeep all orders $Q$ on
$\omega_1$ for which $Q\times S$ is ccc. Use a trivial order if the test
fails. At each stage take a countable maximal antichain deciding the test
in the full initial iteration. Include its supports as well as the supports
of the nice name for the order in the dependencies of this stage and close
under earlier dependencies. This costs at most $\aleph_1$ coordinates.
The chosen order is then a name on that closed set. Indeed the antichain
is still maximal there by completeness, so the name can simply read its
decision. No absoluteness of the ccc test between subextensions is needed.

This preserves $S$ by induction, using the product criterion at successors
and the same limit argument as in §2. It gives $\mathrm{MA}_{\aleph_1}(S)$
in $W$. Any relevant order and dense sets occur before some later treatment,
where the product must already be ccc since an uncountable antichain would
persist. As usual one reduces to size at most $\aleph_1$ by closing under
witnesses for compatibility and density. The iteration includes the
$\sigma$-centred orders and the reserved Cohen stages. Thus the support,
cardinal arithmetic and pseudointersection arguments for §3 still apply.

Force with $S$ last. By [Perfect normality, Theorem 9.1](perfect-normality.md)
we have $L$, hence $O$. The [review of Theorem 9.1](perfect-normality-check-3.md)
confirms this for every coherent Souslin tree. The arguments of §3 using only the final tree
and the preceding iteration give $V,F,Hp,WB,\neg D,Hu,R,SL,S2,P2,\neg Mp$
as before. We make no use of a second surviving tree in this case.

## 4. Failing both sequential compactness assertions with large splitting number

Over GCH first force $\mathrm{MA}(\aleph_2)$ and $\mathfrak c=\aleph_3$
by the usual finite-support ccc iteration of length $\omega_3$, including
cofinal Cohen stages. For clarity, at each stage of this first iteration
use orders of size at most $\aleph_2$. There are at most $\aleph_3$ names
for orders and families of dense sets to treat, by GCH and ccc. Treat
each cofinally often, using a trivial order when the name is not ccc.
An order still ccc at the end was ccc when treated, as an uncountable
antichain would persist. The size restriction suffices by closing a set of
conditions under witnesses for density and compatibility. Thus in the
intermediate ground $\mathfrak t=\mathfrak c=2^{\aleph_2}=\aleph_3$.

Now use the full iteration of size-$\aleph_1$ orders of Joint values 1,
§3, over this **larger** ground. The bookkeeping still works since
$\aleph_3^{\aleph_2}=\aleph_3$ there. The closed-support argument of §2
still gives $\mathfrak s=\aleph_2$, and counting names gives
$2^{\aleph_2}=\mathfrak c=\aleph_3$. Thus $Co,\neg T,\neg I,\neg Mp$ hold.

The proof of $V$ from §2 no longer applies. In fact $V$ fails. In the
intermediate ground make the binary tree of infinite sets of naturals of
height $\omega_3$, splitting in two at successors and taking infinite
pseudointersections at limits. The second ccc forcing keeps the old
branches, of which there are more than $\aleph_3$. The tree still gives
$TF$ by [Compact convergence 2, §1.1](compact-convergence-2.md). In
particular the greatest lower bound requirement for a new subchain with
a lower bound in the tree holds because that bound is an old node. Its
restriction to the supremum of the lengths in the subchain is another
old node, and is the greatest lower bound. This gives $\neg V$.

## 5. Failing both assertions with a nontrivial remainder automorphism

The [short Mathias iteration](../../../lean/TopologyByExample/Forcing/ShortMathias/Model.lean)
starts with $\mathfrak t=\mathfrak c=2^{\aleph_1}=\aleph_2$ and a Souslin
pair. Construct the tree of infinite sets as in §4 at height $\omega_2$.
Iterate for $\omega_1$ stages with finite supports, using Hechler forcing
at limit stages and Mathias forcing for a free ultrafilter at successors.
The iterands are $\sigma$-centred, so the pair survives. The Hechler
stages supply both dominating functions and reals escaping the old
nowhere dense trees. Every real occurs at a bounded stage, so
$\mathfrak d=\operatorname{non}(\mathcal M)=\aleph_1$.

The Mathias real at each successor is unsplit over the previous stage.
To [build the ultrafilter tower](../../../lean/TopologyByExample/Forcing/ShortMathias/Tower.lean),
take an infinite pseudointersection of the countably many previous
tower elements. At a later stage use an increasing enumeration of that
pseudointersection to move an unsplit real into it. This gives the next
tower element, which is almost contained in, or almost disjoint from,
each old subset of $\omega$. The union of the stages contains every
real, so the resulting tower generates a free ultrafilter.

Finally force with one tree of the pair. This adds no reals and leaves a
Souslin tree. The cardinal bounds and the old branches give $TF$, while
the ultrafilter tower gives $PT$. Thus $\neg T,\neg V,\neg Tr$ hold together.
The [joint record](../universe-theorems.yaml) uses
`ShortMathias.realised_sacks_towerFamily_ultrafilterTower`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
