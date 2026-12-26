/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Forcing.PnRows.Thin

/-!
# Splitting the forcing of finite trees

Choose a new top level and a second level in the gap below it. Insert
the intermediate level in two different ways. A fixed node at the top
has an active predecessor at this level in one extension and an inactive
one in the other. Uniqueness of predecessors rules out a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open TransitiveModel GenericLSpace GenericLSpace.FiniteTrees

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem nextLevel (e : Lev V) : ∃ x, e < x := by
  obtain ⟨d, hd⟩ := exists_lev (isLimitOrdinal_aleph1In.2.2 _ (lev_mem e))
  exact ⟨d, lev_mem_lev.mp (hd.symm ▸ ZFSet.mem_insert _ _)⟩

/-- Every condition in the node forcing has incompatible extensions. -/
theorem treePoset_splits : (treePoset V).Splits := by
  classical
  intro p hp
  obtain ⟨e, he, hm⟩ := Set.exists_max_image _ id (finite_levels (isTree hp))
    ⟨_, isLevel_bot hp⟩
  obtain ⟨x, hx⟩ := nextLevel e
  obtain ⟨d, hd⟩ := nextLevel x
  obtain ⟨q, hqp, ⟨n, hn⟩, hnew⟩ := exists_level_le hp d
  have ht := isTree hqp.mem_left
  have ha {u} (hu : IsLevel (Rel (V := V) q) u) (hne : u ≠ d) : u < x := by
    obtain ⟨k, hk⟩ := hu
    exact lt_of_le_of_lt (hm u ⟨k, hnew (u, k) hne hk⟩) hx
  have hnx : ¬ IsLevel (Rel (V := V) q) x :=
    fun hu => (lt_irrefl x) (ha hu hd.ne)
  have hm' : ∀ a, IsLevel (Rel (V := V) q) a → x < a → d ≤ a :=
    fun a hu hxa => le_of_eq (by_contra fun h => hxa.not_ge (ha hu (Ne.symm h)).le)
  have he' : IsLevel (Rel (V := V) q) e :=
    IsLevel.mono he (treePoset_le.mp hqp).2.2.sub
  have insertLevel (b : Prop) : ∃ r, (treePoset V).Le r p ∧
      ∃ k, Rel r (d, n) (x, k) ∧ (Act k ↔ b) := by
    obtain ⟨t, htree, hext, _, hpred, _⟩ := ht.exists_level hnx ⟨e, hx, he'⟩
      (B := fun _ => b) (fun _ _ _ => Iff.rfl)
    obtain ⟨r, hr, rfl⟩ := exists_le hqp.mem_left htree hext
    exact ⟨r, (treePoset V).le_trans hr hqp, hpred d ⟨n, hn⟩ hd hm' n hn⟩
  obtain ⟨r, hr, i, hi, h₁⟩ := insertLevel True
  obtain ⟨s, hs, j, hj, h₂⟩ := insertLevel False
  refine ⟨r, hr.mem_left, s, hs.mem_left, hr, hs, ?_⟩
  rintro ⟨w, hw, hwr, hws⟩
  have heq := (isTree hw).uniq ((treePoset_le.mp hwr).2.2.sub hi)
    ((treePoset_le.mp hws).2.2.sub hj)
  exact h₂.mp (heq ▸ h₁.mpr trivial)

end Signed

end TopologyByExample.Forcing
