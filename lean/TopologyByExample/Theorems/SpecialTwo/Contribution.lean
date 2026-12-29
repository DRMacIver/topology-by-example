/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Fundamental
import TopologyByExample.Theorems.SpecialTwo.Addition

/-!
# Contributions of summands to third homology

Realize an action by a based map in an ambient general linear group,
recording its effect on third homology as a multiple of a standard
block. Multiplication and direct sum both add these multiples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV Matrix

variable {V W A : Type} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
  [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]
  {m n : ℕ}

namespace Split

/-- A realization on a split summand and its third homology contribution. -/
def Contribution (s : Split V A) (F : SU → V → V) (n : ℕ) : Prop :=
  ∃ b : C(SU, General A), b 1 = 1 ∧ (∀ g x, (b g).val x = s.replace (F g) x) ∧
    ∀ (t : Split Col A) (x : H SU 3), push b 3 x = n • push t.standard 3 x

theorem identity (s : Split V A) : s.Contribution (fun _ ↦ id) 0 := by
  refine ⟨ContinuousMap.const _ 1, rfl, fun _ x ↦ (s.replace_id x).symm, ?_⟩
  intro t x
  rw [push_const _ (by decide), zero_smul]

theorem column (s : Split Col A) : s.Contribution (fun g x ↦ g.val *ᵥ x) 1 := by
  refine ⟨s.standard, s.standard_one, s.standard_apply, ?_⟩
  intro t x
  rw [standard_push s t, one_smul]

theorem change (s : Split V A) {F : SU → V → V} {f : SU → W → W}
    (e : W ≃ₗ[ℂ] V) (he : ∀ g x, F g (e x) = e (f g x))
    (h : ((ofEquiv e).trans s).Contribution f n) : s.Contribution F n := by
  obtain ⟨b, hb, hk, hc⟩ := h
  refine ⟨b, hb, ?_, hc⟩
  intro g x
  rw [hk, s.replace_equiv e (he g)]

theorem Contribution.comp {s : Split V A} {f g : SU → V → V}
    (hf : s.Contribution f m) (hg : s.Contribution g n) :
    s.Contribution (fun u ↦ f u ∘ g u) (m + n) := by
  obtain ⟨a, ha, ha', hA⟩ := hf
  obtain ⟨b, hb, hb', hB⟩ := hg
  refine ⟨a * b, show a 1 * b 1 = 1 by rw [ha, hb, one_mul], ?_, ?_⟩
  · intro u x
    change (a u).val ((b u).val x) = _
    rw [ha', hb', replace_comp]
  · intro t x
    rw [push_mul ha hb, hA t, hB t, add_smul]

theorem pair (s : Split (V × W) A) {f : SU → V → V} {g : SU → W → W}
    (hf : s.leftPart.Contribution f m) (hg : s.rightPart.Contribution g n) :
    s.Contribution (fun u ↦ Prod.map (f u) (g u)) (m + n) := by
  obtain ⟨a, ha, ha', hA⟩ := hf
  obtain ⟨b, hb, hb', hB⟩ := hg
  refine ⟨a * b, show a 1 * b 1 = 1 by rw [ha, hb, one_mul], ?_, ?_⟩
  · intro u x
    change (a u).val ((b u).val x) = _
    rw [ha', hb', replace_parts]
  · intro t x
    rw [push_mul ha hb, hA t, hB t, add_smul]

theorem remove_fixed (s : Split V A) (t : Split W A) (h : s.Separate t)
    {F : SU → V → V} (hc : (s.join t h).Contribution (fun g ↦ Prod.map (F g) id) n) :
    s.Contribution F n := by
  obtain ⟨b, hb, hk, hb'⟩ := hc
  exact ⟨b, hb, fun g x ↦ (hk g x).trans (replace_join s t h (F g) x), hb'⟩

end Split

end TopologyByExample.SpecialTwo
