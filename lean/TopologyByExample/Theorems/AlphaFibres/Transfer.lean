/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Approach
public import TopologyByExample.Theorems.AlphaQuotients.Adjoin
import all TopologyByExample.Theorems.AlphaQuotients.Adjoin
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Selection on the original set with the topology induced by a quotient

In this topology a set converges to a point exactly when it
approaches the whole fibre through the point. Identifying the fibre
loses no information at any level if all other fibres are singletons.
A countable family of extra finite-intersection tests preserves
selection at all five levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} {k : Kind}

/-- Add countably many finite-intersection tests to a convergence
condition. First trim input i against tests numbered at most i. -/
theorem Selects.add_countable {t u : TopologicalSpace X} {x p : X}
    (h : @Selects X t k x) {D : ℕ → Set X}
    (he : ∀ A, @Converges X u p A ↔ @Converges X t x A ∧ ∀ n, (A ∩ D n).Finite) :
    @Selects X u k p := by
  intro s hs hd
  let r (i) := s i \ ⋃ n ≤ i, D n
  have hr (i) : r i ⊆ s i := sdiff_subset
  have hf (i) : (s i \ r i).Finite := by
    have ht := (he _).mp (hs i).2.2
    apply ((finite_Iic i).biUnion fun n _ ↦ ht.2 n).subset
    rintro a ⟨ha, hn⟩
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (not_not.mp (fun h ↦ hn ⟨ha, h⟩))
    exact mem_iUnion₂.mpr ⟨j, hj, ha, hm⟩
  obtain ⟨A, ha, hc, hi, ht, hp⟩ := h r (fun i ↦ ⟨(hs i).1.mono (hr i),
    fun h' ↦ (hs i).2.1 (.of_sdiff (hf i) h'),
    fun U hU ↦ (((he _).mp (hs i).2.2).1 U hU).subset (sdiff_subset_sdiff (hr i) Subset.rfl)⟩)
    (fun hk i j hij ↦ (hd hk hij).mono (hr i) (hr j))
  refine ⟨A, ha.trans (iUnion_mono hr), hc, hi, (he _).mpr ⟨ht, fun n ↦ ?_⟩, restore hr hf hp⟩
  apply ((finite_Iio n).biUnion fun i _ ↦ ((he _).mp (hs i).2.2).2 n).subset
  rintro a ⟨hw, hm⟩
  obtain ⟨i, he⟩ := mem_iUnion.mp (ha hw)
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hi ↦ he.2 (mem_iUnion₂.mpr ⟨n, hi, hm⟩),
    he.1, hm⟩

namespace Fibres

open Motion

variable [TopologicalSpace X] [t : TopologicalSpace Y] {x : X} {y : Y} {f : X → Y}

/-- The topology induced by a closed continuous map reads precisely
the sets approaching the given fibre. -/
theorem induced_iff (hf : Continuous f) (hc : IsClosedMap f) (hx : f x = y) (A : Set X) :
    @Converges X (TopologicalSpace.induced f t) x A ↔ Approaches (f ⁻¹' {y}) A := by
  unfold Converges
  rw [nhds_induced, hx]
  constructor
  · intro h W hw hs
    have hm : y ∉ f '' Wᶜ := by
      rintro ⟨p, hp, he⟩
      exact hp (hs he)
    have hu := (hc _ hw.isClosed_compl).isOpen_compl.mem_nhds hm
    apply (h _ (preimage_mem_comap hu)).subset
    exact fun p hp ↦ ⟨hp.1, fun hn ↦ hn ⟨p, hp.2, rfl⟩⟩
  intro h V hv
  obtain ⟨U, hu, he⟩ := mem_comap.mp hv
  obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hu
  exact (h _ (ho.preimage hf) (preimage_mono (singleton_subset_iff.mpr hm))).subset
    (sdiff_subset_sdiff_right ((preimage_mono hw).trans he))

/-- In a collapse, convergence on any section tests approach to
the whole fibre. -/
theorem section_iff (hf : Continuous f) (hc : IsClosedMap f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) {r : Y → X} (hr : RightInverse r f) (A : Set X) :
    Approaches (f ⁻¹' {y}) A ↔ Converges y (r ⁻¹' A) := by
  constructor
  · intro ha U hu
    apply ((ha.image hf U hu).subset)
    exact fun b hb ↦ ⟨⟨_, hb.1, hr b⟩, hb.2⟩
  intro ht W hw hW
  apply (of_section hc hr ht W hw hW).subset
  rintro p ⟨hp, hn⟩
  have he : f p ≠ y := fun h ↦ hn (hW h)
  have hm : r (f p) = p := hi (fun e ↦ he ((hr _).symm.trans e)) he (hr _)
  exact ⟨⟨f p, show r (f p) ∈ A by rwa [hm], hm⟩, hn⟩

/-- Expanding a single point into a fibre has no effect on the
selection problem in the induced topology. -/
theorem induced_selects (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (hx : f x = y) (h : Selects k y) :
    @Selects X (TopologicalSpace.induced f t) k x := by
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  refine @Selects.extend X Y (TopologicalSpace.induced f t) t k x y r h hr.injective fun A ↦ ?_
  rw [induced_iff hf hc hx, section_iff hf hc hi hr]

/-- An arbitrary section suffices in the other direction. -/
theorem selects_of_induced (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hx : f x = y) (h : @Selects X (TopologicalSpace.induced f t) k x) : Selects k y := by
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  refine @Selects.restrict X Y (TopologicalSpace.induced f t) t k x y r h hr.injective fun A ↦ ?_
  rw [induced_iff hf hc hx]
  refine ⟨fun ha ↦ ?_, of_section hc hr⟩
  have he := ha.image hf
  rwa [image_image, show (fun z ↦ f (r z)) = id from funext hr, image_id] at he

end Fibres

end TopologyByExample.Alpha
