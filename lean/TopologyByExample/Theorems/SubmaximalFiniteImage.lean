/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalPaths
import all TopologyByExample.Theorems.SubmaximalPaths
import Mathlib.Tactic.TypeStar

/-!
# Compact maps into submaximal spaces

On a compact locally connected source the principal specialisation cones
pull back to open sets. Shrinking them about the fibres of the nonisolated
values gives a homotopy to a map with finite image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.SubmaximalSpace

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P]
  [CompactSpace P] [LocallyConnectedSpace P]

/-- Principal specialisation cones have open preimages on compact locally connected sources. -/
theorem isOpen_specializes (h : SubmaximalSpace X) (f : C(P, X)) (x : X) :
    IsOpen {p | f p ⤳ x} := by
  refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  obtain ⟨U, hu, hs⟩ := h.small_connected (f p)
  obtain ⟨V, ⟨hv, hpv, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis p).mem_iff.mp
      (f.continuous.continuousAt.preimage_mem_nhds hu)
  refine mem_of_superset (hv.mem_nhds hpv) fun q hq ↦ ?_
  have hq' : f q ⤳ f p := hs (isCompact_range f.continuous) (image_subset_range _ _)
    (image_subset_iff.mpr hsub) (mem_image_of_mem f hpv)
    (hc.isPreconnected.image f f.continuous.continuousOn) _ (mem_image_of_mem f hq)
  exact hq'.trans hp

omit [CompactSpace P] [LocallyConnectedSpace P] in
private theorem collapse_closed (f : C(P, X)) {W : Set P} (hw : IsClosed W)
    (x : X) (hs : ∀ p ∈ W, f p ⤳ x) [DecidablePred (· ∈ W)] :
    Continuous (W.piecewise (fun _ ↦ x) f) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases hx : x ∈ U
  · have he : W.piecewise (fun _ ↦ x) f ⁻¹' U = f ⁻¹' U := by
      ext p
      by_cases hp : p ∈ W
      · simpa only [mem_preimage, piecewise_eq_of_mem _ _ _ hp] using
          iff_of_true hx ((hs p hp).mem_open hu hx)
      simp only [mem_preimage, piecewise_eq_of_notMem _ _ _ hp]
    rw [he]
    exact hu.preimage f.continuous
  have he : W.piecewise (fun _ ↦ x) f ⁻¹' U = f ⁻¹' U \ W := by
    ext p
    by_cases hp : p ∈ W <;> simp [piecewise, hx, hp]
  rw [he]
  exact (hu.preimage f.continuous).sdiff hw

variable [T2Space P]

private theorem collapse (h : SubmaximalSpace X) (f : C(P, X)) {A : Set X} (ha : A.Finite)
    (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) {B : Set P} (hb : IsClosed B)
    (hba : ∀ p ∈ B, f p ∉ A) :
    ∃ g : C(P, X), (∀ p, f p ⤳ g p) ∧ EqOn g f B ∧
      ∃ K : Set P, IsCompact K ∧ (∀ p ∈ K, f p ∉ A) ∧
        ∀ p, g p ∈ A ∨ (p ∈ K ∧ g p = f p) := by
  classical
  induction A, ha using Set.Finite.induction_on generalizing B with
  | empty =>
    exact ⟨f, fun _ ↦ specializes_rfl, fun _ _ ↦ rfl, univ, isCompact_univ,
      fun _ _ ↦ notMem_empty _, fun p ↦ .inr ⟨mem_univ p, rfl⟩⟩
  | @insert x A hxa _ ih =>
    have hc := (h.tHalf x).resolve_left (hi x (mem_insert x A))
    have hsub : f ⁻¹' {x} ⊆ {p | f p ⤳ x} \ B := by
      intro p hp
      have he : f p = x := hp
      exact ⟨he.symm ▸ specializes_rfl, fun h' ↦ hba p h' (.inl he)⟩
    obtain ⟨U, hu, hf, hs⟩ := normal_exists_closure_subset
      (hc.preimage f.continuous) ((h.isOpen_specializes f x).sdiff hb) hsub
    have hi' : ∀ y ∈ A, ¬ IsOpen ({y} : Set X) :=
      fun y hy ↦ hi y (mem_insert_of_mem _ hy)
    have hba' : ∀ p ∈ B ∪ closure U, f p ∉ A := by
      rintro p (hp | hp) hfp
      · exact hba p hp (mem_insert_of_mem _ hfp)
      have he : x = f p :=
        (show f p ⤳ x from (hs hp).1).mem_closed
          ((h.tHalf _).resolve_left (hi' _ hfp)) rfl
      exact hxa (he.symm ▸ hfp)
    obtain ⟨g, hg, hgf, K, hk, hka, hgk⟩ := ih hi' (hb.union isClosed_closure) hba'
    have hsp (p : P) (hp : p ∈ closure U) : g p ⤳ x := by
      rw [hgf (Or.inr hp)]
      exact (hs hp).1
    let g' : C(P, X) := ⟨_, collapse_closed g isClosed_closure x hsp⟩
    have eq (p : P) (hp : p ∉ closure U) : g' p = g p :=
      piecewise_eq_of_notMem (closure U) (fun _ ↦ x) g hp
    refine ⟨g', fun p ↦ (hg p).trans ?_, fun p hp ↦ ?_, K \ U, hk.diff hu,
      fun p hp ↦ ?_, fun p ↦ ?_⟩
    · by_cases hp : p ∈ closure U
      · have he : g' p = x := piecewise_eq_of_mem (closure U) (fun _ ↦ x) g hp
        rw [he]
        exact hsp p hp
      rw [eq p hp]
    · exact (eq p fun h' ↦ (hs h').2 hp).trans (hgf (Or.inl hp))
    · exact fun he ↦ he.elim (fun hx ↦ hp.2 (hf hx)) (hka p hp.1)
    by_cases hp : p ∈ closure U
    · have he : g' p = x := piecewise_eq_of_mem (closure U) (fun _ ↦ x) g hp
      exact .inl (.inl he)
    rw [eq p hp]
    exact (hgk p).imp (mem_insert_of_mem _) fun hh ↦
      ⟨⟨hh.1, fun hu' ↦ hp (subset_closure hu')⟩, hh.2⟩

/-- A map from a compact Hausdorff locally connected space into a submaximal space
is homotopic to one with finite image, relative to any closed set on which it is constant. -/
theorem finite_image_rel (h : SubmaximalSpace X) (f : C(P, X)) {B : Set P}
    (hb : IsClosed B) (hf : (f '' B).Subsingleton) :
    ∃ g : C(P, X), (range g).Finite ∧ f.HomotopicRel g B := by
  classical
  let A := {x ∈ range f | ¬ IsOpen ({x} : Set X)}
  have ha : A.Finite := h.finite_nonisolated (isCompact_range f.continuous)
    (fun _ hx ↦ hx.1) fun _ hx ↦ hx.2
  obtain ⟨g, hg, hgf, K, hk, hka, hgk⟩ : ∃ g : C(P, X), (∀ p, f p ⤳ g p) ∧ EqOn g f B ∧
      ∃ K : Set P, IsCompact K ∧ (∀ p ∈ K, f p ∉ A) ∧
        ∀ p, g p ∈ A ∨ (p ∈ K ∧ g p = f p) := by
    by_cases hba : ∀ p ∈ B, f p ∉ A
    · exact h.collapse f ha (fun _ hx ↦ hx.2) hb hba
    push Not at hba
    obtain ⟨p, hp, hp'⟩ := hba
    obtain ⟨g, hg, -, hK⟩ :=
      h.collapse f ha (fun _ hx ↦ hx.2) isClosed_empty (fun _ hp ↦ hp.elim)
    refine ⟨g, hg, fun q hq ↦ ?_, hK⟩
    have he := hf (mem_image_of_mem f hq) (mem_image_of_mem f hp)
    exact (hg q).mem_closed ((h.tHalf _).resolve_left (show ¬ IsOpen ({f q} : Set X) by
      rw [he]; exact hp'.2)) rfl
  have hd : IsDiscrete (f '' K) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨{y}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    obtain ⟨p, hp, rfl⟩ := hy
    exact Classical.byContradiction fun hn ↦ hka _ hp ⟨mem_range_self p, hn⟩
  have hfin : (range g).Finite :=
    (ha.union ((hk.image f.continuous).finite hd)).subset <| range_subset_iff.mpr fun p ↦
      (hgk p).imp_right fun he ↦ ⟨p, he.1, he.2.symm⟩
  let S : Set (I × P) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine ⟨g, hfin, ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ hg p.2)
    map_zero_left := fun p ↦ by simp [S, piecewise]
    map_one_left := fun p ↦ by simp [S, piecewise]
    prop' := fun t p hp ↦ by simp [S, piecewise, hgf hp] }⟩⟩

end TopologyByExample.SubmaximalSpace
