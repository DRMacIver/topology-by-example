/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle015
import all TopologyByExample.Spaces.LeafBundle015
import Mathlib.Analysis.Real.Cardinality

/-!
# Separation and fixed points in the cyclic torsion example

A closed neighbourhood of the apex inside its first basic neighbourhood
would cut out a nontrivial clopen star on a connected component.
This proves failure of regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace

/-- The apex is fixed by every homeomorphism. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Point :=
  ⟨fun h ↦ ⟨Point.apex, homeomorph_apex h⟩⟩

/-- The zeroth component is a proper nonempty clopen subset. -/
theorem not_connectedSpace : ¬PreconnectedSpace Point := by
  intro hc
  have hcl : IsClopen (comp 0) := ⟨isClosed_comp _, isOpen_comp _⟩
  have h : comp 0 = univ := hcl.eq_univ ⟨Point.hub 0 0, rfl⟩
  exact show Point.apex ∈ comp 0 from h.symm ▸ mem_univ _

/-- The branches are separable and there are only countably many other points. -/
theorem separableSpace : SeparableSpace Point := by
  have ht (n : ℕ) : SecondCountableTopology (RigidSubtree n) :=
    IsEmbedding.subtypeVal.secondCountableTopology
  have hbsep (n : ℕ) : SeparableSpace (BranchPt n) := IsEmbedding.subtypeVal.separableSpace
  let B := ⋃ j, ⋃ c, ⋃ m, range (Point.branch j c m)
  have hb : IsSeparable B := IsSeparable.iUnion fun j ↦ IsSeparable.iUnion fun c ↦
    IsSeparable.iUnion fun m ↦ isSeparable_range (continuous_branch j c m)
  have hh : IsSeparable (⋃ j, range (Point.hub j)) :=
    IsSeparable.iUnion fun j ↦ (finite_range (Point.hub j)).isSeparable
  apply isSeparable_univ_iff.mp
  refine (((finite_singleton Point.apex).isSeparable.union hh).union hb).mono ?_
  rintro (_ | ⟨j, c⟩ | ⟨j, c, m, x⟩) _
  · exact .inl (.inl rfl)
  · exact .inl (.inr (mem_iUnion.mpr ⟨j, c, rfl⟩))
  · exact .inr (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨c, mem_iUnion.mpr ⟨m, x, rfl⟩⟩⟩)

/-- One embedded stem already has the cardinality of the continuum. -/
theorem not_countableSpace : ¬Countable Point := by
  intro hc
  have : Uncountable unitInterval :=
    Cardinal.aleph0_lt_mk_iff.mp (by
      rw [Cardinal.mk_unitInterval]
      exact Cardinal.aleph0_lt_continuum)
  let f (x : unitInterval) :=
    incl 0 0 0 (RigidSubtree.stemPt _ x.val x.property.1 x.property.2)
  have hi : Function.Injective f := by
    intro x y h
    have he := congrArg (RigidSubtree.stemRatio _) (incl_injective 0 0 0 h)
    exact Subtype.ext (by simpa only [RigidSubtree.stemRatio_stemPt] using he)
  exact not_countable hi.countable

private theorem star_index {p : Point} {j k : ℕ} {c : Fin 3}
    (hp : p ∈ comp j) (hs : p ∈ starNbhd k c) : j = k := by
  cases p with
  | apex => exact False.elim hp
  | hub i a => exact (show i = j from hp).symm.trans hs.1
  | branch i a m x => exact (show i = j from hp).symm.trans hs.1

/-- No closed neighbourhood of the apex lies in its first basic neighbourhood. -/
theorem not_regularSpace : ¬RegularSpace Point := by
  intro hr
  obtain ⟨F, hf, hfc, hsub⟩ := exists_mem_nhds_isClosed_subset
    ((isOpen_hood 1).mem_nhds (show Point.apex ∈ hood 1 from .inl rfl))
  obtain ⟨V, hvf, hv, ha⟩ := mem_nhds_iff.mp hf
  obtain ⟨n, hn⟩ := hv.2.2 ha
  let j := Nat.pair 0 n
  have hstar : starNbhd j 0 ⊆ F := fun _ h ↦
    hvf (hn (.inr (.inl ⟨j, Nat.right_le_pair 0 n, h⟩)))
  have hcover : comp j ⊆ starNbhd j 0 ∪ Fᶜ := by
    intro p hp
    by_cases h : p ∈ F
    · left
      rcases hsub h with rfl | ⟨k, _, hs⟩ | ⟨k, hk, hs⟩
      · exact False.elim hp
      · rwa [star_index hp hs]
      · rw [← star_index hp hs, show j = Nat.pair 0 n from rfl, Nat.unpair_pair] at hk
        exact False.elim (Nat.not_succ_le_zero _ hk)
    · exact .inr h
  have hmiss : Point.hub j 2 ∉ F := by
    intro h
    have hm : Point.hub j 2 ∈ starNbhd j 0 :=
      (hcover (show Point.hub j 2 ∈ comp j from rfl)).resolve_right (fun hn' ↦ hn' h)
    exact (by decide : (2 : Fin 3) ≠ 0) hm.2
  obtain ⟨p, _, hs, hn'⟩ := isPreconnected_comp j _ _
    (isOpen_starNbhd _ _) hfc.isOpen_compl hcover
    ⟨.hub j 0, rfl, hub_mem_starNbhd j 0⟩ ⟨.hub j 2, rfl, hmiss⟩
  exact hn' (hstar hs)

end TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace
