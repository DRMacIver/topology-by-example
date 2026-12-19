/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningSingular
import Mathlib.Topology.Compactness.Lindelof

/-!
# Parameterised maps between global cocountable coarsenings

This generalises the continuity argument from Evgenii Pavlov's construction of
a contractible space without arcs. For each target point, test how many inputs
can reach it at times when the slice is nonconstant.

The original proof in ThinContraction was written by Codex (OpenAI's AI model)
under the direction of Evgenii Pavlov. This generalisation was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Keep all old open sets with countable complement, together with the empty set. -/
structure CocountableOpens (X : Type*) where
  /-- The corresponding point in the old topology. -/
  val : X

namespace CocountableOpens

variable {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]

/-- The identity of underlying sets. -/
def of : X ≃ CocountableOpens X := ⟨mk, val, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : TopologicalSpace (CocountableOpens X) where
  IsOpen U := IsOpen (of ⁻¹' U) ∧ (U.Nonempty → Uᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    rw [compl_inter]
    exact (hu.2 ⟨x, hx⟩).union (hv.2 ⟨x, hy⟩)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).2 ⟨x, hx⟩).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

/-- The identity to the coarser topology is continuous. -/
theorem continuous_of : Continuous (of : X → CocountableOpens X) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- A countable closed subset in the original space remains closed. -/
theorem isClosed_val_preimage {D : Set X} (hc : D.Countable) (hd : IsClosed D) :
    IsClosed (val ⁻¹' D : Set (CocountableOpens X)) := by
  apply isOpen_compl_iff.mp
  refine ⟨hd.isOpen_compl, fun _ ↦ ?_⟩
  rw [compl_compl]
  exact hc.preimage of.symm.injective

/-- For sequential inputs with unique limits, convergent sequences do not change. -/
def seqEquiv [SequentialSpace X] [UniqueSequentialLimitsSpace X] :
    SeqEquiv X (CocountableOpens X) :=
  ⟨of, continuous_of.seqContinuous, seqContinuous_of_countable_closed_preimages
    fun _ ↦ isClosed_val_preimage⟩

/-- Global cocountable coarsening preserves uniqueness of sequential limits
on a sequential input. -/
theorem uniqueSequentialLimits [SequentialSpace X] [UniqueSequentialLimitsSpace X] :
    UniqueSequentialLimitsSpace (CocountableOpens X) :=
  ⟨fun hu hv ↦ of.symm.injective
    (UniqueSequentialLimitsSpace.eq_of_tendsto (seqEquiv.backward hu) (seqEquiv.backward hv))⟩

/-- Every Hausdorff space embedding into the global coarsening is countable. -/
theorem countable_of_embedding [T2Space Y] {f : Y → CocountableOpens X} (hf : IsEmbedding f) :
    Countable Y := by
  cases subsingleton_or_nontrivial Y with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨a, b, hab⟩ := exists_pair_ne Y
    obtain ⟨A, B, hA, hB, ha, hb, hd⟩ := t2_separation hab
    have hc {S : Set Y} (ho : IsOpen S) (hn : S.Nonempty) : Sᶜ.Countable := by
      obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
      rw [← preimage_compl]
      exact (hv.2 (hn.image f |>.mono (image_preimage_subset _ _))).preimage hf.injective
    apply countable_univ_iff.mp
    refine ((hc hA ⟨a, ha⟩).union (hc hB ⟨b, hb⟩)).mono fun x _ ↦ ?_
    exact or_iff_not_imp_left.mpr fun hh ↦ disjoint_left.mp hd (not_not.mp hh)

/-- The inputs that take the value y at some time at which the slice is nonconstant. -/
def movingFibre (H : T → X → Y) (y : Y) : Set X :=
  {x | ∃ t, H t x = y ∧ ∃ z, H t z ≠ y}

/-- Hereditary Lindelöfness of the parameter set gives the necessary countability bound. -/
theorem countable_movingFibre [T1Space Y] [HereditarilyLindelofSpace T] {H : T → X → Y}
    (hc : Continuous fun p : T × CocountableOpens X ↦ of (H p.1 p.2.val)) (y : Y) :
    (movingFibre H y).Countable := by
  classical
  let A := {t | ∃ z, H t z ≠ y}
  let W := (val ⁻¹' {y} : Set (CocountableOpens Y))ᶜ
  have ho : IsOpen W := (isClosed_val_preimage (countable_singleton y)
    isClosed_singleton).isOpen_compl
  have hs (t : A) : ∃ U : Set T, IsOpen U ∧ t.val ∈ U ∧
      {x | ∃ s ∈ U, H s x = y}.Countable := by
    obtain ⟨z, hz⟩ := t.property
    obtain ⟨U, V, hu, hv, ht, hz', hsub⟩ :=
      isOpen_prod_iff.mp (ho.preimage hc) t.val (of z) hz
    refine ⟨U, hu, ht, ((hv.2 ⟨_, hz'⟩).preimage of.injective).mono ?_⟩
    rintro x ⟨s, hs, he⟩ hx
    exact hsub (show (s, of x) ∈ U ×ˢ V from ⟨hs, hx⟩) he
  choose U hu ht hm using hs
  obtain ⟨D, hd, he⟩ := (HereditarilyLindelofSpace.isLindelof A).elim_countable_subcover
    U hu fun t h ↦ mem_iUnion.mpr ⟨⟨t, h⟩, ht _⟩
  refine (hd.biUnion fun t _ ↦ hm t).mono ?_
  rintro x ⟨s, hxy, hs⟩
  obtain ⟨t, ht, hst⟩ := mem_iUnion₂.mp (he hs)
  exact mem_iUnion₂.mpr ⟨t, ht, s, hst, hxy⟩

/-- A continuous family with countable moving fibres descends to the coarsenings
when the parameter space is compact and regular. -/
theorem continuous_family [CompactSpace T] [RegularSpace T] {H : T → X → Y}
    (hc : Continuous fun p : T × X ↦ H p.1 p.2)
    (h : ∀ y, (movingFibre H y).Countable) :
    Continuous fun p : T × CocountableOpens X ↦ of (H p.1 p.2.val) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨t, x⟩
  apply tendsto_nhds.mpr
  intro U hu hx
  let K := (of ⁻¹' U)ᶜ
  have hk : IsClosed K := hu.1.isClosed_compl
  have hkc : K.Countable := (hu.2 ⟨_, hx⟩).preimage of.injective
  have ho : IsOpen {s : T | H s x.val ∉ K} :=
    hk.isOpen_compl.preimage (hc.comp (continuous_id.prodMk continuous_const))
  obtain ⟨S, hS, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
    (ho.mem_nhds (show H t x.val ∉ K from fun he ↦ he hx))
  let B := Prod.snd '' ((Prod.fst ⁻¹' S) ∩ ((fun p : T × X ↦ H p.1 p.2) ⁻¹' K))
  have hb : IsClosed B := isClosedMap_snd_of_compactSpace _
    ((hcl.preimage continuous_fst).inter (hk.preimage hc))
  have hbc : B.Countable := by
    refine (hkc.biUnion fun y _ ↦ h y).mono ?_
    rintro _ ⟨⟨s, z⟩, ⟨ht, hy⟩, rfl⟩
    exact mem_iUnion₂.mpr ⟨H s z, hy, s, rfl, x.val, fun he ↦ hs ht (he.symm ▸ hy)⟩
  have hv := (isClosed_val_preimage hbc hb).isOpen_compl
  have hm : x ∈ (val ⁻¹' B : Set (CocountableOpens X))ᶜ := by
    rintro ⟨⟨s, z⟩, ⟨ht, hy⟩, he⟩
    exact hs ht ((show z = x.val from he) ▸ hy)
  filter_upwards [continuous_fst.continuousAt hS, continuous_snd.continuousAt (hv.mem_nhds hm)]
    with p hp hq
  by_contra h
  exact hq ⟨(p.1, p.2.val), ⟨hp, h⟩, rfl⟩

/-- Exact test for a given continuous family to remain continuous after coarsening. -/
theorem continuous_family_iff [T1Space Y] [CompactSpace T] [RegularSpace T]
    [HereditarilyLindelofSpace T] {H : T → X → Y}
    (hc : Continuous fun p : T × X ↦ H p.1 p.2) :
    (Continuous fun p : T × CocountableOpens X ↦ of (H p.1 p.2.val)) ↔
      ∀ y, (movingFibre H y).Countable :=
  ⟨countable_movingFibre, continuous_family hc⟩

end CocountableOpens

end TopologyByExample
