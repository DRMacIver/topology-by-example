/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Attach
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Poset

/-!
# The inverse limit in the universe of its cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- The inverse limit formula, with no duplicate representatives. -/
def Threads (V : Set ZFSet.{u}) (U D Z : ZFSet.{u}) :=
  Read V U fun A L o ↦ ∃ X ∈ V, ∃ Y ∈ V, Z = triple X Y A ∧
    (Lists V X fun B ↦ B ⊆ A ∧ o ∈ B ∧
      (∀ p ∈ B, ∀ q ∈ A, ZFSet.pair p q ∈ L → q ∈ B) ∧
      ∀ C ∈ D, ∀ p ∈ C, p ∈ B →
        ∃ q ∈ C, ZFSet.pair q p ∈ L ∧ ∀ r ∈ C, ZFSet.pair r q ∈ L → r ∈ B) ∧
    Lists V Y fun z ↦ ∃ a ∈ X, ∃ b ∈ X, z = ZFSet.pair a b ∧ a ⊆ b

/-- The inverse limit is specified by one formula, even though the available
threads depend on the universe. -/
theorem threads_formula : Uniform.{u} fun V _ ρ ↦ Threads V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Threads Read triple Lists
  uform

/-- Exact identification of the inverse limit. -/
theorem threads_iff (s : System P D) : Threads V (record P) D Z ↔ Z = record s.limit := by
  rw [Threads, read_record]
  have hx (B) (hb : B ∈ V) : B ∈ s.limit.P ↔ B ⊆ P.P ∧ P.one ∈ B ∧
      (∀ p ∈ B, ∀ q ∈ P.P, ZFSet.pair p q ∈ P.le → q ∈ B) ∧
      ∀ C ∈ D, ∀ p ∈ C, p ∈ B →
        ∃ q ∈ C, ZFSet.pair q p ∈ P.le ∧ ∀ r ∈ C, ZFSet.pair r q ∈ P.le → r ∈ B := by
    change B ∈ CaptureThreads.threads P D ↔ _
    rw [CaptureThreads.threads, ZFSet.mem_sep, mem_powersetIn P.P_mem, and_iff_right hb]
    rfl
  have hy (z) (_ : z ∈ V) : z ∈ s.limit.le ↔
      ∃ a ∈ s.limit.P, ∃ b ∈ s.limit.P, z = ZFSet.pair a b ∧ a ⊆ b := ZFSet.mem_pairSep
  refine ⟨?_, fun he ↦ ⟨_, s.limit.P_mem, _, s.limit.le_mem, he, hx, hy⟩⟩
  rintro ⟨X, hv, Y, hw, rfl, hu, ht⟩
  obtain rfl := (lists_iff hv s.limit.P_mem hx).mp hu
  rw [(lists_iff hw s.limit.le_mem hy).mp ht]
  rfl

/-- Interpret each old point by its principal thread. -/
def principalMap : MapRule.{u} where
  test V _ F p X := Read V F fun A L _ ↦ Lists V X fun q ↦
    ∃ r ∈ A, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L
  uniform := by unfold Read Lists triple; uform

/-- The formula for old points gives exactly their principal threads. -/
theorem principal_maps (s : System P D) :
    Maps principalMap P s.limit (record P) (CaptureThreads.principal P) := by
  intro p hp X hx
  dsimp only [principalMap]
  rw [read_record]
  exact lists_iff (trans s.limit.P_mem hx) (principal_mem P (trans P.P_mem hp))
    fun _ _ ↦ mem_principal

/-- Formation of a full inverse limit with a copy of the old points. -/
def Complete (V : Set ZFSet.{u}) [TransitiveModel V] (Z U D i : ZFSet.{u}) :=
  ∃ Y ∈ V, Threads V U D Y ∧ Attach principalMap V U Y U i Z

/-- Uniformity of formation of the inverse limit. -/
theorem complete (Z U D i : ℕ) : Uniform.{u} fun V _ ρ ↦ Complete V (ρ Z) (ρ U) (ρ D) (ρ i) := by
  unfold Complete
  uform [threads_formula, attach principalMap]

/-- The inverse limit formula specifies the tagged presentation exactly. -/
theorem complete_iff (s : System P D) (hi : i ∈ V) (hf : Fresh P.P i) :
    Complete V Z (record P) D i ↔ Z = record (s.present hi hf).poset := by
  refine ⟨?_, fun hv ↦ ⟨_, record_mem s.limit, (threads_iff s).mpr rfl,
    (attach_iff (s.present hi hf) (principal_maps s)).mpr hv⟩⟩
  rintro ⟨Y, -, hy, ha⟩
  obtain rfl := (threads_iff s).mp hy
  exact (attach_iff (s.present hi hf) (principal_maps s)).mp ha

end TopologyByExample.Forcing.CaptureStages
