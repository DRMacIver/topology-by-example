/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Density
public import TopologyByExample.Forcing.Boolean.Quotient.Separated
public import TopologyByExample.Forcing.Boolean.Quotient.Witness

/-!
# The internal countable chain condition for quotients

Read a new antichain by a ground relation. No surviving condition can
witness two distinct labels. One condition of the first generic therefore
excludes such collisions below its image. Below this image all possible
labels form a ground set, countable by the ground chain condition. It
covers the antichain in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The ground already has a countable set covering each new antichain. -/
theorem quotient_antichain_cover (hccc : HasCCC M.carrier Q) {A : ZFSet.{u}}
    (hA : A ∈ (M.extend P hG).carrier) (ha : (i.quotient hG).IsAntichain A) :
    ∃ X ∈ M.carrier, X ⊆ Q.P ∧ IsCountableIn M.carrier X ∧ A ⊆ X := by
  obtain ⟨R, hR, he⟩ := ForcingPoset.exists_readRelation hG Q.P_mem hA
  have hread : P.readRelation G Q.P R = A := by
    ext a
    rw [he, ZFSet.mem_inter]
    exact ⟨And.right, fun h ↦ ⟨((i.mem_quotient hG).mp (ha.1 h)).1, h⟩⟩
  let Bad (r : ZFSet.{u}) := ∃ x ∈ Q.P, ∃ y ∈ Q.P, x ≠ y ∧
    i.Witnesses R x r ∧ i.Witnesses R y r
  have hb : Definable1 M.carrier Bad :=
    (Delta0Pred.bex_const trans Q.P_mem (Delta0Pred.bex_const trans Q.P_mem
      ((Delta0Pred.eq nonempty 1 0).not.and
        ((i.delta0_witnesses hR 1 2).and (i.delta0_witnesses hR 0 2))))).toDefinable
  obtain ⟨p, hp, hgood⟩ := i.quotient_exclude hG hb fun r hr h ↦ by
    obtain ⟨x, -, y, -, hne, hx, hy⟩ := h
    have hxA := hx.read hG hr
    have hyA := hy.read hG hr
    rw [hread] at hxA hyA
    exact ha.2 x hxA y hyA hne ⟨r, hr, (i.quotient_le_iff hG).mpr ⟨hr, hx.1⟩,
      (i.quotient_le_iff hG).mpr ⟨hr, hy.1⟩⟩
  let F (x r : ZFSet.{u}) := Q.Le r (apply i.fn p) ∧ i.Witnesses R x r
  have hF (j k : ℕ) : Delta0Pred M.carrier (fun ρ ↦ F (ρ j) (ρ k)) :=
    ((Q.delta0_le (k + 1) 0).spec (trans Q.P_mem (i.apply_mem_P (hG.subset hp)))).and
      (i.delta0_witnesses hR j k)
  let X := ZFSet.sep (fun x ↦ ∃ r ∈ Q.P, F x r) Q.P
  have hX : X ∈ M.carrier :=
    sep_mem_of_definable (P := fun x ↦ ∃ r ∈ Q.P, F x r)
      (Delta0Pred.bex_const trans Q.P_mem (hF 1 0)).toDefinable Q.P_mem
  refine ⟨X, hX, fun _ h ↦ (ZFSet.mem_sep.mp h).1,
    hccc.countable_of_separated hX (R := F) (hF 0 1).toDefinable
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ?_, ?_⟩
  · rintro x _ y _ s _ t _ ⟨hsp, hx⟩ ⟨-, hy⟩ ⟨r, -, hrs, hrt⟩
    by_contra hne
    exact hgood r (hrs.trans hsp) ⟨x, hx.1.mem_right, y, hy.1.mem_right,
      hne, hx.mono hrs, hy.mono hrt⟩
  · intro x hx
    have hr : x ∈ P.readRelation G Q.P R := hread.symm ▸ hx
    exact ZFSet.mem_sep.mpr ⟨((i.mem_quotient hG).mp (ha.1 hx)).1,
      i.exists_witness_below hG hp (ha.1 hx) hr⟩

/-- A ccc forcing factors into a ccc subforcing and a ccc quotient. -/
theorem quotient_hasCCC (hccc : HasCCC M.carrier Q) :
    HasCCC (M.extend P hG).carrier (i.quotient hG) := by
  intro A hA ha
  obtain ⟨X, hX, -, ⟨f, hf, hi⟩, hsub⟩ := i.quotient_antichain_cover hG hccc hA ha
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact isCountableIn_of_subset hA (hs hX) hsub ⟨f, hs hf, hi⟩

end TopologyByExample.Forcing.CompleteEmbedding
