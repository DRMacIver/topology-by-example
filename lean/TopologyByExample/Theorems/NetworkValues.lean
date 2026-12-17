/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.CompactnessVariants
import Mathlib.Tactic.TypeStar

/-!
# Examples of networks

Countable covers by second-countable pieces give networks. A stronger condition,
that every compact set lies in one piece, gives a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Pull an open set back to the domain and take an image of a basic neighbourhood. -/
theorem network_piece [SecondCountableTopology Y] {f : Y → X} (hf : Continuous f) :
    ∃ N : Set (Set X), N.Countable ∧ ∀ x ∈ range f, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V ∈ N, x ∈ V ∧ V ⊆ U := by
  refine ⟨Set.image f '' countableBasis Y, (countable_countableBasis Y).image _, ?_⟩
  rintro _ ⟨y, rfl⟩ U ho hy
  obtain ⟨s, hs, hys, hsu⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
    (show y ∈ f ⁻¹' U from hy) (ho.preimage hf)
  exact ⟨_, mem_image_of_mem _ hs, mem_image_of_mem _ hys, image_subset_iff.mpr hsu⟩

/-- Two continuous images of second-countable spaces suffice. -/
theorem CountableNetwork.of_two_pieces [SecondCountableTopology Y] [SecondCountableTopology Z]
    {f : Y → X} {g : Z → X} (hf : Continuous f) (hg : Continuous g)
    (he : range f ∪ range g = univ) : CountableNetwork X := by
  obtain ⟨N, hn, hN⟩ := network_piece hf
  obtain ⟨M, hm, hM⟩ := network_piece hg
  refine ⟨⟨_, hn.union hm, fun x U ho hx ↦ ?_⟩⟩
  rcases (he.symm ▸ mem_univ x : x ∈ range f ∪ range g) with h | h
  · obtain ⟨s, hs, hp⟩ := hN x h U ho hx
    exact ⟨s, Or.inl hs, hp⟩
  · obtain ⟨s, hs, hp⟩ := hM x h U ho hx
    exact ⟨s, Or.inr hs, hp⟩

/-- The butterfly space splits into the axis and upper half-plane. -/
theorem Butterfly.countableNetwork : CountableNetwork Butterfly :=
  .of_two_pieces continuous_axisPt continuous_ofUpper range_axisPt_union_range_ofUpper

open Cardinal in
/-- An injection into the reals pulls the usual countable basis back to a cofinite network. -/
theorem CofiniteTopology.countableNetwork {A : Type*} (h : #A = 𝔠) :
    CountableNetwork (_root_.CofiniteTopology A) := by
  obtain ⟨f⟩ : Nonempty (_root_.CofiniteTopology A ↪ ℝ) := by
    rw [← lift_mk_le', mk_real, lift_continuum, lift_uzero]
    exact (mk_congr (_root_.CofiniteTopology.of (X := A))).symm.le.trans h.le
  refine ⟨⟨_, (countable_countableBasis ℝ).image (Set.preimage f), fun x U ho hx ↦ ?_⟩⟩
  have hc := ((_root_.CofiniteTopology.isOpen_iff.mp ho ⟨x, hx⟩).image f).isClosed
  have hn : f x ∈ (f '' Uᶜ)ᶜ := by simpa using hx
  obtain ⟨s, hs, hxs, hsu⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open hn hc.isOpen_compl
  exact ⟨_, mem_image_of_mem _ hs, hxs, fun y hy ↦ by_contra fun hu ↦
    hsu hy (mem_image_of_mem _ hu)⟩

/-- The real cofinite example has a countable network. -/
theorem CofiniteReal.countableNetwork : CountableNetwork (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.countableNetwork Cardinal.mk_real

/-- The least elements of network members on the lower-limit line exhaust the line. -/
theorem SorgenfreyLine.not_countableNetwork : ¬CountableNetwork SorgenfreyLine := by
  rintro ⟨N, hc, hn⟩
  choose s hs hxs hsx using fun x ↦ hn x _ (isOpen_Ici x) self_mem_Ici
  have := hc.to_subtype
  have : Countable SorgenfreyLine :=
    Function.Injective.countable (f := fun x ↦ (⟨s x, hs x⟩ : N)) fun x y h ↦ by
      have he : s x = s y := congrArg Subtype.val h
      exact le_antisymm (hsx x (he ▸ hxs y)) (hsx y (he ▸ hxs x))
  exact Cardinal.not_countable_real (countable_univ_iff.2 toReal.symm.injective.countable)

/-- A horizontal line would inherit a σ-locally finite network and hence a countable one. -/
theorem SorgenfreyLine.not_sigmaLocallyFiniteNetwork_prod :
    ¬SigmaLocallyFiniteNetwork (SorgenfreyLine × SorgenfreyLine) := by
  intro _
  have := SigmaLocallyFiniteNetwork.of_isInducing
    (isEmbedding_prodMkLeft (0 : SorgenfreyLine) (X := SorgenfreyLine)).isInducing
  exact not_countableNetwork SigmaLocallyFiniteNetwork.countable_of_lindelof

namespace DeletedRadius

open DeletedDiscPlane

/-- A network must distinguish points along the deleted radii. -/
theorem not_countableNetwork : ¬CountableNetwork DeletedRadius := by
  rintro ⟨N, hc, hn⟩
  choose B hb hx hs using fun x : ℝ ↦ hn (ofPlane (x, 0)) _ (isOpen_nbhd add_notMem (x, 0) 1)
    ⟨(x, 0), mem_nbhd_self zero_notMem _ one_pos, rfl⟩
  have hle : ∀ x y : ℝ, B x = B y → y ≤ x := by
    intro x y hxy
    obtain ⟨w, hw, hw'⟩ := hs x (hxy ▸ hx y)
    have he : w = (y, 0) := hw'
    subst w
    by_contra hlt
    exact hw.2 ⟨rfl, by simpa using hlt⟩
  have hinj : InjOn B univ := fun x _ y _ hxy ↦ le_antisymm (hle y x hxy.symm) (hle x y hxy)
  exact Cardinal.not_countable_real
    (Set.MapsTo.countable_of_injOn (f := B) (s := univ) (t := N) (fun x _ ↦ hb x) hinj hc)

end DeletedRadius

/-- Singletons of a closed discrete subspace form a locally finite family. -/
theorem locallyFinite_closed_discrete {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) :
    LocallyFinite (fun d : D ↦ ({d.val} : Set X)) := by
  intro x
  have ho := isClosed_of_subset_discrete_closed (sdiff_subset (s := D) (t := {x})) hd hc
  refine ⟨_, ho.isOpen_compl.mem_nhds (show x ∈ (D \ {x})ᶜ from fun h ↦ h.2 rfl), ?_⟩
  refine Set.Subsingleton.finite fun a ha b hb ↦ Subtype.ext ?_
  have eq (d : D) (h : (({d.val} : Set X) ∩ (D \ {x})ᶜ).Nonempty) : d.val = x := by
    obtain ⟨_, rfl, hv⟩ := h
    exact by_contra fun hn ↦ hv ⟨d.property, hn⟩
  exact (eq a ha).trans (eq b hb).symm

/-- Adjoin the singletons of a closed discrete set to countable network data off it. -/
theorem SigmaLocallyFiniteNetwork.of_discrete_piece {D : Set X} (hc : IsClosed D)
    (hd : IsDiscrete D) {N : Set (Set X)} (hn : N.Countable)
    (h : ∀ x ∈ Dᶜ, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V ∈ N, x ∈ V ∧ V ⊆ U) :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, he, hf⟩ := finite_layers hn
  let A : ℕ → Set (Set X) := fun n ↦
    Nat.casesOn (motive := fun _ ↦ Set (Set X)) n (range fun d : D ↦ ({d.val} : Set X)) B
  refine ⟨⟨A, fun x U ho hx ↦ ?_, ?_⟩⟩
  · by_cases hxD : x ∈ D
    · exact ⟨{x}, mem_iUnion.mpr ⟨0, (⟨⟨x, hxD⟩, rfl⟩ : {x} ∈ range
        fun d : D ↦ ({d.val} : Set X))⟩, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hp⟩ := h x hxD U ho hx
    rw [← he] at hv
    obtain ⟨n, hv⟩ := mem_iUnion.mp hv
    exact ⟨V, mem_iUnion.mpr ⟨n + 1, hv⟩, hp⟩
  · rintro (_ | n)
    · exact (locallyFinite_closed_discrete hc hd).on_range
    · have : Finite (A (n + 1)) := (hf n).to_subtype
      exact locallyFinite_of_finite _

/-- A closed discrete set and a countable complement suffice. -/
theorem SigmaLocallyFiniteNetwork.of_countable_compl {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) (hn : Dᶜ.Countable) :
    SigmaLocallyFiniteNetwork X :=
  of_discrete_piece hc hd (hn.image fun x ↦ ({x} : Set X)) fun _ hx _ _ h ↦
    ⟨_, mem_image_of_mem _ hx, rfl, singleton_subset_iff.mpr h⟩

/-- A countable basis on the open half-plane and singletons on the axis suffice. -/
theorem Niemytzki.sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork Niemytzki := by
  obtain ⟨N, hn, h⟩ := network_piece isOpenEmbedding_ofUpper.continuous
  rw [range_ofUpper] at h
  exact .of_discrete_piece isClosed_axis (isDiscrete_iff_discreteTopology.2 discreteTopology_axis)
    hn h

/-- Lower-line basic sets and upper-line singletons. -/
theorem EverywhereDoubledLine.sigmaLocallyFiniteNetwork :
    SigmaLocallyFiniteNetwork EverywhereDoubledLine := by
  obtain ⟨N, hn, h⟩ := network_piece continuous_lower
  refine .of_discrete_piece isClosed_upper isDiscrete_upper hn fun q hq ↦ h q ?_
  obtain ⟨⟨t, b⟩, rfl⟩ := toProd.symm.surjective q
  cases b
  · exact ⟨t, rfl⟩
  · exact False.elim (hq ⟨t, rfl⟩)

/-- The irrationals are closed discrete and their complement is countable. -/
theorem RationalSequence.sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork RationalSequence :=
  .of_countable_compl isClosed_irrationals isDiscrete_irrationals countable_compl_irrationals

namespace StrongUltrafilter

/-- The free ultrafilters form a closed discrete set with countable complement. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork StrongUltrafilter := by
  refine .of_countable_compl (D := range free) ?_ ?_ ?_
  · exact isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, G, rfl⟩
      rcases hy with hy | ⟨n, hn⟩
      · exact hy
      · exact absurd hn (nat_ne_free n G)
    · rintro rfl
      exact ⟨mem_insert _ _, F, rfl⟩
  · refine (countable_range nat).mono ?_
    rintro (n | F) h
    · exact ⟨n, rfl⟩
    · exact False.elim (h ⟨F, rfl⟩)

end StrongUltrafilter

/-- A countable family of second-countable subspaces cofinal among compact sets suffices. -/
theorem CountableKNetwork.of_stages (A : ℕ → Set X)
    (ha : ∀ n, SecondCountableTopology (A n))
    (hb : ∀ K : Set X, IsCompact K → ∃ n, K ⊆ A n) : CountableKNetwork X := by
  let N := fun n ↦ Set.image (Subtype.val : A n → X) '' countableBasis (A n)
  have hc (n : ℕ) : (N n).Countable := (countable_countableBasis _).image _
  refine ⟨⟨_, countable_iUnion hc, fun K hK U ho hKU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hb K hK
  let f : A n → X := Subtype.val
  have he : f '' (f ⁻¹' K) = K := image_preimage_eq_of_subset (by simpa [f] using hn)
  have hk : IsCompact (f ⁻¹' K) := IsEmbedding.subtypeVal.isCompact_iff.mpr (by rwa [he])
  obtain ⟨F, hf, hfin, hcover, hsub⟩ :=
    IsKNetwork.of_basis (isBasis_countableBasis (A n)) _ hk _
      (ho.preimage continuous_subtypeVal) (preimage_mono hKU)
  refine ⟨_, (image_mono hf).trans (subset_iUnion N n), hfin.image (Set.image f), ?_⟩
  rw [← image_sUnion]
  exact ⟨he ▸ image_mono hcover, image_subset_iff.mpr hsub⟩

/-- Compact subsets of the sequential fan lie in compact countable finite-spine subfans. -/
theorem SequentialFan.countableKNetwork : CountableKNetwork SequentialFan := by
  refine .of_stages initialSpines (fun n ↦ ?_) fun _ ↦ exists_spine_bound_of_isCompact
  have : CompactSpace (initialSpines n) := isCompact_iff_compactSpace.mp (isCompact_initialSpines n)
  exact secondCountableTopology_of_countable_of_locallyCompact_of_t2

namespace WeakHilbert

/-- Norm balls exhaust the weak Hilbert space and carry the topology of their coordinates. -/
theorem countableKNetwork : CountableKNetwork Space := by
  refine .of_stages (fun n ↦ ball n) (fun n ↦ ?_) fun K hk ↦ ?_
  · have : CompactSpace (ball n) := isCompact_iff_compactSpace.mp (isCompact_ball n)
    have hc : Continuous coordinates := by
      apply continuous_pi
      intro i
      exact LinearMap.IsWeak.continuous_eval (WeakSpace.pairing ℝ H)
        (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i)
    have hi : Function.Injective coordinates :=
      fun _ _ h ↦ (toWeakSpace ℝ H).symm.injective (Subtype.ext h)
    exact ((hc.comp (continuous_subtypeVal (p := fun x ↦ x ∈ ball n))).isClosedEmbedding
      (hi.comp Subtype.val_injective)).isEmbedding.secondCountableTopology
  · obtain ⟨C, hc⟩ := norm_bounded_of_isCompact hk
    obtain ⟨n, hn⟩ := exists_nat_gt C
    exact ⟨n, fun x hx ↦ (hc x hx).trans hn.le⟩

end WeakHilbert

end TopologyByExample
