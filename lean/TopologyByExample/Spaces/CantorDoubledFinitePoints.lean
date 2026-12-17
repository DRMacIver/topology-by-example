/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.NoetherianSpace

/-!
# A compact totally disconnected space that is not Baire

Let `C` be the Cantor space `ℕ → Bool` and `D ⊆ C` the countable set of indicator functions of
finite sets, which has no isolated points. The space `X` is `C` together with a second copy `D'`
of `D`. A set `U` is open when its trace on `D'` is open in `D` and every point `c ∈ U ∩ C` has a
neighbourhood `V` in `C` with `V ⊆ U` and only finitely many points of `D' ∩ V` outside `U`.

The projection `X → C` is continuous, and its fibres have at most two points, a point of `C` and
its copy in the open set `D'`, which are separated by the open sets `D'` and `X ∖ {d'}`. So `X` is
totally disconnected. `X` is compact: finitely many members of an open cover cover `C`, missing
only finitely many points of `D'`. Finally the open sets `X ∖ {d'}` (`d ∈ D`) are dense, since
the points of `D'` are not isolated, but their intersection `C` misses the nonempty open set
`D'`, so `X` is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorDoubledFinitePoints

/-- The Cantor space. -/
abbrev C := ℕ → Bool

/-- The indicator function of a finite set. -/
def ind (s : Finset ℕ) : C := fun n => decide (n ∈ s)

/-- The countable set of indicator functions of finite sets. -/
def D : Set C := range ind

/-- The carrier: the Cantor space with a second copy of `D`. -/
inductive Pt : Type
  /-- A point of the Cantor space. -/
  | base : C → Pt
  /-- A point of the copy of `D`. -/
  | dup : D → Pt

/-- The open sets of `Pt`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  IsOpen {d : D | Pt.dup d ∈ U} ∧
    ∀ c, Pt.base c ∈ U → ∃ V ∈ 𝓝 c, (∀ y ∈ V, Pt.base y ∈ U) ∧
      {d : D | (d : C) ∈ V ∧ Pt.dup d ∉ U}.Finite

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨by simp, fun c _ => ⟨univ, univ_mem, fun _ _ => mem_univ _, by simp⟩⟩
  isOpen_inter U W hU hW := by
    refine ⟨hU.1.inter hW.1, fun c hc => ?_⟩
    obtain ⟨V₁, hV₁, hV₁U, hF₁⟩ := hU.2 c hc.1
    obtain ⟨V₂, hV₂, hV₂W, hF₂⟩ := hW.2 c hc.2
    refine ⟨V₁ ∩ V₂, inter_mem hV₁ hV₂, fun y hy => ⟨hV₁U y hy.1, hV₂W y hy.2⟩,
      (hF₁.union hF₂).subset fun d hd => ?_⟩
    by_cases h : Pt.dup d ∈ U
    · exact Or.inr ⟨hd.1.2, fun h' => hd.2 ⟨h, h'⟩⟩
    · exact Or.inl ⟨hd.1.1, h⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, fun c hc => ?_⟩
    · have : {d : D | Pt.dup d ∈ ⋃₀ F} = ⋃ U ∈ F, {d : D | Pt.dup d ∈ U} := by
        ext d; simp
      rw [this]
      exact isOpen_biUnion fun U hU => (hF U hU).1
    · obtain ⟨U, hUF, hcU⟩ := mem_sUnion.1 hc
      obtain ⟨V, hV, hVU, hfin⟩ := (hF U hUF).2 c hcU
      exact ⟨V, hV, fun y hy => mem_sUnion.2 ⟨U, hUF, hVU y hy⟩,
        hfin.subset fun d hd => ⟨hd.1, fun h => hd.2 (mem_sUnion.2 ⟨U, hUF, h⟩)⟩⟩

/-- Unfolding the open sets. -/
theorem isOpen_iff (U : Set Pt) : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The projection to the Cantor space. -/
def proj : Pt → C
  | .base c => c
  | .dup d => d

/-- The projection is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine continuous_def.2 fun W hW => ⟨?_, fun c hc => ⟨W, hW.mem_nhds hc, fun y hy => hy, ?_⟩⟩
  · exact continuous_subtypeVal.isOpen_preimage W hW
  · exact (finite_empty).subset fun d hd => hd.2 hd.1

/-- The copy of `D` is open. -/
theorem isOpen_range_dup : IsOpen (range Pt.dup) :=
  ⟨by simp, fun c hc => by obtain ⟨d, hd⟩ := hc; cases hd⟩

/-- Removing one point of the copy of `D` leaves an open set. -/
theorem isOpen_compl_dup (d : D) : IsOpen ({Pt.dup d}ᶜ : Set Pt) := by
  refine ⟨?_, fun c _ => ⟨univ, univ_mem, fun _ _ => by simp, ?_⟩⟩
  · have : {e : D | Pt.dup e ∈ ({Pt.dup d}ᶜ : Set Pt)} = {d}ᶜ := by
      ext e; simp
    rw [this]
    exact isOpen_compl_singleton
  · exact (finite_singleton d).subset fun e he => by simpa using he.2

/-- The continuity of the inclusion of the copy of `D`. -/
theorem continuous_dup : Continuous Pt.dup :=
  continuous_def.2 fun _ hU => hU.1

/-- No point of `D` is isolated. -/
theorem not_isOpen_singleton (d : D) : ¬ IsOpen ({d} : Set D) := by
  intro h
  obtain ⟨_, s, rfl⟩ := d
  let K := s.sup id + 1
  have hK : ∀ m, m + K ∉ s := fun m hm => by
    have := Finset.le_sup (f := id) hm
    simp only [id] at this
    omega
  let u : ℕ → D := fun m => ⟨ind (insert (m + K) s), mem_range_self _⟩
  have hu : Tendsto u atTop (𝓝 ⟨ind s, mem_range_self _⟩) := by
    refine tendsto_subtype_rng.2 (tendsto_pi_nhds.2 fun n => ?_)
    refine tendsto_const_nhds.congr' ((eventually_gt_atTop n).mono fun m hm => ?_)
    have hne : n ≠ m + K := by omega
    simp [u, ind, Finset.mem_insert, hne]
  obtain ⟨m, hm⟩ := (hu.eventually (h.mem_nhds rfl)).exists
  have h1 := congrFun (congrArg Subtype.val hm) (m + K)
  simp [u, ind, hK m] at h1

/-- The space is compact. -/
theorem compactSpace : CompactSpace Pt := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_⟩
  have hbase : ∀ c, ∃ i, Pt.base c ∈ U i := fun c => mem_iUnion.1 (hcov (mem_univ _))
  have hdup : ∀ d, ∃ i, Pt.dup d ∈ U i := fun d => mem_iUnion.1 (hcov (mem_univ _))
  choose i hi using hbase
  choose j hj using hdup
  have hV : ∀ c, ∃ V ∈ 𝓝 c, (∀ y ∈ V, Pt.base y ∈ U (i c)) ∧
      {d : D | (d : C) ∈ V ∧ Pt.dup d ∉ U (i c)}.Finite := fun c => (hUo (i c)).2 c (hi c)
  choose V hVn hVU hVfin using hV
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover V fun c _ => hVn c
  have hE : (⋃ c ∈ t, {d : D | (d : C) ∈ V c ∧ Pt.dup d ∉ U (i c)}).Finite :=
    t.finite_toSet.biUnion fun c _ => hVfin c
  classical
  refine ⟨t.image i ∪ hE.toFinset.image j, fun x _ => ?_⟩
  cases x with
  | base y =>
    obtain ⟨c, hct, hyc⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    exact mem_iUnion₂.2 ⟨i c, Finset.mem_union_left _ (Finset.mem_image_of_mem i hct),
      hVU c y hyc⟩
  | dup d =>
    obtain ⟨c, hct, hdc⟩ := mem_iUnion₂.1 (ht (mem_univ (d : C)))
    by_cases h : Pt.dup d ∈ U (i c)
    · exact mem_iUnion₂.2 ⟨i c, Finset.mem_union_left _ (Finset.mem_image_of_mem i hct), h⟩
    · refine mem_iUnion₂.2 ⟨j d, Finset.mem_union_right _ (Finset.mem_image_of_mem j ?_), hj d⟩
      exact hE.mem_toFinset.2 (mem_iUnion₂.2 ⟨c, hct, hdc, h⟩)

/-- The space is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace Pt := by
  refine ⟨fun S _ hS x hx y hy => ?_⟩
  have hsub := (hS.image proj continuous_proj.continuousOn).subsingleton
  have hxy : proj x = proj y := hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  -- A point of `C` and a point of `D'` in `S` with the same projection give a contradiction.
  have key : ∀ a d, Pt.base a ∈ S → Pt.dup d ∈ S → (a = d) → False := by
    intro a d ha hd had
    obtain ⟨z, hzS, hzu, hzv⟩ := hS _ _ (isOpen_compl_dup d) isOpen_range_dup
      (fun w _ => by
        by_cases h : w = Pt.dup d
        · exact Or.inr ⟨d, h.symm⟩
        · exact Or.inl h)
      ⟨Pt.base a, ha, by simp⟩ ⟨Pt.dup d, hd, d, rfl⟩
    obtain ⟨e, rfl⟩ := hzv
    have h1 : proj (Pt.dup e) = proj (Pt.base a) :=
      hsub (mem_image_of_mem _ hzS) (mem_image_of_mem _ ha)
    simp only [proj] at h1
    exact hzu (by rw [show e = d from Subtype.ext (h1.trans had)]; rfl)
  cases x with
  | base a =>
    cases y with
    | base b => simpa [proj] using hxy
    | dup d => exact (key a d hx hy hxy).elim
  | dup d =>
    cases y with
    | base b => exact (key b d hy hx hxy.symm).elim
    | dup e => simpa [proj, Subtype.ext_iff] using hxy

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Pt := by
  intro _
  have : Countable D := (countable_range ind).to_subtype
  have hd : Dense (⋂ d : D, ({Pt.dup d}ᶜ : Set Pt)) := by
    refine dense_iInter_of_isOpen isOpen_compl_dup fun d => ?_
    refine dense_compl_singleton_iff_not_open.2 fun h => not_isOpen_singleton d ?_
    have : {e : D | Pt.dup e ∈ ({Pt.dup d} : Set Pt)} = {d} := by
      ext e; simp
    rw [← this]
    exact h.1
  obtain ⟨z, hz2, hz1⟩ := hd.inter_open_nonempty _ isOpen_range_dup
    ⟨Pt.dup ⟨ind ∅, mem_range_self _⟩, mem_range_self _⟩
  obtain ⟨e, rfl⟩ := hz2
  exact mem_iInter.1 hz1 e rfl

end TopologyByExample.CantorDoubledFinitePoints
