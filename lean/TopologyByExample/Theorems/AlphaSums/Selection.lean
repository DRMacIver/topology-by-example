/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Regions
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Simultaneous selections along well-founded sums

Each positive set of available innings has a positive subset on which
we can select infinitely many points per inning, with converging union.
At a non-leaf, the ultrafilter supplies decreasing regions and the P⁺
rule supplies finitely many successor problems per region.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter TallIdeal

namespace TopologyByExample.Alpha.Timing

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}
  {s : ℕ → Set X} {J : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

private theorem finite_assembly {V : Set X} {C : Set ℕ}
    (hk : ∀ i, WeakLaw (K i)) (hc : C.Finite)
    (h : ∀ i ∈ C, ∃ A ⊆ D ∩ V, Converges x A ∧ {j | (s j ∩ A).Infinite} ∉ K i) :
    ∃ A ⊆ D ∩ V, Converges x A ∧ ∀ i ∈ C, {j | (s j ∩ A).Infinite} ∉ K i := by
  choose! T ht hl hi using h
  refine ⟨⋃ i ∈ C, T i, iUnion₂_subset ht, ?_, ?_⟩
  · intro U hu
    simp only [iUnion_sdiff]
    exact hc.biUnion fun i hm ↦ hl i hm U hu
  intro i hm he
  refine hi i hm ((hk i).lower ?_ he)
  intro j hj
  exact hj.mono (inter_subset_inter Subset.rfl fun _ hz ↦
    mem_iUnion₂.mpr ⟨i, hm, hz⟩)

private theorem assembly (hx : BisequentialOn x D) (hj : Law J) (hp : PPlus J)
    (hk : ∀ i, WeakLaw (K i))
    (h : ∀ i V, available x D s V ∉ K i →
      ∃ A ⊆ D ∩ V, Converges x A ∧ {j | (s j ∩ A).Infinite} ∉ K i)
    {V : Set X} (hv : available x D s V ∉ sumAlong J K) :
    ∃ A ⊆ D ∩ V, Converges x A ∧ {j | (s j ∩ A).Infinite} ∉ sumAlong J K := by
  obtain ⟨p, he, hu⟩ := (weakLaw_sumAlong hj hk).ultrafilter hv
  obtain ⟨B, hb, hd, ht⟩ := hx.paste p he
  let E n := {i | available x D s (V ∩ B n) ∉ K i}
  have ha : Antitone E := by
    intro m n hmn i hi hn
    exact hi ((hk i).lower (available_mono (inter_subset_inter Subset.rfl (hd hmn))) hn)
  obtain ⟨C, hc, hs, hh⟩ := (pPlus_iff hj).mp hp E ha fun n ↦ hu _ (hb n)
  choose A ht' hl hw using fun n ↦ finite_assembly hk (hc n)
    (fun i hi ↦ h i (V ∩ B n) (hs n hi))
  refine ⟨⋃ n, A n, iUnion_subset fun n _ hz ↦ ⟨(ht' n hz).1, (ht' n hz).2.1⟩,
    ht A (fun n _ hz ↦ ⟨(ht' n hz).1, (ht' n hz).2.2⟩) hl, fun hn ↦ hh (hj.lower ?_ hn)⟩
  intro i hi he'
  obtain ⟨n, hm⟩ := mem_iUnion.mp hi
  exact hw n i hm ((hk i).lower (fun j hj ↦
    hj.mono (inter_subset_inter Subset.rfl (subset_iUnion A n))) he')

/-- A positive set of available innings for any iterated rule admits
simultaneous infinite selections on a positive set of innings. -/
theorem Iterated.selection (hj : Iterated J) (hx : BisequentialOn x D)
    (s : ℕ → Set X) (V : Set X) (hv : available x D s V ∉ J) :
    ∃ A ⊆ D ∩ V, Converges x A ∧ {j | (s j ∩ A).Infinite} ∉ J := by
  induction hj generalizing V with
  | leaf i =>
    have hi : i ∈ available x D s V := of_not_not hv
    obtain ⟨A, ha, -, hf, hl⟩ := Tests.not_mem_iff.mp hi
    refine ⟨A, fun _ hz ↦ ⟨(ha hz).1, (ha hz).2.2⟩, hl, fun hn ↦ hn ?_⟩
    exact hf.mono fun _ hz ↦ ⟨(ha hz).2.1, hz⟩
  | node he hp h ih => exact assembly hx he hp (fun i ↦ (h i).law) ih hv

end TopologyByExample.Alpha.Timing
