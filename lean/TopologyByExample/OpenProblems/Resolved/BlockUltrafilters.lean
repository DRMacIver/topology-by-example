/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockThinning
public import TopologyByExample.OpenProblems.Resolved.InequivalentUltrafilters

/-!
# Block decompositions exist, and block-full ultrafilters

Every singular cardinal has a block decomposition. An ultrafilter on the decomposed set is
*block-full* if it contains no set which meets every block in fewer points than the block has. If a
block-full ultrafilter is mapped to a block-full ultrafilter by a map which is injective on a member
then both have the same image on the index set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

/-- A singular cardinal has a block decomposition. -/
theorem exists_blocks {β : Cardinal.{0}} (hω : ℵ₀ ≤ β) (hβ : β.ord.cof < β) :
    Nonempty (Blocks β) := by
  classical
  let μ := β.ord.cof
  have hμ : μ.IsRegular := isRegular_cof (isSuccLimit_ord hω)
  have hlim (γ : Cardinal.{0}) (hγ : ℵ₀ ≤ γ) (h : γ < β) : Order.succ γ < β := by
    refine lt_of_le_of_ne (Order.succ_le_of_lt h) fun h' ↦ ?_
    have h1 := (isRegular_succ hγ).cof_ord
    rw [h'] at h1
    exact hβ.ne h1
  let M := μ.ord.ToType
  have hM : #M = μ := mk_ord_toType μ
  have hIio (i : M) : #(Iio i) < μ := (mk_Iio_lt i (by simp [M])).trans_eq hM
  -- a cofinal family of cardinals
  obtain ⟨c, hc, hc'⟩ : ∃ c : M → Cardinal.{0}, (∀ i, c i < β) ∧ ∀ γ < β, ∃ i, γ ≤ c i := by
    obtain ⟨s, hs, hs'⟩ := Order.exists_cof_eq β.ord.ToType
    rw [Ordinal.cof_toType] at hs'
    obtain ⟨e⟩ : Nonempty (M ≃ s) := Cardinal.eq.1 (hM.trans hs'.symm)
    refine ⟨fun i ↦ #(Iio (e i).val), fun i ↦ (mk_Iio_lt _ (by simp)).trans_eq (mk_ord_toType β),
      fun γ hγ ↦ ?_⟩
    by_contra! hcon
    have h1 : (univ : Set β.ord.ToType) ⊆ ⋃ i : M, Iic (e i).val := by
      intro x _
      obtain ⟨y, hy, hxy⟩ := hs x
      exact mem_iUnion.2 ⟨e.symm ⟨y, hy⟩, by simpa using hxy⟩
    have h2 : #(⋃ i : M, Iic (e i).val : Set β.ord.ToType) ≤ μ * max γ ℵ₀ := by
      refine (mk_iUnion_le _).trans (mul_le_mul' hM.le (ciSup_le' fun i ↦ ?_))
      rw [← insert_Iio]
      refine (mk_insert_le).trans ?_
      exact add_le_of_le (le_max_right _ _) ((hcon i).le.trans (le_max_left _ _))
        (one_le_aleph0.trans (le_max_right _ _))
    have h3 : ℵ₀ < β := hμ.aleph0_le.trans_lt hβ
    have h4 := (mk_le_mk_of_subset h1).trans h2
    rw [mk_univ, mk_ord_toType] at h4
    exact absurd h4 (not_le.2 (mul_lt_of_lt hω hβ (max_lt hγ h3)))
  -- the sizes
  let F (i : M) (r : ∀ j, j < i → Cardinal.{0}) : Cardinal.{0} :=
    Order.succ (max (max μ (c i)) (sum fun j : Iio i ↦ r j.val j.property))
  let l : M → Cardinal.{0} := (wellFounded_lt (α := M)).fix F
  have hl (i) : l i = Order.succ (max (max μ (c i)) (sum fun j : Iio i ↦ l j.val)) :=
    WellFounded.fix_eq _ _ _
  have hlβ (i) : l i < β := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hl]
      refine hlim _ (hμ.aleph0_le.trans ((le_max_left _ _).trans (le_max_left _ _)))
        (max_lt (max_lt hβ (hc i)) ((sum_le_mk_mul_iSup _).trans_lt ?_))
      exact mul_lt_of_lt hω ((hIio i).trans hβ)
        (iSup_lt_of_lt_cof_ord (hIio i) fun j ↦ ih j.val j.property)
  have hlt (i) : max (max μ (c i)) (sum fun j : Iio i ↦ l j.val) < l i := by
    conv_rhs => rw [hl]
    exact Order.lt_succ _
  have hmono (i j : M) (h : i < j) : l i < l j :=
    ((le_sum (fun j : Iio j ↦ l j.val) ⟨i, h⟩).trans (le_max_right _ _)).trans_lt (hlt j)
  have hreach : ∀ γ < β, ∃ i, ∀ j, i ≤ j → γ < l j := fun γ hγ ↦ by
    obtain ⟨i, hi⟩ := hc' γ hγ
    have h1 : γ < l i := (hi.trans ((le_max_right _ _).trans (le_max_left _ _))).trans_lt (hlt i)
    exact ⟨i, fun j hj ↦ h1.trans_le (hj.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) fun h ↦
      (hmono i j h).le)⟩
  have hblock (i : M) : #{b : Σ i, (l i).out | b.1 = i} = l i := by
    rw [← mk_out (l i)]
    refine (mk_congr ⟨fun x ↦ ⟨⟨i, x⟩, rfl⟩, fun b ↦ b.property ▸ b.val.2, fun x ↦ rfl, ?_⟩).symm
    rintro ⟨⟨j, x⟩, rfl⟩
    rfl
  refine ⟨{
    M := M
    P := Σ i, (l i).out
    π := Sigma.fst
    size := l
    regular_index := hM.symm ▸ hμ
    mk_Iio_lt := fun i ↦ hM.symm ▸ hIio i
    regular := fun i ↦ (hl i).symm ▸ isRegular_succ
      (hμ.aleph0_le.trans ((le_max_left _ _).trans (le_max_left _ _)))
    lt_size := fun i ↦ hM.symm ▸ ((le_max_left _ _).trans (le_max_left _ _)).trans_lt (hlt i)
    mk_block := hblock
    mk_before := fun i ↦ ?_
    mk_points := ?_
    reach := hreach }⟩
  · refine lt_of_le_of_lt ?_ ((le_max_right _ _).trans_lt (hlt i))
    have h1 : (sum fun j : Iio i ↦ l j.val) = #(Σ j : Iio i, (l j.val).out) := by
      simp [mk_sigma]
    rw [h1]
    refine mk_le_of_injective (f := fun b ↦ ⟨⟨b.val.1, b.property⟩, b.val.2⟩) ?_
    rintro ⟨⟨j, x⟩, hj⟩ ⟨⟨k, y⟩, hk⟩ h
    simp only [Sigma.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    simpa using h
  · refine le_antisymm ?_ (not_lt.1 fun h ↦ ?_)
    · rw [mk_sigma]
      simp only [mk_out]
      refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le hω (hM.trans_le hβ.le) ?_)
      exact ciSup_le' fun i ↦ (hlβ i).le
    · obtain ⟨i, hi⟩ := hreach _ h
      exact absurd (hblock i ▸ mk_set_le {b : Σ i, (l i).out | b.1 = i}) (not_le.2 (hi i le_rfl))

namespace Blocks

variable {β : Cardinal.{0}} (S : Blocks β) {Z : Type}

/-- A set is thin if it meets every block in fewer points than the block has. -/
def Thin (C : Set S.P) : Prop := ∀ i, #(C ∩ {b | S.π b = i} : Set S.P) < S.size i

/-- An ultrafilter is block-full if it has no thin member. -/
def Full (p : Ultrafilter S.P) : Prop := ∀ C ∈ p, ¬ S.Thin C

variable {S}

theorem Thin.mono {C C' : Set S.P} (h : S.Thin C) (hC : C' ⊆ C) : S.Thin C' := fun i ↦
  (mk_le_mk_of_subset (inter_subset_inter_left _ hC)).trans_lt (h i)

theorem Thin.union {C C' : Set S.P} (h : S.Thin C) (h' : S.Thin C') : S.Thin (C ∪ C') := by
  intro i
  rw [union_inter_distrib_right]
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt (S.regular i).aleph0_le (h i) (h' i))

theorem thin_empty : S.Thin ∅ := fun i ↦ by simpa using (S.regular i).pos

/-- Large sets belong to block-full ultrafilters with prescribed image on the index set. -/
theorem Large.exists_full {D : Set S.P} {I : Set S.M} (h : S.Large D I) {q : Ultrafilter S.M}
    (hI : I ∈ q) : ∃ p : Ultrafilter S.P, S.Full p ∧ D ∈ p ∧ p.map S.π = q := by
  let G : Filter S.P :=
    { sets := {A | ∃ Q ∈ q, ∃ C, S.Thin C ∧ (D ∩ S.π ⁻¹' Q) \ C ⊆ A}
      univ_sets := ⟨univ, univ_mem, ∅, thin_empty, subset_univ _⟩
      sets_of_superset := fun ⟨Q, hQ, C, hC, h⟩ hA ↦ ⟨Q, hQ, C, hC, h.trans hA⟩
      inter_sets := by
        rintro A A' ⟨Q, hQ, C, hC, h⟩ ⟨Q', hQ', C', hC', h'⟩
        refine ⟨Q ∩ Q', inter_mem hQ hQ', C ∪ C', hC.union hC', fun b hb ↦ ⟨h ?_, h' ?_⟩⟩
        · exact ⟨⟨hb.1.1, hb.1.2.1⟩, fun hc ↦ hb.2 (Or.inl hc)⟩
        · exact ⟨⟨hb.1.1, hb.1.2.2⟩, fun hc ↦ hb.2 (Or.inr hc)⟩ }
  have hG : NeBot G := by
    refine ⟨fun hbot ↦ ?_⟩
    have h0 : ∅ ∈ G := hbot ▸ mem_bot
    revert h0
    rintro ⟨Q, hQ, C, hC, h'⟩
    obtain ⟨i, hiQ, hiI⟩ := q.nonempty_of_mem (inter_mem hQ hI)
    have h1 : D ∩ {b | S.π b = i} ⊆ C ∩ {b | S.π b = i} := fun b hb ↦ by
      refine ⟨by_contra fun hbC ↦ h' ⟨⟨hb.1, ?_⟩, hbC⟩, hb.2⟩
      have h2 : S.π b = i := hb.2
      rwa [mem_preimage, h2]
    exact absurd ((h.2.2 i hiI).symm.le.trans (mk_le_mk_of_subset h1)) (not_le.2 (hC i))
  have hle : (Ultrafilter.of G : Filter S.P) ≤ G := Ultrafilter.of_le G
  refine ⟨Ultrafilter.of G, fun C hC hthin ↦ ?_,
    hle ⟨univ, univ_mem, ∅, thin_empty, fun b hb ↦ hb.1.1⟩,
    Ultrafilter.coe_le_coe.1 fun Q hQ ↦ hle ⟨Q, hQ, ∅, thin_empty, fun b hb ↦ hb.1.2⟩⟩
  exact Ultrafilter.compl_mem_iff_notMem.1
    (hle ⟨univ, univ_mem, C, hthin, fun b hb ↦ hb.2⟩) hC

/-- Members of a block-full ultrafilter with uniform image on the index set are of full size. -/
theorem Full.le_mk {p : Ultrafilter S.P} (hp : S.Full p) (hu : Uniform (p.map S.π))
    {D : Set S.P} (hD : D ∈ p) : β ≤ #D := by
  by_contra! hlt
  obtain ⟨i, hi⟩ := S.reach _ hlt
  have h1 : D ∩ {b | i ≤ S.π b} ∉ p := fun h ↦ hp _ h fun j ↦ by
    by_cases hij : i ≤ j
    · exact (mk_le_mk_of_subset (inter_subset_left.trans inter_subset_left)).trans_lt (hi j hij)
    · refine lt_of_eq_of_lt ?_ (S.regular j).pos
      rw [mk_eq_zero_iff, isEmpty_coe_sort, eq_empty_iff_forall_notMem]
      rintro b ⟨⟨-, hb⟩, hbj⟩
      have h2 : S.π b = j := hbj
      exact hij (h2 ▸ hb)
  have h2 : {b | i ≤ S.π b} ∉ p := fun h ↦ h1 (inter_mem hD h)
  have h3 : Iio i ∈ p.map S.π := by
    have h4 := Ultrafilter.compl_mem_iff_notMem.2 h2
    refine Ultrafilter.mem_map.2 (mem_of_superset h4 fun b hb ↦ ?_)
    exact not_le.1 hb
  exact (S.mk_Iio_lt i).ne (hu _ h3)

/-- An injective image of a block-full ultrafilter which is block-full has the same image on the
index set. -/
theorem Full.map_eq {p : Ultrafilter S.P} (hp : S.Full p) {h : S.P → S.P} {D : Set S.P}
    (hD : D ∈ p) (hh : InjOn h D) (hp' : S.Full (p.map h)) :
    (p.map h).map S.π = p.map S.π := by
  have h1 : {b ∈ D | S.π (h b) < S.π b} ∉ p := fun hA ↦ hp _ hA fun i ↦ by
    rw [← mk_image_eq_of_injOn h _ (hh.mono (inter_subset_left.trans (sep_subset _ _)))]
    refine (mk_le_mk_of_subset ?_).trans_lt (S.mk_before i)
    rintro _ ⟨b, ⟨⟨-, hb⟩, hbi⟩, rfl⟩
    have h2 : S.π b = i := hbi
    exact h2 ▸ hb
  have h2 : {b ∈ D | S.π b < S.π (h b)} ∉ p := fun hA ↦ by
    refine hp' (h '' {b ∈ D | S.π b < S.π (h b)})
      (Ultrafilter.mem_map.2 (mem_of_superset hA (subset_preimage_image h _))) fun i ↦ ?_
    refine ((mk_le_mk_of_subset (t := h '' {b | S.π b < i}) ?_).trans mk_image_le).trans_lt
      (S.mk_before i)
    rintro _ ⟨⟨b, ⟨-, hb⟩, rfl⟩, hbi⟩
    have h2 : S.π (h b) = i := hbi
    exact ⟨b, h2 ▸ hb, rfl⟩
  have h3 : {b | S.π (h b) = S.π b} ∈ p := by
    refine mem_of_superset (inter_mem hD (inter_mem (Ultrafilter.compl_mem_iff_notMem.2 h1)
      (Ultrafilter.compl_mem_iff_notMem.2 h2))) fun b hb ↦ ?_
    exact le_antisymm (not_lt.1 fun hlt ↦ hb.2.2 ⟨hb.1, hlt⟩)
      (not_lt.1 fun hlt ↦ hb.2.1 ⟨hb.1, hlt⟩)
  refine Ultrafilter.coe_injective ?_
  exact Filter.map_congr h3

/-- The images of an ultrafilter on the index set, and of the block-full ultrafilters above an
equivalent ultrafilter, under maps which are injective on members. -/
def HasKind (S : Blocks β) (q : Ultrafilter S.M) (u : Ultrafilter Z) : Prop :=
  (∃ (p : Ultrafilter S.P) (D : Set S.P) (f : S.P → Z), S.Full p ∧ D ∈ p ∧ InjOn f D ∧
    Equivalent q (p.map S.π) ∧ u = p.map f) ∨
  ∃ (Q : Set S.M) (g : S.M → Z), Q ∈ q ∧ InjOn g Q ∧ u = q.map g

private theorem not_mixed {p : Ultrafilter S.P} (hp : S.Full p) {D : Set S.P} (hD : D ∈ p)
    {f : S.P → Z} (hf : InjOn f D) {q : Ultrafilter S.M} {g : S.M → Z} (h : p.map f = q.map g) :
    False := by
  obtain ⟨e, he, -⟩ := exists_map_of_map_eq hD hf h.symm
  refine hp (range e) (he ▸ Ultrafilter.mem_map.2 (mem_of_superset univ_mem fun x _ ↦
    mem_range_self x)) fun i ↦ ?_
  exact ((mk_le_mk_of_subset inter_subset_left).trans mk_range_le).trans_lt (S.lt_size i)

/-- An ultrafilter is related in this way to at most one equivalence class. -/
theorem HasKind.equivalent {q q' : Ultrafilter S.M} {u : Ultrafilter Z} (h : S.HasKind q u)
    (h' : S.HasKind q' u) : Equivalent q q' := by
  rcases h with ⟨p, D, f, hp, hD, hf, hq, rfl⟩ | ⟨Q, g, hQ, hg, rfl⟩
  · rcases h' with ⟨p', D', f', hp', hD', hf', hq', h⟩ | ⟨Q', g', hQ', hg', h⟩
    · obtain ⟨e, R, hR, he, rfl⟩ := exists_injOn_map_of_map_eq hD hD' hf hf' h
      rw [hp.map_eq hR he hp'] at hq'
      exact hq.trans hq'.symm
    · exact (not_mixed hp hD hf h).elim
  · rcases h' with ⟨p', D', f', hp', hD', hf', hq', h⟩ | ⟨Q', g', hQ', hg', h⟩
    · exact (not_mixed hp' hD' hf' h.symm).elim
    · exact exists_injOn_map_of_map_eq hQ hQ' hg hg' h

end Blocks

end TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

end
