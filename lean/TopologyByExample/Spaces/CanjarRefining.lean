/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarCores
public import TopologyByExample.Spaces.CanjarRuns

/-!
# Refining cylinders along dense open sets

The centres of the chosen cylinders lie in a dense set with a common
pseudointersection. Changes in a finite list of columns can be forbidden
at will by shrinking a cylinder before meeting the next dense open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ} {Z : Set (Power p J)}

/-- A thick centre in the subspace and a depth. -/
abbrev Stage (A : Set ℕ) (Z : Set (Power p J)) := {z : Z // Thick A z.val} × ℕ

/-- The relative cylinder for a stage. -/
def zone (s : Stage A Z) : Set Z := {z | Near s.2 s.1.val.val z.val}

private lemma refine_inside {U : Set Z} (ho : IsOpen U) {z : Z} (hz : z ∈ U)
    (ht : Thick A z.val) : ∃ s : Stage A Z, s.1.val = z ∧ zone s ⊆ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨m, hm⟩ := box_inside hw (show z.val ∈ W from hz)
  exact ⟨(⟨z, ht⟩, m), rfl, fun _ hy ↦ hm hy⟩

/-- A path of nested relative cylinders, meeting every prescribed open set,
with changes eventually confined away from a fixed member of the ultrafilter. -/
theorem refine_path (ha : A ∈ p) (hd : Dense {z : Z | Thick A z.val})
    (U : ℕ → Set Z) (ho : ∀ n, IsOpen (U n)) (hu : ∀ n, Dense (U n))
    {V : Set Z} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ (s : ℕ → Stage A Z) (L : Set ℕ), L ∈ p ∧ zone (s 0) ⊆ V ∧
      (∀ n, zone (s (n + 1)) ⊆ zone (s n) ∩ U n) ∧
      ∀ n, Near n (s n).1.val.val (s (n + 1)).1.val.val ∧
        Keep n L (s n).1.val.val (s (n + 1)).1.val.val := by
  obtain ⟨z, hz, htz⟩ := hd.inter_open_nonempty V hv hne
  obtain ⟨init, -, hi⟩ := refine_inside hv hz htz
  let R (n : ℕ) (s t : Stage A Z) (T : Set ℕ) : Prop :=
    zone t ⊆ zone s ∩ U n ∧ Near n s.1.val.val t.1.val.val ∧
      Keep n (A \ T) s.1.val.val t.1.val.val
  have step (n) (s : Stage A Z) (F : Set ℕ) (hf : F.Finite) :
      ∃ (t : Stage A Z) (T : Set ℕ), T.Finite ∧ Disjoint T F ∧ R n s t T := by
    obtain ⟨m, hm, hk⟩ := keep_at_depth (p := p) (J := J) n hf
    let W : Set Z := Subtype.val ⁻¹' box (max m s.2) s.1.val.val
    have hw : IsOpen W := (isOpen_box _ _).preimage continuous_subtypeVal
    have hne' := (hu n).inter_open_nonempty W hw ⟨s.1.val, Near.refl _ _⟩
    obtain ⟨y, hy, hty⟩ := hd.inter_open_nonempty _ (hw.inter (ho n)) hne'
    obtain ⟨t, he, ht⟩ := refine_inside (hw.inter (ho n)) hy hty
    have hnear : Near n s.1.val.val y.val :=
      Near.lower hy.1 (hm.trans (le_max_left _ _))
    obtain ⟨T, hT, hF, hkeep⟩ := changes s.1.property hty
      (hk _ _ (Near.lower hy.1 (le_max_left _ _)))
    refine ⟨t, T, hT, hF, fun x hx ↦ ?_, he.symm ▸ hnear, he.symm ▸ hkeep⟩
    exact ⟨Near.lower (ht hx).1 (le_max_right _ _), (ht hx).2⟩
  obtain ⟨s, L, he, hl, hs⟩ := run p R init step
  choose T hT h using hs
  refine ⟨s, A ∩ L, inter_mem (f := p.toFilter) ha hl, he.symm ▸ hi,
    fun n ↦ (h n).1, fun n ↦ ⟨(h n).2.1, (h n).2.2.mono ?_⟩⟩
  exact fun _ hx ↦ ⟨hx.1, fun hy ↦ disjoint_left.mp (hT n) hy hx.2⟩

end TopologyByExample.Canjar
