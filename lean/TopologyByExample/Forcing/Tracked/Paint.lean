/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Sparse.Trim
public import TopologyByExample.Forcing.Tracked.Colour
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Colouring off a single active node

Near the node we prescribe colours along all earlier tracks. Their closures
on the punctured projection are disjoint, and all the points of previously
guessed terminal sets avoid them. By shrinking the prescribed sets we
can split one sparse set of branches at the same time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a g C s x y i D : ZFSet.{u}}

/-- All finite colours occur arbitrarily near the node if the set adheres there. -/
def DistributesAt (B s D f : ZFSet.{u}) : Prop :=
  (∀ A ∈ B, s ∈ A → ∃ y ∈ D, y ∈ A) →
    ∀ A ∈ B, s ∈ A → ∀ i ∈ ZFSet.omega, ∃ y ∈ D, y ∈ A ∧ apply f y = i

/-- The colour of each path on the punctured projection, with no constraint
on the colour assigned on the exceptional fibre itself. -/
def Paints (V : Set ZFSet.{u}) [TransitiveModel V] (g a B s f : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths V, restrict x a ≠ s →
    ∃ A ∈ B, x ∈ A ∧ ∀ y ∈ A, apply f y = apply f x) ∧
  (∀ i ∈ ZFSet.omega, ∃ A ∈ B, s ∈ A ∧
    ∀ x ∈ paths V, Wing V a s i x → x ∈ A → apply f x = i) ∧
  (∀ c ∈ insert a a, (∀ A ∈ B, s ∈ A → ∃ y ∈ apply g c, y ∈ A) →
    ∀ A ∈ B, s ∈ A → ∀ i ∈ ZFSet.omega, ∃ y ∈ apply g c, y ∈ A ∧ apply f y = i)

private theorem guessed_sets (hg : Guesses V g) (ha : a ∈ aleph1In V) :
    ∃ L ∈ V, IsCountableIn V L ∧ ∀ D, D ∈ L ↔ ∃ c ∈ insert a a, D = apply g c := by
  have hb := isLimitOrdinal_aleph1In.2.2 a ha
  have hm := trans aleph1In_mem hb
  have hf := isFunc_restrict_of_subset hg.fn (isOrdinal_aleph1In.subset_of_mem hb)
  have hr := restrict_mem hg.mem hm
  refine ⟨_, ran_mem hr, isCountableIn_ran hm (isCountableIn_of_mem_aleph1In hb) hr hf, ?_⟩
  intro D
  rw [mem_ran_iff (isFunction_of_isFunc hf), dom_eq_of_isFunc hf]
  refine exists_congr fun c ↦ and_congr_right fun hc ↦ ?_
  rw [apply_restrict (isFunction_of_isFunc hg.fn) (by
    rw [dom_eq_of_isFunc hg.fn]
    exact mem_aleph1_trans hc hb) hc]

theorem exists_paint_with (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a)
    (hD : D ∈ V) (hd : D ⊆ nodes V a) (hsp : Sparse V D) :
    ∃ f ∈ V, ZFSet.IsFunc (paths V) ZFSet.omega f ∧ Paints V g a (base V H a) s f ∧
      DistributesAt (base V H a) s (D \ {s}) f := by
  have ha' := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In.mem ha
  have hs' := mem_paths.mpr (nodes_path hs)
  obtain ⟨C, hc, he⟩ := exists_trimmed ha h hs hD hsp
  obtain ⟨L, hm, hcL, hL⟩ := guessed_sets hg ha
  have hdiff (x) (hx : x ∈ paths V) :
      (∃ B ∈ base V H a, s ∈ B ∧ x ∉ B) ↔ restrict x a ≠ s := by
    constructor
    · rintro ⟨B, hB, hsB, hn⟩ hd
      exact hn (h.agree ha' ho hs' hx ((nodes_full hs).trans hd.symm) hB hsB)
    · intro hn
      exact h.separate ha' ho hs' hx (by rw [nodes_full hs]; exact hn.symm)
  have hreach (x) (hx : x ∈ paths V) (hne : restrict x a ≠ s) (i) (hi : i ∈ ZFSet.omega)
      (hh : ∀ B ∈ base V H a, x ∈ B → ∃ y ∈ apply C i, y ∈ B) :
      Wing V a s i (restrict x a) := by
    refine wing_closed ha h hl hs hi hx hne ?_
    intro B hb hxb
    obtain ⟨y, hy, hyb⟩ := hh B hb hxb
    obtain ⟨_, _, _, _, ht⟩ := he i hi
    exact ⟨y, ((ht y).mp hy).2, hyb⟩
  have hsub : ∀ i ∈ ZFSet.omega, ∀ x ∈ apply C i, x ∈ paths V ∧
      ∃ B ∈ base V H a, s ∈ B ∧ x ∉ B := by
    intro i hi x hx
    obtain ⟨_, hU, _, _, ht⟩ := he i hi
    obtain ⟨hxu, hw⟩ := (ht x).mp hx
    have hx' := base_sub hU hxu
    refine ⟨hx', (hdiff x hx').mpr ?_⟩
    rw [nodes_full (hw.node ha hs hi)]
    exact hw.ne hs
  have hE := sdiff_mem hD (singleton_mem (nodes_path hs).mem)
  have hfrozen : ∀ E ∈ insert (D \ {s}) L, ∀ x ∈ E, x ∈ paths V ∧
      (∃ B ∈ base V H a, s ∈ B ∧ x ∉ B) ∧
      ∀ i ∈ ZFSet.omega, ∃ B ∈ base V H a, x ∈ B ∧ ∀ y ∈ apply C i, y ∉ B := by
    intro E het x hx
    rcases ZFSet.mem_insert_iff.mp het with rfl | het
    · obtain ⟨hxD, hne⟩ := ZFSet.mem_sdiff.mp hx
      have hx' := mem_paths.mpr (nodes_path (hd hxD))
      have heq := nodes_full (hd hxD)
      have hn : restrict x a ≠ s := fun e ↦ hne (ZFSet.mem_singleton.mpr (heq.symm.trans e))
      refine ⟨hx', (hdiff x hx').mpr hn, fun i hi ↦ ?_⟩
      by_contra! hh
      have hw := hreach x hx' hn i hi hh
      rw [heq] at hw
      obtain ⟨U, hu, _, ht, he⟩ := he i hi
      obtain ⟨B, hb, hxb, hu'⟩ := base_compl h.mem ha' hu hx' (ht x hxD hw)
      obtain ⟨y, hy, hyb⟩ := hh B hb hxb
      exact hu' y hyb ((he y).mp hy).1
    obtain ⟨c, hc', rfl⟩ := (hL E).mp het
    have hc'' := mem_aleph1_trans hc' (isLimitOrdinal_aleph1In.2.2 a ha)
    obtain ⟨hp, hn⟩ := mem_ends.mp ((hg.entry hc'').2.1 hx)
    have hca := ((isOrdinal_aleph1In.mem hc'').subset_iff_eq_or_mem ho).mpr
      (ZFSet.mem_insert_iff.mp hc')
    have heq := hp.full (show dom x ⊆ a from fun _ hz ↦ hca (hg.frozen c hc'' x hx hz))
    have hxn : restrict x a ∉ nodes V a := by
      rw [heq]
      exact fun h' ↦ hn (mem_branches.mp (mem_nodes.mp h').1).2
    have hne : restrict x a ≠ s := fun eq ↦ hxn (eq.symm ▸ hs)
    have hxp := mem_paths.mpr hp
    refine ⟨hxp, (hdiff x hxp).mpr hne, fun i hi ↦ ?_⟩
    by_contra! h'
    exact hxn ((hreach x hxp hne i hi h').node ha hs hi)
  obtain ⟨f, hf, hfn, hloc, hcol, hsplit⟩ := exists_colouring paths_mem
    (base_mem h.mem ha') (countable_base h.mem ha) (fun _ hb ↦ base_sub hb)
    (base_top h.mem ha') (fun _ hb _ hd _ hx hy ↦
      ⟨_, base_inter h.mem ha' hb hd, ZFSet.mem_inter.mpr ⟨hx, hy⟩, subset_rfl⟩)
    (fun _ hb _ hx ↦ base_compl h.mem ha' hb hx) hs' hc hsub
    (fun x hx hn i hi j hj h₁ h₂ ↦
      (hreach x hx ((hdiff x hx).mp hn) i hi h₁).unique ha hs
        (hreach x hx ((hdiff x hx).mp hn) j hj h₂))
    (insert_mem hE hm) (isCountableIn_insert hE hm hcL) hfrozen
  refine ⟨f, hf, hfn, ⟨(fun x hx hne ↦ hloc x hx ((hdiff x hx).mpr hne)), ?_, ?_⟩,
    hsplit _ (ZFSet.mem_insert _ _)⟩
  · intro i hi
    obtain ⟨A, hA, hsA, hh⟩ := hcol i hi
    obtain ⟨U, hu, hsu, -, ht⟩ := he i hi
    refine ⟨_, base_inter h.mem ha' hA hu, ZFSet.mem_inter.mpr ⟨hsA, hsu⟩,
      fun x _ hw hx ↦ ?_⟩
    exact hh x ((ht x).mpr ⟨(ZFSet.mem_inter.mp hx).2, hw⟩) (ZFSet.mem_inter.mp hx).1
  · exact fun c hc' ↦ hsplit _ (ZFSet.mem_insert_of_mem _ ((hL _).mpr ⟨c, hc', rfl⟩))

theorem sparse_empty : Sparse V ∅ := fun _ _ _ _ _ _ hx ↦ (ZFSet.notMem_empty _ hx).elim

theorem exists_paint (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a) :
    ∃ f ∈ V, ZFSet.IsFunc (paths V) ZFSet.omega f ∧ Paints V g a (base V H a) s f := by
  obtain ⟨f, hf, hfn, hp, -⟩ := exists_paint_with hg ha h hl hs
    (empty_mem _) (ZFSet.empty_subset _) sparse_empty
  exact ⟨f, hf, hfn, hp⟩

end TopologyByExample.Forcing.Tracked
