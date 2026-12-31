/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenericCube
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Open projections from groups realizing countable initial patterns

The coordinate restriction onto a countable initial segment of the Boolean cube
is an open surjection on any subgroup realizing every countable initial pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.DenseProjection

open TopologicalSpace

open FinallyDense

/-- Every countable initial pattern has a realization. -/
def Full (G : AddSubgroup Cube) : Prop :=
  ∀ (β : OmegaOne) (u : Cube), ∃ x ∈ G, ∀ ν < β, x ν = u ν

variable {G : AddSubgroup Cube}

/-- The initial projection onto a countable coordinate set. -/
def proj (G : AddSubgroup Cube) (b : OmegaOne) : G →+ (Iic b → ZMod 2) where
  toFun x := fun ν ↦ x.val ν
  map_zero' := rfl
  map_add' _ _ := rfl

theorem continuous_proj (b : OmegaOne) : Continuous (proj G b) :=
  continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_subtypeVal

theorem patch (hp : Full G) {b : OmegaOne} {s : Finset OmegaOne}
    {x : G} {v : Iic b → ZMod 2} (he : ∀ i : Iic b, i.val ∈ s → v i = x.val i) :
    ∃ y : G, proj G b y = v ∧ y.val ∈ cyl s x.val := by
  let u : Cube := fun i ↦ if h : i ≤ b then v ⟨i, h⟩ else x.val i
  obtain ⟨c, hc⟩ := (s.finite_toSet.insert b).bddAbove
  obtain ⟨d, hd⟩ := exists_gt c
  obtain ⟨y, hy, h⟩ := hp d u
  refine ⟨⟨y, hy⟩, funext fun i ↦ ?_, fun i hi ↦ ?_⟩
  · have hi : i.val ≤ b := i.property
    have hid : i.val < d := (hi.trans (hc (mem_insert ..))).trans_lt hd
    change y i = v i
    rw [h _ hid, show u i = v i from dite_eq_left hi]
  · change y i = x.val i
    rw [h i ((hc (mem_insert_of_mem _ hi)).trans_lt hd)]
    unfold u
    split
    · exact he _ hi
    · rfl

theorem onto (hp : Full G) (b : OmegaOne) : Surjective (proj G b) := by
  intro v
  obtain ⟨y, hy, _⟩ := patch hp (x := 0) (s := ∅) (v := v) (by simp)
  exact ⟨y, hy⟩

theorem local_cyl (x : G) {U : Set G} (hU : U ∈ 𝓝 x) :
    ∃ s, ∀ y : G, y.val ∈ cyl s x.val → y ∈ U := by
  obtain ⟨V, hv, h⟩ := (mem_nhds_subtype _ _ _).mp hU
  obtain ⟨s, hs⟩ := exists_cyl hv
  exact ⟨s, fun _ hy ↦ h (hs hy)⟩

theorem open_proj (hp : Full G) (b : OmegaOne) : IsOpenMap (proj G b) := by
  intro U hU
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨s, hs⟩ := local_cyl x (hU.mem_nhds hx)
  let D := {i : Iic b | i.val ∈ s}
  have hd : D.Finite := s.finite_toSet.preimage Subtype.val_injective.injOn
  let W (i : Iic b) : Set (Iic b → ZMod 2) := {v | v i = x.val i}
  have hw (i : Iic b) : IsOpen (W i) :=
    (isOpen_discrete {x.val i}).preimage
      (show Continuous (fun v : Iic b → ZMod 2 ↦ v i) from continuous_apply i)
  refine ⟨⋂ i ∈ D, W i, ?_, hd.isOpen_biInter (fun i _ ↦ hw i),
    mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  intro v hv
  obtain ⟨y, he, hy⟩ := patch hp (x := x) (v := v) (s := s) (mem_iInter₂.mp hv)
  exact ⟨y, hs y hy, he⟩

end TopologyByExample.OpenProblems.Resolved.DenseProjection
