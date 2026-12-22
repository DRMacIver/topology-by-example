/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.DirectHomology
public import TopologyByExample.Slices.Dispersion.BridgeTorsion
import all TopologyByExample.Slices.Dispersion.BridgeTorsion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Torsion in fundamental groups of direct wedges

The projection to one summand takes the opposite enlarged summand into
the corresponding contractible neighbourhood. This kills the projected
loops based at the glue, which suffices for the free product argument
used for interval bridges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function

namespace TopologyByExample.PilotDirect

open WedgeAt ContinuousMap PilotBridge.Torsion

variable {W X Y : Type} [TopologicalSpace W] [TopologicalSpace X] [TopologicalSpace Y]
    {U V : Set W} {o : W} {x : X} {y : Y}

/-- A loop whose projection stays in a contractible neighbourhood maps to
the identity element. -/
private theorem loop_in_neighbourhood (f : C(W, X)) {A : Set X} (hx : x ∈ A)
    (ha : PointedContraction (⟨x, hx⟩ : A)) (p : Path o o) (hp : ∀ t, f (p t) ∈ A) :
    FundamentalGroup.map f o (loop p) = 1 := by
  have : ContractibleSpace A :=
    ⟨⟨{ toFun := ContinuousMap.const A ()
        invFun := ContinuousMap.const Unit (⟨x, hx⟩ : A)
        left_inv := ⟨{ toContinuousMap := ha.map
                       map_zero_left := ha.start
                       map_one_left := ha.finish }⟩
        right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩
  let z : A := ⟨f o, by simpa using hp 0⟩
  let q : Path z z := {
    toFun := fun t ↦ ⟨f (p t), hp t⟩
    continuous_toFun := (f.continuous.comp p.continuous).subtype_mk _
    source' := Subtype.ext (congrArg f p.source)
    target' := Subtype.ext (congrArg f p.target) }
  have hq : loop q = 1 := congrArg FundamentalGroup.fromPath
    (Quotient.sound (SimplyConnectedSpace.paths_homotopic q (Path.refl z)))
  let i : C(A, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change FundamentalGroup.map i z (loop q) = 1
  rw [hq, map_one]

/-- The loop version of the interval bridge cover criterion. -/
private theorem of_cover_null (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (ho : o ∈ U ∩ V) (hi : IsPathConnected (U ∩ V))
    (f : C(W, X)) (g : C(W, Y)) (e : U ≃ₕ X) (d : V ≃ₕ Y)
    (he : ∀ u : U, e u = f u) (hd : ∀ u : V, d u = g u)
    (hf : ∀ p : Path o o, range p ⊆ V → FundamentalGroup.map f o (loop p) = 1)
    (hg : ∀ p : Path o o, range p ⊆ U → FundamentalGroup.map g o (loop p) = 1)
    (hl : TorsionFreeFundamentalGroupSpace X) (hr : TorsionFreeFundamentalGroupSpace Y) :
    TorsionFreeFundamentalGroupSpace W := by
  have routes (z : W) (h : Joined o z) :
      ∃ p : Path o z, (z ∈ U → range p ⊆ U) ∧ (z ∈ V → range p ⊆ V) := by
    by_cases hz : z ∈ U ∩ V
    · obtain ⟨p, hp⟩ := hi.joinedIn o ho z hz
      exact ⟨p, fun _ ↦ range_subset_iff.mpr fun t ↦ (hp t).1,
        fun _ ↦ range_subset_iff.mpr fun t ↦ (hp t).2⟩
    rcases hc.symm.subset (mem_univ z) with hU | hV
    · obtain ⟨p, hp⟩ := reach f e he ho.1 hU h
      exact ⟨p, fun _ ↦ range_subset_iff.mpr hp, fun hV ↦ (hz ⟨hU, hV⟩).elim⟩
    obtain ⟨p, hp⟩ := reach g d hd ho.2 hV h
    exact ⟨p, fun hU ↦ (hz ⟨hU, hV⟩).elim, fun _ ↦ range_subset_iff.mpr hp⟩
  choose R hR using routes
  obtain ⟨l, hl'⟩ := undo f e he ho.1
  obtain ⟨r, hr'⟩ := undo g d hd ho.2
  have := no_torsion hl (f o)
  have := no_torsion hr (g o)
  refine ⟨fun z t n hn ht ↦ ?_⟩
  by_cases hz : Joined o z
  · let m := FundamentalGroup.fundamentalGroupMulEquivOfPath hz.somePath.symm
    apply m.injective
    rw [map_one]
    obtain ⟨p, hp⟩ := represent (m t)
    rw [← hp]
    exact torsion_at R hu hv hc ho hR (FundamentalGroup.map f o) (FundamentalGroup.map g o) l r
      (fun q hq ↦ ⟨hl' q hq, hg q hq⟩) (fun q hq ↦ ⟨hr' q hq, hf q hq⟩)
      p n hn (by rw [hp, ← map_pow, ht, map_one])
  obtain ⟨p, rfl⟩ := represent t
  rcases outside hu hv hc ho hi hz p with hp | hp
  · exact torsion_local f e he hl p hp n hn ht
  exact torsion_local g d hd hr p hp n hn ht

/-- No fundamental group of the direct wedge has torsion if and only if
the same holds in both summands. -/
theorem torsionFree_iff [T1Space X] [T1Space Y] (hx : Good x) (hy : Good y) :
    TorsionFreeFundamentalGroupSpace (WedgeAt X Y x y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  constructor
  · intro h
    exact ⟨torsionFreeFundamentalGroupSpace_of_retract _ _ (left_inverse x y),
      torsionFreeFundamentalGroupSpace_of_retract _ _ (right_inverse x y)⟩
  rintro ⟨hl, hr⟩
  obtain ⟨A, ho, ha, ⟨ca⟩⟩ := hx
  obtain ⟨B, hp, hb, ⟨cb⟩⟩ := hy
  have := contractible_inter ha hb ca cb
  apply of_cover_null (o := glue) (open_region x y isOpen_univ hp)
    (open_region x y ho isOpen_univ) (cover ha hb) ⟨⟨trivial, hb⟩, ha, trivial⟩
    (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    (left x y) (right x y) (regionHomotopyEquivLeft hb cb) (rightEquiv y ha ca)
    (fun _ ↦ rfl) (rightEquiv_apply y ha ca) _ _ hl hr
  · exact fun p hp ↦ loop_in_neighbourhood _ ha ca p fun t ↦ (hp ⟨t, rfl⟩).1
  exact fun p hp ↦ loop_in_neighbourhood _ hb cb p fun t ↦ (hp ⟨t, rfl⟩).2

assert_standard_axioms torsionFree_iff

end TopologyByExample.PilotDirect
