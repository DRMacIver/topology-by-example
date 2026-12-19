/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle050
import all TopologyByExample.Theorems.TinyBundle011
import Mathlib.Topology.Subpath

/-!
# Subdividing finite unions of arcs

Any prescribed finite set can be kept off the interiors of the edges.
We use continuous injections before proving that the target is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

variable {X : Type*} [TopologicalSpace X]

/-- A family of edges with disjoint interiors away from a set of marks. -/
structure Drawing (s F : Set X) (A : Set C(I, X)) : Prop where
  /-- There are only finitely many edges. -/
  finite : A.Finite
  /-- Their union is precisely the specified subset. -/
  cover : ∀ x, x ∈ s ↔ ∃ e ∈ A, x ∈ range e
  /-- Every edge is simple. -/
  inj : ∀ e ∈ A, Injective e
  /-- No mark lies inside an edge. -/
  avoid : ∀ e ∈ A, ∀ t : I, t ≠ 0 → t ≠ 1 → e t ∉ F
  /-- Only one edge contains an interior point. -/
  clean : ∀ e ∈ A, ∀ t : I, t ≠ 0 → t ≠ 1 → ∀ f ∈ A, e t ∈ range f → e = f

/-- A finite graph described by arcs, allowing arbitrary finite subdivisions. -/
@[expose] def Patch (s : Set X) : Prop :=
  ∀ F : Set X, F.Finite → ∃ A, Drawing s F A

variable {s u F H : Set X} {A B : Set C(I, X)}

theorem Drawing.subset (h : Drawing s F A) {e : C(I, X)} (he : e ∈ A) :
    range e ⊆ s := fun x hx ↦ (h.cover x).mpr ⟨e, he, hx⟩

theorem Drawing.weaken (h : Drawing s F A) (hf : H ⊆ F) : Drawing s H A :=
  { h with avoid := fun e he t h₀ h₁ hx ↦ h.avoid e he t h₀ h₁ (hf hx) }

theorem Drawing.union (ha : Drawing s F A) (hb : Drawing u F B) (h : s ∩ u ⊆ F) :
    Drawing (s ∪ u) F (A ∪ B) where
  finite := ha.finite.union hb.finite
  cover x := by
    rw [mem_union, ha.cover, hb.cover]
    simp only [mem_union]
    grind
  inj e he := he.elim (ha.inj e) (hb.inj e)
  avoid e he t h₀ h₁ := he.elim (fun h ↦ ha.avoid _ h _ h₀ h₁)
    (fun h ↦ hb.avoid _ h _ h₀ h₁)
  clean e he t h₀ h₁ f hf hr := by
    rcases he with he | he <;> rcases hf with hf | hf
    · exact ha.clean e he t h₀ h₁ f hf hr
    · exact (ha.avoid e he t h₀ h₁ (h ⟨ha.subset he (mem_range_self t), hb.subset hf hr⟩)).elim
    · exact (hb.avoid e he t h₀ h₁ (h ⟨ha.subset hf hr, hb.subset he (mem_range_self t)⟩)).elim
    · exact hb.clean e he t h₀ h₁ f hf hr

/-- Patches can be assembled along finite intersections. -/
theorem Patch.union (hs : Patch s) (hu : Patch u) (h : (s ∩ u).Finite) : Patch (s ∪ u) := by
  intro F hF
  obtain ⟨A, hA⟩ := hs _ (hF.union h)
  obtain ⟨B, hB⟩ := hu _ (hF.union h)
  exact ⟨_, (hA.union hB subset_union_right).weaken subset_union_left⟩


private theorem subdivide {x y : X} (p : Path x y) (hp : Injective p)
    (s : Finset X) (hs : ∀ t, t ≠ 0 → t ≠ 1 → p t ∈ F → p t ∈ s) :
    ∃ A, Drawing (range p) F A := by
  classical
  induction s using Finset.strongInductionOn generalizing x y with
  | _ s ih =>
    by_cases h : ∃ t, t ≠ 0 ∧ t ≠ 1 ∧ p t ∈ F
    · obtain ⟨t, h₀, h₁, ht⟩ := h
      have hleft := injective_subpath p hp h₀.symm
      have hright := injective_subpath p hp h₁
      have hl := p.range_subpath_of_le 0 t bot_le
      have hr := p.range_subpath_of_le t 1 le_top
      have hlt := Finset.erase_ssubset (hs t h₀ h₁ ht)
      obtain ⟨A, hA⟩ := ih _ hlt (p.subpath 0 t) hleft (by
        intro u u₀ u₁ hu
        obtain ⟨v, hv, he⟩ := hl.subset (mem_range_self u)
        have hv₀ : v ≠ 0 := fun h ↦ u₀ (hleft
          (he.symm.trans (h ▸ (p.subpath 0 t).source.symm)))
        have hne : p.subpath 0 t u ≠ p t :=
          fun h ↦ u₁ (hleft (h.trans (p.subpath 0 t).target.symm))
        refine Finset.mem_erase.mpr ⟨hne, ?_⟩
        rw [← he] at hu ⊢
        exact hs v hv₀ (ne_of_lt (lt_of_le_of_lt hv.2 (lt_of_le_of_ne le_top h₁))) hu)
      obtain ⟨B, hB⟩ := ih _ hlt (p.subpath t 1) hright (by
        intro u u₀ u₁ hu
        obtain ⟨v, hv, he⟩ := hr.subset (mem_range_self u)
        have hv₁ : v ≠ 1 := fun h ↦ u₁ (hright
          (he.symm.trans (h ▸ (p.subpath t 1).target.symm)))
        have hne : p.subpath t 1 u ≠ p t :=
          fun h ↦ u₀ (hright (h.trans (p.subpath t 1).source.symm))
        refine Finset.mem_erase.mpr ⟨hne, ?_⟩
        rw [← he] at hu ⊢
        exact hs v (ne_of_gt (lt_of_lt_of_le (lt_of_le_of_ne bot_le h₀.symm) hv.1)) hv₁ hu)
      rw [hl] at hA
      rw [hr] at hB
      have hAB := hA.union hB (by
        rintro _ ⟨⟨v, hv, rfl⟩, w, hw, he⟩
        obtain rfl := hp he
        rwa [le_antisymm hv.2 hw.1])
      rw [← image_union, Icc_union_Icc_eq_Icc (show 0 ≤ t from bot_le)
        (show t ≤ 1 from le_top), ← unitInterval.univ_eq_Icc, image_univ] at hAB
      exact ⟨_, hAB⟩
    · push Not at h
      refine ⟨{p.toContinuousMap}, finite_singleton _, ?_, ?_, ?_, ?_⟩
      · intro z; simp
      · intro e he; obtain rfl := mem_singleton_iff.mp he; exact hp
      · intro e he; obtain rfl := mem_singleton_iff.mp he; exact h
      · intro e he t _ _ f hf _
        exact (mem_singleton_iff.mp he).trans (mem_singleton_iff.mp hf).symm

/-- The range of a continuous injection of the unit interval admits all finite subdivisions. -/
theorem patch_range {x y : X} (p : Path x y) (hp : Injective p) : Patch (range p) := by
  intro F hf
  exact subdivide p hp hf.toFinset fun _ _ _ h ↦ hf.mem_toFinset.mpr h

end TopologyByExample.GraphRecognition
