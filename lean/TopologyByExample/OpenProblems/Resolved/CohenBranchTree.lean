/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchProduct

/-!
# Common prefixes and visible divergences

Distinct selected branches mark every node they share. At a fixed node,
all but at most one branch either pass through the node visibly or diverge
at a visible predecessor.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

variable {J X T : Type}

/-- A partial branch of countable length. -/
abbrev Stem (J : Type) := Σ i : OmegaOne, Iio i → J

/-- A predecessor of a stem. -/
def initial (t : Stem J) (j : Iio t.1) : Stem J :=
  ⟨j.val, fun k ↦ t.2 ⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩⟩

/-- Stems obtained by restricting branches. -/
def stem (v : X ≃ (OmegaOne → J)) (x : X) (i : OmegaOne) : Stem J :=
  ⟨i, fun j ↦ v x j.val⟩

variable (v : X ≃ (OmegaOne → J))

/-- Every stem extends to a branch. -/
theorem stem_onto [Nonempty J] (t : Stem J) : ∃ x i, stem v x i = t := by
  classical
  rcases t with ⟨i, s⟩
  refine ⟨v.symm (fun j ↦ if h : j < i then s ⟨j, h⟩ else Classical.arbitrary J), i, ?_⟩
  unfold stem
  rw [Equiv.apply_symm_apply]
  exact congrArg (Sigma.mk i) (funext fun j ↦ dite_eq_left j.property)

/-- A schedule for the paired trees of stems. -/
theorem scheduled [Nonempty J] (hx : #X ≤ 𝔠) : Nonempty (Schedule (stem v)) := by
  apply schedule hx (stem_onto v) (fun _ _ _ _ h ↦ congrArg Sigma.fst h)
  intro x y i j h hj
  refine congrArg (Sigma.mk j) (funext fun k ↦ ?_)
  exact congrFun (eq_of_heq (Sigma.mk.inj h).2 :
    (fun k : Iio i ↦ v x k.val) = fun k ↦ v y k.val) ⟨k.val, lt_trans k.property hj⟩

include v in
/-- The set of stems has size at most the continuum if the branch set does. -/
theorem stem_size [Nonempty J] (hx : #X ≤ 𝔠) : #(Stem J) ≤ 𝔠 := by
  have h : Surjective (fun p : X × OmegaOne ↦ stem v p.1 p.2) := by
    intro t
    obtain ⟨x, i, hi⟩ := stem_onto v t
    exact ⟨(x, i), hi⟩
  apply (mk_le_of_surjective h).trans
  rw [mk_prod, lift_id, lift_id]
  apply mul_le_of_le aleph0_le_continuum hx
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) ≤ 𝔠
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

/-- Common stems of two distinct branches. -/
def common (x y : X) : Set (Stem J) :=
  {t | x ≠ y ∧ ∃ i, stem v x i = t ∧ stem v y i = t}

/-- After the first differing level there are no common stems. -/
theorem common_small (x y : X) : (common v x y).Countable := by
  by_cases he : x = y
  · exact countable_empty.mono fun _ h ↦ (h.1 he).elim
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (v.injective.ne he)
  apply ((OmegaOne.countable_Iic j).image (stem v x)).mono
  rintro _ ⟨_, i, rfl, hi⟩
  refine ⟨i, mem_Iic.mpr (le_of_not_gt fun h ↦ hj ?_), rfl⟩
  exact congrFun (eq_of_heq (Sigma.mk.inj hi.symm).2 :
    (fun k : Iio i ↦ v x k.val) = fun k ↦ v y k.val) ⟨j, h⟩

/-- A raw observation at a stem on a branch. -/
def raw (inside : J → T → Prop) (x : X) (q : Stem J × T) : Prop :=
  stem v x q.1.1 = q.1 ∧ inside (v x q.1.1) q.2

/-- The tree of actual choices. -/
def tree (s : Schedule (stem v)) (inside : J → T → Prop) : Tree X (Stem J) T where
  cone t := range (initial t)
  mark := common v
  raw := raw v inside
  time := s.time
  line b x q r hq hr h := by
    have hl : q.1.1 < r.1.1 := by
      rw [← hq.1, ← hr.1] at h
      exact (show StrictMono (fun i ↦ s.time (b, stem v x i)) from
        fun _ _ hij ↦ s.earlier b x _ _ hij).lt_iff_lt.mp h
    obtain ⟨⟨i, u⟩, w⟩ := r
    have he : (fun k : Iio i ↦ v x k.val) = u := eq_of_heq (Sigma.mk.inj hr.1).2
    subst u
    exact ⟨⟨q.1.1, hl⟩, hq.1⟩
  short t := by
    have := (OmegaOne.countable_Iio t.1).to_subtype
    exact countable_range _
  few := common_small v

variable {v}

/-- Every strict predecessor is scheduled earlier in the same tree. -/
theorem earlier_initial [Nonempty J] (s : Schedule (stem v)) (b : Bool)
    (t : Stem J) (j : Iio t.1) : s.time (b, initial t j) < s.time (b, t) := by
  obtain ⟨x, i, rfl⟩ := stem_onto v t
  exact s.earlier b x j.val i j.property

/-- A first divergence already visible in the subtree. -/
def ExitAt (v : X ≃ (OmegaOne → J)) (K : Set (Stem J)) (x : X) (t : Stem J) : Prop :=
  ∃ j : Iio t.1, stem v x j.val = initial t j ∧ v x j.val ≠ t.2 j ∧ initial t j ∈ K

/-- A branch with a visible divergence misses the node. -/
theorem exit_off {K : Set (Stem J)} {x : X} {t : Stem J} (h : ExitAt v K x t) :
    stem v x t.1 ≠ t := by
  rcases t with ⟨i, u⟩
  obtain ⟨j, _, hne, _⟩ := h
  intro he
  exact hne (congrFun (eq_of_heq (Sigma.mk.inj he).2 :
    (fun k : Iio i ↦ v x k.val) = u) j)

private theorem no_exit {K : Set (Stem J)} {x : X} {t : Stem J} {i : OmegaOne}
    (h : ¬ ExitAt v K x t) (hK : ∀ j ≤ i, stem v x j ∈ K) :
    ∀ k : Iio t.1, k.val ≤ i → v x k.val = t.2 k := by
  intro k
  induction k using WellFoundedLT.induction with
  | ind k ih =>
    intro hk
    by_contra hn
    have he : stem v x k.val = initial t k := by
      refine congrArg (Sigma.mk k.val) (funext fun z ↦ ?_)
      exact ih ⟨z.val, lt_trans (mem_Iio.mp z.property) (mem_Iio.mp k.property)⟩ z.property
        (le_trans (mem_Iio.mp z.property).le hk)
    exact h ⟨k, he, hn, he ▸ hK _ hk⟩

/-- Apart from at most one branch, there is either a visible divergence or
a visible passage through the node itself. -/
theorem exceptional {Y : Set X} {K : Set (Stem J)} (hm : Marked (common v) Y K)
    (t : Stem J) :
    {x ∈ Y | ¬ (ExitAt v K x t ∨ (stem v x t.1 = t ∧ t ∈ K))}.Finite := by
  apply Set.Subsingleton.finite
  rintro x ⟨hx, ha⟩ y ⟨hy, hb⟩
  by_contra hn
  let A := {j | v x j ≠ v y j}
  have hA : A.Nonempty := Function.ne_iff.mp (v.injective.ne hn)
  let i := wellFounded_lt.min A hA
  have he (j : OmegaOne) (hj : j ≤ i) : stem v x j = stem v y j :=
    congrArg (Sigma.mk j) (funext fun k ↦ by_contra fun h ↦
      wellFounded_lt.not_lt_min A (show k.val ∈ A from h) (lt_of_lt_of_le k.property hj))
  have hk (j) (hj : j ≤ i) : stem v x j ∈ K := hm x hx y hy ⟨hn, j, rfl, (he j hj).symm⟩
  have h₁ := no_exit (v := v) (t := t) (fun h ↦ ha (Or.inl h)) hk
  have h₂ := no_exit (v := v) (t := t) (x := y) (K := K) (i := i) (fun h ↦ hb (Or.inl h))
    (fun j hj ↦ he j hj ▸ hk j hj)
  rcases lt_or_ge i t.1 with hi | hi
  · exact (show v x i ≠ v y i from wellFounded_lt.min_mem A hA)
      ((h₁ ⟨i, hi⟩ le_rfl).trans (h₂ ⟨i, hi⟩ le_rfl).symm)
  have hh : stem v x t.1 = t := congrArg (Sigma.mk t.1)
    (funext fun k ↦ h₁ k ((mem_Iio.mp k.property).le.trans hi))
  exact ha (Or.inr ⟨hh, hh ▸ hk _ hi⟩)

/-- Countably many places at which to record sufficient observations. -/
def locations (t : Stem J) : Set (Stem J) := insert t (range (initial t))

/-- There are countably many possible locations for observations at a node. -/
theorem locations_small (t : Stem J) : (locations t).Countable := by
  have := (OmegaOne.countable_Iio t.1).to_subtype
  exact (countable_range _).insert _

/-- Some node on every branch lies outside a given countable subtree. -/
theorem omitted (v : X ≃ (OmegaOne → J)) (x : X) {K : Set (Stem J)} (h : K.Countable) :
    ∃ i, stem v x i ∉ K := by
  by_contra! he
  apply not_countable (α := OmegaOne)
  apply countable_univ_iff.mp
  apply (h.image Sigma.fst).mono
  exact fun i _ ↦ ⟨_, he i, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CohenProducts
