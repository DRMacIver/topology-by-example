/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Sigma
import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.Spectral.Basic
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.Connectedness.Bundle10
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
import all TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle16
import all TopologyByExample.Theorems.General.Bundle16
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PiBase.Bundle02
import all TopologyByExample.Theorems.PiBase.Bundle02
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
import all TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Theorems.PiBase.Bundle04`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PiCech
section _Consolidated_001

/-!
# Compact subspace tests and separation by cozero sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a perfectly normal F-space the closure of every open set is open. -/
theorem extremal_of_perfect_f [PerfectlyNormalSpace X] [FSpace X] :
    ExtremallyDisconnected X := by
  have aux (U : Set X) (hu : IsOpen U) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = U := by
    obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal hu.isClosed_compl
    exact ⟨⟨f, hf⟩, show (f ⁻¹' {0})ᶜ = U by rw [he, compl_compl]⟩
  constructor
  intro U hu
  obtain ⟨f, hf⟩ := aux U hu
  obtain ⟨g, hg⟩ := aux (closure U)ᶜ isClosed_closure.isOpen_compl
  have hd := FSpace.out f g
  rw [hf, hg] at hd
  apply isClosed_compl_iff.mp
  apply closure_subset_iff_isClosed.mp
  exact fun _ hx hy ↦ disjoint_left.mp
    (hd (disjoint_compl_right.mono_left subset_closure)) hy hx

/-- A countable outer base shrinks around a compactum, trapping any sequence
chosen along it in a larger compactum. -/
theorem CechCompleteSpace.coherent [h : CechCompleteSpace X] : CompactlyCoherentSpace X := by
  have := h.t35
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  have test (K : Set X) (hk : IsCompact K) : IsClosed (K ∩ A) := by
    have hsub : IsClosedEmbedding (Subtype.val : K → X) := .subtypeVal hk.isClosed
    have ht := hsub.isClosedMap _ (ha K hk)
    rwa [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] at ht
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hc, hxc, ho, hw, hs, hb⟩ :=
    SatA.exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  obtain ⟨D, hd, hd', hd''⟩ := exists_mem_nhds_isClosed_subset
    ((test C hc).isOpen_compl.mem_nhds (show x ∉ C ∩ A from fun h ↦ hx h.2))
  by_contra hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∈ D ∧ y ∈ A := by
    by_contra! h
    exact hn (mem_of_superset (inter_mem ((ho n).mem_nhds (hs n hxc)) hd)
      fun _ h' ↦ h _ h'.1 h'.2)
  choose y hy hy' using hex
  have hK : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hb _ (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    rcases lt_or_ge n m with hnm | hnm
    · exact Or.inr (ht' (mem_image_of_mem y hnm))
    exact Or.inl (hm (hw hnm (hy n)))
  obtain ⟨n, hn⟩ := hb _ ((test _ hK).inter hd').isOpen_compl
    fun _ hc h ↦ hd'' h.2 ⟨hc, h.1.2⟩
  exact hn (hy n) ⟨⟨.inr (mem_range_self n), (hy' n).2⟩, (hy' n).1⟩

namespace CechCompleteSpace

open CoverGames

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]

private abbrev Node (e : X → Y) := {U : Set Y // IsOpen U ∧ (e ⁻¹' U).Nonempty}

private theorem split {e : X → Y} (he : IsEmbedding e) (hp : ¬HasIsolatedPoint X)
    (G : Set Y) (hg : IsOpen G) (hs : range e ⊆ G) (U : Node e) :
    ∃ L R : Node e, closure L.val ⊆ U.val ∩ G ∧ closure R.val ⊆ U.val ∩ G ∧
      Disjoint (closure L.val) (closure R.val) := by
  obtain ⟨x, hx⟩ := U.property.2
  have ht : (e ⁻¹' U.val).Nontrivial := (nontrivial_iff_ne_singleton hx).mpr
    fun h ↦ hp ⟨x, h ▸ U.property.1.preimage he.continuous⟩
  obtain ⟨a, ha, b, hb, hn⟩ := ht
  obtain ⟨V, W, hv, hw, hav, hbw, hd⟩ := t2_separation (he.injective.ne hn)
  have shrink (z : X) (hz : z ∈ e ⁻¹' U.val) (S : Set Y) (ho : IsOpen S) (h : e z ∈ S) :
      ∃ D : Node e, closure D.val ⊆ (U.val ∩ G) ∩ S := by
    obtain ⟨D, hd, hc, hs'⟩ := exists_mem_nhds_isClosed_subset
      (((U.property.1.inter hg).inter ho).mem_nhds ⟨⟨hz, hs (mem_range_self z)⟩, h⟩)
    exact ⟨⟨interior D, isOpen_interior, z, mem_interior_iff_mem_nhds.mpr hd⟩,
      (closure_minimal interior_subset hc).trans hs'⟩
  obtain ⟨L, hl⟩ := shrink a ha V hv hav
  obtain ⟨R, hr⟩ := shrink b hb W hw hbw
  exact ⟨L, R, hl.trans inter_subset_left, hr.trans inter_subset_left,
    hd.mono (hl.trans inter_subset_right) (hr.trans inter_subset_right)⟩

private theorem no_cover [Nonempty X] {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e))
    (hp : ¬HasIsolatedPoint X) (h : Wins .point .one .sequence X) : False := by
  obtain ⟨G, ho, heq⟩ := hg.eq_iInter_nat
  choose L R hl hr hd using fun n ↦ split he hp (G n) (ho n)
    (show range e ⊆ G n by rw [heq]; exact iInter_subset _ n)
  let root : Node e := ⟨univ, isOpen_univ, Classical.arbitrary X, mem_univ _⟩
  let T : ℕ → Set (Node e) := Nat.rec {root} fun n F ↦ (L n '' F) ∪ (R n '' F)
  have ht (n : ℕ) : (T n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact (ih.image (L n)).union (ih.image (R n))
  let U (n : ℕ) : Set (Set X) := {V | IsOpen V ∧ ∀ P ∈ T n, ∃ Q ∈ T (n + 1),
    closure Q.val ⊆ P.val ∩ G n ∧ Disjoint V (e ⁻¹' closure Q.val)}
  have legal (n) : Legal .point (U n) := by
    have cover (x : X) : ∃ V ∈ U n, x ∈ V := by
      have step (P : Node e) : ∃ Q : Node e, (P ∈ T n → Q ∈ T (n + 1)) ∧
          closure Q.val ⊆ P.val ∩ G n ∧ e x ∉ closure Q.val := by
        by_cases hx : e x ∈ closure (L n P).val
        · exact ⟨R n P, fun h ↦ .inr (mem_image_of_mem _ h), hr n P,
            fun hy ↦ disjoint_left.mp (hd n P) hx hy⟩
        exact ⟨L n P, fun h ↦ .inl (mem_image_of_mem _ h), hl n P, hx⟩
      choose Q hq hs hx using step
      refine ⟨⋂ P ∈ T n, (e ⁻¹' closure (Q P).val)ᶜ,
        ⟨(ht n).isOpen_biInter (fun _ _ ↦
          (isClosed_closure.preimage he.continuous).isOpen_compl), fun P hP ↦
          ⟨Q P, hq P hP, hs P, disjoint_left.mpr fun _ hv hy ↦ mem_iInter₂.mp hv P hP hy⟩⟩,
        mem_iInter₂.mpr fun P _ ↦ hx P⟩
    obtain ⟨V, hv, -⟩ := cover (Classical.arbitrary X)
    refine ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨V, hv, hx⟩ := cover x
    exact ⟨V, hv, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw U legal
  choose V hv using fun n ↦ show ∃ v, F U n = {v} from (hf n).2
  have step (n : ℕ) (P : T n) : ∃ Q : T (n + 1), closure Q.val.val ⊆ P.val.val ∩ G n ∧
      Disjoint (V n) (e ⁻¹' closure Q.val.val) := by
    have hm : V n ∈ U n := (hf n).1 (by rw [hv]; exact mem_singleton _)
    obtain ⟨Q, hq, hs, hd⟩ := hm.2 P.val P.property
    exact ⟨⟨Q, hq⟩, hs, hd⟩
  choose next hs hd using step
  let B : (n : ℕ) → T n := Nat.rec ⟨root, mem_singleton _⟩ next
  let K (n : ℕ) := closure (B n).val.val
  have hsub (n : ℕ) : K (n + 1) ⊆ K n :=
    (hs n (B n)).trans (inter_subset_left.trans subset_closure)
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨x, hx⟩ := (B n).val.property.2
    exact ⟨e x, subset_closure hx⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hsub hne
    isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  have hm : y ∈ range e := by
    rw [heq]
    exact mem_iInter.mpr fun n ↦ (hs n (B n) (mem_iInter.mp hy (n + 1))).2
  obtain ⟨x, rfl⟩ := hm
  obtain ⟨v, hv', hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  rw [hv] at hn
  obtain rfl := mem_singleton_iff.mp hn
  exact disjoint_left.mp (hd n (B n)) (hx (mem_singleton _)) (mem_iInter.mp hy (n + 1))

/-- A nonempty Čech-complete Rothberger space has an isolated point. -/
theorem isolated [h : CechCompleteSpace X] (hw : Wins .point .one .sequence X) (hne : ¬IsEmpty X) :
    HasIsolatedPoint X := by
  have := h.t35
  have := not_isEmpty_iff.mp hne
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  exact of_not_not fun hp ↦ no_cover he.isEmbedding (isGδ_range he) hp hw

end CechCompleteSpace

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiCharacterTransfers
section _Consolidated_002

/-!
# Countable π-character and open maps

Open subspaces and continuous open images inherit countable π-character.
A nonisolated point of countable π-character lies in the closure of a
countable set missing the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Sapirovskii

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The new point in a closed extension forms an open dense singleton. -/
theorem CountablePiWeight.closedExtension : CountablePiWeight (ClosedExtension X) := by
  constructor
  refine ⟨_, ⟨?_, ?_⟩, countable_singleton {ClosedExtension.point}⟩
  · rintro _ rfl
    exact ⟨ClosedExtension.isOpen_singleton_point, singleton_nonempty _⟩
  · exact fun _ hu hn ↦ ⟨_, rfl,
      singleton_subset_iff.mpr (ClosedExtension.point_mem_of_isOpen hu hn)⟩

namespace CountablePiCharacter

private theorem push (h : CountablePiCharacter X) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) (x : X) :
    ∃ B : Set (Set Y), IsLocalPiBase (f x) B ∧ B.Countable := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image f)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨ho b (hb b hbb).1, (hb b hbb).2.image f⟩
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

private theorem pull (h : CountablePiCharacter Y) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) (hi : Function.Injective f) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out (f x)
  let C := {b ∈ B | b ⊆ range f}
  have hC : C.Countable := hn.mono fun _ h ↦ h.1
  refine ⟨_, ⟨?_, ?_⟩, hC.image (Set.preimage f)⟩
  · rintro _ ⟨b, ⟨hbb, hsub⟩, rfl⟩
    obtain ⟨y, hy⟩ := (hb b hbb).2
    obtain ⟨z, rfl⟩ := hsub hy
    exact ⟨(hb b hbb).1.preimage hc, z, hy⟩
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr _ (ho u hu) (mem_image_of_mem _ hx)
    refine ⟨_, mem_image_of_mem _ (show b ∈ C from
      ⟨hbb, hsub.trans (image_subset_range _ _)⟩), ?_⟩
    exact (preimage_mono hsub).trans (preimage_image_eq _ hi).subset

/-- Countable π-character is summandwise. -/
theorem sum : CountablePiCharacter (X ⊕ Y) ↔ CountablePiCharacter X ∧ CountablePiCharacter Y := by
  constructor
  · exact fun h ↦ ⟨pull h continuous_inl isOpenMap_inl Sum.inl_injective,
      pull h continuous_inr isOpenMap_inr Sum.inr_injective⟩
  · rintro ⟨h, k⟩
    constructor
    rintro (x | y)
    · exact push h continuous_inl isOpenMap_inl x
    · exact push k continuous_inr isOpenMap_inr y

/-- Products of local π-base members give a countable local π-base. -/
theorem prod (h : CountablePiCharacter X) (k : CountablePiCharacter Y) :
    CountablePiCharacter (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  obtain ⟨C, ⟨hc, hs⟩, hm⟩ := k.out y
  refine ⟨_, ⟨?_, ?_⟩, (hn.prod hm).image (fun p ↦ p.1 ×ˢ p.2)⟩
  · rintro _ ⟨⟨b, c⟩, ⟨hbb, hcc⟩, rfl⟩
    exact ⟨(hb b hbb).1.prod (hc c hcc).1, (hb b hbb).2.prod (hc c hcc).2⟩
  · intro u hu hxy
    obtain ⟨v, w, hv, hw, hxv, hyw, hsub⟩ := isOpen_prod_iff.mp hu x y hxy
    obtain ⟨b, hbb, hbs⟩ := hr _ hv hxv
    obtain ⟨c, hcc, hcs⟩ := hs _ hw hyw
    exact ⟨_, mem_image_of_mem _ (show (b, c) ∈ B ×ˢ C from ⟨hbb, hcc⟩),
      (prod_mono hbs hcs).trans hsub⟩

/-- A nonempty second factor makes the first projection an open surjection. -/
theorem fst [Nonempty Y] (h : CountablePiCharacter (X × Y)) : CountablePiCharacter X :=
  ⟨fun x ↦ push h continuous_fst isOpenMap_fst (x, Classical.arbitrary Y)⟩

/-- A nonempty first factor makes the second projection an open surjection. -/
theorem snd [Nonempty X] (h : CountablePiCharacter (X × Y)) : CountablePiCharacter Y :=
  ⟨fun y ↦ push h continuous_snd isOpenMap_snd (Classical.arbitrary X, y)⟩

/-- The new point in an open extension has only the entire space as a neighbourhood. -/
theorem openExtension : CountablePiCharacter (OpenExtension X) ↔ CountablePiCharacter X := by
  have hf := OpenExtension.isOpenEmbedding_some (X := X)
  refine ⟨fun h ↦ pull h hf.continuous hf.isOpenMap hf.injective, fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | coe x => exact push h hf.continuous hf.isOpenMap x
  | point =>
    refine ⟨_, ⟨?_, ?_⟩, countable_singleton univ⟩
    · rintro _ rfl
      exact ⟨isOpen_univ, univ_nonempty⟩
    · exact fun _ hu hx ↦ ⟨_, rfl, (OpenExtension.eq_univ_of_isOpen_of_point_mem hu hx).ge⟩

/-- The original space is open in its one-point compactification. -/
theorem onePoint (h : CountablePiCharacter (OnePoint X)) : CountablePiCharacter X :=
  pull h OnePoint.continuous_coe OnePoint.isOpenEmbedding_coe.isOpenMap OnePoint.coe_injective

/-- The new point sees all but finitely many members of any infinite sequence
of distinct points of the original space. -/
theorem cofinitePoint : CountablePiCharacter (CofinitePoint X) ↔ CountablePiCharacter X := by
  have hf := CofinitePoint.openEmbedding (X := X)
  refine ⟨fun h ↦ pull h hf.continuous hf.isOpenMap hf.injective, fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | base x => exact push h hf.continuous hf.isOpenMap x
  | point =>
    rcases finite_or_infinite X with hfin | hinf
    · have ho : IsOpen ({CofinitePoint.point} : Set (CofinitePoint X)) := by
        constructor
        · have he : (CofinitePoint.base : X → CofinitePoint X) ⁻¹' {CofinitePoint.point} =
              ∅ := by ext x; simp
          rw [he]
          exact isOpen_empty
        · intro _
          refine (finite_range (CofinitePoint.base (X := X))).subset ?_
          rintro (_ | x) hx
          · exact (hx rfl).elim
          · exact ⟨x, rfl⟩
      refine ⟨_, ⟨?_, ?_⟩, countable_singleton {CofinitePoint.point}⟩
      · rintro _ rfl
        exact ⟨ho, singleton_nonempty _⟩
      · exact fun _ _ hx ↦ ⟨_, rfl, singleton_subset_iff.mpr hx⟩
    let f := Infinite.natEmbedding X
    choose B hb hn using fun n ↦ push h hf.continuous hf.isOpenMap (f n)
    refine ⟨⋃ n, B n, ⟨?_, ?_⟩, countable_iUnion hn⟩
    · intro b hmem
      obtain ⟨n, hbn⟩ := mem_iUnion.mp hmem
      exact (hb n).1 _ hbn
    · intro U hu hp
      have hex : ∃ n, CofinitePoint.base (f n) ∈ U := by
        by_contra! hh
        apply infinite_range_of_injective (hf.injective.comp f.injective)
        exact (hu.2 hp).subset (by rintro _ ⟨n, rfl⟩; exact hh n)
      obtain ⟨n, hnu⟩ := hex
      obtain ⟨b, hbn, hbu⟩ := (hb n).2 _ hu hnu
      exact ⟨b, mem_iUnion.mpr ⟨n, hbn⟩, hbu⟩

/-- The cylinder is open and the apex has a countable basis of uniform strips. -/
theorem uniformCone : CountablePiCharacter (UniformCone X) ↔ CountablePiCharacter X := by
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have hf := UniformCone.isOpenEmbedding_of (X := X)
  refine ⟨fun h ↦ fst (pull h hf.continuous hf.isOpenMap hf.injective), fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | some p => exact push (h.prod of_first) hf.continuous hf.isOpenMap p
  | none =>
    let B (n : ℕ) := {z : UniformCone X | UniformCone.height z < 1 / ((n : ℝ) + 1)}
    refine ⟨range B, ⟨?_, ?_⟩, countable_range _⟩
    · rintro _ ⟨n, rfl⟩
      refine ⟨isOpen_lt UniformCone.continuous_height continuous_const, UniformCone.apex, ?_⟩
      change (0 : ℝ) < 1 / ((n : ℝ) + 1)
      positivity
    · intro u hu hx
      obtain ⟨ε, he, hsub⟩ := UniformCone.exists_strip_subset (hu.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
      exact ⟨B n, mem_range_self n, fun z hz ↦ hsub (lt_trans hz hn)⟩

/-- For a countable power, use all finite products of local π-base members. -/
theorem power : CountablePiCharacter (ℕ → X) ↔ CountablePiCharacter X := by
  constructor
  · exact fun h ↦ ⟨fun x ↦ push h (continuous_apply 0) (isOpenMap_eval 0) (fun _ ↦ x)⟩
  intro h
  constructor
  intro z
  choose B hb hn using fun i ↦ h.out (z i)
  have hc (i : ℕ) : Countable (B i) := (hn i).to_subtype
  let box (F : Finset ℕ) (b : ∀ i : F, B i) : Set (ℕ → X) :=
    ⋂ i : F, (fun p : ℕ → X ↦ p i) ⁻¹' (b i).val
  refine ⟨⋃ F, range (box F), ⟨?_, ?_⟩, countable_iUnion fun F ↦ countable_range (box F)⟩
  · intro u hu
    obtain ⟨F, b, rfl⟩ := mem_iUnion.mp hu
    refine ⟨isOpen_iInter_of_finite (fun i ↦
      ((hb i).1 _ (b i).property).1.preimage (continuous_apply i.val)), ?_⟩
    choose p hp using fun i : F ↦ ((hb i).1 _ (b i).property).2
    refine ⟨fun i ↦ if hi : i ∈ F then p ⟨i, hi⟩ else z i, mem_iInter.mpr fun i ↦ ?_⟩
    change (if hi : i.val ∈ F then p ⟨i.val, hi⟩ else z i) ∈ (b i).val
    rw [dite_eq_left i.property]
    exact hp i
  · intro u hu hz
    obtain ⟨F, v, hv, hsub⟩ := isOpen_pi_iff.mp hu z hz
    choose b hmem hle using fun i : F ↦
      (hb i).2 _ (hv i i.property).1 (hv i i.property).2
    refine ⟨_, mem_iUnion.mpr ⟨F, fun i ↦ ⟨b i, hmem i⟩, rfl⟩, ?_⟩
    exact fun y hy ↦ hsub fun i hi ↦ hle ⟨i, hi⟩ (mem_iInter.mp hy ⟨i, hi⟩)

private theorem accumulation [h : CountablePiCharacter X] {x : X}
    (hx : ¬ IsOpen ({x} : Set X)) :
    ∃ A : Set X, A.Countable ∧ x ∉ A ∧ x ∈ closure A := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  have hex (b : B) : ∃ y ∈ b.val, y ≠ x := by
    by_contra! hh
    obtain ⟨y, hy⟩ := (hb _ b.property).2
    have he : b.val = {x} :=
      Subset.antisymm (fun z hz ↦ hh z hz) (singleton_subset_iff.mpr ((hh y hy) ▸ hy))
    exact hx (he ▸ (hb _ b.property).1)
  choose f hf hne using hex
  have : Countable B := hn.to_subtype
  refine ⟨range f, countable_range f, ?_, mem_closure_iff.mpr ?_⟩
  · exact fun ⟨b, he⟩ ↦ hne b he
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr u hu hx
    exact ⟨_, hsub (hf ⟨b, hbb⟩), mem_range_self _⟩

/-- Closedness of countable sets forces every point of countable π-character to be isolated. -/
theorem discrete [CountablePiCharacter X] [h : CountableSetsClosed X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  obtain ⟨A, hn, hnot, hcl⟩ := accumulation hx
  exact hnot ((h.out A hn).closure_eq ▸ hcl)

/-- In a well-based T₁ space a countable local π-base gives a countable neighbourhood base. -/
theorem first_of_wellBased [CountablePiCharacter X] [RadialMore.WellBased X] [T1Space X] :
    FirstCountableTopology X := by
  constructor
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · rw [isOpen_singleton_iff_nhds_eq_pure x |>.mp hx]
    exact isCountablyGenerated_pure x
  obtain ⟨A, hn, hnot, hcl⟩ := accumulation hx
  obtain ⟨I, -, _, _, B, hB⟩ := RadialMore.WellBased.out x
  have hex (a : A) : ∃ i, B i ⊆ {a.val}ᶜ := by
    have hne : x ≠ a.val := fun e ↦ hnot (e.symm ▸ a.property)
    obtain ⟨i, hi⟩ := hB.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hne)
    exact ⟨i, hi⟩
  choose j hj using hex
  have : Countable A := hn.to_subtype
  have hb : (𝓝 x).HasBasis (fun _ : A ↦ True) (fun a ↦ B (j a)) := by
    rw [hasBasis_iff]
    intro u
    refine ⟨fun hu ↦ ?_, fun ⟨a, _, ha⟩ ↦ mem_of_superset (hB.mem _) ha⟩
    obtain ⟨i, hi⟩ := hB.mem_iff.mp hu
    obtain ⟨a, hai, ha⟩ := mem_closure_iff_nhds.mp hcl (B i) (hB.mem i)
    have hle : i ≤ j ⟨a, ha⟩ :=
      le_of_not_gt fun hlt ↦ hj ⟨a, ha⟩ (hB.antitone hlt.le hai) rfl
    exact ⟨⟨a, ha⟩, trivial, (hB.antitone hle).trans hi⟩
  exact hb.isCountablyGenerated

end CountablePiCharacter

/-- Chains of open sets give hereditary connectedness for the Scott ordinal. -/
theorem OmegaOneSuccScottSpace.hereditarilyConnected :
    HereditarilyConnectedSpace OmegaOneSuccScottSpace := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hnx⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  rcases le_total x.val y.val with hle | hle
  · exact specLE_iff_forall_isOpen.mp (specLE_iff.mpr hle) _ hu hx
  · exact (hnx (specLE_iff_forall_isOpen.mp (specLE_iff.mpr hle) _ hv hy)).elim

/-- Countably many open tails cannot refine every neighbourhood of the top ordinal. -/
theorem OmegaOneSuccScottSpace.not_piCharacter : ¬ CountablePiCharacter OmegaOneSuccScottSpace := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out ⟨⊤⟩
  have : Countable B := hn.to_subtype
  have hex (U : B) :
      ∃ a : OmegaOne, (⟨(a : WithTop OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈ U.val := by
    obtain ⟨hu, hne⟩ := hb _ U.property
    rcases hu with hu | hu | ⟨b, hu⟩
    · exact (hne.ne_empty hu).elim
    · exact ⟨⊥, by rw [hu]; exact mem_univ _⟩
    · refine ⟨Order.succ b, ?_⟩
      rw [hu]
      exact WithTop.coe_lt_coe.mpr (Order.lt_succ b)
  choose a ha using hex
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  let W := {x : OmegaOneSuccScottSpace | (c : WithTop OmegaOne) < x.val}
  have hw : IsOpen W := Or.inr (Or.inr ⟨c, rfl⟩)
  obtain ⟨U, hu, hs⟩ := hr W hw (WithTop.coe_lt_top c)
  have hca : a ⟨U, hu⟩ ≤ c := hc (mem_range_self _)
  have he : (c : WithTop OmegaOne) < (a ⟨U, hu⟩ : WithTop OmegaOne) := hs (ha ⟨U, hu⟩)
  exact (not_lt_of_ge hca) (WithTop.coe_lt_coe.mp he)

/-- The Stone–Čech compactification of the discrete continuum has an ultrafilter
with no countable local π-base. -/
theorem StoneCechUncountable.not_piCharacter : ¬ CountablePiCharacter (Ultrafilter ℝ) := by
  let F : Filter ℝ := {
    sets := {s | sᶜ.Countable}
    univ_sets := by simp
    sets_of_superset := fun hs hst ↦ hs.mono (compl_subset_compl.mpr hst)
    inter_sets := by
      intro s t hs ht
      change (s ∩ t)ᶜ.Countable
      rw [compl_inter]
      exact hs.union ht
  }
  have : F.NeBot := by
    rw [Filter.neBot_iff]
    intro he
    have hempty : (∅ : Set ℝ) ∈ F := by rw [he]; simp
    change (∅ : Set ℝ)ᶜ.Countable at hempty
    rw [compl_empty, countable_univ_iff] at hempty
    exact not_countable hempty
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out (Ultrafilter.of F)
  have : Countable B := hn.to_subtype
  choose a ha using fun U : B ↦
    denseRange_pure.exists_mem_open (hb _ U.property).1 (hb _ U.property).2
  have hc : (range a)ᶜ ∈ F := by
    change (range a)ᶜᶜ.Countable
    rw [compl_compl]
    exact countable_range _
  obtain ⟨U, hu, hs⟩ := hr _ (ultrafilter_isOpen_basic (range a)ᶜ) (Ultrafilter.of_le F hc)
  exact (show a ⟨U, hu⟩ ∉ range a from hs (ha ⟨U, hu⟩)) (mem_range_self _)

/-- Šapirovskiĭ's π-character bound at countable tightness. -/
theorem CountablePiCharacter.of_compact [CompactSpace X] [T2Space X] [CountablyTightSpace X] :
    CountablePiCharacter X :=
  ⟨exists_countable_isLocalPiBase_of_countablyTightSpace⟩

namespace PointGames

/-- A nonempty open subset of the Σ-product permits the value one outside
a finite set of coordinates. -/
private theorem exists_finite_exceptional {U : Set (sigmaGroup ℝ)} (hu : IsOpen U)
    (hne : U.Nonempty) : ∃ F : Finset ℝ, ∀ i ∉ F, ∃ z ∈ U, z.val i = 1 := by
  classical
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨z, hz⟩ := hne
  obtain ⟨F, w, hw, hsub⟩ := isOpen_pi_iff.mp hv z.val hz
  refine ⟨F, fun i hi ↦ ?_⟩
  let g := Function.update z.val i 1
  have hg : {j | g j ≠ 0}.Countable := by
    have hs : {j | z.val j ≠ 0}.Countable := z.property
    refine (hs.insert i).mono fun j hj ↦ ?_
    by_cases he : j = i
    · exact Or.inl he
    · exact Or.inr (by simpa only [mem_ofPred_eq, g, Function.update_of_ne he] using hj)
  refine ⟨⟨g, hg⟩, hsub ?_, Function.update_self _ _ _⟩
  intro j hj
  have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
  change g j ∈ w j
  simpa only [g, Function.update_of_ne hji] using (hw j hj).2

/-- No countable family of finite supports suffices for a local π-base at zero. -/
theorem sigma_not_piCharacter : ¬ CountablePiCharacter (sigmaGroup ℝ) := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out 0
  have : Countable B := hn.to_subtype
  choose F hF using fun U : B ↦ exists_finite_exceptional (hb _ U.property).1 (hb _ U.property).2
  have hcount : (⋃ U, (↑(F U) : Set ℝ)).Countable :=
    countable_iUnion fun U ↦ (F U).countable_toSet
  have hex : ∃ i : ℝ, i ∉ ⋃ U, (↑(F U) : Set ℝ) := by
    by_contra! he
    exact not_countable (countable_univ_iff.mp (hcount.mono fun i _ ↦ he i))
  obtain ⟨i, hi⟩ := hex
  have ho : IsOpen {x : sigmaGroup ℝ | x.val i < 1} :=
    isOpen_lt ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  obtain ⟨U, hu, hsub⟩ := hr _ ho (show (0 : ℝ) < 1 from zero_lt_one)
  obtain ⟨z, hz, he⟩ := hF ⟨U, hu⟩ i (fun hi' ↦ hi (mem_iUnion.mpr ⟨_, hi'⟩))
  exact (show z.val i < 1 from hsub hz).ne he

end PointGames

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiChoquet
section _Consolidated_003

/-!
# Strong Choquet strategies by compactness and scattered ranks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a scattered space, each change of marked point can be made to decrease the rank. -/
theorem scattered [ScatteredSpace X] : StronglyChoquetSpace X := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  choose r _ hmem W hw hx hi using exists_stage_open_isolating he
  refine tactic (fun _ x _ V ↦ V ⊆ W x) (fun n x U hu ↦ ?_) fun x U hu ha hr ↦ ?_
  · exact ⟨U ∩ W x, inter_mem hu ((hw x).mem_nhds (hx x)), inter_subset_left, inter_subset_right⟩
  · obtain ⟨y, ⟨m, rfl⟩, hm⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
    obtain ⟨V, -, -, hv, hs⟩ := hr m
    refine ⟨x m, fun n ↦ ?_⟩
    rcases le_or_gt n m with hn | hn
    · exact ha hn (mem_of_mem_nhds (hu m))
    have hnw := hv (hs (ha hn (mem_of_mem_nhds (hu n))))
    have hle : r (x m) ≤ r (x n) := not_lt.mp (hm _ (mem_range_self n))
    have eq : x n = x m := (hi (x m)).subset
      ⟨hnw, iteratedDerivedSet_antitone _ hle (hmem _)⟩
    exact eq ▸ mem_of_mem_nhds (hu n)

/-- Nested compact neighbourhoods have a common point inside the first Hausdorff one. -/
theorem local_hausdorff [LocallyCompactSpace X] [LocallyHausdorffSpace X] :
    StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ T2Space V) (fun n x U hu ↦ ?_)
    fun x U hu _ hr ↦ ?_
  · obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
    obtain ⟨K, hk, hks, hc⟩ := local_compact_nhds (inter_mem hu hs)
    exact ⟨K, hk, hks.trans inter_subset_left, hc,
      (IsEmbedding.inclusion (hks.trans inter_subset_right)).t2Space⟩
  · choose V hv hs hc hn using hr
    have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hn n)
    have : T2Space (V 0) := (hc 0).2
    let K (n : ℕ) := (Subtype.val : V 0 → X) ⁻¹' V n
    have hk (n : ℕ) : IsCompact (K n) := by
      apply IsInducing.subtypeVal.isCompact_iff.mpr
      rw [show K n = _ from rfl, image_preimage_eq_of_subset]
      · exact (hc n).1
      · simpa using ha (Nat.zero_le n)
    have he (n : ℕ) : (K n).Nonempty := by
      have hm := mem_of_mem_nhds (hv n)
      exact ⟨⟨_, ha (Nat.zero_le n) hm⟩, hm⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ preimage_mono (ha (Nat.le_succ n))) he (hk 0) (fun n ↦ (hk n).isClosed)
    exact ⟨z, fun n ↦ hs n (mem_iInter.mp hz n)⟩

end TopologyByExample.StronglyChoquetSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiChoquetMetric
section _Consolidated_004

/-!
# Strong Choquet games and complete metrizability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Metric Set Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [MetricSpace X]

private def finiteNear {A : Type*} (f : X → A) :=
  ∀ x : X, ∃ U ∈ 𝓝 x, (f '' U).Finite

private theorem combine {A B : Type*} {p : X → A} (hp : finiteNear p)
    {g : A → X → B} (hg : ∀ a, finiteNear (g a)) :
    finiteNear (fun x ↦ g (p x) x) := by
  intro x
  obtain ⟨U, hu, hf⟩ := hp x
  choose V hv hV using fun a ↦ hg a x
  refine ⟨U ∩ ⋂ a ∈ p '' U, V a, inter_mem hu ((biInter_mem hf).mpr fun a _ ↦ hv a), ?_⟩
  apply (hf.biUnion fun a _ ↦ hV a).subset
  rintro _ ⟨y, hy, rfl⟩
  have h := mem_image_of_mem p hy.1
  exact mem_iUnion₂.mpr ⟨_, h, mem_image_of_mem _ (mem_iInter₂.mp hy.2 _ h)⟩

private abbrev Mark (X : Type*) := X × Set X
private abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → Mark X) → Mark X → Set X

private def answer (V : Strategy X) : (n : ℕ) → (Fin n → Mark X) → Set X
  | 0, _ => univ
  | n+1, t => V n (fun i ↦ t i.castSucc) (t (Fin.last n))

private theorem choice_on_closed (V : Strategy X)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (n : ℕ) (a : Fin n → Mark X) (D : Set X) (hd : IsClosed D)
    (hs : D ⊆ interior (answer V n a)) :
    ∃ q : X → Mark X, finiteNear q ∧
      (∀ x ∈ D, (q x).2 ∈ 𝓝 (q x).1 ∧ (q x).2 ⊆ answer V n a ∧
        (q x).2 ⊆ ball (q x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (q x).2) ∧
      ∀ b, closure {x ∈ D | q x = b} ⊆ interior (V n a b) := by
  classical
  let m (x : X) : Mark X := (x, ball x (1 / (n+1 : ℝ)) ∩ interior (answer V n a))
  have hm (x : X) (hx : x ∈ D) : (m x).2 ∈ 𝓝 (m x).1 :=
    inter_mem (ball_mem_nhds _ (by positivity)) (isOpen_interior.mem_nhds (hs hx))
  let U (x : X) := if x ∈ D then interior (V n a (m x)) else Dᶜ
  have ho (x : X) : IsOpen (U x) := by
    unfold U
    split
    · exact isOpen_interior
    · exact hd.isOpen_compl
  have hu : ⋃ x, U x = univ := by
    apply eq_univ_of_forall
    intro x
    refine mem_iUnion.mpr ⟨x, ?_⟩
    unfold U
    split
    next hx => exact mem_interior_iff_mem_nhds.mpr (hv _ _ _ (hm x hx)).1
    next hx => exact hx
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨ι, W, hw, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U ho hu
  obtain ⟨K, hk, hcl, hkw⟩ := exists_iUnion_eq_closed_subset hw hl.point_finite hc
  choose y hy using hsub
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  let q (x : X) := m (y (i x))
  have aux (j : ι) (h : (K j ∩ D).Nonempty) :
      y j ∈ D ∧ K j ⊆ interior (V n a (m (y j))) := by
    have ht := (hkw j).trans (hy j)
    unfold U at ht
    split at ht
    next hx => exact ⟨hx, ht⟩
    next =>
      obtain ⟨z, hz, hz'⟩ := h
      exact (ht hz hz').elim
  refine ⟨q, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨T, ht, hf⟩ := hl x
    refine ⟨T, ht, (hf.image (fun j ↦ m (y j))).subset ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨i z, ⟨z, hkw _ (hi z), hz⟩, rfl⟩
  · intro x hx
    obtain ⟨h, h'⟩ := aux (i x) ⟨x, hi x, hx⟩
    exact ⟨hm _ h, inter_subset_right.trans interior_subset, inter_subset_left,
      (hv _ _ _ (hm _ h)).2 (interior_subset (h' (hi x)))⟩
  · intro b
    let J := {j : ι | (K j ∩ D).Nonempty ∧ m (y j) = b}
    have hf : LocallyFinite (fun j : J ↦ K j.val) :=
      (hl.subset hkw).comp_injective Subtype.val_injective
    refine (closure_minimal (t := ⋃ j : J, K j.val) ?_
      (hf.isClosed_iUnion fun j ↦ hcl _)).trans ?_
    · intro x hx
      exact mem_iUnion.mpr ⟨⟨i x, ⟨x, hi x, hx.1⟩, hx.2⟩, hi x⟩
    · apply iUnion_subset
      intro j
      rw [← j.property.2]
      exact (aux _ j.property.1).2

private theorem covers_of_strategy [Nonempty X] [h : StronglyChoquetSpace X] :
    CompleteCovers X := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let D (n : ℕ) (t : X → Fin n → Mark X) (a : Fin n → Mark X) := closure {x | t x = a}
  choose! q hq ha hc using fun n (t : X → Fin n → Mark X) a
      (hs : D n t a ⊆ interior (answer V n a)) ↦
    choice_on_closed V hv n a _ isClosed_closure hs
  let step (n : ℕ) (r : ∀ i < n, X → Mark X) (x : X) :=
    let t (y : X) (i : Fin n) := r i i.isLt y
    q n t (t x) x
  let p := Nat.lt_wfRel.wf.fix step
  let t (n : ℕ) (x : X) (i : Fin n) := p i x
  have he (n : ℕ) (x : X) : p n x = q n (t n) (t n x) x := by
    unfold p
    rw [WellFounded.fix_eq]
  have hs (n : ℕ) (a : Fin n → Mark X) : D n (t n) a ⊆ interior (answer V n a) := by
    induction n with
    | zero => simp [answer]
    | succ n ih =>
      let b (i : Fin n) := a i.castSucc
      apply (closure_mono _).trans
        (hc n (t n) b (ih b) (a (Fin.last n)))
      intro x hx
      have hb : t n x = b := funext fun i ↦ congrFun (show t (n+1) x = a from hx) i.castSucc
      refine ⟨subset_closure hb, ?_⟩
      rw [← hb, ← he]
      exact congrFun (show t (n+1) x = a from hx) (Fin.last n)
  have hf (n : ℕ) : finiteNear (p n) := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have ht : finiteNear (t n) := by
        intro x
        choose W hw hfin using fun i : Fin n ↦ ih i i.isLt x
        refine ⟨⋂ i, W i, iInter_mem.mpr hw, (Set.Finite.pi hfin).subset ?_⟩
        rintro _ ⟨y, hy, rfl⟩ i _
        exact mem_image_of_mem _ (mem_iInter.mp hy i)
      rw [show p n = _ from funext (he n)]
      exact combine ht (fun a ↦ hq _ _ a (hs _ a))
  have legal (n : ℕ) (x : X) : (p n x).2 ∈ 𝓝 (p n x).1 ∧
      (p n x).2 ⊆ answer V n (t n x) ∧
      (p n x).2 ⊆ ball (p n x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (p n x).2 := by
    rw [he]
    exact ha _ _ _ (hs n (t n x)) x (subset_closure rfl)
  choose U hu hU using hf
  refine ⟨U, hu, fun F hF ↦ ?_⟩
  have marked (n : ℕ) : ∃ a, ∀ᶠ x in (F : Filter X), p n x = a := by
    obtain ⟨x, hx⟩ := hF n
    have hem : ∀ᶠ y in (F : Filter X), ∃ a ∈ p n '' U n x, p n y = a :=
      (show ∀ᶠ y in (F : Filter X), y ∈ U n x from hx).mono fun y hy ↦
        ⟨_, mem_image_of_mem _ hy, rfl⟩
    obtain ⟨a, -, hh⟩ := (hU n x).frequently_exists.mp hem.frequently
    exact ⟨a, Ultrafilter.frequently_iff_eventually.mp hh⟩
  choose a ha using marked
  have hp (n : ℕ) : (a n).2 ∈ 𝓝 (a n).1 ∧
      (a n).2 ⊆ answer V n (past a n) ∧
      (a n).2 ⊆ ball (a n).1 (1 / (n + 1 : ℝ)) ∧ (a n).2 ∈ F := by
    have hist : ∀ᶠ x in (F : Filter X), t n x = past a n := by
      have H : ∀ᶠ x in (F : Filter X), ∀ i : Fin n, p i x = a i :=
        eventually_all.mpr fun i ↦ ha i
      exact H.mono fun _ hx ↦ funext hx
    obtain ⟨x, hx, htx⟩ := ((ha n).and hist).exists
    have hl := legal n x
    rw [hx, htx] at hl
    refine ⟨hl.1, hl.2.1, hl.2.2.1, ?_⟩
    exact (ha n).mono fun y hy ↦ hy ▸ (legal n y).2.2.2
  obtain ⟨x, hx⟩ := hw a (fun n ↦ (hp n).1) (fun n ↦ (hp (n+1)).2.1)
  refine ⟨x, Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨-, -, hs, hm⟩ := hp n
  refine mem_of_superset hm fun y hy ↦ mem_ball.mpr ?_
  exact lt_of_le_of_lt (dist_triangle_right y x (a n).1)
    ((add_lt_add ((mem_ball.mp (hs hy)).trans hn)
      ((mem_ball.mp (hs (hx n))).trans hn)).trans_eq (add_halves ε))

/-- A winning strategy for the strong Choquet game on a metrizable space
yields a compatible complete metric. -/
theorem completeMetric {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    [StronglyChoquetSpace Y] : IsCompletelyMetrizableSpace Y := by
  let := metrizableSpaceMetric Y
  rcases isEmpty_or_nonempty Y with he | hne
  · infer_instance
  have : CechCompleteSpace Y := ⟨inferInstance, covers_of_strategy⟩
  have he := UniformSpace.Completion.isDenseEmbedding_coe (α := Y)
  have := (CechCompleteSpace.isGδ_range he).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).mpr this

end TopologyByExample.StronglyChoquetSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiCofinite
section _Consolidated_005

/-!
# Retractions, compact tests and local π-bases in cofinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem not_closed_compl (h : ¬ Finite X) (x : X) :
    ¬ IsClosed ({x}ᶜ : Set X) := by
  intro hc
  have ho : IsOpen ({x} : Set X) := isClosed_compl_iff.mp hc
  have hf := (out _).mp ho (singleton_nonempty x)
  exact h (finite_univ_iff.mp (by simpa using (finite_singleton x).union hf))

/-- Moving just one point gives a retraction with nonclosed range. -/
theorem not_closed_retracts (h : ¬ Finite X) : ¬ ClosedRetracts X := by
  classical
  intro hr
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let f : X → X := fun z ↦ if z = x then y else z
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    apply (out _).mpr
    rintro ⟨z, hz⟩
    have hf := (out _).mp hu ⟨f z, hz⟩
    refine (hf.insert x).subset fun a ha ↦ ?_
    by_cases he : a = x
    · exact Or.inl he
    · exact Or.inr (by simpa [f, he] using ha)
  apply not_closed_compl h x
  refine hr.out _ f hc (fun z ↦ ?_) (fun z hz ↦ ite_eq_right (show z ≠ x from hz))
  change f z ≠ x
  unfold f
  split
  · exact hxy.symm
  · assumption

/-- Compact Hausdorff tests cannot detect nonclosed sets in an infinite cofinite space. -/
theorem not_k_three (h : ¬ Finite X) : ¬ CompactTests.KThree X := by
  intro hk
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply not_closed_compl h x
  apply hk.out
  intro K _ ht
  have : HasCofiniteTopology K := of_embedding IsEmbedding.subtypeVal
  have : Finite K := by
    by_contra hn
    have := hyperconnected hn
    have : Subsingleton K :=
      Set.subsingleton_of_univ_subsingleton PreirreducibleSpace.isPreirreducible_univ.subsingleton
    exact hn inferInstance
  exact (Set.toFinite _).isClosed

/-- The finite complements of a local π-base miss at most its base point. -/
theorem countable_of_pi [CountablePiCharacter X] : Countable X := by
  have : T1Space X := t1
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨x⟩ := h
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have hu : (⋃ U ∈ B, Uᶜ).Countable := hc.biUnion fun U hU ↦
      ((out _).mp (ho U hU).1 (ho U hU).2).countable
    apply countable_univ_iff.mp
    refine (hu.insert x).mono fun y _ ↦ ?_
    by_cases he : y = x
    · exact Or.inl he
    obtain ⟨U, hU, hs⟩ :=
      hb _ isClosed_singleton.isOpen_compl (show x ∉ ({y} : Set X) from Ne.symm he)
    exact Or.inr (mem_iUnion₂.mpr ⟨U, hU, fun hy ↦ hs hy rfl⟩)

end TopologyByExample.HasCofiniteTopology

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiCompact
section _Consolidated_006

/-!
# Finite compact sets

When all compact sets are finite, compact tests detect openness of the specialization
kernel of each point. In a compactly coherent space these kernels are finite neighbourhoods.
Countability also makes the collection of finite sets a countable cofinal family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact sets are countably compact, hence finite when all countable sets are closed. -/
theorem CountableSetsClosed.anticompact [CountableSetsClosed X] : AnticompactSpace X :=
  ⟨fun _ h ↦ CountableSetsClosed.finite h.isCountablyCompact⟩

/-- Apply the finiteness criterion to the whole space. -/
theorem CountableSetsClosed.finite_space [CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
  finite_univ_iff.mp (CountableSetsClosed.finite CountablyCompactSpace.isCountablyCompact_univ)

/-- A compact set is covered by finitely many finite neighbourhoods. -/
theorem LocallyFiniteSpace.anticompact [h : LocallyFiniteSpace X] : AnticompactSpace X := by
  choose U hU hfin using h.out
  constructor
  intro K hK
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ hU x
  exact (t.finite_toSet.biUnion fun x _ ↦ hfin x).subset ht

/-- Enumerate all finite subsets, including the empty one. -/
theorem AnticompactSpace.hemicompact [h : AnticompactSpace X] [Countable X] :
    CompactTests.Hemicompact X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset X)
  refine ⟨fun n ↦ ↑(f n), fun n ↦ (f n).finite_toSet.isCompact, fun K hK ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf (h.finite_of_isCompact K hK).toFinset
  exact ⟨n, by simp [hn]⟩

/-- On each finite compact test the specialization kernel is open. -/
theorem AnticompactSpace.locallyFinite [h : AnticompactSpace X] [CompactlyCoherentSpace X] :
    LocallyFiniteSpace X := by
  constructor
  intro x
  refine ⟨nhdsKer {x}, ?_, h.finite_of_isCompact _ isCompact_singleton.nhdsKer⟩
  suffices ho : IsOpen (nhdsKer {x}) from ho.mem_nhds (subset_nhdsKer rfl)
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hK
  let : Finite K := h.finite_of_isCompact K hK
  apply isOpen_iff_forall_specializes.mpr
  intro a b hab hb
  exact mem_nhdsKer_singleton.mpr ((hab.map continuous_subtypeVal).trans
    (mem_nhdsKer_singleton.mp hb))

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiCompact4
section _Consolidated_007

/-!
# Compactness, spread and copies of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter Order SeparationQuotient

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace ZeroSetFSpace

variable [CompactSpace X] [T2Space X] [ZeroSetFSpace X]

private theorem beta (h : ¬Finite X) : ∃ f : Ultrafilter ℕ → X, IsEmbedding f := by
  have : FSpace X := zeroSetF_fSpace
  exact (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out

/-- A copy of the ultrafilter space gives the lower bound. -/
theorem large (h : ¬Finite X) : ¬(#X < 2 ^ 𝔠) := by
  obtain ⟨f, hf⟩ := beta h
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨f, hf.injective⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact not_lt.mpr hle

/-- Novák's noncompact countably compact subspace obstructs hereditary realcompactness. -/
theorem not_hereditarilyRealcompact (h : ¬Finite X) : ¬HereditarilyRealcompactSpace X := by
  intro hh
  obtain ⟨f, hf⟩ := beta h
  exact NovakSpace.not_hereditaryRealcompact_ultrafilters (hereditaryRealcompact_of_embedding hf)

end ZeroSetFSpace

private theorem tight_compact [CompactSpace X] [RegularSpace X] [CountableSpread X] :
    CountablyTightSpace (SeparationQuotient X) := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  by_contra hn
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  choose y hy using fun i ↦ surjective_mk (x i)
  let U (i : OmegaOne) := (closure (x '' Iio i))ᶜ ∩ (closure (x '' Ici (succ i)))ᶜ
  apply not_countable (α := OmegaOne)
  refine CountableSpread.countable_index y (fun i ↦ SeparationQuotient.mk ⁻¹' U i)
    (fun _ ↦ (isClosed_closure.isOpen_compl.inter
      isClosed_closure.isOpen_compl).preimage continuous_mk) fun i j ↦ ?_
  rw [mem_preimage, hy]
  constructor
  · intro h
    exact le_antisymm (le_of_not_gt fun h' ↦ h.1 (subset_closure (mem_image_of_mem x h')))
      (le_of_not_gt fun h' ↦ h.2 (subset_closure (mem_image_of_mem x (succ_le_iff.mpr h'))))
  rintro rfl
  exact ⟨fun h ↦ disjoint_left.mp (hx i) h (subset_closure (mem_image_of_mem x (self_mem_Ici))),
    fun h ↦ disjoint_left.mp (hx (succ i)) (subset_closure (mem_image_of_mem x (lt_succ i))) h⟩

/-- A compact neighbourhood suffices to reduce tightness to the compact Hausdorff case. -/
theorem CountableSpread.tight [WeaklyLocallyCompactSpace X] [RegularSpace X]
    [CountableSpread X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨K, hk, hn⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableSpread K := countableSpread_of_embedding IsEmbedding.subtypeVal
  have := tight_compact (X := K)
  let p : K := ⟨x, mem_of_mem_nhds hn⟩
  let S := (Subtype.val : K → X) ⁻¹' A
  have hp : p ∈ closure S := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply mem_closure_iff_nhds.mpr
    intro W hw
    obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hn)
    exact ⟨y, hy, ⟨⟨y, hy'⟩, ha, rfl⟩⟩
  rw [isInducing_mk.closure_eq_preimage_closure_image] at hp
  obtain ⟨T, ht, hc, hp'⟩ := CountablyTightSpace.out _ _ hp
  choose g hg he using fun t : T ↦ ht t.property
  have hm : p ∈ closure (range g) := by
    rw [isInducing_mk.closure_eq_preimage_closure_image]
    exact closure_mono (s := T) (t := SeparationQuotient.mk '' range g)
      (fun y hy ↦ ⟨g ⟨y, hy⟩, mem_range_self _, he _⟩) hp'
  have := hc.to_subtype
  refine ⟨Subtype.val '' range g, image_subset_iff.mpr ?_, (countable_range g).image _, ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact hg t
  exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hm)

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiCorson
section _Consolidated_008

/-!
# Corson embeddings from games with finite histories

Compactness turns control of pairs by finite histories into a system of
continuous retractions. Taking differences of coordinates along a well-ordered
chain of retractions gives countable supports by countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CorsonGames

universe u

variable {X : Type u} [TopologicalSpace X]

private structure Scheme (X : Type u) [TopologicalSpace X] where
  R : (n : ℕ) → (Fin n → X) → (Fin n → X) → Set (X × X)
  op : ∀ n a b, IsOpen (R n a b)
  diag : ∀ n a b x, (x, x) ∈ R n a b
  separate : ∀ (A : Set X) (x y : X), x ∈ closure A → y ∈ closure A →
    (∀ n a b, (∀ j, a j ∈ A) → (∀ j, b j ∈ A) → (x,y) ∈ R n a b) → x = y

private def agrees (F : Set C(X, ℝ)) (x y : X) := ∀ f ∈ F, f x = f y

private def separates (F : Set C(X, ℝ)) (A : Set X) :=
  ∀ x ∈ A, ∀ y ∈ A, agrees F x y → x = y

variable [CompactSpace X] [T2Space X]

private theorem finite_coords (R : Set (X × X)) (ho : IsOpen R) (hd : ∀ x, (x, x) ∈ R) :
    ∃ F : Set C(X, ℝ), F.Finite ∧ ∀ x y, agrees F x y → (x,y) ∈ R := by
  let U (f : C(X, ℝ)) := {p : X × X | f p.1 ≠ f p.2}
  have h : Rᶜ ⊆ ⋃ f, U f := by
    rintro ⟨x,y⟩ hx
    have hn : x ≠ y := by rintro rfl; exact hx (hd _)
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
      (disjoint_singleton_left.mpr hn)
    exact mem_iUnion.mpr ⟨f, fun he ↦ zero_ne_one
      ((h0 (mem_singleton x)).symm.trans (he.trans (h1 (mem_singleton y))))⟩
  obtain ⟨F, hf⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover U
    (fun f ↦ isOpen_ne_fun (f.continuous.comp continuous_fst)
      (f.continuous.comp continuous_snd)) h
  refine ⟨↑F, F.finite_toSet, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨f, hf, hne⟩ := mem_iUnion₂.mp (hf hn)
  exact hne (he f hf)

private theorem make_coords (s : Scheme X) :
    ∃ F : Set X → Set C(X, ℝ), Monotone F ∧
      (∀ A : Set X, A.Countable → (F A).Countable) ∧
      (∀ A, separates (F A) (closure A)) ∧
      ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T := by
  classical
  choose H hh ht using fun n a b ↦ finite_coords _ (s.op n a b) (s.diag n a b)
  let F (A : Set X) := {f | ∃ n a b,
    (∀ j, a j ∈ A) ∧ (∀ j, b j ∈ A) ∧ f ∈ H n a b}
  refine ⟨F, ?_, ?_, ?_, ?_⟩
  · rintro A B h f ⟨n, a, b, ha, hb, hf⟩
    exact ⟨n, a, b, fun j ↦ h (ha j), fun j ↦ h (hb j), hf⟩
  · intro A ha
    have := ha.to_subtype
    have hc : (⋃ n, ⋃ a : Fin n → A, ⋃ b : Fin n → A,
        H n (Subtype.val ∘ a) (Subtype.val ∘ b)).Countable :=
      countable_iUnion fun n ↦ countable_iUnion fun a ↦ countable_iUnion fun b ↦
        (hh _ _ _).countable
    apply hc.mono
    rintro f ⟨n, a, b, ha, hb, hf⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨fun j ↦ ⟨a j, ha j⟩,
      mem_iUnion.mpr ⟨fun j ↦ ⟨b j, hb j⟩, hf⟩⟩⟩
  · intro A x hx y hy he
    exact s.separate _ _ _ hx hy fun n a b ha hb ↦ ht _ _ _ _ _ fun f hf ↦
      he f ⟨n, a, b, ha, hb, hf⟩
  rintro A f ⟨n, a, b, ha, hb, hf⟩
  let T := (finite_range a).union (finite_range b)
  refine ⟨T.toFinset, ?_⟩
  rw [T.coe_toFinset]
  exact ⟨union_subset (range_subset_iff.mpr ha) (range_subset_iff.mpr hb), n, a, b,
    fun j ↦ .inl (mem_range_self j), fun j ↦ .inr (mem_range_self j), hf⟩

omit [T2Space X] in
private theorem witnesses (F : Set C(X, ℝ)) (hc : F.Countable) :
    ∃ W : Set X, W.Countable ∧ ∀ x, ∃ y ∈ closure W, agrees F x y := by
  have := hc.to_subtype
  let e : X → F → ℝ := fun x f ↦ f.val x
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (range e)
  choose g hg using fun t : T ↦ hs t.property
  have := ht.to_subtype
  refine ⟨range g, countable_range _, fun x ↦ ?_⟩
  have he : Continuous e := continuous_pi fun f ↦ f.val.continuous
  have hcl : e x ∈ e '' closure (range g) := by
    apply closure_minimal _ (isClosed_closure.isCompact.image he).isClosed (hd (mem_range_self x))
    exact fun y hy ↦ ⟨g ⟨y, hy⟩, subset_closure (mem_range_self _), hg _⟩
  obtain ⟨y, hy, he'⟩ := hcl
  exact ⟨y, hy, fun f hf ↦ congrFun he'.symm ⟨f, hf⟩⟩

private def Good (W : Finset X → Set X) (A : Set X) :=
  ∀ T : Finset X, ↑T ⊆ A → W T ⊆ A

private structure Ret (F : Set X → Set C(X, ℝ)) (A : Set X) where
  r : X → X
  cont : Continuous r
  mem : ∀ x, r x ∈ closure A
  eq : ∀ x, agrees (F A) x (r x)

omit [T2Space X] in
private theorem retract {F : Set X → Set C(X, ℝ)} (hm : Monotone F)
    (hs : ∀ A, separates (F A) (closure A))
    (hf : ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T)
    {W : Finset X → Set X} (hw : ∀ T x, ∃ y ∈ closure (W T), agrees (F T) x y)
    {A : Set X} (ha : Good W A) : Nonempty (Ret F A) := by
  classical
  have hex (x : X) : ∃ y ∈ closure A, agrees (F A) x y := by
    let I := {T : Finset X // ↑T ⊆ A}
    let K (T : I) := closure A ∩ {y | agrees (F T.val) x y}
    let z : I := ⟨∅, by simp⟩
    have : Nonempty I := ⟨z⟩
    have hc (T : I) : IsClosed (K T) := by
      have he : {y | agrees (F T.val) x y} =
          ⋂ f ∈ F T.val, {y | f x = f y} := by ext y; simp [agrees]
      unfold K
      rw [he]
      exact isClosed_closure.inter (isClosed_biInter fun f _ ↦
        isClosed_eq continuous_const f.continuous)
    have hd : Directed (· ⊇ ·) K := by
      intro a b
      let t : I := ⟨a.val ∪ b.val, by
        rw [Finset.coe_union]; exact union_subset a.property b.property⟩
      have he : (↑t.val : Set X) = ↑a.val ∪ ↑b.val := Finset.coe_union _ _
      exact ⟨t, fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_left) h)⟩,
        fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_right) h)⟩⟩
    have hne (T : I) : (K T).Nonempty := by
      obtain ⟨y, hy, he⟩ := hw T.val x
      exact ⟨y, closure_mono (ha _ T.property) hy, he⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd hne
      (fun T ↦ (hc T).isCompact) hc
    refine ⟨y, (mem_iInter.mp hy z).1, fun f h ↦ ?_⟩
    obtain ⟨T, ht, h'⟩ := hf _ _ h
    exact (mem_iInter.mp hy ⟨T, ht⟩).2 f h'
  choose r hr he using hex
  let e : closure A → F A → ℝ := fun x f ↦ f.val x.val
  have hcont : Continuous e := continuous_pi fun f ↦ f.val.continuous.comp continuous_subtypeVal
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hem := hcont.isClosedEmbedding fun x y h ↦ Subtype.ext
    (hs A x.val x.property y.val y.property fun f hf ↦ congrFun h ⟨f, hf⟩)
  refine ⟨r, ?_, hr, he⟩
  have hc : Continuous (fun x ↦ (⟨r x, hr x⟩ : closure A)) := by
    apply hem.isEmbedding.continuous_iff.mpr
    exact continuous_pi fun f ↦ f.val.continuous.congr (fun x ↦ he x f.val f.property)
  exact continuous_subtypeVal.comp hc

section Hull

variable {Y : Type u}

private theorem hull {W : Finset Y → Set Y} (hw : ∀ T, (W T).Countable) :
    ∃ H : Set Y → Set Y, Monotone H ∧ (∀ A, A ⊆ H A) ∧ (∀ A, Good W (H A)) ∧
      ∀ A, #(H A) ≤ max #A ℵ₀ := by
  classical
  let step (S : Set Y) := S ∪ ⋃ T : Finset Y, ⋃ (_ : ↑T ⊆ S), W T
  have sm : Monotone step := by
    intro S T h
    exact union_subset_union h (iUnion₂_mono' fun s hs ↦ ⟨s, hs.trans h, subset_rfl⟩)
  let A (S : Set Y) (n : ℕ) := step^[n] S
  have am (S) : Monotone (A S) := monotone_nat_of_le_succ fun n ↦ by
    unfold A
    rw [Function.iterate_succ_apply']
    exact subset_union_left
  have sg (S) : step S ⊆ ⋃ t : Finset S, (S ∪ W (t.image Subtype.val)) := by
    rintro y (hy | hy)
    · exact mem_iUnion.mpr ⟨∅, .inl hy⟩
    obtain ⟨T, hT, hy⟩ := mem_iUnion₂.mp hy
    let t := T.subtype (· ∈ S)
    refine mem_iUnion.mpr ⟨t, .inr ?_⟩
    have he : t.image Subtype.val = T := by
      ext x
      simp only [Finset.mem_image, Finset.mem_subtype, Subtype.exists, exists_and_left,
        exists_prop, exists_eq_right_right, and_iff_left_iff_imp, t]
      exact fun hx ↦ hT hx
    rwa [he]
  have bound {S : Set Y} {κ : Cardinal.{u}} (h : #S ≤ κ) (hk : ℵ₀ ≤ κ) : #(step S) ≤ κ := by
    have hf : #(Finset S) ≤ κ := by
      cases finite_or_infinite S with
      | inl _ => exact mk_le_aleph0.trans hk
      | inr _ => rwa [mk_finset_of_infinite]
    refine (mk_le_mk_of_subset (sg S)).trans ((mk_iUnion_le _).trans ?_)
    refine (mul_le_mul' hf (ciSup_le' fun t ↦ ?_)).trans (mul_eq_self hk).le
    exact (mk_union_le _ _).trans ((add_le_add h ((le_aleph0_iff_set_countable.mpr
      (hw _)).trans hk)).trans (add_eq_self hk).le)
  refine ⟨fun S ↦ ⋃ n, A S n, fun S T h ↦ iUnion_mono fun n ↦ sm.iterate n h,
    fun S ↦ subset_iUnion (A S) 0, ?_, ?_⟩
  · intro S T ht
    change ↑T ⊆ ⋃ n, A S n at ht
    rw [← sUnion_range] at ht
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty (A S)) (am S).directed_le.directedOn_range T.finite_toSet ht
    apply Subset.trans _ (subset_iUnion (A S) (n+1))
    unfold A
    rw [Function.iterate_succ_apply']
    exact fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨T, hs, hy⟩)
  intro S
  have hk : ℵ₀ ≤ max #S ℵ₀ := le_max_right _ _
  have hb (n : ℕ) : #(A S n) ≤ max #S ℵ₀ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      unfold A
      rw [Function.iterate_succ_apply']
      exact bound ih hk
  have hle := mk_iUnion_le_lift (A S)
  simp only [lift_uzero, mk_nat, lift_aleph0] at hle
  apply hle.trans
  exact (mul_le_mul' hk (ciSup_le' hb)).trans (mul_eq_self hk).le

end Hull

private def Sparse (A : Set X) :=
  ∃ G : Set C(X, ℝ), separates G (closure A) ∧
    ∀ x ∈ closure A, {g ∈ G | g x ≠ 0}.Countable

section Chain

omit [CompactSpace X] [T2Space X]

variable {I : Type u} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
  {F : Set X → Set C(X, ℝ)} {A : I → Set X} {Z : Set X}

private def before (A : I → Set X) (Z : Set X) (i : I) := Z ∪ ⋃ j < i, A j

omit [TopologicalSpace X] [WellFoundedLT I] [Nonempty I] in
private theorem before_finite (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (i : I) {T : Finset X} (ht : ↑T ⊆ before A Z i) :
    ↑T ⊆ Z ∨ ∃ j < i, ↑T ⊆ A j := by
  let D := insert Z (A '' Iio i)
  have hd : DirectedOn (· ⊆ ·) D := by
    rintro S (rfl | ⟨j, hj, rfl⟩) U hu
    · refine ⟨U, hu, ?_, subset_rfl⟩
      rcases hu with rfl | ⟨k, -, rfl⟩
      · exact subset_rfl
      exact hz _
    rcases hu with rfl | ⟨k, hk, rfl⟩
    · exact ⟨A j, .inr ⟨j, hj, rfl⟩, subset_rfl, hz _⟩
    exact ⟨A (max j k), .inr ⟨_, max_lt hj hk, rfl⟩, ha (le_max_left _ _), ha (le_max_right _ _)⟩
  have he : ⋃₀ D = before A Z i := by simp [D, before]
  obtain ⟨_, (rfl | ⟨j, hj, rfl⟩), h⟩ :=
    DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion (insert_nonempty _ _) hd
      T.finite_toSet (he.symm ▸ ht)
  · exact .inl h
  exact .inr ⟨j, hj, h⟩

omit [Nonempty I] in
private theorem count_changes [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S)) (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (x : X) (hx : x ∈ closure (⋃ i, A i)) :
    {i | (r i).r x ≠ (q i).r x}.Countable := by
  let B := {i | (r i).r x ≠ (q i).r x}
  have step (S : Set I) (y : X) (hy : y ∈ closure (Z ∪ ⋃ j ∈ S, A j))
      (he : ∀ j ∈ S, agrees (F (A j)) x y)
      (ih : ∀ j ∈ S, (B ∩ Iio j).Countable) : (B ∩ S).Countable := by
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
    have hD (n : ℕ) : ∃ D : Set I, D.Countable ∧ ∀ i ∈ B ∩ S, i ∉ D → v n ∈ before A Z i := by
      rcases hv n with h | h
      · exact ⟨∅, countable_empty, fun i _ _ ↦ .inl h⟩
      obtain ⟨j, hj, hvj⟩ := mem_iUnion₂.mp h
      refine ⟨insert j (B ∩ Iio j), (ih j hj).insert _, fun i hi hn ↦ .inr ?_⟩
      refine mem_iUnion₂.mpr ⟨j, ?_, hvj⟩
      exact lt_of_not_ge fun h ↦ hn (h.eq_or_lt.elim (.inl ·) (fun h ↦ .inr ⟨hi.1, h⟩))
    choose D hd hvd using hD
    apply (countable_iUnion hd).mono
    intro i hi
    by_contra hn
    have hy' : y ∈ closure (before A Z i) :=
      mem_closure_of_tendsto ht (.of_forall fun n ↦ hvd n i hi (fun h ↦ hn (mem_iUnion.mpr ⟨n,h⟩)))
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    apply hi.1
    have e₁ : (r i).r x = y := hs _ _ ((r i).mem x) _ (closure_mono hb hy') fun f hf ↦
      ((r i).eq x f hf).symm.trans (he i hi.2 f hf)
    have e₂ : (q i).r x = y := hs _ _ ((q i).mem x) _ hy' fun f hf ↦
      ((q i).eq x f hf).symm.trans (he i hi.2 f (hm hb hf))
    exact e₁.trans e₂.symm
  have hi (i : I) : (B ∩ Iio i).Countable := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      exact step _ _ ((q i).mem x) (fun j hj f hf ↦ (q i).eq x f (hm
        (show A j ⊆ before A Z i from fun _ h ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,h⟩)) hf)) ih
  have hu : (⋃ i, A i) ⊆ Z ∪ ⋃ j ∈ (univ : Set I), A j := by simp
  simpa [B] using step univ x (closure_mono hu hx) (fun _ _ _ _ ↦ rfl) (fun i _ ↦ hi i)

private theorem sparse_union [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S))
    (hf : ∀ S f, f ∈ F S → ∃ T : Finset X, ↑T ⊆ S ∧ f ∈ F T)
    (ha : Monotone A) (hz : ∀ i, Z ⊆ A i) (hc : (F Z).Countable)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (ih : ∀ i, Sparse (A i)) : Sparse (⋃ i, A i) := by
  choose G hg ht using ih
  let d (i : I) (g : C(X, ℝ)) : C(X, ℝ) := ⟨fun x ↦ g ((r i).r x) - g ((q i).r x),
    (g.continuous.comp (r i).cont).sub (g.continuous.comp (q i).cont)⟩
  refine ⟨F Z ∪ ⋃ i, d i '' G i, ?_, ?_⟩
  · intro x hx y hy he
    have h (i : I) : agrees (F (A i)) x y := by
      induction i using WellFoundedLT.induction with
      | ind i ind =>
        have hq : (q i).r x = (q i).r y := by
          apply hs _ _ ((q i).mem x) _ ((q i).mem y)
          intro f h
          refine ((q i).eq x f h).symm.trans (Eq.trans ?_ ((q i).eq y f h))
          obtain ⟨T, hT, h'⟩ := hf _ _ h
          rcases before_finite ha hz _ hT with h | ⟨j, hj, h⟩
          · exact he _ (.inl (hm h h'))
          exact ind j hj f (hm h h')
        have hr : (r i).r x = (r i).r y := by
          apply hg i _ ((r i).mem x) _ ((r i).mem y)
          intro g h
          have hd := he (d i g) (.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ h⟩))
          change g ((r i).r x) - g ((q i).r x) = g ((r i).r y) - g ((q i).r y) at hd
          rw [hq] at hd
          exact sub_left_injective hd
        intro f h
        exact ((r i).eq x f h).trans ((congrArg f hr).trans ((r i).eq y f h).symm)
    apply hs _ _ hx _ hy
    intro f h'
    obtain ⟨T, hT, hf'⟩ := hf _ _ h'
    rw [← sUnion_range] at hT
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty A) ha.directed_le.directedOn_range T.finite_toSet hT
    exact h i f (hm hi hf')
  intro x hx
  have h := count_changes hm hs ha hz r q x hx
  let U (i : I) := {g ∈ G i | g ((r i).r x) ≠ 0} ∪ {g ∈ G i | g ((q i).r x) ≠ 0}
  have hu (i) : (d i '' U i).Countable := by
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    exact ((ht i _ ((r i).mem x)).union
      (ht i _ (closure_mono hb ((q i).mem x)))).image _
  apply (hc.union (h.biUnion fun i _ ↦ hu i)).mono
  rintro f ⟨hf', hn⟩
  rcases hf' with h | h
  · exact .inl h
  obtain ⟨i, g, hg', rfl⟩ := mem_iUnion.mp h
  change g ((r i).r x) - g ((q i).r x) ≠ 0 at hn
  refine .inr (mem_iUnion₂.mpr ⟨i, fun he ↦ hn (by rw [he, sub_self]), g, ?_, rfl⟩)
  by_cases hz : g ((r i).r x) = 0
  · exact .inr ⟨hg', fun h ↦ hn (by rw [hz, h, sub_self])⟩
  exact .inl ⟨hg', hz⟩

end Chain

private theorem corson [FrechetUrysohnSpace X] (s : Scheme X) : CorsonCompactSpace X := by
  classical
  obtain ⟨F, hm, hc, hs, hf⟩ := make_coords s
  choose W hw hd using fun T : Finset X ↦ witnesses _ (hc T T.countable_toSet)
  obtain ⟨H, hmH, hH, hg, hb⟩ := hull hw
  have main (κ : Cardinal.{u}) (S : Set X) (hk : #S = κ) : Sparse S := by
    induction κ using WellFoundedLT.induction generalizing S with
    | ind κ ih =>
      by_cases h : κ ≤ ℵ₀
      · have ht := hc _ (le_aleph0_iff_set_countable.mp (hk.trans_le h))
        exact ⟨F S, hs S, fun _ _ ↦ ht.mono fun _ h ↦ h.1⟩
      have hlt := lt_of_not_ge h
      let I := κ.ord.ToType
      let e : I ≃ S := Classical.choice (Cardinal.eq.mp ((mk_ord_toType κ).trans hk.symm))
      have : Nonempty I := by
        by_contra! hn
        exact h (by rw [← mk_ord_toType κ]; exact mk_le_aleph0)
      let f (i : I) := (e i).val
      let A (i : I) := H (f '' Iic i)
      let Z := H ∅
      have ha : Monotone A := fun _ _ h ↦ hmH (image_mono (Iic_subset_Iic.mpr h))
      have hz (i) : Z ⊆ A i := hmH (empty_subset _)
      have hi (i) : #(A i) < κ := by
        have h₁ : #(Iio i) < κ := (mk_Iio_lt i (by
          rw [mk_ord_toType, Ordinal.type_toType])).trans_eq (mk_ord_toType κ)
        have h₂ : #(Iic i) < κ := by
          rw [← insert_Iio]
          apply mk_insert_le.trans_lt
          have h₃ : ℵ₀ ≤ max #(Iio i) ℵ₀ := le_max_right _ _
          exact (add_le_add_left (le_max_left _ ℵ₀) 1).trans_lt
            ((add_one_eq h₃).trans_lt (max_lt h₁ hlt))
        exact (hb _).trans_lt (max_lt (mk_image_le.trans_lt h₂) hlt)
      have hz' : (F Z).Countable := hc _ (le_aleph0_iff_set_countable.mp
        ((hb ∅).trans (by simp)))
      have hg' (i) : Good W (before A Z i) := by
        intro T ht
        rcases before_finite ha hz i ht with h | ⟨j, hj, h⟩
        · exact (hg ∅ T h).trans subset_union_left
        exact (hg _ T h).trans (fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,hy⟩))
      have hsub : S ⊆ ⋃ i, A i := by
        intro x hx
        obtain ⟨i, hi⟩ := e.surjective ⟨x,hx⟩
        exact mem_iUnion.mpr ⟨i, hH _ ⟨i, self_mem_Iic, congrArg Subtype.val hi⟩⟩
      let r (i) : Ret F (A i) := Classical.choice (retract hm hs hf hd (hg _))
      let q (i) : Ret F (before A Z i) := Classical.choice (retract hm hs hf hd (hg' i))
      obtain ⟨G, hG, hsp⟩ := sparse_union hm hs hf ha hz hz' r q
        (fun i ↦ ih _ (hi i) (A i) rfl)
      exact ⟨G, fun x hx y hy ↦ hG x (closure_mono hsub hx) y (closure_mono hsub hy),
        fun x hx ↦ hsp x (closure_mono hsub hx)⟩
  obtain ⟨G, hG, ht⟩ := main _ univ rfl
  rw [closure_univ] at hG ht
  let e (x : X) (g : G) := g.val x
  have he : Continuous e := continuous_pi fun g ↦ g.val.continuous
  refine ⟨inferInstance, inferInstance, G, e, (he.isClosedEmbedding ?_).isEmbedding, ?_⟩
  · exact fun x y h ↦ hG x trivial y trivial fun f hf ↦ congrFun h ⟨f,hf⟩
  intro x
  apply ((ht x trivial).preimage (Subtype.val_injective (p := (· ∈ G)))).mono
  exact fun g h ↦ ⟨g.property, h⟩


/-- A compact Hausdorff subspace of a W-group is Corson compact. -/
theorem group [h : EmbedsInWGroup X] : CorsonCompactSpace X := by
  have := EmbedsInWGroup.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨G, t, hg, hw, e, he⟩ := h.out
  obtain ⟨g, htg⟩ := hg.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hd, hwin⟩ := hw.out 1
  let d (a b : X) := (e a)⁻¹ * e b
  let δ (p : X × X) := d p.1 p.2
  have hc : Continuous δ :=
    (he.continuous.comp continuous_fst).inv.mul (he.continuous.comp continuous_snd)
  let R (n : ℕ) (a b : Fin n → X) := δ ⁻¹' interior (D n (fun i ↦ d (a i) (b i)))
  refine corson ⟨R, fun _ _ _ ↦ isOpen_interior.preimage hc, ?_, ?_⟩
  · intro n a b x
    rw [show R n a b = _ from rfl, mem_preimage, mem_interior_iff_mem_nhds]
    simp only [δ, d, inv_mul_cancel]
    exact hd _ _
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, hu, heq⟩ := he.isInducing.isOpen_iff.mp
    (isClosed_singleton (x := y)).isOpen_compl
  have hx' : e x ∈ U := show x ∈ e ⁻¹' U from heq.symm ▸ hn
  have hy' : e y ∉ U := fun h ↦ (show y ∈ ({y}ᶜ : Set X) from heq ▸ h) rfl
  let L (w : G) := e x * w
  have hL : L ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hu.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa [L])
  obtain ⟨K, hk, hcl, hku⟩ := exists_mem_nhds_isClosed_subset hL
  have hnot : δ (x,y) ∉ K := fun h ↦ hy' (by simpa [L, δ, d] using hku h)
  have hm : (x,y) ∈ closure (A ×ˢ A) := by rw [closure_prod_eq]; exact ⟨hx, hy⟩
  let V (n : ℕ) (a : Fin n → ↥(A ×ˢ A)) :=
    {z : ↥(A ×ˢ A) | δ z.val ∈ D n (fun i ↦ δ (a i).val) ∧ δ z.val ∉ K}
  have hv (n a) : (V n a).Nonempty := by
    let l := fun i : Fin n ↦ (a i).val.1
    let r := fun i : Fin n ↦ (a i).val.2
    have hh := hxy n l r (fun i ↦ (a i).property.1) (fun i ↦ (a i).property.2)
    obtain ⟨p, ⟨hp, hp'⟩, hpa⟩ := mem_closure_iff.mp hm _
      ((isOpen_interior.preimage hc).inter (hcl.preimage hc).isOpen_compl) ⟨hh, hnot⟩
    exact ⟨⟨p, hpa⟩, interior_subset hp, hp'⟩
  obtain ⟨s, hs⟩ := WSpace.play V hv
  have ht := hwin (fun n ↦ δ (s n).val) fun n ↦ (hs n).1
  obtain ⟨n, hn⟩ := (ht.eventually hk).exists
  exact (hs n).2 hn

/-- A compact Hausdorff proximal space is Corson compact. -/
theorem proximal [h : ProximalSpace X] : CorsonCompactSpace X := by
  have := ProximalSpace.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨u, he, D, hd, hwin⟩ := h.out
  subst_vars
  choose E hm ho hs ht using fun n a ↦ comp_open_symm_mem_uniformity_sets (hd n a)
  refine corson ⟨fun n a _ ↦ E n a, fun n a _ ↦ ho n a,
    fun n a _ _ ↦ refl_mem_uniformity (hm n a), ?_⟩
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, V, hu, hv, hx', hy', huv⟩ := t2_separation hn
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx')
  obtain ⟨L, hl, hlc, hlv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hy')
  let B (n : ℕ) (a : Fin n → A) := {z | (x,z) ∈ E n (Subtype.val ∘ a)}
  have hB (n a) : B n a ∈ 𝓝 x ∧ B n a ∈ 𝓝 y := by
    have hb : IsOpen (B n a) := (ho n _).preimage (continuous_const.prodMk continuous_id)
    exact ⟨hb.mem_nhds (refl_mem_uniformity (hm _ _)),
      hb.mem_nhds (hxy n _ _ (fun i ↦ (a i).property) (fun i ↦ (a i).property))⟩
  let P (n : ℕ) (a : Fin n → A) :=
    match n with
    | 0 => B 0 Fin.elim0
    | n + 1 => B n (a ∘ Fin.castSucc)
  have hP (n a) : P n a ∈ 𝓝 x ∧ P n a ∈ 𝓝 y := by cases n <;> exact hB _ _
  let W (n : ℕ) := if n % 2 = 0 then K else L
  let R (n : ℕ) (a : Fin n → A) := {z : A | z.val ∈ B n a ∩ P n a ∩ W n}
  have hr (n a) : (R n a).Nonempty := by
    have hex : ((B n a ∩ P n a ∩ W n) ∩ A).Nonempty := by
      unfold W
      split
      · exact mem_closure_iff_nhds.mp hx _ (inter_mem (inter_mem (hB _ _).1 (hP _ _).1) hk)
      exact mem_closure_iff_nhds.mp hy _ (inter_mem (inter_mem (hB _ _).2 (hP _ _).2) hl)
    obtain ⟨z, hz, ha⟩ := hex
    exact ⟨⟨z, ha⟩, hz⟩
  obtain ⟨s, hσ⟩ := WSpace.play R hr
  let z := Subtype.val ∘ s
  have hz (n) : (z n, x) ∈ E n (past z n) :=
    have := hs n (past z n)
    SetRel.symm _ (hσ n).1.1
  obtain ⟨w, hw⟩ := hwin z (fun n ↦ ht n _ ⟨x, hz n, (hσ (n+1)).1.2⟩) x
    (fun n ↦ ht n _ ⟨x, hz n, refl_mem_uniformity (hm n _)⟩)
  have even : StrictMono (fun n : ℕ ↦ 2*n) := fun _ _ h ↦ by dsimp; omega
  have odd : StrictMono (fun n : ℕ ↦ 2*n+1) := fun _ _ h ↦ by dsimp; omega
  have hwK := hkc.mem_of_tendsto (hw.comp even.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n) ∈ K by simpa [z, W] using (hσ (2*n)).2)
  have hwL := hlc.mem_of_tendsto (hw.comp odd.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n+1) ∈ L by simpa [z, W, Nat.add_mod] using (hσ (2*n+1)).2)
  exact disjoint_left.mp huv (hku hwK) (hlv hwL)

end TopologyByExample.CorsonGames

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiCount4
section _Consolidated_009

/-!
# Countability and finiteness from maps, games and covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Function Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableEndomorphisms

private theorem no_choices [h : CountableEndomorphisms X] {ι : Type*} [Infinite ι]
    (f : Set ι → X → X) (hf : ∀ s, Continuous (f s)) (hi : Injective f) : False := by
  have := h.out
  have h' : Injective (fun s ↦ (⟨f s, hf s⟩ : C(X, X))) :=
    fun _ _ e ↦ hi (congrArg DFunLike.coe e)
  have := h'.countable
  have hc : Cardinal.mk (Set ι) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set] at hc
  exact (Cardinal.cantor _).not_ge (hc.trans (Cardinal.aleph0_le_mk ι))

private theorem two_values [CountableEndomorphisms X] [Infinite X] {a b : X}
    (hne : a ≠ b) (hc : ∀ f : X → X, (∀ x, f x = a ∨ f x = b) → Continuous f) : False := by
  classical
  apply no_choices (ι := X) (fun s x ↦ if x ∈ s then a else b)
  · exact fun s ↦ hc _ fun x ↦ by split <;> simp
  · intro s t e
    ext x
    simpa [hne.symm] using congrArg (fun f : X → X ↦ f x = a) e

private theorem separated [CountableEndomorphisms X] [Infinite X] : T0Space X := by
  apply (t0Space_iff_inseparable X).mpr
  intro a b hab
  by_contra hn
  apply two_values hn
  intro f hf
  apply continuous_def.mpr
  intro U hu
  have he (x : X) : f x ∈ U ↔ a ∈ U := by
    rcases hf x with h | h <;> rw [h]
    exact (hab.mem_open_iff hu).symm
  by_cases ha : a ∈ U
  · rw [eq_univ_of_forall (show ∀ x, x ∈ f ⁻¹' U from fun x ↦ (he x).mpr ha)]
    exact isOpen_univ
  · rw [eq_empty_of_forall_notMem (show ∀ x, x ∉ f ⁻¹' U from fun x h ↦ ha ((he x).mp h))]
    exact isOpen_empty

private theorem not_discrete [CountableEndomorphisms X] [Infinite X] (h : DiscreteTopology X) :
    False := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne X
  exact two_values hn fun _ _ ↦ continuous_of_discreteTopology

/-- A countable clopen partition of the complement of a nonisolated point
gives uncountably many independent choices of collapsing maps. -/
theorem regular [CountableEndomorphisms X] [RegularSpace X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  have : Countable X := countable_of_countableEndomorphisms
  have : NormalSpace X := normalSpace_of_paracompactSpace_of_regularSpace
  have : T4Space X := ⟨⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  obtain ⟨p, hp⟩ := not_forall.mp (show ¬ ∀ p : X, IsOpen ({p} : Set X) from
    fun h ↦ not_discrete (discreteTopology_iff_isOpen_singleton.mpr h))
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hex (n : ℕ) : ∃ U : Set X, IsClopen U ∧ p ∉ U ∧ (e n ≠ p → e n ∈ U) := by
    by_cases h : e n = p
    · exact ⟨∅, isClopen_empty, notMem_empty _, fun h' ↦ (h' h).elim⟩
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
    exact ⟨U, hu, hy, fun _ ↦ hx⟩
  choose U hu hpU heU using hex
  let V (n : ℕ) := U n \ ⋃ k ∈ Iio n, U k
  have hv (n : ℕ) : IsClopen (V n) :=
    (hu n).inter ((finite_Iio n).isClopen_biUnion fun k _ ↦ hu k).compl
  have unique {x : X} {i j : ℕ} (hi : x ∈ V i) (hj : x ∈ V j) : i = j :=
    le_antisymm (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
      (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  let I := {n | (V n).Nonempty}
  have cover (x : X) (hx : x ≠ p) : ∃ i : I, x ∈ V i := by
    have hex : ∃ n, x ∈ U n := by
      obtain ⟨n, rfl⟩ := he x
      exact ⟨n, heU n hx⟩
    have hm : x ∈ V (Nat.find hex) := by
      refine ⟨Nat.find_spec hex, ?_⟩
      intro h
      obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp h
      exact Nat.find_min hex hk h'
    exact ⟨⟨_, x, hm⟩, hm⟩
  have : Infinite I := by
    constructor
    intro h
    have hc := (finite_coe_iff.mp h).isClopen_biUnion (fun i _ ↦ hv i)
    have heq : (⋃ i ∈ I, V i)ᶜ = {p} := by
      ext x
      constructor
      · intro hx
        by_contra h
        obtain ⟨i, hi⟩ := cover x h
        exact hx (mem_iUnion₂.mpr ⟨i, i.property, hi⟩)
      · rintro rfl h
        obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
        exact hpU i hi.1
    exact hp (heq ▸ hc.compl.isOpen)
  let f (s : Set I) (x : X) := if ∃ i ∈ s, x ∈ V i then p else x
  have heq (s : Set I) (i : I) {x : X} (hx : x ∈ V i) :
      f s x = if i ∈ s then p else x := by
    have h : (∃ j ∈ s, x ∈ V j) ↔ i ∈ s := by
      refine ⟨?_, fun hi ↦ ⟨i, hi, hx⟩⟩
      rintro ⟨j, hj, hxj⟩
      exact (show j = i from Subtype.ext (unique hxj hx)) ▸ hj
    simp only [f, h]
  apply no_choices f
  · intro s
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases h : x = p
    · subst x
      have hf : f s p = p := by simp [f]
      rw [ContinuousAt, hf]
      exact fun W hw ↦ mem_map.mpr (mem_of_superset hw fun y hy ↦ by
        change f s y ∈ W
        unfold f
        split
        · exact mem_of_mem_nhds hw
        · exact hy)
    obtain ⟨i, hi⟩ := cover x h
    have ht := (hv i).isOpen.mem_nhds hi
    by_cases e : i ∈ s
    · exact (continuousAt_const (y := p)).congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_left e))
    · exact continuousAt_id.congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_right e))
  · intro s t h
    ext i
    obtain ⟨x, hx⟩ := i.property
    have hne : x ≠ p := fun he ↦ hpU i (he ▸ hx.1)
    simpa [heq s i hx, heq t i hx, hne] using congrArg (fun g : X → X ↦ g x = p) h

private theorem chain [CountableEndomorphisms X] (r : X → X → Prop)
    (tr : ∀ {x y z}, r x y → r y z → r x z)
    (hc : ∀ f : X → X, (∀ x y, r x y → r (f x) (f y)) → Continuous f)
    (a : ℕ → X) (ha : ∀ i j, r (a i) (a j) ↔ i ≤ j) : False := by
  classical
  have hi : Injective a := fun i j he ↦ le_antisymm
    ((ha i j).mp (he ▸ (ha i i).mpr le_rfl)) ((ha j i).mp (he ▸ (ha i i).mpr le_rfl))
  let P (x : X) := ∃ n, ¬r (a n) x
  let k (s : Set ℕ) (n : ℕ) := 2*n + if n - 1 ∈ s then 1 else 0
  have hm (s : Set ℕ) : Monotone (k s) := by
    intro n m h
    rcases h.eq_or_lt with rfl | e
    · exact le_rfl
    unfold k
    split <;> split <;> omega
  let f (s : Set ℕ) (x : X) := if h : P x then a (k s (Nat.find h)) else x
  apply no_choices f
  · intro s
    apply hc
    intro x y h
    unfold f
    split
    next hx =>
      split
      next hy =>
        refine (ha _ _).mpr (hm s (Nat.find_min' hx ?_))
        exact fun e ↦ Nat.find_spec hy (tr e h)
      next hy => exact of_not_not fun e ↦ hy ⟨_, e⟩
    next hx =>
      split
      next hy =>
        obtain ⟨n, hn⟩ := hy
        exact (hx ⟨n, fun he ↦ hn (tr he h)⟩).elim
      next => exact h
  · intro s t e
    ext n
    have hp : P (a n) := ⟨n+1, fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)⟩
    have he : Nat.find hp = n+1 := by
      apply le_antisymm (Nat.find_min' hp (fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)))
      exact Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ Nat.find_spec hp ((ha _ _).mpr h))
    have heq := congrFun e (a n)
    simp only [f, dite_eq_left hp, he] at heq
    have h := hi heq
    by_cases es : n ∈ s <;> by_cases et : n ∈ t <;> simp [es, et, k] at h ⊢

private theorem continuous_of_rel [AlexandrovDiscrete X] (f : X → X)
    (h : ∀ x y, x ⤳ y → f x ⤳ f y) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ isOpen_iff_forall_specializes.mpr fun x y he hy ↦
    isOpen_iff_forall_specializes.mp hu _ _ (h x y he) hy

/-- An infinite specialization order gives independent choices along a chain
or on an antichain. -/
theorem alexandrov [CountableEndomorphisms X] [AlexandrovDiscrete X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  let u := Infinite.natEmbedding X
  let r (x y : X) := x ⤳ y
  have : IsTrans X r := ⟨fun _ _ _ h h' ↦ Specializes.trans h h'⟩
  have : IsTrans X (flip r) := ⟨fun _ _ _ h h' ↦ Specializes.trans h' h⟩
  have key (a : ℕ ↪ X) (i j : ℕ) (h : a i ⤳ a j) (h' : a j ⤳ a i) : i = j :=
    a.injective (h.antisymm h').eq
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq r u
  · let a := g.toEmbedding.trans u
    apply chain r (fun h h' ↦ Specializes.trans h h') continuous_of_rel a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j h (hg _ _ e)), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hh
    · exact specializes_rfl
    exact hg _ _ hh
  let b := g.toEmbedding.trans u
  obtain ⟨k, hk | hk⟩ := exists_increasing_or_nonincreasing_subseq (flip r) b
  · let a := k.toEmbedding.trans b
    apply chain (flip r) (fun h h' ↦ Specializes.trans h' h)
      (fun f h ↦ continuous_of_rel f (fun x y ↦ h y x)) a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j (hk _ _ e) h), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hn
    · exact specializes_rfl
    exact hk _ _ hn
  let a := k.toEmbedding.trans b
  have he (i j : ℕ) (h : a i ⤳ a j) : i = j := by
    rcases lt_trichotomy i j with e | e | e
    · exact (hg _ _ (k.strictMono e) h).elim
    · exact e
    · exact (hk _ _ e h).elim
  by_cases h : ∃ x y : X, x ⤳ y ∧ x ≠ y
  · obtain ⟨p, q, hp, hne⟩ := h
    let f (s : Set ℕ) (x : X) := if ∃ i ∈ s, x ⤳ a i then p else q
    apply no_choices f
    · intro s
      apply continuous_of_rel
      intro x y hxy
      unfold f
      split <;> split <;> try first | exact specializes_rfl | exact hp
      next hx hy =>
        obtain ⟨i, hi, h⟩ := hy
        exact (hx ⟨i, hi, hxy.trans h⟩).elim
    · have hf (s : Set ℕ) (i : ℕ) : f s (a i) = p ↔ i ∈ s := by
        have H : (∃ j ∈ s, a i ⤳ a j) ↔ i ∈ s := by
          refine ⟨?_, fun hi ↦ ⟨i, hi, specializes_rfl⟩⟩
          rintro ⟨j, hj, hij⟩
          exact (he _ _ hij).symm ▸ hj
        simp [f, H, hne.symm]
      intro s t e
      ext i
      rw [← hf s i, ← hf t i, e]
  · apply not_discrete (X := X)
    apply discreteTopology_iff_isOpen_singleton.mpr
    exact fun x ↦ isOpen_iff_forall_specializes.mpr fun y z hy hz ↦
      (show y = z by by_contra he; exact h ⟨_, _, hy, he⟩).symm ▸ hz

end CountableEndomorphisms

/-- At each fixed scale, only countably many members of a well-ordered cover
can first cover a point together with its ball at that scale. -/
theorem Develop.hereditary_of_symm_extent [Develop.Symmetrizable X]
    (h : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : HereditarilyLindelofSpace X := by
  classical
  obtain ⟨B, _, hsym, ha, hd, ho⟩ := Develop.Symmetrizable.out (X := X)
  constructor
  intro S _
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hu hc
  let first (x : X) (i : ι) := x ∈ U i ∧ ∀ j, x ∈ U j → ¬WellOrderingRel j i
  have hfirst (x : X) (hx : x ∈ ⋃ i, U i) : ∃ i, first x i :=
    (WellOrderingRel.isWellOrder (α := ι)).wf.has_min {i | x ∈ U i} (mem_iUnion.mp hx)
  let A (n : ℕ) := {i | ∃ x, first x i ∧ B n x ⊆ U i}
  have count (n : ℕ) : (A n).Countable := by
    choose x hx hb using fun i : A n ↦ show ∃ x, first x i ∧ B n x ⊆ U i from i.property
    have key {i j : A n} (h : x i = x j) : i = j := by
      apply Subtype.ext
      rcases trichotomous_of WellOrderingRel i.val j.val with e | e | e
      · exact ((hx j).2 _ (h ▸ (hx i).1) e).elim
      · exact e
      · exact ((hx i).2 _ (h.symm ▸ (hx j).1) e).elim
    have thin (y : X) : ∃ k, ∀ i j, x i ∈ B k y → x j ∈ B k y → x i = x j := by
      by_cases hy : y ∈ ⋃ i, U i
      · obtain ⟨j, hj⟩ := hfirst y hy
        obtain ⟨m, hm⟩ := (ho _).mp (hu j) y hj.1
        have single (i : A n) (hi : x i ∈ B (max n m) y) : i.val = j := by
          rcases trichotomous_of WellOrderingRel i.val j with e | e | e
          · exact (hj.2 _ (hb i (hsym _ _ _ (ha y (le_max_left _ _) hi))) e).elim
          · exact e
          · exact ((hx i).2 _ (hm (ha y (le_max_right _ _) hi)) e).elim
        exact ⟨max n m, fun i l hi hl ↦ congrArg x
          (Subtype.ext ((single i hi).trans (single l hl).symm))⟩
      · exact ⟨n, fun i _ hi _ ↦ (hy (mem_iUnion.mpr ⟨i, hb i (hsym _ _ _ hi)⟩)).elim⟩
    have hcount : (range x).Countable := by
      by_contra hn
      obtain ⟨y, hy⟩ := h _ hn
      let W := (range x \ {y})ᶜ
      have hw : IsOpen W := by
        apply (ho W).mpr
        intro z hz
        obtain ⟨k, hk⟩ := thin z
        by_cases he : ∃ i, x i ∈ B k z ∧ x i ≠ y
        · obtain ⟨i, hi, hne⟩ := he
          have hzi : z ≠ x i := fun e ↦ hz ⟨⟨i, e.symm⟩, e.symm ▸ hne⟩
          obtain ⟨l, hl⟩ := not_forall.mp (mt (hd z (x i)) hzi)
          refine ⟨max k l, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, -⟩ := hbad
          exact hl ((hk j i (ha z (le_max_left _ _) hw) hi) ▸ (ha z (le_max_right _ _) hw))
        · refine ⟨k, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, hne⟩ := hbad
          exact he ⟨j, hw, hne⟩
      obtain ⟨w, ⟨hw, hxw⟩, hne⟩ := accPt_iff_nhds.mp hy W
        (hw.mem_nhds (fun e ↦ e.2 rfl))
      exact hw ⟨hxw, hne⟩
    have := hcount.to_subtype
    exact countable_coe_iff.mp (Equiv.ofInjective x (fun _ _ e ↦ key e)).injective.countable
  refine ⟨⋃ n, A n, countable_iUnion count, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hfirst x (hc hx)
  obtain ⟨n, hn⟩ := (ho _).mp (hu i) x hi.1
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, x, hi, hn⟩, hi.1⟩

open CardinalFunctions.SuccessorStages Cardinal

/-- At a point which is not Gδ, the neighbourhood strategy would produce
an uncountable discrete family converging along every increasing sequence. -/
theorem WSpace.gdelta_of_spread {Y : Type*} [TopologicalSpace Y] [WSpace Y] [T2Space Y]
    [CountableSpread Y] (x : Y) : IsGδ ({x} : Set Y) := by
  classical
  by_contra hn
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let I := Stage (ℵ₀ : Cardinal.{0})
  let D := {y : Y // y ≠ x}
  have step (a : I) (p : Iio a → D) : ∃ y : D, (∀ i, (p i).val ≠ y.val) ∧
      ∀ n (t : Fin n → Iio a), y.val ∈ U n (fun k ↦ (p (t k)).val) := by
    have : Countable (Iio a) := (le_aleph0_iff_set_countable.mp (cardinal_Iio_le a)).to_subtype
    let V (i : Iio a) := ({(p i).val} : Set Y)ᶜ
    let W (t : Σ n, Fin n → Iio a) := interior (U t.1 (fun k ↦ (p (t.2 k)).val))
    have hg : IsGδ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      (IsGδ.iInter (s := V) fun _ ↦ isClosed_singleton.isOpen_compl.isGδ).inter
        (IsGδ.iInter (s := W) fun _ ↦ isOpen_interior.isGδ)
    have hx : x ∈ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      ⟨mem_iInter.mpr fun i ↦ (p i).property.symm,
        mem_iInter.mpr fun t ↦ mem_interior_iff_mem_nhds.mpr (hu _ _)⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ ((⋂ i, V i) ∩ ⋂ t, W t) ⊆ {x} from
      fun hs ↦ hn ((subset_antisymm hs (singleton_subset_iff.mpr hx)) ▸ hg))
    exact ⟨⟨y, hy'⟩, fun i ↦ Ne.symm (mem_iInter.mp hy.1 i),
      fun n t ↦ interior_subset (mem_iInter.mp hy.2 ⟨n, t⟩)⟩
  choose pick hne hp using step
  let y : I → D := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  have he (j : I) : y j = pick j (fun b ↦ y b.val) := by
    unfold y
    rw [WellFounded.fix_eq]
  have ne {i j : I} (h : i < j) : (y i).val ≠ (y j).val := by
    rw [he j]
    exact hne _ (fun b ↦ y b.val) ⟨i, h⟩
  have inj : Injective (fun i ↦ (y i).val) := by
    intro i j e
    exact (lt_trichotomy i j).elim (fun h ↦ (ne h e).elim)
      (fun h ↦ h.elim id fun h ↦ (ne h e.symm).elim)
  have fin (V : Set Y) (hv : V ∈ 𝓝 x) : {i : I | (y i).val ∉ V}.Finite := by
    let A := {i : I | (y i).val ∉ V}
    by_contra hn
    have : Infinite A := ⟨fun h ↦ hn (finite_coe_iff.mp h)⟩
    obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti A
    · let s (n : ℕ) := (y (f n)).val
      have hs (n : ℕ) : s n ∈ U n (past s n) := by
        change (y (f n)).val ∈ _
        rw [he (f n)]
        exact hp _ (fun b ↦ y b.val) n (fun k ↦ ⟨f k, hf k.isLt⟩)
      obtain ⟨n, hn⟩ := (hw s hs).eventually hv |>.exists
      exact (f n).property hn
    · exact not_strictAnti_of_wellFoundedLT f hf
  have sep (i : I) : ∃ V : Set Y, IsOpen V ∧ ∀ j, (y j).val ∈ V ↔ i = j := by
    obtain ⟨u, v, hu, hv, hi, hx, hd⟩ := t2_separation (y i).property
    let Z := (fun j ↦ (y j).val) '' {j | (y j).val ∉ v}
    have hz : Z.Finite := (fin v (hv.mem_nhds hx)).image _
    refine ⟨u \ (Z \ {(y i).val}), hu.sdiff hz.sdiff.isClosed, fun j ↦ ?_⟩
    refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨hi, fun h ↦ h.2 rfl⟩⟩
    by_contra hne
    exact h.2 ⟨⟨j, disjoint_left.mp hd h.1, rfl⟩, fun e ↦ hne (inj e.symm)⟩
  choose V hv hmem using sep
  have := CountableSpread.countable_index (fun i ↦ (y i).val) V hv hmem
  have hl : #I ≤ ℵ₀ := mk_le_aleph0
  rw [cardinal_stage] at hl
  exact (Order.lt_succ _).not_ge hl

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiDevelopments
section _Consolidated_010

/-!
# Developments and discrete closed refinements

Refining each level of a development by countably many discrete closed families gives
a network. For an arbitrary cover, removing the other closed cells from each open set
makes the refinement unique at points of a cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

/-- The symmetry of the stars forces symmetry of specialization. -/
theorem r0 [Developable X] : R0Space X := by
  obtain ⟨B, hs, hb⟩ := stars (X := X)
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  apply specializes_iff_forall_open.mpr
  intro U ho hx
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
  have hy := hs n y x (mem_of_mem_nhds (h ((hb y).mem_of_mem (i := n) trivial)))
  exact hn hy

/-- Squares of the members at a level cover the diagonal. -/
theorem diagonal [Developable X] [T0Space X] : IsGδ (Set.diagonal X) := by
  let : R0Space X := r0
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  have eq : Set.diagonal X = ⋂ n, ⋃ y, V n y ×ˢ V n y := by
    ext ⟨x, z⟩
    constructor
    · rintro (rfl : x = z)
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨x, (ho n x).2, (ho n x).2⟩
    · intro h
      by_contra hx
      obtain ⟨n, hn⟩ := hb x {z}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hx)
      obtain ⟨y, hy, hz⟩ := mem_iUnion.mp (mem_iInter.mp h n)
      exact hn y hy hz rfl
  rw [eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun y ↦ (ho n y).1.prod (ho n y).1

/-- Pass from the neighbourhood assignment to its range at each level. -/
theorem exists_development [Developable X] : Nonempty (Development X) := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  refine ⟨⟨fun n ↦ range (V n), ?_, ?_, ?_⟩⟩
  · rintro n _ ⟨x, rfl⟩
    exact (ho n x).1
  · exact fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hb x U (hU.mem_nhds hx)
    refine ⟨n, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact hn y

/-- Delete all cells except the one assigned to an open set. -/
theorem subparacompact [Developable X] : SubparacompactSpace X := by
  obtain ⟨D⟩ := exists_development (X := X)
  constructor
  intro U ho hc
  obtain ⟨F, hf, hd, hs, he⟩ := D.exists_discrete_closed_refinement
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, hx⟩)
  let W (n : ℕ) (i : U) := i.val \ ⋃ j ∈ ({i}ᶜ : Set U), F n j
  have unique {n x i} (hx : x ∈ F n i) {j} (hj : x ∈ W n j) : i = j := by
    by_contra hij
    exact hj.2 (mem_iUnion₂.mpr ⟨i, hij, hx⟩)
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (ho _ i.property).sdiff ((hd n).isClosed_biUnion (hf n) _)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : ∃ i, x ∈ F n i
    · obtain ⟨i, hi⟩ := h
      refine mem_sUnion.mpr ⟨_, mem_range_self i, hs n i hi, ?_⟩
      intro hx
      obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp hx
      exact disjoint_left.mp ((hd n).pairwiseDisjoint hj) h' hi
    · obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      refine mem_sUnion.mpr ⟨_, mem_range_self (⟨u, hu⟩ : U), hx, ?_⟩
      intro hy
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hy
      exact h ⟨j, hj⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, i.property, sdiff_subset⟩
  · intro x
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (he ▸ mem_univ x : x ∈ ⋃ n, ⋃ i, F n i)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨j, rfl⟩, hj⟩ _ ⟨⟨k, rfl⟩, hk⟩
    exact congrArg (W n) ((unique hi hj).symm.trans (unique hi hk))

/-- Refine each level by discrete families and enumerate all the resulting layers. -/
theorem network [Developable X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) := D.exists_discrete_closed_refinement
    (fun i : D.cover n ↦ i.val) (fun i ↦ D.isOpen n _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := D.exists_mem n x
      exact ⟨⟨u, hu⟩, hx⟩)
  choose F _ hd hs he using step
  obtain ⟨e, surj⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun k ↦ range (F (e k).1 (e k).2), ?_, ?_⟩
  · intro x U ho hx
    obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨m, i, hi⟩ := mem_iUnion₂.mp (he n ▸ mem_univ x : x ∈ ⋃ m, ⋃ i, F n m i)
    obtain ⟨k, hk⟩ := surj (n, m)
    refine ⟨_, mem_iUnion.mpr ⟨k, ?_⟩, hi, (hs n m i).trans
      (hn _ i.property (hs n m i hi))⟩
    rw [hk]
    exact mem_range_self i
  · intro k
    let f := F (e k).1 (e k).2
    choose g hg using fun b : range f ↦ b.property
    have inj : Function.Injective g := fun a b h ↦ Subtype.ext
      ((hg a).symm.trans ((congrArg f h).trans (hg b)))
    have eq : (fun b : range f ↦ b.val) = f ∘ g := funext fun b ↦ (hg b).symm
    rw [eq]
    exact ((hd _ _).comp_injective inj).locallyFinite

/-- Countable subcovers of the levels of a development give a countable base. -/
theorem second_countable [LindelofSpace X] [Developable X] : SecondCountableTopology X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) : ∃ B ⊆ D.cover n, B.Countable ∧ univ ⊆ ⋃ U ∈ B, U := by
    apply isLindelof_univ.elim_countable_subcover_image (c := id) (D.isOpen n)
    intro x _
    obtain ⟨U, hU, hx⟩ := D.exists_mem n x
    exact mem_iUnion₂.mpr ⟨U, hU, hx⟩
  choose B hs hc hu using step
  suffices h : IsTopologicalBasis (⋃ n, B n) from h.secondCountableTopology (countable_iUnion hc)
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ ?_) fun x U hx ho ↦ ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact D.isOpen n U (hs n hn)
  · obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hu n (mem_univ x))
    exact ⟨V, mem_iUnion.mpr ⟨n, hv⟩, hxv, hn V (hs n hv) hxv⟩

end TopologyByExample.Develop

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiDoors
section _Consolidated_011

/-!
# Door spaces and spaces with one nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A nonisolated singleton is closed, so ultraconnectedness makes it unique. -/
theorem DoorSpace.almostDiscrete_of_ultraconnected [DoorSpace X] [UltraconnectedSpace X]
    (h : ¬Subsingleton X) : AlmostDiscreteSpace X := by
  have key (x y : X) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) : x = y := by
    obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    rw [hx.closure_eq] at hz
    rw [hy.closure_eq] at hz'
    exact (mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hz')
  have hn : ¬DiscreteTopology X := fun hd ↦
    h ⟨fun x y ↦ key x y isClosed_singleton isClosed_singleton⟩
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hn
  obtain ⟨p, hp⟩ := hn
  exact ⟨p, hp, fun x hx ↦ (out _).resolve_right fun hc ↦
    hx (key x p hc ((out _).resolve_left hp))⟩

namespace AlmostDiscreteSpace

variable [AlmostDiscreteSpace X]

/-- Retain one member of the cover and add singletons outside it. -/
theorem ultraparacompact : UltraparacompactSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro U ho hc
  obtain ⟨u, hu, hp⟩ := Refinements.member hc p
  let V := insert u ((fun x ↦ ({x} : Set X)) '' uᶜ)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hu
    · exact hi x (fun h ↦ hx (h.symm ▸ hp))
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ u
    · exact ⟨u, Or.inl rfl, hx⟩
    · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, -, rfl⟩)
    · exact ⟨_, hu, subset_rfl⟩
    · obtain ⟨v, hv, hx⟩ := Refinements.member hc x
      exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨rfl | ⟨a, ha, rfl⟩, hx⟩ _ ⟨rfl | ⟨b, hb, rfl⟩, hy⟩
    · rfl
    · exact (hb ((mem_singleton_iff.mp hy) ▸ hx)).elim
    · exact (ha ((mem_singleton_iff.mp hx) ▸ hy)).elim
    · rw [← mem_singleton_iff.mp hx, ← mem_singleton_iff.mp hy]

/-- Only the nonisolated point needs to be removed. -/
theorem dispersion [PreconnectedSpace X] : HasDispersionPoint X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨p, fun t ht hc ↦ hc.isDiscrete_iff_subsingleton.mp ?_⟩
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨{y}, hi y (ht hy), inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩

/-- Failure of regular openness of an isolated singleton gives a finite neighbourhood. -/
theorem locallyFinite_of_not_semiregular (h : ¬SemiregularSpace X) : LocallyFiniteSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    by_contra hn
    refine h ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun y U hy ho ↦ ?_⟩
    · rw [← show interior (closure s) = s from hs]
      exact isOpen_interior
    by_cases he : y = p
    · subst y
      have hc := isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
        (not_not.mpr hy : p ∉ Uᶜ))
      exact ⟨U, by change interior (closure U) = U; rw [hc.closure_eq, ho.interior_eq],
        hy, subset_rfl⟩
    refine ⟨{y}, ?_, rfl, singleton_subset_iff.mpr hy⟩
    change interior (closure {y}) = {y}
    have hs : closure {y} ⊆ insert p ({y} : Set X) := by
      intro z hz
      by_cases hz' : z = p
      · exact Or.inl hz'
      exact Or.inr ((specializes_iff_mem_closure.mpr hz).mem_open (hi z hz') rfl).symm
    refine Subset.antisymm (fun z hz ↦ ?_) (interior_maximal subset_closure (hi y he))
    exact (hs (interior_subset hz)).resolve_left fun heq ↦
      hn ⟨_, mem_interior_iff_mem_nhds.mp (heq ▸ hz),
        ((finite_singleton y).insert p).subset hs⟩
  exact ⟨{x}, (hi x hx).mem_nhds rfl, finite_singleton _⟩

/-- Shrink precisely the neighbourhoods of isolated points to singletons. -/
theorem monotonicallyNormal [T1Space X] : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩
  · intro x U ho hx
    dsimp only
    split
    · exact ⟨ho, hx⟩
    · exact ⟨hi x ‹_›, rfl⟩
  · rintro x U _ hx y V _ hy ⟨z, hz, hz'⟩
    dsimp only at hz hz'
    split at hz <;> split at hz' <;> grind

/-- The isolated terms of a nontrivial convergent sequence supply the local π-base. -/
theorem piCharacter (h : ¬SequentiallyDiscreteSpace X) : CountablePiCharacter X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have hn : ¬∀ u : ℕ → X, ∀ y, Tendsto u atTop (𝓝 y) → ∀ᶠ n in atTop, u n = y :=
    fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨u, y, hu, hy⟩ := hn
  have he : y = p := by
    by_contra hne
    exact hy ((hu.eventually ((hi y hne).mem_nhds rfl)).mono fun _ e h ↦ h e)
  subst y
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    refine ⟨_, ⟨?_, ?_⟩, (countable_range u).mono (sdiff_subset (t := {p}))
      |>.image (fun z ↦ ({z} : Set X))⟩
    · rintro _ ⟨z, ⟨-, hz⟩, rfl⟩
      exact ⟨hi z hz, singleton_nonempty _⟩
    · intro U ho hp
      obtain ⟨n, hn, hn'⟩ := (hy.and_eventually (hu.eventually (ho.mem_nhds hp))).exists
      exact ⟨{u n}, ⟨u n, ⟨mem_range_self _, hn⟩, rfl⟩, singleton_subset_iff.mpr hn'⟩
  exact ⟨{{x}}, ⟨by rintro _ rfl; exact ⟨hi x hx, singleton_nonempty _⟩,
    fun _ _ hU ↦ ⟨_, rfl, singleton_subset_iff.mpr hU⟩⟩, countable_singleton _⟩

end AlmostDiscreteSpace

namespace DoorSpace

private theorem disjoint_nonclosed {K S : Set X} (hc : IsCompact K) (hs : S ⊆ K)
    (hi : S.Infinite) :
    ∃ A B : Set X, A ⊆ S ∧ B ⊆ S ∧ Disjoint A B ∧ ¬IsClosed A ∧ ¬IsClosed B := by
  have key (T : Set X) (ht : T ⊆ S) (hit : T.Infinite) : ∃ A ⊆ T, ¬IsClosed A := by
    by_contra! h
    exact hit ((hc.of_isClosed_subset (h T subset_rfl) (ht.trans hs)).finite
      (isDiscrete_iff_forall_mem_exists_isClosed.mpr fun U hu ↦
        ⟨U, h U hu, inter_eq_self_of_subset_left hu⟩))
  obtain ⟨T, W, he, hd, hcard⟩ := hi.exists_union_disjoint_cardinal_eq_of_infinite
  have hiff : T.Infinite ↔ W.Infinite := by
    rw [← Cardinal.aleph0_le_mk_set, ← Cardinal.aleph0_le_mk_set, hcard]
  have ht : T.Infinite := (infinite_union.mp (he.symm ▸ hi : (T ∪ W).Infinite)).elim id hiff.mpr
  have ht' : T ⊆ S := subset_union_left.trans he.le
  have hw' : W ⊆ S := subset_union_right.trans he.le
  obtain ⟨A, ha, hna⟩ := key T ht' ht
  obtain ⟨B, hb, hnb⟩ := key W hw' (hiff.mp ht)
  exact ⟨A, B, ha.trans ht', hb.trans hw', hd.mono ha hb, hna, hnb⟩

variable [DoorSpace X]

/-- Disjoint infinite parts of a compact set contain disjoint nonempty open subsets. -/
theorem anticompact_of_preirreducible [PreirreducibleSpace X] : AnticompactSpace X := by
  constructor
  intro K hc
  by_contra hi
  obtain ⟨A, B, -, -, hd, ha, hb⟩ := disjoint_nonclosed hc subset_rfl hi
  exact not_disjoint_iff_nonempty_inter.mpr (nonempty_preirreducible_inter
    ((out A).resolve_right ha) ((out B).resolve_right hb)
    (ne_empty_iff_nonempty.mp fun e ↦ ha (e.symm ▸ isClosed_empty))
    (ne_empty_iff_nonempty.mp fun e ↦ hb (e.symm ▸ isClosed_empty))) hd

private theorem nonisolated_mem_closure {p : X} {A : Set X} (hp : ¬IsOpen ({p} : Set X))
    (ha : ¬IsClosed A) : p ∈ closure A := by
  by_contra hn
  have ho := (out (insert p A)).resolve_right fun hc ↦ ha (isClosed_of_closure_subset
    fun x hx ↦ (closure_minimal (subset_insert p A) hc hx).resolve_left fun e ↦ hn (e ▸ hx))
  have he : insert p A ∩ (closure A)ᶜ = {p} := by
    ext x
    exact ⟨fun h ↦ h.1.resolve_right fun hx ↦ h.2 (subset_closure hx),
      fun h ↦ ⟨Or.inl h, (mem_singleton_iff.mp h).symm ▸ hn⟩⟩
  exact hp (he ▸ ho.inter isClosed_closure.isOpen_compl)

private theorem isolate {p q : X} {A B : Set X} (hq : ¬IsOpen ({q} : Set X))
    (hne : q ≠ p) (ha : ¬IsClosed A) (hb : ¬IsClosed B) (hd : Disjoint A B)
    (hqa : q ∉ A) (hqb : q ∉ B) : IsOpen ({p} : Set X) := by
  have key (U : Set X) (hu : ¬IsClosed U) (hqu : q ∉ U) : IsOpen (insert p U) :=
    (out _).resolve_right fun hc ↦ (closure_minimal (subset_insert p U) hc
      (nonisolated_mem_closure hq hu)).elim hne hqu
  simpa [← insert_inter_distrib, disjoint_iff_inter_eq_empty.mp hd] using
    (key A ha hqa).inter (key B hb hqb)

/-- An infinite compact set forces exactly one nonisolated point. -/
theorem almostDiscrete_of_not_anticompact (h : ¬AnticompactSpace X) : AlmostDiscreteSpace X := by
  have hn : ¬∀ K : Set X, IsCompact K → K.Finite := fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨K, hc, hi⟩ := hn
  have nd : ¬DiscreteTopology X := fun _ ↦ hi hc.finite_of_discrete
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hd, ha, hb⟩ :=
    disjoint_nonclosed hc sdiff_subset (hi.sdiff (finite_singleton q))
  exact hp (isolate hno hq ha hb hd (fun hz ↦ (hA hz).2 rfl) (fun hz ↦ (hB hz).2 rfl))

/-- In a connected door space a pair of disjoint nonempty opens forces almost discreteness. -/
theorem preirreducible_of_connected_not_almostDiscrete [PreconnectedSpace X]
    (h : ¬AlmostDiscreteSpace X) : PreirreducibleSpace X := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  by_contra hn
  have hd := not_not.mp (mt not_disjoint_iff_nonempty_inter.mp hn)
  have hnu : ¬IsClosed U := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hu⟩ hU, univ_inter]; exact hV)
  have hnv : ¬IsClosed V := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hv⟩ hV, inter_univ]; exact hU)
  have nd : ¬DiscreteTopology X := fun _ ↦ hnu (isClosed_discrete _)
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine h ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ hp (isolate hno hq hnu hnv hd ?_ ?_)⟩
  · exact fun hqU ↦ hn (mem_closure_iff.mp (nonisolated_mem_closure hno hnv) U hu hqU)
  · exact fun hqV ↦ hn ((mem_closure_iff.mp (nonisolated_mem_closure hno hnu) V hv hqV).mono
      (inter_comm _ _).le)

end DoorSpace

/-- A compact set either contains the exceptional point or is finite. -/
theorem AlmostDiscreteSpace.spectral [AlmostDiscreteSpace X] [CompactSpace X] :
    SpectralSpace X := by
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  have : T0Space X := DoorSpace.t0
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have compact (S : Set X) (hp : p ∈ S) : IsCompact S :=
    (isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
      (not_not.mpr hp : p ∉ Sᶜ))).isCompact
  have finite (S : Set X) (hc : IsCompact S) (hp : p ∉ S) : S.Finite :=
    hc.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨{y}, hi y (fun h ↦ hp (h ▸ hy)),
        inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩)
  have : QuasiSeparatedSpace X := by
    constructor
    intro U V _ hu _ hv
    by_cases h : p ∈ U
    · by_cases h' : p ∈ V
      · exact compact _ ⟨h, h'⟩
      · exact ((finite V hv h').subset inter_subset_right).isCompact
    · exact ((finite U hu h).subset inter_subset_left).isCompact
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.1) fun x U hx hu ↦ ?_⟩
    by_cases h : x = p
    · exact ⟨U, ⟨hu, compact U (h ▸ hx)⟩, hx, subset_rfl⟩
    · exact ⟨{x}, ⟨hi x h, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  have : QuasiSober X := by
    constructor
    intro F hf hc
    by_cases h : ∃ x ∈ F, x ≠ p
    · obtain ⟨x, hx, hn⟩ := h
      refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ mem_closure_iff.mpr ?_)⟩
      intro U hu hyU
      obtain ⟨z, -, hz⟩ := hf.2 U {x} hu (hi x hn) ⟨y, hy, hyU⟩ ⟨x, hx, rfl⟩
      exact ⟨z, hz⟩
    · push Not at h
      obtain ⟨x, hx⟩ := hf.nonempty
      exact ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc)
        fun y hy ↦ subset_closure ((h y hy).trans (h x hx).symm))⟩
  exact {}

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiFocal
section _Consolidated_012

/-!
# Focal points and open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample.HasFocalPoint

variable {X : Type*} [TopologicalSpace X]

/-- A closed point meets every point closure in an ultraconnected space. -/
theorem of_ultraconnected_closed [UltraconnectedSpace X] [HasClosedPoint X] :
    HasFocalPoint X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨p, fun x ↦ ?_⟩
  obtain ⟨z, hxz, hpz⟩ := UltraconnectedSpace.exists_specializes x p
  exact (mem_singleton_iff.mp (hpz.mem_closed hp (mem_singleton p))) ▸ hxz

/-- Always select the member containing the focal point. -/
theorem markovRothberger [h : HasFocalPoint X] : CoverGames.Wins .point .one .current X := by
  obtain ⟨p, hp⟩ := h.out
  exact CoverGames.markov_of_sequence (fun _ ↦ p)
    fun x ↦ ⟨0, fun _ hu hx ↦ (hp x).mem_open hu hx⟩

private theorem ultra_of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    UltraparacompactSpace X := by
  refine ⟨fun U ho hc ↦ ⟨fun _ ↦ {univ}, fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨?_, sUnion_singleton _, ?_⟩
    · rintro _ rfl
      exact isOpen_univ
    · rintro _ rfl
      exact ⟨univ, h U ho hc, subset_rfl⟩
  · exact fun _ _ ha _ hb ↦ (mem_singleton_iff.mp ha.1).trans (mem_singleton_iff.mp hb.1).symm

/-- A cover member containing a focal point is the whole space. -/
theorem ultraparacompact [h : HasFocalPoint X] : UltraparacompactSpace X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  apply ultra_of_univ
  intro U ho hc
  obtain ⟨u, hu, hpu⟩ := Refinements.member hc p
  rwa [← hp u ((ho u hu).mem_nhds hpu)]

/-- A nonempty member of the shrinking is dense. -/
theorem ultra_of_shrinking_hyperconnected [ShrinkingSpace X] [PreirreducibleSpace X] :
    UltraparacompactSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp,
      eq_univ_of_forall fun y ↦ isEmptyElim y, by simp⟩,
      fun x ↦ isEmptyElim x⟩⟩
  apply ultra_of_univ
  obtain ⟨x⟩ := hn
  intro U ho hc
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink U ho hc
  obtain ⟨u, hu, hxu⟩ := hcov x
  obtain ⟨hop, hsub⟩ := hW u hu
  rw [(hop.dense ⟨x, hxu⟩).closure_eq, univ_subset_iff] at hsub
  rwa [← hsub]

private theorem of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    HasFocalPoint X := by
  by_contra hn
  have hmiss (p : X) : ∃ x : X, ¬x ⤳ p := by
    by_contra! ha
    exact hn ⟨p, ha⟩
  have hall := h {u | IsOpen u ∧ u ≠ univ} (fun _ hu ↦ hu.1)
    (eq_univ_of_forall fun p ↦ by
      obtain ⟨x, hx⟩ := hmiss p
      exact mem_sUnion.mpr ⟨(closure {x})ᶜ, ⟨isClosed_closure.isOpen_compl,
        fun he ↦ (he.symm ▸ mem_univ x : x ∈ (closure {x})ᶜ)
          (subset_closure (mem_singleton x))⟩,
        fun hp ↦ hx (specializes_iff_mem_closure.mpr hp)⟩)
  exact hall.2 rfl

/-- In an ultraconnected space a shrinking cannot cover by proper open sets. -/
theorem of_ultraconnected_shrinking [UltraconnectedSpace X] [ShrinkingSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  have := not_isEmpty_iff.mp hne
  exact of_univ SatM.univ_mem_of_ultraconnected_shrinking

/-- A disjoint open cover of a nonempty connected space contains the whole space. -/
theorem of_ultraparacompact_connected [h : UltraparacompactSpace X] [PreconnectedSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  apply of_univ
  intro U ho hc
  obtain ⟨V, hV, hd⟩ := h.refineCover U ho hc
  obtain ⟨v, hv, hx⟩ := Refinements.member (hV 0).cover x
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨w, hw, hyw⟩ := Refinements.member (hV 0).cover y
    exact ⟨w, fun z hzw hzv ↦ hy ((hd z ⟨hw, hzw⟩ ⟨hv, hzv⟩) ▸ hyw),
      (hV 0).isOpen w hw, hyw⟩
  obtain ⟨u, hu, hsub⟩ := (hV 0).refines v hv
  rw [IsClopen.eq_univ ⟨hclosed, (hV 0).isOpen v hv⟩ ⟨x, hx⟩, univ_subset_iff] at hsub
  rwa [← hsub]

end TopologyByExample.HasFocalPoint

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiKSpaces
section _Consolidated_013

/-!
# Compact tests and separation

Closedness tests on compact Hausdorff subspaces can be compared with tests using maps
from arbitrary compact Hausdorff spaces by studying their images. In a locally Hausdorff
space one can instead restrict each map to small compact neighbourhoods in the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CompactTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A singleton restricts to a closed subset of each Hausdorff test. -/
theorem three_t1 [h : KThree X] : T1Space X where
  t1 x := h.out _ fun _ _ _ ↦ ((finite_singleton x).preimage Subtype.val_injective.injOn).isClosed

/-- A retraction sends the compact portion of a test that maps back into the test
onto its intersection with the retract. -/
theorem one_kc_closedRetracts [CompactlyCoherentSpace X] [KCSpace X] : ClosedRetracts X where
  out A f hf hfa hid := by
    apply (CompactlyCoherentSpace.isClosed_iff A).mpr
    intro K hk
    have hc := KCSpace.isClosed_of_isCompact _ hk
    have ht := (hk.inter_right (hc.preimage hf)).image hf
    have he : (Subtype.val : K → X) ⁻¹' A = Subtype.val ⁻¹' (f '' (K ∩ f ⁻¹' K)) := by
      ext x
      exact ⟨fun hx ↦ ⟨x, ⟨x.property, show f x ∈ K from (hid hx).symm ▸ x.property⟩, hid hx⟩,
        fun ⟨y, _, hy⟩ ↦ show x.val ∈ A from hy ▸ hfa y⟩
    rw [he]
    exact (KCSpace.isClosed_of_isCompact _ ht).preimage continuous_subtypeVal

/-- Two points have a common compact neighbourhood in which they can be separated. -/
theorem weak_k1h_t2 [WeaklyLocallyCompactSpace X] [h : KOneHausdorff X] : T2Space X := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  obtain ⟨A, ha, hax⟩ := exists_compact_mem_nhds x
  obtain ⟨B, hb, hby⟩ := exists_compact_mem_nhds y
  let K := A ∪ B
  have := h.out K (ha.union hb)
  have hx : K ∈ 𝓝 x := mem_of_superset hax subset_union_left
  have hy : K ∈ 𝓝 y := mem_of_superset hby subset_union_right
  let a : K := ⟨x, mem_of_mem_nhds hx⟩
  let b : K := ⟨y, mem_of_mem_nhds hy⟩
  have hd := (disjoint_map Subtype.val_injective).mpr
    (disjoint_nhds_nhds.mpr (show a ≠ b from fun he ↦ hxy (congrArg Subtype.val he)))
  rw [map_nhds_subtypeVal, map_nhds_subtypeVal] at hd
  exact (nhdsWithin_eq_nhds.mpr hx) ▸ (nhdsWithin_eq_nhds.mpr hy) ▸ hd

/-- Pull back a range along a test map by projecting the closed coincidence relation. -/
theorem two_k2h_cgwh [CompactlyGeneratedSpace X] [h : KTwoHausdorff X] :
    CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X := by
  refine ⟨inferInstance, ⟨?_⟩⟩
  intro K _ _ _ f hf
  apply CompactlyGeneratedSpace.isClosed'
  intro L _ _ _ g hg
  have hc := h.out (L × K) _ _ (hg.comp continuous_fst) (hf.comp continuous_snd)
  have he : g ⁻¹' range f = Prod.fst '' {z : L × K | g z.1 = f z.2} := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨(x, y), hy.symm, rfl⟩, fun ⟨⟨_, y⟩, he, rfl⟩ ↦
      ⟨y, Eq.symm he⟩⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

/-- A closed map from a compact Hausdorff space separates the fibres over distinct
points of its range when these fibres are closed. -/
theorem t2_range_of_weakHausdorff [WeakHausdorffSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → X} (hf : Continuous f) : T2Space (range f) where
  t2 x y hxy := by
    have : T1Space X := t1_of_weakHausdorff
    have hc : IsClosed (f ⁻¹' {x.val}) := isClosed_singleton.preimage hf
    have hd : IsClosed (f ⁻¹' {y.val}) := isClosed_singleton.preimage hf
    obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hc hd
      (disjoint_left.mpr fun _ hx hy ↦ hxy (Subtype.ext ((Eq.symm hx).trans hy)))
    have hcl := WeakHausdorffSpace.isClosedMap hf
    refine ⟨_, _, (hcl _ hu.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      (hcl _ hv.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      fun ⟨_, hk, he⟩ ↦ hk (hU he), fun ⟨_, hk, he⟩ ↦ hk (hV he), ?_⟩
    apply disjoint_left.mpr
    rintro ⟨_, k, rfl⟩ h₁ h₂
    exact disjoint_left.mp hdj (show k ∈ U from by_contra fun hn ↦ h₁ ⟨k, hn, rfl⟩)
      (by_contra fun hn ↦ h₂ ⟨k, hn, rfl⟩)

/-- In a CGWH space the compact Hausdorff test maps have Hausdorff images. -/
theorem cgwh_three (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KThree X where
  out A ha := by
    have := h.1
    have := h.2
    apply CompactlyGeneratedSpace.isClosed'
    intro K _ _ _ f hf
    exact (ha _ (isCompact_range hf) (t2_range_of_weakHausdorff hf)).preimage hf.rangeFactorization

/-- A compact set meets each closed Hausdorff test in a compact set. -/
theorem cgwh_kc (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KCSpace X where
  isClosed_of_isCompact A ha := by
    have := h.2
    apply (cgwh_three h).out
    intro K hk _
    have := isCompact_iff_compactSpace.mp hk
    have hc : IsClosed K := by
      simpa using WeakHausdorffSpace.isClosed_range (continuous_subtypeVal (p := (· ∈ K)))
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe]
    exact ha.inter_left hc

private theorem isClosed_preimage_of_local [h : LocallyHausdorffSpace X] {A : Set X}
    (ha : ∀ K : Set X, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → X) ⁻¹' A))
    {Y : Type*} [TopologicalSpace Y] [LocallyCompactSpace Y] {f : Y → X} (hf : Continuous f) :
    IsClosed (f ⁻¹' A) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨U, hu, ht⟩ := h.out (f y)
  obtain ⟨K, hyk, hku, hk⟩ := LocallyCompactSpace.local_compact_nhds y _
    (hf.continuousAt.preimage_mem_nhds hu)
  have hc := ha _ (hk.image hf) (IsEmbedding.inclusion (image_subset_iff.mpr hku)).t2Space
  let g : K → f '' K := fun z ↦ ⟨f z, mem_image_of_mem _ z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  let z : K := ⟨y, mem_of_mem_nhds hyk⟩
  rw [← nhdsWithin_eq_nhds.mpr hyk, ← show map Subtype.val (𝓝 z) = 𝓝[K] y from
    map_nhds_subtypeVal z, mem_map]
  exact (hc.preimage hg).isOpen_compl.mem_nhds hy

/-- Local compactness supplies compact neighbourhoods inside Hausdorff neighbourhoods. -/
theorem locallyHausdorff_three [LocallyHausdorffSpace X] [LocallyCompactSpace X] : KThree X :=
  ⟨fun _ ha ↦ isClosed_preimage_of_local ha continuous_id⟩

/-- Each point in a compact Hausdorff domain has a compact neighbourhood with Hausdorff image. -/
theorem locallyHausdorff_two_three [LocallyHausdorffSpace X] [CompactlyGeneratedSpace X] :
    KThree X where
  out _ ha := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦ isClosed_preimage_of_local ha hf

/-- Saturating the compact stages makes them cofinal even without separation axioms. -/
theorem omega_hemi_of_arbitrary (h : KOmega false X) : Hemicompact X := by
  obtain ⟨K, hm, hk, -, hu, ht⟩ := h.out
  refine ⟨fun n ↦ nhdsKer (K n), fun n ↦ (hk n).nhdsKer, fun A ha ↦ ?_⟩
  by_contra hn
  push Not at hn
  choose x hx hnot using fun n ↦ not_subset.mp (hn n)
  have hmiss {i n : ℕ} (hin : i ≤ n) {y : X} (hy : y ∈ K i) : y ∉ closure {x n} :=
    fun hc ↦ hnot n (mem_nhdsKer_iff_specializes.mpr
      ⟨y, hm hin hy, specializes_iff_mem_closure.mpr hc⟩)
  let F (m : ℕ) := ⋃ n ≥ m, closure {x n}
  have hcl (m : ℕ) : IsClosed (F m) := by
    apply ht
    intro i
    have he : (Subtype.val : K i → X) ⁻¹' F m =
        ⋃ n ∈ Set.Ico m i, (Subtype.val : K i → X) ⁻¹' closure {x n} := by
      ext y
      constructor
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp (show y.val ∈ F m from hy)
        exact mem_iUnion₂.mpr ⟨n, ⟨hn, lt_of_not_ge fun h ↦ hmiss h y.property hc⟩, hc⟩
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hy
        exact mem_iUnion₂.mpr ⟨n, hn.1, hc⟩
    rw [he]
    exact (Set.finite_Ico m i).isClosed_biUnion fun _ _ ↦
      isClosed_closure.preimage continuous_subtypeVal
  have hcov : A ⊆ ⋃ m, (F m)ᶜ := by
    intro y _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, K i from hu ▸ trivial)
    refine mem_iUnion.mpr ⟨i, fun hc ↦ ?_⟩
    obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hc
    exact hmiss hn hi hc
  have hmono : Monotone fun m ↦ (F m)ᶜ := by
    intro i j hij
    apply compl_subset_compl.mpr
    exact iUnion₂_subset fun n hn _ hy ↦ mem_iUnion₂.mpr ⟨n, hij.trans hn, hy⟩
  obtain ⟨m, hm⟩ := ha.elim_directed_cover _ (fun i ↦ (hcl i).isOpen_compl) hcov
    hmono.directed_le
  exact hm (hx m) (mem_iUnion₂.mpr ⟨m, le_rfl, subset_closure rfl⟩)

end TopologyByExample.CompactTests

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PiLimits
section _Consolidated_014

/-!
# Sequences, well-ordered nets and countable compactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequenceLimits

variable {X : Type*} [TopologicalSpace X]

private theorem cofinal {I : Type*} [LinearOrder I] [Nonempty I] {D : Set I}
    (hd : D.Countable) (h : ∀ i : I, ∃ d ∈ D, i ≤ d) :
    ∃ s : ℕ → I, Tendsto s atTop atTop := by
  obtain ⟨i, hi, -⟩ := h (Classical.arbitrary I)
  have : Nonempty D := ⟨⟨i, hi⟩⟩
  have := hd.to_subtype
  obtain ⟨s, hs⟩ := exists_seq_tendsto (atTop : Filter D)
  refine ⟨fun n ↦ s n, tendsto_atTop.2 fun j ↦ ?_⟩
  obtain ⟨d, hd, hj⟩ := h j
  exact (hs.eventually (eventually_ge_atTop (⟨d, hd⟩ : D))).mono fun _ h ↦ hj.trans h

/-- Countable neighbourhoods reduce well-ordered convergence to sequences. -/
theorem sequential [LocallyCountableSpace X] [RadialMore.Pseudo X] : SequentialSpace X := by
  constructor
  intro A ha
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨b, hb⟩ := eventually_atTop.1 (ht hu)
  obtain ⟨s, ht'⟩ := cofinal (hc.preimage (Subtype.val_injective (p := (· ∈ S))))
    fun i ↦ ⟨max b i, hb _ (le_max_left _ _), le_max_right _ _⟩
  exact ha (fun n ↦ hs (s n).property) (ht.comp ht')

/-- Sequential discreteness rules out escaping a countable union of closed sets. -/
theorem pspace [SequentiallyDiscreteSpace X] [RadialMore.Pseudo X] : PSpace X := by
  constructor
  intro A ha
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  apply isClosed_compl_iff.mp
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht hx
  choose b hb using fun n ↦ eventually_atTop.1
    (ht ((hu n).mem_nhds (mem_iInter.mp hx n)))
  have hc (i : S) : ∃ d ∈ range b, i ≤ d := by
    by_contra! h
    exact hs i.property (mem_iInter.mpr fun n ↦ hb n i (h _ (mem_range_self n)).le)
  obtain ⟨s, ht'⟩ := cofinal (countable_range b) hc
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (ht.comp ht')).exists
  change (s n).val = x at hn
  exact hs (s n).property (hn.symm ▸ hx)

/-- Intersect a countably compact set with a convergent sequence and its limit. -/
theorem stronglyKC [SequentialSpace X] [UniqueSequentialLimitsSpace X] : StronglyKCSpace X := by
  have := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace (X := X)
  constructor
  intro A ha
  refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
  have hc : (A ∩ insert x (range u)).Countable :=
    ((countable_range u).insert x).mono inter_subset_right
  have hk := KCSpace.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hcc : IsCountablyCompact (A ∩ insert x (range u)) := by
    refine IsCountablyCompact.of_seq_clusterPt fun v hv ↦ ?_
    obtain ⟨a, ha, hp⟩ := ha.seq_clusterPt v (hv.mono fun _ h ↦ h.1)
    exact ⟨a, ⟨ha, hk.mem_of_mapClusterPt hp (hv.mono fun _ h ↦ h.2)⟩, hp⟩
  have hc' := KCSpace.isClosed_of_isCompact _ (hc.isLindelof.isCompact hcc)
  exact (hc'.mem_of_tendsto ht (.of_forall fun n ↦
    ⟨hu n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

/-- Histories in a countable dense subset suffice to produce a local base. -/
theorem first [WSpace X] [RegularSpace X] [SeparableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let B (p : Σ n : ℕ, Fin n → D) := interior (U p.1 (Subtype.val ∘ p.2))
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  constructor
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (interior_mem_nhds.mpr (hu _ _)) hp⟩
  obtain ⟨F, hf, hf', hs⟩ := exists_mem_nhds_isClosed_subset hv
  by_contra! h
  have he (n : ℕ) (t : Fin n → D) : {y : D | y.val ∈ B ⟨n, t⟩ ∧ y.val ∉ F}.Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (h ⟨n, t⟩ trivial)
    obtain ⟨z, hz, hD⟩ := hd.inter_open_nonempty (B ⟨n, t⟩ ∩ Fᶜ)
      (isOpen_interior.inter hf'.isOpen_compl) ⟨y, hy, fun h ↦ hy' (hs h)⟩
    exact ⟨⟨z, hD⟩, hz⟩
  obtain ⟨s, hplay⟩ := WSpace.play _ he
  have ht := hw (Subtype.val ∘ s) fun n ↦ interior_subset (hplay n).1
  obtain ⟨n, hn⟩ := (ht.eventually hf).exists
  exact (hplay n).2 hn

end TopologyByExample.SequenceLimits

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PiMenger
section _Consolidated_015

/-!
# Menger strategies and compact exhaustions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE CompactTests

variable {X : Type*} [TopologicalSpace X]

private theorem compact_blocks {x : X} {U D : ℕ → Set X} (hu : (𝓝 x).HasAntitoneBasis U)
    (hd : ∀ n, D n ⊆ U n) (hf : ∀ n, (D n).Finite) : IsCompact (insert x (⋃ n, D n)) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hw hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨N, hN⟩ := hu.mem_iff.mp ((hw i).mem_nhds hi)
  have he : (⋃ n ∈ Iio N, D n).Finite := (finite_Iio N).biUnion fun n _ ↦ hf n
  obtain ⟨s, hs⟩ := he.isCompact.elim_finite_subcover W hw
    (fun y hy ↦ hc (.inr (iUnion₂_subset (fun n _ ↦ subset_iUnion D n) hy)))
  refine ⟨insert i s, fun y hy ↦ mem_iUnion₂.mpr ?_⟩
  rcases hy with rfl | hy
  · exact ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact ⟨j, Finset.mem_insert_of_mem hj, hy⟩
  · exact ⟨i, Finset.mem_insert_self _ _, hN (hu.antitone h (hd n hn))⟩

/-- The omitted points in finite selections from co-singleton covers force compact
neighbourhoods at every point of a first-countable T₁ k-Menger space. -/
theorem hemi_of_first_kMenger [T1Space X] [FirstCountableTopology X]
    (h : Wins .compact .fin .sequence X) : Hemicompact X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h)
  suffices WeaklyLocallyCompactSpace X by
    have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
    exact weak_sigma_hemi
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  let V (n : ℕ) := (fun y ↦ ({y} : Set X)ᶜ) '' U n
  have hv (n : ℕ) : Legal .compact (V n) := by
    refine ⟨⟨_, mem_image_of_mem _ (mem_of_mem_nhds (hu.mem n))⟩, ?_, ?_, ?_⟩
    · rintro _ ⟨y, -, rfl⟩
      exact isClosed_singleton.isOpen_compl
    · rintro _ ⟨y, -, he⟩
      change ({y} : Set X)ᶜ = univ at he
      exact (show y ∈ ({y} : Set X)ᶜ by rw [he]; trivial) rfl
    · intro K hk
      obtain ⟨y, hy, hy'⟩ := not_subset.mp
        (show ¬ U n ⊆ K from fun hs ↦ hn K hk (mem_of_superset (hu.mem n) hs))
      exact ⟨_, mem_image_of_mem _ hy, fun z hz he ↦ hy' ((show z = y from he) ▸ hz)⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw V hv
  have : Nonempty X := ⟨x⟩
  choose! y hy he using fun n w (hw : w ∈ F V n) ↦
    show ∃ y ∈ U n, ({y} : Set X)ᶜ = w from (hf n).1 hw
  have hk := compact_blocks (D := fun n ↦ y n '' F V n) hu
    (fun n ↦ image_subset_iff.mpr fun w hw ↦ hy n w hw)
    (fun n ↦ (show (F V n).Finite from (hf n).2).image _)
  obtain ⟨w, hw, hsub⟩ := hc _ hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  have hyw := hsub (.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem (y n) hn⟩))
  have hmiss : y n w ∈ ({y n w} : Set X)ᶜ := (he n w hn).symm ▸ hyw
  exact hmiss rfl

/-- A regular Markov k-Menger space has a cofinal sequence of compact sets. -/
theorem hemi_of_regular_markovK [RegularSpace X] (h : Wins .compact .fin .current X) :
    Hemicompact X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ univ, fun _ ↦ isCompact_univ, fun A _ ↦ ⟨0, subset_univ A⟩⟩
  obtain ⟨F, he, hw⟩ := h.out
  let R (n : ℕ) := {x : X | ∀ U, Legal .compact U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have hr (n : ℕ) (U : Set (Set X)) (hu : Legal .point U) :
      ∃ V ⊆ U, V.Finite ∧ R n ⊆ ⋃₀ V := by
    by_cases e : univ ∈ unions U
    · obtain ⟨V, hv, hf, hc⟩ := e
      exact ⟨V, hv, hf, hc.symm ▸ subset_univ _⟩
    have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu e
    obtain ⟨hs, hf⟩ := (hw (fun _ ↦ unions U) (fun _ ↦ hl)).1 n
    obtain ⟨V, hv, hf, hc⟩ := flatten_finite hs hf
    exact ⟨V, hv, hf, fun _ hx ↦ hc (hx _ hl)⟩
  choose! V hv hf hc using hr
  let G (n : ℕ) (p : ℕ → Set (Set X)) (m : ℕ) := V n (p m)
  refine ⟨fun n ↦ kset (G n) (fun _ ↦ ∅) 0, fun n ↦ isCompact_kset hX
    (fun p hp m ↦ ⟨hv n _ (hp m), hf n _ (hp m)⟩) (by simp), ?_⟩
  intro K hk
  have hex : ∃ n, K ⊆ R n := by
    by_contra! hn
    have hmiss (n : ℕ) : ∃ U, Legal .compact U ∧ ¬ K ⊆ ⋃₀ F (fun _ ↦ U) n := by
      by_contra! h'
      exact hn n fun _ hx U hu ↦ h' U hu hx
    choose U hu hbad using hmiss
    obtain ⟨u, hu', hs⟩ := (hw U hu).2 K hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
    rw [he U (fun _ ↦ U n) n (by rintro i (rfl : i = n); rfl)] at hn
    exact hbad n fun _ hx ↦ ⟨u, hn, hs hx⟩
  obtain ⟨n, hn⟩ := hex
  refine ⟨n, fun x hx ↦ mem_iInter.mpr fun U ↦ subset_closure ?_⟩
  simpa only [resp, G, extend_of_le le_rfl] using hc n _ U.property (hn hx)

variable [SecondCountableTopology X] [Nonempty X]

private theorem basic_refinement {U : Set (Set X)} (hu : Legal .point U) :
    ∃ V ⊆ countableBasis X, Legal .point V ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  let V := {v ∈ countableBasis X | ∃ u ∈ U, v ⊆ u}
  have h (x : X) : ∃ v ∈ V, x ∈ v := by
    obtain ⟨u, hu', hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    obtain ⟨v, hv, hxv, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (hx rfl) (hu.2.1 _ hu')
    exact ⟨v, ⟨hv, u, hu', hs⟩, hxv⟩
  obtain ⟨v, hv, -⟩ := h (Classical.arbitrary X)
  refine ⟨V, fun _ hw ↦ hw.1, ⟨⟨v, hv⟩, fun _ hw ↦ (isBasis_countableBasis X).isOpen hw.1,
    fun he ↦ (he rfl).elim, ?_⟩, fun _ hw ↦ hw.2⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hx⟩ := h x
  exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

omit [Nonempty X] in
/-- A tree of basic covers with one branch for each possible sequence of responses
reduces a winning strategy to a Markov strategy in a second-countable space. -/
theorem markov_of_second_strategic (h : Wins .point .fin .history X) :
    Wins .point .fin .current X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · exact markov_of_countable.finite
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  let D := {U : Set (Set X) // Legal .point U ∧ U ⊆ countableBasis X}
  have : Nonempty D := by
    obtain ⟨V, hv, hl, -⟩ := basic_refinement
      (legal_range hX (fun _ ↦ isOpen_univ) (fun x ↦ mem_univ x))
    exact ⟨⟨V, hl, hv⟩⟩
  let w (p : ℕ → Set (Set X)) (n : ℕ) (u : D) := F (extend p n u.val) n
  have hsel (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) (u : D) :
      w p n u ⊆ u.val ∧ (w p n u).Finite := by
    obtain ⟨hs, hf⟩ := (hw _ (extend_legal hp u.property.1)).1 n
    exact ⟨by simpa only [w, extend_of_le le_rfl] using hs, hf⟩
  have hrep (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) :
      ∃ e : ℕ → D, ∀ u : D, ∃ k, w p n (e k) = w p n u := by
    have hc : (range (w p n)).Countable := by
      apply (countable_ofPred_finite_subset (countable_countableBasis X)).mono
      rintro _ ⟨u, rfl⟩
      exact ⟨(hsel p n hp u).2, (hsel p n hp u).1.trans u.property.2⟩
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
    choose! a ha using fun k (hk : f k ∈ range (w p n)) ↦ show ∃ u, w p n u = f k from hk
    refine ⟨a, fun u ↦ ?_⟩
    obtain ⟨k, hk⟩ := hf (mem_range_self u)
    exact ⟨k, (ha k ⟨u, hk.symm⟩).trans hk⟩
  choose! e he using hrep
  let c (p : ℕ → Set (Set X)) (n k : ℕ) := (e p n k).val
  have hl : ∀ p n k, (∀ i < n, Legal .point (p i)) → Legal .point (c p n k) :=
    fun p n k _ ↦ (e p n k).property.1
  let R (s : List ℕ) := {x | ∀ u : D, x ∈ ⋃₀ w (node c s) s.length u}
  have hc (x : X) : ∃ s, x ∈ R s := by
    by_contra! hx
    have hk (s : List ℕ) : ∃ k,
        x ∉ resp F (node c s) s.length (c (node c s) s.length k) := by
      obtain ⟨u, hu⟩ := not_forall.mp (hx s)
      obtain ⟨k, hku⟩ := he _ _ (node_legal hl s) u
      refine ⟨k, ?_⟩
      change x ∉ ⋃₀ w (node c s) s.length (e (node c s) s.length k)
      rwa [hku]
    choose g hg using hk
    obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hl)).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [response_play hF', play_def (c := c) (g := g) (n := n)] at hn
    have := hg (path g n)
    rw [length_path] at this
    exact this ⟨u, hn, hxu rfl⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  suffices SigmaRelative X from markov_of_sigmaRelative
  refine ⟨fun n ↦ R (a n), eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hc x
    obtain ⟨n, rfl⟩ := ha s
    exact mem_iUnion.mpr ⟨n, hs⟩
  · obtain ⟨V, hv, hlv, hr⟩ := basic_refinement hu
    let d : D := ⟨V, hlv, hv⟩
    choose! b hb hsub using hr
    obtain ⟨hs, hf⟩ := hsel _ _ (node_legal hl (a n)) d
    refine ⟨_, image_subset_iff.mpr (fun v h ↦ hb v (hs h)), hf.image b, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := hx d
    exact ⟨_, mem_image_of_mem b hv, hsub v (hs hv) hxv⟩

end TopologyByExample.CoverGames

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PiMonotoneShrink
section _Consolidated_016

/-!
# Shrinking open covers of monotonically normal spaces

We induct on the cardinality of the cover. Closed supports of unbounded
ranks are handled first. The remaining points are covered using the
bounded-cut refinement theorem on a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem infinite_cover [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let r (x : X) := wf.min {i | x ∈ U i} (hc x)
  have hm (x : X) : x ∈ U (r x) := wf.min_mem {i | x ∈ U i} (hc x)
  obtain ⟨m, hmo, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let W (x : X) : ℕ → Set X := Nat.rec (U (r x)) fun _ G ↦ m x G ∩ G
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := by
    induction n with
    | zero => exact ⟨ho _, hm _⟩
    | succ n h =>
      have e := hmo _ _ h.1 h.2
      exact ⟨e.1.inter h.1, e.2, h.2⟩
  have ha (x : X) : Antitone (W x) := antitone_nat_of_succ_le fun _ ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wf.not_lt_min _ (show r x ∈ {i | y ∈ U i} from h))
  have hcross (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k + 1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross _ _ (hw y n).1 (hw y n).2 _ _ (hw z k).1 (hw z k).2 ⟨x, hy.1, hz.1⟩
  have hcl (x : X) : closure (W x 1) ⊆ U (r x) := by
    intro y hy
    by_cases h : y = x
    · exact h.symm ▸ hm x
    have e := hmo y _ (isClosed_singleton (X := X) (x := x)).isOpen_compl h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ e.1 e.2
    exact (cross _ _ (ho _) (hm x) _ _ isClosed_singleton.isOpen_compl h
      ⟨z, hz'.1, hz⟩).resolve_left (fun hn ↦ hn rfl)
  have step (j : ℕ) (f : RankAt (ι := ι) W j) : ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i := by
    let Y (x : X) (n : ℕ) := W x (j + n)
    have yo (x : X) (n : ℕ) : IsOpen (Y x n) ∧ x ∈ Y x n := hw x _
    have ya (x : X) : Antitone (Y x) := fun _ _ h ↦ ha x (Nat.add_le_add_left h _)
    have yc (x y z : X) (n k : ℕ) (hy : x ∈ Y y (n + 1)) (hz : x ∈ Y z (k + 1)) :
        y ∈ Y z k ∨ z ∈ Y y n := hcross x y z (j + n) (j + k) hy hz
    have hs := select_support Y f.val r U he yo ya f.property yc
      (fun x ↦ ha x (Nat.zero_le _)) (fun x ↦ (closure_mono
        (ha x (by omega : 1 ≤ j + 1))).trans (hcl x)) ih
    obtain ⟨F, hF, hb⟩ := close_supports Y f.val U yo ya f.property yc hs
    refine ⟨⟨F, hF⟩, fun x ↦ ?_⟩
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨j + n, i, hi⟩
  obtain ⟨F, R, hR, hcov, hb⟩ := residual U ho W r ha hcross hr step
  obtain ⟨G, hg⟩ := shrink_remainder U ho he ih W r ha hcross hr hw hm R hR hb
  let T : ℕ → Pieces U := fun n ↦ Nat.casesOn n G F
  apply shrink_countable U ho (fun n ↦ (T n).val) (fun n i ↦ ((T n).property i).1)
    (fun n i ↦ ((T n).property i).2)
  intro x
  by_cases h : x ∈ R
  · exact ⟨0, hg x h⟩
  obtain ⟨n, i, hi⟩ := hcov x h
  exact ⟨n + 1, i, hi⟩

private theorem indexed (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ V i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  suffices aux : ∀ κ : Cardinal.{u}, ∀ I : Type u, #I = κ → ∀ A : I → Set X,
      (∀ i, IsOpen (A i)) → (∀ x, ∃ i, x ∈ A i) →
      ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ A i) ∧ ∀ x, ∃ i, x ∈ V i from
    aux _ _ rfl U ho hc
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro I he A ha hcov
    subst κ
    cases finite_or_infinite I with
    | inl hfin =>
      obtain ⟨V, hv, hvo, hvs⟩ := exists_iUnion_eq_closure_subset ha
        (locallyFinite_of_finite A).point_finite (iUnion_eq_univ_iff.mpr hcov)
      exact ⟨V, fun i ↦ ⟨hvo i, hvs i⟩, iUnion_eq_univ_iff.mp hv⟩
    | inr hinf =>
      obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt I
      apply infinite_cover A ha hcov he
      intro J hJ C hC h
      rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, empty_subset _⟩, fun _ h ↦ h.elim⟩
      obtain ⟨j, hj, _⟩ := h x hx
      have h' (y : X) : ∃ i : J, y ∈ A i ∪ Cᶜ := by
        by_cases hy : y ∈ C
        · obtain ⟨i, hi, hi'⟩ := h y hy
          exact ⟨⟨i, hi⟩, .inl hi'⟩
        exact ⟨⟨j, hj⟩, .inr hy⟩
      obtain ⟨V, hv, hvc⟩ := ih _ hJ J rfl (fun i ↦ A i ∪ Cᶜ)
        (fun i ↦ (ha _).union hC.isOpen_compl) h'
      refine ⟨fun i ↦ if hi : i ∈ J then C ∩ closure (V ⟨i, hi⟩) else ∅, fun i ↦ ?_, ?_⟩
      · dsimp only
        split
        · exact ⟨hC.inter isClosed_closure, fun y hy ↦
            ((hv _).2 hy.2).resolve_right (fun hn ↦ hn hy.1)⟩
        exact ⟨isClosed_empty, empty_subset _⟩
      intro y hy
      obtain ⟨i, hi⟩ := hvc y
      exact ⟨i, by simp only [dite_eq_left i.property]; exact ⟨hy, subset_closure hi⟩⟩

/-- Every monotonically normal space has the shrinking property. -/
theorem shrinking : ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hv, hcov⟩ := indexed (fun i : U ↦ i.val) (fun i ↦ ho _ i.property)
    (fun x ↦ by
      obtain ⟨u, hu, h⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, h⟩)
  refine ⟨fun u ↦ if h : u ∈ U then V ⟨u, h⟩ else ∅, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [dite_eq_left hu]
    exact hv _
  obtain ⟨i, hi⟩ := hcov x
  exact ⟨i, i.property, by simp only [dite_eq_left i.property]; exact hi⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.PiOrderTree
section _Consolidated_017

/-!
# Ordering an ultraparacompact metrizable space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OrderedPartition

universe u

private def Jumps (Y : Type u) [LinearOrder Y] : Prop :=
  (∀ y z : Y, z < y → ∃ p < y, ∀ w < y, w ≤ p) ∧
  (∀ y z : Y, y < z → ∃ p > y, ∀ w > y, p ≤ w)

private theorem jumpsDiscrete (Y : Type u) [LinearOrder Y] [TopologicalSpace Y]
    [OrderTopology Y] [DiscreteTopology Y] : Jumps Y := by
  constructor
  · intro y z hzy
    obtain ⟨p, hp, hs⟩ := exists_Ioc_subset_of_mem_nhds
      ((isOpen_discrete {y}).mem_nhds rfl) ⟨z, hzy⟩
    exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne (hs ⟨h, hw.le⟩)⟩
  intro y z hyz
  obtain ⟨p, hp, hs⟩ := (nhdsGE_basis_of_exists_gt ⟨z, hyz⟩).mem_iff.mp
    (nhdsWithin_le_nhds ((isOpen_discrete {y}).mem_nhds rfl))
  exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne' (hs ⟨hw.le, h⟩)⟩

private theorem pullJumps {Y Z : Type u} [LinearOrder Y] [LinearOrder Z]
    (e : Y ≃o Z) (h : Jumps Z) : Jumps Y := by
  constructor
  · intro y z hz
    obtain ⟨p, hp, hh⟩ := h.1 _ _ (e.strictMono hz)
    exact ⟨e.symm p, e.symm_apply_lt.mpr hp,
      fun w hw ↦ e.le_symm_apply.mpr (hh _ (e.strictMono hw))⟩
  intro y z hz
  obtain ⟨p, hp, hh⟩ := h.2 _ _ (e.strictMono hz)
  exact ⟨e.symm p, e.lt_symm_apply.mpr hp,
    fun w hw ↦ e.symm_apply_le.mpr (hh _ (e.strictMono hw))⟩

private theorem transport {Y Z : Type u} [LinearOrder Z] (e : Y ≃ Z)
    (hj : Jumps Z) (a b : Z) (ha : ∀ z, a ≤ z) (hb : ∀ z, z ≤ b) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  let := LinearOrder.lift' e e.injective
  let g : Y ≃o Z := { toEquiv := e, map_rel_iff' := Iff.rfl }
  exact ⟨inferInstance, pullJumps g hj,
    ⟨g.symm a, fun i ↦ g.symm_apply_le.mpr (ha _)⟩,
    ⟨g.symm b, fun i ↦ g.le_symm_apply.mpr (hb _)⟩⟩

private theorem existsAlphabet (Y : Type u) [Nonempty Y] :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  obtain ⟨o, -⟩ := exists_wellFoundedLT Y
  cases finite_or_infinite Y with
  | inl hf =>
    let := Preorder.topology Y
    have : OrderTopology Y := ⟨rfl⟩
    exact ⟨o, jumpsDiscrete Y, Finite.exists_min id, Finite.exists_max id⟩
  | inr hi =>
    let A := WithBot (WithTop Y)
    let B := A ×ₗ ULift.{u} ℤ
    let l : B := toLex (⊥, ULift.up 0)
    let r : B := toLex (⊤, ULift.up 0)
    let f (y : Y) : Icc l r := ⟨toLex ((↑(↑y : WithTop Y) : A), ULift.up 0),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.bot_lt_coe _)),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top y)))⟩
    have he : #Y = #(Icc l r) := by
      apply le_antisymm
      · exact mk_le_of_injective (f := f) fun x y h ↦
          WithTop.coe_injective (WithBot.coe_injective
            (congrArg (fun z : Icc l r ↦ (ofLex z.val).1) h))
      refine (mk_le_of_injective (Subtype.val_injective (p := (· ∈ Icc l r)))).trans ?_
      change #(Option (Option Y) × ULift.{u} ℤ) ≤ #Y
      have hY := aleph0_le_mk Y
      rw [mk_prod, lift_id, lift_id, mk_option, mk_option, add_one_eq hY, add_one_eq hY,
        mk_uLift, mk_int, lift_aleph0, mul_eq_left hY hY aleph0_ne_zero]
    obtain ⟨e⟩ := Cardinal.eq.mp he
    have hj : Jumps (Icc l r) := by
      let := Preorder.topology B
      have : OrderTopology B := ⟨rfl⟩
      have : DiscreteTopology B := prodLex_uLiftInt_discrete
      exact jumpsDiscrete _
    have hlr : l ≤ r := (f (Classical.arbitrary Y)).property.1.trans
      (f (Classical.arbitrary Y)).property.2
    exact transport e hj ⟨l, left_mem_Icc.mpr hlr⟩ ⟨r, right_mem_Icc.mpr hlr⟩
      (fun i ↦ i.property.1) (fun i ↦ i.property.2)

private theorem prescribed (Y : Type u) (a b : Y) (hab : a = b → Subsingleton Y) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∀ i, a ≤ i) ∧ ∀ i, i ≤ b := by
  classical
  have : Nonempty Y := ⟨a⟩
  obtain ⟨o, hj, ⟨p, hp⟩, ⟨q, hq⟩⟩ := existsAlphabet Y
  let e := Equiv.swap a p
  let f := e.trans (Equiv.swap (e b) q)
  have hfb : f b = q := Equiv.swap_apply_left _ _
  have hfa : f a = p := by
    by_cases h : a = b
    · exact (hab h).elim _ _
    have hpa : e a = p := Equiv.swap_apply_left _ _
    have hne : p ≠ q := fun he ↦ h ((le_antisymm ((hq _).trans (he ▸ hp b))
      ((hq _).trans (he ▸ hp a))))
    exact (congrArg (Equiv.swap (e b) q) hpa).trans
      (Equiv.swap_apply_of_ne_of_ne (hpa ▸ (e.injective.ne h)) hne)
  let o' := LinearOrder.lift' f f.injective
  refine ⟨o', @pullJumps Y Y o' o { toEquiv := f, map_rel_iff' := Iff.rfl } hj, ?_, ?_⟩
  · exact fun i ↦ show @LE.le Y o.toLE (f a) (f i) from hfa.symm ▸ hp _
  exact fun i ↦ show @LE.le Y o.toLE (f i) (f b) from hfb.symm ▸ hq _

variable {X : Type u} [MetricSpace X]

private structure Layer (A : Set X) where
  I : Type u
  order : LinearOrder I
  cell : I → Set X
  inside : ∀ i, cell i ⊆ A
  cover : ∀ x ∈ A, ∃ i, x ∈ cell i
  uniq : ∀ {i j x}, x ∈ cell i → x ∈ cell j → i = j
  opened : ∀ i, IsOpen (cell i)
  l : I → X
  r : I → X
  left : ∀ i, l i ∈ cell i
  right : ∀ i, r i ∈ cell i
  diff : ∀ i, l i = r i → (cell i).Subsingleton

attribute [local instance] Layer.order

omit [MetricSpace X] in
private theorem marks {S : Set X} (hs : S.Nonempty) (p q : X)
    (he : p = q → S.Subsingleton) :
    ∃ a ∈ S, ∃ b ∈ S, (a = b → S.Subsingleton) ∧ (p ∈ S → a = p) ∧ (q ∈ S → b = q) := by
  by_cases ht : S.Subsingleton
  · obtain ⟨a, ha⟩ := hs
    exact ⟨a, ha, a, ha, fun _ ↦ ht, fun h ↦ ht ha h, fun h ↦ ht ha h⟩
  have hn := not_subsingleton_iff.mp ht
  by_cases hp : p ∈ S
  · by_cases hq : q ∈ S
    · exact ⟨p, hp, q, hq, he, fun _ ↦ rfl, fun _ ↦ rfl⟩
    obtain ⟨b, hb, hne⟩ := hn.exists_ne p
    exact ⟨p, hp, b, hb, fun h ↦ (hne h.symm).elim, fun _ ↦ rfl, fun h ↦ (hq h).elim⟩
  obtain ⟨b, hb⟩ := hs
  by_cases hq : q ∈ S
  · obtain ⟨a, ha, hne⟩ := hn.exists_ne q
    exact ⟨a, ha, q, hq, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun _ ↦ rfl⟩
  obtain ⟨a, ha, hne⟩ := hn.exists_ne b
  exact ⟨a, ha, b, hb, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun h ↦ (hq h).elim⟩

private def Fine {A : Set X} (L : Layer A) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ L.cell i, ∀ y ∈ L.cell i, dist x y < ε

private theorem subdivide [h : UltraparacompactSpace X] {A : Set X} (ha : IsOpen A)
    (p q : X) (hp : p ∈ A) (hq : q ∈ A) (hd : p = q → A.Subsingleton)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ L : Layer A, Fine L ε ∧ Jumps L.I ∧ (∃ a, L.l a = p ∧ ∀ i, a ≤ i) ∧
      ∃ b, L.r b = q ∧ ∀ i, i ≤ b := by
  let U := {W : Set X | IsOpen W ∧ (∀ x ∈ W, ∀ y ∈ W, dist x y < ε) ∧
    (p ∈ W → q ∈ W → p = q)}
  have hu : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let B := Metric.ball x (ε / 2)
    have hx : x ∈ B := Metric.mem_ball_self (half_pos hε)
    have hs : ∀ y ∈ B, ∀ z ∈ B, dist y z < ε := by
      intro y hy z hz
      exact (dist_triangle_right y z x).trans_lt (by
        linarith [Metric.mem_ball.mp hy, Metric.mem_ball.mp hz])
    by_cases hxp : x = p
    · by_cases hpq : p = q
      · exact mem_sUnion.mpr ⟨B, ⟨Metric.isOpen_ball, hs, fun _ _ ↦ hpq⟩, hx⟩
      exact mem_sUnion.mpr ⟨B ∩ {q}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
        fun y hy z hz ↦ hs y hy.1 z hz.1, fun _ h ↦ (h.2 rfl).elim⟩, hx, hxp ▸ hpq⟩
    exact mem_sUnion.mpr ⟨B ∩ {p}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
      fun y hy z hz ↦ hs y hy.1 z hz.1, fun h ↦ (h.2 rfl).elim⟩, hx, hxp⟩
  obtain ⟨V, hv, hv'⟩ := h.refineCover U (fun _ h ↦ h.1) hu
  let I := {W : Set X | W ∈ V 0 ∧ (A ∩ W).Nonempty}
  let C (i : I) := A ∩ i.val
  have cover (x : X) (hx : x ∈ A) : ∃ i : I, x ∈ C i := by
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp ((hv 0).cover.symm ▸ mem_univ x : x ∈ ⋃₀ V 0)
    exact ⟨⟨W, hw, x, hx, hxw⟩, hx, hxw⟩
  have uniq {i j : I} {x : X} (hi : x ∈ C i) (hj : x ∈ C j) : i = j :=
    Subtype.ext (hv' x ⟨i.property.1, hi.2⟩ ⟨j.property.1, hj.2⟩)
  obtain ⟨a, hpa⟩ := cover p hp
  obtain ⟨b, hqb⟩ := cover q hq
  have he : a = b → Subsingleton I := by
    intro hab
    obtain ⟨W, hw, hsub⟩ := (hv 0).refines a.val a.property.1
    have hA := hd (hw.2.2 (hsub hpa.2) (hsub (show q ∈ C a from hab.symm ▸ hqb).2))
    have eq (i : I) : i = a := by
      obtain ⟨x, hx⟩ := i.property.2
      exact uniq (show p ∈ C i from hA hx.1 hp ▸ hx) hpa
    exact ⟨fun i j ↦ (eq i).trans (eq j).symm⟩
  obtain ⟨o, hj, hl, hr⟩ := prescribed I a b he
  choose l hleft r hright hdiff hl' hr' using fun i : I ↦
    marks i.property.2 p q (fun h _ h₁ _ h₂ ↦ hd h h₁.1 h₂.1)
  let L : Layer A := ⟨I, o, C, fun _ ↦ inter_subset_left, cover, uniq,
    fun i ↦ ha.inter ((hv 0).isOpen i.val i.property.1), l, r, hleft, hright, hdiff⟩
  refine ⟨L, ?_, hj, ⟨a, hl' a hpa, hl⟩, b, hr' b hqb, hr⟩
  intro i x hx y hy
  obtain ⟨W, hw, hsub⟩ := (hv 0).refines i.val i.property.1
  exact hw.2.1 x (hsub hx.2) y (hsub hy.2)

private theorem openPiece {Y J : Type u} [LinearOrder Y] [LinearOrder J]
    (A : Set Y) (C : J → Set Y) (l r : J → Y) (hj : Jumps J)
    (hA : @IsOpen Y (Preorder.topology Y) A) (hsub : ∀ i, C i ⊆ A)
    (hcov : ∀ x ∈ A, ∃ i, x ∈ C i) (hl : ∀ i, l i ∈ C i) (hr : ∀ i, r i ∈ C i)
    (hord : ∀ i j : J, i < j → ∀ x ∈ C i, ∀ y ∈ C j, x < y)
    (hb : ∀ i, ∀ x ∈ C i, l i ≤ x ∧ x ≤ r i) (i : J) :
    @IsOpen Y (Preorder.topology Y) (C i) := by
  let := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  have left : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j < i, Disjoint V (C j) := by
    by_cases h : ∃ j, j < i
    · obtain ⟨j, hji⟩ := h
      obtain ⟨p, hp, hmax⟩ := hj.1 i j hji
      refine ⟨Ioi (r p), isOpen_Ioi, fun x hx ↦ hord p i hp _ (hr p) _ hx,
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmax k hk).eq_or_lt with rfl | hkp
      · exact hx.not_ge (hb _ x hxc).2
      exact hx.not_ge (hord k p hkp x hxc _ (hr p)).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  have right : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j > i, Disjoint V (C j) := by
    by_cases h : ∃ j, i < j
    · obtain ⟨j, hij⟩ := h
      obtain ⟨p, hp, hmin⟩ := hj.2 i j hij
      refine ⟨Iio (l p), isOpen_Iio, fun x hx ↦ hord i p hp _ hx _ (hl p),
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmin k hk).eq_or_lt with rfl | hpk
      · exact hx.not_ge (hb _ x hxc).1
      exact hx.not_ge (hord p k hpk _ (hl p) x hxc).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨L, ho, hs, hd⟩ := left
  obtain ⟨R, ho', hs', hd'⟩ := right
  have he : C i = A ∩ L ∩ R := by
    refine Subset.antisymm (subset_inter (subset_inter (hsub i) hs) hs') ?_
    rintro x ⟨⟨ha, hl⟩, hr⟩
    obtain ⟨j, hx⟩ := hcov x ha
    rcases lt_trichotomy j i with h | rfl | h
    · exact (disjoint_left.mp (hd j h) hl hx).elim
    · exact hx
    exact (disjoint_left.mp (hd' j h) hr hx).elim
  rw [he]
  exact (hA.inter ho).inter ho'

private abbrev Stage (X : Type u) [MetricSpace X] := Layer (univ : Set X)

private def Before (A : Stage X) (x y : X) := ∃ i j : A.I, i < j ∧ x ∈ A.cell i ∧ y ∈ A.cell j

private def Low (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x = A.l i ∧ y ∈ A.cell i

private def High (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x ∈ A.cell i ∧ y = A.r i

private def Visible (A : Stage X) [LinearOrder X] :=
  ∀ i, @IsOpen X (Preorder.topology X) (A.cell i)

private def Respects (A : Stage X) [LinearOrder X] :=
  (∀ x y, Before A x y → x < y) ∧ ∀ i, ∀ x ∈ A.cell i, A.l i ≤ x ∧ x ≤ A.r i

private structure Refines (A B : Stage X) : Prop where
  before : ∀ x y, Before A x y → Before B x y
  low : ∀ x y, Low A x y → Low B x y
  high : ∀ x y, High A x y → High B x y
  visible : ∀ [LinearOrder X], Respects B → Visible A → Visible B

private theorem step [UltraparacompactSpace X] (A : Stage X) (ε : ℝ) (hε : 0 < ε) :
    ∃ B : Stage X, Refines A B ∧ Fine B ε := by
  choose C hf hj ha hb using fun i : A.I ↦
    subdivide (A.opened i) _ _ (A.left i) (A.right i) (A.diff i) hε
  let J := Σₗ i : A.I, (C i).I
  let B : Stage X :=
    { I := J
      order := inferInstance
      cell := fun j ↦ (C (ofLex j).1).cell (ofLex j).2
      inside := fun _ ↦ subset_univ _
      cover := fun x _ ↦ by
        obtain ⟨i, hi⟩ := A.cover x (mem_univ _)
        obtain ⟨j, hj⟩ := (C i).cover x hi
        exact ⟨toLex ⟨i, j⟩, hj⟩
      uniq := by
        rintro ⟨i, j⟩ ⟨k, l⟩ x hx hy
        have he : i = k := A.uniq ((C i).inside j hx) ((C k).inside l hy)
        subst k
        exact congrArg (fun a ↦ toLex (Sigma.mk i a)) ((C i).uniq hx hy)
      opened := fun j ↦ (C (ofLex j).1).opened _
      l := fun j ↦ (C (ofLex j).1).l (ofLex j).2
      r := fun j ↦ (C (ofLex j).1).r (ofLex j).2
      left := fun j ↦ (C (ofLex j).1).left _
      right := fun j ↦ (C (ofLex j).1).right _
      diff := fun j ↦ (C (ofLex j).1).diff _ }
  have hbefore : ∀ x y, Before A x y → Before B x y := by
    rintro x y ⟨i, j, hij, hx, hy⟩
    obtain ⟨a, ha⟩ := (C i).cover x hx
    obtain ⟨b, hb⟩ := (C j).cover y hy
    exact ⟨toLex ⟨i, a⟩, toLex ⟨j, b⟩, Sigma.Lex.lt_def.mpr (Or.inl hij), ha, hb⟩
  refine ⟨B, ⟨hbefore, ?_, ?_, ?_⟩, fun j ↦ hf (ofLex j).1 (ofLex j).2⟩
  · rintro x y (h | ⟨i, rfl, hy⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨a, he, hmin⟩ := ha i
    obtain ⟨b, hb⟩ := (C i).cover y hy
    rcases (hmin b).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, he.symm, hb⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      he ▸ (C i).left a, hb⟩
  · rintro x y (h | ⟨i, hx, rfl⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨b, he, hmax⟩ := hb i
    obtain ⟨a, ha⟩ := (C i).cover x hx
    rcases (hmax a).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, ha, he.symm⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      ha, he ▸ (C i).right b⟩
  · rintro o ⟨hord, hbound⟩ hvis ⟨i, j⟩
    exact openPiece _ _ _ _ (hj i) (hvis i) (C i).inside (C i).cover (C i).left
      (C i).right (fun a b h x hx y hy ↦ hord x y
        ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩), hx, hy⟩)
      (fun a ↦ hbound (toLex ⟨i, a⟩)) j

private theorem limitOrder (A : ℕ → Stage X) (hs : ∀ n, Refines (A n) (A (n + 1)))
    (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) :
    ∃ _ : LinearOrder X, (∀ x y : X, x < y ↔ ∃ n, Before (A n) x y) ∧
      ∀ n, Respects (A n) := by
  classical
  let R (x y : X) := ∃ n, Before (A n) x y
  have grow (x y : X) {m n : ℕ} (hmn : m ≤ n) (h : Before (A m) x y) : Before (A n) x y := by
    induction n, hmn using Nat.le_induction with
    | base => exact h
    | succ n _ ih => exact (hs n).before _ _ ih
  have : Std.Irrefl R := by
    constructor
    rintro x ⟨n, i, j, hij, hi, hj⟩
    exact hij.ne ((A n).uniq hi hj)
  have : IsTrans X R := by
    constructor
    rintro x y z ⟨m, hxy⟩ ⟨n, hyz⟩
    obtain ⟨i, j, hij, hx, hy⟩ := grow x y (le_max_left m n) hxy
    obtain ⟨j', k, hjk, hy', hz⟩ := grow y z (le_max_right m n) hyz
    have he := (A (max m n)).uniq hy hy'
    subst j'
    exact ⟨_, i, k, hij.trans hjk, hx, hz⟩
  have : IsStrictOrder X R := {}
  have : Std.Trichotomous R := by
    apply Std.trichotomous_of_rel_or_eq_or_rel_swap
    intro x y
    by_cases h : x = y
    · exact Or.inr (Or.inl h)
    obtain ⟨n, hn⟩ := hf _ (dist_pos.mpr h)
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    obtain ⟨j, hj⟩ := (A n).cover y (mem_univ _)
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact Or.inl ⟨n, i, j, hij, hi, hj⟩
    · exact (lt_irrefl _ (hn i x hi y hj)).elim
    exact Or.inr (Or.inr ⟨n, j, i, hji, hj, hi⟩)
  have : IsStrictTotalOrder X R := {}
  let := linearOrderOfSTO R
  refine ⟨inferInstance, fun x y ↦ Iff.rfl, fun n ↦ ⟨fun x y h ↦ ?_, ?_⟩⟩
  · exact (show R x y from ⟨n, h⟩)
  intro i x hx
  have lo (m : ℕ) (hm : n ≤ m) : Low (A m) ((A n).l i) x := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, rfl, hx⟩
    | succ m _ ih => exact (hs m).low _ _ ih
  have hi (m : ℕ) (hm : n ≤ m) : High (A m) x ((A n).r i) := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, hx, rfl⟩
    | succ m _ ih => exact (hs m).high _ _ ih
  constructor
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases lo _ (le_max_right m n) with h' | ⟨j, he, hj⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : b = j := (A _).uniq hb (he.symm ▸ (A _).left j)
    exact hab.ne (((A _).uniq ha hj).trans he'.symm)
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases hi _ (le_max_right m n) with h' | ⟨j, hj, he⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : a = j := (A _).uniq ha (he.symm ▸ (A _).right j)
    exact hab.ne (he'.trans ((A _).uniq hj hb))

private theorem agree [LinearOrder X] (A : ℕ → Stage X)
    (ho : ∀ x y : X, x < y ↔ ∃ n, Before (A n) x y)
    (hs : ∀ n, Refines (A n) (A (n + 1))) (hr : ∀ n, Respects (A n))
    (h0 : Visible (A 0)) (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) : OrderTopology X := by
  have hv (n : ℕ) : Visible (A n) := by
    induction n with
    | zero => exact h0
    | succ n ih => exact (hs n).visible (hr _) ih
  have ht : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  refine ⟨le_antisymm ((@continuous_id_iff_le X _ (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ht _ id).mpr fun x ↦ ⟨?_, ?_⟩)) ?_⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hx, hy'⟩ := (ho x y).mp hy
    exact mem_of_superset (((A n).opened j).mem_nhds hy') fun z hz ↦
      (hr n).1 x z ⟨i, j, hij, hx, hz⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hy', hx⟩ := (ho y x).mp hy
    exact mem_of_superset (((A n).opened i).mem_nhds hy') fun z hz ↦
      (hr n).1 z x ⟨i, j, hij, hz, hx⟩
  · refine TopologicalSpace.le_def.mpr fun U hu ↦
      (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr ?_
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hu x hx
    obtain ⟨n, hn⟩ := hf ε hε
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    have hy := @IsOpen.mem_nhds X (Preorder.topology X) _ _ (hv n i) hi
    exact mem_of_superset hy fun y hy ↦ hsub (Metric.mem_ball.mpr
      (hn i y hy x hi))

private theorem construct [Nontrivial X] [UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  let root : Stage X :=
    { I := PUnit.{u+1}
      order := inferInstance
      cell := fun _ ↦ univ
      inside := fun _ ↦ subset_rfl
      cover := fun x _ ↦ ⟨PUnit.unit, mem_univ x⟩
      uniq := fun _ _ ↦ Subsingleton.elim _ _
      opened := fun _ ↦ isOpen_univ
      l := fun _ ↦ p
      r := fun _ ↦ q
      left := fun _ ↦ mem_univ _
      right := fun _ ↦ mem_univ _
      diff := fun _ h ↦ (hpq h).elim }
  obtain ⟨ε, -, hε, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  choose next hn hf using fun (n : ℕ) (A : Stage X) ↦ step A (ε n) (hε n)
  let A (n : ℕ) : Stage X := Nat.rec root next n
  have hs (n : ℕ) : Refines (A n) (A (n + 1)) := hn n _
  have hb (δ : ℝ) (hd : 0 < δ) : ∃ n, Fine (A n) δ := by
    obtain ⟨n, hlt⟩ := (ht.eventually (gt_mem_nhds hd)).exists
    exact ⟨n + 1, fun i x hx y hy ↦ (hf n (A n) i x hx y hy).trans hlt⟩
  obtain ⟨o, ho, hr⟩ := limitOrder A hs hb
  exact ⟨o, agree A ho hs hr (fun _ ↦ @isOpen_univ X (Preorder.topology X)) hb⟩

variable {Y : Type u} [TopologicalSpace Y]

/-- A compatible metric and disjoint refinements give a sequence of nested partitions.
Ordering their children discretely yields an order inducing the original topology. -/
theorem orderable [UltraparacompactSpace Y] [MetrizableSpace Y] :
    ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  cases subsingleton_or_nontrivial Y with
  | inl hs => exact discrete_linearlyOrderable
  | inr hn =>
    let := metrizableSpaceMetric Y
    exact construct

end TopologyByExample.OrderedPartition

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PiOrdered
section _Consolidated_018

/-!
# Generalized ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.GeneralizedOrderedSpace

universe u

variable {X : Type u} [t : TopologicalSpace X]

/-- The order and convex neighbourhoods restrict along the embedding. -/
theorem of_real_embedding [h : EmbeddableInRealLine X] : GeneralizedOrderedSpace X := by
  obtain ⟨f, hf⟩ := h.out
  have : GeneralizedOrderedSpace ℝ :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact generalizedOrdered_of_embedding hf

private abbrev ConvexBasis (X : Type*) [TopologicalSpace X] [LinearOrder X] :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

private theorem dual [LinearOrder X] (h : ConvexBasis X) : ConvexBasis Xᵒᵈ := by
  intro x U hu
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  exact ⟨V, hv, ho.dual, hs⟩

private theorem finer [LinearOrder X] [T1Space X] (h : ConvexBasis X) :
    t ≤ Preorder.topology X := by
  have ho : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  exact (@continuous_id_iff_le X t (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ho t id).mpr
    fun a ↦ ⟨SatV1.isOpen_Ioi_of_convex_nhds h a, SatV1.isOpen_Iio_of_convex_nhds h a⟩)

/-- The identity onto the order topology is a continuous bijection from a compact space. -/
theorem orderable_of_compact [h : GeneralizedOrderedSpace X] [CompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  have haus : @T2Space X (Preorder.topology X) := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have hc := @Continuous.isClosedMap X X t (Preorder.topology X) _ haus id
    (continuous_id_iff_le.mpr (finer ho))
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  have hh := hc Uᶜ hu.isClosed_compl
  rw [image_id] at hh
  exact (@isClosed_compl_iff X (Preorder.topology X) U).mp hh

private theorem lower [LinearOrder X] [T1Space X] [PreconnectedSpace X]
    (h : ConvexBasis X) {V : Set X} {x : X} (hv : V ∈ 𝓝 x) (ho : OrdConnected V) :
    ∃ U ∈ @nhds X (Preorder.topology X) x, ∀ y ∈ U, y ≤ x → y ∈ V := by
  by_cases hn : ∃ a ∈ V, a < x
  · obtain ⟨a, ha, hax⟩ := hn
    refine ⟨Ioi a, ?_, fun y hy hyx ↦ ho.out ha (mem_of_mem_nhds hv) ⟨hy.le, hyx⟩⟩
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact isOpen_Ioi.mem_nhds hax
  have op : IsOpen (Ici x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hl
    · exact mem_of_superset hv fun z hz ↦ le_of_not_gt fun e ↦ hn ⟨z, hz, e⟩
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds hl) Ioi_subset_Ici_self
  have cl : IsClosed (Ici x) := by
    rw [← isOpen_compl_iff, compl_Ici]
    exact SatV1.isOpen_Iio_of_convex_nhds h _
  have he := IsClopen.eq_univ ⟨cl, op⟩ ⟨x, le_rfl⟩
  exact ⟨univ, univ_mem, fun y _ hy ↦
    (hy.antisymm (show y ∈ Ici x from he.symm ▸ mem_univ y)).symm ▸ mem_of_mem_nhds hv⟩

/-- Connectedness rules out a one-sided neighbourhood except at an endpoint. -/
theorem orderable_of_connected [h : GeneralizedOrderedSpace X] [PreconnectedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  refine (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hc, hs⟩ := ho x U (hu.mem_nhds hx)
  obtain ⟨A, ha, hl⟩ := lower ho hv hc
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  have : PreconnectedSpace Xᵒᵈ := inferInstanceAs (PreconnectedSpace X)
  obtain ⟨B, hb, hr⟩ := lower (dual ho) (x := OrderDual.toDual x) hv hc.dual
  have he : Preorder.topology Xᵒᵈ = Preorder.topology X := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact (OrderTopology.topology_eq_generate_intervals (α := Xᵒᵈ)).symm
  rw [he] at hb
  exact mem_of_superset (inter_mem ha hb) fun y hy ↦ hs
    ((le_total y x).elim (hl y hy.1) (hr y hy.2))

private theorem radial_left [LinearOrder X] (h : ConvexBasis X) {A : Set X} {x : X}
    (hx : x ∈ closure (A ∩ Iio x)) :
    ∃ (I : Type u) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (f : I → X),
      (∀ i, f i ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨S, hs, hw, hc⟩ := PerfectOrder.exists_isWF_cofinal (A ∩ Iio x)
  obtain ⟨a, -, ha⟩ := mem_closure_iff.mp hx univ isOpen_univ (mem_univ _)
  obtain ⟨b, hb, -⟩ := hc a ha
  have : Nonempty S := ⟨⟨b, hb⟩⟩
  refine ⟨S, inferInstance, inferInstance, hw, Subtype.val, fun i ↦ (hs i.property).1, ?_⟩
  intro U hu
  obtain ⟨V, hv, ho, hvu⟩ := h x U hu
  obtain ⟨y, hy, hya⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨z, hz, hyz⟩ := hc y hya
  exact mem_atTop_sets.mpr ⟨⟨z, hz⟩, fun w hw ↦ hvu (ho.out hy (mem_of_mem_nhds hv)
    ⟨hyz.trans hw, (hs w.property).2.le⟩)⟩

/-- Approach a closure point by a well-ordered cofinal subset on one side. -/
theorem radial [h : GeneralizedOrderedSpace X] : RadialSpace X := by
  obtain ⟨o, ho⟩ := h.out
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨PUnit, inferInstance, inferInstance, inferInstance, fun _ ↦ x, fun _ ↦ ha,
      tendsto_const_nhds⟩
  have hsub : A ⊆ (A ∩ Iio x) ∪ (A ∩ Ioi x) := by
    intro y hy
    rcases lt_trichotomy y x with hl | rfl | hr
    · exact Or.inl ⟨hy, hl⟩
    · exact (ha hy).elim
    · exact Or.inr ⟨hy, hr⟩
  have hh := closure_mono hsub hx
  rw [closure_union] at hh
  exact hh.elim (radial_left ho) (radial_left (dual ho) (x := OrderDual.toDual x) (A := A))

/-- Radiality suffices to extract a convergent subsequence. -/
theorem sequentiallyCompact [GeneralizedOrderedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have := radial (X := X)
  exact seqCompactSpace_of_countablyCompactSpace_of_radialSpace

private theorem countable_left [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (x : X) (S : Set X) (hs : S ⊆ Iio x)
    (hc : x ∈ closure S → ∃ D ⊆ S, D.Countable ∧ x ∈ closure D) :
    (𝓝[S] x).IsCountablyGenerated := by
  by_cases hx : x ∈ closure S
  · obtain ⟨D, hd, hcount, he⟩ := hc hx
    have := hcount.to_subtype
    have hb : (𝓝[S] x).HasBasis (fun _ : D ↦ True) (fun y ↦ Ioi y.val ∩ S) := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
        obtain ⟨V, hv, ho, hvw⟩ := h x W hw
        obtain ⟨y, hy, hyd⟩ := mem_closure_iff_nhds.mp he V hv
        refine ⟨⟨y, hyd⟩, trivial, fun z hz ↦ hsub ⟨hvw ?_, hz.2⟩⟩
        exact ho.out hy (mem_of_mem_nhds hv) ⟨hz.1.le, (hs hz.2).le⟩
      · rintro ⟨y, -, hy⟩
        exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
          ⟨_, (SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds (hs (hd y.property)), hy⟩
    exact hb.isCountablyGenerated
  · rw [mem_closure_iff_nhdsWithin_neBot, not_neBot] at hx
    rw [hx]
    exact isCountablyGenerated_bot

private theorem combine [LinearOrder X] (x : X) (S : Set X)
    (hl : (𝓝[S ∩ Iio x] x).IsCountablyGenerated)
    (hr : (𝓝[S ∩ Ioi x] x).IsCountablyGenerated) : (𝓝[S] x).IsCountablyGenerated := by
  have he : S = ((S ∩ Iio x) ∪ (S ∩ Ioi x)) ∪ (S ∩ {x}) := by
    ext y
    simp only [mem_union, mem_inter_iff, mem_Iio, mem_Ioi, mem_singleton_iff]
    grind [lt_trichotomy y x]
  have hc : (𝓝[S ∩ {x}] x).IsCountablyGenerated := by
    by_cases h : x ∈ S
    · rw [inter_eq_self_of_subset_right (singleton_subset_iff.mpr h), nhdsWithin_singleton]
      infer_instance
    · rw [disjoint_iff_inter_eq_empty.mp (disjoint_singleton_right.mpr h), nhdsWithin_empty]
      exact isCountablyGenerated_bot
  rw [he, nhdsWithin_union, nhdsWithin_union]
  infer_instance

/-- Countable tightness yields countable bases for both one-sided filters. -/
theorem first_of_tight [h : GeneralizedOrderedSpace X] [CountablyTightSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (countable_left ho x _ inter_subset_right (CountablyTightSpace.out _ x))
      (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
        (CountablyTightSpace.out (univ ∩ Ioi x) x))

/-- On any countable trace, the filters on either side have countable local bases. -/
theorem alphaOne [h : GeneralizedOrderedSpace X] : Alpha.Space .one X := by
  obtain ⟨o, ho⟩ := h.out
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  apply Alpha.of_countably_generated
  intro x S hs
  exact combine x S (countable_left ho x _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))
    (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))

/-- Disjoint intervals with room to separate two points can be found arbitrarily far
up the lower ray of any left limit point. -/
private theorem intervals [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    {x : X} (hx : x ∈ closure (Iio x)) :
    ∃ M : Set (Set X), M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ U.Nontrivial ∧ U ⊆ Iio x) ∧
      ∀ a < x, ∃ U ∈ M, U ⊆ Ioi a := by
  let F := {U : Set X | ∃ a b : X, b < x ∧ U = Ioo a b ∧ U.Nontrivial}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have step (a : X) (ha : a < x) : ∃ b, a < b ∧ b < x :=
    mem_closure_iff.mp hx (Ioi a) (SatV1.isOpen_Ioi_of_convex_nhds h _) ha
  have meet (a : X) (ha : a < x) : ∃ U ∈ M, ∃ y ∈ U, a < y := by
    obtain ⟨b, hab, hb⟩ := step a ha
    obtain ⟨c, hbc, hc⟩ := step b hb
    obtain ⟨d, hcd, hd'⟩ := step c hc
    have hf : Ioo a d ∈ F := ⟨a, d, hd', rfl, b, ⟨hab, hbc.trans hcd⟩,
      c, ⟨hab.trans hbc, hcd⟩, hbc.ne⟩
    by_contra! hn
    have hdisj (V : Set X) (hv : V ∈ M) : Disjoint (Ioo a d) V :=
      disjoint_left.mpr fun y hy hyv ↦ (hn V hv y hyv).not_gt hy.1
    exact (hn _ (hmax _ hf hdisj) b ⟨hab, hbc.trans hcd⟩).not_gt hab
  refine ⟨M, hd, ?_, ?_⟩
  · intro U hu
    obtain ⟨a, b, hb, rfl, hn⟩ := hM hu
    exact ⟨(SatV1.isOpen_Ioi_of_convex_nhds h a).inter
      (SatV1.isOpen_Iio_of_convex_nhds h b), hn, fun _ hy ↦ hy.2.trans hb⟩
  · intro a ha
    obtain ⟨U, hu, y, hy, hay⟩ := meet a ha
    obtain ⟨l, b, hb, rfl, -⟩ := hM hu
    obtain ⟨V, hv, z, hz, hbz⟩ := meet b hb
    have hne : Ioo l b ≠ V := fun he ↦ hbz.not_ge (show z ∈ Ioo l b from he.symm ▸ hz).2.le
    obtain ⟨r, s, _, rfl, _⟩ := hM hv
    refine ⟨_, hv, fun w hw ↦ lt_of_not_ge fun hwa ↦ ?_⟩
    exact disjoint_left.mp (hd hu hv hne) hy
      ⟨hw.1.trans_le (hwa.trans hay.le), hy.2.trans (hbz.trans hz.2)⟩

private theorem closure_left [LinearOrder X] (h : ConvexBasis X) {x : X} {S : Set X}
    (hx : x ∈ closure (Iio x)) (hc : ∀ a < x, ∃ y ∈ S, a < y ∧ y < x) :
    x ∈ closure S := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  obtain ⟨a, ha, hax⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨y, hy, hay, hyx⟩ := hc a hax
  exact ⟨y, hs (ho.out ha (mem_of_mem_nhds hv) ⟨hay.le, hyx.le⟩), hy⟩

private theorem left_ccc [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (x : X) :
    (𝓝[univ ∩ Iio x] x).IsCountablyGenerated := by
  rw [univ_inter]
  refine countable_left h x _ subset_rfl fun hx ↦ ?_
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have := (ccc M (fun U hu ↦ ⟨(hm _ hu).1, (hm _ hu).2.1.nonempty⟩) hd).to_subtype
  choose f hf using fun U : M ↦ (hm _ U.property).2.1.nonempty
  have hs (U : M) : f U < x := (hm _ U.property).2.2 (hf U)
  refine ⟨range f, range_subset_iff.mpr hs, countable_range f, closure_left h hx ?_⟩
  intro a ha
  obtain ⟨U, hu, hsub⟩ := hc a ha
  exact ⟨_, mem_range_self ⟨U, hu⟩, hsub (hf ⟨U, hu⟩), hs _⟩

/-- The countable chain condition provides countably many cofinal intervals on each side. -/
theorem first_of_ccc [h : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (left_ccc ho ccc x) (left_ccc (dual ho) ccc x)

private theorem no_left [LinearOrder X] [T2Space X] [ExtremallyDisconnected X]
    (h : ConvexBasis X) (x : X) : x ∉ closure (Iio x) := by
  intro hx
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have split (U : M) : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      A ⊆ U.val ∧ B ⊆ U.val ∧ Disjoint A B := by
    obtain ⟨ho, ⟨a, ha, b, hb, he⟩, -⟩ := hm _ U.property
    obtain ⟨A, B, hu, hv, hxA, hxB, hd'⟩ := t2_separation he
    exact ⟨_, _, ho.inter hu, ho.inter hv, ⟨a, ha, hxA⟩, ⟨b, hb, hxB⟩, inter_subset_left,
      inter_subset_left, hd'.mono inter_subset_right inter_subset_right⟩
  choose A B ha hb hna hnb hsa hsb hd' using split
  have key (V : M → Set X) (hn : ∀ U, (V U).Nonempty) (hs : ∀ U, V U ⊆ U.val) :
      x ∈ closure (⋃ U, V U) := by
    apply closure_left h hx
    intro a hax
    obtain ⟨U, hu, hsub⟩ := hc a hax
    obtain ⟨y, hy⟩ := hn ⟨U, hu⟩
    have hyU := hs ⟨U, hu⟩ hy
    exact ⟨y, mem_iUnion.mpr ⟨_, hy⟩, hsub hyU, (hm _ hu).2.2 hyU⟩
  have disj : Disjoint (⋃ U, A U) (⋃ U, B U) := by
    refine disjoint_iUnion_left.mpr fun U ↦ disjoint_iUnion_right.mpr fun V ↦ ?_
    by_cases he : U = V
    · exact he ▸ hd' U
    exact (hd U.property V.property (fun e ↦ he (Subtype.ext e))).mono (hsa U) (hsb V)
  exact disjoint_left.mp ((disj.closure_left (isOpen_iUnion hb)).closure_right
    (ExtremallyDisconnected.open_closure _ (isOpen_iUnion ha))) (key A hna hsa) (key B hnb hsb)

/-- Disjoint cofinal open sets cannot accumulate at the same point. -/
theorem discrete_of_extremallyDisconnected [h : GeneralizedOrderedSpace X]
    [ExtremallyDisconnected X] : DiscreteTopology X := by
  obtain ⟨o, ho⟩ := h.out
  have := t2_of_go (X := X)
  have : T2Space Xᵒᵈ := inferInstanceAs (T2Space X)
  have : ExtremallyDisconnected Xᵒᵈ := inferInstanceAs (ExtremallyDisconnected X)
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have he : ({x} : Set X) = (closure (Iio x))ᶜ ∩ (closure (Ioi x))ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨no_left ho _, no_left (dual ho) _⟩
    · intro hy
      exact le_antisymm (le_of_not_gt fun h ↦ hy.2 (subset_closure h))
        (le_of_not_gt fun h ↦ hy.1 (subset_closure h))
  rw [he]
  exact isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl

end TopologyByExample.GeneralizedOrderedSpace

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PiLocalOrder
section _Consolidated_019

/-!
# Local properties of ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem compact_of_connected [LocallyConnectedSpace X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, GeneralizedOrderedSpace U) : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hu, ho⟩ := h x
  obtain ⟨V, ⟨hv, hx, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (inter_mem hu hs)
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (hsub.trans inter_subset_left : V ⊆ U))
  have := Subtype.preconnectedSpace hc.isPreconnected
  obtain ⟨o, htop⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := V)
  have hl := locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hk, -, hcomp⟩ := hl.local_compact_nhds ⟨x, hx⟩ univ univ_mem
  exact ⟨Subtype.val '' K, hv.isOpenEmbedding_subtypeVal.image_mem_nhds.mpr hk,
    image_subset_iff.mpr fun w _ ↦ (hsub w.property).2, hcomp.image continuous_subtypeVal⟩

/-- Local connectedness gives compact neighbourhoods in a generalized ordered space. -/
theorem weak [GeneralizedOrderedSpace X] [LocallyConnectedSpace X] :
    WeaklyLocallyCompactSpace X := by
  have : LocallyCompactSpace X := compact_of_connected fun _ ↦
    ⟨univ, univ_mem, generalizedOrdered_of_embedding IsEmbedding.subtypeVal⟩
  infer_instance

/-- A locally connected locally orderable space is locally compact. -/
theorem localCompact [LocallyOrderableSpace X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X := by
  apply compact_of_connected
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, generalizedOrdered_of_orderable ho⟩

/-- Shrink half-line charts to convex intervals. -/
theorem halfLine (h : LocalModels.Charts X (Ici (0 : ℝ))) : LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨e, he⟩ := h.out x
  let p : e.source := ⟨x, he⟩
  let g := e.toHomeomorphSourceTarget
  obtain ⟨V, ⟨⟨hv, hvc⟩, hxV⟩, hsub⟩ :=
    (nhds_basis_isOpen_ordConnected (g p).val).mem_iff.mp (e.open_target.mem_nhds (g p).property)
  have : LocallyOrderableSpace V := of_orderable ⟨inferInstance, inferInstance⟩
  have emb := e.open_source.isOpenEmbedding_subtypeVal.comp (g.symm.isOpenEmbedding.comp
    (IsOpenEmbedding.inclusion hsub (hv.preimage continuous_subtypeVal)))
  have hh := LocallyOrderableSpace.image (X := V) emb (⟨(g p).val, hxV⟩ : V)
  have eq : (g.symm (g p)).val = x := congrArg Subtype.val (g.symm_apply_apply p)
  rw [← eq]
  exact hh

/-- The countable part of an orderable neighbourhood is first countable. -/
theorem alphaOne [LocallyOrderableSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let V := U ∩ insert x s
  have hx : x ∈ V := ⟨mem_of_mem_nhds hu, Or.inl rfl⟩
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show V ⊆ U from inter_subset_left))
  have hcount : V.Countable := (hc.insert x).mono inter_subset_right
  have := hcount.to_subtype
  have : CountablyTightSpace V := ⟨fun A _ ha ↦ ⟨A, subset_rfl, Set.to_countable A, ha⟩⟩
  have := GeneralizedOrderedSpace.first_of_tight (X := V)
  have hv : (𝓝[V] x).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal hx]
    infer_instance
  have he : V ∩ s = U ∩ s := by rw [inter_assoc, inter_eq_self_of_subset_right (subset_insert x s)]
  rw [← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), ← he, nhdsWithin_inter']
  infer_instance

/-- Radiality can be checked in an orderable neighbourhood. -/
theorem radial [LocallyOrderableSpace X] : RadialSpace X := by
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let p : U := ⟨x, mem_of_mem_nhds hu⟩
  have hp : p ∈ closure ((Subtype.val : U → X) ⁻¹' A) := by
    rw [mem_closure_iff_nhdsWithin_neBot, ← map_neBot_iff (Subtype.val : U → X)]
    rw [mem_closure_iff_nhdsWithin_neBot,
      ← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), nhdsWithin_inter',
      nhdsWithin_eq_map_subtypeVal (mem_of_mem_nhds hu), ← map_inf_principal_preimage] at hx
    exact hx
  obtain ⟨S, hne, o, hw, hs, ht⟩ := (GeneralizedOrderedSpace.radial (X := U)).out _ p hp
  exact ⟨S, hne, o, hw, fun i ↦ i.val.val, fun i ↦ hs i.property,
    (continuous_subtypeVal.tendsto p).comp ht⟩

private theorem loop {U : Set X} [GeneralizedOrderedSpace U] {x : X} (p : Path x x)
    (hp : ∀ t, p t ∈ U) : p.Homotopic (Path.refl x) := by
  have : GeneralizedOrderedSpace (range p) :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show range p ⊆ U from
      range_subset_iff.mpr hp))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  have hc := PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible
    (X := range p) GeneralizedOrderedSpace.orderable_of_connected
  exact HomotopyMore.inside p hc (fun _ ↦ mem_range_self _)

/-- In a path connected orderable space all loops contract. -/
theorem unique (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    [PathPreconnectedSpace X] : IsEmpty X ∨ SimplyConnectedSpace X := by
  rcases isEmpty_or_nonempty X with he | hne
  · exact Or.inl he
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable h
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact Or.inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨inferInstance, fun _ p ↦ loop (U := univ) p fun _ ↦ mem_univ _⟩)

/-- Loops inside an orderable neighbourhood contract. -/
theorem semi [LocallyOrderableSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  exact ⟨U, hu, fun p hp ↦ loop p hp⟩

/-- Every loop in a generalized ordered space contracts. -/
theorem semiGO [GeneralizedOrderedSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact ⟨univ, univ_mem, fun p hp ↦ loop p hp⟩

end TopologyByExample.LocallyOrderableSpace

end

end _Consolidated_019
