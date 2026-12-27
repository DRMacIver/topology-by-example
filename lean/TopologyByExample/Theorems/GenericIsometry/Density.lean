/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Bounds
import TopologyByExample.Theorems.UrysohnSphere.Ramsey.Concentration

/-!
# Density of the finite colouring tests

A word of phases prescribes an exponent by the Chinese remainder theorem. Adding one to
each letter makes the exponent advance one step in every row. Hamming concentration
finds a monochromatic pair of words close after this one-step translation. The length
bound is independent of the alphabet, which is chosen only after fixing the number of
rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

namespace Model

/-- Every pointwise neighbourhood contains a generator passing the prescribed test. -/
theorem dense_good (P : Model U G) (F : Finset U) (δ : ℝ) (hδ : 0 < δ) (r : ℕ) :
    Dense {g | P.Good g F δ r} := by
  classical
  intro g
  refine mem_closure_iff_nhds.mpr fun S hS ↦ ?_
  obtain ⟨E, η, hη, hE⟩ := P.radius hS
  let B := E ∪ E.image (P.act g) ∪ F
  obtain ⟨b, hb⟩ := (Set.finite_range fun p : B × B ↦ dist p.1.val p.2.val).bddAbove
  let D := max 1 b
  have hD : 0 < D := lt_of_lt_of_le one_pos (le_max_left _ _)
  have hB (x y : B) : dist x.val y.val ≤ D :=
    (hb (show dist x.val y.val ∈ Set.range (fun p : B × B ↦ dist p.1.val p.2.val)
      from ⟨(x, y), rfl⟩)).trans (le_max_right _ _)
  obtain ⟨n, hn, hconc⟩ := Urysohn.exists_uniform_hamming_length.{0, 0} (Fin r) (div_pos hδ hD)
  obtain ⟨m, hne, hm, hcrt⟩ := exists_lengths n D hη
  obtain ⟨h, hh⟩ := P.exists_cycle g B hD hB hn m
  refine ⟨h, hE _ fun x hx ↦ ?_, ?_⟩
  · have h1 : x ∈ B := Finset.mem_union_left _ (Finset.mem_union_left _ hx)
    have h2 : P.act g x ∈ B := Finset.mem_union_left _
      (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hx))
    exact hh.approx hn hD hm ⟨x, h1⟩ h2
  let W := ∀ i, ZMod (m i)
  choose k hk using fun v : Fin n → W ↦ hcrt (fun i ↦ v i i)
  let σ := Equiv.addRight (1 : Fin n → W)
  refine ⟨Fin n → W, inferInstance, k, fun c ↦ ?_⟩
  obtain ⟨v, hv⟩ := hconc W (fun _ ↦ σ) (fun i ↦ {v | c v = i})
  obtain ⟨w, hw, hd⟩ := hv (c v) rfl
  refine ⟨v, w, Eq.symm hw, fun x hx ↦ ?_⟩
  have hv' (i : Fin n) : ((k v + 1 : ℕ) : ZMod (m i)) = σ v i i := by
    rw [Nat.cast_add_one]
    exact congrArg (· + 1) (congrFun (hk v) i)
  have hw' (i : Fin n) : (k w : ZMod (m i)) = w i i := congrFun (hk w) i
  refine (hh.dist_le_hamming hD (σ v) w hv' hw' ⟨x, Finset.mem_union_right _ hx⟩).trans_lt ?_
  rw [mul_div_right_comm]
  exact (lt_div_iff₀ hD).mp ((div_lt_iff₀ (Nat.cast_pos.mpr hn)).mpr hd)

end Model

end TopologyByExample.GenericIsometry
