/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPointExtension.Escaping

/-!
# A clopen separation with two noncompact sides

Enlarge the prescribed closed sets by disjoint sequences tending to
infinity before applying clopen separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {H K : Set X}

theorem reserves (E : CompactExhaustion X) (hh : Escapes Hᶜ) (hk : Escapes Kᶜ) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Escapes A ∧ Escapes B ∧
      A ⊆ Kᶜ ∧ B ⊆ Hᶜ ∧ Disjoint A B := by
  let V (i : ℕ) := if i % 2 = 0 then Kᶜ else Hᶜ
  have hv (i) : Escapes (V i) := by unfold V; split <;> assumption
  obtain ⟨f, hinj, hf, he⟩ := alternating E V hv
  let a (n : ℕ) := f (2 * n)
  let b (n : ℕ) := f (2 * n + 1)
  have ha (n : ℕ) : a n ∉ E n := fun h ↦ he (2 * n) (E.subset (by omega) h)
  have hb (n : ℕ) : b n ∉ E n := fun h ↦ he (2 * n + 1) (E.subset (by omega) h)
  refine ⟨range a, range b, closed_range E a ha, closed_range E b hb, escaping_range E a ha,
    escaping_range E b hb, range_subset_iff.mpr ?_, range_subset_iff.mpr ?_, ?_⟩
  · intro n
    simpa [a, V] using hf (2 * n)
  · intro n
    simpa [b, V, show (2 * n + 1) % 2 ≠ 0 by omega] using hf (2 * n + 1)
  apply Set.disjoint_left.mpr
  rintro _ ⟨m, rfl⟩ ⟨n, heq⟩
  have : 2 * n + 1 = 2 * m := hinj heq
  omega

theorem partition (base : HasBase X) (hh : IsClosed H) (hk : IsClosed K)
    (hd : Disjoint H K) (eh : Escapes Hᶜ) (ek : Escapes Kᶜ) :
    ∃ U : Set X, IsClopen U ∧ H ⊆ U ∧ K ⊆ Uᶜ ∧ Escapes U ∧ Escapes Uᶜ := by
  have := base.localCompact
  have := base.second
  obtain ⟨A, B, ha, hb, ea, eb, hak, hbh, hab⟩ :=
    reserves (CompactExhaustion.choice X) eh ek
  have hd' : Disjoint (H ∪ A) (K ∪ B) := by
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    exact ⟨⟨hd, Set.disjoint_left.mpr fun _ hx hy ↦ hbh hy hx⟩,
      Set.disjoint_left.mpr fun _ hx hy ↦ hak hx hy, hab⟩
  obtain ⟨U, hu, hf, hg⟩ := base.separate.out _ _ (hh.union ha) (hk.union hb) hd'
  exact ⟨U, hu, subset_union_left.trans hf, subset_union_left.trans hg,
    ea.mono (subset_union_right.trans hf), eb.mono (subset_union_right.trans hg)⟩

end TopologyByExample.TwoPointExtension
