/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Earlier
public import TopologyByExample.Forcing.Boolean.Marked.Product
public import TopologyByExample.Forcing.Boolean.Lottery.Coin

/-!
# Two tests for membership in an earlier extension

A splitting factor contributes a genuinely new object. An atomic selector gives
an old object whose identity can depend on the generic. These test the distinction
between local and uniform witnesses in the criterion of Vinicius de Oliveira Rodrigues,
*Teoria dos Conjuntos*, Definition 15.6.9.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Earlier

open TransitiveModel ForcingPoset

variable {V : CTM.{u}} {A B : ForcingPoset V.carrier}

/-- Testing the generic itself against the ground recovers the strictness request. -/
theorem strict_value (P : ForcingPoset V.carrier) :
    (Joint.strict P).value = ((ground P).value (gDot_mem P))ᶜ := by
  apply eq_of_point
  intro G hg
  rw [Joint.Request.point_value _ hg, Joint.strict_holds_iff_new hg, map_compl']
  exact not_congr ((ground_iff _ (isName_gDot P.one_mem_P) hg).trans (by
    rw [val_gDot hg.toIsFilter])).symm

/-- The translated second generic was never in the first extension of a product
when the second factor splits. -/
theorem absent (hs : B.Splits) :
    (stage (prodInl A B)).value ((prodInr A B).mapName_mem (gDot_mem B)) = ⊥ := by
  apply eq_of_point
  intro H hh
  have hn := isName_gDot B.one_mem_P
  rw [map_bot, stage_iff _ _ ((prodInr A B).isName_mapName hn) hh,
    CompleteEmbedding.val_mapName _ hn, val_gDot ((prodInr A B).preimage_isGeneric hh).toIsFilter]
  exact iff_false_intro (Marked.right_generic_new A hs hh)

/-- Even after further forcing, the right generic entered between the left
projection and the product, in every run. -/
theorem product_between {C : ForcingPoset V.carrier} (j : CompleteEmbedding (prodPoset A B) C)
    (hs : B.Splits) :
    Joint.value (between (prodInl A B) j
      (j.mapName_mem ((prodInr A B).mapName_mem (gDot_mem B)))) = ⊤ := by
  rw [between_map _ _ ((prodInr A B).mapName_mem (gDot_mem B))
    ((prodInr A B).isName_mapName (isName_gDot B.one_mem_P)), absent hs, compl_bot, map_top]

open Lottery in
/-- A generic selector is always old, yet no single old value works for every generic. -/
theorem no_uniform_check (V : CTM.{u}) :
    let R := coin V
    (ground R).value (gDot_mem R) = ⊤ ∧
      ¬ ∃ x ∈ V.carrier, ForcesEq R R.one (gDot R.P R.one) (check R.one x) := by
  let R := coin V
  constructor
  · apply eq_of_point
    intro H hh
    rw [map_top, ground_iff _ (isName_gDot R.one_mem_P) hh, val_gDot hh.toIsFilter]
    exact iff_true_intro (Lottery.genericSet_mem _ hh)
  rintro ⟨x, hx, hf⟩
  have hval (H) (hh : IsGeneric R H) : genericSet R H = x := by
    have he := (forcesEq_iff_forall_generic V R R.one_mem_P (gDot_mem R)
      (check_mem R.one_mem hx) (isName_gDot R.one_mem_P) (isName_check R.one_mem_P _)).mp
        hf H hh hh.one_mem
    rwa [val_gDot hh.toIsFilter, val_check hh.one_mem] at he
  obtain ⟨⟨K, hk, h₁⟩, H, hh, h₂⟩ := both V
  apply h₂
  apply (hh.point_atCondition (zero_mem V)).mpr
  rw [← mem_genericSet hh.subset, hval H hh, ← hval K hk, mem_genericSet hk.subset]
  exact (hk.point_atCondition _).mp h₁

end TopologyByExample.Forcing.Earlier
