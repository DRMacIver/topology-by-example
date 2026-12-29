/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Additive

/-!
# Transporting a compact wall by neighbourhood maps

Local injectivity supplies a branch of the inverse at a wall point.
When the restriction is also injective on the compact wall itself,
the image of the rest of the wall stays away from this branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {f : X → Y}
  {u : Dir → Prop} {i : Axis}

/-- A map with injective restriction and locally open, injective branches along a set. -/
structure Passage (f : X → Y) (S : Set X) : Prop where
  inj : InjOn f S
  nhds : ∀ ⦃x⦄, x ∈ S → map f (𝓝 x) = 𝓝 (f x)
  branch : ∀ ⦃x⦄, x ∈ S → ∃ U ∈ 𝓝 x, InjOn f U

theorem Passage.mono (h : Passage f S) (ht : T ⊆ S) : Passage f T :=
  ⟨h.inj.mono ht, fun _ hx ↦ h.nhds (ht hx), fun _ hx ↦ h.branch (ht hx)⟩

theorem Passage.continuousOn (h : Passage f S) : ContinuousOn f S := by
  intro x hx
  exact (show ContinuousAt f x from (h.nhds hx).le).continuousWithinAt

theorem Passage.compact (h : Passage f S) (hs : IsCompact S) : IsCompact (f '' S) :=
  hs.image_of_continuousOn h.continuousOn

theorem Passage.mem_image (h : Passage f S) (hs : IsCompact S) (hx : x ∈ S) :
    ∀ᶠ y in 𝓝 x, f y ∈ f '' S ↔ y ∈ S := by
  obtain ⟨U, hu, hi⟩ := h.branch hx
  let A := S \ interior U
  have he : f x ∉ f '' A := by
    rintro ⟨z, hz, ht⟩
    exact hz.2 ((h.inj hz.1 hx ht).symm ▸ mem_interior_iff_mem_nhds.mpr hu)
  have hc : IsCompact (f '' A) := (h.mono sdiff_subset).compact (hs.diff isOpen_interior)
  have ht : ContinuousAt f x := (h.nhds hx).le
  filter_upwards [hu, ht.eventually (hc.isClosed.isOpen_compl.mem_nhds he)] with y hy hy'
  refine ⟨?_, fun h' ↦ mem_image_of_mem f h'⟩
  rintro ⟨z, hz, hv⟩
  have hz' : z ∈ interior U := by_contra fun hn ↦ hy' ⟨z, ⟨hz, hn⟩, hv⟩
  exact hi (interior_subset hz') hy hv ▸ hz

theorem Passage.model (h : Passage f S) (hs : IsCompact S) (hx : x ∈ S)
    (hm : Model π S x u)
    (he : ∀ᶠ y in 𝓝 x, ∀ i, Active u i →
      dir (ρ (f x)) (ρ (f y)) i = dir (π x) (π y) i) :
    Model ρ (f '' S) (f x) u := by
  unfold Model
  rw [← h.nhds hx, eventually_map]
  filter_upwards [h.mem_image hs hx, hm, he] with y hy hv ht
  exact hy.trans (hv.trans (active_congr ht).symm)

theorem Passage.image_near (h : Passage f S) (hx : x ∈ S) {A : Set Y}
    (he : ∀ᶠ y in 𝓝 x, y ∈ S ↔ f y ∈ A) (hs : IsCompact S) :
    ∀ᶠ z in 𝓝 (f x), z ∈ f '' S ↔ z ∈ A := by
  rw [← h.nhds hx, eventually_map]
  filter_upwards [h.mem_image hs hx, he] with y hy ht
  exact hy.trans ht

end TopologyByExample.FixedPointIndex.Cubical
