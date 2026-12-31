/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverOpen

/-!
# Finite interval control for Borel matrix entries

Once the free positions have been restricted, matching an endpoint on
a sufficiently long interval suffices for membership in a Borel entry
containing all the endpoint's earlier prefix changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair
open scoped MeasureTheory

/-- An interval test for membership in an entry of a Borel cover. -/
def Controls (q : Pattern) (U : Set Bits) : Prop :=
  ∀ m, prefixVariants (q.point false) m ⊆ U → ∃ l, ∀ x : Bits,
    (∀ i ≥ m, i ∉ q.free → x i = q.base i) →
    (∀ i ≥ m, i < l → x i = q.point false i) → x ∈ U

private theorem controls {p : Pattern} {b : Bits} {S : Set ℕ} (hs : S ⊆ p.free)
    (hu : ∀ n, ∃ i ≥ n, i ∈ S) {U : Set Bits}
    (V : ∀ m : ℕ, (Fin m → Bool) → Set Bits)
    (ho : ∀ m w, IsOpen (V m w))
    (he : ∀ y : Bits, (∀ᶠ i in atTop, i ∉ S → y i = b i) →
      ∀ m w, plug p m w y ∈ U ↔ y ∈ V m w) :
    Controls (refineBase p b S hu) U := by
  let q := refineBase p b S hu
  intro m hm
  let z := mix S b (q.point false)
  have hall : prefixVariants z m ⊆ ⋂ w, V m w := by
    intro y hy
    have hb : ∀ᶠ i in atTop, i ∉ S → y i = b i :=
      eventually_atTop.mpr ⟨m, fun i hi h ↦ (hy i hi).trans (mix_off h)⟩
    refine mem_iInter.mpr fun w ↦ (he y hb m w).mp (hm fun i hi ↦ ?_)
    rw [plug, dite_eq_right (not_lt.mpr hi), hy i hi]
    by_cases hf : i ∈ S
    · rw [ite_eq_left (hs hf)]
      exact mix_on hf
    rw [show z i = b i from mix_off hf]
    exact (show q.point false i = mix p.free p.base b i from ite_eq_right hf).symm
  obtain ⟨l, hl⟩ := controls_interval (isOpen_iInter_of_finite (ho m)) hall
  refine ⟨l, fun x hx hx' ↦ ?_⟩
  have hy : mix S b x ∈ ⋂ w, V m w := by
    refine hl _ fun i hi hil ↦ ?_
    by_cases hf : i ∈ S
    · exact (mix_on hf).trans ((hx' i hi hil).trans (mix_on hf).symm)
    exact (mix_off hf).trans (mix_off hf).symm
  have h := (he (mix S b x) (Eventually.of_forall fun i hi ↦ mix_off hi)
    m (fun i ↦ x i)).mpr (mem_iInter.mp hy _)
  rwa [plug_mix hs m x hx] at h

/-- A simultaneous refinement giving interval tests for all the entries. -/
theorem control_matrix (p : Pattern) (U : ℕ → ℕ → Set Bits)
    (hb : ∀ n k, MeasurableSet[borel Bits] (U n k)) :
    ∃ q : Pattern, q.Refines p ∧ ∀ n k, Controls q (U n k) := by
  obtain ⟨V, ho, he⟩ := representatives p U hb
  obtain ⟨b, S, hs, hu, h⟩ := reserve p he
  exact ⟨refineBase p b S hu, refines_base hs, fun n k ↦
    controls hs hu (fun m w ↦ V m w n k) (fun m w ↦ ho m w n k)
      (fun y hy m w ↦ h y hy m w n k)⟩

end TopologyByExample.OpenProblems.Resolved.SilverSelection
