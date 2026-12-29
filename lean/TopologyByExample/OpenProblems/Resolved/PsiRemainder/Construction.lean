/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Coordinates
public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Requirements
public import TopologyByExample.Theorems.OrdinalCardinalities
public import Mathlib.Analysis.Real.Cardinality

/-!
# The construction under CH

At each countable ordinal we take care of one coordinate, one
infinite subset of the integers and one candidate continuous function.
The union remains valid by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

open Cardinal

variable {K : Type} [TopologicalSpace K] [Nonempty K] [CompactSpace K] [T2Space K]
  {c : K → OmegaOne → unitInterval} {d : Frame}

private theorem step (hc : Continuous c) (hd : Valid c d) (hs : Small d)
    (i : OmegaOne) (X : Set ℕ) (f : ℕ → unitInterval) :
    ∃ e, Grows d e ∧ Valid c e ∧ Small e ∧ Meets e X ∧ Decided c e f ∧
      ∃ g, (i, g) ∈ e.coords := by
  obtain ⟨u, hdu, hu, hsu, hm⟩ := meet hd hs X
  obtain ⟨v, huv, hv, hsv, hh⟩ := decide_function hu hsu f
  obtain ⟨e, hve, he, hse, hg⟩ := extend_coord hc hv hsv i
  exact ⟨e, (hdu.trans huv).trans hve, he, hse, hm.mono (huv.trans hve), hh.mono hve, hg⟩

theorem construction (hc : Continuous c) (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ d, Valid c d ∧ (∀ X, Meets d X) ∧ (∀ f, Decided c d f) ∧
      ∀ i, ∃ g, (i, g) ∈ d.coords := by
  classical
  have he : #OmegaOne = #(Set ℕ × (ℕ → ℝ)) := by
    simp only [OrdinalCardinalities.omegaOne, mk_prod, mk_set, mk_arrow, lift_id, mk_nat,
      mk_real, two_power_aleph0, continuum_power_aleph0]
    rw [ch, mul_eq_self aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let r : ℝ → unitInterval := Function.invFun (Subtype.val : unitInterval → ℝ)
  let ok (i : OmegaOne) (prev : Iio i → Frame) (d : Frame) :=
    Grows (join prev) d ∧ Valid c d ∧ Small d ∧ Meets d (e i).1 ∧
      Decided c d (r ∘ (e i).2) ∧ ∃ g, (i, g) ∈ d.coords
  let make (i : OmegaOne) (prev : ∀ j < i, Frame) : Frame :=
    if h : ∃ d, ok i (fun j ↦ prev j j.prop) d then h.choose else ⟨∅, ∅⟩
  let a : OmegaOne → Frame := WellFoundedLT.fix make
  have ha (i) : a i = make i (fun j _ ↦ a j) := by
    conv_lhs => unfold a; rw [WellFoundedLT.fix_eq]
  have ho (i) : ok i (fun j ↦ a j) (a i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
      have hm (j l : Iio i) (h : j ≤ l) : Grows (a j) (a l) := by
        rcases h.eq_or_lt with rfl | h
        · exact .refl _
        · exact (grows_join (fun u : Iio l.val ↦ a u) ⟨j, h⟩).trans (ih _ l.prop).1
      have hj := valid_join hc (fun j : Iio i ↦ a j) (fun j ↦ (ih j j.prop).2.1) hm
      have hs := small_join (fun j : Iio i ↦ a j) (fun j ↦ (ih j j.prop).2.2.1)
      have hex : ∃ d, ok i (fun j ↦ a j) d := step hc hj hs _ _ _
      rw [ha]
      unfold make
      rw [dite_eq_left hex]
      exact hex.choose_spec
  have hm (i j) (h : i ≤ j) : Grows (a i) (a j) := by
    rcases h.eq_or_lt with rfl | h
    · exact .refl _
    · exact (grows_join (fun u : Iio j ↦ a u) ⟨i, h⟩).trans (ho j).1
  refine ⟨join a, valid_join hc a (fun i ↦ (ho i).2.1) hm, ?_, ?_, ?_⟩
  · intro X
    obtain ⟨i, hi⟩ := e.surjective (X, fun _ ↦ 0)
    have hx := (ho i).2.2.2.1
    rw [hi] at hx
    exact hx.mono (grows_join a i)
  · intro f
    obtain ⟨i, hi⟩ := e.surjective (∅, (Subtype.val : unitInterval → ℝ) ∘ f)
    have hh := (ho i).2.2.2.2.1
    have he' : r ∘ (e i).2 = f := by
      rw [hi]
      exact funext fun n ↦ Function.leftInverse_invFun Subtype.val_injective (f n)
    rw [he'] at hh
    exact hh.mono (grows_join a i)
  · intro i
    obtain ⟨g, hg⟩ := (ho i).2.2.2.2.2
    exact ⟨g, (grows_join a i).coords hg⟩

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
