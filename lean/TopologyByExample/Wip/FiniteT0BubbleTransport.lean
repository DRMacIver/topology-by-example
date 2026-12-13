/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0Bubble
public import TopologyByExample.Wip.FiniteT0SheetSigns
public import TopologyByExample.Wip.AsphericalUnionCodeTables
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Transport on the edges of the acyclic order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert

open AsphericalUnion EdgePath GroupCert GroupTheory

private theorem transfer {c : Code} {t : TreeData} (ht : t.check c = true)
    {P Q : Pres} (he : edgePres c t = P) {DP DQ : Derivation} {T : Tietze}
    (hP : DP.check P = true) (hQ : DQ.check Q = true) (h : T.check P Q DP DQ = true)
    {pairs : List (ℕ × ℕ)} (hp : edgeList c = pairs) :
    IsCocycle (fun e : Edge c.Space ↦
      Q.elem (T.fwd.getD (pairs.idxOf (e.val.1.val, e.val.2.val)) [])) := by
  subst P pairs
  let φ := (edgePathMulEquiv t ht).trans (Tietze.mulEquiv hP hQ h)
  have eq (e : Edge c.Space) :
      Q.elem (T.fwd.getD ((edgeList c).idxOf (e.val.1.val, e.val.2.val)) []) =
        φ (gen (TreeData.tree ht) e) := by
    have hi := (edgeEquiv e).isLt
    have hh : (edgeEquiv e).val < T.fwd.length := by
      rw [(relsCheck_spec hQ (Tietze.check_parts h).1).1]
      exact hi
    have hg := edgePathMulEquiv_symm_elem ht hi
    rw [Fin.eta, Equiv.symm_apply_apply] at hg
    rw [← hg, MulEquiv.trans_apply, MulEquiv.apply_symm_apply, Tietze.mulEquiv_elem]
    change Q.elem (T.fwd.getD (edgeEquiv e).val []) = _
    simp [GroupCert.subst, hh, -edgeEquiv_apply]
  rw [funext eq]
  intro a b d ab bd
  exact (map_mul φ _ _).symm.trans (congrArg φ (isCocycle_gen (TreeData.tree ht) a b d ab bd))

namespace Examples.Bubble

/-- The letter that crosses between sheets on the twisted face. -/
noncomputable def twist := higmanPresEquiv (higmanPres.elem [5])

theorem twist_infinite : ¬ IsOfFinOrder twist := by
  unfold twist
  rw [show 5 = 2 * 2 + 1 from rfl, Pres.elem_gen_inv _ (by decide), map_inv,
    isOfFinOrder_inv_iff]
  exact HigmanGroup.not_isOfFinOrder_x 2

/-- Transport on the certified edges in Higman's group. -/
noncomputable def label (a b : ℕ) := higmanPresEquiv (higmanPres.elem (word a b))

theorem label_cocycle : IsCocycle (fun e : Edge acyclic84Code.Space ↦
    label e.val.1.val e.val.2.val) := by
  have h := transfer acyclic84Tree_check acyclic84Edge_eq acyclic84Deriv_check
    acyclic84TargetDeriv_check acyclic84Tietze_check acyclic84Pairs_eq
  intro a b c ab bc
  exact (map_mul higmanPresEquiv _ _).symm.trans (congrArg higmanPresEquiv (h a b c ab bc))

assert_standard_axioms twist_infinite
assert_standard_axioms label_cocycle

end Examples.Bubble

end TopologyByExample.FinitePoset.Pi1Cert
