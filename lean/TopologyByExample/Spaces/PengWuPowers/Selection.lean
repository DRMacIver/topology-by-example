/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Orbit

/-!
# Choosing row and column tuples with prescribed phases

A common bound on the return time supplies a finite oscillation chain long enough to hit
all row targets simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count weight_coherent traceBelowAxioms)

variable {n k l : ℕ}

theorem select {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : CofinalTuples A) (hb : CofinalTuples B) (hma : ∀ a ∈ A, StrictMono a)
    (O : Fin k → Set (Fin n → UnitAddCircle)) (ho : ∀ i, IsOpen (O i))
    (hn : ∀ i, (O i).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, reduce (startPhase n (a i) (b 0)) ∈ O i := by
  let U := ⋂ i, {x : Fin k × Fin n → UnitAddCircle | (fun r ↦ x (i, r)) ∈ O i}
  have hu : IsOpen U := isOpen_iInter_of_finite fun i ↦
    (ho i).preimage (continuous_pi fun r ↦ continuous_apply (i, r))
  choose t ht using hn
  have hu' : U.Nonempty := ⟨fun i ↦ t i.1 i.2, mem_iInter.mpr fun i ↦ ht i⟩
  obtain ⟨N, A', hA, ha', horbit⟩ := bounded_orbit ha hma hu hu'
  let C := (fun b : Fin (l + 1) → Ω ↦ b 0) '' B
  have hc : ∀ γ, ∃ c ∈ C, γ < c := by
    intro γ
    obtain ⟨b, h, h'⟩ := hb γ
    exact ⟨b 0, mem_image_of_mem _ h, h' 0⟩
  have hosc : OscHypothesis count := oscHypothesis_of _ _ weight_coherent traceBelowAxioms
  obtain ⟨a, ha₀, f, hf, hlt, he⟩ := hosc k A' C ha' hc N
  obtain ⟨m, hm, hphase⟩ := horbit a ha₀ fun i ↦
    count (a i.1) (f 0) • (freq n (a i.1) i.2 : UnitAddCircle)
  let j : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨b, hb₀, hb'⟩ := hf j
  change b 0 = f j at hb'
  refine ⟨a, hA ha₀, b, hb₀, fun i ↦ hb'.symm ▸ hlt i j, fun i ↦ ?_⟩
  have eq : reduce (startPhase n (a i) (b 0)) =
      fun r ↦ count (a i) (f 0) • (freq n (a i) r : UnitAddCircle) +
        m • (freq n (a i) r : UnitAddCircle) := by
    funext r
    rw [reduce, startPhase, hb', he, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, add_smul]
  rw [eq]
  exact mem_iInter.mp hphase i

end TopologyByExample.PengWuPowers
