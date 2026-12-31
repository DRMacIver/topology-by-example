/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
public import TopologyByExample.Forcing.MixedIteration.Tests

/-!
# Preserving a filling family through finite support iterations

There is no restriction on the length. An iterand only has to be filling when the
family is still filling in the corresponding intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel Filling

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α f : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- A filling order at every active stage preserves filling, with arbitrary width
and with no restriction on the cofinality of the length. -/
theorem fills (hα : α ∈ insert I.L I.L)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G) (hf : f ∈ M.carrier)
    (h : Fills M.carrier (aleph1In M.carrier) f)
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, β ∈ α → I.Good β (I.le book β) (apply book β) →
      ∀ K, ∀ hK : IsGeneric (I.before hb hbf hβ) K,
        Fills (M.extend _ hK).carrier (aleph1In M.carrier) f →
        FillsRel (M.extend _ hK).carrier (aleph1In M.carrier) f I.W
          (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) :
    Fills (M.extend _ hG).carrier (aleph1In M.carrier) f := by
  have hw := omega_mem (M := M.carrier)
  have ho := aleph1In_mem (M := M.carrier)
  choose E hE T hT ht using fun k : {k : ZFSet.{u} // k ∈ ZFSet.omega} ↦
    exists_tests hf ho k.val k.property
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine (fills_iff (hs hf) (hs ho) ht).mpr (I.eventuallyHits hα (fun γ hγ _ ↦ hccc γ hγ)
    hG (prod_mem hw hw) (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega)
    hE hT ho isOrdinal_aleph1In ?_ ((fills_iff hf ho ht).mp h) ?_)
  · rw [← ccc_aleph1In_eq M _ (hccc _ hα) hG]
    exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc
  intro β hβ hβα hg hK hkeep k
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hg hK
  have hs' : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact (ht k).hitsBelow (hs' hf) (hs' ho) k.property Q.P_mem Q.le_mem Q.le_subset
    (fun _ _ _ _ _ _ h₁ h₂ ↦ Q.le_trans h₁ h₂) (hstep _ hβ hβα hg _ hK
      ((fills_iff (hs' hf) (hs' ho) ht).mpr hkeep))

end TopologyByExample.Forcing.FSFrame
