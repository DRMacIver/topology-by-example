/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Sequences
public import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Keeping track of multiplicities with an α₁ factor

Suppose a labelling respects convergence of sets at a point. The
fibres may introduce repetitions that prevent sequence convergence.
If only the fibre over the limit can be infinite, adding the identity
as a second coordinate, with cofinite neighbourhoods at the chosen
point, gives exactly the desired sequence comparison.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y E : Type} [t : TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]

omit t in
private theorem finite_pullback {f : X → Y} {x : X}
    (hf : ∀ y ≠ f x, (f ⁻¹' {y}).Finite) {S : Set X}
    (h : Converges (f x) (f '' S)) {U : Set Y} (hu : U ∈ 𝓝 (f x)) :
    (S \ f ⁻¹' U).Finite := by
  refine ((h U hu).biUnion fun y hy ↦ hf y
    (fun e ↦ hy.2 (e.symm ▸ mem_of_mem_nhds hu))).subset ?_
  exact fun a ha ↦ mem_iUnion₂.mpr ⟨f a, ⟨mem_image_of_mem _ ha.1, ha.2⟩, rfl⟩

/-- A second coordinate can distinguish labels on the exceptional fibre. -/
theorem Matches.graph [T1Space X] [T1Space Y] [T1Space E] {x : X} {q : X → Y} {j : X → E}
    (hf : ∀ y ≠ q x, (q ⁻¹' {y}).Finite) (hi : Injective j)
    (he : ∀ S, Converges (q x) (q '' S) ∧ Converges (j x) (j '' S) ↔ Converges x S) :
    Matches x (fun a ↦ (q a, j a)) := by
  let g (a) := (q a, j a)
  refine of_sets (fun _ _ h ↦ hi (Prod.mk.inj h).2) fun S ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · apply (he S).mp
    have h₁ := h.map continuous_fst
    have h₂ := h.map continuous_snd
    rw [image_image] at h₁ h₂
    exact ⟨h₁, h₂⟩
  intro W hw
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨h₁, h₂⟩ := (he S).mpr h
  have ha := finite_pullback hf h₁ hu
  have hb := ((h₂ V hv).preimage hi.injOn)
  refine ((ha.union hb).image g).subset ?_
  rintro _ ⟨⟨a, ha, rfl⟩, he⟩
  refine ⟨a, ?_, rfl⟩
  by_cases h : q a ∈ U
  · exact .inr ⟨mem_image_of_mem _ ha, fun e ↦ he (hs ⟨h, e⟩)⟩
  exact .inl ⟨ha, h⟩

namespace Companion

/-- Injection into the proposed representative after adding one α₁ coordinate. -/
def WithOne (x : X) (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ (E : Type) (_ : TopologicalSpace E) (f : X → Y × E), Space .one E ∧ Matches x f

/-- It is enough to specify an auxiliary topology with α₁ at x alone.
Focusing makes it Hausdorff with global α₁. -/
theorem WithOne.of_graph [T1Space X] [T1Space Y] {x : X} {q : X → Y}
    (hf : ∀ y ≠ q x, (q ⁻¹' {y}).Finite) (v : TopologicalSpace X)
    (h₁ : @Selects X v .one x)
    (he : ∀ S, Converges (q x) (q '' S) ∧ @Converges X v x S ↔ @Converges X t x S) :
    @WithOne X t x Y _ := by
  let u := @focus X v x
  have hu : @T2Space X u := @focus_t2 X v x
  have ho : ∀ b ≠ x, @IsOpen X u {b} := fun _ hn hm ↦ (hn (Eq.symm hm)).elim
  have ha : @Space .one X u := (@space_iff_at X u x ho .one).mpr
    ((@selects_iff X X u v .one x x id injective_id fun S ↦ @focus_iff X v x S).mpr h₁)
  refine ⟨X, u, fun a ↦ (q a, a), ha,
    @Matches.graph X Y X t _ u _ _ _ x q id hf injective_id ?_⟩
  intro S
  rw [image_id]
  exact (and_congr_right fun _ ↦ @focus_iff X v x S).trans (he S)

/-- A single exceptional fibre only needs the cofinite correction. -/
theorem WithOne.of_labels [T1Space X] [T1Space Y] {x : X} {q : X → Y}
    (hf : ∀ y ≠ q x, (q ⁻¹' {y}).Finite)
    (he : ∀ S, Converges (q x) (q '' S) ↔ Converges x S) : WithOne x Y := by
  refine WithOne.of_graph hf ⊤ (@selects_of_countable X ⊤ .one x ?_) fun S ↦ ?_
  · rw [nhds_top]
    infer_instance
  have h : @Converges X ⊤ x S := by
    intro U hu
    rw [nhds_top] at hu
    exact finite_empty.subset fun _ hm ↦ (hm.2 (hu _)).elim
  exact (and_iff_left h).trans (he S)

/-- At first countable points no information is needed in the labelling. -/
theorem WithOne.of_first [T1Space X] [T1Space Y] (y : Y) {x : X}
    (h : (𝓝 x).IsCountablyGenerated) : WithOne x Y := by
  refine WithOne.of_graph (q := fun _ ↦ y) (fun z hz ↦ finite_empty.subset
    fun _ he ↦ (hz (Eq.symm he)).elim) t (selects_of_countable h) fun S ↦ ?_
  exact and_iff_right (fun _ _ ↦ (finite_singleton y).subset
    (by rintro _ ⟨⟨_, -, rfl⟩, -⟩; rfl))

end Companion

end TopologyByExample.Alpha
