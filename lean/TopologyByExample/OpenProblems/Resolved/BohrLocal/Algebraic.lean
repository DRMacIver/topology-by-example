/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Bounds

/-!
# Algebraic injections are Bohr embeddings

Every character on the subgroup extends to a character of the ambient
group. This proves that the induced topology is the Bohr topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

open BohrRetract (bohr unpack)
open Multiplicative

variable {G H : Type} [CommGroup G] [CommGroup H]

theorem bohr_hom (e : G →* H) : @Continuous _ _ (bohr G) (bohr H) e := by
  let : TopologicalSpace G := bohr _
  let : TopologicalSpace H := bohr _
  rw [continuous_iff_le_induced]
  rw [bohr, bohr, induced_iInf]
  exact le_iInf fun χ ↦ by rw [induced_compose]; exact iInf_le _ (χ.comp e)

theorem extend_char (e : G →* H) (hi : Injective e) (χ : G →* Circle) :
    ∃ ψ : H →* Circle, ψ.comp e = χ := by
  let u : Additive G →+ Additive H := {
    toFun := fun x ↦ Additive.ofMul (e x.toMul)
    map_zero' := congrArg Additive.ofMul (map_one e)
    map_add' := fun _ _ ↦ congrArg Additive.ofMul (map_mul e _ _) }
  have hu : Injective u := fun _ _ h ↦ Additive.toMul.injective (hi h)
  let b : Dual (Additive G) := unpack χ
  have hk : u.ker ≤ b.ker := fun x hx ↦ by
    rw [hu (show u x = u 0 from Eq.trans hx (map_zero u).symm)]
    exact b.ker.zero_mem
  obtain ⟨c, hc⟩ := BohrRetract.extend u b hk
  let w := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 by norm_num)
  let ψ : H →* Circle := {
    toFun := fun y ↦ w (c (Additive.ofMul y))
    map_one' := by simp [w, AddCircle.homeomorphCircle_apply]
    map_mul' := by
      intro x y
      simp [w, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_add] }
  refine ⟨ψ, ?_⟩
  ext x : 1
  change w (c (u (Additive.ofMul x))) = χ x
  rw [hc]
  exact w.apply_symm_apply _

theorem bohr_embedding (e : G →* H) (hi : Injective e) :
    @IsEmbedding _ _ (bohr G) (bohr H) e := by
  let : TopologicalSpace G := bohr _
  let : TopologicalSpace H := bohr _
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.mp (bohr_hom e)) ?_⟩, hi⟩
  rw [bohr, bohr, induced_iInf]
  apply le_iInf
  intro χ
  obtain ⟨ψ, rfl⟩ := extend_char e hi χ
  exact (iInf_le _ ψ).trans_eq induced_compose

end TopologyByExample.OpenProblems.Resolved.BohrLocal
