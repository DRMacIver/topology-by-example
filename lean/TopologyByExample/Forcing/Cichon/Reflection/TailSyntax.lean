/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.GraphSyntax
public import TopologyByExample.Forcing.Cichon.Reflection.Tests

/-!
# Relations defined by tail conditions

A formula for each coordinate test, uniform in the coordinate, gives
a formula for eventual truth. In particular, equality, eventual domination
and eventual difference are expressed without any code chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

namespace Reifies

variable {A : ZFSet.{u} → Prop} {r s : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem of_iff (h : Reifies r A) (he : ∀ N x y, r N x y ↔ s N x y) :
    Reifies s A := by
  obtain ⟨R, hp, hr⟩ := h
  exact ⟨R, hp, fun N _ c hc ha f hf g hg x y hx hy =>
    (hr N c hc ha f hf g hg x y hx hy).trans (he N x y)⟩

/-- An eventually true test on natural numbers, coded by one and the same
formula for all coordinates and all pairs of graphs. -/
theorem tail (q : ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hp : ∀ w c f g n : ℕ, PureFormula (fun N ρ => R N (ρ w) (ρ c) (ρ f) (ρ g) (ρ n)))
    (hr : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ∀ c ∈ N, A c →
      ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, ∀ x y,
        ReadsReal f x → ReadsReal g y → ∀ n, R N omega c f g (zfNat n) ↔ q n x y) :
    Reifies (fun _ x y => ∃ m, ∀ n ≥ m, q n x y) A := by
  refine ⟨fun N c f g => ∃ w ∈ N, w = omega ∧
    ∃ m ∈ w, ∀ n ∈ w, m ⊆ n → R N w c f g n, ?_, ?_⟩
  · exact fun c f g => Expresses.of_pure (((PureDelta0.isOmega 0).toPureFormula.and
      (PureFormula.bex 0 (PureFormula.ball 1 ((PureDelta0.subset 1 0).toPureFormula.imp
        (hp 2 (c + 3) (f + 3) (g + 3) 0))))).ex)
  intro N _ c hc ha f hf g hg x y hx hy
  have he := hr N c hc ha f hf g hg x y hx hy
  constructor
  · rintro ⟨_, _, rfl, m, hm, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨m, fun n hn => (he n).mp (h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn))⟩
  · rintro ⟨m, h⟩
    refine ⟨_, TransitiveModel.omega_mem, rfl, _, zfNat_mem_omega m, ?_⟩
    intro n hn hmn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (he n).mpr (h n (zfNat_subset_iff.mp hmn))

/-- Coordinatewise tests need only a formula on two finite ordinals. -/
theorem coordinate (p : ℕ → ℕ → Prop) (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (hp : ∀ i j : ℕ, PureDelta0 (fun ρ => P (ρ i) (ρ j)))
    (he : ∀ n k, P (zfNat n) (zfNat k) ↔ p n k) :
    Reifies.{u} (fun _ x y => ∃ m, ∀ n ≥ m, p (x n) (y n)) := by
  refine tail (fun n x y => p (x n) (y n))
    (fun _ w _ f g n => ∃ a ∈ w, ∃ b ∈ w, pair n a ∈ f ∧ pair n b ∈ g ∧ P a b)
    ?_ ?_
  · exact fun w _ f g n => (PureDelta0.bex w (PureDelta0.bex (w + 1)
      ((PureDelta0.pair_mem (n + 2) 1 (f + 2)).and
        ((PureDelta0.pair_mem (n + 2) 0 (g + 2)).and (hp 1 0))))).toPureFormula
  intro N _ _ _ _ f _ g _ x y hx hy n
  constructor
  · rintro ⟨a, ha, b, hb, hf, hg, h⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    rw [(hx n a).mp hf, (hy n b).mp hg]
    exact (he a b).mp h
  · exact fun h => ⟨_, zfNat_mem_omega (x n), _, zfNat_mem_omega (y n),
      (hx n _).mpr rfl, (hy n _).mpr rfl, (he _ _).mpr h⟩

end Reifies

theorem reifies_eq : Reifies.{u} (fun _ => Eq) := by
  refine ⟨fun _ _ f g => f = g, fun _ i j => Expresses.of_delta (PureDelta0.eq i j),
    fun _ _ _ _ _ f hf g hg x y hx hy => ⟨?_, ?_⟩⟩
  · rintro rfl
    exact hx.unique hy
  · rintro rfl
    exact hx.eq hy (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2

theorem reifies_dom : Reifies.{u} (fun _ => relation 2) :=
  Reifies.coordinate.{u} (· ≤ ·) (· ⊆ ·) PureDelta0.subset fun _ _ => zfNat_subset_iff

theorem reifies_different : Reifies.{u} (fun _ => relation 3) := by
  refine (Reifies.coordinate.{u} (· ≠ ·) (· ≠ ·) (fun i j => (PureDelta0.eq i j).not)
    (fun _ _ => not_congr zfNat_injective.eq_iff)).of_iff ?_
  intro _ x y
  change (∃ m, ∀ n ≥ m, x n ≠ y n) ↔ ¬ ∀ m, ∃ n ≥ m, x n = y n
  simp only [not_forall, not_exists, not_and, ne_eq]

end TopologyByExample.Forcing.Reflection
