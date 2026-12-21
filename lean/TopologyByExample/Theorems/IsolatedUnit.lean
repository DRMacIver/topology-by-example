/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroIsolation
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.TinyBundle046
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.TypeStar

/-!
# A homotopy unit from an isolated point with compact closure

In a normal cozero complemented space, all real functions are constant
on the path component of an isolated point. When the component is clopen,
its nonempty closed subsets therefore have the finite intersection property.
Compactness of the point closure gives a common specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.IsolatedUnit

variable {X : Type*} [TopologicalSpace X]

/-- Collapse the clopen piece to its common specialization at time zero
and use the identity elsewhere. -/
theorem of_clopen {P : Set X} (hp : IsClopen P) {e : X} (he : e ∈ P)
    (hs : ∀ x ∈ P, x ⤳ e) : AdmitsHSpaceStructure X := by
  classical
  let r : X → X := P.piecewise (fun _ ↦ e) id
  have hr : Continuous r := continuous_const.piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp hp]) continuous_id
  have hfix : r e = e := by simp [r, he]
  have hspec (x : X) : x ⤳ r x := by
    by_cases h : x ∈ P
    · simpa [r, h] using hs x h
    · simpa [r, h] using (specializes_rfl : x ⤳ x)
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  let H : (⟨r, hr⟩ : C(X, X)).HomotopyRel (ContinuousMap.id X) {e} := {
    toFun := S.piecewise (r ∘ Prod.snd) Prod.snd
    continuous_toFun :=
      (isClosed_singleton.preimage continuous_fst).continuous_piecewise_of_specializes
        (hr.comp continuous_snd) continuous_snd (fun p ↦ hspec p.2)
    map_zero_left := fun x ↦ by simp [S, piecewise]
    map_one_left := fun x ↦ by simp [S, piecewise]
    prop' := by rintro t _ rfl; simp [piecewise, hfix] }
  let m : X × X → X := (Prod.fst ⁻¹' P).piecewise (r ∘ Prod.snd) Prod.fst
  have hm : Continuous m := (hr.comp continuous_snd).piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (hp.preimage continuous_fst)]) continuous_fst
  have hl (x : X) : m (e, x) = r x := by simp [m, he]
  have hd (x : X) : m (x, e) = r x := by
    by_cases h : x ∈ P <;> simp [m, h, r, he]
  refine ⟨⟨⟨m, hm⟩, e, (hl e).trans hfix, ?_, ?_⟩⟩
  · convert H using 1
    exact ContinuousMap.ext hl
  · convert H using 1
    exact ContinuousMap.ext hd

private theorem clopen_component (h : LocalHomotopy.OpenPathComponents X) (x : X) :
    IsClopen (pathComponent x) := by
  refine ⟨isOpen_compl_iff.mp ?_, LocalHomotopy.paths_iff.mp h x⟩
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ Filter.mem_of_superset
    ((LocalHomotopy.paths_iff.mp h y).mem_nhds (mem_pathComponent_self _)) ?_
  intro z hz hzx
  exact hy (mem_pathComponent_iff.mpr
    ((mem_pathComponent_iff.mp hzx).trans (mem_pathComponent_iff.mp hz).symm))

variable [NormalSpace X] [CozeroComplementedSpace X]

/-- A compact closure of the isolated point suffices. -/
theorem of_compact {x : X} (ho : IsOpen ({x} : Set X)) (hk : IsCompact (closure {x}))
    (h : LocalHomotopy.OpenPathComponents X) : AdmitsHSpaceStructure X := by
  classical
  let P := pathComponent x
  have hp : IsClopen P := clopen_component h x
  have hx : closure {x} ⊆ P := closure_minimal (singleton_subset_iff.mpr
    (mem_pathComponent_self _)) hp.isClosed
  let F (y : P) := closure ({y.val} : Set X)
  have hc (y : P) : IsClosed (F y) := isClosed_closure
  have hi (s : Finset P) : (closure {x} ∩ ⋂ y ∈ s, F y).Nonempty := by
    induction s using Finset.induction_on with
    | empty => exact ⟨x, subset_closure rfl, by simp⟩
    | @insert y s _ ih =>
      rw [Finset.set_biInter_insert, inter_left_comm, ← not_disjoint_iff_nonempty_inter]
      intro hd
      obtain ⟨z, hz, hz'⟩ := ih
      obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed (hc y)
        (isClosed_closure.inter (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hc j)) hd
      have eq : f y.val = f z :=
        (CozeroIsolation.eq_of_joined ho y.property f).trans
          (CozeroIsolation.eq_of_joined ho (hx hz) f).symm
      exact zero_ne_one ((h0 (subset_closure rfl)).symm.trans
        (eq.trans (h1 ⟨hz, hz'⟩)))
  obtain ⟨e, he, hall⟩ := hk.inter_iInter_nonempty F hc hi
  exact of_clopen hp (hx he) fun y hy ↦
    specializes_iff_mem_closure.mpr (mem_iInter.mp hall ⟨y, hy⟩)

variable [HasIsolatedPoint X]

/-- The meta-Lindelöf and countably metacompact case. -/
theorem of_meta [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : AdmitsHSpaceStructure X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact of_compact ho (isCompact_closure_singleton_of_meta_countablyMetacompact x) h

/-- The submetacompact case. -/
theorem of_submetacompact [SubmetacompactSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : AdmitsHSpaceStructure X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact of_compact ho (isCompact_closure_singleton_of_submetacompact x) h

/-- The locally relatively compact case. -/
theorem of_local [LocallyRelativelyCompactSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : AdmitsHSpaceStructure X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact of_compact ho (isCompact_closure_singleton_of_locallyRelativelyCompact x) h

end TopologyByExample.IsolatedUnit
