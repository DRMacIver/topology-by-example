/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.BoundedCoord
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.FiniteLabels

/-!
# Finite pointwise controls on realized coordinates

A coordinate projection of the Stone–Čech compactification may have points outside the
image of the original space. On the realized points, members of the chosen function family
can still be read as real-valued functions. Finite controls for the original topology
descend to these coordinates. Iterated blends permit a prescribed change at a single
point of any finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

variable {X P : Type} [TopologicalSpace X]

/-- A continuous reading of a pointwise space has finite control sets in any representation
of a chosen family by functions on the realized coordinates. -/
theorem tubes_on_family {Z : Type} (f : Z → CpSpace X) (q : X → P) (read : Z → P → ℝ)
    (values : ∀ z x, read z (q x) = (f z).val x)
    (o : CpSpace X → ℝ) (ho : Continuous o) : CompactLabels0015.Tubes read (o ∘ f) := by
  classical
  intro w ε he
  let U := o ⁻¹' Metric.ball (o (f w)) ε
  have hu : U ∈ 𝓝 (f w) := ho.continuousAt (Metric.ball_mem_nhds _ he)
  rw [show 𝓝 (f w) = comap (fun g : CpSpace X ↦ g.val) (𝓝 (f w).val) from
    nhds_subtype {g : X → ℝ | Continuous g} (f w)] at hu
  obtain ⟨V, hV, sub⟩ := mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨T, s, hs, cover⟩ := hV
  choose r hr hsub using fun x ↦ Metric.mem_nhds_iff.mp (hs x)
  let D := insert (1 : ℝ) (T.image r)
  have ne : D.Nonempty := Finset.insert_nonempty ..
  have pos : 0 < D.min' ne := by
    rcases Finset.mem_insert.mp (D.min'_mem ne) with h | h
    · rw [h]; norm_num
    · obtain ⟨x, _, h⟩ := Finset.mem_image.mp h
      rw [← h]; exact hr x
  refine ⟨T.image q, D.min' ne, pos, fun z hz ↦ ?_⟩
  apply sub
  apply cover
  intro x hx
  apply hsub x
  have near := hz (q x) (Finset.mem_image_of_mem _ hx)
  rw [values, values] at near
  exact near.trans_le (D.min'_le _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx)))

/-- The points of the compact coordinate image represented by points of the original space. -/
abbrev realized (B : Set (CpSpace (StoneCech X))) :=
  range (fun x : X ↦ project B (stoneCechUnit x))

/-- Project an original point into the realized coordinate image. -/
def point (B : Set (CpSpace (StoneCech X))) (x : X) : realized B :=
  ⟨project B (stoneCechUnit x), mem_range_self x⟩

/-- Read a function at a representative of a realized point. -/
noncomputable def reading (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (p : realized B) : ℝ :=
  f.val p.prop.choose

/-- A compressed coordinate determines the value at every actual representative. -/
theorem reading_point (B : Set (CpSpace (StoneCech X))) (f : CpSpace X)
    (h : BoundedCoord0015.lift f ∈ B) (x : X) : reading B f (point B x) = f.val x :=
  BoundedCoord0015.eq_of_projection_eq B f h (point B x).prop.choose_spec

/-- Every realized coordinate point has an original representative. -/
theorem point_rep (B : Set (CpSpace (StoneCech X))) (p : realized B) :
    ∃ x, point B x = p := ⟨p.prop.choose, Subtype.ext p.prop.choose_spec⟩

/-- A continuous scalar reading on a chosen family has finite controls on the realized points. -/
theorem tubes_realized (A : Set (CpSpace X)) (B : Set (CpSpace (StoneCech X)))
    (closed : ∀ f ∈ A, BoundedCoord0015.lift f ∈ B) (o : CpSpace X → ℝ) (ho : Continuous o) :
    CompactLabels0015.Tubes (fun f : A ↦ reading B f.val) (fun f : A ↦ o f.val) :=
  tubes_on_family Subtype.val (point B) _ (fun z x ↦ reading_point B z.val (closed _ z.prop) x) o ho

/-- Iterated blends can independently replace a value at one point of a finite set.
A switch need only separate two points at a time. A value already made equal to the target
persists through every subsequent blend. -/
theorem edit_of_blends {P K Z J : Type} [TopologicalSpace K]
    (p : Z → P → ℝ) (ι : P → K) (inj : Injective ι) (s : J → C(K, unitInterval))
    (sep : ∀ x y : K, x ≠ y → ∃ j, s j x = 0 ∧ s j y = 1)
    (mix : Z → Z → J → Z) (hm : ∀ u v j x, p (mix u v j) x =
      (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x) :
    CompactLabels0015.Edit p := by
  classical
  intro z w x T
  induction T using Finset.induction_on with
  | empty => exact ⟨z, rfl, by simp⟩
  | @insert t T _ ih =>
    obtain ⟨u, ux, hu⟩ := ih
    by_cases eq : t = x
    · exact ⟨u, ux, fun a ha hax ↦ hu a ((Finset.mem_insert.mp ha).resolve_left
        (fun h ↦ hax (h.trans eq))) hax⟩
    obtain ⟨j, jx, jt⟩ := sep (ι x) (ι t) (fun h ↦ eq (inj h).symm)
    refine ⟨mix u w j, by rw [hm, jx]; simp [ux], fun a ha hax ↦ ?_⟩
    rcases Finset.mem_insert.mp ha with rfl | ha
    · rw [hm, jt]; simp
    · rw [hm, hu a ha hax]; ring

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015
