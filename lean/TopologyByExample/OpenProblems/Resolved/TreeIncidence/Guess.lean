/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Marks

/-!
# Guessing initial segments on the second uncountable ordinal

The first part of Shelah's argument in *Diamonds* (2010). A single countable
collection of candidates per limit suffices to guess cofinally many initial
segments of each ω₁-indexed array on a stationary set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

/-- Every proper initial segment of ω₂ injects into ω₁. -/
theorem small_initial (a : J) : #(Iio a) ≤ #I := by
  have h := RudinDowker.cardinal_initial_lt a
  rw [← succ_aleph, lt_succ_iff] at h
  rw [RudinDowker.cardinal_index 0]
  simpa using h

/-- Cuts with a countable cofinal sequence. -/
@[expose] def CountableCut (a : J) : Prop :=
  ∃ u : ℕ → Iio a, ∀ b < a, ∃ n, b < (u n).val

variable {L : Type} [Countable L] [Inhabited L]

private theorem enumerate (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2) :
    ∃ X : J → I → I → J → L, ∀ Z : I → I → J → L, ∀ a : J, ∃ b : J,
      ∀ i j, ∀ x < a, X b i j x = Z i j x := by
  classical
  have hi : #I = ℵ₁ := by rw [RudinDowker.cardinal_index 0]; simp
  have hj : #J = ℵ_ 2 := by rw [RudinDowker.cardinal_index 1]; simp [one_add_one_eq_two]
  have hm : #J ^ #I = #J := by
    rw [hi, hj, ← h, ← power_mul, mul_eq_self (aleph0_le_aleph _)]
  have hle {A : Type} (ha : #A ≤ #J) : #(I → A) ≤ #J := by
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right ha).trans_eq hm
  have hj' : ℵ₀ ≤ #J := hj.symm ▸ aleph0_le_aleph _
  have he : #(J × (I → I → I → L)) ≤ #J := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl (hle (hle (hle (mk_le_aleph0.trans hj'))))).trans_eq
      (mul_eq_self hj')
  obtain ⟨e⟩ := (le_def _ _).mp he
  let f (a : J) := Classical.choice ((le_def _ _).mp (small_initial a))
  let read (p : J × (I → I → I → L)) (i j : I) (x : J) :=
    if hx : x < p.1 then p.2 i j (f p.1 ⟨x, hx⟩) else default
  refine ⟨fun b ↦ read (Function.invFun e b), fun Z a ↦ ?_⟩
  let g (i j : I) := Function.extend (f a) (fun x ↦ Z i j x.val) (fun _ ↦ default)
  refine ⟨e (a, g), fun i j x hx ↦ ?_⟩
  dsimp only
  rw [Function.leftInverse_invFun e.injective]
  simp [read, hx, g, (f a).injective.extend_apply]

private theorem lists :
    ∃ D : J → I → Set J, (∀ a i, (D a i).Countable) ∧
      ∀ a (u : ℕ → Iio a) (v : ℕ → Iio a), ∃ i, ∀ n,
        (u n).val ∈ D a i ∧ (v n).val ∈ D a i := by
  let f (a : J) := Classical.choice ((le_def _ _).mp (small_initial a))
  refine ⟨fun a i ↦ Subtype.val '' ((f a) ⁻¹' Iio i),
    fun a i ↦ ((to_countable _).preimage (f a).injective).image _, fun a u v ↦ ?_⟩
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable
    ((countable_range (f a ∘ u)).union (countable_range (f a ∘ v)))
  exact ⟨i, fun n ↦ ⟨⟨u n, hi (.inl ⟨n, rfl⟩), rfl⟩, v n, hi (.inr ⟨n, rfl⟩), rfl⟩⟩

/-- For each array, stationarily many cuts have cofinally many correct
initial segments among the countably many candidates at the cut. -/
theorem guess_segments (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2)
    {T : Set J} (ht : IsStationary T) (hc : ∀ a ∈ T, CountableCut a) :
    ∃ D : J → Set (J × J), (∀ a, (D a).Countable) ∧
      ∃ W : J → I → J → L, ∀ Z : I → J → L, IsStationary
        {a | a ∈ T ∧ ∀ x < a, ∃ p ∈ D a, x < p.1 ∧
          ∀ j, ∀ y < p.1, W p.2 j y = Z j y} := by
  classical
  obtain ⟨X, hx⟩ := enumerate (L := L) h
  obtain ⟨D, hd, hd'⟩ := lists
  by_contra hn
  have bad (i : I) : ∃ Z : I → J → L, ∃ C, IsClub C ∧
      Disjoint {a | a ∈ T ∧ ∀ x < a, ∃ p ∈ D a i ×ˢ D a i, x < p.1 ∧
        ∀ j, ∀ y < p.1, X p.2 i j y = Z j y} C := by
    by_contra! he
    refine hn ⟨_, fun a ↦ (hd a i).prod (hd a i), fun b ↦ X b i, fun Z ↦ ?_⟩
    by_contra h'
    obtain ⟨C, hC, hdis⟩ := not_isStationary_iff.mp h'
    exact he Z C hC hdis
  choose Z C hC hdis using bad
  choose f hf using hx Z
  have hh := IsClub.diag large_cof_ne (fun a ↦ isClub_Ioi (f a))
  obtain ⟨a, ha, h₁, h₂⟩ := ht (hh.inter large_cof_ne
    (IsClub.iInter large_cof_ne (by simpa only [lift_id] using large_cof) hC))
  obtain ⟨u, hu⟩ := hc a ha
  let v (n : ℕ) : Iio a := ⟨f (u n), h₁ _ (u n).property⟩
  obtain ⟨i, hi⟩ := hd' a u v
  refine disjoint_left.mp (hdis i) ⟨ha, fun x hxa ↦ ?_⟩ (mem_iInter.mp h₂ i)
  obtain ⟨n, hn⟩ := hu x hxa
  exact ⟨((u n).val, (v n).val), hi n, hn, hf (u n) i⟩

end TopologyByExample.CompactHausdorff
