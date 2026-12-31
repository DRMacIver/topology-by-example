/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Names
public import TopologyByExample.Forcing.HechlerSplitting.Combine
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.OpenColouringRow.NamedSlices
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading Hechler conditions from countable names

A name which fails to give a function is read as the zero function. The stem is read directly
from the ground list. This gives a fixed first-order description of both the order and the
equality of conditions across different generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset CaptureFormula FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {B : Book M}
  {A β i j g ν φ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The stem at an index, fixed before forcing. -/
def headAt (A β i : ZFSet.{u}) := pairFst (apply (apply A β) i)

/-- The countable name at an index. -/
def nameAt (A β i : ZFSet.{u}) := pairSnd (apply (apply A β) i)

/-- The relation a countable name gives in a filter. -/
def graph (g ν : ZFSet.{u}) := ZFSet.sep (fun x ↦ ∃ p ∈ g, ZFSet.pair p x ∈ ν)
  (ZFSet.prod natSeqs ZFSet.omega)

open Classical in
/-- The bound named by `ν`, with the zero function as a default. -/
def readBound (g ν : ZFSet.{u}) :=
  if ZFSet.IsFunc natSeqs ZFSet.omega (graph g ν) then graph g ν else ZFSet.prod natSeqs {∅}

/-- The order on indices induced by their evaluations. -/
def OrderAt (A β g i j : ZFSet.{u}) : Prop :=
  HLe (headAt A β i) (readBound g (nameAt A β i)) (headAt A β j) (readBound g (nameAt A β j))

private theorem graph_mem (hg : g ∈ V) (hn : ν ∈ V) : graph g ν ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem natSeqs_mem omega_mem)

private theorem zero_mem : ZFSet.prod natSeqs {∅} ∈ funsIn V natSeqs.{u} ZFSet.omega.{u} := by
  refine (mem_funsIn natSeqs_mem omega_mem).mpr
    ⟨prod_mem natSeqs_mem (singleton_mem (empty_mem V)), fun x hx ↦ ?_, fun s hs ↦ ⟨∅,
      ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩, fun _ h ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2⟩⟩
  obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mp hv ▸ ZFSet.omega_zero⟩

theorem readBound_mem (hg : g ∈ V) (hν : ν ∈ V) : readBound g ν ∈ funsIn V natSeqs ZFSet.omega := by
  unfold readBound
  split
  · exact (mem_funsIn natSeqs_mem omega_mem).mpr ⟨graph_mem hg hν, by assumption⟩
  exact zero_mem

theorem readBound_empty (g : ZFSet.{u}) : readBound g ∅ = ZFSet.prod natSeqs {∅} := by
  refine ite_eq_right fun hf ↦ ?_
  obtain ⟨v, hv, -⟩ := hf.2 _ empty_mem_finSeqs_omega
  obtain ⟨p, -, hp⟩ := (ZFSet.mem_sep.mp hv).2
  exact ZFSet.notMem_empty _ hp

theorem term_headAt : Term.{u} fun _ _ ρ ↦ headAt (ρ 0) (ρ 1) (ρ 2) := by
  unfold headAt pairFst
  uform_auto

theorem term_nameAt : Term.{u} fun _ _ ρ ↦ nameAt (ρ 0) (ρ 1) (ρ 2) := by
  unfold nameAt pairSnd
  uform_auto

private theorem term_graph : Term.{u} fun _ _ ρ ↦ graph (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ graph_mem (h 0) (h 1)) ?_
  simp only [graph, ZFSet.mem_sep, natSeqs]
  uform_auto [CaptureIteration.words_term]

theorem term_readBound : Term.{u} fun _ _ ρ ↦ readBound (ρ 0) (ρ 1) := by
  refine ⟨fun V _ _ h ↦ trans (funsIn_mem natSeqs_mem omega_mem) (readBound_mem (h 0) (h 1)), ?_⟩
  refine Uniform.of_iff (P := fun _ _ ρ ↦
    (ZFSet.IsFunc natSeqs ZFSet.omega (graph (ρ 1) (ρ 2)) ∧ ρ 0 = graph (ρ 1) (ρ 2)) ∨
    (¬ ZFSet.IsFunc natSeqs ZFSet.omega (graph (ρ 1) (ρ 2)) ∧ ρ 0 = ZFSet.prod natSeqs {∅}))
    (by unfold natSeqs; uform_auto [CaptureIteration.words_term, term_graph]) fun V _ ρ _ ↦ ?_
  unfold readBound
  split <;> simp_all

theorem uniform_orderAt : Uniform.{u} fun _ _ ρ ↦
    OrderAt (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold OrderAt HLe natSeqs snoc
  uform_auto [term_headAt, term_readBound, term_nameAt, CaptureIteration.words_term]

variable (h : Listing M.carrier A) (hβ : β ∈ aleph2In M.carrier)
  (hg : IsGeneric (B.poset (B.index_lt hβ)) G)

include h hβ in
theorem Listing.at_index (hi : i ∈ aleph1In M.carrier) :
    headAt A β i ∈ natSeqs ∧ nameAt A β i ∈ bounds M.carrier β := by
  obtain ⟨s, hs, ν, hn, he⟩ := h.total β hβ i hi
  rw [headAt, nameAt, he, pairFst_pair, pairSnd_pair]
  exact ⟨hs, hn⟩

include h hg in
theorem Listing.bound_mem (hi : i ∈ aleph1In M.carrier) :
    readBound (B.gset β G) (nameAt A β i) ∈ funsIn (M.extend _ hg).carrier natSeqs ZFSet.omega := by
  have := Book.ext_model (B.index_lt hβ) hg
  exact readBound_mem (Book.gset_mem_ext (B.index_lt hβ) hg)
    (Book.subset_ext (B.index_lt hβ) hg
      (trans (bounds_mem (trans aleph2In_mem hβ)) (h.at_index hβ hi).2))

include h hg in
theorem Listing.realize {s : ZFSet.{u}} (hs : s ∈ natSeqs)
    (hf : φ ∈ funsIn (M.extend _ hg).carrier natSeqs ZFSet.omega) :
    ∃ i ∈ aleph1In M.carrier, headAt A β i = s ∧ readBound (B.gset β G) (nameAt A β i) = φ := by
  have hi := B.index_lt hβ
  have := Book.ext_model hi hg
  obtain ⟨hφ, hff⟩ := (mem_funsIn natSeqs_mem omega_mem).mp hf
  have hC := isCountableIn_of_subset hφ (prod_mem natSeqs_mem omega_mem) hff.1
    (isCountableIn_prod natSeqs_mem omega_mem isCountableIn_finSeqs_omega isCountableIn_omega)
  obtain ⟨ν, hν, hu, hc, he⟩ := KeptPair.exists_countable_name
    (fsIter_hasCCC M B.mem B.func β hi) hg (prod_mem natSeqs_mem omega_mem) hφ hff.1 hC
  have hn : ν ∈ bounds M.carrier β :=
    (mem_cntSubsetsIn (prod_mem (fsDomain_mem (B.index_mem hi))
      (prod_mem natSeqs_mem omega_mem))).mpr
      ⟨hν, hu, hc⟩
  obtain ⟨i, hv, ha⟩ := h.surj β hβ s hs ν hn
  have heq : graph (B.gset β G) ν = φ := by
    refine ZFSet.ext fun x ↦ ZFSet.mem_sep.trans ?_
    simp only [Book.mem_gset hi hg, ← he]
    exact and_iff_right_of_imp fun hx ↦ hff.1 hx
  exact ⟨i, hv, by rw [headAt, ha, pairFst_pair],
    by rw [nameAt, ha, pairSnd_pair, readBound, heq, ite_eq_left hff]⟩

end TopologyByExample.Forcing.Hechler
