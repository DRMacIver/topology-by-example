/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Procyclic
public import TopologyByExample.Theorems.MaltsevCompact.CoverGroup
import Mathlib.Analysis.Normed.Module.Connected

/-!
# Pulling back the first-coordinate cyclic cover

The possible first coordinates of representatives of an orbit form a
finite fibre, on which the roots of unity act transitively. Across all
orbits these fibres give a compact regular cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Quaternion

theorem connected_Q : ConnectedSpace Q := by
  have hr : 1 < Module.rank ℝ ℍ := by
    rw [Quaternion.linearIsometryEquivTuple.toLinearEquiv.rank_eq,
      ← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  exact isConnected_iff_connectedSpace.mp (isConnected_sphere hr 0 zero_le_one)

theorem connected_orbit (m : ℕ) : ConnectedSpace (Orbit m) := by
  have := connected_Q
  have h := openQuotient_project (diagonal m)
  exact h.surjective.connectedSpace h.continuous

/-- The canonical projection onto the coset space. -/
def orbit (m : ℕ) : Power → Orbit m := project (diagonal m)

theorem continuous_orbit (m : ℕ) : Continuous (orbit m) :=
  (openQuotient_project _).continuous

variable {m : ℕ} {G : Type} [TopologicalSpace G]

theorem orbit_mul {a : ℕ → Circle} (ha : a ∈ coherent m) (x : Power) :
    orbit m (scalars a * x) = orbit m x := (project_eq _).mpr ⟨_, ⟨a, ha, rfl⟩, rfl⟩

theorem orbit_first {x y : Power} (he : orbit m x = orbit m y) :
    ∃ u : Circle, u ^ m = 1 ∧ x 0 = scalar u * y 0 := by
  obtain ⟨_, ⟨a, ha, rfl⟩, rfl⟩ := (project_eq _).mp he
  exact ⟨a 0, (ha 0).1, rfl⟩

/-- Pull back the cyclic cover over the first coordinate of the coset space. -/
def pullback (r : G → Orbit m) : Set (G × Q) :=
  {w | ∃ x, orbit m x = r w.1 ∧ x 0 = w.2}

namespace Pullback

variable {r : G → Orbit m}

theorem compact [CompactSpace G] (hr : Continuous r) : CompactSpace (pullback r) := by
  have := compact_Q
  have := hausdorff_orbit m
  let S := {p : G × Power | orbit m p.2 = r p.1}
  have hs : IsClosed S := isClosed_eq ((continuous_orbit m).comp continuous_snd)
    (hr.comp continuous_fst)
  let f := fun p : G × Power ↦ (p.1, p.2 0)
  have hf : Continuous f := continuous_fst.prodMk ((continuous_apply _).comp continuous_snd)
  have he : pullback r = f '' S := by
    ext w
    constructor
    · rintro ⟨x, hx, hey⟩
      exact ⟨(w.1, x), hx, Prod.ext rfl hey⟩
    · rintro ⟨⟨g, x⟩, hx, rfl⟩
      exact ⟨x, hx, rfl⟩
  rw [← isCompact_iff_compactSpace, he]
  exact hs.isCompact.image hf

/-- Projection to the base of the pullback. -/
def base (w : pullback r) := w.val.1

/-- Projection to the covering sphere. -/
def coord (w : pullback r) := w.val.2

theorem continuous_base : Continuous (base (r := r)) := continuous_subtypeVal.fst
theorem continuous_coord : Continuous (coord (r := r)) := continuous_subtypeVal.snd

omit [TopologicalSpace G] in
theorem ext {x y : pullback r} (hb : base x = base y) (hc : coord x = coord y) :
    x = y := Subtype.ext (Prod.ext hb hc)

/-- Rotating the second coordinate is a deck transformation. -/
def deck (hm : 0 < m) {u : Circle} (hu : u ^ m = 1) (w : pullback r) : pullback r :=
  ⟨(base w, scalar u * coord w), by
    obtain ⟨a, ha, h0⟩ := coherent_first hm hu
    obtain ⟨x, hx, e⟩ := w.property
    have he : (scalars a * x) 0 = scalar u * coord w := by
      change scalar (a 0) * x 0 = _
      rw [h0, e]
      rfl
    exact ⟨_, (orbit_mul ha x).trans hx, he⟩⟩

theorem continuous_deck (hm : 0 < m) {u : Circle} (hu : u ^ m = 1) :
    Continuous (deck (r := r) hm hu) :=
  (continuous_base.prodMk (continuous_const.mul continuous_coord)).subtype_mk _

omit [TopologicalSpace G] in
theorem fibre {x y : pullback r} (h : base x = base y) :
    ∃ u : Circle, u ^ m = 1 ∧ coord x = scalar u * coord y := by
  obtain ⟨a, ha, ea⟩ := x.property
  obtain ⟨b, hb, eb⟩ := y.property
  obtain ⟨u, hu, he⟩ := orbit_first (ha.trans ((congrArg r h).trans hb.symm))
  exact ⟨u, hu, by unfold coord; rw [← ea, ← eb, he]⟩

private theorem finite_apart {J : Type} [Group J] [TopologicalSpace J]
    [T2Space J] [IsTopologicalGroup J] {S : Set J} (hs : S.Finite) :
    ∃ U : Set J, IsOpen U ∧ (1 : J) ∈ U ∧ ∀ x y z : J, y * x⁻¹ ∈ U →
      z * x⁻¹ ∈ U → y * z⁻¹ ∈ S → y = z := by
  have ho := (hs.sdiff (t := {1})).isClosed.isOpen_compl.preimage
    (show Continuous (fun p : J × J ↦ p.1 * p.2⁻¹) from continuous_fst.mul continuous_snd.inv)
  have hx : (1 : J) * (1 : J)⁻¹ ∈ (S \ {1})ᶜ := by
    rw [mul_inv_cancel]
    exact fun h ↦ h.2 rfl
  obtain ⟨V, W, hv, hv', hw, hw', hsub⟩ := mem_nhds_prod_iff'.mp (ho.mem_nhds
    (show ((1 : J), 1) ∈ _ from hx))
  refine ⟨V ∩ W, hv.inter hw, ⟨hv', hw'⟩, fun x y z hy hz he ↦ ?_⟩
  have hn := hsub (show (y * x⁻¹, z * x⁻¹) ∈ V ×ˢ W from ⟨hy.1, hz.2⟩)
  change y * x⁻¹ * (z * x⁻¹)⁻¹ ∈ (S \ {1})ᶜ at hn
  rw [mul_inv_rev, inv_inv, ← mul_assoc, inv_mul_cancel_right] at hn
  by_contra hne
  exact hn ⟨he, mt mul_inv_eq_one.mp hne⟩

/-- Uniform separation of the finite cyclic action gives a regular cover. -/
theorem regular (r : G → Orbit m) (hm : 0 < m) : RegularCover (base (r := r)) := by
  refine ⟨continuous_base, fun g ↦ ?_, fun x y h ↦ ?_, ?_⟩
  · obtain ⟨x, hx⟩ := (openQuotient_project (diagonal m)).surjective (r g)
    exact ⟨⟨(g, x 0), x, hx, rfl⟩, rfl⟩
  · obtain ⟨u, hu, he⟩ := fibre h.symm
    exact ⟨_, continuous_deck hm hu, ext h he.symm, fun _ ↦ rfl⟩
  · obtain ⟨U, ho, h1, hu⟩ := finite_apart ((finite_roots hm).image scalar)
    let j := fun p : pullback r × pullback r ↦ coord p.2 * (coord p.1)⁻¹
    have hj : Continuous j := (continuous_coord.comp continuous_snd).mul
      (continuous_coord.comp continuous_fst).inv
    refine ⟨j ⁻¹' U, ho.preimage hj, fun x ↦ ?_, fun x y z hy hz e ↦ ?_⟩
    · change coord x * (coord x)⁻¹ ∈ U
      rwa [mul_inv_cancel]
    · obtain ⟨u, h, he⟩ := fibre e
      refine ext e (hu (coord x) (coord y) (coord z) hy hz ⟨u, h, ?_⟩)
      rw [he, mul_inv_cancel_right]

end Pullback

end TopologyByExample.MaltsevCompact
