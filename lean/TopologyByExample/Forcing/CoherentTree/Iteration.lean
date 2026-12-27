/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Book
public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.Boolean.Product.Extension
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Iterations whose product with a fixed poset is ccc

Let `T` be a poset. If the product of each nontrivial iterand of a finite support iteration with
`T` is ccc in the extension by the previous stages, then the product of the iteration with `T` is
ccc.

* `stageCCC_of_prod`: the condition on the iterands used for general finite support iterations.
* `prod_hasCCC_of_step`: the chain condition for the product of an iterand with `T` may be proved
  from the one for the product of the previous stage with `T`.
* `stageCCC_of_twistGood`: the condition holds if the names of the iterands and of their twists by
  a code of `T` are used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : CTM.{u}}

section Product

variable {P T : ForcingPoset M.carrier}

/-- The second coordinates of a generic filter for a product form a generic filter over the
extension by the first coordinates. -/
theorem b3ProdPoset_snd_generic {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset P T) H)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) (hKH : K = {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}) :
    IsGeneric (T.lift (subset_genericExtension P hK.one_mem) :
      ForcingPoset (M.extend P hK).carrier) {t | ∃ p ∈ P.P, ZFSet.pair p t ∈ H} :=
  Product.second_projection (P := P) (Q := T) hH hK hKH

end Product

/-- If the product of a ccc poset with `T` is ccc, then `T` is ccc in the extensions. -/
theorem lift_hasCCC_of_prod {P T : ForcingPoset M.carrier} (hP : HasCCC M.carrier P)
    (h : HasCCC M.carrier (b3ProdPoset P T)) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    HasCCC (M.extend P hK).carrier (T.lift (subset_genericExtension _ hK.one_mem)) :=
  fun A hA h' ↦ thinIn_of_prod_hasCCC hP (prod_hasCCC_comm h) hK A hA h'.1 h'.2

section Iteration

variable (I : FSFrame M.carrier) {book β : ZFSet.{u}} (hB : book ∈ M.carrier)
  {T : ForcingPoset M.carrier}

/-- If the product of an iterand with `T` is ccc in the extension by the previous stages, then the
iterand is ccc in the extension by the product of these stages with `T`. -/
theorem stageCCC_of_prod (hf : ZFSet.IsFunc I.L I.names book) (hβ : β ∈ I.L)
    (h : ∀ (hg : I.Good β (I.le book β) (apply book β)) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hB hf hβ) K), HasCCC (M.extend _ hK).carrier (b3ProdPoset
        (I.stagePoset hB hf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hf hβ) hg hK)
        (T.lift (subset_genericExtension _ hK.one_mem)))) : I.StageCCC hB hf T hβ := by
  intro hg H hH A hA hAW hanti
  have hK := (b3ProdPoset_fst_generic hH).1
  have hb := b3ProdPoset_snd_generic hH hK rfl
  have he : H = Product.joint {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
      {t | ∃ p ∈ (I.before hB hf hβ).P, ZFSet.pair p t ∈ H} := by
    refine Set.ext fun z ↦ ⟨fun hz ↦ ?_, ?_⟩
    · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hz)
      exact Product.mem_joint.mpr ⟨⟨t, ht, hz⟩, p, hp, hz⟩
    · rintro ⟨p, ⟨t', ht', h1⟩, t, ⟨p', hp', h2⟩, rfl⟩
      exact (prod_generic_split hH).2.2 p t |>.mpr ⟨((prod_generic_split hH).2.2 _ _ |>.mp h1).1,
        ((prod_generic_split hH).2.2 _ _ |>.mp h2).2⟩
  have hext : (M.extend _ hH).carrier = ((M.extend _ hK).extend _ hb).carrier := by
    refine Eq.trans ?_ (Product.joint_extension hK hb)
    change genericExtension M.carrier _ H = genericExtension M.carrier _ (Product.joint _ _)
    rw [← he]
    rfl
  have hp := h hg _ hK
  obtain ⟨f, hf, hfi⟩ := thinIn_of_prod_hasCCC (hasCCC_of_prod (prod_hasCCC_comm hp)) hp hb A
    (hext ▸ hA) hAW fun x hx y hy hne ⟨z, hz, h1, h2⟩ ↦ hanti x hx y hy hne ⟨z, hz, h1, h2⟩
  exact ⟨f, hext ▸ hf, hfi⟩

/-- **Products of the stages with ccc posets.** Let `T i` be ccc posets. Suppose that for each stage
which has ccc products with all of them, the next iterand has ccc products with them in the
extension. Then all stages have ccc products with them. -/
theorem prod_hasCCC_of_step (hf : ZFSet.IsFunc I.L I.names book) {ι : Type*}
    {T : ι → ForcingPoset M.carrier} (hT : ∀ i, HasCCC M.carrier (T i))
    (h : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L),
      (∀ i, HasCCC M.carrier (b3ProdPoset (I.before hB hf hβ) (T i))) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hB hf hβ) K)
        (Q : ForcingPoset (M.extend _ hK).carrier), Q.P = I.W →
        Q.le = I.eval (apply book β) (genericSet (I.before hB hf hβ) K) → ∀ i,
          HasCCC (M.extend _ hK).carrier
            (b3ProdPoset Q ((T i).lift (subset_genericExtension _ hK.one_mem))))
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) (i : ι) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hB hf α hα) (T i)) := by
  induction α using ZFSet.inductionOn generalizing i with
  | _ α ih =>
  exact I.prod_ccc hB hf (T i) (hT i) α hα fun β hβ hβα ↦ stageCCC_of_prod I hB hf hβ
    fun _ K hK ↦ h β hβ (fun i ↦ ih β hβα _ i) K hK _ rfl rfl i

/-- If the name of the iterand and the name for its twist are used, then the product of the iterand
with the coded poset is ccc. -/
theorem stageCCC_of_twistGood {L : ZFSet.{u}} (hL : L ∈ M.carrier) (ho : ZFSet.IsOrdinal L)
    (hf : ZFSet.IsFunc L (FSFrame.cccPreorders hL ho).names book) (hβ : β ∈ L)
    {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}} (hC : IsCode T θ Λ f g)
    (h : (FSFrame.cccPreorders hL ho).Good β ((FSFrame.cccPreorders hL ho).le book β)
        (apply book β) →
      TwistGood (.cccPreorders hL ho) Λ β ((FSFrame.cccPreorders hL ho).le book β) (apply book β)) :
    (FSFrame.cccPreorders hL ho).StageCCC hB hf T hβ := by
  let I : FSFrame M.carrier := .cccPreorders hL ho
  refine stageCCC_of_prod I hB hf hβ fun hg K hK ↦ ?_
  obtain ⟨-, F, hF, ht, hG⟩ := h hg
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨_, hcc⟩ := (FSFrame.cccPreorders_good_iff hB hL ho hf _
    (FSFrame.cccPreorders_hasCCC hB hL ho hf _ _) hF).mp hG
  refine hC.prod_hasCCC hMK (R := I.eval (apply book β) (genericSet (I.before hB hf hβ) K))
    (idFunc_mem (hMK aleph1In_mem)) (isBijection_idFunc _).1.1 (fun q hq ↦ ⟨q, hq, apply_idFunc hq⟩)
    (fun ξ hξ η hη ↦ by rw [apply_idFunc hξ, apply_idFunc hη]; exact Iff.rfl) fun A hA hAs ha ↦ ?_
  have he := nameValue_isTwistName (G := genericSet (I.before hB hf hβ) K) ht
  exact hcc K hK A hA ⟨hAs, fun ξ hξ η hη hne ⟨ζ, hζ, h1, h2⟩ ↦
    ha ξ hξ η hη hne ζ hζ ⟨he ▸ h1, he ▸ h2⟩⟩

end Iteration

end TopologyByExample.Forcing.CoherentTree
