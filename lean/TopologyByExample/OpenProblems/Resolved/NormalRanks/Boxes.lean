/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Intervals
import Mathlib.Tactic

/-!
# Finite modifications of a continuous scale

The points agree eventually with a unique scale function. Basic open sets
are boxes of clopen sets, subject to a single condition that all but finitely
many factors contain their greatest element. This supplies both a lower
bound on tails of neighbourhoods and finite products for testing the closure
of sets at limits of uncountable cofinality.

The use of scales and constraints on tails follows G. Fernandes, R. M. Mezabarba and
V. de Oliveira Rodrigues (arXiv:2612.22947), as in TBE-OP-0261. T. Eisworth and
M. Kojman (arXiv:2612.23229) use a similar topology, between the product and box
topologies, on the finite modifications of a scale.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Solutions.TbeOp0261

/-- A strictly increasing scale continuous at uncountable cofinalities. -/
structure Scale extends ScaleData where
  /-- Strict increase in the eventual order. -/
  strict : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n
  /-- The selected upper bound has uncountable cofinality on a tail. -/
  high : ∀ δ < lam.ord, High δ → ∀ᶠ n in atTop, High (f δ n)
  /-- Every strictly smaller function is eventually beaten before the limit. -/
  exactBound : ∀ δ < lam.ord, High δ → ∀ g : ℕ → Ordinal.{0},
    (∀ᶠ n in atTop, g n < f δ n) → ∃ α < δ, ∀ᶠ n in atTop, g n < f α n

namespace Scale

variable (s : Scale)

/-- The possible values at a coordinate. -/
abbrev Level (n : ℕ) := Step (s.κ n).ord

/-- The largest value at a coordinate. -/
def last (n : ℕ) : s.Level n := ⟨_, le_rfl⟩

theorem highLast (n : ℕ) : High (s.last n).val :=
  high_ord (s.κ_isRegular n) (s.aleph0_lt_κ n)

/-- A point of the scale with finitely many entries replaced. -/
structure Pt where
  /-- The sequence of coordinates including all replacements. -/
  seq : ∀ n, s.Level n
  /-- The original position on the scale. -/
  rank : Ordinal.{0}
  /-- The rank belongs to the indexing ordinal. -/
  lt : rank < s.lam.ord
  /-- The modification is finite. -/
  agrees : ∀ᶠ n in atTop, (seq n).val = s.f rank n

theorem Pt.below (x : s.Pt) : ∀ᶠ n in atTop, (x.seq n).val < (s.κ n).ord := by
  filter_upwards [x.agrees] with n hn
  rw [hn]
  exact s.f_lt _ x.lt _

theorem inject : Function.Injective (Pt.seq (s := s)) := by
  have h : ∀ x y : s.Pt, x.seq = y.seq → y.rank ≤ x.rank := by
    intro x y he
    by_contra! hn
    obtain ⟨n, ha, hb, hc⟩ := (x.agrees.and (y.agrees.and
      (s.strict _ _ hn y.lt))).exists
    rw [← ha, ← hb, he] at hc
    exact lt_irrefl _ hc
  intro x y he
  have hr := le_antisymm (h y x he.symm) (h x y he)
  cases x
  cases y
  congr

/-- The set given by one restriction on each coordinate. -/
def box (R : ∀ n, Set (s.Level n)) : Set s.Pt := {x | ∀ n, x.seq n ∈ R n}

/-- Admissible boxes contain the greatest point in almost every factor. -/
def Good (R : ∀ n, Set (s.Level n)) : Prop :=
  (∀ n, IsClopen (R n)) ∧ ∀ᶠ n in atTop, s.last n ∈ R n

instance : TopologicalSpace s.Pt where
  IsOpen U := ∀ x ∈ U, ∃ R, s.Good R ∧ x ∈ s.box R ∧ s.box R ⊆ U
  isOpen_univ _ _ := ⟨fun _ ↦ univ, ⟨fun _ ↦ isClopen_univ,
    Eventually.of_forall fun _ ↦ trivial⟩, fun _ ↦ trivial, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨R, hr, hxr, hR⟩ := hu x hx.1
    obtain ⟨T, ht, hxt, hT⟩ := hv x hx.2
    exact ⟨fun n ↦ R n ∩ T n, ⟨fun n ↦ (hr.1 n).inter (ht.1 n), hr.2.and ht.2⟩,
      fun n ↦ ⟨hxr n, hxt n⟩, fun _ hy ↦
        ⟨hR (fun n ↦ (hy n).1), hT (fun n ↦ (hy n).2)⟩⟩
  isOpen_sUnion A h x hx := by
    obtain ⟨U, hu, h'⟩ := mem_sUnion.mp hx
    obtain ⟨R, hr, hx, hR⟩ := h U hu x h'
    exact ⟨R, hr, hx, hR.trans (subset_sUnion_of_mem hu)⟩

theorem open_box {R} (h : s.Good R) : IsOpen (s.box R) :=
  fun _ hx ↦ ⟨R, h, hx, Subset.rfl⟩

theorem open_at (i : ℕ) {U : Set (s.Level i)} (h : IsClopen U) :
    IsOpen {x : s.Pt | x.seq i ∈ U} := by
  intro x hx
  let R : ∀ n, Set (s.Level n) := fun n ↦ if e : n = i then e.symm ▸ U else univ
  have he : R i = U := by simp [R]
  have hd : ∀ n, n ≠ i → R n = univ := fun n hn ↦ dite_eq_right hn
  refine ⟨R, ⟨?_, ?_⟩, ?_, fun y hy ↦ he ▸ hy i⟩
  · intro n
    by_cases hn : n = i
    · subst n; rwa [he]
    rw [hd n hn]
    exact isClopen_univ
  · filter_upwards [eventually_gt_atTop i] with n hn
    rw [hd n hn.ne']
    trivial
  intro n
  by_cases hn : n = i
  · subst n; rwa [he]
  rw [hd n hn]
  trivial

theorem continuous_coord (i : ℕ) : Continuous fun x : s.Pt ↦ x.seq i := by
  refine continuous_def.mpr fun U h x hx ↦ ?_
  obtain ⟨V, hv, hm, hs⟩ := PSpace.exists_isClopen_subset (h.mem_nhds hx)
  obtain ⟨R, hr, hx', hr'⟩ := s.open_at i hv x hm
  exact ⟨R, hr, hx', fun _ hy ↦ hs (hr' hy)⟩

theorem closed_box {R} (h : s.Good R) : IsClosed (s.box R) := by
  have he : s.box R = ⋂ n, {x : s.Pt | x.seq n ∈ R n} :=
    by ext; simp [box]
  rw [he]
  exact isClosed_iInter fun n ↦ (h.1 n).isClosed.preimage (s.continuous_coord n)

instance : RegularSpace s.Pt := by
  refine RegularSpace.of_lift'_closure_le fun x U hU ↦ ?_
  obtain ⟨V, hV, hv, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨R, hr, hx', hs⟩ := hv x hx
  refine mem_of_superset (mem_lift' ((s.open_box hr).mem_nhds hx')) ?_
  rw [(s.closed_box hr).closure_eq]
  exact hs.trans hV

instance : T1Space s.Pt where
  t1 x := by
    rw [show ({x} : Set s.Pt) = (fun x : s.Pt ↦ x.seq) ⁻¹' {x.seq} from
      Set.ext fun _ ↦ s.inject.eq_iff.symm]
    exact isClosed_singleton.preimage (continuous_pi s.continuous_coord)

/-- Finite initial segments of points of the space. -/
abbrev Front (m : ℕ) := ∀ i : Fin m, s.Level i

instance (m : ℕ) : LindelofSpace (s.Front m) := PSpace.lindelofSpace_pi

/-- Retain the first m coordinates. -/
def pre (m : ℕ) (x : s.Pt) : s.Front m := fun i ↦ x.seq i

theorem continuous_pre (m : ℕ) : Continuous (s.pre m) :=
  continuous_pi fun _ ↦ s.continuous_coord _

theorem mk_front (m : ℕ) : #(s.Front m) < Cardinal.lift.{1} (s.κ m) := by
  let e : s.Front m → ∀ i : Fin m, s.toScaleData.Coord i :=
    fun p i ↦ ⟨(p i).val, (p i).le⟩
  have hi : Function.Injective e := fun _ _ h ↦ funext fun i ↦
    Step.ext (congrArg Subtype.val (congrFun h i))
  obtain ⟨c, hc, hlt, hk⟩ :
      ∃ c, ℵ₀ ≤ c ∧ c < s.κ m ∧ ∀ i < m, s.κ i ≤ c := by
    cases m with
    | zero => exact ⟨_, le_rfl, s.aleph0_lt_κ _, by simp⟩
    | succ m =>
      exact ⟨_, (s.aleph0_lt_κ m).le, s.κ_strictMono m.lt_succ_self,
        fun _ h ↦ s.κ_strictMono.monotone (Nat.le_of_lt_succ h)⟩
  exact ((Cardinal.mk_le_of_injective hi).trans
    (s.toScaleData.mk_prefix_le m hc hk)).trans_lt (Cardinal.lift_lt.mpr hlt)

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
