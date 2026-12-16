/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Lattice
public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer038

/-!
# `VaughtConjecture.Layer042`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FullRowLifting
section _Consolidated_001

/-! # Grade-one lifting as a single full-row witness problem

At an inhabited grade-one target, availability gives a full-index controller
dominating every value of any respecting labelling. Its locality, normalized
to an exact bounded witness, represents the entire labelling as a scalar image
of that controller's row. No index injectivity or tower presentation is used.

For consistent rows and a lawful ambient, a positive-cap lift is therefore
equivalent to one full-row witness satisfying the literal protected reads and
ALL target-occurrence cap equations. These equations supply the bottom-pattern
test needed to repair composition; faithful transformations are not assumed
transitive. At bottom cap the source-block test is retained explicitly.

This is an exact reduction, not a producer of a controller or a witness. It
does not identify mixed-grade labellings with one dominating controller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- A cell at the actual target index, not merely somewhere below it. -/
def Controller (D : CellScheme A) (BJ : Finset ι × ℕ) :=
  {c : Cell D // D.cell c = BJ}

namespace Controller

/-- The same controller as an occurrence in the target lower domain. -/
def here (c : Controller D BJ) : D.below BJ :=
  ⟨c.1, by rw [c.2]; exact GradedLe.refl _⟩

/-- Literal row transport to its propositionally equal target domain. -/
def row (c : Controller D BJ) (sem : Semantics D) (d : D.below BJ) : ExtOrd :=
  sem.E c.1 ⟨d.1, by rw [c.2]; exact d.2⟩

theorem row_respects (c : Controller D BJ) (hc : sem.IsConsistent) :
    RespectsSemanticsBelow sem BJ (c.row sem) := by
  rcases c with ⟨c, rfl⟩
  exact hc c

theorem grade_here (c : Controller D BJ) : D.grade c.here.1 = BJ.2 :=
  congrArg Prod.snd c.2

/-- A dominating full controller gives exact readback on every occurrence,
including all other controllers, with a globally bounded faithful witness. -/
theorem represents {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (c : Controller D BJ)
    (hdom : ∀ d, q d ≤ q c.here) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop BJ.2) τ ∧
      (∀ x, τ x ≤ q c.here) ∧ (∀ d, τ (c.row sem d) = q d) := by
  let pc : D.below (D.cell c.1) → ExtOrd :=
    fun d => q (CellScheme.below.incl c.here d)
  let self : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hv : SelfVis (D.grade self.1) (pc self) := (hq.orderly c.here).symm
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) hv (hq.locality c.here)
  refine ⟨τ, ?_, hb, ?_⟩
  · have hg : D.grade self.1 = BJ.2 := c.grade_here
    change Witness (gTop (D.grade self.1)) τ at hτ
    rwa [hg] at hτ
  · intro d
    let e : D.below (D.cell c.1) := ⟨d.1, by rw [c.2]; exact d.2⟩
    have he := hr e
    change τ (c.row sem d) = min (q d) (q c.here) at he
    exact he.trans (min_eq_left (hdom d))

end Controller

/-- All cells of a grade-one lower domain have grade one. -/
theorem grade_eq_one (hgrade : BJ.2 = 1) (d : D.below BJ) : D.grade d.1 = 1 :=
  le_antisymm (hgrade ▸ d.2.2) (D.grade_pos d.1)

/-- Availability at a maximum of the WHOLE target supplies one dominating
full controller. Neither uniqueness of indices nor a chosen branch is needed. -/
theorem exists_dominating_controller (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    ∃ c : Controller D BJ, ∀ d, q d ≤ q c.here := by
  have : Nonempty (D.below BJ) := ⟨c₀.here⟩
  obtain ⟨dmax, hmax⟩ := Finite.exists_max q
  obtain ⟨c, hc, hle⟩ := hq.availability dmax c₀.here
    (by change D.scope dmax.1 ⊆ (D.cell c₀.1).1; rw [c₀.2]; exact dmax.2.1)
    ((grade_eq_one hgrade dmax).trans (grade_eq_one hgrade c₀.here).symm)
  refine ⟨⟨c.1, hc.trans c₀.2⟩, fun d => ?_⟩
  exact (hmax d).trans hle

/-- The single-row normal form of any lawful grade-one labelling. -/
theorem exists_full_row_representation (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop BJ.2) τ ∧ (∀ x, τ x ≤ q c.here) ∧
      (∀ d, τ (c.row sem d) = q d) := by
  obtain ⟨c, hc⟩ := exists_dominating_controller hgrade c₀ hq
  obtain ⟨τ, hτ, hb, hr⟩ := c.represents hq hc
  exact ⟨c, τ, hτ, hb, hr⟩

/-- Literal protected values and cap agreement at EVERY target occurrence.
An arbitrary protected map is allowed; it need not be an entire face. -/
def Boundary {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) (r : D.below BJ → ExtOrd) : Prop :=
  (∀ d, min (r d) γ = min (q d) γ) ∧ ∀ x, r (embed x) = p x

/-- The literal lift problem on the target lower domain. -/
def HasLift {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ r, RespectsSemanticsBelow sem BJ r ∧ Boundary embed p q γ r

/-- A scalar witness query, retaining actual source occurrences and all caps.
No respect or extension-existence field is hidden in this predicate. -/
def RowQuery {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
    Witness (gTop BJ.2) τ ∧ Boundary embed p q γ (fun d => τ (c.row sem d))

/-- Necessary without consistency, ambient lawfulness, or positive cap. -/
theorem rowQuery_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (h : HasLift (sem := sem) embed p q γ) : RowQuery (sem := sem) embed p q γ := by
  obtain ⟨r, hr, hb⟩ := h
  obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
  exact ⟨c, τ, hτ, (funext he).symm ▸ hb⟩

/-- At a positive cap, boundary agreement supplies the source-block bottom
condition at every nested controller. All localities and availability follow. -/
theorem lift_of_rowQuery (hc : sem.IsConsistent)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥)
    (h : RowQuery (sem := sem) embed p q γ) : HasLift (sem := sem) embed p q γ := by
  obtain ⟨c, τ, hτ, hcap, hread⟩ := h
  refine ⟨fun d => τ (c.row sem d), ?_, hcap, hread⟩
  exact map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) (boundedMap_of_witness hτ) hγ hcap

/-- Exact positive-cap lifting criterion for arbitrary consistent schemes at
inhabited grade-one targets. No stronger visibility of the external cap is used. -/
theorem lift_iff_rowQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔ RowQuery (sem := sem) embed p q γ :=
  ⟨rowQuery_of_lift hgrade c₀, lift_of_rowQuery hc hq hγ⟩

/-- At any cap, including bottom, the additional source-block test is exact.
The test uses all actual nested source rows, not just the selected full row. -/
theorem lift_iff_rowQuery_with_blocks (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd} :
    HasLift (sem := sem) embed p q γ ↔
    ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop BJ.2) τ ∧
      Boundary embed p q γ (fun d => τ (c.row sem d)) ∧
      RowBlockBottom sem BJ (fun d => τ (c.row sem d)) := by
  constructor
  · rintro ⟨r, hr, hb⟩
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    refine ⟨c, τ, hτ, (funext he).symm ▸ hb, ?_⟩
    exact (funext he).symm ▸ rowBlockBottom_of_respects hr
  · rintro ⟨c, τ, hτ, hb, hblocks⟩
    exact ⟨fun d => τ (c.row sem d),
      (map_respects_iff_rowBlockBottom (c.row_respects hc) (fun d => d.2.2)
        (boundedMap_of_witness hτ)).mpr hblocks, hb⟩

/-- If every nested row is source-short at its own controller grade, composition
can be repaired structurally. Then the single-row query is exact even at bottom
cap, without an ambient-lawfulness hypothesis. This is stronger than codedness. -/
theorem lift_iff_rowQuery_of_short (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ)
    (hshort : ∀ c : D.below BJ, ∀ d : D.below (D.cell c.1),
      Short (D.grade c.1) (sem.E c.1 d))
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd} :
    HasLift (sem := sem) embed p q γ ↔ RowQuery (sem := sem) embed p q γ := by
  refine ⟨rowQuery_of_lift hgrade c₀, ?_⟩
  rintro ⟨c, τ, hτ, hb⟩
  exact ⟨fun d => τ (c.row sem d),
    map_respects_of_short (c.row_respects hc) (fun d => d.2.2) hshort hτ, hb⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FullRowCoverage
section _Consolidated_002

/-! # Whole-face coverage and the ambient's inactive occurrences

The tower-independent acceptance theorem keeps the actual dominating controller
label and every protected occurrence. The stronger row query also pins every
ambient occurrence below the external cap, including those outside the face.
Its cap equations are exactly literal reads at inactive occurrences and lower
bounds at active ones. A source-order obstruction between these occurrences
rejects a whole row query, not just a proposed off-row interpolation formula.

None of the source-order filters below is advertised as sufficient.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Generic whole-face acceptance, with the actual self-visible controller cap.
In fact the same controller represents the entire target, not just the face.
The protected set need not be a face and the ambient need not be assumed lawful. -/
theorem active_coverage_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd} (hreaches : ∃ x, γ ≤ p x)
    (h : HasLift (sem := sem) embed p q γ) :
    ∃ c : Controller D BJ, γ ≤ q c.here ∧
      ∃ κ : ExtOrd, SelfVis BJ.2 κ ∧ (∀ x, p x ≤ κ) ∧
        ∃ τ : ExtOrd → ExtOrd, Witness (gTop BJ.2) τ ∧
          (∀ t, τ t ≤ κ) ∧ τ (c.row sem c.here) = κ ∧
          Boundary embed p q γ (fun d => τ (c.row sem d)) ∧
          TransformsTo (fun x => D.grade (embed x).1) (fun x => c.row sem (embed x)) p := by
  obtain ⟨r, hr, hcap, hread⟩ := h
  obtain ⟨c, τ, hτ, hb, he⟩ := exists_full_row_representation hgrade c₀ hr
  have hdom : ∀ x, p x ≤ r c.here := fun x =>
    (hread x).symm ▸ ((he (embed x)) ▸ hb (c.row sem (embed x)))
  have hact : γ ≤ q c.here := by
    obtain ⟨x, hx⟩ := hreaches
    have hh := hcap c.here
    rw [min_eq_right (hx.trans (hdom x))] at hh
    exact min_eq_right_iff.mp hh.symm
  refine ⟨c, hact, r c.here, ?_, hdom, τ, hτ, hb, he c.here, ?_, ?_⟩
  · have hv : SelfVis (D.grade c.here.1) (r c.here) := (hr.orderly c.here).symm
    rw [c.grade_here] at hv
    exact hv
  · exact (funext he).symm ▸ And.intro hcap hread
  · apply hτ.transformsTo
    intro x
    have hg : D.grade (embed x).1 ≤ BJ.2 := (embed x).2.2
    rw [gTop_of_le hg, min_top_right, he, hread]

section Scalar

variable {α : Type*} [LinearOrder α]

/-- Cap agreement is literal below the cap and only a lower bound at or above it. -/
theorem cap_eq_iff_profile (r q γ : α) :
    min r γ = min q γ ↔ (q < γ → r = q) ∧ (γ ≤ q → γ ≤ r) := by
  constructor
  · intro h
    constructor
    · intro hq
      have hr : r < γ := by
        by_contra hn
        rw [min_eq_right (not_lt.mp hn), min_eq_left hq.le] at h
        exact (ne_of_lt hq) h.symm
      simpa only [min_eq_left hr.le, min_eq_left hq.le] using h
    · intro hq
      rw [min_eq_right hq] at h
      exact min_eq_right_iff.mp h
  · rintro ⟨hlo, hhi⟩
    rcases lt_or_ge q γ with h | h
    · rw [hlo h]
    · rw [min_eq_right (hhi h), min_eq_right h]

end Scalar

/-- Every cap equation can be expanded without changing the query. Protected
reads remain literal even where the prescription exceeds the cap. -/
theorem boundary_iff_profile {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) (r : D.below BJ → ExtOrd) :
    Boundary embed p q γ r ↔
      (∀ d, q d < γ → r d = q d) ∧ (∀ d, γ ≤ q d → γ ≤ r d) ∧
        ∀ x, r (embed x) = p x := by
  constructor
  · rintro ⟨hc, hp⟩
    exact ⟨fun d => ((cap_eq_iff_profile _ _ _).mp (hc d)).1,
      fun d => ((cap_eq_iff_profile _ _ _).mp (hc d)).2, hp⟩
  · rintro ⟨hlo, hhi, hp⟩
    exact ⟨fun d => (cap_eq_iff_profile _ _ _).mpr ⟨hlo d, hhi d⟩, hp⟩

/-- Any pinned inactive occurrence must be strictly before a protected occurrence
at or above the cap in the chosen row's source order. The occurrence may lie
outside the face, and no comparison of graded indices substitutes for this test. -/
theorem source_lt_of_inactive_boundary {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    {c : Controller D BJ} {τ : ExtOrd → ExtOrd} (hτ : Monotone τ)
    (hb : Boundary embed p q γ (fun d => τ (c.row sem d)))
    {d : D.below BJ} {x : X} (hd : q d < γ) (hx : γ ≤ p x) :
    c.row sem d < c.row sem (embed x) := by
  have hfixed := ((boundary_iff_profile embed p q γ _).mp hb).1 d hd
  apply lt_of_not_ge
  intro hrev
  have hh := hτ hrev
  have hp : τ (c.row sem (embed x)) = p x := hb.2 x
  rw [hp, hfixed] at hh
  exact (not_le_of_gt (hd.trans_le hx)) hh

/-- A finite-style source-order rejection for the entire existential row query.
Each possible controller may have its own obstructing pair. It refutes every
faithful witness for that controller, not merely a chosen table. -/
theorem no_rowQuery_of_inactive_collision {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hbad : ∀ c : Controller D BJ, ∃ d : D.below BJ, ∃ x : X,
      q d < γ ∧ γ ≤ p x ∧ c.row sem (embed x) ≤ c.row sem d) :
    ¬ RowQuery (sem := sem) embed p q γ := by
  rintro ⟨c, τ, hτ, hb⟩
  obtain ⟨d, x, hd, hx, hrev⟩ := hbad c
  exact (not_le_of_gt (source_lt_of_inactive_boundary hτ.mono hb hd hx)) hrev

/-- Semantic impossibility from the source-order rejection, with no consistency
assumption. Grade one and an inhabited full target are used only for necessity. -/
theorem no_lift_of_inactive_collision (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hbad : ∀ c : Controller D BJ, ∃ d : D.below BJ, ∃ x : X,
      q d < γ ∧ γ ≤ p x ∧ c.row sem (embed x) ≤ c.row sem d) :
    ¬ HasLift (sem := sem) embed p q γ :=
  fun h => no_rowQuery_of_inactive_collision hbad (rowQuery_of_lift hgrade c₀ h)

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.MixedRowDecoding
section _Consolidated_003

/-! # Decode short new rows and long original rows together

At each owner, either its row is short at its own grade, or the outer witness
reflects bottom on its actual lower-domain values. The former uses repaired
composition; the latter uses the source-block criterion. No global bottom
reflection, shortness of original rows, or lawful-image hypothesis is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SharpWitnessComposition
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Ownerwise mixed transport: short new rows and finitely reflecting old rows
can coexist on one actual scheme. -/
theorem map_respects_of_short_or_reflecting {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hc : ∀ c : D.below BJ,
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1),
        ν (r (CellScheme.below.incl c d)) = ⊥ ↔ r (CellScheme.below.incl c d) = ⊥)) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  apply map_respects_of_short_or_local hr hK hν
  intro c
  rcases hc c with hs | hb
  · exact Or.inl hs
  · right
    have hlocal := (map_respects_iff_rowBlockBottom (hr.mono c.2)
      (fun d => d.2.2.trans (hK c)) (boundedMap_of_witness hν)).mpr
      (rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects (hr.mono c.2)) hb)
    exact hlocal.locality ⟨c.1, GradedLe.refl _⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.VisibleOrderInterpolation
section _Consolidated_004

/-! # Interpolating a finite table of self-visible values

When all sources and targets are self-visible at K, source order and the bottom
read suffice to construct a bounded-commuting monotone map. Take the finite upper
envelope: at a nonbottom x, the least target whose source is at least x, or top
if there is none. Source cuts are invariant under every bounded replacement.

This map need not itself be a faithful witness at thresholds above K. For
positive-cap lifting, the existing source-block repair theorem supplies exactly
that missing step. This eliminates infinite shifter variables from the
grade-one lifting criterion, retaining finite occurrence-indexed label variables.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

section Interpolation

variable {X : Type*} [Fintype X]

open Classical in
/-- Finite upper envelope, with the actual bottom input treated separately. -/
noncomputable def orderInterpolate (E r : X → ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x = ⊥ then ⊥ else Finset.univ.inf (fun i => if x ≤ E i then r i else ⊤)

theorem orderInterpolate_bot (E r : X → ExtOrd) : orderInterpolate E r ⊥ = ⊥ := by
  simp [orderInterpolate]

theorem orderInterpolate_mono (E r : X → ExtOrd) : Monotone (orderInterpolate E r) := by
  classical
  intro x y hxy
  by_cases hx : x = ⊥
  · rw [hx, orderInterpolate_bot]
    exact bot_le
  have hy : y ≠ ⊥ := fun hy => hx (le_bot_iff.mp (hy ▸ hxy))
  simp only [orderInterpolate, ite_eq_right hx, ite_eq_right hy]
  apply Finset.le_inf
  intro i _
  by_cases hi : y ≤ E i
  · rw [ite_eq_left hi]
    have hb := Finset.inf_le (f := fun j => if x ≤ E j then r j else ⊤)
      (Finset.mem_univ i)
    rwa [ite_eq_left (hxy.trans hi)] at hb
  · rw [ite_eq_right hi]
    exact le_top

theorem orderInterpolate_visible {E r : X → ExtOrd} {K : ℕ}
    (hr : ∀ i, SelfVis K (r i)) (x : ExtOrd) : SelfVis K (orderInterpolate E r x) := by
  classical
  unfold orderInterpolate
  split_ifs
  · exact extVisibilityReplace_bot _ _
  · apply Finset.inf_induction (p := SelfVis K) (extVisibilityReplace_top _ _)
      (fun _ ha _ hb => selfVis_min ha hb)
    intro i _
    split_ifs
    · exact hr i
    · exact extVisibilityReplace_top _ _

/-- The interpolation commutes with all replacements at thresholds at most K. -/
theorem orderInterpolate_bounded {E r : X → ExtOrd} {K : ℕ}
    (hE : ∀ i, SelfVis K (E i)) (hr : ∀ i, SelfVis K (r i)) :
    BoundedMap K (orderInterpolate E r) where
  bot := orderInterpolate_bot E r
  mono := orderInterpolate_mono E r
  comm x k i hk hi := by
    classical
    rw [evr_eq_self_of_selfVis ((orderInterpolate_visible hr x).mono hk) i]
    by_cases hx : x = ⊥
    · rw [hx, extVisibilityReplace_bot]
    · have he : extVisibilityReplace x k i ≠ ⊥ := extVisibilityReplace_ne_bot hx k i
      simp only [orderInterpolate, ite_eq_right hx, ite_eq_right he]
      apply Finset.inf_congr rfl
      intro j _
      simp only [replace_le_visible_cut_iff (hE j) hk hi]

/-- Equal source occurrences must have equal targets, as a consequence of the
two source-order implications. No quotient of the occurrences is taken. -/
theorem orderInterpolate_read {E r : X → ExtOrd}
    (hord : ∀ i j, E i ≤ E j → r i ≤ r j)
    (hbot : ∀ i, E i = ⊥ → r i = ⊥) (i : X) : orderInterpolate E r (E i) = r i := by
  classical
  by_cases hi : E i = ⊥
  · rw [hi, orderInterpolate_bot, hbot i hi]
  simp only [orderInterpolate, ite_eq_right hi]
  apply le_antisymm
  · have hh := Finset.inf_le (f := fun j => if E i ≤ E j then r j else ⊤)
      (Finset.mem_univ i)
    simpa only [ite_eq_left le_rfl] using hh
  · apply Finset.le_inf
    intro j _
    split_ifs with hij
    · exact hord i j hij
    · exact le_top

end Interpolation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Finite occurrence constraints only: visibility, source order, source-bottom
readback, protected labels, and ambient caps. There is no scalar-map variable. -/
def OrderQuery {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ c : Controller D BJ, ∃ r : D.below BJ → ExtOrd,
    (∀ d, SelfVis BJ.2 (r d)) ∧
    (∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e) ∧
    (∀ d, c.row sem d = ⊥ → r d = ⊥) ∧ Boundary embed p q γ r

theorem orderQuery_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (h : HasLift (sem := sem) embed p q γ) : OrderQuery (sem := sem) embed p q γ := by
  obtain ⟨r, hr, hb⟩ := h
  obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
  refine ⟨c, r, ?_, ?_, ?_, hb⟩
  · intro d
    have hv : SelfVis (D.grade d.1) (r d) := (hr.orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hv
  · intro d e hde
    rw [← he d, ← he e]
    exact hτ.mono hde
  · intro d hd
    rw [← he d, hd, hτ.bot]

/-- The finite order query suffices at positive cap: first interpolate the
visible table, then repair every nested locality using the ambient bottom pattern. -/
theorem lift_of_orderQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥)
    (h : OrderQuery (sem := sem) embed p q γ) : HasLift (sem := sem) embed p q γ := by
  classical
  let := Fintype.ofFinite (D.below BJ)
  obtain ⟨c, r, hv, hord, hbot, hb⟩ := h
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have he := funext (orderInterpolate_read hord hbot)
  have hcap : ∀ d, min (orderInterpolate (c.row sem) r (c.row sem d)) γ = min (q d) γ :=
    fun d => by rw [orderInterpolate_read hord hbot]; exact hb.1 d
  have hr := map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) (orderInterpolate_bounded hE hv) hγ hcap
  exact ⟨r, he ▸ hr, hb⟩

/-- Exact finite-variable criterion. The finite carrier is not being confused
with a bounded alphabet: the remaining label variables are still ExtOrd values. -/
theorem lift_iff_orderQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔ OrderQuery (sem := sem) embed p q γ :=
  ⟨orderQuery_of_lift hgrade c₀, lift_of_orderQuery hc hgrade hq hγ⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeOneLeastLift
section _Consolidated_005

/-! # A finite least-lift test at grade one

For a fixed full controller, propagate the prescribed values and the ambient's
capped values upward along source order. The maximum of these lower bounds is
the least order-compatible candidate. Check only its pinned inactive values,
protected values, and bottom-source reads. At a nonbottom visible cap, consistency
and the interpolation theorem make a passing candidate a genuine lawful lift.

Taking the finite disjunction over full controllers is exact. The result is not
a proof that every input passes. No mixed-grade claim or general transitivity
of faithful transformations is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace Propagation

section Order

variable {Y X S L : Type*} [Fintype Y] [Fintype X]
  [LinearOrder S] [LinearOrder L] [OrderBot L]

/-- Least source-monotone candidate above the two sets of required lower bounds.
It is computed by finite maxima, not an iteration to an unspecified fixed point. -/
def close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L) (γ : L) (d : Y) : L :=
  max (Finset.univ.sup (fun e => if E e ≤ E d then min (q e) γ else ⊥))
    (Finset.univ.sup (fun x => if E (embed x) ≤ E d then p x else ⊥))

theorem cap_le_close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (d : Y) : min (q d) γ ≤ close E embed p q γ d := by
  apply le_trans _ (le_max_left _ _)
  apply Finset.le_sup_of_le (Finset.mem_univ d)
  rw [ite_eq_left (le_refl (E d))]

theorem prescribed_le_close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (x : X) : p x ≤ close E embed p q γ (embed x) := by
  apply le_trans _ (le_max_right _ _)
  apply Finset.le_sup_of_le (Finset.mem_univ x)
  rw [ite_eq_left (le_refl (E (embed x)))]

theorem close_order (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) {d e : Y} (hde : E d ≤ E e) : close E embed p q γ d ≤ close E embed p q γ e := by
  apply max_le_max
  · apply Finset.sup_le
    intro a _
    split_ifs with ha
    · apply Finset.le_sup_of_le (Finset.mem_univ a)
      rw [ite_eq_left (ha.trans hde)]
    · exact bot_le
  · apply Finset.sup_le
    intro x _
    split_ifs with hx
    · apply Finset.le_sup_of_le (Finset.mem_univ x)
      rw [ite_eq_left (hx.trans hde)]
    · exact bot_le

/-- Least among ALL source-order-compatible assignments meeting the required
lower bounds, not just among assignments made by this formula. -/
theorem close_le {E : Y → S} {embed : X → Y} {p : X → L} {q : Y → L} {γ : L}
    {r : Y → L} (hord : ∀ d e, E d ≤ E e → r d ≤ r e)
    (hcap : ∀ d, min (q d) γ ≤ r d) (hface : ∀ x, p x ≤ r (embed x)) (d : Y) :
    close E embed p q γ d ≤ r d := by
  apply max_le
  · apply Finset.sup_le
    intro e _
    split_ifs with he
    · exact (hcap e).trans (hord e d he)
    · exact bot_le
  · apply Finset.sup_le
    intro x _
    split_ifs with hx
    · exact (hface x).trans (hord _ d hx)
    · exact bot_le

/-- The output uses only bottom, an ambient capped value, or a prescribed value.
In particular, no new ordinal value or palette generator is introduced. -/
theorem close_value (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (d : Y) :
    close E embed p q γ d = ⊥ ∨
      (∃ e, close E embed p q γ d = min (q e) γ) ∨
      ∃ x, close E embed p q γ d = p x := by
  let P : L → Prop := fun v => v = ⊥ ∨ (∃ e, v = min (q e) γ) ∨ ∃ x, v = p x
  have hb : P ⊥ := Or.inl rfl
  have hm : ∀ a, P a → ∀ b, P b → P (max a b) := by
    intro a ha b hb
    rcases le_total a b with h | h
    · simpa only [max_eq_right h] using hb
    · simpa only [max_eq_left h] using ha
  apply hm
  · apply Finset.sup_induction (p := P) hb hm
    intro e _
    split_ifs
    · exact Or.inr (Or.inl ⟨e, rfl⟩)
    · exact hb
  · apply Finset.sup_induction (p := P) hb hm
    intro x _
    split_ifs
    · exact Or.inr (Or.inr ⟨x, rfl⟩)
    · exact hb

variable [OrderBot S]

/-- The remaining upper bounds after lower-bound propagation. -/
def Check (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L) (γ : L) : Prop :=
  (∀ d, q d < γ → close E embed p q γ d ≤ q d) ∧
  (∀ x, close E embed p q γ (embed x) ≤ p x) ∧
  (∀ d, E d = ⊥ → close E embed p q γ d = ⊥)

/-- An exact finite order test. The conclusion of the reverse direction uses
the displayed closure itself, so no search over output labels is needed. -/
theorem check_iff {E : Y → S} {embed : X → Y} {p : X → L} {q : Y → L} {γ : L} :
    Check E embed p q γ ↔
      ∃ r : Y → L, (∀ d e, E d ≤ E e → r d ≤ r e) ∧
        (∀ d, E d = ⊥ → r d = ⊥) ∧
        (∀ d, min (r d) γ = min (q d) γ) ∧ (∀ x, r (embed x) = p x) := by
  constructor
  · rintro ⟨hinactive, hprotected, hbot⟩
    refine ⟨close E embed p q γ, fun _ _ => close_order E embed p q γ, hbot, ?_, ?_⟩
    · intro d
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hinactive d hd)
        have h := cap_le_close E embed p q γ d
        rwa [min_eq_left hd.le] at h
      · intro hd
        have h := cap_le_close E embed p q γ d
        rwa [min_eq_right hd] at h
    · intro x
      exact le_antisymm (hprotected x) (prescribed_le_close E embed p q γ x)
  · rintro ⟨r, hord, hbot, hcap, hface⟩
    have hleast := close_le hord
      (fun d => (hcap d) ▸ min_le_left (r d) γ) (fun x => (hface x).ge)
    refine ⟨?_, fun x => (hleast (embed x)).trans_eq (hface x), ?_⟩
    · intro d hd
      exact (hleast d).trans_eq (((cap_eq_iff_profile _ _ _).mp (hcap d)).1 hd)
    · intro d hd
      exact le_bot_iff.mp ((hleast d).trans_eq (hbot d hd))

end Order

section Visibility

variable {Y X S : Type*} [Fintype Y] [Fintype X] [LinearOrder S]

private theorem visible_max {a b : ExtOrd} {K : ℕ}
    (ha : SelfVis K a) (hb : SelfVis K b) : SelfVis K (max a b) := by
  rcases le_total a b with h | h
  · simpa only [max_eq_right h] using hb
  · simpa only [max_eq_left h] using ha

/-- No visibility repairs or extra palette generators are required: finite
maxima of the input's visible lower bounds are visible at the same grade. -/
theorem close_visible (E : Y → S) (embed : X → Y)
    {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd} {K : ℕ}
    (hp : ∀ x, SelfVis K (p x)) (hq : ∀ d, SelfVis K (q d)) (hγ : SelfVis K γ) (d : Y) :
    SelfVis K (close E embed p q γ d) := by
  apply visible_max
  · apply Finset.sup_induction (p := SelfVis K) (extVisibilityReplace_bot _ _)
      (fun _ ha _ hb => visible_max ha hb)
    intro e _
    split_ifs
    · exact selfVis_min (hq e) hγ
    · exact extVisibilityReplace_bot _ _
  · apply Finset.sup_induction (p := SelfVis K) (extVisibilityReplace_bot _ _)
      (fun _ ha _ hb => visible_max ha hb)
    intro x _
    split_ifs
    · exact hp x
    · exact extVisibilityReplace_bot _ _

end Visibility

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

/-- A passing controller test constructs its least source-order-compatible
lawful lift. No other section, completion, or faithful witness is assumed. -/
theorem least_lift_of_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) (hγ : γ ≠ ⊥) (c : Controller D BJ)
    (hcheck : Propagation.Check (c.row sem) embed p q γ) :
    RespectsSemanticsBelow sem BJ (Propagation.close (c.row sem) embed p q γ) ∧
      Boundary embed p q γ (Propagation.close (c.row sem) embed p q γ) := by
  have hvq : ∀ d, SelfVis BJ.2 (q d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (q d) := (hq.orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have hboundary : Boundary embed p q γ (Propagation.close (c.row sem) embed p q γ) := by
    constructor
    · intro d
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hcheck.1 d hd)
        have hh := Propagation.cap_le_close (c.row sem) embed p q γ d
        rwa [min_eq_left hd.le] at hh
      · intro hd
        have hh := Propagation.cap_le_close (c.row sem) embed p q γ d
        rwa [min_eq_right hd] at hh
    · intro x
      exact le_antisymm (hcheck.2.1 x)
        (Propagation.prescribed_le_close (c.row sem) embed p q γ x)
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  let r := Propagation.close (c.row sem) embed p q γ
  have hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e :=
    fun _ _ => Propagation.close_order _ _ _ _ _
  have hbot : ∀ d, c.row sem d = ⊥ → r d = ⊥ := hcheck.2.2
  have hread := funext (orderInterpolate_read hord hbot)
  have hmap := orderInterpolate_bounded hE
    (Propagation.close_visible (c.row sem) embed hp hvq hγvis)
  have hr := map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) hmap hγ
    (fun d => by rw [orderInterpolate_read hord hbot]; exact hboundary.1 d)
  have hfinal : RespectsSemanticsBelow sem BJ r := hread ▸ hr
  exact ⟨hfinal, hboundary⟩

/-- Exact grade-one lift test at a permitted positive cap: enumerate the full
controllers and check each finite closure. No output-label or shifter search
remains. A failed particular controller is not failure of the disjunction. -/
theorem lift_iff_exists_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ := by
  constructor
  · intro h
    obtain ⟨c, r, _, hord, hbot, hcap, hface⟩ := orderQuery_of_lift hgrade c₀ h
    exact ⟨c, Propagation.check_iff.mpr ⟨r, hord, hbot, hcap, hface⟩⟩
  · rintro ⟨c, hcheck⟩
    exact ⟨_, least_lift_of_check hc hgrade hq hp hγvis hγ c hcheck⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_005
