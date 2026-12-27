/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.OpenProblems.Resolved.TightModel.CommonLimit
public import TopologyByExample.OpenProblems.Resolved.TightModel.Level

/-!
# Point names on a Souslin level

A function on one countable level suffices to name a point on
each generic branch. Such names are countable and closed under
mixing along a level.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A relation naming the basic open sets on fixed ground point labels. -/
structure Reading (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The tree forcing. -/
  T : ZFSet.{u}
  /-- Point labels. -/
  X : ZFSet.{u}
  /-- Open labels. -/
  I : ZFSet.{u}
  /-- Incidence labels giving positive information. -/
  R : ZFSet.{u}
  /-- The tree is internal. -/
  tree : T ∈ V
  /-- The point labels form a set in the model. -/
  points : X ∈ V
  /-- The open labels form a set in the model. -/
  opens : I ∈ V
  /-- The incidence relation belongs to the model. -/
  table : R ∈ V
  /-- The tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V T

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The tree poset. -/
abbrev poset := b3SouslinTreePoset D.T D.tree D.souslin

/-- All point names in level form. -/
def codes := ZFSet.sep (fun y ↦ ∃ δ ∈ aleph1In V,
    ∃ L ∈ powersetIn V D.T, (∀ s ∈ D.T, s ∈ L ↔ dom s = δ) ∧ ZFSet.IsFunc L D.X y)
  (powersetIn V (ZFSet.prod D.T D.X))

/-- The set of codes belongs to the model. -/
theorem codes_mem : D.codes ∈ V := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have ht := D.tree
  have hp := powersetIn_mem ht
  have hx := D.points
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem ht hx))

/-- A code is exactly an internal function on one fixed level. -/
theorem mem_codes : y ∈ D.codes ↔ y ∈ V ∧ ∃ δ ∈ aleph1In V,
    ZFSet.IsFunc (level D.T δ) D.X y := by
  rw [codes, ZFSet.mem_sep, mem_powersetIn (prod_mem D.tree D.points)]
  constructor
  · rintro ⟨⟨hy, _⟩, δ, hδ, L, hl, hh, hf⟩
    have hs := (mem_powersetIn D.tree |>.mp hl).2
    have he : L = level D.T δ := ZFSet.ext fun s ↦
      ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hs h, (hh s (hs h)).mp h⟩,
        fun h ↦ (hh s (ZFSet.mem_sep.mp h).1).mpr (ZFSet.mem_sep.mp h).2⟩
    exact ⟨hy, _, hδ, he ▸ hf⟩
  rintro ⟨hy, δ, hδ, hf⟩
  refine ⟨⟨hy, ?_⟩, _, hδ, _, (mem_powersetIn D.tree).mpr
    ⟨level_mem D.tree hδ, ZFSet.sep_subset⟩, ?_, hf⟩
  · intro z hz
    obtain ⟨s, hs, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hx⟩
  exact fun s hs ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hs, h⟩⟩

/-- A code is countable in the model. -/
theorem countable_code (hy : y ∈ D.codes) : IsCountableIn V y := by
  obtain ⟨hv, δ, hδ, hf⟩ := D.mem_codes.mp hy
  have hd := dom_eq_of_isFunc hf
  have hc : IsCountableIn V (dom y) := hd.symm ▸ level_count D.tree D.souslin hδ
  have hr := countable_ran_of_isFunction hv (isFunction_of_isFunc hf) hc
  apply isCountableIn_of_subset hv (prod_mem (dom_mem hv) (ran_mem hv)) _
    (isCountableIn_prod (dom_mem hv) (ran_mem hv) hc hr)
  intro z hz
  obtain ⟨s, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hz⟩, mem_ran.mpr ⟨_, hz⟩⟩

/-- The branch evaluates the code to x. -/
def Value (G : Set ZFSet.{u}) (y x : ZFSet.{u}) := ∃ s ∈ G, ZFSet.pair s x ∈ y

/-- Every branch meets every countable level. -/
theorem reaches (hg : IsGeneric D.poset G) (hδ : δ ∈ aleph1In V) :
    ∃ s ∈ level D.T δ, s ∈ G := by
  have h := isBranch_of_isGeneric D.tree D.souslin hg
  obtain ⟨t, ht, hle⟩ := h.cofinal δ hδ
  obtain ⟨s, hs, hd, hst⟩ := TreePoset.exists_restrict D.souslin (hg.subset ht) hδ hle
  exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, hd⟩, h.down t ht s hs hst⟩

/-- Evaluation is total. -/
theorem value (hg : IsGeneric D.poset G) (hy : y ∈ D.codes) : ∃ x ∈ D.X, Value G y x := by
  obtain ⟨-, _, hδ, hf⟩ := D.mem_codes.mp hy
  obtain ⟨s, hs, hsg⟩ := D.reaches hg hδ
  exact ⟨_, apply_mem_codomain hf hs, s, hsg, graph hf hs⟩

/-- A branch meets a given level in only one node. -/
theorem equal_level (hg : IsGeneric D.poset G) (hs : s ∈ G) (ht : t ∈ G)
    (hd : dom s = dom t) : s = t := by
  have h := isBranch_of_isGeneric D.tree D.souslin hg
  rcases h.chain s hs t ht with he | he
  · have hr := TreePoset.subset_of_dom (TreePoset.tree_isFunction D.souslin (hg.subset ht))
      (x := t) (fun _ h ↦ h) he (by rw [hd])
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ he h, fun h ↦ hr h⟩
  have hr := TreePoset.subset_of_dom (TreePoset.tree_isFunction D.souslin (hg.subset hs))
    (x := s) (fun _ h ↦ h) he (by rw [hd])
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hr h, fun h ↦ he h⟩

/-- Evaluation is single-valued. -/
theorem unique (hg : IsGeneric D.poset G) (hy : y ∈ D.codes)
    (h : Value G y x) (h' : Value G y z) : x = z := by
  obtain ⟨-, δ, _, hf⟩ := D.mem_codes.mp hy
  obtain ⟨s, hs, hsy⟩ := h
  obtain ⟨t, ht, hty⟩ := h'
  have hds : dom s = δ := (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hf.1 hsy)).1).2
  have hdt : dom t = δ := (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hf.1 hty)).1).2
  have he := D.equal_level hg hs ht (hds.trans hdt.symm)
  exact (isFunction_of_isFunc hf).2 _ _ _ hsy (he.symm ▸ hty)

end Reading

end TopologyByExample.Forcing.LevelSelection
