/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Duties

/-!
# A model and its cofinal cuts in the mixed iteration

The meeting construction runs in the horizontal universe of the
supremum of the cuts in the model. The final order and its model
are read in a possibly larger universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L N T X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- The two universes and all data for the simultaneous choices. -/
structure Site (Λ : Layout M) (X : ZFSet.{u}) where
  /-- The endpoint. -/
  i : ZFSet.{u}
  hi : i ∈ Λ.δ
  /-- The final horizontal filter. -/
  G : Set ZFSet.{u}
  hg : IsGeneric (Λ.hor hi) G
  /-- The two elementary submodel sizes. -/
  θ : ZFSet.{u}
  /-- Size for the outer models. -/
  θ' : ZFSet.{u}
  /-- The base elementary submodel. -/
  K : ZFSet.{u}
  /-- The outer tower. -/
  n : ZFSet.{u}
  data : Bundle Λ X θ θ' K n
  endpoint : i ∈ K
  /-- Supremum of the model cuts. -/
  σ : ZFSet.{u}
  hσ : σ ∈ Λ.δ
  le : σ ⊆ i
  cuts : K ∩ i ⊆ σ
  sup : ZFSet.sUnion (K ∩ i) = σ
  short : Short M.carrier σ
  limit : Limit σ
  /-- The model conditions are visible at the supremum. -/
  seen : (Λ.order hg).P ∩ Λ.view hg K ∈ (Λ.world ((Λ.cut hσ hi le).generic hg)).carrier
  bound : (Λ.order hg).P ∩ Λ.view hg K ⊆ (Λ.old hg hσ le).P
  /-- The dense traces are also visible. -/
  Z : ZFSet.{u}
  internal : Z ∈ (Λ.world ((Λ.cut hσ hi le).generic hg)).carrier
  countable : IsCountableIn (Λ.world ((Λ.cut hσ hi le).generic hg)).carrier Z
  duties : ∀ z, z ∈ Z ↔ ∃ D ∈ Λ.view hg K, D ⊆ (Λ.order hg).P ∧
    (Λ.order hg).IsDense D ∧ z = D ∩ Λ.view hg K
  /-- Masterhood and model conditions are preserved. -/
  transfer : Λ.Transfer X hi
  /-- The earlier induction hypotheses. -/
  prior : ∀ a ∈ i, ∀ ha : a ∈ Λ.δ, Λ.Transfer X ha ∧ Law Λ X ha ∧ Λ.TowerLaw X ha

namespace Site

variable (s : Site Λ X)

/-- The set of cuts in the ground model. -/
abbrev I := s.K ∩ s.i

/-- The final model conditions. -/
abbrev U := (Λ.order s.hg).P ∩ Λ.view s.hg s.K

/-- The generic at the supremum. -/
theorem here : IsGeneric (Λ.hor s.hσ) (part (Λ.hor s.hσ) s.G) :=
  (Λ.cut s.hσ s.hi s.le).generic s.hg

/-- Universe at the supremum. -/
abbrev world := Λ.world s.here

/-- The old order in the universe of the supremum. -/
abbrev ambient := Λ.order s.here

/-- Earlier stages belong to the original universe. -/
theorem internal_I : s.I ∈ M.carrier :=
  inter_mem s.data.model.elem.1 (trans Λ.mem s.hi)

/-- The cofinal list is countable. -/
theorem count_I : IsCountableIn M.carrier s.I :=
  isCountableIn_of_subset s.internal_I s.data.model.elem.1
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) s.data.model.elem.2.1

/-- A listed cut belongs to the elementary submodel. -/
theorem member (ha : a ∈ s.I) : a ∈ s.K := (ZFSet.mem_inter.mp ha).1

/-- Every listed cut precedes the endpoint. -/
theorem earlier (ha : a ∈ s.I) : a ∈ s.i := (ZFSet.mem_inter.mp ha).2

/-- All listed cuts are in the domain of the iteration. -/
theorem indices : s.I ⊆ Λ.δ := fun _ ha ↦ Λ.ord.mem_trans (s.earlier ha) s.hi

/-- Comparison with the supremum. -/
theorem inside (ha : a ∈ s.I) : a ⊆ s.σ := (Λ.ord.mem s.hσ).subset_of_mem (s.cuts ha)

/-- Comparison with the endpoint. -/
theorem below (ha : a ∈ s.I) : a ⊆ s.i := (Λ.ord.mem s.hi).subset_of_mem (s.earlier ha)

/-- The cuts are cofinal. -/
theorem cofinal (hj : j ∈ s.σ) : ∃ b ∈ s.I, j ∈ b := by
  rw [← s.sup] at hj
  exact ZFSet.mem_sUnion.mp hj

/-- A listed cut can be chosen above two given ones. -/
theorem beyond (ha : a ∈ s.I) (hj : j ∈ s.I) : ∃ b ∈ s.I, a ∈ b ∧ j ∈ b := by
  have ho := Λ.ord.mem (s.indices ha)
  have ho' := Λ.ord.mem (s.indices hj)
  rcases ho.subset_total ho' with h | h
  · obtain ⟨b, hb, hjb⟩ := s.cofinal (s.cuts hj)
    exact ⟨_, hb, ho.mem_of_subset_of_mem (Λ.ord.mem (s.indices hb)) h hjb, hjb⟩
  obtain ⟨b, hb, hab⟩ := s.cofinal (s.cuts ha)
  exact ⟨_, hb, hab, ho'.mem_of_subset_of_mem (Λ.ord.mem (s.indices hb)) h hab⟩

/-- The vertical forcing at a listed cut as read at the supremum. -/
abbrev old (ha : a ∈ s.I) := Λ.old s.here (s.indices ha) (s.inside ha)

/-- The same vertical forcing as read at the endpoint. -/
abbrev far (ha : a ∈ s.I) := Λ.old s.hg (s.indices ha) (s.below ha)

/-- Horizontal generic at a listed cut. -/
theorem local_gen (ha : a ∈ s.I) :
    IsGeneric (Λ.hor (s.indices ha)) (part (Λ.hor (s.indices ha)) s.G) :=
  (Λ.cut (s.indices ha) s.hi (s.below ha)).generic s.hg

/-- The old orders at the two readings are literally the same. -/
theorem unchanged (ha : a ∈ s.I) :
    s.far ha = later (V := s.world.carrier) (W := (Λ.world s.hg).carrier) (s.old ha)
      ((Λ.cut s.hσ s.hi s.le).extension s.G) :=
  old_before s.hg (s.indices ha) s.hσ (s.inside ha) s.le (s.below ha)

/-- The intermediate order contains all final model conditions. -/
theorem included : s.U ⊆ s.ambient.P := by
  have h := s.bound
  rw [Λ.old_eq s.hg s.hσ s.le] at h
  exact h

end Site

end TopologyByExample.Forcing.CaptureNoNew
