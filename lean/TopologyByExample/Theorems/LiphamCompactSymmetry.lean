/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Separation.Connected
import Mathlib.Tactic.TypeStar

/-!
# Disjoint dense sets in compact and σ-compact homogeneous spaces

An infinite compact homogeneous space has as many pairwise disjoint dense sets as
points. An uncountable σ-compact homogeneous space has two disjoint dense sets.
These facts obstruct homogeneity of locally connected Lipham spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped Function

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem small_union_finite {Y : Type u} [Infinite Y] {I : Type u} (hi : #I < #Y)
    (s : I → Set X) (hs : ∀ i, (s i).Finite) : #(⋃ i, s i) < #Y := by
  rcases lt_or_eq_of_le (aleph0_le_mk Y) with h | h
  · refine (mk_iUnion_le s).trans_lt (mul_lt_of_lt h.le hi (lt_of_le_of_lt ?_ h))
    exact ciSup_le' fun i ↦ (hs i).countable.le_aleph0
  · have : Finite I := mk_lt_aleph0_iff.mp (hi.trans_eq h.symm)
    rw [← h]
    exact mk_lt_aleph0_iff.mpr (finite_iUnion hs).to_subtype

private theorem colour_compact [HomogeneousSpace X] {K T B : Set X} [Infinite K]
    (hk : IsCompact K) (ht : #T ≤ #K) (hb : #B < #K) :
    ∃ A : K → Set X, Pairwise (Disjoint on A) ∧ ∀ c,
      T ⊆ closure (A c) ∧ Disjoint (A c) B ∧ #(A c) ≤ #K := by
  obtain ⟨j⟩ := (Cardinal.le_def T K).mp ht
  let target : K → X := Function.extend j Subtype.val Subtype.val
  choose e he using fun p : K × K ↦ HomogeneousSpace.out p.1.val (target p.2)
  let I := K × Finset (K × K)
  have hi : #I = #K := by
    simp only [I, mk_prod, lift_id, mk_finset_of_infinite, mul_eq_self (aleph0_le_mk K)]
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  let block (i : I) (x : K) := (fun p ↦ e p x.val) '' (i.2 : Set (K × K))
  have step (i : I) (prev : ∀ j, j < i → K) :
      ∃ x, Disjoint (block i x) B ∧
        ∀ j (hj : j < i), Disjoint (block i x) (block j (prev j hj)) := by
    let used := B ∪ ⋃ j : Iio i, block j.val (prev j j.property)
    have hused : #used < #K :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk K) hb
        (small_union_finite ((mk_Iio_lt i hord).trans_eq hi) _
          (fun j ↦ j.val.2.finite_toSet.image _)))
    let bad (p : i.2) := e p.val ⁻¹' used
    have hbad : #(⋃ p, bad p) < #K := by
      refine (mk_iUnion_le bad).trans_lt (mul_lt_of_lt (aleph0_le_mk K)
        (mk_lt_aleph0.trans_le (aleph0_le_mk K)) (lt_of_le_of_lt ?_ hused))
      exact ciSup_le' fun p ↦ mk_preimage_of_injective _ _ (e p.val).injective
    obtain ⟨x, hx, hn⟩ := Set.not_subset.mp
      (show ¬K ⊆ ⋃ p, bad p from fun h ↦ hbad.not_ge (mk_le_mk_of_subset h))
    have hdis : Disjoint (block i ⟨x, hx⟩) used := by
      refine disjoint_left.mpr ?_
      rintro _ ⟨p, hp, rfl⟩ hz
      exact hn (mem_iUnion.mpr ⟨⟨p, hp⟩, hz⟩)
    exact ⟨⟨x, hx⟩, hdis.mono_right subset_union_left, fun j hj ↦
      hdis.mono_right (fun _ hz ↦ Or.inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hz⟩))⟩
  let f : I → K := wellFounded_lt.fix fun i prev ↦ (step i prev).choose
  have spec (i : I) : Disjoint (block i (f i)) B ∧
      ∀ j, j < i → Disjoint (block i (f i)) (block j (f j)) := by
    have heq : f i = (step i (fun j _ ↦ f j)).choose := by
      unfold f
      rw [WellFounded.fix_eq]
    rw [heq]
    exact (step i (fun j _ ↦ f j)).choose_spec
  let A (c : K) := ⋃ F : Finset (K × K), block (c, F) (f (c, F))
  refine ⟨A, ?_, ?_⟩
  · intro c d hcd
    refine disjoint_iUnion_left.mpr fun F ↦ disjoint_iUnion_right.mpr fun G ↦ ?_
    have hn : (c, F) ≠ (d, G) := fun h ↦ hcd (congrArg Prod.fst h)
    exact (lt_or_gt_of_ne hn).elim (fun hl ↦ ((spec _).2 _ hl).symm) ((spec _).2 _)
  · intro c
    refine ⟨?_, disjoint_iUnion_left.mpr fun F ↦ (spec (c, F)).1, ?_⟩
    · have hne : (K ∩ ⋂ p, e p ⁻¹' closure (A c)).Nonempty := by
        refine hk.inter_iInter_nonempty _ (fun p ↦ isClosed_closure.preimage
          (e p).continuous) fun F ↦ ⟨_, (f (c, F)).property, ?_⟩
        exact mem_iInter₂.mpr fun p hp ↦ subset_closure (mem_iUnion.mpr ⟨F, p, hp, rfl⟩)
      obtain ⟨x, hx, hx'⟩ := hne
      intro y hy
      have hy' : e (⟨x, hx⟩, j ⟨y, hy⟩) x ∈ closure (A c) := mem_iInter.mp hx' _
      simpa only [he, target, j.injective.extend_apply] using hy'
    · refine (mk_iUnion_le _).trans (mul_le_of_le (aleph0_le_mk K) ?_ (ciSup_le' ?_))
      · simp only [mk_finset_of_infinite, mk_prod, lift_id, mul_eq_self (aleph0_le_mk K), le_refl]
      · exact fun F ↦ mk_image_le.trans (mk_lt_aleph0.le.trans (aleph0_le_mk K))

/-- Every infinite compact homogeneous space has as many disjoint dense subsets as points. -/
theorem disjoint_dense_of_compact_homogeneous [Infinite X] [CompactSpace X]
    [HomogeneousSpace X] :
    ∃ A : X → Set X, Pairwise (Disjoint on A) ∧ ∀ c, Dense (A c) := by
  have : Infinite (Set.univ : Set X) := Set.infinite_univ.to_subtype
  obtain ⟨A, hp, hd⟩ := colour_compact (B := ∅) (T := Set.univ)
    (isCompact_univ (X := X)) le_rfl (mk_lt_aleph0.trans_le (aleph0_le_mk _))
  refine ⟨fun x ↦ A ⟨x, trivial⟩, fun x y h ↦ hp ?_, fun x z ↦ (hd ⟨x, trivial⟩).1 trivial⟩
  exact fun hxy ↦ h (congrArg Subtype.val hxy)

/-- Every uncountable σ-compact homogeneous space has two disjoint dense subsets. -/
theorem disjoint_dense_of_sigmaCompact_homogeneous [Uncountable X] [SigmaCompactSpace X]
    [HomogeneousSpace X] :
    ∃ A B : Set X, Dense A ∧ Dense B ∧ Disjoint A B := by
  have hX : ℵ₀ < #X := aleph0_lt_mk_iff.mpr inferInstance
  by_cases hlarge : ∃ K : Set X, IsCompact K ∧ #X ≤ #K
  · obtain ⟨K, hk, hcard⟩ := hlarge
    have : Infinite K := aleph0_le_mk_iff.mp (hX.le.trans hcard)
    obtain ⟨A, hp, hd⟩ := colour_compact (B := ∅) (T := Set.univ)
      hk (mk_univ.trans_le hcard) (mk_lt_aleph0.trans_le (aleph0_le_mk _))
    obtain ⟨x, y, hxy⟩ := exists_pair_ne K
    exact ⟨A x, A y, fun _ ↦ (hd x).1 trivial, fun _ ↦ (hd y).1 trivial, hp hxy⟩
  push Not at hlarge
  have larger (t : Cardinal.{u}) (ht : t < #X) :
      ∃ K : Set X, IsCompact K ∧ max ℵ₀ t < #K := by
    by_contra! hn
    have h := mk_iUnion_le_lift (compactCovering X)
    simp only [iUnion_compactCovering, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
    exact (max_lt hX ht).not_ge (h.trans (mul_le_of_le (le_max_left _ _) (le_max_left _ _)
      (ciSup_le' fun n ↦ hn _ (isCompact_compactCovering X n))))
  let State := {q : Set X × Set X // Disjoint q.1 q.2 ∧ #q.1 < #X ∧ #q.2 < #X}
  have step (n : ℕ) (q : State) : ∃ r : State, q.val ≤ r.val ∧
      compactCovering X n ⊆ closure r.val.1 ∧ compactCovering X n ⊆ closure r.val.2 := by
    let T := compactCovering X n
    have ht : #T < #X := hlarge T (isCompact_compactCovering X n)
    let B := q.val.1 ∪ q.val.2
    have hb : #B < #X := (mk_union_le _ _).trans_lt
      (add_lt_of_lt hX.le q.property.2.1 q.property.2.2)
    obtain ⟨K, hk, hcard⟩ := larger _ (max_lt ht hb)
    obtain ⟨hi, ht', hb'⟩ := (max_lt_iff.mp hcard).imp_right max_lt_iff.mp
    have : Infinite K := aleph0_le_mk_iff.mp hi.le
    obtain ⟨A, hp, hd⟩ := colour_compact hk ht'.le hb'
    obtain ⟨x, y, hxy⟩ := exists_pair_ne K
    have hsmall (c : K) : #(A c) < #X := (hd c).2.2.trans_lt (hlarge _ hk)
    have hdis : Disjoint (q.val.1 ∪ A x) (q.val.2 ∪ A y) := by
      refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨q.property.1, ?_⟩,
        disjoint_union_right.mpr ⟨?_, hp hxy⟩⟩
      · exact (hd y).2.1.symm.mono_left subset_union_left
      · exact (hd x).2.1.mono_right subset_union_right
    refine ⟨⟨(q.val.1 ∪ A x, q.val.2 ∪ A y), hdis,
      (mk_union_le _ _).trans_lt (add_lt_of_lt hX.le q.property.2.1 (hsmall x)),
      (mk_union_le _ _).trans_lt (add_lt_of_lt hX.le q.property.2.2 (hsmall y))⟩,
      ⟨subset_union_left, subset_union_left⟩, ?_, ?_⟩
    · exact (hd x).1.trans (closure_mono subset_union_right)
    · exact (hd y).1.trans (closure_mono subset_union_right)
  have he : #(∅ : Set X) < #X := mk_lt_aleph0.trans hX
  let q : ℕ → State := Nat.rec ⟨(∅, ∅), disjoint_empty _, he, he⟩
    fun n r ↦ (step n r).choose
  have hm : Monotone fun n ↦ (q n).val :=
    monotone_nat_of_le_succ fun n ↦ (step n (q n)).choose_spec.1
  refine ⟨⋃ n, (q n).val.1, ⋃ n, (q n).val.2, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := exists_mem_compactCovering x
    exact closure_mono (subset_iUnion _ (n + 1)) ((step n (q n)).choose_spec.2.1 hn)
  · intro x
    obtain ⟨n, hn⟩ := exists_mem_compactCovering x
    exact closure_mono (subset_iUnion _ (n + 1)) ((step n (q n)).choose_spec.2.2 hn)
  · refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
    exact (q (max n m)).property.1.mono (hm (le_max_left n m)).1 (hm (le_max_right n m)).2

private theorem no_disjoint_dense [LocallyConnectedSpace X] [Nontrivial X]
    [BiconnectedSpace X] [T1Space X] {A B : Set X} (ha : Dense A)
    (hb : Dense B) (hd : Disjoint A B) : False := by
  have : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  have big {S : Set X} (hd : Dense S) (hs : S.Subsingleton) : False := by
    have he : S = Set.univ := hs.isClosed.closure_eq.symm.trans hd.closure_eq
    exact not_subsingleton X (subsingleton_univ_iff.mp (he ▸ hs))
  have hc : Dense Aᶜ := hb.mono hd.subset_compl_left
  exact (BiconnectedSpace.partition_subsingleton A Aᶜ
    (isPreconnected_of_dense_of_preirreducible ha)
    (isPreconnected_of_dense_of_preirreducible hc) disjoint_compl_right
    (union_compl_self _)).elim (big ha) (big hc)

/-- A compact locally connected nondegenerate biconnected T₁ space is not homogeneous. -/
theorem not_homogeneous_of_compact_locallyConnected_biconnected
    [CompactSpace X] [LocallyConnectedSpace X] [Nontrivial X]
    [BiconnectedSpace X] [T1Space X] : ¬HomogeneousSpace X := by
  intro hhom
  have : Infinite X := PreconnectedSpace.infinite
  obtain ⟨A, hp, hd⟩ := disjoint_dense_of_compact_homogeneous (X := X)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact no_disjoint_dense (hd x) (hd y) (hp hxy)

/-- A σ-compact homogeneous locally connected nondegenerate biconnected T₁ space is
countable. -/
theorem countable_of_sigmaCompact_homogeneous_locallyConnected_biconnected
    [SigmaCompactSpace X] [HomogeneousSpace X] [LocallyConnectedSpace X] [Nontrivial X]
    [BiconnectedSpace X] [T1Space X] : Countable X := by
  by_contra h
  have : Uncountable X := not_countable_iff.mp h
  obtain ⟨_, _, ha, hb, hd⟩ := disjoint_dense_of_sigmaCompact_homogeneous (X := X)
  exact no_disjoint_dense ha hb hd

end TopologyByExample
