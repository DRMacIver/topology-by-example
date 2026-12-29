/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Criterion

/-!
# Topology from a supply of independent cyclic generators

Allow arbitrary injective reindexings in the block construction. Moving
the ultrafilters along the reindexings recovers the original sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

open Wallace

variable {G : Type} [AddCommGroup G]

theorem of_supply {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hsize : #(InjectiveSequence' G) ≤ κ)
    (hbig : κ ≤ 2 ^ 𝔠)
    (h : ∀ m (s : ℕ → G), Regular m s → Supply G κ m) :
    HasMainGroupTopology G := by
  classical
  let I := (Cardinal.ord #(InjectiveSequence' G)).ToType
  have heq : #I = #(InjectiveSequence' G) := by simp [I]
  obtain ⟨E⟩ := Cardinal.eq.mp heq
  have hi (i : I) : #(Iio i) < κ :=
    (mk_Iio_lt i (by simp [I])).trans_le (heq.le.trans hsize)
  obtain ⟨A, φ, a, hp, hs, ha⟩ := make_system hκ hi h
    (fun i ↦ (E i).val) (fun i ↦ (E i).property)
  obtain ⟨F⟩ : Nonempty (I ↪ Set ℝ) := by
    change #I ≤ #(Set ℝ)
    rw [mk_set, mk_real]
    exact heq.le.trans (hsize.trans hbig)
  obtain ⟨L⟩ := HighRank.limits_exist HighRank.blocks F
  let J := {x : G // x ≠ 0}
  choose χ hχ ht using fun j : J ↦ A.separate L hp j.property
  let C : FullCharacterPackage.{0, 0} G := {
    Code := I
    codeEquiv := E
    subsequence := fun _ ↦ id
    subsequence_strictMono := fun _ ↦ strictMono_id
    ultrafilter := fun i ↦ (L.p i).map (φ i)
    ultrafilter_free := fun i ↦ (φ i).injective.tendsto_cofinite.mono_left (L.free i)
    limitPoint := fun i ↦ A.e i + a i
    limitPoint_ne_zero := fun i h ↦ A.fresh i (by
      rw [eq_neg_of_add_eq_zero_left h]
      exact (A.H i).neg_mem (ha i))
    CharacterIndex := J
    character := χ
    character_detects := fun x hx ↦ ⟨⟨x, hx⟩, hχ _⟩
    character_limit := by
      intro i j
      rw [Ultrafilter.coe_map, tendsto_map'_iff, map_add]
      simpa [Function.comp_def, hs] using (ht j i).add_const (χ j (a i)) }
  exact C.hasMainGroupTopology

end TopologyByExample.OpenProblems.Resolved.MixedGroups
