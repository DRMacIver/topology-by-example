/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.Set.Countable

/-!
# Countable lines through every point

Let `Point` be the disjoint union of `ℕ`, its power set, the power set of that, and so on. A
transfinite recursion gives a family of countable subsets of `Point`, called lines, such that two
lines have finite intersection, a line has finitely many points in each iterated power set, and
for every set `R` of full size and every point `a` two lines meet in `{a}` only and both meet `R` in
infinite sets.

The recursion runs over the subsets of `Point`. This is possible because `Point` has as many
countable subsets as subsets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.CountableLines

/-- The iterated power sets of the natural numbers. -/
def Level : ℕ → Type
  | 0 => ℕ
  | n + 1 => Set (Level n)

/-- The disjoint union of the iterated power sets. -/
abbrev Point := Σ n, Level n

theorem mk_level_succ (n : ℕ) : #(Level (n + 1)) = 2 ^ #(Level n) := mk_set

theorem mk_level_lt (n : ℕ) : #(Level n) < #(Level (n + 1)) := by
  rw [mk_level_succ]
  exact cantor _

theorem mk_level_mono : Monotone fun n ↦ #(Level n) :=
  monotone_nat_of_le_succ fun n ↦ (mk_level_lt n).le

theorem aleph0_le_level (n : ℕ) : ℵ₀ ≤ #(Level n) :=
  (show ℵ₀ ≤ #(Level 0) from (mk_nat).ge).trans (mk_level_mono (Nat.zero_le n))

theorem mk_level_le (n : ℕ) : #(Level n) ≤ #Point := mk_le_of_injective sigma_mk_injective

theorem continuum_le : 𝔠 ≤ #Point := by
  have h : #(Level 1) = 𝔠 := by
    rw [mk_level_succ, ← two_power_aleph0]
    exact congrArg _ mk_nat
  exact h ▸ mk_level_le 1

theorem aleph0_lt : ℵ₀ < #Point := aleph0_lt_continuum.trans_le continuum_le

instance uncountable : Uncountable Point := aleph0_lt_mk_iff.mp aleph0_lt

/-- The traces of a set on the first `n` levels. -/
def Code : ℕ → Type
  | 0 => Unit
  | n + 1 => Code n × Level (n + 1)

theorem mk_code_le (n : ℕ) : #(Code n) ≤ #(Level n) := by
  induction n with
  | zero => exact (mk_unit.le).trans (one_le_aleph0.trans (aleph0_le_level 0))
  | succ n ih =>
    change #(Code n × Level (n + 1)) ≤ _
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul_left (ih.trans (mk_level_lt n).le) _).trans
      (mul_eq_self (aleph0_le_level _)).le

/-- The code of a set lists its traces on the first `n` levels. -/
def code (f : Set Point) : (n : ℕ) → Code n
  | 0 => ()
  | n + 1 => (code f n, ({y | (⟨n, y⟩ : Point) ∈ f} : Set (Level n)))

theorem code_injective {f g : Set Point} (h : f ≠ g) : ∀ᶠ n in atTop, code f n ≠ code g n := by
  obtain ⟨n, hn⟩ : ∃ n, code f n ≠ code g n := by
    by_contra! hc
    refine h (Set.ext fun ⟨n, y⟩ ↦ ?_)
    exact Set.ext_iff.mp (congrArg Prod.snd (hc (n + 1))) y
  filter_upwards [eventually_ge_atTop n] with m hm
  induction m, hm using Nat.le_induction with
  | base => exact hn
  | succ m _ ih => exact fun h ↦ ih (congrArg Prod.fst h)

/-- A set of full size has large traces on arbitrarily high levels. -/
theorem exists_level {R : Set Point} (hR : #R = #Point) (n k : ℕ) :
    ∃ m ≥ k, #(Level n) ≤ #{y | (⟨m, y⟩ : Point) ∈ R} := by
  by_contra! h
  let N := max n k
  have hle (m : ℕ) : #{y | (⟨m, y⟩ : Point) ∈ R} ≤ #(Level N) := by
    rcases le_total k m with hm | hm
    · exact (h m hm).le.trans (mk_level_mono (le_max_left _ _))
    · exact (mk_set_le _).trans (mk_level_mono (hm.trans (le_max_right _ _)))
  have : #R ≤ #(Level N) := by
    let e : R → Σ m, {y | (⟨m, y⟩ : Point) ∈ R} := fun x ↦ ⟨x.val.1, x.val.2, x.property⟩
    have he : Function.Injective e := by
      rintro ⟨⟨m, y⟩, hx⟩ ⟨⟨m', y'⟩, hx'⟩ h
      cases h
      rfl
    refine (mk_le_of_injective he).trans ?_
    rw [mk_sigma]
    refine (sum_le_sum _ (fun _ ↦ #(Level N)) hle).trans ?_
    rw [sum_const, lift_id, lift_id, mk_nat]
    exact (mul_le_mul_left (aleph0_le_level N) _).trans (mul_eq_self (aleph0_le_level N)).le
  exact (this.trans_lt ((mk_level_lt N).trans_le (mk_level_le _))).ne hR

/-- A set of full size contains an almost disjoint family of countable sets indexed by all sets of
points. -/
theorem exists_branches {R : Set Point} (hR : #R = #Point) :
    ∃ g : Set Point → Set Point, (∀ f, g f ⊆ R) ∧ (∀ f, (g f).Infinite) ∧
      (∀ f, (g f).Countable) ∧ (∀ f n, {x ∈ g f | x.1 = n}.Finite) ∧
      ∀ f f', f ≠ f' → (g f ∩ g f').Finite := by
  obtain ⟨φ, hφ, h⟩ := extraction_forall_of_frequently
    (P := fun n m ↦ #(Level n) ≤ #{y | (⟨m, y⟩ : Point) ∈ R})
    fun n ↦ frequently_atTop.mpr fun k ↦ exists_level hR n k
  have hc (n : ℕ) : ∃ j : Code n → {y | (⟨φ n, y⟩ : Point) ∈ R}, Function.Injective j :=
    ((mk_code_le n).trans (h n)).elim fun e ↦ ⟨e, e.injective⟩
  choose j hj using hc
  let b (f : Set Point) (n : ℕ) : Point := ⟨φ n, (j n (code f n)).val⟩
  have hb (f f' n n') (h : b f n = b f' n') : n = n' ∧ code f n = code f' n := by
    obtain rfl := hφ.injective (congrArg Sigma.fst h)
    exact ⟨rfl, hj n (Subtype.ext (sigma_mk_injective h))⟩
  refine ⟨fun f ↦ range (b f), fun f ↦ range_subset_iff.mpr fun n ↦ (j n _).property,
    fun f ↦ infinite_range_of_injective fun n n' h ↦ (hb _ _ _ _ h).1,
    fun f ↦ countable_range _, fun f n ↦ ?_, fun f f' hf ↦ ?_⟩
  · refine Set.Subsingleton.finite ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩ _ ⟨⟨k', rfl⟩, hk'⟩
    rw [hφ.injective (hk.trans hk'.symm)]
  · have hfin := code_injective hf
    obtain ⟨N, hN⟩ := eventually_atTop.mp hfin
    refine ((finite_lt_nat N).image (b f)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, n', h⟩
    exact ⟨n, lt_of_not_ge fun hn ↦ hN n hn (hb _ _ _ _ h.symm).2, rfl⟩

/-- One step of the recursion: avoid fewer than `2 ^ #Point` countable sets. -/
theorem exists_line {R : Set Point} (hR : #R = #Point) (a : Point) {ι : Type}
    (hι : #ι < #(Set Point)) (s : ι → Set Point) (hs : ∀ i, (s i).Countable) :
    ∃ L : Set Point, L.Countable ∧ a ∈ L ∧ (L ∩ R).Infinite ∧ L ⊆ insert a R ∧
      (∀ n, {x ∈ L | x.1 = n}.Finite) ∧
      ∀ i, (L ∩ s i).Finite := by
  obtain ⟨g, hgR, hi, hc, hl, hd⟩ := exists_branches hR
  have hbad (i : ι) : #{f | (g f ∩ s i).Infinite} ≤ 𝔠 := by
    let e : {f | (g f ∩ s i).Infinite} → Set (s i) := fun f ↦ Subtype.val ⁻¹' g f.val
    have he : Function.Injective e := by
      intro f f' h
      by_contra hne
      refine f.property ((hd _ _ fun h ↦ hne (Subtype.ext h)).subset fun x hx ↦ ⟨hx.1, ?_⟩)
      exact (Set.ext_iff.mp h ⟨x, hx.2⟩).mp hx.1
    refine (mk_le_of_injective he).trans ?_
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (hs i).le_aleph0
  have hlt : #(⋃ i, {f | (g f ∩ s i).Infinite}) < #(Set Point) := by
    refine (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ ↦ 𝔠) hbad)).trans_lt ?_
    rw [sum_const, lift_id, lift_id]
    have hp : #Point < #(Set Point) := by
      rw [mk_set]
      exact cantor _
    exact mul_lt_of_lt (aleph0_lt.le.trans hp.le) hι (continuum_le.trans_lt hp)
  obtain ⟨f, hf⟩ : ∃ f, f ∉ ⋃ i, {f | (g f ∩ s i).Infinite} := by
    by_contra! h
    rw [eq_univ_of_forall h, mk_univ] at hlt
    exact hlt.false
  refine ⟨insert a (g f), (hc f).insert a, mem_insert _ _,
    (hi f).mono fun x hx ↦ ⟨.inr hx, hgR f hx⟩,
    insert_subset_insert (hgR f), fun n ↦ ?_, fun i ↦ ?_⟩
  · exact ((hl f n).insert a).subset fun x hx ↦ hx.1.imp id fun h ↦ ⟨h, hx.2⟩
  · have : (g f ∩ s i).Finite := by
      by_contra h
      exact hf (mem_iUnion.mpr ⟨i, h⟩)
    exact (this.insert a).subset fun x hx ↦ hx.1.imp id fun h ↦ ⟨h, hx.2⟩

/-- The recursion over all pairs of a set of full size and a point. -/
theorem exists_indexed : ∃ (ι : Type) (e : ι → {R : Set Point // #R = #Point} × Point)
    (L : ι → Set Point), Function.Surjective e ∧ (∀ i j, i ≠ j → (L i ∩ L j).Finite) ∧
      ∀ i, (L i).Countable ∧ (e i).2 ∈ L i ∧ (L i ∩ (e i).1.val).Infinite ∧
        L i ⊆ insert (e i).2 (e i).1.val ∧ ∀ n, {x ∈ L i | x.1 = n}.Finite := by
  classical
  obtain ⟨ι, hι, _, _, ho⟩ : ∃ (ι : Type) (_ : #ι = #(Set Point)) (_ : LinearOrder ι)
      (_ : WellFoundedLT ι), ord #ι = typeLT ι := by
    obtain ⟨o, w, h⟩ := exists_ord_eq_type_lt (Set Point)
    exact ⟨Set Point, rfl, o, w, h⟩
  have : Nonempty ({R : Set Point // #R = #Point} × Point) := ⟨⟨univ, mk_univ⟩, ⟨0, (0 : ℕ)⟩⟩
  have hW : #({R : Set Point // #R = #Point} × Point) ≤ #ι := by
    rw [hι, mk_prod, lift_id, lift_id]
    have hp : #Point ≤ #(Set Point) := by
      rw [mk_set]
      exact (cantor _).le
    exact (mul_le_mul' (mk_subtype_le _) hp).trans (mul_eq_self (aleph0_lt.le.trans hp)).le
  obtain ⟨e, he⟩ : ∃ e : ι → {R : Set Point // #R = #Point} × Point, Function.Surjective e :=
    hW.elim fun f ↦ ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  have step (i : ι) (s : ∀ j : Iio i, {s : Set Point // s.Countable}) :=
    exists_line (e i).1.property (e i).2 (ι := Iio i) ((mk_Iio_lt i ho).trans_eq hι)
      (fun j ↦ (s j).val) fun j ↦ (s j).property
  choose F hF using step
  let G (i : ι) (s : ∀ j, j < i → {s : Set Point // s.Countable}) :
      {s : Set Point // s.Countable} := ⟨F i fun j ↦ s j.val j.property, (hF i _).1⟩
  let L : ι → {s : Set Point // s.Countable} := (wellFounded_lt (α := ι)).fix G
  have hL (i : ι) : (L i).val = F i fun j ↦ L j.val := by
    exact congrArg Subtype.val ((wellFounded_lt (α := ι)).fix_eq G i)
  have key (i j : ι) (h : j < i) : ((L i).val ∩ (L j).val).Finite := by
    rw [hL i]
    exact (hF i _).2.2.2.2.2 ⟨j, h⟩
  refine ⟨ι, e, fun i ↦ (L i).val, he, fun i j hij ↦ ?_, fun i ↦ ⟨(L i).property, ?_⟩⟩
  · rcases lt_or_gt_of_ne hij with h | h
    · rw [inter_comm]
      exact key j i h
    · exact key i j h
  · beta_reduce
    rw [hL i]
    exact ⟨(hF i _).2.1, (hF i _).2.2.1, (hF i _).2.2.2.1, (hF i _).2.2.2.2.1⟩

/-- The properties of the family of lines. -/
structure IsLineFamily (𝓛 : Set (Set Point)) : Prop where
  /-- Lines are countable. -/
  countable : ∀ L ∈ 𝓛, L.Countable
  /-- Distinct lines have finite intersection. -/
  finite_inter : ∀ L ∈ 𝓛, ∀ M ∈ 𝓛, L ≠ M → (L ∩ M).Finite
  /-- A line has finitely many points in each level. -/
  finite_level : ∀ L ∈ 𝓛, ∀ n, {x ∈ L | x.1 = n}.Finite
  /-- Every point is the only common point of two lines that meet a given set of full size in
  infinite sets. -/
  exists_pair : ∀ R : Set Point, #R = #Point → ∀ a, ∃ L ∈ 𝓛, ∃ M ∈ 𝓛, L ∩ M = {a} ∧
    (L ∩ R).Infinite ∧ (M ∩ R).Infinite

theorem exists_isLineFamily : ∃ 𝓛, IsLineFamily 𝓛 := by
  obtain ⟨ι, e, L, he, hd, hL⟩ := exists_indexed
  refine ⟨range L, ?_, ?_, ?_, fun R hR a ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hL i).1
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hd i j fun hij ↦ h (hij ▸ rfl)
  · rintro _ ⟨i, rfl⟩
    exact (hL i).2.2.2.2
  · obtain ⟨i, hi⟩ := he (⟨R, hR⟩, a)
    have hR' : #(R \ L i : Set Point) = #Point := by
      have hle : #Point ≤ #(R \ L i : Set Point) + #(L i) := by
        rw [← hR]
        refine (mk_le_mk_of_subset ?_).trans (mk_union_le _ _)
        exact fun x hx ↦ (em (x ∈ L i)).elim .inr fun h ↦ .inl ⟨hx, h⟩
      refine (mk_set_le _).antisymm ?_
      by_contra! hlt
      exact (hle.trans_lt (add_lt_of_lt aleph0_lt.le hlt
        ((hL i).1.le_aleph0.trans_lt aleph0_lt))).false
    obtain ⟨j, hj⟩ := he (⟨R \ L i, hR'⟩, a)
    have hai : a ∈ L i := by simpa [hi] using (hL i).2.1
    have haj : a ∈ L j := by simpa [hj] using (hL j).2.1
    have hsub : L j ⊆ insert a (R \ L i) := by simpa [hj] using (hL j).2.2.2.1
    refine ⟨L i, ⟨i, rfl⟩, L j, ⟨j, rfl⟩, ?_, by simpa [hi] using (hL i).2.2.1, ?_⟩
    · refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.mpr ⟨hai, haj⟩)
      exact (hsub hx.2).elim id fun h ↦ (h.2 hx.1).elim
    · have : (L j ∩ (R \ L i)).Infinite := by simpa [hj] using (hL j).2.2.1
      exact this.mono (inter_subset_inter_right _ sdiff_subset)

end TopologyByExample.CountableLines
