/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierStage

/-!
# Enumerating the carrier requirements under CH

Both the finite-puncture colorings and locally dense trace subsets can be
enumerated by the countable ordinals under the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The type of all subsets of the countable core, viewed in the ambient continuum. -/
def Core.Subsets (D : Core) : Type := {S : Set carrier // S ⊆ D.points}

/-- There are at most continuum many core subsets. -/
theorem Core.cardinal_subsets (D : Core) : #D.Subsets ≤ 𝔠 := by
  have : Countable D.points := D.countable.to_subtype
  let code : D.Subsets → Set D.points := fun S ↦ Subtype.val ⁻¹' S.val
  have hi : Function.Injective code := by
    intro S T he
    apply Subtype.ext
    ext x
    constructor
    · intro hx
      have hh : (⟨x, S.property hx⟩ : D.points) ∈ code S := hx
      rw [he] at hh
      exact hh
    · intro hx
      have hh : (⟨x, T.property hx⟩ : D.points) ∈ code T := hx
      rw [← he] at hh
      exact hh
  calc
    #D.Subsets ≤ #(Set D.points) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #D.points := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- There are at most continuum many finite-puncture coloring requirements. -/
theorem cardinal_coloring (D : Core) : #(Coloring D.points) ≤ 𝔠 := by
  let code : Coloring D.points → D.Subsets × D.Subsets := fun c ↦
    (⟨c.deleted, c.deleted_subset⟩, ⟨c.red, c.red_subset.trans sdiff_subset⟩)
  have hi : Function.Injective code := by
    intro c d he
    have h₁ : c.deleted = d.deleted := congrArg (fun q : D.Subsets × D.Subsets ↦ q.1.val) he
    have h₂ : c.red = d.red := congrArg (fun q : D.Subsets × D.Subsets ↦ q.2.val) he
    cases c
    cases d
    cases h₁
    cases h₂
    rfl
  calc
    #(Coloring D.points) ≤ #(D.Subsets × D.Subsets) := Cardinal.mk_le_of_injective hi
    _ = #D.Subsets * #D.Subsets := by simp only [Cardinal.mk_prod, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' D.cardinal_subsets D.cardinal_subsets
    _ = 𝔠 := continuum_mul_self

/-- There are at most continuum many trace requirements. -/
theorem cardinal_trace (D : Core) : #(GoodTrace D.points) ≤ 𝔠 := by
  let f : GoodTrace D.points → D.Subsets := fun δ ↦ ⟨δ.val, δ.property.1⟩
  have hi : Function.Injective f := by
    intro x y he
    exact Subtype.ext (congrArg (fun S : D.Subsets ↦ S.val) he)
  exact (Cardinal.mk_le_of_injective hi).trans D.cardinal_subsets

/-- Every dense core has a nonconstant coloring. -/
theorem nonempty_coloring (D : Core) : Nonempty (Coloring D.points) := by
  have hn : ¬D.points.Subsingleton := by
    intro hs
    have hu : (univ : Set carrier).Subsingleton := D.dense.closure_eq ▸ hs.closure
    obtain ⟨x, y, hxy⟩ := exists_pair_ne carrier
    exact hxy (hu (mem_univ x) (mem_univ y))
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hn
  refine ⟨⟨∅, finite_empty, empty_subset _, {x}, ?_, singleton_nonempty x, ?_⟩⟩
  · rintro z rfl
    exact ⟨hx, notMem_empty _⟩
  · exact ⟨y, hy, fun h ↦ h.elim (notMem_empty y) (fun he ↦ hxy he.symm)⟩

/-- The entire core is locally dense in a retained strip rectangle. -/
theorem nonempty_trace (D : Core) : Nonempty (GoodTrace D.points) := by
  refine ⟨⟨D.points, subset_rfl, ⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩⟩
  exact fun p _ ↦ D.dense p

/-- Under CH, every nonempty type of cardinal at most continuum has an ordinal enumeration. -/
theorem exists_omegaOne_enumeration {Y : Type} [Nonempty Y] (hY : #Y ≤ 𝔠)
    (hCH : continuum.{0} = aleph 1) : ∃ f : OmegaOne → Y, Function.Surjective f := by
  have hc : #Y ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact hY
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH supplies the coloring enumeration required by the recursion. -/
theorem exists_color_enumeration (D : Core) (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → Coloring D.points, Function.Surjective f := by
  have := nonempty_coloring D
  exact exists_omegaOne_enumeration (cardinal_coloring D) hCH

/-- CH supplies the trace enumeration required by the recursion. -/
theorem exists_trace_enumeration (D : Core) (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → GoodTrace D.points, Function.Surjective f := by
  have := nonempty_trace D
  exact exists_omegaOne_enumeration (cardinal_trace D) hCH

end TopologyByExample.Conj5Carrier
