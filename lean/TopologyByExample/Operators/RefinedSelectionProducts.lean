/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.OmegaSelectionPowers
public import TopologyByExample.Theorems.ProjectiveProperties
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.RetractGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.FreeSelectionWords

/-!
# Selections on products with countable deletions

Apply the original selection principle to ordinary open rectangles. Restoring
the deletions misses points on at most countably many fibres. Use a separate
infinite block of innings on each of those fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.CocountableRefinement

open CoverGames SatX3

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size}

private theorem response_countable {α : Type*} {s : Set α} (h : r.allows s) : s.Countable := by
  cases r with
  | one => obtain ⟨a, rfl⟩ := h; exact countable_singleton a
  | fin => exact Set.Finite.countable h

/-- Ordinary rectangles leave at most countably many exceptional fibres. -/
private theorem select_rectangles [Nonempty X] [Nonempty Y] (h : Wins .point r .sequence (X × Y))
    (U : ℕ → Set (Set (CocountableRefinement X × Y))) (hu : ∀ n, Legal .point (U n)) :
    ∃ W : ℕ → Set (Set (CocountableRefinement X × Y)), (∀ n, W n ⊆ U n ∧ r.allows (W n)) ∧
      ∃ D : Set X, D.Countable ∧ ∀ z : CocountableRefinement X × Y, z.1.val ∉ D →
        ∃ n, ∃ w ∈ W n, z ∈ w := by
  classical
  have : Nonempty (CocountableRefinement X) := Nonempty.map ofOrig ‹Nonempty X›
  choose u hu' hz using fun n ↦ (legal_point_iff.mp (hu n)).2.2
  choose A V ha hv hza hzv hs using fun n z ↦
    isOpen_prod_iff.mp ((hu n).2.1 _ (hu' n z)) z.1 z.2 (hz n z)
  choose B hb C hc hzb ht using fun n z ↦ isOpen_iff.mp (ha n z) _ (hza n z)
  let R (n : ℕ) z := B n z ×ˢ V n z
  have hl (n : ℕ) : Legal .point (range (R n)) := by
    refine legal_point_iff.mpr ⟨range_nonempty _,
      forall_mem_range.mpr (fun z ↦ (hb n z).prod (hv n z)), ?_⟩
    exact fun p ↦ ⟨_, mem_range_self (ofOrig p.1, p.2), (hzb _ _).1, hzv _ _⟩
  obtain ⟨F, -, hf⟩ := h.out
  obtain ⟨hm, hcover⟩ := hf _ hl
  choose! y hy using fun n w (hw : w ∈ F (fun i ↦ range (R i)) n) ↦ (hm n).1 hw
  let S := F fun i ↦ range (R i)
  let D := ⋃ n, ⋃ w ∈ S n, C n (y n w)
  refine ⟨fun n ↦ (u n ∘ y n) '' S n, fun n ↦
    ⟨image_subset_iff.mpr (fun _ _ ↦ hu' n _), allows_image _ (hm n).2⟩, D,
    countable_iUnion (fun i ↦ (response_countable (hm i).2).biUnion fun _ _ ↦ hc _ _), ?_⟩
  intro z hz
  obtain ⟨w, hw, hmw⟩ := covers_point_iff.mp hcover (z.1.val, z.2)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  rw [← hy n w hn] at hmw
  refine ⟨n, _, mem_image_of_mem _ hn, hs n (y n w) ⟨ht n _ _
    ⟨hmw.1, fun he ↦ hz (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨w, hn, he⟩⟩)⟩, hmw.2⟩⟩

/-- Refining one factor preserves both Menger and Rothberger selection. -/
theorem prod_selection (h : Wins .point r .sequence (X × Y)) :
    Wins .point r .sequence (CocountableRefinement X × Y) := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · have : IsEmpty (CocountableRefinement X) := ⟨fun x ↦ he.false x.val⟩
    exact wins_of_countable
  rcases isEmpty_or_nonempty Y with he' | he'
  · exact wins_of_countable
  suffices ∀ U : ℕ → Set (Set (CocountableRefinement X × Y)), (∀ n, Legal .point (U n)) →
      ∃ V : ℕ → Set (Set (CocountableRefinement X × Y)),
      (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧ Covers .point (⋃ n, V n) by
    choose! V hv using this
    exact ⟨V, fun U W n heq ↦ congrArg (fun Z ↦ V Z n) (funext fun i ↦ heq i trivial), hv⟩
  intro U hu
  obtain ⟨W, hw, D, hd, hz⟩ := select_rectangles h (fun n ↦ U (Nat.pair 0 n)) (fun _ ↦ hu _)
  obtain ⟨d, hD⟩ := countable_iff_exists_subset_range.mp hd
  let f (i : ℕ) (p : X × Y) := (ofOrig (d i), p.2)
  have hf (i : ℕ) : Continuous (f i) := continuous_const.prodMk continuous_snd
  choose R hr hc using fun i ↦ CoverGames.select_range (hf i) h
    (fun n ↦ U (Nat.pair (i + 1) n)) (fun _ ↦ hu _)
  let V : ℕ → ℕ → Set (Set (CocountableRefinement X × Y))
    | 0 => W
    | i + 1 => R i
  have hv (i n : ℕ) : V i n ⊆ U (Nat.pair i n) ∧ r.allows (V i n) := by
    cases i with
    | zero => exact hw n
    | succ j => exact hr j n
  refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ ?_, covers_point_iff.mpr fun z ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hv n.unpair.1 n.unpair.2
  by_cases hm : z.1.val ∈ D
  · obtain ⟨i, hi⟩ := hD hm
    obtain ⟨n, v, hv, hs⟩ := hc i (z.1.val, z.2)
    refine ⟨v, mem_iUnion.mpr ⟨Nat.pair (i + 1) n, by rw [Nat.unpair_pair]; exact hv⟩, ?_⟩
    unfold f at hs
    rw [hi] at hs
    exact hs
  obtain ⟨n, v, hv, hs⟩ := hz z hm
  exact ⟨v, mem_iUnion.mpr ⟨Nat.pair 0 n, by rw [Nat.unpair_pair]; exact hv⟩, hs⟩

universe u

/-- Replace any finite number of repeated factors by their refinements. -/
theorem selection_fin_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (h : Wins .point r .sequence ((Fin n → X) × Y)) :
    Wins .point r .sequence ((Fin n → CocountableRefinement X) × Y) := by
  induction n generalizing Y with
  | zero =>
    refine wins_of_surjective
      (f := fun p : (Fin 0 → X) × Y ↦ ((Fin.elim0 : Fin 0 → CocountableRefinement X), p.2))
      (continuous_const.prodMk continuous_snd) ?_ h
    exact fun p ↦ ⟨(Fin.elim0, p.2), Prod.ext (Subsingleton.elim _ _) rfl⟩
  | succ n ih =>
    have hx : Wins .point r .sequence ((Fin n → X) × (X × Y)) := by
      refine wins_of_surjective (f := fun p : (Fin (n + 1) → X) × Y ↦
        ((fun i : Fin n ↦ p.1 i.succ), p.1 0, p.2)) ?_ ?_ h
      · exact (continuous_pi fun i ↦ (continuous_apply i.succ).comp continuous_fst).prodMk
          (((continuous_apply 0).comp continuous_fst).prodMk continuous_snd)
      exact fun p ↦ ⟨(Fin.cons p.2.1 p.1, p.2.2), by simp⟩
    have hm : Wins .point r .sequence (X × ((Fin n → CocountableRefinement X) × Y)) :=
      wins_of_surjective
        (f := fun p : (Fin n → CocountableRefinement X) × (X × Y) ↦ (p.2.1, p.1, p.2.2))
        (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
        (fun p ↦ ⟨(p.2.1, p.1, p.2.2), rfl⟩) (ih hx)
    refine wins_of_surjective (f := fun p : CocountableRefinement X ×
      ((Fin n → CocountableRefinement X) × Y) ↦ (Fin.cons p.1 p.2.1, p.2.2))
      ?_ ?_ (prod_selection hm)
    · exact (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ CocountableRefinement X)
        continuous_fst continuous_snd.fst).prodMk continuous_snd.snd
    exact fun p ↦ ⟨(p.1 0, Fin.tail p.1, p.2), Prod.ext (Fin.cons_self_tail p.1) rfl⟩

/-- Both ω-Menger and ω-Rothberger are invariant under countable deletions. -/
theorem omega_selection_iff :
    Wins .omega r .sequence (CocountableRefinement X) ↔ Wins .omega r .sequence X := by
  refine ⟨fun h ↦ h.omega_image continuous_toOrig toOrig_surjective, fun h ↦ ?_⟩
  refine omega_selection_iff_fin.mpr fun n ↦ ?_
  have hu : Wins .point r .sequence ((Fin n → X) × PUnit) :=
    wins_of_surjective (f := fun z : Fin n → X ↦ (z, PUnit.unit))
      (continuous_id.prodMk continuous_const) (fun z ↦ ⟨z.1, rfl⟩) (omega_selection_iff_fin.mp h n)
  exact wins_of_surjective continuous_fst (fun z ↦ ⟨(z, PUnit.unit), rfl⟩) (selection_fin_prod n hu)

/-- Every separable metrizable image of the original space is an image of the refinement. -/
theorem projective_reflection {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}
    (h : Projectively P (CocountableRefinement X)) : Projectively P X :=
  h.image continuous_toOrig toOrig_surjective

/-- The point-cover selection principles are also invariant under this refinement. -/
theorem point_selection_iff :
    Wins .point r .sequence (CocountableRefinement X) ↔ Wins .point r .sequence X := by
  refine ⟨wins_of_surjective continuous_toOrig toOrig_surjective, fun h ↦ ?_⟩
  have hu : Wins .point r .sequence (X × Unit) :=
    wins_of_surjective (continuous_id.prodMk (continuous_const (y := ())))
      (fun z ↦ ⟨z.1, rfl⟩) h
  exact wins_of_surjective continuous_fst (fun z ↦ ⟨(z, ()), rfl⟩) (prod_selection hu)

end TopologyByExample.CocountableRefinement
