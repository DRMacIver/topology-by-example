/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Product
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030

/-!
# Passing to an abelian completion and embedding powers

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Topology Function OpenProblems.Solutions.TbeOp0898

variable {D K : Type} [CommGroup D] [TopologicalSpace D] [CommGroup K] [TopologicalSpace K]

theorem completion (D : Type) [CommGroup D] [TopologicalSpace D]
    [IsTopologicalGroup D] [T2Space D] [CountablyCompactSpace D] :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : D →* K), IsEmbedding f ∧ DenseRange f := by
  obtain ⟨K, kg, kt, hk, hc, ht, f, hf, hd⟩ := exists_compact_completion D
  have hcomm : ∀ x y : K, x * y = y * x := by
    apply hd.induction_on₂ (p := fun x y ↦ x * y = y * x)
    · exact isClosed_eq (continuous_fst.mul continuous_snd) (continuous_snd.mul continuous_fst)
    intro x y
    rw [← map_mul, ← map_mul, mul_comm]
  let kc : CommGroup K := { kg with mul_comm := hcomm }
  exact ⟨K, kc, kt, hk, hc, ht, f, hf, hd⟩

/-- The product of copies of the same homomorphism. -/
def liftPower (f : D →* K) (I : Type) : (I → D) →* (I → K) where
  toFun := Pi.map (fun _ ↦ f)
  map_one' := funext fun _ ↦ map_one f
  map_mul' := fun x y ↦ funext fun i ↦ map_mul f (x i) (y i)

theorem power_embedding {f : D →* K} (hf : IsEmbedding f) (I : Type) :
    IsEmbedding (liftPower f I) :=
  show IsEmbedding (Pi.map (fun _ : I ↦ ⇑f)) from IsEmbedding.piMap (fun _ ↦ hf)

omit [TopologicalSpace D] in
theorem power_dense {f : D →* K} (hf : DenseRange f) (I : Type) :
    DenseRange (liftPower f I) :=
  show DenseRange (Pi.map (fun _ : I ↦ ⇑f)) from DenseRange.piMap (fun _ ↦ hf)

omit [TopologicalSpace D] [TopologicalSpace K] in
theorem range_power (f : D →* K) (I : Type) :
    (liftPower f I).range = power f.range I := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ i
    exact ⟨y i, rfl⟩
  intro h
  choose y hy using fun i ↦ (show ∃ y, f y = x i from in_power.mp h i)
  exact ⟨y, funext hy⟩

end TopologyByExample.MinimalPowers
