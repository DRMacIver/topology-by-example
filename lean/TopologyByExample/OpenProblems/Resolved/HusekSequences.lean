/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Short convergent sequences in compacta under CH

In a separable regular space the traces on a dense sequence give at most
continuum many basic neighbourhoods. Under CH a point which is not Gδ
therefore admits an injective convergent ω₁-sequence. At any stage there
are only countably many neighbourhoods to meet and points to avoid.

For the continuum bound see I. Juhász, *Convergence and character spectra
of compact spaces* (Hejnice, 2010), slide 5. The second application is the
countably tight case of A. Hajnal and I. Juhász, *Remarks on the cardinality
of compact spaces and their Lindelöf subspaces*, Proc. AMS 59 (1976).

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.HusekSequences

open Set TopologicalSpace Filter Topology Function Cardinal

private theorem size : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- A countable intersection of neighbourhoods cannot isolate the limit point,
even after the removal of countably many other points. -/
private theorem avoid {x : X} (hx : ¬ IsGδ ({x} : Set X)) (V : OmegaOne → Set X)
    (ho : ∀ a, IsOpen (V a)) (hv : ∀ a, x ∈ V a) (a : OmegaOne)
    (g : Iio a → X) : ∃ z ∉ range g, ∀ b ≤ a, z ∈ V b := by
  let A := ⋂ b ∈ Iic a, V b
  have ha : IsGδ A := IsGδ.biInter_of_isOpen (OmegaOne.countable_Iic a) (fun b _ ↦ ho b)
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := ⋂ i : Iio a, ({g i} \ {x})ᶜ
  have hb : IsGδ B := by
    apply IsGδ.iInter_of_isOpen
    intro i
    by_cases e : g i = x
    · simp [e]
    · have he : ({g i} \ {x} : Set X) = {g i} := by
        ext y
        simp only [Set.mem_sdiff, mem_singleton_iff]
        exact ⟨And.left, fun h ↦ ⟨h, h.symm ▸ e⟩⟩
      rw [he]
      exact isClosed_singleton.isOpen_compl
  by_contra! hn
  apply hx
  have he : A ∩ B = {x} := by
    ext z
    constructor
    · rintro ⟨hz, hz'⟩
      by_contra hne
      have hg : z ∈ range g := by
        by_contra hg
        obtain ⟨b, hb, h⟩ := hn z hg
        exact h (mem_iInter₂.mp hz b hb)
      obtain ⟨i, hi⟩ := hg
      exact mem_iInter.mp hz' i ⟨hi.symm, hne⟩
    · rintro rfl
      exact ⟨mem_iInter₂.mpr fun b _ ↦ hv b, mem_iInter.mpr fun _ h ↦ h.2 rfl⟩
  exact he ▸ ha.inter hb

/-- Under CH a non-Gδ point of a separable regular Hausdorff space is the limit
of an injective sequence of length ω₁. -/
public theorem long_sequence [RegularSpace X] [SeparableSpace X]
    (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (x : X) (hx : ¬ IsGδ ({x} : Set X)) :
    ∃ s : OmegaOne → X, Injective s ∧ Tendsto s atTop (𝓝 x) := by
  classical
  have : Nonempty X := ⟨x⟩
  let d := denseSeq X
  obtain ⟨e⟩ := Cardinal.eq.mp (show #OmegaOne = #(Set ℕ) by rw [size, mk_set_nat, ch])
  let U (a : OmegaOne) := interior (closure (d '' e a))
  let V (a : OmegaOne) := if x ∈ U a then U a else univ
  have ho (a) : IsOpen (V a) := by
    unfold V
    split
    · exact isOpen_interior
    · exact isOpen_univ
  have hv (a) : x ∈ V a := by simp [V]
  let step (a : OmegaOne) (f : ∀ b, b < a → X) :=
    (avoid hx V ho hv a (fun i ↦ f i i.property)).choose
  let s : OmegaOne → X := wellFounded_lt.fix step
  have spec (a) : s a ∉ range (fun i : Iio a ↦ s i) ∧ ∀ b ≤ a, s a ∈ V b := by
    have h : s a = step a (fun b _ ↦ s b) := WellFounded.fix_eq _ _ _
    rw [h]
    exact (avoid hx V ho hv a (fun i ↦ s i)).choose_spec
  refine ⟨s, ?_, ?_⟩
  · intro a b h
    rcases lt_trichotomy a b with hab | hab | hab
    · exact ((spec b).1 ⟨⟨a, hab⟩, h⟩).elim
    · exact hab
    · exact ((spec a).1 ⟨⟨b, hab⟩, h.symm⟩).elim
  · rw [tendsto_def]
    intro W hW
    obtain ⟨O, ⟨hxO, hO⟩, hs⟩ := (hasBasis_opens_closure x).mem_iff.mp hW
    obtain ⟨a, ha⟩ := e.surjective (d ⁻¹' O)
    have hcl : closure (d '' e a) = closure O := by
      rw [ha, image_preimage_eq_inter_range]
      apply Subset.antisymm (closure_mono inter_subset_left)
      apply closure_minimal _ isClosed_closure
      intro z hz
      exact hO.inter_closure ⟨hz, denseRange_denseSeq X z⟩
    have hxU : x ∈ U a := by
      unfold U
      rw [hcl]
      exact hO.subset_interior_closure hxO
    filter_upwards [eventually_ge_atTop a] with b hb
    have h := (spec b).2 a hb
    simp only [V, ite_eq_left hxU] at h
    unfold U at h
    rw [hcl] at h
    exact hs (interior_subset h)

/-- TBE-OP-0073, positive consistency direction. -/
public theorem husek (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlTopologyProceedings1.PearlNewClassicNyikosHusekCompactOmegaOrW1Seq := by
  intro Y t hi hc ht
  let d := Infinite.natEmbedding Y
  let K := closure (range d)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : Infinite K := ((infinite_range_of_injective d.injective).mono subset_closure).to_subtype
  have : Countable (range d) := (countable_range d).to_subtype
  have : SeparableSpace K :=
    SeparableSpace.of_denseRange (inclusion (subset_closure (s := range d)))
    ((denseRange_inclusion_iff _).mpr subset_rfl)
  by_cases h : ∀ x : K, IsGδ ({x} : Set K)
  · left
    have := firstCountable_of_countablyCompact_of_gdeltaPoints h
    obtain ⟨s, x, hs, hx⟩ :=
      (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
        (X := K) (not_finite_iff_infinite.mpr inferInstance)).out
    exact ⟨Subtype.val ∘ s, x, Subtype.val_injective.comp hs,
      (continuous_subtypeVal.tendsto x).comp hx⟩
  · right
    obtain ⟨x, hx⟩ := not_forall.mp h
    obtain ⟨s, hs, ht⟩ := long_sequence ch x hx
    exact ⟨Subtype.val ∘ s, x, Subtype.val_injective.comp hs,
      (continuous_subtypeVal.tendsto x).comp ht⟩

assert_standard_axioms husek


omit [T2Space X] in
/-- The limit covers a final segment. Only countably many terms remain. -/
private theorem lindelof_sequence {s : OmegaOne → X} {x : X} (hs : Injective s)
    (ht : Tendsto s atTop (𝓝 x)) :
    ∃ Y : Set X, #Y = ℵ₁ ∧ LindelofSpace Y := by
  refine ⟨insert x (range s), ?_, isLindelof_iff_lindelofSpace.mp ?_⟩
  · have h : #(range s) = ℵ₁ := (mk_range_eq _ hs).trans size
    exact le_antisymm (mk_insert_le.trans (by rw [h, add_one_eq aleph0_lt_aleph_one.le]))
      (h ▸ mk_le_mk_of_subset (subset_insert x (range s)))
  · rw [isLindelof_iff_countable_subcover]
    intro ι U ho hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert x _))
    obtain ⟨a, ha⟩ := eventually_atTop.1 (ht.eventually ((ho i).mem_nhds hi))
    have hpart : s '' Iio a ⊆ insert x (range s) :=
      image_subset_range _ _ |>.trans (subset_insert _ _)
    obtain ⟨t, ht, hc'⟩ := ((OmegaOne.countable_Iio a).image s).isLindelof.elim_countable_subcover
      U ho (hpart.trans hc)
    refine ⟨insert i t, ht.insert _, ?_⟩
    rintro z (rfl | ⟨b, rfl⟩)
    · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hi⟩
    rcases lt_or_ge b a with hb | hb
    · obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hc' ⟨b, hb, rfl⟩)
      exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hj'⟩
    · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, ha b hb⟩

/-- The countably tight case of Hajnal and Juhász's theorem (TBE-OP-0214).
If a countable set has large closure, use a long sequence inside it. Otherwise
the closure of an ω₁-sized set is still of size ω₁ by countable tightness. -/
public theorem tall (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    QagtPartQ1.TallCountablyTightCompactHasLindelofSubspaceAlephOne := by
  intro Y t hc ht hct hu
  have hcard : #OmegaOne ≤ #Y := by
    rw [size, aleph_one_le_iff]
    exact lt_of_not_ge (fun h ↦ hu (mk_le_aleph0_iff.mp h))
  obtain ⟨e⟩ := hcard
  let K (a : OmegaOne) := closure (e '' Iic a)
  by_cases h : ∀ a, #(K a) ≤ ℵ₁
  · have sub : closure (range e) ⊆ ⋃ a, K a := by
      intro y hy
      obtain ⟨D, hd, hd', hy'⟩ := hct.out _ y hy
      obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hd'.preimage e.injective)
      refine mem_iUnion.mpr ⟨a, closure_mono ?_ hy'⟩
      intro z hz
      obtain ⟨b, rfl⟩ := hd hz
      exact ⟨b, ha (show b ∈ e ⁻¹' D from hz), rfl⟩
    have bound : #(⋃ a, K a) ≤ ℵ₁ :=
      (mk_iUnion_le K).trans (by
        rw [size]
        exact (mul_le_mul_right (ciSup_le h) ℵ₁).trans (mul_eq_self aleph0_lt_aleph_one.le).le)
    have low : #(range e) = ℵ₁ := (mk_range_eq _ e.injective).trans size
    refine ⟨closure (range e), le_antisymm ((mk_le_mk_of_subset sub).trans bound)
      (low.ge.trans (mk_le_mk_of_subset subset_closure)), ?_⟩
    exact isLindelof_iff_lindelofSpace.mp isClosed_closure.isCompact.isLindelof
  · obtain ⟨a, ha⟩ := not_forall.mp h
    have : CompactSpace (K a) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have : Countable (e '' Iic a) := ((OmegaOne.countable_Iic a).image e).to_subtype
    have : SeparableSpace (K a) :=
      SeparableSpace.of_denseRange (inclusion (subset_closure (s := e '' Iic a)))
        ((denseRange_inclusion_iff _).mpr subset_rfl)
    have hn : ¬ ∀ x : K a, IsGδ ({x} : Set (K a)) := by
      intro hg
      have := firstCountable_of_countablyCompact_of_gdeltaPoints hg
      exact ha ((CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
        (X := K a)).trans ch.le)
    obtain ⟨x, hx⟩ := not_forall.mp hn
    obtain ⟨s, hs, hs'⟩ := long_sequence ch x hx
    exact lindelof_sequence (s := Subtype.val ∘ s) (Subtype.val_injective.comp hs)
      ((continuous_subtypeVal.tendsto x).comp hs')

assert_standard_axioms tall

end TopologyByExample.OpenProblems.Resolved.HusekSequences
