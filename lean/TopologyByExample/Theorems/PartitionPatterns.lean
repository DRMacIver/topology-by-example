/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartitionModels
public import TopologyByExample.Theorems.PartitionLarge

/-!
# Choosing the sizes of the nonsingleton blocks

Without local injective paths, a block of size two suffices to prevent
them. The size of a distinguished block decides both local size tests.
With local injective paths we use only sizes at least the continuum.
In either case we can prescribe a finite or infinite set of sizes,
provided there are enough cardinals in the permitted interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.PartitionModels

private def sizes (x : Cardinal.{0}) (f : ℕ → Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => x
  | n + 1 => f n

private theorem all_sizes {x : Cardinal.{0}} {f : ℕ → Cardinal.{0}} {P : Cardinal.{0} → Prop} :
    (∀ n, P (sizes x f n)) ↔ P x ∧ ∀ n, P (f n) := by
  exact ⟨fun h ↦ ⟨h 0, fun n ↦ h (n + 1)⟩, fun h n ↦ by
    cases n with
    | zero => exact h.1
    | succ n => exact h.2 n⟩

private theorem finite_sizes (x : Cardinal.{0}) (f : ℕ → Cardinal.{0}) :
    (range (sizes x f)).Finite ↔ (range f).Finite := by
  constructor
  · exact fun h ↦ h.subset fun _ ⟨n, e⟩ ↦ ⟨n + 1, e⟩
  intro h
  apply (h.insert x).subset
  rintro _ ⟨_ | n, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr (mem_range_self n)

private theorem finite_tail (few : Prop) :
    ∃ f : ℕ → Cardinal.{0}, f 0 = 2 ∧ (∀ n, 1 < f n ∧ f n < ℵ₀) ∧
      ((range f).Finite ↔ few) := by
  by_cases h : few
  · exact ⟨fun _ ↦ 2, rfl, fun _ ↦ ⟨Cardinal.one_lt_two, by simp⟩,
      iff_of_true (by simp) h⟩
  let f (n : ℕ) : Cardinal.{0} := ↑(n + 2)
  have hi : Function.Injective f := fun _ _ e ↦ Nat.add_right_cancel (Nat.cast_injective e)
  refine ⟨f, by simp [f], fun n ↦ ⟨?_, natCast_lt_aleph0⟩,
    iff_of_false (infinite_range_of_injective hi) h⟩
  exact Nat.one_lt_cast.mpr (by omega : 1 < n + 2)

variable (k s b : Cardinal.{0}) (hb : ℵ₀ ≤ b) (hs : s ≤ k) (hk : b ≤ k)

include hb hs hk

/-- Use sizes two and `x`, adding all larger finite sizes for infinitely many
orbits. The total size is attained by the number of blocks or by `x`. -/
theorem without_paths (x : Cardinal.{0}) (few : Prop) (hx : 2 < x)
    (hu : x ≤ k) (ha : max s b = k ∨ x = k) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Profile Y k s b (x < ℵ₀) (x ≤ ℵ₀) False few := by
  obtain ⟨f, hf, hn, hr⟩ := finite_tail few
  have ha' : max s b = k ∨ ∃ n, sizes x f n = k := ha.imp_right fun h ↦ ⟨0, h⟩
  have hm : sizes x f 1 ≠ sizes x f 0 := show f 0 ≠ x by rw [hf]; exact hx.ne
  obtain ⟨Y, t, -, he⟩ := repeat_blocks k s b (sizes x f) hb hs hk
    (all_sizes.mpr ⟨Cardinal.one_lt_two.trans hx, fun n ↦ (hn n).1⟩)
    (all_sizes.mpr ⟨hu, fun n ↦ (hn n).2.le.trans (hb.trans hk)⟩) ha' (.inr ⟨1, 0, hm⟩)
  have hp : ¬ ∀ n, 𝔠 ≤ sizes x f n := by
    intro h
    exact aleph0_lt_continuum.not_ge ((h 1).trans (hn 0).2.le)
  rw [propext (iff_false_intro hp), finite_sizes, hr,
    all_sizes (P := (· < ℵ₀)), and_iff_left (fun n ↦ (hn n).2),
    all_sizes (P := (· ≤ ℵ₀)), and_iff_left (fun n ↦ (hn n).2.le)] at he
  exact ⟨Y, t, he⟩

/-- With local injective paths, use blocks of size `k` and sizes supplied by
`f`. The tail decides finiteness of the orbit set. -/
theorem with_paths (hc : 𝔠 ≤ k) (f : ℕ → Cardinal.{0})
    (hf : ∀ n, 𝔠 ≤ f n ∧ f n ≤ k) (hm : s ≠ 0 ∨ ∃ n, f n ≠ k) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Profile Y k s b False False True (range f).Finite := by
  have hp : ∀ n, 𝔠 ≤ sizes k f n := all_sizes.mpr ⟨hc, fun n ↦ (hf n).1⟩
  obtain ⟨Y, t, -, he⟩ := repeat_blocks k s b (sizes k f) hb hs hk
    (fun n ↦ one_lt_aleph0.trans_le (aleph0_le_continuum.trans (hp n)))
    (all_sizes (P := (· ≤ k)) |>.mpr ⟨le_rfl, fun n ↦ (hf n).2⟩) (.inr ⟨0, rfl⟩)
    (hm.imp_right fun ⟨n, h⟩ ↦ ⟨n + 1, 0, h⟩)
  have hn : ¬ ∀ n, sizes k f n ≤ ℵ₀ := fun h ↦ aleph0_lt_continuum.not_ge (hc.trans (h 0))
  have hl : ¬ ∀ n, sizes k f n < ℵ₀ := fun h ↦ hn (fun n ↦ (h n).le)
  rw [propext (iff_false_intro hl), propext (iff_false_intro hn), propext (iff_true_intro hp),
    finite_sizes] at he
  exact ⟨Y, t, he⟩

/-- Two large sizes suffice when only finitely many orbits are wanted.
They may coincide if there are singleton blocks. -/
theorem few_with_paths (hc : 𝔠 ≤ k) (hm : s ≠ 0 ∨ 𝔠 < k) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Profile Y k s b False False True True := by
  have he := with_paths k s b hb hs hk hc (fun _ ↦ 𝔠) (fun _ ↦ ⟨le_rfl, hc⟩)
    (hm.imp_right fun h ↦ ⟨0, h.ne⟩)
  simpa using he

/-- Infinitely many large sizes give infinitely many orbits. -/
theorem many_with_paths (hr : Room k) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Profile Y k s b False False True False := by
  obtain ⟨f, hi, hf⟩ := hr
  have h : ∃ n, f n ≠ k := by
    by_contra! he
    exact Nat.zero_ne_one (hi ((he 0).trans (he 1).symm))
  have he := with_paths k s b hb hs hk ((hf 0).1.trans (hf 0).2) f hf (.inr h)
  rwa [propext (iff_false_intro (infinite_range_of_injective hi))] at he

end TopologyByExample.PartitionModels
