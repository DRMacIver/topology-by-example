/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Coherence
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Ladders on the first two uncountable ordinals

We use the least strict bound of the earlier ladder values for the row on which
to prescribe data. This lets the underlying cofinal sequence have jumps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

/-- The first uncountable ordinal. -/
abbrev T := InitialOrdinal ℵ₁

/-- The second uncountable ordinal. -/
abbrev K := InitialOrdinal (aleph 2)

/-- Transfinite choice with a requirement on each value and all earlier values. -/
theorem recursion {α β : Type} [LinearOrder α] [WellFoundedLT α] [Nonempty β]
    (P : ∀ a : α, (Iio a → β) → β → Prop)
    (step : ∀ a f, (∀ b : Iio a, P b (fun t ↦ f ⟨t, t.property.trans b.property⟩) (f b)) →
      ∃ z, P a f z) :
    ∃ f : α → β, ∀ a, P a (fun t ↦ f t) (f a) := by
  classical
  let F (a : α) (g : ∀ b : α, b < a → β) :=
    Classical.epsilon (P a (fun t ↦ g t t.property))
  let f := wellFounded_lt.fix F
  refine ⟨f, fun a ↦ ?_⟩
  refine wellFounded_lt.induction (C := fun a ↦ P a (fun t ↦ f t) (f a)) a fun a ih ↦ by
    have h : f a = Classical.epsilon (P a fun t ↦ f t) := WellFounded.fix_eq _ F a
    rw [h]
    exact Classical.epsilon_spec (step a _ fun b ↦ ih b b.property)

/-- The cardinal of the second uncountable ordinal is a successor. -/
theorem two_eq : (aleph 2 : Cardinal.{0}) = succ ℵ₁ := by
  rw [succ_aleph, one_add_one_eq_two]

/-- Each closed initial segment of the first uncountable ordinal is countable. -/
theorem smallT (i : T) : (Iic i).Countable := by
  have hc : #T = ℵ₁ := InitialOrdinal.cardinality
  refine le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp
    ((Cardinal.mk_Iic_lt i ?_ (hc.symm ▸ aleph0_lt_aleph_one.le)).trans_eq hc))
  exact (congrArg Cardinal.ord hc).trans (Ordinal.type_toType _).symm

/-- Each closed initial segment of the second uncountable ordinal has size at most ℵ₁. -/
theorem smallK (a : K) : #(Iic a) ≤ ℵ₁ := by
  have hc : #K = aleph 2 := InitialOrdinal.cardinality
  rw [← lt_succ_iff, ← two_eq]
  refine (Cardinal.mk_Iic_lt a ?_ (hc.symm ▸ aleph0_le_aleph 2)).trans_eq hc
  exact (congrArg Cardinal.ord hc).trans (Ordinal.type_toType _).symm

/-- Any family smaller than the cofinality has a strict upper bound. -/
theorem bound {α β : Type} [LinearOrder α] (f : β → α) (h : #β < cof α) :
    ∃ a, ∀ b, f b < a := by
  by_contra! hn
  exact (cof_le (s := range f) fun a ↦ by
    obtain ⟨b, hb⟩ := hn a
    exact ⟨f b, mem_range_self b, hb⟩).not_gt (mk_range_le.trans_lt h)

/-- Strict boundedness for countable families of countable ordinals. -/
theorem boundT {β : Type} [Countable β] (f : β → T) : ∃ a, ∀ b, f b < a := by
  apply bound
  change #β < cof (ℵ₁ : Cardinal).ord.ToType
  rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord, lt_aleph_one_iff]
  exact mk_le_aleph0

/-- Strict boundedness for families of at most ℵ₁ ordinals below ω₂. -/
theorem boundK {β : Type} (f : β → K) (h : #β ≤ ℵ₁) : ∃ a, ∀ b, f b < a := by
  apply bound
  change #β < cof (aleph 2).ord.ToType
  rw [Ordinal.cof_toType, two_eq, (isRegular_succ aleph0_lt_aleph_one.le).cof_ord, lt_succ_iff]
  exact h

instance : Nonempty T := mk_ne_zero_iff.mp (by
  rw [InitialOrdinal.cardinality]
  exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')

instance : Nonempty K := mk_ne_zero_iff.mp (by
  rw [InitialOrdinal.cardinality]
  exact (aleph0_pos.trans_le (aleph0_le_aleph 2)).ne')

instance : NoMaxOrder T where
  exists_gt t := by
    obtain ⟨a, ha⟩ := boundT (fun _ : Unit ↦ t)
    exact ⟨a, ha ()⟩

instance : NoMaxOrder K where
  exists_gt t := by
    obtain ⟨a, ha⟩ := boundK (fun _ : Unit ↦ t)
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    exact ⟨a, ha ()⟩

/-- A point of uncountable cofinality. -/
def Tall (a : K) : Prop := ℵ₀ < cof (Iio a)

/-- A nonzero countable limit. -/
def Lim (i : T) : Prop := (∃ t, t < i) ∧ ∀ t < i, ∃ u < i, t < u

/-- The least strict bound of a family in a linear order. -/
def Summit {α β : Type} [LinearOrder α] (f : β → α) (a : α) : Prop :=
  (∀ b, f b < a) ∧ ∀ x < a, ∃ b, x ≤ f b

/-- Every strictly bounded family in a well-order has a least strict bound. -/
theorem summit {α β : Type} [LinearOrder α] [WellFoundedLT α] (f : β → α)
    (h : ∃ a, ∀ b, f b < a) : ∃ a, Summit f a := by
  let A : Set α := {a | ∀ b, f b < a}
  refine ⟨wellFounded_lt.min A h, wellFounded_lt.min_mem A h, fun x hx ↦ ?_⟩
  by_contra! hn
  exact wellFounded_lt.not_lt_min A (x := x) hn hx

/-- A strict upper bound of a family dominates its least strict bound. -/
theorem Summit.le {α β : Type} [LinearOrder α] {f : β → α} {a b : α}
    (ha : Summit f a) (hb : ∀ i, f i < b) : a ≤ b := by
  by_contra! h
  obtain ⟨i, hi⟩ := ha.2 b h
  exact (hb i).not_ge hi

/-- Supremum of a strictly increasing ω-sequence is a nonzero limit. -/
theorem limit_of_seq {f : ℕ → T} {a : T} (hf : StrictMono f) (ha : Summit f a) : Lim a := by
  refine ⟨⟨_, ha.1 0⟩, fun t ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := ha.2 t ht
  exact ⟨_, ha.1 (n+1), hn.trans_lt (hf n.lt_succ_self)⟩

/-- The limit of a strictly increasing ω₁-sequence is tall. -/
theorem tall_of_seq {f : T → K} {a : K} (hf : StrictMono f) (ha : Summit f a) :
    Tall a := by
  let g (i : T) : Iio a := ⟨f i, ha.1 i⟩
  have hg : StrictMono g := fun _ _ h ↦ hf h
  have hco : IsCofinal (range g) := by
    intro x
    obtain ⟨i, hi⟩ := ha.2 x x.property
    exact ⟨_, mem_range_self i, hi⟩
  unfold Tall
  rw [← cof_congr_of_strictMono hg hco]
  change ℵ₀ < cof (ℵ₁ : Cardinal).ord.ToType
  rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  exact aleph0_lt_aleph_one

/-- Closed points of countable cofinality above any countable ordinal. -/
theorem lim_closed (F : T → T) (x : T) :
    ∃ i, Lim i ∧ x < i ∧ ∀ t < i, ∃ u, t ≤ u ∧ F u < i := by
  choose b hb using fun t : T ↦ exists_gt (max t (F t))
  let f : ℕ → T := Nat.rec x (fun _ a ↦ b a)
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hb (f n))
  obtain ⟨i, hi⟩ := summit f (boundT f)
  refine ⟨i, limit_of_seq hf hi, hi.1 0, fun t ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := hi.2 t ht
  exact ⟨_, hn, ((le_max_right _ _).trans_lt (hb (f n))).trans (hi.1 (n+1))⟩

/-- Closed points of uncountable cofinality above any ordinal below ω₂. -/
theorem tall_closed (F : K → K) (x : K) :
    ∃ a, Tall a ∧ x < a ∧ ∀ t < a, ∃ u, t ≤ u ∧ F u < a := by
  obtain ⟨f, hf⟩ := recursion (α := T) (β := K)
    (fun _ g y ↦ x < y ∧ ∀ t, g t < y ∧ F (g t) < y) (by
    intro i g _
    have : Countable (Iio i) := (smallT i).mono Iio_subset_Iic_self
    obtain ⟨y, hy⟩ := boundK (fun t ↦ max (g t) (F (g t)))
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    obtain ⟨z, hz⟩ := exists_gt (max x y)
    exact ⟨z, (le_max_left _ _).trans_lt hz, fun t ↦ max_lt_iff.mp
      ((hy t).trans ((le_max_right _ _).trans_lt hz))⟩)
  have hs : StrictMono f := fun t i h ↦ ((hf i).2 ⟨t, h⟩).1
  obtain ⟨a, ha⟩ := summit f (boundK f InitialOrdinal.cardinality.le)
  refine ⟨a, tall_of_seq hs ha, ((hf (Classical.arbitrary T)).1).trans (ha.1 _),
    fun t ht ↦ ?_⟩
  obtain ⟨i, hi⟩ := ha.2 t ht
  obtain ⟨j, hj⟩ := exists_gt i
  exact ⟨_, hi, ((hf j).2 ⟨i, hj⟩).2.trans (ha.1 j)⟩

/-- A fixed injection of each initial segment into the countable ordinals. -/
def address (a : K) : Iio a ↪ T :=
  Classical.choice ((le_def _ _).mp ((mk_le_mk_of_subset Iio_subset_Iic_self).trans
    ((smallK a).trans_eq InitialOrdinal.cardinality.symm)))

/-- A tall point admits a strictly increasing cofinal ladder. -/
theorem tall_ladder {a : K} (ha : Tall a) :
    ∃ f : T → K, StrictMono f ∧ Summit f a := by
  have : Nonempty (Iio a) := cof_ne_zero_iff.mp (aleph0_pos.trans ha).ne'
  let e := address a
  let p := Function.invFun e
  obtain ⟨g, hg⟩ := recursion (α := T) (β := Iio a)
    (fun i g y ↦ p i < y ∧ ∀ t, g t < y) (by
    intro i g _
    have : Countable (Iio i) := (smallT i).mono Iio_subset_Iic_self
    obtain ⟨y, hy⟩ := bound g (mk_le_aleph0.trans_lt ha)
    obtain ⟨z, hz⟩ := bound (fun _ : Unit ↦ max y (p i)) (mk_le_aleph0.trans_lt ha)
    exact ⟨z, (le_max_right _ _).trans_lt (hz ()), fun t ↦
      (hy t).trans ((le_max_left _ _).trans_lt (hz ()))⟩)
  refine ⟨fun t ↦ (g t).val, fun i j h ↦ (hg j).2 ⟨i, h⟩, fun t ↦ (g t).property, ?_⟩
  intro x hx
  let y : Iio a := ⟨x, hx⟩
  refine ⟨e y, show y ≤ g (e y) from ?_⟩
  exact (Function.leftInverse_invFun e.injective y).symm.le.trans (hg _).1.le

/-- A nonzero countable limit admits a strictly increasing cofinal sequence. -/
theorem lim_ladder {i : T} (hi : Lim i) :
    ∃ f : ℕ → T, StrictMono f ∧ Summit f i := by
  obtain ⟨p, hp⟩ := ((smallT i).mono Iio_subset_Iic_self).exists_eq_range hi.1
  have hpi (n : ℕ) : p n < i := show p n ∈ Iio i from hp.symm ▸ mem_range_self n
  have hstep (t : Iio i) (n : ℕ) : ∃ u : Iio i, max t.val (p n) < u.val := by
    obtain ⟨u, hu, h⟩ := hi.2 _ (max_lt t.property (hpi n))
    exact ⟨⟨u, hu⟩, h⟩
  choose b hb using hstep
  let g : ℕ → Iio i := Nat.rec ⟨p 0, hpi 0⟩ (fun n t ↦ b t n)
  refine ⟨fun n ↦ (g n).val, strictMono_nat_of_lt_succ (fun n ↦
    (le_max_left _ _).trans_lt (hb (g n) n)), fun n ↦ (g n).property, ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ := show x ∈ range p from hp ▸ hx
  exact ⟨n+1, (le_max_right _ _).trans (hb (g n) n).le⟩

open scoped Classical in
/-- The cofinal ladder of a tall point. -/
def c (a : K) : T → K := if ha : Tall a then (tall_ladder ha).choose else fun _ ↦ a

open scoped Classical in
/-- A countable sequence cofinal in a nonzero limit. -/
def d (i : T) : ℕ → T := if hi : Lim i then (lim_ladder hi).choose else fun _ ↦ i

/-- Specification of the longer ladders. -/
theorem ladder {a : K} (ha : Tall a) : StrictMono (c a) ∧ Summit (c a) a := by
  simpa only [c, dite_eq_left ha] using (tall_ladder ha).choose_spec

/-- Specification of the shorter ladders. -/
theorem seq {i : T} (hi : Lim i) : StrictMono (d i) ∧ Summit (d i) i := by
  simpa only [d, dite_eq_left hi] using (lim_ladder hi).choose_spec

open scoped Classical in
/-- The endpoint of a row of prescribed data. -/
def row (a : K) (i : T) : K :=
  if ha : Tall a then (summit (fun t : Iio i ↦ c a t)
    ⟨c a i, fun t ↦ (ladder ha).1 t.property⟩).choose else a

/-- The row endpoint is determined by the preceding values. -/
theorem row_spec {a : K} (ha : Tall a) (i : T) :
    Summit (fun t : Iio i ↦ c a t) (row a i) := by
  simp only [row, dite_eq_left ha]
  exact Exists.choose_spec _

/-- A row endpoint is at most the corresponding ladder point. -/
theorem row_le {a : K} (ha : Tall a) (i : T) : row a i ≤ c a i :=
  (row_spec ha i).le fun t ↦ (ladder ha).1 t.property

/-- Every row endpoint is below the column. -/
theorem row_lt {a : K} (ha : Tall a) (i : T) : row a i < a :=
  (row_le ha i).trans_lt ((ladder ha).2.1 i)

/-- Row endpoints increase strictly. -/
theorem row_mono {a : K} (ha : Tall a) : StrictMono (row a) := fun i j h ↦
  (row_le ha i).trans_lt ((row_spec ha j).1 ⟨i, h⟩)

/-- Row endpoints are cofinal. -/
theorem row_summit {a : K} (ha : Tall a) : Summit (row a) a := by
  refine ⟨row_lt ha, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := (ladder ha).2.2 x hx
  obtain ⟨j, hj⟩ := exists_gt i
  exact ⟨j, hi.trans ((row_spec ha j).1 ⟨i, hj⟩).le⟩

/-- The locations at which data are prescribed. -/
def point (a : K) (i : T) (m : ℕ) : K := c a (d i m)

/-- The prescribed points approach their row endpoint from below. -/
theorem points {a : K} (ha : Tall a) {i : T} (hi : Lim i) :
    StrictMono (point a i) ∧ Summit (point a i) (row a i) := by
  refine ⟨(ladder ha).1.comp (seq hi).1,
    fun m ↦ (row_spec ha i).1 ⟨_, (seq hi).2.1 m⟩, fun x hx ↦ ?_⟩
  obtain ⟨t, ht⟩ := (row_spec ha i).2 x hx
  obtain ⟨m, hm⟩ := (seq hi).2.2 t t.property
  exact ⟨m, ht.trans ((ladder ha).1.monotone hm)⟩

end TopologyByExample.OpenProblems.CondensedTopology.Ladders
