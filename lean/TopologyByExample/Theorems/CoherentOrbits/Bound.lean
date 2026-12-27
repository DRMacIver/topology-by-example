/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentOrbits.Successors
public import TopologyByExample.Cardinals.Basic

/-!
# A cardinal bound for coherent semiregular Alexandrov spaces

Assume that only finitely many homeomorphism orbits occur and that the
homeomorphism group is torsion. If the density is at most the continuum
then so is the cardinality. The same proof works at any infinite cardinal
closed under countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CoherentOrbits

open Set Cardinal Function
open scoped Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X]
attribute [local instance] specializationOrder

private theorem maximal_mem {x : X} {D : Set X} (hD : Dense D)
    (hm : ¬∃ z, x < z) : x ∈ D := by
  obtain ⟨y, hy, hd⟩ := hD.inter_open_nonempty _ (open_up x) ⟨x, self_mem_Ici⟩
  rwa [(mem_Ici.mp hy).eq_or_lt.resolve_right fun h ↦ hm ⟨_, h⟩]

private def layer (X : Type u) [TopologicalSpace X] [T0Space X] (n : ℕ) : Set X :=
  {x | rank x ≤ n}

private def names (D : Set X) (n : ℕ) (x : X) : D ⊕ (ℕ → layer X n) → Prop
  | Sum.inl d => x = d.val
  | Sum.inr f => (∀ i, x ≤ (f i).val) ∧ ∀ y, (∀ i, y ≤ (f i).val) → y ≤ x

omit [AlexandrovDiscrete X] in
private theorem names_unique {D : Set X} {n : ℕ} {x y : X}
    {a : D ⊕ (ℕ → layer X n)} (hx : names D n x a) (hy : names D n y a) : x = y := by
  cases a with
  | inl d => exact Eq.trans hx (Eq.symm hy)
  | inr f => exact le_antisymm (hy.2 x hx.1) (hx.2 y hy.1)

variable [SemiregularSpace X] [CoherentSpace X] [TorsionHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

private theorem has_name {D : Set X} (hd : Dense D) (n : ℕ) (x : layer X (n + 1)) :
    ∃ a, names D n x.val a := by
  by_cases h : ∃ z, x.val < z
  · obtain ⟨z, hz⟩ := h
    obtain ⟨B, hb, hc, hx, hm⟩ := countable_glb hz
    obtain ⟨f, hf⟩ := hc.exists_surjective hb
    have low (i : ℕ) : (f i).val ∈ layer X n :=
      Nat.le_of_lt_succ (lt_of_lt_of_le (rank_strict (hx _ (f i).property)) x.property)
    refine ⟨.inr (fun i ↦ ⟨_, low i⟩), fun i ↦ (hx _ (f i).property).le,
      fun y hy ↦ hm y fun b hB ↦ ?_⟩
    obtain ⟨i, hi⟩ := hf ⟨b, hB⟩
    exact le_trans (hy i) (le_of_eq (congrArg Subtype.val hi))
  exact ⟨.inl ⟨_, maximal_mem hd h⟩, rfl⟩

private theorem layer_bound {D : Set X} (hd : Dense D) {κ : Cardinal.{u}}
    (hω : ℵ₀ ≤ κ) (hk : κ ^ ℵ₀ = κ) (hdκ : #D ≤ κ) (n : ℕ) : #(layer X n) ≤ κ := by
  induction n with
  | zero =>
    refine le_trans (mk_le_mk_of_subset ?_) hdκ
    intro x hx
    exact maximal_mem hd fun ⟨z, hz⟩ ↦ Nat.not_lt_zero _ (lt_of_lt_of_le (rank_strict hz) hx)
  | succ n ih =>
    choose c h using has_name hd n
    have hi : Injective c := fun x y he ↦ Subtype.ext (names_unique (h x) (he.symm ▸ h y))
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_sum, mk_arrow, mk_nat, lift_aleph0, lift_id, lift_id, lift_id'.{0, u}]
    exact (add_le_add hdκ ((power_le_power_right ih).trans_eq hk)).trans_eq (add_eq_self hω)

/-- An infinite upper bound on density closed under countable powers also bounds size. -/
theorem cardinal_bound {κ : Cardinal.{u}} (hω : ℵ₀ ≤ κ) (hk : κ ^ ℵ₀ = κ)
    (hd : Cardinals.density X ≤ κ) : #X ≤ κ := by
  obtain ⟨D, hD, h⟩ := (Cardinals.density_le_iff hω).mp hd
  have e : layer X (Nat.card (Quotient (homeoOrbitSetoid X))) = Set.univ :=
    eq_univ_of_forall fun x ↦ rank_le x
  simpa only [e, mk_univ] using layer_bound hD hω hk h
    (Nat.card (Quotient (homeoOrbitSetoid X)))

/-- In particular the two-to-the-continuum size is impossible at small density. -/
theorem at_most_continuum (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  cardinal_bound aleph0_le_continuum continuum_power_aleph0 hd

end TopologyByExample.CoherentOrbits
