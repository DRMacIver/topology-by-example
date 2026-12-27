/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPoint

/-!
# Continuity with a bound on the number of added elements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.FiniteLevels

/-- Continuity at the levels from k to n, tested only against extensions
adding at most r new elements. Values outside the levels are immaterial. -/
def Controlled {D Y : Type} [TopologicalSpace Y] (k n r : ℕ) (f : Finset D → Y) : Prop :=
  ∀ s : Finset D, k ≤ s.card → s.card ≤ n → ∀ U ∈ 𝓝 (f s),
    ∃ F : Finset D, ∀ t : Finset D, s ⊆ t → t.card ≤ n → t.card ≤ s.card + r →
      (∀ d ∈ F, d ∈ t → d ∈ s) → f t ∈ U

namespace Controlled

variable {D Y : Type} [TopologicalSpace Y] {k n r : ℕ} {f : Finset D → Y}

theorem of_continuous (h : Continuous (fun x : Point D k n ↦ f x.val)) :
    Controlled k n r f := by
  intro s hs ht U hu
  let x : Point D k n := ⟨s, hs, ht⟩
  obtain ⟨F, hf⟩ := Point.control (h.continuousAt (x := x) hu)
  refine ⟨F, fun t hst htn _ ha ↦ ?_⟩
  let y : Point D k n := ⟨t, hs.trans (Finset.card_le_card hst), htn⟩
  exact hf y fun i hi ↦ ⟨ha i hi, fun h ↦ hst h⟩

/-- On any band of at most r+1 levels inside the bounds these tests
give ordinary continuity. -/
theorem continuous (hf : Controlled k n r f) {a b : ℕ} (ha : k ≤ a)
    (hb : b ≤ n) (he : b ≤ a + r) :
    Continuous (fun x : Point D a b ↦ f x.val) := by
  classical
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  intro U hu
  obtain ⟨F, hF⟩ := hf x.val (ha.trans x.lower) (x.upper.trans hb) U hu
  have ht : ∀ᶠ y : Point D a b in 𝓝 x, x.val ⊆ y.val :=
    (Point.clopen _).isOpen.mem_nhds (Finset.Subset.refl _)
  have hc : ∀ᶠ y : Point D a b in 𝓝 x, ∀ i ∈ F, y.code i = x.code i :=
    (eventually_all_finset F).mpr fun i _ ↦
      (Point.bit i).continuousAt (isOpen_discrete _ |>.mem_nhds (mem_singleton (x.code i)))
  change ∀ᶠ y in 𝓝 x, f y.val ∈ U
  filter_upwards [ht, hc] with y hy hy'
  refine hF y.val hy (y.upper.trans hb)
    (y.upper.trans (he.trans (Nat.add_le_add_right x.lower r))) ?_
  intro i hi h
  exact Point.code_true.mp ((hy' i hi).symm.trans (Point.code_true.mpr h))

end Controlled

end TopologyByExample.FiniteLevels
