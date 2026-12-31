/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Card

/-!
# The topology of triangular rows

Use the topology of agreement on finitely many bits. The column test detects
membership of a label in the finite row index, giving separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Triangle

open ZFSet

open CoverRows (Points label label_mem label_surj label_inj line EqOn prm)

open scoped Cardinal

variable {L W m b : ZFSet.{0}}

/-- The topology of finite observations on the rows. -/
@[instance_reducible] def cube (L m : ZFSet.{0}) : TopologicalSpace (Points (rows L)) where
  IsOpen U := ∀ x ∈ U, ∃ s ∈ rows (bits L),
    ∀ y, EqOn s (line m (label y)) (line m (label x)) → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨_, empty_mem_finSubsetsIn (Set.mem_univ _),
    fun _ _ ↦ Set.mem_univ _⟩
  isOpen_inter := by
    intro U W hU hW x hx
    obtain ⟨s, hs, h⟩ := hU x hx.1
    obtain ⟨t, ht, k⟩ := hW x hx.2
    exact ⟨_, union_mem_finSubsetsIn (Set.mem_univ _) hs ht, fun y he ↦
      ⟨h _ (he.mono (fun _ hi ↦ mem_union.mpr (.inl hi))),
        k _ (he.mono (fun _ hi ↦ mem_union.mpr (.inr hi)))⟩⟩
  isOpen_sUnion := by
    intro U hU x hx
    obtain ⟨W, hW, hx⟩ := Set.mem_sUnion.mp hx
    obtain ⟨s, hs, h⟩ := hU W hW x hx
    exact ⟨s, hs, fun y he ↦ Set.mem_sUnion.mpr ⟨W, hW, h _ he⟩⟩

/-- The bit b is one. -/
def basic (L m b : ZFSet.{0}) := {x : Points (rows L) | b ∈ line m (label x)}

theorem basic_open (m : ZFSet.{0}) (hb : b ∈ bits L) :
    @IsOpen _ (cube L m) (basic L m b) :=
  fun _ hx ↦ ⟨_, singleton_mem_finSubsetsIn (Set.mem_univ _) hb,
    fun _ he ↦ (he b (mem_singleton.mpr rfl)).mpr hx⟩

theorem regular (L m : ZFSet.{0}) : @RegularSpace _ (cube L m) := by
  let _ := cube L m
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hx ↦ ?_
  obtain ⟨W, hw, ho, he⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, hs, h⟩ := ho _ he
  let C := {y : Points (rows L) | EqOn s (line m (label y)) (line m (label x))}
  have hc : IsOpen C := fun _ (hy : EqOn _ _ _) ↦
    ⟨s, hs, fun _ hz ↦ hz.trans hy⟩
  have hc' : IsOpen Cᶜ := fun _ hy ↦ ⟨s, hs, fun _ hz h' ↦ hy (hz.symm.trans h')⟩
  exact ⟨C, hc.mem_nhds (CoverRows.EqOn.refl _ _), isOpen_compl_iff.mp hc',
    fun y hy ↦ hw (h y hy)⟩

/-- The columns indicate which labels are absent. -/
def Detects (L W m : ZFSet.{0}) : Prop :=
  ∀ s ∈ rows L, ∀ j ∈ L, ((∃ i ∈ W, pair j i ∈ line m s) ↔ j ∉ s)

theorem Detects.t1 (h : Detects L W m) (hw : W ⊆ L) : @T1Space _ (cube L m) := by
  let _ := cube L m
  constructor
  intro x
  refine isOpen_compl_iff.mp fun y hy ↦ ?_
  have hne : label x ≠ label y := fun e ↦ hy (Set.mem_singleton_iff.mpr (label_inj e.symm))
  have he : ∃ b ∈ bits L, ¬ (b ∈ line m (label x) ↔ b ∈ line m (label y)) := by
    by_contra! e
    refine hne (ZFSet.ext fun j ↦ ?_)
    by_cases hj : j ∈ L
    case neg =>
      have hh (x : Points (rows L)) : j ∉ label x :=
        fun hv ↦ hj (subset_of_mem_finSubsetsIn (Set.mem_univ _) (label_mem x) hv)
      exact iff_of_false (hh _) (hh _)
    rw [← not_iff_not, ← h _ (label_mem x) _ hj, ← h _ (label_mem y) _ hj]
    exact exists_congr fun _ ↦ and_congr_right fun hi ↦ e _
      (pair_mem_prod.mpr ⟨hj, hw hi⟩)
  obtain ⟨b, hb, he'⟩ := he
  refine ⟨_, singleton_mem_finSubsetsIn (Set.mem_univ _) hb, fun z hz he ↦ ?_⟩
  obtain rfl := Set.mem_singleton_iff.mp he
  exact he' (hz _ (mem_singleton.mpr rfl))

end TopologyByExample.Forcing.Triangle
