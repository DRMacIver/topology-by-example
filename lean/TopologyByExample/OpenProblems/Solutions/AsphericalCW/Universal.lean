/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.PathCover

/-!
# Monodromy and deck translations of the path-class covering

The lift of a path follows its successive initial segments. Thus the
monodromy is concatenation on the right, which determines each projected
path class from its lifted endpoints. Prefixing by inverse loops on the left
gives a free action of the fundamental group on this simply connected cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

namespace PathCover

variable {x y z : X}

private theorem mk_inj {a b : Path.Homotopic.Quotient x y}
    (h : (⟨y, a⟩ : PathCover x) = ⟨y, b⟩) : a = b := by
  simpa using h

private theorem mk_cast (a : Path.Homotopic.Quotient x y) (h : z = y) :
    (⟨z, a.cast rfl h⟩ : PathCover x) = ⟨y, a⟩ := by
  subst z
  simp

private theorem trans_cast (a : Path.Homotopic.Quotient x y)
    (b : Path.Homotopic.Quotient y z) {u v} (hu : u = y) (hv : v = z) :
    (a.cast rfl hu).trans (b.cast hu hv) = (a.trans b).cast rfl hv := by
  subst u v
  simp

/-- The lift obtained by continuing a path class along the successive initial
segments of a path. -/
def initial (a : Path.Homotopic.Quotient x y) (p : Path y z) (t : I) : PathCover x :=
  ⟨p t, (a.cast rfl p.source).trans (.mk (p.subpath 0 t))⟩

theorem initial_zero (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    initial a p 0 = ⟨y, a⟩ := by
  simp only [initial, Path.subpath_self, Path.Homotopic.Quotient.mk_refl,
    Path.Homotopic.Quotient.trans_refl]
  exact mk_cast _ _

theorem initial_one (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    initial a p 1 = ⟨z, a.trans (.mk p)⟩ := by
  simp only [initial, Path.subpath_zero_one, Path.Homotopic.Quotient.mk_cast, trans_cast]
  exact mk_cast _ _

theorem continuous_initial (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    Continuous (initial a p) := by
  refine continuous_def.mpr fun S hS ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨V, hV, hv⟩ := hS (initial a p t) ht
  have hue : ∀ᶠ s in 𝓝 t, uIcc t s ⊆ p ⁻¹' V :=
    tendsto_smallSets_iff.mp (tendsto_const_nhds.uIcc tendsto_id)
      _ (p.continuous.continuousAt.preimage_mem_nhds hV)
  filter_upwards [hue] with s hs
  have hsub : range (p.subpath t s) ⊆ V := by
    rw [Path.range_subpath]
    exact image_subset_iff.mpr hs
  have he := hv (p.subpath t s) (range_subset_iff.mp hsub)
  simpa only [mem_preimage, initial, follow, Path.Homotopic.Quotient.trans_assoc,
    Path.Homotopic.mk_subpath_trans_mk_subpath] using he

instance : PathConnectedSpace (PathCover x) where
  nonempty := ⟨⟨x, .refl x⟩⟩
  joined e f := by
    have h : ∀ z : PathCover x, Joined (⟨x, .refl x⟩ : PathCover x) z := by
      rintro ⟨y, p⟩
      induction p using Path.Homotopic.Quotient.ind with
      | mk p =>
        exact ⟨⟨⟨initial (.refl x) p, continuous_initial _ _⟩, initial_zero _ _,
          (initial_one _ _).trans (by simp)⟩⟩
    exact (h e).symm.trans (h f)

section

variable (hc : IsCoveringMap (proj (x := x)))

include hc in
private theorem monodromy (a : Path.Homotopic.Quotient x y)
    (b : Path.Homotopic.Quotient y z) :
    (hc.monodromy b ⟨⟨y, a⟩, rfl⟩).val = ⟨z, a.trans b⟩ := by
  induction b using Path.Homotopic.Quotient.ind with
  | mk p =>
    exact (hc.monodromy_eq_apply_one
      (Γ := ⟨initial a p, continuous_initial a p⟩) rfl (initial_zero a p)).trans (initial_one a p)

include hc in
private theorem endpoint (e f : PathCover x) (p : Path.Homotopic.Quotient e f) :
    e.route.trans (p.map ⟨proj, hc.continuous⟩) = f.route := by
  apply mk_inj
  exact (monodromy hc e.route _).symm.trans (congrArg Subtype.val (hc.monodromy_map p))

include hc in
/-- Each lifted path class is determined by its pair of endpoints. -/
theorem simplyConnected_of_covering : SimplyConnectedSpace (PathCover x) := by
  refine simply_connected_iff_paths_homotopic.mpr ⟨inferInstance, fun e f ↦ ⟨fun p q ↦ ?_⟩⟩
  have he := (endpoint hc e f p).trans (endpoint hc e f q).symm
  apply hc.injective_path_homotopic_map
  simpa only [← Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
    Path.Homotopic.Quotient.refl_trans] using congrArg e.route.symm.trans he

end

/-- Left action by prefixing the inverse loop, with multiplication of loops
taken in categorical order. -/
instance : MulAction (FundamentalGroup X x) (PathCover x) where
  smul g e := ⟨e.proj, (g⁻¹).asHom.trans e.route⟩
  one_smul e := by
    change (⟨e.proj, ((1 : FundamentalGroup X x)⁻¹).asHom.trans e.route⟩ : PathCover x) = e
    rw [inv_one]
    exact congrArg (PathCover.mk e.proj) (Path.Homotopic.Quotient.refl_trans e.route)
  mul_smul g h e := by
    change (⟨e.proj, ((g * h)⁻¹).asHom.trans e.route⟩ : PathCover x) =
      ⟨e.proj, (g⁻¹).asHom.trans ((h⁻¹).asHom.trans e.route)⟩
    rw [mul_inv_rev, ← Path.Homotopic.Quotient.trans_assoc]
    rfl

@[simp] theorem proj_smul (g : FundamentalGroup X x) (e : PathCover x) :
    (g • e).proj = e.proj := rfl

instance : ContinuousConstSMul (FundamentalGroup X x) (PathCover x) where
  continuous_const_smul g := by
    refine continuous_def.mpr fun S hS e he ↦ ?_
    obtain ⟨V, hV, hv⟩ := hS (g • e) he
    refine ⟨V, hV, ?_⟩
    intro z p hp
    have h : g • e.follow p = (g • e).follow p := by
      change (⟨z, g.asHom.symm.trans (e.route.trans (.mk p))⟩ : PathCover x) =
        ⟨z, (g.asHom.symm.trans e.route).trans (.mk p)⟩
      rw [Path.Homotopic.Quotient.trans_assoc]
    change g • e.follow p ∈ S
    rw [h]
    exact hv p hp

instance : IsCancelSMul (FundamentalGroup X x) (PathCover x) where
  right_cancel' g h e he := by
    have eq := mk_inj (a := g.asHom.symm.trans e.route)
      (b := h.asHom.symm.trans e.route) he
    have he' : g.asHom.symm = h.asHom.symm := by
      simpa using congrArg (·.trans e.route.symm) eq
    apply inv_injective
    exact congrArg FundamentalGroup.fromPath he'

end PathCover


end TopologyByExample.AsphericalCW
