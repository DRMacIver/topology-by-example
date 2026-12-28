/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension

/-!
# Clopen neighbourhoods from a Vietoris selection

If `s` selects continuously from closed sets, the functions `g ↦ g⁻¹ s(gD)`
for nonempty finite `D` are continuous with finite range. They separate
points by continuity of `s` at the whole group. To make a small clopen set,
vary the selected point in a sufficiently large finite set. The set of points
that select themselves is closed and has only finitely many possible boundary
points. Use the separating functions to exclude those points, then translate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.VietorisGroups

variable {G : Type} [TopologicalSpace G] [Group G]

private def whole : VietorisHyperspace G := ⟨univ, isClosed_univ, univ_nonempty⟩

/-- A neighbourhood of the whole group contains every closed set containing
a suitable finite set, even if one of its points is omitted. -/
private theorem tests (hG : ∀ x : G, ¬ IsOpen ({x} : Set G))
    {W : Set (VietorisHyperspace G)} (hW : IsOpen W) (hp : whole ∈ W) :
    ∃ A : Set G, A.Finite ∧ ∀ (x : G) (F : VietorisHyperspace G), A \ {x} ⊆ F.val → F ∈ W := by
  have h : GenerateOpen _ W := hW
  clear hW
  revert hp
  induction h with
  | basic s hs =>
    intro hp
    rcases hs with ⟨U, _, rfl⟩ | ⟨U, hU, rfl⟩
    · exact ⟨∅, finite_empty, fun _ F _ ↦ (subset_univ F.val).trans hp⟩
    · obtain ⟨a, _, ha⟩ := hp
      obtain ⟨b, hb, hba⟩ : ∃ b ∈ U, b ≠ a := by
        by_contra! he
        have heq : U = {a} := Subset.antisymm (fun _ hy ↦ he _ hy)
          (singleton_subset_iff.mpr ha)
        exact hG a (heq ▸ hU)
      refine ⟨{a, b}, (finite_singleton b).insert a, fun x F hF ↦ ?_⟩
      by_cases hx : a = x
      · subst x
        exact ⟨b, hF ⟨by simp, hba⟩, hb⟩
      · exact ⟨a, hF ⟨by simp, hx⟩, ha⟩
  | univ => exact fun _ ↦ ⟨∅, finite_empty, fun _ _ _ ↦ trivial⟩
  | inter S T _ _ ihS ihT =>
    intro hp
    obtain ⟨A, hA, hAS⟩ := ihS hp.1
    obtain ⟨B, hB, hBT⟩ := ihT hp.2
    exact ⟨A ∪ B, hA.union hB, fun x F hF ↦
      ⟨hAS x F ((sdiff_subset_sdiff_left subset_union_left).trans hF),
        hBT x F ((sdiff_subset_sdiff_left subset_union_right).trans hF)⟩⟩
  | sUnion S _ ih =>
    rintro ⟨T, hT, hp⟩
    obtain ⟨A, hA, hAT⟩ := ih T hT hp
    exact ⟨A, hA, fun x F hF ↦ ⟨T, hT, hAT x F hF⟩⟩

variable [IsTopologicalGroup G]

/-- Translates of a fixed finite set vary continuously in the Vietoris topology. -/
private theorem continuous_translate {D : Set G} (hD : D.Finite)
    {K : G → VietorisHyperspace G} (hK : ∀ g, (K g).val = (g * ·) '' D) :
    Continuous K := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have he : K ⁻¹' {F | F.val ⊆ U} = ⋂ a ∈ D, {g | g * a ∈ U} := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq, hK, image_subset_iff, mem_iInter]
      rfl
    rw [he]
    exact hD.isOpen_biInter fun a _ ↦ hU.preimage (continuous_id.mul continuous_const)
  · have he : K ⁻¹' {F | (F.val ∩ U).Nonempty} = ⋃ a ∈ D, {g | g * a ∈ U} := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq, hK, mem_iUnion]
      constructor
      · rintro ⟨_, ⟨a, ha, rfl⟩, hga⟩
        exact ⟨a, ha, hga⟩
      · rintro ⟨a, ha, hga⟩
        exact ⟨_, ⟨a, ha, rfl⟩, hga⟩
    rw [he]
    exact isOpen_biUnion fun a _ ↦ hU.preimage (continuous_id.mul continuous_const)

variable [T2Space G] {s : VietorisHyperspace G → G}

/-- Finite translates suffice to separate any pair of points by clopen sets. -/
private theorem separate (hG : ∀ x : G, ¬ IsOpen ({x} : Set G)) (hs : Continuous s)
    (hsel : ∀ F, s F ∈ F.val) {x y : G} (hxy : x ≠ y) :
    ∃ C : Set G, IsClopen C ∧ x ∈ C ∧ y ∉ C := by
  have hne : x⁻¹ * s whole ≠ y⁻¹ * s whole :=
    fun h ↦ hxy (inv_injective (mul_right_cancel h))
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨A, hA, hAx⟩ := tests hG (hU.preimage (continuous_const.mul hs)) hx
  obtain ⟨B, hB, hBy⟩ := tests hG (hV.preimage (continuous_const.mul hs)) hy
  let D := insert (1 : G) ((x⁻¹ * ·) '' A ∪ (y⁻¹ * ·) '' B)
  have hD : D.Finite := ((hA.image _).union (hB.image _)).insert _
  have hDn : D.Nonempty := insert_nonempty _ _
  let K : G → VietorisHyperspace G := fun g ↦
    ⟨(g * ·) '' D, (hD.image _).isClosed, hDn.image _⟩
  let f := fun g : G ↦ g⁻¹ * s (K g)
  have hf : Continuous f :=
    continuous_id.inv.mul (hs.comp (continuous_translate hD (K := K) fun _ ↦ rfl))
  have hfd (g : G) : f g ∈ D := by
    obtain ⟨d, hd, he⟩ := hsel (K g)
    change g * d = s (K g) at he
    simpa only [f, ← he, inv_mul_cancel_left] using hd
  have hfx : f x ∈ U := by
    apply hAx 1 (K x)
    intro a ha
    exact ⟨x⁻¹ * a, Or.inr (Or.inl ⟨a, ha.1, rfl⟩), mul_inv_cancel_left x a⟩
  have hfy : f y ∈ V := by
    apply hBy 1 (K y)
    intro b hb
    exact ⟨y⁻¹ * b, Or.inr (Or.inr ⟨b, hb.1, rfl⟩), mul_inv_cancel_left y b⟩
  refine ⟨f ⁻¹' U, ⟨?_, hU.preimage hf⟩, hfx, fun h ↦ disjoint_left.mp hd h hfy⟩
  have he : f ⁻¹' U = f ⁻¹' (D ∩ U) := by ext g; simp [hfd]
  rw [he]
  exact (hD.inter_of_left U).isClosed.preimage hf

/-- Varying a single point of a sufficiently large finite set gives a small
open set with finite boundary. Clopen separation removes that boundary. -/
private theorem small_clopen (hG : ∀ x : G, ¬ IsOpen ({x} : Set G)) (hs : Continuous s)
    (hsel : ∀ F, s F ∈ F.val) {W : Set G} (hW : IsOpen W) (hp : s whole ∈ W) :
    ∃ C : Set G, IsClopen C ∧ C.Nonempty ∧ C ⊆ W := by
  obtain ⟨A, hA, ht⟩ := tests hG (hW.preimage hs) hp
  let F : VietorisHyperspace G := ⟨insert 1 A, (hA.insert _).isClosed, insert_nonempty _ _⟩
  let a := s F
  let B := F.val \ {a}
  have hB : B.Finite := (hA.insert 1).sdiff
  have ha : a ∉ B := fun h ↦ h.2 rfl
  let K : G → VietorisHyperspace G := fun g ↦
    ⟨insert g B, (hB.insert g).isClosed, insert_nonempty _ _⟩
  have hK : Continuous K := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · have he : K ⁻¹' {P | P.val ⊆ U} = U ∩ {_g : G | B ⊆ U} := by
        ext g
        exact insert_subset_iff
      rw [he]
      exact hU.inter isOpen_const
    · have he : K ⁻¹' {P | (P.val ∩ U).Nonempty} = U ∪ {_g : G | (B ∩ U).Nonempty} := by
        ext g
        constructor
        · rintro ⟨z, rfl | hz, hzu⟩
          exacts [Or.inl hzu, Or.inr ⟨z, hz, hzu⟩]
        · rintro (hg | ⟨z, hz, hzu⟩)
          exacts [⟨g, Or.inl rfl, hg⟩, ⟨z, Or.inr hz, hzu⟩]
      rw [he]
      exact hU.union isOpen_const
  have hsep (b : G) (hb : b ∈ B) := separate hG hs hsel (show a ≠ b from fun h ↦ ha (h ▸ hb))
  choose! V hV hVa hVb using hsep
  let C := ⋂ b ∈ B, V b
  have hc : IsClopen C := hB.isClopen_biInter hV
  have hka : K a = F :=
    Subtype.ext (insert_sdiff_singleton.trans (insert_eq_of_mem (hsel F)))
  refine ⟨C ∩ {g | s (K g) = g}, ⟨hc.isClosed.inter (isClosed_eq (hs.comp hK) continuous_id),
    ?_⟩, ⟨a, mem_iInter₂.mpr hVa, by change s (K a) = a; rw [hka]⟩, ?_⟩
  · have he : C ∩ {g | s (K g) = g} = C ∩ (s ∘ K) ⁻¹' Bᶜ := by
      ext g
      constructor
      · rintro ⟨hg, he⟩
        refine ⟨hg, ?_⟩
        change s (K g) ∉ B
        rw [show s (K g) = g from he]
        exact fun hb ↦ hVb g hb (mem_iInter₂.mp hg g hb)
      · rintro ⟨hg, hn⟩
        exact ⟨hg, (mem_insert_iff.mp (hsel (K g))).resolve_right hn⟩
    rw [he]
    exact hc.isOpen.inter (hB.isClosed.isOpen_compl.preimage (hs.comp hK))
  · rintro g ⟨_, he⟩
    rw [← show s (K g) = g from he]
    apply ht a (K g)
    exact fun z hz ↦ Or.inr ⟨Or.inr hz.1, hz.2⟩

/-- TBE-OP-1591. A Hausdorff topological group admitting a continuous
selection on its hyperspace of nonempty closed sets has ind ≤ 0. -/
public theorem op1591 : ContinuaAndDimension.TopologicalGroupVietorisSelectionZeroDimensional := by
  rintro G _ _ htg ht ⟨s, hs, hsel⟩
  rw [SmallInductiveDimLe]
  intro x U hU hx
  by_cases hi : ∃ y : G, IsOpen ({y} : Set G)
  · obtain ⟨y, hy⟩ := hi
    have ho : IsOpen ({x} : Set G) := by
      have he : {x} = (fun z ↦ y * (x⁻¹ * z)) ⁻¹' {y} := by
        ext z
        simp [inv_mul_eq_one, eq_comm]
      rw [he]
      exact hy.preimage (continuous_const.mul (continuous_const.mul continuous_id))
    exact ⟨{x}, ho, rfl, singleton_subset_iff.mpr hx,
      isClopen_iff_frontier_eq_empty.mp ⟨isClosed_singleton, ho⟩⟩
  push Not at hi
  let p := s whole
  let f := fun t : G × G ↦ x * (t.1⁻¹ * t.2)
  have hf : Continuous f := continuous_const.mul (continuous_fst.inv.mul continuous_snd)
  obtain ⟨A, B, hA, hB, ha, hb, hab⟩ :=
    isOpen_prod_iff.mp (hU.preimage hf) p p (by simpa [f] using hx)
  obtain ⟨C, hC, ⟨a, hac⟩, hsub⟩ := small_clopen hi hs hsel (hA.inter hB) ⟨ha, hb⟩
  let V := (fun z ↦ a * (x⁻¹ * z)) ⁻¹' C
  have hV : IsClopen V := hC.preimage (continuous_const.mul (continuous_const.mul continuous_id))
  refine ⟨V, hV.isOpen, by simpa [V] using hac, ?_, isClopen_iff_frontier_eq_empty.mp hV⟩
  intro z hz
  have h := hab (show (a, a * (x⁻¹ * z)) ∈ A ×ˢ B from ⟨(hsub hac).1, (hsub hz).2⟩)
  simpa [f] using h

end TopologyByExample.OpenProblems.Resolved.VietorisGroups
