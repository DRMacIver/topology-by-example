/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Sets converging towards a whole fibre

A set approaches a fibre when every open set containing the fibre
contains all but finitely many of its points. At a point of the image,
the first property is equivalent to the existence of simultaneous
upper bounds modulo finite for countable sets approaching the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [tX : TopologicalSpace X] [tY : TopologicalSpace Y] {x : X} {y : Y}

/-- The finite-row convention can be relaxed at a single point as well. -/
theorem Selects.one_countable (h : Selects .one x) (t : ℕ → Set X)
    (ht : ∀ n, (t n).Countable ∧ Converges x (t n)) :
    ∃ A : Set X, A.Countable ∧ Converges x A ∧ ∀ n, (t n \ A).Finite := by
  obtain ⟨u, hu, hp, -⟩ := h.realise
  have he (S : Set X) : @Converges X u x S ↔ @Converges X tX x S := by
    unfold Converges
    rw [hu]
  obtain ⟨A, hc, ha, hf⟩ := one_allow_finite hp _ t
    (fun n ↦ ⟨(ht n).1, (he _).mpr (ht n).2⟩)
  exact ⟨A, hc, (he _).mp ha, hf⟩

namespace Motion

/-- Convergence to a set as a whole. -/
def Approaches (K T : Set X) : Prop := ∀ W, IsOpen W → K ⊆ W → (T \ W).Finite

/-- Closure under countable upper bounds modulo finite. -/
def One (K : Set X) : Prop := ∀ t : ℕ → Set X,
  (∀ n, (t n).Countable ∧ Approaches K (t n)) →
    ∃ A, Approaches K A ∧ ∀ n, (t n \ A).Finite

variable {K A B : Set X} {f : X → Y}

theorem Approaches.union (ha : Approaches K A) (hb : Approaches K B) :
    Approaches K (A ∪ B) := by
  intro W hw h
  rw [union_sdiff_distrib]
  exact (ha W hw h).union (hb W hw h)

theorem of_converges (hx : x ∈ K) (ha : Converges x A) : Approaches K A :=
  fun _ ho hs ↦ ha _ (ho.mem_nhds (hs hx))

theorem Approaches.image (ha : Approaches (f ⁻¹' {y}) A) (hf : Continuous f) :
    Converges y (f '' A) := by
  intro U hu
  obtain ⟨W, hs, ho, hy⟩ := mem_nhds_iff.mp hu
  have hw : f ⁻¹' {y} ⊆ f ⁻¹' W := preimage_mono (singleton_subset_iff.mpr hy)
  apply ((ha _ (ho.preimage hf) hw).image f).subset
  rintro _ ⟨⟨x, hx, rfl⟩, he⟩
  exact ⟨x, ⟨hx, fun h ↦ he (hs h)⟩, rfl⟩

/-- The preimage restricted to an arbitrary section approaches the fibre. -/
theorem of_section {g : Y → X} (hf : IsClosedMap f) (hg : RightInverse g f)
    {T : Set Y} (ht : Converges y T) :
    Approaches (f ⁻¹' {y}) (g '' T) := by
  intro W hw hs
  have hy : y ∉ f '' Wᶜ := by
    rintro ⟨p, hp, he⟩
    exact hp (hs he)
  apply ((ht _ ((hf _ hw.isClosed_compl).isOpen_compl.mem_nhds hy)).image g).subset
  rintro _ ⟨⟨p, hp, rfl⟩, he⟩
  exact ⟨p, ⟨hp, fun h ↦ h ⟨_, he, hg p⟩⟩, rfl⟩

/-- No separation or compactness is needed for this first property test. -/
theorem one_iff (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f) :
    Selects .one y ↔ One (f ⁻¹' {y}) := by
  constructor
  · intro h t ht
    obtain ⟨p, rfl⟩ := hs y
    have ht' (n) (U) (hU : U ∈ 𝓝 (f p)) : (t n \ f ⁻¹' U).Finite := by
      obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hU
      apply ((ht n).2 _ (ho.preimage hf) (preimage_mono (singleton_subset_iff.mpr hm))).subset
      exact sdiff_subset_sdiff_right (preimage_mono hw)
    obtain ⟨u, hu, hp, -⟩ := h.realise
    let v := TopologicalSpace.induced f u
    have h' : @Continuous X Y v u f := continuous_induced_dom
    have hv (n) : @Converges X v p (t n) := by
      intro V hV
      rw [show v = TopologicalSpace.induced f u from rfl, nhds_induced, hu] at hV
      obtain ⟨U, hU, he⟩ := mem_comap.mp hV
      exact (ht' n U hU).subset (sdiff_subset_sdiff_right he)
    obtain ⟨s, hf', hU⟩ := trim_coordinate h' hp p t fun n ↦ ⟨(ht n).1, hv n⟩
    rw [hu] at hU
    let := tX
    let := tY
    refine ⟨⋃ n, s n, fun W hw hh ↦ ?_,
      fun n ↦ (hf' n).subset (sdiff_subset_sdiff_right (subset_iUnion s n))⟩
    have hy : f p ∉ f '' Wᶜ := by
      rintro ⟨a, ha, e⟩
      exact ha (hh e)
    apply (hU _ ((hc _ hw.isClosed_compl).isOpen_compl.mem_nhds hy)).subset
    exact fun z hz ↦ ⟨hz.1, fun hn ↦ hn ⟨z, hz.2, rfl⟩⟩
  intro h
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  refine selects_iff_disjoint.mpr fun t ht _ ↦ ?_
  obtain ⟨A, ha, he⟩ := h (fun n ↦ g '' t n) fun n ↦
    ⟨(ht n).1.image g, of_section hc hg (ht n).2.2⟩
  refine ⟨f '' A, ha.image hf, fun n ↦ ((he n).image f).subset ?_⟩
  rintro p ⟨hp, hn⟩
  exact ⟨g p, ⟨mem_image_of_mem _ hp, fun h ↦ hn ⟨_, h, hg p⟩⟩, hg p⟩

end Motion

end TopologyByExample.Alpha
