/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReflection
public import TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A single point witnessing every failure in the α-hierarchy

Each local profile is the global profile of a Hausdorff Fréchet–Urysohn
space on the naturals with at most one nonisolated point. Conversely,
one point of any nonempty space already has its entire global profile.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

/-- The positive entries form a final segment of the five positions. -/
def FinalSegment (P : Kind → Prop) : Prop :=
  ∀ k l : Kind, k.index ≤ l.index → P k → P l

/-- It suffices to check the four adjacent implications. -/
theorem finalSegment_iff {P : Kind → Prop} :
    FinalSegment P ↔ (P .one → P .half) ∧ (P .half → P .two) ∧
      (P .two → P .three) ∧ (P .three → P .four) := by
  refine ⟨fun h ↦ ⟨h .one .half (by decide), h .half .two (by decide),
    h .two .three (by decide), h .three .four (by decide)⟩, ?_⟩
  rintro ⟨h₁, h₂, h₃, h₄⟩ k l
  cases k <;> cases l <;> simp only [Kind.index] <;> grind

variable {X : Type*} [t : TopologicalSpace X] {k l : Kind} {x : X}

/-- The hierarchy in one statement. -/
theorem space_finalSegment (X : Type*) [TopologicalSpace X] :
    FinalSegment fun k ↦ Space k X :=
  finalSegment_iff.mpr ⟨one_half, half_two, two_three, three_four⟩

/-- Pass to any later property. -/
theorem Space.weaken (h : Space k X) (hle : k.index ≤ l.index) : Space l X :=
  space_finalSegment X k l hle h

/-- At most one nonisolated point needs to be tested. -/
theorem space_iff_at (ho : ∀ y ≠ x, IsOpen ({y} : Set X)) (k : Kind) :
    Space k X ↔ Selects k x := by
  refine ⟨fun h ↦ h.out x, fun h ↦ ⟨?_⟩⟩
  intro y s hs hd
  by_cases hy : y = x
  · exact (hy.symm ▸ h : Selects k y) s hs hd
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((ho y hy).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

/-- When a property fails, a countable model maps continuously and
injectively into the original space, preserving and reflecting convergence
of sets at the distinguished point. -/
theorem point_model_of_failure (hk : ¬ Selects k x) :
    ∃ (u : TopologicalSpace ℕ) (a : ℕ) (f : ℕ → X),
      @T2Space ℕ u ∧ @FrechetUrysohnSpace ℕ u ∧ (∀ b ≠ a, @IsOpen ℕ u {b}) ∧
      @Continuous ℕ X u t f ∧ Injective f ∧ f a = x ∧
      (∀ S, @Converges ℕ u a S ↔ Converges x (f '' S)) ∧
      ∀ m, @Space m ℕ u ↔ Selects m x := by
  obtain ⟨D, hc, hx, hi, hd⟩ := simultaneous_support x
  have : Countable D := hc.to_subtype
  have : Infinite D := (hi k hk).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → X := fun i ↦ e i
  let a := e.symm ⟨x, hx⟩
  have he : f a = x := congrArg Subtype.val (e.apply_symm_apply ⟨x, hx⟩)
  have hr : D ⊆ range f := fun z hz ↦
    ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩
  let v : TopologicalSpace ℕ := .induced f t
  have hf : IsEmbedding f := .induced (Subtype.val_injective.comp e.injective)
  have ho : ∀ b ≠ a, @IsOpen ℕ (focus a) {b} := fun _ hn hm ↦ (hn (Eq.symm hm)).elim
  refine ⟨focus a, a, f, focus_t2 a, focus_frechet a, ho, ?_, hf.injective, he,
    fun S ↦ (focus_iff a S).trans (converges_image_iff hf he S).symm, fun m ↦ ?_⟩
  · refine @Continuous.mk ℕ X (focus a) t f ?_
    intro U hu ha A hA
    exact hA _ ((hu.preimage hf.continuous).mem_nhds ha)
  refine (@space_iff_at ℕ (focus a) a ho m).trans ?_
  have hiff : @Selects ℕ (focus a) m a ↔ Selects m a :=
    @selects_iff ℕ ℕ (focus a) v m a a id injective_id fun A ↦ focus_iff a A
  exact hiff.trans ⟨fun g ↦ (hd D Subset.rfl m).mp (g.on_subset hf he hr),
    fun g ↦ g.of_embedding hf he⟩

/-- A countably infinite Hausdorff Fréchet–Urysohn model with at most one
nonisolated point for all five local properties at an arbitrary point. -/
theorem point_model (x : X) :
    ∃ (u : TopologicalSpace ℕ) (a : ℕ), @T2Space ℕ u ∧ @FrechetUrysohnSpace ℕ u ∧
      (∀ b ≠ a, @IsOpen ℕ u {b}) ∧ ∀ k, @Space k ℕ u ↔ Selects k x := by
  by_cases h : ∀ k, Selects k x
  · refine ⟨inferInstance, 0, inferInstance, inferInstance,
      fun _ _ ↦ isOpen_discrete _, fun k ↦ ⟨fun _ ↦ h k, fun _ ↦ ?_⟩⟩
    exact ⟨fun _ ↦ selects_of_countable (by infer_instance)⟩
  obtain ⟨_, hk⟩ := not_forall.mp h
  obtain ⟨u, a, _, ht, hf, ho, -, -, -, -, hh⟩ := point_model_of_failure hk
  exact ⟨u, a, ht, hf, ho, hh⟩

/-- At each point the same implications hold, without hypotheses on
the other points or on the separation properties of the space. -/
theorem selects_finalSegment (x : X) : FinalSegment fun k ↦ Selects k x := by
  obtain ⟨u, _, _, _, _, he⟩ := point_model x
  exact fun i j h hi ↦ (he j).mp ((he i).mpr hi |>.weaken h)

/-- Pass to a later local property. -/
theorem Selects.weaken (h : Selects k x) (hle : k.index ≤ l.index) : Selects l x :=
  selects_finalSegment x k l hle h

/-- A single point of a nonempty space witnesses all failures. -/
theorem exists_profile_point (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ∃ x : X, ∀ k, Selects k x ↔ Space k X := by
  classical
  let F := {k : Kind | ¬ Space k X}
  by_cases hf : F.Nonempty
  · obtain ⟨m, hm, hmax⟩ := (Set.toFinite F).toFinset.exists_max_image Kind.index
      ((Set.toFinite F).toFinset_nonempty.mpr hf)
    have hn : ¬ Space m X := (Set.toFinite F).mem_toFinset.mp hm
    have : ∃ x : X, ¬ Selects m x := by
      by_contra! h
      exact hn ⟨h⟩
    obtain ⟨x, hx⟩ := this
    refine ⟨x, fun k ↦ ⟨fun h ↦ ?_, fun h ↦ h.out x⟩⟩
    by_contra h'
    exact hx (h.weaken (hmax k ((Set.toFinite F).mem_toFinset.mpr h')))
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨x, fun k ↦ ⟨fun _ ↦ by_contra fun h ↦ hf ⟨k, h⟩, fun h ↦ h.out x⟩⟩

/-- A countable enlargement preserving all five properties globally as
well as at each of its points. Both conclusions persist in larger subspaces. -/
theorem countable_reflection_global [Nonempty X] {S : Set X} (hc : S.Countable) :
    ∃ D : Set X, D.Countable ∧ S ⊆ D ∧ ∀ E : Set X, D ⊆ E →
      (∀ k, Space k E ↔ Space k X) ∧
      ∀ y : E, y.val ∈ D → ∀ k, Selects k y ↔ Selects k y.val := by
  obtain ⟨x, hx⟩ := exists_profile_point X
  obtain ⟨D, hd, hs, he⟩ := countable_reflection (hc.insert x)
  refine ⟨D, hd, (subset_insert _ _).trans hs, fun E hE ↦ ⟨fun k ↦ ?_, he E hE⟩⟩
  have hm := hs (mem_insert x S)
  let y : E := ⟨x, hE hm⟩
  exact ⟨fun h ↦ (hx k).mp ((he E hE y hm k).mp (h.out y)),
    fun _ ↦ of_embedding IsEmbedding.subtypeVal⟩

end TopologyByExample.Alpha
