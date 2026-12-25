/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.TinyBundle002

/-!
# Presentations of the ordinal fan

For every choice of enumerations of the countable ordinals the associated functions are
finite-to-one and coherent, and the thresholds dominated by them have uncountable cofinality.
Enumerations may be chosen by recursion, each subject to a condition on the functions already
defined.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Order Cardinal
open TopologyByExample.Cardinals.Standard TopologyByExample.Cardinals.Standard.OrdinalFanOrder

namespace TopologyByExample.OpenProblems.Resolved.FanCofinalities

open OmegaOne VaughanSpace

variable {e : OmegaOne → ℕ → OmegaOne} {f : OmegaOne → OmegaOne → ℕ}

theorem finite_le (h : Presentation e f) (μ : OmegaOne) (n : ℕ) :
    {a | a < μ ∧ f μ a ≤ n}.Finite := by
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
  rcases (bot_le (a := μ)).eq_or_lt with rfl | hμ
  · exact finite_empty.subset fun a ha ↦ (not_lt_bot ha.1).elim
  have hlt (j : ℕ) : e μ j < μ := by
    have : e μ j ∈ Iio μ := h.2.1 μ hμ ▸ mem_range_self j
    exact this
  refine ((finite_Iic n).biUnion (t := fun j ↦ {e μ j} ∪ {a | a < e μ j ∧ f (e μ j) a ≤ n})
    fun j _ ↦ (finite_singleton _).union (ih _ (hlt j))).subset ?_
  rintro a ⟨ha, han⟩
  obtain ⟨j, hj, -, he⟩ := h.2.2.2 μ a ha
  rw [he, max_le_iff] at han
  refine mem_biUnion (x := j) han.1 ?_
  rcases hj.lt_or_eq with hj | hj
  · exact .inr ⟨hj, han.2⟩
  · exact .inl hj

theorem coherent (h : Presentation e f) {μ ν : OmegaOne} (hμν : μ < ν) :
    {a | a < μ ∧ f ν a ≠ f μ a}.Finite := by
  induction ν using WellFoundedLT.induction generalizing μ with
  | ind ν ih =>
  have hν : ⊥ < ν := bot_le.trans_lt hμν
  have hlt (j : ℕ) : e ν j < ν := by
    have : e ν j ∈ Iio ν := h.2.1 ν hν ▸ mem_range_self j
    exact this
  obtain ⟨J, hJ⟩ : μ ∈ range (e ν) := h.2.1 ν hν ▸ hμν
  have key (j : ℕ) : {a | a < e ν j ∧ a < μ ∧ f (e ν j) a ≠ f μ a}.Finite := by
    rcases lt_trichotomy (e ν j) μ with hj | hj | hj
    · exact (ih μ hμν hj).subset fun a ha ↦ ⟨ha.1, ha.2.2.symm⟩
    · exact finite_empty.subset fun a ha ↦ ha.2.2 (by rw [hj])
    · exact (ih _ (hlt j) hj).subset fun a ha ↦ ⟨ha.2.1, ha.2.2⟩
  refine ((finite_Iic J).biUnion (t := fun j ↦ {e ν j} ∪ {a | a < e ν j ∧ f (e ν j) a ≤ j} ∪
    {a | a < e ν j ∧ a < μ ∧ f (e ν j) a ≠ f μ a}) fun j _ ↦
      ((finite_singleton _).union (finite_le h _ j)).union (key j)).subset ?_
  rintro a ⟨ha, hne⟩
  obtain ⟨j, hj, hmin, he⟩ := h.2.2.2 ν a (ha.trans hμν)
  refine mem_biUnion (x := j) (not_lt.mp fun hJj ↦ (hmin J hJj).not_gt (hJ ▸ ha)) ?_
  rcases hj.lt_or_eq with hj | hj
  · by_cases hle : f (e ν j) a ≤ j
    · exact .inl (.inr ⟨hj, hle⟩)
    · rw [he, max_eq_right (not_le.mp hle).le] at hne
      exact .inr ⟨hj, ha, hne⟩
  · exact .inl (.inl hj)

/-- A function given on an initial segment by the walk function, elsewhere constant, and changed at
finitely many places, belongs to the poset. -/
noncomputable def threshold (h : Presentation e f) (β : OmegaOne) (n : ℕ) (t : Column →₀ ℕ) :
    PosetFor f := by
  refine ⟨fun j ↦ max (if j.val < β then f β j.val else n) (t j), fun μ ↦ ?_⟩
  have h1 : {a | a < min β μ ∧ f β a ≠ f μ a}.Finite := by
    rcases lt_trichotomy β μ with hβ | rfl | hβ
    · exact (coherent h hβ).subset fun a ha ↦ ⟨ha.1.trans_le (min_le_left _ _), ha.2.symm⟩
    · exact finite_empty.subset fun a ha ↦ ha.2 rfl
    · exact (coherent h hβ).subset fun a ha ↦ ⟨ha.1.trans_le (min_le_right _ _), ha.2⟩
  have h2 := (h1.union (finite_le h μ n)).preimage (Subtype.val_injective
    (p := fun a : OmegaOne ↦ ¬IsSuccLimit a ∧ tipColour a = false)).injOn
  refine (h2.union t.support.finite_toSet).subset ?_
  rintro j ⟨hj, hlt⟩
  rcases lt_max_iff.mp hlt with hlt | hlt
  · refine .inl ?_
    split_ifs at hlt with hjβ
    · exact .inl ⟨lt_min hjβ hj, hlt.ne'⟩
    · exact .inr ⟨hj, hlt.le⟩
  · exact .inr (Finsupp.mem_support_iff.mpr (Nat.pos_iff_ne_zero.mp (pos_of_gt hlt)))

theorem exists_column (a : OmegaOne) : ∃ j : Column, a < j.val := by
  obtain ⟨b, hab, hb⟩ := exists_gt_tipColour a false
  exact ⟨⟨b, hb⟩, hab⟩

instance : Uncountable Column := by
  by_contra hc
  rw [not_uncountable_iff] at hc
  obtain ⟨a, ha⟩ := bddAbove_of_countable (countable_range (Subtype.val : Column → OmegaOne))
  obtain ⟨j, hj⟩ := exists_column a
  exact hj.not_ge (ha (mem_range_self j))

theorem mk_column : #Column = ℵ₁ := by
  refine le_antisymm ((mk_le_of_injective Subtype.val_injective).trans_eq ?_) ?_
  · change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  · rw [aleph_one_le_iff, aleph0_lt_mk_iff]
    infer_instance

/-- The thresholds have uncountable cofinality for each choice of enumerations. -/
theorem aleph_one_le_cof (h : Presentation e f) : ℵ₁ ≤ Order.cof (PosetFor f) := by
  rw [Order.le_cof_iff]
  intro S hs
  rw [aleph_one_le_iff]
  by_contra! hc
  have : Countable S := mk_le_aleph0_iff.mp hc
  have hex (g : S) : ∃ n : ℕ, ∃ D : Set Column, D.Countable ∧ D.Infinite ∧
      ∀ j ∈ D, g.val.val j = n := by
    obtain ⟨n, hn⟩ := exists_infinite_fiber' g.val.val (by
      rw [mk_nat, aleph0_lt_mk_iff]
      infer_instance)
    obtain ⟨D, hD, hd, hi⟩ := Set.Infinite.exists_subset_countable_infinite
      (show (g.val.val ⁻¹' {n}).Infinite from fun h ↦ @not_finite _ hn h.to_subtype)
    exact ⟨n, D, hd, hi, fun _ h ↦ hD h⟩
  choose n D hd hi he using hex
  obtain ⟨a, ha⟩ := bddAbove_of_countable ((countable_iUnion hd).image Subtype.val)
  obtain ⟨g, hg, hle⟩ := hs (threshold h (succ a) 0 0)
  let g' : S := ⟨g, hg⟩
  refine hi g' (((finite_le h (succ a) (n g')).preimage (Subtype.val_injective
    (p := fun a : OmegaOne ↦ ¬IsSuccLimit a ∧ tipColour a = false)).injOn).subset fun j hj ↦ ?_)
  have hj' : j.val < succ a := (ha (mem_image_of_mem _
    (mem_iUnion.mpr ⟨g', hj⟩))).trans_lt (lt_succ a)
  refine ⟨hj', ?_⟩
  have h1 := hle j
  rw [← he g' j hj]
  refine le_trans ?_ h1
  simp only [threshold, ite_eq_left hj']
  exact le_max_left _ _

/-! ### Recursive choice of the enumerations -/

/-- The value of the walk function at `a` for the enumeration `e` and earlier functions `F`. -/
noncomputable def step (e : ℕ → OmegaOne) (F : OmegaOne → OmegaOne → ℕ) (a : OmegaOne) : ℕ :=
  max (sInf {j | a ≤ e j}) (F (e (sInf {j | a ≤ e j})) a)

theorem step_eq {e : ℕ → OmegaOne} {F : OmegaOne → OmegaOne → ℕ} {a : OmegaOne} {j : ℕ}
    (hj : a ≤ e j) (hmin : ∀ i < j, e i < a) : step e F a = max j (F (e j) a) := by
  have h : sInf {j | a ≤ e j} = j := by
    refine le_antisymm (Nat.sInf_le hj) (not_lt.mp fun h ↦ ?_)
    exact (hmin _ h).not_ge (Nat.sInf_mem (s := {j | a ≤ e j}) ⟨j, hj⟩)
  rw [step, h]

/-- The functions indexed by ordinals below `μ`. -/
noncomputable def cut (f : OmegaOne → OmegaOne → ℕ) (μ ν a : OmegaOne) : ℕ :=
  open Classical in if ν < μ then f ν a else 0

/-- The enumerations may be chosen recursively. -/
theorem exists_presentation
    (Q : OmegaOne → (OmegaOne → OmegaOne → ℕ) → (ℕ → OmegaOne) → Prop)
    (hQ : ∀ μ, ⊥ < μ → ∀ F, ∃ e, range e = Iio μ ∧ Q μ F e) :
    ∃ e f, Presentation e f ∧ (∀ μ, ⊥ < μ → Q μ (cut f μ) (e μ)) ∧
      ∀ μ a, a < μ → f μ a = step (e μ) (cut f μ) a := by
  classical
  let E (μ : OmegaOne) (F : OmegaOne → OmegaOne → ℕ) : ℕ → OmegaOne :=
    if h : ⊥ < μ then (hQ μ h F).choose else fun _ ↦ ⊥
  let R (μ : OmegaOne) (r : ∀ ν, ν < μ → OmegaOne → ℕ) : OmegaOne → ℕ :=
    let F := fun ν a ↦ if h : ν < μ then r ν h a else 0
    fun a ↦ if a < μ then step (E μ F) F a else 0
  let f : OmegaOne → OmegaOne → ℕ := wellFounded_lt.fix R
  have hf (μ a : OmegaOne) : f μ a = if a < μ then step (E μ (cut f μ)) (cut f μ) a else 0 := by
    change wellFounded_lt.fix R μ a = _
    rw [WellFounded.fix_eq]
    rfl
  have hE {μ : OmegaOne} (h : ⊥ < μ) (F : OmegaOne → OmegaOne → ℕ) :
      range (E μ F) = Iio μ ∧ Q μ F (E μ F) := by
    simp only [E, dite_eq_left h]
    exact (hQ μ h F).choose_spec
  refine ⟨fun μ ↦ E μ (cut f μ), f, ⟨fun n ↦ ?_, fun μ h ↦ (hE h _).1, fun μ a h ↦ ?_,
    fun μ a h ↦ ?_⟩, fun μ h ↦ (hE h _).2, fun μ a h ↦ ?_⟩
  · simp only [E, lt_irrefl, dite_false]
  · rw [hf, ite_eq_right h.not_gt]
  · have hr := (hE (bot_le.trans_lt h) (cut f μ)).1
    obtain ⟨i, hi⟩ : a ∈ range (E μ (cut f μ)) := hr ▸ h
    have hj := Nat.sInf_mem (s := {j | a ≤ E μ (cut f μ) j}) ⟨i, hi.ge⟩
    refine ⟨_, hj, fun i hi ↦ not_le.mp fun h' ↦ Nat.notMem_of_lt_sInf hi h', ?_⟩
    rw [hf, ite_eq_left h, step]
    congr 1
    refine ite_eq_left ?_
    have : E μ (cut f μ) (sInf {j | a ≤ E μ (cut f μ) j}) ∈ Iio μ := hr ▸ mem_range_self _
    exact this
  · rw [hf, ite_eq_left h]

/-- An enumeration of an initial segment with prescribed record values at prescribed places. -/
theorem exists_enumeration {μ : OmegaOne} (hμ : ⊥ < μ) {m : ℕ → OmegaOne} (hm : Monotone m)
    (hlt : ∀ k, m k < μ) (hcof : ∀ a < μ, ∃ k, a ≤ m k) {J : ℕ → ℕ} (h0 : J 0 = 0)
    (hJ : ∀ k, J k + 2 ≤ J (k + 1)) : ∃ e : ℕ → OmegaOne, range e = Iio μ ∧
      ∀ a k, a ≤ m k → (∀ i < k, m i < a) → ∀ F, step e F a = max (J k) (F (m k) a) := by
  classical
  obtain ⟨v, hv⟩ := (countable_Iio μ).exists_eq_range ⟨⊥, hμ⟩
  have hJm : StrictMono J := strictMono_nat_of_lt_succ fun k ↦ by have := hJ k; omega
  have hJ1 (i k : ℕ) : J i + 1 ≠ J k := fun h ↦ by
    rcases le_or_gt k i with hki | hki
    · have := hJm.monotone hki
      omega
    · have h1 := hJm.monotone (Nat.succ_le_of_lt hki)
      have h2 := hJ i
      simp only [Nat.succ_eq_add_one] at h1
      omega
  let u (k : ℕ) : OmegaOne := if v k.unpair.1 ≤ m k then v k.unpair.1 else ⊥
  have hu (k : ℕ) : u k ≤ m k := by
    simp only [u]
    split_ifs with h
    exacts [h, bot_le]
  let e (j : ℕ) : OmegaOne := if h : ∃ k, J k = j then m h.choose else
    if h : ∃ k, J k + 1 = j then u h.choose else ⊥
  have he1 (k : ℕ) : e (J k) = m k := by
    have h : ∃ i, J i = J k := ⟨k, rfl⟩
    simp only [e, dite_eq_left h]
    exact congrArg m (hJm.injective h.choose_spec)
  have he2 (k : ℕ) : e (J k + 1) = u k := by
    have h : ∃ i, J i + 1 = J k + 1 := ⟨k, rfl⟩
    have h' : ¬∃ i, J i = J k + 1 := fun ⟨i, hi⟩ ↦ hJ1 k i hi.symm
    simp only [e, dite_eq_right h', dite_eq_left h]
    exact congrArg u (hJm.injective (Nat.succ_injective h.choose_spec))
  have he (j : ℕ) : (∃ k, J k = j ∧ e j = m k) ∨ (∃ k, J k + 1 = j ∧ e j = u k) ∨ e j = ⊥ := by
    by_cases h : ∃ k, J k = j
    · obtain ⟨k, rfl⟩ := h
      exact .inl ⟨k, rfl, he1 k⟩
    by_cases h' : ∃ k, J k + 1 = j
    · obtain ⟨k, rfl⟩ := h'
      exact .inr (.inl ⟨k, rfl, he2 k⟩)
    · exact .inr (.inr (by simp only [e, dite_eq_right h, dite_eq_right h']))
  refine ⟨e, Subset.antisymm ?_ fun a ha ↦ ?_, fun a k hak hmin F ↦ ?_⟩
  · rintro _ ⟨j, rfl⟩
    rcases he j with ⟨k, -, h⟩ | ⟨k, -, h⟩ | h <;> rw [h]
    exacts [hlt k, (hu k).trans_lt (hlt k), hμ]
  · obtain ⟨i, rfl⟩ : a ∈ range v := hv ▸ ha
    obtain ⟨k, hk⟩ := hcof _ ha
    refine ⟨J (Nat.pair i k) + 1, ?_⟩
    rw [he2]
    simp only [u, Nat.unpair_pair]
    exact ite_eq_left (hk.trans (hm (Nat.right_le_pair i k)))
  · rw [step_eq (j := J k) (by rwa [he1]) (fun j hj ↦ ?_), he1]
    have hk : 0 < k := by
      rcases k.eq_zero_or_pos with rfl | hk
      · omega
      · exact hk
    rcases he j with ⟨i, rfl, h⟩ | ⟨i, rfl, h⟩ | h <;> rw [h]
    · exact hmin i (hJm.lt_iff_lt.mp hj)
    · exact (hu i).trans_lt (hmin i (hJm.lt_iff_lt.mp (Nat.lt_of_succ_lt hj)))
    · exact bot_le.trans_lt (hmin 0 hk)

end TopologyByExample.OpenProblems.Resolved.FanCofinalities
