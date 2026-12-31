/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Weak selections determined by compact neighbourhoods

Two continuous weak selections can be joined on the topological sum by
giving a clopen set of cross comparisons. If each point belongs to a compact
set open for the selection topology, that topology is the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


/-- A continuous weak selection. -/
structure Pick (X : Type) [TopologicalSpace X] where
  /-- The selected point of each ordered pair. -/
  f : X × X → X
  /-- Continuity in the product topology. -/
  cont : Continuous f
  /-- Symmetry and selection. -/
  rule : IsWeakSelectionMap f

namespace Pick

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A piecewise choice across a clopen partition is continuous. -/
theorem continuous_cases (C : Set Z) [DecidablePred (· ∈ C)] (hc : IsClopen C)
    {a b : Z → X} (ha : Continuous a) (hb : Continuous b) :
    Continuous (fun z => if z ∈ C then a z else b z) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z ∈ C
  · refine ha.continuousAt.congr ?_
    filter_upwards [hc.2.mem_nhds hz] with w hw
    simp [hw]
  · refine hb.continuousAt.congr ?_
    filter_upwards [hc.1.isOpen_compl.mem_nhds hz] with w hw
    simp [show w ∉ C from hw]

/-- Compare across two summands by choosing the first side exactly on `C`. -/
def join (p : Pick X) (q : Pick Y) (C : Set (X × Y)) (hc : IsClopen C) : Pick (X ⊕ Y) := by
  classical
  let g (z : X × Y) : X ⊕ Y := if z ∈ C then inl z.1 else inr z.2
  have hg : Continuous g := continuous_cases C hc (continuous_inl.comp continuous_fst)
    (continuous_inr.comp continuous_snd)
  let f : (X ⊕ Y) × (X ⊕ Y) → X ⊕ Y := fun t =>
    Sum.elim
      (fun x => Sum.elim (fun y => inl (p.f (x, y))) (fun y => g (x, y)) t.2)
      (fun y => Sum.elim (fun x => g (x, y)) (fun x => inr (q.f (y, x))) t.2) t.1
  refine ⟨f, continuous_iff_continuousAt.mpr ?_, ?_, ?_⟩
  · rintro ⟨a | a, b | b⟩ <;>
      rw [ContinuousAt, nhds_prod_eq] <;>
      simp only [nhds_inl, nhds_inr, prod_map_map_eq, tendsto_map'_iff, ← nhds_prod_eq]
    · exact (continuous_inl.comp p.cont).tendsto (a, b)
    · exact hg.tendsto (a, b)
    · exact (hg.comp continuous_swap).tendsto (a, b)
    · exact (continuous_inr.comp q.cont).tendsto (a, b)
  · rintro (a | a) (b | b)
    · exact congrArg inl (p.rule.1 a b)
    · rfl
    · rfl
    · exact congrArg inr (q.rule.1 a b)
  · rintro (a | a) (b | b)
    · exact (p.rule.2 a b).imp (congrArg inl) (congrArg inl)
    · change g (a, b) = _ ∨ _
      by_cases h : (a, b) ∈ C <;> simp [f, g, h]
    · change g (b, a) = _ ∨ _
      by_cases h : (b, a) ∈ C <;> simp [f, g, h]
    · exact (q.rule.2 a b).imp (congrArg inr) (congrArg inr)

/-- The strict left ray at `y`. -/
def left (p : Pick X) (y : X) : Set X := {x | x ≠ y ∧ p.f (x, y) = x}

/-- The strict right ray at `y`. -/
def right (p : Pick X) (y : X) : Set X := {x | x ≠ y ∧ p.f (y, x) = y}

variable (p : Pick X) (q : Pick Y) (C : Set (X × Y)) (hc : IsClopen C)

/-- A cross section of `C` is a left ray restricted to the first summand. -/
theorem left_join (x : X) (y : Y) :
    inl x ∈ (p.join q C hc).left (inr y) ↔ (x, y) ∈ C := by
  classical
  by_cases h : (x, y) ∈ C <;> simp [left, join, h]

/-- A cross section of `C` is a right ray restricted to the second summand. -/
theorem right_join (x : X) (y : Y) :
    inr y ∈ (p.join q C hc).right (inl x) ↔ (x, y) ∈ C := by
  classical
  by_cases h : (x, y) ∈ C <;> simp [right, join, h]

/-- The strict rays are open for the selection topology. -/
theorem open_left (x : X) : IsOpen[selectionTopology p.f] (p.left x) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)

/-- The strict right rays are open for the selection topology. -/
theorem open_right (x : X) : IsOpen[selectionTopology p.f] (p.right x) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨x, rfl⟩)



/-- Closed equalizers give the complementary rays. -/
theorem coarser [T2Space X] : ‹TopologicalSpace X› ≤ selectionTopology p.f := by
  refine le_generateFrom fun S hS => ?_
  rcases hS with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · have h : p.left x = {y | p.f (y, x) = x}ᶜ := by
      ext y
      exact ⟨fun hy he => hy.1 (hy.2.symm.trans he),
        fun h => ⟨fun e => h (by rw [e]; exact (p.rule.2 x x).elim id id),
          (p.rule.2 _ _).resolve_right h⟩⟩
    rw [show {y | y ≠ x ∧ p.f (y, x) = y} = _ from h]
    exact (isClosed_eq (p.cont.comp (continuous_id.prodMk continuous_const))
      continuous_const).isOpen_compl
  · have h : p.right x = {y | p.f (x, y) = y}ᶜ := by
      ext y
      exact ⟨fun hy he => hy.1 (he.symm.trans hy.2),
        fun h => ⟨fun e => h (by rw [e]; exact (p.rule.2 x x).elim id id),
          (p.rule.2 _ _).resolve_right h⟩⟩
    rw [show {y | y ≠ x ∧ p.f (x, y) = x} = _ from h]
    exact (isClosed_eq (p.cont.comp (continuous_const.prodMk continuous_id))
      continuous_id).isOpen_compl

/-- Strict rays suffice for separation, even for a nontransitive selection. -/
theorem separated : @T2Space X (selectionTopology p.f) := by
  have sep (x y : X) (h : x ∈ p.left y) : ∃ U V, IsOpen[selectionTopology p.f] U ∧
      IsOpen[selectionTopology p.f] V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    by_cases hd : Disjoint (p.left y) (p.right x)
    · exact ⟨_, _, p.open_left _, p.open_right _, h, ⟨h.1.symm, h.2⟩, hd⟩
    obtain ⟨z, hz, hz'⟩ := not_disjoint_iff.mp hd
    refine ⟨_, _, p.open_left z, p.open_right z, ⟨hz'.1.symm, hz'.2⟩,
      ⟨hz.1.symm, hz.2⟩, disjoint_left.mpr fun w hw hw' => ?_⟩
    exact hw.1 (hw.2.symm.trans ((p.rule.1 w z).trans hw'.2))
  refine @T2Space.mk X (selectionTopology p.f) ?_
  intro x y hxy
  rcases p.rule.2 x y with e | e
  · exact sep x y ⟨hxy, e⟩
  obtain ⟨U, V, hu, hv, hy, hx, hd⟩ := sep y x ⟨hxy.symm, (p.rule.1 y x).trans e⟩
  exact ⟨V, U, hv, hu, hx, hy, hd.symm⟩

/-- A cover by compact sets open for a coarser Hausdorff topology makes it
the original topology. -/
theorem topology_eq {X : Type} {t u : TopologicalSpace X} (hle : t ≤ u) (hsep : @T2Space X u)
    (h : ∀ x : X, ∃ K, x ∈ K ∧ IsOpen[u] K ∧ @IsCompact X t K) : t = u := by
  apply le_antisymm hle
  intro U hU
  let _ := u
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨K, hxK, ho, hk⟩ := h x
  have hid : @Continuous X X t u id := continuous_id_iff_le.mpr hle
  have hclosed : IsClosed (K \ U) := by
    have hc : IsCompact (id '' (K \ U)) := by
      exact @IsCompact.image X X t u _ _ (@IsCompact.diff X t _ _ hk hU) hid
    simpa using hc.isClosed
  exact ⟨K \ (K \ U), by grind, ho.sdiff hclosed, hxK, fun h => h.2 hx⟩

/-- Criterion for proper continuity using a cover by compact sets open for
the selection topology. -/
theorem proper [T2Space X]
    (h : ∀ x : X, ∃ K, x ∈ K ∧ IsOpen[selectionTopology p.f] K ∧ IsCompact K) :
    HasProperlyContWeakSelection X := by
  refine ⟨p.f, p.rule, p.coarser, ?_⟩
  rw [← topology_eq p.coarser p.separated h]
  exact p.cont

end Pick

end TopologyByExample.OpenProblems.Resolved.BranchSelections
