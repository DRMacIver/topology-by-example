/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.PartitionOfUnity
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# Networks and refinements of open covers

Countable networks and k-networks let us thin out ω-covers and k-covers.
Products preserve σ-locally finite networks, giving a Gδ diagonal in
regular Hausdorff spaces with such a network.

For subparacompactness we turn locally finite disjoint closed families
refining an open cover into open refinements of order one along each family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace NetworkPairs

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open CoverGames

private theorem thin (k : Kind) (N : Set (Set X)) (hc : N.Countable)
    (h : ∀ K : Set X, k.target K → ∀ U : Set X, IsOpen U → K ⊆ U →
      ∃ F ⊆ N, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U) : CountableSubcover k X := by
  constructor
  intro U hu
  let A := {F : Set (Set X) | (F.Finite ∧ F ⊆ N) ∧ ∃ u ∈ U, ⋃₀ F ⊆ u}
  have : Countable A := (countable_ofPred_finite_subset hc).mono (fun _ hf ↦ hf.1)
  choose V hv hs using fun F : A ↦ F.property.2
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, ?_⟩
  intro K hk
  obtain ⟨u, hU, hK⟩ := hu.2.2.2 _ hk
  obtain ⟨F, hF, hf, hKF, hFu⟩ := h K hk u (hu.2.1 u hU) hK
  let a : A := ⟨F, ⟨hf, hF⟩, u, hU, hFu⟩
  exact ⟨_, mem_range_self a, hKF.trans (hs a)⟩

/-- Finite unions of network members suffice for finite subsets. -/
theorem omegaLindelof [CountableNetwork X] : CountableSubcover .omega X := by
  obtain ⟨N, hc, h⟩ := CountableNetwork.out (X := X)
  apply thin .omega N hc
  intro K hk U ho hs
  have : Finite K := hk
  choose V hv hx hu using fun x : K ↦ h x.val U ho (hs x.property)
  refine ⟨range V, range_subset_iff.mpr hv, finite_range _, fun x hK ↦ ?_,
    sUnion_subset (forall_mem_range.mpr hu)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hx ⟨x, hK⟩⟩

/-- A countable k-network supplies a countable subcover for each k-cover. -/
theorem kLindelof [CountableKNetwork X] : CountableSubcover .compact X := by
  obtain ⟨N, hc, h⟩ := CountableKNetwork.out (X := X)
  exact thin .compact N hc h

/-- Products of two σ-locally finite networks are σ-locally finite networks. -/
theorem prod [SigmaLocallyFiniteNetwork X] [SigmaLocallyFiniteNetwork Y] :
    SigmaLocallyFiniteNetwork (X × Y) := by
  obtain ⟨B, hB, hb⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  obtain ⟨C, hC, hc⟩ := SigmaLocallyFiniteNetwork.out (X := Y)
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨fun n ↦ range (R n.unpair.1 n.unpair.2), ?_, ?_⟩
  · rintro ⟨x, y⟩ U ho hu
    obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y hu
    obtain ⟨b, hbi, hxb, hbv⟩ := hB x V hv hx
    obtain ⟨c, hcj, hyc, hcw⟩ := hC y W hw hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hbi
    obtain ⟨j, hj⟩ := mem_iUnion.mp hcj
    refine ⟨b ×ˢ c, mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩, ⟨hxb, hyc⟩,
      (prod_mono hbv hcw).trans hs⟩
    rw [Nat.unpair_pair]
    exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩
  intro n
  apply LocallyFinite.on_range
  rintro ⟨x, y⟩
  obtain ⟨V, hv, hfv⟩ := hb n.unpair.1 x
  obtain ⟨W, hw, hfw⟩ := hc n.unpair.2 y
  refine ⟨V ×ˢ W, prod_mem_nhds hv hw, (hfv.prod hfw).subset ?_⟩
  rintro p ⟨z, hz, hzu⟩
  exact ⟨⟨z.1, hz.1, hzu.1⟩, ⟨z.2, hz.2, hzu.2⟩⟩

/-- Apply perfectness of the square to the closed diagonal. -/
theorem diagonal [RegularSpace X] [T2Space X] [SigmaLocallyFiniteNetwork X] :
    IsGδ (Set.diagonal X) := by
  have : SigmaLocallyFiniteNetwork (X × X) := prod
  have : GDeltaSpace (X × X) := GDeltaSpace.of_network
  exact GDeltaSpace.out isClosed_diagonal

/-- A locally finite disjoint family of closed sets carried by an open cover
gives an open refinement of order one at every point of the family. -/
theorem isolate {ι : Type*} {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (F : ι → Set X) (hf : ∀ i, IsClosed (F i))
    (hl : LocallyFinite F) (hd : Pairwise (fun i j ↦ Disjoint (F i) (F j)))
    (hs : ∀ i, ∃ u ∈ U, F i ⊆ u) :
    ∃ V, OpenRefinement U V ∧ ∀ x ∈ ⋃ i, F i, {v ∈ V | x ∈ v}.Subsingleton := by
  choose A ha hfa using hs
  let W := fun i ↦ A i \ ⋃ j : {j // j ≠ i}, F j
  let V := range W ∪ range (fun u : U ↦ u.val \ ⋃ i, F i)
  have hw (i) (x) (hx : x ∈ F i) : x ∈ W i := by
    refine ⟨hfa i hx, ?_⟩
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact disjoint_left.mp (hd j.property) hj hx
  refine ⟨V, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (⟨i, rfl⟩ | ⟨u, rfl⟩)
    · exact (ho _ (ha i)).sdiff ((hl.comp_injective Subtype.val_injective).isClosed_iUnion
        fun _ ↦ hf _)
    exact (ho _ u.property).sdiff (hl.isClosed_iUnion hf)
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self i), hw i x hi⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨u, hu⟩ : U)), hx, h⟩
  · rintro _ (⟨i, rfl⟩ | ⟨u, rfl⟩)
    · exact ⟨_, ha i, sdiff_subset⟩
    exact ⟨_, u.property, sdiff_subset⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  have hw' (v : Set X) (h : v ∈ V) (hv : x ∈ v) : v = W i := by
    rcases h with ⟨j, rfl⟩ | ⟨u, rfl⟩
    · by_cases he : i = j
      · rw [he]
      exact (hv.2 (mem_iUnion.mpr ⟨⟨i, he⟩, hi⟩)).elim
    exact (hv.2 (mem_iUnion.mpr ⟨i, hi⟩)).elim
  exact fun _ h _ k ↦ (hw' _ h.1 h.2).trans (hw' _ k.1 k.2).symm

/-- A locally finite family can be covered by countably many stages of order one
if the members are Fσ and the unions of earlier members are Gδ. -/
theorem separate_layer {ι : Type*} {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (L : ι → Set X) (hl : LocallyFinite L)
    (hs : ∀ i, ∃ u ∈ U, L i ⊆ u)
    (hL : ∀ i, IsGδ (L i)ᶜ)
    (hu : ∀ i : ι, IsGδ (⋃ j : {j : ι // WellOrderingRel j i}, L j.val)) :
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧
      ∀ x ∈ ⋃ i, L i, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton := by
  let D := fun i ↦ L i \ ⋃ j : {j : ι // WellOrderingRel j i}, L j.val
  have hg (i) : IsGδ (D i)ᶜ := by
    rw [show (D i)ᶜ = (L i)ᶜ ∪ ⋃ j : {j : ι // WellOrderingRel j i}, L j.val by
      simp [D, sdiff_eq]]
    exact (hL i).union (hu i)
  choose W hw he using fun i ↦ isGδ_iff_eq_iInter_nat.mp (hg i)
  let F (n : ℕ) (i) := (W i n)ᶜ
  have hF (i) : D i = ⋃ n, F n i := by
    simpa [F] using congrArg (fun s : Set X ↦ sᶜ) (he i)
  have sub (n i) : F n i ⊆ D i := by rw [hF]; exact subset_iUnion (fun k ↦ F k i) n
  have pair (n) : Pairwise (fun i j ↦ Disjoint (F n i) (F n j)) := by
    intro i j hne
    apply disjoint_left.mpr
    intro x hx hy
    have hi := sub n i hx
    have hj := sub n j hy
    rcases trichotomous_of WellOrderingRel i j with h | h | h
    · exact hj.2 (mem_iUnion.mpr ⟨⟨i, h⟩, hi.1⟩)
    · exact hne h
    exact hi.2 (mem_iUnion.mpr ⟨⟨j, h⟩, hj.1⟩)
  have sub' (n i) : F n i ⊆ L i := (sub n i).trans sdiff_subset
  choose V hv hp using fun n ↦ isolate ho hc (F n) (fun i ↦ (hw i n).isClosed_compl)
    (hl.subset (sub' n)) (pair n) (fun i ↦ (hs i).imp fun _ h ↦ ⟨h.1, (sub' n i).trans h.2⟩)
  refine ⟨V, hv, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hmin⟩ := (WellOrderingRel.isWellOrder (α := ι)).wf.has_min
    {i | x ∈ L i} (mem_iUnion.mp hx)
  have hd : x ∈ D i := by
    refine ⟨hi, ?_⟩
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hmin j.val hj j.property
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hF i) ▸ hd)
  exact ⟨n, hp n x (mem_iUnion.mpr ⟨i, hn⟩)⟩

/-- Close the network sets, refining a cover layer by layer. -/
theorem subpara_network [RegularSpace X] [SigmaLocallyFiniteNetwork X] :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  have : GDeltaSpace X := GDeltaSpace.of_network
  obtain ⟨N, hN, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let I (n : ℕ) := {a : N n // ∃ u ∈ U, closure (a : Set X) ⊆ u}
  let L (n : ℕ) (i : I n) := closure (i.val.val)
  have lf (n) : LocallyFinite (L n) := (hl n).closure.comp_injective Subtype.val_injective
  choose V hv hp using fun n ↦ separate_layer ho hc (L n) (lf n) (fun i ↦ i.property)
    (fun _ ↦ isClosed_closure.isOpen_compl.isGδ)
    (fun _ ↦ GDeltaSpace.out (((lf n).comp_injective Subtype.val_injective).isClosed_iUnion
      (fun _ ↦ isClosed_closure)))
  refine ⟨fun k ↦ V k.unpair.1 k.unpair.2, fun _ ↦ hv _ _, ?_⟩
  intro x
  obtain ⟨u, hu, hx⟩ := Refinements.member hc x
  obtain ⟨B, hb, hbc, hbu⟩ := exists_mem_nhds_isClosed_subset ((ho u hu).mem_nhds hx)
  obtain ⟨a, ha, hxa, hab⟩ := hN x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  let i : I n := ⟨⟨a, hn⟩, u, hu, (closure_minimal (hab.trans interior_subset) hbc).trans hbu⟩
  obtain ⟨m, hm⟩ := hp n x (mem_iUnion.mpr ⟨i, subset_closure hxa⟩)
  exact ⟨Nat.pair n m, by simpa using hm⟩

/-- A subordinate partition of unity provides a locally finite cover by cozero sets. -/
theorem subpara_normal [NormalSpace X] [ParacompactSpace X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨f, hf⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  obtain ⟨V, hv, hp⟩ := separate_layer ho hc (fun i ↦ Function.support (f i)) f.locallyFinite
    (fun i ↦ ⟨i.val, i.property, subset_closure.trans (hf i)⟩)
    (fun i ↦ by
      rw [show (Function.support (f i))ᶜ = f i ⁻¹' {0} by ext; simp]
      exact (isClosed_singleton (x := (0 : ℝ))).isGδ.preimage (f i).continuous)
    (fun _ ↦ (isOpen_iUnion fun _ ↦ (f _).continuous.isOpen_support).isGδ)
  refine ⟨V, hv, fun x ↦ hp x ?_⟩
  obtain ⟨i, hi⟩ := f.exists_pos (mem_univ x)
  exact mem_iUnion.mpr ⟨i, hi.ne'⟩

private theorem development [Develop.Developable X] : Nonempty (Development X) := by
  obtain ⟨V, hv, hs⟩ := Develop.Developable.out (X := X)
  refine ⟨⟨fun n ↦ range (V n), fun n ↦ forall_mem_range.mpr fun x ↦ (hv n x).1,
    fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (hv n x).2⟩,
    fun x U ho hx ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hs x U (ho.mem_nhds hx)
  exact ⟨n, forall_mem_range.mpr hn⟩

/-- A development supplies countably many discrete closed families for any cover. -/
theorem subpara_developable [Develop.Developable X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨D⟩ := development (X := X)
  obtain ⟨F, hf, hd, hs, he⟩ := D.exists_discrete_closed_refinement (fun u : U ↦ u.val)
    (fun u ↦ ho _ u.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := Refinements.member hc x
      exact ⟨⟨u, hu⟩, hx⟩)
  choose V hv hp using fun n ↦ isolate ho hc (F n) (hf n) (hd n).locallyFinite
    (hd n).pairwiseDisjoint fun i ↦ ⟨_, i.property, hs n i⟩
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x)
  exact ⟨n, hp n x hn⟩

/-- Apply discrete closed refinement to the covers of the development itself. -/
theorem network_developable [Develop.Developable X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨D⟩ := development (X := X)
  choose F hf hd hs he using fun n ↦ D.exists_discrete_closed_refinement
    (fun u : D.cover n ↦ u.val) (fun u ↦ D.isOpen n _ u.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := D.exists_mem n x
      exact ⟨⟨u, hu⟩, hx⟩)
  refine ⟨fun k ↦ range (F k.unpair.1 k.unpair.2), ?_,
    fun k ↦ (hd k.unpair.1 k.unpair.2).locallyFinite.on_range⟩
  intro x U ho hx
  obtain ⟨n, hn⟩ := D.refines x U ho hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((he n).symm ▸ mem_univ x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hm
  refine ⟨_, mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, hi,
    (hs n m i).trans (hn _ i.property ((hs n m i) hi))⟩
  rw [Nat.unpair_pair]
  exact mem_range_self i

/-- A cover member containing the focal point covers the entire space. -/
theorem ultra_focal [h : HasFocalPoint X] : UltraparacompactSpace X := by
  obtain ⟨p, hp⟩ := h.out
  constructor
  intro U ho hc
  obtain ⟨u, hu, hx⟩ := Refinements.member hc p
  have he : u = univ := eq_univ_of_forall fun x ↦ (hp x).mem_open (ho _ hu) hx
  subst u
  refine ⟨fun _ ↦ {univ}, fun _ ↦ ⟨?_, by simp, ?_⟩, fun _ ↦ ?_⟩
  · simp
  · exact fun v _ ↦ ⟨_, hu, subset_univ v⟩
  exact fun _ h _ k ↦ (mem_singleton_iff.mp h.1).trans (mem_singleton_iff.mp k.1).symm

open Cardinal in
/-- In a nondiscrete space of at most two points, every neighbourhood of a
nonisolated point contains the entire space. -/
theorem focal_small (hs : ¬ 3 ≤ #X) (hd : ¬ DiscreteTopology X) : HasFocalPoint X := by
  obtain ⟨p, hp⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr hd)
  refine ⟨p, fun x ↦ specializes_iff_forall_open.mpr ?_⟩
  intro U ho hx
  by_contra hn
  have h : 1 < #U := lt_of_not_ge fun h ↦ hp
    (((mk_le_one_iff_set_subsingleton.mp h).eq_singleton_of_mem hx) ▸ ho)
  apply hs
  apply le_trans _ (mk_subtype_le (· ∈ insert x U))
  rw [mk_insert hn]
  exact (show (3 : Cardinal) = 2 + 1 by norm_num).le.trans
    (add_le_add (two_le_iff_one_lt.mpr h) le_rfl)

/-- In an uncountable cofinite space any countably many nonempty open sets
have a common point. -/
theorem countable_cofinite [hc : HasCofiniteTopology X] [hs : SubparacompactSpace X] :
    Countable X := by
  by_contra h
  have : Uncountable X := ⟨h⟩
  have : T1Space X := HasCofiniteTopology.t1
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  apply not_subpara_of_common_point hpq _ hs
  intro A B ha hb
  have aux {x : X} {s : Set X} (h : s ∈ 𝓝 x) : sᶜ.Countable := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    exact ((hc.out V).mp ho ⟨x, hx⟩).countable.mono (compl_subset_compl.mpr hv)
  have hn : (⋃ n, (A n)ᶜ ∪ (B n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (aux (ha n)).union (aux (hb n))
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hn.mono h))
  exact ⟨x, fun n ↦ ⟨by_contra fun ha ↦ hx (mem_iUnion.mpr ⟨n, .inl ha⟩),
    by_contra fun hb ↦ hx (mem_iUnion.mpr ⟨n, .inr hb⟩)⟩⟩

end NetworkPairs

end TopologyByExample
