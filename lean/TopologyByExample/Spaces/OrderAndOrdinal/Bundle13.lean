/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle08
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle23
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle13`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DiscreteAlephOmega
section _Consolidated_001

/-!
# An intermediate cardinality under cardinal arithmetic hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Ordinal

namespace TopologyByExample.DiscreteAlephOmega

/-- The discrete space of cardinality aleph omega. -/
abbrev Space := WithDiscreteTopology (aleph.{0} omega0).ord.ToType

/-- Size of the discrete space. -/
theorem size : #Space = aleph omega0 := by
  exact (mk_congr (WithTopology.equiv (aleph.{0} omega0).ord.ToType ⊥)).trans (mk_ord_toType _)

/-- This cardinal is above all finite-index alephs. -/
theorem uncountable : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size, ← aleph_zero, aleph_lt_aleph]
  exact omega0_pos

/-- The cofinality of the continuum power exceeds that of aleph omega. -/
theorem ne_power : aleph.{0} omega0 ≠ 2 ^ 𝔠 := by
  intro h
  have hc := lt_cof_ord_power aleph0_le_continuum (show (1 : Cardinal.{0}) < 2 from one_lt_two)
  rw [← h, ord_aleph, cof_omega isSuccLimit_omega0, cof_omega0] at hc
  exact hc.not_ge aleph0_le_continuum

/-- A weak bound on the size by the power of the continuum is strict. -/
theorem lt_of_le (h : aleph.{0} omega0 ≤ 2 ^ 𝔠) : #Space < 2 ^ 𝔠 :=
  size ▸ h.lt_of_ne ne_power

/-- The opposite comparison rules out a strict bound. -/
theorem not_lt_of_not_le (h : ¬aleph.{0} omega0 ≤ 2 ^ 𝔠) : ¬#Space < 2 ^ 𝔠 := by
  rw [size]
  exact fun h' ↦ h h'.le

/-- Compare the size with the continuum. -/
theorem le (h : aleph.{0} omega0 ≤ 𝔠) : #Space ≤ 𝔠 := size.trans_le h

/-- The negative comparison with the continuum. -/
theorem not_le (h : ¬aleph.{0} omega0 ≤ 𝔠) : ¬#Space ≤ 𝔠 := by
  rwa [size]

end TopologyByExample.DiscreteAlephOmega

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.LargeBlockTrees
section _Consolidated_002

/-!
# Large uniquely homogeneous trees of hyperconnected blocks

The independent tests of KannanUltrafilters and simultaneous separation
of FewMapsLimits work also on an uncountable alphabet. With a single
such block type we obtain the uncountable analogue of BlockTrees.
A smaller common support for the ultrafilters ensures that every
point-countable family of open sets in one star has size less than the star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.LargeBlockTrees

/-- The alphabet includes a spare coordinate for the cocountable condition. -/
abbrev Letter (A : Type) := (Finset A × Finset (Finset A)) × A

/-- A step of the simultaneous separation argument. -/
structure Step (A B : Type) where
  /-- The current family of filters. -/
  base : Option B → Filter (Letter A)
  /-- Test bits spent at this step. -/
  spent : Finset (Set A)

variable {A : Type} [Uncountable A] {B : Type}

local notation "D" => Letter A
local notation "P" => Option A
local notation "Bit" => Set A
local notation "Stage" => Step A B
local notation "Job" => (Option B × Option B × (Letter A → Letter A))
local notation "rows" => (cocountable : Filter (Letter A))

private theorem mk_letter : #D = #A := by
  simp only [Letter, mk_prod, lift_id, mk_finset_of_infinite]
  rw [mul_eq_self (aleph0_le_mk A), mul_eq_self (aleph0_le_mk A)]

private theorem mk_pts : #P = #A := by
  rw [mk_option, add_eq_left (aleph0_le_mk A) (one_le_aleph0.trans (aleph0_le_mk A))]

open Classical in
/-- A finite trace determines the bit read at a letter. -/
def read (r : Bit) (d : D) : Prop := d.1.1.filter (· ∈ r) ∈ d.1.2

private theorem realize (t : Finset Bit) (b : Bit → Prop) :
    ∃ c : Finset A × Finset (Finset A), ∀ k : A, ∀ i ∈ t, read i (c, k) ↔ b i := by
  classical
  have hdiff : ∀ s t : Bit, ∃ x : A, (x ∈ s ↔ x ∈ t) → s = t := by
    intro s t
    by_contra! h
    exact (h (Classical.arbitrary A)).2 (Set.ext fun x ↦ (h x).1)
  choose f hf using hdiff
  let F := t.biUnion fun i ↦ t.image (f i)
  let code (s : Bit) := F.filter (· ∈ s)
  refine ⟨(F, (t.filter b).image code), fun k i hi ↦ ?_⟩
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

/-- Every finite assignment outside the spent set occurs in every large set. -/
def Reserve (F : Filter D) (S : Set Bit) : Prop :=
  ∀ (t : Finset Bit), (∀ i ∈ t, i ∉ S) → ∀ (b : Bit → Prop) (U : Set D), U ∈ F →
    ∃ d ∈ U, ∀ i ∈ t, read i d ↔ b i

private theorem rows_reserve : Reserve rows ∅ := by
  intro t _ b U hU
  obtain ⟨c, hc⟩ := realize t b
  obtain ⟨k, hk⟩ : ∃ k : A, (c, k) ∈ U := by
    by_contra! hn
    have h : (Set.univ : Set A).Countable :=
      ((mem_cocountable.mp hU).preimage (f := fun k ↦ (c, k))
        (fun _ _ e ↦ (Prod.mk.inj e).2)).mono fun x _ ↦ hn x
    exact not_countable_univ h
  exact ⟨_, hk, hc k⟩

variable {F : Filter (Letter A)} {S T : Set (Set A)}

omit [Uncountable A] in
private theorem Reserve.weaken (h : Reserve F S) (hs : S ⊆ T) : Reserve F T :=
  fun t ht ↦ h t fun i hi hiS ↦ ht i hi (hs hiS)

omit [Uncountable A] in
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

omit [Uncountable A] in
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

private def Separate (q : Job) (f : Option B → Filter D) : Prop :=
  ∃ B : Set D, (∀ k ≠ q.1, B ∈ f k) ∧ (q.2.2 ⁻¹' B)ᶜ ∈ f q.1

omit [Uncountable A] in
private theorem advance {S : Set Bit} (f : Option B → Filter D) (h : ∀ i, Reserve (f i) S)
    (hs : #S < 2 ^ #A) (q : Job) : ∃ v : Stage, v.base ≤ f ∧ Separate q v.base ∧
      ∀ i, Reserve (v.base i) (S ∪ ↑v.spent) := by
  classical
  obtain ⟨i, _, g⟩ := q
  obtain ⟨r, hr⟩ : ∃ r : Bit, r ∉ S := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, mk_set] at hs
    exact lt_irrefl _ hs
  obtain ⟨t, ht⟩ := (h i).decide (g ⁻¹' {d | read r d})
  obtain ⟨B, hb, ha⟩ : ∃ B : Set D, (∀ k, Reserve (f k ⊓ 𝓟 B) (insert r S)) ∧
      Reserve (f i ⊓ 𝓟 (g ⁻¹' B)ᶜ) (S ∪ ↑t) := by
    rcases ht with ht | ht
    · exact ⟨{d | ¬read r d}, fun k ↦ by simpa using (h k).force hr False,
        by simpa [preimage, compl_ofPred] using ht⟩
    · exact ⟨{d | read r d}, fun k ↦ by simpa using (h k).force hr True, ht⟩
  let u k := if k = i then f k ⊓ 𝓟 (g ⁻¹' B)ᶜ else f k ⊓ 𝓟 B
  refine ⟨⟨u, insert r t⟩, ?_, ⟨B, ?_, ?_⟩, ?_⟩
  · intro k
    change u k ≤ f k
    unfold u
    split <;> exact inf_le_left
  · intro k hk
    change B ∈ u k
    rw [show u k = _ from ite_eq_right hk]
    exact mem_inf_of_right (mem_principal_self _)
  · change _ ∈ u i
    simp only [u, ite_true]
    exact mem_inf_of_right (mem_principal_self _)
  · intro k
    change Reserve (u k) (S ∪ ↑(insert r t : Finset Bit))
    rw [Finset.coe_insert]
    by_cases hk : k = i
    · subst k
      simp only [u, ite_true]
      exact ha.weaken (by grind)
    simp only [u, ite_eq_right hk]
    exact (hb k).weaken (by grind)

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

private def limit {ι : Type} (v : ι → Stage) (n : Option B) : Filter D :=
  rows ⊓ ⨅ i, (v i).base n

omit [Uncountable A] in
private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ rows)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : Option B) :
    Reserve (limit v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa [limit] using rows_reserve.weaken (empty_subset (used v))
  intro t ht b U hu
  have hd : Directed (· ≥ ·) (fun i ↦ (v i).base n) := fun i j ↦
    ⟨max i j, hm (le_max_left _ _) n, hm (le_max_right _ _) n⟩
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd B).mp hb
  exact hr i n t ht b _ (inter_mem ((hl i n) ha) hi)

private theorem small_used {ι : Type} (v : ι → Stage) (h : #ι < 2 ^ #A) : #(used v) < 2 ^ #A := by
  apply (mk_iUnion_le (fun i ↦ ((v i).spent : Set Bit))).trans_lt
  exact mul_lt_of_lt ((aleph0_le_mk A).trans (cantor _).le) h
    ((ciSup_le' fun _ ↦ mk_le_aleph0).trans_lt ((aleph0_le_mk A).trans_lt (cantor _)))

private theorem task_size (cap : #(Option B) ≤ 2 ^ #A) : #Job = 2 ^ #A := by
  have h := aleph0_le_mk A
  rw [mk_prod, mk_prod, mk_arrow]
  simp only [lift_id, mk_letter, power_self_eq h]
  rw [mul_eq_right (h.trans (cantor _).le) cap (mk_ne_zero_iff.mpr inferInstance),
    mul_eq_right (h.trans (cantor _).le) cap (mk_ne_zero_iff.mpr inferInstance)]

private def Good (q : Job) {ι : Type} (v : ι → Stage) (w : Stage) : Prop :=
  w.base ≤ limit v ∧ Separate q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Job) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ rows, ∅⟩⟩
  Classical.epsilon (Good q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α]
  (e : α ≃ Option B × Option B × (Letter A → Letter A))

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage (e q) (fun i : Iio q ↦ g i i.property)

private theorem good_stages (cap : #(Option B) ≤ 2 ^ #A)
    (he : (#α).ord = Ordinal.type (α := α) (· < ·))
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
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans (task_size cap)))
    have eq : stages e q = nextStage (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good (e q) v w from advance (limit v) hr hs (e q))

include e in
private theorem final_base (cap : #(Option B) ≤ 2 ^ #A)
    (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : Option B → Filter D, (∀ n, f n ≤ rows) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Separate q f := by
  have hg := good_stages e cap he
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
    obtain ⟨B, hb, ha⟩ := (hg i).2.1
    exact ⟨B, fun k hk ↦ limit_le (stages e) i _ (hb k hk), limit_le (stages e) i _ ha⟩

/-- For each map out of a given ultrafilter there is a single test set
large for every other ultrafilter but small for the image. -/
theorem simultaneous_general (cap : #(Option B) ≤ 2 ^ #A) :
    ∃ u : Option B → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i (g : D → D), ∃ B : Set D, (∀ j ≠ i, B ∈ u j) ∧ (g ⁻¹' B)ᶜ ∈ u i := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Job
  obtain ⟨f, hf, hn, hm⟩ := @final_base A _ B Job l hw (Equiv.refl _) cap he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i g
  obtain ⟨B, hb, ha⟩ := hm (i, none, g)
  exact ⟨B, fun j hj ↦ Ultrafilter.of_le _ (hb j hj), Ultrafilter.of_le _ ha⟩

/-- Simultaneously separate as many ultrafilters as there are letters. -/
theorem simultaneous :
    ∃ u : P → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i (g : D → D), ∃ B : Set D, (∀ j ≠ i, B ∈ u j) ∧ (g ⁻¹' B)ᶜ ∈ u i :=
  simultaneous_general (mk_pts.trans_le (Cardinal.cantor _).le)

/-- At size two to the continuum we can use a common support of size continuum. -/
theorem supported :
    ∃ u : P → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      (∀ i (g : D → D), ∃ B : Set D, (∀ j ≠ i, B ∈ u j) ∧ (g ⁻¹' B)ᶜ ∈ u i) ∧
        (#A = 2 ^ 𝔠 → ∃ T : Set D, #T ≤ 𝔠 ∧ ∀ i, T ∈ u i) := by
  by_cases h : #A = 2 ^ 𝔠
  · have cap : #P ≤ 2 ^ #ℝ := by rw [mk_pts, h, mk_real]
    obtain ⟨v, hv, hw⟩ := simultaneous_general cap
    have le : #(Letter ℝ) ≤ #D := by
      rw [mk_letter, mk_letter, h, mk_real]
      exact (Cardinal.cantor _).le
    obtain ⟨e⟩ := le
    refine ⟨fun i ↦ Ultrafilter.map e (v i), ?_, ?_, ?_⟩
    · intro i U hu
      apply hv i
      exact mem_cocountable.mpr ((mem_cocountable.mp hu).preimage e.injective)
    · intro i g
      obtain ⟨C, hc, hc'⟩ := hw i (Function.invFun e ∘ g ∘ e)
      refine ⟨e '' C, fun j hj ↦ ?_, ?_⟩
      · rw [Ultrafilter.mem_map, e.injective.preimage_image]
        exact hc j hj
      rw [Ultrafilter.mem_map]
      apply mem_of_superset hc'
      intro d hd
      rintro ⟨t, ht, he⟩
      apply hd
      change Function.invFun e (g (e d)) ∈ C
      rw [← he, Function.leftInverse_invFun e.injective t]
      exact ht
    · refine fun _ ↦ ⟨range e, mk_range_le.trans ?_, fun i ↦ ?_⟩
      · rw [mk_letter, mk_real]
      rw [Ultrafilter.mem_map, preimage_range]
      exact univ_mem
  obtain ⟨u, hu, hw⟩ := simultaneous (A := A)
  exact ⟨u, hu, hw, fun e ↦ (h e).elim⟩

/-! ## The block on one star -/

/-- Interpret a point of the block as a parent and a letter. -/
def splitPoint : P ≃ P × D := Classical.choice (Cardinal.eq.mp (by
  rw [mk_prod, lift_id, lift_id, mk_letter, mk_pts, mul_eq_self (aleph0_le_mk A)]))

/-- The children of a point form its assigned fibre. -/
def child (x : P) (d : D) := splitPoint.symm (x, d)

/-- Ultrafilter assigned to x. -/
def u (x : P) := supported.choose x

private theorem child_inj (x : P) : Function.Injective (child x) :=
  fun _ _ h ↦ (Prod.mk.inj (splitPoint.symm.injective h)).2

private theorem avoid (x : P) (s : Set P) (hs : s.Countable) :
    ∀ᶠ d in (u x : Filter D), child x d ∉ s := by
  apply supported.choose_spec.1
  exact mem_cocountable.mpr (by simpa [compl_ofPred, preimage] using hs.preimage (child_inj x))

/-- Large sets contain ultrafilter-many children. -/
def Large (V : Set P) (x : P) := ∀ᶠ d in (u x : Filter D), child x d ∈ V

/-- The topology on a star, using the same two conditions as in FewMapsLimits. -/
structure BlockOpen (V : Set P) : Prop where
  /-- Largeness at each included point. -/
  inside : ∀ x ∈ V, Large V x
  /-- Nonempty opens are large at all but finitely many points. -/
  many : V.Nonempty → ∀ᶠ x in cofinite, Large V x

variable {U V : Set (Option A)}

/-- Stability of block opens under intersections. -/
theorem BlockOpen.inter (hu : BlockOpen U) (hv : BlockOpen V) : BlockOpen (U ∩ V) := by
  refine ⟨fun x hx ↦ (hu.inside x hx.1).and (hv.inside x hx.2), ?_⟩
  rintro ⟨x, hx, hx'⟩
  filter_upwards [hu.many ⟨x, hx⟩, hv.many ⟨x, hx'⟩] with y hy hy'
  exact hy.and hy'

private theorem cc_open (h : Uᶜ.Countable) : BlockOpen U := by
  have he (x) : Large U x :=
    (avoid x _ h).mono fun _ e ↦ not_not.mp e
  exact ⟨fun x _ ↦ he x, fun _ ↦ Eventually.of_forall he⟩

private theorem singleton_compl (x : P) : BlockOpen {x}ᶜ := cc_open (by simp)

private theorem meet (hu : BlockOpen U) (hv : BlockOpen V)
    (hu' : U.Nonempty) (hv' : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, h, h'⟩ := ((hu.many hu').and (hv.many hv')).exists
  obtain ⟨d, hd⟩ := (h.and h').exists
  exact ⟨_, hd⟩

private theorem point_test {f : P → P}
    (hf : ∀ V, BlockOpen V → BlockOpen (f ⁻¹' V))
    (x : P) (h : x ≠ f x) : ∀ᶠ d in (u x : Filter D), f (child x d) = f x := by
  let g (d : D) := (splitPoint (f (child x d))).2
  obtain ⟨B, hb, ha⟩ := supported.choose_spec.2.1 x g
  let W : Set P := {y | y = f x ∨
    (y ≠ x ∧ (splitPoint y).1 ≠ x ∧ (splitPoint y).2 ∈ B)}
  have hl (y : P) (hy : y ≠ x) : Large W y := by
    have h' : B ∈ (u y : Filter D) := hb _ hy
    filter_upwards [h', avoid y _ (countable_singleton x)] with d hd hn
    refine .inr ⟨hn, ?_⟩
    simpa only [child, Equiv.apply_symm_apply] using And.intro hy hd
  have hv : BlockOpen W := by
    constructor
    · rintro y (rfl | h')
      · exact hl _ h.symm
      exact hl y h'.1
    intro _
    filter_upwards [(finite_singleton x).compl_mem_cofinite] with y hy
    exact hl y hy
  have ht := (hf W hv).inside x (.inl rfl)
  have ha' : (g ⁻¹' B)ᶜ ∈ (u x : Filter D) := ha
  filter_upwards [ht, ha'] with d hd hn
  exact hd.resolve_right fun h' ↦ hn h'.2.2

/-- Every continuous self-map of the block is constant or the identity. -/
theorem classify_block {f : P → P}
    (hf : ∀ V, BlockOpen V → BlockOpen (f ⁻¹' V)) :
    (∃ t, ∀ x, f x = t) ∨ f = id := by
  by_cases h : ∀ x, x = f x
  · exact .inr (funext fun x ↦ (h x).symm)
  push Not at h
  obtain ⟨x, hx⟩ := h
  refine .inl ⟨f x, ?_⟩
  intro z
  by_contra hz
  have he := (hf _ (singleton_compl (f x))).many ⟨z, hz⟩
  have hval : ∀ᶠ d in (u x : Filter D), Large (f ⁻¹' {f x}ᶜ) (child x d) :=
    (avoid x _ (mem_cofinite.mp he).countable).mono fun _ h ↦ not_not.mp h
  obtain ⟨d, hd, hn, hl⟩ := ((point_test hf x hx).and
    ((avoid x _ (countable_singleton (f x))).and hval)).exists
  have hm : child x d ≠ f (child x d) := fun eq ↦ hn (eq.trans hd)
  obtain ⟨a, ha, ha'⟩ := ((point_test hf _ hm).and hl).exists
  exact ha' (ha.trans hd)

/-! ## Coordinates on the tree -/

open FreeGroup
/-- Equality used for the free group coordinates in this section. -/
local instance coordinateDecidableEq : DecidableEq A := Classical.typeDecidableEq _

local notation "G" => FreeGroup A

/-- Star indexed by the points of a block. -/
def star (g : G) : P → G
  | none => g
  | some n => g * of n

/-- First step from j, or the centre for a step opposite the orientation. -/
def coord (j z : G) : P :=
  match (j⁻¹ * z).toWord.head? with
  | some (n, true) => some n
  | _ => none

omit [Uncountable A] in
private theorem center (j : G) : coord j j = none := by simp [coord]

omit [Uncountable A] in
private theorem own (j : G) (n : P) : coord j (star j n) = n := by
  cases n <;> simp [star, coord]

omit [Uncountable A] in
private theorem away {j g : G} (h : j ≠ g) (n : P) :
    coord j (star g n) = coord j g := by
  cases n with
  | none => rfl
  | some n =>
    have he : (j⁻¹ * g).toWord ≠ [] := by simpa [toWord_eq_nil_iff, inv_mul_eq_one] using h
    unfold coord
    rw [star, ← mul_assoc, of, toWord_mul_mk_eq]
    cases hw : (j⁻¹ * g).toWord with
    | nil => exact (he hw).elim
    | cons a l =>
      cases l with
      | nil =>
        by_cases h' : a = (n, false)
        · simp [h']
        simp [h']
      | cons b l => split_ifs <;> simp

omit [Uncountable A] in
private theorem distinguish {z w : G} (h : ∀ j, coord j z = coord j w) : z = w := by
  have h0 : coord z w = none := (h z).symm.trans (center z)
  cases he : (z⁻¹ * w).toWord with
  | nil => simpa [toWord_eq_nil_iff, inv_mul_eq_one] using he
  | cons a l =>
    rcases a with ⟨n, _ | _⟩
    · let k := z * (of n)⁻¹
      have ek : z = star k (some n) := by simp [k, star]
      have hm : coord k w = some n := (h k).symm.trans (by conv_lhs => rw [ek]; exact own k _)
      have hw : (k⁻¹ * w).toWord = l := by
        rw [show k⁻¹ * w = of n * (z⁻¹ * w) by simp [k, mul_assoc], of, toWord_mk_mul_eq]
        simp [he]
      have hr := isReduced_toWord (x := z⁻¹ * w)
      rw [he] at hr
      unfold coord at hm
      rw [hw] at hm
      cases l with
      | nil => simp at hm
      | cons a l =>
        rcases a with ⟨m, _ | _⟩
        · simp at hm
        simp at hm
        subst m
        simp [isReduced_cons_cons] at hr
    simp [coord, he] at h0

omit [Uncountable A] in
private theorem propagate (Q : G → Prop)
    (step : ∀ g n, Q g ↔ Q (g * of n)) {x : G} (hx : Q x) (z : G) : Q z := by
  have aux (w : G) (g : G) : Q g ↔ Q (g*w) := by
    induction w using FreeGroup.induction_on generalizing g with
    | one => simp
    | of n => exact step _ _
    | inv_of n _ => simpa using (step (g * (of n)⁻¹) n).symm
    | mul u v hu hv => simpa [mul_assoc] using (hu g).trans (hv (g * u))
  simpa using (aux (x⁻¹ * z) x).mp hx

omit [Uncountable A] in
private theorem pair {j k : G} (hne : j ≠ k) (z : G) :
    coord j z = coord j k ∨ coord k z = coord k j := by
  refine propagate (fun w ↦ coord j w = coord j k ∨ coord k w = coord k j)
    ?_ (x := j) (.inr rfl) z
  intro g n
  by_cases hj : j = g
  · subst g
    have ha := away hne.symm (some n)
    rw [star] at ha
    simp [ha]
  have ha := away hj (some n)
  rw [star] at ha
  by_cases hk : k = g
  · simp [ha, hk]
  have hb := away hk (some n)
  rw [star] at hb
  rw [ha, hb]

/-! ## Topology and translations -/

/-- Free group with a star topology on each outgoing star. -/
def Tree (A : Type) := FreeGroup A

/-- Identify vertices and group elements. -/
def vertex : G ≃ Tree A := Equiv.refl _

/-- Include a star in the tree. -/
def arm (g : G) := vertex ∘ star g

instance : Infinite (Tree A) := Infinite.of_injective (vertex ∘ of)
  (vertex.injective.comp of_injective)

instance : TopologicalSpace (Tree A) where
  IsOpen W := ∀ g, BlockOpen (arm g ⁻¹' W)
  isOpen_univ := fun _ ↦
    ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := fun g ↦ (hu g).inter (hv g)
  isOpen_sUnion S hs := by
    intro g
    constructor
    · rintro x ⟨W, ha, hx⟩
      exact (hs _ ha g |>.inside x hx).mono fun _ h ↦ mem_sUnion_of_mem h ha
    rintro ⟨x, W, ha, hx⟩
    filter_upwards [(hs _ ha g).many ⟨x, hx⟩] with y hy
    exact hy.mono fun _ h ↦ mem_sUnion_of_mem h ha

private theorem op {W : Set (Tree A)} : IsOpen W ↔ ∀ g, BlockOpen (arm g ⁻¹' W) := Iff.rfl

omit [Uncountable A] in
private theorem arm_inj (g : G) : Function.Injective (arm g) :=
  vertex.injective.comp (Function.LeftInverse.injective (own g))

/-- All countable traces on stars are closed. -/
theorem countable_closed : CountableSetsClosed (Tree A) := by
  constructor
  intro W hw
  refine isOpen_compl_iff.mp (op.mpr fun g ↦ cc_open ?_)
  rw [preimage_compl, compl_compl]
  exact hw.preimage (arm_inj _)

private theorem connected : PreconnectedSpace (Tree A) := by
  refine preconnectedSpace_iff_clopen.mpr fun S hs ↦ ?_
  rcases S.eq_empty_or_nonempty with h | ⟨z, hz⟩
  · exact .inl h
  obtain ⟨x, rfl⟩ := vertex.surjective z
  refine .inr (eq_univ_of_forall fun w ↦ ?_)
  obtain ⟨v, rfl⟩ := vertex.surjective w
  refine propagate (fun g ↦ vertex g ∈ S) ?_ hz v
  intro g n
  have e (a b : P) (ha : arm g a ∈ S) (hb : arm g b ∉ S) : False := by
    obtain ⟨_, hu, hv⟩ := meet (op.mp hs.isOpen g)
      (op.mp hs.compl.isOpen g) ⟨a, ha⟩ ⟨b, hb⟩
    exact hv hu
  exact ⟨fun h ↦ by_contra (e none (some n) h), fun h ↦ by_contra (e (some n) none h)⟩

private theorem project_open (j : G) (hv : BlockOpen V) :
    IsOpen ((coord j ∘ vertex.symm) ⁻¹' V) := by
  apply op.mpr
  intro g
  by_cases h : j = g
  · subst g
    simpa [arm, preimage_preimage, Function.comp_def, own] using hv
  by_cases he : coord j g ∈ V
  · apply cc_open
    have h0 : (arm g ⁻¹' ((coord j ∘ vertex.symm) ⁻¹' V))ᶜ = ∅ := by
      ext; simp [arm, away h, he]
    rw [h0]; exact countable_empty
  have ht : ∀ y, y ∉ arm g ⁻¹' ((coord j ∘ vertex.symm) ⁻¹' V) :=
    by simp [arm, away h, he]
  exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩

private def branch (j : G) := (coord j ∘ vertex.symm) ⁻¹' {none}ᶜ

private theorem branch_open (j : G) : IsOpen (branch j) :=
  project_open j (singleton_compl _)

/-- The vertices in the positive direction form one side of a cut. -/
theorem cut : CutPointSpace (Tree A) := by
  have : ConnectedSpace (Tree A) := { connected with toNonempty := inferInstance }
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨j, rfl⟩ := vertex.surjective z
  let W := (branch j)ᶜ ∩ {vertex j}ᶜ
  have hv : IsOpen W := by
    apply op.mpr
    intro g
    by_cases he : j = g
    · subst g
      have ht : ∀ x, x ∉ arm j ⁻¹' W := by
        rintro (_ | n)
        · simp [W, arm, star]
        simp [W, branch, arm, own]
      exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩
    by_cases hk : coord j g = none
    · apply cc_open
      have ht : arm g ⁻¹' W = arm g ⁻¹' {vertex j}ᶜ := by
        ext; simp [W, branch, arm, away he, hk]
      rw [ht, preimage_compl, compl_compl]
      exact (countable_singleton _).preimage (arm_inj _)
    have ht : ∀ x, x ∉ arm g ⁻¹' W := by simp [W, branch, arm, away he, hk]
    exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩
  let n := Classical.arbitrary A
  have hm : arm j (some n) ∈ branch j := by simp [branch, arm, own]
  have hj : vertex j ∉ branch j := by simp [branch, center]
  let k := j * (of n)⁻¹
  have hne : j ≠ k := by simp [k]
  have hk : coord j k = none := by
    rw [← away hne (some n), show star k (some n) = j by simp [k, star], center]
  intro hc
  obtain ⟨_, _, h1, h2⟩ := hc _ W (branch_open j) hv (fun y hy ↦
    (em (y ∈ branch j)).imp_right fun h ↦ ⟨h, hy⟩)
    ⟨_, fun e ↦ hj ((show arm j (some n) = vertex j from e) ▸ hm), hm⟩
    ⟨vertex k, by simp [Ne.symm hne], by simp [W, branch, hk, Ne.symm hne]⟩
  exact h2.1 h1

private theorem along_star (f : Tree A ≃ₜ Tree A) (g : G) :
    ∃ j, ∀ n, f (arm g n) = arm j n := by
  let w (n : P) := vertex.symm (f (arm g n))
  have hc (k : G) : (∃ t, ∀ n, coord k (w n) = t) ∨
      (fun n ↦ coord k (w n)) = id :=
    classify_block (f := fun n ↦ coord k (w n)) fun W hv ↦
      op.mp ((project_open k hv).preimage f.continuous) g
  let a := Classical.arbitrary A
  obtain ⟨j, hj⟩ : ∃ j, coord j (w none) ≠ coord j (w (some a)) := by
    by_contra! he
    have hh := arm_inj g (f.injective (vertex.symm.injective (distinguish he)))
    contradiction
  have hid := (hc j).resolve_left (by
    rintro ⟨t, ht⟩
    exact hj ((ht _).trans (ht _).symm))
  have h (n) : coord j (w n) = n := congrFun hid n
  refine ⟨j, fun n ↦ vertex.symm.injective (distinguish fun k ↦ ?_)⟩
  change coord k (w n) = coord k (vertex.symm (vertex (star j n)))
  rw [Equiv.symm_apply_apply]
  by_cases hne : j = k
  · rw [← hne, h, own]
  rw [away (Ne.symm hne)]
  obtain ⟨m, hm⟩ := (show ({coord j k, coord k j} : Set P).Finite by simp).exists_notMem
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hm
  have e := (pair hne (w m)).resolve_left (by rw [h]; exact hm.1)
  rcases hc k with ⟨t, ht⟩ | hi
  · exact (ht n).trans ((ht m).symm.trans e)
  exact (hm.2 ((congrFun hi m).symm.trans e)).elim

/-- A homeomorphism is determined by its value at one vertex. -/
theorem translations (f : Tree A ≃ₜ Tree A) (x y : G) :
    f (vertex y) = vertex (vertex.symm (f (vertex x)) * x⁻¹ * y) := by
  let H (g : G) := vertex.symm (f (vertex g))
  have h (g : G) (n : A) : H (g * of n) = H g * of n := by
    obtain ⟨j, hj⟩ := along_star f g
    have hh : H g = j := by simpa [H, arm, star] using congrArg vertex.symm (hj none)
    rw [hh]
    simpa [H, arm, star] using congrArg vertex.symm (hj (some n))
  apply vertex.symm.injective
  rw [Equiv.symm_apply_apply]
  apply propagate (fun g ↦ H g = H x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

private theorem shift_cont (a : G) :
    Continuous (vertex ∘ (a * ·) ∘ vertex.symm) := by
  refine continuous_def.mpr fun W hu ↦ op.mpr fun g ↦ ?_
  have he : (vertex ∘ (a * ·) ∘ vertex.symm) ∘ arm g = arm (a*g) := by
    funext n
    cases n <;> simp [arm, star, mul_assoc]
  rw [← preimage_comp, he]
  exact op.mp hu (a*g)

private def shift (a : G) : Tree A ≃ₜ Tree A where
  toFun := vertex ∘ (a * ·) ∘ vertex.symm
  invFun := vertex ∘ (a⁻¹ * ·) ∘ vertex.symm
  left_inv := by intro x; simp
  right_inv := by intro x; simp
  continuous_toFun := shift_cont _
  continuous_invFun := shift_cont _

/-- Translations act simply transitively. -/
theorem unique : UniquelyHomogeneousSpace (Tree A) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := vertex.surjective x
  obtain ⟨k, rfl⟩ := vertex.surjective y
  refine ⟨shift (k * g⁻¹), by simp [shift], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := vertex.surjective z
  simpa [he, shift] using translations f g w

/-! ## Large discrete sets and open covers -/

/-- A predecessor of the group identity. -/
def prev (a : A) : G := (of a)⁻¹

omit [Uncountable A] in
private theorem prev_inj : Function.Injective (prev (A := A)) :=
  fun _ _ h ↦ of_injective (inv_injective h)

private def side (a : A) : Set (Tree A) :=
  (coord (prev a) ∘ vertex.symm) ⁻¹' {some a}ᶜ

private theorem side_open (a : A) : IsOpen (side a) :=
  project_open _ (singleton_compl _)

omit [Uncountable A] in
private theorem side_mem (a : A) : vertex (prev a) ∈ side a :=
  by simp [side, center]

omit [Uncountable A] in
private theorem other {a b : A} (h : a ≠ b) : coord (prev a) (prev b) = some a := by
  have ha : prev a ≠ prev b := fun he ↦ h (prev_inj he)
  rw [← away ha (some b), show star (prev b) (some b) = star (prev a) (some a) by
    simp [prev, star], own]

omit [Uncountable A] in
private theorem unique_side {a b : A} {z : Tree A} (ha : z ∈ side a) (hb : z ∈ side b) :
    a = b := by
  by_contra h
  have ht := pair (show prev a ≠ prev b from fun he ↦ h (prev_inj he)) (vertex.symm z)
  rw [other h, other (Ne.symm h)] at ht
  exact ht.elim ha hb

private def outside : Set (Tree A) := {z | ∀ a, coord (prev a) (vertex.symm z) ≠ none}

private theorem outside_open : IsOpen (outside (A := A)) := by
  apply op.mpr
  intro g
  by_cases h : ∃ a, prev a ≠ g ∧ coord (prev a) g = none
  · obtain ⟨a, ha, he⟩ := h
    have ht : ∀ x, x ∉ arm g ⁻¹' outside := by
      intro x hx
      exact hx a (by simp [arm, away ha, he])
    exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩
  apply cc_open
  apply (countable_singleton none).mono
  intro x hx
  by_contra hn
  apply hx
  intro a
  by_cases he : prev a = g
  · simpa [arm, he, own] using hn
  simpa [arm, away he] using (show coord (prev a) g ≠ none from fun eq ↦ h ⟨a, he, eq⟩)

private theorem deep (a : A) : ∃ W : Set (Tree A), IsOpen W ∧ W.Nonempty ∧ W ⊆ side a ∧
    Disjoint W outside := by
  let k := prev a * (of a)⁻¹
  have hk : k ≠ prev a := by simp [k]
  have h1 : coord k (prev a) = some a := by
    rw [show prev a = star k (some a) by simp [k, star], own]
  have h2 : coord (prev a) k = none := by
    simp [k, coord, toWord_inv, invRev]
  let W := (coord k ∘ vertex.symm) ⁻¹' {some a}ᶜ
  have hs {z : Tree A} (hz : z ∈ W) : coord (prev a) (vertex.symm z) = none :=
    ((pair hk _).resolve_left (fun he ↦ hz (he.trans h1))).trans h2
  exact ⟨W, project_open _ (singleton_compl _), ⟨vertex k, by simp [W, center]⟩,
    fun _ hz h ↦ by
      have hh : (none : P) = some a := (hs hz).symm.trans h
      contradiction,
    disjoint_left.mpr fun _ hz h ↦ h a (hs hz)⟩

/-- Each side has nonempty open interior away from all the other members of the cover. -/
theorem not_weak : ¬ WeaklyLindelofSpace (Tree A) := by
  intro h
  let U : Option A → Set (Tree A) := fun i ↦ i.elim outside side
  have ho : ∀ i, IsOpen (U i) := by
    rintro (_ | a)
    · exact outside_open
    exact side_open _
  have hc (x) : ∃ i, x ∈ U i := by
    by_cases hx : x ∈ outside
    · exact ⟨none, hx⟩
    have hn : ¬∀ a, coord (prev a) (vertex.symm x) ≠ none := hx
    push Not at hn
    obtain ⟨a, ha⟩ := hn
    exact ⟨some a, by change coord (prev a) (vertex.symm x) ≠ some a; rw [ha]; simp⟩
  obtain ⟨S, hs, hd⟩ := WeaklyLindelofSpace.elim U ho hc
  apply not_countable_univ (α := A)
  apply (hs.preimage (f := some) (Option.some_injective _)).mono
  intro a _
  obtain ⟨W, hW, hw, hw', hdis⟩ := deep a
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ hW hw
  obtain ⟨_ | b, hi, hb⟩ := mem_iUnion₂.mp hz'
  · exact (disjoint_left.mp hdis hz hb).elim
  have := unique_side (hw' hz) (show z ∈ side b from hb)
  subst b
  exact hi

omit [Uncountable A] in
private theorem pre_trace (g : G) (U : Set (Tree A)) (hu : U ⊆ range (vertex ∘ prev)) :
    (arm g ⁻¹' U).Subsingleton := by
  intro x hx y hy
  obtain ⟨a, ha⟩ := hu hx
  obtain ⟨b, hb⟩ := hu hy
  suffices a = b by
    subst b
    exact arm_inj g (ha.symm.trans hb)
  by_contra h
  have hx' : prev a = star g x := vertex.injective ha
  have hy' : prev b = star g y := vertex.injective hb
  by_cases he : prev a = g
  · have he' : prev b ≠ g := by rw [← he]; exact fun e ↦ h (prev_inj e.symm)
    have hh := other (Ne.symm h)
    rw [hx', away he', ← away he' y, ← hy', center] at hh
    contradiction
  have hh := other h
  rw [hy', away he, ← away he x, ← hx', center] at hh
  contradiction

/-- The immediate predecessors of the identity form a large closed discrete set. -/
theorem closed_discrete : ∃ s : Set (Tree A), IsClosed s ∧ IsDiscrete s ∧ #s = #A := by
  have hc (U : Set (Tree A)) (hu : U ⊆ range (vertex ∘ prev)) : IsClosed U := by
    refine isOpen_compl_iff.mp (op.mpr fun g ↦ cc_open ?_)
    rw [preimage_compl, compl_compl]
    exact (pre_trace g U hu).countable
  exact ⟨_, hc _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun s hs ↦ ⟨s, hc _ hs, inter_eq_self_of_subset_left hs⟩),
    by simpa only [lift_id] using
      mk_range_eq_of_injective (vertex.injective.comp (prev_inj (A := A)))⟩

omit [Uncountable A] in
/-- The underlying free group has the same cardinality as its uncountable alphabet. -/
theorem cardinality [Infinite A] : #(Tree A) = #A := by
  rw [Tree, mk_freeGroup, max_eq_left (aleph0_le_mk A)]

/-- The disjoint open sides force every dense set to have full cardinality. -/
theorem density : Cardinals.density (Tree A) = #A := by
  apply le_antisymm
  · apply (Cardinals.density_le_iff (aleph0_le_mk A)).mpr
    exact ⟨univ, dense_univ, by rw [mk_univ, cardinality]⟩
  obtain ⟨S, hd, hb⟩ := Cardinals.exists_dense_mk_le_density (Tree A)
  apply le_trans _ hb
  choose x hx hx' using fun a ↦ hd.inter_open_nonempty _ (side_open a) ⟨_, side_mem a⟩
  exact mk_le_of_injective (f := fun a ↦ (⟨x a, hx' a⟩ : S)) fun a b h ↦
    unique_side (hx a) ((show x a = x b from congrArg Subtype.val h).symm ▸ hx b)

/-- Combined properties of the tree at each uncountable cardinality. -/
theorem tree_results : UniquelyHomogeneousSpace (Tree A) ∧ CutPointSpace (Tree A) ∧
    CountableSetsClosed (Tree A) ∧ ¬ WeaklyLindelofSpace (Tree A) ∧
    #(Tree A) = #A ∧ Cardinals.density (Tree A) = #A ∧
    ∃ s : Set (Tree A), IsClosed s ∧ IsDiscrete s ∧ #s = #A :=
  ⟨unique, cut, countable_closed, not_weak, cardinality, density, closed_discrete⟩

/-- The power set of the reals as an uncountable alphabet. -/
def Power := Set ℝ

/-- Two successive power sets as an uncountable alphabet. -/
def DoublePower := Set (Set ℝ)

instance : Uncountable Power := by
  rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, Power, mk_set, mk_real]
  exact (aleph0_le_continuum.trans_lt (Cardinal.cantor _)).not_ge

instance : Uncountable DoublePower := by
  rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, DoublePower, mk_set, mk_set, mk_real]
  exact ((aleph0_le_continuum.trans (Cardinal.cantor _).le).trans_lt (Cardinal.cantor _)).not_ge

/-- The power-set example has cardinality two to the continuum. -/
theorem power_size : #(Tree Power) = 2 ^ 𝔠 := by rw [cardinality, Power, mk_set, mk_real]

/-- It has density above the continuum. -/
theorem power_density : ¬ Cardinals.density (Tree Power) ≤ 𝔠 := by
  rw [density, Power, mk_set, mk_real]
  exact (Cardinal.cantor _).not_ge

/-- It contains a closed discrete set of cardinality at least continuum. -/
theorem power_discrete : ∃ s : Set (Tree Power), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨s, hc, hd, he⟩ := closed_discrete (A := Power)
  exact ⟨s, hc, hd, by rw [he, Power, mk_set, mk_real]; exact (Cardinal.cantor _).le⟩

/-- Taking one more power set exceeds two to the continuum. -/
theorem double_power_size : ¬ #(Tree DoublePower) ≤ 2 ^ 𝔠 := by
  rw [cardinality, DoublePower, mk_set, mk_set, mk_real]
  exact (Cardinal.cantor _).not_ge

private theorem marker_open (d : D) (i : P) :
    BlockOpen {z | z = child i d ∨ z ∉ range (fun j ↦ child j d)} := by
  have h (y : P) : Large {z | z = child i d ∨ z ∉ range (fun j ↦ child j d)} y := by
    have hv : {d}ᶜ ∈ (u y : Filter D) :=
      supported.choose_spec.1 y (mem_cocountable.mpr (by simp))
    filter_upwards [hv] with e he
    refine Or.inr ?_
    rintro ⟨j, hj⟩
    exact he (Prod.mk.inj (splitPoint.symm.injective hj.symm)).2
  exact ⟨fun y _ ↦ h y, fun _ ↦ Eventually.of_forall h⟩

/-- If the ultrafilters have common support of size at most continuum,
the star has a small dense subset but requires many more members in
any refinement separating the marked children. -/
theorem not_meta (ha : #A = 2 ^ 𝔠) : ¬ MetaLindelofSpace (Tree A) := by
  classical
  intro h
  obtain ⟨T, ht, hu⟩ := supported.choose_spec.2.2 ha
  let d : D := Classical.arbitrary D
  let m (i : P) := child i d
  let U (i : P) := (coord 1 ∘ vertex.symm) ⁻¹' {z | z = m i ∨ z ∉ range m}
  have ho (i) : IsOpen (U i) := project_open _ (marker_open _ _)
  have hc : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : coord 1 (vertex.symm z) ∈ range m
    · obtain ⟨i, hi⟩ := hz
      exact mem_sUnion.mpr ⟨_, mem_range_self i, .inl hi.symm⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self none, .inr hz⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover _ (forall_mem_range.mpr ho) hc
  choose W hw hm using fun i ↦ mem_sUnion.mp
    ((hv 0).cover.symm ▸ mem_univ (arm 1 (m i)) : arm 1 (m i) ∈ ⋃₀ V 0)
  have only (i j : P) (he : arm 1 (m i) ∈ U j) : i = j := by
    have h' : m i = m j ∨ m i ∉ range m := by simpa only [U, mem_preimage, Function.comp_apply,
      arm, Equiv.symm_apply_apply, own, mem_ofPred_eq] using he
    exact (Prod.mk.inj (splitPoint.symm.injective (h'.resolve_right (not_not.mpr
      (mem_range_self i))))).1
  have hi : Function.Injective W := by
    intro i j he
    obtain ⟨_, ⟨k, rfl⟩, hs⟩ := (hv 0).refines _ (hw j)
    exact (only i k (hs (he ▸ hm i))).trans (only j k (hs (hm j))).symm
  let e : ℕ ↪ P := Infinite.natEmbedding _
  let I := ℕ × T
  let F (j : I) := {v ∈ V 0 | arm 1 (child (e j.1) j.2.val) ∈ v}
  have hit (i : P) : W i ∈ ⋃ j, F j := by
    have hv' : ∀ᶠ x in cofinite, Large (arm 1 ⁻¹' W i) x :=
      (op.mp ((hv 0).isOpen _ (hw i)) 1).many ⟨m i, hm i⟩
    obtain ⟨n, hn⟩ := ((mem_cofinite.mp hv').preimage e.injective.injOn).exists_notMem
    have hn' : Large (arm 1 ⁻¹' W i) (e n) := not_not.mp hn
    have hu' : ∀ᶠ a in (u (e n) : Filter D), a ∈ T := hu _
    obtain ⟨a, ha', hmem⟩ := (hu'.and hn').exists
    exact mem_iUnion.mpr ⟨(n, ⟨a, ha'⟩), hw i, hmem⟩
  have small : #(⋃ j, F j) ≤ 𝔠 := by
    have hI : #I ≤ 𝔠 := by
      rw [show I = (ℕ × T) from rfl, mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' aleph0_le_continuum ht).trans_eq
        (mul_eq_self aleph0_le_continuum)
    refine (mk_iUnion_le F).trans ?_
    apply le_trans (mul_le_mul' hI (ciSup_le' fun j ↦
      (mk_le_aleph0_iff.mpr (hp _).to_subtype).trans aleph0_le_continuum))
    exact (mul_eq_self aleph0_le_continuum).le
  have hbig : #P ≤ #(⋃ j, F j) := mk_le_of_injective
    (f := fun i ↦ (⟨W i, hit i⟩ : ↥(⋃ j, F j))) fun _ _ h ↦ hi (congrArg Subtype.val h)
  rw [mk_pts, ha] at hbig
  exact (Cardinal.cantor _).not_ge (hbig.trans small)

/-- The power-set example is not meta-Lindelöf. -/
theorem power_not_meta : ¬ MetaLindelofSpace (Tree Power) :=
  not_meta (by rw [Power, mk_set, mk_real])

end TopologyByExample.LargeBlockTrees

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.LowerOrdinal
section _Consolidated_003

/-!
# Lower sets in the successor of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.LowerOrdinal

/-- The initial ordinal of the successor of the continuum. -/
abbrev I := (Order.succ Cardinal.continuum.{0}).ord.ToType

/-- The initial ordinal of the successor of the continuum, with all lower sets open. -/
abbrev Space := Topology.WithUpperSet Iᵒᵈ

/-- There are points because the continuum is nonzero. -/
theorem nonempty : Nonempty Space := UpperSetSupercontinuumOrdinal.nonempty

/-- The lower sets of a well order are themselves well ordered by inclusion. -/
theorem artinian : ArtinianSpace Space := by
  let : LinearOrder Spaceᵒᵈ := inferInstanceAs (LinearOrder I)
  have : WellFoundedLT Spaceᵒᵈ := inferInstanceAs (WellFoundedLT I)
  exact ArtinianSpace.of_lower (X := Spaceᵒᵈ) fun U ↦
    fun {_ _} h hx ↦ ((Topology.IsUpperSet.isOpen_iff_isUpperSet (α := Space)).mp
      U.isOpen) h hx

/-- Each principal initial segment is required in any basis. -/
theorem weight : ¬WeightAtMostContinuum Space := by
  apply not_weightAtMostContinuum_withUpperSet Iᵒᵈ
  change 𝔠 < #I
  rw [mk_ord_toType]
  exact Order.lt_succ _

end TopologyByExample.LowerOrdinal

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OmegaTimesOmegaOneInfinityPoint
section _Consolidated_004

/-!
# The space `ω × ω₁` with a point at infinity

For a discrete space `ι`, the space `SatSD.Y ι` is the subspace of `(ω + 1) × A(ι)` (the product of
the one-point compactifications of the discrete spaces `ℕ` and `ι`) consisting of the points
`(n, a)` with `n ∈ ℕ`, `a ∈ ι`, together with the point `(∞, ∞)`. All the points `(n, a)` are
isolated, and a basic neighbourhood of the remaining point `∞` consists of `∞` and the points
`(n, a)` with `n ∉ F`, `a ∉ G`, for finite sets `F ⊆ ℕ`, `G ⊆ ι`. For `ι = ω₁` (with the discrete
topology) this is the space `OmegaTimesOmegaOneInfinityPoint`.

## Main statements

* `TopologyByExample.SatSD.Y.mem_nhds_inf_iff`: the neighbourhoods of `∞`.
* `.embedsInWGroup`: it embeds in a W-group (it is a subspace of a product of Corson compacta).
* `.not_firstCountableTopology`, `.not_separableSpace`, `.not_locallyCompactSpace`.
* `.isGδ_diagonal`: the diagonal is a `G_δ` (given an injection `ι → ℝ`).
* `.monotonicallyNormalSpace`, `.hereditarilyParacompactSpace`.

## Tags

one-point compactification, W-space, almost discrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace SatSD

/-- A space in which every point but one is isolated is paracompact. -/
theorem paracompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : ParacompactSpace X := by
  classical
  refine ⟨fun α s ho hc ↦ ?_⟩
  obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hc.ge (mem_univ p))
  let v : X → Set X := fun x ↦ if x = p then s a₀ else if x ∈ s a₀ then ∅ else {x}
  refine ⟨X, v, fun x ↦ ?_, ?_, ?_, fun x ↦ ?_⟩
  · by_cases hxp : x = p
    · simp [v, hxp, ho a₀]
    · by_cases hm : x ∈ s a₀ <;> simp [v, hxp, hm, h x hxp]
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hxp : x = p
    · exact ⟨p, by simpa [v, hxp] using ha₀⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨p, by simpa [v] using hm⟩
      · exact ⟨x, by simp [v, hxp, hm]⟩
  · have hvne : ∀ i, i ≠ p → v i = if i ∈ s a₀ then ∅ else {i} := fun i hi ↦ by simp [v, hi]
    intro x
    by_cases hxp : x = p
    · refine ⟨s a₀, (ho a₀).mem_nhds (hxp ▸ ha₀), (finite_singleton p).subset fun i hi ↦ ?_⟩
      by_contra hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [hvne i hip] at hz1
      by_cases hm : i ∈ s a₀
      · simp [hm] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hm (hz1 ▸ hz2)
    · refine ⟨{x}, (h x hxp).mem_nhds rfl, (Set.toFinite {x, p}).subset fun i hi ↦ ?_⟩
      by_contra hip
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [mem_singleton_iff] at hz2
      subst hz2
      rw [hvne i hip.2] at hz1
      by_cases hm : i ∈ s a₀
      · simp [hm] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hip.1 hz1.symm
  · by_cases hxp : x = p
    · exact ⟨a₀, by simp [v, hxp]⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨a₀, by simp [v, hxp, hm]⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
        exact ⟨b, by simpa [v, hxp, hm] using hb⟩

/-- A `T₁` space in which every point but one is isolated is monotonically normal. -/
theorem monotonicallyNormalSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] [T1Space X]
    (p : X) (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : MonotonicallyNormalSpace X := by
  classical
  refine ⟨⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩⟩
  · intro x U hU hx
    by_cases hxp : x = p
    · simp only [hxp, ↓reduceIte]; exact ⟨hU, hxp ▸ hx⟩
    · simp only [hxp, ↓reduceIte]; exact ⟨h x hxp, rfl⟩
  · intro x U hU hx y V hV hy ⟨z, hz1, hz2⟩
    by_cases hxp : x = p <;> by_cases hyp : y = p <;>
      simp only [hxp, hyp, ite_true, ite_false] at hz1 hz2
    · exact Or.inl (hxp ▸ hyp ▸ hy)
    · rw [mem_singleton_iff] at hz2
      exact Or.inr (hz2 ▸ hz1)
    · rw [mem_singleton_iff] at hz1
      exact Or.inl (hz1 ▸ hz2)
    · rw [mem_singleton_iff] at hz1 hz2
      exact Or.inl (hz1 ▸ hz2 ▸ hy)

/-- A space in which every point but one is isolated is hereditarily paracompact: so is every
subspace. -/
theorem hereditarilyParacompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨q, hq⟩
  · infer_instance
  · let p' : S := if hp : p ∈ S then ⟨p, hp⟩ else ⟨q, hq⟩
    refine paracompactSpace_of_isOpen_singleton p' fun x hx ↦ ?_
    have hne : x.val ≠ p := by
      intro hxp
      by_cases hp : p ∈ S
      · exact hx (Subtype.ext (by simp [p', hp, hxp]))
      · exact hp (hxp ▸ x.property)
    have : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by
      ext y; simp [Subtype.ext_iff]
    rw [this]
    exact (h x.val hne).preimage continuous_subtypeVal

/-- `ω × ι` with one point at infinity, as a subspace of `(ω + 1) × A(ι)`: the points `(n, a)`
and the point `(∞, ∞)`. -/
abbrev Y (ι : Type) : Type :=
  {p : OnePoint ℕ × OnePoint ι // p.1 = ∞ ↔ p.2 = ∞}

namespace Y

variable {ι : Type} [TopologicalSpace ι] [DiscreteTopology ι]

/-- The point `(n, a)`. -/
def pt (n : ℕ) (a : ι) : Y ι := ⟨((n : OnePoint ℕ), (a : OnePoint ι)), by simp⟩

/-- The point at infinity. -/
def inf : Y ι := ⟨(∞, ∞), by simp⟩

instance : Nonempty (Y ι) := ⟨inf⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ext_val {y z : Y ι} (h : y.val = z.val) : y = z := Subtype.ext h

omit [DiscreteTopology ι] in
theorem nhds_eq (y : Y ι) : 𝓝 y = comap Subtype.val (𝓝 y.val) :=
  nhds_induced Subtype.val y

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_pt (n : ℕ) (a : ι) : (pt n a).val = ((n : OnePoint ℕ), (a : OnePoint ι)) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_inf : (inf : Y ι).val = (∞, ∞) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_injective : Function.Injective (fun p : ℕ × ι ↦ (pt p.1 p.2 : Y ι)) := by
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  have := congrArg Subtype.val h
  simp only [val_pt, Prod.mk.injEq, OnePoint.coe_eq_coe] at this
  simp [this.1, this.2]

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_ne_inf (n : ℕ) (a : ι) : (pt n a : Y ι) ≠ inf := by
  intro h
  have := congrArg Subtype.val h
  simp [val_pt, val_inf] at this

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_inj {n m : ℕ} {a b : ι} : (pt n a : Y ι) = pt m b ↔ n = m ∧ a = b :=
  ⟨fun h ↦ by simpa [val_pt] using congrArg Subtype.val h,
    fun ⟨h1, h2⟩ ↦ by subst h1; subst h2; rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem eq_inf_or_pt (y : Y ι) : y = inf ∨ ∃ n a, y = pt n a := by
  obtain ⟨⟨a, b⟩, h⟩ := y
  induction a using OnePoint.rec with
  | infty =>
    left
    have : b = ∞ := h.1 rfl
    subst this; rfl
  | coe n =>
    induction b using OnePoint.rec with
    | infty => exact absurd (h.2 rfl) (by simp)
    | coe a => right; exact ⟨n, a, rfl⟩

theorem isOpen_singleton_pt (n : ℕ) (a : ι) : IsOpen ({pt n a} : Set (Y ι)) := by
  have : ({pt n a} : Set (Y ι)) = Subtype.val ⁻¹'
      (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ×ˢ ({(a : OnePoint ι)} : Set (OnePoint ι))) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod]
    constructor
    · rintro rfl; simp [val_pt]
    · rintro ⟨h1, h2⟩
      exact ext_val (Prod.ext h1 h2)
  rw [this]
  exact ((FortSpaces.isOpen_singleton_coe n).prod (FortSpaces.isOpen_singleton_coe a)).preimage
    continuous_subtypeVal

theorem isOpen_singleton_of_ne {y : Y ι} (h : y ≠ inf) : IsOpen ({y} : Set (Y ι)) := by
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · exact absurd rfl h
  · exact isOpen_singleton_pt n a

/-- The neighbourhoods of `∞`. -/
theorem mem_nhds_inf_iff {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔
      inf ∈ s ∧ ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ s := by
  rw [nhds_eq, val_inf, mem_comap, nhds_prod_eq, FortSpaces.nhds_infty_eq_cofinite,
    FortSpaces.nhds_infty_eq_cofinite]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 ht
    rw [mem_sup, mem_map] at hA hB
    refine ⟨hts (show (inf : Y ι).val ∈ t from hAB ⟨hA.2, hB.2⟩), ?_⟩
    have hFA := mem_cofinite.1 hA.1
    have hGB := mem_cofinite.1 hB.1
    refine ⟨hFA.toFinset, hGB.toFinset, fun n hn a ha ↦ hts ?_⟩
    refine hAB ⟨?_, ?_⟩
    · by_contra h
      exact hn (hFA.mem_toFinset.2 h)
    · by_contra h
      exact ha (hGB.mem_toFinset.2 h)
  · rintro ⟨hinf, F, G, hFG⟩
    refine ⟨(((↑) : ℕ → OnePoint ℕ) '' (F : Set ℕ))ᶜ ×ˢ (((↑) : ι → OnePoint ι) '' (G : Set ι))ᶜ,
      prod_mem_prod ?_ ?_, ?_⟩
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact F.finite_toSet
      · simp
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact G.finite_toSet
      · simp
    · intro y hy
      rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
      · exact hinf
      · refine hFG n ?_ a ?_
        · intro hn
          exact hy.1 ⟨n, hn, rfl⟩
        · intro ha
          exact hy.2 ⟨a, ha, rfl⟩


theorem embedsInWGroup : EmbedsInWGroup (Y ι) := by
  have hn : EmbedsInWGroup (OnePoint ℕ) := PointGames.corson_group (h := PointGames.fort)
  have hi : EmbedsInWGroup (OnePoint ι) := PointGames.corson_group (h := PointGames.fort)
  exact EmbedsInWGroup.of_embedding (f := Subtype.val)
    (Topology.IsEmbedding.subtypeVal) (h := EmbedsInWGroup.prod hn hi)

theorem not_firstCountableTopology [Uncountable ι] : ¬ FirstCountableTopology (Y ι) := by
  intro hfc
  obtain ⟨u, hu⟩ := (𝓝 (inf : Y ι)).exists_antitone_basis
  have hG : ∀ k, ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ u k :=
    fun k ↦ (mem_nhds_inf_iff.1 (hu.mem k)).2
  choose F G hFG using hG
  obtain ⟨β, hβ⟩ : ∃ β : ι, ∀ k, β ∉ G k := by
    by_contra h
    push Not at h
    have hc : (⋃ k, (G k : Set ι)).Countable := countable_iUnion fun k ↦ (G k).countable_toSet
    exact not_countable (α := ι) (countable_univ_iff.1
      (hc.mono fun a _ ↦ by
        obtain ⟨k, hk⟩ := h a
        exact mem_iUnion.2 ⟨k, hk⟩))
  have hs : {y : Y ι | ∀ n, y ≠ pt n β} ∈ 𝓝 (inf : Y ι) := by
    refine mem_nhds_inf_iff.2 ⟨fun n ↦ (pt_ne_inf n β).symm, ∅, {β}, fun n _ a ha m h ↦ ?_⟩
    exact ha (by simpa using (pt_inj.1 h).2)
  obtain ⟨k, hk⟩ := hu.mem_iff.1 hs
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F k)
  exact hk (hFG k n hn β (hβ k)) n rfl

theorem not_separableSpace [Uncountable ι] : ¬ SeparableSpace (Y ι) := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (Y ι)
  have hmem : ∀ p : ℕ × ι, pt p.1 p.2 ∈ D := fun p ↦ by
    obtain ⟨z, hz, hzD⟩ := hDd.inter_open_nonempty _ (isOpen_singleton_pt p.1 p.2) ⟨_, rfl⟩
    rwa [mem_singleton_iff.1 hz] at hzD
  have : Countable D := hDc.to_subtype
  have hc : Countable (ℕ × ι) :=
    Function.Injective.countable (f := fun p ↦ (⟨pt p.1 p.2, hmem p⟩ : D)) fun p q h ↦
      pt_injective (congrArg Subtype.val h)
  exact not_countable (α := ι) (Function.Injective.countable (f := fun a ↦ ((0 : ℕ), a))
    fun a b h ↦ (Prod.ext_iff.1 h).2)

theorem not_locallyCompactSpace [Infinite ι] : ¬ LocallyCompactSpace (Y ι) := by
  classical
  intro h
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (inf : Y ι)
  obtain ⟨-, F, G, hFG⟩ := mem_nhds_inf_iff.1 hK
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  let S : Set (Y ι) := {y | ∃ a, a ∉ G ∧ y = pt n a}
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    rcases eq_inf_or_pt y with rfl | ⟨m, b, rfl⟩
    · refine mem_nhds_inf_iff.2 ⟨fun ⟨a, _, h⟩ ↦ pt_ne_inf n a h.symm, {n}, ∅,
        fun m hm a _ ⟨b, _, hb⟩ ↦ hm ?_⟩
      simp only [Finset.mem_singleton]
      exact (pt_inj.1 hb).1
    · exact mem_of_superset ((isOpen_singleton_pt m b).mem_nhds rfl) (by
        rintro _ rfl; exact hy)
  have hSc : IsCompact S := hKc.of_isClosed_subset hSclosed fun y ⟨a, ha, hy⟩ ↦
    hy ▸ hFG n hn a ha
  obtain ⟨t, ht⟩ := hSc.elim_finite_subcover (fun a : ι ↦ ({pt n a} : Set (Y ι)))
    (fun a ↦ isOpen_singleton_pt n a) fun y ⟨a, _, hy⟩ ↦ mem_iUnion.2 ⟨a, by simp [hy]⟩
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset (G ∪ t)
  have := ht (show pt n a ∈ S from ⟨a, fun h ↦ ha (Finset.mem_union_left _ h), rfl⟩)
  simp only [mem_iUnion, mem_singleton_iff] at this
  obtain ⟨b, hb, hab⟩ := this
  exact ha (Finset.mem_union_right _ ((pt_inj.1 hab).2 ▸ hb))

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Y ι) :=
  hereditarilyParacompactSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

theorem monotonicallyNormalSpace : MonotonicallyNormalSpace (Y ι) :=
  monotonicallyNormalSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

/-- The map `n ↦ 1 / (n + 1)`, with `∞ ↦ 0`. -/
noncomputable def phi (x : OnePoint ℕ) : ℝ := x.elim 0 fun n ↦ 1 / ((n : ℝ) + 1)

theorem phi_nonneg (x : OnePoint ℕ) : 0 ≤ phi x := by
  induction x using OnePoint.rec with
  | infty => simp [phi]
  | coe n => simp only [phi, OnePoint.elim_some]; positivity

theorem phi_coe_pos (n : ℕ) : 0 < phi n := by simp only [phi, OnePoint.elim_some]; positivity

theorem phi_injective : Function.Injective phi := by
  intro x y h
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd h.symm (phi_coe_pos m).ne'
  | coe n =>
    induction y using OnePoint.rec with
    | infty => exact absurd h (phi_coe_pos n).ne'
    | coe m =>
      simp only [phi, OnePoint.elim_some, one_div, inv_inj] at h
      have : n = m := by exact_mod_cast add_right_cancel h
      rw [this]

theorem continuous_phi : Continuous phi := by
  rw [OnePoint.continuous_iff]
  refine ⟨?_, continuous_of_discreteTopology⟩
  rw [coclosedCompact_eq_cocompact, cocompact_eq_atTop]
  simpa [phi] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- The map `a ↦ g a`, with `∞ ↦ 0`. -/
def psi (g : ι → ℝ) (x : OnePoint ι) : ℝ := x.elim 0 g

/-- The continuous injection `Y ι → ℝ × ℝ`, `(n, a) ↦ (1 / (n + 1), g a / (n + 1))`,
`∞ ↦ (0, 0)`. -/
noncomputable def emb (g : ι → ℝ) (y : Y ι) : ℝ × ℝ :=
  (phi y.val.1, phi y.val.1 * psi g y.val.2)

theorem continuous_emb (g : ι → ℝ) (hb : ∀ a, |g a| ≤ 1) : Continuous (emb g) := by
  rw [continuous_iff_continuousAt]
  intro y
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · have h1 : Tendsto (fun y : Y ι ↦ phi y.val.1) (𝓝 inf) (𝓝 0) := by
      have hc : ContinuousAt (fun y : Y ι ↦ phi y.val.1) inf :=
        (continuous_phi.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt
      have h0 : phi (inf : Y ι).val.1 = 0 := by simp [val_inf, phi]
      rwa [ContinuousAt, h0] at hc
    have h2 : Tendsto (fun y : Y ι ↦ phi y.val.1 * psi g y.val.2) (𝓝 inf) (𝓝 0) := by
      refine squeeze_zero_norm (fun y ↦ ?_) h1
      rw [norm_mul, Real.norm_of_nonneg (phi_nonneg _)]
      have : ‖psi g y.val.2‖ ≤ 1 := by
        obtain ⟨⟨x, b⟩, hy⟩ := y
        induction b using OnePoint.rec with
        | infty => simp [psi]
        | coe b => simpa [psi] using hb b
      nlinarith [phi_nonneg y.val.1]
    have h0 : emb g (inf : Y ι) = (0, 0) := by simp [emb, val_inf, phi, psi]
    rw [ContinuousAt, h0]
    exact h1.prodMk_nhds h2
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_pt n a)]
    exact tendsto_pure_nhds _ _

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem emb_injective (g : ι → ℝ) (hg : Function.Injective g) : Function.Injective (emb g) := by
  intro y z h
  have h1 : phi y.val.1 = phi z.val.1 := congrArg Prod.fst h
  have h2 : phi y.val.1 * psi g y.val.2 = phi z.val.1 * psi g z.val.2 := congrArg Prod.snd h
  have h3 := phi_injective h1
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩ <;> rcases eq_inf_or_pt z with rfl | ⟨m, b, rfl⟩
  · rfl
  · simp [val_inf, val_pt] at h3
  · simp [val_inf, val_pt] at h3
  · simp only [val_pt, OnePoint.coe_eq_coe] at h3
    subst h3
    have hp := phi_coe_pos n
    simp only [val_pt, psi, OnePoint.elim_some] at h2
    have := hg (mul_left_cancel₀ hp.ne' h2)
    rw [this]

/-- The diagonal is a `G_δ` provided `ι` injects into the line (so that the space is
submetrizable). -/
theorem isGδ_diagonal (g : ι → ℝ) (hg : Function.Injective g) (hb : ∀ a, |g a| ≤ 1) :
    IsGδ (Set.diagonal (Y ι)) := by
  have : Set.diagonal (Y ι) =
      Prod.map (emb g) (emb g) ⁻¹' Set.diagonal (ℝ × ℝ) := by
    ext ⟨y, z⟩
    simp [(emb_injective g hg).eq_iff]
  rw [this]
  exact (isClosed_diagonal.isGδ).preimage
    ((continuous_emb g hb).prodMap (continuous_emb g hb))

/-- The basic neighbourhood `N_{F,G}` of `∞`. -/
def nbhd (F : Finset ℕ) (G : Finset ι) : Set (Y ι) :=
  {y | y = inf ∨ ∃ n a, n ∉ F ∧ a ∉ G ∧ y = pt n a}

/-- The entourage `Δ ∪ N_{F,G}²`. -/
def ent (F : Finset ℕ) (G : Finset ι) : Set (Y ι × Y ι) :=
  {p | p.1 = p.2 ∨ (p.1 ∈ nbhd F G ∧ p.2 ∈ nbhd F G)}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem inf_mem_nbhd (F : Finset ℕ) (G : Finset ι) : (inf : Y ι) ∈ nbhd F G := Or.inl rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_mem_nbhd {F : Finset ℕ} {G : Finset ι} {n : ℕ} {a : ι} :
    (pt n a : Y ι) ∈ nbhd F G ↔ n ∉ F ∧ a ∉ G := by
  constructor
  · rintro (h | ⟨m, b, hm, hb, h⟩)
    · exact absurd h (pt_ne_inf n a)
    · obtain ⟨rfl, rfl⟩ := pt_inj.1 h
      exact ⟨hm, hb⟩
  · rintro ⟨h1, h2⟩
    exact Or.inr ⟨n, a, h1, h2, rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem nbhd_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    nbhd F' G' ⊆ (nbhd F G : Set (Y ι)) := by
  rintro y (h | ⟨n, a, hn, ha, rfl⟩)
  · exact Or.inl h
  · exact Or.inr ⟨n, a, fun h ↦ hn (hF h), fun h ↦ ha (hG h), rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ent_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    ent F' G' ⊆ (ent F G : Set (Y ι × Y ι)) := by
  rintro p (h | ⟨h1, h2⟩)
  · exact Or.inl h
  · exact Or.inr ⟨nbhd_anti hF hG h1, nbhd_anti hF hG h2⟩

theorem mem_nhds_inf_iff' {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔ ∃ (F : Finset ℕ) (G : Finset ι), nbhd F G ⊆ s := by
  rw [mem_nhds_inf_iff]
  constructor
  · rintro ⟨hinf, F, G, h⟩
    refine ⟨F, G, ?_⟩
    rintro y (rfl | ⟨n, a, hn, ha, rfl⟩)
    · exact hinf
    · exact h n hn a ha
  · rintro ⟨F, G, h⟩
    exact ⟨h (inf_mem_nbhd F G), F, G, fun n hn a ha ↦ h (pt_mem_nbhd.2 ⟨hn, ha⟩)⟩

/-- The uniformity of the space, with base the entourages `Δ ∪ N_{F,G}²`. -/
@[instance_reducible]
noncomputable def uniformSpace : UniformSpace (Y ι) where
  toTopologicalSpace := inferInstance
  uniformity := ⨅ p : Finset ℕ × Finset ι, 𝓟 (ent p.1 p.2)
  symm := by
    refine tendsto_iInf.2 fun p ↦ tendsto_principal.2 ?_
    refine mem_iInf_of_mem p (mem_principal.2 ?_)
    rintro ⟨x, y⟩ (h | ⟨h1, h2⟩)
    · exact Or.inl h.symm
    · exact Or.inr ⟨h2, h1⟩
  comp := by
    refine le_iInf fun p ↦ le_principal_iff.2 ?_
    refine mem_of_superset (mem_lift' (mem_iInf_of_mem p (mem_principal_self _))) ?_
    rintro ⟨x, z⟩ ⟨y, (h1 | ⟨h1, h2⟩), (h3 | ⟨h3, h4⟩)⟩
    · exact Or.inl (h1.trans h3)
    · exact Or.inr ⟨h1 ▸ h3, h4⟩
    · exact Or.inr ⟨h1, h3 ▸ h2⟩
    · exact Or.inr ⟨h1, h4⟩
  nhds_eq_comap_uniformity x := by
    classical
    ext s
    have hdir : Directed (· ≥ ·) fun p : Finset ℕ × Finset ι ↦ 𝓟 (ent p.1 p.2) :=
      fun p q ↦ ⟨(p.1 ∪ q.1, p.2 ∪ q.2), principal_mono.2 (ent_anti Finset.subset_union_left
        Finset.subset_union_left), principal_mono.2 (ent_anti Finset.subset_union_right
        Finset.subset_union_right)⟩
    have key : s ∈ 𝓝 x ↔ ∃ p : Finset ℕ × Finset ι, Prod.mk x ⁻¹' ent p.1 p.2 ⊆ s := by
      rcases eq_inf_or_pt x with rfl | ⟨n, a, rfl⟩
      · have : ∀ F G, (Prod.mk (inf : Y ι) ⁻¹' ent F G) = nbhd F G := fun F G ↦ by
          ext y
          constructor
          · rintro (h | ⟨-, h⟩)
            · have h' : (inf : Y ι) = y := h
              exact h' ▸ inf_mem_nbhd F G
            · exact h
          · intro h
            exact Or.inr ⟨inf_mem_nbhd F G, h⟩
        simp only [this]
        rw [mem_nhds_inf_iff']
        exact ⟨fun ⟨F, G, h⟩ ↦ ⟨(F, G), h⟩, fun ⟨p, h⟩ ↦ ⟨p.1, p.2, h⟩⟩
      · constructor
        · intro hs
          refine ⟨({n}, ∅), fun y hy ↦ ?_⟩
          rcases hy with h | ⟨h1, -⟩
          · have h' : (pt n a : Y ι) = y := h
            exact h' ▸ mem_of_mem_nhds hs
          · exact absurd (pt_mem_nbhd.1 h1).1 (by simp)
        · rintro ⟨p, hp⟩
          exact mem_of_superset ((isOpen_singleton_pt n a).mem_nhds rfl) fun y hy ↦
            hp (Or.inl hy.symm)
    rw [key, mem_comap]
    constructor
    · rintro ⟨p, hp⟩
      exact ⟨ent p.1 p.2, mem_iInf_of_mem p (mem_principal_self _), hp⟩
    · rintro ⟨t, ht, hts⟩
      obtain ⟨p, hp⟩ := (mem_iInf_of_directed hdir t).1 ht
      exact ⟨p, fun y hy ↦ hts (hp hy)⟩

open Classical in
/-- The first coordinate of a point, as a finite set. -/
noncomputable def fc (y : Y ι) : Finset ℕ := y.val.1.elim ∅ fun n ↦ {n}

open Classical in
/-- The second coordinate of a point, as a finite set. -/
noncomputable def sc (y : Y ι) : Finset ι := y.val.2.elim ∅ fun a ↦ {a}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_pt (n : ℕ) (a : ι) : fc (pt n a) = {n} := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_pt (n : ℕ) (a : ι) : sc (pt n a) = {a} := rfl

open Classical in
/-- The first-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def F₀ (n : ℕ) (h : Fin n → Y ι) : Finset ℕ :=
  Finset.range (n + 1) ∪ Finset.univ.biUnion fun i ↦ fc (h i)

open Classical in
/-- The second-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def G₀ (n : ℕ) (h : Fin n → Y ι) : Finset ι :=
  Finset.univ.biUnion fun i ↦ sc (h i)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    F₀ n (past s n) ⊆ F₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range, Finset.mem_univ,
    true_and, past] at hx ⊢
  rcases hx with hx | ⟨i, hi⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    G₀ n (past s n) ⊆ G₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past] at hx ⊢
  obtain ⟨i, hi⟩ := hx
  exact ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ F₀ n (past s n) :=
  monotone_nat_of_le_succ (F₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ G₀ n (past s n) :=
  monotone_nat_of_le_succ (G₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem range_subset_F₀ (s : ℕ → Y ι) (n : ℕ) : Finset.range (n + 1) ⊆ F₀ n (past s n) := by
  classical
  exact Finset.subset_union_left

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_subset_F₀ (s : ℕ → Y ι) (k : ℕ) : fc (s k) ⊆ F₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact Or.inr ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_subset_G₀ (s : ℕ → Y ι) (k : ℕ) : sc (s k) ⊆ G₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

/-- A sequence on which the neighbourhood player's strategy is followed converges. -/
theorem game_win (s : ℕ → Y ι)
    (hs : ∀ n, (s n, s (n + 1)) ∈ ent (F₀ n (past s n)) (G₀ n (past s n))) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  classical
  by_cases hall : ∀ n, s n ∈ nbhd (F₀ n (past s n)) (G₀ n (past s n))
  · refine ⟨inf, ?_⟩
    rw [tendsto_def]
    intro t ht
    obtain ⟨F, G, hFG⟩ := mem_nhds_inf_iff'.1 ht
    -- the first coordinates
    obtain ⟨K1, hK1⟩ : ∃ K1 : ℕ, ∀ m ∈ F, m < K1 :=
      ⟨F.sup id + 1, fun m hm ↦ Nat.lt_succ_of_le (Finset.le_sup (f := id) hm)⟩
    -- the second coordinates
    have hsub : ∀ β : ι, {k | ∃ m, s k = pt m β}.Subsingleton := by
      intro β k ⟨m, hk⟩ l ⟨m', hl⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · have h1 : β ∈ G₀ (k + 1) (past s (k + 1)) := sc_subset_G₀ s k (by simp [hk, sc_pt])
        have h2 := G₀_mono s (show k + 1 ≤ l by omega) h1
        have := hall l
        rw [hl, pt_mem_nbhd] at this
        exact this.2 h2
      · have h1 : β ∈ G₀ (l + 1) (past s (l + 1)) := sc_subset_G₀ s l (by simp [hl, sc_pt])
        have h2 := G₀_mono s (show l + 1 ≤ k by omega) h1
        have := hall k
        rw [hk, pt_mem_nbhd] at this
        exact this.2 h2
    have hbad : (⋃ β ∈ G, {k | ∃ m, s k = pt m β}).Finite :=
      Set.Finite.biUnion G.finite_toSet fun β _ ↦ (hsub β).finite
    obtain ⟨K2, hK2⟩ := hbad.bddAbove
    refine mem_atTop_sets.2 ⟨max K1 (K2 + 1), fun k hk ↦ hFG ?_⟩
    rcases eq_inf_or_pt (s k) with h | ⟨m, b, h⟩
    · rw [h]; exact inf_mem_nbhd F G
    · rw [h, pt_mem_nbhd]
      have hk' := hall k
      rw [h, pt_mem_nbhd] at hk'
      refine ⟨fun hm ↦ ?_, fun hb ↦ ?_⟩
      · exact hk'.1 (range_subset_F₀ s k (Finset.mem_range.2 (by have := hK1 m hm; omega)))
      · have : k ∈ ⋃ β ∈ G, {k | ∃ m, s k = pt m β} :=
          mem_biUnion hb ⟨m, h⟩
        have := hK2 this
        omega
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    have hconst : ∀ k, s (n + k) = s n ∧
        s n ∉ nbhd (F₀ (n + k) (past s (n + k))) (G₀ (n + k) (past s (n + k))) := by
      intro k
      induction k with
      | zero => exact ⟨rfl, hn⟩
      | succ k ih =>
        obtain ⟨h1, h2⟩ := ih
        have h3 := hs (n + k)
        rcases h3 with h3 | ⟨h3, -⟩
        · have h3' : s (n + k) = s (n + k + 1) := h3
          refine ⟨?_, fun h ↦ h2 (nbhd_anti (F₀_mono s (Nat.le_succ (n + k)))
            (G₀_mono s (Nat.le_succ (n + k))) h)⟩
          change s (n + k + 1) = s n
          rw [← h3']; exact h1
        · exact absurd (h1 ▸ h3) h2
    refine ⟨s n, tendsto_atTop_of_eventually_const (i₀ := n) fun i hi ↦ ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact (hconst k).1

theorem proximalSpace : ProximalSpace (Y ι) := by
  refine ⟨⟨uniformSpace, rfl, fun n h ↦ ent (F₀ n h) (G₀ n h), fun n h ↦ ?_,
    fun s hs _ _ ↦ game_win s hs⟩⟩
  exact mem_iInf_of_mem (F₀ n h, G₀ n h) (mem_principal_self _)

end Y

/-- `ω₁` with the discrete topology. -/
def DiscreteOmegaOne : Type := OmegaOne

instance : TopologicalSpace DiscreteOmegaOne := ⊥

instance : DiscreteTopology DiscreteOmegaOne := ⟨rfl⟩

instance : Uncountable DiscreteOmegaOne := inferInstanceAs (Uncountable OmegaOne)

/-- The space `(ω × ω₁) ∪ {∞}`: the subspace of `(ω + 1) × A(ω₁)` consisting of the points
`(n, α)` and the point `(∞, ∞)`. -/
abbrev OmegaTimesOmegaOneInfinityPoint : Type := Y DiscreteOmegaOne

namespace OmegaTimesOmegaOneInfinityPoint

theorem exists_injection :
    ∃ g : DiscreteOmegaOne → ℝ, Function.Injective g ∧ ∀ a, |g a| ≤ 1 := by
  have h1 : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    rw [Cardinal.mk_real, TopologyByExample.OrdinalCardinalities.omegaOne]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne ℝ).1 h1
  refine ⟨fun a ↦ Real.arctan (e a) / 2, fun a b h ↦ ?_, fun a ↦ ?_⟩
  · exact e.injective (Real.arctan_injective (by simpa using h))
  · have h1 := Real.arctan_lt_pi_div_two (e a)
    have h2 := Real.neg_pi_div_two_lt_arctan (e a)
    have h3 := Real.pi_le_four
    rw [abs_le]
    constructor <;> linarith

/-- The space is Hausdorff. -/
theorem t2Space : T2Space OmegaTimesOmegaOneInfinityPoint := inferInstance

/-- The space embeds in a topological group that is a W-space. -/
theorem embedsInWGroup : EmbedsInWGroup OmegaTimesOmegaOneInfinityPoint :=
  Y.embedsInWGroup

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OmegaTimesOmegaOneInfinityPoint :=
  Y.not_firstCountableTopology

/-- The space is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.not_separableSpace

/-- The space is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace OmegaTimesOmegaOneInfinityPoint :=
  have : Infinite DiscreteOmegaOne := inferInstanceAs (Infinite OmegaOne)
  Y.not_locallyCompactSpace

/-- The diagonal is a `G_δ`. -/
theorem isGδ_diagonal : IsGδ (Set.diagonal OmegaTimesOmegaOneInfinityPoint) := by
  obtain ⟨g, hg, hb⟩ := exists_injection
  exact Y.isGδ_diagonal g hg hb

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace :
    HereditarilyParacompactSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.hereditarilyParacompactSpace

/-- The space is monotonically normal. -/
theorem monotonicallyNormalSpace : MonotonicallyNormalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.monotonicallyNormalSpace

/-- The space is proximal. -/
theorem proximalSpace : ProximalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.proximalSpace

end OmegaTimesOmegaOneInfinityPoint

end SatSD

end TopologyByExample

end

end _Consolidated_004
