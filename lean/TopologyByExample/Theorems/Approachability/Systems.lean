/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReachTransfer
public import TopologyByExample.Theorems.Approachability.CodeRun

/-!
# Systems for descent on the length of the domain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {F : Set (Frame T)} {M N : Frame T} {D : ℕ → Query}
    {b d e : T} {p : List T}

/-- The common requirements on each member of a family. -/
structure System (R : Ground T) (M : Frame T) : Prop where
  lower : IsLowerSet M.carrier
  sub : M.carrier ⊆ R.carrier
  base : R.bound ∈ M.carrier
  names : ∀ c, M.label c ≤ R.bound
  primitive : ∀ j, Local R M (M.rel j)
  gap : Gap R M

theorem System.initial (h : System R M) : Iic R.bound ⊆ M.carrier :=
  fun _ hl ↦ h.lower hl h.base

/-- Once the finite tuple p is included, each witness-closed subset
either defines only old relations on its initial intervals, or has cofinal
readings and collapses to another member of the family. -/
def Returns (R : Ground T) (s : Scale T L) (F : Set (Frame T)) (M : Frame T)
    (p : List T) : Prop :=
  ∀ H ⊆ M.carrier, Iic R.bound ⊆ H → Inside H p → Witnesses M H →
    Earlier R (M.on H) ∨ Reaches s M H ∧ ∃ N ∈ F, ∃ π, Copy π (M.on H) N

/-- All domains lie strictly below a common upper bound. Each member
may have its own finite set of parameters. -/
structure Family (R : Ground T) (s : Scale T L) (d : T) (F : Set (Frame T)) : Prop where
  nonempty : F.Nonempty
  below : ∀ M ∈ F, M.carrier ⊆ Iio d
  system : ∀ M ∈ F, System R M
  returns : ∀ M ∈ F, ∃ p, Inside M.carrier p ∧ Returns R s F M p

/-- The terminal case. Cofinal readings are available on a hull generated
by the base with just finitely many more parameters. -/
def Generated (R : Ground T) (s : Scale T L) : Prop :=
  ∃ M D p, System R M ∧ Admissible R M D ∧ Inside M.carrier p ∧
    Reaches s M (span M D p (Iic R.bound))

/-- All representations on intervals no larger than the chosen cut. -/
def lowerFamily (R : Ground T) (F : Set (Frame T)) (D : ℕ → Query) (d : T) :
    Set (Frame T) :=
  {N | ∃ M ∈ F, ∃ b p, R.bound < b ∧ b ≤ d ∧ Covers M D p b ∧ N = chart M D p b}

theorem System.chart_system (h : System R M) (hc : Covers M D p b)
    (hb : R.bound < b) (hp : ∀ c < b, Pulls R M D c) :
    System R (chart M D p b) := by
  have hn : ∀ c, M.label c < b := fun c ↦ (h.names c).trans_lt hb
  exact ⟨IsLowerSet.Iio _, hc.sub.trans h.sub, hb, h.names, hc.localRel hp, hc.gap hn h.gap⟩

end TopologyByExample.Approachability
