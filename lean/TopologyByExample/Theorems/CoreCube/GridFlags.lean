/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridMarks
public import TopologyByExample.Theorems.CoreBase.GridPaths
public import TopologyByExample.Theorems.CoreCube.SitePaths
import Mathlib.Tactic.NormNum

/-!
# Injective paths and the time grid

The optional layer at zero supplies a countable open neighbourhood if
the vertex space is countable. The optional restriction to a single vertex
beyond three supplies a mark where time is locally injective on the base.
When both options are omitted, the full grid lifts path connectedness and
its local form to the corresponding injective path properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.GridMarks

open CoreBase CoreBase.Space CoreCube.Space

variable {F X : Type} [TopologicalSpace F] [TopologicalSpace X]
  {v : F × Grid} {P C Q u : Bool} {M : GridMarks v P C Q}

variable (L : SiteExtension (M.design u) X)

include L

/-- For countable vertex spaces, either form of injective path connectedness
rules out the extra layer at zero. -/
theorem c_of_injective_paths [Countable F]
    (h : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X) :
    C = true := by
  by_contra hc
  let z : CoreBase.Space v P C Q := ⟨(0, v, True), zero_allowed, fun _ _ ↦ rfl,
    fun _ ↦ ⟨Bool.eq_false_iff.mpr hc, rfl⟩⟩
  let d : M.D := ⟨z, M.axis _ ⟨0, Rat.cast_zero⟩ rfl⟩
  let U := (tag : CoreBase.Space v P C Q → Prop) ⁻¹' {True}
  have hu : U ∈ 𝓝 z := (isOpen_singleton_true.preimage continuous_tag).mem_nhds rfl
  have hs : U ⊆ marks v P C Q := by
    intro y hy
    exact ⟨0, Rat.cast_zero.trans (y.extra ((show y.tag = True from hy).mpr trivial)).2.symm⟩
  exact (not_or.mpr (L.no_injective_paths_of_countable_nhds d
    (countable_marks.mono hs) hu)) h

/-- For arbitrary vertex spaces, either form of injective path connectedness
rules out the restriction to one vertex beyond three. -/
theorem q_of_injective_paths
    (h : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X) :
    Q = false := by
  apply Bool.eq_false_iff.mpr
  intro hq
  let d := M.site 4 ⟨by norm_num, fun _ ↦ le_rfl⟩ ⟨4, by norm_num⟩
  have hd : 3 < d.val.time := show (3 : ℝ) < 4 by norm_num
  exact (not_or.mpr (L.no_injective_paths_of_whisker time continuous_time d
    hd (fun _ hx _ _ he ↦ whisker_unique hq hx he))) h

/-- The projection onto the vertex space is a quotient map. Its section
keeps time zero and the distinguished grid coordinate. -/
theorem isQuotientMap_vertex :
    IsQuotientMap (fun x : X ↦ (vertex (L.proj x)).1) := by
  let i (f : F) : CoreBase.Space v P C Q :=
    ordinary 0 (f, v.2) zero_allowed fun _ h ↦ by norm_num at h
  have hi : Continuous i := (continuous_const.prodMk
    ((continuous_id.prodMk continuous_const).prodMk continuous_const)).subtype_mk _
  exact IsQuotientMap.of_inverse (L.continuous_sectionMap.comp hi)
    (continuous_vertex.fst.comp L.continuous_proj) fun f ↦
      congrArg (fun b : CoreBase.Space v P C Q ↦ b.vertex.1) (L.left_proj (i f))

/-- Local path connectedness descends to the vertex space. -/
theorem locallyPathConnected_of_space [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace F :=
  (isQuotientMap_vertex L).locallyPathConnectedSpace

/-- On the full grid the two injective path properties follow from their
ordinary versions in the vertex space. -/
theorem injective_paths (hc : C = true) (hq : Q = false) :
    (PathConnectedSpace F → InjectivelyPathConnectedSpace X) ∧
      (LocallyPathConnectedSpace F → LocallyInjectivelyPathConnectedSpace X) := by
  subst C Q
  exact injective_paths_over_product (v := v) (P := P) L.proj L.sectionMap
    L.continuous_proj L.continuous_sectionMap L.left_proj L.specializes_proj

/-- On the full grid, ordinary local path connectedness of the total space
already guarantees its injective form. -/
theorem locallyInjective_of_locallyPathConnected [LocallyPathConnectedSpace X]
    (hc : C = true) (hq : Q = false) : LocallyInjectivelyPathConnectedSpace X :=
  (injective_paths L hc hq).2 (locallyPathConnected_of_space L)

end TopologyByExample.CoreCube.GridMarks
