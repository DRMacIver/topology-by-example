/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.FunctionSpaces
public import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Internal.Reals.CylinderBasis
public import TopologyByExample.Forcing.Logic.Menger

/-!
# Open covers of products of Cantor subspaces on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

variable {σ P : Obj M}

theorem mengerOpen : MengerOpen (view M) (omega M) X τ ↔ Internal.MengerOpen M X.val τ.val :=
  all_subsets (X := omega M) fun _ hf ↦ imp_congr
    (all_mem fun _ hn ↦ (at_iff hf hn).trans covers)
    (ex_subsets (X := omega M) fun _ hg ↦ and_congr
      (all_mem fun _ hn ↦ (at_iff hf hn).trans ((at_iff hg hn).trans finitePart))
      (all_mem fun _ _ ↦ ex_mem fun _ hn ↦ (at_iff hg hn).trans (ex_mem fun _ _ ↦ mem)))

theorem rectangular :
    Rectangular (view M) τ σ U ↔ Internal.Rectangular τ.val σ.val U.val := by
  refine all_mem fun _ _ ↦ ex_mem fun _ _ ↦ ex_mem fun _ _ ↦ ?_
  simp only [product_iff, exists_eq_left]
  exact and_congr mem included

/-- The open sets of the product inside the model. -/
abbrev productOpens (X τ Y σ : Obj M) : Obj M :=
  ⟨Internal.productOpens M X.val τ.val Y.val σ.val, by
    in_model [X.property, τ.property, Y.property, σ.property]⟩

theorem mem_product : U ∈ productOpens X τ Y σ ↔
    U ⊆ product X Y ∧ Rectangular (view M) τ σ U :=
  ZFSet.mem_sep.trans (and_congr (sub_iff (x := U) (a := product X Y)).symm
    (rectangular (σ := σ) (τ := τ) (U := U)).symm)

theorem productOpens_iff : ProductOpens (view M) (product X Y) τ σ P ↔
    P = productOpens X τ Y σ :=
  ⟨fun h ↦ ext fun _ ↦ (h _).trans mem_product.symm, by
    rintro rfl
    exact fun _ ↦ mem_product⟩

theorem mengerProduct : MengerProduct (view M) (omega M) X τ Y σ ↔
    Internal.MengerOpen M (ZFSet.prod X.val Y.val)
      (Internal.productOpens M X.val τ.val Y.val σ.val) := by
  unfold MengerProduct
  simp only [product_iff, exists_eq_left, productOpens_iff]
  exact mengerOpen

/-- The topology of X inherited from Cantor space. -/
abbrev cantorOpens (X : Obj M) : Obj M :=
  ⟨Internal.cantorOpens M X.val, by in_model [X.property]⟩

theorem mem_cantor : U ∈ cantorOpens X ↔
    U ⊆ X ∧ PrefixOpen (view M) (omega M) (numeral M 2) X U := by
  change U.val ∈ Internal.cantorOpens M X.val ↔ _
  rw [Internal.cantorOpens, ZFSet.mem_sep]
  refine and_congr (sub_iff (x := U) (a := X)).symm (Iff.symm ?_)
  exact all_mem fun _ _ ↦ ex_string fun _ _ ↦ and_congr included
    (all_mem fun _ _ ↦ imp_congr included mem)

theorem cantorOpens_iff : CantorOpens (view M) (omega M) (numeral M 2) X τ ↔
    τ = cantorOpens X :=
  ⟨fun h ↦ ext fun _ ↦ (h _).trans mem_cantor.symm, by
    rintro rfl
    exact fun _ ↦ mem_cantor⟩

end TopologyByExample.Forcing.Language
