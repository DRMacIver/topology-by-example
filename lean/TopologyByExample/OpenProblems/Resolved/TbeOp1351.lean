/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.HL
import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Cover
import TopologyByExample.Theorems.PfaCharacter.Local
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.Consolidated.TbeOp0381
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.Separation

/-!
# Countable local bases in completely normal compacta

Use the incidence principle from TBE-OP-4911. Following a boundary argument of
Tall, consider the boundary of an open Fσ set. Unless the boundary has isolated
points it satisfies the countable chain condition, by the open tests used in
TBE-OP-1341. Thus every nonempty such boundary has a relative Gδ point.
Traces on the open set give a local Δ-base.

For the power-homogeneous case use the countable support argument from
Arhangel’skiĭ, van Mill and Ridderbos, *A new bound on the cardinality of power
homogeneous compacta*, Theorem 2.2, and Ridderbos, *Cardinality restrictions
on power homogeneous T₅ compacta*, Lemma 2.2. Countable π-character everywhere
then gives a nonempty Gδ with empty interior unless there is an isolated point.
A closed Gδ inside it is itself a boundary, so this yields a Gδ point of the
whole space. Countable support now transfers countable character to every point.
The model used here is stronger than the power inequality in Ridderbos’s
Corollary 3.8.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1351

open CompactHausdorff CompactHausdorff.Radiality PearlTopologyProceedings1
open RecentProgress3Part1 SpmAndArxivSurveys

variable {X : Type} [TopologicalSpace X]

private def Delta (x : X) : Prop :=
  ∃ P : Set (Set X), P.Countable ∧ (∀ U ∈ P, IsOpen U ∧ U.Nonempty ∧ x ∈ closure U) ∧
    ∀ W : Set X, IsOpen W → x ∈ W → ∃ U ∈ P, U ⊆ W

section Boundary

variable [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (h : Forcing.IncidenceTable.Principle)

include h

private theorem boundary_ccc {B : Set X} (hc : IsClosed B)
    (hn : ∀ x : B, ¬ IsOpen ({x} : Set B))
    (ht : ∀ {J : Type} (V : J → Set X), (∀ j, IsOpen (V j)) →
      (∀ j, (V j ∩ B).Nonempty) →
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) → Countable J) :
    ∀ S : Set (Set B), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  by_contra hu
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ S) :=
    Cardinals.Standard.mk_omegaOne.le.trans (aleph_one_le_iff.mpr
      (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hu))))
  have ex (i : OmegaOne) : ∃ O D : Set X, IsOpen O ∧
      (Subtype.val : B → X) ⁻¹' O = (e i).val ∧ D ⊆ B ∧ closure D ⊆ O ∧ D.Infinite := by
    obtain ⟨hi, x, hx⟩ := ho _ (e i).property
    obtain ⟨O, hopen, he⟩ := isOpen_induced_iff.mp hi
    have hx' : x.val ∈ O := show x ∈ Subtype.val ⁻¹' O from he.symm ▸ hx
    obtain ⟨W, hw, hwc, hwo⟩ := exists_mem_nhds_isClosed_subset (hopen.mem_nhds hx')
    refine ⟨O, W ∩ B, hopen, he, inter_subset_right,
      (closure_minimal inter_subset_left hwc).trans hwo, fun hf ↦ hn x ?_⟩
    apply isOpen_singleton_of_finite_mem_nhds x (continuous_subtypeVal.continuousAt hw)
    exact (hf.preimage (Subtype.val_injective.injOn)).subset fun y hy ↦ ⟨hy, y.property⟩
  choose O D hopen he hb hsub hinf using ex
  choose E hE _ V hV hbase using fun i ↦ open_tests (hinf i)
  have hB (i) : closure (E i) ⊆ B := closure_minimal ((hE i).trans (hb i)) hc
  have hO (i) : closure (E i) ⊆ O i := (closure_mono (hE i)).trans (hsub i)
  refine disjoint_tests (.inl h.1.1) (fun i ↦ closure (E i))
    (fun i ↦ ⟨O i, hopen i, hO i, fun j hj ↦ ?_⟩)
    (fun p ↦ V p.1 p.2) (fun p ↦ (hV _ _).2.mono inter_subset_left) hbase ?_
  · refine disjoint_left.mpr fun y hy hy' ↦ ?_
    let z : B := ⟨y, hB j hy'⟩
    exact disjoint_left.mp (hd (e i).property (e j).property
      (Subtype.val_injective.ne (e.injective.ne hj.symm)))
      (he i ▸ (show z ∈ Subtype.val ⁻¹' O i from hy))
      (he j ▸ (show z ∈ Subtype.val ⁻¹' O j from hO j hy'))
  · intro J u
    exact ht (fun j ↦ V (u j).1 (u j).2) (fun j ↦ (hV _ _).1)
      fun j ↦ (hV _ _).2.mono (inter_subset_inter_right _ ((hE _).trans (hb _)))

private theorem boundary_point {F : Set X} (hc : IsClosed F) (hg : IsGδ F)
    (hne : (F ∩ closure Fᶜ).Nonempty) :
    ∃ x ∈ F ∩ closure Fᶜ, ∃ H : Set X, IsGδ H ∧ closure Fᶜ ∩ H = {x} := by
  let B := F ∩ closure Fᶜ
  have hb : IsClosed B := hc.inter isClosed_closure
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  have aux : ∃ x : B, IsGδ ({x} : Set B) := by
    by_cases hi : ∃ x : B, IsOpen ({x} : Set B)
    · obtain ⟨x, hx⟩ := hi
      exact ⟨x, hx.isGδ⟩
    push Not at hi
    obtain ⟨P, ho, hp⟩ := hg.eq_iInter_nat
    have cov : Fᶜ ⊆ ⋃ i, (P i)ᶜ := by rw [hp, compl_iInter]
    have : CompletelyNormalSpace B := IsInducing.subtypeVal.completelyNormalSpace
    have : HereditarilyLindelofSpace B := hereditarilyLindelof_of_incidence h
      (boundary_ccc h hb hi (countable_disjoint hc _ (fun i ↦ (ho i).isClosed_compl.isCompact)
        (fun i ↦ disjoint_compl_left.mono_right (hp.symm ▸ iInter_subset P i)) cov))
    have : PerfectlyNormalSpace B :=
      perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
    exact ⟨⟨_, hne.choose_spec⟩, isClosed_singleton.isGδ⟩
  obtain ⟨x, hx⟩ := aux
  obtain ⟨U, hu, hu'⟩ := hx.eq_iInter_nat
  choose V hv he using fun n ↦ isOpen_induced_iff.mp (hu n)
  refine ⟨x, x.property, F ∩ ⋂ n, V n, hg.inter (IsGδ.iInter_of_isOpen hv), ?_⟩
  have eq : ∀ y : B, y.val ∈ ⋂ n, V n ↔ y = x := by
    intro y
    change y ∈ Subtype.val ⁻¹' (⋂ n, V n) ↔ _
    simp_rw [preimage_iInter, he, ← hu', mem_singleton_iff]
  exact Subset.antisymm (fun y hy ↦ congrArg Subtype.val
    ((eq ⟨y, hy.2.1, hy.1⟩).mp hy.2.2))
    (singleton_subset_iff.mpr ⟨x.property.2, x.property.1, (eq x).mpr rfl⟩)

end Boundary

section DeltaPoint

variable [CompactSpace X] [T2Space X]

private theorem trace_delta {F H : Set X} {x : X} (hc : IsClosed F) (hg : IsGδ H)
    (he : closure Fᶜ ∩ H = {x}) : Delta x := by
  let K := closure Fᶜ
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hx : x ∈ K ∩ H := he.symm ▸ mem_singleton _
  let y : K := ⟨x, hx.1⟩
  have hy : IsGδ ({y} : Set K) := by
    have : {y} = (Subtype.val : K → X) ⁻¹' H := by
      refine Subset.antisymm (singleton_subset_iff.mpr hx.2) fun z hz ↦ Subtype.ext ?_
      exact show z.val ∈ ({x} : Set X) from he ▸ (show z.val ∈ K ∩ H from ⟨z.property, hz⟩)
    rw [this]
    exact hg.preimage continuous_subtypeVal
  have : (𝓝 y).IsCountablyGenerated :=
    countable_character_of_isGδ hy (x := ⟨y, rfl⟩) inferInstance
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  choose V hv heq using fun n ↦ isOpen_induced_iff.mp (hu n).2
  let P (n) := V n ∩ Fᶜ
  refine ⟨range P, countable_range P, ?_, fun W hw hxw ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    have hxv : x ∈ V n := show y ∈ Subtype.val ⁻¹' V n from (heq n).symm ▸ (hu n).1
    have hm : x ∈ closure (P n) := by
      refine mem_closure_iff.mpr fun O ho hxo ↦ ?_
      obtain ⟨z, ⟨hz, hz'⟩, hzf⟩ :=
        mem_closure_iff.mp hx.1 _ (ho.inter (hv n)) ⟨hxo, hxv⟩
      exact ⟨z, hz, hz', hzf⟩
    exact ⟨(hv n).inter hc.isOpen_compl,
      (mem_closure_iff.mp hm _ isOpen_univ (mem_univ _)).mono inter_subset_right, hm⟩
  obtain ⟨n, hn⟩ := hb.mem_iff.mp ((hw.preimage continuous_subtypeVal).mem_nhds
    (show y ∈ Subtype.val ⁻¹' W from hxw))
  refine ⟨P n, mem_range_self n, fun z hz ↦ ?_⟩
  rw [← heq n] at hn
  exact hn (show (⟨z, subset_closure hz.2⟩ : K) ∈ Subtype.val ⁻¹' V n from hz.1)

private theorem local_boundary {W : Set X} (ho : IsOpen W) (hi : W.Infinite) :
    ∃ F : Set X, IsClosed F ∧ IsGδ F ∧ (F ∩ closure Fᶜ).Nonempty ∧ Fᶜ ⊆ W := by
  have := hi.to_subtype
  obtain ⟨e, he⟩ := exists_topology_isEmbedding_nat W
  let d : ℕ → X := Subtype.val ∘ e
  have hd : IsEmbedding d := IsEmbedding.subtypeVal.comp he
  have hn : ¬ closure (range d) ⊆ range d := by
    intro hs
    exact infinite_range_of_injective hd.injective
      ((isClosed_of_closure_subset hs).isCompact.finite hd.isInducing.isDiscrete_range)
  obtain ⟨y, hy, hyr⟩ := not_subset.mp hn
  let L := insert y Wᶜ
  have hL : IsClosed L := isClosed_singleton.union ho.isClosed_compl
  have hmiss (n) : d n ∉ L := by
    rintro (h | h)
    · exact hyr ⟨n, h⟩
    exact h (e n).property
  choose f h0 h1 _ using fun n ↦ exists_continuous_zero_one_of_isClosed hL
    isClosed_singleton (disjoint_singleton_right.mpr (hmiss n))
  let F := ⋂ n, (f n) ⁻¹' ({0} : Set ℝ)
  have hl : L ⊆ F := subset_iInter fun n _ hx ↦ h0 n hx
  refine ⟨F, isClosed_iInter fun n ↦ isClosed_singleton.preimage (f n).continuous,
    IsGδ.iInter fun n ↦ isClosed_singleton.isGδ.preimage (f n).continuous,
    ⟨y, hl (mem_insert _ _), closure_mono (range_subset_iff.mpr fun n hn ↦ ?_) hy⟩,
    fun z hz ↦ by_contra fun h ↦ hz (hl (mem_insert_of_mem _ h))⟩
  exact zero_ne_one ((show f n (d n) = 0 from mem_iInter.mp hn n).symm.trans (h1 n rfl))

private theorem delta_dense [CompletelyNormalSpace X] (h : Forcing.IncidenceTable.Principle)
    {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) : ∃ x ∈ V, Delta x := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨W, hw, hx, hwv⟩ :=
    normal_exists_closure_subset isClosed_singleton hv (singleton_subset_iff.mpr hp)
  by_cases hf : W.Finite
  · obtain ⟨x, hx', ho⟩ := exists_isOpen_singleton_of_isOpen_finite hf ⟨p, hx rfl⟩ hw
    refine ⟨x, hwv (subset_closure hx'), {{x}}, countable_singleton _, ?_,
      fun U _ hu ↦ ⟨_, rfl, singleton_subset_iff.mpr hu⟩⟩
    rintro _ rfl
    exact ⟨ho, singleton_nonempty _, subset_closure rfl⟩
  obtain ⟨F, hc, hg, hb, hs⟩ := local_boundary hw hf
  obtain ⟨x, hxb, H, hH, he⟩ := boundary_point h hc hg hb
  exact ⟨x, hwv (closure_mono hs hxb.2), trace_delta hc hH he⟩

/-- The positive consistency direction of TBE-OP-1351. -/
public theorem proved1351 (h : Forcing.IncidenceTable.Principle) :
    PearlClassic1CompactT5PointCountableDeltaBase := by
  intro X t hi hc ht
  obtain ⟨x, _, hx⟩ := delta_dense h (isOpen_univ (X := X)) univ_nonempty
  exact ⟨x, hx⟩

end DeltaPoint

private def PiPoint (x : X) : Prop :=
  ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) ∧
    ∀ V : Set X, IsOpen V → x ∈ V → ∃ n, U n ⊆ V

private theorem pi_dense [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (h : Forcing.IncidenceTable.Principle) {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ x ∈ V, PiPoint x := by
  obtain ⟨x, hx, P, hc, ho, hr⟩ := delta_dense h hv hne
  obtain ⟨W, hw, _⟩ := hr _ isOpen_univ (mem_univ x)
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  refine ⟨x, hx, U, fun n ↦ ⟨(ho _ (mem_range_self n)).1,
    (ho _ (mem_range_self n)).2.1⟩, fun O hO hxo ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hr O hO hxo
  exact ⟨n, hn⟩

section Chain

variable [CompactSpace X] [T2Space X] [Nonempty X]

/-- In a crowded compactum of countable π-character, a maximal nested family
of open sets admits a countable subfamily with nowhere dense intersection. -/
private theorem thin (hp : ∀ x : X, PiPoint x) (hn : ∀ x : X, ¬ IsOpen ({x} : Set X)) :
    ∃ G : Set X, IsGδ G ∧ G.Nonempty ∧ interior G = ∅ := by
  let A := {s : Set X // IsOpen s ∧ s.Nonempty}
  let R (s t : A) := closure s.val ⊆ t.val
  let a : A := ⟨univ, isOpen_univ, univ_nonempty⟩
  obtain ⟨M, hm, ha⟩ := (show IsChain R {a} from IsChain.singleton).exists_maxChain
  have : Nonempty M := ⟨⟨a, ha rfl⟩⟩
  let V (s : M) := s.val.val
  have no_lower (W : Set X) (hw : IsOpen W) (hne : W.Nonempty)
      (hs : ∀ i, W ⊆ V i) : False := by
    obtain ⟨p, hwp⟩ := hne
    obtain ⟨q, hwq, hq⟩ : ∃ q ∈ W, q ≠ p := by
      by_contra! hh
      exact hn p (((subset_singleton_iff.mpr hh).antisymm
        (singleton_subset_iff.mpr hwp)) ▸ hw)
    obtain ⟨T, ht, hqt, htw⟩ := normal_exists_closure_subset isClosed_singleton
      (hw.sdiff (isClosed_singleton (x := p))) (singleton_subset_iff.mpr ⟨hwq, hq⟩)
    let t : A := ⟨T, ht, q, hqt rfl⟩
    have ht' : t ∈ M := hm.maximal_isChain.2
      (hm.1.insert (fun i hi _ ↦ Or.inl (show R t i from
        htw.trans (sdiff_subset.trans (hs ⟨i, hi⟩))))) (subset_insert t M) (mem_insert _ _)
    exact (htw (subset_closure (hs ⟨t, ht'⟩ hwp))).2 rfl
  have smaller (i : M) : ∃ j, closure (V j) ⊆ V i := by
    by_contra! h
    apply no_lower (V i) i.val.property.1 i.val.property.2
    intro j
    by_cases he : i = j
    · exact he ▸ subset_rfl
    exact subset_closure.trans ((hm.1 i.property j.property
      (Subtype.val_injective.ne he)).resolve_right (h j))
  have dir : Directed (· ⊇ ·) (fun i ↦ closure (V i)) := by
    intro i j
    by_cases he : i = j
    · exact ⟨i, subset_rfl, he ▸ subset_rfl⟩
    rcases hm.1 i.property j.property (Subtype.val_injective.ne he) with h | h
    · exact ⟨i, subset_rfl, h.trans subset_closure⟩
    exact ⟨j, h.trans subset_closure, subset_rfl⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun i ↦ closure (V i)) dir (fun i ↦ i.val.property.2.mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have hxv (i) : x ∈ V i := by
    obtain ⟨j, hj⟩ := smaller i
    exact hj (mem_iInter.mp hx j)
  obtain ⟨U, hu, hr⟩ := hp x
  have ex (n) : ∃ i, ¬ U n ⊆ V i := by
    by_contra! h
    exact no_lower _ (hu n).1 (hu n).2 h
  choose f hf using ex
  refine ⟨⋂ n, V (f n), IsGδ.iInter_of_isOpen (fun n ↦ (f n).val.property.1),
    ⟨x, mem_iInter.mpr fun _ ↦ hxv _⟩, ?_⟩
  by_contra h
  apply no_lower _ isOpen_interior (ne_empty_iff_nonempty.mp h)
  intro i
  obtain ⟨n, hn⟩ := hr _ i.val.property.1 (hxv i)
  have hne : f n ≠ i := by rintro he; exact hf n (he.symm ▸ hn)
  have hlt := (hm.1 (f n).property i.property (Subtype.val_injective.ne hne)).resolve_right
    (fun hs ↦ hf n (hn.trans (subset_closure.trans hs)))
  exact interior_subset.trans ((iInter_subset _ n).trans (subset_closure.trans hlt))

end Chain

private theorem exists_singleton [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    [Nonempty X] (h : Forcing.IncidenceTable.Principle) (hp : ∀ x : X, PiPoint x) :
    ∃ x : X, IsGδ ({x} : Set X) := by
  by_cases hi : ∃ x : X, IsOpen ({x} : Set X)
  · obtain ⟨x, hx⟩ := hi
    exact ⟨x, hx.isGδ⟩
  push Not at hi
  obtain ⟨G, hg, ⟨p, hpg⟩, he⟩ := thin hp hi
  obtain ⟨U, ho, hu⟩ := hg.eq_iInter_nat
  rw [hu] at hpg
  choose K hc hkg hpk hd using fun n ↦ Solutions.TbeOp0080.exists_isClosed_isGδ_mem_disjoint
    (ho n).isClosed_compl (notMem_compl_iff.mpr (mem_iInter.mp hpg n))
  have hs : (⋂ n, K n) ⊆ G := by
    rw [hu]
    exact iInter_mono fun n ↦ disjoint_compl_right_iff_subset.mp (hd n)
  have hh : closure (⋂ n, K n)ᶜ = univ := by
    have hi : interior (⋂ n, K n) = ∅ := eq_empty_of_subset_empty ((interior_mono hs).trans he.le)
    rw [closure_compl, hi, compl_empty]
  obtain ⟨x, _, H, hH, heq⟩ := boundary_point h (isClosed_iInter hc) (IsGδ.iInter hkg)
    ⟨p, mem_iInter.mpr hpk, hh.symm ▸ mem_univ _⟩
  rw [hh, univ_inter] at heq
  exact ⟨x, heq ▸ hH⟩

section Power

variable {I : Type} [T2Space X]

/-- A local π-base at one output coordinate determines it on a countable
set of input coordinates, as in Arhangel'skiĭ, van Mill and Ridderbos. -/
private theorem support (g : (I → X) ≃ₜ (I → X)) (i : I) (y : I → X)
    (hp : PiPoint (g y i)) :
    ∃ S : Set I, S.Countable ∧ ∀ z, EqOn z y S → g z i = g y i := by
  classical
  obtain ⟨U, hu, hr⟩ := hp
  choose u hmem using fun n ↦ (hu n).2
  let b (x : X) := g.symm (update (g y) i x)
  have hb : Continuous b := g.symm.continuous.comp (continuous_const.update i continuous_id)
  have hf : Continuous (fun z ↦ g z i) := (continuous_apply i).comp g.continuous
  have ex (n) : ∃ s : Finset I, ∀ z, EqOn z (b (u n)) s → g z i ∈ U n := by
    have hbu : g (b (u n)) i ∈ U n := by simpa [b] using hmem n
    obtain ⟨s, O, ho, hs⟩ := isOpen_pi_iff.mp ((hu n).1.preimage hf) _ hbu
    exact ⟨s, fun z hz ↦ hs fun j hj ↦ (hz hj).symm ▸ (ho j hj).2⟩
  choose s hs using ex
  let S := ⋃ n, (s n : Set I)
  refine ⟨S, countable_iUnion fun n ↦ (s n).countable_toSet, fun z hz ↦ ?_⟩
  let c (x : X) (j : I) := if j ∈ S then b x j else z j
  have hcy : c (g y i) = z := by
    funext j
    by_cases hj : j ∈ S
    · simp [c, b, hj, hz hj]
    simp only [c, ite_eq_right hj]
  have hcc : Continuous c := by
    refine continuous_pi fun j ↦ ?_
    by_cases hj : j ∈ S
    · simp only [c, ite_eq_left hj]
      exact (continuous_apply j).comp hb
    simp only [c, ite_eq_right hj]
    exact continuous_const
  by_contra hn
  obtain ⟨V, W, hv, hw, hvz, hwy, hd⟩ := t2_separation hn
  obtain ⟨n, hn⟩ := hr _ (hw.inter (hv.preimage (hf.comp hcc)))
    ⟨hwy, show g (c (g y i)) i ∈ V by rwa [hcy]⟩
  have hgs : g (c (u n)) i ∈ U n := hs n _ fun j hj ↦
    ite_eq_left (show j ∈ S from mem_iUnion.mpr ⟨n, hj⟩)
  exact disjoint_left.mp hd (hn (hmem n)).2 (hn hgs).1

/-- Ridderbos's countable closure argument, using the same open test on
each of the finitely many coordinates near a constant point. -/
private theorem pi_all [CompactSpace X] [CompletelyNormalSpace X]
    (h : Forcing.IncidenceTable.Principle) (hh : IsHomogeneousSpace (I → X))
    (i : I) (q : X) : PiPoint q := by
  classical
  obtain ⟨p, _, U, hu, hr⟩ := pi_dense h (isOpen_univ (X := X)) ⟨q, mem_univ _⟩
  obtain ⟨g, hg⟩ := hh (fun _ ↦ p) (fun _ ↦ q)
  let f (y : I → X) := g y i
  have hf : Continuous f := (continuous_apply i).comp g.continuous
  have hfo : IsOpenMap f := (isOpenMap_eval i).comp g.isOpenMap
  have ex (n : ℕ) (s : Finset I) : ∃ y : I → X, (∀ j ∈ s, y j ∈ U n) ∧ PiPoint (f y) := by
    obtain ⟨x, hx⟩ := (hu n).2
    obtain ⟨_, ⟨y, hy, rfl⟩, hp⟩ := pi_dense h
      (hfo _ (isOpen_set_pi s.finite_toSet (s := fun _ ↦ U n) fun _ _ ↦ (hu n).1))
      ((show ((s : Set I).pi (fun _ ↦ U n)).Nonempty from
        ⟨fun _ ↦ x, fun _ _ ↦ hx⟩).image f)
    exact ⟨y, hy, hp⟩
  choose y hy hp using ex
  choose S hs hdet using fun n s ↦ support g i _ (hp n s)
  obtain ⟨M, _, hm, hcl⟩ := ScreenableDowker.exists_countable_closed S hs (countable_singleton i)
  let T := {s : Finset I // (s : Set I) ⊆ M}
  have ht : Countable T := by
    change Countable ↥{s : Finset I | (s : Set I) ⊆ M}
    apply countable_coe_iff.mpr
    exact Set.MapsTo.countable_of_injOn (f := fun t : Finset I ↦ (t : Set I))
      (t := {s | s.Finite ∧ s ⊆ M}) (fun t h ↦ ⟨t.finite_toSet, h⟩)
      Finset.coe_injective.injOn (countable_ofPred_finite_subset hm)
  have : Nonempty T := ⟨⟨∅, by simp⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × T × ℕ)
  choose V hv href using hp
  refine ⟨fun n ↦ V (e n).1 (e n).2.1 (e n).2.2, fun _ ↦ hv _ _ _, fun W hw hq ↦ ?_⟩
  have hfp : f (fun _ ↦ p) ∈ W := by simpa [f, hg] using hq
  obtain ⟨J, O, ho, hJ⟩ := isOpen_pi_iff.mp (hw.preimage hf) _ hfp
  obtain ⟨n, hn⟩ := hr (⋂ j ∈ J, O j)
    (isOpen_biInter_finset fun j hj ↦ (ho j hj).1)
    (mem_iInter₂.mpr fun j hj ↦ (ho j hj).2)
  let t : T := ⟨J.filter (· ∈ M), fun j hj ↦ (Finset.mem_filter.mp hj).2⟩
  let z (j : I) := if j ∈ M then y n t j else p
  have hz : f z ∈ W := by
    refine hJ fun j hj ↦ ?_
    by_cases hj' : j ∈ M
    · rw [show z j = y n t j from ite_eq_left hj']
      exact mem_iInter₂.mp (hn (hy n t j (Finset.mem_filter.mpr ⟨hj, hj'⟩))) j hj
    rw [show z j = p from ite_eq_right hj']
    exact (ho j hj).2
  have heq : f z = f (y n t) := hdet n t z fun _ hj ↦ ite_eq_left (hcl n _ t.property hj)
  obtain ⟨m, hmw⟩ := href n t W hw (heq ▸ hz)
  obtain ⟨k, hk⟩ := he (n, t, m)
  exact ⟨k, by simpa only [hk] using hmw⟩

end Power

/-- The positive consistency direction of TBE-OP-1026. -/
public theorem proved1026 (h : Forcing.IncidenceTable.Principle) :
    PowerHomogeneousHereditarilyNormalCompactFirstCountable := by
  rintro X t hc ht hn ⟨I, ⟨i⟩, hh⟩
  apply firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints
  intro x
  have : Nonempty X := ⟨x⟩
  have hp := pi_all h hh i
  obtain ⟨p, hpg⟩ := exists_singleton h hp
  obtain ⟨g, hg⟩ := hh (fun _ ↦ p) (fun _ ↦ x)
  have hx : PiPoint (g (fun _ ↦ p) i) := by rw [hg]; exact hp x
  obtain ⟨S, hs, hdet⟩ := support g i _ hx
  let r (y : X) := g.symm (fun _ ↦ y)
  have hr : Continuous r := g.symm.continuous.comp (continuous_pi fun _ ↦ continuous_id)
  have hxr : r x = fun _ ↦ p := by simpa only [r, ← hg] using g.symm_apply_apply (fun _ ↦ p)
  have he : {x} = ⋂ j ∈ S, (fun y ↦ r y j) ⁻¹' {p} := by
    refine Subset.antisymm (singleton_subset_iff.mpr
      (mem_iInter₂.mpr fun j _ ↦ congrFun hxr j)) fun y hy ↦ ?_
    have heq := hdet (r y) fun j hj ↦ mem_iInter₂.mp hy j hj
    simpa only [r, g.apply_symm_apply, hg, mem_singleton_iff] using heq
  rw [he]
  exact IsGδ.biInter hs fun j _ ↦ hpg.preimage ((continuous_apply j).comp hr)

/-- The homogeneous case, TBE-OP-0795. -/
public theorem proved0795 (h : Forcing.IncidenceTable.Principle) :
    HomogeneousHereditarilyNormalCompactFirstCountable := by
  intro X t hc ht hn hh
  refine proved1026 h X hc ht hn ⟨Unit, inferInstance, fun x y ↦ ?_⟩
  choose g hg using fun i ↦ hh (x i) (y i)
  exact ⟨Homeomorph.piCongrRight g, funext hg⟩

/-- The cardinal bound in TBE-OP-0415 in the same model. -/
public theorem proved0415 (h : Forcing.IncidenceTable.Principle) :
    CarlsonVanMillT5HomogeneousCompactumCardLeContinuum := by
  intro X t hc ht hh
  have := proved0795 h X hc inferInstance inferInstance hh
  exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

end TopologyByExample.OpenProblems.Resolved.TbeOp1351
