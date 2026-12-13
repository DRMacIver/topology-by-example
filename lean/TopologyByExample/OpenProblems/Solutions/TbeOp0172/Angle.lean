/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The first gap in the image of a vertex

For a nonempty compact set on the real line, consider the infimum of all omitted
values strictly above its minimum. The entire interval from the minimum through
this infimum belongs to the set. Suppose the images of a finite set of vertices
have the property that each nonempty sublevel cut at an omitted value forces a
nonempty sublevel cut at every neighbor. Then all neighbors of the vertex with
the earliest gap have to contain its gap's lower endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Angle

/-- The first possible break in a compact set above its minimum. -/
def firstGap (A : Set ℝ) : ℝ := sInf {t | t ∉ A ∧ sInf A < t}

theorem interval_subset {A : Set ℝ} (hc : IsCompact A) (hn : A.Nonempty) :
    Icc (sInf A) (firstGap A) ⊆ A := by
  intro r hr
  rcases hr.1.eq_or_lt with h | h
  · exact h ▸ hc.sInf_mem hn
  have hu : Ioo (sInf A) r ⊆ A := by
    intro t ht
    by_contra ha
    have hl : firstGap A ≤ t := csInf_le
      (show BddBelow {s | s ∉ A ∧ sInf A < s} from ⟨_, fun _ hs ↦ hs.2.le⟩) ⟨ha, ht.1⟩
    exact ht.2.not_ge (hr.2.trans hl)
  exact hc.isClosed.closure_subset (closure_mono hu (by
    rw [closure_Ioo h.ne]
    exact ⟨h.le, le_rfl⟩))

/-- The earliest gap forces a common value for the neighbors. -/
theorem common_value {V : Type} [Finite V] [Nonempty V] (adj : V → V → Prop)
    (A : V → Set ℝ) (hc : ∀ i, IsCompact (A i)) (hn : ∀ i, (A i).Nonempty)
    (hh : ∀ i j, adj i j → ∀ t, t ∉ A i → (∃ x ∈ A i, x < t) → ∃ y ∈ A j, y < t) :
    ∃ i t, ∀ j, adj i j → t ∈ A j := by
  obtain ⟨i, hi⟩ := Finite.exists_min fun i ↦ firstGap (A i)
  refine ⟨i, firstGap (A i), fun j hij ↦ interval_subset (hc j) (hn j) ⟨?_, hi j⟩⟩
  obtain ⟨r, hr⟩ := (hc i).bddAbove
  have hm := (hc i).sInf_mem (hn i)
  apply le_csInf (s := {t | t ∉ A i ∧ sInf (A i) < t})
  · exact ⟨r + 1, fun h ↦ (lt_add_one r).not_ge (hr h), (hr hm).trans_lt (lt_add_one _)⟩
  · rintro t ⟨ht, hlt⟩
    obtain ⟨y, hy, hy'⟩ := hh i j hij t ht ⟨_, hm, hlt⟩
    exact (csInf_le (hc j).bddBelow hy).trans hy'.le

/-- The usual argument, cut at an arbitrary point `p`. -/
def cut (p z : Circle) : ℝ := Complex.arg (((-1 : Circle) * (z / p) : Circle) : ℂ)

theorem injective_cut (p : Circle) : Injective (cut p) :=
  fun _ _ h ↦ div_left_inj.mp (mul_left_cancel (Circle.injective_arg h))

theorem continuousAt_cut {p z : Circle} (h : z ≠ p) : ContinuousAt (cut p) z := by
  let f := fun w : Circle ↦ (-1 : Circle) * (w / p)
  have hf : Continuous f := continuous_const.mul (continuous_id.div' continuous_const)
  have he : (f z : ℂ) ∈ Complex.slitPlane := by
    refine Complex.mem_slitPlane_iff_arg.mpr ⟨?_, Circle.coe_ne_zero _⟩
    intro he
    have he' : f z = -1 := Circle.injective_arg (by
      simp only [Circle.coe_neg, Circle.coe_one, Complex.arg_neg_one]
      exact he)
    exact h (div_eq_one.mp (mul_left_cancel (he'.trans (mul_one _).symm)))
  exact (Complex.continuousAt_arg he).comp (f := fun w ↦ (f w : ℂ))
    (continuous_subtypeVal.comp hf).continuousAt

/-- Sublevel sets cut at a missing value are clopen on a clopen domain. -/
theorem clopen_sublevel {W : Type} [TopologicalSpace W] {U : Set W} {g : W → ℝ}
    (hu : IsClopen U) (hg : ∀ x ∈ U, ContinuousAt g x) {t : ℝ} (ht : t ∉ g '' U) :
    IsClopen (U ∩ g ⁻¹' Iio t) := by
  constructor
  · have he : U ∩ g ⁻¹' Iio t = U ∩ g ⁻¹' Iic t := by
      ext x
      exact ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩,
        fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 (fun he ↦ ht ⟨_, h.1, he⟩)⟩⟩
    rw [he]
    exact (show ContinuousOn g U from fun x hx ↦ (hg x hx).continuousWithinAt)
      |>.preimage_isClosed_of_isClosed hu.isClosed isClosed_Iic
  · exact isOpen_iff_mem_nhds.mpr fun x hx ↦ Filter.inter_mem (hu.isOpen.mem_nhds hx.1)
      ((hg x hx.1).preimage_mem_nhds (isOpen_Iio.mem_nhds hx.2))

end Angle

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
