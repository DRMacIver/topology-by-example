/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond

/-!
# Coherent finite subsets of the countable ordinals

There are finite sets `F α n` of countable ordinals `≤ α`, increasing in `n` with union `[0, α]`,
such that `F ξ n` is the part of `F α n` below `ξ` whenever `ξ ∈ F α n`, and such that `F α n` has
size `o(n)` for each `α`. These are the finite sets of a coherent function on pairs of countable
ordinals, of the kind studied by S. Todorcevic, with a growth condition.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-- Recursion along a well-order, for a property of the values up to an index. -/
theorem exists_rec {I T : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty T]
    (Q : I → (I → T) → Prop) (hloc : ∀ a f g, (∀ c ≤ a, f c = g c) → Q a f → Q a g)
    (h : ∀ a f, (∀ c < a, Q c f) → ∃ t, Q a (Function.update f a t)) : ∃ F, ∀ a, Q a F := by
  classical
  obtain ⟨t0⟩ := (inferInstance : Nonempty T)
  let ext : ∀ a : I, (∀ c < a, T) → I → T := fun a prev c => if hc : c < a then prev c hc else t0
  let G : ∀ a : I, (∀ c < a, T) → T := fun a prev =>
    if h : ∃ t, Q a (Function.update (ext a prev) a t) then h.choose else t0
  let F : I → T := (wellFounded_lt (α := I)).fix G
  have hF : ∀ a, F a = G a fun c _ => F c := fun a => WellFounded.fix_eq _ _ _
  refine ⟨F, fun a => ?_⟩
  induction a using (wellFounded_lt (α := I)).induction with
  | _ a ih =>
  have hext : ∀ c < a, ext a (fun c _ => F c) c = F c := fun c hc => dite_eq_left hc
  have hex := h a (ext a fun c _ => F c) fun c hc =>
    hloc c F _ (fun d hd => (hext d (hd.trans_lt hc)).symm) (ih c hc)
  have hFa : F a = hex.choose := by
    rw [hF a]
    exact dite_eq_left hex
  refine hloc a _ _ (fun c hc => ?_) hex.choose_spec
  rcases hc.eq_or_lt with rfl | hc
  · rw [Function.update_self, hFa]
  · rw [Function.update_of_ne hc.ne, hext c hc]

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The properties of the sets at one ordinal. -/
structure Good (F : Ω₁ → ℕ → Finset Ω₁) (α : Ω₁) : Prop where
  self_mem : ∀ n, α ∈ F α n
  le : ∀ n, ∀ ξ ∈ F α n, ξ ≤ α
  mono : ∀ m n, m ≤ n → F α m ⊆ F α n
  exists_mem : ∀ ξ ≤ α, ∃ n, ξ ∈ F α n
  coherent : ∀ n, ∀ ξ ∈ F α n, ∀ η, η ∈ F ξ n ↔ η ∈ F α n ∧ η ≤ ξ
  small : ∀ m : ℕ, ∃ N, ∀ n ≥ N, (m + 1) * (F α n).card ≤ n + 1

private theorem good_congr {F G : Ω₁ → ℕ → Finset Ω₁} {α : Ω₁} (h : ∀ c ≤ α, F c = G c)
    (hF : Good F α) : Good G α := by
  have hα := h α le_rfl
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact hα ▸ hF.self_mem
  · exact hα ▸ hF.le
  · exact hα ▸ hF.mono
  · exact hα ▸ hF.exists_mem
  · intro n ξ hξ η
    rw [← hα] at hξ ⊢
    rw [← h ξ (hF.le n ξ hξ)]
    exact hF.coherent n ξ hξ η
  · exact hα ▸ hF.small

private theorem exists_cofinal {α : Ω₁} (h : ∃ β, β < α) :
    ∃ a : ℕ → Ω₁, Monotone a ∧ (∀ k, a k < α) ∧ ∀ β < α, ∃ k, β ≤ a k := by
  obtain ⟨β₀, hβ₀⟩ := h
  have : Countable (Iio α) := (to_countable (Iio α)).to_subtype
  have : Nonempty (Iio α) := ⟨⟨β₀, hβ₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio α)
  refine ⟨fun k => (partialSups e k).val, fun k l hkl => (partialSups e).monotone hkl,
    fun k => (partialSups e k).property, fun β hβ => ?_⟩
  obtain ⟨k, hk⟩ := he ⟨β, hβ⟩
  exact ⟨k, by
    have := le_partialSups e k
    rw [hk] at this
    exact this⟩

private theorem step (α : Ω₁) (F : Ω₁ → ℕ → Finset Ω₁) (hF : ∀ c < α, Good F c) :
    ∃ t, Good (Function.update F α t) α := by
  classical
  by_cases h0 : ∃ β, β < α
  swap
  · refine ⟨fun _ => {α}, ?_⟩
    have hmin : ∀ ξ ≤ α, ξ = α := fun ξ hξ => hξ.antisymm (not_lt.1 fun h => h0 ⟨ξ, h⟩)
    constructor <;> simp only [Function.update_self, Finset.mem_singleton, Finset.card_singleton]
    · exact fun _ => trivial
    · exact fun _ ξ h => h.le
    · exact fun _ _ _ => Finset.Subset.refl _
    · exact fun ξ hξ => ⟨0, hmin ξ hξ⟩
    · rintro n _ rfl η
      simp only [Function.update_self, Finset.mem_singleton]
      exact ⟨fun h => ⟨h, h.le⟩, fun h => h.1⟩
    · exact fun m => ⟨m, fun n hn => by omega⟩
  obtain ⟨a, ha, haα, hcof⟩ := exists_cofinal h0
  -- thresholds
  have hN : ∀ k : ℕ, ∃ N, k ≤ N ∧ ∀ n ≥ N, (k + 1) * ((F (a k) n).card + 1) ≤ n + 1 ∧
      ∀ i < k, a i ∈ F (a (i + 1)) n := by
    intro k
    obtain ⟨N₁, h1⟩ := (hF _ (haα k)).small (2 * k + 1)
    have h2 : ∀ i, ∃ n, a i ∈ F (a (i + 1)) n := fun i =>
      (hF _ (haα (i + 1))).exists_mem _ (ha (Nat.le_succ i))
    choose M hM using h2
    refine ⟨max N₁ (max (2 * k + 2) ((Finset.range k).sup M)), by omega, fun n hn => ⟨?_, ?_⟩⟩
    · have h3 := h1 n (by omega)
      have h4 : 2 * k + 2 ≤ n := by omega
      nlinarith
    · intro i hi
      refine (hF _ (haα (i + 1))).mono (M i) n ?_ (hM i)
      have := Finset.le_sup (f := M) (Finset.mem_range.2 hi)
      omega
  choose N hkN hN using hN
  let κ : ℕ → ℕ := fun n => Nat.findGreatest (fun k => N k ≤ n) n
  have hκ : ∀ n, N 0 ≤ n → N (κ n) ≤ n := fun n hn =>
    Nat.findGreatest_spec (P := fun k => N k ≤ n) (Nat.zero_le n) hn
  have hκle : ∀ k n, N k ≤ n → k ≤ κ n := fun k n hn =>
    Nat.le_findGreatest ((hkN k).trans hn) hn
  have hκmono : ∀ m n, N 0 ≤ m → m ≤ n → κ m ≤ κ n := fun m n h0 hmn =>
    hκle _ _ ((hκ m h0).trans hmn)
  have hchain : ∀ n i j, i ≤ j → (∀ l < j, a l ∈ F (a (l + 1)) n) → F (a i) n ⊆ F (a j) n := by
    intro n i j hij
    induction j, hij using Nat.le_induction with
    | base => exact fun _ => Finset.Subset.refl _
    | succ j hij ih =>
      intro hj η hη
      have h1 := ih (fun l hl => hj l (by omega)) hη
      exact (((hF _ (haα (j + 1))).coherent n _ (hj j (Nat.lt_succ_self j)) η).1 h1).1
  let t : ℕ → Finset Ω₁ := fun n => if N 0 ≤ n then insert α (F (a (κ n)) n) else {α}
  have ht1 : ∀ n, N 0 ≤ n → t n = insert α (F (a (κ n)) n) := fun n hn => ite_eq_left hn
  have ht2 : ∀ n, ¬ N 0 ≤ n → t n = {α} := fun n hn => ite_eq_right hn
  have hmemt : ∀ n, α ∈ t n := fun n => by
    by_cases hn : N 0 ≤ n
    · rw [ht1 n hn]
      exact Finset.mem_insert_self _ _
    · rw [ht2 n hn]
      exact Finset.mem_singleton_self _
  have hcase : ∀ n, ∀ ξ ∈ t n, ξ = α ∨ N 0 ≤ n ∧ ξ ∈ F (a (κ n)) n ∧ ξ < α := by
    intro n ξ hξ
    by_cases hn : N 0 ≤ n
    · rw [ht1 n hn, Finset.mem_insert] at hξ
      exact hξ.imp id fun h => ⟨hn, h, ((hF _ (haα _)).le n ξ h).trans_lt (haα _)⟩
    · rw [ht2 n hn, Finset.mem_singleton] at hξ
      exact Or.inl hξ
  have hle : ∀ n, ∀ ξ ∈ t n, ξ ≤ α := fun n ξ hξ =>
    (hcase n ξ hξ).elim (fun h => h.le) fun h => h.2.2.le
  have hG : ∀ c < α, Function.update F α t c = F c := fun c hc =>
    Function.update_of_ne hc.ne _ _
  refine ⟨t, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa only [Function.update_self] using hmemt
  · simpa only [Function.update_self] using hle
  · intro m n hmn
    simp only [Function.update_self]
    intro ξ hξ
    rcases hcase m ξ hξ with rfl | ⟨hm, h, -⟩
    · exact hmemt n
    · rw [ht1 n (hm.trans hmn)]
      refine Finset.mem_insert_of_mem (hchain n _ _ (hκmono m n hm hmn) ?_ ?_)
      · exact (hN _ n (hκ n (hm.trans hmn))).2
      · exact (hF _ (haα _)).mono m n hmn h
  · intro ξ hξ
    simp only [Function.update_self]
    rcases hξ.eq_or_lt with rfl | hξ
    · exact ⟨0, hmemt 0⟩
    obtain ⟨k, hk⟩ := hcof ξ hξ
    obtain ⟨m, hm⟩ := (hF _ (haα k)).exists_mem ξ hk
    let n := max m (max (N k) (N 0))
    have hn0 : N 0 ≤ n := by omega
    refine ⟨n, ?_⟩
    rw [ht1 n hn0]
    refine Finset.mem_insert_of_mem (hchain n _ _ (hκle k n (by omega)) ?_ ?_)
    · exact (hN _ n (hκ n hn0)).2
    · exact (hF _ (haα k)).mono m n (by omega) hm
  · intro n ξ hξ η
    simp only [Function.update_self] at hξ ⊢
    rcases hcase n ξ hξ with rfl | ⟨hn, h, hlt⟩
    · rw [Function.update_self]
      exact ⟨fun h => ⟨h, hle n η h⟩, fun h => h.1⟩
    · rw [hG ξ hlt, (hF _ (haα _)).coherent n ξ h η, ht1 n hn, Finset.mem_insert]
      exact ⟨fun h => ⟨Or.inr h.1, h.2⟩,
        fun h => ⟨h.1.resolve_left (h.2.trans_lt hlt).ne, h.2⟩⟩
  · intro m
    simp only [Function.update_self]
    refine ⟨max (N m) (N 0), fun n hn => ?_⟩
    have hn0 : N 0 ≤ n := by omega
    have h1 := (hN _ n (hκ n hn0)).1
    have h2 : m ≤ κ n := hκle m n (by omega)
    have h3 : (t n).card ≤ (F (a (κ n)) n).card + 1 := by
      rw [ht1 n hn0]
      exact Finset.card_insert_le _ _
    exact (Nat.mul_le_mul (by omega) h3).trans h1

/-- There is a coherent system of small finite sets. -/
theorem exists_good : ∃ F : Ω₁ → ℕ → Finset Ω₁, ∀ α, Good F α :=
  exists_rec (fun α F => Good F α) (fun _ _ _ h hF => good_congr h hF) step

end TopologyByExample.OpenProblems.Resolved.CoherentFinite
