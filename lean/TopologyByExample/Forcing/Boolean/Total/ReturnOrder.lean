/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Reflector.Density
public import TopologyByExample.Forcing.Boolean.Total.Reading
public import TopologyByExample.Forcing.Boolean.Total.ReturnLabels

/-!
# A split comparison after any first generic

In the first extension the map sending an original label to a constant
name is a dense complete embedding. Its graph was already in the ground.
Reading the returned labels gives an exact left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanStage

open CompleteEmbedding TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
  {x y : ZFSet.{u}}

theorem name_eval_mem : x ∈ (F.name.eval hG).P ↔ x ∈ L.X := by
  rw [F.name_eval]
  rfl

theorem name_eval_check_le (hx : x ∈ L.X) (hy : y ∈ L.X) :
    (F.name.booleanStage.eval hG).Le (check P.one x) (check P.one y) ↔
      (F.name.eval hG).Le x y := by
  rw [F.name.eval_total_le_iff hG (F.check_mem_totalLabels hx) (F.check_mem_totalLabels hy),
    val_check hG.one_mem, val_check hG.one_mem]

theorem checkLabel_denseMap :
    DenseMap (F.name.eval hG) (F.name.booleanStage.eval hG) (check P.one) where
  definable := definable2_check (subset_genericExtension P hG.one_mem P.one_mem)
  maps := fun _ hx ↦ F.check_mem_totalLabels ((F.name_eval_mem hG).mp hx)
  one := by rw [F.name_eval]; rfl
  mono := fun h ↦ (F.name_eval_check_le hG ((F.name_eval_mem hG).mp h.mem_left)
    ((F.name_eval_mem hG).mp h.mem_right)).mpr h
  compatible := by
    rintro x hx y hy ⟨z, hz, hzx, hzy⟩
    rw [F.name.eval_total_le_iff hG hz (F.check_mem_totalLabels ((F.name_eval_mem hG).mp hx)),
      val_check hG.one_mem] at hzx
    rw [F.name.eval_total_le_iff hG hz (F.check_mem_totalLabels ((F.name_eval_mem hG).mp hy)),
      val_check hG.one_mem] at hzy
    exact ⟨_, hzx.mem_left, hzx, hzy⟩
  dense := by
    intro σ hσ
    have hv : val G σ ∈ (F.name.eval hG).P := F.name.evalLabel_mem hG ⟨σ, hσ⟩
    refine ⟨_, hv, ?_⟩
    rw [F.name.eval_total_le_iff hG (F.check_mem_totalLabels ((F.name_eval_mem hG).mp hv)) hσ,
      val_check hG.one_mem]
    exact .refl hv

/-- The section of evaluation by constant names. Its domain equals `F.eval hG`. -/
def checkSection : CompleteEmbedding (F.name.eval hG) (F.name.booleanStage.eval hG) :=
  (F.checkLabel_denseMap hG).embedding

theorem checkSection_apply (hx : x ∈ L.X) :
    apply (F.checkSection hG).fn x = check P.one x :=
  (F.checkLabel_denseMap hG).apply_graph ((F.name_eval_mem hG).mpr hx)

theorem checkSection_mem : (F.checkSection hG).fn ∈ M.carrier := by
  change ZFSet.pairSep (fun x y ↦ y = check P.one x) (F.name.eval hG).P
    F.name.totalLabels.X ∈ M.carrier
  rw [F.name_eval]
  exact pairSep_mem (definable2_check P.one_mem) L.mem F.name.totalLabels.mem

theorem checkSection_dense : (F.checkSection hG).Dense :=
  (F.checkLabel_denseMap hG).embedding_dense

theorem checkSection_left :
    (F.name.labelEmbedding hG).comp (F.checkSection hG) =
      CompleteEmbedding.id (F.name.eval hG) := by
  refine CompleteEmbedding.ext fun x hx ↦ ?_
  have ht := (F.name_eval_mem hG).mp hx
  rw [comp_apply _ _ hx, F.checkSection_apply hG ht, F.name.labelEmbedding_apply hG
    (F.check_mem_totalLabels ht), val_check hG.one_mem, id_apply hx]

theorem checkSection_right :
    (F.checkSection hG).onPositive.comp (F.name.labelEmbedding hG).onPositive =
      CompleteEmbedding.id (F.name.booleanStage.eval hG).booleanPoset := by
  have hi := (F.checkSection_dense hG).onPositive_isIso
  have he : (F.name.labelEmbedding hG).onPositive.comp (F.checkSection hG).onPositive =
      CompleteEmbedding.id (F.name.eval hG).booleanPoset := by
    rw [← onPositive_comp, F.checkSection_left, onPositive_id]
  rw [hi.unique he, hi.comp_inv]

end TopologyByExample.Forcing.BooleanStage
