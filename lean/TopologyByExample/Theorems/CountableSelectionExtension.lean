/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsSection
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Relative selection extension on a countable space

A neighbourhood basis relative to nearby values of a multifunction suffices
for extending continuous selections. The first countable case is Theorem 1.1
of E. Michael, Continuous selections and countable sets, Fund. Math. 111 (1981).

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.CountableSelection

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {F : Y → Set X}

/-- The projection of a lower hemicontinuous multifunction's graph is open. -/
theorem isOpenMap_graph (h : LowerHemicontinuous F) :
    IsOpenMap (fun z : {p : Y × X // p.2 ∈ F p.1} ↦ z.val.1) := by
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨W, hw, hsub⟩ := (mem_nhds_subtype
    {p : Y × X | p.2 ∈ F p.1} z U).mp (hu.mem_nhds hz)
  rw [nhds_prod_eq] at hw
  obtain ⟨V, hv, B, hb, hprod⟩ := mem_prod_iff.mp hw
  obtain ⟨A, ha, hao, hza⟩ := mem_nhds_iff.mp hb
  have ho := lowerHemicontinuous_iff_isOpen_inter_nonempty.mp h A hao
  have hz' := ho.mem_nhds (show z.val.1 ∈ {y | (F y ∩ A).Nonempty} from
    ⟨z.val.2, z.property, hza⟩)
  refine mem_of_superset (inter_mem hv hz') ?_
  rintro y ⟨hy, x, hx, hxa⟩
  exact ⟨⟨(y, x), hx⟩, hsub (show (y, x) ∈ W from hprod ⟨hy, ha hxa⟩), rfl⟩

/-- A countable base modulo nearby values suffices for selection extension. -/
theorem extend [T1Space Y] [ZeroDimensionalSpace Y] [Countable Y]
    (h : LowerHemicontinuous F) (hne : ∀ y, (F y).Nonempty)
    (base : ∀ y, ∀ x ∈ F y, ∃ B : ℕ → Set X, (∀ i, B i ∈ 𝓝 x) ∧
      ∀ W ∈ 𝓝 x, ∃ i, ∀ᶠ z in 𝓝 y, B i ∩ F z ⊆ W)
    {E : Set Y} (hE : IsClosed E) (p : C(E, X)) (hp : ∀ y : E, p y ∈ F y) :
    ∃ s : C(Y, X), (∀ y, s y ∈ F y) ∧ ∀ y : E, s y = p y := by
  classical
  let A := {u : Y × X | u.2 ∈ F u.1}
  let q : A → Y := fun z ↦ z.val.1
  let r : A → X := fun z ↦ z.val.2
  have cr : Continuous r := continuous_subtypeVal.snd
  choose t ht using hne
  have hs : Surjective q := fun y ↦ ⟨⟨(y, t y), ht y⟩, rfl⟩
  let a : E → A := fun y ↦ ⟨(y.val, p y), hp y⟩
  let b : Y → A := fun y ↦ if hy : y ∈ E then a ⟨y, hy⟩ else ⟨(y, t y), ht y⟩
  have hb (y : E) : b y = a y := dite_eq_left y.property
  have cb : ContinuousOn b E := by
    rw [continuousOn_iff_continuous_domRestrict, show E.domRestrict b = a from funext hb]
    exact (continuous_subtypeVal.prodMk p.continuous).subtype_mk _
  have hq (y) (hy : y ∈ E) : q (b y) = y := by rw [hb ⟨y, hy⟩]
  suffices ∃ s : C(Y, A), (∀ y, q (s y) = y) ∧ EqOn s b E by
    obtain ⟨s, hqs, hsb⟩ := this
    refine ⟨⟨r ∘ s, cr.comp s.continuous⟩, fun y ↦ ?_, fun y ↦ ?_⟩
    · have hy : r (s y) ∈ F (q (s y)) := (s y).property
      rw [hqs] at hy
      exact hy
    · change r (s y) = p y
      rw [hsb y.property, hb]
  refine DispersionCosets.extend_section (isOpenMap_graph h) hs ?_ hE cb hq
  intro a
  obtain ⟨B, hB, hW⟩ := base (q a) (r a) a.property
  refine ⟨fun i ↦ r ⁻¹' B i, fun i ↦ cr.continuousAt.preimage_mem_nhds (hB i), ?_⟩
  intro W hw
  obtain ⟨U, hu, hus⟩ := (mem_nhds_subtype _ _ _).mp hw
  rw [nhds_prod_eq] at hu
  obtain ⟨V, hv, T, ht, hp⟩ := mem_prod_iff.mp hu
  obtain ⟨i, hi⟩ := hW T ht
  exact ⟨i, V ∩ {z | B i ∩ F z ⊆ T}, inter_mem hv hi,
    fun z hz ↦ hus (show z.val ∈ U from hp ⟨hz.2.1, hz.2.2 ⟨hz.1, z.property⟩⟩)⟩

/-- Michael's selection extension theorem for countable regular T₁ domains. -/
theorem michael [T3Space Y] [Countable Y] [FirstCountableTopology X]
    (h : LowerHemicontinuous F) (hne : ∀ y, (F y).Nonempty)
    {E : Set Y} (hE : IsClosed E) (p : C(E, X)) (hp : ∀ y : E, p y ∈ F y) :
    ∃ s : C(Y, X), (∀ y, s y ∈ F y) ∧ ∀ y : E, s y = p y := by
  refine extend h hne ?_ hE p hp
  intro y x _
  obtain ⟨B, hB, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨B, fun i ↦ (hB i).2.mem_nhds (hB i).1, fun W hw ↦ ?_⟩
  obtain ⟨i, hi⟩ := hb.mem_iff.mp hw
  exact ⟨i, Eventually.of_forall fun _ ↦ inter_subset_left.trans hi⟩

end TopologyByExample.CountableSelection
