/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.Linarith

/-!
# Approximate synchronization of interval maps

For a continuous interval map fixing both endpoints, any other interval map
can be followed to arbitrary accuracy after allowing backtracking on both
intervals. The first parameter still runs from zero to one. A fixed point
argument on the square forces a path through the open strip of approximate
coincidences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open unitInterval

private abbrev Square := Fin 2 → I

private theorem square_coincidence (u b : C(I, I)) (h₀ : u 0 = 0) (h₁ : u 1 = 1)
    (g : C(Square, I)) :
    ∃ x : Square, x 0 = g x ∧ u (x 1) = b (x 0) := by
  let d (x : Square) := (b (x 0)).val - (u (x 1)).val
  let F (x : Square) (i : Fin 2) :=
    if i = 0 then g x else projIcc (0 : ℝ) 1 zero_le_one ((x 1).val + d x)
  have hF : Continuous F := by
    apply continuous_pi
    intro i
    by_cases hi : i = 0
    · simpa only [F, ite_eq_left hi] using g.continuous
    · simp only [F, ite_eq_right hi, d]
      fun_prop
  obtain ⟨x, hx⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval 2).out F hF
  refine ⟨x, by simpa [F] using (congrFun hx 0).symm, ?_⟩
  have he : (F x 1).val = (x 1).val := congrArg (fun y : Square ↦ (y 1).val) hx
  simp only [F, one_ne_zero, ↓reduceIte, coe_projIcc] at he
  apply Subtype.ext
  rcases lt_trichotomy (d x) 0 with h | h | h
  · have hp : 0 < (x 1).val := by
      apply lt_of_le_of_ne (x 1).property.1
      intro h'
      unfold d at h
      rw [show x 1 = 0 from Subtype.ext h'.symm, h₀, show (0 : I).val = 0 from rfl, sub_zero] at h
      exact (b (x 0)).property.1.not_gt h
    exact False.elim (he.not_lt (max_lt hp (min_lt_of_right_lt (add_lt_of_neg_right _ h))))
  · exact (sub_eq_zero.mp h).symm
  · have hp : (x 1).val < 1 := by
      apply lt_of_le_of_ne (x 1).property.2
      intro h'
      unfold d at h
      rw [show x 1 = 1 from Subtype.ext h', h₁, show (1 : I).val = 1 from rfl] at h
      exact (b (x 0)).property.2.not_gt (sub_pos.mp h)
    exact False.elim (he.symm.not_lt (lt_max_of_lt_right (lt_min hp (lt_add_of_pos_right _ h))))

private theorem strip_path (u b : C(I, I)) (h₀ : u 0 = 0) (h₁ : u 1 = 1)
    (S : Set Square) (hS : IsOpen S) (hs : ∀ x : Square, u (x 1) = b (x 0) → x ∈ S) :
    ∃ x y : Square, x 0 = 0 ∧ y 0 = 1 ∧ JoinedIn S x y := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  by_contra! hn
  let A := {y : Square | ∃ x : Square, x 0 = 0 ∧ JoinedIn S x y}
  have ha : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    rintro y ⟨x, hx, he⟩
    exact Filter.mem_of_superset ((hS.pathComponentIn x).mem_nhds he)
      (fun z hz ↦ ⟨x, hx, hz⟩)
  have hb : IsOpen (S \ A) := by
    rw [isOpen_iff_mem_nhds]
    rintro y ⟨hy, hy'⟩
    refine Filter.mem_of_superset ((hS.pathComponentIn y).mem_nhds
      (mem_pathComponentIn_self hy)) ?_
    rintro z (hz : JoinedIn S y z)
    refine ⟨hz.target_mem, ?_⟩
    rintro ⟨x, hx, he⟩
    exact hy' ⟨x, hx, he.trans hz.symm⟩
  let K := {x : Square | u (x 1) = b (x 0)}
  let L := {x : Square | x 0 = 0} ∪ (K ∩ (S \ A)ᶜ)
  let R := {x : Square | x 0 = 1} ∪ (K ∩ Aᶜ)
  have hk : IsClosed K := isClosed_eq (u.continuous.comp (continuous_apply _))
    (b.continuous.comp (continuous_apply _))
  have hl : IsClosed L := (isClosed_eq (continuous_apply _) continuous_const).union
    (hk.inter hb.isClosed_compl)
  have hr : IsClosed R := (isClosed_eq (continuous_apply _) continuous_const).union
    (hk.inter ha.isClosed_compl)
  have hd : Disjoint R L := by
    rw [disjoint_left]
    rintro x (hx | ⟨hx, hx'⟩) (hy | ⟨hy, hy'⟩)
    · exact one_ne_zero ((show x 0 = 1 from hx).symm.trans hy)
    · have h : x ∈ A := Classical.byContradiction fun h ↦ hy' ⟨hs _ hy, h⟩
      obtain ⟨z, hz, he⟩ := h
      exact hn z x hz hx he
    · exact hx' ⟨x, hy, .refl (hs _ hx)⟩
    · exact hy' ⟨hs _ hy, hx'⟩
  obtain ⟨g, hg, hg', hg''⟩ := exists_continuous_zero_one_of_isClosed hr hl hd
  let f : C(Square, I) := ⟨fun x ↦ ⟨g x, hg'' x⟩, g.continuous.subtype_mk _⟩
  obtain ⟨x, hx, he⟩ := square_coincidence u b h₀ h₁ f
  have hxl (h : x ∈ L) : x 0 = 1 := hx.trans (Subtype.ext (hg' h))
  have hxr (h : x ∈ R) : x 0 = 0 := hx.trans (Subtype.ext (hg h))
  by_cases h : x ∈ A
  · have hl' : x ∈ L := .inr ⟨he, fun hz ↦ hz.2 h⟩
    exact one_ne_zero ((hxl hl').symm.trans (hxr (.inl (hxl hl'))))
  · have hr' : x ∈ R := .inr ⟨he, h⟩
    exact zero_ne_one ((hxr hr').symm.trans (hxl (.inl (hxr hr'))))

/-- Follow a continuous interval map through another one fixing the endpoints,
to arbitrary uniform accuracy, allowing backtracking. -/
theorem approximate_lift (u b : C(I, I)) (h₀ : u 0 = 0) (h₁ : u 1 = 1)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ a c : C(I, I), a 0 = 0 ∧ a 1 = 1 ∧ ∀ t, dist (u (c t)) (b (a t)) < ε := by
  let S := {x : Square | dist (u (x 1)) (b (x 0)) < ε}
  have hS : IsOpen S := isOpen_lt (by fun_prop) continuous_const
  obtain ⟨x, y, hx, hy, p, hp⟩ := strip_path u b h₀ h₁ S hS (fun x h ↦ by simpa [S, h] using hε)
  exact ⟨⟨fun t ↦ p t 0, (continuous_apply _).comp p.continuous⟩,
    ⟨fun t ↦ p t 1, (continuous_apply _).comp p.continuous⟩,
    by change p 0 0 = 0; rw [p.source, hx],
    by change p 1 0 = 1; rw [p.target, hy], hp⟩

end TopologyByExample.Hoehn
