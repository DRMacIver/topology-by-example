/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.NamedOrder
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Order

/-!
# The iterands of a finite support iteration

In the extension by a generic filter of the stage `α`, the name of the iterand gives a relation on
`W`. If the name belongs to the class of the frame, then this relation is a preorder with largest
element `∅`.

* `FSFrame.eval`: the relation given by a name.
* `FSFrame.stagePoset`: the iterand, a poset of the extension.
* `FSFrame.cccPreorders`: the frame of the names for ccc preorders on `ω₁`.
* `FSFrame.iter_isPreorder_iff`: the names whose relation is a preorder in every extension.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- The relation on `W` named by `F` for the generic set `G`. -/
def eval (F G : ZFSet.{u}) : ZFSet.{u} := nameValue (ZFSet.prod I.W I.W) F G

theorem mem_eval {F G ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ I.eval F G ↔
      ξ ∈ I.W ∧ η ∈ I.W ∧ ∃ t ∈ apply F (ZFSet.pair ξ η), t ∈ G := by
  rw [eval, mem_nameValue, ZFSet.pair_mem_prod, and_assoc]

theorem eval_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : M ⊆ N) {F G : ZFSet.{u}} (hF : F ∈ I.names) (hG : G ∈ N) : I.eval F G ∈ N :=
  nameValue_mem (hs (prod_mem I.W_mem I.W_mem)) (hs (trans I.names_mem hF)) hG

/-- The frame of the iterations of preorders on `ω₁` with the countable chain condition. -/
@[simps W L Good]
def cccPreorders {L : ZFSet.{u}} (hL : L ∈ M) (ho : ZFSet.IsOrdinal L) : FSFrame M where
  W := aleph1In M
  L := L
  W_mem := aleph1In_mem
  L_mem := hL
  L_ord := ho
  zero := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  Good := fun α l F ↦ NamesPreorder (aleph1In M) (finPartialFunsIn M α (aleph1In M)) l ∅ F ∧
    NamesCCC M (funsIn M (aleph1In M) (cntSubsetsIn M (finPartialFunsIn M L (aleph1In M))))
      (finPartialFunsIn M α (aleph1In M)) l F
  good_definable := by
    have h1 := definable_namesPreorder (M := M) aleph1In_mem
    have h2 : Definable3 M fun α l F ↦ NamesCCC M
        (funsIn M (aleph1In M) (cntSubsetsIn M (finPartialFunsIn M L (aleph1In M))))
        (finPartialFunsIn M α (aleph1In M)) l F :=
      definable_namesCCC (funsIn_mem aleph1In_mem (cntSubsetsIn_mem
        (finPartialFunsIn_mem hL aleph1In_mem)))
        (.app1 (F := fun α ↦ finPartialFunsIn M α (aleph1In M))
          (definable2_finPartialFunsIn aleph1In_mem)
          (fun _ h ↦ finPartialFunsIn_mem h aleph1In_mem) (.var 0)) (.var 1) (.var 2)
    exact DefinablePred.and h1 h2
  good_preorder := And.left

end

section Extension

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β F p ξ η : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (hα : α ∈ insert I.L I.L)

/-- A condition forces a pair to belong to a named relation if and only if the pair belongs to the
value of the name in all generic extensions by filters containing the condition. -/
theorem nameMem_iff_forall_generic (hF : F ∈ I.names) (hp : p ∈ I.conds α) (hξ : ξ ∈ I.W)
    (hη : η ∈ I.W) : FSNameMem (I.conds α) (I.le book α) F p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (I.poset book hb hbf α hα) K → p ∈ K →
        ZFSet.pair ξ η ∈ I.eval F (genericSet (I.poset book hb hbf α hα) K) := by
  refine (fsInA_iff (P := I.poset book hb hbf α hα) (trans I.names_mem hF) hp
    (pair_mem (trans I.W_mem hξ) (trans I.W_mem hη))).trans
    (forall_congr' fun K ↦ forall_congr' fun hK ↦ forall_congr' fun _ ↦ ?_)
  rw [eval, mem_nameValue_genericSet hK, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)]

/-- The iterand at the stage `α` in the extension by a generic filter for the earlier stages. -/
def stagePoset (hF : F ∈ I.names) (h : I.Good α (I.le book α) F) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf α hα) K) :
    ForcingPoset (M.extend (I.poset book hb hbf α hα) hK).carrier :=
  namedPoset (P := I.poset book hb hbf α hα) I.W_mem I.zero (trans I.names_mem hF)
    (I.good_preorder h) hK

/-- If all names for preorders are used, then a name is used if and only if its value in each
generic extension is a preorder. -/
theorem iter_isPreorder_iff (hF : F ∈ I.names) :
    NamesPreorder I.W (I.conds α) (I.le book α) ∅ F ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (I.poset book hb hbf α hα) K →
        let R := I.eval F (genericSet (I.poset book hb hbf α hα) K)
        (∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ I.W, ZFSet.pair ξ ∅ ∈ R) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :=
  namesPreorder_iff (P := I.poset book hb hbf α hα) I.W_mem I.zero (trans I.names_mem hF)

end Extension

end FSFrame

end TopologyByExample.Forcing
