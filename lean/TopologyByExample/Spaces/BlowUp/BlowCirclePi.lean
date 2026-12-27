/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandlePi
public import TopologyByExample.Spaces.BlowUp.BlowCircle
public import TopologyByExample.Theorems.FreeProductFundamentalGroup
import TopologyByExample.Spaces.CWCircleBase

/-!
# The fundamental group of the circle handle

The disjoint-pair manifold has the fundamental group of the original
order complex. Taking the connected sum with the circle product adds
a free generator and blowing up preserves it. Abelianising adds one
copy of the integers to the first integral homology group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open scoped Monoid.Coprod

namespace TopologyByExample.BlowUp.Around.CircleHandle

open CWComplexes CWManifolds McCord

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

attribute [local instance] compact_original t2_original path_original homogeneous_original
  path Around.path

/-- The fundamental group acquires a free circle factor. -/
theorem circle (z : T P r) (x : Realization P) (t : Circle) :
    Nonempty (FundamentalGroup (T P r) z ≃*
      (FundamentalGroup (Realization P) x ∗ FundamentalGroup Circle t)) := by
  obtain ⟨u⟩ := Around.nonempty P r
  let b := ball P r
  obtain ⟨e⟩ := (data P r).circle (odd P r).pos z (down b u) t
  let d := (BlowUp.fundamentalGroup b (chart_original P r) (odd P r).pos u).symm
  obtain ⟨p, ⟨a⟩⟩ := Around.pi P r u
  let g := (d.trans a).trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p x)
  exact ⟨e.trans (g.coprodCongr (MulEquiv.refl _))⟩

/-- The fundamental group of the order complex with one free generator added. -/
theorem pi (z : T P r) (x : Realization P) :
    Nonempty (FundamentalGroup (T P r) z ≃*
      (FundamentalGroup (Realization P) x ∗ Multiplicative ℤ)) := by
  obtain ⟨f⟩ := circle P r z x 1
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  exact ⟨f.trans ((MulEquiv.refl _).coprodCongr e)⟩

/-- The first integral homology of the order complex with one free generator added. -/
theorem firstHomology :
    Nonempty (SingularHomology ℤ (T P r) 1 ≃ₗ[ℤ] (SingularHomology ℤ (Realization P) 1 × ℤ)) := by
  obtain ⟨e⟩ := circle P r (Classical.arbitrary _) (Classical.arbitrary _) 1
  let f := (FreeProductGroup.firstHomology e).toAddEquiv
  let g := (singularHomologyCircleEquiv ℤ).2.1.toAddEquiv
  exact ⟨(f.trans ((AddEquiv.refl _).prodCongr g)).toIntLinearEquiv⟩

theorem not_first : ¬TrivialFirstHomologySpace (T P r) := by
  obtain ⟨e⟩ := circle P r (Classical.arbitrary _) (Classical.arbitrary _) 1
  exact fun h ↦ circle_not_trivialFirstHomology ((FreeProductGroup.first e).mp h).2

theorem not_finite : ¬FiniteFundamentalGroupSpace (T P r) := by
  obtain ⟨e⟩ := circle P r (Classical.arbitrary _) (Classical.arbitrary _) 1
  rw [FreeProductGroup.finite e]
  exact fun h ↦ h.elim (fun a ↦ circle_not_finiteFundamentalGroup a.2)
    (fun a ↦ circle_not_simplyConnected a.1)

theorem abelian_iff :
    AbelianFundamentalGroupSpace (T P r) ↔ SimplyConnectedSpace (Realization P) := by
  obtain ⟨e⟩ := circle P r (Classical.arbitrary _) (Classical.arbitrary _) 1
  rw [FreeProductGroup.abelian e]
  exact ⟨fun h ↦ h.elim And.left (fun a ↦ (circle_not_simplyConnected a.1).elim),
    fun h ↦ Or.inl ⟨h, circle_abelianFundamentalGroup⟩⟩

theorem torsionFree_iff :
    TorsionFreeFundamentalGroupSpace (T P r) ↔
      TorsionFreeFundamentalGroupSpace (Realization P) := by
  obtain ⟨e⟩ := circle P r (Classical.arbitrary _) (Classical.arbitrary _) 1
  rw [FreeProductGroup.torsionFree e]
  exact ⟨And.left, fun h ↦ ⟨h, circle_torsionFreeFundamentalGroup⟩⟩

end TopologyByExample.BlowUp.Around.CircleHandle
