/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Marks
public import TopologyByExample.Spaces.TreePiWeights.Reserve
public import TopologyByExample.Spaces.TreePiWeights.Necessary

/-!
# An admissible tree of π-weight continuum

No member of a proper filter extending the marked filter refines infinitely many marks.
Thus each such filter needs a base of size at least the continuum, forcing the π-weight
of the whole tree to be the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal Kannan Cardinals Cardinals.Standard CardinalCharacteristics

private theorem finitely_many {F : Filter D} [F.NeBot] (h : F ≤ marked)
    {U : Set D} (hu : U ∈ F) : {i : Bit | U ⊆ {d | mark i d}}.Finite := by
  by_contra hi
  obtain ⟨d, hd, i, ha, hn⟩ := Filter.nonempty_of_mem (inter_mem hu (h (miss_mem hi)))
  exact hn (ha hd)

/-- Every proper extension of the marked filter requires a base of cardinality continuum. -/
theorem marked_lower {κ : Cardinal.{0}} {F : Filter D} [F.NeBot]
    (h : F ≤ marked) (hb : SmallBase F κ) : 𝔠 ≤ κ := by
  obtain ⟨B, hm, hl, hr⟩ := hb
  let S (b : B) := {i : Bit | b.val ⊆ {d | mark i d}}
  have hf (b : B) : #(S b) ≤ ℵ₀ :=
    mk_le_aleph0_iff.mpr (finitely_many h (hl _ b.property)).countable
  have he : (⋃ b, S b) = Set.univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨b, hb, hs⟩ := hr _ (h (mark_mem i))
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hs⟩
  have hc := (mk_iUnion_le S).trans (mul_le_mul' le_rfl (ciSup_le' hf))
  rw [he, mk_univ, Bit, mk_set, mk_nat] at hc
  by_contra! hκ
  exact (mul_lt_of_lt aleph0_le_continuum (hm.trans_lt hκ) aleph0_lt_continuum).not_ge hc

/-- A full assignment with all node ultrafilters of character continuum gives both
weight and π-weight continuum. -/
theorem large_tree :
    ∃ v : ℕ → Ultrafilter D, (∀ n, (v n : Filter D) ≤ rows) ∧ RKIncomparable v ∧
      @piWeight Node (treeTopology v) = 𝔠 ∧ @weight Node (treeTopology v) = 𝔠 := by
  obtain ⟨v, hv, hr⟩ := exists_incomparable_of_reserve marked marked_reserve
  let : TopologicalSpace Node := treeTopology v
  have hp : 𝔠 ≤ piWeight Node := by
    obtain ⟨_, _, ⟨x, hx⟩, h⟩ := small_on_open (v := v) le_rfl
    exact marked_lower (hv (label (0, x))) (h x hx)
  have hw := piWeight_le_weight Node
  have hc := weight_upper v
  exact ⟨v, fun n ↦ (hv n).trans marked_le_rows, hr,
    le_antisymm (hw.trans hc) hp, le_antisymm hc (hp.trans hw)⟩

/-- The continuum value needs no additional set-theoretic assumption. -/
theorem admits_continuum : AdmitsTreePiWeight 𝔠 := by
  obtain ⟨v, hv, hr, hp, _⟩ := large_tree
  exact (admits_iff _).mpr ⟨v, hv, hr, hp⟩

end TopologyByExample.TreePiWeights
