/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTruth

/-!
# Reflecting the data below the cut

For A. Dow's *Compact C-closed spaces need not be sequential*, a differing level
of two scheduled branches can be chosen below the cut, as can the bound of a
promise in the hull. Conditions in the hull can decide any individual test on
parameters from the hull, including tests which fail.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {N a b j : ZFSet.{u}}

private theorem large_layout : W.Large fun N ↦
    ∀ a ∈ W.κ, ∀ j ∈ insert W.O W.O, slot W.O a j ∈ N → a ∈ N ∧ j ∈ N := by
  have hh := W.large_handles (Z := W.κ) aleph2In_mem
    (prod_mem (aleph2In_mem (M := W.M.carrier)) (insert_mem aleph1In_mem aleph1In_mem))
    (PureDelta0.pair_mem 0 1 8).toPureFormula
    (R := fun _ z x ↦ ZFSet.pair x z ∈ W.D.L) (fun _ _ _ _ _ ↦ Iff.rfl)
  refine hh.mono fun N h hn a ha j hj hx ↦ ?_
  obtain ⟨x, hm, hxn, p, hp, -, hf⟩ := hn _ (slot_mem ha hj) hx
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hj⟩, (W.D.layout _ _ _).mpr ⟨ha, hj, rfl⟩⟩
  obtain ⟨b, hb, i, hi, rfl⟩ := ZFSet.mem_prod.mp hm
  have hz := hf ⟨W.G, W.generic⟩ hp
  obtain ⟨rfl, rfl⟩ := Slots.unique ha hb hj hi ((W.D.layout _ _ _).mp hz).2.2
  exact h.proj hxn

private theorem large_bound : W.Large fun N ↦
    ∀ a ∈ W.κ, a ∈ N → W.bound a ∈ N := by
  have hh := W.large_handles (Z := W.κ) (X := W.O) aleph2In_mem aleph1In_mem
    (delta_limit 5 7 3 1 0).toPureFormula
    (R := fun U a d ↦ U.bound a = d) (by
      intro H a _ d _
      change Limit W.O W.D.S.f (W.change H).g a d ↔ _
      exact ⟨fun h ↦ ((W.change H).bound_spec a).2.unique h,
        fun he ↦ he ▸ ((W.change H).bound_spec a).2⟩)
  refine hh.mono fun N _ hn a ha han ↦ ?_
  obtain ⟨d, -, hdn, p, hp, -, hf⟩ := hn a ha han ⟨_, (W.bound_spec a).1, rfl⟩
  rwa [show W.bound a = d from hf ⟨W.G, W.generic⟩ hp]

private theorem large_diff : W.Large fun N ↦
    ∀ a ∈ W.κ, a ∈ N → ∀ b ∈ W.κ, b ∈ N → W.r a ≠ W.r b →
      ∃ i ∈ W.cut N, W.T a i ≠ W.T b i := by
  have hh := W.large_handles (Z := ZFSet.prod W.κ W.κ) (X := W.O)
    (prod_mem aleph2In_mem aleph2In_mem) aleph1In_mem
    (PureDelta0.bex_pair 1 ((delta_column 9 5 1 2 0).iff
      (delta_column 9 5 0 2 0)).not).toPureFormula
    (R := fun U z i ↦ ∃ a b, z = ZFSet.pair a b ∧ U.T a i ≠ U.T b i) (by
      intro H z hz i hi
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      change (∃ x y, ZFSet.pair a b = ZFSet.pair x y ∧
        ¬(Column (W.change H).D.S.f (W.change H).g x i 0 ↔
          Column (W.change H).D.S.f (W.change H).g y i 0)) ↔ _
      simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
      rw [(W.change H).column ha hi, (W.change H).column hb hi, T, T, Ne,
        Bool.eq_iff_iff, bit_true, bit_true])
  refine hh.mono fun N h hn a ha han b hb hbn he ↦ ?_
  have hx : ∃ i ∈ W.O, W.T a i ≠ W.T b i := by
    by_contra! hf
    apply he
    ext i
    by_cases hi : i ∈ W.O
    · exact bit_true.symm.trans ((Bool.eq_iff_iff.mp (hf i hi)).trans bit_true)
    · exact iff_of_false (mt (fun hx ↦ (W.branch ha).2 hx) hi) (mt (fun hx ↦ (W.branch hb).2 hx) hi)
  obtain ⟨i, hi, hh⟩ := hx
  obtain ⟨l, hl, hln, p, hp, -, hf⟩ := hn _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
    (h.pair han hbn) ⟨i, hi, a, b, rfl, hh⟩
  obtain ⟨x, y, heq, hne⟩ := hf ⟨W.G, W.generic⟩ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨l, ZFSet.mem_inter.mpr ⟨hln, hl⟩, hne⟩

/-- The cut requirements can be imposed together with any other finite
collection of reflection requirements. -/
theorem large_cut : W.Large W.Cut := by
  refine (W.large_layout.and (W.large_bound.and W.large_diff)).mono ?_
  rintro N h ⟨hl, hb, hd⟩
  exact ⟨h, fun a ha j hj hn ↦ (hl a ha j (ZFSet.mem_insert_of_mem _ hj) hn).2,
    fun a ha hn ↦ (hl a ha _ (ZFSet.mem_insert _ _) hn).1, hb, hd⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
