/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Theorems.PaintedClasses
public import TopologyByExample.Theorems.PaintedTransfer
public import TopologyByExample.Theorems.PrivateHomotopy
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Spaces.BeadHigman
import TopologyByExample.Spaces.HigmanDismantling
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# A semiregular model of the Higman order with a unique closed point

Add two private leaves over each original point and distinguish the
resulting points by odd multiplicities. Use a single copy of one closed
point. The space is finite and semiregular and retains the homotopy
type of the opposite four-block order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PointedHigman

open CWComplexes FinitePoset.HigmanAspherical

/-- The private extension of the opposite four-block order. -/
abbrev Base := PrivateExtension hopCode.Space

theorem finiteBase : Finite Base := by
  let f (p : hopCode.Space × Option Bool) : Base := match p.2 with
    | none => .base p.1
    | some b => .leaf p.1 b
  apply Finite.of_surjective f
  intro z
  cases z with
  | base x => exact ⟨(x, none), rfl⟩
  | leaf x b => exact ⟨(x, some b), rfl⟩

theorem closed_point : ∃ x : hopCode.Space, IsClosed ({x} : Set hopCode.Space) := by
  have : Nonempty hopCode.Space := ⟨hopPoint⟩
  exact hasClosedPoint_of_compactSpace_t0Space.exists_isClosed

/-- A closed point of the original order, retained in the private extension. -/
def origin : Base := .base closed_point.choose

theorem closed_origin : IsClosed ({origin} : Set Base) := by
  simpa only [image_singleton, origin] using
    PrivateExtension.embedding.isClosedMap _ closed_point.choose_spec

attribute [local instance] finiteBase

/-- Give the origin no extra copies and use distinct positive even counts elsewhere. -/
def extra (y : Base) : ℕ := by
  classical
  exact if y = origin then 0 else 2 * ((Countable.exists_injective_nat Base).choose y + 1)

private theorem extra_zero {y : Base} : extra y = 0 ↔ y = origin := by
  unfold extra
  split <;> simp_all

theorem injective : Function.Injective extra := by
  intro x y h
  unfold extra at h
  by_cases hx : x = origin
  · rw [ite_eq_left hx] at h
    exact hx.trans (extra_zero.mp h.symm).symm
  by_cases hy : y = origin
  · rw [ite_eq_left hy] at h
    exact (extra_zero.mp h).trans hy.symm
  rw [ite_eq_right hx, ite_eq_right hy] at h
  apply (Countable.exists_injective_nat Base).choose_spec
  omega

/-- The space with the prescribed multiplicities. -/
abbrev Space := PaintedCopies.Space extra

open PaintedCopies (project sectionMap same_fibre singleton_iff)

theorem nonempty : Nonempty Space := ⟨sectionMap extra origin⟩

theorem finite : Finite Space := by
  exact inferInstanceAs (Finite (Σ y : Base, Fin (extra y + 1)))

theorem distinct : ClassSize.Distinct Space := PaintedCopies.distinct injective

theorem odd (x : Space) : Odd (Nat.card ↥{z : Space | Inseparable z x}) := by
  rw [PaintedCopies.class_card]
  unfold extra
  split
  · exact ⟨0, rfl⟩
  · exact ⟨_, rfl⟩

theorem semiregular : SemiregularSpace Space := PaintedCopies.semiregular

theorem hasClosedPoint : HasClosedPoint Space := by
  let p := sectionMap extra origin
  have hs := (singleton_iff p).mpr (extra_zero.mpr rfl)
  have he : project ⁻¹' {origin} = ({p} : Set Space) :=
    Subset.antisymm (fun z hz ↦ hs z (same_fibre.mp hz)) (singleton_subset_iff.mpr rfl)
  exact ⟨p, he ▸ closed_origin.preimage PaintedCopies.inducing.continuous⟩

theorem uniqueClosed (x y : Space) (hx : IsClosed ({x} : Set Space))
    (hy : IsClosed ({y} : Set Space)) : x = y := by
  have h (z : Space) (hz : IsClosed ({z} : Set Space)) : project z = origin :=
    extra_zero.mp ((singleton_iff z).mp fun _ he ↦ (he.mem_closed_iff hz).mpr rfl)
  exact ((same_fibre.mp ((h x hx).trans (h y hy).symm)).mem_closed_iff hy).mpr rfl

theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have he := extra_zero.mp ((singleton_iff x).mp fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl)
  have ho := PaintedCopies.open_project _ hx
  rw [image_singleton, he] at ho
  have hm := ho.2 closed_point.choose (show origin ∈ ({origin} : Set Base) from rfl) false
  cases (show PrivateExtension.leaf closed_point.choose false = origin from hm)

/-- Both projections have sections that are homotopy inverses. -/
def equiv : ContinuousMap.HomotopyEquiv Space hopCode.Space :=
  (PaintedCopies.projectionEquiv extra).trans (PrivateExtension.homotopyEquiv _)

theorem acyclic : AcyclicSpace Space :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr hop_acyclic

theorem aspherical : AsphericalSpace Space :=
  (asphericalSpace_iff_of_homotopyEquiv equiv).mpr asphericalSpace_hop

theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ hop_nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mpr
    FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical

end TopologyByExample.PointedHigman
