/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Terminal
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Constant earlier colours

The elementary infinite Ramsey argument applied in reverse order
makes the colour of every earlier term the same. The terminal point
continues to serve for all later terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

variable {A C : Type} [Finite C]

theorem thin (c : ℕ → ℕ → C) : ∃ (s : ℕ → ℕ) (k : C), StrictMono s ∧
    ∀ n m, n < m → c (s n) (s m) = k := by
  classical
  let W := {S : Set ℕ // S.Infinite}
  have next (S : W) : ∃ (p : ℕ) (k : C) (T : W), p ∈ S.val ∧ T.val ⊆ S.val ∧
      ∀ x ∈ T.val, p < x ∧ c p x = k := by
    obtain ⟨p, hp⟩ := S.property.nonempty
    let D := S.val \ Iic p
    have : Infinite D := infinite_coe_iff.mpr (S.property.sdiff (finite_Iic p))
    let d (x : D) := c p x
    obtain ⟨k, hk⟩ := Finite.exists_infinite_fiber d
    let T := Subtype.val '' (d ⁻¹' {k})
    have hT : T.Infinite := (infinite_coe_iff.mp hk).image Subtype.val_injective.injOn
    refine ⟨p, k, ⟨T, hT⟩, hp, ?_, ?_⟩
    · rintro _ ⟨x, -, rfl⟩
      exact x.property.1
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨lt_of_not_ge x.property.2, hx⟩
  choose p k g h using next
  let w : ℕ → W := Nat.rec ⟨univ, infinite_univ⟩ fun _ S ↦ g S
  have ha : Antitone (fun n ↦ (w n).val) :=
    antitone_nat_of_succ_le (fun n ↦ (h (w n)).2.1)
  have step (n m) (hnm : n < m) :
      p (w n) < p (w m) ∧ c (p (w n)) (p (w m)) = k (w n) :=
    (h (w n)).2.2 _ (ha (show n + 1 ≤ m from hnm) (h (w m)).1)
  obtain ⟨a, he⟩ := Finite.exists_infinite_fiber (k ∘ w)
  let t := Nat.orderEmbeddingOfSet ((k ∘ w) ⁻¹' {a})
  exact ⟨fun n ↦ p (w (t n)), a, fun _ _ h ↦ (step _ _ (t.strictMono h)).1,
    fun n _ h ↦ (step _ _ (t.strictMono h)).2.trans
      (show k (w (t n)) = a from (Nat.Subtype.ofNat ((k ∘ w) ⁻¹' {a}) n).property)⟩

theorem rows [Uncountable A] (c : A → A → C) :
    ∃ (t : A) (s : ℕ → A) (k : C), Injective s ∧ (∀ n, s n ≠ t) ∧
      ∀ n m, n < m → c (s n) (s m) = c (s n) t ∧ c (s m) (s n) = k := by
  obtain ⟨t, s, hs, ht, h⟩ := terminal c
  obtain ⟨u, k, hu, hk⟩ := thin (fun n m ↦ c (s m) (s n))
  exact ⟨t, s ∘ u, k, hs.comp hu.injective, fun n ↦ ht _,
    fun n m e ↦ ⟨h _ _ (hu e), hk n m e⟩⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
