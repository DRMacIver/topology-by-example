/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Cover
public import TopologyByExample.Spaces.Octagon.PavingProduct
public import TopologyByExample.Theorems.TwistedTorus.BaseCells

/-!
# Characteristic maps of a flat bundle

Choose one lift of each characteristic disk of the base. A cell in the
total space is obtained by multiplying a lifted disk by a fibre tile
and projecting. The lifts make the interior labels unambiguous. On a
boundary the fibre coordinate may change by a group element, which has
to preserve its cell dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Metric Topology CWOctagon TwistedTorus

variable {Γ U X F ι : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [TopologicalSpace F] [MulAction Γ U] [MulAction Γ F] {p : U → X}
  (hp : IsQuotientCoveringMap p Γ) [CWComplex (univ : Set X)] {d : F → ℕ}
  (t : ι → Tile d) (ht : ∀ y : F, ∃! i, y ∈ (t i).piece.cell)

/-- Total dimension of a pair of cells. -/
def dim (i : BaseCell X × ι) := i.1.1 + (t i.2).piece.dim

/-- Product coordinates on a disk in the sum of the dimensions. -/
def blocks (i : BaseCell X × ι) :
    (Fin (dim t i) → ℝ) ≃ᵢ (Fin i.1.1 → ℝ) × (Fin (t i.2).piece.dim → ℝ) :=
  Tile.blocks i.1.1 (t i.2).piece.dim

/-- The characteristic map for a pair of cells. -/
def param (i : BaseCell X × ι) (x : Fin (dim t i) → ℝ) : Total Γ U F :=
  mk Γ (baseMap hp i.1 (blocks t i x).1, (t i.2).piece.disk (blocks t i x).2)

theorem param_cont (i : BaseCell X × ι) :
    ContinuousOn (param hp t i) (closedBall 0 1) := by
  have hc : Continuous (mk Γ (U := U) (F := F)) := isQuotientMap_quotient_mk'.continuous
  have hs := (blocks t i).continuous
  refine hc.comp_continuousOn (ContinuousOn.prodMk ?_ ?_)
  · refine (base_cont hp i.1).comp hs.fst.continuousOn fun x hx ↦ ?_
    exact ((Tile.blocks_closed i.1.1 (t i.2).piece.dim x).mp hx).1
  exact ((t i.2).piece.disk.continuous.comp hs.snd).continuousOn

private theorem interior (i : BaseCell X × ι) (x : Fin (dim t i) → ℝ) :
    x ∈ ball 0 1 ↔ (blocks t i x).1 ∈ ball 0 1 ∧ (blocks t i x).2 ∈ ball 0 1 :=
  Tile.blocks_ball _ _ _

include ht in
theorem param_onto (z : Total Γ U F) : ∃ i x, x ∈ ball 0 1 ∧ param hp t i x = z := by
  obtain ⟨⟨u, v⟩, rfl⟩ := Quotient.mk_surjective z
  obtain ⟨b, x, hx, g, hg⟩ := base_onto hp u
  obtain ⟨j, ⟨y, hy, hv⟩, -⟩ := ht (g • v)
  let i := (b, j)
  refine ⟨i, (blocks t i).symm (x, y), ?_, ?_⟩
  · rw [interior, IsometryEquiv.apply_symm_apply]
    exact ⟨hx, hy⟩
  rw [param, IsometryEquiv.apply_symm_apply]
  exact mk_eq.mpr ⟨g, Prod.ext hg hv.symm⟩

private theorem unique {i j : BaseCell X × ι} {x : Fin (dim t i) → ℝ}
    {y : Fin (dim t j) → ℝ} (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1)
    (he : param hp t i x = param hp t j y) :
    i.1 = j.1 ∧ baseMap hp i.1 (blocks t i x).1 = baseMap hp j.1 (blocks t j y).1 ∧
      (t i.2).piece.disk (blocks t i x).2 = (t j.2).piece.disk (blocks t j y).2 := by
  obtain ⟨g, hg⟩ := mk_eq.mp he.symm
  have hb : g • baseMap hp i.1 (blocks t i x).1 = baseMap hp j.1 (blocks t j y).1 :=
    congrArg Prod.fst hg
  have hv : g • (t i.2).piece.disk (blocks t i x).2 =
      (t j.2).piece.disk (blocks t j y).2 := congrArg Prod.snd hg
  obtain ⟨h, rfl⟩ := base_unique hp ((interior t i x).mp hx).1 ((interior t j y).mp hy).1 hb
  rw [one_smul] at hb hv
  exact ⟨h, hb, hv⟩

include ht in
theorem param_same (i j : BaseCell X × ι) (x : Fin (dim t i) → ℝ) (y : Fin (dim t j) → ℝ)
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) (he : param hp t i x = param hp t j y) :
    i = j := by
  obtain ⟨h, -, hv⟩ := unique hp t hx hy he
  exact Prod.ext h ((ht _).unique ⟨_, ((interior t i x).mp hx).2, hv⟩
    ⟨_, ((interior t j y).mp hy).2, rfl⟩)

theorem param_inj (i : BaseCell X × ι) : InjOn (param hp t i) (ball 0 1) := by
  intro x hx y hy he
  obtain ⟨-, hb, hv⟩ := unique hp t hx hy he
  obtain ⟨hx₁, hx₂⟩ := (interior t i x).mp hx
  obtain ⟨hy₁, hy₂⟩ := (interior t i y).mp hy
  exact (blocks t i).injective (Prod.ext (base_inj hp hx₁ hy₁ hb)
    ((t i.2).piece.inj hx₂ hy₂ hv))

theorem param_lower [T2Space X] (ha : ∀ g : Γ, ∀ y : F, d (g • y) = d y)
    (i j : BaseCell X × ι) (x : Fin (dim t i) → ℝ) (y : Fin (dim t j) → ℝ)
    (hx : x ∈ sphere 0 1) (hy : y ∈ ball 0 1) (he : param hp t i x = param hp t j y) :
    dim t j < dim t i := by
  obtain ⟨hy₁, hy₂⟩ := (interior t j y).mp hy
  obtain ⟨g, hg⟩ := mk_eq.mp he.symm
  have hb : g • baseMap hp i.1 (blocks t i x).1 = baseMap hp j.1 (blocks t j y).1 :=
    congrArg Prod.fst hg
  have hv : g • (t i.2).piece.disk (blocks t i x).2 =
      (t j.2).piece.disk (blocks t j y).2 := congrArg Prod.snd hg
  have h := (t j.2).level _ ⟨_, hy₂, rfl⟩
  rw [← hv, ha] at h
  rw [dim, dim, ← h]
  rcases (Tile.blocks_sphere i.1.1 (t i.2).piece.dim x).mp hx with h | h
  · refine Nat.add_lt_add_of_lt_of_le ?_ ((t i.2).bound ⟨_, h.2, rfl⟩)
    obtain ⟨-, hu⟩ := base_bound hp (sphere_subset_closedBall h.1) hy₁ hb
    exact lt_of_not_ge (fun he ↦ (mem_ball.mp (hu he)).ne (mem_sphere.mp h.1))
  exact Nat.add_lt_add_of_le_of_lt (base_bound hp h.1 hy₁ hb).1
    ((t i.2).lower _ ⟨_, h.2, rfl⟩)

end TopologyByExample.FlatBundle
