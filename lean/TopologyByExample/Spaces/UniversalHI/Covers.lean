/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Components
public import TopologyByExample.Theorems.TinyBundle008

/-!
# The three-set folding criterion

For two closed sets with prescribed disjoint open neighbourhoods in a compact
Hausdorff space with nested subcontinua, the Krasinkiewicz–Minc fold is obtained
by separating components of two overlapping closed subspaces. We give the version
with intermediate closed neighbourhoods, which also localizes the middle sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

omit [T2Space X] in
theorem disjoint_hulls (hn : HasNestedSubcontinua X) {F G A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hf : Disjoint F B) (hg : Disjoint G A) :
    Disjoint (hull A F) (hull B G) := by
  rw [disjoint_left]
  intro x hx hy
  obtain ⟨P, hp, hp', hcp, hxp, u, hup, hu⟩ := hull_witness ha hx
  obtain ⟨Q, hq, hq', hcq, hxq, v, hvq, hv⟩ := hull_witness hb hy
  rcases hn P Q hp' hcp hq' hcq ⟨x, hxp, hxq⟩ with h | h
  · exact disjoint_left.mp hf hu (hq (h hup))
  · exact disjoint_left.mp hg hv (hp (h hvq))

/-- The outer pieces are relatively clopen in their respective closed spaces
and contain the prescribed closed sets. -/
theorem disjoint_outer_pieces (hn : HasNestedSubcontinua X) {F G A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hf : IsClosed F) (hg : IsClosed G)
    (hfa : F ⊆ A) (hgb : G ⊆ B) (hfb : Disjoint F B) (hga : Disjoint G A) :
    ∃ L R, IsClosed L ∧ IsClosed R ∧ IsClosed (A \ L) ∧ IsClosed (B \ R) ∧
      F ⊆ L ∧ G ⊆ R ∧ L ⊆ A ∧ R ⊆ B ∧ Disjoint L R := by
  obtain ⟨L, hl, ha', hfl, hla, hd⟩ := exists_relative_clopen ha hf (closed_hull hb hg)
    hfa (disjoint_hulls hn ha hb hfb hga)
  obtain ⟨R, hr, hb', hgr, hrb, hd'⟩ := exists_relative_clopen hb hg hl hgb hd.symm
  exact ⟨L, R, hl, hr, ha', hb', hfl, hgr, hla, hrb, hd'.symm⟩

/-- A fold from `F` to `G`. Left and middle can meet only outside the interior
of `A`, middle and right only outside the interior of `B`. -/
theorem three_set_fold (hn : HasNestedSubcontinua X) {F G A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hf : IsClosed F) (hg : IsClosed G)
    (hfa : F ⊆ interior A) (hgb : G ⊆ interior B) (hfb : Disjoint F B) (hga : Disjoint G A) :
    ∃ L M R, IsClosed L ∧ IsClosed M ∧ IsClosed R ∧ L ∪ M ∪ R = univ ∧
      F ⊆ L ∧ G ⊆ R ∧ L ⊆ A ∧ R ⊆ B ∧ Disjoint L R ∧
      L ∩ M ⊆ (interior A)ᶜ ∧ M ∩ R ⊆ (interior B)ᶜ ∧ Disjoint M F ∧ Disjoint M G := by
  obtain ⟨L, R, hl, hr, ha', hb', hfl, hgr, hla, hrb, hd⟩ :=
    disjoint_outer_pieces hn ha hb hf hg (hfa.trans interior_subset)
      (hgb.trans interior_subset) hfb hga
  let M := ((A \ L) ∪ (interior A)ᶜ) ∩ ((B \ R) ∪ (interior B)ᶜ)
  have hm : IsClosed M := (ha'.union isOpen_interior.isClosed_compl).inter
    (hb'.union isOpen_interior.isClosed_compl)
  have h₁ : L ∩ M ⊆ (interior A)ᶜ := fun _ h ↦
    h.2.1.resolve_left fun h' ↦ h'.2 h.1
  have h₂ : M ∩ R ⊆ (interior B)ᶜ := fun _ h ↦
    h.1.2.resolve_left fun h' ↦ h'.2 h.2
  refine ⟨L, M, R, hl, hm, hr, ?_, hfl, hgr, hla, hrb, hd, h₁, h₂, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hL : x ∈ L
    · exact .inl (.inl hL)
    by_cases hR : x ∈ R
    · exact .inr hR
    refine .inl (.inr ⟨?_, ?_⟩)
    · exact or_iff_not_imp_right.mpr fun h ↦ ⟨interior_subset (not_not.mp h), hL⟩
    · exact or_iff_not_imp_right.mpr fun h ↦ ⟨interior_subset (not_not.mp h), hR⟩
  · exact disjoint_left.mpr fun _ h hf ↦ h₁ ⟨hfl hf, h⟩ (hfa hf)
  · exact disjoint_left.mpr fun _ h hg ↦ h₂ ⟨h, hgr hg⟩ (hgb hg)

end TopologyByExample.UniversalHI
