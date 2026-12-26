/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Generics
public import TopologyByExample.Forcing.Cichon.Reflection.Forces

/-!
# From collapsed positive cones to ambient forcing

For ground parameters, the assertion on sufficiently closed hulls is
equivalent to the conjunction of the chain condition and forcing on the
original positive cone. This also supplies ambient forcing statements
for interpreted covering problems.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter Preparation BooleanRelation

/-- Countability of antichains can also be tested on a filter of collapses. -/
theorem hasCCC_iff_restrict (P : ForcingPoset (Set.univ : Set ZFSet.{u})) :
    HasCCC Set.univ P ↔ ∀ᶠ s in hulls, ∃ Q, Restriction s P Q ∧ HasCCC s.model.carrier Q := by
  refine ⟨eventually_restrict P, fun h A _ ha => ?_⟩
  obtain ⟨s, hP, hl, hv, Q, hr, hc⟩ := ((eventually_mem P.P).and
    ((eventually_mem P.le).and ((eventually_mem A).and h))).exists
  exact (s.countable_iff hv).mp (hc _ (s.mem_model hv) ((hr.antichain_iff hP hl hv).mpr ha))

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} {σ : Hull.{u} → ℕ → ZFSet.{u}}

/-- Lift forced values on the collapsed positive cones, provided the
parameters are the collapses of a fixed assignment. -/
theorem ForcesCollapsed.lift (h : ForcesCollapsed B φ σ)
    (he : ∀ᶠ s in hulls, σ s = s.π ∘ ρ) :
    Forces (BooleanForcing.poset B) φ (BooleanForcing.poset B).one
      (check (BooleanForcing.poset B).one ∘ ρ) := by
  let P := BooleanForcing.poset B
  obtain ⟨s, ⟨hP, hl, ho, _, hρ⟩, hs, Q, hr, _, hf⟩ :=
    ((eventually_order_data P P.one ρ).and (he.and h)).exists
  rw [hs] at hf
  exact (hr.forces_top_iff hP hl ho φ hρ).mp hf

/-- Exact agreement of ambient and collapsed forcing with ground parameters. -/
theorem forcesCollapsed_iff (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B]
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    ForcesCollapsed B φ (fun s => s.π ∘ ρ) ↔
      HasCCC Set.univ (BooleanForcing.poset B) ∧
        Forces (BooleanForcing.poset B) φ (BooleanForcing.poset B).one
          (check (BooleanForcing.poset B).one ∘ ρ) := by
  let P := BooleanForcing.poset B
  constructor
  · intro h
    refine ⟨(hasCCC_iff_restrict P).mpr ?_, h.lift (Eventually.of_forall fun _ => rfl)⟩
    filter_upwards [h] with s hs
    obtain ⟨Q, hr, hc, _⟩ := hs
    exact ⟨Q, hr, hc⟩
  · rintro ⟨hc, hf⟩
    filter_upwards [eventually_order_data P P.one ρ, eventually_restrict P hc] with s hs hq
    obtain ⟨hP, hl, ho, _, hρ⟩ := hs
    obtain ⟨Q, hr, hccc⟩ := hq
    exact ⟨Q, hr, hccc, (hr.forces_top_iff hP hl ho φ hρ).mpr hf⟩

/-- An assertion verified on the frames of a ccc algebra is forced in
the original universe with the original ground parameters. -/
theorem ambient_of_frames (hc : BooleanCCC B)
    (h : ∀ᶠ t in frames B, Realize t.N φ (t.s.π ∘ ρ)) :
    Forces (BooleanForcing.poset B) φ (BooleanForcing.poset B).one
      (check (BooleanForcing.poset B).one ∘ ρ) := by
  apply ((forcesCollapsed_iff B φ ρ).mp _).2
  refine reflect_forces hc ?_ h
  filter_upwards [eventually_countable_forall.mpr fun i => eventually_mem (ρ i)]
    with s hs i using s.mem_model (hs i)

variable {R : RealName B → RealName B → B} {κ : Cardinal.{u}}
    {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop} {A : ZFSet.{u} → Prop}

/-- An interpreted minimum with no chart, at its original initial ordinal. -/
theorem Reifies.ambient_free (hs : Reifies r) (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) :
    ∃ φ, StatesMinimum r (fun _ => True) 0 φ ∧
      Forces (BooleanForcing.poset B) φ (BooleanForcing.poset B).one
        (fun _ => check (BooleanForcing.poset B).one κ.ord.toZFSet) := by
  obtain ⟨φ, hp, hf⟩ := hs.forces_free h hc hr
  exact ⟨φ, hp, hf.lift (ρ := fun _ => κ.ord.toZFSet) (Eventually.of_forall fun _ => rfl)⟩

/-- A minimum with a fixed chart as second parameter. -/
theorem Reifies.ambient_with (hs : Reifies r A) (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) {z : ZFSet.{u}} (hz : Fixed z) (ha : A z) :
    ∃ φ, StatesMinimum r A 1 φ ∧
      Forces (BooleanForcing.poset B) φ (BooleanForcing.poset B).one
        (check (BooleanForcing.poset B).one ∘ envCons κ.ord.toZFSet fun _ => z) := by
  obtain ⟨φ, hp, hf⟩ := hs.forces_with h hc hr hz ha
  refine ⟨φ, hp, hf.lift ?_⟩
  filter_upwards [hz] with s h
  funext i
  cases i <;> [rfl; exact h.2.symm]

end TopologyByExample.Forcing.Reflection
