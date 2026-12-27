/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Plan
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Vertex

/-!
# Accepting a diamond guess

Read the guess as a set of finite tuples from the current forest. If it is
predense in a finite power then the arity is unique and we can add that
label to the family of seals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K K' α m n D E p : ZFSet.{u}}

/-- Every finite power of a forest is nonempty. -/
theorem Forest.tuple (hJ : Forest V J) (hm : m ∈ ZFSet.omega) :
    ∃ p, ZFSet.IsFunc m J p := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨_, tuple_func (f := fun _ : Fin l ↦ rndBinSeqs.{u}) (fun _ ↦ hJ.full)⟩

/-- A predense family is nonempty even when the arity is zero. -/
theorem Predense.nonempty (h : Predense J m D) (hJ : Forest V J) (hm : m ∈ ZFSet.omega) :
    ∃ d ∈ D, ZFSet.IsFunc m J d := by
  obtain ⟨p, hp⟩ := hJ.tuple hm
  obtain ⟨d, hd, -⟩ := h.2 p hp
  exact ⟨d, hd, h.1 d hd⟩

namespace Plan

variable (b : Plan V)

/-- The guess restricted to the tuples already present. -/
def Guessed (α J D : ZFSet.{u}) : Prop :=
  ∀ d ∈ V, d ∈ D ↔ (∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n J d) ∧
    apply b.code d ∈ apply b.guess α

/-- Reading the guess is first-order. -/
theorem definable_guessed : Definable3 V b.Guessed := by
  have hc := b.code_mem
  have hg := b.guess_mem
  unfold Guessed
  zfdef [def_app, app_mem]

/-- Acceptance of any predense guess as a new seal. -/
def Accepts (α J K' : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ V, b.Guessed α J D →
    (m ∈ ZFSet.omega ∧ Predense J m D) → ZFSet.pair m D ∈ K'

/-- Acceptance is first-order. -/
theorem definable_accepts : Definable3 V b.Accepts := by
  unfold Accepts
  zfdef [b.definable_guessed, definable_predense]

/-- Old acceptances persist in a larger family of seals. -/
theorem Accepts.mono {b : Plan V} (ha : b.Accepts α J K) (h : K ⊆ K') :
    b.Accepts α J K' := fun _ hm _ hd hg hp ↦ h (ha _ hm _ hd hg hp)

/-- There is at most one label to seal. -/
theorem unique (hJ : Forest V J) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ V) (hg : b.Guessed α J D) (hp : Predense J m D)
    (he : E ∈ V) (hg' : b.Guessed α J E) (hp' : Predense J n E) :
    ZFSet.pair m D = ZFSet.pair n E := by
  have h : D = E := by
    ext d
    constructor
    · intro h
      exact (hg' _ (trans hd h)).mpr ((hg _ (trans hd h)).mp h)
    intro h
    exact (hg _ (trans he h)).mpr ((hg' _ (trans he h)).mp h)
  subst E
  obtain ⟨d, hd, hf⟩ := hp.nonempty hJ hm
  exact ZFSet.pair_inj.mpr ⟨(dom_eq_of_isFunc hf).symm.trans
    (dom_eq_of_isFunc (hp'.1 d hd)), rfl⟩

/-- Add the guessed family if possible. -/
theorem accept (α : ZFSet.{u}) (hJ : Forest V J) (hk : K ∈ V)
    (hc : IsCountableIn V K) (hs : Seals V J K) :
    ∃ K' ∈ V, IsCountableIn V K' ∧ K ⊆ K' ∧ Seals V J K' ∧ b.Accepts α J K' := by
  by_cases h : ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ V, b.Guessed α J D ∧ Predense J m D
  · obtain ⟨m, hm, D, hd, hg, hp⟩ := h
    have hv := pair_mem (trans omega_mem hm) hd
    refine ⟨_, union_mem hk (singleton_mem hv),
      isCountableIn_union hk (singleton_mem hv) hc (isCountableIn_singleton hv),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hs.union ?_, fun _ _ _ he hg' hp' ↦ ?_⟩
    · exact fun _ h ↦ ⟨m, hm, D, hd, ZFSet.mem_singleton.mp h, hp⟩
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
      (b.unique hJ hm hd hg hp he hg' hp'.2).symm))
  exact ⟨K, hk, hc, fun _ h ↦ h, hs,
    fun _ hm _ hd hg hp ↦ (h ⟨_, hm, _, hd, hg, hp.2⟩).elim⟩

end Plan

end TopologyByExample.Forcing.CaptureVertices
