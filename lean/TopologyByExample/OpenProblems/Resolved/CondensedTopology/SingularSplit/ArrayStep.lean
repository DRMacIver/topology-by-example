/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayNames
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An invariant iterand for an invariant table of promises

Given the table name, this constructs a named product of the actual
promise factors, with a stable pool and the countable chain condition
in every prefix extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I Y : ZFSet.{u}}

theorem same_extension (π : PosetAutomorphism P) {G} (hG : IsGeneric P G) :
    (M.extend P (π.toCompleteEmbedding.preimage_isGeneric hG)).carrier =
      (M.extend P hG).carrier := by
  refine Set.Subset.antisymm (π.toCompleteEmbedding.genericExtension_subset G) ?_
  rintro x ⟨σ, hs, hn, rfl⟩
  refine ⟨_, π.symm.autName_mem hs, π.symm.isName_autName hn, ?_⟩
  rw [← π.toCompleteEmbedding.val_mapName (π.symm.isName_autName hn)]
  exact congrArg (val G) (π.autName_autName_symm hn)

private theorem same_product {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {T T' Y' : ZFSet.{u}} (hI : I ∈ V) (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T)
    (hI' : I ∈ W) (hT' : T' ∈ W) (hf' : ZFSet.IsFunc I Y' T')
    (he : V = W) (ht : T = T') :
    (array hI hT hf).product.P = (array hI' hT' hf').product.P ∧
      (array hI hT hf).product.le = (array hI' hT' hf').product.le := by
  subst W T'
  exact ⟨rfl, rfl⟩

/-- The actual family of factors named by T. -/
def inExtension {G} (hG : IsGeneric P G) (hI : I ∈ M.carrier) (T : P.Name)
    (hf : ZFSet.IsFunc I Y (T.eval hG)) : Factors (M.extend P hG).carrier :=
  array (V := (M.extend P hG).carrier) (subset_genericExtension P hG.one_mem hI)
    (T.eval_mem hG) hf

/-- The iterand, with its interpretation and invariance. -/
theorem exists_iterand (hI : I ∈ M.carrier) (T : P.Name)
    (hf : ∀ G, ∀ hg : IsGeneric P G, ∃ Y, ZFSet.IsFunc I Y (T.eval hg)) :
    ∃ Q : ForcedPosetData M P,
      (∀ G, ∀ hg : IsGeneric P G, ∀ {Y}, ∀ he : ZFSet.IsFunc I Y (T.eval hg),
        Q.eval hg = (inExtension hg hI T he).product) ∧
      (∀ G, ∀ hg : IsGeneric P G, HasCCC (M.extend P hg).carrier (Q.eval hg)) ∧
      ∀ π : PosetAutomorphism P, (∀ G, IsGeneric P G → val G (π.autName T.code) = val G T.code) →
        Successor.Stable Q π := by
  obtain ⟨C, L, hv⟩ := exists_names hI T hf
  have he (G) (hg : IsGeneric P G) {Y} (ht : ZFSet.IsFunc I Y (T.eval hg)) :
      val G C.code = (inExtension hg hI T ht).product.P ∧
        val G L.code = (inExtension hg hI T ht).product.le := hv G hg ht
  obtain ⟨Q, hC, hL, h0, _⟩ := ForcedPosetData.exists_of_names (P := P) C.mem L.mem
    (empty_mem _) C.isName L.isName (isName_empty _) (by
      intro G hg
      obtain ⟨Y, ht⟩ := hf G hg
      let F := (inExtension hg hI T ht).product
      rw [(he G hg ht).1, (he G hg ht).2, val_empty]
      exact ⟨F.one_mem_P, F.le_subset, F.le_refl, fun _ _ _ _ _ _ h k ↦ F.le_trans h k, F.le_one⟩)
  have hu (G) (hg : IsGeneric P G) {Y} (ht : ZFSet.IsFunc I Y (T.eval hg)) :
      (Successor.widen Q).eval hg = (inExtension hg hI T ht).product := by
    change Q.eval hg = _
    apply ForcingPoset.ext
    · rw [Q.eval_P hg, hC, (he G hg ht).1]
    · rw [Q.eval_le hg, hL, (he G hg ht).2]
    rw [Q.eval_one hg, h0, val_empty]
    rfl
  refine ⟨Successor.widen Q, fun G hg _ ht ↦ hu G hg ht, ?_, fun π hπ ↦ ?_⟩
  · intro G hg
    obtain ⟨Y, ht⟩ := hf G hg
    rw [hu G hg ht]
    exact array_ccc (V := (M.extend P hg).carrier) (subset_genericExtension P hg.one_mem hI)
      (T.eval_mem hg) ht
  have hsame (G) (hg : IsGeneric P G) :
      val G (π.autName C.code) = val G C.code ∧ val G (π.autName L.code) = val G L.code := by
    let H := π.toCompleteEmbedding.preimage G
    have hh : IsGeneric P H := π.toCompleteEmbedding.preimage_isGeneric hg
    obtain ⟨Y, ht⟩ := hf G hg
    obtain ⟨Y', ht'⟩ := hf H hh
    have hT : T.eval hh = T.eval hg := (π.toCompleteEmbedding.val_mapName T.isName).symm.trans
      (hπ G hg)
    unfold PosetAutomorphism.autName
    rw [π.toCompleteEmbedding.val_mapName C.isName, π.toCompleteEmbedding.val_mapName L.isName,
      (he H hh ht').1, (he G hg ht).1, (he H hh ht').2, (he G hg ht).2]
    exact same_product _ _ ht' _ _ ht (same_extension π hg) hT
  refine Successor.stable Q π ?_ ?_ ?_
  · rw [h0]
    ext z
    rw [PosetAutomorphism.autName, CompleteEmbedding.mem_mapName]
    simp
  · rw [hC]
    exact fun G hg ↦ (hsame G hg).1
  rw [hL]
  exact fun G hg ↦ (hsame G hg).2

assert_standard_axioms exists_iterand

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor
