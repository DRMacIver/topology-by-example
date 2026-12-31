/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.OpenProblems.Resolved.CharacterCwh
import TopologyByExample.OpenProblems.Resolved.WrbSpaces

/-!
# Collectionwise Hausdorffness at singular cardinals

For uncountable cofinality use the singular step in Deklan Webster's adaptation
of Tall's argument, with level bounds enlarged to dominate the character of
the space. Countable cofinality needs only the countable expansion lemma.

## References

* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc.
  46 (1974), 294–298.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SingularCharacter

open FirstCountableCwh

private theorem bases {X : Type} [TopologicalSpace X] {W : Type}
    (hW : topCharacter X ≤ #W) :
    ∃ N : X → W → Set X, (∀ x w, IsOpen (N x w)) ∧ (∀ x w, x ∈ N x w) ∧
      ∀ x O, IsOpen O → x ∈ O → ∃ w, N x w ⊆ O := by
  classical
  choose B ho hb he using fun x : X ↦ WrbSpaces.character_spec x
  have surj (x) : ∃ e : W → B x, Function.Surjective e := by
    obtain ⟨U, hu, _⟩ := hb x univ isOpen_univ trivial
    have : Nonempty (B x) := ⟨⟨U, hu⟩⟩
    have h : #(B x) ≤ #W := (he x).le.trans ((le_ciSup bddAbove_of_small x).trans hW)
    obtain ⟨f⟩ : Nonempty (B x ↪ W) := h
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  choose e hs using surj
  refine ⟨fun x w ↦ (e x w).val, fun x w ↦ (ho x _ (e x w).property).1,
    fun x w ↦ (ho x _ (e x w).property).2, fun x O hO hx ↦ ?_⟩
  obtain ⟨V, hv, sub⟩ := hb x O hO hx
  obtain ⟨w, hw⟩ := hs x ⟨V, hv⟩
  exact ⟨w, (congrArg Subtype.val hw).trans_subset sub⟩

/-- Under GCH, separation below a singular strong limit extends to separation at the
cardinal itself for normal spaces of smaller character. -/
public theorem op2564 (hgch : Cardinals.GCH.{0}) :
    Opit1SetTheoretic.TallSingularStrongLimitNormalCwh := by
  intro κ hκ hsing _ X _ _ _ hχ h D hc hd hs
  have sep (Y : Set X) (hy : IsClosed Y) (hd : IsDiscrete Y) (hs : #Y < κ) :
      IsPointSeparated Y := by
    obtain ⟨_, hu, hv⟩ := h Y hy hd hs
    exact isPointSeparated_of_subtype hu hv
  have cof : ℵ₀ ≤ κ.ord.cof := Ordinal.aleph0_le_cof_iff.mpr
    (Ordinal.one_lt_cof_iff.mpr (isSuccLimit_ord hκ.le))
  suffices hD : IsPointSeparated D by
    obtain ⟨U, hu, hv⟩ := hD
    exact ⟨fun d ↦ U d, fun d ↦ hu _ d.property, fun a b hab ↦
      hv a.property b.property (fun h ↦ hab (Subtype.ext h))⟩
  rcases cof.eq_or_lt with e | lt
  · exact isPointSeparated_of_cof_eq_aleph0 e.symm sep hc hd hs
  let W := (ℵ₀ ⊔ topCharacter X).out
  have hw : #W = ℵ₀ ⊔ topCharacter X := mk_out _
  have : Nonempty W := mk_ne_zero_iff.mp (hw.symm ▸ (aleph0_pos.trans_le le_sup_left).ne')
  obtain ⟨N, ho, hn, hb⟩ := bases (le_sup_right.trans hw.ge)
  exact CharacterCwh.isPointSeparated_of_singular ho hn hb hgch ⟨hκ.le, hsing.ne⟩
    lt (hw.trans_lt (sup_lt_iff.mpr ⟨hκ, hχ⟩)) sep hc hd hs

end TopologyByExample.OpenProblems.Resolved.SingularCharacter
