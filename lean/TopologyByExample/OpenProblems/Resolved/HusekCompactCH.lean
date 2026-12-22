/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.JuhaszCompact
import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LindelofCharacterBound

/-!
# Sequentiality of compacta with small Hušek number under CH

A convergent injective sequence of length ω₁ contradicts the Hušek bound.
Under CH this makes every separable closed subspace first countable. By the
free sequence theorem and the convergent sequence argument of Juhász and
Szentmiklóssy, the whole compactum then has countable tightness. Taking
closures of countable sets now suffices to test sequential closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.HusekCompactCH

open Cardinal Set TopologicalSpace Filter Function Topology Opit2Ch18To37

variable {X : Type} [TopologicalSpace X]

private theorem no_long (h : HasHusekNumberLeAlephOne X) {s : OmegaOne → X} {x : X}
    (hs : Injective s) (ht : Tendsto s atTop (𝓝 x)) : False := by
  have hr : #(range s) = ℵ₁ := by
    rw [mk_range_eq _ hs]
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  let A := range s \ {x}
  have ha : #A = ℵ₁ := by
    refine le_antisymm ((mk_le_mk_of_subset sdiff_subset).trans_eq hr)
      (aleph_one_le_iff.mpr (lt_of_not_ge fun hc ↦ ?_))
    have hsub : range s ⊆ insert x A := fun y hy ↦
      or_iff_not_imp_left.mpr fun hn ↦ ⟨hy, hn⟩
    exact aleph0_lt_aleph_one.not_ge (hr.ge.trans
      (le_aleph0_iff_set_countable.mpr (((le_aleph0_iff_set_countable.mp hc).insert x).mono hsub)))
  obtain ⟨U, hu, hx, he⟩ := h x A (fun hm ↦ hm.2 rfl)
    (ha.symm ▸ isRegular_aleph_one) ha.ge
  obtain ⟨a, hat⟩ := eventually_atTop.1 (ht.eventually (hu.eventually_mem hx))
  have hsub : A \ U ⊆ s '' Iio a := by
    rintro _ ⟨⟨⟨i, rfl⟩, _⟩, hn⟩
    exact ⟨i, lt_of_not_ge fun hia ↦ hn (hat i hia), rfl⟩
  exact aleph0_lt_aleph_one.not_ge ((he.trans ha).ge.trans
    (le_aleph0_iff_set_countable.mpr (((OmegaOne.countable_Iio a).image s).mono hsub)))

variable [CompactSpace X] [T2Space X]

private theorem local_first (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : HasHusekNumberLeAlephOne X)
    (D : Set X) (hd : D.Countable) : FirstCountableTopology (closure D) := by
  have : Countable D := hd.to_subtype
  have : SeparableSpace (closure D) :=
    SeparableSpace.of_denseRange (inclusion (subset_closure (s := D)))
      ((denseRange_inclusion_iff _).mpr subset_rfl)
  have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  intro x
  by_contra hn
  obtain ⟨s, hs, ht⟩ := HusekSequences.long_sequence ch x hn
  exact no_long h (Subtype.val_injective.comp hs) ((continuous_subtypeVal.tendsto x).comp ht)

private theorem tight (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : HasHusekNumberLeAlephOne X) :
    CountablyTightSpace X := by
  by_contra hn
  obtain ⟨s, hs⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  obtain ⟨t, x, hi, ht⟩ := HusekSequences.limit_of_free
    (HusekSequences.no_cube (local_first ch h)) s hs
  exact no_long h hi ht

/-- TBE-OP-1704 holds under CH. -/
public theorem sequential (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ArhangelskiiBuzyakovaCompactHusekLeAlephOneSequential := by
  intro Y t hc ht h
  constructor
  intro F hf
  apply isClosed_of_closure_subset
  intro y hy
  obtain ⟨D, hd, hdc, hdy⟩ := (tight ch h).out F y hy
  have := local_first ch h D hdc
  have hy' : (⟨y, hdy⟩ : closure D) ∈ closure (Subtype.val ⁻¹' D) := by
    rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr subset_closure]
    exact hdy
  obtain ⟨s, hs, hl⟩ := mem_closure_iff_seq_limit.mp hy'
  exact hf (fun n ↦ hd (hs n)) ((continuous_subtypeVal.tendsto _).comp hl)

private theorem isolate (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : HasHusekNumberLeAlephOne X)
    (x : X) (D : Set X) (hd : D.Countable) :
    ∃ K : Set X, IsClosed K ∧ IsGδ K ∧ x ∈ K ∧ ∀ y ∈ closure D, y ∈ K → y = x := by
  let S := closure (insert x D)
  have : FirstCountableTopology S := local_first ch h _ (hd.insert x)
  let p : S := ⟨x, subset_closure (mem_insert _ _)⟩
  obtain ⟨U, hu, he⟩ := (IsGδ.singleton p).eq_iInter_nat
  choose V hv hvu using fun n ↦ isOpen_induced_iff.mp (hu n)
  have hx (n) : x ∈ V n := by
    have hp := mem_iInter.mp (show p ∈ ⋂ n, U n from he ▸ mem_singleton p) n
    rw [← hvu n] at hp
    exact hp
  choose Z hc hg hxz hdis using fun n ↦
    Solutions.TbeOp0080.exists_isClosed_isGδ_mem_disjoint (hv n).isClosed_compl
      (notMem_compl_iff.mpr (hx n))
  refine ⟨⋂ n, Z n, isClosed_iInter hc, IsGδ.iInter hg, mem_iInter.mpr hxz, ?_⟩
  intro y hy hz
  let q : S := ⟨y, closure_mono (subset_insert x D) hy⟩
  have hqp : q ∈ ({p} : Set S) := by
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    rw [← hvu n]
    exact notMem_compl_iff.mp (disjoint_left.mp (hdis n) (mem_iInter.mp hz n))
  exact congrArg Subtype.val (show q = p from hqp)

/-- Under CH a compact Hausdorff space with small Hušek number is first countable.
Assuming a point is not Gδ, recursively choose other points in closed Gδ sets
isolating it from the closures of earlier stages. Countable tightness then
forces the original point to be the only cluster point. -/
public theorem first (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : HasHusekNumberLeAlephOne X) :
    FirstCountableTopology X := by
  classical
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  intro x
  by_contra hn
  choose! K hc hg hx hi using isolate ch h x
  have pick (a : OmegaOne) (g : ∀ b, b < a → X) :
      ∃ y : X, y ≠ x ∧ ∀ b (hb : b ≤ a),
        y ∈ K (range fun i : Iio b ↦ g i (lt_of_lt_of_le i.property hb)) := by
    let D (b : Iic a) := range fun i : Iio b.val ↦ g i (lt_of_lt_of_le i.property b.property)
    have hD (b) : (D b).Countable := by
      have := (OmegaOne.countable_Iio b.val).to_subtype
      exact countable_range _
    have := (OmegaOne.countable_Iic a).to_subtype
    by_contra he
    apply hn
    have eq : (⋂ b, K (D b)) = {x} := by
      ext y
      constructor
      · intro hy
        by_contra hne
        exact he ⟨y, hne, fun b hb ↦ mem_iInter.mp hy ⟨b, hb⟩⟩
      · rintro rfl
        exact mem_iInter.mpr fun b ↦ hx _ (hD b)
    rw [← eq]
    exact IsGδ.iInter fun b ↦ hg _ (hD b)
  let step (a : OmegaOne) (g : ∀ b, b < a → X) := (pick a g).choose
  let s : OmegaOne → X := wellFounded_lt.fix step
  let D (b : OmegaOne) := range fun i : Iio b ↦ s i
  have spec (a) : s a ≠ x ∧ ∀ b ≤ a, s a ∈ K (D b) := by
    have he : s a = step a (fun i _ ↦ s i) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (pick a (fun i _ ↦ s i)).choose_spec
  have hD (b) : (D b).Countable := by
    have := (OmegaOne.countable_Iio b).to_subtype
    exact countable_range _
  have inj : Injective s := by
    have ne (a b) (hab : a < b) : s a ≠ s b := by
      intro hab'
      have hm : s b ∈ D b := ⟨⟨a, hab⟩, hab'⟩
      exact (spec b).1 (hi _ (hD b) _ (subset_closure hm) ((spec b).2 b le_rfl))
    intro a b he
    exact le_antisymm (le_of_not_gt fun hb ↦ ne _ _ hb he.symm) (le_of_not_gt fun ha ↦ ne _ _ ha he)
  apply no_long h inj (x := x)
  apply tendsto_nhds_of_unique_mapClusterPt
  intro y hy
  have hcl : y ∈ closure (range s) :=
    isClosed_closure.mem_of_mapClusterPt hy (Eventually.of_forall fun i ↦
      subset_closure (mem_range_self i))
  obtain ⟨A, ha, hcount, hya⟩ := (tight ch h).out _ y hcl
  obtain ⟨a, hab⟩ := OmegaOne.bddAbove_of_countable (hcount.preimage inj)
  obtain ⟨b, hb⟩ := exists_gt a
  have hsub : A ⊆ D b := by
    intro z hz
    obtain ⟨i, rfl⟩ := ha hz
    exact ⟨⟨i, lt_of_le_of_lt (hab (show i ∈ s ⁻¹' A from hz)) hb⟩, rfl⟩
  refine hi _ (hD b) y (closure_mono hsub hya) ((hc _ (hD b)).mem_of_mapClusterPt hy ?_)
  filter_upwards [eventually_ge_atTop b] with i hbi
  exact (spec i).2 b hbi

/-- TBE-OP-1266 holds under CH by the cardinality bound for first-countable compacta. -/
public theorem cardinal (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ArhangelskiiBuzyakovaCompactHusekLeAlephOneCardLeC := by
  intro Y t hc ht h
  have := first ch h
  exact CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof

end TopologyByExample.OpenProblems.Resolved.HusekCompactCH
