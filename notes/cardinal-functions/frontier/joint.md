# Joint hypotheses for the 304 GCH candidates

## Verification

The first route in this feasibility study is now verified. The five Joint
modules under Forcing/Examples and Cardinals/JointConsistency supply one
model for the conjunction, a faithful sentence and Coverage.joint_exact.
The partition in Cardinals/CoreCoverage also includes a ZFC construction
for the first-countable profile 01011001, using finite labels in the
real line. Counts and estimates in the original proposal below describe
the state before these proofs.

## Initial assessment

There is a viable joint consistency argument on paper. Neither current CTM theorem
alone supplies it. The most modular route starts with both first-countable witnesses
and then adds the three trees. It needs a genuine preservation theorem for the
witnesses, but can use public forcing facts in a new file, with no refactor of
BucketDGCH.lean. A second route adds D last, with a preservation argument for
the tree of height ℵ₂. Neither route was implemented or built for this review.

All references below are to Lean sources under lean/TopologyByExample. The upper
and lower bounds refer to staging/cardinals/CoreCoverage.lean as reviewed. No
claims about completeness of its integration are intended.

## Exactly what is certified

Forcing/Certificates/Basic.lean defines ConsistentWithZFC H with a closed sentence σ,
a proof that its interpretation in the *ambient* Set.univ : Set ZFSet.{0} is
equivalent to H, and a countable transitive model M : CTM.{0} satisfying σ.
Soundness entails ¬ Provable zfcTheory (.not σ). The model construction is in
Lean's stronger metatheory. Forcing/Mostowski.lean, exists_ctm, uses a countable
elementary substructure of the ambient ZFSet universe and collapses it.
Avoid claiming a derivation in ZFC from just Con(ZFC), or a proof that H holds
or is undecidable in Lean. A joint certificate requires no new large-cardinal
assumption along either route below.

Cardinals/GchConsistency.lean proves faithfulness for GCH.{0},
ExistsHigherSouslinTrees123, ExistsBucketD1Witness and ExistsBucketD2Witness.
The models and satisfaction lemmas in Forcing/HigherSouslin/Model.lean
and Forcing/LeftSeparated/Model.lean are universe-polymorphic. Instantiate them at u = 0 for the
bridge. Their common ZFSet universe allows iteration. It does not identify
their CTMs or their internal cardinals. The latter are alephNatIn M.carrier n,
not the ambient alephs. Track equalities of the internal alephs between successive
extensions. The type CTM.{0} lives in Type 1, with carrier a set of ZFSet.{0}.
Faithfulness at Set.univ alone says nothing about absoluteness between M and M[G].

The existing gchAndHigherSouslinTrees123ConsistentWithZFC and
gchAndBucketDWitnessesConsistentWithZFC concern two separately constructed
models. ConsistentWithZFC.and explicitly requests a *single* model satisfying both
sentences. Both constructions beginning with exists_ctm_constructible cannot
discharge that request. Even fixing the same initial M would not preserve both
conclusions automatically. Product forcing also requires preservation proofs.

The current safe presentation is a 304-element partition with 290 unconditional
witnesses, 291 under CH, 298 under GCH, 302 under GCH plus the trees, 300 under
GCH plus the D witnesses, and 304 under the explicit conjunction. The hypotheses
for the 302 and 300 results have separate consistency certificates. Every GCH
candidate therefore has a witness construction conditional at most on a separately
certified premise. The conditional 304 theorem cannot by itself be advertised
as using a jointly certified premise.

Even after a joint certificate, report an exact conditional classification
under a jointly certified hypothesis. A Lean theorem H → P plus ConsistentWithZFC H
does not by itself formally certify a first-order sentence for P in ZFC. The
repository warns explicitly about this in Forcing/Certificates/Basic.lean. For instance
ClassicSixWitnesses.strict_independence_677_profiles proves implications under
opposing hypotheses. Describe such results as splits under certified hypotheses
unless there is also an appropriate sentence and a proof at the model or derivation
level for the profile itself. A joint hypothesis certificate can reuse the four
existing sentences, isSentence proofs and ambient iff lemmas via and_congr. It
does not require any encoding of topological rankings.

## Recommended route using public lower-level results

Begin with exists_ctm_gch_leftSepBase. Follow the three steps of
exists_ctm_gch_higherSouslinTrees123, at κ = ℵ₃, ℵ₂, ℵ₁ in that order.
The existing iteration after the first line needs only GCH and the appropriate
regularity facts. In particular higherSouslinPoset_preserves_gchIn,
higherSouslinPoset_preserves_alephNatIn, higherSouslinPoset_generic_isSouslin,
genericHigherTree_mem and small_poset_preserves_higherSouslinTree already
supply the tree and cardinal bookkeeping. Reuse those steps over the new M.
Keep the *same* ground bases in every extension. In what follows λ = ω₂
and all the work with cardinalities, chains and functions takes place in
the current ground model. The constructions of chains must be definable there.

The first-countable base conditions persist directly by transitivity and equality
of ω₂. For their function codomains, each old subset of ω₂ belongs to the new
internal powerset as well. The closed discrete set and the witnessing injection
for D2 also persist directly. The hard requirements at BucketDGCH.lean:77–89
quantify over new subsets of ω₂ × ω and new functions ω₂ → ω. The public
higherSouslinPoset_no_new_funs_kappa at κ = ω₁ covers functions only up to ω₁.
This is insufficient by itself for the last step.

A single preservation argument works at all three κ.

1. Every decreasing sequence of conditions of length δ < λ whose heights
   increase strictly has a lower bound. For δ < κ use exists_lt_kappa_lower_bound.
   Otherwise choose an internal injection j : δ → κ using δ < κ⁺. Let R consist
   of the ξ < δ with j(ξ) smaller than all j(η) for ξ < η < δ. It is cofinal
   since every nonempty final segment has a j-minimum, and j is strictly
   increasing on R. Its order type θ is at most κ by the ordinal embedding.
   Reindex the chain by θ. The resulting sequence has a lower bound by
   exists_lt_kappa_lower_bound if θ < κ and exists_kappa_lower_bound if θ = κ.
   The latter asks for strict successor increases of heights, which follow from
   strict increase of the original chain. Cofinality gives a lower bound for
   the full prefix. For an internal order isomorphism use ordCollapse_graph_mem,
   isOrdinal_ordType and ordCollapse_mem_iff_of_ordinals, importing
   Forcing/LargeCardinals/Supercompact.lean explicitly for those elementary
   ordinal lemmas, as BucketDGCH already does. They need no supercompact.
   The code for this argument is additional work. It is unnecessary to assert
   or formalise closure for all possible decreasing chains.

2. Given a condition forcing a name to be a function f : λ → A for ground
   A, build in M a decreasing sequence p_ξ below that condition, of length λ,
   with strictly increasing heights, deciding f(ξ) = a_ξ. At a nonzero limit
   use step 1. At a successor first increase height by one, then strengthen
   to decide the value. The public exists_strict_kappa_chain in
   HigherSouslinGCH.lean:4317 provides the template. Its current length is κ,
   so adapt the recursion for λ. Use definable3_forcesCheckPairMem,
   exists_generic, truth_mem and monotonicity of ForcesMem to obtain the
   definable dense decisions. The graph ξ ↦ a_ξ must belong to M by separation
   from λ × A using the chain, forcing relation and name. Each prefix of this
   ground function is forced by a *single* p_δ. A lower bound for the entire
   λ-chain is unnecessary. This statement does not assert that f belongs to M.

3. If cellularity fails in an extension, there is an injection f from λ into
   pairs indexing disjoint basic opens. Use the truth lemma to fix a condition
   forcing this property. Apply step 2 with A = λ × ω. The resulting a_ξ are
   distinct and their basic opens pairwise disjoint in the ground model.
   For any two indices, take a generic containing a condition deciding both.
   The corresponding opens are fixed ground sets. This contradicts the ground
   cellularity bound via the range of the ground function.

4. For D1, a failure of the covering bound has a witnessing f : λ → ω for which
   even the first δ selected opens fail to cover for every δ < λ, since any
   such δ has size at most ℵ₁. Fix a condition forcing this bounded-prefix
   failure. Step 2 gives a ground selection a_ξ. The ground D1 bound gives an
   internal subcover indexed by a set of size at most ℵ₁, bounded in λ by
   regularity. A single p_δ decides the entire covering prefix. A generic
   containing it contradicts the forced failure. Use the bounded-prefix
   formulation to simplify the truth-lemma formula.

5. The fixed conditions in steps 3–4 can be obtained using explicit formulas for
   bad selections and the truth lemma. An alternative is to define in M the set
   of good prefixes for each test and show that conditions deciding some good
   prefix are dense below a condition forcing functionality. For cellularity
   a good prefix exhibits a collision or an intersecting pair. For D1 it covers
   λ. The generic meets this definable dense set. This version avoids a forced
   formula quantifying over all covers. In either approach include the internal
   definability proofs. An arbitrary externally chosen enumeration of M or
   an external sequence of decisions would not support applying D in M.

Finally take the three surviving trees and the two original bases in the last
model. Reuse the satisfaction equivalences in their respective forcing files and
the ambient iff lemmas in Cardinals/GchConsistency.lean. Either package the four
sentences directly or use ConsistentWithZFC.and on the two old bundles with this
joint model and simplify the repeated GCH by .congr.

## Alternative with D as the final forcing

Start at exists_ctm_gch_higherSouslinTrees123. Repeat the last 25 lines of
exists_ctm_gch_leftSepBase over this model. These rely only on GCH. Extract a public
generic-extension lemma in BucketDGCH around those private generic base results,
leaving their proofs intact. The public leftSepBasePoset_countablyClosed,
leftSepBasePoset_aleph2_cc, leftSepBasePoset_P_size and
countablyClosed_aleph2CC_small_preserves_gchIn give the forcing bounds and GCH.
Use aleph2CC_and_countablyClosed_preserves_alephNat and
aleph2CC_and_countablyClosed_preserves_cardSuccIn. The size bound ≤ ℵ₂
allows small_poset_preserves_higherSouslinTree at λ = ℵ₂ and ℵ₃, i.e. for
heights ℵ₃ and ℵ₄. The height ℵ₂ tree would need size ≤ ℵ₁. Countable closure's
preservation of an ordinary ω₁-Souslin tree does not cover this case either.

The following strengthens the existing reflection argument at the missing height.
It avoids an internal Δ-system theorem for countable sets. The repository's
Internal/DeltaSystem.lean only handles finite sets.

* Suppose p₀ forces an injection from ω₂ into an antichain of the old ℵ₂ tree T.
  HigherSouslinGCH.lean:977 has a private exists_p0_forces_antichain_inj.
  In the ground model consider triples (q,β,t) where q extends p₀, β ∈ Dom(q)
  and q forces f(β) = t ∈ T. The relation is definable from the forcing name.
  Every β occurs since values can be decided and the domain can be enlarged.
* At each cutoff d < ω₂ classify (q,β) with β ≥ d by their LeftSepBaseIsomOver
  type fixing coordinates below d. There are at most ℵ₁ classes by the current
  coding lemmas, using a fixed dummy natural number. Per class take the
  prefix-minimal associated tree nodes. They are an antichain, hence at most
  ℵ₁ in the ground model, and every associated node extends one by minimizing
  prefix length. Choose one representative triple per minimal node per class.
  All these domains together are bounded below a single y < ω₂ with y > d.
  This replaces the one representative per class in exists_leftSepBase_reps_bound.
* Close an increasing chain of length ω₁ under these bounds, as in
  exists_leftSepBase_reflection_seq. Let γ be its supremum below ω₂. Pick a triple
  (q,γ,t). Countability of Dom(q) bounds Dom(q) ∩ γ below some chain member d.
  The next bound supplies a representative (p,α,s) with Dom(p) ⊆ γ, α ≥ d and
  s ⊆ t. Their common root is the part below d. Off-root domains are ordered,
  so leftSepBase_amalgamate with empty targets gives a common extension. It forces
  comparable nodes at α < γ, a contradiction.

This route entails changing or reproducing the representative and reflection
steps. The coding and amalgamation arguments themselves can remain intact.
Relevant private declarations include exists_leftSepBase_extend_domain,
leftSepBase_amalgamate, LeftSepBaseIsomOver and the code, boundedness and reflection
helpers near lines 5600–8063. Keeping a few new wrapper lemmas in the same file
or exposing a few helpers is enough. There is no reason to rewrite 7,000 lines.

## Scale and fallback

Estimates are orders of magnitude from adjacent proofs, not build evidence.

* The recommended route needs roughly 900–1,700 new Lean lines across cofinal
  reindexing, the decision chain, two preservation tests and CTM packaging.
  The major cost is internal definability and satisfaction. It is suitable for
  separate cofinality/recursion, preservation, and assembly parcels once a
  common decision-chain statement is fixed. No BucketDGCH private API change
  is needed. The successor extension helper exists_step_ext and the higher-level
  higherSouslinPoset_height_dense are both public in HigherSouslinGCH.
* The D-last route likely takes 1,000–2,000 lines and more interaction with
  private coding lemmas. Independent work on the two approaches is unnecessary.
* A smaller D-last checkpoint can omit T₁ and use just the other two trees.
  Cases 2–4 in ClassicSixWitnesses.bucketBRanks_realised need only T₂ and T₃.
  Only rank (0,1,1,2,2,0,1,2) is lost. This gives a conditional 303 lower bound
  with a jointly certified premise, after extracting the generic D lemma and
  supplying the shorter two-tree sentence and faithfulness argument. Estimate
  200–400 lines. There is no preexisting certificate for that premise either.

This research note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
