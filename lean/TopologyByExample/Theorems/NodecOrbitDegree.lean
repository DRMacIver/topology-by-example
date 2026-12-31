/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbitNetwork

/-!
# The exact exceptional set bound in terms of Lindelöf degree

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open Cardinal hiding univ
open Cardinals

namespace Network

variable {X : Type*} [TopologicalSpace X]

/-- Countably many locally finite point sets have total size at
most the Lindelöf degree, without any separation hypothesis. -/
theorem mk_layers {D : ℕ → Set X} (hl : ∀ n x, ∃ U ∈ 𝓝 x, (U ∩ D n).Finite) :
    #(⋃ n, D n) ≤ lindelofDegree X := by
  have h := aleph0_le_lindelofDegree X
  have he := mk_iUnion_le_lift D
  simp only [lift_uzero, mk_nat, lift_aleph0] at he
  refine he.trans ((mul_le_mul' h (ciSup_le' fun n ↦ ?_)).trans_eq (mul_eq_self h))
  choose U hu hf using hl n
  have hc : (⋃ x, interior (U x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  obtain ⟨A, ha, hA⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun _ ↦ isOpen_interior) hc
  rw [Cardinal.lift_le] at ha
  have hs : D n ⊆ ⋃ x ∈ A, U x ∩ D n := by
    intro y hy
    obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp (hA.symm ▸ mem_univ y : y ∈ ⋃ x ∈ A, interior (U x))
    exact mem_iUnion₂.mpr ⟨x, hx, interior_subset he, hy⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_biUnion_le _ _).trans ?_)
  refine (mul_le_mul' ha (ciSup_le' fun x ↦ ?_)).trans_eq (mul_eq_self h)
  have := (hf x).countable.to_subtype
  exact mk_le_aleph0.trans h

/-- At most L(X) points can fail to be limits of injective sequences. -/
theorem exceptional [SigmaLocallyFiniteNetwork X] :
    #{x : X | ¬ ∃ f : ℕ → X, Injective f ∧ Tendsto f atTop (𝓝 x)} ≤ lindelofDegree X := by
  obtain ⟨D, hl, hn⟩ := most (X := X)
  refine (mk_le_mk_of_subset ?_).trans (mk_layers hl)
  exact fun x hx ↦ by_contra fun he ↦ hx (hn x he)

/-- If every point is exceptional this determines the Lindelöf degree. -/
theorem degree [SigmaLocallyFiniteNetwork X] (hs : ¬ HasNontrivialConvergentSequence X) :
    lindelofDegree X = card X := by
  obtain ⟨D, hd, hl⟩ := cover hs
  have he := mk_layers hl
  rw [hd, mk_univ] at he
  exact le_antisymm (lindelofDegree_le_card X) (max_le (aleph0_le_lindelofDegree X) he)

/-- The Lindelöf degree bounds the number of exceptional points, and equals the
size of the space, at least ℵ₀, if every point is exceptional. -/
theorem exceptional_and_degree [SigmaLocallyFiniteNetwork X] :
    #{x : X | ¬ ∃ f : ℕ → X, Injective f ∧ Tendsto f atTop (𝓝 x)} ≤ lindelofDegree X ∧
      (¬ HasNontrivialConvergentSequence X → lindelofDegree X = card X) :=
  ⟨exceptional, degree⟩

/-- A countable network and no injective convergent sequence imply
countability, even in spaces failing T₀. -/
theorem countable_of_network [CountableNetwork X]
    (hs : ¬ HasNontrivialConvergentSequence X) : Countable X := by
  have : HereditarilyLindelofSpace X := CountableNetwork.hereditarilyLindelof
  have : SigmaLocallyFiniteNetwork X := SigmaLocallyFiniteNetwork.of_countable
  exact countable hs

end Network

end TopologyByExample.NodecOrbit
