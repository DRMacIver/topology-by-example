/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Spaces.Circle
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.Topology.Order.ProjIcc

/-!
# Contractions and based loops

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The smallest open neighbourhood contracts to its distinguished point. -/
theorem local_of_alexandrov [AlexandrovDiscrete X] : LocalContractible X := by
  intro x U hu
  have hx : x ∈ nhdsKer ({x} : Set X) := subset_nhdsKer rfl
  refine ⟨_, isOpen_nhdsKer.mem_nhds hx, isOpen_nhdsKer,
    nhdsKer_singleton_subset_iff_mem_nhds.mpr hu, ?_⟩
  exact SpecializationContractions.contractible_of_extremum ⟨x, hx⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp y.property))

private theorem null_loop {f : C(X, Y)} (hf : f.Nullhomotopic) {x : X} (p : Path x x) :
    (p.map f.continuous).Homotopic (Path.refl (f x)) := by
  obtain ⟨y, ⟨F⟩⟩ := hf
  have h := Path.Homotopic.map_trans_evalAt F p
  have he : p.map (ContinuousMap.const X y).continuous = Path.refl y := Path.ext rfl
  rw [he] at h
  have ht := (h.trans (Path.Homotopic.trans_refl _)).hcomp
    (Path.Homotopic.refl (F.evalAt x).symm)
  exact (Path.Homotopic.trans_refl _).symm.trans
    (((Path.Homotopic.refl _).hcomp (Path.Homotopic.trans_symm _).symm).trans
      ((Path.Homotopic.trans_assoc _ _ _).symm.trans (ht.trans (Path.Homotopic.trans_symm _))))

/-- A nullhomotopic neighbourhood inclusion kills based loops. -/
theorem semi_simple (h : SemiContractible X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let q := liftLoop p (mem_of_mem_nhds hs) hp
  have he : p = q.map continuous_subtypeVal := Path.ext rfl
  rw [he]
  exact null_loop hc q

private theorem joined_of_weak (h : WeakContractible X) (x y : X) : Joined x y := by
  let S := Metric.sphere (0 : EuclideanSpace ℝ (Fin 1)) 1
  let v : EuclideanSpace ℝ (Fin 1) := EuclideanSpace.single 0 1
  have hv : ‖v‖ = 1 := by simp [v, EuclideanSpace.single]
  let a : S := ⟨v, by simpa [S, Metric.mem_sphere] using hv⟩
  let b : S := ⟨-v, by simpa [S, Metric.mem_sphere] using hv⟩
  have hfin : S.Finite := by
    apply (Set.toFinite ({v, -v} : Set (EuclideanSpace ℝ (Fin 1)))).subset
    intro z hz
    have hn : z 0 = 1 ∨ z 0 = -1 := by
      simpa [S, Metric.mem_sphere, EuclideanSpace.norm_eq] using hz
    rcases hn with he | he
    · left
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
    · right
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
  have := hfin.to_subtype
  have hab : b ≠ a := by
    intro he
    have eq := congrArg (fun z : S ↦ z.val 0) he
    norm_num [a, b, v] at eq
  classical
  let f : C(S, X) := ⟨fun z ↦ if z = a then x else y, continuous_of_discreteTopology⟩
  obtain ⟨z, ⟨F⟩⟩ := h.2 0 f
  have hj : Joined (f a) (f b) := ⟨(F.evalAt a).trans (F.evalAt b).symm⟩
  simpa [f, hab] using hj

private theorem loop_of_weak (h : WeakContractible X) (x : X) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  let g := (p : unitInterval → X) ∘ Set.projIcc 0 1 zero_le_one
  have hg (t : unitInterval) : g t = p t := by
    simp only [g, Function.comp_apply, Set.projIcc_of_mem zero_le_one t.property]
  have he : g 0 = g 1 := (hg 0).trans (p.source.trans (p.target.symm.trans (hg 1).symm))
  let f : C(AddCircle (1 : ℝ), X) := ⟨AddCircle.liftIco 1 0 g,
    AddCircle.liftIco_zero_continuous he (p.continuous.comp continuous_projIcc).continuousOn⟩
  let e := Circle.sphereHomeomorph.trans (AddCircle.homeomorphCircle one_ne_zero).symm
  have hf : f.Nullhomotopic := by
    have hn := (h.2 1 (f.comp e.toContinuousMap)).comp_left e.symm.toContinuousMap
    convert! hn using 1
    ext u
    exact (congrArg f (e.apply_symm_apply u)).symm
  let q : Path (0 : AddCircle (1 : ℝ)) 0 :=
    { toFun := fun t ↦ (t.val : AddCircle (1 : ℝ))
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have hq (t : unitInterval) : p t = f (q t) := by
    change p t = AddCircle.liftIco 1 0 g (t.val : AddCircle (1 : ℝ))
    rcases t.property.2.eq_or_lt with ht | ht
    · have et : t = 1 := Subtype.ext ht
      rw [et, p.target]
      change x = AddCircle.liftIco 1 0 g ((1 : ℝ) : AddCircle (1 : ℝ))
      rw [AddCircle.coe_period, ← AddCircle.coe_zero,
        AddCircle.liftIco_zero_coe_apply (left_mem_Ico.mpr zero_lt_one)]
      exact ((hg 0).trans p.source).symm
    · rw [AddCircle.liftIco_zero_coe_apply (show t.val ∈ Ico 0 1 from ⟨t.property.1, ht⟩)]
      exact (hg t).symm
  exact loop_map (q.map f.continuous) p (ContinuousMap.id _) (p.source.symm.trans
    ((hq 0).trans (congrArg f q.source))) (null_loop hf q) hq

/-- Only the zero- and one-dimensional spheres are needed for simple connectedness. -/
theorem unique_paths (h : WeakContractible X) : IsEmpty X ∨ SimplyConnectedSpace X := by
  have := h.1
  exact .inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨h.1, joined_of_weak h⟩, loop_of_weak h⟩)

end TopologyByExample.LocalHomotopy
