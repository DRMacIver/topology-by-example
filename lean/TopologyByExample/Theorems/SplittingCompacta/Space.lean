/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The splitting principle and its compact space

The points of the space are the branches `x : ω₁ → 2`. For every node, that is, for every
restriction of a branch `x` to an ordinal `a < ω₁`, there is a real `real a x`. The other branches
are arranged around the node by their *level*, a natural number computed from their first
difference with `x`. The branches passing through the node are divided according to their value at
`a`, and every other branch joins one of the two sides: the real of the node, read at the level of
the branch, says which. All these divisions together generate a compact Hausdorff topology.

The *splitting principle* says that the reals can be chosen such that each countable set of
branches, restricted to a countable ordinal `δ`, has its infinite sets of levels split at all but
countably many nodes of length at least `δ`, and such that for a sequence of `ω₁` branches there
are, on a stationary set of `δ`, no exceptions at all.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics

/-- The points of the space are the binary sequences of length `ω₁`. -/
@[expose] def Branch : Type := OmegaOne → Bool

/-- Two branches have the same restriction to `a`. -/
@[expose] def AgreeBelow (x y : Branch) (a : OmegaOne) : Prop := ∀ b < a, x b = y b

/-- The first place where the two branches differ is `d`. -/
@[expose] def IsDiff (x y : Branch) (d : OmegaOne) : Prop := AgreeBelow x y d ∧ x d ≠ y d

/-- An assignment of a real to every node, with a numbering of each countable ordinal. -/
structure System where
  /-- The number of `b` in the numbering of the ordinals below `a`. -/
  index : OmegaOne → OmegaOne → ℕ
  /-- Different ordinals below `a` have different numbers. -/
  index_injOn : ∀ a, InjOn (index a) (Iio a)
  /-- The real of the restriction of a branch to an ordinal. -/
  real : OmegaOne → Branch → ℕ → Bool
  /-- The real depends only on the restriction. -/
  real_congr : ∀ {a x y}, AgreeBelow x y a → real a x = real a y

theorem AgreeBelow.refl (x : Branch) (a : OmegaOne) : AgreeBelow x x a := fun _ _ ↦ rfl

theorem AgreeBelow.symm {x y : Branch} {a : OmegaOne} (h : AgreeBelow x y a) :
    AgreeBelow y x a := fun b hb ↦ (h b hb).symm

theorem AgreeBelow.trans {x y z : Branch} {a : OmegaOne} (h : AgreeBelow x y a)
    (h' : AgreeBelow y z a) : AgreeBelow x z a := fun b hb ↦ (h b hb).trans (h' b hb)

theorem AgreeBelow.mono {x y : Branch} {a b : OmegaOne} (h : AgreeBelow x y a) (hb : b ≤ a) :
    AgreeBelow x y b := fun c hc ↦ h c (hc.trans_le hb)

theorem IsDiff.symm {x y : Branch} {d : OmegaOne} (h : IsDiff x y d) : IsDiff y x d :=
  ⟨h.1.symm, h.2.symm⟩

theorem IsDiff.unique {x y : Branch} {d e : OmegaOne} (h : IsDiff x y d) (h' : IsDiff x y e) :
    d = e := by
  rcases lt_trichotomy d e with hl | hl | hl
  · exact (h.2 (h'.1 d hl)).elim
  · exact hl
  · exact (h'.2 (h.1 e hl)).elim

theorem exists_isDiff_of_ne {x y : Branch} {b : OmegaOne} (h : x b ≠ y b) :
    ∃ d ≤ b, IsDiff x y d := by
  have hw := wellFounded_lt (α := OmegaOne)
  have hne : {c | x c ≠ y c}.Nonempty := ⟨b, h⟩
  exact ⟨hw.min _ hne, not_lt.mp (hw.not_lt_min _ h),
    fun c hc ↦ not_not.mp fun hcne ↦ hw.not_lt_min _ hcne hc, hw.min_mem _ hne⟩

theorem not_agreeBelow_iff {x y : Branch} {a : OmegaOne} :
    ¬ AgreeBelow x y a ↔ ∃ d < a, IsDiff x y d := by
  refine ⟨fun h ↦ ?_, fun ⟨d, hd, h⟩ ha ↦ h.2 (ha d hd)⟩
  simp only [AgreeBelow, not_forall] at h
  obtain ⟨b, hb, hne⟩ := h
  obtain ⟨d, hd, h⟩ := exists_isDiff_of_ne hne
  exact ⟨d, hd.trans_lt hb, h⟩

theorem IsDiff.congr {x y z : Branch} {d a : OmegaOne} (h : IsDiff x z d) (hd : d < a)
    (hxy : AgreeBelow x y a) : IsDiff y z d :=
  ⟨(hxy.mono hd.le).symm.trans h.1, hxy d hd ▸ h.2⟩

theorem countable_Iio (a : OmegaOne) : (Iio a).Countable :=
  countable_coe_iff.mp inferInstance

theorem exists_forall_lt {A : Set OmegaOne} (hA : A.Countable) : ∃ b, ∀ a ∈ A, a < b :=
  exists_bound_of_countable hA

theorem exists_gt' (a : OmegaOne) : ∃ b, a < b :=
  let ⟨b, hb⟩ := exists_forall_lt (countable_singleton a)
  ⟨b, hb a rfl⟩

/-- Different branches have different restrictions to some countable ordinal. -/
theorem exists_forall_not_agreeBelow (x y : Branch) : ∃ e, x ≠ y → ¬ AgreeBelow x y e := by
  by_cases h : x = y
  · obtain ⟨e, -⟩ := exists_forall_lt countable_empty
    exact ⟨e, fun hne ↦ (hne h).elim⟩
  obtain ⟨b, hb⟩ := Function.ne_iff.mp h
  obtain ⟨c, hc⟩ := exists_gt' b
  exact ⟨c, fun _ h ↦ hb (h b hc)⟩

namespace System

variable (S : System)

/-- The level at which a branch which first differs from `x` at `d` leaves the numbered
neighbourhoods of the restriction of `x` to `a`. -/
def level (x : Branch) (a d : OmegaOne) : ℕ :=
  sInf {n | ∃ b, ∃ _ : b < a, S.index a b = n ∧
    (b = d ∨ d < b ∧ S.real b x (level x b d) ≠ x b)}
termination_by a

theorem level_def (x : Branch) (a d : OmegaOne) : S.level x a d = sInf {n | ∃ b < a,
    S.index a b = n ∧ (b = d ∨ d < b ∧ S.real b x (S.level x b d) ≠ x b)} := by
  rw [level]
  simp only [exists_prop]

/-- The side of a point at the restriction of `s` to `a`. -/
def side (s : Branch) (a : OmegaOne) (y : Branch) : Bool :=
  open Classical in if h : ∃ d < a, IsDiff s y d then S.real a s (S.level s a h.choose) else y a

variable {S} {s x y z : Branch} {a b d : OmegaOne}

theorem side_of_agree (h : AgreeBelow s y a) : S.side s a y = y a :=
  dite_eq_right fun h' ↦ not_agreeBelow_iff.mpr h' h

theorem side_of_isDiff (h : IsDiff s y d) (hd : d < a) :
    S.side s a y = S.real a s (S.level s a d) := by
  have h' : ∃ d < a, IsDiff s y d := ⟨d, hd, h⟩
  rw [side, dite_eq_left h', h'.choose_spec.2.unique h]

theorem side_self (s : Branch) (a : OmegaOne) : S.side s a s = s a :=
  side_of_agree (.refl _ _)

theorem level_congr (hxy : AgreeBelow x y a) : S.level x a d = S.level y a d := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [level_def, level_def]
    congr 1
    ext n
    refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦ or_congr_right
      (and_congr_right fun _ ↦ ?_)
    rw [ih b hb (hxy.mono hb.le), hxy b hb, S.real_congr (hxy.mono hb.le)]

theorem side_congr_left (h : AgreeBelow s x a) (y : Branch) : S.side s a y = S.side x a y := by
  by_cases hy : AgreeBelow s y a
  · rw [side_of_agree hy, side_of_agree (h.symm.trans hy)]
  · obtain ⟨d, hd, hdy⟩ := not_agreeBelow_iff.mp hy
    rw [side_of_isDiff hdy hd, side_of_isDiff (hdy.congr hd h) hd, level_congr h, S.real_congr h]

/-- The side of a point at a node of length `b` depends only on its values up to `b`. -/
theorem side_congr_right (h : AgreeBelow y z a) (hb : b < a) : S.side s b y = S.side s b z := by
  by_cases hy : AgreeBelow s y b
  · rw [side_of_agree hy, side_of_agree (hy.trans (h.mono hb.le)), h b hb]
  · obtain ⟨d, hd, hdy⟩ := not_agreeBelow_iff.mp hy
    rw [side_of_isDiff hdy hd, side_of_isDiff (hdy.symm.congr (hd.trans hb) h).symm hd]

/-- The level of a point is the least number of a node below which separates it. -/
theorem level_eq (h : IsDiff s y d) :
    S.level s a d = sInf {n | ∃ b < a, S.index a b = n ∧ S.side s b y ≠ s b} := by
  rw [level_def]
  congr 1
  ext n
  refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦ ?_
  rcases lt_trichotomy b d with hbd | rfl | hdb
  · rw [side_of_agree (h.1.mono hbd.le), h.1 b hbd]
    simp [hbd.ne, hbd.not_gt]
  · rw [side_of_agree h.1]
    simp [h.2.symm]
  · rw [side_of_isDiff h hdb]
    simp [hdb, hdb.ne']

theorem side_ne_of_isDiff (h : IsDiff s y d) : S.side s d y ≠ s d := by
  rw [side_of_agree h.1]
  exact h.2.symm

/-- A point of small level is separated by a node with this number. -/
theorem exists_index_eq_level (h : IsDiff s y d) (hd : d < a) :
    ∃ b < a, S.index a b = S.level s a d ∧ S.side s b y ≠ s b := by
  rw [level_eq h]
  exact Nat.sInf_mem (s := {n | ∃ b < a, S.index a b = n ∧ S.side s b y ≠ s b})
    ⟨_, d, hd, rfl, side_ne_of_isDiff h⟩

/-- A node whose number is less than the level does not separate the point. -/
theorem side_eq_of_index_lt (h : IsDiff s y d) (hb : b < a) (hi : S.index a b < S.level s a d) :
    S.side s b y = s b := by
  by_contra hne
  rw [level_eq h] at hi
  exact (Nat.sInf_le (s := {n | ∃ b < a, S.index a b = n ∧ S.side s b y ≠ s b})
    ⟨b, hb, rfl, hne⟩).not_gt hi

/-- The nodes with a number at most `n`. -/
theorem finite_index_le (S : System) (a : OmegaOne) (n : ℕ) :
    {b | b < a ∧ S.index a b ≤ n}.Finite :=
  Finite.of_finite_image ((finite_Iic n).subset (by rintro _ ⟨b, hb, rfl⟩; exact hb.2))
    ((S.index_injOn a).mono fun _ hb ↦ hb.1)

/-! ### The topology -/

/-- The branches with the topology generated by the sides. -/
@[nolint unusedArguments, expose]
def Space (_ : System) : Type := Branch

/-- All sides of a point. -/
def sides (y : S.Space) : OmegaOne × Branch → Bool := fun p ↦ S.side p.2 p.1 y

instance : TopologicalSpace S.Space := .induced sides inferInstance

/-- The points on the side of `y` at the restriction of `y` to `b`. -/
@[expose] def nb (S : System) (y : Branch) (b : OmegaOne) : Set S.Space := {z | S.side y b z = y b}

theorem mem_nb {z : S.Space} : z ∈ nb S y b ↔ S.side y b z = y b := Iff.rfl

theorem mem_nb_of_agree {z : S.Space} (h : AgreeBelow y z a) (hb : b < a) : z ∈ nb S y b := by
  rw [mem_nb, side_of_agree (h.mono hb.le), h b hb]

theorem isClopen_side (s : Branch) (a : OmegaOne) (v : Bool) :
    IsClopen {z : S.Space | S.side s a z = v} :=
  (isClopen_discrete {v}).preimage
    ((continuous_apply (a, s)).comp (continuous_induced_dom (f := sides (S := S))))

theorem isClopen_nb (y : Branch) (b : OmegaOne) : IsClopen (nb S y b) := isClopen_side _ _ _

theorem nb_mem_nhds (y : S.Space) (b : OmegaOne) : nb S y b ∈ 𝓝 y :=
  (isClopen_nb y b).isOpen.mem_nhds (side_self y b)

/-- Agreement on a finite list of sides determines the level. -/
theorem exists_diff_level_eq {z : Branch} (hsy : IsDiff s y d) (hd : d < a)
    (hz : ∀ b ∈ {b | b < a ∧ S.index a b ≤ S.level s a d},
      S.side s b z = S.side s b y) :
    ∃ e < a, IsDiff s z e ∧ S.level s a e = S.level s a d := by
  obtain ⟨b, hb, hi, hne⟩ := exists_index_eq_level (S := S) hsy hd
  have hbz : S.side s b z ≠ s b := (hz b ⟨hb, hi.le⟩).trans_ne hne
  have hsz : ¬ AgreeBelow s z a := fun h ↦ hbz (by
    rw [side_of_agree (h.mono hb.le), h b hb])
  obtain ⟨e, he, hsz⟩ := not_agreeBelow_iff.mp hsz
  refine ⟨e, he, hsz, le_antisymm
    (not_lt.mp fun hlt ↦ hbz (side_eq_of_index_lt hsz hb (hi.trans_lt hlt)))
    (not_lt.mp fun hlt ↦ ?_)⟩
  obtain ⟨c, hc, hci, hcne⟩ := exists_index_eq_level (S := S) hsz he
  exact hcne ((hz c ⟨hc, hci.trans_le hlt.le⟩).trans
    (side_eq_of_index_lt hsy hc (hci.trans_lt hlt)))

/-- Convergence on the sides centred at a point through height `a` suffices for all sides
at that height. -/
theorem eventually_side_of_nb {F : Filter S.Space} {y : S.Space}
    (hF : ∀ b ≤ a, nb S y b ∈ F) (s : Branch) : ∀ᶠ z in F, S.side s a z = S.side s a y := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases hs : AgreeBelow s y a
    · filter_upwards [hF a le_rfl] with z hz
      exact (side_congr_left hs z).trans
        ((mem_nb.mp hz).trans ((side_self y a).symm.trans (side_congr_left hs y).symm))
    · obtain ⟨d, hd, hsy⟩ := not_agreeBelow_iff.mp hs
      have hall : ∀ᶠ z in F, ∀ b ∈ {b | b < a ∧ S.index a b ≤ S.level s a d},
          S.side s b z = S.side s b y :=
        (eventually_all_finite (finite_index_le S a _)).mpr fun b hb ↦
          ih b hb.1 fun c hc ↦ hF c (hc.trans hb.1.le)
      filter_upwards [hall] with z hz
      obtain ⟨e, he, hsz, h⟩ := exists_diff_level_eq hsy hd hz
      change S.side s a z = S.side s a y
      rw [side_of_isDiff hsz he, side_of_isDiff hsy hd, h]

/-- The sides at the restrictions of a point determine its neighbourhoods. -/
theorem le_nhds_of_nb {F : Filter S.Space} {y : S.Space} (hF : ∀ b, nb S y b ∈ F) :
    F ≤ 𝓝 y := by
  rw [nhds_induced, ← tendsto_iff_comap, tendsto_pi_nhds]
  intro p
  rw [nhds_discrete, tendsto_pure]
  exact eventually_side_of_nb (a := p.1) (fun b _ ↦ hF b) p.2

/-- Every neighbourhood of a point contains all points on its side at finitely many of its
restrictions. -/
theorem exists_finset_of_mem_nhds {y : S.Space} {U : Set S.Space} (hU : U ∈ 𝓝 y) :
    ∃ t : Finset OmegaOne, ∀ z : S.Space, (∀ b ∈ t, z ∈ nb S y b) → z ∈ U := by
  have h := le_nhds_of_nb (S := S) (y := y) (F := ⨅ b, 𝓟 (nb S y b))
    (fun b ↦ mem_iInf_of_mem b (mem_principal_self _)) hU
  obtain ⟨t, ht, h⟩ := (hasBasis_iInf_principal_finite _).mem_iff.mp h
  exact ⟨ht.toFinset, fun z hz ↦ h (mem_iInter₂.mpr fun b hb ↦ hz b (ht.mem_toFinset.mpr hb))⟩

theorem injective_sides : Function.Injective (sides (S := S)) := by
  intro x y h
  by_contra hne
  obtain ⟨b, hb⟩ := Function.ne_iff.mp hne
  obtain ⟨d, -, hd⟩ := exists_isDiff_of_ne hb
  have := congrFun h (d, x)
  exact side_ne_of_isDiff (S := S) hd (this.symm.trans (side_self x d))

instance t2Space : T2Space S.Space :=
  .of_injective_continuous injective_sides continuous_induced_dom

instance compactSpace : CompactSpace S.Space := by
  classical
  refine ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun F _ ↦ ?_⟩
  let step (a : OmegaOne) (r : ∀ b, b < a → Bool) : Bool :=
    decide ({z : S.Space | S.side (fun b ↦ if h : b < a then r b h else false) a z = true} ∈ F)
  let y : Branch := wellFounded_lt.fix step
  refine ⟨y, mem_univ _, le_nhds_of_nb fun a ↦ ?_⟩
  let s : Branch := fun b ↦ if b < a then y b else false
  have hs : AgreeBelow s y a := fun b hb ↦ by simp only [s, hb, ite_true]
  have hy : y a = decide ({z : S.Space | S.side s a z = true} ∈ F) :=
    wellFounded_lt.fix_eq step a
  have he : {z : S.Space | S.side s a z = true} = {z | S.side y a z = true} :=
    Set.ext fun z ↦ Eq.congr_left (side_congr_left hs z)
  rw [he] at hy
  by_cases h : {z : S.Space | S.side y a z = true} ∈ F
  · have ha : y a = true := hy.trans (decide_eq_true h)
    change {z : S.Space | S.side y a z = y a} ∈ F
    rwa [ha]
  · have ha : y a = false := hy.trans (decide_eq_false h)
    change {z : S.Space | S.side y a z = y a} ∈ F
    rw [ha]
    refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr h) fun z hz ↦ ?_
    simpa using hz

end System

/-! ### The principle -/

/-- The real takes both values infinitely often on the set. -/
@[expose] def Splits (N : Set ℕ) (r : ℕ → Bool) : Prop := ∀ v, {n ∈ N | r n = v}.Infinite

namespace System

variable (S : System)

/-- The levels, at the restriction of `x` to `a`, of the members of `Y` which differ from `x`
below `δ`. -/
@[expose] def levels (Y : Set Branch) (δ : OmegaOne) (x : Branch) (a : OmegaOne) : Set ℕ :=
  {n | ∃ y ∈ Y, ∃ d < δ, IsDiff x y d ∧ S.level x a d = n}

/-- If the set of levels is infinite, the real of the node splits it. -/
@[expose] def GoodAt (Y : Set Branch) (δ : OmegaOne) (x : Branch) (a : OmegaOne) : Prop :=
  (S.levels Y δ x a).Infinite → Splits (S.levels Y δ x a) (S.real a x)

/-- The reals split the sets of levels of countable sets of branches. -/
structure IsSplitting : Prop where
  /-- For a countable set there are only countably many exceptional nodes. -/
  countable : ∀ Y : Set Branch, Y.Countable → ∀ δ, ∃ E : Set (OmegaOne × Branch), E.Countable ∧
    ∀ a, δ ≤ a → ∀ x, (∀ p ∈ E, p.1 = a → ¬ AgreeBelow p.2 x a) → S.GoodAt Y δ x a
  /-- For a sequence of branches there are stationarily many `δ` without exceptional nodes. -/
  stationary : ∀ (y : OmegaOne → Branch) (f : OmegaOne → OmegaOne), ∃ δ, (Iio δ).Nonempty ∧
    (∀ ξ < δ, f ξ < δ) ∧ ∀ a, δ ≤ a → ∀ x, S.GoodAt (y '' Iio δ) δ x a

end System

/-- **The splitting principle.** -/
@[expose] def SplittingPrinciple : Prop := ∃ S : System, S.IsSplitting

end TopologyByExample.SplittingCompacta
