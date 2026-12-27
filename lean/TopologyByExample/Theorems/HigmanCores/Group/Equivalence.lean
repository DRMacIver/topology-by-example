/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Assign
public import TopologyByExample.Theorems.HigmanCores.Group.Determine

/-!
# The fundamental groups of the forty contractions

Reading off the four generator values and assigning the prescribed
words are inverse changes of generators. The edge-path presentation
therefore identifies the fundamental group of every core with Higman's
group, including its torsion-freeness and noncommutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open EdgePath GroupTheory

noncomputable section

variable (i : Fin 40)

/-- Evaluate the normalized chart in Higman's group. -/
def toHigman : EdgePathGroup (tree i) →* HigmanGroup :=
  (assign_normal i HigmanGroup.x_succ_mul_x_mul_inv).eval

/-- Read off the inverse labels of the four generator edges. -/
def fromHigman : HigmanGroup →* EdgePathGroup (tree i) :=
  lift (universal_normal i).relations

theorem read_toHigman (k : Fin 4) :
    toHigman i (outer.read (universal i) k) = HigmanGroup.x k := by
  have h := congrFun (assign_read HigmanGroup.x) k
  rw [Region.read] at h
  rw [Region.read, map_inv, toHigman,
    Normal.eval_universal _ (retained_link i (outer_realizes.at_generator k).1)]
  exact h

theorem read_fromHigman (k : Fin 4) :
    fromHigman i (HigmanGroup.x k) = outer.read (universal i) k :=
  lift_apply _ k

theorem from_to :
    (fromHigman i).comp (toHigman i) = MonoidHom.id _ := by
  let f := (fromHigman i).comp (toHigman i)
  have he : outer.read (fun x y ↦ f (universal i x y)) = outer.read (universal i) := by
    funext k
    have hk : outer.read (fun x y ↦ f (universal i x y)) k =
        fromHigman i (toHigman i (outer.read (universal i) k)) := by
      rw [Region.read, Region.read, map_inv, map_inv]
      rfl
    rw [hk, read_toHigman, read_fromHigman]
  apply PresentedGroup.ext
  rintro ⟨⟨x, y⟩, hxy⟩
  have h := ((universal_normal i).map f).eq (universal_normal i) he ((link_idx i).mpr hxy)
  rw [universal_idx i hxy] at h
  exact h

theorem to_from :
    (toHigman i).comp (fromHigman i) = MonoidHom.id _ := by
  apply PresentedGroup.ext
  intro k
  change toHigman i (fromHigman i (HigmanGroup.x k)) = HigmanGroup.x k
  rw [read_fromHigman, read_toHigman]

/-- A simultaneous change of generators from the edge presentations to Higman's. -/
def presentation : EdgePathGroup (tree i) ≃* HigmanGroup :=
  MonoidHom.toMulEquiv (toHigman i) (fromHigman i) (from_to i) (to_from i)

end

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

namespace TopologyByExample.FinitePoset.HigmanCores

open EdgeLabels GroupCert

/-- The fundamental group of each core, in the standard four-generator presentation. -/
noncomputable def fundamentalGroup (i : Fin 40) (x : Core i) :
    FundamentalGroup (Core i) x ≃* higmanPres.Group := by
  letI := connected i
  exact Pi1Cert.mulEquivAt ((EdgePath.fundamentalGroupMulEquiv (tree i)).trans
    ((presentation i).trans higmanPresEquiv.symm)) x

/-- The fundamental group is infinite, nonabelian and torsion-free. -/
theorem pi1Values (i : Fin 40) :
    (⟨false, false, false, true⟩ : Pi1Cert.Pi1Values).Agrees (Core i) := by
  let _ := connected i
  exact Pi1Cert.Pi1Values.agrees_of_mulEquiv (fundamentalGroup i (root i)) _
    (iff_of_false (Pi1Cert.not_subsingleton_of_infinite inferInstance) Bool.false_ne_true)
    (iff_of_false (Pi1Cert.not_comm_of_exists higmanPres_exists_mul_ne_mul) Bool.false_ne_true)
    (iff_of_false (Pi1Cert.not_finite_of_infinite inferInstance) Bool.false_ne_true)
    (iff_of_true ((higmanPres_torsionFree : TorsionFree higmanPres.Group)) rfl)

end TopologyByExample.FinitePoset.HigmanCores
