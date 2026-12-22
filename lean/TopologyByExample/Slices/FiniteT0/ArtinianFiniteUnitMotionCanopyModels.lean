/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionCanopy

/-!
# Moving only isolated points

Choose a base with the required semiregularity sign before adjoining
the two maximal tips. Attaching them away from a selected test point
preserves failure of semiregularity when it is required.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder FiniteT0

variable {r : Slices.Row 32} {p s l : Bool}

/-- Preserve the ability to recognise added tips while choosing the
semiregularity of the rigid model. -/
theorem Base.semi (h : Base r p) (s : Bool) :
    ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X)
      (_ : Topology.IsUpperSet X) (_ : Finite X),
      Form X r p s ∧ NoBeat X ∧ ∀ x : X, IsMax x → ¬ IsMin x := by
  obtain ⟨X, _, _, _, _, f, hb, _, hn⟩ := h
  cases s with
  | false => exact ⟨_, inferInstance, inferInstance, inferInstance, inferInstance, f, hb, hn⟩
  | true =>
    obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
    let : Topology.IsUpperSet (Semiregularization X × Y) := Topology.IsUpperSet.prod
    have hl : ShortLeaves (Semiregularization X) := short (fun x m k ↦ hn x k m)
    have hs : ∀ x : Semiregularization X, IsMax x → ¬ IsMin x := by
      rintro (x | t) hx hm
      · exact hn x (fun _ l ↦ of_le_of.mp (hx (of_le_of.mpr l))) (isMin_of.mp hm)
      exact not_top_le_of t t.val (hm (of_le_top.mpr le_rfl))
    have h' := f.decorate (S := {x | ¬ IsMax x}) hb (t := true)
      (iff_of_true Semiregularization.semiregularSpace rfl)
    exact ⟨Semiregularization X × Y, inferInstance, inferInstance, inferInstance, inferInstance,
      h'.product hl hy (hu.mpr rfl), RootedProduct.noBeat hs,
      fun _ k m ↦ hs _ (Prod.isMax_iff.mp k).1 (Prod.isMin_iff.mp m).1⟩

/-- Retain precisely the moving pair of maximal points. -/
theorem Base.canopy (h : Base r p) {L : Prop} :
    Model r p s True False True False False L := by
  obtain ⟨X, _, _, _, _, f, hb, hn⟩ := h.semi s
  have g := Body.of_form f
  have n := f.not_normal
  rw [normalSpace_iff_unique_minimum_below] at n
  push Not at n
  obtain ⟨z, u, v, mu, mv, uz, vz, uv⟩ := n
  obtain ⟨y, hy⟩ : ∃ y : X, s ≠ true → ∃ x : X, (∀ w, y ≤ w → ∃ q, x ≤ q ∧ w ≤ q) ∧ ¬ x ≤ y := by
    by_cases k : s = true
    · exact ⟨u, fun he ↦ (he k).elim⟩
    have he := mt g.semi.mp k
    rw [semiregularSpace_iff_common_upper_bounds] at he
    push Not at he
    obtain ⟨x, y, h₁, h₂⟩ := he
    exact ⟨y, fun _ ↦ ⟨x, h₁, h₂⟩⟩
  obtain ⟨b, mb, by'⟩ : ∃ b : X, IsMin b ∧ b ≠ y := by
    by_cases k : u = y
    · exact ⟨v, mv, k ▸ uv.symm⟩
    exact ⟨u, mu, k⟩
  let : TopologicalSpace (Canopy b) := Topology.upperSet _
  let : Topology.IsUpperSet (Canopy b) := ⟨rfl⟩
  have hs : SemiregularSpace (Canopy b) ↔ s = true := by
    refine ⟨?_, fun k ↦ Canopy.semiregular (fun e ↦ hn b e mb) (g.semi.mpr k)⟩
    intro k
    by_contra he
    obtain ⟨x, test, hne⟩ := hy he
    apply hne
    apply (Canopy.old_le (b := b)).mp
    apply semiregularSpace_iff_common_upper_bounds.mp k
    apply Canopy.cases
    · intro w l
      obtain ⟨q, qx, qw⟩ := test _ (Canopy.old_le.mp l)
      exact ⟨Canopy.old b q, qx, qw⟩
    exact fun _ l ↦ (by' (le_antisymm (mb (Canopy.le_apex.mp l)) (Canopy.le_apex.mp l))).elim
  exact (Canopy.body g mb hs).model (Canopy.action hb f.rigid b)
    (Canopy.marks hn mu mv uz vz uv) (iff_false_intro Canopy.no_cuts)

/-- Packed model in which only isolated points are marked. -/
theorem canopyWord {w : ℕ} (h : Pointed (wordRow32 w) false false p)
    (ht : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true) :
    Certified w p s true false true false false l := by
  simpa [Certified] using (base h ht.1 ht.2.1 ht.2.2).canopy (s := s) (L := l = true)

end TopologyByExample.FinitePoset.Extended.Moving
