/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Fold

/-!
# Folding peripheral points to the outer boundary

Each legal pair of branches gives a continuous global right inverse on the carpet,
and their images cover the carpet. The folding map is therefore open. Iterating it
sends every peripheral point to the outer square boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

private theorem bounds (x : carpet) :
    x.val.1 ∈ Icc (0 : ℝ) 1 ∧ x.val.2 ∈ Icc (0 : ℝ) 1 :=
  ⟨⟨x.property.1.1, x.property.1.2.1⟩, x.property.1.2.2⟩

private theorem folded {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (n : ℕ)
    (h : middle n (fold t)) : middle (n + 1) t := by
  obtain ⟨d, hd, _⟩ := select_branch ht
  simpa only [hd] using (branch_next n d (fold_mem ht)).mpr h

/-- Apply the folding map in both coordinates. -/
def folding (x : carpet) : carpet :=
  ⟨(fold x.val.1, fold x.val.2), by
    obtain ⟨ht, hu⟩ := bounds x
    exact ⟨⟨(fold_mem ht).1, (fold_mem ht).2, fold_mem hu⟩,
      fun n h ↦ x.property.2 (n + 1) ⟨folded ht n h.1, folded hu n h.2⟩⟩⟩

theorem folding_continuous : Continuous folding :=
  ((fold_continuous.comp continuous_subtypeVal.fst).prodMk
    (fold_continuous.comp continuous_subtypeVal.snd)).subtype_mk _

private def inverse (d e : Fin 3) (h : ¬(d = 1 ∧ e = 1)) (x : carpet) : carpet :=
  ⟨(branch d x.val.1, branch e x.val.2), by
    obtain ⟨ht, hu⟩ := bounds x
    refine ⟨⟨(branch_mem _ ht).1, (branch_mem _ ht).2, branch_mem _ hu⟩, ?_⟩
    rintro (_ | n) ⟨h₁, h₂⟩
    · exact h ⟨branch_first d ht h₁, branch_first e hu h₂⟩
    · exact x.property.2 n ⟨(branch_next _ d ht).mp h₁, (branch_next _ e hu).mp h₂⟩⟩

private theorem inverse_continuous (d e : Fin 3) (h : ¬(d = 1 ∧ e = 1)) :
    Continuous (inverse d e h) :=
  (((branch_continuous d).comp continuous_subtypeVal.fst).prodMk
    ((branch_continuous e).comp continuous_subtypeVal.snd)).subtype_mk _

private theorem inverse_right (d e : Fin 3) (h : ¬(d = 1 ∧ e = 1)) :
    RightInverse (inverse d e h) folding := by
  intro x
  exact Subtype.ext (Prod.ext (fold_branch d (bounds x).1) (fold_branch e (bounds x).2))

theorem folding_surjective : Surjective folding :=
  (inverse_right 0 0 (by simp)).surjective

theorem folding_open : IsOpenMap folding := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨d, hd, hd'⟩ := select_branch (bounds x).1
  obtain ⟨e, he, he'⟩ := select_branch (bounds x).2
  have h : ¬(d = 1 ∧ e = 1) := fun hv ↦ x.property.2 0 ⟨hd' hv.1, he' hv.2⟩
  have hv : inverse d e h (folding x) = x := Subtype.ext (Prod.ext hd he)
  have hw := (hU.preimage (inverse_continuous d e h)).mem_nhds
    (show folding x ∈ inverse d e h ⁻¹' U from by rwa [mem_preimage, hv])
  exact mem_of_superset hw fun z hz ↦ ⟨_, hz, inverse_right d e h z⟩

/-- Reachability under a continuous open self-surjection. -/
def Reaches (x y : carpet) : Prop :=
  ∃ f : carpet → carpet, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧ f x = y

namespace Reaches

variable {x y z : carpet}

theorem refl (x : carpet) : Reaches x x :=
  ⟨id, continuous_id, fun _ hu ↦ by rwa [image_id], surjective_id, rfl⟩

theorem trans (h : Reaches x y) (h' : Reaches y z) : Reaches x z := by
  obtain ⟨f, hf, ho, hs, rfl⟩ := h
  obtain ⟨g, hg, ho', hs', rfl⟩ := h'
  exact ⟨g ∘ f, hg.comp hf, ho'.comp ho, hs'.comp hs, rfl⟩

theorem via_homeo (e : carpet ≃ₜ carpet) (h : e x = y) : Reaches x y :=
  ⟨e, e.continuous, e.isOpenMap, e.surjective, h⟩

theorem step (x : carpet) : Reaches x (folding x) :=
  ⟨folding, folding_continuous, folding_open, folding_surjective, rfl⟩

end Reaches

/-- Every peripheral point reaches the outer square boundary. -/
theorem to_outer (x : carpet) (h : peripheral x.val) :
    ∃ y : carpet, Reaches x y ∧ y.val ∈ outer.rim := by
  obtain ⟨n, hn⟩ := peripheral_triadic h
  clear h
  induction n generalizing x with
  | zero =>
    refine ⟨x, .refl x, ?_⟩
    rw [← outer.disk_sdiff]
    refine ⟨outer_iff.mpr x.property.1, ?_⟩
    intro hx
    obtain ⟨h₁, h₂, h₃, h₄⟩ := inside_iff.mp hx
    exact hn.elim (fun ht ↦ (triadic_zero ht (bounds x).1).elim h₁.ne' h₂.ne)
      (fun ht ↦ (triadic_zero ht (bounds x).2).elim h₃.ne' h₄.ne)
  | succ n ih =>
    obtain ⟨y, hy, hy'⟩ := ih (folding x) (hn.imp fold_triadic fold_triadic)
    exact ⟨y, (Reaches.step x).trans hy, hy'⟩

end TopologyByExample.CarpetHoles
