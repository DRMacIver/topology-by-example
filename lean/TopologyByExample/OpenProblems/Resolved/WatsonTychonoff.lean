/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.Consolidated.GeneralLayer037
import TopologyByExample.Theorems.SparseTwin007

/-!
# A countable Tychonoff space without a T₁-complement

Start with countably many points dense in a Cantor cube of weight continuum. Process the
columns in order, preserving the realization of all finite patterns. Whenever a set is
already discrete, we can modify a fresh column to keep a point outside that set away from
it. Because the continuum has uncountable cofinality, any discrete set in the resulting
countable space was already discrete at some earlier stage. Thus it is closed. The
obstruction to a T₁-complement from TBE-OP-1298 now applies. It follows Tkachenko,
Tkachuk, Wilson and Yaschenko, *No submaximal topology on a countable set is
T₁-complementary*, Proc. Amer. Math. Soc. 128 (2000), 287–297.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp1298

namespace TopologyByExample.OpenProblems.Resolved.WatsonTychonoff

private abbrev I := (𝔠 : Cardinal.{0}).ord.ToType
private abbrev Table := I → ℕ → Bool

private instance : Infinite I := infinite_iff.mpr
  (aleph0_le_continuum.trans_eq (mk_ord_toType _).symm)

private lemma bound {S : Set I} (hS : S.Countable) : ∃ b, ∀ i ∈ S, i < b := by
  have hc : ¬ IsCofinal S := fun h ↦ by
    have hu := (Order.cof_le h).trans hS.le_aleph0
    rw [Ordinal.cof_toType, ← two_power_aleph0] at hu
    exact hu.not_gt (lt_cof_ord_power le_rfl (by norm_num))
  simpa only [IsCofinal, not_forall, not_exists, not_and, not_le] using hc

private lemma indexing : Nonempty (I ≃ Set ℕ × ℕ × I) := by
  apply Cardinal.eq.mp
  rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_set, mk_nat,
    two_power_aleph0, mk_ord_toType, mul_comm ℵ₀, continuum_mul_aleph0,
    mul_eq_self aleph0_le_continuum]

private def schedule := Classical.choice indexing
private def task (i : I) : Set ℕ := (schedule i).1
private def point (i : I) : ℕ := (schedule i).2.1

private lemma later (D : Set ℕ) (x : ℕ) (b : I) :
    ∃ i, b ≤ i ∧ task i = D ∧ point i = x := by
  let f := fun j : I ↦ schedule.symm (D, x, j)
  have hi : Injective f := fun _ _ e ↦ congrArg (fun z ↦ z.2.2) (schedule.symm.injective e)
  have h : ∃ j, b ≤ f j := by
    by_contra! hn
    have ht : #(Iio b) < #I := mk_Iio_lt _ (by simp [I])
    exact ht.not_ge (mk_le_of_injective (f := fun j ↦ (⟨f j, hn j⟩ : Iio b))
      fun _ _ e ↦ hi (congrArg Subtype.val e))
  obtain ⟨j, hj⟩ := h
  exact ⟨f j, hj, by simp [task, f], by simp [point, f]⟩

private def Independent (r : Table) : Prop :=
  ∀ F : Finset I, ∀ p : I → Bool, ∃ x : ℕ, ∀ i ∈ F, r i x = p i

private lemma exists_raw : ∃ r : Table, Independent r := by
  obtain ⟨e⟩ : Nonempty (I ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0, mk_ord_toType]
  have : SeparableSpace (I → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨r, hr⟩ := exists_dense_seq (I → Bool)
  refine ⟨fun i x ↦ r x i, fun F p ↦ ?_⟩
  let V : Set (I → Bool) := (F : Set I).pi fun i ↦ {p i}
  have hv : IsOpen V := isOpen_set_pi F.finite_toSet fun _ _ ↦ isOpen_discrete _
  obtain ⟨x, hx⟩ := hr.exists_mem_open hv ⟨p, fun _ _ ↦ rfl⟩
  exact ⟨x, hx⟩

private def raw := exists_raw.choose

private def Separated (r : Table) (D : Set ℕ) : Prop :=
  ∀ x ∈ D, ∃ F : Finset I, ∀ y ∈ D, (∀ i ∈ F, r i y = r i x) → y = x

private lemma avoid_point {r : Table} (h : Independent r) (F : Finset I)
    (p : I → Bool) (x : ℕ) : ∃ y, y ≠ x ∧ ∀ i ∈ F, r i y = p i := by
  classical
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset F
  obtain ⟨y, hy⟩ := h (insert j F) (Function.update p j (! r j x))
  refine ⟨y, ?_, fun i hi ↦ (hy i (Finset.mem_insert_of_mem hi)).trans
    (Function.update_of_ne (ne_of_mem_of_not_mem hi hj) _ _)⟩
  rintro rfl
  have he := hy j (Finset.mem_insert_self _ _)
  simp at he

private lemma avoid {r : Table} (h : Independent r) {D : Set ℕ} (hD : Separated r D)
    (F : Finset I) (p : I → Bool) (x : ℕ) :
    ∃ y, y ≠ x ∧ y ∉ D ∧ ∀ i ∈ F, r i y = p i := by
  classical
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset F
  let G := insert j F
  obtain ⟨y, hy⟩ := h G (Function.update p j (! r j x))
  have hne : ∀ z, (∀ i ∈ G, r i z = r i y) → z ≠ x := by
    rintro _ hz rfl
    have he := (hz j (Finset.mem_insert_self _ _)).trans (hy j (Finset.mem_insert_self _ _))
    simp at he
  have hf (i : I) (hi : i ∈ F) : r i y = p i :=
    (hy i (Finset.mem_insert_of_mem hi)).trans
      (Function.update_of_ne (ne_of_mem_of_not_mem hi hj) _ _)
  by_cases hd : y ∈ D
  · obtain ⟨E, he⟩ := hD y hd
    obtain ⟨z, hzy, hz⟩ := avoid_point h (G ∪ E) (fun i ↦ r i y) y
    exact ⟨z, hne z fun i hi ↦ hz i (Finset.mem_union_left _ hi),
      fun hzd ↦ hzy (he z hzd fun i hi ↦ hz i (Finset.mem_union_right _ hi)),
      fun i hi ↦ (hz i (Finset.mem_union_left _ (Finset.mem_insert_of_mem hi))).trans (hf i hi)⟩
  · exact ⟨y, hne y (fun _ _ ↦ rfl), hd, hf⟩

private def partialTable (i : I) (prev : ∀ j : I, j < i → ℕ → Bool) : Table :=
  fun j ↦ if h : j < i then prev j h else raw j

open scoped Classical in
private def step (i : I) (prev : ∀ j : I, j < i → ℕ → Bool) (x : ℕ) : Bool :=
  if Separated (partialTable i prev) (task i) then
    if x = point i then true else if x ∈ task i then false else raw i x
  else raw i x

private def table : Table := WellFoundedLT.fix step

private def before (i : I) := partialTable i fun j _ ↦ table j
private def after (i : I) : Table := fun j ↦ if j ≤ i then table j else raw j

open scoped Classical in
private lemma table_eq (i : I) (x : ℕ) :
    table i x = if Separated (before i) (task i) then
      if x = point i then true else if x ∈ task i then false else raw i x
    else raw i x := by
  unfold table
  rw [WellFoundedLT.fix_eq]
  rfl

private lemma before_lt {i j : I} (h : j < i) : before i j = table j := by
  simp only [before, partialTable, dite_eq_left h]

private lemma successor {i : I} (h : Independent (before i)) : Independent (after i) := by
  classical
  intro F p
  have aux : ∃ y, (∀ j ∈ F, before i j y = p j) ∧ table i y = raw i y := by
    by_cases hd : Separated (before i) (task i)
    · obtain ⟨y, hyn, hyd, hy⟩ := avoid h hd F p (point i)
      exact ⟨y, hy, by rw [table_eq, ite_eq_left hd, ite_eq_right hyn, ite_eq_right hyd]⟩
    · obtain ⟨y, hy⟩ := h F p
      exact ⟨y, hy, by rw [table_eq, ite_eq_right hd]⟩
  obtain ⟨y, hy, he⟩ := aux
  refine ⟨y, fun j hj ↦ Eq.trans ?_ (hy j hj)⟩
  rcases lt_trichotomy j i with h' | rfl | h'
  · rw [before_lt h', after, ite_eq_left h'.le]
  · simp only [before, partialTable, after, le_refl, lt_self_iff_false, dite_false, ite_true, he]
  · simp only [before, partialTable, after, ite_eq_right h'.not_ge, dite_eq_right h'.not_gt]

private lemma independent_after (i : I) : Independent (after i) := by
  classical
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    apply successor
    intro F p
    let G := F.filter (· < i)
    by_cases hG : G.Nonempty
    · let k := G.max' hG
      have hk : k < i := (Finset.mem_filter.mp (Finset.max'_mem _ hG)).2
      obtain ⟨y, hy⟩ := ih k hk F p
      refine ⟨y, fun j hj ↦ Eq.trans ?_ (hy j hj)⟩
      by_cases hji : j < i
      · have hjk : j ≤ k := Finset.le_max' G j (Finset.mem_filter.mpr ⟨hj, hji⟩)
        rw [before_lt hji, after, ite_eq_left hjk]
      · have hjk : ¬j ≤ k := fun h ↦ hji (h.trans_lt hk)
        simp only [before, partialTable, dite_eq_right hji, after, ite_eq_right hjk]
    · obtain ⟨y, hy⟩ := exists_raw.choose_spec F p
      refine ⟨y, fun j hj ↦ ?_⟩
      have hji : ¬j < i := fun h ↦ hG ⟨j, Finset.mem_filter.mpr ⟨hj, h⟩⟩
      simp only [before, partialTable, dite_eq_right hji]
      exact hy j hj

private lemma independent : Independent table := by
  intro F p
  obtain ⟨i, hi⟩ := bound F.countable_toSet
  obtain ⟨y, hy⟩ := independent_after i F p
  exact ⟨y, fun j hj ↦ by simpa only [after, ite_eq_left (hi j hj).le] using hy j hj⟩

private lemma separator {D : Set ℕ} (h : Separated table D) (x : ℕ) (hx : x ∉ D) :
    ∃ i, table i x = true ∧ ∀ y ∈ D, table i y = false := by
  classical
  choose F hF using fun u : D ↦ h u u.property
  obtain ⟨b, hb⟩ := bound (countable_iUnion fun u ↦ (F u).countable_toSet)
  obtain ⟨i, hi, hd, hp⟩ := later D x b
  have hsep : Separated (before i) (task i) := by
    rw [hd]
    refine fun u hu ↦ ⟨F ⟨u, hu⟩, fun v hv h' ↦ hF ⟨u, hu⟩ v hv fun j hj ↦ ?_⟩
    have hj' := (hb j (mem_iUnion.mpr ⟨⟨u, hu⟩, hj⟩)).trans_le hi
    rw [← before_lt hj']
    exact h' j hj
  refine ⟨i, by rw [table_eq, ite_eq_left hsep, ite_eq_left hp.symm], fun y hy ↦ ?_⟩
  have hne : y ≠ point i := fun e ↦ hx ((e.trans hp) ▸ hy)
  rw [table_eq, ite_eq_left hsep, ite_eq_right hne, ite_eq_left (hd.symm ▸ hy)]

private def row (x : ℕ) (i : I) := table i x

private lemma injective : Injective row := by
  intro x y h
  by_contra hn
  have hs : Separated table {y} := fun _ h₁ ↦ ⟨∅, fun _ h₂ _ ↦
    (mem_singleton_iff.mp h₂).trans (mem_singleton_iff.mp h₁).symm⟩
  obtain ⟨i, hx, hy⟩ := separator hs x hn
  exact (by decide : true ≠ false) (hx.symm.trans ((congrFun h i).trans (hy y rfl)))

local instance t : TopologicalSpace ℕ := .induced row inferInstance

private lemma cylinder {U : Set ℕ} (hu : IsOpen U) (x : ℕ) (hx : x ∈ U) :
    ∃ F : Finset I, ∀ y, (∀ i ∈ F, table i y = table i x) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv (row x) hx
  refine ⟨F, fun y hy ↦ hs (show row y ∈ (F : Set I).pi W from ?_)⟩
  intro i hi
  rw [show row y i = row x i from hy i hi]
  exact (hw i hi).2

private lemma crowded (x : ℕ) : ¬ IsOpen ({x} : Set ℕ) := by
  intro hx
  obtain ⟨F, hF⟩ := cylinder hx x rfl
  obtain ⟨y, hy, hm⟩ := avoid_point independent F (row x) x
  exact hy (hF y hm)

private lemma closed_discrete (D : Set ℕ) (hd : DiscreteTopology D) : IsClosed D := by
  have hs : Separated table D := by
    intro x hx
    obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
      (isDiscrete_iff_discreteTopology.mpr hd) x hx
    have hxU : x ∈ U := (show x ∈ U ∩ D from hU.symm ▸ mem_singleton _).1
    obtain ⟨F, hF⟩ := cylinder hu x hxU
    exact ⟨F, fun y hy h ↦ show y ∈ ({x} : Set ℕ) from
      hU ▸ (show y ∈ U ∩ D from ⟨hF y h, hy⟩)⟩
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
  obtain ⟨i, hxi, hi⟩ := separator hs x hx
  have he : IsOpen {y | row y i = true} := by
    change IsOpen (row ⁻¹' ((fun p : I → Bool ↦ p i) ⁻¹' {true}))
    exact isOpen_induced ((isOpen_discrete {true}).preimage (continuous_apply i))
  refine ⟨_, ?_, he, hxi⟩
  intro y hy hdy
  exact (by decide : false ≠ true) ((hi y hdy).symm.trans hy)

/-- A Tychonoff topology need not admit a T₁-complement (TBE-OP-2975). -/
public theorem op2975 : ¬ Opit1SetTheoretic.WatsonT1ComplementTychonoff := by
  intro h
  have ht : T35Space ℕ := injective.isEmbedding_induced.t35Space
  obtain ⟨mu, hmu, hd, hc⟩ := h ℕ t ht
  have common := Minimal.common_closed t mu hc
  exact Minimal.no_complement (t := t) crowded closed_discrete mu hd common
    (Intersection.infinite_inter (t := t) mu hmu closed_discrete common)

end TopologyByExample.OpenProblems.Resolved.WatsonTychonoff

end
