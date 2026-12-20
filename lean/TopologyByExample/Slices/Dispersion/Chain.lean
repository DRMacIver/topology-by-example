/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.PetalsLocal
public import TopologyByExample.Spaces.BouquetCore
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.TypeStar

/-!
# Pinching a neighbourhood in each circle

We compare the uniform countable bouquet of circles with the CW bouquet.
The natural bijection is continuous from the weak topology to the uniform
one. In the reverse direction we pinch a uniform neighbourhood of the root
to a single point, using a pointed contraction on the circle and a cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.PilotChain

open PilotPetals WedgeAt

/-- The uniform bouquet of countably many circles. -/
abbrev Space := PilotPetals.Space (1 : Circle)

/-- Rotate an open real-line chart so that it contains the basepoint. -/
theorem pointed : ∃ U : Set Circle, IsOpen U ∧
    ∃ hu : 1 ∈ U, Nonempty (PointedContraction (⟨1, hu⟩ : U)) := by
  obtain ⟨φ⟩ := Circle.nonempty_onePoint_real_homeomorph
  let c := (φ ((0 : ℝ) : OnePoint ℝ))⁻¹
  let e (t : ℝ) := c * φ (t : OnePoint ℝ)
  have he : IsOpenEmbedding e := (Homeomorph.mulLeft c).isOpenEmbedding.comp
    (φ.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)
  have hm : 1 ∈ range e := ⟨0, by simp [e, c]⟩
  exact ⟨_, he.isOpen_range, hm, ⟨chartContraction _ he.isEmbedding.toHomeomorph.symm⟩⟩

/-- A homotopy starting with the collapse of a neighbourhood of the basepoint. -/
theorem pinch : ∃ H : C(I × Circle, Circle), (∀ x, H (1, x) = x) ∧
    (∀ t, H (t, 1) = 1) ∧ ∀ᶠ x in 𝓝 (1 : Circle), H (0, x) = 1 := by
  classical
  obtain ⟨U, hu, ho, ⟨h⟩⟩ := pointed
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds ho)
  obtain ⟨L, hl, hlc, hlk⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hk)
  obtain ⟨g, hg₀, hg₁, hgb⟩ := exists_continuous_zero_one_of_isClosed
    hlc isOpen_interior.isClosed_compl (disjoint_compl_right.mono_left hlk)
  let f : C(Circle, I) := ⟨fun x ↦ ⟨g x, hgb x⟩, g.continuous.subtype_mk _⟩
  let F (p : I × Circle) : Circle := if hx : p.2 ∈ U then
      (h.map (max p.1 (f p.2), ⟨p.2, hx⟩)).val else p.2
  have hF : Continuous F := by
    let S : Set (I × Circle) := Prod.snd ⁻¹' U
    let T : Set (I × Circle) := Prod.snd ⁻¹' Kᶜ
    have he : S ∪ T = univ := eq_univ_of_forall fun z ↦
      or_iff_not_imp_right.mpr fun hz ↦ hku (by_contra hz)
    rw [← continuousOn_univ, ← he]
    refine ContinuousOn.union_of_isOpen ?_ ?_ (hu.preimage continuous_snd)
      (hkc.isOpen_compl.preimage continuous_snd)
    · rw [continuousOn_iff_continuous_domRestrict]
      let k (p : S) : U := ⟨p.val.2, p.property⟩
      have hk' : Continuous k := (continuous_snd.comp continuous_subtypeVal).subtype_mk _
      have eq : S.domRestrict F =
          fun p : S ↦ (h.map (max p.val.1 (f p.val.2), k p)).val :=
        funext fun p ↦ dite_eq_left p.property
      rw [eq]
      exact continuous_subtypeVal.comp (h.map.continuous.comp
        (((continuous_fst.comp continuous_subtypeVal).max
          (f.continuous.comp (continuous_snd.comp continuous_subtypeVal))).prodMk hk'))
    · refine continuous_snd.continuousOn.congr ?_
      intro p hp
      have eq : f p.2 = 1 := Subtype.ext (hg₁ (fun h ↦ hp (interior_subset h)))
      unfold F
      split
      · rw [eq, max_eq_right unitInterval.le_one', h.finish]
      · rfl
  refine ⟨⟨F, hF⟩, ?_, ?_, ?_⟩
  · intro x
    change F (1, x) = x
    unfold F
    split
    · rw [max_eq_left unitInterval.le_one', h.finish]
    · rfl
  · intro t
    change F (t, 1) = 1
    simp only [F, dite_eq_left ho, h.fixed]
  · filter_upwards [hl] with x hx
    have hx' : x ∈ U := hku (interior_subset (hlk hx))
    have eq : f x = 0 := Subtype.ext (hg₀ hx)
    change F (0, x) = 1
    simp only [F, dite_eq_left hx', eq, max_self, h.start]

/-- Every circle of the weak bouquet takes one to the centre. -/
theorem circle_one (i : ℕ) : Bouquet.petalCircle i 1 = Bouquet.center := by
  have h : (1 : Circle) = Bouquet.unitToCircle 0 := by simp [Bouquet.unitToCircle]
  rw [h, Bouquet.petalCircle_unitToCircle, Bouquet.petal_zero]

/-- Every point of the CW bouquet belongs to a circle. -/
theorem weak_cover (z : Bouquet ℕ) : ∃ i, z ∈ range (Bouquet.petalCircle i) := by
  cases z with
  | center => exact ⟨0, 1, circle_one _⟩
  | pt i r =>
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    exact ⟨i, Bouquet.unitToCircle t, (Bouquet.petalCircle_unitToCircle i t).trans
      (Bouquet.petal_of_mem_Ioo i r.property.1 r.property.2)⟩

/-- The continuous bijection from the weak bouquet to the uniform bouquet. -/
def forget : Bouquet ℕ → Space
  | .center => root 1
  | .pt i r => petal 1 i (Bouquet.unitToCircle ⟨r.val, r.property.1.le, r.property.2.le⟩)

/-- The characteristic path maps to the corresponding uniform petal. -/
theorem forget_petal (i : ℕ) (t : I) :
    forget (Bouquet.petal i t) = petal 1 i (Bouquet.unitToCircle t) := by
  by_cases h : 0 < t.val ∧ t.val < 1
  · rw [Bouquet.petal_of_mem_Ioo _ h.1 h.2]; rfl
  rw [Bouquet.petal_of_not_mem_Ioo _ h]
  have ht : t = 0 ∨ t = 1 := by
    by_cases e : t = 0
    · exact Or.inl e
    exact Or.inr (by_contra fun h' ↦ h ⟨unitInterval.pos_iff_ne_zero.mpr e,
      lt_of_le_of_ne (unitInterval.le_one _) (fun e ↦ h' (Subtype.ext e))⟩)
  have he : Bouquet.unitToCircle t = 1 := by
    rcases ht with rfl | rfl
    · simp [Bouquet.unitToCircle]
    · simp [Bouquet.unitToCircle, Circle.exp_two_pi]
  rw [he, petal_root]
  rfl

/-- The natural map respects the parametrisation by whole circles. -/
theorem forget_circle (i : ℕ) (x : Circle) :
    forget (Bouquet.petalCircle i x) = petal 1 i x := by
  obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle x
  rw [Bouquet.petalCircle_unitToCircle, forget_petal]

/-- The weak topology tests continuity on each characteristic path. -/
theorem continuous_forget : Continuous forget := by
  refine (Bouquet.continuous_iff forget).mpr fun i ↦ ?_
  rw [show forget ∘ Bouquet.petal i = petal 1 i ∘ Bouquet.unitToCircle from
    funext (forget_petal i)]
  exact (continuous_petal _ _).comp Bouquet.continuous_unitToCircle

/-- The two bouquets have the same points. -/
def identify : Bouquet ℕ ≃ Space := Equiv.ofBijective forget (by
  constructor
  · intro z w he
    obtain ⟨i, x, rfl⟩ := weak_cover z
    obtain ⟨j, y, rfl⟩ := weak_cover w
    rw [forget_circle, forget_circle] at he
    have hxy : x = y := congrArg coord he
    subst y
    rcases eq_or_ne i j with rfl | hn
    · rfl
    have hx : x = 1 := (proj_petal (o := (1 : Circle)) i x).symm.trans
      ((congrArg (proj i) he).trans (proj_petal_ne hn x))
    rw [hx, circle_one, circle_one]
  · intro z
    obtain ⟨i, x, rfl⟩ := cover z
    exact ⟨_, forget_circle i x⟩)

/-- The bijection maps weak petals to uniform petals. -/
theorem identify_circle (i : ℕ) (x : Circle) :
    identify (Bouquet.petalCircle i x) = petal 1 i x := forget_circle i x

/-- The inverse bijection maps uniform petals to weak petals. -/
theorem identify_petal (i : ℕ) (x : Circle) :
    identify.symm (petal 1 i x) = Bouquet.petalCircle i x :=
  identify.symm_apply_eq.mpr (forget_circle i x).symm

end TopologyByExample.PilotChain
