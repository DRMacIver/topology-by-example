/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014

/-!
# Simultaneous Rudin–Keisler separation over an independent filter

We adapt the row-filter recursion from `Spaces.SparseTwin014` to any initial filter
preserving the full reserve.
We retain it throughout the recursion, including the case of the empty limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

variable {F : Filter D} {S T : Set Bit}

private theorem Reserve.weaken (h : Reserve F S) (hs : S ⊆ T) : Reserve F T :=
  fun t ht ↦ h t fun i hi hiS ↦ ht i hi (hs hiS)


private theorem advance (f : ℕ → Filter D) (h : ∀ i, Reserve (f i) S) (hs : #S < 𝔠)
    (q : Task) : ∃ v : Stage, v.base ≤ f ∧ Met q v.base ∧
      ∀ i, Reserve (v.base i) (S ∪ ↑v.spent) := by
  classical
  obtain ⟨i, j, g⟩ := q
  by_cases hij : i = j
  · exact ⟨⟨f, ∅⟩, le_rfl, fun hn ↦ (hn hij).elim,
      fun k ↦ (h k).weaken subset_union_left⟩
  obtain ⟨r, hr⟩ : ∃ r : Bit, r ∉ S := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, Bit, mk_set, mk_nat] at hs
    exact lt_irrefl _ hs
  obtain ⟨t, ht⟩ := (h i).decide (g ⁻¹' {d | read r d})
  obtain ⟨B, hb, ha⟩ : ∃ B : Set D, Reserve (f j ⊓ 𝓟 B) (insert r S) ∧
      Reserve (f i ⊓ 𝓟 (g ⁻¹' B)ᶜ) (S ∪ ↑t) := by
    rcases ht with ht | ht
    · refine ⟨{d | ¬read r d}, ?_, ?_⟩
      · simpa only [iff_false] using (h j).force hr False
      · simpa only [preimage, mem_ofPred_eq, compl_ofPred, Decidable.not_not] using ht
    · exact ⟨{d | read r d}, by simpa only [iff_true] using (h j).force hr True, ht⟩
  let u k := if k = i then f i ⊓ 𝓟 (g ⁻¹' B)ᶜ else if k = j then f j ⊓ 𝓟 B else f k
  have hi : u i = f i ⊓ 𝓟 (g ⁻¹' B)ᶜ := by simp only [↓reduceIte, u]
  have hj : u j = f j ⊓ 𝓟 B := by simp only [Ne.symm hij, ↓reduceIte, u]
  refine ⟨⟨u, insert r t⟩, ?_, ?_, ?_⟩
  · intro k
    change u k ≤ f k
    by_cases hk : k = i
    · subst k; rw [hi]; exact inf_le_left
    by_cases hkj : k = j
    · subst k; rw [hj]; exact inf_le_left
    simp only [hk, ↓reduceIte, hkj, Std.le_refl, u]
  · intro _
    refine ⟨B, ?_, ?_⟩
    · change B ∈ u j
      rw [hj]
      exact mem_inf_of_right (mem_principal_self _)
    · change _ ∈ u i
      rw [hi]
      exact mem_inf_of_right (mem_principal_self _)
  · intro k
    change Reserve (u k) (S ∪ ↑(insert r t : Finset Bit))
    rw [Finset.coe_insert]
    by_cases hk : k = i
    · subst k; rw [hi]; exact ha.weaken (by grind)
    by_cases hkj : k = j
    · subst k; rw [hj]; exact hb.weaken (by grind)
    rw [show u k = f k by simp only [hk, ↓reduceIte, hkj, u]]
    exact (h k).weaken subset_union_left

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

variable (E : Filter D)

private def limit {ι : Type} (v : ι → Stage) (n : ℕ) : Filter D :=
  E ⊓ ⨅ i, (v i).base n

private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit E v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

variable (hE : Reserve E ∅)

include hE in
private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ E)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : ℕ) :
    Reserve (limit E v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa only [limit, iInf_of_isEmpty, _root_.sInf_empty, le_top,
      inf_of_le_left] using hE.weaken (empty_subset (used v))
  intro t ht b U hu
  have hd : Directed (· ≥ ·) (fun i ↦ (v i).base n) := fun i j ↦
    ⟨max i j, hm (le_max_left _ _) n, hm (le_max_right _ _) n⟩
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd B).mp hb
  exact hr i n t ht b _ (inter_mem ((hl i n) ha) hi)

private theorem small_used {ι : Type} (v : ι → Stage) (h : #ι < 𝔠) : #(used v) < 𝔠 := by
  apply (mk_iUnion_le (fun i ↦ ((v i).spent : Set Bit))).trans_lt
  exact mul_lt_of_lt aleph0_le_continuum h
    ((ciSup_le' fun _ ↦ mk_le_aleph0).trans_lt aleph0_lt_continuum)

private theorem task_size : #Task = 𝔠 := by
  have hd : #D = ℵ₀ := mk_eq_aleph0 _
  simp only [Task, mk_prod, mk_arrow, lift_id, hd, mk_nat, aleph0_power_aleph0,
    mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero]

private def Good (q : Task) {ι : Type} (v : ι → Stage) (w : Stage) : Prop :=
  w.base ≤ limit E v ∧ Met q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Task) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ E, ∅⟩⟩
  Classical.epsilon (Good E q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α] (e : α ≃ Task)

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage E (e q) (fun i : Iio q ↦ g i i.property)

include hE in
private theorem good_stages (he : (#α).ord = Ordinal.type (α := α) (· < ·))
    (q : α) : Good E (e q) (fun r : Iio q ↦ stages E e r) (stages E e q) := by
  induction q using WellFoundedLT.induction with
  | ind q ih =>
    let v := fun i : Iio q ↦ stages E e i
    have hm : Antitone fun i ↦ (v i).base := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (ih j j.property).1.trans (limit_le E (fun k : Iio (j : α) ↦ stages E e k) ⟨i, hl⟩)
    have hr : ∀ n, Reserve (limit E v n) (used v) := by
      apply limit_reserve E hE v hm (fun i n ↦ ((ih i i.property).1 n).trans inf_le_left)
      intro i n
      apply ((ih i i.property).2.2 n).weaken
      intro r h
      rcases h with h | h
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨⟨j, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩, hj⟩
      exact mem_iUnion.mpr ⟨i, h⟩
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans task_size))
    have eq : stages E e q = nextStage E (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good E (e q) v w from advance (limit E v) hr hs (e q))

include e hE in
private theorem final_base (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : ℕ → Filter D, (∀ n, f n ≤ E) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Met q f := by
  have hg := good_stages E hE e he
  have hm : Antitone fun i ↦ (stages E e i).base := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (hg j).1.trans (limit_le E (fun k : Iio j ↦ stages E e k) ⟨i, h⟩)
  have hr : ∀ n, Reserve (limit E (stages E e) n) (used (stages E e)) := by
    apply limit_reserve E hE _ hm (fun i n ↦ ((hg i).1 n).trans inf_le_left)
    intro i n
    apply ((hg i).2.2 n).weaken
    intro r h
    rcases h with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨j, hj⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  refine ⟨limit E (stages E e), fun _ ↦ inf_le_left, ?_, ?_⟩
  · intro n
    rw [Filter.neBot_iff]
    intro h
    obtain ⟨_, hd, _⟩ := hr n ∅ (by simp) (fun _ ↦ False) ∅ (by rw [h]; simp)
    exact hd
  · intro q
    obtain ⟨i, rfl⟩ := e.surjective q
    intro hn
    obtain ⟨B, hb, ha⟩ := (hg i).2.1 hn
    exact ⟨B, limit_le E (stages E e) i _ hb, limit_le E (stages E e) i _ ha⟩

include hE in
/-- Any filter preserving all the tests has countably many pairwise RK-incomparable extensions. -/
theorem exists_incomparable_of_reserve :
    ∃ u : ℕ → Ultrafilter D, (∀ n, (u n : Filter D) ≤ E) ∧
      ∀ i j, i ≠ j → ∀ g : D → D, (u i).map g ≠ u j := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Task
  obtain ⟨f, hf, hn, hm⟩ := @final_base E hE Task l hw (Equiv.refl _) he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i j hij g h
  obtain ⟨B, hb, ha⟩ := hm (i, j, g) hij
  have hB : B ∈ (Ultrafilter.of (f i)).map g := h.symm ▸
    (show B ∈ Ultrafilter.of (f j) from Ultrafilter.of_le _ hb)
  exact (Ultrafilter.compl_mem_iff_notMem.mp
    (show (g ⁻¹' B)ᶜ ∈ Ultrafilter.of (f i) from Ultrafilter.of_le _ ha))
      (Ultrafilter.mem_map.mp hB)

end TopologyByExample.Kannan
