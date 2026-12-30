/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Extension
public import TopologyByExample.Theorems.NodecCompactSets

/-!
# Countable sums and permutations of discrete subsets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

namespace Patches

variable {X : Type*} [TopologicalSpace X] [T1Space X] [ZeroDimensionalSpace X]
  [HomogeneousSpace X] [Countable X] [Nonempty X]

/-- Each nonempty open subset is homeomorphic to the original space. -/
theorem open_copy (hc : ¬ HasIsolatedPoint X) {U : Set X} (ho : IsOpen U)
    (hn : U.Nonempty) : Nonempty (U ≃ₜ X) := by
  obtain ⟨e⟩ := open_homeomorphic hc ho hn (to_countable U) isOpen_univ
    univ_nonempty countable_univ
  exact ⟨e.trans (Homeomorph.Set.univ X)⟩

/-- Every nonzero countable sum is another copy of the space. -/
theorem copies (hc : ¬ HasIsolatedPoint X) (I : Type*) [TopologicalSpace I]
    [DiscreteTopology I] [Countable I] [Nonempty I] : Nonempty (X ≃ₜ I × X) := by
  classical
  let g (i : I) (x : X) := (i, x)
  have cg (i : I) : Continuous (g i) := continuous_const.prodMk continuous_id
  have : HomogeneousSpace (I × X) := by
    constructor
    rintro ⟨i, x⟩ ⟨j, y⟩
    obtain ⟨e, he⟩ := HomogeneousSpace.out x y
    exact ⟨(Homeomorph.ofDiscrete (Equiv.swap i j)).prodCongr e, by
      change (Equiv.swap i j i, e x) = (j, y)
      rw [Equiv.swap_apply_left, he]⟩
  have : ZeroDimensionalSpace (I × X) := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
    rintro ⟨i, x⟩ U hx ho
    obtain ⟨C, hC, hm, hs⟩ := exists_isClopen_mem_of_isOpen
      (ho.preimage (cg i)) (show x ∈ g i ⁻¹' U from hx)
    have hi : IsClopen ({i} : Set I) := ⟨isClosed_singleton, isOpen_discrete _⟩
    refine ⟨_, hi.prod hC, ⟨rfl, hm⟩, ?_⟩
    rintro ⟨j, y⟩ ⟨hj, hy⟩
    obtain rfl : j = i := hj
    exact hs hy
  have hn : ¬ HasIsolatedPoint (I × X) := by
    rintro ⟨⟨i, x⟩, h⟩
    have he : g i ⁻¹' {(i, x)} = {x} := by ext; simp [g]
    exact hc ⟨x, he ▸ h.preimage (cg i)⟩
  let i := Classical.arbitrary I
  have hi : IsEmbedding (g i) :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_snd (cg i)
  have ho : IsOpen (range (g i)) := by
    rw [show range (g i) = Prod.fst ⁻¹' ({i} : Set I) from by
      ext ⟨j, y⟩
      simp [g, eq_comm]]
    exact (isOpen_discrete _).preimage continuous_fst
  obtain ⟨e⟩ := open_copy hn ho (range_nonempty _)
  exact ⟨hi.toHomeomorph.trans e⟩

/-- In the nodec case the discrete sets need not be assumed closed. -/
theorem extend_discrete (hc : ¬ HasIsolatedPoint X) (hn : NodecSpace X)
    {A B : Set X} (da : IsDiscrete A) (db : IsDiscrete B) (f : A ≃ B) :
    ∃ e : X ≃ₜ X, ∀ x : A, e x = (f x).val := by
  have : TDSpace X := ⟨fun _ ↦ isClosed_singleton.isLocallyClosed⟩
  exact extend_marked hc (hn.closed_of_discrete da fun x _ h ↦ hc ⟨x, h⟩) da
    (hn.closed_of_discrete db fun x _ h ↦ hc ⟨x, h⟩) db f

/-- Bijections between closed discrete sets extend, and in a nodec space so do those between
arbitrary discrete sets. -/
theorem extension (hc : ¬ HasIsolatedPoint X) {A B : Set X} (da : IsDiscrete A)
    (db : IsDiscrete B) (h : (IsClosed A ∧ IsClosed B) ∨ NodecSpace X) (f : A ≃ B) :
    ∃ e : X ≃ₜ X, ∀ x : A, e x = (f x).val :=
  h.elim (fun hs ↦ extend_marked hc hs.1 da hs.2 db f) fun hn ↦ extend_discrete hc hn da db f

end Patches

end TopologyByExample.ShiftOrbit
