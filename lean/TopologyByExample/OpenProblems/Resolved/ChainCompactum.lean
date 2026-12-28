/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A compactum of chains of countable sets

Let `W` be a set of cardinality `ℵ₂`. The chains of nonempty countable subsets of `W` form a
closed subspace of a Cantor cube. The union of a chain has cardinality at most `ℵ₁`, so in the
cluster-point game at the empty chain the first player can always ask for a chain containing the
singleton of a point that has not been covered before. The answers are then pairwise disjoint as
sets of countable sets, and they converge to the empty chain. On the other hand any countable
family of nonempty open sets depends on countably many countable sets, and a countable set
strictly larger than all of these can be added to a chain in each member of the family, so the
empty chain has no countable local `π`-base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ChainCompactum

/-- A set of cardinality `ℵ₂`. -/
abbrev W : Type := (ℵ_ 2 : Cardinal.{0}).out

/-- The nonempty countable subsets of `W`. -/
abbrev P : Type := {a : Set W // a.Countable ∧ a.Nonempty}

/-- The chains of nonempty countable subsets of `W`, as points of a Cantor cube. -/
abbrev X : Type :=
  {x : P → Bool // ∀ a b : P, x a = true → x b = true → a.val ⊆ b.val ∨ b.val ⊆ a.val}

private theorem mk_W : #W = ℵ_ 2 := mk_out _

private theorem lt_two : (ℵ_ 1 : Cardinal.{0}) < ℵ_ 2 := aleph_lt_aleph.mpr (by norm_num)

private theorem exists_notMem {A : Set W} (h : #A ≤ ℵ_ 1) : ∃ w, w ∉ A := by
  by_contra! hc
  have : A = univ := eq_univ_of_forall hc
  rw [this, mk_univ, mk_W] at h
  exact absurd h (not_le.mpr lt_two)

private theorem small {A : Set W} (h : A.Countable) : #A ≤ ℵ_ 1 :=
  (le_aleph0_iff_set_countable.mpr h).trans (aleph0_le_aleph 1)

instance : CompactSpace X := by
  refine isCompact_iff_compactSpace.mp (IsClosed.isCompact (s := {x : P → Bool |
    ∀ a b : P, x a = true → x b = true → a.val ⊆ b.val ∨ b.val ⊆ a.val}) ?_)
  simp only [ofPred_forall]
  refine isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ ?_
  by_cases h : a.val ⊆ b.val ∨ b.val ⊆ a.val
  · rw [show {x : P → Bool | x a = true → x b = true → a.val ⊆ b.val ∨ b.val ⊆ a.val} = univ from
      eq_univ_of_forall fun _ _ _ ↦ h]
    exact isClosed_univ
  · have he : {x : P → Bool | x a = true → x b = true → a.val ⊆ b.val ∨ b.val ⊆ a.val} =
        {x | x a = false} ∪ {x | x b = false} := by
      ext x
      simp only [h, imp_false, mem_ofPred_eq, mem_union, Bool.not_eq_true]
      cases x a <;> simp
    rw [he]
    exact (isClosed_eq (continuous_apply a) continuous_const).union
      (isClosed_eq (continuous_apply b) continuous_const)

/-- The union of a chain. -/
def cover (x : X) : Set W := ⋃ a : P, ⋃ _ : x.val a = true, a.val

private theorem mem_cover {x : X} {a : P} (h : x.val a = true) {w : W} (hw : w ∈ a.val) :
    w ∈ cover x := mem_iUnion₂.mpr ⟨a, h, hw⟩

private theorem mk_cover (x : X) : #(cover x) ≤ ℵ_ 1 := by
  by_contra! hc
  obtain ⟨E, hE, hcard⟩ := le_mk_iff_exists_subset.mp hc.le
  have hch (e : E) : ∃ a : P, x.val a = true ∧ e.val ∈ a.val := by
    obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp (hE e.property)
    exact ⟨a, ha, he⟩
  choose a ha hea using hch
  have hU : #(⋃ e : E, (a e).val) ≤ ℵ_ 1 := by
    refine (mk_iUnion_le _).trans ?_
    refine mul_le_of_le (aleph0_le_aleph 1) hcard.le ?_
    exact ciSup_le' fun e ↦ small (a e).property.1
  obtain ⟨η, hη, hn⟩ : ∃ η ∈ cover x, η ∉ ⋃ e : E, (a e).val := by
    by_contra! h
    exact absurd ((mk_le_mk_of_subset h).trans hU) (not_le.mpr hc)
  obtain ⟨b, hb, hηb⟩ := mem_iUnion₂.mp hη
  have hEb : E ⊆ b.val := by
    intro e he
    rcases x.property (a ⟨e, he⟩) b (ha _) hb with h | h
    · exact h (hea ⟨e, he⟩)
    · exact (hn (mem_iUnion.mpr ⟨⟨e, he⟩, h hηb⟩)).elim
  have h1 := le_aleph0_iff_set_countable.mpr (b.property.1.mono hEb)
  rw [hcard] at h1
  exact absurd h1 (not_le.mpr aleph0_lt_aleph_one)

/-- The empty chain. -/
def zero : X := ⟨fun _ ↦ false, fun _ _ h ↦ by simp at h⟩

/-- The singleton of a point, as a countable set. -/
def single (w : W) : P := ⟨{w}, countable_singleton w, singleton_nonempty w⟩

private theorem fresh {n : ℕ} (x : Fin n → X) : ∃ w, ∀ i, w ∉ cover (x i) := by
  obtain ⟨w, hw⟩ := exists_notMem (A := ⋃ i, cover (x i)) (by
    refine (mk_iUnion_le _).trans ?_
    refine mul_le_of_le (aleph0_le_aleph 1) ?_ (ciSup_le' fun i ↦ mk_cover _)
    rw [mk_fin]
    exact (natCast_le_aleph0).trans (aleph0_le_aleph 1))
  exact ⟨w, fun i h ↦ hw (mem_iUnion.mpr ⟨i, h⟩)⟩

private theorem isOpen_mem (a : P) (b : Bool) : IsOpen {x : X | x.val a = b} :=
  (isOpen_discrete ({b} : Set Bool)).preimage
    (f := fun x : X ↦ x.val a) ((continuous_apply a).comp continuous_subtypeVal)

open Classical in
private theorem winning : QagtPartQ3.HasWinStratOInCL X zero := by
  choose w hw using fun (n : ℕ) (x : Fin n → X) ↦ fresh x
  refine ⟨fun n x ↦ ⟨{y | y.val (single (w n x)) = true}, isOpen_mem _ _,
    ⟨⟨fun a ↦ decide (a = single (w n x)), fun a b ha hb ↦ ?_⟩, by simp⟩⟩, fun x hx ↦ ?_⟩
  · rw [of_decide_eq_true ha, of_decide_eq_true hb]
    exact Or.inl Subset.rfl
  have hdis {i n : ℕ} (h : i < n) (a : P) (hi : (x i).val a = true) (hn : (x n).val a = true) :
      False := by
    have h1 := hw n (fun j ↦ x j.val) ⟨i, h⟩
    refine h1 (mem_cover hi ?_)
    rcases (x n).property a _ hn (hx n) with h | h
    · obtain ⟨v, hv⟩ := a.property.2
      rwa [← show v = _ from h hv]
    · exact h rfl
  have hlim : Tendsto x atTop (𝓝 zero) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro a
    refine tendsto_const_nhds.congr' ?_
    by_cases h : ∃ i, (x i).val a = true
    · obtain ⟨i, hi⟩ := h
      filter_upwards [eventually_gt_atTop i] with n hn
      exact (Bool.eq_false_iff.mpr fun h ↦ hdis hn a hi h).symm
    · push Not at h
      exact Eventually.of_forall fun n ↦ (Bool.eq_false_iff.mpr (h n)).symm
  exact mem_closure_of_tendsto hlim (Eventually.of_forall mem_range_self)

open Classical in
private theorem enlarge {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ c : Set W, c.Countable ∧ ∀ b : P, c ⊆ b.val → ¬ b.val ⊆ c → ∃ y ∈ U, y.val b = true := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hV x.val hx
  refine ⟨⋃ a ∈ I, a.val, I.countable_toSet.biUnion fun a _ ↦ a.property.1, fun b hc hn ↦ ?_⟩
  have hb : b ∉ I := fun h ↦ hn (subset_biUnion_of_mem (u := fun a : P ↦ a.val) h)
  have hsub {a : P} (ha : a ∈ I) : a.val ⊆ b.val :=
    (subset_biUnion_of_mem (u := fun a : P ↦ a.val) ha).trans hc
  refine ⟨⟨fun a ↦ if a ∈ I then x.val a else decide (a = b), fun a a' h h' ↦ ?_⟩, hs ?_, ?_⟩
  · by_cases ha : a ∈ I <;> by_cases ha' : a' ∈ I <;>
      simp only [ha, ha', ite_true, ite_false, decide_eq_true_eq] at h h'
    · exact x.property a a' h h'
    · exact Or.inl (h' ▸ hsub ha)
    · exact Or.inr (h ▸ hsub ha')
    · exact Or.inl (by rw [h, h'])
  · intro a ha
    simp only [Finset.mem_coe.mp ha, ite_true]
    exact (hu a ha).2
  · simp [hb]

private theorem not_countable : ¬ topPiCharacterAt X zero ≤ ℵ₀ := by
  intro h
  have hne : {κ : Cardinal.{0} | ∃ Q : Set (Set X), (∀ U ∈ Q, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → zero ∈ V → ∃ U ∈ Q, U ⊆ V) ∧ #Q = κ}.Nonempty :=
    ⟨_, {U | IsOpen U ∧ U.Nonempty}, fun U h ↦ h, fun V hV h0 ↦ ⟨V, ⟨hV, _, h0⟩, Subset.rfl⟩, rfl⟩
  obtain ⟨Q, hQ, hb, hc⟩ := csInf_mem hne
  have hQc : Q.Countable := le_aleph0_iff_set_countable.mp (hc.trans_le h)
  choose! c hcc hcb using fun U (hU : U ∈ Q) ↦ enlarge (hQ U hU).1 (hQ U hU).2
  have hC : (⋃ U ∈ Q, c U).Countable := hQc.biUnion hcc
  obtain ⟨η, hη⟩ := exists_notMem (small hC)
  let b : P := ⟨insert η (⋃ U ∈ Q, c U), hC.insert η, insert_nonempty _ _⟩
  obtain ⟨U, hU, hs⟩ := hb _ (isOpen_mem b false) rfl
  obtain ⟨y, hy, hyb⟩ := hcb U hU b
    ((subset_biUnion_of_mem (u := c) hU).trans (subset_insert _ _))
    (fun h ↦ hη (subset_biUnion_of_mem (u := c) hU (h (mem_insert _ _))))
  have := hs hy
  simp only [mem_ofPred_eq, hyb, Bool.true_eq_false] at this

/-- TBE-OP-3140: a winning strategy for the first player in the cluster-point game at a point of a
compactum does not give a countable local `π`-base at that point. -/
public theorem op3140 : ¬ QagtPartQ3.TkachukCompactWinStratCLAtPointImpliesCountablePiChar :=
  fun h ↦ not_countable (h X zero inferInstance inferInstance winning)

end TopologyByExample.OpenProblems.Resolved.ChainCompactum
