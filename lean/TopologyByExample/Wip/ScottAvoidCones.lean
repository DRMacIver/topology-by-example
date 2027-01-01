/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottUniversalSequence
public import TopologyByExample.Theorems.CoherentLocalScottFamilies
import all TopologyByExample.Theorems.ScottLowerBounds
import all TopologyByExample.Theorems.ScottUniversalSequence
import TopologyByExample.Theorems.SparseTwin051

/-!
# Avoiding countably many upper cones

Inside any dense lower set of a separable irreducible first-countable
locally compact Scott dcpo without a greatest point, one can find a
dense lower set with two properties. Each of its finite subsets has a
common upper bound in the original set. In some nonempty open set,
any countable family of points has upper cones whose union misses a
relatively dense part of the new lower set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CoherentScott

namespace TopologyByExample.ScottLowerBounds

variable {X : Type*} [TopologicalSpace X] [IrreducibleSpace X] {B D : Set X}

/-- A lower subset with finite upper bounds in the ambient set. -/
structure Pool (B D : Set X) : Prop where
  lower : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D
  dense : Dense D
  bound : ∀ F : Set X, F.Finite → F ⊆ D → ∃ b ∈ B, ∀ x ∈ F, SpecLE x b

variable [ScottTopologySpace X] [CoreCompactSpace X]

/-- The lower bounds of the columns of the grid form a dense lower set
whose finite subsets can all be bounded in the original lower set. -/
theorem exists_pool [FirstCountableTopology X] [SeparableSpace X]
    (hb : Dense B) (hl : ∀ x ∈ B, ∀ y, SpecLE y x → y ∈ B) :
    ∃ D, Pool B D := by
  obtain ⟨c, hc⟩ := exists_dense_seq X
  obtain ⟨U, hu, hn, hf⟩ := tests c
  rw [hc.closure_range] at hn hf
  have hi := IrreducibleSpace.isIrreducible_univ X
  obtain ⟨S, -, ho, hne, hw, hs⟩ := exists_refinement U hu
    (fun i V hv hv' ↦ hi.isPreirreducible V _ hv (hu i) hv' (hn i)) _ (hu 0) (hn 0)
  have hit (i) : (B ∩ S i).Nonempty := by
    rw [inter_comm]
    exact dense_iff_inter_open.mp hb _ (ho i) (hne i).right
  obtain ⟨a, ha, -, hm, hm'⟩ := columns hl S ho hit hw
  let D := ⋃ i, bounds (a i)
  refine ⟨D, ⟨?_, ?_, ?_⟩⟩
  · intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i, fun k ↦ hy.trans (hi k)⟩
  · rw [dense_iff_inter_open]
    intro V hv hv'
    obtain ⟨i, hi⟩ := hf V hv (by rwa [univ_inter])
    obtain ⟨x, hx, hx'⟩ := hm' (i + 1)
    exact ⟨x, hi (hs i hx'), mem_iUnion.mpr ⟨_, hx⟩⟩
  · intro F hF hFD
    choose n h using fun x : F ↦ mem_iUnion.mp (hFD x.property)
    have : Finite F := hF
    obtain ⟨m, hm'⟩ := (finite_range n).bddAbove
    exact ⟨a m 0, (ha m 0).1, fun x hx ↦
      hm (hm' (mem_range_self (⟨x, hx⟩ : F))) (h ⟨x, hx⟩) 0⟩

omit [ScottTopologySpace X] [CoreCompactSpace X] in
private theorem avoid_finite [DSpace X] (htop : ¬ ∃ z : X, ∀ x, SpecLE x z) (hd : Dense D)
    (hl : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ F : Set X, F.Finite → F ⊆ V →
      ∀ U : Set X, IsOpen U → U.Nonempty → ∃ y ∈ U ∩ D, ∀ x ∈ F, ¬ SpecLE x y := by
  obtain ⟨I, hi⟩ := exists_maximal_avoidable D
  let G := {x ∈ D | saturation {x} ∉ I}
  have step : ∃ A ∈ I, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ∩ G ⊆ A := by
    by_contra! h
    have hdg : Dense G := dense_iff_inter_open.mpr fun V hv hn ↦
      let ⟨x, hx, _⟩ := Set.not_subset.mp (h _ hi.prop.empty_mem V hv hn)
      ⟨x, hx⟩
    have dir : DirectedOn SpecLE G := by
      intro x hx y hy
      obtain ⟨A, ha, U, hu, hn, hU⟩ :=
        cover_of_notMem hi (isSaturated_saturation _) hx.2
      obtain ⟨C, hc, W, hw, hm, hW⟩ :=
        cover_of_notMem hi (isSaturated_saturation _) hy.2
      have hn' := dense_iff_inter_open.mp (hw.dense hm.right) U hu hn.right
      obtain ⟨z, ⟨⟨hz, hz'⟩, hg⟩, hno⟩ := Set.not_subset.mp
        (h _ (hi.prop.union_mem ha hc) _ (hu.inter hw) hn')
      have h₁ := (hU ⟨hg.1, hz⟩).resolve_left (fun h ↦ hno (Or.inl h))
      have h₂ := (hW ⟨hg.1, hz'⟩).resolve_left (fun h ↦ hno (Or.inr h))
      rw [saturation_singleton_eq] at h₁ h₂
      exact ⟨z, hg, h₁, h₂⟩
    obtain ⟨z, hz, -⟩ := DSpace.exists_lub_and_mem_closure _ hdg.nonempty dir
    exact htop ⟨z, fun x ↦ closure_minimal hz.1 isClosed_closure (hdg x)⟩
  obtain ⟨A, ha, V, hv, hn, hsmall⟩ := step
  refine ⟨V, hv, hn, ?_⟩
  intro F hF hFV U hu hU
  let T := {x ∈ F | saturation {x} ∈ I}
  have ht : (⋃ x ∈ T, saturation {x}) ∈ I :=
    hi.prop.biUnion_mem (F := T) (B := fun x ↦ saturation {x})
      (hF.subset fun _ h ↦ h.1) (fun _ h ↦ h.2)
  obtain ⟨y, hy, hn'⟩ := Set.not_subset.mp (hi.prop.avoid (hi.prop.union_mem ha ht)
    U hu (by rw [inter_comm]; exact dense_iff_inter_open.mp hd U hu hU))
  refine ⟨y, ⟨hy.2, hy.1⟩, fun x hx hxy ↦ hn' ?_⟩
  by_cases h : saturation {x} ∈ I
  · exact Or.inr (mem_iUnion₂.mpr ⟨x, ⟨hx, h⟩, by rwa [saturation_singleton_eq]⟩)
  exact Or.inl (isSaturated_iff_forall_specLE.mp (hi.prop.saturated ha) x
    (hsmall ⟨hFV hx, hl _ hy.1 _ hxy, h⟩) y hxy)

/-- In some nonempty open set all countable collections of upper cones
can be simultaneously avoided within the dense lower set. -/
theorem avoid_cones [DSpace X] (htop : ¬ ∃ z : X, ∀ x, SpecLE x z) (hd : Dense D)
    (hl : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ F : Set X, F.Countable → F ⊆ V →
      ∀ U : Set X, IsOpen U → U.Nonempty → ∃ y ∈ U ∩ D, ∀ x ∈ F, ¬ SpecLE x y := by
  obtain ⟨V, hv, hn, h⟩ := avoid_finite htop hd hl
  refine ⟨V, hv, hn, fun F hF hs U hu hU ↦ ?_⟩
  rcases F.eq_empty_or_nonempty with he | he
  · exact h F (he ▸ finite_empty) hs U hu hU
  obtain ⟨f, hf⟩ := hF.exists_eq_range he
  subst F
  obtain ⟨z, hz⟩ := hU
  obtain ⟨W, hw, hz', hw'⟩ := CoreCompactSpace.exists_wayBelowOpen U hu z hz
  choose a ha ha' using fun n : ℕ ↦ h (f '' Iic n) ((finite_Iic n).image _)
    ((image_subset_range _ _).trans hs) W hw ⟨z, hz'⟩
  obtain ⟨d, hd', hda⟩ := exists_lower_bound hu hw' a (fun n ↦ (ha n).1)
  obtain ⟨j, -, hj⟩ := hda 0
  refine ⟨d, ⟨hd', hl _ (ha j).2 _ hj⟩, ?_⟩
  rintro _ ⟨i, rfl⟩ hi
  obtain ⟨k, hk, hk'⟩ := hda i
  exact ha' k _ (mem_image_of_mem _ (show i ∈ Iic k from hk)) (hi.trans hk')

end TopologyByExample.ScottLowerBounds
