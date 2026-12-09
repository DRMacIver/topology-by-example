/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.OpenProblems.Solutions.TbeOp0265.PSpaceLift

/-!
# An extremally disconnected space containing a normal P-space as a closed subspace

Let `R` be a normal Hausdorff P-space and `K` the Stone space of the regular open algebra of the
Cantor cube indexed by the clopen sets of `R`. By Gleason's theorem `K` is projective, so it
embeds in the remainder of the space of ultrafilters on `D = K × ℕ`. Composing with the lift of
`R` into `K` gives a map `e : R → Ultrafilter D` landing in the remainder. The space
`X = D ∪ e(R)` is extremally disconnected (it contains the dense open set of isolated points `D`
of an extremally disconnected space), normal (disjoint closed sets of `R` are separated by a
clopen set, whose two sides have disjoint compact images in `Ultrafilter D`), and a failure of
countable paracompactness of `R` is inherited by `X` through the continuous map `R → X`.

This is the construction of Dow and van Mill, with Efimov's embedding theorem replaced by
Gleason's projectivity theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

universe u

/-! ### Ultrafilter spaces -/

/-- The space of ultrafilters on a set is projective in the category of compact Hausdorff
spaces. -/
theorem ultrafilter_projective (α : Type u) : CompactT2.Projective (Ultrafilter α) := by
  intro Y Z _ _ _ _ _ _ f g hf hg g_sur
  let s : Z → Y := fun z ↦ (g_sur z).choose
  have hs : g ∘ s = id := funext fun z ↦ (g_sur z).choose_spec
  let t := s ∘ f ∘ pure
  refine ⟨Ultrafilter.extend t, continuous_ultrafilter_extend t, ?_⟩
  refine denseRange_pure.equalizer (hg.comp (continuous_ultrafilter_extend t)) hf ?_
  rw [Function.comp_assoc, ultrafilter_extend_extends, ← Function.comp_assoc, hs,
    Function.id_comp]

instance (α : Type u) : ExtremallyDisconnected (Ultrafilter α) :=
  CompactT2.Projective.extremallyDisconnected (ultrafilter_projective α)

theorem isOpen_singleton_pure {α : Type*} (a : α) : IsOpen ({pure a} : Set (Ultrafilter α)) := by
  have : ({pure a} : Set (Ultrafilter α)) = {u | {a} ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; exact Ultrafilter.mem_pure.2 rfl
    · intro h
      obtain ⟨x, hx, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton a) h
      rw [mem_singleton_iff.1 hx]
  rw [this]
  exact ultrafilter_isOpen_basic _

/-- A subspace containing a dense open subset of an extremally disconnected space is
extremally disconnected. -/
theorem extremallyDisconnected_of_dense_isOpen {Z : Type*} [TopologicalSpace Z]
    [ExtremallyDisconnected Z] {Y A : Set Z} (hA : IsOpen A) (hAd : Dense A) (hAY : A ⊆ Y) :
    ExtremallyDisconnected Y where
  open_closure W hW := by
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, Subtype.image_preimage_coe]
    have : closure (Y ∩ W') = closure (W' ∩ A) := by
      refine subset_antisymm (closure_minimal ?_ isClosed_closure)
        (closure_mono fun x hx ↦ ⟨hAY hx.2, hx.1⟩)
      exact inter_subset_right.trans (hAd.open_subset_closure_inter hW')
    rw [this]
    exact (ExtremallyDisconnected.open_closure _ (hW'.inter hA)).preimage continuous_subtypeVal

/-! ### The section of the remainder -/

section Remainder

variable (K : Type u)

/-- The nonprincipal ultrafilters on `K × ℕ`. -/
def remainder : Set (Ultrafilter (K × ℕ)) := {u | ∀ d, ({d}ᶜ : Set (K × ℕ)) ∈ u}

theorem pure_notMem_remainder (d : K × ℕ) : pure d ∉ remainder K := fun h ↦
  (Ultrafilter.mem_pure.1 (h d)) rfl

theorem isClosed_remainder : IsClosed (remainder K) := by
  have : remainder K = ⋂ d : K × ℕ, {u : Ultrafilter (K × ℕ) | {d}ᶜ ∈ u} := by
    ext u; simp [remainder]
  rw [this]
  exact isClosed_iInter fun d ↦ ultrafilter_isClosed_basic _

variable [TopologicalSpace K] [CompactSpace K] [T2Space K]

/-- The projection of ultrafilters on `K × ℕ` to `K`. -/
def proj : Ultrafilter (K × ℕ) → K := Ultrafilter.extend Prod.fst

theorem continuous_proj : Continuous (proj K) := continuous_ultrafilter_extend _

theorem surjOn_proj : ∀ k : K, ∃ u ∈ remainder K, proj K u = k := by
  intro k
  refine ⟨(hyperfilter ℕ).map (fun n ↦ (k, n)), fun d ↦ ?_, ?_⟩
  · rw [Ultrafilter.mem_map]
    refine mem_of_superset (compl_mem_hyperfilter_of_finite (finite_singleton d.2)) ?_
    intro n hn hd
    exact hn (by rw [mem_singleton_iff] at hd ⊢; rw [← hd])
  · rw [proj, ultrafilter_extend_eq_iff, Ultrafilter.coe_map, Ultrafilter.coe_map, map_map]
    exact tendsto_const_nhds

variable [ExtremallyDisconnected K]

theorem exists_section : ∃ s : K → Ultrafilter (K × ℕ), Continuous s ∧
    (∀ k, s k ∈ remainder K) ∧ ∀ k, proj K (s k) = k := by
  have : CompactSpace (remainder K) := isCompact_iff_compactSpace.mp
    (isClosed_remainder K).isCompact
  have hsurj : Function.Surjective fun u : remainder K ↦ proj K u.val := fun k ↦ by
    obtain ⟨u, hu, rfl⟩ := surjOn_proj K k
    exact ⟨⟨u, hu⟩, rfl⟩
  obtain ⟨h, hh, hid⟩ := CompactT2.ExtremallyDisconnected.projective (A := K) continuous_id
    ((continuous_proj K).comp continuous_subtypeVal) hsurj
  exact ⟨fun k ↦ (h k).val, continuous_subtypeVal.comp hh, fun k ↦ (h k).property,
    fun k ↦ congr_fun hid k⟩

end Remainder

/-! ### The space -/

section Space

variable (R : Type u) [TopologicalSpace R]

/-- The extremally disconnected compactum into which `R` is lifted. -/
abbrev Stone : Type u := RegularOpenStone (Clop R → Bool)

/-- The chosen section of the remainder over `Stone R`. -/
def sec : Stone R → Ultrafilter (Stone R × ℕ) := (exists_section (Stone R)).choose

theorem continuous_sec : Continuous (sec R) := (exists_section (Stone R)).choose_spec.1

theorem sec_mem_remainder (k : Stone R) : sec R k ∈ remainder (Stone R) :=
  (exists_section (Stone R)).choose_spec.2.1 k

theorem proj_sec (k : Stone R) : proj (Stone R) (sec R k) = k :=
  (exists_section (Stone R)).choose_spec.2.2 k

/-- The embedding of `R` into the remainder. -/
def emb (p : R) : Ultrafilter (Stone R × ℕ) := sec R (lift p)

theorem continuous_emb [PSpace R] : Continuous (emb R) := (continuous_sec R).comp continuous_lift

theorem emb_ne_pure (p : R) (d : Stone R × ℕ) : emb R p ≠ pure d := fun h ↦
  pure_notMem_remainder _ d (h ▸ sec_mem_remainder R _)

/-- The two sides of a clopen subset of `R` have separated images. -/
theorem exists_separating_open {C : Set R} (hC : IsClopen C) :
    ∃ O₁ O₂ : Set (Ultrafilter (Stone R × ℕ)), IsOpen O₁ ∧ IsOpen O₂ ∧ Disjoint O₁ O₂ ∧
      (∀ p ∈ C, emb R p ∈ O₁) ∧ ∀ p ∉ C, emb R p ∈ O₂ := by
  let B := RegularOpenStone.basic (cylOf (⟨C, hC⟩ : Clop R))
  have hB := RegularOpenStone.isClopen_basic (cylOf (⟨C, hC⟩ : Clop R))
  have hinj : Function.Injective (sec R) :=
    Function.LeftInverse.injective (g := proj (Stone R)) (proj_sec R)
  obtain ⟨O₁, O₂, h₁, h₂, hs₁, hs₂, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (hB.isClosed.isCompact.image (continuous_sec R))
    (hB.compl.isClosed.isCompact.image (continuous_sec R))
    ((disjoint_compl_right (a := B)).image (hinj.injOn) (subset_univ _) (subset_univ _))
  refine ⟨O₁, O₂, h₁, h₂, hd, fun p hp ↦ hs₁ ⟨lift p, ?_, rfl⟩, fun p hp ↦ hs₂ ⟨lift p, ?_, rfl⟩⟩
  · exact (lift_cylOf p ⟨C, hC⟩).2 hp
  · exact fun h ↦ hp ((lift_cylOf p ⟨C, hC⟩).1 h)

/-- The underlying set of the space: principal ultrafilters and the image of `R`. -/
def carrier : Set (Ultrafilter (Stone R × ℕ)) :=
  {u | (∃ d, u = pure d) ∨ ∃ p, u = emb R p}

/-- The extremally disconnected Dowker space. -/
abbrev EDSpace : Type u := carrier R

/-- The inclusion of `R`. -/
def iota (p : R) : EDSpace R := ⟨emb R p, Or.inr ⟨p, rfl⟩⟩

theorem continuous_iota [PSpace R] : Continuous (iota R) :=
  (continuous_emb R).subtype_mk _

theorem isOpen_of_subset_pure {S : Set (EDSpace R)} (hS : ∀ x ∈ S, ∃ d, x.val = pure d) :
    IsOpen S := by
  have : S = ⋃ x ∈ S, Subtype.val ⁻¹' {x.val} := by
    ext y
    simp only [mem_iUnion, mem_preimage, mem_singleton_iff, exists_prop]
    exact ⟨fun hy ↦ ⟨y, hy, rfl⟩, fun ⟨x, hx, hxy⟩ ↦ Subtype.ext hxy ▸ hx⟩
  rw [this]
  refine isOpen_biUnion fun x hx ↦ ?_
  obtain ⟨d, hd⟩ := hS x hx
  rw [hd]
  exact (isOpen_singleton_pure d).preimage continuous_subtypeVal

theorem eq_iota_of_not_pure (x : EDSpace R) (hx : ¬ ∃ d, x.val = pure d) :
    ∃ p, x = iota R p := by
  rcases x.property with h | ⟨p, hp⟩
  · exact absurd h hx
  · exact ⟨p, Subtype.ext hp⟩

instance : ExtremallyDisconnected (EDSpace R) := by
  refine extremallyDisconnected_of_dense_isOpen (A := range pure) ?_ denseRange_pure ?_
  · rw [← biUnion_of_singleton (range pure)]
    exact isOpen_biUnion fun u ⟨d, hd⟩ ↦ hd ▸ isOpen_singleton_pure d
  · rintro _ ⟨d, rfl⟩
    exact Or.inl ⟨d, rfl⟩

instance [NormalSpace R] [PSpace R] : NormalSpace (EDSpace R) where
  normal A B hA hB hAB := by
    obtain ⟨C, hC, hAC, hCB⟩ := exists_isClopen_separating (hA.preimage (continuous_iota R))
      (hB.preimage (continuous_iota R)) (hAB.preimage _)
    obtain ⟨O₁, O₂, h₁, h₂, hd, hs₁, hs₂⟩ := exists_separating_open R hC
    let P : Set (EDSpace R) := {x | ∃ d, x.val = pure d}
    refine ⟨(Subtype.val ⁻¹' O₁ \ B) ∪ (A ∩ P), (Subtype.val ⁻¹' O₂ \ A) ∪ (B ∩ P),
      ((h₁.preimage continuous_subtypeVal).sdiff hB).union
        (isOpen_of_subset_pure R fun x hx ↦ hx.2),
      ((h₂.preimage continuous_subtypeVal).sdiff hA).union
        (isOpen_of_subset_pure R fun x hx ↦ hx.2), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · exact Or.inr ⟨hx, hxP⟩
      · obtain ⟨p, rfl⟩ := eq_iota_of_not_pure R x hxP
        exact Or.inl ⟨hs₁ p (hAC hx), fun hxB ↦ hAB.ne_of_mem hx hxB rfl⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · exact Or.inr ⟨hx, hxP⟩
      · obtain ⟨p, rfl⟩ := eq_iota_of_not_pure R x hxP
        refine Or.inl ⟨hs₂ p fun hpC ↦ hCB.ne_of_mem hpC hx rfl, fun hxA ↦ ?_⟩
        exact hAB.ne_of_mem hxA hx rfl
    · refine disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
      rcases hx₁ with ⟨hO₁, hxB⟩ | ⟨hxA, -⟩ <;> rcases hx₂ with ⟨hO₂, hxA'⟩ | ⟨hxB', -⟩
      · exact hd.ne_of_mem hO₁ hO₂ rfl
      · exact hxB hxB'
      · exact hxA' hxA
      · exact hAB.ne_of_mem hxA hxB' rfl

theorem not_countablyParacompactSpace [T2Space R] [NormalSpace R] [PSpace R]
    (hR : ¬ CountablyParacompactSpace R) :
    ¬ CountablyParacompactSpace (EDSpace R) := by
  rw [countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty] at hR ⊢
  push Not at hR
  obtain ⟨F, hFc, hFa, hF, hG⟩ := hR
  intro hX
  let F' : ℕ → Set (EDSpace R) := fun n ↦ closure (iota R '' F n)
  have hF'e : ⋂ n, F' n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    rw [mem_iInter] at hx
    by_cases hxP : ∃ d, x.val = pure d
    · obtain ⟨y, hy, hyx⟩ := mem_closure_iff.1 (hx 0) {x} (isOpen_of_subset_pure R fun z hz ↦
        (mem_singleton_iff.1 hz) ▸ hxP) rfl
      obtain ⟨q, -, rfl⟩ := hyx
      obtain ⟨d, hd⟩ := hxP
      exact emb_ne_pure R q d ((congrArg Subtype.val (mem_singleton_iff.1 hy)).trans hd)
    · obtain ⟨q, rfl⟩ := eq_iota_of_not_pure R x hxP
      obtain ⟨N, hN⟩ : ∃ N, q ∉ F N := by
        by_contra h
        push Not at h
        have : q ∈ ⋂ n, F n := mem_iInter.2 h
        rw [hF] at this
        exact this
      obtain ⟨C, hC, hqC, hCF⟩ := exists_isClopen_separating isClosed_singleton (hFc N)
        (disjoint_singleton_left.2 hN)
      obtain ⟨O₁, O₂, h₁, -, hd, hs₁, hs₂⟩ := exists_separating_open R hC
      obtain ⟨y, hy, r, hr, rfl⟩ := mem_closure_iff.1 (hx N) _ (h₁.preimage continuous_subtypeVal)
        (hs₁ q (hqC rfl))
      exact hd.ne_of_mem hy (hs₂ r fun hrC ↦ hCF.ne_of_mem hrC hr rfl) rfl
  obtain ⟨G, hGo, hFG, hG'⟩ := hX F' (fun n ↦ isClosed_closure)
    (fun m n hmn ↦ closure_mono (image_mono (hFa hmn))) hF'e
  obtain ⟨p, hp⟩ := hG (fun n ↦ iota R ⁻¹' G n) (fun n ↦ (hGo n).preimage (continuous_iota R))
    (fun n p hp ↦ hFG n (subset_closure (mem_image_of_mem _ hp)))
  have : iota R p ∈ ⋂ n, closure (G n) := mem_iInter.2 fun n ↦
    (continuous_iota R).closure_preimage_subset _ (mem_iInter.1 hp n)
  rw [hG'] at this
  exact this

end Space

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
