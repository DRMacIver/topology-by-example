/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeTriangleSections
public import TopologyByExample.Theorems.ComplexDynamics.EscapeLoops
public import TopologyByExample.Theorems.PlaneTopology.PlaneTripleHomotopy
public import TopologyByExample.Theorems.HomotopySections
import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphConnected

/-!
# Three consecutive iterates detect a split pure braid group

Every ordered triple can be deformed continuously to three consecutive terms on
an escaping quadratic orbit. We do this simultaneously for all triples, for any
fixed starting time. Thus all pure three-strand braids are realised by loops of
escaping pairs, with a group section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set

namespace TopologyByExample

/-- The configuration of three points cut out by an orbit, starting at time `n`. -/
def escapeConfiguration (n : ℕ) :
    C(↥(quadraticFilledJuliaGraphᶜ), PlaneTriples.Space) where
  toFun x :=
    ⟨(escapeTerm n x, escapeTerm (n + 1) x, escapeTerm (n + 2) x),
      (escapeTerm_injective x).ne (by omega : n ≠ n + 1),
      (escapeTerm_injective x).ne (by omega : n + 1 ≠ n + 2),
      (escapeTerm_injective x).ne (by omega : n ≠ n + 2)⟩
  continuous_toFun := by apply Continuous.subtype_mk; fun_prop

/-- Passing to the product model gives precisely the sum and direction coordinates. -/
theorem escapeConfiguration_coordinates (n : ℕ) :
    PlaneTriples.homotopyEquiv.toFun.comp (escapeConfiguration n) = escapeTriangle n := by
  apply ContinuousMap.ext
  intro x
  change PlaneTriples.homotopyEquiv (escapeConfiguration n x) = _
  rw [PlaneTriples.homotopyEquiv_apply]
  exact Prod.ext (Subtype.ext (escapeSum_ratio n x).symm) rfl

/-- A continuous choice of escaping pair for each configuration, giving the
prescribed points up to homotopy. -/
def escapeConfigurationSection (n : ℕ) :
    C(PlaneTriples.Space, ↥(quadraticFilledJuliaGraphᶜ)) :=
  (escapeTriangleSection n).comp PlaneTriples.homotopyEquiv.toFun

/-- Three consecutive terms give a map split up to homotopy. -/
theorem escapeConfiguration_homotopy (n : ℕ) :
    ((escapeConfiguration n).comp (escapeConfigurationSection n)).Homotopic
      (ContinuousMap.id PlaneTriples.Space) := by
  apply homotopySection_of_equiv (escapeConfiguration n) PlaneTriples.homotopyEquiv
    (escapeTriangleSection n)
  rw [escapeConfiguration_coordinates]
  exact leftInverse_escapeTriangle n

/-- At the level of pure braids there is a genuine section of the induced map. -/
theorem escapeConfiguration_split (n : ℕ) (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    ∃ s : FundamentalGroup _ (escapeConfiguration n x) →* FundamentalGroup _ x,
      LeftInverse (FundamentalGroup.map (escapeConfiguration n) x) s := by
  have : PathConnectedSpace ↥(quadraticFilledJuliaGraphᶜ) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_compl_quadraticFilledJuliaGraph
  exact FundamentalSections.exists_rightInverse (escapeConfiguration_homotopy n) x

/-- A direct product of a rank-two free group and an infinite cyclic group
is a group retract at every base point. -/
theorem escape_split_pure_braids (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    ∃ i : FreeGroup Bool × Multiplicative ℤ →* FundamentalGroup _ x,
    ∃ r : FundamentalGroup _ x →* FreeGroup Bool × Multiplicative ℤ, LeftInverse r i := by
  obtain ⟨s, hs⟩ := escapeConfiguration_split 0 x
  obtain ⟨e⟩ := PlaneTriples.fundamental_group (escapeConfiguration 0 x)
  exact ⟨s.comp e.symm.toMonoidHom,
    e.toMonoidHom.comp (FundamentalGroup.map (escapeConfiguration 0) x),
    fun a ↦ (congrArg e (hs (e.symm a))).trans (e.apply_symm_apply a)⟩

/-- The free-group coordinates of arbitrarily many triangles can be prescribed
independently. The additional direction coordinates need not be independent. -/
theorem escape_free_quotients (x : ↥(quadraticFilledJuliaGraphᶜ)) (n : ℕ) :
    ∃ q : FundamentalGroup _ x →* (Fin n → FreeGroup Bool), Surjective q := by
  obtain ⟨p, hp⟩ := escapeSum_fundamental_quotients x n
  let e := MulEquiv.piCongrRight (fun _ : Fin n ↦
    TwicePuncturedPlane.fundamentalGroupEquiv TwoPunctures.base)
  exact ⟨e.toMonoidHom.comp p, e.surjective.comp hp⟩

/-- The homotopy qualification is essential. No quadratic of this form
takes zero to one and then one to three. -/
theorem not_surjective_escapeConfiguration (n : ℕ) : ¬ Surjective (escapeConfiguration n) := by
  let t : PlaneTriples.Space := ⟨(0, 1, 3), by norm_num [PlaneTriples.region]⟩
  intro hs
  obtain ⟨x, hx⟩ := hs t
  have h₀ : escapeTerm n x = 0 := congrArg (fun t ↦ t.val.1) hx
  have h₁ : escapeTerm (n + 1) x = 1 := congrArg (fun t ↦ t.val.2.1) hx
  have h₂ : escapeTerm (n + 2) x = 3 := congrArg (fun t ↦ t.val.2.2) hx
  rw [escapeTerm_succ, h₁] at h₂
  rw [escapeTerm_succ, h₀] at h₁
  change 0 ^ 2 + x.val.1 = 1 at h₁
  change 1 ^ 2 + x.val.1 = 3 at h₂
  norm_num at h₁
  norm_num [h₁] at h₂


end TopologyByExample
