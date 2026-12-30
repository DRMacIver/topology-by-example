/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Transfers
import TopologyByExample.Theorems.CofiniteTorus.Projection
import TopologyByExample.Theorems.CofiniteTopology

/-!
# Hausdorff-valued maps and the surviving vertices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v w

variable {X : Type u} [TopologicalSpace X] (g : X ≃ₜ X) (ι : Type v)
  {Y : Type w}

/-- Assign the same value to a vertex and to every unmarked point above it. -/
def induced (f : X → Y) : Space g ι → Y
  | .vertex x => f x
  | .edge x _ => f x

/-- A function invariant under the base homeomorphism takes a single value
along each vertical section. -/
theorem induced_fold {f : X → Y} (hi : ∀ x, f (g x) = f x) (p : X × Height ι) :
    induced g ι f (fold g ι p) = f p.1 := by
  obtain ⟨x, t⟩ := p
  rcases height_cases t with rfl | rfl | ⟨i, rfl⟩
  exacts [rfl, hi x, rfl]

variable [TopologicalSpace Y]

/-- Invariant continuous maps induce continuous maps on the torus. -/
theorem continuous_induced {f : X → Y} (hc : Continuous f) (hi : ∀ x, f (g x) = f x) :
    Continuous (induced g ι f) := by
  rw [(quotient_fold g ι).continuous_iff,
    show induced g ι f ∘ fold g ι = f ∘ Prod.fst from funext (induced_fold g ι hi)]
  exact hc.comp continuous_fst

variable [Infinite ι] [T2Space Y]

/-- Every continuous map into a Hausdorff space is induced by an invariant
continuous map on the base. -/
theorem continuous_iff (F : Space g ι → Y) :
    Continuous F ↔ ∃ f : X → Y, Continuous f ∧ (∀ x, f (g x) = f x) ∧ F = induced g ι f := by
  constructor
  · intro hf
    let f (x : X) := F (.vertex x)
    have he (x : X) (t : Height ι) : F (fold g ι (x, t)) = f x :=
      CofiniteTopology.eq_of_continuous
        (hf.comp ((proper_fold g ι).continuous.comp (continuous_const.prodMk continuous_id)))
        t start
    refine ⟨f, hf.comp (section_closed g ι start).continuous, fun x ↦ he x stop, ?_⟩
    funext p
    cases p with
    | vertex => rfl
    | edge x i => exact he x (middle i)
  · rintro ⟨f, hf, hi, rfl⟩
    exact continuous_induced g ι hf hi

variable {g ι} {S : Set (Space g ι)}

/-- A Hausdorff-valued map on a set with infinite vertical traces factors over
the base. Its values agree along the identifications at all surviving vertices. -/
theorem factor_vertical (hS : ∀ x, {t | fold g ι (x, t) ∈ S}.Infinite)
    {F : S → Y} (hF : Continuous F) :
    ∃ f : X → Y, Continuous f ∧ (∀ x, Space.vertex (g x) ∈ S → f (g x) = f x) ∧
      ∀ (p : X × Height ι) (hp : fold g ι p ∈ S), F ⟨fold g ι p, hp⟩ = f p.1 := by
  let T := fold g ι ⁻¹' S
  let j (p : T) : S := ⟨fold g ι p.val, p.property⟩
  have hj : Continuous j :=
    ((proper_fold g ι).continuous.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨f, ⟨hf, he⟩, -⟩ := factor_fst (S := T) (fun x ↦
    CofiniteTopology.dense_of_infinite (hS x)) (hF.comp hj)
  refine ⟨f, hf, ?_, fun p hp ↦ he ⟨p, hp⟩⟩
  intro x hx
  exact (he ⟨(g x, start), hx⟩).symm.trans (he ⟨(x, stop), hx⟩)

/-- Infinite vertical traces and a dense set of surviving vertices suffice
for unique extension of all continuous Hausdorff-valued maps. -/
theorem extension (hS : ∀ x, {t | fold g ι (x, t) ∈ S}.Infinite)
    (hv : Dense {x | Space.vertex x ∈ S}) {F : S → Y} (hF : Continuous F) :
    ∃! G : Space g ι → Y, Continuous G ∧ ∀ p : S, G p.val = F p := by
  obtain ⟨f, hf, hi, he⟩ := factor_vertical hS hF
  have heq : EqOn (f ∘ g) f {x | Space.vertex (g x) ∈ S} := fun x hx ↦ hi x hx
  have hd : Dense {x | Space.vertex (g x) ∈ S} := hv.preimage g.isOpenMap
  have ha (x : X) : f (g x) = f x := heq.closure (hf.comp g.continuous) hf (hd x)
  have hdS : Dense S := by
    have h : Dense (fold g ι ⁻¹' S) :=
      dense_prod fun x ↦ CofiniteTopology.dense_of_infinite (hS x)
    exact ((surjective_fold g ι).denseRange.dense_image (proper_fold g ι).continuous h).mono
      (image_preimage_subset _ _)
  have hl (p : S) : induced g ι f p.val = F p := by
    obtain ⟨p, hp⟩ := p
    obtain ⟨z, rfl⟩ := surjective_fold g ι p
    exact (induced_fold g ι ha z).trans (he z hp).symm
  refine ⟨induced g ι f, ⟨continuous_induced g ι hf ha, hl⟩, ?_⟩
  intro G hG
  have h : EqOn G (induced g ι f) S := fun x hx ↦ (hG.2 ⟨x, hx⟩).trans (hl ⟨x, hx⟩).symm
  exact funext fun p ↦ h.closure hG.1 (continuous_induced g ι hf ha) (hdS p)

end TopologyByExample.CofiniteTorus
