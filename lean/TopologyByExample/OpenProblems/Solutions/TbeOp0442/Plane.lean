/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Interface
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Copies of the plane with line-valued transition maps

Use the whole plane for each copy. For a finite family of scalar tests,
the segment joining a minimum to a maximum on the test points sees all
the tested values. Tietze extension then supplies a single continuous
line-valued map preserving them. A countable dense family of such maps
suffices to meet open conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- The parameter space for each copy. -/
abbrev Plane := ℝ × ℝ

/-- Parametrization of the line through two points, possibly coincident. -/
def along (v w : Plane) (t : ℝ) : Plane := v + t • (w - v)

/-- A map taking values on one line. -/
def OnLine (u : Plane → Plane) : Prop :=
  ∃ v w : Plane, ∀ x, ∃ t, u x = along v w t

/-- Continuous maps of the plane with collinear images. -/
abbrev LineMap := ↥{u : C(Plane, Plane) | OnLine u}

private theorem zero_onLine : OnLine (fun _ ↦ 0) :=
  ⟨0, 0, fun _ ↦ ⟨0, by simp [along]⟩⟩

local instance : Nonempty LineMap := ⟨⟨⟨_, continuous_const⟩, zero_onLine⟩⟩

/-- A fixed countable family, to be indexed by the coloring. -/
def sample (n : ℕ) : LineMap := (exists_dense_seq LineMap).choose n

/-- A single member of the countable family meets any finitely many open
conditions jointly met by some line-valued continuous map. -/
theorem sample_hits {ι : Type} (s : Finset ι) (t : ι → Plane) (U : ι → Set Plane)
    (u : LineMap) (h : ∀ x ∈ s, IsOpen (U x) ∧ u.val (t x) ∈ U x) :
    ∃ n, ∀ x ∈ s, (sample n).val (t x) ∈ U x := by
  let V := fun x ↦ {v : LineMap | v.val (t x) ∈ U x}
  have ho : IsOpen (⋂ x ∈ s, V x) := by
    refine isOpen_biInter_finset fun x hx ↦ ?_
    exact (h x hx).1.preimage ((continuous_eval_const (t x)).comp continuous_subtypeVal)
  have hd : DenseRange sample := (exists_dense_seq LineMap).choose_spec
  obtain ⟨n, hn⟩ := hd.exists_mem_open ho
    ⟨u, mem_iInter₂.mpr fun x hx ↦ (h x hx).2⟩
  exact ⟨n, fun x hx ↦ mem_iInter₂.mp hn x hx⟩

/-- A continuous real function on the plane can be preserved at finitely
many points by precomposition with a map into a line. -/
theorem scalar_tests (f : Plane → ℝ) (hf : Continuous f) (s : Finset Plane) :
    ∃ u : LineMap, ∀ x ∈ s, f (u.val x) = f x := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact ⟨sample 0, by simp⟩
  obtain ⟨v, -, hv⟩ := s.exists_min_image f hs
  obtain ⟨w, -, hw⟩ := s.exists_max_image f hs
  have hc : Continuous (along v w) := by unfold along; fun_prop
  have h (x : s) : ∃ t, f (along v w t) = f x := by
    apply intermediate_value_univ (0 : ℝ) 1 (hf.comp hc)
    simp only [Function.comp_apply, along, zero_smul, add_zero, one_smul, add_sub_cancel]
    exact ⟨hv _ x.property, hw _ x.property⟩
  choose a ha using h
  have : DiscreteTopology s := isDiscrete_iff_discreteTopology.mp s.finite_toSet.isDiscrete
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq s.finite_toSet.isClosed
    (⟨a, continuous_of_discreteTopology⟩ : C(s, ℝ))
  refine ⟨⟨⟨along v w ∘ g, hc.comp g.continuous⟩, v, w, fun x ↦ ⟨g x, rfl⟩⟩,
    fun x hx ↦ ?_⟩
  have he : g x = a ⟨x, hx⟩ := ContinuousMap.congr_fun hg ⟨x, hx⟩
  change f (along v w (g x)) = f x
  rw [he]
  exact ha ⟨x, hx⟩

variable (c : Omega2 → Omega2 → ℕ)

/-- Coordinate `j` on the plane indexed by `i`. -/
def coord (i j : Omega2) : Plane → Plane :=
  if i = j then id else if i < j then (sample (c i j)).val else fun _ ↦ 0

theorem coord_self (i) : coord c i i = id := by simp [coord]

theorem coord_above {i j} (h : i < j) : coord c i j = (sample (c i j)).val := by
  simp [coord, h.ne, h]

theorem coord_below {i j} (h : j < i) : coord c i j = fun _ ↦ 0 := by
  simp [coord, h.ne', h.not_gt]

theorem coord_continuous (i j) : Continuous (coord c i j) := by
  rcases lt_trichotomy i j with h | rfl | h
  · rw [coord_above c h]
    exact (sample _).val.continuous
  · rw [coord_self]
    exact continuous_id
  · rw [coord_below c h]
    exact continuous_const

theorem coord_onLine {i j} (h : i ≠ j) : OnLine (coord c i j) := by
  rcases h.lt_or_gt with hh | hh
  · rw [coord_above c hh]
    exact (sample _).property
  · rw [coord_below c hh]
    exact zero_onLine

/-- Applying a coordinate map to a line-valued map still gives a line-valued map. -/
def composed (i j : Omega2) (u : LineMap) : LineMap := by
  refine ⟨⟨coord c i j ∘ u.val, (coord_continuous c i j).comp u.val.continuous⟩, ?_⟩
  change OnLine (coord c i j ∘ u.val)
  by_cases h : i = j
  · rw [h, coord_self]
    exact u.property
  · obtain ⟨v, w, he⟩ := coord_onLine c h
    exact ⟨v, w, fun t ↦ he (u.val t)⟩

/-- The union of the copies of the plane, with the subspace topology from the product. -/
def carrier : Set (Omega2 → Plane) :=
  {x | ∃ (i : Omega2) (t : Plane), ∀ j, x j = coord c i j t}

/-- The point parametrized by `t` on the `i`-th copy of the plane. -/
def point (i : Omega2) (t : Plane) : carrier c :=
  ⟨fun j ↦ coord c i j t, i, t, fun _ ↦ rfl⟩

theorem point_continuous (i) : Continuous (point c i) :=
  (continuous_pi fun j ↦ coord_continuous c i j).subtype_mk _

theorem point_exists (x : carrier c) : ∃ i t, point c i t = x := by
  obtain ⟨i, t, he⟩ := x.property
  exact ⟨i, t, Subtype.ext (funext fun j ↦ (he j).symm)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
