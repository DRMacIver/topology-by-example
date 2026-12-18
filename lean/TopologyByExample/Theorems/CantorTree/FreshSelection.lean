/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart03
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Selection outside fewer than continuum many obstacles

Use Mycielski's theorem to make each obstacle count at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section
open Set Cardinal Topology Filter Function TopologicalSpace

namespace TopologyByExample.MetricZFC

/-- Fewer than continuum many countable sets cannot cover a continuum. -/
theorem chooseOutside {ι X : Type} (hi : #ι < 𝔠) (s : Set X) (hs : 𝔠 ≤ #s)
    (t : ι → Set X) (ht : ∀ i, (t i).Countable) : ∃ x ∈ s, ∀ i, x ∉ t i := by
  have h : #(⋃ i, t i) < 𝔠 := by
    refine (mk_iUnion_le t).trans_lt (mul_lt_of_lt aleph0_le_continuum hi ?_)
    exact lt_of_le_of_lt (ciSup_le' fun i ↦ mk_le_aleph0_iff.mpr (ht i))
      aleph0_lt_continuum
  obtain ⟨x, hx, he⟩ := not_subset.mp (show ¬s ⊆ ⋃ i, t i from
    fun H ↦ h.not_ge (hs.trans (mk_le_mk_of_subset H)))
  exact ⟨x, hx, fun i hxi ↦ he (mem_iUnion.mpr ⟨i, hxi⟩)⟩

variable {X : Type} [TopologicalSpace X]

/-- Countably many measurable tests are locally constant, one at a time,
when restricted to a single residual set. -/
theorem tests_residual (T : ℕ → Set X) (hm : ∀ n, BaireMeasurableSet (T n)) :
    ∃ G ∈ residual X, ∀ x ∈ G, ∀ n, ∀ᶠ y in 𝓝 x, y ∈ G → (y ∈ T n ↔ x ∈ T n) := by
  choose U ho hu using fun n ↦ (hm n).residualEq_isOpen
  let G := {x | ∀ n, (x ∈ T n ↔ x ∈ U n) ∧ (x ∈ T n ↔ x ∈ closure (U n))}
  have hG : G ∈ residual X := by
    change ∀ᶠ x in residual X, ∀ n, _
    apply eventually_countable_forall.mpr
    intro n
    filter_upwards [hu n, closure_residualEq (ho n).isLocallyClosed] with x hx h
    exact ⟨hx, hx.trans h.symm⟩
  refine ⟨G, hG, fun x hx n ↦ ?_⟩
  by_cases h : x ∈ T n
  · filter_upwards [(ho n).mem_nhds ((hx n).1.mp h)] with y hy hyG
    exact iff_of_true ((hyG n).1.mpr hy) h
  · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds
      (show x ∈ (closure (U n))ᶜ from mt (hx n).2.mpr h)] with y hy hyG
    exact iff_of_false (mt (hyG n).2.mp hy) h

/-- Select inside an open patch, keeping a residual constraint and avoiding
a meagre binary relation at every pair of distinct arguments. -/
theorem select_pairs [IsCompletelyMetrizableSpace X] [PerfectSpace X]
    {U : Set X} (ho : IsOpen U) (hu : U.Nonempty)
    {G : Set X} (hg : G ∈ residual X) {R : Set (Bool → X)} (hr : IsMeagre R) :
    ∃ f : (ℕ → Bool) → X, (∀ x, f x ∈ U ∩ G) ∧
      ∀ x y, x ≠ y → (fun b : Bool ↦ if b then f y else f x) ∉ R := by
  have hm : IsMeagre Gᶜ := by simpa [IsMeagre] using hg
  obtain ⟨S, hS, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp
    (hr.union (hm.preimage_of_isOpenMap (continuous_apply false) (isOpenMap_eval false)))
  let : Countable S := hc
  obtain ⟨f, hf, -, he⟩ := BiconnectedGroups.mycielski_in (A := fun _ : S ↦ Bool) ho hu
    (fun i ↦ closure i.val) (fun _ ↦ isClosed_closure) (fun i ↦ (hS _ i.property).closure)
  have H (x y : ℕ → Bool) (h : x ≠ y) :
      (fun b : Bool ↦ if b then f y else f x) ∉ R ∧ f x ∈ G := by
    let t := fun b : Bool ↦ if b then y else x
    have ht : Injective t := by
      intro a b
      cases a <;> cases b <;> simp [t, h, Ne.symm h]
    have hn : f ∘ t ∉ R ∪ eval false ⁻¹' Gᶜ := by
      intro h'
      obtain ⟨s, hs, hfs⟩ := hs h'
      exact he ⟨s, hs⟩ t ht (subset_closure hfs)
    refine ⟨fun h' ↦ hn (Or.inl ?_), by_contra fun h' ↦ hn (Or.inr h')⟩
    convert h' using 1
    funext b
    cases b <;> rfl
  refine ⟨f, fun x ↦ ⟨hf (mem_range_self x), ?_⟩, fun x y h ↦ (H x y h).1⟩
  obtain ⟨y, hy⟩ := exists_ne x
  exact (H x y hy.symm).2

/-- Vary one point, leaving the second fixed. -/
theorem vary_fst {v : Bool → X} {s : Set (Bool → X)} (hs : s ∈ 𝓝 v) :
    ∀ᶠ x in 𝓝 (v false), (fun b : Bool ↦ if b then v true else x) ∈ s := by
  let f := fun x : X ↦ fun b : Bool ↦ if b then v true else x
  have hc : Continuous f := continuous_pi fun b ↦ by
    cases b
    · exact continuous_id
    · exact continuous_const
  have he : f (v false) = v := by funext b; cases b <;> rfl
  exact hc.continuousAt.preimage_mem_nhds (he.symm ▸ hs)

/-- Equal codes at points with nonconstant local code form a thin relation. -/
theorem thin_codes (T : ℕ → Set X) {G K : Set X}
    (hG : ∀ x ∈ G, ∀ n, ∀ᶠ y in 𝓝 x, y ∈ G → (y ∈ T n ↔ x ∈ T n))
    (hK : K ⊆ G)
    (h : ∀ x ∈ K, ¬∀ᶠ y in 𝓝 x, y ∈ G → {n | y ∈ T n} = {n | x ∈ T n}) :
    IsNowhereDense {v : Bool → X | v false ∈ K ∧ v true ∈ G ∧
      {n | v false ∈ T n} = {n | v true ∈ T n}} := by
  rw [isNowhereDense_iff_forall_notMem_nhds]
  rintro v ⟨h1, h2, he⟩ hv
  apply h _ h1
  filter_upwards [vary_fst hv] with y hy hyG
  rw [he]
  ext n
  let w := fun b : Bool ↦ if b then v true else y
  have hu : ∀ᶠ u in 𝓝 w, (u false ∈ G → (u false ∈ T n ↔ y ∈ T n)) ∧
      (u true ∈ G → (u true ∈ T n ↔ v true ∈ T n)) :=
    ((continuous_apply false).continuousAt (x := w) |>.eventually (hG _ hyG n)).and
      ((continuous_apply true).continuousAt (x := w) |>.eventually (hG _ h2 n))
  obtain ⟨u, ⟨hu1, hu2⟩, hu3, hu4, hu5⟩ := mem_closure_iff_nhds.mp hy _ hu
  exact (hu1 (hK hu3)).symm.trans ((Set.ext_iff.mp hu5 n).trans (hu2 hu4))

open MillerPlane Conj5Cantor

/-- Longitude representative at height zero. -/
def basePoint (x : cantorSet) := verticalPoint x ⟨0, by norm_num⟩

/-- Composant equality is a meagre binary relation on longitudes. -/
theorem meagre_longitudes :
    IsMeagre {v : Bool → cantorSet | basePoint (v false) ∈ composant (basePoint (v true))} := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let f := fun v : Bool → cantorSet ↦ (basePoint (v true), basePoint (v false))
  have h : Continuous basePoint := continuous_verticalPoint.comp
    (continuous_id.prodMk continuous_const)
  have hf : Continuous f := (h.comp (continuous_apply true)).prodMk
    (h.comp (continuous_apply false))
  change IsMeagre (f ⁻¹' {p : carrier × carrier | p.2 ∈ composant p.1})
  rw [composantRelation_eq_iUnion, preimage_iUnion]
  apply isMeagre_iUnion
  intro i
  have hc := (isClosed_componentRelation
    (isOpen_of_mem_countableBasis i.property).isClosed_compl).preimage hf
  apply IsNowhereDense.isMeagre
  rw [isNowhereDense_iff_forall_notMem_nhds, hc.closure_eq]
  intro v _ hv
  have hm := isMeagre_stripProjection_composant (basePoint (v true))
  obtain ⟨x, hxv, hx⟩ :=
    mem_closure_iff_nhds.mp (dense_of_mem_residual hm (v false)) _ (vary_fst hv)
  apply hx
  refine ⟨(x, ⟨0, by norm_num⟩), ?_, rfl⟩
  change basePoint x ∈ composant (basePoint (v true))
  change (basePoint (v true), basePoint x) ∈ {p : carrier × carrier | p.2 ∈ composant p.1}
  rw [composantRelation_eq_iUnion]
  exact mem_iUnion.mpr ⟨i, hxv⟩

end TopologyByExample.MetricZFC
