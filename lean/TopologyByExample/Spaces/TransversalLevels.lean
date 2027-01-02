/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Sharp
public import TopologyByExample.Theorems.Transversal.Scale
public import TopologyByExample.Theorems.AlphaSpreadOnePoint
public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.AlphaPsiFrechet
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.MapMonotonicity
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.PsiDiscreteCovers
import TopologyByExample.Spaces.PsiProfiles
import TopologyByExample.Theorems.DeltaSetSpaceCover
import TopologyByExample.Theorems.DeltaSetSpaceRank
import TopologyByExample.Theorems.DiscreteCoversPerfect
import TopologyByExample.Theorems.TsabanSelection.Gaps
import all TopologyByExample.Theorems.Transversal.Levels.Examples
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaPsiFrechet
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The tagged level space and compactum

A single unbounded family of strictly increasing functions supplies two
examples. A subset of the integers converges to zero in the first example
exactly when its copy converges to infinity in the second. Both satisfy
the partial transversal dichotomy and fail the full one. We include all
finite supports among the labels so the punctured compactum fails normality.
Mapping zero to infinity and keeping positive integers fixed embeds the
countable space into the compactum. Both have character and weight 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.TaggedLevels

open CardinalCharacteristics PsiPartitions Alpha.TransversalLevels ScaleSets Ellentuck

/-- Fix an unbounded family admitting eventually different selections. -/
def functions : Set (ℕ → ℕ) := Alpha.TransversalScale.exists_small_family.choose

/-- The properties used to construct the spaces and test their levels. -/
theorem specification :
    #functions ≤ boundingNumber ∧ (∀ f ∈ functions, StrictMono f) ∧
      (∀ g : ℕ → ℕ, ∃ f ∈ functions, ¬ (∀ᶠ n in atTop, f n ≤ g n)) ∧
      ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
        ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ functions, ∀ᶠ n in atTop, m n ≠ f n :=
  Alpha.TransversalScale.exists_small_family.choose_spec

/-- Unboundedness forces the cardinal upper bound to be exact. -/
theorem size : #functions = boundingNumber :=
  family_size specification.1 specification.2.2.1

/-- Adjoin the countable set of all finite supports to the range codes. -/
def codes : Set Bits := withFiniteSupport (Subtype.val : functions → ℕ → ℕ)

/-- The extra labels leave the cardinality unchanged. -/
theorem size_codes : #codes = #functions := by
  have hi : Injective (fun i : functions ↦ rangeCode i.val) :=
    fun i j h ↦ Subtype.ext (rangeCode_injective_on_strictMono
      (specification.2.1 _ i.property) (specification.2.1 _ j.property) h)
  have h := aleph0_lt_boundingNumber.le.trans_eq size.symm
  apply le_antisymm
  · exact (mk_union_le _ _).trans ((add_le_add
      (le_aleph0_iff_set_countable.mpr countable_finiteSupport)
      (mk_range_eq _ hi).le).trans (Cardinal.add_eq_right h h).le)
  · exact (mk_range_eq _ hi).ge.trans (mk_le_mk_of_subset subset_union_right)

/-- Fix a bijection onto the enlarged set of labels. -/
def code : functions ≃ codes := (Cardinal.eq.mp size_codes.symm).some

/-- Each function contributes a tagged singleton trace and a tagged interval trace. -/
def family : Data functions := paths code.toEmbedding Subtype.val

/-- Testing all traces with the family indices suffices. -/
private theorem avoids_iff (A : Set ℕ) :
    Alpha.Orthogonal.Avoids (range family.trace) A ↔
      ∀ i : functions, (A ∩ family.trace i).Finite :=
  forall_mem_range

/-- The integers with the orthogonal topology at zero. -/
def Space := ℕ

instance : TopologicalSpace Space := Alpha.Orthogonal.topology (range family.trace)

instance : Nontrivial Space := inferInstanceAs (Nontrivial ℕ)

instance : DecidableEq Space := inferInstanceAs (DecidableEq ℕ)

namespace Space

/-- The only nonisolated point. -/
def origin : Space := (0 : ℕ)

/-- A subset converges to the origin exactly when it meets each combined trace finitely. -/
theorem converges (A : Set ℕ) :
    Alpha.Converges origin A ↔ ∀ i : functions, (A ∩ family.trace i).Finite :=
  (Alpha.Orthogonal.converges_iff _ _).trans (avoids_iff _)

/-- The carrier is countably infinite. -/
theorem countably_infinite : #Space = ℵ₀ := mk_nat

/-- The simultaneous positive properties of the countable model. -/
private theorem profile : T2Space Space ∧ AlmostDiscreteSpace Space ∧
    StronglyFrechetUrysohn Space ∧ Alpha.Space .three Space :=
  countable_profile code.toEmbedding Subtype.val

/-- A nonzero singleton and its complement separate any two distinct points. -/
theorem hausdorff : T2Space Space := profile.1

/-- A level gives an infinite convergent set at the origin. -/
theorem almost_discrete : AlmostDiscreteSpace Space := profile.2.1

/-- Only the origin can remain after the first derivative. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace Space := by
  have := almost_discrete
  exact ⟨2, second_empty⟩

/-- Decreasing sets admit convergent choices. -/
theorem strongly_frechet : StronglyFrechetUrysohn Space := profile.2.2.1

/-- Infinite capture on infinitely many sets. -/
theorem alpha_three : Alpha.Space .three Space := profile.2.2.2

/-- The partial dichotomy holds at every point. -/
theorem partial_dichotomy : Alpha.PartialTransversalDichotomy Space :=
  Alpha.partial_of_three alpha_three

/-- The countable space has countable strong fan tightness. -/
theorem strong_fan : FanTightness .one Space := by
  have := strongly_frechet.frechet
  exact FanTightness.of_frechet_alphaFour (Alpha.three_four alpha_three)

/-- The levels and columns on the two tags give the respective obstructions at zero. -/
theorem obstructions : ¬Alpha.FullAt origin ∧ ¬Alpha.Selects .two origin :=
  countable_obstructions code.toEmbedding (fun i ↦ specification.2.1 _ i.property)
    (unbounded specification.2.2.1) (selections specification.2.2.2)

/-- The second tag rules out α₂. -/
theorem not_alpha_two : ¬Alpha.Space .two Space := fun h ↦ obstructions.2 (h.out origin)

/-- The first tag rules out the full dichotomy. -/
theorem not_full : ¬Alpha.FullTransversalDichotomy Space :=
  fun h ↦ obstructions.1 (h.out origin)

end Space

/-- The one-point compactification of the Ψ-space of the same combined traces. -/
def Compactum := family.compactum

instance : TopologicalSpace Compactum := inferInstanceAs (TopologicalSpace family.compactum)

instance : Nontrivial Compactum :=
  ⟨(∞ : family.compactum), (↑(family.pt 0) : family.compactum), (coe_ne_infty _).symm⟩

namespace Compactum

/-- The point added in the one-point compactification. -/
def apex : Compactum := (∞ : family.compactum)

/-- The isolated natural points. -/
def ground : ℕ → Compactum := Alpha.Psi.ground (range family.trace)

/-- A set converges to infinity exactly when its natural points meet each
combined trace finitely. -/
theorem converges (A : Set Compactum) :
    Alpha.Converges apex A ↔ ∀ i : functions, (ground ⁻¹' A ∩ family.trace i).Finite :=
  (Alpha.Psi.converges family.almostDisjoint _).trans (avoids_iff _)

/-- The punctured compactum admits a continuous injection into the Cantor square. -/
theorem injection : ∃ g : family.Space → Bits × Bits, Continuous g ∧ Injective g :=
  continuous_injection code.toEmbedding Subtype.val

/-- This compactification realizes the sharp bounds at 𝔟. -/
theorem profile : CompactWitness boundingNumber Compactum := by
  rw [← size]
  exact compact_of_labels specification.2.1 specification.2.2.1 specification.2.2.2
    code.toEmbedding

/-- The space is compact. -/
theorem compact : CompactSpace Compactum := profile.1

/-- Compact neighbourhoods in the Ψ-space separate its points from infinity. -/
theorem hausdorff : T2Space Compactum := profile.2.1

/-- The isolated ground points are dense. -/
theorem separable : SeparableSpace Compactum := profile.2.2.1

/-- Every subspace of the compactification is realcompact. -/
theorem hereditarily_realcompact : HereditarilyRealcompactSpace Compactum :=
  profile.2.2.2.1

/-- On the punctured space every set is Gδ. To get the Δ property on the whole
space extend a majorant by its prescribed bound at infinity. -/
theorem delta : DeltaSetSpace Compactum := by
  have : SigmaClosedDiscreteSpace family.Space := PsiSpace.sigmaClosedDiscrete
  have hd : DeltaSetSpace family.Space :=
    EverySubsetGDelta.deltaSet SigmaClosedDiscreteSpace.isGδ
  change DeltaSetSpace (OnePoint family.Space)
  refine DeltaSetSpace.iff_majorants.mpr fun u ↦ ?_
  obtain ⟨g, hg, hc⟩ := DeltaSetSpace.iff_majorants.mp hd (fun x ↦ u x)
  let v : OnePoint family.Space → ℕ :=
    OnePoint.rec (u ∞) (fun x ↦ max (u ∞) (g x))
  refine ⟨v, OnePoint.rec le_rfl (fun x ↦ (hg x).trans (le_max_right _ _)), fun n ↦ ?_⟩
  by_cases hn : u ∞ ≤ n
  · apply (OnePoint.isClosed_iff_of_mem (show ∞ ∈ {x | v x ≤ n} from hn)).mpr
    change IsClosed {x | max (u ∞) (g x) ≤ n}
    simpa only [max_le_iff, hn, true_and] using hc n
  have hv : ∀ x, u ∞ ≤ v x := OnePoint.rec le_rfl (fun _ ↦ le_max_left _ _)
  rw [eq_empty_iff_forall_notMem.mpr (show ∀ x, x ∉ {y | v y ≤ n} from
    fun x hx ↦ hn ((hv x).trans hx))]
  exact isClosed_empty

/-- The tips give an uncountable discrete subspace. -/
theorem not_countable_spread : ¬CountableSpread Compactum := by
  intro h
  have : Uncountable functions := aleph0_lt_mk_iff.mp (aleph0_lt_boundingNumber.trans_eq size.symm)
  have : CountableSpread family.Space := onePoint_countableSpread_iff.mp h
  exact family.not_countableExtent countableExtent_of_countableSpread

/-- Both the whole space and its first derivative have size 𝔟.
The second derivative is precisely the locus of failure of the full dichotomy. -/
theorem derivatives :
    #Compactum = boundingNumber ∧ #(cbDerivedSet (univ : Set Compactum)) = boundingNumber ∧
    cbDerivedSetIter 2 (univ : Set Compactum) = {apex} ∧
    {x : Compactum | ¬Alpha.FullAt x} = {apex} := by
  have : Infinite functions := aleph0_le_mk_iff.mp (aleph0_lt_boundingNumber.le.trans_eq size.symm)
  obtain ⟨-, -, -, -, hX, hD, -⟩ := profile
  have hd : cbDerivedSetIter 2 (univ : Set Compactum) = {apex} := family.second_derivative
  exact ⟨hX, hD, hd, profile.failure_locus.trans hd⟩

/-- The compactum has cardinality ℵ₁ when 𝔟 is ℵ₁. -/
theorem cardinality_aleph_one (hb : boundingNumber = ℵ₁) : #Compactum = ℵ₁ :=
  derivatives.1.trans hb

/-- The compactum has size greater than ℵ₁ when 𝔟 does. -/
theorem not_cardinality_aleph_one (hb : boundingNumber ≠ ℵ₁) : #Compactum ≠ ℵ₁ :=
  fun h ↦ hb (derivatives.1.symm.trans h)

/-- Under CH the compactum has cardinality continuum. -/
theorem cardinality_continuum (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : #Compactum = 𝔠 :=
  derivatives.1.trans (bounding_dominating_eq_of_ch hc).1

/-- CH rules out size strictly below the continuum. -/
theorem not_cardinality_less (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ #Compactum < 𝔠 :=
  (cardinality_continuum hc).ge.not_gt

/-- If 𝔟 is ℵ₁ and CH fails, the compactum has size below the continuum. -/
theorem cardinality_less (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    #Compactum < 𝔠 :=
  (cardinality_aleph_one hb).trans_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm)

/-- A small bounding number and failure of CH rule out size continuum. -/
theorem not_cardinality_continuum (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    #Compactum ≠ 𝔠 := (cardinality_less hb hc).ne

/-- The third derivative is empty. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace Compactum := by
  obtain ⟨-, -, -, -, -, -, he, -⟩ := profile
  exact ⟨3, he⟩

/-- Strong Fréchet selection extends to infinity by the continuous injection. -/
theorem strongly_frechet : StronglyFrechetUrysohn Compactum := by
  obtain ⟨-, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- The compactum has countable strong fan tightness. -/
theorem strong_fan : FanTightness .one Compactum := by
  obtain ⟨-, -, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- Infinite capture on infinitely many sets. -/
theorem alpha_three : Alpha.Space .three Compactum := by
  obtain ⟨-, -, -, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- The second tag rules out α₂. -/
theorem not_alpha_two : ¬Alpha.Space .two Compactum := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- The partial dichotomy holds at every point. -/
theorem partial_dichotomy : Alpha.PartialTransversalDichotomy Compactum := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- The first tag rules out the full dichotomy. -/
theorem not_full : ¬Alpha.FullTransversalDichotomy Compactum := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, h, -⟩ := profile
  exact h

/-- The height-zero point in the second tag over a given word. -/
private def zeroPoint (s : ℕ) : ℕ := tag 1 (Nat.pair s 0)

private theorem zero_mem (i : functions) (n : ℕ) :
    zeroPoint (prefixCode (code i).val n) ∈ family.trace i :=
  mem_iUnion.mpr ⟨1, _, mem_iUnion.mpr ⟨n, 0, ⟨le_rfl, Nat.zero_le _⟩, rfl⟩, rfl⟩

/-- Membership of the height-zero points in a partitioner eventually distinguishes
the finite supports from the range codes. -/
private theorem open_test (h : NormalSpace family.Space) :
    ∃ U : ℕ → Set Bits, (∀ n, IsOpen (U n)) ∧
      ∀ x ∈ codes, ∀ᶠ n in atTop, x ∈ U n ↔ x ∈ ScaleSets.finiteSupport := by
  obtain ⟨Z, hZ, hZ'⟩ := family.normalSpace_iff.mp h
    {i | (code i).val ∈ ScaleSets.finiteSupport}
  refine ⟨fun n ↦ {x | zeroPoint (prefixCode x n) ∈ Z}, fun n ↦ ?_, fun x hx ↦ ?_⟩
  · exact (branches.isOpen_codes (X := univ) (zeroPoint ⁻¹' Z) n).preimage
      (show Continuous (fun y : Bits ↦ (⟨y, mem_univ y⟩ : (univ : Set Bits))) from
        continuous_id.subtype_mk _)
  obtain ⟨i, hi⟩ := code.surjective ⟨x, hx⟩
  have he : (code i).val = x := congrArg Subtype.val hi
  subst x
  have hin : Injective (fun n ↦ zeroPoint (prefixCode (code i).val n)) :=
    fun _ _ h' ↦ prefixCode_length (Nat.pair_eq_pair.mp (injective_tag 1 h')).1
  rw [← Nat.cofinite_eq_atTop]
  by_cases hx' : (code i).val ∈ ScaleSets.finiteSupport
  · exact ((hZ i hx').preimage hin.injOn).subset fun n hn ↦
      ⟨zero_mem i n, fun hz ↦ hn (iff_of_true hz hx')⟩
  refine ((hZ' i hx').preimage hin.injOn).subset fun n hn ↦ ⟨zero_mem i n, ?_⟩
  exact by_contradiction fun hz ↦ hn (iff_of_false hz hx')

/-- An open test eventually accepting every finite support must accept some range
code infinitely often, by the long gaps in one member of the unbounded family. -/
theorem not_normal_punctured : ¬NormalSpace family.Space := by
  intro h
  obtain ⟨U, ho, hu⟩ := open_test h
  have hf (x) (hx : x ∈ ScaleSets.finiteSupport) : ∀ᶠ n in atTop, x ∈ U n :=
    (hu x (.inl hx)).mono fun _ hn ↦ hn.mpr hx
  choose n hn l _ hl using fun k ↦ exists_capture ho hf k k
  obtain ⟨i, hi⟩ := exists_frequent_gaps (fun i : functions ↦ specification.2.1 _ i.property)
    (unbounded specification.2.2.1) l
  have he := (tendsto_atTop_mono hn tendsto_id).eventually
    (hu (rangeCode i.val) (.inr (mem_range_self i)))
  obtain ⟨k, hk, he'⟩ := (hi.and_eventually he).exists
  apply rangeCode_notMem_finiteSupport (specification.2.1 _ i.property)
  exact he'.mp (hl k _ (by rwa [support_rangeCode]))

/-- The punctured subspace witnesses failure of complete normality. -/
theorem not_completely_normal : ¬CompletelyNormalSpace Compactum :=
  not_completelyNormalSpace_onePoint not_normal_punctured

open Cardinals

/-- The weight of the compactum and the character and pseudocharacter of both
the compactum and its first derivative attain the same sharp bound. -/
theorem character_weight :
    pseudocharacter Compactum = boundingNumber ∧ character Compactum = boundingNumber ∧
    weight Compactum = boundingNumber ∧
    pseudocharacter ↥(cbDerivedSet (univ : Set Compactum)) = boundingNumber ∧
    character ↥(cbDerivedSet (univ : Set Compactum)) = boundingNumber := by
  have := compact
  have := hausdorff
  have hp : boundingNumber ≤ pseudocharacter Compactum :=
    profile.exact_derived.1.ge.trans (pseudocharacter_le_of_isEmbedding IsEmbedding.subtypeVal)
  have hc := hp.trans (pseudocharacter_le_character Compactum)
  have hw : weight Compactum ≤ boundingNumber :=
    (Standard.weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
      (max_le aleph0_lt_boundingNumber.le derivatives.1.le))
  have hcw := (character_le_weight Compactum).trans hw
  exact ⟨hp.antisymm' ((pseudocharacter_le_character _).trans hcw), hc.antisymm' hcw,
    hw.antisymm (hc.trans (character_le_weight _)), profile.exact_derived⟩

end Compactum

namespace Space

/-- At zero a set is open exactly when the complement is covered by finitely
many traces and a finite set of exceptions. -/
theorem open_iff {V : Set Space} (h₀ : origin ∈ V) :
    IsOpen V ↔ Alpha.Psi.Bounded (range family.trace) Vᶜ := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨S, hs, hi, ha⟩ := (Alpha.Psi.frechet_iff family.almostDisjoint).mp
      Compactum.strongly_frechet.frechet _ hn
    exact hi ((h h₀ S ha).subset fun _ hx ↦ ⟨hx, hs hx⟩)
  rintro ⟨F, hf⟩ _ S ha
  have h := F.finite_toSet.biUnion (t := fun a ↦ S ∩ a.val) fun a _ ↦ ha a.val a.property
  refine (h.union hf).subset fun n hn ↦ or_iff_not_imp_right.mpr fun hx ↦ ?_
  have hn' : n ∈ ⋃ a ∈ F, a.val := by_contradiction fun h' ↦ hx ⟨hn.2, h'⟩
  obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp hn'
  exact mem_iUnion₂.mpr ⟨a, ha, hn.1, hna⟩

/-- Send zero to infinity and retain the other natural points. -/
def intoCompact (x : Space) : Compactum :=
  if x = origin then Compactum.apex else Compactum.ground x

private theorem continuous_into : Continuous intoCompact := by
  apply continuous_def.mpr
  intro U hu
  by_cases h : origin ∈ intoCompact ⁻¹' U
  · apply (open_iff h).mpr
    apply (Alpha.Psi.bounded_iff family.almostDisjoint).mpr
    intro hc
    obtain ⟨_, hy, n, hn, rfl⟩ := mem_closure_iff.mp hc _ hu h
    apply hn
    change intoCompact n ∈ U
    unfold intoCompact
    split
    · exact h
    exact hy
  exact fun h' ↦ (h h').elim

/-- The countable example is the subspace of infinity and the positive integers. -/
theorem embedding : IsEmbedding intoCompact := by
  have hi : Injective intoCompact := by
    intro x y h
    unfold intoCompact at h
    split at h <;> split at h
    · exact ‹x = origin›.trans ‹y = origin›.symm
    · exact (coe_ne_infty _ h.symm).elim
    · exact (coe_ne_infty _ h).elim
    exact Alpha.Psi.injective (range family.trace) h
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (continuous_into.tendsto x)) (fun U hU ↦ ?_), hi⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  by_cases he : x = origin
  · have h₀ : origin ∈ V := he ▸ hx
    have hn := (Alpha.Psi.bounded_iff family.almostDisjoint).mp ((open_iff h₀).mp ho)
    refine mem_comap.mpr ⟨(closure (Compactum.ground '' Vᶜ))ᶜ,
      isClosed_closure.isOpen_compl.mem_nhds ?_, ?_⟩
    · rw [intoCompact, ite_eq_left he]
      exact hn
    intro y hy
    apply hv
    by_contra h
    have h' : y ≠ origin := fun e ↦ h (e.symm ▸ h₀)
    apply hy
    rw [intoCompact, ite_eq_right h']
    exact subset_closure (mem_image_of_mem _ h)
  have h : IsOpen {intoCompact x} := by
    rw [intoCompact, ite_eq_right he]
    change IsOpen {(↑(PsiSpace.nat x : family.Space) : OnePoint family.Space)}
    simpa only [image_singleton] using
      (isOpenEmbedding_coe.isOpenMap _
        (PsiSpace.isOpen_singleton_nat (𝒜 := range family.trace) x))
  refine mem_comap.mpr ⟨_, h.mem_nhds (mem_singleton _), fun y hy ↦ ?_⟩
  exact (hi hy).symm ▸ hv hx

open Cardinals

/-- This countable subspace already has the character and weight of the compactum. -/
theorem character_weight : character Space = boundingNumber ∧ weight Space = boundingNumber := by
  have hc : boundingNumber ≤ character Space := by
    refine le_of_not_gt fun h ↦ not_alpha_two (Alpha.one_two ⟨fun x ↦ ?_⟩)
    apply Alpha.HasBaseModFinite.one (κ := character Space) _ (by rwa [Cardinal.lift_id])
    obtain ⟨B, hb, hs, hk⟩ := (character_le_iff (aleph0_le_character Space)).mp le_rfl x
    refine ⟨B, ⟨fun b h' ↦ (hb b h').1.mem_nhds (hb b h').2, fun U hu ↦ ?_⟩, hk⟩
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨b, h', hsub⟩ := hs V ho hx
    exact ⟨b, h', by rw [sdiff_eq_empty.mpr (hsub.trans hv)]; exact finite_empty⟩
  have hw := (Standard.weight_le_of_embedding embedding).trans_eq
    Compactum.character_weight.2.2.1
  exact ⟨hc.antisymm' ((character_le_weight _).trans hw),
    hw.antisymm (hc.trans (character_le_weight _))⟩

end Space

end TopologyByExample.TaggedLevels
