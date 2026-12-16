/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SmallClasses

/-!
# Chains of open sets and Noetherian spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace HereditarilyConnectedSpace

variable [HereditarilyConnectedSpace X]

private structure Neighbourhood (x : X) where
  val : Set X
  property : IsOpen val ∧ x ∈ val

/-- Keep the first neighbourhood in an auxiliary well-order below each given neighbourhood. -/
theorem wellBased : RadialMore.WellBased X where
  out x := by
    let B := Neighbourhood x
    obtain ⟨o, hw⟩ := exists_wellFoundedLT B
    let := o
    let := hw
    let R := {U : B | ∀ V : B, V < U → U.val ⊆ V.val}
    have aux (U : B) : ∃ V : R, V.val.val ⊆ U.val := by
      obtain ⟨V, hv, hm⟩ := wellFounded_lt.has_min {V : B | V.val ⊆ U.val} ⟨U, fun _ h ↦ h⟩
      refine ⟨⟨V, fun W hw ↦ ?_⟩, hv⟩
      exact (isChain_isOpen.total V.property.1 W.property.1).resolve_right
        fun h ↦ hm W (h.trans hv) hw
    have : Nonempty R := (aux ⟨Set.univ, isOpen_univ, mem_univ _⟩).nonempty
    apply RadialMore.based (B := fun V : R ↦ V.val.val)
    refine ⟨hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨V, hv⟩ := aux ⟨U, ho, hx⟩
      exact ⟨V, trivial, hv.trans hu⟩
    · rintro ⟨V, _, hv⟩
      exact mem_of_superset (V.val.property.1.mem_nhds V.val.property.2) hv
    · intro V W h
      rcases h.eq_or_lt with rfl | h
      · exact subset_rfl
      exact W.property V.val h

private theorem bound (κ : Cardinal.{u}) (hk : ℵ₀ ≤ κ) (hX : κ ≤ #X)
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, #U < κ) : #X ≤ κ := by
  obtain ⟨A, ha⟩ := le_mk_iff_exists_set.mp hX
  choose U hu hc using h
  let V (x : X) := interior (U x)
  have hx (x : X) : x ∈ V x := mem_interior_iff_mem_nhds.mpr (hu x)
  have hv (x : X) : #(V x) < κ := (mk_le_mk_of_subset interior_subset).trans_lt (hc x)
  have he : (⋃ y : A, V y) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : ¬ A ⊆ V x := fun hs ↦ (hv x).not_ge (ha.ge.trans (mk_le_mk_of_subset hs))
    obtain ⟨y, hy, hyn⟩ := not_subset.mp hne
    have hs : V x ⊆ V y := (isChain_isOpen.total isOpen_interior isOpen_interior).resolve_right
      fun h ↦ hyn (h (hx y))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hs (hx x)⟩
  have hle := (mk_iUnion_le (fun y : A ↦ V y)).trans
    (mul_le_mul' ha.le (ciSup_le' fun y ↦ (hv y).le))
  simpa only [he, mk_univ, mul_eq_self hk] using hle

/-- A chain of finite neighbourhoods covers at most countably many points. -/
theorem countable_of_locallyFinite [LocallyFiniteSpace X] : Countable X := by
  cases finite_or_infinite X with
  | inl h => infer_instance
  | inr h =>
    refine mk_le_aleph0_iff.mp (bound ℵ₀ le_rfl (aleph0_le_mk X) fun x ↦ ?_)
    obtain ⟨U, hu, hf⟩ := LocallyFiniteSpace.out x
    exact ⟨U, hu, mk_lt_aleph0_iff.mpr hf⟩

/-- An uncountable union of a chain of countable sets has size ℵ₁. -/
theorem alephOne_of_locallyCountable [LocallyCountableSpace X] (h : ¬ Countable X) :
    #X = ℵ₁ := by
  have hc : ℵ₁ ≤ #X := aleph_one_le_iff.mpr (not_le.mp (mt mk_le_aleph0_iff.mp h))
  refine le_antisymm (bound ℵ₁ (aleph_one_le_iff.mp le_rfl).le hc fun x ↦ ?_) hc
  obtain ⟨U, hu, hs⟩ := LocallyCountableSpace.out x
  exact ⟨U, hu, hs.le_aleph0.trans_lt (aleph_one_le_iff.mp le_rfl)⟩

omit [HereditarilyConnectedSpace X] in
private theorem smaller {W : Set X} (ho : IsOpen W) (hn : ¬IsCompact W) {x : X} (hx : x ∈ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊂ W := by
  by_contra he
  apply hn
  refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  refine ⟨{i}, ?_⟩
  have hs : W ⊆ U i := fun y hy ↦ by
    by_contra h
    exact he ⟨W ∩ U i, ho.inter (hu i), ⟨hx, hi⟩, inter_subset_left, fun hh ↦ h (hh hy).2⟩
  simpa using hs

private theorem many_points [SoberSpace X] (V : ℚ → Set X) (hv : StrictMono V)
    (ho : ∀ q, IsOpen (V q)) : 𝔠 ≤ #X := by
  let W (r : ℝ) := ⋃ q : ℚ, ⋃ (_ : (q : ℝ) < r), V q
  have hle (r : ℝ) (q : ℚ) (h : r < q) : W r ⊆ V q := by
    refine iUnion₂_subset fun p hp ↦ (hv ?_).le
    exact_mod_cast (show (p : ℝ) < q from hp.trans h)
  have hw : StrictMono W := by
    intro r s hrs
    obtain ⟨p, hr, hp⟩ := exists_rat_btwn hrs
    obtain ⟨q, hq, hs⟩ := exists_rat_btwn hp
    have hpq : p < q := by exact_mod_cast hq
    exact lt_of_le_of_lt (hle r p hr) ((hv hpq).trans_le
      (show V q ⊆ W s from fun _ h ↦ mem_iUnion₂.mpr ⟨q, hs, h⟩))
  have hir (r : ℝ) : IsIrreducible (W r)ᶜ := by
    constructor
    · obtain ⟨x, -, hx⟩ := not_subset.mp (hw (lt_add_one r)).not_ge
      exact ⟨x, hx⟩
    · rintro A B ha hb ⟨a, har, ha'⟩ ⟨b, hbr, hb'⟩
      rcases isChain_isOpen.total ha hb with h | h
      · exact ⟨a, har, ha', h ha'⟩
      · exact ⟨b, hbr, h hb', hb'⟩
  have hc (r : ℝ) : IsClosed (W r)ᶜ :=
    (isOpen_iUnion fun q ↦ isOpen_iUnion fun _ ↦ ho q).isClosed_compl
  have hinj : Function.Injective (fun r ↦ (hir r).genericPoint) := by
    intro r s h
    apply hw.injective
    apply compl_injective
    rw [← (hir r).closure_genericPoint (hc r), ← (hir s).closure_genericPoint (hc s)]
    rw [show (hir r).genericPoint = (hir s).genericPoint from h]
  have h : Nonempty (ℝ ↪ X) := ⟨⟨_, hinj⟩⟩
  rwa [← lift_mk_le', mk_real, lift_continuum, lift_uzero] at h

/-- A missing compact open neighbourhood would give a dense interval of open sets,
and sobriety would realise its real cuts by distinct points. -/
theorem spectral_of_small [CompactSpace X] [SoberSpace X] (hc : #X < 𝔠) : SpectralSpace X := by
  classical
  have : QuasiSeparatedSpace X := by
    constructor
    intro A B ha hca hb hcb
    rcases isChain_isOpen.total ha hb with h | h
    · rwa [inter_eq_left.mpr h]
    · rwa [inter_eq_right.mpr h]
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_⟩
    by_contra hn
    let P := {V : Set X | IsOpen V ∧ x ∈ V ∧ V ⊆ U}
    have hnc (V : P) : ¬ IsCompact V.val := fun hk ↦
      hn ⟨V.val, ⟨V.property.1, hk⟩, V.property.2⟩
    have hchain : IsChain (· < ·) P := by
      intro A hA B hB hne
      exact (isChain_isOpen.total hA.1 hB.1).imp (fun h ↦ lt_of_le_of_ne h hne)
        fun h ↦ lt_of_le_of_ne h hne.symm
    let := hchain.linearOrder
    have : Nontrivial P := by
      let top : P := ⟨U, hu, hx, subset_rfl⟩
      obtain ⟨V, ho, hv, hs⟩ := smaller hu (hnc top) hx
      exact ⟨top, ⟨V, ho, hv, hs.1⟩, fun e ↦ hs.2 (congrArg Subtype.val e).subset⟩
    have : DenselyOrdered P := by
      constructor
      intro A B hab
      obtain ⟨y, hy, hya⟩ := not_subset.mp (show ¬ B.val ⊆ A.val from hab.not_ge)
      obtain ⟨V, ho, hv, hs⟩ := smaller B.property.1 (hnc B) hy
      have ha : A.val ⊆ V := (isChain_isOpen.total A.property.1 ho).resolve_right fun h ↦ hya (h hv)
      exact ⟨⟨V, ho, ha A.property.2.1, hs.1.trans B.property.2.2⟩,
        ⟨ha, fun h ↦ hya (h hv)⟩, hs⟩
    obtain ⟨f⟩ := Order.embedding_from_countable_to_dense (α := ℚ) (β := P)
    exact hc.not_ge (many_points (fun q ↦ (f q).val) (fun _ _ h ↦ f.strictMono h)
      (fun q ↦ (f q).property.1))
  exact {}

end HereditarilyConnectedSpace

/-- Minimise the closure of a point specializing to its image. -/
theorem fixedPoint_of_noetherian_generic [NoetherianSpace X] [HasGenericPoint X] [T0Space X] :
    FixedPointProperty X where
  out f hf := by
    have : WellFoundedLT (Closeds X) :=
      ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
    obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
    let C (x : X) : Closeds X := ⟨closure {x}, isClosed_closure⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := wellFounded_lt.has_min
      (C '' {x | x ⤳ f x}) ⟨C p, p, hp _, rfl⟩
    change x ⤳ f x at hx
    have hs : C (f x) ≤ C x :=
      closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hx))
        isClosed_closure
    have ht := hm (C (f x)) ⟨f x, hx.map hf, rfl⟩
    have hy : f x ⤳ x := specializes_iff_mem_closure.mpr
      (show x ∈ (C (f x) : Set X) from (hs.eq_or_lt.resolve_right ht).ge
        (show x ∈ (C x : Set X) from subset_closure rfl))
    exact ⟨x, (hy.antisymm hx).eq⟩

/-- Every open set in a Noetherian space is a finite union of k-network members. -/
theorem secondCountable_of_noetherian_network [NoetherianSpace X] [CountableKNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  have hb : IsTopologicalBasis {U : Set X | IsOpen U} :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h) fun _ U hx ho ↦ ⟨U, ho, hx, subset_rfl⟩
  refine hb.secondCountableTopology (((countable_ofPred_finite_subset hc).image sUnion).mono ?_)
  intro U hu
  obtain ⟨F, hf, hfin, he, he'⟩ := hn U (NoetherianSpace.isCompact U) U hu subset_rfl
  exact ⟨F, ⟨hfin, hf⟩, Subset.antisymm he' he⟩

/-- Each point has an indiscrete open neighbourhood. -/
theorem partition_of_local_countable_pseudo [LocallyCountableSpace X]
    [LocallyPseudoMetrizableSpace X] [LocallyConnectedSpace X] : PartitionTopologySpace X where
  closed U ho := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨A, ha, hc⟩ := LocallyCountableSpace.out x
    obtain ⟨B, hb, hB⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨V, hv, hvo, hxv, hvc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _ (inter_mem ha hb)
    have := (hc.mono (hv.trans inter_subset_left)).to_subtype
    have : PseudoMetrizableSpace V :=
      (IsEmbedding.inclusion (hv.trans inter_subset_right)).isInducing.pseudoMetrizableSpace
    have := isPreconnected_iff_preconnectedSpace.mp hvc.isPreconnected
    have := stronglyConnectedSpace_of_preconnectedSpace_of_countable (X := V)
    have := indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace (X := V)
    obtain ⟨y, hy, hyu⟩ := mem_closure_iff.mp hx V hvo hxv
    exact (Inseparable.all (⟨x, hxv⟩ : V) ⟨y, hy⟩).mem_open_iff
      (ho.preimage continuous_subtypeVal) |>.mpr hyu

end TopologyByExample
