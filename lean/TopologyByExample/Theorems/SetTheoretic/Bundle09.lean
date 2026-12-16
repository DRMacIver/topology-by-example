/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Zorn
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Tauto
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle09`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DenseFilterData
section _Consolidated_001

/-!
# Maximal filters of dense sets with decreasing tails

A countable base in a dense open subspace allows simultaneous selection of countably many
dense disjoint sets. Their tails generate a filter admitting a maximal dense extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseFilterExpansion

variable {X : Type*} [TopologicalSpace X]

/-- Data for a refinement on a dense open core. -/
structure Data (X : Type*) [TopologicalSpace X] where
  /-- An open set where the topology can be refined. -/
  core : Set X
  isOpen_core : IsOpen core
  dense_core : Dense core
  /-- Maximal filter among filters consisting of dense sets. -/
  filter : Filter X
  dense_mem : ∀ {s}, s ∈ filter → Dense s
  mem_of_inter_dense : ∀ {s}, (∀ t ∈ filter, Dense (t ∩ s)) → s ∈ filter
  /-- A decreasing sequence of filter members with empty intersection. -/
  tails : ℕ → Set X
  mem_tails : ∀ n, tails n ∈ filter
  antitone_tails : Antitone tails
  iInter_tails : ⋂ n, tails n = ∅
  tails_subset : ∀ n, tails n ⊆ core
  dense_compl_tail : Dense (tails 1)ᶜ

private theorem exists_maxFilter {f : Filter X} (hf : ∀ s ∈ f, Dense s) :
    ∃ g ≤ f, (∀ s ∈ g, Dense s) ∧ ∀ s, (∀ t ∈ g, Dense (t ∩ s)) → s ∈ g := by
  classical
  let A : Set (Filter X) := {g | ∀ s ∈ g, Dense s}
  obtain ⟨g, hgf, hg, hmin⟩ := zorn_ge_nonempty₀ A (by
    intro c hc hchain a ha
    have hd : DirectedOn (· ≥ ·) c := hchain.directedOn
    have hn : Nonempty c := ⟨⟨a, ha⟩⟩
    refine ⟨sInf c, ?_, fun z hz ↦ sInf_le hz⟩
    intro u hu
    rw [sInf_eq_iInf', mem_iInf_of_directed hd.directed_val] at hu
    obtain ⟨i, hi⟩ := hu
    exact hc i.property u hi) f hf
  refine ⟨g, hgf, hg, fun s hs ↦ ?_⟩
  have h : g ⊓ 𝓟 s ∈ A := by
    intro u hu
    obtain ⟨v, hv, w, hw, he⟩ := mem_inf_iff.mp hu
    rw [he]
    exact (hs v hv).mono (inter_subset_inter_right v hw)
  exact hmin h inf_le_left ((inf_le_right : g ⊓ 𝓟 s ≤ 𝓟 s) (mem_principal.mpr Subset.rfl))

private noncomputable def freshSequence {Y : Type*} [DecidableEq Y] (B : ℕ → Set Y)
    (h : ∀ n, (B n).Infinite) : ℕ → Y
  | n => ((h n).exists_notMem_finset
      (Finset.univ.image (fun i : Fin n ↦ freshSequence B h i))).choose

private theorem freshSequence_spec {Y : Type*} [DecidableEq Y] (B : ℕ → Set Y)
    (h : ∀ n, (B n).Infinite) :
    (∀ n, freshSequence B h n ∈ B n) ∧ Function.Injective (freshSequence B h) := by
  classical
  have specs (n : ℕ) := ((h n).exists_notMem_finset
      (Finset.univ.image (fun i : Fin n ↦ freshSequence B h i))).choose_spec
  have hn (m n : ℕ) (hm : m < n) : freshSequence B h m ≠ freshSequence B h n := by
    intro he
    have hh := (specs n).2
    apply hh
    apply Finset.mem_image.mpr
    refine ⟨⟨m,hm⟩, Finset.mem_univ _, ?_⟩
    exact he.trans (freshSequence.eq_1 B h n)
  refine ⟨fun n ↦ (freshSequence.eq_1 B h n) ▸ (specs n).1, fun i j hij ↦ ?_⟩
  rcases lt_trichotomy i j with hl | he | hg
  · exact (hn i j hl hij).elim
  · exact he
  · exact (hn j i hg hij.symm).elim

/-- Construct filter data from a crowded, connected ambient space and a second-countable core. -/
theorem coreData_nonempty [T1Space X] [Nontrivial X] [PreconnectedSpace X]
    (G : Set X) (ho : IsOpen G) (hd : Dense G) [SecondCountableTopology G] :
    Nonempty {d : Data X // d.core = G} := by
  classical
  have hnG : Nonempty G := hd.nonempty.to_subtype
  have hnB : Nonempty (countableBasis G) := by
    obtain ⟨U, hu, -, -⟩ :=
      (isBasis_countableBasis G).exists_subset_of_mem_open (a := Classical.choice hnG)
        (mem_univ _) isOpen_univ
    exact ⟨⟨U, hu⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat (countableBasis G)
  let B (n : ℕ) : Set X := Subtype.val '' ((b (Nat.unpair n).1).val)
  have hB n : IsOpen (B n) :=
    ho.isOpenMap_subtypeVal _ (isOpen_of_mem_countableBasis (b _).property)
  have hi n : (B n).Infinite := by
    intro hfin
    obtain ⟨x, hx⟩ := (nonempty_of_mem_countableBasis (b (Nat.unpair n).1).property).image
      (Subtype.val : G → X)
    have hcl : IsClopen ({x} : Set X) :=
      ⟨isClosed_singleton, isOpen_singleton_of_finite_mem_nhds x ((hB n).mem_nhds hx) hfin⟩
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (show y ∈ ({x} : Set X) by rw [hcl.eq_univ (singleton_nonempty x)]; trivial)
  let a := freshSequence B hi
  obtain ⟨ha, hinj⟩ := freshSequence_spec B hi
  let T (k : ℕ) := a '' {n | k ≤ (Nat.unpair n).2}
  have hdrow (k : ℕ) : Dense (a '' {n | (Nat.unpair n).2 = k}) := by
    rw [dense_iff_inter_open]
    intro U hu hU
    obtain ⟨x, hxG, hxU⟩ := hd.exists_mem_open hu hU
    obtain ⟨V, hV, _, hVU⟩ := (isBasis_countableBasis G).exists_subset_of_mem_open
      (a := (⟨x,hxG⟩ : G)) (show (⟨x,hxG⟩ : G) ∈ Subtype.val ⁻¹' U from hxU)
      (hu.preimage continuous_subtypeVal)
    obtain ⟨i, hii⟩ := hb ⟨V, hV⟩
    let n := Nat.pair i k
    have hV' : B n = Subtype.val '' V := by simp [B, n, hii]
    have ham := hV' ▸ ha n
    obtain ⟨y, hy, he⟩ := ham
    exact ⟨a n, (show a n ∈ U by change freshSequence B hi n ∈ U; rw [← he]; exact hVU hy),
      n, by simp [n], rfl⟩
  have hanti : Antitone T := fun _ _ h ↦ image_mono (fun _ hn ↦ h.trans hn)
  have htd k : Dense (T k) := by
    apply (hdrow k).mono (image_mono ?_)
    intro n hn
    exact le_of_eq (show (Nat.unpair n).2 = k from hn).symm
  let f : Filter X := ⨅ k, 𝓟 (T k)
  have hdir : Directed (· ≥ ·) (fun k ↦ 𝓟 (T k)) :=
    fun k l ↦ ⟨max k l, principal_mono.mpr (hanti (le_max_left ..)),
      principal_mono.mpr (hanti (le_max_right ..))⟩
  have hfd s (hs : s ∈ f) : Dense s := by
    obtain ⟨i, hi⟩ := (mem_iInf_of_directed hdir s).mp hs
    exact (htd i).mono hi
  obtain ⟨g, hgf, hgd, hgm⟩ := exists_maxFilter hfd
  refine ⟨⟨⟨G, ho, hd, g, fun h ↦ hgd _ h, fun h ↦ hgm _ h, T,
    fun n ↦ hgf ((iInf_le _ n : f ≤ 𝓟 (T n)) (mem_principal.mpr Subset.rfl)),
    hanti, ?_, ?_, ?_⟩, rfl⟩⟩
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, -, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨j, hj, he⟩ := mem_iInter.mp hx ((Nat.unpair i).2+1)
    exact Nat.not_succ_le_self _ (hinj he ▸ hj)
  · rintro k _ ⟨n, -, rfl⟩
    obtain ⟨y, -, hy⟩ := ha n
    change freshSequence B hi n ∈ G
    rw [← hy]
    exact y.property
  · apply (hdrow 0).mono
    rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, he⟩
    have hh := hinj he
    change 1 ≤ (Nat.unpair j).2 at hj
    change (Nat.unpair i).2 = 0 at hi
    rw [hh, hi] at hj
    omega

/-- Filter data carried by the specified core. -/
def ofCore [T1Space X] [Nontrivial X] [PreconnectedSpace X]
    (G : Set X) (ho : IsOpen G) (hd : Dense G) [SecondCountableTopology G] : Data X :=
  (Classical.choice (coreData_nonempty G ho hd)).val

@[simp] theorem ofCore_core [T1Space X] [Nontrivial X] [PreconnectedSpace X]
    (G : Set X) (ho : IsOpen G) (hd : Dense G) [SecondCountableTopology G] :
    (ofCore G ho hd).core = G :=
  (Classical.choice (coreData_nonempty G ho hd)).property

end TopologyByExample.DenseFilterExpansion

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DenseFilterExpansion
section _Consolidated_002

/-!
# Refining a topology by a maximal filter of dense sets

On a specified open region we adjoin the members of a dense filter. Basic open sets retain
the closure of their original open support. Maximality then controls the connected subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseFilterExpansion.Data

variable {X : Type*} [TopologicalSpace X] (d : Data X) (s : Set X)

/-- A point of the refined space. The mask specifies where filter sets are adjoined. -/
@[nolint unusedArguments]
def Space (_ : Data X) (_ : Set X) := X

/-- The underlying bijection to the original space. -/
def forget : d.Space s ≃ X := Equiv.refl _

instance [Nontrivial X] : Nontrivial (d.Space s) := (d.forget s).surjective.nontrivial

instance : TopologicalSpace (d.Space s) where
  IsOpen W := ∀ x ∈ W, ∃ O : Set X, IsOpen O ∧ d.forget s x ∈ O ∧
    ∃ H ∈ d.filter, d.forget s x ∈ H ∧ (d.forget s x ∉ s → H = univ) ∧
      (d.forget s) ⁻¹' (O ∩ H) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, univ, univ_mem, trivial,
    fun _ ↦ rfl, subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV x hx
    obtain ⟨O, hO, hxO, H, hH, hxH, hu, hsub⟩ := hU x hx.1
    obtain ⟨P, hP, hxP, K, hK, hxK, hv, hsub'⟩ := hV x hx.2
    refine ⟨O ∩ P, hO.inter hP, ⟨hxO,hxP⟩, H ∩ K, inter_mem hH hK, ⟨hxH,hxK⟩,
      fun h ↦ by simp [hu h, hv h], ?_⟩
    intro y hy
    exact ⟨hsub ⟨hy.1.1,hy.2.1⟩, hsub' ⟨hy.1.2,hy.2.2⟩⟩
  isOpen_sUnion := by
    intro a ha x hx
    obtain ⟨U, hUa, hxU⟩ := hx
    obtain ⟨O, hO, hxO, H, hH, hxH, hu, hsub⟩ := ha U hUa x hxU
    exact ⟨O,hO,hxO,H,hH,hxH,hu,hsub.trans (subset_sUnion_of_mem hUa)⟩

theorem continuous_forget : Continuous (d.forget s) :=
  continuous_def.mpr fun U hu _ hx ↦ ⟨U, hu, hx, univ, univ_mem, trivial, fun _ ↦ rfl,
    preimage_mono inter_subset_left⟩

instance [T2Space X] : T2Space (d.Space s) :=
  .of_injective_continuous (d.forget s).injective (d.continuous_forget s)

instance [T25Space X] : T25Space (d.Space s) :=
  .of_injective_continuous (d.forget s).injective (d.continuous_forget s)

theorem open_filter_inter {O H : Set X} (hO : IsOpen O) (hos : O ⊆ s) (hH : H ∈ d.filter) :
    IsOpen ((d.forget s) ⁻¹' (O ∩ H)) :=
  fun _ hx ↦ ⟨O,hO,hx.1,H,hH,hx.2,fun hn ↦ (hn (hos hx.1)).elim, Subset.rfl⟩

/-- The old support of a refined open set is covered by its closure. -/
theorem closure_support {O H : Set X} (hO : IsOpen O) (hH : H ∈ d.filter) :
    (d.forget s) ⁻¹' closure O ⊆ closure ((d.forget s) ⁻¹' (O ∩ H)) := by
  intro x hx
  rw [mem_closure_iff]
  intro W hW hxW
  obtain ⟨V, hV, hxV, K, hK, -, -, hsub⟩ := hW x hxW
  have hmeet : (V ∩ O).Nonempty :=
    (mem_closure_iff.mp (show d.forget s x ∈ closure O from hx)) V hV hxV
  obtain ⟨y, ⟨hyH,hyK⟩, hyV,hyO⟩ :=
    (d.dense_mem (inter_mem hH hK)).exists_mem_open (hV.inter hO) hmeet
  exact ⟨(d.forget s).symm y, hsub (show y ∈ V ∩ K from ⟨hyV,hyK⟩), hyO,hyH⟩

/-- A refined open neighbourhood contains the original support up to taking closure. -/
theorem support_of_nhds {W : Set (d.Space s)} {x : d.Space s} (hW : W ∈ 𝓝 x) :
    ∃ O : Set X, IsOpen O ∧ d.forget s x ∈ O ∧
      (d.forget s) ⁻¹' closure O ⊆ closure W := by
  obtain ⟨V, hVW, hV, hxV⟩ := mem_nhds_iff.mp hW
  obtain ⟨O, hO, hxO, H, hH, -, -, hsub⟩ := hV x hxV
  exact ⟨O, hO, hxO, (d.closure_support s hO hH).trans (closure_mono (hsub.trans hVW))⟩

/-- Open neighbourhoods in the old topology suffice for maps to regular spaces. -/
theorem continuous_to_regular {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : d.Space s → Y} (hf : Continuous f) : Continuous (f ∘ (d.forget s).symm) := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt]
  apply (closed_nhds_basis (f ((d.forget s).symm x))).tendsto_right_iff.mpr
  rintro C ⟨hC, hclosed⟩
  obtain ⟨O, ho, hx, hsub⟩ := d.support_of_nhds s (hf.continuousAt.preimage_mem_nhds hC)
  apply mem_of_superset (ho.mem_nhds hx)
  intro y hy
  change (d.forget s).symm y ∈ f ⁻¹' C
  rw [← (hclosed.preimage hf).closure_eq]
  exact hsub (a := (d.forget s).symm y) (show y ∈ closure O from subset_closure hy)

theorem functionallyHausdorff_iff :
    FunctionallyHausdorffSpace (d.Space s) ↔ FunctionallyHausdorffSpace X := by
  constructor <;> intro h
  · constructor
    intro x y hxy
    obtain ⟨f, hf, hg⟩ := h.exists_continuousMap ((d.forget s).symm x)
      ((d.forget s).symm y) ((d.forget s).symm.injective.ne hxy)
    exact ⟨⟨_, d.continuous_to_regular s f.continuous⟩, hf, hg⟩
  · constructor
    intro x y hxy
    obtain ⟨f, hf, hg⟩ := h.exists_continuousMap _ _ ((d.forget s).injective.ne hxy)
    exact ⟨⟨_, f.continuous.comp (d.continuous_forget s)⟩, hf, hg⟩

theorem not_stronglyConnected (h : ¬StronglyConnectedSpace X) :
    ¬StronglyConnectedSpace (d.Space s) := by
  intro h'
  apply h
  constructor
  intro f x y
  exact h'.apply_eq_apply ⟨_, f.continuous.comp (d.continuous_forget s)⟩
    ((d.forget s).symm x) ((d.forget s).symm y)

theorem t25Space_of_expansion [T25Space (d.Space s)] : T25Space X where
  t2_5 := by
    intro x y hxy
    obtain ⟨U,hU,V,hV,hdis⟩ :=
      exists_nhds_disjoint_closure ((d.forget s).symm.injective.ne hxy)
    obtain ⟨O, hO, hx, ho⟩ := d.support_of_nhds s hU
    obtain ⟨P, hP, hy, hp⟩ := d.support_of_nhds s hV
    apply ((𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure).2
    refine ⟨O,hO.mem_nhds hx,P,hP.mem_nhds hy,Set.disjoint_left.mpr ?_⟩
    intro z hz hz'
    exact Set.disjoint_left.mp hdis (ho (a := (d.forget s).symm z) hz)
      (hp (a := (d.forget s).symm z) hz')

theorem not_regular (hs : d.core ⊆ s) (hsopen : IsOpen s) [Nonempty X] :
    ¬RegularSpace (d.Space s) := by
  intro h
  have he := d.open_filter_inter s hsopen Subset.rfl (d.mem_tails 1)
  obtain ⟨a,ha⟩ := (d.dense_mem (d.mem_tails 1)).nonempty
  have hsa := hs (d.tails_subset 1 ha)
  have hmem := he.mem_nhds (x := (d.forget s).symm a) (show a ∈ s ∩ d.tails 1 from ⟨hsa,ha⟩)
  obtain ⟨V, hV, hVC, hsub⟩ := exists_mem_nhds_isClosed_subset hmem
  obtain ⟨O, ho, hx, hv⟩ := d.support_of_nhds s hV
  obtain ⟨z, hz, hoz⟩ := d.dense_compl_tail.exists_mem_open ho ⟨a,hx⟩
  have hcl := hv (a := (d.forget s).symm z) (show z ∈ closure O from subset_closure hoz)
  rw [hVC.closure_eq] at hcl
  exact hz (hsub hcl).2

theorem countablyMetacompactSpace : CountablyMetacompactSpace (d.Space univ) := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F _ hm hF
  let V (n : ℕ) : Set (d.Space univ) := (d.forget univ) ⁻¹' d.tails n ∪ F n
  refine ⟨V, fun n ↦ ?_, fun _ ↦ subset_union_right, ?_⟩
  · have hopen := d.open_filter_inter (univ : Set X) isOpen_univ Subset.rfl
      (mem_of_superset (d.mem_tails n) (subset_union_left (t := d.forget univ '' F n)))
    simpa [V, preimage_union] using hopen
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n,hn⟩ : ∃ n, d.forget univ x ∉ d.tails n := by
      by_contra! h
      exact d.iInter_tails.subset (mem_iInter.mpr h)
    obtain ⟨m,hm'⟩ : ∃ m, x ∉ F m := by
      by_contra! h
      exact hF.subset (mem_iInter.mpr h)
    rcases mem_iInter.mp hx (max n m) with h | h
    · exact hn (d.antitone_tails (le_max_left ..) h)
    · exact hm' (hm (le_max_right ..) h)

instance [PreconnectedSpace X] : PreconnectedSpace (d.Space s) := by
  apply preconnectedSpace_of_forall_constant
  intro f hf x y
  have hc := (IsLocallyConstant.iff_continuous _).mpr (d.continuous_to_regular s hf)
  exact hc.apply_eq_of_preconnectedSpace (d.forget s x) (d.forget s y)

/-- Closed embeddings disjoint from the region of refinement lift through the bijection. -/
theorem isClosedEmbedding_lift {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (hmiss : ∀ y, f y ∉ s) :
    IsClosedEmbedding ((d.forget s).symm ∘ f) := by
  have hcont : Continuous ((d.forget s).symm ∘ f) := by
    apply continuous_def.mpr
    intro U hU
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨O, ho, hfo, H, -, -, hu, hsub⟩ := hU _ hy
    rw [hu (hmiss y)] at hsub
    apply mem_of_superset ((ho.preimage hf.continuous).mem_nhds hfo)
    exact fun z hz ↦ hsub (show f z ∈ O ∩ univ from ⟨hz,trivial⟩)
  refine ⟨IsEmbedding.of_comp hcont (d.continuous_forget s) hf.isEmbedding, ?_⟩
  have heq : range ((d.forget s).symm ∘ f) = (d.forget s) ⁻¹' range f := by
    ext z
    constructor <;> rintro ⟨y, rfl⟩ <;> exact ⟨y,rfl⟩
  exact heq ▸ hf.isClosed_range.preimage (d.continuous_forget s)

variable [T2Space X] [WidelyConnectedSpace X]

/-- Every nondegenerate connected subset of the expansion belongs to the maximal filter. -/
theorem image_mem_filter_of_preconnected (hs : d.core ⊆ s) {C : Set (d.Space s)}
    (hconn : IsPreconnected C) (hbig : ¬C.Subsingleton) :
    d.forget s '' C ∈ d.filter := by
  classical
  have hd : Dense (d.forget s '' C) :=
    WidelyConnectedSpace.dense_of_preconnected _
      (hconn.image _ (d.continuous_forget s).continuousOn) fun h ↦ hbig fun x hx y hy ↦
        (d.forget s).injective (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  apply d.mem_of_inter_dense
  intro H hH
  apply dense_iff_inter_open.mpr
  intro U hU hUne
  by_contra hmiss
  obtain ⟨_, ⟨x,hx,rfl⟩, hxUG⟩ := hd.exists_mem_open (hU.inter d.isOpen_core)
    (d.dense_core.inter_open_nonempty U hU hUne)
  let P := (d.forget s) ⁻¹' ((U ∩ d.core) ∩ (H ∪ {d.forget s x}))
  have hP : IsOpen P := d.open_filter_inter s (hU.inter d.isOpen_core)
    (inter_subset_right.trans hs) (mem_of_superset hH subset_union_left)
  have hxP : x ∈ P := ⟨hxUG, Or.inr rfl⟩
  have hsingle (y : d.Space s) (hy : y ∈ C) (hyP : y ∈ P) : y = x := by
    rcases hyP.2 with hyH | he
    · exact (hmiss ⟨_,hyP.1.1,hyH,mem_image_of_mem _ hy⟩).elim
    · exact (d.forget s).injective he
  have hcx : ∃ y ∈ C, y ≠ x := by
    by_contra! h
    exact hbig fun y hy z hz ↦ (h y hy).trans (h z hz).symm
  obtain ⟨y,hy,hyx⟩ := hcx
  obtain ⟨z, hz, hzP, hzx⟩ := hconn P {x}ᶜ hP isOpen_compl_singleton
    (by
      intro z _
      by_cases h : z = x
      · exact Or.inl (h ▸ hxP)
      · exact Or.inr h)
    ⟨x,hx,hxP⟩ ⟨y,hy,hyx⟩
  exact hzx (hsingle z hz hzP)

/-- Nondegenerate connected subsets remain dense in the expanded topology. -/
theorem widelyConnectedSpace (hs : d.core ⊆ s) : WidelyConnectedSpace (d.Space s) where
  dense_of_preconnected C hc hb := by
    have hm := d.image_mem_filter_of_preconnected s hs hc hb
    apply dense_iff_inter_open.mpr
    rintro W hW ⟨x,hx⟩
    obtain ⟨O, ho, hxO, H, hH, -, -, hsub⟩ := hW x hx
    obtain ⟨_, ⟨⟨y,hy,rfl⟩,hyH⟩,hyO⟩ :=
      (d.dense_mem (inter_mem hm hH)).exists_mem_open ho ⟨_,hxO⟩
    exact ⟨y,hsub ⟨hyO,hyH⟩,hy⟩

/-- Two nondegenerate connected subsets meet, so one part of any connected partition is a
singleton or empty. -/
theorem biconnectedSpace (hs : d.core ⊆ s) : BiconnectedSpace (d.Space s) where
  partition_subsingleton A B ha hb hdis _ := by
    classical
    by_cases h : A.Subsingleton
    · exact Or.inl h
    right
    by_contra hb'
    obtain ⟨a, -, -, -, -⟩ := Set.not_subsingleton_iff.mp h
    have : Nonempty X := ⟨d.forget s a⟩
    have hA := d.image_mem_filter_of_preconnected s hs ha h
    have hB := d.image_mem_filter_of_preconnected s hs hb hb'
    obtain ⟨_, ⟨x,hx,rfl⟩, ⟨y,hy,hyx⟩⟩ := (d.dense_mem (inter_mem hA hB)).nonempty
    exact Set.disjoint_left.mp hdis hx ((d.forget s).injective hyx ▸ hy)

theorem not_hasDispersionPoint [Nontrivial X] (hs : d.core ⊆ s) :
    ¬HasDispersionPoint (d.Space s) := by
  have := d.widelyConnectedSpace s hs
  exact WidelyConnectedSpace.not_hasDispersionPoint

end TopologyByExample.DenseFilterExpansion.Data

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerBoundaries
section _Consolidated_003

/-!
# Separating sets and Miller's boundary obstruction

A separating set has complement partitioned into two nonempty open sets.
Every dense connected set meets it. Failure of property B for a family of
such separators therefore makes a widely connected space biconnected.
Together with the puncture theorem this gives Miller's final implication,
independently of the substantial geometric and transfinite construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerTheory

variable {X : Type*} [TopologicalSpace X]

/-- A closed set whose complement has a nontrivial open separation. -/
def SeparatingSet (F : Set X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
    U.Nonempty ∧ V.Nonempty ∧ U ∪ V = Fᶜ

/-- Separating sets are closed. -/
theorem SeparatingSet.isClosed {F : Set X} (hF : SeparatingSet F) : IsClosed F := by
  obtain ⟨U, V, hU, hV, _, _, _, hcov⟩ := hF
  rw [← isOpen_compl_iff, ← hcov]
  exact hU.union hV

/-- A dense connected set meets every separating set. -/
theorem SeparatingSet.inter_nonempty {F S : Set X} (hF : SeparatingSet F)
    (hS : IsPreconnected S) (hd : Dense S) : (F ∩ S).Nonempty := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcov⟩ := hF
  by_contra h
  have hsub : S ⊆ U ∪ V := by
    intro x hx
    rw [hcov]
    exact fun hxF ↦ h ⟨x, hxF, hx⟩
  obtain ⟨u, huS, huU⟩ := hd.exists_mem_open hU hUne
  obtain ⟨v, hvS, hvV⟩ := hd.exists_mem_open hV hVne
  obtain ⟨x, _, hxU, hxV⟩ := hS U V hU hV hsub ⟨u, huS, huU⟩ ⟨v, hvS, hvV⟩
  exact disjoint_left.mp hdis hxU hxV

/-- Restricting a separator to a dense subspace still separates that subspace. -/
theorem SeparatingSet.preimage_subtype {F M : Set X} (hF : SeparatingSet F) (hM : Dense M) :
    SeparatingSet ((Subtype.val : M → X) ⁻¹' F) := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcov⟩ := hF
  obtain ⟨u, huM, huU⟩ := hM.exists_mem_open hU hUne
  obtain ⟨v, hvM, hvV⟩ := hM.exists_mem_open hV hVne
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, hdis.preimage Subtype.val,
    ⟨⟨u, huM⟩, huU⟩, ⟨⟨v, hvM⟩, hvV⟩, ?_⟩
  rw [← preimage_union, hcov, preimage_compl]

/-- Property B is a two-colouring meeting each member of the family in both colours. -/
def HasPropertyB (F : Set (Set X)) : Prop :=
  ∃ Q : Set X, ∀ B ∈ F, (B ∩ Q).Nonempty ∧ (B \ Q).Nonempty

omit [TopologicalSpace X] in
/-- Failure of property B means every transversal exhausts a member of the family. -/
theorem not_hasPropertyB_iff (F : Set (Set X)) : ¬HasPropertyB F ↔
    ∀ Q : Set X, (∀ B ∈ F, (B ∩ Q).Nonempty) → ∃ B ∈ F, B ⊆ Q := by
  classical
  constructor
  · intro h Q hQ
    by_contra hn
    push Not at hn
    apply h
    refine ⟨Q, fun B hB ↦ ⟨hQ B hB, ?_⟩⟩
    obtain ⟨x, hxB, hxQ⟩ := not_subset.mp (hn B hB)
    exact ⟨x, hxB, hxQ⟩
  · intro h ⟨Q, hQ⟩
    obtain ⟨B, hB, hBQ⟩ := h Q fun B hB ↦ (hQ B hB).1
    obtain ⟨x, hxB, hxQ⟩ := (hQ B hB).2
    exact hxQ (hBQ hxB)

/-- A non-two-colourable family of separators forces wide connectedness to be biconnected. -/
theorem biconnectedSpace_of_not_hasPropertyB [WidelyConnectedSpace X]
    (F : Set (Set X)) (hF : ∀ B ∈ F, SeparatingSet B) (hB : ¬HasPropertyB F) :
    BiconnectedSpace X where
  isPreconnected_univ := isPreconnected_univ
  partition_subsingleton S T hS hT hdis _ := by
    by_cases hSn : S.Subsingleton
    · exact Or.inl hSn
    by_cases hTn : T.Subsingleton
    · exact Or.inr hTn
    apply False.elim
    apply hB
    refine ⟨S, fun B hmem ↦ ⟨(hF B hmem).inter_nonempty hS
      (WidelyConnectedSpace.dense_of_preconnected S hS hSn), ?_⟩⟩
    obtain ⟨x, hxB, hxT⟩ := (hF B hmem).inter_nonempty hT
      (WidelyConnectedSpace.dense_of_preconnected T hT hTn)
    exact ⟨x, hxB, fun hxS ↦ disjoint_left.mp hdis hxS hxT⟩

/-- Miller's boundary obstruction gives biconnectedness without a dispersion point. -/
theorem biconnected_no_dispersion [T1Space X] [Nontrivial X] [WidelyConnectedSpace X]
    (F : Set (Set X)) (hF : ∀ B ∈ F, SeparatingSet B) (hB : ¬HasPropertyB F) :
    BiconnectedSpace X ∧ ¬HasDispersionPoint X :=
  ⟨biconnectedSpace_of_not_hasPropertyB F hF hB, WidelyConnectedSpace.not_hasDispersionPoint⟩

end TopologyByExample.MillerTheory

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerGlobalSeparator
section _Consolidated_004

/-!
# Global connected-separator criterion for compact planar subsets

A compact subset of the complex plane fails to separate two points outside it if and only
if the ratio `(z - a) / (z - b)` admits a continuous complex logarithm on it. Consequently,
any compact planar separator of two points has a connected component that already separates
those two points. For any compact planar set `K` (in particular `MillerPlane.carrier`), a
subset `S ⊆ K` that meets every closed connected planar set whose trace separates `K` is
necessarily preconnected.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter Metric unitInterval

namespace TopologyByExample.MillerPlane

/-- Two points outside a plane set are separated by it if they lie in disjoint open
sets covering its complement. -/
def SeparatesPoints (F : Set ℂ) (a b : ℂ) : Prop :=
  ∃ U V : Set ℂ, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = Fᶜ ∧ a ∈ U ∧ b ∈ V

/-- Tietze extension for complex-valued continuous functions on closed subsets of normal spaces. -/
theorem exists_restrict_eq_complex {X : Type*} [TopologicalSpace X] [T4Space X]
    {s : Set X} (hs : IsClosed s) (f : C(s, ℂ)) :
    ∃ g : C(X, ℂ), ∀ x : s, g x = f x := by
  obtain ⟨gre, hgre⟩ := ContinuousMap.exists_restrict_eq hs
    ⟨fun x ↦ (f x).re, Complex.continuous_re.comp f.continuous⟩
  obtain ⟨gim, hgim⟩ := ContinuousMap.exists_restrict_eq hs
    ⟨fun x ↦ (f x).im, Complex.continuous_im.comp f.continuous⟩
  refine ⟨⟨fun x ↦ (gre x : ℂ) + (gim x : ℂ) * Complex.I, by fun_prop⟩, fun x ↦ ?_⟩
  have h1 : gre x = (f x).re := congrFun (congrArg DFunLike.coe hgre) x
  have h2 : gim x = (f x).im := congrFun (congrArg DFunLike.coe hgim) x
  change (gre x : ℂ) + (gim x : ℂ) * Complex.I = f x
  rw [h1, h2, Complex.re_add_im]

/-- Points in the open unit disk around `1` lie in the slit plane. -/
theorem mem_slitPlane_of_norm_sub_one_lt_one {w : ℂ} (hw : ‖w - 1‖ < 1) :
    w ∈ Complex.slitPlane := by
  left
  have hre : |w.re - 1| ≤ ‖w - 1‖ := by
    simpa [Complex.sub_re, Complex.one_re] using Complex.abs_re_le_norm (w - 1)
  linarith [(abs_le.mp (hre.trans hw.le)).1, abs_lt.mp (hre.trans_lt hw)]

/-- Points in the open unit disk around `1` are nonzero. -/
theorem ne_zero_of_norm_sub_one_lt_one {w : ℂ} (hw : ‖w - 1‖ < 1) : w ≠ 0 := by
  intro h
  subst h
  norm_num at hw

/-- Continuous complex logarithms transport across a nowhere-vanishing homotopy on a
compact metric space. -/
theorem exists_continuous_log_homotopy {X : Type*} [MetricSpace X] [CompactSpace X]
    (H : C(X × I, ℂ)) (hH : ∀ p, H p ≠ 0)
    (g₁ : C(X, ℂ)) (hg₁ : ∀ x, Complex.exp (g₁ x) = H (x, 1)) :
    ∃ g₀ : C(X, ℂ), ∀ x, Complex.exp (g₀ x) = H (x, 0) := by
  by_cases hX : IsEmpty X
  · exact ⟨g₁, fun x ↦ isEmptyElim x⟩
  have : Nonempty X := not_isEmpty_iff.mp hX
  obtain ⟨p₀, _, hp₀⟩ := isCompact_univ.exists_isMinOn (Set.univ_nonempty (α := X × I))
    (continuous_norm.comp H.continuous).continuousOn
  set m : ℝ := ‖H p₀‖
  have hm : 0 < m := norm_pos_iff.mpr (hH p₀)
  have huc : UniformContinuous H := CompactSpace.uniformContinuous_of_continuous H.continuous
  obtain ⟨δ, hδ, hδH⟩ := Metric.uniformContinuous_iff.mp huc m hm
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  set n : ℕ := N + 1
  have hn_pos : (0 : ℝ) < (n : ℝ) := by positivity
  let step : ∀ k ≤ n, I := fun k hk ↦ ⟨(k : ℝ) / (n : ℝ), by
    constructor
    · positivity
    · exact (div_le_one hn_pos).mpr (by exact_mod_cast hk)⟩
  have hrec : ∀ j (hj : j ≤ n),
      ∃ g : C(X, ℂ), ∀ x, Complex.exp (g x) = H (x, step (n - j) (Nat.sub_le n j)) := by
    intro j
    induction j with
    | zero =>
      intro _
      refine ⟨g₁, fun x ↦ ?_⟩
      have hstep : step (n - 0) (Nat.sub_le n 0) = 1 := by
        apply Subtype.ext
        simp [step]
      rw [hstep]
      exact hg₁ x
    | succ j ih =>
      intro hj
      obtain ⟨g, hg⟩ := ih (Nat.le_of_succ_le hj)
      set k := n - (j + 1)
      have hk : k ≤ n := Nat.sub_le n (j + 1)
      have hk1 : k + 1 = n - j := by omega
      have hratio : ∀ x : X,
          ‖H (x, step k hk) / H (x, step (n - j) (Nat.sub_le n j)) - 1‖ < 1 := by
        intro x
        have hdist : dist (x, step k hk) (x, step (n - j) (Nat.sub_le n j)) < δ := by
          rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
          change |(k : ℝ) / (n : ℝ) - ((n - j : ℕ) : ℝ) / (n : ℝ)| < δ
          have hsub : (k : ℝ) / (n : ℝ) - ((n - j : ℕ) : ℝ) / (n : ℝ) = - (1 / (n : ℝ)) := by
            have hcast : ((n - j : ℕ) : ℝ) = (k : ℝ) + 1 := by
              rw [← hk1]
              push_cast
              ring
            rw [hcast]
            field_simp [hn_pos.ne']
            ring
          rw [hsub, abs_neg, abs_of_pos (one_div_pos.mpr hn_pos)]
          simpa [n] using hN
        have hHdist : ‖H (x, step k hk) - H (x, step (n - j) (Nat.sub_le n j))‖ < m := by
          simpa [dist_eq_norm] using hδH hdist
        have hden : m ≤ ‖H (x, step (n - j) (Nat.sub_le n j))‖ :=
          hp₀ (mem_univ (x, step (n - j) (Nat.sub_le n j)))
        have hne : H (x, step (n - j) (Nat.sub_le n j)) ≠ 0 := hH _
        have heq : H (x, step k hk) / H (x, step (n - j) (Nat.sub_le n j)) - 1 =
            (H (x, step k hk) - H (x, step (n - j) (Nat.sub_le n j))) /
              H (x, step (n - j) (Nat.sub_le n j)) := by
          field_simp [hne]
        rw [heq, norm_div]
        exact (div_lt_one (hm.trans_le hden)).mpr (hHdist.trans_le hden)
      let f : X → ℂ := fun x ↦ H (x, step k hk) / H (x, step (n - j) (Nat.sub_le n j))
      have hf_cont : Continuous f := by
        apply Continuous.div
        · exact H.continuous.comp (continuous_id.prodMk continuous_const)
        · exact H.continuous.comp (continuous_id.prodMk continuous_const)
        · intro x
          exact hH _
      have hlog_cont : Continuous (fun x ↦ Complex.log (f x)) := by
        rw [continuous_iff_continuousAt]
        intro x
        exact ContinuousAt.comp (g := Complex.log) (f := f)
          (continuousAt_clog (mem_slitPlane_of_norm_sub_one_lt_one (hratio x)))
          hf_cont.continuousAt
      refine ⟨⟨fun x ↦ g x + Complex.log (f x), g.continuous.add hlog_cont⟩, fun x ↦ ?_⟩
      change Complex.exp (g x + Complex.log (f x)) = H (x, step k hk)
      rw [Complex.exp_add, hg x,
        Complex.exp_log (ne_zero_of_norm_sub_one_lt_one (hratio x))]
      exact mul_div_cancel₀ _ (hH _)
  obtain ⟨g₀, hg₀⟩ := hrec n le_rfl
  refine ⟨g₀, fun x ↦ ?_⟩
  have hstep0 : step (n - n) (Nat.sub_le n n) = 0 := by
    apply Subtype.ext
    simp [step]
  rw [← hstep0]
  exact hg₀ x

/-- The identity inclusion of the complex unit circle has no continuous logarithm. -/
theorem not_exists_continuous_log_circle :
    ¬ ∃ g : C(Circle, ℂ), ∀ z : Circle, Complex.exp (g z) = (z : ℂ) := by
  rintro ⟨g, hg⟩
  let φ : ℝ → ℂ := fun t ↦ g (Circle.exp t)
  have hφ : Continuous φ := g.continuous.comp Circle.exp.continuous
  let u : ℝ → ℝ := fun t ↦ ((φ t).im - t) / (2 * Real.pi)
  have hu : Continuous u := by
    unfold u
    fun_prop
  have hu_int : ∀ t : ℝ, ∃ k : ℤ, u t = (k : ℝ) := by
    intro t
    have hexp : Complex.exp (φ t - (t : ℂ) * Complex.I) = 1 := by
      rw [Complex.exp_sub, hg (Circle.exp t)]
      change Complex.exp ((t : ℂ) * Complex.I) / Complex.exp ((t : ℂ) * Complex.I) = 1
      exact div_self (Complex.exp_ne_zero _)
    obtain ⟨k, hk⟩ := Complex.exp_eq_one_iff.mp hexp
    refine ⟨k, ?_⟩
    have him := congrArg Complex.im hk
    simp only [Complex.sub_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.re_ofNat, Complex.im_ofNat,
      Complex.intCast_re, Complex.intCast_im, mul_one, zero_mul, mul_zero, add_zero,
      sub_zero] at him
    have hpi : 2 * Real.pi ≠ 0 := by positivity
    dsimp [u]
    rw [him]
    field_simp [hpi]
  have hu_eq : u 0 = u (2 * Real.pi) := by
    by_contra hne
    obtain ⟨k₀, hk₀⟩ := hu_int 0
    obtain ⟨k₁, hk₁⟩ := hu_int (2 * Real.pi)
    have hpi_nonneg : (0 : ℝ) ≤ 2 * Real.pi := by positivity
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hmid_mem : (k₀ : ℝ) + 1 / 2 ∈ Icc (u 0) (u (2 * Real.pi)) := by
        rw [hk₀, hk₁] at hlt ⊢
        have hklt : k₀ < k₁ := Int.cast_lt.mp hlt
        have hkle : (k₀ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast Int.add_one_le_iff.mpr hklt
        constructor <;> linarith
      obtain ⟨t, _, ht⟩ := intermediate_value_Icc hpi_nonneg hu.continuousOn hmid_mem
      obtain ⟨k, hk⟩ := hu_int t
      rw [hk] at ht
      have hgt' : (k₀ : ℝ) < (k : ℝ) := by linarith
      have hlt' : (k : ℝ) < (k₀ : ℝ) + 1 := by linarith
      have hk1 : k₀ + 1 ≤ k := Int.add_one_le_iff.mpr (Int.cast_lt.mp hgt')
      have hk2 : k < k₀ + 1 := Int.cast_lt.mp (by exact_mod_cast hlt')
      omega
    · have hmid_mem : (k₁ : ℝ) + 1 / 2 ∈ Icc (u (2 * Real.pi)) (u 0) := by
        rw [hk₀, hk₁] at hgt ⊢
        have hklt : k₁ < k₀ := Int.cast_lt.mp hgt
        have hkle : (k₁ : ℝ) + 1 ≤ (k₀ : ℝ) := by exact_mod_cast Int.add_one_le_iff.mpr hklt
        constructor <;> linarith
      obtain ⟨t, _, ht⟩ := intermediate_value_Icc' hpi_nonneg hu.continuousOn hmid_mem
      obtain ⟨k, hk⟩ := hu_int t
      rw [hk] at ht
      have hgt' : (k₁ : ℝ) < (k : ℝ) := by linarith
      have hlt' : (k : ℝ) < (k₁ : ℝ) + 1 := by linarith
      have hk1 : k₁ + 1 ≤ k := Int.add_one_le_iff.mpr (Int.cast_lt.mp hgt')
      have hk2 : k < k₁ + 1 := Int.cast_lt.mp (by exact_mod_cast hlt')
      omega
  have hφ_eq : φ (2 * Real.pi) = φ 0 := by
    dsimp [φ]
    congr 1
    apply Subtype.ext
    change Complex.exp (((2 * Real.pi : ℝ) : ℂ) * Complex.I) =
      Complex.exp (((0 : ℝ) : ℂ) * Complex.I)
    push_cast
    simp [Complex.exp_two_pi_mul_I]
  dsimp [u] at hu_eq
  rw [hφ_eq] at hu_eq
  have hpi : 2 * Real.pi ≠ 0 := by positivity
  have h0 : (φ 0).im - 0 = (φ 0).im - 2 * Real.pi := by
    exact (div_left_inj₀ hpi).mp hu_eq
  linarith [Real.pi_pos]

/-- If a closed planar set does not separate two points outside it, they are joined by
a path in its complement. -/
theorem exists_path_compl_of_not_separatesPoints {F : Set ℂ} (hFc : IsClosed F)
    {a b : ℂ} (ha : a ∉ F) (hb : b ∉ F) (hnot : ¬SeparatesPoints F a b) :
    ∃ γ : Path a b, ∀ t : I, γ t ∉ F := by
  let W : Set ℂ := connectedComponentIn Fᶜ a
  have hWopen : IsOpen W := hFc.isOpen_compl.connectedComponentIn
  have hWsub : W ⊆ Fᶜ := connectedComponentIn_subset Fᶜ a
  have haW : a ∈ W := mem_connectedComponentIn ha
  have hVopen : IsOpen (Fᶜ \ W) := by
    have hWcl : IsClosed ((Subtype.val : ↥Fᶜ → ℂ) ⁻¹' W) := by
      have ha' : a ∈ Fᶜ := ha
      have heq : (Subtype.val : ↥Fᶜ → ℂ) ⁻¹' W = connectedComponent (⟨a, ha⟩ : ↥Fᶜ) := by
        ext ⟨z, hz⟩
        change z ∈ connectedComponentIn Fᶜ a ↔ (⟨z, hz⟩ : ↥Fᶜ) ∈ connectedComponent ⟨a, ha⟩
        rw [connectedComponentIn_eq_image ha']
        constructor
        · rintro ⟨w, hw, hweq⟩
          have : (⟨z, hz⟩ : ↥Fᶜ) = w := Subtype.ext hweq.symm
          exact this ▸ hw
        · intro hz'
          exact ⟨⟨z, hz⟩, hz', rfl⟩
      rw [heq]
      exact isClosed_connectedComponent
    have hcomp_open : IsOpen ((Subtype.val : ↥Fᶜ → ℂ) ⁻¹' (Fᶜ \ W)) := by
      have heq : (Subtype.val : ↥Fᶜ → ℂ) ⁻¹' (Fᶜ \ W) = ((Subtype.val : ↥Fᶜ → ℂ) ⁻¹' W)ᶜ := by
        ext ⟨z, hz⟩
        simp
      rw [heq]
      exact hWcl.isOpen_compl
    have him : Subtype.val '' ((Subtype.val : ↥Fᶜ → ℂ) ⁻¹' (Fᶜ \ W)) = Fᶜ \ W := by
      rw [image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.mpr sdiff_subset]
    rw [← him]
    exact hFc.isOpen_compl.isOpenMap_subtypeVal _ hcomp_open
  have hbW : b ∈ W := by
    by_contra hbnot
    apply hnot
    refine ⟨W, Fᶜ \ W, hWopen, hVopen, disjoint_sdiff_self_right, ?_, haW, ⟨hb, hbnot⟩⟩
    exact union_sdiff_cancel hWsub
  have hWconn : IsConnected W := ⟨⟨a, haW⟩, isPreconnected_connectedComponentIn⟩
  have hWpath : IsPathConnected W := hWopen.isConnected_iff_isPathConnected.mp hWconn
  obtain ⟨γ, hγ⟩ := hWpath.joinedIn a haW b hbW
  exact ⟨γ, fun t ↦ hWsub (hγ t)⟩

/-- If a compact planar set does not separate `a` from `b`, then `(z - a) / (z - b)` has
a continuous logarithm on it. -/
theorem exists_log_of_not_separatesPoints {F : Set ℂ} (hFc : IsCompact F)
    {a b : ℂ} (ha : a ∉ F) (hb : b ∉ F) (hnot : ¬SeparatesPoints F a b) :
    ∃ g : C(F, ℂ), ∀ z : F, Complex.exp (g z) = ((z : ℂ) - a) / ((z : ℂ) - b) := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hFc
  obtain ⟨γ, hγ⟩ := exists_path_compl_of_not_separatesPoints hFc.isClosed ha hb hnot
  let H : C(F × I, ℂ) :=
    ⟨fun p ↦ ((p.1 : ℂ) - γ p.2) / ((p.1 : ℂ) - b), by
      apply Continuous.div
      · exact (continuous_subtypeVal.comp continuous_fst).sub (γ.continuous.comp continuous_snd)
      · exact (continuous_subtypeVal.comp continuous_fst).sub continuous_const
      · intro p
        exact sub_ne_zero.mpr (fun he ↦ hb (he ▸ p.1.property))⟩
  have hH : ∀ p : F × I, H p ≠ 0 := by
    intro p
    apply div_ne_zero
    · exact sub_ne_zero.mpr (fun he ↦ hγ p.2 (he ▸ p.1.property))
    · exact sub_ne_zero.mpr (fun he ↦ hb (he ▸ p.1.property))
  obtain ⟨g₀, hg₀⟩ := exists_continuous_log_homotopy H hH (ContinuousMap.const F 0) (fun z ↦ by
    change Complex.exp 0 = ((z : ℂ) - γ 1) / ((z : ℂ) - b)
    rw [Complex.exp_zero, γ.target,
      div_self (sub_ne_zero.mpr (fun he : (z : ℂ) = b ↦ hb (he ▸ z.property)))])
  refine ⟨g₀, fun z ↦ ?_⟩
  simpa [H, γ.source] using hg₀ z

/-- The exterior of any closed ball in the complex plane is preconnected. -/
theorem isPreconnected_exterior_closedBall (a : ℂ) {R : ℝ} (hR : 0 < R) :
    IsPreconnected {z : ℂ | R < ‖z - a‖} := by
  let f : Ioi R × ℝ → ℂ := fun p ↦ a + (p.1 : ℝ) * Complex.exp ((p.2 : ℂ) * Complex.I)
  have hf : Continuous f := by
    unfold f
    fun_prop
  have hrange : range f = {z : ℂ | R < ‖z - a‖} := by
    ext z
    constructor
    · rintro ⟨⟨⟨r, hr⟩, θ⟩, rfl⟩
      change R < ‖a + (r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I) - a‖
      rw [add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hR.trans hr).le,
        Complex.norm_exp_ofReal_mul_I, mul_one]
      exact hr
    · intro hz
      refine ⟨(⟨‖z - a‖, hz⟩, Complex.arg (z - a)), ?_⟩
      change a + (‖z - a‖ : ℂ) * Complex.exp ((Complex.arg (z - a) : ℂ) * Complex.I) = z
      rw [Complex.norm_mul_exp_arg_mul_I]
      ring
  rw [← hrange, ← image_univ]
  have hprod : IsPreconnected (univ : Set (Ioi R × ℝ)) := by
    have : PreconnectedSpace (Ioi R) := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
    exact isPreconnected_univ
  exact hprod.image f hf.continuousOn

/-- Helper for the backward direction when the open part containing `a` is bounded. -/
private theorem not_separatesPoints_of_exists_log_bounded {F U V : Set ℂ} (hFc : IsCompact F)
    {a b : ℂ} (hab : a ≠ b) (hU : IsOpen U) (hV : IsOpen V) (hdis : Disjoint U V)
    (hcov : U ∪ V = Fᶜ) (haU : a ∈ U) (hbV : b ∈ V)
    {R : ℝ} (hR : 0 < R) (hVout : {z : ℂ | R < ‖z - a‖} ⊆ V)
    (g : C(F, ℂ)) (hg : ∀ z : F, Complex.exp (g z) = ((z : ℂ) - a) / ((z : ℂ) - b)) :
    False := by
  classical
  obtain ⟨gtilde, hgtilde⟩ := exists_restrict_eq_complex hFc.isClosed g
  have hgtildeF : ∀ z ∈ F, Complex.exp (gtilde z) = (z - a) / (z - b) := by
    intro z hz
    rw [hgtilde ⟨z, hz⟩]
    exact hg ⟨z, hz⟩
  let h : ℂ → ℂ := fun z ↦ if z ∈ U then (z - a) / (z - b) else Complex.exp (gtilde z)
  have hclU_sub : closure U ⊆ Vᶜ := closure_minimal (disjoint_left.mp hdis) hV.isClosed_compl
  have hclU_eq : ∀ z ∈ closure U, h z = (z - a) / (z - b) := by
    intro z hz
    dsimp [h]
    split_ifs with hzU
    · rfl
    · have hzF : z ∈ F := by
        by_contra hznF
        have hmem : z ∈ U ∪ V := hcov.symm ▸ hznF
        rcases hmem with h1 | h2
        · exact hzU h1
        · exact hclU_sub hz h2
      exact hgtildeF z hzF
  have hcont_clU : ContinuousOn h (closure U) := by
    refine ContinuousOn.congr ?_ hclU_eq
    apply ContinuousOn.div
    · exact (continuous_id.sub continuous_const).continuousOn
    · exact (continuous_id.sub continuous_const).continuousOn
    · intro z hz
      exact sub_ne_zero.mpr (fun he ↦ hclU_sub hz (he ▸ hbV))
  have hcont_Uc : ContinuousOn h Uᶜ := by
    refine ContinuousOn.congr (Complex.continuous_exp.comp gtilde.continuous).continuousOn ?_
    intro z hz
    dsimp [h]
    exact ite_eq_right (fun hU' ↦ False.elim (hz hU'))
  have hh_cont : Continuous h := by
    rw [← continuousOn_univ]
    have huniv : (univ : Set ℂ) = closure U ∪ Uᶜ := by
      ext z
      simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
      by_cases hz : z ∈ U
      · exact Or.inl (subset_closure hz)
      · exact Or.inr hz
    rw [huniv]
    exact hcont_clU.union_of_isClosed hcont_Uc isClosed_closure hU.isClosed_compl
  have hh_ne : ∀ z : ℂ, z ≠ a → h z ≠ 0 := by
    intro z hza
    dsimp [h]
    split_ifs with hzU
    · apply div_ne_zero (sub_ne_zero.mpr hza)
      exact sub_ne_zero.mpr (fun he ↦ disjoint_left.mp hdis hzU (he ▸ hbV))
    · exact Complex.exp_ne_zero _
  obtain ⟨δ, hδ, hδU⟩ := Metric.isOpen_iff.mp hU a haU
  set ε : ℝ := min (min (R + 1) ‖a - b‖) δ / 2
  have hε_pos : 0 < ε := by
    have hab_pos : 0 < ‖a - b‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hab)
    have hR1 : 0 < R + 1 := by linarith
    have : 0 < min (min (R + 1) ‖a - b‖) δ := lt_min (lt_min hR1 hab_pos) hδ
    dsimp [ε]
    linarith
  have hε_R1 : ε < R + 1 := by
    have h1 : min (min (R + 1) ‖a - b‖) δ ≤ R + 1 :=
      (min_le_left _ _).trans (min_le_left _ _)
    dsimp [ε]
    linarith
  have hε_ab : ε < ‖a - b‖ := by
    have h1 : min (min (R + 1) ‖a - b‖) δ ≤ ‖a - b‖ :=
      (min_le_left _ _).trans (min_le_right _ _)
    have hab_pos : 0 < ‖a - b‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hab)
    dsimp [ε]
    linarith
  have hε_δ : ε < δ := by
    have h1 : min (min (R + 1) ‖a - b‖) δ ≤ δ := min_le_right _ _
    dsimp [ε]
    linarith
  let rad : I → ℝ := fun t ↦ (1 - (t : ℝ)) * ε + (t : ℝ) * (R + 1)
  have hrad_cont : Continuous rad := by
    unfold rad
    fun_prop
  have hrad_pos : ∀ t : I, 0 < rad t := by
    intro t
    have ht0 : 0 ≤ (t : ℝ) := t.property.1
    have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
    dsimp [rad]
    nlinarith
  let H : C(Circle × I, ℂ) :=
    ⟨fun p ↦ h (a + (rad p.2 : ℂ) * (p.1 : ℂ)), by
      have harg : Continuous (fun p : Circle × I ↦ a + (rad p.2 : ℂ) * (p.1 : ℂ)) :=
        continuous_const.add
          ((Complex.continuous_ofReal.comp (hrad_cont.comp continuous_snd)).mul
            (continuous_subtypeVal.comp continuous_fst))
      exact hh_cont.comp harg⟩
  have hH_ne : ∀ p : Circle × I, H p ≠ 0 := by
    intro p
    apply hh_ne
    intro he
    have h0 : (rad p.2 : ℂ) * (p.1 : ℂ) = 0 := by linear_combination he
    have hn := congrArg norm h0
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hrad_pos p.2).le,
      Circle.norm_coe, mul_one, norm_zero] at hn
    exact (hrad_pos p.2).ne' hn
  let g₁ : C(Circle, ℂ) :=
    ⟨fun w ↦ gtilde (a + ((R + 1 : ℝ) : ℂ) * (w : ℂ)),
      gtilde.continuous.comp (continuous_const.add (continuous_const.mul continuous_subtypeVal))⟩
  have hg₁ : ∀ w : Circle, Complex.exp (g₁ w) = H (w, 1) := by
    intro w
    have hrad1 : rad 1 = R + 1 := by simp [rad]
    change Complex.exp (gtilde (a + ((R + 1 : ℝ) : ℂ) * (w : ℂ))) =
      h (a + (rad 1 : ℂ) * (w : ℂ))
    rw [hrad1]
    have hmemV : a + ((R + 1 : ℝ) : ℂ) * (w : ℂ) ∈ V := by
      apply hVout
      change R < ‖a + ((R + 1 : ℝ) : ℂ) * (w : ℂ) - a‖
      rw [add_sub_cancel_left, norm_mul, Complex.norm_real,
        Real.norm_of_nonneg (by linarith : 0 ≤ R + 1), Circle.norm_coe, mul_one]
      linarith
    have hnotU : a + ((R + 1 : ℝ) : ℂ) * (w : ℂ) ∉ U :=
      fun hU' ↦ disjoint_left.mp hdis hU' hmemV
    dsimp [h]
    exact (ite_eq_right (fun hU' ↦ False.elim (hnotU hU'))).symm
  obtain ⟨g₀, hg₀⟩ := exists_continuous_log_homotopy H hH_ne g₁ hg₁
  have hg₀_eq : ∀ w : Circle,
      Complex.exp (g₀ w) = ((ε : ℂ) * (w : ℂ)) / (a - b + (ε : ℂ) * (w : ℂ)) := by
    intro w
    have hrad0 : rad 0 = ε := by simp [rad]
    have hmemU : a + (ε : ℂ) * (w : ℂ) ∈ U := by
      apply hδU
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real,
        Real.norm_of_nonneg hε_pos.le, Circle.norm_coe, mul_one]
      exact hε_δ
    have hspec := hg₀ w
    change Complex.exp (g₀ w) = h (a + (rad 0 : ℂ) * (w : ℂ)) at hspec
    rw [hrad0] at hspec
    dsimp [h] at hspec
    rw [ite_eq_left hmemU] at hspec
    rw [hspec]
    congr 1 <;> ring
  let qfun : Circle → ℂ := fun w ↦ (a - b + (ε : ℂ) * (w : ℂ)) / (a - b)
  have hq_norm : ∀ w : Circle, ‖qfun w - 1‖ < 1 := by
    intro w
    have hab_ne : a - b ≠ 0 := sub_ne_zero.mpr hab
    have heq : qfun w - 1 = ((ε : ℂ) * (w : ℂ)) / (a - b) := by
      dsimp [qfun]
      field_simp [hab_ne]
      ring
    rw [heq, norm_div, norm_mul, Complex.norm_real, Real.norm_of_nonneg hε_pos.le,
      Circle.norm_coe, mul_one]
    exact (div_lt_one (norm_pos_iff.mpr hab_ne)).mpr hε_ab
  have hq_cont : Continuous qfun := by
    unfold qfun
    exact (continuous_const.add (continuous_const.mul continuous_subtypeVal)).div_const _
  have hlog_q : Continuous (fun w : Circle ↦ Complex.log (qfun w)) := by
    rw [continuous_iff_continuousAt]
    intro w
    exact (continuousAt_clog (mem_slitPlane_of_norm_sub_one_lt_one (hq_norm w))).comp
      hq_cont.continuousAt
  let c₀ : ℂ := Complex.log ((a - b) / (ε : ℂ))
  have hc₀ : Complex.exp c₀ = (a - b) / (ε : ℂ) :=
    Complex.exp_log (div_ne_zero (sub_ne_zero.mpr hab) (Complex.ofReal_ne_zero.mpr hε_pos.ne'))
  apply not_exists_continuous_log_circle
  refine ⟨⟨fun w ↦ g₀ w + Complex.log (qfun w) + c₀,
    (g₀.continuous.add hlog_q).add continuous_const⟩, fun w ↦ ?_⟩
  change Complex.exp (g₀ w + Complex.log (qfun w) + c₀) = (w : ℂ)
  rw [Complex.exp_add, Complex.exp_add, hg₀_eq w,
    Complex.exp_log (ne_zero_of_norm_sub_one_lt_one (hq_norm w)), hc₀]
  have hab_ne : a - b ≠ 0 := sub_ne_zero.mpr hab
  have hε_ne : (ε : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hε_pos.ne'
  have hden_ne : a - b + (ε : ℂ) * (w : ℂ) ≠ 0 := by
    have hq_ne := ne_zero_of_norm_sub_one_lt_one (hq_norm w)
    intro h0
    apply hq_ne
    simp [qfun, h0]
  dsimp [qfun]
  field_simp [hab_ne, hε_ne, hden_ne]

/-- If `(z - a) / (z - b)` has a continuous logarithm on a compact planar set `F`, then
`F` does not separate `a` from `b`. -/
theorem not_separatesPoints_of_exists_log {F : Set ℂ} (hFc : IsCompact F)
    {a b : ℂ} (g : C(F, ℂ))
    (hg : ∀ z : F, Complex.exp (g z) = ((z : ℂ) - a) / ((z : ℂ) - b)) :
    ¬SeparatesPoints F a b := by
  rintro ⟨U, V, hU, hV, hdis, hcov, haU, hbV⟩
  have hab : a ≠ b := fun he ↦ disjoint_left.mp hdis haU (he ▸ hbV)
  obtain ⟨R₀, hR₀⟩ := hFc.isBounded.subset_ball a
  set R : ℝ := max R₀ 1
  have hR : 0 < R := lt_of_lt_of_le zero_lt_one (le_max_right R₀ 1)
  have hFball : F ⊆ Metric.ball a R :=
    hR₀.trans (Metric.ball_subset_ball (le_max_left R₀ 1))
  let Sout : Set ℂ := {z : ℂ | R < ‖z - a‖}
  have hSout_sub : Sout ⊆ U ∪ V := by
    rw [hcov]
    intro z hz hzF
    have hlt := hFball hzF
    rw [Metric.mem_ball, dist_eq_norm] at hlt
    exact not_lt_of_ge hlt.le hz
  have hSout_dis : Sout ∩ (U ∩ V) = ∅ := by
    rw [hdis.inter_eq, inter_empty]
  rcases isPreconnected_iff_subset_of_disjoint.mp (isPreconnected_exterior_closedBall a hR)
      U V hU hV hSout_sub hSout_dis with hSoutU | hSoutV
  · set R' : ℝ := R + ‖b - a‖ + 1
    have hR' : 0 < R' := by positivity
    have hUout : {z : ℂ | R' < ‖z - b‖} ⊆ U := by
      intro z hz
      apply hSoutU
      change R < ‖z - a‖
      change R' < ‖z - b‖ at hz
      have htri : ‖z - b‖ ≤ ‖z - a‖ + ‖a - b‖ := by
        simpa [sub_eq_add_neg, add_assoc] using norm_add_le (z - a) (a - b)
      rw [norm_sub_rev a b] at htri
      dsimp [R'] at hz
      linarith
    let gneg : C(F, ℂ) := ⟨fun z ↦ -g z, g.continuous.neg⟩
    have hgneg : ∀ z : F, Complex.exp (gneg z) = ((z : ℂ) - b) / ((z : ℂ) - a) := by
      intro z
      change Complex.exp (-g z) = _
      rw [Complex.exp_neg, hg z, inv_div]
    exact not_separatesPoints_of_exists_log_bounded hFc hab.symm hV hU hdis.symm
      (by rw [union_comm, hcov]) hbV haU hR' hUout gneg hgneg
  · exact not_separatesPoints_of_exists_log_bounded hFc hab hU hV hdis hcov haU hbV hR hSoutV g hg

/-- A compact planar set separating two points has a connected component that already
separates those two points. -/
theorem exists_connectedComponent_separatesPoints {F : Set ℂ} (hFc : IsCompact F)
    {a b : ℂ} (hsep : SeparatesPoints F a b) :
    ∃ C ⊆ F, IsCompact C ∧ IsPreconnected C ∧ SeparatesPoints C a b := by
  classical
  have : CompactSpace F := isCompact_iff_compactSpace.mp hFc
  have ⟨U₀, V₀, _, _, _, hcov₀, haU₀, hbV₀⟩ := hsep
  have haF : a ∉ F := by
    have : a ∈ Fᶜ := hcov₀ ▸ Or.inl haU₀
    exact this
  have hbF : b ∉ F := by
    have : b ∈ Fᶜ := hcov₀ ▸ Or.inr hbV₀
    exact this
  by_contra hno
  push Not at hno
  have hlocal : ∀ x : F, ∃ V : Set F, IsClopen V ∧ x ∈ V ∧
      ∃ g : C(F, ℂ), ∀ z ∈ V, Complex.exp (g z) = ((z : ℂ) - a) / ((z : ℂ) - b) := by
    intro x
    let Cx : Set F := connectedComponent x
    let Cplane : Set ℂ := Subtype.val '' Cx
    have hCsub : Cplane ⊆ F := by
      rintro _ ⟨z, _, rfl⟩
      exact z.property
    have hCc : IsCompact Cplane := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
    have hCp : IsPreconnected Cplane :=
      isPreconnected_connectedComponent.image Subtype.val continuous_subtypeVal.continuousOn
    have hCnot : ¬SeparatesPoints Cplane a b := hno Cplane hCsub hCc hCp
    obtain ⟨gC, hgC⟩ := exists_log_of_not_separatesPoints hCc
      (fun h ↦ haF (hCsub h)) (fun h ↦ hbF (hCsub h)) hCnot
    let gCx : C(Cx, ℂ) :=
      ⟨fun z ↦ gC ⟨(z.val : ℂ), ⟨z.val, z.property, rfl⟩⟩,
        gC.continuous.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)⟩
    obtain ⟨gtilde, hgtilde⟩ :=
      exists_restrict_eq_complex (isClosed_connectedComponent (x := x)) gCx
    let q : F → ℂ := fun z ↦ (((z : ℂ) - a) / ((z : ℂ) - b)) * Complex.exp (-gtilde z)
    have hq_cont : Continuous q := by
      apply Continuous.mul
      · apply Continuous.div
        · exact continuous_subtypeVal.sub continuous_const
        · exact continuous_subtypeVal.sub continuous_const
        · intro z
          exact sub_ne_zero.mpr (fun he ↦ hbF (he ▸ z.property))
      · exact Complex.continuous_exp.comp gtilde.continuous.neg
    let W : Set F := {z : F | ‖q z - 1‖ < 1}
    have hW_open : IsOpen W :=
      isOpen_Iio.preimage (continuous_norm.comp (hq_cont.sub continuous_const))
    have hCxW : Cx ⊆ W := by
      intro z hz
      have hgz : gtilde z = gC ⟨(z : ℂ), ⟨z, hz, rfl⟩⟩ := hgtilde ⟨z, hz⟩
      have hq1 : q z = 1 := by
        dsimp [q]
        rw [hgz, Complex.exp_neg, hgC ⟨(z : ℂ), ⟨z, hz, rfl⟩⟩]
        exact mul_inv_cancel₀ (div_ne_zero
          (sub_ne_zero.mpr (fun he ↦ haF (he ▸ z.property)))
          (sub_ne_zero.mpr (fun he ↦ hbF (he ▸ z.property))))
      change ‖q z - 1‖ < 1
      rw [hq1, sub_self, norm_zero]
      exact zero_lt_one
    let ι := {s : Set F // IsClopen s ∧ x ∈ s}
    have hdisW : Disjoint Wᶜ (⋂ s : ι, s.val) := by
      rw [← connectedComponent_eq_iInter_isClopen]
      exact disjoint_compl_left_iff_subset.mpr hCxW
    obtain ⟨u, hu⟩ := hW_open.isClosed_compl.isCompact.elim_finite_subfamily_closed
      (fun s : ι ↦ s.val) (fun s ↦ s.property.1.1) hdisW
    let V : Set F := ⋂ s ∈ u, s.val
    have hVclopen : IsClopen V := isClopen_biInter_finset fun s _ ↦ s.property.1
    have hxV : x ∈ V := mem_iInter₂.mpr fun s _ ↦ s.property.2
    have hVW : V ⊆ W := by
      intro z hzV
      by_contra hzW
      exact hu.notMem_of_mem_left hzW hzV
    let gVfun : F → ℂ := fun z ↦ if z ∈ V then gtilde z + Complex.log (q z) else 0
    have hgV_cont : Continuous gVfun := by
      rw [← continuousOn_univ]
      have huniv : (univ : Set F) = V ∪ Vᶜ := (union_compl_self V).symm
      rw [huniv]
      refine ContinuousOn.union_of_isClosed ?_ ?_ hVclopen.isClosed hVclopen.isOpen.isClosed_compl
      · refine ContinuousOn.congr ?_ (fun z hz ↦ ite_eq_left hz)
        apply gtilde.continuous.continuousOn.add
        intro z hz
        exact ((continuousAt_clog
          (mem_slitPlane_of_norm_sub_one_lt_one (hVW hz))).comp
          hq_cont.continuousAt).continuousWithinAt
      · refine ContinuousOn.congr continuousOn_const
          (fun z hz ↦ ite_eq_right (fun h ↦ False.elim (hz h)))
    refine ⟨V, hVclopen, hxV, ⟨gVfun, hgV_cont⟩, fun z hzV ↦ ?_⟩
    change Complex.exp (if z ∈ V then gtilde z + Complex.log (q z) else 0) = _
    rw [ite_eq_left hzV, Complex.exp_add,
      Complex.exp_log (ne_zero_of_norm_sub_one_lt_one (hVW hzV))]
    dsimp [q]
    rw [Complex.exp_neg]
    have hexp_ne : Complex.exp (gtilde z) ≠ 0 := Complex.exp_ne_zero _
    field_simp [hexp_ne]
  choose V hVclopen hxV gV hgV using hlocal
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V (fun x ↦ (hVclopen x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩)
  have hglue : ∀ s : Finset F,
      ∃ g : C(F, ℂ), ∀ z ∈ ⋃ x ∈ s, V x,
        Complex.exp (g z) = ((z : ℂ) - a) / ((z : ℂ) - b) := by
    intro s
    induction s using Finset.induction with
    | empty =>
      refine ⟨ContinuousMap.const F 0, fun z hz ↦ by simp at hz⟩
    | @insert x s _ ih =>
      obtain ⟨gs, hgs⟩ := ih
      let gfun : F → ℂ := fun z ↦ if z ∈ V x then gV x z else gs z
      have hgfun_cont : Continuous gfun := by
        rw [← continuousOn_univ]
        have huniv : (univ : Set F) = V x ∪ (V x)ᶜ := (union_compl_self (V x)).symm
        rw [huniv]
        refine ContinuousOn.union_of_isClosed ?_ ?_ (hVclopen x).isClosed
          (hVclopen x).isOpen.isClosed_compl
        · exact (gV x).continuous.continuousOn.congr fun z hz ↦ ite_eq_left hz
        · exact gs.continuous.continuousOn.congr fun z hz ↦ ite_eq_right (fun h ↦ False.elim (hz h))
      refine ⟨⟨gfun, hgfun_cont⟩, fun z hz ↦ ?_⟩
      simp only [Finset.mem_insert, mem_iUnion, exists_prop] at hz
      by_cases hzx : z ∈ V x
      · change Complex.exp (if z ∈ V x then gV x z else gs z) = _
        rw [ite_eq_left hzx]
        exact hgV x z hzx
      · change Complex.exp (if z ∈ V x then gV x z else gs z) = _
        rw [ite_eq_right hzx]
        rcases hz with ⟨y, rfl | hys, hzy⟩
        · exact False.elim (hzx hzy)
        · exact hgs z (mem_iUnion.mpr ⟨y, mem_iUnion.mpr ⟨hys, hzy⟩⟩)
  obtain ⟨g, hg⟩ := hglue t
  exact not_separatesPoints_of_exists_log hFc g (fun z ↦ hg z (ht (mem_univ z))) hsep

/-- Global connected-separator criterion: a subset of a compact planar set `K` that meets
every closed connected planar set whose trace separates `K` is preconnected. -/
theorem isPreconnected_of_inter_closed_connected_separators
    {K : Set (ℝ × ℝ)} (hKc : IsCompact K) {S : Set K}
    (hmeet : ∀ B : Set (ℝ × ℝ), IsClosed B → IsPreconnected B →
      MillerTheory.SeparatingSet ((Subtype.val : K → ℝ × ℝ) ⁻¹' B) →
      (S ∩ (Subtype.val : K → ℝ × ℝ) ⁻¹' B).Nonempty) :
    IsPreconnected S := by
  by_contra hnot
  rw [isPreconnected_iff_subset_of_disjoint] at hnot
  push Not at hnot
  obtain ⟨U₀, V₀, hU₀, hV₀, hcov, hdis, hnotU, hnotV⟩ := hnot
  obtain ⟨xV, hxVS, hxVU⟩ := not_subset.mp hnotU
  obtain ⟨xU, hxUS, hxVV⟩ := not_subset.mp hnotV
  have hxU_in : xU ∈ S ∩ U₀ := ⟨hxUS, (hcov hxUS).resolve_right hxVV⟩
  have hxV_in : xV ∈ S ∩ V₀ := ⟨hxVS, (hcov hxVS).resolve_left hxVU⟩
  let A : Set (ℝ × ℝ) := Subtype.val '' (S ∩ U₀)
  let B : Set (ℝ × ℝ) := Subtype.val '' (S ∩ V₀)
  have hAne : A.Nonempty := ⟨xU.val, mem_image_of_mem _ hxU_in⟩
  have hBne : B.Nonempty := ⟨xV.val, mem_image_of_mem _ hxV_in⟩
  have hAsubK : A ⊆ K := by rintro _ ⟨x, _, rfl⟩; exact x.property
  have hBsubK : B ⊆ K := by rintro _ ⟨x, _, rfl⟩; exact x.property
  obtain ⟨W₀, hW₀open, hW₀eq⟩ := isOpen_induced_iff.mp hU₀
  obtain ⟨W₁, hW₁open, hW₁eq⟩ := isOpen_induced_iff.mp hV₀
  have hA_dis_clB : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨x, ⟨hxS, hxU⟩, rfl⟩ hxcl
    have hxW₀ : x.val ∈ W₀ := by
      have : x ∈ Subtype.val ⁻¹' W₀ := hW₀eq.symm ▸ hxU
      exact this
    obtain ⟨_, hyW₀, y, ⟨hyS, hyV⟩, rfl⟩ := mem_closure_iff.mp hxcl W₀ hW₀open hxW₀
    have hyU : y ∈ U₀ := hW₀eq ▸ hyW₀
    exact (eq_empty_iff_forall_notMem.mp hdis) y ⟨hyS, hyU, hyV⟩
  have hB_dis_clA : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨x, ⟨hxS, hxV⟩, rfl⟩ hxcl
    have hxW₁ : x.val ∈ W₁ := by
      have : x ∈ Subtype.val ⁻¹' W₁ := hW₁eq.symm ▸ hxV
      exact this
    obtain ⟨_, hyW₁, y, ⟨hyS, hyU⟩, rfl⟩ := mem_closure_iff.mp hxcl W₁ hW₁open hxW₁
    have hyV : y ∈ V₀ := hW₁eq ▸ hyW₁
    exact (eq_empty_iff_forall_notMem.mp hdis) y ⟨hyS, hyU, hyV⟩
  let U : Set (ℝ × ℝ) := {p | Metric.infDist p A < Metric.infDist p B}
  let V : Set (ℝ × ℝ) := {p | Metric.infDist p B < Metric.infDist p A}
  have hUopen : IsOpen U :=
    isOpen_lt (Metric.continuous_infDist_pt A) (Metric.continuous_infDist_pt B)
  have hVopen : IsOpen V :=
    isOpen_lt (Metric.continuous_infDist_pt B) (Metric.continuous_infDist_pt A)
  have hUVdis : Disjoint U V :=
    disjoint_left.mpr fun p hpU hpV ↦ not_lt_of_gt
      (show Metric.infDist p A < Metric.infDist p B from hpU)
      (show Metric.infDist p B < Metric.infDist p A from hpV)
  have hAU : A ⊆ U := by
    intro p hpA
    change Metric.infDist p A < Metric.infDist p B
    rw [Metric.infDist_zero_of_mem hpA]
    exact lt_of_le_of_ne Metric.infDist_nonneg fun he ↦
      hA_dis_clB.notMem_of_mem_left hpA ((Metric.mem_closure_iff_infDist_zero hBne).mpr he.symm)
  have hBV : B ⊆ V := by
    intro p hpB
    change Metric.infDist p B < Metric.infDist p A
    rw [Metric.infDist_zero_of_mem hpB]
    exact lt_of_le_of_ne Metric.infDist_nonneg fun he ↦
      hB_dis_clA.notMem_of_mem_left hpB ((Metric.mem_closure_iff_infDist_zero hAne).mpr he.symm)
  obtain ⟨R, hKR⟩ := hKc.isBounded.subset_ball (0 : ℝ × ℝ)
  let U' : Set (ℝ × ℝ) := U ∩ Metric.ball 0 R
  let V' : Set (ℝ × ℝ) := V ∪ (Metric.closedBall 0 R)ᶜ
  have hU'open : IsOpen U' := hUopen.inter Metric.isOpen_ball
  have hV'open : IsOpen V' := hVopen.union Metric.isClosed_closedBall.isOpen_compl
  have hU'V'dis : Disjoint U' V' := by
    rw [disjoint_left]
    rintro p ⟨hpU, hpball⟩ (hpV | hpout)
    · exact hUVdis.notMem_of_mem_left hpU hpV
    · exact hpout (Metric.ball_subset_closedBall hpball)
  let F : Set (ℝ × ℝ) := (U' ∪ V')ᶜ
  have hFclosed : IsClosed F := (hU'open.union hV'open).isClosed_compl
  have hFsub : F ⊆ Metric.closedBall 0 R := by
    intro p hpF
    by_contra hpout
    exact hpF (Or.inr (Or.inr hpout))
  have hFcompact : IsCompact F :=
    (isCompact_closedBall (0 : ℝ × ℝ) R).of_isClosed_subset hFclosed hFsub
  have hFdisS : Disjoint F (Subtype.val '' S) := by
    rw [disjoint_left]
    rintro _ hpF ⟨x, hxS, rfl⟩
    rcases hcov hxS with hxU | hxV
    · exact hpF (Or.inl ⟨hAU (mem_image_of_mem _ ⟨hxS, hxU⟩), hKR x.property⟩)
    · exact hpF (Or.inr (Or.inl (hBV (mem_image_of_mem _ ⟨hxS, hxV⟩))))
  let e : ℂ ≃ₜ (ℝ × ℝ) := Complex.equivRealProdCLM.toHomeomorph
  have hsep : SeparatesPoints (e ⁻¹' F) (e.symm xU.val) (e.symm xV.val) := by
    refine ⟨e ⁻¹' U', e ⁻¹' V', hU'open.preimage e.continuous, hV'open.preimage e.continuous,
      hU'V'dis.preimage e, ?_, ?_, ?_⟩
    · rw [← preimage_union]
      change e ⁻¹' (U' ∪ V') = (e ⁻¹' (U' ∪ V')ᶜ)ᶜ
      rw [preimage_compl, compl_compl]
    · change e (e.symm xU.val) ∈ U'
      rw [e.apply_symm_apply]
      exact ⟨hAU (mem_image_of_mem _ hxU_in), hKR xU.property⟩
    · change e (e.symm xV.val) ∈ V'
      rw [e.apply_symm_apply]
      exact Or.inl (hBV (mem_image_of_mem _ hxV_in))
  obtain ⟨C, hCF, hCc, hCp, ⟨UC, VC, hUC, hVC, hUVCdis, hUVCcov, haUC, hbVC⟩⟩ :=
    exists_connectedComponent_separatesPoints (e.isCompact_preimage.mpr hFcompact) hsep
  let Cplane : Set (ℝ × ℝ) := e '' C
  have hCplane_sub : Cplane ⊆ F := by
    rintro _ ⟨z, hzC, rfl⟩
    exact hCF hzC
  have hCplane_closed : IsClosed Cplane := (hCc.image e.continuous).isClosed
  have hCplane_preconn : IsPreconnected Cplane := hCp.image e e.continuous.continuousOn
  have hCplane_sep : MillerTheory.SeparatingSet ((Subtype.val : K → ℝ × ℝ) ⁻¹' Cplane) := by
    refine ⟨Subtype.val ⁻¹' (e '' UC), Subtype.val ⁻¹' (e '' VC),
      (e.isOpenMap _ hUC).preimage continuous_subtypeVal,
      (e.isOpenMap _ hVC).preimage continuous_subtypeVal,
      (hUVCdis.image e.injective.injOn (subset_univ _) (subset_univ _)).preimage Subtype.val,
      ⟨xU, ⟨e.symm xU.val, haUC, e.apply_symm_apply _⟩⟩,
      ⟨xV, ⟨e.symm xV.val, hbVC, e.apply_symm_apply _⟩⟩, ?_⟩
    rw [← preimage_union, ← image_union, hUVCcov]
    change Subtype.val ⁻¹' (e.toEquiv '' Cᶜ) = (Subtype.val ⁻¹' (e.toEquiv '' C))ᶜ
    rw [e.toEquiv.image_compl, preimage_compl]
  obtain ⟨x, hxS, hxC⟩ := hmeet Cplane hCplane_closed hCplane_preconn hCplane_sep
  exact hFdisS.notMem_of_mem_left (hCplane_sub hxC) (mem_image_of_mem _ hxS)

end TopologyByExample.MillerPlane

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MillerGraphRectangles
section _Consolidated_005

/-!
# Actual plane rectangles bounded by two continuous graphs

Two everywhere ordered continuous real functions define an explicit plane
homeomorphism, preserving horizontal coordinates and taking the horizontal
unit strip to the region between their graphs. The image of a rectangle's
boundary is a compact separating set consisting of the two graph pieces
and their vertical end caps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- The explicit plane homeomorphism between the unit strip and two ordered graphs. -/
def verticalHomeomorph (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun p := (p.1, f p.1 + (g p.1 - f p.1) * p.2)
  invFun p := (p.1, (p.2 - f p.1) / (g p.1 - f p.1))
  left_inv p := by
    apply Prod.ext
    · rfl
    · dsimp
      field_simp [ne_of_gt (sub_pos.mpr (hfg p.1))]
      ring
  right_inv p := by
    apply Prod.ext
    · rfl
    · dsimp
      field_simp [ne_of_gt (sub_pos.mpr (hfg p.1))]
      ring
  continuous_toFun := by fun_prop
  continuous_invFun := by
    apply continuous_fst.prodMk
    apply Continuous.div
    · fun_prop
    · fun_prop
    · intro p
      exact ne_of_gt (sub_pos.mpr (hfg p.1))

/-- The boundary frame of a rectangle with horizontal sides at heights zero and one. -/
def rectangleFrame (a b : ℝ) : Set (ℝ × ℝ) :=
  (Icc a b ×ˢ Icc (0 : ℝ) 1) \ (Ioo a b ×ˢ Ioo (0 : ℝ) 1)

/-- The frame is compact. -/
theorem isCompact_rectangleFrame (a b : ℝ) : IsCompact (rectangleFrame a b) :=
  (isCompact_Icc.prod isCompact_Icc).inter_right (isOpen_Ioo.prod isOpen_Ioo).isClosed_compl

/-- A point of the frame lies on one of its four actual sides. -/
theorem mem_rectangleFrame_iff {a b : ℝ} {p : ℝ × ℝ} :
    p ∈ rectangleFrame a b ↔ p.1 ∈ Icc a b ∧ p.2 ∈ Icc (0 : ℝ) 1 ∧
      (p.1 = a ∨ p.1 = b ∨ p.2 = 0 ∨ p.2 = 1) := by
  constructor
  · rintro ⟨⟨hx, hy⟩, hout⟩
    refine ⟨hx, hy, ?_⟩
    by_contra h
    push Not at h
    apply hout
    exact ⟨⟨lt_of_le_of_ne hx.1 h.1.symm, lt_of_le_of_ne hx.2 h.2.1⟩,
      ⟨lt_of_le_of_ne hy.1 h.2.2.1.symm, lt_of_le_of_ne hy.2 h.2.2.2⟩⟩
  · rintro ⟨hx, hy, h⟩
    refine ⟨⟨hx, hy⟩, ?_⟩
    rintro ⟨hxi, hyi⟩
    rcases h with h | h | h | h <;> linarith [hxi.1, hxi.2, hyi.1, hyi.2]

/-- A nondegenerate rectangle frame separates its interior from its exterior. -/
theorem separatingSet_rectangleFrame {a b : ℝ} (hab : a < b) :
    MillerTheory.SeparatingSet (rectangleFrame a b) := by
  refine ⟨Ioo a b ×ˢ Ioo (0 : ℝ) 1, (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ,
    isOpen_Ioo.prod isOpen_Ioo, (isClosed_Icc.prod isClosed_Icc).isOpen_compl,
    ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro p hp hn
    exact hn ⟨⟨hp.1.1.le, hp.1.2.le⟩, ⟨hp.2.1.le, hp.2.2.le⟩⟩
  · exact ⟨((a + b) / 2, 1 / 2), (by constructor <;> dsimp <;> linarith),
      by constructor <;> norm_num⟩
  · refine ⟨(a - 1, 0), ?_⟩
    intro h
    linarith [h.1.1]
  · ext p
    simp only [rectangleFrame, mem_union, mem_compl_iff, mem_sdiff]
    tauto

/-- A separating set remains separating under a homeomorphism. -/
theorem _root_.TopologyByExample.MillerTheory.SeparatingSet.image_homeomorph
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {F : Set X}
    (hF : MillerTheory.SeparatingSet F) (e : X ≃ₜ Y) : MillerTheory.SeparatingSet (e '' F) := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcover⟩ := hF
  refine ⟨e '' U, e '' V, e.isOpenMap _ hU, e.isOpenMap _ hV,
    hdis.image e.injective.injOn (subset_univ _) (subset_univ _), hUne.image e, hVne.image e, ?_⟩
  rw [← image_union, hcover]
  exact e.toEquiv.image_compl F

/-- The actual compact closed graph curve with vertical end caps. -/
def graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) (a b : ℝ) : Set (ℝ × ℝ) :=
  verticalHomeomorph f g hfg '' rectangleFrame a b

/-- The graph curve is compact. -/
theorem isCompact_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) (a b : ℝ) :
    IsCompact (graphCurve f g hfg a b) :=
  (isCompact_rectangleFrame a b).image (verticalHomeomorph f g hfg).continuous

/-- The actual graph curve separates the plane. -/
theorem separatingSet_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) : MillerTheory.SeparatingSet (graphCurve f g hfg a b) :=
  (separatingSet_rectangleFrame hab).image_homeomorph (verticalHomeomorph f g hfg)

/-- The lower graph belongs to the curve throughout the horizontal interval. -/
theorem lower_mem_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x : ℝ} (hx : x ∈ Icc a b) : (x, f x) ∈ graphCurve f g hfg a b := by
  refine ⟨(x, 0), mem_rectangleFrame_iff.mpr ⟨hx, by norm_num, Or.inr (Or.inr (Or.inl rfl))⟩, ?_⟩
  simp [verticalHomeomorph]

/-- The upper graph belongs to the curve throughout the horizontal interval. -/
theorem upper_mem_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x : ℝ} (hx : x ∈ Icc a b) : (x, g x) ∈ graphCurve f g hfg a b := by
  refine ⟨(x, 1), mem_rectangleFrame_iff.mpr ⟨hx, by norm_num, Or.inr (Or.inr (Or.inr rfl))⟩, ?_⟩
  simp [verticalHomeomorph]

/-- The curve stays between its defining graphs and inside its horizontal interval. -/
theorem graphCurve_bounds (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} {p : ℝ × ℝ} (hp : p ∈ graphCurve f g hfg a b) :
    p.1 ∈ Icc a b ∧ p.2 ∈ Icc (f p.1) (g p.1) := by
  obtain ⟨z, hz, rfl⟩ := hp
  obtain ⟨hx, hy, _⟩ := mem_rectangleFrame_iff.mp hz
  refine ⟨hx, ?_⟩
  change f z.1 ≤ f z.1 + (g z.1 - f z.1) * z.2 ∧
    f z.1 + (g z.1 - f z.1) * z.2 ≤ g z.1
  have hgap := sub_pos.mpr (hfg z.1)
  constructor <;> nlinarith [mul_nonneg hgap.le hy.1,
    mul_nonneg hgap.le (sub_nonneg.mpr hy.2)]

/-- Away from the two caps, curve membership is exactly membership in one of its graphs. -/
theorem mem_graphCurve_iff_of_ne_caps (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x y : ℝ} (hxa : x ≠ a) (hxb : x ≠ b) :
    (x, y) ∈ graphCurve f g hfg a b ↔ x ∈ Icc a b ∧ (y = f x ∨ y = g x) := by
  constructor
  · rintro ⟨p, hp, he⟩
    have hx : p.1 = x := congrArg Prod.fst he
    have hy : f p.1 + (g p.1 - f p.1) * p.2 = y := congrArg Prod.snd he
    obtain ⟨hpx, _, hside⟩ := mem_rectangleFrame_iff.mp hp
    refine ⟨hx ▸ hpx, ?_⟩
    rcases hside with h | h | h | h
    · exact False.elim (hxa (hx.symm.trans h))
    · exact False.elim (hxb (hx.symm.trans h))
    · left
      simpa only [hx, h, mul_zero, add_zero] using hy.symm
    · right
      rw [hx, h] at hy
      linarith
  · rintro ⟨hx, rfl | rfl⟩
    · exact lower_mem_graphCurve f g hfg hx
    · exact upper_mem_graphCurve f g hfg hx

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MillerAvoidingCurves
section _Consolidated_006

/-!
# Countably avoiding closed graph curves over a compact Cantor window

Two uniformly fused graphs occupy separated height bands. Countably
avoiding extensions retain their exact prescribed traces, and vertical
caps at unused horizontal coordinates close the actual separating curve.
Every selected Cantor fibre meets it in exactly the two graph values.
The explicit circle identification is supplied separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- The plane inclusion of a compact horizontal window times the real line is injective. -/
theorem injective_stripInclusion (C : Set ℝ) :
    Function.Injective (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) := by
  intro p q he
  apply Prod.ext
  · exact Subtype.ext (congrArg Prod.fst he)
  · simpa only using congrArg Prod.snd he

/-- Separated global graphs retain dense prescribed traces and avoid a countable set. -/
theorem exists_two_avoiding_graphs {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {c d : ℝ} (hcd : c < d)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), (∀ x, c < F x ∧ F x < G x ∧ G x < d) ∧
      (∀ p ∈ H, F p.1 ≠ p.2 ∧ G p.1 ≠ p.2) ∧
      Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  let : Nonempty C := hCne.to_subtype
  let K : Set (C × ℝ) := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' H
  have hK : K.Countable := hH.preimage (injective_stripInclusion C)
  have hKT : Disjoint K T := disjoint_left.mpr fun p hpK hpT ↦ hdis p hpT hpK
  let e : ℝ := (d - c) / 10
  have he : 0 < e := by dsimp [e]; linarith
  have hed : d = c + 10 * e := by dsimp [e]; ring
  have hlow : {p : C × ℝ | p.2 ∈ Ioo (c + 2 * e) (c + 3 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  have hhigh : {p : C × ℝ | p.2 ∈ Ioo (c + 7 * e) (c + 8 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  obtain ⟨f, hf, hfa, hfT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 2 * e < c + 3 * e by linarith) hlow
  obtain ⟨g, hg, hga, hgT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 7 * e < c + 8 * e by linarith) hhigh
  obtain ⟨F, hFf, hF, hFa⟩ := exists_avoiding_extension hC hCne f
    (show c + 2 * e < c + 3 * e by linarith) hf H hH
    (fun p hp hpx ↦ hfa (⟨p.1, hpx⟩, p.2) hp) he
  obtain ⟨G, hGg, hG, hGa⟩ := exists_avoiding_extension hC hCne g
    (show c + 7 * e < c + 8 * e by linarith) hg H hH
    (fun p hp hpx ↦ hga (⟨p.1, hpx⟩, p.2) hp) he
  refine ⟨F, G, ?_, (fun p hp ↦ ⟨hFa p hp, hGa p hp⟩), ?_, ?_⟩
  · intro x
    have hFx := hF x
    have hGx := hG x
    exact ⟨by linarith [hFx.1], by linarith [hFx.2, hGx.1], by linarith [hGx.2]⟩
  · simpa only [hFf] using hfT
  · simpa only [hGg] using hgT

/-- Close the avoiding graphs with two caps, giving a separator with two-point fibres. -/
theorem exists_avoiding_graph_curve {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (hCab : C ⊆ Ioo a b)
    (haH : a ∉ Prod.fst '' H) (hbH : b ∉ Prod.fst '' H)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), ∃ hfg : ∀ x, F x < G x,
      let J := graphCurve F G hfg a b
      IsCompact J ∧ MillerTheory.SeparatingSet J ∧ Disjoint J H ∧
        J ⊆ Icc a b ×ˢ Ioo c d ∧
        (∀ x ∈ C, ∀ y, (x, y) ∈ J ↔ y = F x ∨ y = G x) ∧
        Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  obtain ⟨F, G, hFG, havoid, hfT, hgT⟩ := exists_two_avoiding_graphs hC hCne
    T hTc H hH hdis hcd hT
  let hfg : ∀ x, F x < G x := fun x ↦ (hFG x).2.1
  refine ⟨F, G, hfg, isCompact_graphCurve F G hfg a b,
    separatingSet_graphCurve F G hfg hab, ?_, ?_, ?_, hfT, hgT⟩
  · apply disjoint_left.mpr
    intro p hpJ hpH
    have hpa : p.1 ≠ a := fun he ↦ haH ⟨p, hpH, he⟩
    have hpb : p.1 ≠ b := fun he ↦ hbH ⟨p, hpH, he⟩
    rcases ((mem_graphCurve_iff_of_ne_caps F G hfg hpa hpb).mp hpJ).2 with h | h
    · exact (havoid p hpH).1 h.symm
    · exact (havoid p hpH).2 h.symm
  · intro p hp
    obtain ⟨hx, hy⟩ := graphCurve_bounds F G hfg hp
    exact ⟨hx, lt_of_lt_of_le (hFG p.1).1 hy.1, lt_of_le_of_lt hy.2 (hFG p.1).2.2⟩
  · intro x hx y
    have hxab := hCab hx
    rw [mem_graphCurve_iff_of_ne_caps F G hfg (ne_of_gt hxab.1) (ne_of_lt hxab.2)]
    exact and_iff_right ⟨hxab.1.le, hxab.2.le⟩

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MillerVerticalFibres
section _Consolidated_007

/-!
# Literal vertical fibres and open strips in the planar continuum

Every Cantor coordinate supports the full closed vertical interval in the
actual carrier. Points of a fibre are joined by an explicit vertical path
and therefore belong to the same composant. Open horizontal Cantor sets
times the open vertical interval give actual open subsets of the carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

/-- The retained vertical height interval in the literal plane strip. -/
abbrev VerticalHeight := Icc (-1 : ℝ) 1

/-- Every literal Cantor-strip point belongs to the actual plane carrier. -/
theorem mem_carrier_vertical (x : cantorSet) (y : VerticalHeight) :
    ((x : ℝ), (y : ℝ)) ∈ carrier := by
  have h : ((x : ℝ), (y : ℝ)) ∈ carrier ∩ (Icc (0 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) := by
    rw [carrier_inter_rectangle]
    exact ⟨x.property, y.property⟩
  exact h.1

/-- A literal vertical point, regarded as an element of the actual continuum. -/
def verticalPoint (x : cantorSet) (y : VerticalHeight) : carrier :=
  ⟨((x : ℝ), (y : ℝ)), mem_carrier_vertical x y⟩

/-- Literal strip coordinates depend continuously on both coordinates. -/
theorem continuous_verticalPoint :
    Continuous (fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) := by
  apply Continuous.subtype_mk
  exact (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- Any point of the carrier in the retained vertical band has a Cantor horizontal coordinate. -/
theorem fst_mem_cantorSet {p : ℝ × ℝ} (hp : p ∈ carrier)
    (hy : p.2 ∈ Icc (-1 : ℝ) 1) : p.1 ∈ cantorSet := by
  obtain ⟨q, rfl⟩ := hp
  have hq := middle_time_of_image_band q hy
  rw [parameterMap_of_middle hq]
  exact (MillerCantor.coordinateHomeomorph q.1).property

/-- The explicit vertical path between any two points of one literal fibre. -/
def verticalPath (x : cantorSet) (y z : VerticalHeight) :
    Path (verticalPoint x y) (verticalPoint x z) where
  toFun t := verticalPoint x ⟨(1 - (t : ℝ)) * (y : ℝ) + (t : ℝ) * (z : ℝ), by
    have ht := t.property
    have hy₁ := y.property.1
    have hy₂ := y.property.2
    have hz₁ := z.property.1
    have hz₂ := z.property.2
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.mpr ht.2) (show 0 ≤ (y : ℝ) + 1 by linarith),
        mul_nonneg ht.1 (show 0 ≤ (z : ℝ) + 1 by linarith)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr ht.2) (show 0 ≤ 1 - (y : ℝ) by linarith),
        mul_nonneg ht.1 (show 0 ≤ 1 - (z : ℝ) by linarith)]⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    fun_prop
  source' := by apply Subtype.ext; simp [verticalPoint]
  target' := by apply Subtype.ext; simp [verticalPoint]

/-- Entire vertical fibres lie in one actual composant. -/
theorem verticalPoint_mem_composant (x : cantorSet) (y z : VerticalHeight) :
    verticalPoint x z ∈ composant (verticalPoint x y) :=
  indecomposable_carrier.path_mem_composant (verticalPath x y z)

/-- A composant meeting one point of a vertical fibre contains every point of that fibre. -/
theorem vertical_fibre_saturated {p : carrier} {x : cantorSet} {y : VerticalHeight}
    (hy : verticalPoint x y ∈ composant p) (z : VerticalHeight) :
    verticalPoint x z ∈ composant p :=
  indecomposable_carrier.mem_composant_trans hy (verticalPoint_mem_composant x y z)

/-- An open Cantor set times the open height interval gives an open subset of the carrier. -/
theorem isOpen_verticalStrip {U : Set cantorSet} (hU : IsOpen U) :
    IsOpen ((fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ''
      (U ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})) := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  have he : (fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ''
      ((Subtype.val ⁻¹' V) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1}) =
      {p : carrier | p.val.1 ∈ V ∧ p.val.2 ∈ Ioo (-1 : ℝ) 1} := by
    ext p
    constructor
    · rintro ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
      exact ⟨hx, hy⟩
    · rintro ⟨hx, hy⟩
      have hC := fst_mem_cantorSet p.property ⟨hy.1.le, hy.2.le⟩
      refine ⟨(⟨p.val.1, hC⟩, ⟨p.val.2, ⟨hy.1.le, hy.2.le⟩⟩), ⟨hx, hy⟩, ?_⟩
      exact Subtype.ext (Prod.eta p.val)
  rw [he]
  exact (hV.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    (isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal))

end TopologyByExample.MillerPlane

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.MillerComposantProjections
section _Consolidated_008

/-!
# Composants have meagre horizontal projections in the literal strip

A compact subset of one composant projects to a closed nowhere-dense set of
Cantor coordinates. If its projection contained an open Cantor set, saturation
of every vertical fibre would put a nonempty open strip in that composant,
contradicting its empty interior. The canonical compact exhaustion then makes
the projection of a whole composant meagre, and the same holds for countably
many occupied composants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerPlane

/-- Horizontal Cantor coordinates whose literal vertical fibre meets a specified carrier subset. -/
def stripProjection (A : Set carrier) : Set cantorSet :=
  Prod.fst '' ((fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ⁻¹' A)

/-- The horizontal projection of a compact carrier subset inside the strip is compact. -/
theorem isCompact_stripProjection {A : Set carrier} (hA : IsCompact A) :
    IsCompact (stripProjection A) := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact (hA.isClosed.preimage continuous_verticalPoint).isCompact.image continuous_fst

/-- Projection is monotone in the carrier subset. -/
theorem stripProjection_mono {A B : Set carrier} (hAB : A ⊆ B) :
    stripProjection A ⊆ stripProjection B := image_mono (preimage_mono hAB)

/-- A compact set in one composant has nowhere-dense horizontal projection. -/
theorem isNowhereDense_stripProjection {A : Set carrier} (hA : IsCompact A)
    {p : carrier} (hAp : A ⊆ composant p) : IsNowhereDense (stripProjection A) := by
  rw [IsNowhereDense, (isCompact_stripProjection hA).isClosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  let O : Set carrier := (fun q : cantorSet × VerticalHeight ↦ verticalPoint q.1 q.2) ''
    (interior (stripProjection A) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})
  have hOo : IsOpen O := isOpen_verticalStrip isOpen_interior
  have hOne : O.Nonempty := by
    refine ⟨verticalPoint x ⟨0, by norm_num⟩, ?_⟩
    exact ⟨(x, ⟨0, by norm_num⟩), ⟨hx, by norm_num⟩, rfl⟩
  have hOsub : O ⊆ composant p := by
    rintro z ⟨⟨u, v⟩, ⟨hu, _⟩, rfl⟩
    have huA : u ∈ stripProjection A := interior_subset hu
    obtain ⟨⟨s, t⟩, hst, hsu⟩ := huA
    change s = u at hsu
    subst s
    exact vertical_fibre_saturated (hAp hst) v
  have hOi : O ⊆ interior (composant p) := interior_maximal hOsub hOo
  rw [indecomposable_carrier.interior_composant_eq_empty p] at hOi
  exact hOne.ne_empty (subset_empty_iff.mp hOi)

/-- Strip projection commutes with arbitrary unions. -/
theorem stripProjection_iUnion {ι : Sort*} (A : ι → Set carrier) :
    stripProjection (⋃ i, A i) = ⋃ i, stripProjection (A i) := by
  simp only [stripProjection, preimage_iUnion, image_iUnion]

/-- The horizontal projection of a whole composant is meagre in Cantor space. -/
theorem isMeagre_stripProjection_composant (p : carrier) :
    IsMeagre (stripProjection (composant p)) := by
  rw [composant_eq_iUnion, stripProjection_iUnion]
  apply isMeagre_iUnion
  intro U
  apply (isNowhereDense_stripProjection (p := p) (isCompact_composantPiece p U) ?_).isMeagre
  intro z hz
  rw [composant_eq_iUnion]
  exact mem_iUnion.mpr ⟨U, hz⟩

/-- Countably many occupied composants have meagre combined horizontal projection. -/
theorem isMeagre_stripProjection_composants {D : Set carrier} (hD : D.Countable) :
    IsMeagre (stripProjection (⋃ p ∈ D, composant p)) := by
  simp only [stripProjection_iUnion]
  exact isMeagre_biUnion hD fun p _ ↦ isMeagre_stripProjection_composant p

/-- Every nonempty open Cantor window has a fibre missing all countably many occupied composants. -/
theorem exists_vertical_fibre_avoiding_composants {D : Set carrier} (hD : D.Countable)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ U, ∀ p ∈ D, ∀ y : VerticalHeight, verticalPoint x y ∉ composant p := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hd := dense_of_mem_residual (isMeagre_stripProjection_composants hD)
  obtain ⟨x, hx, hxU⟩ := hd.exists_mem_open hU hUne
  refine ⟨x, hxU, ?_⟩
  intro p hp y hy
  apply hx
  exact ⟨(x, y), mem_iUnion.mpr ⟨p, mem_iUnion.mpr ⟨hp, hy⟩⟩, rfl⟩

end TopologyByExample.MillerPlane

end
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.MillerNoncomplete
section _Consolidated_009

/-!
# The non-completeness obstruction in the Miller plane continuum

A dense subset of the actual planar continuum which meets each composant
in a countable set cannot be a G-delta, and therefore cannot be completely
metrizable. The proof uses its literal open Cantor strip: some vertical
section of a dense G-delta is uncountable, whereas an entire vertical fibre
lies in one composant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerPlane

/-- The open height interval in the literal Cantor strip. -/
abbrev OpenVerticalHeight := Ioo (-1 : ℝ) 1

/-- The literal open Cantor strip as a map into the actual plane continuum. -/
def openVerticalPoint (p : cantorSet × OpenVerticalHeight) : carrier :=
  verticalPoint p.1 ⟨p.2.val, p.2.property.1.le, p.2.property.2.le⟩

/-- Literal open strip coordinates vary continuously. -/
theorem continuous_openVerticalPoint : Continuous openVerticalPoint := by
  apply Continuous.subtype_mk
  change Continuous (fun p : cantorSet × OpenVerticalHeight ↦ ((p.1 : ℝ), (p.2 : ℝ)))
  exact (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- The range of the open strip is exactly the open central height band. -/
theorem range_openVerticalPoint :
    range openVerticalPoint = {p : carrier | p.val.2 ∈ Ioo (-1 : ℝ) 1} := by
  ext p
  constructor
  · rintro ⟨⟨x, y⟩, rfl⟩
    exact y.property
  · intro hy
    have hx := fst_mem_cantorSet p.property ⟨hy.1.le, hy.2.le⟩
    exact ⟨(⟨p.val.1, hx⟩, ⟨p.val.2, hy⟩), Subtype.ext (Prod.eta p.val)⟩

/-- The literal open Cantor strip is open embedded in the plane continuum. -/
theorem isOpenEmbedding_openVerticalPoint : IsOpenEmbedding openVerticalPoint := by
  refine ⟨?_, ?_⟩
  · apply IsEmbedding.of_comp continuous_openVerticalPoint continuous_subtypeVal
    exact IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  · rw [range_openVerticalPoint]
    exact isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)

/-- No dense G-delta in the plane continuum can have all vertical sections countable. -/
theorem not_isGδ_of_dense_countable_vertical_sections {S : Set carrier}
    (hSd : Dense S)
    (hSc : ∀ x : cantorSet, ((fun y : OpenVerticalHeight ↦
      openVerticalPoint (x, y)) ⁻¹' S).Countable) : ¬IsGδ S := by
  intro hSg
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : Nonempty cantorSet := ⟨⟨0, zero_mem_cantorSet⟩⟩
  let : BaireSpace OpenVerticalHeight := isOpen_Ioo.baireSpace
  let : ConnectedSpace OpenVerticalHeight :=
    isConnected_iff_connectedSpace.mp (isConnected_Ioo (by norm_num))
  let : Nontrivial OpenVerticalHeight := ⟨⟨⟨0, by norm_num⟩, ⟨1 / 2, by norm_num⟩,
    by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  obtain ⟨x, hx⟩ := BaireSections.exists_uncountable_section
    (hSg.preimage continuous_openVerticalPoint)
    (hSd.preimage isOpenEmbedding_openVerticalPoint.isOpenMap)
  exact hx (hSc x)

/-- Countable intersections with composants force all literal vertical sections to be countable. -/
theorem countable_vertical_sections_of_countable_composant_intersections {S : Set carrier}
    (hSc : ∀ p : carrier, (S ∩ composant p).Countable) (x : cantorSet) :
    ((fun y : OpenVerticalHeight ↦ openVerticalPoint (x, y)) ⁻¹' S).Countable := by
  have hf : Function.Injective (fun y : OpenVerticalHeight ↦ openVerticalPoint (x, y)) := by
    intro y z h
    exact Subtype.ext (congrArg (fun p : carrier ↦ p.val.2) h)
  apply ((hSc (verticalPoint x ⟨0, by norm_num⟩)).preimage hf).mono
  intro y hy
  exact ⟨hy, verticalPoint_mem_composant x _ _⟩

/-- A dense subset meeting every composant countably cannot be a G-delta. -/
theorem not_isGδ_of_dense_countable_composant_intersections {S : Set carrier}
    (hSd : Dense S) (hSc : ∀ p : carrier, (S ∩ composant p).Countable) : ¬IsGδ S :=
  not_isGδ_of_dense_countable_vertical_sections hSd
    (countable_vertical_sections_of_countable_composant_intersections hSc)

/-- A dense subset meeting every composant countably is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    {S : Set carrier} (hSd : Dense S)
    (hSc : ∀ p : carrier, (S ∩ composant p).Countable) :
    ¬IsCompletelyMetrizableSpace S := by
  intro h
  exact not_isGδ_of_dense_countable_composant_intersections hSd hSc
    (isGδ_of_dense_of_completelyMetrizable hSd)

end TopologyByExample.MillerPlane

end
end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.ScaleCardinality
section _Consolidated_010

/-!
# Cardinality of the bounding-scale space

Strict eventual increase makes the scale injective. Its increasing-function
range codes remain injective, and adjoining the countable finite-support
set preserves the exact cardinality b.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A strictly eventually increasing family on a linear order is injective. -/
theorem injective_of_strict_eventual_increase {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · obtain ⟨n, hn⟩ := (hi a b hab).exists
    exact False.elim ((ne_of_lt hn) (congrFun he n))
  · exact hab
  · obtain ⟨n, hn⟩ := (hi b a hba).exists
    exact False.elim ((ne_of_lt hn) (congrFun he.symm n))

/-- Range coding preserves injectivity of a family of increasing functions. -/
theorem injective_scale_codes {J : Type*} (f : J → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a)) (hi : Function.Injective f) :
    Function.Injective (fun a ↦ rangeCode (f a)) := by
  intro a b h
  exact hi (rangeCode_injective_on_strictMono (hf a) (hf b) h)

/-- The scale plus every finite-support point has cardinality exactly b. -/
theorem cardinal_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(withFiniteSupport f) = boundingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = boundingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_strict_eventual_increase f hi))).trans cardinal_boundingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets

end

end _Consolidated_010
