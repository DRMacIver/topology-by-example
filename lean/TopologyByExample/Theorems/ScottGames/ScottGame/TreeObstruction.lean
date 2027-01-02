/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreePoints

/-!
# No countable family can give bases at the minimal points

Sandwich one finite omission test between an inner and outer
member of the putative family. For a fixed pair of members, the
finite test can serve only finitely many twin pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns

variable {H : CoverFamilies}

/-- The test on the top level forbidding finitely many entries. -/
def omitSet (H : CoverFamilies) (F : Finset OmegaOne) :=
  {x : level H | ∀ z ∈ F, z ∉ x.val.E}

theorem omit_isOpen (H : CoverFamilies) (F : Finset OmegaOne) : IsOpen (omitSet H F) := by
  have h : omitSet H F = Subtype.val ⁻¹' (⋂ z ∈ F, miss (system H) z) := by
    ext
    simp [omitSet, miss]
  rw [h]
  exact (isOpen_biInter_finset fun _ _ ↦ open_miss _ _).preimage continuous_subtypeVal

theorem omit_basis {V : Set (level H)} (ho : IsOpen V) {x : level H} (hx : x ∈ V) :
    ∃ F, x ∈ omitSet H F ∧ omitSet H F ⊆ V := by
  obtain ⟨U, hu, hU⟩ := isOpen_induced_iff.mp ho
  have he : x.val.ht = 1 := x.property
  obtain ⟨t, F, _, h, hs⟩ := basis hu (show x.val ∈ U by
    change x ∈ Subtype.val ⁻¹' U
    rwa [hU]) (by rw [he]; exact zero_lt_one)
  refine ⟨F, h.2, fun y hy ↦ ?_⟩
  rw [← hU]
  exact hs ⟨h.1.trans_eq (he.trans (show y.val.ht = 1 from y.property).symm), hy⟩

theorem no_countable_basis (H : CoverFamilies) (B : Set (Set (level H))) (hc : B.Countable)
    (ho : ∀ V ∈ B, IsOpen V)
    (hs : ∀ a : OmegaOne, ∀ U ∈ 𝓝 (twin H a true),
      ∃ V ∈ B, twin H a true ∈ V ∧ V ⊆ U) : False := by
  classical
  let J := {p : Set (level H) × Set (level H) |
    p ∈ B ×ˢ B ∧ ∃ F, p.1 ⊆ omitSet H F ∧ omitSet H F ⊆ p.2}
  have hJ : J.Countable := (hc.prod hc).mono (fun _ h ↦ h.1)
  have : Countable J := hJ.to_subtype
  choose F hf hf' using fun p : J ↦ p.property.2
  let r (a : OmegaOne) := code (root, label (a, false))
  have hr : Function.Injective r := fun a b h ↦
    congrArg Prod.fst (label.injective (congrArg Prod.snd (code.injective h)))
  have hall : (univ : Set OmegaOne).Countable := by
    apply ((countable_iUnion fun p : J ↦ (F p).finite_toSet.countable).preimage hr).mono
    intro a _
    have hne : twin H a true ∈ omitSet H {r a} := by
      intro z hz
      rw [Finset.mem_singleton.mp hz]
      exact (separates H a).1
    obtain ⟨V, hv, hx, hsub⟩ := hs a _ ((omit_isOpen _ _).mem_nhds hne)
    obtain ⟨T, ht, ht'⟩ := omit_basis (ho V hv) hx
    obtain ⟨W, hw, he, he'⟩ := hs a _ ((omit_isOpen _ _).mem_nhds ht)
    let p : J := ⟨(W, V), ⟨hw, hv⟩, T, he', ht'⟩
    have hm : twin H a false ∉ omitSet H (F p) := fun h ↦
      hsub (hf' p h) _ (Finset.mem_singleton_self _) (separates _ _).2
    obtain ⟨z, hz, hz'⟩ : ∃ z ∈ F p, z ∈ (twin H a false).val.E := by
      simpa [omitSet] using hm
    rw [distinguish a (hf p he z hz) hz'] at hz
    exact mem_iUnion.mpr ⟨p, hz⟩
  exact not_countable_univ hall

end TopologyByExample.ScottGame.Tower
