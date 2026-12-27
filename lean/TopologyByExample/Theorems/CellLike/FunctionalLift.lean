/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FiniteLift
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Lifting a functional in all degrees

There are finitely many choices in each degree. Taking an
ultrafilter limit of longer and longer partial lifts therefore
gives a simultaneous lift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Filter

namespace Generators

variable {P Q R : Generators}

namespace Functional

theorem stabilize (L : Ultrafilter ℕ) (a : ℕ → R.Forms) :
    ∃ b : R.Forms, ∀ n, ∀ᶠ s in L, a s n = b n := by
  have e (n : ℕ) : ∃ c, ∀ᶠ s in L, a s n = c := by
    let _ : Finite (R.V n →ₗ[F] F) := Finite.of_injective (fun f ↦ fun x ↦ f x)
      (fun _ _ h ↦ LinearMap.ext (congrFun h))
    apply (Ultrafilter.eventually_exists_iff (f := L)
      (P := fun c s ↦ a s n = c)).mp
    exact Eventually.of_forall fun s ↦ ⟨a s n, rfl⟩
  choose b hb using e
  exact ⟨b, hb⟩

theorem simultaneous {f : Q.Functional} {v : Q.Map R}
    (h : ∀ k, ∃ a, Approximate f v k a) :
    ∃ g : R.Functional, ∀ p x, g.form p (v.atDegree p x) = f.form p x := by
  choose a ha using h
  let L := Ultrafilter.of (atTop : Filter ℕ)
  obtain ⟨b, hb⟩ := stabilize L a
  have he (p : ℕ) : ∀ᶠ n in L, p ≤ n :=
    (eventually_ge_atTop p).filter_mono (Ultrafilter.of_le _)
  refine ⟨⟨b, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := (hb 0).exists
    rw [← hn, (ha n).zero]
  · intro p j x
    obtain ⟨n, hn, hp, hj⟩ := ((he (p + j)).and ((hb p).and (hb (p + j)))).exists
    rw [← hp, ← hj, (ha n).compatible _ _ hn]
  · intro p x
    obtain ⟨n, hn, hp⟩ := ((he p).and (hb p)).exists
    change b p (v.atDegree p x) = _
    rw [← hp, (ha n).lift p hn]

theorem lift {f : Q.Functional} {u : P.Map Q} {v : Q.Map R}
    (he : Bounded u v) (hf : Kills f u) :
    ∃ g : R.Functional, ∀ p x, g.form p (v.atDegree p x) = f.form p x := by
  obtain ⟨m, hm⟩ := he
  apply simultaneous
  intro k
  have h := hm (2 ^ (m + k)) (by have := Nat.lt_two_pow_self (n := m + k); omega)
  obtain ⟨a, ha⟩ := approximate h hf
  exact ⟨a, ha.zero, fun p j hj ↦ ha.compatible p j (by omega),
    fun p hp ↦ ha.lift p (by omega)⟩

end Functional

end Generators

end TopologyByExample.CellLike
