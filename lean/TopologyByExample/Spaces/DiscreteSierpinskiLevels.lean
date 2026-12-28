/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Theorems.SigmaDiscreteBase
import all TopologyByExample.Spaces.BaseLevels

/-!
# A σ-discrete basis on the Sierpiński levels

Keep the pairs, the open singletons and the apex neighbourhood separate
at each level. The apex can avoid any one level altogether.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SierpinskiLevels

open Space

private theorem discrete_at (n : ℕ) (b : Bool) :
    IsDiscreteFamily (fun x ↦ basic n (some (x, b))) := by
  have hs (x : ℝ) : basic n (some (x, b)) ⊆ pair n x := by
    cases b
    · exact Subset.rfl
    exact singleton_subset_iff.mpr (Or.inr rfl)
  rintro (_ | ⟨m, z, a⟩)
  · refine ⟨tail (n + 1), tail_open _, trivial, ?_⟩
    rintro x y ⟨w, hw, hw'⟩ -
    rcases hs x hw' with rfl | rfl <;> simp [tail] at hw
  refine ⟨pair m z, pair_open _ _, by cases a <;> simp [pair], ?_⟩
  have eq (x : ℝ) (h : (pair m z ∩ basic n (some (x, b))).Nonempty) : x = z := by
    obtain ⟨w, hw, hw'⟩ := h
    rcases hs x hw' with rfl | rfl <;>
      exact (show n = m ∧ x = z by simpa [pair] using hw).2
  exact fun x y hx hy ↦ (eq x hx).trans (eq y hy).symm

private def layer : ℕ × Option Bool → Set (Set Space)
  | (n, none) => {tail n}
  | (n, some b) => range fun x ↦ basic n (some (x, b))

private theorem discrete_layer (i : ℕ × Option Bool) :
    IsDiscreteFamily (fun U : layer i ↦ U.val) := by
  rcases i with ⟨n, _ | b⟩
  · exact fun x ↦ ⟨univ, isOpen_univ, mem_univ _, fun U V _ _ ↦ Subtype.ext
      ((show U.val = tail n from U.property).trans (show V.val = tail n from V.property).symm)⟩
  exact (discrete_at n b).on_range

/-- The Sierpiński levels have a σ-discrete base despite failing para-Lindelöfness. -/
theorem sigmaDiscreteBase : SigmaDiscreteBase Space := by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Option Bool)
  refine ⟨⟨layer ∘ e, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun n ↦ discrete_layer _⟩⟩
  · intro U hu
    obtain ⟨k, hk⟩ := mem_iUnion.mp hu
    change U ∈ layer (e k) at hk
    rcases h : e k with ⟨n, _ | b⟩
    · rw [h] at hk
      rw [show U = tail n from hk]
      exact tail_open _
    rw [h] at hk
    obtain ⟨x, rfl⟩ := hk
    exact basic_open _ _
  have mem {i : ℕ × Option Bool} {V : Set Space} (hv : V ∈ layer i) :
      V ∈ ⋃ k, (layer ∘ e) k := by
    obtain ⟨k, rfl⟩ := he i
    exact mem_iUnion.mpr ⟨k, hv⟩
  rintro (_ | ⟨n, x, _ | _⟩) U hx ho
  · obtain ⟨k, hk⟩ := ho.2 hx
    refine ⟨tail k, mem (i := (k, none)) rfl, trivial, ?_⟩
    rintro (_ | ⟨m, x, b⟩) hz
    · exact hx
    rw [show b = true from hz.2]
    exact hk m hz.1 x
  · exact ⟨pair n x, mem (i := (n, some false)) ⟨x, rfl⟩, Or.inl rfl,
      insert_subset hx (singleton_subset_iff.mpr (ho.1 n x hx))⟩
  exact ⟨{point n x true}, mem (i := (n, some true)) ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩

end TopologyByExample.SierpinskiLevels
