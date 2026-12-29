/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Segments
public import TopologyByExample.Forcing.Tracked.Colour
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Colouring off a single active node

Near the node we prescribe colours along all earlier tracks. Their closures
on the punctured projection are disjoint, and all the points of previously
guessed sets avoid them. This leaves room to split all the guessed sets at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a g C s x y i : ZFSet.{u}}

/-- The colour of each path on the punctured projection, with no constraint
on the colour assigned on the exceptional fibre itself. -/
def Paints (V : Set ZFSet.{u}) [TransitiveModel V] (g a B s f : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths V, restrict x a ≠ s →
    ∃ A ∈ B, x ∈ A ∧ ∀ y ∈ A, apply f y = apply f x) ∧
  (∀ i ∈ ZFSet.omega, ∃ A ∈ B, s ∈ A ∧
    ∀ x ∈ paths V, Wing V a s i x → x ∈ A → apply f x = i) ∧
  (∀ c ∈ insert a a, (∀ A ∈ B, s ∈ A → ∃ y ∈ apply g c, y ∈ A) →
    ∀ A ∈ B, s ∈ A → ∀ i ∈ ZFSet.omega, ∃ y ∈ apply g c, y ∈ A ∧ apply f y = i)

private theorem prescribed_sets (ha : a ∈ V) (hs : s ∈ V) :
    ∃ C ∈ V, ∀ i ∈ ZFSet.omega, ∀ x, x ∈ apply C i ↔ x ∈ paths V ∧ Wing V a s i x := by
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  obtain ⟨C, hc, hf, he⟩ := exists_selector_of_definable hw (powersetIn_mem hK)
    (P := fun i B ↦ ∀ x ∈ paths V, x ∈ B ↔ Wing V a s i x)
    (by unfold Wing Segment mark; zfdef) (fun i hi ↦ by
      refine ⟨_, (mem_powersetIn hK).mpr
        ⟨show ZFSet.sep (Wing V a s i) (paths V) ∈ V from ?_, ZFSet.sep_subset⟩, ?_⟩
      · have hi' := trans hw hi
        unfold Wing Segment mark
        exact sep_mem_of_definable (by zfdef) hK
      exact fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx))
  refine ⟨C, hc, fun i hi x ↦ ⟨fun hx ↦ ?_, fun hx ↦ (he i hi x hx.1).mpr hx.2⟩⟩
  have hm := ((mem_powersetIn hK).mp (apply_mem_codomain hf hi)).2 hx
  exact ⟨hm, (he i hi x hm).mp hx⟩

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

theorem exists_paint (hg : Guesses V g) (ha : a ∈ aleph1In V)
    (h : Splits V H a) (hl : Lines V H a) (hs : s ∈ nodes V a) :
    ∃ f ∈ V, ZFSet.IsFunc (paths V) ZFSet.omega f ∧ Paints V g a (base V H a) s f := by
  have ha' := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In.mem ha
  have hs' := mem_paths.mpr (nodes_path hs)
  obtain ⟨C, hc, he⟩ := prescribed_sets ha' (nodes_path hs).mem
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
    exact ⟨y, ((he i hi y).mp hy).2, hyb⟩
  have hsub : ∀ i ∈ ZFSet.omega, ∀ x ∈ apply C i, x ∈ paths V ∧
      ∃ B ∈ base V H a, s ∈ B ∧ x ∉ B := by
    intro i hi x hx
    obtain ⟨hx', hw⟩ := (he i hi x).mp hx
    refine ⟨hx', (hdiff x hx').mpr ?_⟩
    rw [nodes_full (hw.node ha hs hi)]
    exact hw.ne hs
  have hfrozen : ∀ D ∈ L, ∀ x ∈ D, x ∈ paths V ∧ (∃ B ∈ base V H a, s ∈ B ∧ x ∉ B) ∧
      ∀ i ∈ ZFSet.omega, ∃ B ∈ base V H a, x ∈ B ∧ ∀ y ∈ apply C i, y ∉ B := by
    intro D hd x hx
    obtain ⟨c, hc', rfl⟩ := (hL D).mp hd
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
    hm hcL hfrozen
  refine ⟨f, hf, hfn, (fun x hx hne ↦ hloc x hx ((hdiff x hx).mpr hne)), ?_, ?_⟩
  · intro i hi
    obtain ⟨A, hA, hsA, hh⟩ := hcol i hi
    exact ⟨A, hA, hsA, fun x hx hw ↦ hh x ((he i hi x).mpr ⟨hx, hw⟩)⟩
  · exact fun c hc' ↦ hsplit _ ((hL _).mpr ⟨c, hc', rfl⟩)

end TopologyByExample.Forcing.Tracked
