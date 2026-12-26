/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Transfer
public import TopologyByExample.Forcing.Capture.Mixed.Basic.Ladder
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Detection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms

/-!
# Internal simultaneous choices at a limit stage

Store a cut, its trace, a condition for the limit, and a nonempty
regular open subset of the current event. At each transition the
new subset projects exactly to the old one. These are bounded tests
once tables of orders and models are given.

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
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- An indexed family with a table in the model. -/
def Listed (V : Set ZFSet.{u}) (I : ZFSet.{u}) (F : ∀ i ∈ I, ZFSet.{u}) :=
  ∃ f ∈ V, ∀ i, ∀ hi : i ∈ I, apply f i = F i hi

/-- Four components of a state. -/
def slot (a g p A : ZFSet.{u}) := ZFSet.pair (ZFSet.pair a g) (ZFSet.pair p A)

/-- Uniqueness of the four components. -/
theorem slot_inj : slot a g p A = slot b f q B ↔ a = b ∧ g = f ∧ p = q ∧ A = B := by
  simp only [slot, ZFSet.pair_inj, and_assoc]

/-- Checking a projection using only the order sets and relations. -/
def Projection (B L C E A D : ZFSet.{u}) :=
  A ⊆ B ∧ ∀ p ∈ B, p ∈ A ↔ ∀ q ∈ B, ZFSet.pair q p ∈ L → ∃ d ∈ D, Compatible C E q d

/-- Exact projection with explicit order data. -/
theorem projection_iff : Projection P.P P.le Q.P Q.le A D ↔ cover P Q D = A := by
  refine ⟨fun h ↦ ZFSet.ext fun p ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_cover]
    exact ⟨fun ⟨hp, hh⟩ ↦ (h.2 _ hp).mpr hh, fun hp ↦ ⟨h.1 hp, (h.2 _ (h.1 hp)).mp hp⟩⟩
  subst A
  exact ⟨ZFSet.sep_subset, fun p hp ↦ mem_cover.trans (and_iff_right hp)⟩

/-- Self-projection detects a regular open set. -/
theorem regular_iff : Projection P.P P.le P.P P.le A A ↔ Value P A :=
  ⟨fun h ↦ projection_iff.mp h ▸ hull P A, fun h ↦ projection_iff.mpr h.eq⟩

/-- The test for a valid state at one fixed cut. -/
def Allowed (B L C E K N T g p A : ZFSet.{u}) :=
  g ∈ N ∧ Valid B L K g ∧ (∃ d ∈ g, d ∈ B ∧ Reduction B L C E d p) ∧
    Projection B L B L A A ∧ (∃ d ∈ A, d ∈ B) ∧ ∀ d ∈ A, Fit B L T g d

/-- The mathematical content of the state test. -/
theorem allowed_iff : Allowed P.P P.le Q.P Q.le K N T g p A ↔
    g ∈ N ∧ Trace P K g ∧ Ready P Q g p ∧ Value P A ∧ (∃ d, d ∈ A) ∧ A ⊆ event P T g := by
  unfold Allowed Ready
  simp only [valid_iff, mem_shadow, regular_iff, fit_iff]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun hv ↦ and_congr ?_ Iff.rfl
  exact ⟨fun ⟨_, hd, _⟩ ↦ ⟨_, hd⟩, fun ⟨_, hd⟩ ↦ ⟨_, hd, hv.sub hd⟩⟩

/-- A slot using the tables of orders and models. -/
def Admit (P : ForcingPoset V) (I U O K N T x : ZFSet.{u}) :=
  ∃ a ∈ I, ∃ g ∈ V, ∃ p ∈ U, ∃ A ∈ V, x = slot a g p A ∧
    Read V (apply O a) fun B L _ ↦
      Allowed B L P.P P.le (apply K a) (apply N a) (apply T a) g p A

/-- The requirement on successive states, with a cut to pass and
a dense trace to meet. -/
def Move (P : ForcingPoset V) (O w x y : ZFSet.{u}) :=
  ∃ j ∈ V, ∃ z ∈ V, w = ZFSet.pair j z ∧
    ∃ a ∈ V, ∃ g ∈ V, ∃ p ∈ V, ∃ A ∈ V, x = slot a g p A ∧
    ∃ b ∈ V, ∃ f ∈ V, ∃ q ∈ V, ∃ D ∈ V, y = slot b f q D ∧
      a ∈ b ∧ j ∈ b ∧ q ∈ z ∧ P.Le q p ∧
      Read V (apply O a) fun B L _ ↦ Read V (apply O b) fun C E _ ↦ Projection B L C E A D


/-- The state test is definable. -/
theorem admit_def (P : ForcingPoset V) (hi : I ∈ V) (hu : U ∈ V) (ho : O ∈ V)
    (hk : K ∈ V) (hn : N ∈ V) (ht : T ∈ V) :
    Definable1 V (Admit P I U O K N T) := by
  have hp := P.P_mem
  have hl := P.le_mem
  unfold Admit slot Read triple Allowed Valid Reduction Projection Compatible Fit
    CaptureMarks.Predense
  zfdef [apply_def (V := V), apply_internal]

/-- The transition test is definable. -/
theorem move_def (P : ForcingPoset V) (ho : O ∈ V) : Definable3 V (Move P O) := by
  unfold Move slot Read triple Projection Compatible
  zfdef [apply_def (V := V), apply_internal, definable_le P]


end TopologyByExample.Forcing.CaptureNoNew
