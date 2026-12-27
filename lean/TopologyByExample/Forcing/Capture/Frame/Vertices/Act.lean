/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Plan

/-!
# Acting on the localization schedule

A valid localization job at a stage asks for a refinement satisfying finite
cover requirements in all the coordinates. The witnesses are recorded by the
existence of the required tuple in the enlarged forest.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K J' l p γ D α : ZFSet.{u}}

/-- Internal code of one job. -/
def jobCode (l p γ D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair l p) (ZFSet.pair γ D)

/-- Codes determine all four parameters. -/
theorem jobCode_inj {l' p' γ' D' : ZFSet.{u}}
    (he : jobCode l p γ D = jobCode l' p' γ' D') :
    l = l' ∧ p = p' ∧ γ = γ' ∧ D = D' := by
  obtain ⟨e, e'⟩ := ZFSet.pair_inj.mp he
  exact ⟨(ZFSet.pair_inj.mp e).1, (ZFSet.pair_inj.mp e).2, ZFSet.pair_inj.mp e'⟩

private theorem definable_cover : Definable3 V fun l p A ↦ l ∈ ZFSet.omega ∧ Covers V l p A := by
  have hs := sacksP_mem (M := V)
  have hd : Definable3 V fun l p A ↦ l ∈ ZFSet.omega ∧
      ∀ r ∈ V, ZFSet.IsFunc l (sacksP V) r → Below l r p →
        ∃ d ∈ A, ∀ i ∈ l, Cuts (apply r i) (apply d i) := by
    zfdef [definable_below, definable_cuts, def_app, app_mem]
  exact hd.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, fun _ hr ↦ h.2 _ (func_mem h.1 hs hr) hr⟩,
    fun h ↦ ⟨h.1, fun _ _ hr ↦ h.2 _ hr⟩⟩

namespace Plan

variable (b : Plan V)

/-- The job is scheduled now and its hypotheses hold in the current order. -/
def Due (α J l p γ D : ZFSet.{u}) : Prop :=
  b.job.At α (jobCode l p γ D) ∧ ZFSet.IsFunc l J p ∧ Growing γ ∧
    ∀ j ∈ ZFSet.omega.{u}, l ∈ ZFSet.omega ∧ Predense J l (apply D j)

/-- A job has been performed if the output order contains a suitable tuple. -/
def Acted (α J J' : ZFSet.{u}) : Prop :=
  ∀ l ∈ ZFSet.omega.{u}, ∀ p ∈ V, ∀ γ ∈ V, ∀ D ∈ V, b.Due α J l p γ D →
    ∃ r ∈ V, ZFSet.IsFunc l J' r ∧ Below l r p ∧ Localized V l γ D r

/-- The job specification is definable uniformly in the arity and parameters. -/
theorem definable_acted : Definable3 V b.Acted := by
  have h : Definable3 V fun α J J' ↦
      ∀ l ∈ ZFSet.omega.{u}, ∀ p ∈ V, ∀ γ ∈ V, ∀ D ∈ V, b.Due α J l p γ D →
        ∃ r ∈ V, ZFSet.IsFunc l J' r ∧ Below l r p ∧
          ∀ j ∈ ZFSet.omega.{u}, ∃ A ∈ V, A ⊆ apply D j ∧ HasInjectionIn V A (apply γ j) ∧
            (l ∈ ZFSet.omega ∧ Covers V l r A) := by
    unfold Due jobCode
    zfdef [b.job.definable_at jobs_mem, definable_growing, definable_predense, def_app,
      app_mem, definable_below, definable_hasInjectionIn, definable_cover]
  refine h.of_iff fun _ _ ↦ ⟨fun h l hl p hp γ hg D hd he ↦ ?_,
    fun h l hl p hp γ hg D hd he ↦ ?_⟩
  · obtain ⟨r, hr, hrf, hle, h⟩ := h l hl p hp γ hg D hd he
    refine ⟨r, hr, hrf, hle, fun j hj ↦ ?_⟩
    obtain ⟨A, ha, hsub, hi, -, h⟩ := h j hj
    exact ⟨_, ha, hsub, hi, h⟩
  obtain ⟨r, hr, hrf, hle, h⟩ := h l hl p hp γ hg D hd he
  refine ⟨r, hr, hrf, hle, fun j hj ↦ ?_⟩
  obtain ⟨A, ha, hsub, hi, h⟩ := h j hj
  exact ⟨_, ha, hsub, hi, hl, h⟩

/-- One application of fusion suffices to handle every job at a given stage. -/
theorem act (α : ZFSet.{u}) (hJ : Forest V J) (hc : IsCountableIn V J) (hk : K ∈ V)
    (hck : IsCountableIn V K) (hs : Seals V J K) :
    ∃ J', Forest V J' ∧ IsCountableIn V J' ∧ J ⊆ J' ∧ Seals V J' K ∧ b.Acted α J J' := by
  by_cases h : ∃ l ∈ ZFSet.omega.{u}, ∃ p ∈ V, ∃ γ ∈ V, ∃ D ∈ V, b.Due α J l p γ D
  · obtain ⟨l, hl, p, -, γ, hg, D, hd, h⟩ := h
    obtain ⟨J', hJ', hc', hsub, hs', r, hr, hle, hloc⟩ := extend hJ hc hk hck hs hl
      h.2.1 hg h.2.2.1 hd fun _ hj ↦ (h.2.2.2 _ hj).2
    refine ⟨J', hJ', hc', hsub, hs', fun l' _ p' _ γ' _ D' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl, rfl, rfl⟩ := jobCode_inj (b.job.unique h.1 he.1)
    exact ⟨_, func_mem hl hJ'.mem hr, hr, hle, hloc⟩
  exact ⟨_, hJ, hc, fun _ h ↦ h, hs, fun _ hl _ hp _ hg _ hd he ↦
    (h ⟨_, hl, _, hp, _, hg, _, hd, he⟩).elim⟩

end Plan

end TopologyByExample.Forcing.CaptureVertices
