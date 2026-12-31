/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Separation.GDelta
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.ConvergentFreeSequence

/-!
# Countable tightness in completely normal Moscow compacta

A space is Moscow if the closure of each open set is a union of Gδ sets.
In a completely normal space, the limit of a convergent free sequence of
length ω₁ violates this condition. For compact Hausdorff spaces, failure of
countable tightness supplies such a sequence once a closed subspace mapping
onto the Cantor cube of weight ω₁ is ruled out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableSpread

variable {X : Type*} [TopologicalSpace X]

/-- On a free sequence the images of disjoint sets of indices are separated. -/
private theorem free_disjoint {x : OmegaOne → X}
    (hf : ∀ a, Disjoint (closure (x '' Iio a)) (closure (x '' Ici a)))
    {s t : Set OmegaOne} (hd : Disjoint s t) : Disjoint (closure (x '' s)) (x '' t) := by
  rw [disjoint_left]
  rintro _ hy ⟨a, ha, rfl⟩
  have h : x '' s ⊆ x '' Iio a ∪ x '' Ici (Order.succ a) := by
    rintro _ ⟨b, hb, rfl⟩
    have hne : b ≠ a := by rintro rfl; exact disjoint_left.mp hd hb ha
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact Or.inl ⟨b, hlt, rfl⟩
    · exact Or.inr ⟨b, Order.succ_le_iff.mpr hgt, rfl⟩
  have hm := closure_mono h hy
  rw [closure_union] at hm
  rcases hm with hm | hm
  · exact disjoint_left.mp (hf a) hm (subset_closure ⟨a, mem_Ici.mpr le_rfl, rfl⟩)
  · exact disjoint_left.mp (hf (Order.succ a)) (subset_closure ⟨a, Order.lt_succ a, rfl⟩) hm

/-- A sequence of length ω₁ is eventually in every Gδ containing its limit. -/
private theorem eventually_mem_gdelta {x : OmegaOne → X} {p : X}
    (ht : Tendsto x atTop (𝓝 p)) {G : Set X} (hg : IsGδ G) (hp : p ∈ G) :
    ∀ᶠ a in atTop, x a ∈ G := by
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  choose a ha using fun n ↦ eventually_atTop.mp
    (ht.eventually ((hu n).mem_nhds (mem_iInter.mp hp n)))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  exact eventually_atTop.mpr ⟨b, fun c hc ↦ mem_iInter.mpr fun n ↦
    ha n c ((hb (mem_range_self n)).trans hc)⟩

/-- A completely normal Moscow space admits no convergent free sequence of length ω₁. -/
private theorem not_free [CompletelyNormalSpace X]
    (hm : ∀ U : Set X, IsOpen U → ∀ p ∈ closure U, ∃ G, IsGδ G ∧ p ∈ G ∧ G ⊆ closure U)
    {x : OmegaOne → X} {p : X}
    (hf : ∀ a, Disjoint (closure (x '' Iio a)) (closure (x '' Ici a)))
    (ht : Tendsto x atTop (𝓝 p)) : False := by
  obtain ⟨f, hf'⟩ := ConvergentFreeSequence.exists_omegaOne_rec_bound
    (fun a b ↦ max a (Order.succ (Order.succ b)))
  have hcof (a : OmegaOne) : a ≤ f (Order.succ a) :=
    (le_max_left _ _).trans (hf' _ _ (Order.lt_succ a))
  have hd : Disjoint (range f) (range (Order.succ ∘ f)) := by
    rw [disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, he⟩
    change Order.succ (f b) = f a at he
    have hlt {i j : OmegaOne} (h : i < j) : Order.succ (f i) < f j :=
      (Order.lt_succ _).trans_le ((le_max_right _ _).trans (hf' _ _ h))
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact ((Order.lt_succ _).trans ((hlt hab).trans (Order.lt_succ _))).ne' he
    · exact (Order.lt_succ _).ne' he
    · exact (hlt hba).ne he
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (free_disjoint hf hd) (free_disjoint hf hd.symm).symm)
  have hp : p ∈ closure U := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨a, ha⟩ := eventually_atTop.mp (ht.eventually hw)
    exact ⟨_, ha _ (hcof a), hU ⟨_, mem_range_self _, rfl⟩⟩
  obtain ⟨G, hg, hpg, hgu⟩ := hm U hu p hp
  obtain ⟨a, ha⟩ := eventually_atTop.mp (eventually_mem_gdelta ht hg hpg)
  exact disjoint_left.mp (huv.closure_left hv) (hgu (ha _ ((hcof a).trans (Order.le_succ _))))
    (hV ⟨_, ⟨Order.succ a, rfl⟩, rfl⟩)

/-- A completely normal compact Hausdorff Moscow space is countably tight. -/
theorem countablyTight_of_moscow {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X]
    (hm : ∀ U : Set X, IsOpen U → ∀ p ∈ closure U, ∃ G, IsGδ G ∧ p ∈ G ∧ G ⊆ closure U) :
    CountablyTightSpace X := by
  by_contra hn
  obtain ⟨x, p, hf, ht⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn (by
      rintro ⟨S, hs, f, hf, hsur⟩
      let := isCompact_iff_compactSpace.mp hs.isCompact
      exact CompactHausdorff.not_completelyNormal_cantorCube_omegaOne
        (CompactHausdorff.completelyNormalSpace_of_isClosedMap_surjective hf hf.isClosedMap hsur))
  exact not_free hm hf ht

variable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Each countable set admits a projection injective on it for which the fibres over
accumulation points of its image lie in the closure of the set. -/
@[expose] def CapturesCountableClosures (f : ∀ i, X → Y i) : Prop :=
  ∀ D : Set X, D.Countable → ∃ i, InjOn (f i) D ∧
    ∀ x, AccPt (f i x) (𝓟 (f i '' D)) → x ∈ closure D

namespace CapturesCountableClosures

variable {f : ∀ i, X → Y i}

/-- The capture property passes to arbitrary subspaces. -/
theorem subtype (h : CapturesCountableClosures f) (S : Set X) :
    CapturesCountableClosures fun i ↦ f i ∘ (Subtype.val : S → X) := by
  intro D hd
  obtain ⟨i, hi, hc⟩ := h _ (hd.image Subtype.val)
  refine ⟨i, fun x hx y hy he ↦ Subtype.ext
    (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) he), ?_⟩
  intro x hx
  rw [closure_subtype]
  apply hc
  rw [image_image]
  exact hx

/-- A boundary point of the open set projects to a genuine accumulation point, even
if its projection equals that of one member of the dense set. -/
private theorem accPt_image [T1Space X] {Z : Type*} [TopologicalSpace Z]
    {D : Set X} {p : X} {g : X → Z} (hg : Continuous g) (hi : InjOn g D)
    (hp : p ∈ closure D) (hn : p ∉ D) : AccPt (g p) (𝓟 (g '' D)) := by
  refine accPt_iff_nhds.mpr fun W hw ↦ ?_
  have hw' := hg.continuousAt.preimage_mem_nhds hw
  obtain ⟨x, hx, hxd⟩ := mem_closure_iff_nhds.mp hp _ hw'
  by_cases he : g x = g p
  · have hne : p ≠ x := fun e ↦ hn (e.symm ▸ hxd)
    obtain ⟨y, ⟨hy, hyx⟩, hyd⟩ := mem_closure_iff_nhds.mp hp _
      (inter_mem hw' (isOpen_compl_singleton.mem_nhds hne))
    exact ⟨g y, ⟨hy, mem_image_of_mem _ hyd⟩, fun hy' ↦ hyx (hi hyd hxd (hy'.trans he.symm))⟩
  exact ⟨g x, ⟨hx, mem_image_of_mem _ hxd⟩, he⟩

variable [∀ i, FirstCountableTopology (Y i)] [∀ i, T1Space (Y i)]

/-- In a separable T₁ space the capture property for continuous maps to first
countable T₁ spaces implies the Moscow property. -/
theorem moscow [T1Space X] [SeparableSpace X] (h : CapturesCountableClosures f)
    (hf : ∀ i, Continuous (f i)) (U : Set X) (hu : IsOpen U) (p : X) (hp : p ∈ closure U) :
    ∃ G, IsGδ G ∧ p ∈ G ∧ G ⊆ closure U := by
  by_cases hpu : p ∈ U
  · exact ⟨U, hu.isGδ, hpu, subset_closure⟩
  obtain ⟨E, he, hd⟩ := exists_countable_dense X
  obtain ⟨i, hi, hc⟩ := h (U ∩ E) (he.mono inter_subset_right)
  have hp' : p ∈ closure (U ∩ E) :=
    closure_minimal (hd.open_subset_closure_inter hu) isClosed_closure hp
  have ha := accPt_image (hf i) hi hp' fun h ↦ hpu h.1
  refine ⟨_, (IsGδ.singleton (f i p)).preimage (hf i), rfl, fun q hq ↦ ?_⟩
  apply closure_mono inter_subset_left (hc q _)
  rw [show f i q = f i p from hq]
  exact ha

variable {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
  [CompletelyNormalSpace Z] {g : ∀ i, Z → Y i}

/-- A separable completely normal Hausdorff compactum satisfying the projection
condition is countably tight. -/
theorem countablyTight [SeparableSpace Z] (h : CapturesCountableClosures g)
    (hg : ∀ i, Continuous (g i)) : CountablyTightSpace Z :=
  countablyTight_of_moscow (h.moscow hg)

/-- Under the Moore–Mrówka property a completely normal compact Hausdorff space
satisfying the projection condition is sequentially compact. -/
theorem seqCompact (h : CapturesCountableClosures g) (hg : ∀ i, Continuous (g i))
    (hMM : ∀ (W : Type) [TopologicalSpace W],
      CompactSpace W → T2Space W → CountablyTightSpace W → SequentialSpace W) :
    SeqCompactSpace Z := by
  rw [seqCompactSpace_iff]
  intro s _
  let K := closure (range s)
  let t : ℕ → K := fun n ↦ ⟨s n, subset_closure (mem_range_self n)⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let : SeparableSpace K := by
    refine ⟨⟨range t, countable_range _, fun z ↦ ?_⟩⟩
    rw [closure_subtype, ← range_comp]
    exact z.property
  have ht := (h.subtype K).countablyTight fun i ↦ (hg i).comp continuous_subtypeVal
  let := hMM K inferInstance inferInstance ht
  have hs : SeqCompactSpace K := CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  obtain ⟨x, -, φ, hφ, hx⟩ := hs.isSeqCompact_univ (x := t) (fun _ ↦ mem_univ _)
  exact ⟨x.val, mem_univ _, φ, hφ, continuous_subtypeVal.continuousAt.tendsto.comp hx⟩

end CapturesCountableClosures

end TopologyByExample.CountableSpread
