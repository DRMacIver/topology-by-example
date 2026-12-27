/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.Capture

/-!
# A slalom scale of length 𝔟

At each stage bound the earlier enumerations. On top of the ordinary growth requirement
for a scale, require the next entry to exceed that bound evaluated at the current entry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

private theorem slalom_step (a : BoundingIndex) (u : Iio a → ℕ → ℕ) (d : ℕ → ℕ) :
    ∃ v : ℕ → ℕ, StrictMono v ∧ (∀ n, d n ≤ v n) ∧
      ∀ i, (∀ᶠ n in atTop, u i n < v n) ∧
        (StrictMono (u i) → Slaloms v (u i)) := by
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt (cardinal_initial_boundingIndex a) : #(range u) < boundingNumber)
  let v : ℕ → ℕ := Nat.rec (max (d 0) (b 0) + 1)
    (fun n k ↦ max (max (d (n + 1)) (b (n + 1))) (max k (b k)) + 1)
  have he (n) : v (n + 1) = max (max (d (n + 1)) (b (n + 1))) (max (v n) (b (v n))) + 1 :=
    rfl
  have hv : StrictMono v := by
    apply strictMono_nat_of_lt_succ
    intro n
    rw [he]
    omega
  have hdb (n) : d n ≤ v n ∧ b n < v n := by
    cases n with
    | zero =>
      change d 0 ≤ max (d 0) (b 0) + 1 ∧ b 0 < max (d 0) (b 0) + 1
      omega
    | succ n => rw [he]; omega
  refine ⟨v, hv, fun n ↦ (hdb n).1, fun i ↦ ?_⟩
  have hi := hb _ (mem_range_self i)
  refine ⟨hi.mono fun n hn ↦ hn.trans_lt (hdb n).2, fun h ↦ ?_⟩
  filter_upwards [hv.tendsto_atTop.eventually hi] with n hn
  refine ⟨v n, h.id_le _, hn.trans_lt ?_⟩
  rw [he]
  omega

private noncomputable def slalom (d : BoundingIndex → ℕ → ℕ) : BoundingIndex → ℕ → ℕ :=
  wellFounded_lt.fix fun a old ↦ (slalom_step a (fun i ↦ old i.val i.property) (d a)).choose

private theorem slalom_eq (d : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    slalom d a = (slalom_step a (slalom d ∘ Subtype.val) (d a)).choose := by
  rw [slalom, WellFounded.fix_eq]

/-- A slalom 𝔟-scale exists in ZFC. Every later enumeration separates each earlier range. -/
theorem exists_slalom_scale :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) ∧
      ∀ a b, a < b → Slaloms (f b) (f a) := by
  obtain ⟨d, hd⟩ := exists_indexed_unbounded
  have hm (a) : StrictMono (slalom d a) := by
    rw [slalom_eq]
    exact (slalom_step _ _ _).choose_spec.1
  refine ⟨slalom d, hm, ?_, ?_, ?_⟩
  · intro a b hab
    rw [slalom_eq d b]
    exact ((slalom_step b (slalom d ∘ Subtype.val) _).choose_spec.2.2 ⟨a, hab⟩).1
  · rintro ⟨g, hg⟩
    apply hd
    refine ⟨g, ?_⟩
    rintro _ ⟨a, rfl⟩
    have hle (n) : d a n ≤ slalom d a n := by
      rw [slalom_eq]
      exact (slalom_step _ _ _).choose_spec.2.1 n
    exact (hg _ (mem_range_self a)).mono fun n hn ↦ (hle n).trans hn
  · intro a b hab
    rw [slalom_eq d b]
    exact ((slalom_step b (slalom d ∘ Subtype.val) _).choose_spec.2.2 ⟨a, hab⟩).2 (hm a)

end TopologyByExample.ScaleSets
