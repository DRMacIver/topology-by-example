/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Space
import all TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# Replacing a finite word by a safe infinite label

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

namespace Model

variable {I : Type} (M : Model I)

/-- Safe paths are dense. -/
private theorem extension (p : Word) :
    ∃ z, (∀ n < p.1, z n = extend p n) ∧ ∀ m, (p, m) ∈ M.accept z := by
  let g (z : Path) (n : ℕ) := if n < p.1 then extend p n else z (n - p.1)
  have hg : Continuous g := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n < p.1
    · simpa only [g, ite_eq_left h] using (continuous_const (X := Path) (y := extend p n))
    simpa only [g, ite_eq_right h] using (continuous_apply (A := fun _ : ℕ ↦ Bool) (n - p.1))
  have hi : Injective g := by
    intro z w he
    funext n
    simpa [g] using congrFun he (n + p.1)
  obtain ⟨z, hz⟩ := M.rich (fun _ ↦ g) (fun _ ↦ hg)
  exact ⟨g z, fun _ hn ↦ ite_eq_left hn, fun _ ↦
    M.accepts_safe (hz 0 ⟨0, fun _ _ he ↦ hi he⟩) _⟩

/-- Replace a word by an infinite path through it. Short words do
not affect a test since their labels are safe. -/
theorem exists_labels :
    ∃ L : M.X → Path, ∀ A, M.Good A ↔
      ∀ z, ∃ n, ∀ x ∈ A, (∀ j < n, L x j = z j) → x ∈ M.accept z := by
  choose g hg hu using M.extension
  let L (x : M.X) := g x.1
  refine ⟨L, fun A ↦ ⟨fun ha z ↦ ?_, fun h z ↦ ?_⟩⟩
  · obtain ⟨n, hn⟩ := ha z
    let V := ⋃ m ∈ Iio n, range fun p : Fin m → Bool ↦ g ⟨m, p⟩
    have hv : V.Finite := (finite_Iio n).biUnion fun _ _ ↦ finite_range _
    have ev (w : Path) (_ : w ∈ V) :
        ∀ᶠ m in atTop, (∀ j < m, w j = z j) → w = z := by
      by_cases hw : w = z
      · exact Eventually.of_forall fun _ _ ↦ hw
      obtain ⟨j, hj⟩ := Function.ne_iff.mp hw
      exact (eventually_gt_atTop j).mono fun _ h he ↦ (hj (he j h)).elim
    obtain ⟨m, hm, he⟩ := ((eventually_ge_atTop n).and (hv.eventually_all.mpr ev)).exists
    refine ⟨m, ?_⟩
    rintro ⟨⟨p, q⟩, l⟩ hx hw
    rcases le_or_gt n p with h | h
    · exact hn _ hx ⟨h, fun t ht ↦ (hg _ t (ht.trans_le h)).symm.trans (hw t (ht.trans_le hm))⟩
    have hh : g ⟨p, q⟩ = z :=
      he _ (mem_iUnion₂.mpr ⟨p, h, mem_range_self q⟩) hw
    exact hh ▸ hu ⟨p, q⟩ l
  obtain ⟨n, hn⟩ := h z
  exact ⟨n, fun x hx he ↦ hn _ hx fun j hj ↦
    (hg x.1 j (hj.trans_le he.1)).trans (he.2 j hj)⟩

end Model

end TopologyByExample.Alpha.Transversal.UncountableCutoff
