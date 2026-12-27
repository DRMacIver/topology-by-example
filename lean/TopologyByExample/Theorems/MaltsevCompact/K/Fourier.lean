/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Eigenprojectors
public import TopologyByExample.Theorems.MaltsevCompact.K.Bott
import Mathlib.Algebra.Ring.GeomSum

/-!
# Recovering restriction by a sum over twists

For a cyclic central action trivial on the base, sum the invariant parts
of twists by all powers of a faithful character. The resulting sum
recovers the original class with this cyclic action forgotten.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

variable {D H : Type} [Group D] [Group H] [Fintype D]

namespace FibreAction

variable {u : D →* G} {s : H →* G} (A : FibreAction X u s)
  {χ : G →* Circle} {m : ℕ}

/-- A character of a cyclic fibre factor that distinguishes all its weights. -/
structure Spectrum (u : D →* G) (s : H →* G) (χ : G →* Circle) (m : ℕ) : Prop where
  retained : ∀ g, χ (s g) = 1
  faithful : ∀ d, χ (u d) = 1 → d = 1
  period : ∀ d, χ (u d) ^ m = 1
  card : Fintype.card D = m
  separates : ∀ i < m, ∀ j < m, i ≠ j → ∃ d, χ (u d) ^ i ≠ χ (u d) ^ j

variable (T : Spectrum u s χ m)

theorem Spectrum.trivial (T : Spectrum u s χ m) (i : ℕ) (g : H) : (χ ^ i) (s g) = 1 := by
  rw [MonoidHom.pow_apply, T.retained, one_pow]

include T in
theorem sum_weights (d : D) (hd : d ≠ 1) :
    ∑ i ∈ Finset.range m, (χ (u d) : ℂ) ^ i = 0 := by
  have he : (χ (u d) : ℂ) ≠ 1 := fun e ↦ hd (T.faithful d (Subtype.ext e))
  apply (mul_eq_zero.mp (show _ * ((χ (u d) : ℂ) - 1) = 0 from ?_)).resolve_right
    (sub_ne_zero.mpr he)
  rw [geom_sum_mul, ← Circle.coe_pow, T.period, Circle.coe_one, sub_self]

theorem eigen_sum (E : Bundle X) (x : X) (v : E.V) :
    E.p x v = ∑ i ∈ Finset.range m, (A.eigen E (T.trivial i)).p x v := by
  classical
  have he (d : D) (hd : d ≠ 1) :
      ∑ i ∈ Finset.range m, (χ (u d) : ℂ) ^ i • E.V.act (u d) (E.p x v) = 0 := by
    rw [← Finset.sum_smul, sum_weights T d hd, zero_smul]
  refine Eq.trans ?_ (Finset.sum_congr (s₁ := Finset.range m) rfl
    (fun i _ ↦ (A.eigen_apply E (T.trivial i) x v).symm))
  simp only [MonoidHom.pow_apply, Circle.coe_pow]
  rw [← Finset.smul_sum, Finset.sum_comm, Fintype.sum_eq_single 1 (fun d hd ↦ he d hd)]
  simp only [map_one, Circle.coe_one, one_pow, one_smul, E.V.unit, Finset.sum_const,
    Finset.card_range, ← T.card, ← Nat.cast_smul_eq_nsmul ℂ]
  exact (inv_smul_smul₀ (by exact_mod_cast Fintype.card_ne_zero) _).symm

include T in
theorem restriction_k (E : Bundle X) :
    change s (k E) = ∑ i ∈ Finset.range m, A.invariant (twist (χ ^ i) (k E)) := by
  let P := fun i : ℕ ↦ A.eigen E (T.trivial i)
  have h (i) (hi : i ∈ Finset.range m) (j) (hj : j ∈ Finset.range m) (hne : i ≠ j) :
      (P i).Apart (P j) := by
    obtain ⟨d,hd⟩ := T.separates i (Finset.mem_range.mp hi) j (Finset.mem_range.mp hj) hne
    exact A.eigen_apart E _ _ d (by simpa only [MonoidHom.pow_apply] using hd)
  rw [change_k]
  exact ((Projector.ofBundle (E.change s)).k_eq_sum P _ h (A.eigen_sum T E)).trans
    (Finset.sum_congr rfl fun i _ ↦ A.eigen_k E (T.trivial i))

include T in
theorem restriction (a : K₀ X) :
    change s a = A.invariant ((∑ i ∈ Finset.range m, twistEnd χ X ^ i) a) := by
  have h (E : Bundle X) :
      change s (k E) = A.invariant ((∑ i ∈ Finset.range m, twistEnd χ X ^ i) (k E)) := by
    let ev : AddMonoid.End (K₀ X) →+ K₀ X := ⟨⟨fun f ↦ f (k E), rfl⟩, fun _ _ ↦ rfl⟩
    change change s (k E) = A.invariant (ev _)
    rw [A.restriction_k T, map_sum, map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ by rw [twist_pow]; rfl
  obtain ⟨E,F,rfl⟩ := represent a
  rw [map_sub, h, h, map_sub, map_sub]

end FibreAction

end TopologyByExample.MaltsevCompact.K
