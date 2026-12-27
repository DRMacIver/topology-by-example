/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Exclusion

/-!
# Small coordinate displacements

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable {T : Stage → Task D} {p : Stage → Entry X}
  {a : Stage} {x : Coordinate → X}

omit [TopologicalSpace X] in
private theorem small_image {Y : Type} {h : Y → Coordinate → X} (hh : Injective h)
    (δ : Y → X) (hH : #H < 𝔠) :
    #(δ '' (h ⁻¹' (H : Set (Coordinate → X)))) < 𝔠 := by
  let S := h ⁻¹' (H : Set (Coordinate → X))
  let e (y : S) : H := ⟨h y, y.property⟩
  have hi : Injective e := fun _ _ he ↦ Subtype.ext (hh (congrArg Subtype.val he))
  exact mk_image_le.trans_lt ((mk_le_of_injective hi).trans_lt hH)

/-- Provided the image is a group element, the successful diagonal
alternative is impossible. -/
theorem Process.shift (s : Process f d T p) (w : Wall f)
    {c : Code D} {i : Coordinate} (ha : T a = .inr (c, i))
    (e : built d p univ → built d p univ) (he : ∀ z, decode d c z.val = (e z).val i)
    (z : built d p univ) (hz : z.val ∉ built d p (Iio a))
    (hz' : (e z).val ∉ built d p (Iio a)) :
    (e z).val i + z.val i ∈ (fun y : Coordinate → X ↦ y i) ''
      (built d p (Iio a) : Set (Coordinate → X)) := by
  rcases (s a).diagonal c i ha with h | ⟨hb,hab⟩
  · by_contra hn
    apply h z.val (s.admissible w z.property hz)
    rw [he]
    intro y hy
    refine ⟨s.separated w (e z).property hz' i hy, fun hh ↦ hn ⟨y,hy,?_⟩⟩
    rw [hh, add_comm (z.val i), w.cancel]
  · let u : built d p univ := ⟨(p a).1, point_mem d p (mem_univ a)⟩
    exact (s.excluded w hab (e u).property (hb.trans (he u))).elim

theorem Process.small_shift (s : Process f d T p) (w : Wall f)
    (ht : Surjective T) (hb : IsTopologicalBasis D) (hd : DenseRange d)
    [T3Space X] (e : built d p univ → built d p univ) (hi : Injective e) (hc : Continuous e)
    (i : Coordinate) :
    #(range fun z ↦ (e z).val i + z.val i) < 𝔠 := by
  have hcont : Continuous fun z ↦ (e z).val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp hc)
  obtain ⟨c,he⟩ := encode hb hd (seed_mem d p univ) hcont
  obtain ⟨b,hb'⟩ := ht (.inr (c,i))
  let δ (z : built d p univ) := (e z).val i + z.val i
  have hH := built_small d p (BernsteinRecursion.cardinal_initial b)
  have h₁ := small_image Subtype.val_injective δ hH
  have h₂ := small_image (Subtype.val_injective.comp hi) δ hH
  have h₃ : #((fun y : Coordinate → X ↦ y i) '' (built d p (Iio b) : Set (Coordinate → X)))
      < 𝔠 := mk_image_le.trans_lt hH
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) (mk_union_le _ _ |>.trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le h₁ ((mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_lt_continuum.le h₂ h₃))))
  rintro _ ⟨z,rfl⟩
  by_cases hz : z.val ∈ built d p (Iio b)
  · exact .inl ⟨z,hz,rfl⟩
  by_cases hz' : (e z).val ∈ built d p (Iio b)
  · exact .inr (.inl ⟨z,hz',rfl⟩)
  exact .inr (.inr (s.shift w hb' e he z hz hz'))

end TopologyByExample.BooleanLipham
