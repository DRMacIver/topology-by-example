/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Iterating a definable partial transition on pairs

The pairing argument adapts the proof of `exists_sequence_with_state`
by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x y : ZFSet.{u}}

/-- Iterate a relation on pairs, following the relation whenever
a possible next pair exists. Keep the full sequence in the model. -/
theorem partial_sequence (hA : A ∈ V) (hB : B ∈ V) (hx : x ∈ A) (hy : y ∈ B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega (ZFSet.prod A B) f ∧
      ∃ a b : ℕ → ZFSet.{u}, a 0 = x ∧ b 0 = y ∧
        (∀ i, apply f (zfNat i) = ZFSet.pair (a i) (b i)) ∧
        ∀ i, (∃ c ∈ A, ∃ d ∈ B, R (zfNat i) (a i) (b i) c d) →
          R (zfNat i) (a i) (b i) (a (i+1)) (b (i+1)) := by
  let X := ZFSet.prod A B
  have hX : X ∈ V := TransitiveModel.prod_mem hA hB
  have ht := TransitiveModel.trans (M := V)
  have hn := TransitiveModel.nonempty (M := V)
  let T (n z z') := ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b ∧
    ∃ c ∈ A, ∃ d ∈ B, z' = ZFSet.pair c d ∧ R n a b c d
  have hT : Definable3 V T := DefinablePred.bex_const ht hA (DefinablePred.bex_const ht hB
    ((Delta0Pred.isPair ht hn 1 0 3).toDefinable.and
      (DefinablePred.bex_const ht hA (DefinablePred.bex_const ht hB
        ((Delta0Pred.isPair ht hn 1 0 6).toDefinable.and
          (hR.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))
  let L (n z z') := (∃ w ∈ X, T n z w) → T n z z'
  have hL : Definable3 V L := (DefinablePred.bex_const ht hX
    (hT.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).imp hT
  obtain ⟨f, hf, hF, h0, hstep⟩ := exists_sequence_of_definable hX
    (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩) hL fun n _ z hz ↦ by
      by_cases h : ∃ w ∈ X, T n z w
      · obtain ⟨w, hw, h⟩ := h
        exact ⟨w, hw, fun _ ↦ h⟩
      exact ⟨z, hz, fun h' ↦ (h h').elim⟩
  have hpair (i : ℕ) : ∃ a b, a ∈ A ∧ b ∈ B ∧ apply f (zfNat i) = ZFSet.pair a b := by
    obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hF (zfNat_mem_omega i))
    exact ⟨a, b, ha, hb, he⟩
  choose a b hab using hpair
  have he (i) := (hab i).2.2
  have hinit := ZFSet.pair_inj.mp ((he 0).symm.trans h0)
  refine ⟨f, hf, hF, a, b, hinit.1, hinit.2, he, ?_⟩
  rintro i ⟨c, hc, d, hd, hr⟩
  obtain ⟨a', _, b', _, h₁, c', _, d', _, h₂, h⟩ := hstep _ (zfNat_mem_omega i)
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, a i, (hab i).1, b i, (hab i).2.1, he i,
      c, hc, d, hd, rfl, hr⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he i).symm.trans h₁)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he (i+1)).symm.trans h₂)
  exact h

end TopologyByExample.Forcing.PPointLimit
