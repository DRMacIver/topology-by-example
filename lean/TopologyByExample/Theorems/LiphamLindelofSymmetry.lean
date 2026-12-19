/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import Mathlib.Tactic.TypeStar

/-!
# Disjoint dense sets in homogeneous Lindelöf spaces under GCH

For an uncountable space, either countably many strictly smaller sets cover it or,
under GCH, there are only as many countable subsets as points. In the first case
we colour sets accumulating on successively larger targets. In the second we
colour countable sets of images of a single point and use Lindelöfness to prove
density. As a consequence a homogeneous Lindelöf locally connected Lipham space
must be countable under GCH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

namespace LindelofColouring

variable {X : Type u} [Uncountable X]

private theorem dichotomy (hgch : Cardinals.GCH.{u}) :
    (∃ T : ℕ → Set X, (∀ n, #(T n) < #X) ∧ ⋃ n, T n = Set.univ) ∨
    #{F : Set X | F.Countable} ≤ #X := by
  have hx : ℵ₀ < #X := aleph0_lt_mk_iff.mpr inferInstance
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt X
  have hi (x : X) : #(Iic x) < #X := mk_Iic_lt x hord hx.le
  by_cases hb : ∀ F : Set X, F.Countable → ∃ x, F ⊆ Iic x
  · right
    let S (x : X) := range (fun t : Set (Iic x) ↦ Subtype.val '' t)
    have hs (x : X) : #(S x) ≤ #X := by
      refine mk_range_le.trans ?_
      rw [mk_set]
      refine (power_le_power_left two_ne_zero (le_max_right ℵ₀ #(Iic x))).trans ?_
      rw [hgch _ (le_max_left _ _)]
      exact Order.succ_le_of_lt (max_lt hx (hi x))
    refine (mk_le_mk_of_subset ?_).trans ((mk_iUnion_le S).trans
      (mul_le_of_le hx.le le_rfl (ciSup_le' hs)))
    intro F hf
    obtain ⟨x, hxF⟩ := hb F hf
    refine mem_iUnion.mpr ⟨x, Subtype.val ⁻¹' F, ?_⟩
    dsimp only
    rw [image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.mpr hxF]
  · left
    push Not at hb
    obtain ⟨F, hfc, hf⟩ := hb
    have hne : F.Nonempty := by
      obtain ⟨x⟩ := (inferInstance : Nonempty X)
      obtain ⟨y, hy, -⟩ := Set.not_subset.mp (hf x)
      exact ⟨y, hy⟩
    obtain ⟨f, hfr⟩ := hfc.exists_eq_range hne
    refine ⟨fun n ↦ Iic (f n), fun n ↦ hi _, eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨y, hy, hn⟩ := Set.not_subset.mp (hf x)
    rw [hfr] at hy
    obtain ⟨n, rfl⟩ := hy
    exact mem_iUnion.mpr ⟨n, le_of_not_ge hn⟩

variable [TopologicalSpace X] [LindelofSpace X] [HomogeneousSpace X]

private theorem of_few_countable (h : #{F : Set X | F.Countable} ≤ #X) :
    ∃ A B : Set X, Dense A ∧ Dense B ∧ Disjoint A B := by
  have hx : ℵ₀ < #X := aleph0_lt_mk_iff.mpr inferInstance
  choose e he using fun x y : X ↦ HomogeneousSpace.out x y
  let I := X × X × {F : Set X // F.Countable}
  have hi : #I ≤ #X := by
    simp only [I, mk_prod, lift_id]
    exact mul_le_of_le hx.le le_rfl (mul_le_of_le hx.le le_rfl h)
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  let block (i : I) (z : X) := (fun x ↦ e x i.2.1 z) '' i.2.2.val
  have step (i : I) (prev : ∀ j, j < i → X) :
      ∃ z, ∀ j (hj : j < i), Disjoint (block i z) (block j (prev j hj)) := by
    let used := ⋃ j : Iio i, block j.val (prev j j.property)
    have hused : #used < #X := by
      refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt hx.le
        ((mk_Iio_lt i hord).trans_le hi) (lt_of_le_of_lt ?_ hx))
      exact ciSup_le' fun j ↦ (j.val.2.2.property.image _).le_aleph0
    let bad (x : i.2.2.val) := e x.val i.2.1 ⁻¹' used
    have hbad : #(⋃ x, bad x) < #X := by
      refine (mk_iUnion_le bad).trans_lt (mul_lt_of_lt hx.le
        (i.2.2.property.le_aleph0.trans_lt hx) (lt_of_le_of_lt ?_ hused))
      exact ciSup_le' fun x ↦ mk_preimage_of_injective _ _ (e x.val i.2.1).injective
    obtain ⟨z, hz⟩ := nonempty_compl.mpr (show (⋃ x, bad x) ≠ Set.univ by
      intro h
      rw [h, mk_univ] at hbad
      exact hbad.false)
    refine ⟨z, fun j hj ↦ disjoint_left.mpr ?_⟩
    rintro _ ⟨x, hxi, rfl⟩ hu
    exact hz (mem_iUnion.mpr ⟨⟨x, hxi⟩, mem_iUnion.mpr ⟨⟨j, hj⟩, hu⟩⟩)
  let f : I → X := wellFounded_lt.fix fun i prev ↦ (step i prev).choose
  have spec (i : I) : ∀ j, j < i → Disjoint (block i (f i)) (block j (f j)) := by
    have heq : f i = (step i (fun j _ ↦ f j)).choose := by
      unfold f
      rw [WellFounded.fix_eq]
    rw [heq]
    exact (step i (fun j _ ↦ f j)).choose_spec
  let A (c : X) := ⋃ p : X × {F : Set X // F.Countable}, block (c, p) (f (c, p))
  have hd (c : X) : Dense (A c) := by
    intro y
    have hne : (Set.univ ∩ ⋂ x, e x y ⁻¹' closure (A c)).Nonempty := by
      refine isLindelof_univ.inter_iInter_nonempty _ (fun x ↦ isClosed_closure.preimage
        (e x y).continuous) fun F hf ↦ ⟨f (c, y, ⟨F, hf⟩), trivial, ?_⟩
      exact mem_iInter₂.mpr fun x hxf ↦ subset_closure
        (mem_iUnion.mpr ⟨(y, ⟨F, hf⟩), x, hxf, rfl⟩)
    obtain ⟨x, -, hxi⟩ := hne
    have hy : e x y x ∈ closure (A c) := mem_iInter.mp hxi x
    rwa [he] at hy
  obtain ⟨c, d, hcd⟩ := exists_pair_ne X
  refine ⟨A c, A d, hd c, hd d, disjoint_iUnion_left.mpr fun F ↦
    disjoint_iUnion_right.mpr fun G ↦ ?_⟩
  have hn : (c, F) ≠ (d, G) := fun h ↦ hcd (congrArg Prod.fst h)
  exact (lt_or_gt_of_ne hn).elim (fun hl ↦ (spec _ _ hl).symm) (spec _ _)

private theorem one_colour (T : ℕ → Set X) (ht : ∀ n, #(T n) < #X)
    (hu : ⋃ n, T n = Set.univ) (n : ℕ) {B : Set X} (hb : #B < #X) :
    ∃ A : Set X, #A < #X ∧ Disjoint A B ∧ T n ⊆ closure A := by
  have hx : ℵ₀ < #X := aleph0_lt_mk_iff.mpr inferInstance
  let μ := max ℵ₀ #B
  have hi : ℵ₀ ≤ μ := le_max_left _ _
  have hl : μ < #X := max_lt hx hb
  have hex : ∃ k, μ < #(T k) := by
    by_contra! hn
    have h := mk_iUnion_le_lift T
    simp only [hu, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
    exact hl.not_ge (h.trans (mul_le_of_le hi hi (ciSup_le' hn)))
  obtain ⟨k, hk⟩ := hex
  have hacc : ∃ a : X, ∀ V : Set X, IsOpen V → a ∈ V → μ < #(V ∩ T k : Set X) := by
    by_contra! hn
    choose V ho hv hm using hn
    obtain ⟨s, hsc, hs⟩ := isLindelof_univ.elim_countable_subcover V ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
    have hsub : T k ⊆ ⋃ x ∈ s, V x ∩ T k := by
      intro z hz
      obtain ⟨x, hsx, hxz⟩ := mem_iUnion₂.mp (hs (mem_univ z))
      exact mem_iUnion₂.mpr ⟨x, hsx, hxz, hz⟩
    exact hk.not_ge ((mk_le_mk_of_subset hsub).trans ((mk_biUnion_le _ s).trans
      (mul_le_of_le hi (hsc.le_aleph0.trans hi) (ciSup_le' fun x ↦ hm x.val))))
  obtain ⟨a, ha⟩ := hacc
  choose e he using fun y : X ↦ HomogeneousSpace.out a y
  let A := ⋃ y ∈ T n, e y '' T k
  refine ⟨A \ B, ?_, disjoint_sdiff_left, ?_⟩
  · refine (mk_le_mk_of_subset sdiff_subset).trans_lt ((mk_biUnion_le _ _).trans_lt
      (mul_lt_of_lt hx.le (ht n) (lt_of_le_of_lt ?_ (ht k))))
    exact ciSup_le' fun _ ↦ mk_image_le
  · intro y hy
    rw [mem_closure_iff]
    intro U ho hu
    have h := ha (e y ⁻¹' U) (ho.preimage (e y).continuous)
      (show e y a ∈ U by rwa [he])
    have hns : ¬(e y ⁻¹' U ∩ T k : Set X) ⊆ e y ⁻¹' B := fun hs ↦ h.not_ge
      ((mk_le_mk_of_subset hs).trans
        ((mk_preimage_of_injective _ _ (e y).injective).trans (le_max_right _ _)))
    obtain ⟨z, ⟨hz, hzk⟩, hzb⟩ := Set.not_subset.mp hns
    exact ⟨e y z, hz, mem_iUnion₂.mpr ⟨y, hy, z, hzk, rfl⟩, hzb⟩

private theorem of_small_cover (T : ℕ → Set X) (ht : ∀ n, #(T n) < #X)
    (hu : ⋃ n, T n = Set.univ) :
    ∃ A B : Set X, Dense A ∧ Dense B ∧ Disjoint A B := by
  have hX : ℵ₀ < #X := aleph0_lt_mk_iff.mpr inferInstance
  have small {A B : Set X} (ha : #A < #X) (hb : #B < #X) : #(A ∪ B : Set X) < #X :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt hX.le ha hb)
  let State := {q : Set X × Set X // Disjoint q.1 q.2 ∧ #q.1 < #X ∧ #q.2 < #X}
  have step (n : ℕ) (q : State) : ∃ r : State, q.val ≤ r.val ∧
      T n ⊆ closure r.val.1 ∧ T n ⊆ closure r.val.2 := by
    obtain ⟨A, ha, hda, hta⟩ := one_colour T ht hu n q.property.2.2
    have ha' := small q.property.2.1 ha
    obtain ⟨B, hb, hdb, htb⟩ := one_colour T ht hu n ha'
    have hdis : Disjoint (q.val.1 ∪ A) (q.val.2 ∪ B) :=
      disjoint_union_right.mpr ⟨disjoint_union_left.mpr ⟨q.property.1, hda⟩, hdb.symm⟩
    exact ⟨⟨(q.val.1 ∪ A, q.val.2 ∪ B), hdis, ha', small q.property.2.2 hb⟩,
      ⟨subset_union_left, subset_union_left⟩, hta.trans (closure_mono subset_union_right),
      htb.trans (closure_mono subset_union_right)⟩
  have he : #(∅ : Set X) < #X := mk_lt_aleph0.trans hX
  let q : ℕ → State := Nat.rec ⟨(∅, ∅), disjoint_empty _, he, he⟩
    fun n r ↦ (step n r).choose
  have hm : Monotone fun n ↦ (q n).val :=
    monotone_nat_of_le_succ fun n ↦ (step n (q n)).choose_spec.1
  refine ⟨⋃ n, (q n).val.1, ⋃ n, (q n).val.2, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hu x
    exact closure_mono (subset_iUnion _ (n + 1)) ((step n (q n)).choose_spec.2.1 hn)
  · intro x
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hu x
    exact closure_mono (subset_iUnion _ (n + 1)) ((step n (q n)).choose_spec.2.2 hn)
  · refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
    exact (q (max n m)).property.1.mono (hm (le_max_left n m)).1 (hm (le_max_right n m)).2

end LindelofColouring

open LindelofColouring

variable {X : Type u} [TopologicalSpace X] [LindelofSpace X] [HomogeneousSpace X]

/-- Under GCH, every uncountable homogeneous Lindelöf space has two disjoint dense sets. -/
theorem disjoint_dense_of_lindelof_homogeneous_gch [Uncountable X] (hgch : Cardinals.GCH.{u}) :
    ∃ A B : Set X, Dense A ∧ Dense B ∧ Disjoint A B := by
  rcases dichotomy (X := X) hgch with ⟨T, ht, hu⟩ | h
  · exact of_small_cover T ht hu
  · exact of_few_countable h

/-- Under GCH, every homogeneous Lindelöf locally connected nondegenerate biconnected
T₁ space is countable. -/
theorem countable_of_lindelof_homogeneous_locallyConnected_biconnected_gch
    [LocallyConnectedSpace X] [Nontrivial X] [BiconnectedSpace X] [T1Space X]
    (hgch : Cardinals.GCH.{u}) : Countable X := by
  by_contra h
  have : Uncountable X := not_countable_iff.mp h
  have : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨A, _, ha, hb, hd⟩ := disjoint_dense_of_lindelof_homogeneous_gch (X := X) hgch
  have big {S : Set X} (hs : Dense S) (ht : S.Subsingleton) : False := by
    have he : S = Set.univ := ht.isClosed.closure_eq.symm.trans hs.closure_eq
    exact not_subsingleton X (subsingleton_univ_iff.mp (he ▸ ht))
  have hc : Dense Aᶜ := hb.mono hd.subset_compl_left
  exact (BiconnectedSpace.partition_subsingleton A Aᶜ
    (isPreconnected_of_dense_of_preirreducible ha)
    (isPreconnected_of_dense_of_preirreducible hc) disjoint_compl_right
    (union_compl_self _)).elim (big ha) (big hc)

/-- Under GCH, homogeneous Lindelöf locally connected nondegenerate biconnected
T₁ spaces are separable. -/
theorem separable_of_lindelof_homogeneous_locallyConnected_biconnected_gch
    [LocallyConnectedSpace X] [Nontrivial X] [BiconnectedSpace X] [T1Space X]
    (hgch : Cardinals.GCH.{u}) : SeparableSpace X := by
  have : Countable X := countable_of_lindelof_homogeneous_locallyConnected_biconnected_gch hgch
  infer_instance

end TopologyByExample
