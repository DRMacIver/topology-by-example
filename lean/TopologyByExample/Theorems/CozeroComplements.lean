/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Algebra.Indicator
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SparseTwin005

/-!
# Cozero complements and separation by zero sets

The separation of disjoint cozero sets by disjoint zero sets is stronger than
the disjoint-closures condition used in the definition of `FSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

open ZeroSets

/-- A cozero set has a complementary zero set. -/
def IsCozero {X : Type*} [TopologicalSpace X] (U : Set X) : Prop := IsZeroSet Uᶜ

/-- Each cozero set admits a disjoint cozero set with dense union. -/
class CozeroComplementedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Existence of a cozero complement. -/
  out : ∀ U : Set X, IsCozero U → ∃ V : Set X, IsCozero V ∧ Disjoint U V ∧ Dense (U ∪ V)

/-- Cozero sets have open closures. -/
class BasicallyDisconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The closure of a cozero set is open. -/
  out : ∀ U : Set X, IsCozero U → IsOpen (closure U)

/-- Disjoint cozero sets can be enlarged to disjoint zero sets. -/
class ZeroSetFSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The separating zero sets. -/
  out : ∀ U V : Set X, IsCozero U → IsCozero V → Disjoint U V →
    ∃ A B : Set X, IsZeroSet A ∧ IsZeroSet B ∧ U ⊆ A ∧ V ⊆ B ∧ Disjoint A B

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {U V : Set X}

/-- Cozero sets are open. -/
theorem IsCozero.isOpen (h : IsCozero U) : IsOpen U :=
  isClosed_compl_iff.mp (IsZeroSet.isClosed h)

/-- Continuous inverse images preserve cozero sets. -/
theorem IsCozero.preimage (h : IsCozero U) {f : Y → X} (hf : Continuous f) :
    IsCozero (f ⁻¹' U) :=
  IsZeroSet.preimage hf h

private theorem cozero_map (e : X ≃ₜ Y) [CozeroComplementedSpace X] :
    CozeroComplementedSpace Y := by
  constructor
  intro U hU
  obtain ⟨V, hV, hd, h⟩ := CozeroComplementedSpace.out _ (hU.preimage e.continuous)
  refine ⟨e.symm ⁻¹' V, hV.preimage e.symm.continuous, ?_, ?_⟩
  · exact disjoint_left.mpr fun {y} hy hy' ↦ disjoint_left.mp hd
      (show e.symm y ∈ e ⁻¹' U by simpa using hy) hy'
  · rw [dense_iff_closure_eq] at h ⊢
    have he : e.symm ⁻¹' (e ⁻¹' U) = U := by ext; simp
    have h' := congrArg (fun s ↦ e.symm ⁻¹' s) h
    simpa only [e.symm.preimage_closure, preimage_union, he, preimage_univ] using h'

/-- Being cozero complemented is invariant under homeomorphisms. -/
theorem Homeomorph.cozeroComplementedSpace_iff (e : X ≃ₜ Y) :
    CozeroComplementedSpace X ↔ CozeroComplementedSpace Y :=
  ⟨fun _ ↦ cozero_map e, fun _ ↦ cozero_map e.symm⟩

private theorem basically_map (e : X ≃ₜ Y) [BasicallyDisconnectedSpace X] :
    BasicallyDisconnectedSpace Y := by
  constructor
  intro U hU
  have h := BasicallyDisconnectedSpace.out _ (hU.preimage e.continuous)
  rw [← e.preimage_closure] at h
  simpa using h.preimage e.symm.continuous

/-- Basic disconnectedness is invariant under homeomorphisms. -/
theorem Homeomorph.basicallyDisconnectedSpace_iff (e : X ≃ₜ Y) :
    BasicallyDisconnectedSpace X ↔ BasicallyDisconnectedSpace Y :=
  ⟨fun _ ↦ basically_map e, fun _ ↦ basically_map e.symm⟩

private theorem zeroSetF_map (e : X ≃ₜ Y) [ZeroSetFSpace X] : ZeroSetFSpace Y := by
  constructor
  intro U V hU hV hd
  obtain ⟨A, B, hA, hB, ha, hb, hd'⟩ := ZeroSetFSpace.out _ _ (hU.preimage e.continuous)
    (hV.preimage e.continuous) (hd.preimage e)
  refine ⟨_, _, hA.preimage e.symm.continuous, hB.preimage e.symm.continuous,
    ?_, ?_, hd'.preimage e.symm⟩
  · exact fun y hy ↦ ha (show e.symm y ∈ e ⁻¹' U by simpa using hy)
  · exact fun y hy ↦ hb (show e.symm y ∈ e ⁻¹' V by simpa using hy)

/-- Separation of cozero sets by zero sets is invariant under homeomorphisms. -/
theorem Homeomorph.zeroSetFSpace_iff (e : X ≃ₜ Y) : ZeroSetFSpace X ↔ ZeroSetFSpace Y :=
  ⟨fun _ ↦ zeroSetF_map e, fun _ ↦ zeroSetF_map e.symm⟩

private theorem clopen_zero (h : IsClopen U) : IsZeroSet U := by
  classical
  refine ⟨Uᶜ.indicator (fun _ ↦ 1), h.compl.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

/-- The closure of a cozero set is clopen under basic disconnectedness. -/
theorem IsCozero.isClopen_closure [BasicallyDisconnectedSpace X] (h : IsCozero U) :
    IsClopen (closure U) :=
  ⟨isClosed_closure, BasicallyDisconnectedSpace.out _ h⟩

/-- The exterior of a cozero set supplies a cozero complement. -/
theorem basicallyDisconnected_cozeroComplemented [BasicallyDisconnectedSpace X] :
    CozeroComplementedSpace X := by
  constructor
  intro U hU
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact clopen_zero hU.isClopen_closure
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

/-- The closure of one cozero set and its complement separate disjoint cozero sets. -/
theorem basicallyDisconnected_zeroSetF [BasicallyDisconnectedSpace X] : ZeroSetFSpace X := by
  constructor
  intro U V hU hV hd
  refine ⟨closure U, (closure U)ᶜ, clopen_zero hU.isClopen_closure,
    clopen_zero hU.isClopen_closure.compl, subset_closure, ?_, disjoint_compl_right⟩
  intro x hx h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h _ hV.isOpen hx
  exact disjoint_left.mp hd hy' hy

private theorem cozero_ne (f : C(X, ℝ)) : IsCozero {x | f x ≠ 0} := by
  refine ⟨f, f.continuous, ?_⟩
  ext x
  simp

/-- Zero sets are closed, so disjoint separating zero sets contain disjoint closures. -/
theorem zeroSetF_fSpace [ZeroSetFSpace X] : FSpace X := by
  constructor
  intro f g hd
  obtain ⟨A, B, hA, hB, ha, hb, hd'⟩ := ZeroSetFSpace.out _ _ (cozero_ne f) (cozero_ne g) hd
  exact hd'.mono (closure_minimal ha hA.isClosed) (closure_minimal hb hB.isClosed)

private theorem cozero_repr (h : IsCozero U) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = U := by
  obtain ⟨f, hf, he⟩ := h
  refine ⟨⟨f, hf⟩, ?_⟩
  change (f ⁻¹' {0})ᶜ = _
  rw [he, compl_compl]

/-- Disjoint closures and cozero complements together imply basic disconnectedness. -/
theorem fSpace_cozeroComplemented_basicallyDisconnected [FSpace X] [CozeroComplementedSpace X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  obtain ⟨V, hV, hd, h⟩ := CozeroComplementedSpace.out _ hU
  obtain ⟨f, hu⟩ := cozero_repr hU
  obtain ⟨g, hv⟩ := cozero_repr hV
  have hdisj := FSpace.out f g
  rw [hu, hv] at hdisj
  have hcl : closure U = (closure V)ᶜ := by
    ext x
    refine ⟨fun hx ↦ disjoint_left.mp (hdisj hd) hx, fun hx ↦ ?_⟩
    have hmem := h x
    rw [closure_union] at hmem
    exact hmem.resolve_right hx
  rw [hcl]
  exact isClosed_closure.isOpen_compl

/-- Cozero sets are open, so extremal disconnectedness implies basic disconnectedness. -/
theorem extremallyDisconnected_basicallyDisconnected [ExtremallyDisconnected X] :
    BasicallyDisconnectedSpace X :=
  ⟨fun _ h ↦ ExtremallyDisconnected.open_closure _ h.isOpen⟩

/-- In a P-space all zero sets are open. -/
theorem pSpace_basicallyDisconnected [PSpace X] : BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  have hu := hU.isOpen
  obtain ⟨f, hf, h⟩ := hU
  have ho : IsOpen Uᶜ := h ▸ isOpen_of_isGδ (isClosed_singleton.isGδ.preimage hf)
  rw [(isOpen_compl_iff.mp ho).closure_eq]
  exact hu

/-- On a strongly connected space a cozero set is empty or the entire space. -/
theorem stronglyConnected_basicallyDisconnected [StronglyConnectedSpace X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp
  obtain ⟨f, hf, h⟩ := hU
  have hu : U = univ := by
    apply eq_univ_of_forall
    intro y
    by_contra hy
    have hy' : y ∈ f ⁻¹' {0} := h.symm ▸ hy
    exact (show x ∈ Uᶜ from h ▸ (show x ∈ f ⁻¹' {0} from
      (StronglyConnectedSpace.apply_eq_apply ⟨f, hf⟩ x y).trans hy')) hx
  simp [hu]

/-- In a normal space disjoint closures can be enlarged to disjoint zero sets. -/
theorem normal_fSpace_zeroSetF [NormalSpace X] [FSpace X] : ZeroSetFSpace X := by
  constructor
  intro U V hU hV hd
  obtain ⟨f, rfl⟩ := cozero_repr hU
  obtain ⟨g, rfl⟩ := cozero_repr hV
  obtain ⟨k, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
    isClosed_closure (FSpace.out f g hd)
  refine ⟨_, _, ⟨k, k.continuous, rfl⟩, ⟨fun x ↦ k x - 1, k.continuous.sub continuous_const, rfl⟩,
    fun _ hx ↦ h0 (subset_closure hx), fun _ hx ↦ sub_eq_zero.mpr (h1 (subset_closure hx)), ?_⟩
  exact disjoint_left.mpr fun {x} (hx : k x = 0) (hy : k x - 1 = 0) ↦
    zero_ne_one (hx.symm.trans (sub_eq_zero.mp hy))

private theorem zero_fibre_pi {ι : Type*} [Countable ι] (f : ι → C(X, ℝ)) :
    IsZeroSet {x | ∀ i, f i x = 0} := by
  let _ : MetricSpace (ι → ℝ) := TopologicalSpace.metrizableSpaceMetric (ι → ℝ)
  refine ⟨fun x ↦ dist (fun i ↦ f i x) 0,
    (continuous_pi fun i ↦ (f i).continuous).dist continuous_const, ?_⟩
  ext x
  simp [funext_iff]

/-- In a perfectly normal space every closed set is a zero set. -/
theorem isZeroSet_of_closed_perfectlyNormal [PerfectlyNormalSpace X] (h : IsClosed U) :
    IsZeroSet U := by
  obtain ⟨W, ho, he⟩ := h.isGδ.eq_iInter_nat
  have hex (n : ℕ) : ∃ f : C(X, ℝ), EqOn f 0 U ∧ EqOn f 1 (W n)ᶜ := by
    have hs : U ⊆ W n := he.symm ▸ iInter_subset W n
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed h
      (ho n).isClosed_compl (disjoint_compl_right.mono_left hs)
    exact ⟨f, h0, h1⟩
  choose f hf hg using hex
  have hu : U = {x | ∀ n, f n x = 0} := by
    ext x
    refine ⟨fun hx n ↦ hf n hx, fun hx ↦ ?_⟩
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hn
    exact zero_ne_one ((hx n).symm.trans (hg n hn))
  rw [hu]
  exact zero_fibre_pi f

/-- The exterior of a cozero set in a perfectly normal space is itself cozero. -/
theorem perfectlyNormal_cozeroComplemented [PerfectlyNormalSpace X] :
    CozeroComplementedSpace X := by
  constructor
  intro U _
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_closure
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

/-- Countable unions of cozero sets are cozero. -/
theorem isCozero_sUnion {S : Set (Set X)} (hc : S.Countable) (h : ∀ s ∈ S, IsCozero s) :
    IsCozero (⋃₀ S) := by
  have := hc.to_subtype
  choose f hf using fun s : S ↦ cozero_repr (h _ s.property)
  have he : (⋃₀ S)ᶜ = {x | ∀ s : S, f s x = 0} := by
    ext x
    simp only [mem_compl_iff, mem_sUnion, not_exists, not_and, mem_ofPred_eq]
    have hh (s : S) : f s x = 0 ↔ x ∉ s.val := by
      have h' : f s x ≠ 0 ↔ x ∈ s.val := Set.ext_iff.mp (hf s) x
      exact (not_not.symm.trans (not_congr h'))
    simp only [hh, Subtype.forall]
  unfold IsCozero
  rw [he]
  exact zero_fibre_pi f

/-- A maximal disjoint family of nonempty cozero sets outside a prescribed cozero set
is countable and its union forms a cozero complement. -/
theorem completelyRegular_ccc_cozeroComplemented [CompletelyRegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := by
  classical
  constructor
  intro U _
  let good : Set (Set X) := {V | IsCozero V ∧ V.Nonempty ∧ Disjoint U V}
  obtain ⟨S, ⟨hs, hd⟩, hm⟩ :=
    zorn_subset {S : Set (Set X) | S ⊆ good ∧ S.PairwiseDisjoint id} fun c hc ht ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
      intro A ha B hb hne
      obtain ⟨s, hsc, has⟩ := mem_sUnion.mp ha
      obtain ⟨t, htc, hbt⟩ := mem_sUnion.mp hb
      rcases ht.total hsc htc with h | h
      · exact (hc htc).2 (h has) hbt hne
      · exact (hc hsc).2 has (h hbt) hne
  have hcount := hccc S (fun _ h ↦ ⟨(hs h).1.isOpen, (hs h).2.1⟩) hd
  refine ⟨⋃₀ S, isCozero_sUnion hcount (fun _ h ↦ (hs h).1),
    disjoint_sUnion_right.mpr (fun _ h ↦ (hs h).2.2), fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x _ isClosed_closure hx
  let k : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ) - 1,
    (continuous_subtypeVal.comp hf).sub continuous_const⟩
  let V := {y | k y ≠ 0}
  have hxV : x ∈ V := by simp [V, k, h0]
  have hdisj : Disjoint (U ∪ ⋃₀ S) V := by
    refine disjoint_left.mpr fun {y} hy hyV ↦ hyV ?_
    have he : f y = 1 := h1 (subset_closure hy)
    simp [k, he]
  have hadd : insert V S ⊆ good ∧ (insert V S).PairwiseDisjoint id := by
    refine ⟨insert_subset ⟨cozero_ne k, ⟨x, hxV⟩, hdisj.mono_left subset_union_left⟩ hs, ?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hd, fun W hW _ ↦ hdisj.symm.mono_right
      ((subset_sUnion_of_mem hW).trans subset_union_right)⟩
  have hv : V ∈ S := hm hadd (subset_insert V S) (mem_insert V S)
  exact hx (subset_closure (Or.inr (mem_sUnion.mpr ⟨V, hv, hxV⟩)))

end TopologyByExample
