/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Data.Finset.Powerset

/-!
# Incomparable ultrafilters for the Kannan–Rajagopalan space

For the countable case of Construction 2.5.3 we need incomparable ultrafilters
which avoid every set meeting all but finitely many rows in finite sets.
We arrange the incomparability requirements by preserving independent bits
on a decreasing family of filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

/-- The countable alphabet. Its rows form the prescribed partition. -/
abbrev D := ℕ × Fin 3 × (Finset ℕ × Finset (Finset ℕ)) × ℕ

/-- A subset of the naturals supplies one binary coordinate. -/
abbrev Bit := Set ℕ

open Classical in
/-- A finite trace determines the bit read at a letter. -/
def read (r : Bit) (d : D) : Prop := d.2.2.1.1.filter (· ∈ r) ∈ d.2.2.1.2

private theorem realize (t : Finset Bit) (b : Bit → Prop) :
    ∃ c : Finset ℕ × Finset (Finset ℕ), ∀ n k : ℕ, ∀ i ∈ t, read i (n, 0, c, k) ↔ b i := by
  classical
  have hdiff : ∀ s t : Bit, ∃ x : ℕ, (x ∈ s ↔ x ∈ t) → s = t := by
    intro s t
    by_contra! h
    exact (h 0).2 (Set.ext fun x ↦ (h x).1)
  choose f hf using hdiff
  let F := t.biUnion fun i ↦ t.image (f i)
  let code (s : Bit) := F.filter (· ∈ s)
  refine ⟨(F, (t.filter b).image code), fun n k i hi ↦ ?_⟩
  change code i ∈ (t.filter b).image code ↔ b i
  rw [Finset.mem_image]
  constructor
  · rintro ⟨j, hj, he⟩
    obtain ⟨hj, hb⟩ := Finset.mem_filter.mp hj
    have hx : f j i ∈ F :=
      Finset.mem_biUnion.mpr ⟨j, hj, Finset.mem_image_of_mem _ hi⟩
    have hji := hf j i (by
      have := Finset.ext_iff.mp he (f j i)
      simpa only [code, Finset.mem_filter, hx, true_and] using this)
    exact hji ▸ hb
  · exact fun hb ↦ ⟨i, Finset.mem_filter.mpr ⟨hi, hb⟩, rfl⟩

/-- Every sufficiently late row contains almost all its letters with tag zero. -/
def rows : Filter D :=
  (atTop : Filter ℕ).bind fun n ↦ cofinite.map (fun z ↦ (n, 0, z))

/-- Every finite assignment outside the spent set occurs in every large set. -/
def Reserve (F : Filter D) (S : Set Bit) : Prop :=
  ∀ (t : Finset Bit), (∀ i ∈ t, i ∉ S) → ∀ (b : Bit → Prop) (U : Set D), U ∈ F →
    ∃ d ∈ U, ∀ i ∈ t, read i d ↔ b i

theorem rows_reserve : Reserve rows ∅ := by
  intro t _ b U hU
  obtain ⟨c, hc⟩ := realize t b
  obtain ⟨V, hv, hs⟩ := mem_bind.mp hU
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hv
  have hn := hs n hn
  have hf := mem_cofinite.mp (mem_map.mp hn)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := ((infinite_range_of_injective
    (f := fun k : ℕ ↦ (c, k)) (fun _ _ h ↦ congrArg Prod.snd h)).sdiff hf).nonempty
  exact ⟨_, not_not.mp hk, hc n k⟩

variable {F : Filter D} {S T : Set Bit}

private theorem Reserve.weaken (h : Reserve F S) (hs : S ⊆ T) : Reserve F T :=
  fun t ht ↦ h t fun i hi hiS ↦ ht i hi (hs hiS)

/-- Deciding a set costs at most finitely many coordinates. -/
theorem Reserve.decide (h : Reserve F S) (A : Set D) :
    ∃ t : Finset Bit, Reserve (F ⊓ 𝓟 A) (S ∪ ↑t) ∨ Reserve (F ⊓ 𝓟 Aᶜ) (S ∪ ↑t) := by
  classical
  by_cases ha : Reserve (F ⊓ 𝓟 A) S
  · exact ⟨∅, Or.inl (ha.weaken subset_union_left)⟩
  unfold Reserve at ha
  push Not at ha
  obtain ⟨t, ht, b, U, hu, hb⟩ := ha
  refine ⟨t, Or.inr ?_⟩
  intro r hr c V hv
  obtain ⟨d, ⟨hu', hv'⟩, hd⟩ := h (t ∪ r) (fun i hi ↦ by
    rcases Finset.mem_union.mp hi with h1 | h1
    · exact ht _ h1
    · exact fun hiS ↦ hr i h1 (Or.inl hiS))
    (fun i ↦ if i ∈ t then b i else c i) _
    (inter_mem (mem_inf_principal.mp hu) (mem_inf_principal.mp hv))
  have hn : d ∉ A := by
    intro hh
    obtain ⟨i, hi, hn⟩ := hb d (hu' hh)
    have hh : read i d ↔ b i := by simpa [hi] using hd i (Finset.mem_union_left _ hi)
    exact hn.elim (fun e ↦ e.2 (hh.mp e.1)) fun e ↦ e.1 (hh.mpr e.2)
  refine ⟨d, hv' hn, fun i hi ↦ ?_⟩
  have hn' : i ∉ t := fun hit ↦ hr i hi (Or.inr hit)
  simpa [hn'] using hd i (Finset.mem_union_right _ hi)

/-- A fresh bit can be assigned either value. -/
theorem Reserve.force (h : Reserve F S) {i : Bit} (hi : i ∉ S) (p : Prop) :
    Reserve (F ⊓ 𝓟 {d | read i d ↔ p}) (insert i S) := by
  classical
  intro t ht b U hu
  obtain ⟨d, hd, hb⟩ := h (insert i t) (fun j hj ↦ by
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hi
    · exact fun e ↦ ht j hj (Or.inr e))
    (fun j ↦ if j = i then p else b j) _ (mem_inf_principal.mp hu)
  refine ⟨d, hd (by simpa using hb i (by simp)), fun j hj ↦ ?_⟩
  have hne : j ≠ i := fun he ↦ ht j hj (Or.inl he)
  simpa [hne] using hb j (Finset.mem_insert_of_mem hj)

/-- A requirement asks for a particular map to fail to send one ultrafilter to another. -/
abbrev Task := ℕ × ℕ × (D → D)

/-- The new filters and the finite set of bits spent at one step. -/
structure Stage where
  /-- Filters indexed by the intended ultrafilter labels. -/
  base : ℕ → Filter D
  /-- Bits no longer required to be independent. -/
  spent : Finset Bit

/-- A requirement has been satisfied permanently by incompatible large sets. -/
def Met (q : Task) (f : ℕ → Filter D) : Prop :=
  q.1 ≠ q.2.1 → ∃ B : Set D, B ∈ f q.2.1 ∧ (q.2.2 ⁻¹' B)ᶜ ∈ f q.1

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
      · simpa using (h j).force hr False
      · simpa [preimage, compl_ofPred] using ht
    · exact ⟨{d | read r d}, by simpa using (h j).force hr True, ht⟩
  let u k := if k = i then f i ⊓ 𝓟 (g ⁻¹' B)ᶜ else if k = j then f j ⊓ 𝓟 B else f k
  have hi : u i = f i ⊓ 𝓟 (g ⁻¹' B)ᶜ := by simp [u]
  have hj : u j = f j ⊓ 𝓟 B := by simp [u, Ne.symm hij]
  refine ⟨⟨u, insert r t⟩, ?_, ?_, ?_⟩
  · intro k
    change u k ≤ f k
    by_cases hk : k = i
    · subst k; rw [hi]; exact inf_le_left
    by_cases hkj : k = j
    · subst k; rw [hj]; exact inf_le_left
    simp [u, hk, hkj]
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
    rw [show u k = f k by simp [u, hk, hkj]]
    exact (h k).weaken subset_union_left

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

private def limit {ι : Type} (v : ι → Stage) (n : ℕ) : Filter D :=
  rows ⊓ ⨅ i, (v i).base n

private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ rows)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : ℕ) :
    Reserve (limit v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa [limit] using rows_reserve.weaken (empty_subset (used v))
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
  w.base ≤ limit v ∧ Met q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Task) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ rows, ∅⟩⟩
  Classical.epsilon (Good q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α] (e : α ≃ Task)

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage (e q) (fun i : Iio q ↦ g i i.property)

private theorem good_stages (he : (#α).ord = Ordinal.type (α := α) (· < ·))
    (q : α) : Good (e q) (fun r : Iio q ↦ stages e r) (stages e q) := by
  induction q using WellFoundedLT.induction with
  | ind q ih =>
    let v := fun i : Iio q ↦ stages e i
    have hm : Antitone fun i ↦ (v i).base := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (ih j j.property).1.trans (limit_le (fun k : Iio (j : α) ↦ stages e k) ⟨i, hl⟩)
    have hr : ∀ n, Reserve (limit v n) (used v) := by
      apply limit_reserve v hm (fun i n ↦ ((ih i i.property).1 n).trans inf_le_left)
      intro i n
      apply ((ih i i.property).2.2 n).weaken
      intro r h
      rcases h with h | h
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨⟨j, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩, hj⟩
      exact mem_iUnion.mpr ⟨i, h⟩
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans task_size))
    have eq : stages e q = nextStage (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good (e q) v w from advance (limit v) hr hs (e q))

include e in
private theorem final_base (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : ℕ → Filter D, (∀ n, f n ≤ rows) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Met q f := by
  have hg := good_stages e he
  have hm : Antitone fun i ↦ (stages e i).base := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (hg j).1.trans (limit_le (fun k : Iio j ↦ stages e k) ⟨i, h⟩)
  have hr : ∀ n, Reserve (limit (stages e) n) (used (stages e)) := by
    apply limit_reserve _ hm (fun i n ↦ ((hg i).1 n).trans inf_le_left)
    intro i n
    apply ((hg i).2.2 n).weaken
    intro r h
    rcases h with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨j, hj⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  refine ⟨limit (stages e), fun _ ↦ inf_le_left, ?_, ?_⟩
  · intro n
    rw [Filter.neBot_iff]
    intro h
    obtain ⟨_, hd, _⟩ := hr n ∅ (by simp) (fun _ ↦ False) ∅ (by rw [h]; simp)
    exact hd
  · intro q
    obtain ⟨i, rfl⟩ := e.surjective q
    intro hn
    obtain ⟨B, hb, ha⟩ := (hg i).2.1 hn
    exact ⟨B, limit_le (stages e) i _ hb, limit_le (stages e) i _ ha⟩

/-- Countably many Rudin–Keisler incomparable ultrafilters extending the row filter. -/
theorem exists_incomparable :
    ∃ u : ℕ → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i j, i ≠ j → ∀ g : D → D, (u i).map g ≠ u j := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Task
  obtain ⟨f, hf, hn, hm⟩ := @final_base Task l hw (Equiv.refl _) he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i j hij g h
  obtain ⟨B, hb, ha⟩ := hm (i, j, g) hij
  have hB : B ∈ (Ultrafilter.of (f i)).map g := h.symm ▸
    (show B ∈ Ultrafilter.of (f j) from Ultrafilter.of_le _ hb)
  exact (Ultrafilter.compl_mem_iff_notMem.mp
    (show (g ⁻¹' B)ᶜ ∈ Ultrafilter.of (f i) from Ultrafilter.of_le _ ha))
      (Ultrafilter.mem_map.mp hB)

end TopologyByExample.Kannan
