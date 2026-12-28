/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Operations
import Mathlib.Basic.Denumerable
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Enumerating a series of polynomials

Adjoin a zero term to every block to obtain a countably infinite index set
even when many blocks are empty. Absolute convergence then permits arbitrary
enumeration without changing the sum at any integer.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {E : Set ℤ} {U : Set Circle} {f : E → ℂ}

theorem flatten (p : ℕ → Trig) (hp : ∀ k, (p k).Inside U)
    (hm : Summable (fun k ↦ (p k).mass))
    (he : ∀ n : E, HasSum (fun k ↦ (p k).eval n.val) (f n))
    {w : Circle} (hw : w ∈ U) :
    ∃ (c : ℕ → ℂ) (z : ℕ → Circle), (∀ i, z i ∈ U) ∧
      Summable (fun i ↦ ‖c i‖) ∧ ∀ n : E,
        HasSum (fun i ↦ c i * wave (z i) n.val) (f n) := by
  let q (k : ℕ) := ((Trig.atom w).scale 0).append (p k)
  have hq (k) : (q k).Inside U := ((Trig.inside_atom hw).scale _).append (hp k)
  have hqm : Summable (fun k ↦ (q k).mass) := by
    simpa only [q, Trig.mass_append, Trig.mass_scale, norm_zero, zero_mul, zero_add] using hm
  have hqe (n : E) : HasSum (fun k ↦ (q k).eval n.val) (f n) := by
    simpa only [q, Trig.eval_append, Trig.eval_scale, zero_mul, zero_add] using he n
  let I := Σ k : ℕ, (q k).ι
  have : Infinite I := Infinite.of_injective
    (fun k : ℕ ↦ (⟨k, Sum.inl ()⟩ : I)) (fun _ _ h ↦ congrArg Sigma.fst h)
  obtain ⟨e⟩ : Nonempty (ℕ ≃ I) := nonempty_equiv_of_countable
  let c (i : I) := (q i.1).c i.2
  let z (i : I) := (q i.1).z i.2
  have hmass : Summable (fun i ↦ ‖c i‖) := by
    apply (summable_sigma_of_nonneg (fun _ ↦ norm_nonneg _)).mpr
    refine ⟨fun k ↦ (hasSum_fintype _).summable, ?_⟩
    simpa only [c, tsum_fintype, Trig.mass] using hqm
  refine ⟨c ∘ e, z ∘ e, fun i ↦ hq (e i).1 (e i).2, e.summable_iff.mpr hmass, fun n ↦ ?_⟩
  let a (i : I) := c i * wave (z i) n.val
  have hsn : Summable (fun i ↦ ‖a i‖) := by
    simpa only [a, norm_mul, norm_wave, mul_one] using hmass
  apply (e.hasSum_iff (f := a)).mpr
  exact (hqe n).sigma_of_hasSum (fun k ↦ hasSum_fintype _) hsn.of_norm

end
end TopologyByExample.OpenI0
