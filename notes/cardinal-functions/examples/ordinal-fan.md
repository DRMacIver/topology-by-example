# Ordinal fan. Character of the two apices

For each μ<ω₁ choose eμ:ω→ω₁ with range μ when μ≠0, and put e₀ constant
zero. For α<μ let j be least with α≤eμ(j), and put
fμ(α)=max(j,f_{eμ(j)}(α)). Put fμ(α)=0 when α≥μ. Each fμ is
finite-to-one on μ and any two agree off a finite set on their common
domain. These are OmegaOne.coherentSeq, finite_coherentSeq_le and
finite_coherentSeq_ne in the existing development. Let J consist of the
non-limit ordinals whose tip is coloured false (the odd ordinals and 0).
J is unbounded. Write H and K for the true and false apices.

P is the family of maps g:J→ω with g|μ ≤* fμ for all countable μ
(the exceptions in J∩μ are finite). Order P by pointwise comparison.
Then
  χ(K)=cof(P),  χ(H)≤ℵ₁,  w(X)=χ(X)=max(ℵ₁,cof(P)).
In particular ℵ₁≤w(X)≤2^ℵ₁. The final maximum can be removed, see below.
The unrestricted cofinality of all maps J→ω need not give this value.

For K, use the sets U_g consisting exactly of K and grid points (α,i)
with α∈J and i≥g(α). These sets are open. At a false limit point of
rank μ use a rectangle cut above all exceptions to g|μ≤*fμ. The
grid points in that rectangle necessarily have α∈J, α<μ and i≥fμ(α).
The other false points have their own column tails, and grid points
in U_g are isolated.

Given an open neighbourhood W of K, at every α∈J choose the least
g(α) above which the whole column is in W. At a limit μ, the rectangle
condition implies g(α)≤max(n,fμ(α)) on a final segment of J∩μ.
Only finitely many values of fμ are below n. The exceptions over the
remaining bounded initial segment are finite by transfinite induction
and coherence. The successor case adds at most one point. Hence g∈P
and U_g⊆W. Inclusion of these sets reverses exactly the order on P.
Taking a cofinal family gives a local base. Conversely refine each
member of any local base by U_g to obtain a cofinal family.

For H, let W be any open neighbourhood. Some β<ω₁ and N<ω have the
property that every (α,i) with α>β and i≥N belongs to W. Otherwise
for arbitrarily high i the omitted set on row i is unbounded (a union of
countably many bounded subsets of ω₁ is bounded). Choose such i_n≥n.
There exists a limit μ simultaneously approached from below by omitted
points on every row i_n. Indeed, starting at zero and taking successively
larger bounds, at step m go past omitted ranks from each of the first
m+1 rows, all above the previous bound. Take the supremum of these bounds.
Openness on each row implies (μ,i_n) is omitted. This contradicts
openness at the true limit point there, since the grid points (μ,i)
have colour true and for large i belong to W.

The extra true points of rank ≤β form a compact subset of Vaughan
space. Use a fixed ℵ₁-sized base there to cover this compactum by a
finite union V of base members within the preimage of W. Add the open
set of all points of rank >β off the N low rows except false extras.
The union O contains the whole fibre over H and is contained in the
preimage of W. Since the quotient q is closed, X minus q[Oᶜ] is a
neighbourhood of H contained in W. These are indexed by β,N and a finite
set of base members, hence at most ℵ₁. The same closed-map operation
applied to a single base element suffices on every singleton grid fibre.
Weight in Vaughan space is at most ℵ₁ by first countability and size.
Character of the ordinal fan is uncountable since a first-countable
space with unique sequential limits is Hausdorff, while the fan has KC
square and is not Hausdorff. Finally w≤|X|⋅χ and χ≤w.

In fact cof(P)≥ℵ₁. For each g in a countable candidate cofinal family,
choose n_g such that {α∈J:g(α)≤n_g} is unbounded (by regularity of
ω₁). Choose countably many distinct points of each such set and a
countable μ above them all. The function agreeing with fμ below μ,
zero after that, belongs to P by coherence. It exceeds each g at one
of the chosen points, since fμ is finite-to-one below μ. Thus even
the lower bound follows from the calculation at K alone.

## TBE-OP-11196. Informal model argument

Vary the maps eμ. This asks for two admissible presentations in one
model and imposes no condition on which one a choice operator selects.

Start in a model of GCH+♦_{ω₁}, for example the constructible universe.
Use the following forcing to arrange one sequence with cof(P)=ℵ₂.
A condition is a countable ordinal γ, a sequence of the above eμ
for μ<γ, a countable set A⊆ω₂, and functions g_i:J∩γ→ω for i∈A,
satisfying g_i|μ ≤* fμ for every μ<γ. Stronger conditions end-extend
the enumerations, enlarge A, and extend the old functions. Impose
NO constraint at the endpoint γ itself.

* Descending ω-chains have a lower bound by union (including when
  heights stabilise). Each constraint below the new height already
  held once the label and the constrained ordinal appeared.
* Adding labels is immediate using zero. To extend the height through
  γ, one must choose eγ so that g_i|γ ≤* fγ holds for all present
  labels. At successors this is automatic by coherence, adding at
  most one point. At nonzero limit γ, list A in increasing finite
  batches exhausting A and fix an enumeration of γ. Arrange that
  the record high values of eγ are β_n cofinal in γ. At step n first
  put into the enumeration the next required element only if this
  makes no new record. One may instead choose β_n above the n-th
  required element and every earlier record, then put the n-th required
  element immediately AFTER β_n. For each label in the n-th finite
  batch (including all previous batches), below β_n only finitely
  many values exceed f_{β_n}, and there is at most one more at β_n.
  Delay the new record by repeating the preceding record until its index
  j_n exceeds all those finitely many values. The very first record
  needs no such delay: on its whole initial segment each label already
  has only finitely many exceptions relative to f_{β_0}. On the block
  (β_{n-1},β_n], fγ is max(j_n,f_{β_n}), so it bounds each label once
  it is among the first batch members. Each of the finitely many
  earlier blocks contributes only finitely many exceptions per label,
  by its old constraint. This verifies extension at γ. Give the old
  labels zero on the new coordinate if needed. Iterating with closure
  gives density of arbitrarily large heights.
* The forcing has size ℵ₂ by GCH. It is ℵ₂-cc. Of ℵ₂ conditions
  thin to a common height and common enumeration stem using CH,
  then take a Δ-system of their countable label sets (CH implies
  ℵ₁^ℵ₀=ℵ₁). Thin to identical functions on the common root, again
  by CH. Any two combine by union. Thus cardinals are preserved.
  Counting nice names for subsets of ω₁ gives 2^ℵ₁=ℵ₂ by
  ℵ₂^ℵ₁=ℵ₂ in the ground model.
* Every generic g_i lies in the new P. Any name for an ω₁-indexed
  family h_ξ of maps J→ω can be decided pointwise by antichains
  using in total at most ℵ₁ labels. Given a condition p forcing
  such a family, work below p, and take a label i outside its labels
  and those of the antichains. For each ξ and q≤p choose α∈J
  beyond the height of q, extend to assign g_i(α) and decide h_ξ(α).
  Interchange the assigned natural number with one larger than h_ξ(α)
  at this one coordinate of this one label in the stronger condition.
  Equivalently use the automorphism of the entire poset given by that
  fixed permutation on that coordinate wherever defined. It preserves
  all finite-exception constraints, fixes q and all the antichain
  conditions deciding h_ξ(α). This proves density of g_i≰h_ξ for
  each ξ and excludes every cofinal family of size ≤ℵ₁. This argument
  uses the finite-exception allowance essentially. Simply discarding
  label i and later trying to restore it could invalidate an endpoint
  constraint.
* Ground ♦ survives: given a name for a subset of ω₁ and a club,
  build a descending sequence of length ω₁ using closure at limits.
  At step ξ decide membership of ξ and force a particular point of
  the club above ξ. The ground decisions define a subset on ω₁.
  Ground ♦ guesses it at a limit μ closed under the function of
  chosen club witnesses. The condition at μ forces μ in the club and
  the guess correct.

Now within that same extension use ♦ to choose another sequence of
enumerations. Use it in the standard form guessing restrictions
of functions J→ω stationarily often (encode the graph as a subset
of ω₁ via a pairing function and work on the club of closure points).
At each countable limit μ with a guessed g whose values on J∩μ are
unbounded on every final segment, fix an ordinary enumeration d of μ.
Put d(n) at index 2n and a fresh α_n∈J∩μ at 2n+1 above d(n) and all previous
terms with g(α_n)>2n+1. Then the first enumeration term reaching α_n
is α_n itself, and fμ(α_n)=2n+1 by the zero boundary convention.
This excludes that guessed function. In the other cases choose any
enumeration. For any global g unbounded on every final segment, the
sets {α∈J:g(α)>n} are each unbounded and have a club of common limit
points. Choose a correct diamond guess there to see g∉P. Every g∈P
is thus bounded on a final segment. The functions equal to fμ below
μ and constant n on the final segment, with arbitrary finite upward
changes, are cofinal in P by coherence. There are ℵ₁ of these, hence
cof(P)=ℵ₁. This gives two choices, differing already on whether the
fan's weight exceeds ℵ₁, in one model with the same cardinal arithmetic.

## Sources checked
S. Todorcevic, Coherent Sequences, §2, Definition 2.1 and Lemma 2.2,
https://www.math.toronto.edu/~stevo/cseq.pdf#page=9, gives a related
walk recursion and the corresponding finite-to-one/coherence facts.
The enumeration recursion used here is the one in the repository, whose
finite-exception properties are proved there. I searched for Vaughan
quotient / KC square character and for cofinalities of functions locally
dominated by coherent finite-to-one sequences on ω₁. I found no direct
calculation for this two-apex quotient.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
