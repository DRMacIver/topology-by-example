/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Hull
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Localize
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Requests
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Separate

/-!
# Extending a forest while preserving seals

Adjoin all coordinates of a fusion tuple and close under cylinders and finite unions.
Every condition in the enlarged order contains a cylinder from the old order or a
cylinder of one new tree. Separate the new coordinates before applying preservation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K J' l p D γ : ZFSet.{u}}

/-- The range of a function on a countable domain is countable. -/
theorem countable_range {I B f : ZFSet.{u}} (hi : I ∈ V) (hc : IsCountableIn V I)
    (hf : f ∈ V) (h : ZFSet.IsFunc I B f) : IsCountableIn V (ran f) :=
  hasInjectionIn_trans (ran_mem hf) hi omega_mem (hasInjectionIn_ran_of_func hi hf h) hc

/-- A finite ordinal is countable. -/
theorem countable_index (hl : l ∈ ZFSet.omega) : IsCountableIn V l :=
  isCountableIn_of_subset (trans omega_mem hl) omega_mem
    (fun _ h ↦ isOrdinal_omega.isTransitive.mem_trans h hl) isCountableIn_omega

private theorem assign_tree (hJ : Forest V J) (hJ' : Forest V J')
    (hl : l ∈ ZFSet.omega) (hp : ZFSet.IsFunc l (sacksP V) p)
    (hb : J ∪ ran p ⊆ J') (h : ∀ T ∈ J', ∃ R ∈ J ∪ ran p, Cuts R T)
    {S : ZFSet.{u}} (hs : S ∈ J') :
    ∃ y ∈ J, ∃ v ∈ ZFSet.omega.{u}, ∃ T ∈ J', T ⊆ S ∧ (v ∉ l → y ⊆ S) ∧
      (v ∈ l → T ⊆ apply p v) := by
  obtain ⟨R, hr, t, ht, h⟩ := h _ hs
  have hc := hJ'.cone _ (hb hr) _ ht
  rcases ZFSet.mem_union.mp hr with hr | hr
  · exact ⟨_, hJ.cone _ hr _ ht, _, hl, _, hc, h, fun _ ↦ h,
      fun he ↦ (ZFSet.mem_irrefl _ he).elim⟩
  obtain ⟨v, hv⟩ := mem_ran.mp hr
  have hi := (ZFSet.pair_mem_prod.mp (hp.1 hv)).1
  refine ⟨_, hJ.full, v, isOrdinal_omega.isTransitive.mem_trans hi hl,
    _, hc, h, fun he ↦ (he hi).elim, fun _ ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hp) hv]
  exact laverSubtree_subset _ _

/-- The mixed requirements suffice for predensity after taking the hull. -/
theorem Protected.seals (h : Protected V J K l p) (hJ : Forest V J) (hs : Seals V J K)
    (hl : l ∈ ZFSet.omega) (hp : ZFSet.IsFunc l (sacksP V) p) (hJ' : Forest V J')
    (hb : J ∪ ran p ⊆ J') (hc : ∀ T ∈ J', ∃ R ∈ J ∪ ran p, Cuts R T) :
    Seals V J' K := by
  have hj : J ⊆ J' := fun _ ht ↦ hb (ZFSet.mem_union.mpr (.inl ht))
  intro z hz
  obtain ⟨m, hm, D, hd, rfl, hD⟩ := hs _ hz
  refine ⟨m, hm, D, hd, rfl, fun d h ↦ enlarge (hD.1 d h) hj, fun s hsf ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  choose y hy a ha T hT hsub hrest using fun i : Fin m ↦
    assign_tree hJ hJ' hl hp hb hc (apply_mem_codomain hsf (index_mem i))
  obtain ⟨r, hr, hrT, n, hn, hsep⟩ := hJ'.separate_tuple (tuple_func hT)
  have hfit : Fits l (zfNat m) n (zfFinSeq m a) p r := by
    intro i hi hnew
    refine ⟨?_, fun _ hj he _ ↦ hsep _ hi _ hj he⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [tuple_apply] at hnew ⊢
    have e := hrT _ hi
    rw [tuple_apply] at e
    exact fun _ hx ↦ (hrest i).2 hnew (e hx)
  obtain ⟨d, hd, hserv⟩ := h _ _ hz _ (tuple_func hy) _
    (mem_finSeqs.mpr ⟨_, hm, tuple_func ha⟩) _ hn _ (func_mem hm hJ'.mem hr)
    (enlarge hr hJ'.sub) hfit
  refine ⟨d, hd, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  have e := hrT _ hi
  have h' := hserv _ hi
  simp only [tuple_apply] at e h'
  by_cases hnew : a i ∈ l
  · exact ((h'.2 hnew).common hJ' (apply_mem_codomain hr hi)).of_sub
      fun _ hx ↦ hsub i (e hx)
  exact ((h'.1 hnew).mono hj).of_sub ((hrest i).1 hnew)

/-- Localize one sequence below one tuple while preserving every earlier seal. -/
theorem extend (hJ : Forest V J) (hc : IsCountableIn V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K)
    (hl : l ∈ ZFSet.omega) (hp : ZFSet.IsFunc l J p)
    (hγ : γ ∈ V) (hg : Growing γ) (hd : D ∈ V)
    (h : ∀ j ∈ ZFSet.omega.{u}, Predense J l (apply D j)) :
    ∃ J', Forest V J' ∧ IsCountableIn V J' ∧ J ⊆ J' ∧ Seals V J' K ∧
      ∃ r, ZFSet.IsFunc l J' r ∧ Below l r p ∧ Localized V l γ D r := by
  obtain ⟨R, hr, hR⟩ := preservation_demand hJ hc hk hck hs hl
  obtain ⟨S, ht, hS⟩ := localization_demand hJ hl hγ hg hd h
  obtain ⟨r, hrf, hle, hh⟩ := (hr.and hJ ht).fusion hJ hl hp
  have hrv := func_mem hl sacksP_mem hrf
  have hcr := countable_range (trans omega_mem hl) (countable_index hl) hrv hrf
  have hsub : J ∪ ran r ⊆ sacksP V := by
    intro T ht
    rcases ZFSet.mem_union.mp ht with ht | ht
    · exact hJ.sub ht
    obtain ⟨i, hi⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hrf.1 hi)).2
  obtain ⟨J', hJ', hc', hb, hh'⟩ := exists_hull (union_mem hJ.mem (ran_mem hrv))
    (isCountableIn_union hJ.mem (ran_mem hrv) hc hcr) hsub
    (ZFSet.mem_union.mpr (.inl hJ.full))
  exact ⟨_, hJ', hc', fun _ ht ↦ hb (ZFSet.mem_union.mpr (.inl ht)),
    (hR _ fun _ hn ↦ (hh _ hn).1).seals hJ hs hl hrf hJ' hb hh', r,
    codomain hrf (fun _ hi ↦ hb (ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_, graph hrf hi⟩)))),
    hle, hS _ fun _ hn ↦ (hh _ hn).2⟩

end TopologyByExample.Forcing.CaptureVertices
