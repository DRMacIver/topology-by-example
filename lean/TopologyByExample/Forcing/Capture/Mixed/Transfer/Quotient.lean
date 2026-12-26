/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Quotient

/-!
# Quotients of complete suborders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- The conditions whose Boolean projections meet the smaller filter. -/
def residual (P Q : ForcingPoset V) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ r ∈ genericSet P G, Reduces P Q r p) Q.P

/-- Membership in the residual forcing. -/
theorem mem_residual (hg : IsGeneric P G) :
    p ∈ residual P Q G ↔ p ∈ Q.P ∧ Hit G (shadow P Q p) := by
  rw [residual, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun r ↦ by
    rw [mem_genericSet hg.subset, mem_shadow]
    exact and_congr_right fun hh ↦ (and_iff_right (hg.subset hh)).symm

/-- The top survives. -/
theorem top_residual (c : Cut P Q) (hg : IsGeneric P G) : Q.one ∈ residual P Q G :=
  (mem_residual hg).mpr ⟨Q.one_mem_P, _, hg.one_mem, mem_shadow.mpr
    ⟨P.one_mem_P, fun _ hr _ ↦ ⟨_, c.sub hr, .refl (c.sub hr), Q.le_one _ (c.sub hr)⟩⟩⟩

variable {P Q : ForcingPoset M.carrier}

/-- The conditions of the residual forcing form a set in the intermediate universe. -/
theorem residual_mem (Q : ForcingPoset M.carrier) (hg : IsGeneric P G) :
    residual P Q G ∈ (M.extend P hg).carrier := by
  have h : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hp := h P.P_mem
  have hv := h P.le_mem
  have hq := h Q.P_mem
  have hl := h Q.le_mem
  have ht : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  unfold residual Reduces ForcingPoset.Compat ForcingPoset.Le
  exact sep_mem_of_definable (M := (M.extend P hg).carrier) (by zfdef) hq

/-- The quotient carries the induced order. -/
def quotient (c : Cut P Q) (hg : IsGeneric P G) : ForcingPoset (M.extend P hg).carrier where
  P := residual P Q G
  le := ZFSet.pairSep Q.Le (residual P Q G) (residual P Q G)
  one := Q.one
  P_mem := residual_mem Q hg
  le_mem := pairSep_mem (definable_le (later Q (W := (M.extend P hg).carrier)
    (subset_genericExtension _ hg.one_mem))) (residual_mem Q hg) (residual_mem Q hg)
  one_mem := subset_genericExtension _ hg.one_mem Q.one_mem
  one_mem_P := top_residual c hg
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hp ↦ Filling.pair_mem_pairSep.mpr
    ⟨hp, hp, Q.le_refl _ (ZFSet.mem_sep.mp hp).1⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, -, hl⟩ := Filling.pair_mem_pairSep.mp hpq
    obtain ⟨-, hr, hl'⟩ := Filling.pair_mem_pairSep.mp hqr
    exact Filling.pair_mem_pairSep.mpr ⟨hp, hr, Q.le_trans hl hl'⟩
  le_one := fun _ hp ↦ Filling.pair_mem_pairSep.mpr
    ⟨hp, top_residual c hg, Q.le_one _ (ZFSet.mem_sep.mp hp).1⟩

/-- The order relation on the quotient. -/
theorem quotient_le (c : Cut P Q) (hg : IsGeneric P G) :
    (quotient c hg).Le p q ↔ p ∈ residual P Q G ∧ q ∈ residual P Q G ∧ Q.Le p q :=
  Filling.pair_mem_pairSep

/-- The original filter remains a filter for the quotient. -/
theorem quotient_filter (c : Cut P Q) (hg : IsGeneric Q G) :
    IsFilter (quotient c (c.generic hg)) G := by
  have hs : ∀ p ∈ G, p ∈ residual P Q (part P G) := fun _ hp ↦
    (mem_residual (c.generic hg)).mpr ⟨hg.subset hp, c.reduction hg hp⟩
  refine ⟨fun _ hp ↦ hs _ hp, hg.one_mem, ?_, ?_⟩
  · intro p q hp _ hpq
    have hl := ((quotient_le c (c.generic hg)).mp hpq).2.2
    exact hg.upward hp hl.mem_right hl
  intro p q hp hq
  obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hp hq
  exact ⟨r, hr, (quotient_le c _).mpr ⟨hs r hr, hs p hp, h₁⟩,
    (quotient_le c _).mpr ⟨hs r hr, hs q hq, h₂⟩⟩

end TopologyByExample.Forcing.CaptureMixed
