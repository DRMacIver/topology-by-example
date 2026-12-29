/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
import TopologyByExample.OpenProblems.Resolved.NormalUltrafilter
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin003

/-!
# The Kunen–Parsons space of bounded ultrafilters

Assuming a measurable cardinal we take a normal measure on a well-order. The subspace of
ultrafilters concentrating on bounded initial segments is open and countably compact but
noncompact. Normality follows by taking a limit of the clopen separations on those segments.
This gives a consistency result relative to a supercompact cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BoundedUltrafilters

open Forcing NormalUltrafilter

variable {I : Type} [LinearOrder I] {u : Ultrafilter I}

private def part (i : I) : Set (Ultrafilter I) := {p | Iic i ∈ p}

private def space (I : Type) [LinearOrder I] : Set (Ultrafilter I) :=
  {p | ∃ i, Iic i ∈ p}

private theorem part_mono {i j : I} (h : i ≤ j) : part i ⊆ part j :=
  fun _ hp ↦ mem_of_superset hp (Iic_subset_Iic.2 h)

private theorem part_sub (i : I) : part i ⊆ space I := fun _ h ↦ ⟨i, h⟩

private theorem open_space : IsOpen (space I) := by
  rw [show space I = ⋃ i, part i by ext p; simp [space, part]]
  exact isOpen_iUnion fun i ↦ ultrafilter_isOpen_basic _

/-- The coordinatewise ultrafilter limit is attained on each bounded initial segment. -/
private theorem limit (hu : IsNormal u) (A : I → Set I) :
    ∃ S : Set I, ∀ b : I, ∃ i : I, b ≤ i ∧ ∀ j ≤ b, (j ∈ S ↔ j ∈ A i) := by
  classical
  let S : Set I := {j | ∀ᶠ i in (u : Filter I), j ∈ A i}
  have hs (j) : ∀ᶠ i in (u : Filter I), j ∈ S ↔ j ∈ A i := by
    by_cases h : j ∈ S
    · exact (show ∀ᶠ i in (u : Filter I), j ∈ A i from h).mono fun _ hi ↦ iff_of_true h hi
    exact (Ultrafilter.eventually_not.2 h).mono fun _ hi ↦ iff_of_false h hi
  refine ⟨S, fun b ↦ ?_⟩
  by_contra! hn
  have hex (i) : ∃ j : I, b < i → j < i ∧ ¬(j ∈ S ↔ j ∈ A i) := by
    by_cases h : b < i
    · obtain ⟨j, hj, hne⟩ := hn i h.le
      exact ⟨j, fun _ ↦ ⟨hj.trans_lt h, by tauto⟩⟩
    exact ⟨b, fun h' ↦ (h h').elim⟩
  choose g hg using hex
  obtain ⟨j, hj⟩ := hu.regressive g ((hu.unbounded b).mono fun i hi ↦ (hg i hi).1)
  obtain ⟨i, ⟨hi, h⟩, h'⟩ := (((hu.unbounded b).and hj).and (hs j)).exists
  exact (hg i hi).2 (h.symm ▸ h')

private theorem separate {F G : Set (Ultrafilter I)} (hF : IsClosed F) (hG : IsClosed G)
    (hdis : ∀ p ∈ space I, p ∈ F → p ∈ G → False) (i : I) :
    ∃ A : Set I, (∀ p ∈ part i, p ∈ F → A ∈ p) ∧ (∀ p ∈ part i, p ∈ G → Aᶜ ∈ p) := by
  have hc : IsClosed (part i) := ultrafilter_isClosed_basic _
  have hd : Disjoint (part i ∩ F) (part i ∩ G) := disjoint_left.2 fun p hp hq ↦
    hdis p (part_sub i hp.1) hp.2 hq.2
  obtain ⟨U, V, hU, hV, hFU, hGV, h⟩ := normal_separation (hc.inter hF) (hc.inter hG) hd
  refine ⟨pure ⁻¹' U, fun p hp hf ↦ p.tendsto_pure_self (hU.mem_nhds (hFU ⟨hp, hf⟩)), ?_⟩
  intro p hp hg
  have hv : pure ⁻¹' V ∈ p := p.tendsto_pure_self (hV.mem_nhds (hGV ⟨hp, hg⟩))
  exact mem_of_superset hv fun _ hx hy ↦ disjoint_left.1 h hy hx

private theorem normal (hu : IsNormal u) : NormalSpace (space I) := by
  constructor
  intro P Q hP hQ hPQ
  obtain ⟨F, hF, rfl⟩ := isClosed_induced_iff.1 hP
  obtain ⟨G, hG, rfl⟩ := isClosed_induced_iff.1 hQ
  have hd (p : Ultrafilter I) (hp : p ∈ space I) (hf : p ∈ F) (hg : p ∈ G) : False :=
    disjoint_left.1 hPQ (show (⟨p, hp⟩ : space I) ∈ Subtype.val ⁻¹' F from hf) hg
  choose A hA hB using separate hF hG hd
  obtain ⟨S, hS⟩ := limit hu A
  refine ⟨{p : space I | S ∈ p.val}, {p : space I | Sᶜ ∈ p.val},
    (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic Sᶜ).preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · rintro ⟨p, b, hb⟩ hp
    obtain ⟨i, hi, hs⟩ := hS b
    have ha := hA i p (part_mono hi hb) hp
    exact mem_of_superset (inter_mem hb ha) fun j hj ↦ (hs j hj.1).2 hj.2
  · rintro ⟨p, b, hb⟩ hp
    obtain ⟨i, hi, hs⟩ := hS b
    have ha := hB i p (part_mono hi hb) hp
    exact mem_of_superset (inter_mem hb ha) fun j hj h ↦ hj.2 ((hs j hj.1).1 h)
  exact disjoint_left.2 fun p hp hq ↦ (Ultrafilter.compl_mem_iff_notMem.1 hq) hp

private theorem countably_compact (hu : IsNormal u) : CountablyCompactSpace (space I) := by
  apply countablyCompactSpace_of_omegaBounded
  intro D hD
  have : Countable D := hD.to_subtype
  have := hu.countable
  choose b hb using fun p : D ↦ p.val.property
  obtain ⟨i, hi⟩ := (eventually_countable_forall.2 (fun p ↦ hu.unbounded (b p))).exists
  let K := (Subtype.val : space I → Ultrafilter I) ⁻¹' part i
  have hk : IsCompact K := by
    apply IsEmbedding.subtypeVal.isCompact_iff.2
    have eq : Subtype.val '' K = part i := by
      refine Subset.antisymm (image_preimage_subset _ _) fun p hp ↦ ?_
      exact ⟨⟨p, part_sub _ hp⟩, hp, rfl⟩
    rw [eq]
    exact (ultrafilter_isClosed_basic _).isCompact
  refine hk.of_isClosed_subset isClosed_closure (closure_minimal ?_ hk.isClosed)
  exact fun p hp ↦ part_mono (hi ⟨p, hp⟩).le (hb ⟨p, hp⟩)

private theorem not_compact (hu : IsNormal u) : ¬CompactSpace (space I) := by
  intro hc
  have hs : IsClosed (space I) := (isCompact_iff_compactSpace.2 hc).isClosed
  have hd : range (pure : I → Ultrafilter I) ⊆ space I := by
    rintro _ ⟨i, rfl⟩
    exact ⟨i, Ultrafilter.mem_pure.2 self_mem_Iic⟩
  obtain ⟨i, hi⟩ := closure_minimal hd hs (denseRange_pure u)
  obtain ⟨j, hj, hj'⟩ := ((hu.unbounded i).and hi).exists
  exact hj.not_ge hj'

/-- A measurable cardinal suffices for the Kunen–Parsons construction. -/
public theorem of_measurable {A : Type} (hA : ¬BelowMeasurable A) :
    BetaNatAndUltrafilters.ExtremallyDisconnectedNormalLocallyCompactNonParacompact := by
  obtain ⟨I, _, _, u, hu⟩ := exists_isNormal hA
  have := extremallyDisconnected_ultrafilter I
  have := countably_compact hu
  have ho := (open_space (I := I)).isOpenEmbedding_subtypeVal
  exact ⟨space I, inferInstance, inferInstance, ho.locallyCompactSpace, normal hu,
    ExtremallyDisconnected.of_isOpenEmbedding ho,
    fun _ ↦ not_compact hu compactSpace_of_paracompactSpace_of_countablyCompactSpace⟩

/-- The consistency half of the question follows relative to a supercompact cardinal. -/
public theorem op0192 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    BetaNatAndUltrafilters.ExtremallyDisconnectedNormalLocallyCompactNonParacompact := by
  obtain ⟨κ, hκ⟩ := h
  obtain ⟨A, hA⟩ := SupercompactMeasurable.exists_not_belowMeasurable hκ
  exact of_measurable hA

end TopologyByExample.OpenProblems.Resolved.BoundedUltrafilters
