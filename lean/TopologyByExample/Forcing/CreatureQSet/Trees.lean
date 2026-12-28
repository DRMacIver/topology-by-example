/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Poset
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.PartitionForcing.Different.Trees
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Operations on trees of labels

We record how the immediate successors of nodes behave when a tree is restricted to the nodes
comparable with a given one, and when the labels at each node are restricted to a given set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M] {p q s t v : ZFSet.{u}}

/-- The subtree of the nodes all of whose labels are allowed by the relation `H`. -/
def prune (p H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ s ∈ p, ∀ d ∈ ZFSet.omega.{u}, snoc s d ⊆ t → ZFSet.pair s d ∈ H) p

/-- The pruned tree is contained in the tree. -/
theorem prune_sub {H : ZFSet.{u}} : prune p H ⊆ p := ZFSet.sep_subset

/-- A sequence of positive length is an extension of a shorter one by a number. -/
theorem exists_last (ht : t ∈ natSeqs.{u}) (h : 0 < lh t) :
    ∃ s ∈ natSeqs.{u}, ∃ d : ℕ, t = snoc s (zfNat d) ∧ lh t = lh s + 1 := by
  obtain ⟨s, hs, hst, hl⟩ := exists_cut (n := lh t - 1) ht (by omega)
  obtain ⟨hd, h'⟩ := exists_snoc_subset_of_ssubset hs ht hst (by rintro rfl; omega)
  obtain ⟨d, hd'⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega ht hd)
  rw [hd'] at h'
  have hsn := snoc_mem_finSeqs hs (zfNat_mem_omega.{u} d)
  refine ⟨s, hs, d, (eq_of_lh hsn ht h' ?_).symm, by omega⟩
  rw [Params.lh_snoc hs]
  omega

/-- Initial segments of an extension by one number. -/
theorem sub_snoc_iff (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u}) {d : ℕ} :
    s ⊆ snoc t (zfNat d) ↔ s ⊆ t ∨ s = snoc t (zfNat d) := by
  have hsn := snoc_mem_finSeqs ht (zfNat_mem_omega.{u} d)
  refine ⟨fun h ↦ ?_, ?_⟩
  · by_cases hl : lh s ≤ lh t
    · exact .inl (sub_of_lh hs ht hsn h (subset_snoc _ _) hl)
    · exact .inr (eq_of_lh hs hsn h (by rw [Params.lh_snoc ht]; omega))
  · rintro (h | rfl)
    exacts [fun _ hx ↦ subset_snoc _ _ (h hx), fun _ h ↦ h]

/-- Extensions by numbers are different for different nodes or numbers. -/
theorem snoc_eq_iff (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u}) {d e : ℕ} :
    snoc s (zfNat d) = snoc t (zfNat e) ↔ s = t ∧ d = e := by
  refine ⟨fun h ↦ ?_, fun ⟨h, h'⟩ ↦ h ▸ h' ▸ rfl⟩
  have hl : lh s = lh t := by
    have := congrArg lh h
    rw [Params.lh_snoc hs, Params.lh_snoc ht] at this
    omega
  have hsn := snoc_mem_finSeqs ht (zfNat_mem_omega.{u} e)
  obtain rfl := eq_of_lh hs ht (sub_of_lh hs ht hsn (h ▸ subset_snoc _ _) (subset_snoc _ _) hl.le)
    hl.ge
  exact ⟨rfl, zfNat_injective (snoc_inj hs (zfNat_mem_omega d) (zfNat_mem_omega e) h)⟩

namespace Params

variable {D : Params M} {T Y : ZFSet.{u}}

/-- A tree of nodes without maximal nodes. -/
structure IsTree (D : Params M) (p : ZFSet.{u}) : Prop where
  sub : p ⊆ D.full
  ne : ∅ ∈ p
  down : ∀ t ∈ p, ∀ s ∈ natSeqs.{u}, s ⊆ t → s ∈ p
  next : ∀ t ∈ p, ∃ d : ℕ, snoc t (zfNat d) ∈ p

/-- Conditions are trees. -/
theorem IsCond.tree (h : D.IsCond T Y p) : D.IsTree p := ⟨h.sub, h.ne, h.down, h.next⟩

namespace IsTree

/-- Nodes are finite sequences. -/
theorem seq (h : D.IsTree p) (ht : t ∈ p) : t ∈ natSeqs.{u} := full_sub (h.sub ht)

/-- Every node has extensions of all larger lengths. -/
theorem exists_above (h : D.IsTree p) (ht : t ∈ p) {n : ℕ} (hn : lh t ≤ n) :
    ∃ v ∈ p, t ⊆ v ∧ lh v = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨t, ht, fun _ h ↦ h, rfl⟩
  | succ n _ ih =>
    obtain ⟨v, hv, htv, hl⟩ := ih
    obtain ⟨d, hd⟩ := h.next v hv
    exact ⟨_, hd, fun _ hx ↦ subset_snoc _ _ (htv hx), by rw [lh_snoc (h.seq hv), hl]⟩

/-- Induction on the nodes above a given level. -/
theorem induction (h : D.IsTree p) {Q : ZFSet.{u} → Prop} (h0 : Q ∅)
    (hs : ∀ t ∈ p, ∀ d : ℕ, snoc t (zfNat d) ∈ p → Q t → Q (snoc t (zfNat d))) : ∀ t ∈ p, Q t := by
  have key (n : ℕ) : ∀ t ∈ p, lh t = n → Q t := by
    induction n with
    | zero =>
      intro t ht hl
      rwa [← eq_of_lh empty_mem_finSeqs_omega (h.seq ht) (ZFSet.empty_subset _) (by omega)]
    | succ n ih =>
      intro t ht hl
      obtain ⟨s, hsS, d, rfl, hl'⟩ := exists_last (h.seq ht) (by omega)
      have hsp := h.down _ ht s hsS (subset_snoc _ _)
      exact hs s hsp d ht (ih s hsp (by omega))
  exact fun t ht ↦ key _ t ht rfl

end IsTree

/-! ### Pruning -/

/-- Extensions of nodes of the pruned tree. -/
theorem snoc_mem_prune {H : ZFSet.{u}} (h : D.IsTree p) (ht : t ∈ prune p H) {d : ℕ} :
    snoc t (zfNat d) ∈ prune p H ↔ snoc t (zfNat d) ∈ p ∧ ZFSet.pair t (zfNat d) ∈ H := by
  obtain ⟨htp, htH⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.trans (and_congr_right fun hd ↦
    ⟨fun hH ↦ hH t htp _ (zfNat_mem_omega d) fun _ h ↦ h, fun hH s hs e he hse ↦ ?_⟩)
  obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
  have hsS := h.seq hs
  rcases (sub_snoc_iff (snoc_mem_finSeqs hsS he) (h.seq htp)).mp hse with h' | h'
  · exact htH s hs _ he h'
  · obtain ⟨rfl, rfl⟩ := (snoc_eq_iff hsS (h.seq htp)).mp h'
    exact hH

/-- The labels in the pruned tree. -/
theorem mem_lab_prune {H : ZFSet.{u}} (h : D.IsTree p) (ht : t ∈ prune p H) {d : ℕ} :
    d ∈ nums (lab (prune p H) t) ↔ d ∈ nums (lab p t) ∧ ZFSet.pair t (zfNat d) ∈ H := by
  rw [mem_nums_lab, mem_nums_lab, snoc_mem_prune h ht]

/-- A pruned tree is a tree if some label is allowed at each node. -/
theorem IsTree.prune {H : ZFSet.{u}} (h : D.IsTree p)
    (hH : ∀ t ∈ p, ∃ d : ℕ, snoc t (zfNat d) ∈ p ∧ ZFSet.pair t (zfNat d) ∈ H) :
    D.IsTree (prune p H) where
  sub := fun _ ht ↦ h.sub (prune_sub ht)
  ne := by
    refine ZFSet.mem_sep.mpr ⟨h.ne, fun s hs d hd hsd ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    have := lh_mono (snoc_mem_finSeqs (h.seq hs) hd) empty_mem_finSeqs_omega hsd
    rw [lh_snoc (h.seq hs), lh_empty] at this
    omega
  down := fun t ht s hs hst ↦ by
    obtain ⟨htp, htH⟩ := ZFSet.mem_sep.mp ht
    exact ZFSet.mem_sep.mpr ⟨h.down t htp s hs hst, fun v hv d hd hvd ↦
      htH v hv d hd fun _ hx ↦ hst (hvd hx)⟩
  next := fun t ht ↦ (hH t (prune_sub ht)).imp fun _ hd ↦ (snoc_mem_prune h ht).mpr hd

/-- Pruning is an operation of the model. -/
theorem prune_mem {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}} (hp : p ∈ V)
    (hH : H ∈ V) : CreatureQSet.prune p H ∈ V := by
  refine sep_mem_of_definable ?_ hp
  zfdef [definable_snoc]
  exact snoc_mem_model

/-! ### Cones -/

/-- The labels in a cone above its node. -/
theorem lab_cone (hts : s ⊆ t) : nums (lab (subtreeAt p s) t) = nums (lab p t) :=
  Set.ext fun _ ↦ by
    rw [mem_nums_lab, mem_nums_lab, mem_subtreeAt]
    exact and_iff_left (.inr fun _ h ↦ subset_snoc _ _ (hts h))

/-- The nodes of a tree comparable with one of its nodes form a tree. -/
theorem IsTree.isTree_cone (h : D.IsTree p) (hs : s ∈ p) : D.IsTree (subtreeAt p s) where
  sub := fun _ ht ↦ h.sub (subtreeAt_subset ht)
  ne := mem_subtreeAt.mpr ⟨h.ne, .inl (ZFSet.empty_subset _)⟩
  down := fun t ht v hv hvt ↦ by
    obtain ⟨htp, ht⟩ := mem_subtreeAt.mp ht
    refine mem_subtreeAt.mpr ⟨h.down t htp v hv hvt, ?_⟩
    rcases ht with ht | ht
    · exact .inl fun _ hx ↦ ht (hvt hx)
    · exact finSeqs_prefix_linear hv (h.seq hs) (h.seq htp) hvt ht
  next := fun t ht ↦ by
    obtain ⟨htp, ht⟩ := mem_subtreeAt.mp ht
    by_cases hst : s ⊆ t
    · obtain ⟨d, hd⟩ := h.next t htp
      exact ⟨d, mem_subtreeAt.mpr ⟨hd, .inr fun _ hx ↦ subset_snoc _ _ (hst hx)⟩⟩
    · have hts := ht.resolve_right hst
      have hlt : lh t < lh s := by
        by_contra hl
        exact hst (sub_of_comparable (h.seq hs) (h.seq htp) (.inr hts) (by omega))
      obtain ⟨v, hv, htv, hvs, hl⟩ := exists_between (h.seq htp) (h.seq hs) hts hlt
      obtain ⟨v', hv', d, rfl, hl'⟩ := exists_last hv (by omega)
      have : t = v' := eq_of_lh (h.seq htp) hv' (sub_of_lh (h.seq htp) hv' hv htv
        (subset_snoc _ _) (by omega)) (by omega)
      subst this
      exact ⟨d, mem_subtreeAt.mpr ⟨h.down s hs _ hv hvs, .inl hvs⟩⟩

/-- Nodes in a cone which are long enough extend its node. -/
theorem IsTree.sub_of_cone (h : D.IsTree p) (hs : s ∈ p) (ht : t ∈ subtreeAt p s)
    (hl : lh s ≤ lh t) : s ⊆ t := by
  obtain ⟨htp, ht⟩ := mem_subtreeAt.mp ht
  exact sub_of_comparable (h.seq hs) (h.seq htp) ht.symm hl

/-- The nodes of a condition comparable with one of its nodes form a condition. -/
theorem IsCond.isCond_cone (h : D.IsCond T Y p) (hs : s ∈ p) : D.IsCond T Y (subtreeAt p s) := by
  have ht := h.tree.isTree_cone hs
  refine ⟨ht.sub, ht.ne, ht.down, ht.next, fun n ↦ ?_, fun l hl ↦ ?_⟩
  · obtain ⟨k, hk⟩ := h.big n
    refine ⟨max k (lh s), fun t ht hkt hT ↦ ?_⟩
    rw [lab_cone (h.tree.sub_of_cone hs ht (by omega))]
    exact hk t (subtreeAt_subset ht) (by omega) hT
  · obtain ⟨k, hk⟩ := h.right l hl
    refine ⟨max k (lh s), fun t ht hkt hT ↦ ?_⟩
    obtain ⟨d, hd, hr⟩ := hk t (subtreeAt_subset ht) (by omega) hT
    refine ⟨d, mem_nums_lab.mp ?_, hr⟩
    rw [lab_cone (h.tree.sub_of_cone hs ht (by omega))]
    exact mem_nums_lab.mpr hd

/-! ### Counting nodes -/

/-- There are at most `∏ i < n, N i` nodes of length `n`. -/
theorem encard_level_le (D : Params M) (n : ℕ) :
    {t | t ∈ D.full ∧ lh t = n}.encard ≤ (∏ i ∈ Finset.range n, D.N i : ℕ) := by
  induction n with
  | zero =>
    rw [Finset.prod_range_zero, Nat.cast_one, ← Set.encard_singleton (∅ : ZFSet.{u})]
    refine Set.encard_le_encard fun t ⟨ht, hl⟩ ↦ ?_
    exact (eq_of_lh empty_mem_finSeqs_omega (full_sub ht) (ZFSet.empty_subset _) (by omega)).symm
  | succ n ih =>
    have hs : {t | t ∈ D.full ∧ lh t = n + 1} ⊆ (fun q : ZFSet.{u} × ℕ ↦ snoc q.1 (zfNat q.2)) ''
        ({t | t ∈ D.full ∧ lh t = n} ×ˢ {d | d < D.N n}) := by
      rintro t ⟨ht, hl⟩
      obtain ⟨s, hs, d, rfl, hl'⟩ := exists_last (full_sub ht) (by omega)
      have hsf := full_down ht hs (subset_snoc _ _)
      have hn : lh s = n := by omega
      exact ⟨(s, d), ⟨⟨hsf, hn⟩, hn ▸ (snoc_mem_full hsf).mp ht⟩, rfl⟩
    have hN : {d | d < D.N n}.encard = D.N n := by
      have : {d | d < D.N n} = (Finset.range (D.N n) : Set ℕ) := by ext; simp
      rw [this, Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
    refine (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans ?_)
    rw [Set.encard_prod, hN, Finset.prod_range_succ, Nat.cast_mul]
    gcongr

/-- There are finitely many nodes of each length. -/
theorem finite_level (D : Params M) (n : ℕ) : {t | t ∈ D.full ∧ lh t = n}.Finite :=
  Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (D.encard_level_le n))

end Params

end TopologyByExample.Forcing.CreatureQSet
