/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof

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
  simpa only [hn', ↓reduceIte] using hd i (Finset.mem_union_right _ hi)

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
  simpa only [hne, ↓reduceIte] using hb j (Finset.mem_insert_of_mem hj)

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
  · simpa only [limit, iInf_of_isEmpty, _root_.sInf_empty, le_top,
      inf_of_le_left] using rows_reserve.weaken (empty_subset (used v))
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
private theorem center (j : G) : coord j j = none := by simp only [coord, inv_mul_cancel,
    toWord_one, List.head?_nil]

omit [Uncountable A] in
private theorem own (j : G) (n : P) : coord j (star j n) = n := by
  cases n <;> simp [star, coord]

omit [Uncountable A] in
private theorem away {j g : G} (h : j ≠ g) (n : P) :
    coord j (star g n) = coord j g := by
  cases n with
  | none => rfl
  | some n =>
    have he : (j⁻¹ * g).toWord ≠ [] := by simpa only [ne_eq, toWord_eq_nil_iff,
        inv_mul_eq_one] using h
    unfold coord
    rw [star, ← mul_assoc, of, toWord_mul_mk_eq]
    cases hw : (j⁻¹ * g).toWord with
    | nil => exact (he hw).elim
    | cons a l =>
      cases l with
      | nil =>
        by_cases h' : a = (n, false)
        · simp only [h', List.getLast?_singleton, Bool.not_true, ↓reduceIte,
            List.dropLast_singleton, List.head?_nil, List.head?_cons]
        simp only [List.getLast?_singleton, Bool.not_true, Option.some.injEq, h', ↓reduceIte,
            List.concat_eq_append, List.cons_append, List.nil_append, List.head?_cons]
      | cons b l => split_ifs <;> simp

omit [Uncountable A] in
private theorem distinguish {z w : G} (h : ∀ j, coord j z = coord j w) : z = w := by
  have h0 : coord z w = none := (h z).symm.trans (center z)
  cases he : (z⁻¹ * w).toWord with
  | nil => simpa only [toWord_eq_nil_iff, inv_mul_eq_one] using he
  | cons a l =>
    rcases a with ⟨n, _ | _⟩
    · let k := z * (of n)⁻¹
      have ek : z = star k (some n) := by simp only [star, inv_mul_cancel_right, k]
      have hm : coord k w = some n := (h k).symm.trans (by conv_lhs => rw [ek]; exact own k _)
      have hw : (k⁻¹ * w).toWord = l := by
        rw [show k⁻¹ * w = of n * (z⁻¹ * w) by simp [k, mul_assoc], of, toWord_mk_mul_eq]
        simp only [he, List.head?_cons, Bool.not_true, ↓reduceIte, List.tail_cons]
      have hr := isReduced_toWord (x := z⁻¹ * w)
      rw [he] at hr
      unfold coord at hm
      rw [hw] at hm
      cases l with
      | nil => simp only [List.head?_nil, reduceCtorEq] at hm
      | cons a l =>
        rcases a with ⟨m, _ | _⟩
        · simp only [List.head?_cons, reduceCtorEq] at hm
        simp only [List.head?_cons, Option.some.injEq] at hm
        subst m
        simp only [isReduced_cons_cons, Bool.false_eq_true, imp_false, not_true_eq_false,
            false_and] at hr
    simp only [coord, he, List.head?_cons, reduceCtorEq] at h0

omit [Uncountable A] in
private theorem propagate (Q : G → Prop)
    (step : ∀ g n, Q g ↔ Q (g * of n)) {x : G} (hx : Q x) (z : G) : Q z := by
  have aux (w : G) (g : G) : Q g ↔ Q (g*w) := by
    induction w using FreeGroup.induction_on generalizing g with
    | one => simp only [mul_one]
    | of n => exact step _ _
    | inv_of n _ => simpa only [inv_mul_cancel_right] using (step (g * (of n)⁻¹) n).symm
    | mul u v hu hv => simpa only [mul_assoc] using (hu g).trans (hv (g * u))
  simpa only [mul_inv_cancel_left] using (aux (x⁻¹ * z) x).mp hx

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
    simp only [or_true, ha]
  have ha := away hj (some n)
  rw [star] at ha
  by_cases hk : k = g
  · simp only [hk, true_or, ha]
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
    simpa only [arm, Function.comp_def, preimage_preimage, Equiv.symm_apply_apply, own,
        preimage_id'] using hv
  by_cases he : coord j g ∈ V
  · apply cc_open
    have h0 : (arm g ⁻¹' ((coord j ∘ vertex.symm) ⁻¹' V))ᶜ = ∅ := by
      ext; simp only [arm, mem_compl_iff, mem_preimage, Function.comp_apply,
          Equiv.symm_apply_apply, away h, he, not_true_eq_false, mem_empty_iff_false]
    rw [h0]; exact countable_empty
  have ht : ∀ y, y ∉ arm g ⁻¹' ((coord j ∘ vertex.symm) ⁻¹' V) :=
    by simp only [arm, mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, away h, he,
        not_false_eq_true, implies_true]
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
        · simp only [arm, preimage_inter, preimage_compl, mem_inter_iff, mem_compl_iff,
            mem_preimage, Function.comp_apply, star, mem_singleton_iff, not_true_eq_false,
            and_false, not_false_eq_true, W]
        simp only [arm, branch, preimage_compl, compl_compl, preimage_inter, mem_inter_iff,
            mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, own, mem_singleton_iff,
            reduceCtorEq, mem_compl_iff, EmbeddingLike.apply_eq_iff_eq, false_and,
            not_false_eq_true, W]
      exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩
    by_cases hk : coord j g = none
    · apply cc_open
      have ht : arm g ⁻¹' W = arm g ⁻¹' {vertex j}ᶜ := by
        ext; simp only [arm, branch, preimage_compl, compl_compl, preimage_inter, mem_inter_iff,
            mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, away he, hk,
            mem_singleton_iff, mem_compl_iff, EmbeddingLike.apply_eq_iff_eq, true_and, W]
      rw [ht, preimage_compl, compl_compl]
      exact (countable_singleton _).preimage (arm_inj _)
    have ht : ∀ x, x ∉ arm g ⁻¹' W := by simp only [arm, branch, preimage_compl, compl_compl,
        preimage_inter, mem_inter_iff, mem_preimage, Function.comp_apply, Equiv.symm_apply_apply,
        away he, mem_singleton_iff, hk, mem_compl_iff, EmbeddingLike.apply_eq_iff_eq, false_and,
        not_false_eq_true, implies_true, W]
    exact ⟨fun x hx ↦ (ht x hx).elim, fun ⟨x, hx⟩ ↦ (ht x hx).elim⟩
  let n := Classical.arbitrary A
  have hm : arm j (some n) ∈ branch j := by simp only [branch, preimage_compl, arm,
      Function.comp_apply, mem_compl_iff, mem_preimage, Equiv.symm_apply_apply, own,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true]
  have hj : vertex j ∉ branch j := by simp only [branch, preimage_compl, mem_compl_iff,
      mem_preimage, Function.comp_apply, Equiv.symm_apply_apply, center, mem_singleton_iff,
      not_true_eq_false, not_false_eq_true]
  let k := j * (of n)⁻¹
  have hne : j ≠ k := by simp only [ne_eq, left_eq_mul, inv_eq_one, of_ne_one, not_false_eq_true, k]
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
    have hh : H g = j := by simpa only [arm, Function.comp_apply, star,
        Equiv.symm_apply_apply] using congrArg vertex.symm (hj none)
    rw [hh]
    simpa only [arm, Function.comp_apply, star,
        Equiv.symm_apply_apply] using congrArg vertex.symm (hj (some n))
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
  left_inv := by intro x; simp only [Function.comp_apply, Equiv.symm_apply_apply,
      inv_mul_cancel_left, Equiv.apply_symm_apply]
  right_inv := by intro x; simp only [Function.comp_apply, Equiv.symm_apply_apply,
      mul_inv_cancel_left, Equiv.apply_symm_apply]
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
  simpa only [shift, mul_inv_rev, inv_inv, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      Function.comp_apply, Equiv.symm_apply_apply, he] using translations f g w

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
  by simp only [side, preimage_compl, mem_compl_iff, mem_preimage, Function.comp_apply,
      Equiv.symm_apply_apply, center, mem_singleton_iff, reduceCtorEq, not_false_eq_true]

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
  · simpa only [he, arm, Function.comp_apply, Equiv.symm_apply_apply, own, ne_eq,
      mem_singleton_iff] using hn
  simpa [arm, away he] using (show coord (prev a) g ≠ none from fun eq ↦ h ⟨a, he, eq⟩)

private theorem deep (a : A) : ∃ W : Set (Tree A), IsOpen W ∧ W.Nonempty ∧ W ⊆ side a ∧
    Disjoint W outside := by
  let k := prev a * (of a)⁻¹
  have hk : k ≠ prev a := by simp only [ne_eq, _root_.mul_eq_left, inv_eq_one, of_ne_one,
      not_false_eq_true, k]
  have h1 : coord k (prev a) = some a := by
    rw [show prev a = star k (some a) by simp [k, star], own]
  have h2 : coord (prev a) k = none := by
    simp only [coord, inv_mul_cancel_left, toWord_inv, invRev, toWord_of, List.map_cons,
        Bool.not_true, List.map_nil, List.reverse_cons, List.reverse_nil, List.nil_append,
        List.head?_cons, k]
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
