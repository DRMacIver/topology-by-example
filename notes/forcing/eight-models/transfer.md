# Preserving the splitting family through the iteration

We complete the argument for $\mathfrak s=\aleph_1$. Use
[the good models and variables](labels.md) with the extra
[ultrafilter requirements](signs.md). We show by induction that at
every model cut $i$, in the actual extension by $P_i$, for every
finite tuple $x$ of distinct vertices outside the model,
[(5)](polynomials.md#the-inequality) holds at $z_\alpha$ for
sequences on $I_{\ge i}$ in $N_i(x)$. Here $\alpha=M\cap\omega_1$.
At zero this was proved in [the preparation](labels.md#why-the-initial-step-works).

We cannot simply take a limit of signs along the successive pure
decisions. The signs are external to the models doing the recursion.
Instead we will transport the polynomials themselves back to earlier
cuts, making new variables at the intermediate steps. We give the
induction in detail, including the behaviour of countable limits.

## What is transported

Use the mixed orders and the finite Boolean homomorphisms $\rho_{i,j}$
of [the support lemma](supports.md#deciding-a-bit-along-a-pattern).
Fix an arity $n$ of extra vertices. The transfer $K_{i,j}$ takes a
$\Theta_{j,n}$-name for a bounded polynomial on $I_{\ge j}$ to a
name for a bounded polynomial on $I_{\ge i}$ over
$\Theta_{i,n}\times T_{[i,j)}$. Use forced bounds on degree and
sup norm. The extra vertices can be treated as distinct formal
parameters in names for variables. All variable entries other than
these are old, so a finite rational polynomial is a discrete value
with at most countably many possibilities for any given name by ccc.
In particular an actual newly added tuple at a vertex step is a
forcing argument, not among the extra parameters of this arity.

Use also the version with a common trailing pattern factor, by
evaluating that factor first. As in the support lemma, the resulting
names required here have old countable codes. One can equivalently
mix the old operations over the choices of the codes in the tail.
We will prove the following properties together.

1. Degree bounds are preserved. For finitely many input names $F_l$,
   rational $r_l$, and $B\in\mathbb Q_{\ge0}$, if
   $q(\sum_l r_l F_l)\le B$ is true under $\rho_{i,j}$ then
   $q(\sum_l r_l K_{i,j}F_l)\le B$. Use the three quantities $q$
   $$
   \|F\|_\infty,\qquad
   \sup_{L\ne\varnothing}|[L]F|,\qquad
   |[\varnothing]F|.
   $$
   In particular a zero sup norm bound gives agreement on pure
   equality, and gives linearity. A zero constant stays zero.
2. The operations fix names already given at the earlier cut,
   when their variables are admissible as inputs, and compose at
   intermediate cuts with the indicated trailing factors.
3. **Evaluation at the good row.** Take the operation in the model,
   cuts $i,j\in M$, and the assigned $t$ on the model part of the
   segment. Consider a name in the model evaluated in the induced
   generic at $x$, then evaluated at the external signs $z_\alpha$.
   If an actual $P_j$ condition forces this value into a closed
   rational interval and matches $t$ on the model coordinates of its
   support in $[i,j)$, its prefix forces that the internal answer
   $K_{i,j}F$ at the induced prefix and the given tail pattern has
   evaluation in the same interval. Here and below the assertion can
   be used over any actual prefix generic, on a tail condition in
   the quotient. Strengthening the prefix to decide names for these
   data gives exactly that version.

The last assertion only needs the operators at guides of the model.
For a single $L$ step we prove it also at any specified stem, using
that stem as the assignment there. At any cut the statements about
the internal answers are legitimate because
[the induced generics](extensions.md#models-and-generic-objects)
are generic over the corresponding disjoint model tail patterns.
The output polynomials and countable sequences of them, after
evaluating the pattern, use old prefix names in the model.

Induct on the upper cut. At each upper cut start with finite rational
polynomial names. We explain the uniform extension at the end of
the induction step. All earlier-cut assertions are available for
general bounded polynomials.

## A single step

At a Boolean guide use [the operation (9)](polynomials.md#transferring-a-polynomial-through-an-ultrafilter)
on the field given by the name. A pure bit is just membership in
the ultrafilter. Thus the inequalities follow from finite restrictions
and limits of coefficients. The label of a constant germ is its
variable, so earlier names are fixed. For the evaluation assertion,
the actual condition belongs to the actual ultrafilter. The event
of the stated interval bound therefore belongs to that ultrafilter.
It is measurable in the relevant sense, since the field has a
countable support of possibilities for its variables and evaluation
is a uniform limit on each individual polynomial. Use the level or
Borel reading for this event. The internal reading agrees with the
actual one at the indicated parameters. The external identity (10)
gives the conclusion. A discrete choice is immediate.

At $L$ rank the stems for a discrete polynomial name. Give rank
zero to stems of trees deciding its value. At later ranks use the
least rank for which a large set of children has earlier ranks,
using the ultrafilter at that stem. A residual stem would support
a tree avoiding all decisions, so all stems are ranked. At rank
zero take the decided value. At higher rank use (9) for the field
of earlier answers at the children, with zero elsewhere. The input
variables introduced by children are tagged by proper descendants,
so the new labels are available.

For any finite list of names argue by induction on the maximum of
their ranks at the given stem. A zero-rank answer persists with
that answer on a large set of children by restricting its witnessing
tree. Positive ranks decrease on a large set. A pure inequality
on the inputs passes to the children on another large set, by
restricting a tree witnessing the inequality. If all ranks are
zero, intersect the finitely many trees and read the inequality.
Otherwise on the common large set the maximum decreases. Apply
induction and then (9) to the joint inequality. Here the zero-rank
answers are unchanged by (9). This proves property 1 and the
constant assertion follows from rank zero.

For property 3 take the given actual tree at that stem. At rank
zero the model witnessing tree reads as a genuine tree and can be
intersected with it, giving the required bound. Otherwise restrict
the actual tree to the children of lower model rank among its
successors. These form a large set in the actual ultrafilter by
the trace property. At those children induction gives the interval
bound on evaluations. Identity (10) gives the bound at the parent.

At a successor upper cut and any earlier starting cut apply the
one-step construction, then the earlier segment operator. Property 1
uses composition of pure truth. For property 3 use the interval
assertion first through the final step and then back to the starting
cut. Composition follows by the earlier composition law.

## A countable limit

For each upper cut $\delta$ of countable cofinality fix one increasing
cofinal sequence. For starting cut $i$ prepend $i$ to the terms
strictly above $i$ and denote the result by $(i_a)_{a<\omega}$.
Take a countable antichain deciding the finite rational polynomial
and use its ranks from [the pure decision proof](supports.md#countable-cofinality).
At rank zero take the matched value. At rank $\gamma+1$ take the
transfer on the next segment $[i_a,i_{a+1})$ applied to the answer
at the next cut on ranks at most $\gamma$, with default zero elsewhere.
This is well-founded recursion. Form the names for each ordinal
bound and mix them over the Boolean pieces of the ranks. There
are no nonzero limit ranks. The lower-rank event at the next cut
has segment-pure truth, so by property 1 for the segment the default
has no effect. All names here are in the mixed orders with the
common future factor, as for the ranks themselves.

Again prove property 1 by induction on the maximum of the ranks for
the finite list, allowing different antichains. At simultaneous
rank zero compatible witnesses at the current pattern decide all
the answers, so a pure inequality must hold of these values.
Otherwise on a segment-pure event every positive rank decreases
and every zero rank stays zero with the same answer. For the latter
use the segment of the matched member. A pure inequality passes
forward by composition of pure truth. Thus induction gives the
inequality on the next answers on a segment-pure event. Apply
property 1 on that segment, using also that fixed terminal values
are preserved. This proves the inequality on the current answers.
The argument can be made on the individual Boolean pieces fixing
the finitely many current ranks and any terminal discrete values.
In particular using two antichains for the same name gives equal
answers, by applying the zero bound to their difference.

For an earlier discrete name use a deciding antichain in the earlier
order to see that it is fixed. To verify composition, at each
designated cut $\zeta>i$ of the cofinal sequence we have
$$
 K_{i,\delta}=K_{i,\zeta}K_{\zeta,\delta}.
$$
Indeed with the same antichain the ranks and answers from $\zeta$
onwards depend only on later data. At the next designated cut the
identity follows from the recursion, also on rank zero by persistence
and pure equality. Unroll a finite number of steps and use composition
below $\delta$. For $i<\eta<\delta$ take a shared designated
$\zeta>\eta$ and use $K_{i,\zeta}=K_{i,\eta}K_{\eta,\zeta}$.
This proves property 2.

For property 3 fix an actual prefix generic through the indicated
condition at a designated cut, including the starting one. There
is a definite internal rank, since the induced prefix generic
combines with the model pattern. At rank zero the model matched
member reads as a genuine condition compatible with the actual
one over this prefix. This gives the bound. At positive rank take
a model witness on the next segment for the smaller-rank event,
with prefix in the induced generic. One may strengthen the actual
prefix within its generic to fix the rank and membership of this
witness's prefix. Read the witness on the actual segment and
intersect it there with the actual condition, keeping the common
guides. Beyond this segment keep the tail of the actual condition.
In every resulting next prefix generic the internal rank is smaller.
Thus induction on rank gives the interval bound on the next internal
answer under the strengthened segment condition. Apply property 3
for the segment to obtain the bound on the current answer. Here the
smaller-rank event and the next answer with default, after plugging
in the remaining pattern, have old model names by the disjoint
tail argument. This proves the assertion over every such prefix
generic, without requiring a countable intersection of witnesses.

## Other limits and approximation

At uncountable cofinality a discrete name is read earlier by a
countable deciding antichain. Truncate to any sufficiently late
earlier cut. This is independent of the cut by the earlier composition
law and the identity on earlier names. Thus a common cut works for
any finite list. The same argument gives composition, and for
property 3 take a bound in the model for the antichain. A condition
forcing a bound on an earlier reading already does so on projection
to the earlier cut.

At *each* upper cut complete the argument for general bounded
polynomial names by forced uniform approximation within $2^{-m}$
by finite rational polynomials of the same degree. This is possible
by [uniform convergence](polynomials.md#two-estimates). Property 1
makes the answers uniformly Cauchy, independently of the choices.
The limit has the same degree bound by taking coefficients and is
the uniform limit of its finite restrictions. The inequalities
follow by enlarging the bounds by the finite approximation errors,
since each coefficient is bounded by the sup norm. Composition and
identity on constants pass to the limit by contractivity, and the
interval assertion by the same error estimate. This completes the
transfer construction.

## Applying the transfer

Suppose a sequence from $N_\delta(x)$ witnesses failure of (5).
We may take a name in the model forced to be centered and to satisfy
the degree, sup norm and (6) bounds with fixed integers. First
subtract the constant terms, then use the zero sequence as default
where the specified bounds fail. A witness to failure yields an
actual condition forcing that, starting at a fixed index, all the
evaluations are bounded above by some fixed negative rational.
This is an assertion about the induced generic and the actual signs.

At a limit choose $i\in M$ below $\delta$ past the finitely many
discrepancies of the actual condition with $t$ on model coordinates.
Apply $K_{i,\delta}$ to the sequence in the model at the prescribed
pattern. The resulting sequence is in $N_i(x)$ since the pattern
factor adds no countable data over the prefix. Its polynomials are
centered and satisfy the uniform bounds by property 1. In particular
to transfer (6) apply the nonconstant coefficient estimate to every
finite signed sum. At each monomial the supremum of the absolute
values of the signed sums is the sum of the absolute values of
the coefficients. Property 3 gives the same negative bound on
the whole indicated tail of the evaluations, one inequality at
a time, over the prefix. This contradicts (5) there. At a single
$L$ successor use the actual stem in place of the pattern. All
stems belong to the model, and the [row requirements](signs.md)
were imposed for every fan in it.

A tree successor adds no countable data internally, so the earlier
assertion suffices, as it does for a discrete choice. At a successor
using $C_l$ the actual condition might have a guide outside the
model. Work in the prefix with a positive condition on the new
tuple $z$ forcing failure. The bad assertion is Borel in $z$.
Indeed read the names by the quotient lemma, using the fixed tuple
$x$, countable covers for the old variable indices, and uniform
approximation for evaluating polynomials. The fixed signs on these
countably many variables are just real parameters. A positive bad
event gives a distinct old tuple $y$ outside the model and $x$
where the bad assertion holds. By the
[identification at the vertex step](extensions.md#the-same-step-with-extra-vertices)
the same sequence evaluated there belongs to the earlier
$N_i(x,y)$. It is an eligible test sequence there. Its variable
labels still use only old vertices and $x$, and the signs agree
exactly. This contradicts the earlier (5).

Thus the induction is simultaneous with construction of the
guides. The row step appeals only to (5) at the completed prefix.
All earlier arguments for localization, coding, the section property
and the choice of steps required no common ultrafilter across fans,
so still apply.

Finally put any name for an infinite subset of $\omega$ into a good
model at the final cut. With no extra vertices its increasing
enumeration is in the induced extension. Use the corresponding
variables and their negatives in (5). The set $Z_\alpha$ splits
this infinite subset, proving $\mathfrak s=\aleph_1$.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
