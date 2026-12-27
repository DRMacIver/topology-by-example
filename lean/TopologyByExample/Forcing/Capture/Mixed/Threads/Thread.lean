/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Mixed.Threads.System

/-!
# Threads recorded by the conditions compatible with them

A thread is represented by an upward closed family of old conditions.
At any cut its interior consists of the reductions. Requiring this
interior to meet every member of the family at that cut is exactly
the coherence needed to restrict a thread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- The interior of an upward closed family meets each of its points
at the indicated cut. -/
def Stable (P : ForcingPoset V) (A X : ZFSet.{u}) : Prop :=
  ∀ p ∈ A, p ∈ X → ∃ q ∈ A, P.Le q p ∧ ∀ r ∈ A, P.Le r q → r ∈ X

/-- An internal, nonzero coherent thread. -/
structure Thread (P : ForcingPoset V) (D X : ZFSet.{u}) : Prop where
  /-- The family belongs to the universe where the thread is formed. -/
  mem : X ∈ V
  /-- Members are old conditions. -/
  sub : X ⊆ P.P
  /-- Nonzero threads contain the top. -/
  one : P.one ∈ X
  /-- Any condition weakened from a possible condition is possible. -/
  up : ∀ ⦃p q⦄, P.Le p q → p ∈ X → q ∈ X
  /-- Coherence with each earlier cut. -/
  stable : ∀ A ∈ D, Stable P A X

/-- Record the conditions compatible with the indicated point. -/
def principal (P : ForcingPoset V) (p : ZFSet.{u}) := ZFSet.sep (P.Compat p) P.P

/-- Principal membership. -/
theorem mem_principal : q ∈ principal P p ↔ P.Compat p q := by
  rw [principal, ZFSet.mem_sep]
  exact and_iff_right_of_imp fun ⟨_, _, _, hl⟩ ↦ hl.mem_right

/-- The top represents the whole order. -/
theorem principal_top (P : ForcingPoset V) : principal P P.one = P.P := by
  ext q
  exact (show q ∈ principal P P.one ↔ q ∈ P.P ∧ P.Compat P.one q from ZFSet.mem_sep).trans
    (and_iff_left_of_imp fun hq ↦ ⟨_, hq, P.le_one _ hq, .refl hq⟩)

/-- The family of old conditions compatible with any given point is internal. -/
theorem principal_mem (P : ForcingPoset V) (hp : p ∈ V) : principal P p ∈ V :=
  sep_mem_of_definable (by zfdef [def_compat P]) P.P_mem

/-- Definability of the representation of old conditions. -/
theorem def_principal (P : ForcingPoset V) :
    Definable2 V fun p X ↦ p ∈ P.P ∧ X = principal P p := by
  have hp := P.P_mem
  have hd : Definable2 V fun p X ↦ p ∈ P.P ∧ ∀ q ∈ V, q ∈ X ↔ P.Compat p q := by
    zfdef [def_compat P]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
  simp only [← mem_principal]
  exact (CaptureIteration.internal_ext (hρ 1) (principal_mem P (hρ 0))).symm

/-- Old conditions give coherent threads. -/
theorem System.principal (s : System P D) (hp : p ∈ P.P) :
    Thread P D (principal P p) := by
  refine ⟨principal_mem P (trans P.P_mem hp), ZFSet.sep_subset,
    mem_principal.mpr ⟨_, hp, .refl hp, P.le_one _ hp⟩, ?_, ?_⟩
  · intro q r hl hq
    obtain ⟨x, hx, hxp, hxq⟩ := mem_principal.mp hq
    exact mem_principal.mpr ⟨_, hx, hxp, hxq.trans hl⟩
  intro A ha
  obtain ⟨Q, h, rfl⟩ := s.atCut _ ha
  intro q hq hx
  obtain ⟨r, hr, hl, hv⟩ := h.below hq (mem_principal.mp hx).symm
  exact ⟨_, hr, h.mono hl, fun _ ha hl ↦
    mem_principal.mpr (hv _ ha ((h.le ha hr).mp hl)).symm⟩

/-- Old comparisons are inclusions of principal threads. -/
theorem principal_le (hn : Normal P) (hp : p ∈ P.P) (hq : q ∈ P.P) :
    principal P p ⊆ principal P q ↔ P.Le p q := by
  constructor
  · exact fun h ↦ hn ⟨hp, hq, fun _ hx hl ↦
      (mem_principal.mp (h (mem_principal.mpr ⟨_, hx, hl, .refl hx⟩))).symm⟩
  intro hl x hx
  obtain ⟨r, hr, hrp, hrx⟩ := mem_principal.mp hx
  exact mem_principal.mpr ⟨_, hr, hrp.trans hl, hrx⟩

namespace Thread

/-- At every earlier order, a possible condition admits a reduction. -/
theorem refine (hx : Thread P D X) (h : Earlier Q P D) (hp : p ∈ Q.P) (hv : p ∈ X) :
    ∃ q ∈ Q.P, Q.Le q p ∧ ∀ r ∈ Q.P, Q.Le r q → r ∈ X := by
  obtain ⟨q, hq, hl, hw⟩ := hx.stable _ h.index p hp hv
  exact ⟨_, hq, (h.le hq hp).mp hl, fun _ hr hrq ↦ hw _ hr (h.mono hrq)⟩

/-- From a nonzero subthread of a principal thread one recovers the point. -/
theorem contains (hx : Thread P D X) (s : System P D) (hp : p ∈ P.P)
    (hs : X ⊆ principal P p) : p ∈ X := by
  obtain ⟨Q, g, hq⟩ := s.bounded _ hp
  obtain ⟨r, hr, -, hv⟩ := hx.refine g Q.one_mem_P (g.top.symm ▸ hx.one)
  obtain ⟨z, hz, hzp, hzr⟩ := g.reflect hq hr
    (mem_principal.mp (hs (hv _ hr (.refl hr))))
  exact hx.up (g.mono hzp) (hv _ hz hzr)

end Thread

end TopologyByExample.Forcing.CaptureThreads
