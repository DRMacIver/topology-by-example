/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.CoherentBook
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LongMixedTower.WidePad

/-!
# Preserving a fixed Souslin tree

Induct on the initial segments. The product criterion makes the tree
Souslin at each earlier stage, so both choices of iterand have ccc product
with it there. The finite support product theorem then gives the next case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel CoherentTree FSFrame HechlerSouslin

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw S : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- All initial segments have ccc product with the fixed tree. -/
theorem TreeBook.prod_ccc (h : TreeBook I S hb hbf raw) (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) (α)
    (hα : α ∈ insert I.L I.L) :
    HasCCC M.carrier (prodPoset (I.poset book hb hbf α hα) (souslinTreePoset S hS hT)) := by
  let T := souslinTreePoset S hS hT
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  refine I.prod_ccc hb hbf T (souslinTreePoset_hasCCC S hS hT) α hα fun β hβ hβα ↦
    I.stageCCC_of_prod hb hbf T hβ fun hg K hK ↦ ?_
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hW' := hW.trans (ccc_aleph1In_eq M _ (h β hβ).1 hK).symm
  have hT' := prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (ih β hβα (ZFSet.mem_insert_of_mem _ hβ)) hK
  have hl := ((h β hβ).2 K hK).passes nameValue_subset
    (hW'.symm ▸ (admissible_full (hs hS) hT').linked)
  exact Linked.prod_hasCCC (Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ) hg hK) (T := T.lift hs) hW' rfl
    (fun _ ha _ hb ↦ (tree_compat (hS := hS) (hT := hT) ha hb).mpr) (hW' ▸ hl)

/-- The tree remains Souslin. -/
theorem TreeBook.preserves (h : TreeBook I S hb hbf raw) (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (h.prod_ccc hW hS hT _ _) hG

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.TreeBook.preserves
