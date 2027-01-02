/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalColor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerGuard
import TopologyByExample.Forcing.Boolean.Quotient.Generic
import TopologyByExample.Forcing.RankedSplitting.Names
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The colouring under symmetries which keep the supports

Consider a poset of codes and a sequence of automorphisms in the ground model which keep the
indices and the labels of each condition. The moved generic filters give every real the same
colours. Thus the colouring function of a generic extension, on the reals, does not change along
the orbit of any of its names.

Let all indices and labels of the conditions belong to an index k, and let the automorphisms fix
the conditions which do not use k. A real which does not have all labels of k is read from
conditions in the memory of k. It therefore has a name with constant value along the orbit.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.Lower
open SplitOrder.Embed FormulaMeta Filter Supported

section Aut

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P Q : ForcingPoset V}
  {X E A T l p x : ZFSet.{u}} {G : Set ZFSet.{u}}

open Classical in
/-- An automorphism in the ground model as a permutation of the universe. -/
def Outer.ofAut (π : PosetAutomorphism P) : Outer P where
  fn :=
    { toFun := fun x ↦ if x ∈ P.P then apply π.fn x else x
      invFun := fun x ↦ if x ∈ P.P then apply π.symm.fn x else x
      left_inv := fun x ↦ by
        by_cases hx : x ∈ P.P
        · simp only [hx, ite_true, π.apply_mem_P hx, π.apply_symm_apply hx]
        · simp only [hx, ite_false]
      right_inv := fun x ↦ by
        by_cases hx : x ∈ P.P
        · simp only [hx, ite_true, π.symm.apply_mem_P hx, π.apply_apply_symm hx]
        · simp only [hx, ite_false] }
  mem p := by
    change (if p ∈ P.P then apply π.fn p else p) ∈ P.P ↔ _
    by_cases hp : p ∈ P.P
    · simp only [hp, ite_true, π.apply_mem_P hp]
    · simp only [hp, ite_false]
  le_iff {p q} hp hq := by
    change P.Le (if p ∈ P.P then apply π.fn p else p) (if q ∈ P.P then apply π.fn q else q) ↔ _
    rw [ite_eq_left hp, ite_eq_left hq]
    exact (π.le_iff p hp q hq).symm
  graph {s} hs hsP _ := by
    have hf := π.fn_mem
    obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hs P.P_mem
      (P := fun x y ↦ y = apply π.fn x) (by zfdef) fun x hx ↦ ⟨_, π.apply_mem_P (hsP hx), rfl⟩
    exact ⟨g, hg, hgf, fun x hx ↦ (he x hx).trans (ite_eq_left (hsP hx)).symm⟩
  symm_graph {s} hs hsP _ := by
    have hf := π.symm.fn_mem
    obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hs P.P_mem
      (P := fun x y ↦ y = apply π.symm.fn x) (by zfdef)
      fun x hx ↦ ⟨_, π.symm.apply_mem_P (hsP hx), rfl⟩
    exact ⟨g, hg, hgf, fun x hx ↦ (he x hx).trans (ite_eq_left (hsP hx)).symm⟩

theorem Outer.ofAut_apply (π : PosetAutomorphism P) (hp : p ∈ P.P) :
    (Outer.ofAut π).fn p = apply π.fn p := ite_eq_left hp

/-- The preimage of a filter under an automorphism in the ground model. -/
theorem preimage_eq (π : PosetAutomorphism P) (hG : G ⊆ P.P) :
    π.toCompleteEmbedding.preimage G = (Outer.ofAut π).symm.fn '' G := by
  let e := Outer.ofAut π
  ext p
  constructor
  · rintro ⟨hp, hpG⟩
    refine ⟨apply π.fn p, hpG, ?_⟩
    rw [← Outer.ofAut_apply π hp]
    exact e.fn.symm_apply_apply p
  · rintro ⟨q, hq, rfl⟩
    have hp : e.fn.symm q ∈ P.P := (e.symm.mem q).2 (hG hq)
    refine ⟨hp, ?_⟩
    change apply π.fn (e.fn.symm q) ∈ G
    rw [← Outer.ofAut_apply π hp]
    exact (e.fn.apply_symm_apply q).symm ▸ hq

/-- Sets of conditions invariant under an automorphism give the same reads for the preimage of a
filter. -/
theorem rd_preimage (π : PosetAutomorphism P) (hG : G ⊆ P.P)
    (hT : ∀ p ∈ P.P, apply π.fn p ∈ T ↔ p ∈ T) :
    Rd P X (π.toCompleteEmbedding.preimage G) T = Rd P X G T := by
  let e := Outer.ofAut π
  rw [preimage_eq π hG]
  refine e.symm.rd_image hG fun p hp ↦ ?_
  have hp' : e.symm.fn p ∈ P.P := (e.symm.mem p).2 hp
  have h := hT _ hp'
  rw [← Outer.ofAut_apply π hp', show e.fn (e.symm.fn p) = p from e.fn.apply_symm_apply p] at h
  exact h.symm

/-- The automorphism keeps the indices and labels of each condition. -/
def KeepsSupport (D : Memory V) (π : PosetAutomorphism Q) : Prop :=
  ∀ p ∈ Q.P, codeIdx D (aleph1In V) (apply π.fn p) = codeIdx D (aleph1In V) p ∧
    codeLab D (aleph1In V) (apply π.fn p) = codeLab D (aleph1In V) p

/-- The colours do not change. -/
theorem KeepsSupport.hue_eq {π : PosetAutomorphism Q} (h : KeepsSupport D π) (hG : G ⊆ Q.P) :
    Hue D Q X (π.toCompleteEmbedding.preimage G) l = Hue D Q X G l := by
  have hT (E A : ZFSet.{u}) (p) (hp : p ∈ Q.P) :
      apply π.fn p ∈ codesOn D Q.P E A ↔ p ∈ codesOn D Q.P E A := by
    rw [mem_codesOn, mem_codesOn, (h p hp).1, (h p hp).2, and_iff_right hp,
      and_iff_right (π.apply_mem_P hp)]
  rw [Hue, Hue, rd_preimage π hG (hT _ _), rd_preimage π hG (hT _ _)]

end Aut

/-! ### The colouring along an orbit -/

section Orbit

variable {M : CTM.{u}} {D : Memory M.carrier} {P Q : ForcingPoset M.carrier} {A : Symmetries Q}
  {W C β a k x : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The colouring function of the extension of Q, as given by the uniform definition. -/
def Defines (D : Memory M.carrier) {Q : ForcingPoset M.carrier} (W β : ZFSet.{u})
    (hG : IsGeneric Q G) (C : ZFSet.{u}) : Prop :=
  Formula.θ (M.extend Q hG).carrier
    (envCons C (envCons (genericSet Q G) (envCons β (Formula.ξ D W))))

/-- **The colouring of the reals is constant along the orbit.** -/
theorem sameColor (hA : ∀ n, KeepsSupport D (A.move n)) (hW : W ∈ M.carrier) (hQ : Q.P ⊆ W)
    (hβ : β ∈ M.carrier) (hG : IsGeneric Q G) (hC : C ∈ (M.extend Q hG).carrier)
    (h : Defines D W β hG C) : SameColor A hG C := by
  obtain ⟨c, hcm, hcn, rfl⟩ := hC
  let ρ : ℕ → Q.Name
    | 0 => ⟨c, hcm, hcn⟩
    | 1 => Q.genericName
    | 2 => Q.checkName hβ
    | i + 3 => Q.checkName (Formula.hξ D hW i)
  have hρ : (fun j ↦ val G (ρ j).code) =
      envCons (val G c) (envCons (genericSet Q G) (envCons β (Formula.ξ D W))) := by
    funext j
    rcases j with _ | _ | _ | j
    · rfl
    · exact ForcingPoset.Name.eval_genericName hG
    · exact val_check hG.one_mem β
    · exact val_check hG.one_mem _
  refine ⟨⟨c, hcm, hcn⟩, rfl, ?_⟩
  filter_upwards [A.eventual_uniform Formula.hθ hG ρ (by rw [hρ]; exact h)] with n hn
  have hH := (A.move n).toCompleteEmbedding.preimage_isGeneric hG
  have hρ' : (fun j ↦ A.orbit G (ρ j).code n) =
      envCons (A.orbit G c n) (envCons
        (genericSet Q ((A.move n).toCompleteEmbedding.preimage G))
        (envCons β (Formula.ξ D W))) := by
    funext j
    rw [A.orbit_eq G (ρ j).isName n]
    rcases j with _ | _ | _ | j
    · exact (A.orbit_eq G hcn n).symm
    · exact ForcingPoset.Name.eval_genericName hH
    · exact val_check hH.one_mem β
    · exact val_check hH.one_mem _
  rw [hρ'] at hn
  have h₁ := ((Formula.theta_iff hW hQ hH.subset).1 hn).2
  have h₀ := ((Formula.theta_iff hW hQ hG.subset).1 h).2
  intro x hx
  ext b
  rw [h₁ x hx b, h₀ x hx b]
  simp only [(hA n).hue_eq hG.subset]

/-- All conditions of Q have their indices and labels at k. -/
def InCut (D : Memory M.carrier) (Q : ForcingPoset M.carrier) (k : ZFSet.{u}) : Prop :=
  ∀ p ∈ Q.P, codeIdx D (aleph1In M.carrier) p ⊆ own D k ∧
    codeLab D (aleph1In M.carrier) p ⊆ D.active k

/-- A real of the cut without one of the labels of k is read in the memory of k. -/
theorem mem_past_of_notMem (hk : k ∈ D.I) (hcut : InCut D Q k) (hc : HasCCC M.carrier Q)
    (hW : W ∈ M.carrier) (hQ : Q.P ⊆ W) (hG : IsGeneric Q G) (h : Defines D W β hG C)
    (hx : x ∈ cantorRealsIn (M.extend Q hG).carrier) (ha : a ∈ D.active k)
    (hax : a ∉ apply C x) :
    x ∈ Rd Q Formula.X G (codesOn D Q.P (D.memIndices k) (D.active k)) := by
  by_contra hn
  have hXc : IsCountableIn M.carrier Formula.X.{u} := isCountableIn_prod omega_mem (zfNat_mem 2)
    isCountableIn_omega (isCountableIn_zfNat 2)
  obtain ⟨hxN, hxX, -⟩ := mem_cantorRealsIn.1 hx
  have hr := exists_table hc Formula.X_mem hXc hG hxN hxX
  have he : codesOn D Q.P (own D k) (D.active k) = Q.P := by
    ext p
    rw [mem_codesOn]
    exact and_iff_left_of_imp (hcut p)
  exact hax ((((Formula.theta_iff hW hQ hG.subset).1 h).2 x hx a).2
    ⟨k, hk, ⟨he.symm ▸ hr, hn⟩, ha⟩)

/-- **A real without one of the labels of k has a name with constant value along the orbit.** -/
theorem stays_of_notMem (hk : k ∈ D.I) (hcut : InCut D Q k) (hc : HasCCC M.carrier Q)
    (hfix : ∀ n, ∀ p ∈ Q.P, codeIdx D (aleph1In M.carrier) p ⊆ D.memIndices k →
      apply (A.move n).fn p = p)
    (hW : W ∈ M.carrier) (hQ : Q.P ⊆ W) (hG : IsGeneric Q G) (h : Defines D W β hG C)
    (hx : x ∈ cantorRealsIn (M.extend Q hG).carrier) (ha : a ∈ D.active k)
    (hax : a ∉ apply C x) : Stays A G x := by
  obtain ⟨R, hR, hRT, rfl⟩ := mem_past_of_notMem hk hcut hc hW hQ hG h hx ha hax
  let T := codesOn D Q.P (D.memIndices k) (D.active k)
  have hTQ : T ⊆ Q.P := codesOn_sub
  have hTm : T ∈ M.carrier := by
    have hd := aleph1In_mem (M := M.carrier)
    have hat := atoms_mem D
    have hmi := D.memIndices_mem hk
    have hac := D.active_mem hk
    have hI := D.memI
    have hL := D.memL
    have he : T = ZFSet.sep (fun p ↦
        (∀ i ∈ D.I, i ∈ codeIdx D (aleph1In M.carrier) p → i ∈ D.memIndices k) ∧
        ∀ b ∈ D.L, b ∈ codeLab D (aleph1In M.carrier) p → b ∈ D.active k) Q.P := by
      ext p
      rw [mem_codesOn, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ and_congr
        ⟨fun h i _ hi ↦ h hi, fun h i hi ↦ h i (mem_codeIdx.1 hi).1 hi⟩
        ⟨fun h i _ hi ↦ h hi, fun h i hi ↦ h i (mem_codeLab.1 hi).1 hi⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef [def_codeIdx hd hat, def_codeLab hd hat]) Q.P_mem
  have hRm := hR.mem
  have hXm := Formula.X_mem (V := M.carrier)
  obtain ⟨σ, hσ, hloc, hval⟩ := SplittingCompacta.Ranked.exists_localName Q hXm hTm
    (F := ZFSet.pairSep (fun e p ↦ ZFSet.pair p e ∈ R) Formula.X Q.P)
    (pairSep_mem (by zfdef) hXm Q.P_mem)
  have hσn := hloc.isName hTQ
  have hv : val G σ = Q.readRelation G Formula.X R := by
    ext e
    rw [hval G hG.one_mem, Q.mem_readRelation hG.subset]
    refine and_congr_right fun he ↦ exists_congr fun p ↦ ?_
    constructor
    · rintro ⟨-, hpG, hpe⟩
      exact ⟨hpG, (pair_mem_pairSep.1 hpe).2.2⟩
    · rintro ⟨hpG, hpe⟩
      exact ⟨(ZFSet.pair_mem_prod.1 (hRT hpe)).1, hpG,
        pair_mem_pairSep.2 ⟨he, hG.subset hpG, hpe⟩⟩
  refine ⟨⟨σ, hσ, hσn⟩, hv, Eventually.of_forall fun n ↦ ?_⟩
  have hH := (A.move n).toCompleteEmbedding.preimage_isGeneric hG
  rw [A.orbit_eq G hσn n, ← hv]
  refine hloc.congr hH.one_mem hG.one_mem fun p hp ↦ ?_
  have hpQ := hTQ hp
  have hpf : apply (A.move n).toCompleteEmbedding.fn p = p :=
    hfix n p hpQ (mem_codesOn.1 hp).2.1
  exact ⟨fun h ↦ hpf ▸ h.2, fun h ↦ ⟨hpQ, hpf.symm ▸ h⟩⟩

/-- **The values of the colouring function belong to the ground model.** -/
theorem apply_mem_ground {S : Supported D P} (hS : S.Canonical) (hc : HasCCC M.carrier P)
    (hk : k ∈ D.I) (hF : Full Q P) (hcut : Q.P = S.on (own D k) (D.active k))
    (hW : W ∈ M.carrier) (hP : P.P ⊆ W) (hG : IsGeneric Q G) (h : Defines D W β hG C)
    (hx : x ∈ cantorRealsIn (M.extend Q hG).carrier) : apply C x ∈ M.carrier := by
  obtain ⟨i, hi⟩ := hF.exists_embedding
  obtain ⟨H, hH, he⟩ := i.exists_generic_over hG
  have hpart : part Q H = G := by
    rw [← he]
    ext p
    exact ⟨fun h ↦ ⟨h.2, (hi p h.2).symm ▸ h.1⟩, fun h ↦ ⟨hi p h.1 ▸ h.2, h.1⟩⟩
  subst hpart
  have hcol := hS.isColoring_cut M.countable hc hH hk hF hcut (C₀ := C) (β := β)
    (N₀ := (M.extend Q hG).carrier) rfl hW hP h
  rcases hcol.cases (D.movable M.countable) hc Formula.X_mem hH hx with h0 | ⟨l, hl, h1⟩
  · exact h0 ▸ empty_mem M.carrier
  · exact h1 ▸ D.active_mem hl

end Orbit

assert_standard_axioms sameColor
assert_standard_axioms stays_of_notMem
assert_standard_axioms apply_mem_ground

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
