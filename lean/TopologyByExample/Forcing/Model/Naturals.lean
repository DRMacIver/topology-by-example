/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Model.Ordinals

/-!
# The finite ordinals

The von Neumann numeral `zfNat n` is the ordinal `n`. Membership and inclusion of numerals are the
order of the natural numbers, and `ω` is a limit ordinal. A finite set of members of a limit ordinal
is bounded in it.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
The facts about the binary alphabet were collected by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- `(Order.succ a).toZFSet = insert a.toZFSet a.toZFSet`. -/
theorem toZFSet_succ (a : Ordinal.{u}) :
    (Order.succ a).toZFSet = insert a.toZFSet a.toZFSet := by
  ext z
  rw [ZFSet.mem_insert_iff, Ordinal.mem_toZFSet_iff, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (Order.lt_succ_iff.mp hc).eq_or_lt with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr ⟨c, hlt, rfl⟩
  · rintro (rfl | ⟨c, hlt, rfl⟩)
    · exact ⟨a, Order.lt_succ a, rfl⟩
    · exact ⟨c, Order.lt_succ_iff.mpr (le_of_lt hlt), rfl⟩

theorem zfNat_eq_toZFSet (n : ℕ) : zfNat.{u} n = (n : Ordinal.{u}).toZFSet := by
  induction n with
  | zero =>
    simp [zfNat]
  | succ n ih =>
    rw [zfNat, ih, Nat.cast_succ, ← Order.succ_eq_add_one, toZFSet_succ]

theorem rank_zfNat (n : ℕ) : (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
  rw [zfNat_eq_toZFSet, Ordinal.rank_toZFSet]

theorem zfNat_mem_omega (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega :=
  mem_omega_iff.mpr ⟨n, rfl⟩

/-- The natural numbers belong to every transitive model. -/
theorem TransitiveModel.zfNat_mem {M : Set ZFSet.{u}} [TransitiveModel M] (n : ℕ) :
    zfNat.{u} n ∈ M :=
  trans omega_mem (zfNat_mem_omega n)

theorem zfNat_mem_iff {m n : ℕ} : zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

theorem zfNat_subset_iff {m n : ℕ} : zfNat.{u} m ⊆ zfNat.{u} n ↔ m ≤ n := by
  constructor
  · intro hsub
    by_contra h
    have hlt : n < m := by omega
    exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr hlt))
  · intro hle z hz
    rw [zfNat_eq_toZFSet, Ordinal.mem_toZFSet_iff] at hz ⊢
    obtain ⟨c, hc, rfl⟩ := hz
    exact ⟨c, lt_of_lt_of_le hc (Nat.cast_le.mpr hle), rfl⟩

theorem zfNat_injective : Function.Injective (zfNat.{u}) := by
  intro m n h
  have := congrArg ZFSet.rank h
  rw [rank_zfNat, rank_zfNat] at this
  exact Nat.cast_injective this

/-- The map `x ↦ x ∪ {x}` is injective. -/
theorem insert_self_inj {x y : ZFSet.{u}} (h : insert x x = insert y y) : x = y :=
  (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert x x)).elim id fun h1 ↦
    (ZFSet.mem_insert_iff.mp (h.symm ▸ ZFSet.mem_insert y y)).elim Eq.symm fun h2 ↦
      (ZFSet.mem_asymm h1 h2).elim

/-- A natural number has finitely many members. -/
theorem finite_zfNat (n : ℕ) : {x | x ∈ zfNat.{u} n}.Finite := by
  induction n with
  | zero => simp [zfNat]
  | succ n ih =>
    exact (ih.insert (zfNat n)).subset fun x hx ↦ ZFSet.mem_insert_iff.mp hx

/-- `ZFSet.omega` is a limit ordinal. -/
theorem isLimitOrdinal_omega : IsLimitOrdinal ZFSet.omega.{u} :=
  ⟨isOrdinal_omega, fun h => ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero),
    fun _ h => ZFSet.omega_succ h⟩

/-- The von Neumann ordinal of `ω` is the set `ω`. -/
theorem omega0_toZFSet_eq_omega : (Ordinal.omega0.{u}).toZFSet = ZFSet.omega.{u} := by
  ext x
  simp only [Ordinal.mem_toZFSet_iff, Ordinal.lt_omega0, mem_omega_iff, zfNat_eq_toZFSet]
  exact ⟨fun ⟨_, ⟨n, h⟩, hx⟩ => ⟨n, h ▸ hx.symm⟩, fun ⟨n, hx⟩ => ⟨_, ⟨n, rfl⟩, hx.symm⟩⟩

/-- A quantifier over the elements of `ω` is a quantifier over the natural numbers. -/
theorem forall_mem_omega {P : ZFSet.{u} → Prop} :
    (∀ x ∈ ZFSet.omega, P x) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact h n⟩

theorem exists_mem_omega {P : ZFSet.{u} → Prop} :
    (∃ x ∈ ZFSet.omega, P x) ↔ ∃ n : ℕ, P (zfNat n) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, h⟩, fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

/-- Finite subsets of a limit ordinal are bounded. -/
theorem exists_bound_finite {δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h0 : ∅ ∈ δ)
    (hl : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) {T : Set ZFSet.{u}} (hT : T.Finite) (hTδ : ∀ y ∈ T, y ∈ δ) :
    ∃ ξ ∈ δ, ∀ y ∈ T, y ∈ ξ := by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact ⟨∅, h0, by simp⟩
  | @insert y T _ _ ih =>
    obtain ⟨ξ, hξ, h⟩ := ih fun y hy ↦ hTδ y (.inr hy)
    obtain ⟨β, hβ, hyβ⟩ := hl y (hTδ y (.inl rfl))
    rcases (hδ.mem hξ).mem_trichotomous (hδ.mem hβ) with h' | h' | h'
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦
        (hδ.mem hβ).isTransitive.mem_trans (h z hz) h'⟩
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦ h' ▸ h z hz⟩
    · exact ⟨ξ, hξ, fun z hz ↦ hz.elim (fun h ↦ h ▸
        (hδ.mem hξ).isTransitive.mem_trans hyβ h') (h z)⟩

/-- A finite set of natural numbers is bounded. -/
theorem exists_omega_bound_finite {T : Set ZFSet.{u}} (hT : T.Finite)
    (h : ∀ x ∈ T, x ∈ ZFSet.omega) : ∃ m ∈ ZFSet.omega, ∀ x ∈ T, x ∈ m :=
  exists_bound_finite isOrdinal_omega ZFSet.omega_zero
    (fun _ hγ ↦ ⟨_, ZFSet.omega_succ hγ, ZFSet.mem_insert _ _⟩) hT h

/-- Every element of `zfNat 2` is either `∅` or `zfNat 1`. -/
theorem mem_zfNat_two_iff {b : ZFSet.{u}} : b ∈ zfNat.{u} 2 ↔ b = ∅ ∨ b = zfNat.{u} 1 := by
  change b ∈ insert (zfNat.{u} 1) (insert (∅ : ZFSet.{u}) ∅) ↔ _
  simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]
  exact or_comm

/-- The two elements of the binary alphabet. -/
theorem zero_mem_two : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
  mem_zfNat_two_iff.mpr (.inl rfl)

theorem zfNat_one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 :=
  mem_zfNat_two_iff.mpr (.inr rfl)

theorem zfNat_two_mem {M : Set ZFSet.{u}} [TransitiveModel M] : zfNat.{u} 2 ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)

end TopologyByExample.Forcing
