/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Laws
public import Mathlib.Order.Filter.Curry

/-!
# Associativity of the limiting operation

A curried filter models an iterated limit. Combine the two moving
vectors first, or first let the last vector tend weakly to zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type*} {l : Filter ι}

private theorem iterated {f : ι → ι → ℝ} {g : ι → ℝ} {r : ℝ}
    (h : ∀ i, Tendsto (f i) l (𝓝 (g i))) (k : Tendsto g l (𝓝 r)) :
    Tendsto (fun p : ι × ι ↦ f p.1 p.2) (l.curry l) (𝓝 r) := by
  intro s hs
  obtain ⟨t, ht, ho, hr⟩ := mem_nhds_iff.mp hs
  rw [mem_map, mem_curry_iff]
  filter_upwards [k.eventually (ho.mem_nhds hr)] with i hi
  exact ((h i).eventually (ho.mem_nhds hi)).mono fun j hj ↦ ht hj

private theorem curry_neBot (l : Filter ι) [l.NeBot] : (l.curry l).NeBot := by
  constructor
  intro he
  have h : (∅ : Set (ι × ι)) ∈ l.curry l := by rw [he]; simp
  obtain ⟨i, hi⟩ := (mem_curry_iff.mp h).exists
  exact hi.exists.choose_spec

variable (G : Geometry E)

theorem assoc {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    G.combine (G.combine a b) c = G.combine a (G.combine b c) := by
  obtain ⟨u, hu, hw⟩ := G.net
  let I := Finset (StrongDual ℝ E)
  let l := (atTop : Filter I).curry (atTop : Filter I)
  have : l.NeBot := curry_neBot atTop
  let x := a • G.unit
  have hx : ‖x‖ = a := by rw [norm_smul, G.norm_unit, mul_one, Real.norm_of_nonneg ha]
  let v (p : I × I) := b • u p.1 + c • u p.2
  have h₁ : Tendsto (fun p : I × I ↦ ‖x + b • u p.1 + c • u p.2‖) l
      (𝓝 (G.combine (G.combine a b) c)) :=
    iterated (fun i ↦ G.limit_at (x + b • u i) c hu hw)
      (G.tendsto (G.limit a b hu hw) tendsto_const_nhds)
  have h₂ : Tendsto (fun p ↦ ‖v p‖) l (𝓝 (G.combine b c)) := by
    refine iterated (f := fun i j ↦ ‖b • u i + c • u j‖)
      (g := fun _ ↦ G.combine b c) ?_ tendsto_const_nhds
    intro i
    have ht := G.limit_at (b • u i) c hu hw
    rwa [norm_smul, Real.norm_of_nonneg hb, hu, mul_one] at ht
  have hw' : WeakTendsto v l 0 := by
    have hfst : Tendsto (@Prod.fst I I) l atTop := tendsto_fst.mono_left curry_le_prod
    have hsnd : Tendsto (@Prod.snd I I) l atTop := tendsto_snd.mono_left curry_le_prod
    have h := ((hw.comp hfst).smul (tendsto_const_nhds (x := b))).add
      ((hw.comp hsnd).smul (tendsto_const_nhds (x := c)))
    rwa [smul_zero, smul_zero, add_zero] at h
  have h₃ := G.limit_add x hw' h₂ (G.nonneg b c)
  rw [hx] at h₃
  exact tendsto_nhds_unique (h₁.congr fun p ↦ congrArg norm (add_assoc _ _ _)) h₃

end TopologyByExample.Banach.Rotation.Geometry
