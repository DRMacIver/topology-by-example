/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03
import Mathlib.Tactic.LinearCombination

/-!
# A twisted triangle cocycle on the 84-point order

The edge labels are the words of the Tietze certificate for Higman's group.
On the universal cover, paths lift these labels to group elements at vertices.
The coefficients of the triangle cocycle depend on the starting vertex of a lift.
The only nonidentity label needed to check the face equations acts by a sign change.

The coefficient table and transport calculation are adapted from
`FiniteT0Bubble`, `FiniteT0BubbleTransport` and `FiniteT0BubbleFaces`,
with the generator calculation from `AsphericalUnionCodeTables`.

This file was written by Codex (OpenAI's AI model) using work by Claude
(Anthropic's AI model), both working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples.HigmanCocycle

open HomologyCert

/-- Triangle coefficients represented by residues. -/
def weight : ℕ → ℕ → ℕ → ℕ
  | 19, 51, 74 => 1
  | 19, 68, 74 => 1
  | 19, 70, 74 => 1
  | 21, 68, 74 => 1
  | 21, 72, 80 => 1
  | 21, 72, 82 => 1
  | 21, 72, 83 => 1
  | 21, 78, 82 => 1
  | 21, 79, 83 => 1
  | 22, 65, 74 => 2
  | 22, 68, 74 => 1
  | 22, 72, 80 => 1
  | 22, 72, 82 => 1
  | 22, 72, 83 => 1
  | 22, 78, 82 => 1
  | 22, 79, 83 => 1
  | 23, 57, 74 => 1
  | 23, 58, 69 => 2
  | 23, 58, 75 => 2
  | 23, 58, 80 => 2
  | 23, 58, 82 => 2
  | 23, 58, 83 => 2
  | 23, 59, 68 => 2
  | 23, 59, 74 => 1
  | 23, 59, 76 => 2
  | 23, 59, 80 => 2
  | 23, 59, 82 => 2
  | 23, 59, 83 => 2
  | 23, 69, 74 => 1
  | 24, 60, 70 => 1
  | 24, 60, 76 => 1
  | 24, 60, 77 => 1
  | 24, 60, 80 => 1
  | 24, 60, 82 => 1
  | 24, 60, 83 => 1
  | 24, 70, 74 => 2
  | 24, 72, 80 => 1
  | 24, 72, 82 => 1
  | 24, 72, 83 => 1
  | 24, 78, 82 => 1
  | 24, 79, 83 => 1
  | 50, 70, 74 => 1
  | 53, 68, 74 => 1
  | 57, 65, 74 => 2
  | 58, 72, 80 => 1
  | 58, 72, 82 => 1
  | 58, 72, 83 => 1
  | 58, 78, 82 => 1
  | 58, 79, 83 => 1
  | 59, 65, 74 => 2
  | 59, 68, 74 => 1
  | 59, 72, 80 => 1
  | 59, 72, 82 => 1
  | 59, 72, 83 => 1
  | 59, 78, 82 => 1
  | 59, 79, 83 => 1
  | 61, 72, 80 => 1
  | 61, 72, 82 => 1
  | 61, 72, 83 => 1
  | 61, 78, 82 => 1
  | 61, 79, 83 => 1
  | _, _, _ => 0

/-- Transport along an edge in the spanning-tree coordinates. -/
def word (a b : ℕ) : List ℕ :=
  acyclic84Tietze.fwd.getD (acyclic84Pairs.idxOf (a,b)) []

/-- The tuple enumerator records chains from top to bottom. -/
private def checkFace : List ℕ → Bool
  | [d,c,b,a] =>
    let u := weight b c d
    let flip := word a b == [5]
    (u == 0 || word a b == [] || flip) &&
      (((if flip then 2 else 1) * u + weight a b d) % 3 ==
        (weight a c d + weight a b c) % 3)
  | _ => false

set_option maxRecDepth 10000 in
private theorem checked : (levelTuples acyclic84Code 4).all checkFace = true := by decide +kernel

/-- The six specified vertices give the three pairs of opposite vertices of
an octahedron. All its edge labels between adjacent levels are empty. -/
theorem octahedron : ∀ i j k : Bool,
    let a := if i then 24 else 20
    let b := if j then 60 else 55
    let c := if k then 80 else 62
    ltb acyclic84Code a b = true ∧ ltb acyclic84Code b c = true ∧
    word a b = [] ∧ word b c = [] ∧ weight a b c = (if i && j && k then 1 else 0) := by
  decide +kernel

open GroupCert EdgePath GroupTheory

section Generators

variable {c : Code} {t : TreeData} (ht : t.check c = true)

private theorem edgePathMulEquiv_symm_elem {i : ℕ} (hi : i < (edgeList c).length) :
    (edgePathMulEquiv t ht).symm ((edgePres c t).elem [2 * i]) =
      EdgePath.gen (TreeData.tree ht) (edgeEquiv.symm ⟨i, hi⟩) := by
  apply (edgePathMulEquiv t ht).injective
  rw [MulEquiv.apply_symm_apply]
  have e2 : ∀ e, edgePathMulEquiv t ht (EdgePath.gen (TreeData.tree ht) e) =
      PresentedGroup.of (rels := (edgePres c t).relSet) (edgeEquiv e) := fun _ ↦ rfl
  rw [e2, Equiv.apply_symm_apply]
  change PresentedGroup.mk _ (evalWord (edgeList c).length [2 * i]) = _
  rw [evalWord_gen hi]
  rfl

end Generators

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

/-- The letter that crosses between sheets on the twisted face. -/
noncomputable def twist := higmanPresEquiv (higmanPres.elem [5])

/-- The twisting letter is the inverse of a generator of infinite order. -/
theorem twist_infinite : ¬ IsOfFinOrder twist := by
  unfold twist
  rw [show 5 = 2 * 2 + 1 from rfl, Pres.elem_gen_inv _ (by decide), map_inv,
    isOfFinOrder_inv_iff]
  exact HigmanGroup.not_isOfFinOrder_x 2

/-- Transport on the certified edges in Higman's group. -/
noncomputable def label (a b : ℕ) := higmanPresEquiv (higmanPres.elem (word a b))

/-- Transport along the sides of a triangle agrees with the direct transport. -/
theorem label_cocycle : IsCocycle (fun e : Edge acyclic84Code.Space ↦
    label e.val.1.val e.val.2.val) := by
  have h := transfer acyclic84Tree_check acyclic84Edge_eq acyclic84Deriv_check
    acyclic84TargetDeriv_check acyclic84Tietze_check acyclic84Pairs_eq
  intro a b c ab bc
  exact (map_mul higmanPresEquiv _ _).symm.trans (congrArg higmanPresEquiv (h a b c ab bc))

private theorem flag {C : Code} (a b c d : C.Space) (ab : a < b) (bc : b < c) (cd : c < d) :
    [d.val,c.val,b.val,a.val] ∈ levelTuples C 4 := by
  have rel {x y : C.Space} (h : x < y) : x.val < y.val ∧ (C.row y.val).testBit x.val :=
    ⟨lt_of_le_of_ne (Code.val_le_of_le h.le) (fun e ↦ h.ne (Code.Space.ext e)), h.le⟩
  refine mem_levelTuples.mpr ⟨mem_allTuples ?_ ?_, rfl⟩
  · simp only [Good, List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
      forall_eq_or_imp, forall_eq]
    have ac := ab.trans bc
    have bd := bc.trans cd
    have ad := ac.trans cd
    grind
  · simp [a.lt, b.lt, c.lt, d.lt]

/-- The empty word leaves the sheet unchanged. -/
theorem empty_label {a b : ℕ} (h : word a b = []) : label a b = 1 := by
  simp [label, h]

/-- The alternating sum of the transported coefficients vanishes on every tetrahedron. -/
theorem face (a b c d : acyclic84Code.Space) (ab : a < b) (bc : b < c) (cd : c < d)
    (w : HigmanGroup → ZMod 3) (flip : ∀ g, w (g * twist) = -w g) (g : HigmanGroup) :
    w (g * label a.val b.val) * weight b.val c.val d.val -
      w g * weight a.val c.val d.val + w g * weight a.val b.val d.val -
      w g * weight a.val b.val c.val = 0 := by
  have h := List.all_eq_true.mp checked _ (flag a b c d ab bc cd)
  simp only [checkFace, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  obtain ⟨cases, eq⟩ := h
  have val := (ZMod.natCast_eq_natCast_iff' _ _ 3).mpr eq
  push_cast at val
  have first : w (g * label a.val b.val) * weight b.val c.val d.val =
      w g * ((if word a.val b.val = [5] then (2 : ZMod 3) else 1) *
        weight b.val c.val d.val) := by
    by_cases e : word a.val b.val = [5]
    · rw [show label a.val b.val = twist by rw [label, e]; rfl, flip]
      simp [e, show (2 : ZMod 3) = -1 by decide]
    rcases cases.resolve_right e with hz | he
    · simp [hz]
    · simp [empty_label he, e]
  rw [first]
  linear_combination w g * val

end TopologyByExample.FinitePoset.Pi1Cert.Examples.HigmanCocycle
