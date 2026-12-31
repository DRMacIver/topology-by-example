/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trees.Relation
public import TopologyByExample.Forcing.PointChains.Trees.Masters
public import TopologyByExample.Forcing.GradedFull.SmallSpec

/-!
# Parameters for a tree stage with small names

Besides the coded order, keep names for the original order and for the
relation associating codes with raw conditions. The raw names are only
parameters for the proof. They are never entries of an iteration condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit TreePoset NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {β A L E o : ZFSet.{u}}

/-- The three names used in transferring chain masters and filter extensions. -/
structure Parameters (P : ForcingPoset M.carrier)
    (Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (A L E : ZFSet.{u}) : Prop where
  carrier : IsName P.P A
  order : IsName P.P L
  codes : IsName P.P E
  val_carrier : ∀ G (hG : IsGeneric P G), val G A = (treePoset (M.extend P hG).carrier).P
  val_order : ∀ G (hG : IsGeneric P G), val G L = (treePoset (M.extend P hG).carrier).le
  thin : ∀ G (hG : IsGeneric P G),
    IsThinning (treePoset (M.extend P hG).carrier) (Q G hG) (val G E)

theorem Parameters.masters
    {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h : Parameters P Q A L E)
    (hm : ∀ θ K, Model M.carrier θ K → o ∈ K → β ∈ K → A ∈ K ∧ L ∈ K ∧ E ∈ K)
    (G) (hG : IsGeneric P G) :
    ChainMastersWith (Q G hG) (StageParameters P o β G) := by
  refine (h.thin G hG).masters chainProper_treePoset.masters fun _ _ _ hN ↦ ?_
  rw [← h.val_carrier G hG, ← h.val_order G hG]
  exact ⟨hN _ h.carrier fun θ K hk ho hc ↦ (hm θ K hk ho hc).1,
    hN _ h.order fun θ K hk ho hc ↦ (hm θ K hk ho hc).2.1,
    hN _ h.codes fun θ K hk ho hc ↦ (hm θ K hk ho hc).2.2⟩

/-- The relation pairs each code of a tree condition with its raw condition. -/
@[expose] def decoding (M : CTM.{u}) : Iterand.OrderFormula M.carrier where
  form V _ ρ := OrderAt V (ρ 2) (ρ 0) (ρ 0) ∧ (treePoset V).Le (ρ 1) (ρ 1) ∧
    ∃ t ∈ V, ∃ e ∈ V, Body (ρ 2) (ρ 0) (ρ 1) t e
  par _ := aleph1In M.carrier
  uniform := (uniform_orderAt.reindex (fun | 2 => 2 | _ => 0)).and
    ((uniform_le.reindex fun _ ↦ 1).and ((Uniform.bounded (pureDelta0_body 4 2 3 1 0)).ex.ex))
  par_mem _ := aleph1In_mem

/-- The coded iterand as a source of names. -/
abbrev coded (M : CTM.{u}) := (codedData M).iterand (empty_mem M.carrier)

/-- The name of the decoding relation. -/
abbrev codeName (M : CTM.{u}) := (coded M).relationName (iterand M) (decoding M)

theorem parameters (hβ : β ∈ M.carrier) (ho : P.one = ∅)
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (hq : ∀ G (hG : IsGeneric P G), Q G hG = codedPoset (M.extend P hG).carrier) :
    Parameters P Q ((iterand M).stageQP β P.P P.le) ((iterand M).stageQle β P.P P.le)
      (codeName M β P.P P.le) := by
  have hr (G) (hG : IsGeneric P G) :
      (iterand M).poset hβ P ho hG = treePoset (M.extend P hG).carrier := by
    change orderPoset _ (aleph1In M.carrier) = _
    rw [← h1 G hG, orderPoset_aleph1]
  have hc (G) (hG : IsGeneric P G) :
      (coded M).poset hβ P ho hG = codedPoset (M.extend P hG).carrier := by
    change codedAt _ (aleph1In M.carrier) = _
    rw [← h1 G hG, codedAt_aleph1]
  refine ⟨(iterand M).isName_stageQP P ho, (iterand M).isName_stageQle P ho,
    (coded M).isName_relationName _ _ P ho, fun G hG ↦ ?_, fun G hG ↦ ?_, fun G hG ↦ ?_⟩
  · rw [(iterand M).val_stageQP P ho hβ hG, hr G hG]
  · rw [(iterand M).val_stageQle P ho hβ hG, hr G hG]
  rw [hq G hG, codeName, (coded M).val_relationName (A := Codes (M.extend P hG).carrier)
    _ _ P ho hβ hG, hc G hG, hr G hG]
  · exact isThinning_codedPoset
  intro x hx y hy
  change OrderAt _ (aleph1In M.carrier) x x ∧ (treePoset _).Le y y ∧
    (∃ t ∈ (M.extend P hG).carrier, ∃ e ∈ (M.extend P hG).carrier,
      Body (aleph1In M.carrier) x y t e) ↔ _
  rw [← h1 G hG, orderAt_iff hx hx, codedAt_aleph1, hc G hG, hr G hG]
  exact and_congr ⟨fun h ↦ h.mem_left, fun h ↦ .refl h⟩
    (and_congr ⟨fun h ↦ h.mem_left, fun h ↦ .refl h⟩ Iff.rfl)

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
