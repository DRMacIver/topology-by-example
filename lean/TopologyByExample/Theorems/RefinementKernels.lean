/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Data.Set.Card
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete kernels from open refinements

A submetacompact space is a D-space if it has an open cover such
that every closed subset of the space contained in one member is
a D-space. For each refining cover handle the finite multiplicities
in increasing order. On the closed remainder the points of least
multiplicity split into a discrete family of closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X : Type*} [TopologicalSpace X] {N : X → Set X}

private def Covered (N : X → Set X) (D : Set X) := ⋃ d ∈ D, N d

omit [TopologicalSpace X] in
private theorem covered_mono {A B : Set X} (h : A ⊆ B) :
    Covered N A ⊆ Covered N B :=
  biUnion_mono h fun _ _ ↦ subset_rfl

private theorem covered_open (hn : ∀ x, x ∈ N x ∧ IsOpen (N x)) (D : Set X) :
    IsOpen (Covered N D) :=
  isOpen_biUnion fun x _ ↦ (hn x).2

private def Select (N : X → Set X) (R A : Set X) : Prop :=
  ∃ D ⊆ R, IsClosed D ∧ IsDiscrete D ∧ R ∩ A ⊆ Covered N D

private theorem select_piece (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    {F : Set X} (hf : IsClosed F) (h : VanDouwenDSpace F) :
    ∃ D ⊆ F, IsClosed D ∧ IsDiscrete D ∧ F ⊆ Covered N D := by
  obtain ⟨D, hd, he, hcov⟩ := h (fun x ↦ Subtype.val ⁻¹' N x) fun x ↦
    ⟨(hn x).1, (hn x).2.preimage continuous_subtypeVal⟩
  refine ⟨Subtype.val '' D, image_subset_iff.mpr (fun x _ ↦ x.property),
    hf.isClosedEmbedding_subtypeVal.isClosedMap _ hd,
    he.image IsEmbedding.subtypeVal.isInducing, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, hx⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ (⟨x, hx⟩ : F)))
  exact mem_iUnion₂.mpr ⟨d.val, mem_image_of_mem _ hd, hx⟩

private def Star (V : Set (Set X)) (x : X) : Set (Set X) := {v ∈ V | x ∈ v}

private def BoundedOrder (V : Set (Set X)) (m : ℕ) :=
  {x | (Star V x).Finite ∧ (Star V x).ncard ≤ m}

variable {U V : Set (Set X)}

private theorem select_minimal (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    (hv : OpenRefinement U V)
    (hu : ∀ u ∈ U, ∀ F : Set X, IsClosed F → F ⊆ u → VanDouwenDSpace F)
    {m : ℕ} {R : Set X} (hr : IsClosed R) (hmin : ∀ x ∈ R, x ∉ BoundedOrder V m) :
    Select N R (BoundedOrder V (m + 1)) := by
  classical
  let I := {s : Set (Set X) // s ⊆ V ∧ s.Finite ∧ s.ncard = m + 1}
  let F (s : I) := R \ ⋃₀ (V \ s.val)
  have hc (s : I) : IsClosed (F s) :=
    hr.sdiff (isOpen_sUnion fun v hv' ↦ hv.isOpen v hv'.1)
  have eq (s : I) {x : X} (hx : x ∈ F s) : Star V x = s.val := by
    have h : Star V x ⊆ s.val := fun v h ↦
      by_contra fun hv ↦ hx.2 (mem_sUnion.mpr ⟨v, ⟨h.1, hv⟩, h.2⟩)
    exact eq_of_subset_of_ncard_le h (s.property.2.2.le.trans (Nat.lt_of_not_ge
      fun he ↦ hmin x hx.1 ⟨s.property.2.1.subset h, he⟩)) s.property.2.1
  have ker (s : I) : ∃ D ⊆ F s, IsClosed D ∧ IsDiscrete D ∧ F s ⊆ Covered N D := by
    obtain ⟨v, hvs⟩ := Set.nonempty_of_ncard_ne_zero (s.property.2.2.symm ▸
      Nat.succ_ne_zero m : s.val.ncard ≠ 0)
    obtain ⟨u, hu', hvu⟩ := hv.refines _ (s.property.1 hvs)
    refine select_piece hn (hc s) (hu _ hu' _ (hc s) fun x hx ↦ hvu ?_)
    exact (show v ∈ Star V x from (eq s hx).symm ▸ hvs).2
  choose D hsub hdc hdd hcov using ker
  have hs : (⋃ s, D s) ⊆ R := iUnion_subset fun s ↦ (hsub s).trans sdiff_subset
  have closed (A : Set X) (ha : A ⊆ ⋃ s, D s) : IsClosed A := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    have hxr := closure_minimal (ha.trans hs) hr hx
    obtain ⟨s, hxv, hf, hm⟩ : ∃ s ⊆ Star V x, s.Finite ∧ s.ncard = m + 1 := by
      rcases (Star V x).finite_or_infinite with h | h
      · exact exists_subset_ncard_eq (Nat.lt_of_not_ge fun he ↦ hmin x hxr ⟨h, he⟩)
      exact h.exists_subset_ncard_eq _
    let i : I := ⟨s, hxv.trans (sep_subset ..), hf, hm⟩
    have ho : IsOpen (⋂ v ∈ s, v) := hf.isOpen_biInter fun v h ↦ hv.isOpen v (hxv h).1
    have hsmall : (⋂ v ∈ s, v) ∩ A ⊆ D i := by
      rintro y ⟨hy, hya⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (ha hya)
      have hle : s ⊆ j.val := by
        rw [← eq j (hsub j hj)]
        exact fun v h ↦ ⟨(hxv h).1, mem_iInter₂.mp hy v h⟩
      have hij : i = j := Subtype.ext
        (eq_of_subset_of_ncard_le hle (j.property.2.2.trans hm.symm).le j.property.2.1)
      exact hij.symm ▸ hj
    have hcl := isClosed_of_subset_discrete_closed hsmall (hdd i) (hdc i)
    exact (hcl.closure_subset_iff.mpr Subset.rfl
      (ho.inter_closure ⟨mem_iInter₂.mpr fun _ h ↦ (hxv h).2, hx⟩)).2
  refine ⟨_, hs, closed _ subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A ha ↦ ⟨A, closed A ha, inter_eq_left.mpr ha⟩), ?_⟩
  rintro x ⟨hx, hfin, hle⟩
  have he : (Star V x).ncard = m + 1 :=
    le_antisymm hle (Nat.lt_of_not_ge fun h ↦ hmin x hx ⟨hfin, h⟩)
  let i : I := ⟨Star V x, sep_subset .., hfin, he⟩
  apply covered_mono (subset_iUnion D i)
  refine hcov i ⟨hx, ?_⟩
  rintro ⟨v, ⟨hv, hn⟩, hxv⟩
  exact hn ⟨hv, hxv⟩

private theorem select_bounded (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    (hv : OpenRefinement U V)
    (hu : ∀ u ∈ U, ∀ F : Set X, IsClosed F → F ⊆ u → VanDouwenDSpace F)
    {R : Set X} (hr : IsClosed R) (m : ℕ) :
    Select N R (BoundedOrder V m) := by
  induction m with
  | zero =>
    refine ⟨∅, empty_subset _, isClosed_empty, subsingleton_empty.isDiscrete, ?_⟩
    rintro x ⟨-, hfin, hcard⟩
    obtain ⟨v, h, hx⟩ := Refinements.member hv.cover x
    exact ((ncard_pos hfin).mpr ⟨v, h, hx⟩).not_ge hcard |>.elim
  | succ m ih =>
    obtain ⟨D, hd, hc, he, hcov⟩ := ih
    obtain ⟨E, hsub, hec, hed, hsel⟩ := select_minimal hn hv hu (hr.sdiff (covered_open hn D))
      (m := m) (fun x hx h ↦ hx.2 (hcov ⟨hx.1, h⟩))
    refine ⟨D ∪ E, union_subset hd (hsub.trans sdiff_subset), hc.union hec,
      he.union hed hc hec, fun x hx ↦ ?_⟩
    by_cases h : x ∈ Covered N D
    · exact covered_mono subset_union_left h
    exact covered_mono subset_union_right (hsel ⟨⟨hx.1, h⟩, hx.2⟩)

private theorem select_countable (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    {A : ℕ → Set X} (hcov : ⋃ i, A i = univ)
    (h : ∀ i R, IsClosed R → Select N R (A i)) :
    ∃ D, IsClosed D ∧ IsDiscrete D ∧ Covered N D = univ := by
  classical
  let K := {D : Set X // IsClosed D ∧ IsDiscrete D}
  have step (n : ℕ) (D : K) : ∃ E : K, D.val ⊆ E.val ∧
      Covered N D.val ∩ E.val ⊆ D.val ∧ A n ⊆ Covered N E.val := by
    obtain ⟨B, hb, hc, he, hs⟩ := h n _ (covered_open hn D.val).isClosed_compl
    refine ⟨⟨D.val ∪ B, D.property.1.union hc, D.property.2.union he D.property.1 hc⟩,
      subset_union_left, ?_, fun x hx ↦ ?_⟩
    · rintro x ⟨hxc, hxd | hxb⟩
      · exact hxd
      exact (hb hxb hxc).elim
    by_cases hm : x ∈ Covered N D.val
    · exact covered_mono subset_union_left hm
    exact covered_mono subset_union_right (hs ⟨hm, hx⟩)
  choose f hf using step
  let D : ℕ → K := Nat.rec ⟨∅, isClosed_empty, subsingleton_empty.isDiscrete⟩ f
  have mono : Monotone fun n ↦ (D n).val :=
    monotone_nat_of_le_succ fun n ↦ (hf n (D n)).1
  let B := ⋃ n, (D n).val
  have cover (x : X) : ∃ n, x ∈ Covered N (D n).val := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.ge (mem_univ x))
    exact ⟨n + 1, (hf n (D n)).2.2 hn⟩
  have closed (S : Set X) (hs : S ⊆ B) : IsClosed S := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨n, hx'⟩ := cover x
    have hsub : Covered N (D n).val ∩ S ⊆ (D n).val := by
      rintro y ⟨hy, hys⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp (hs hys)
      induction m with
      | zero => exact False.elim hm
      | succ m ih =>
        rcases lt_or_ge m n with hlt | hle
        · exact mono hlt hm
        exact ih ((hf m (D m)).2.1 ⟨covered_mono (mono hle) hy, hm⟩)
    have hc := isClosed_of_subset_discrete_closed hsub (D n).property.2 (D n).property.1
    exact (hc.closure_subset_iff.mpr Subset.rfl
      ((covered_open hn _).inter_closure ⟨hx', hx⟩)).2
  refine ⟨B, closed B subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun S hs ↦ ⟨S, closed S hs, inter_eq_left.mpr hs⟩), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hx⟩ := cover x
  exact covered_mono (subset_iUnion (fun m ↦ (D m).val) n) hx

/-- A submetacompact space with an open cover whose members contain
only D-spaces as ambient closed subsets is a D-space. -/
theorem of_submetacompact_cover [h : SubmetacompactSpace X]
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (hu : ∀ u ∈ U, ∀ F : Set X, IsClosed F → F ⊆ u → VanDouwenDSpace F) :
    VanDouwenDSpace X := by
  intro N hn
  obtain ⟨V, hv, hf⟩ := h.refineCover U ho hc
  obtain ⟨f, hsur⟩ := exists_surjective_nat (ℕ × ℕ)
  apply select_countable hn (A := fun i ↦ BoundedOrder (V (f i).1) (f i).2)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hf x
    obtain ⟨i, hi⟩ := hsur (n, (Star (V n) x).ncard)
    exact mem_iUnion.mpr ⟨i, by rw [hi]; exact ⟨hn, le_rfl⟩⟩
  exact fun i _ hr ↦ select_bounded hn (hv _) hu hr _

variable [SubmetacompactSpace X] [T0Space X]

/-- Closed subsets contained in an open set way below the whole space are compact. -/
theorem of_submetacompact_coreCompact [CoreCompactSpace X] : VanDouwenDSpace X := by
  let W := {u : Set X | IsOpen u ∧ WayBelowOpen u univ}
  refine of_submetacompact_cover (U := W) (fun _ h ↦ h.1) ?_ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
    exact mem_sUnion.mpr ⟨u, ⟨hu, hw⟩, hx⟩
  intro u hu F hf hfu
  have : CompactSpace F := isCompact_iff_compactSpace.mp
    (SatQ.isCompact_of_wayBelowOpen hu.2 hfu (isOpen_univ.sdiff hf))
  exact of_compact_t0

/-- Compact neighbourhoods suffice, with no requirement that they be closed. -/
theorem of_submetacompact_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] :
    VanDouwenDSpace X := by
  let W := {u : Set X | IsOpen u ∧ ∃ K, IsCompact K ∧ u ⊆ K}
  refine of_submetacompact_cover (U := W) (fun _ h ↦ h.1) ?_ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    exact mem_sUnion.mpr ⟨interior K, ⟨isOpen_interior, K, hk, interior_subset⟩,
      mem_interior_iff_mem_nhds.mpr hx⟩
  intro u hu F hf hfu
  obtain ⟨K, hk, huK⟩ := hu.2
  have : CompactSpace F := isCompact_iff_compactSpace.mp
    (hk.of_isClosed_subset hf (hfu.trans huK))
  exact of_compact_t0

end TopologyByExample.VanDouwenDSpace
