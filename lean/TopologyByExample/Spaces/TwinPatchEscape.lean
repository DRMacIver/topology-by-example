/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCarrier
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Escape from the two central sheets

The first bit differing from the central code is locally constant
off the two central sheets and takes arbitrarily large values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter Topology PiNat Cardinal

theorem condensation {S : Set Code} (hs : ¬S.Countable) :
    ∃ a : Code, ∀ n, ¬(S ∩ cylinder a n).Countable := by
  by_contra! hn
  let B := {U : Set Code | (∃ a : Code, ∃ n, U = cylinder a n) ∧ (S ∩ U).Countable}
  have hc : B.Countable := cylinders_countable.mono fun _ h ↦ h.1
  have hh : (⋃ U ∈ B, S ∩ U).Countable := hc.biUnion fun _ h ↦ h.2
  apply hs
  refine hh.mono fun x hx ↦ ?_
  obtain ⟨m, hm⟩ := hn x
  exact mem_iUnion₂.mpr ⟨cylinder x m, ⟨⟨_, _, rfl⟩, hm⟩, hx, self_mem_cylinder _ _⟩

theorem first_stable {x a y : Code} (hx : x ≠ a)
    (hy : y ∈ cylinder x (firstDiff x a + 1)) : firstDiff y a = firstDiff x a := by
  have he : y ≠ a := by
    rintro rfl
    exact apply_firstDiff_ne hx (hy _ (Nat.lt_succ_self _)).symm
  refine le_antisymm (le_of_not_gt ?_) ((mem_cylinder_iff_le_firstDiff he _).mp ?_)
  · intro h
    exact apply_firstDiff_ne hx ((hy _ (Nat.lt_succ_self _)).symm.trans
      (apply_eq_of_lt_firstDiff h))
  exact fun i hi ↦ (hy i (hi.trans (Nat.lt_succ_self _))).trans (apply_eq_of_lt_firstDiff hi)

namespace Carrier

theorem not_pseudocompact (D : Carrier) : ¬PseudocompactSpace D.Space := by
  classical
  let M := D.system
  obtain ⟨a, ha⟩ := condensation (System.large_image D.uncountable)
  let K := M.sheet (a, false) ∪ M.sheet (a, true)
  have hc : IsClopen K := (M.sheet_clopen _).union (M.sheet_clopen _)
  have hk : K.Countable := (M.sheet_countable _).union (M.sheet_countable _)
  let f := fun x : M.Space ↦ if x ∈ K then (0 : ℝ) else ↑(firstDiff (M.code x) a)
  have hkey (x : M.Space) (h : x ∉ K) : M.code x ≠ a := by
    intro he
    obtain ⟨⟨b, i⟩, rfl⟩ := M.point.surjective x
    change b = a at he
    subst b
    cases i
    · exact h (Or.inl (M.sheet_mem _))
    exact h (Or.inr (M.sheet_mem _))
  have hf : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro x
    refine (continuousAt_const (y := f x)).congr_of_eventuallyEq ?_
    by_cases h : x ∈ K
    · filter_upwards [hc.2.mem_nhds h] with y hy
      simp [f, h, hy]
    have hx := hkey x h
    filter_upwards [hc.1.isOpen_compl.mem_nhds h, M.continuous_code.continuousAt
      ((cyl_clopen (M.code x) (firstDiff (M.code x) a + 1)).2.mem_nhds
        (self_mem_cylinder _ _))] with y hy he
    simp only [f, ite_eq_right h, ite_eq_right (show y ∉ K from hy), first_stable hx he]
  intro hp
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range
    (X := D.Space) ⟨f ∘ Subtype.val, hf.comp continuous_subtypeVal⟩
  obtain ⟨n, hn⟩ := exists_nat_gt b
  apply ha n
  refine (hk.image M.code).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hz⟩
  by_cases ht : x ∈ K
  · exact mem_image_of_mem _ ht
  have hle : f x ≤ b := hb (mem_range_self (⟨x, hx⟩ : D.Space))
  rw [show f x = (firstDiff (M.code x) a : ℝ) from ite_eq_right ht] at hle
  have he := (mem_cylinder_iff_le_firstDiff (hkey x ht) n).mp hz
  exact (hn.not_ge (le_trans (Nat.cast_le.mpr he) hle)).elim

end Carrier

end TopologyByExample.TwinPatches
