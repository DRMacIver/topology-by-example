/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Localize
public import TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Preservation of Binary Souslin Trees under Iterated Sacks Forcing

This module proves `sacksIter_preserves_binarySouslinTree`: if `T ∈ M` is a normal binary Souslin
tree in a countable transitive model `M`, then `T` remains a normal binary Souslin tree in any
generic extension `M[G]` by `sacksIterPoset M`.

Structure of the proof:
1. `sacksHalf` and `sacksBranchName`: canonical `P_ξ`-names in `laverNiceB` for the `2^k`
   splitting cones `sacksSubtree (val G_ξ σ) (sacksBranch (val G_ξ σ) k w)`.
2. `sacksIter_mix_step`: given `2^(n - 1)` branch continuations `q w` with a common prefix `r*`,
   mixes them into a single `q* ≤ p` preserving level `n` on `F ∪ {ξ}` with `{ q w | w }`
   predense below `q*`.
3. `sacksIter_souslin_dense`: purely in `M`, for any `p` forcing `τ` to be a maximal antichain of
   `T`, any `n : ℕ`, any finite `F ⊆ dom p`, and any `x₀ ∈ T`, there exist `x ⊇ x₀` in `T`,
   `q ≤ p` preserving level `n` on `F`, and a finite `B ⊆ { a ∈ T | a ⊆ x }` such that
   `{ w ∈ P | ∃ a ∈ B, w ⊩ a ∈ τ }` is predense below `q`.
4. `sacksIter_preserves_binarySouslinTree` then follows from the general fusion theorem
   `treeIter_preserves_of_souslinDense`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeIterLocal TreeIterSchedule

/-! ## Section 1: Splitting-Cone Names (`sacksHalf` and `sacksBranchName`) -/

section BranchNames

/-- One-step splitting cone of a Sacks tree `T` in direction `b : Bool`. -/
def sacksHalf (T : ZFSet.{u}) (b : Bool) : ZFSet.{u} :=
  sacksSubtree T (snoc (sacksMinSplit T ∅) (bitToZF b))

/-- Characterization of `sacksMinSplit T ∅` as the unique splitting node comparable with all
nodes of `T`. -/
theorem eq_sacksMinSplit_empty_iff {N : Set ZFSet.{u}} {T u : ZFSet.{u}}
    (hT : IsSacksTree N T) :
    u = sacksMinSplit T ∅ ↔ u ∈ T ∧ SacksSplit T u ∧ ∀ t ∈ T, t ⊆ u ∨ u ⊆ t := by
  constructor
  · rintro rfl
    have hsp := sacksMinSplit_spec hT hT.2.2.1
    exact ⟨hsp.1, hsp.2.2.1, fun t ht =>
      (hsp.comparable hT hT.2.2.1 ht (ZFSet.empty_subset t)).symm⟩
  · rintro ⟨huT, hspU, hComp⟩
    refine (sacksMinSplit_eq_of hT hT.2.2.1
      ⟨huT, ZFSet.empty_subset u, hspU, fun v hvT _ hspV => ?_⟩).symm
    rcases hComp v hvT with hvu | huv
    · by_cases hEq : v = u
      · exact hEq ▸ fun _ hx => hx
      · exfalso
        obtain ⟨hdlt, _⟩ := exists_snoc_subset_of_ssubset (hT.subset_finSeqs hvT)
          (hT.subset_finSeqs huT) hvu hEq
        have hb2 : apply u (dom v) ∈ zfNat.{u} 2 := by
          obtain ⟨_, _, huF⟩ := mem_finSeqs.mp (hT.2.1 huT)
          exact apply_mem_codomain huF (dom_eq_of_isFunc huF ▸ hdlt)
        have hContra : ∀ b ∈ zfNat.{u} 2, b ≠ apply u (dom v) → snoc v b ∈ T → False :=
          fun b hb hne hmem => by
            have hF := finSeqs_isFunction (rndBinSeqs_subset_finSeqs
              (snoc_mem_rndBinSeqs (hT.2.1 hvT) hb))
            rcases hComp _ hmem with hbu | hub
            · exact hne (apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs huT))
                (hbu (mem_snoc.mpr (Or.inl rfl)))).symm
            · have hAt := hub (pair_apply_mem (finSeqs_isFunction (hT.subset_finSeqs huT)) hdlt)
              exact hne ((apply_eq_of_mem hF (mem_snoc.mpr (Or.inl rfl))).symm.trans
                (apply_eq_of_mem hF hAt))
        rcases mem_zfNat_two_iff.mp hb2 with h0 | h1
        · exact hContra (zfNat 1) one_mem_zfNat_two
            (fun hEq => empty_ne_zfNat_one (h0.symm.trans hEq.symm)) hspV.2
        · exact hContra ∅ empty_mem_zfNat_two
            (fun hEq => empty_ne_zfNat_one (hEq.trans h1)) hspV.1
    · exact fun a ha => let ⟨y, hy⟩ := mem_dom.mp ha; mem_dom.mpr ⟨y, huv hy⟩

/-- Bounded-formula test for membership `x ∈ sacksHalf T b`. -/
def SacksHalfMemOn (x T b w : ZFSet.{u}) : Prop :=
  x ∈ T ∧ ∃ u ∈ T, (∀ t ∈ T, t ⊆ u ∨ u ⊆ t) ∧ SacksSplitOn w T u ∧
    ∃ v ∈ T, v = snoc u b ∧ (x ⊆ v ∨ v ⊆ x)

theorem PureDelta0.sacksHalfMem : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksHalfMemOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  (mem 0 1).and (bex 1
    ((ball 2 ((subset 0 1).or (subset 1 0))).and
      ((sacksSplitOn 4 2 0).and
        (bex 2 ((isSnoc 1 4 0).and ((subset 2 0).or (subset 0 2)))))))

theorem sacksHalfMemOn_iff {N : Set ZFSet.{u}} {T x : ZFSet.{u}}
    (hT : IsSacksTree N T) (b : Bool) :
    SacksHalfMemOn x T (bitToZF b) ZFSet.omega.{u} ↔ x ∈ sacksHalf T b := by
  rw [sacksHalf, sacksSubtree, laverSubtree, ZFSet.mem_sep]
  constructor
  · rintro ⟨hxT, u, huT, hComp, hspOn, v, _, rfl, hxComp⟩
    have huEq : u = sacksMinSplit T ∅ :=
      (eq_sacksMinSplit_empty_iff hT).mpr ⟨huT, (sacksSplitOn_iff hT.2.1).mp hspOn, hComp⟩
    exact ⟨hxT, huEq ▸ hxComp⟩
  · rintro ⟨hxT, hxComp⟩
    have hsp := sacksMinSplit_spec hT hT.2.2.1
    have hsnMem : snoc (sacksMinSplit T ∅) (bitToZF b) ∈ T := by
      cases b
      · exact hsp.2.2.1.1
      · exact hsp.2.2.1.2
    exact ⟨hxT, sacksMinSplit T ∅, hsp.1,
      ((eq_sacksMinSplit_empty_iff hT).mp rfl).2.2,
      (sacksSplitOn_iff hT.2.1).mpr hsp.2.2.1,
      snoc (sacksMinSplit T ∅) (bitToZF b), hsnMem, rfl, hxComp⟩

/-- Recursive relation between `sacksSubtree T (sacksBranch T k w)` and `sacksHalf`. -/
theorem sacksSubtree_sacksBranch_succ {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}
    (hT : IsSacksTree N T) (k : ℕ) (w : Fin (k + 1) → Bool) :
    sacksSubtree T (sacksBranch T (k + 1) w) =
      sacksHalf (sacksSubtree T (sacksBranch T k (fun i => w i.castSucc))) (w (Fin.last k)) := by
  let w' : Fin k → Bool := fun i => w i.castSucc
  let b0 := sacksBranch T k w'
  let b1 := sacksBranch T (k + 1) w
  have hb0T : b0 ∈ T := sacksBranch_mem hT k w'
  have hb0Sub : b0 ⊆ b1 := fun _ hx =>
    sacksSplitAt_subset_branch_succ k w (sacksBranch_subset_splitAt hT k w' hx)
  have hMin : sacksMinSplit (sacksSubtree T b0) ∅ = sacksMinSplit T b0 :=
    sacksMinSplit_subtree hT hb0T
  have hb1Eq : snoc (sacksMinSplit (sacksSubtree T b0) ∅) (bitToZF (w (Fin.last k))) = b1 := by
    rw [hMin]; rfl
  rw [sacksHalf, hb1Eq]
  refine ZFSet.ext fun x => ?_
  rw [sacksSubtree, sacksSubtree, sacksSubtree, laverSubtree, laverSubtree, laverSubtree,
    ZFSet.mem_sep, ZFSet.mem_sep, ZFSet.mem_sep]
  constructor
  · rintro ⟨hxT, hx1 | h1x⟩
    · refine ⟨⟨hxT, ?_⟩, Or.inl hx1⟩
      exact finSeqs_prefix_linear (hT.subset_finSeqs hxT) (hT.subset_finSeqs hb0T)
        (hT.subset_finSeqs (sacksBranch_mem hT (k + 1) w)) hx1 hb0Sub
    · exact ⟨⟨hxT, Or.inr fun _ hz => h1x (hb0Sub hz)⟩, Or.inr h1x⟩
  · rintro ⟨⟨hxT, _⟩, hc⟩
    exact ⟨hxT, hc⟩

/-- Given a `P`-name `σ ∈ laverNiceB` forced by `r ∈ P.P` to be a Sacks tree, construct a
`P`-name `τ ∈ laverNiceB` representing `sacksHalf (val G σ) b` in every generic `G ∋ r`. -/
theorem exists_sacksHalf_name (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {r σ : ZFSet.{u}} (_hr : r ∈ P.P) (hσ : σ ∈ laverNiceB M.carrier P.P P.le)
    (hTree : ∀ G (hG : IsGeneric P G), r ∈ G → IsSacksTree (M.extend P hG).carrier (val G σ))
    (b : Bool) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le,
      ∀ G, IsGeneric P G → r ∈ G → val G τ = sacksHalf (val G σ) b := by
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hwM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hbM : bitToZF.{u} b ∈ M.carrier := M.model.trans hwM
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (bitToZF_mem b))
  have hσM : σ ∈ M.carrier := ((mem_laverNiceB P.P_mem).mp hσ).1
  have hσN : IsName P.P σ := isName_of_mem_laverNiceB P ho hσ
  let φ := PureDelta0.sacksHalfMem.{u}.exists_formula.choose
  let envOf (t : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    fun | 0 => check ∅ t | 1 => σ | 2 => check ∅ (bitToZF b) | _ => check ∅ ZFSet.omega.{u}
  let π := ZFSet.pairSep (fun c s => ∃ t ∈ rndBinSeqs.{u}, c = check ∅ t ∧
      UniformForces M.carrier P.P P.le φ s (envOf t))
    (finSeqsCkImg (M := M.carrier)) P.P
  have hπM : π ∈ M.carrier := by
    have hCk := definable2_check (M := M.carrier) h0M
    have hUF := DefinablePred.uniformForces (M := M.carrier) φ 0 1 6
      (fun | 0 => 5 | 1 => 2 | 2 => 3 | _ => 4)
    have hUF' := ((((hUF.spec P.P_mem).spec P.le_mem).spec hσM).spec
      (check_mem h0M hbM)).spec (check_mem h0M hwM)
    have hPred : Definable2 M.carrier (fun c s => ∃ t ∈ rndBinSeqs.{u}, c = check ∅ t ∧
        UniformForces M.carrier P.P P.le φ s (envOf t)) := by
      refine (DefinablePred.bex_const M.model.trans rndBinSeqs_mem
        ((hCk.reindex (fun | 0 => 0 | _ => 1)).and
          (hUF'.reindex (fun | 0 => 1 | _ => 2)))).of_iff fun ρ _ => ?_
      refine exists_congr fun t => and_congr_right fun _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine and_congr_right fun hEq => ?_
      apply iff_of_eq
      apply congrArg (UniformForces M.carrier P.P P.le φ (ρ 1))
      funext i
      rcases i with _ | _ | _ | _ <;>
        simp [envOf, hEq, Function.comp_apply, envCons_zero, envCons_succ]
    exact pairSep_mem hPred (finSeqsCkImg_mem M.carrier) P.P_mem
  have hπN : IsName P.P π := by
    rw [isName_iff]
    intro z hz
    obtain ⟨c, _, s, hsP, rfl, t, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨check ∅ t, s, rfl, hsP, isName_check (ho ▸ P.one_mem_P) t⟩
  have hValπ : ∀ G (hG : IsGeneric P G), r ∈ G → val G π = sacksHalf (val G σ) b := by
    intro G hG hrG
    have hT := hTree G hG hrG
    have h0G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    refine ZFSet.ext fun x => ?_
    rw [mem_val]
    constructor
    · rintro ⟨c, s, hcs, hsG, rfl⟩
      obtain ⟨c', _, s', _, hEq, t, htB, rfl, hUF⟩ := ZFSet.mem_pairSep.mp hcs
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hEnvM : ∀ i, envOf t i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _ | _
        · exact check_mem h0M (M.model.trans rndBinSeqs_mem htB)
        · exact hσM
        · exact check_mem h0M hbM
        · exact check_mem h0M hwM
      have hEnvN : ∀ i, IsName P.P (envOf t i) := fun i => by
        rcases i with _ | _ | _ | _
        · exact isName_check (ho ▸ P.one_mem_P) t
        · exact hσN
        · exact isName_check (ho ▸ P.one_mem_P) _
        · exact isName_check (ho ▸ P.one_mem_P) _
      have hForc :=
        (uniformForces_iff_forces P φ (M.model.trans P.P_mem (hG.subset hsG)) hEnvM).mp hUF
      have hReal := (truth_lemma hG φ hEnvM hEnvN).mpr ⟨s, hsG, hForc⟩
      have hMemOn := (PureDelta0.sacksHalfMem.{u}.exists_formula.choose_spec.2
        (M.extend P hG).carrier (M.extend P hG).model.trans (val G ∘ envOf t)
        (fun i => ⟨_, hEnvM i, hEnvN i, rfl⟩)).mp hReal
      simp only [Function.comp_apply, envOf, val_check h0G] at hMemOn ⊢
      exact (sacksHalfMemOn_iff hT b).mp hMemOn
    · intro hxH
      have hxB : x ∈ rndBinSeqs.{u} :=
        hT.2.1 (ZFSet.mem_sep.mp (by rwa [sacksHalf, sacksSubtree] at hxH)).1
      have hMemOn : SacksHalfMemOn x (val G σ) (bitToZF b) ZFSet.omega.{u} :=
        (sacksHalfMemOn_iff hT b).mpr hxH
      have hEnvM : ∀ i, envOf x i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _ | _
        · exact check_mem h0M (M.model.trans rndBinSeqs_mem hxB)
        · exact hσM
        · exact check_mem h0M hbM
        · exact check_mem h0M hwM
      have hEnvN : ∀ i, IsName P.P (envOf x i) := fun i => by
        rcases i with _ | _ | _ | _
        · exact isName_check (ho ▸ P.one_mem_P) x
        · exact hσN
        · exact isName_check (ho ▸ P.one_mem_P) _
        · exact isName_check (ho ▸ P.one_mem_P) _
      have hReal : Realize (M.extend P hG).carrier φ (val G ∘ envOf x) :=
        (PureDelta0.sacksHalfMem.{u}.exists_formula.choose_spec.2
          (M.extend P hG).carrier (M.extend P hG).model.trans (val G ∘ envOf x)
          (fun i => ⟨_, hEnvM i, hEnvN i, rfl⟩)).mpr (by
            simpa only [Function.comp_apply, envOf, val_check h0G] using hMemOn)
      obtain ⟨s, hsG, hsForc⟩ := (truth_lemma hG φ hEnvM hEnvN).mp hReal
      have hUF :=
        (uniformForces_iff_forces P φ (M.model.trans P.P_mem (hG.subset hsG)) hEnvM).mpr hsForc
      refine ⟨check ∅ x, s, ZFSet.mem_pairSep.mpr
        ⟨check ∅ x, mem_finSeqsCkImg.mpr ⟨x, rndBinSeqs_subset_finSeqs hxB, rfl⟩,
          s, hG.subset hsG, rfl, x, hxB, rfl, hUF⟩, hsG, val_check h0G x⟩
  obtain ⟨τ, hτB, hτVal⟩ := exists_laverNiceB_equiv M P ho hπM hπN
  refine ⟨τ, hτB, fun G hG hrG => ?_⟩
  rw [hτVal G hG, hValπ G hG hrG]
  refine ZFSet.ext fun x => ?_
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx => ⟨hx, (hTree G hG hrG).subset_finSeqs
    (ZFSet.mem_sep.mp (by rwa [sacksHalf, sacksSubtree] at hx)).1⟩⟩

/-- Iterating `exists_sacksHalf_name` `k` times produces a `P`-name `τ ∈ laverNiceB` for
`sacksSubtree (val G σ) (sacksBranch (val G σ) k w)` for any `w : Fin k → Bool`. -/
theorem exists_sacksBranch_name (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {r σ : ZFSet.{u}} (hr : r ∈ P.P) (hσ : σ ∈ laverNiceB M.carrier P.P P.le)
    (hTree : ∀ G (hG : IsGeneric P G), r ∈ G → IsSacksTree (M.extend P hG).carrier (val G σ))
    (k : ℕ) (w : Fin k → Bool) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le,
      ∀ G, IsGeneric P G → r ∈ G →
        val G τ = sacksSubtree (val G σ) (sacksBranch (val G σ) k w) := by
  induction k with
  | zero =>
    refine ⟨σ, hσ, fun G hG hrG => ?_⟩
    have hT := hTree G hG hrG
    refine ZFSet.ext fun x => ?_
    rw [sacksBranch, sacksSubtree, laverSubtree, ZFSet.mem_sep]
    exact ⟨fun hx => ⟨hx, Or.inr (ZFSet.empty_subset x)⟩, And.left⟩
  | succ k ih =>
    let w' : Fin k → Bool := fun i => w i.castSucc
    obtain ⟨τ', hτ'B, hτ'Val⟩ := ih w'
    have hτ'Tree : ∀ G (hG : IsGeneric P G), r ∈ G →
        IsSacksTree (M.extend P hG).carrier (val G τ') := fun G hG hrG => by
      rw [hτ'Val G hG hrG]
      have hT := hTree G hG hrG
      exact hT.subtree (sacksBranch_mem hT k w')
    obtain ⟨τ, hτB, hτVal⟩ := exists_sacksHalf_name M P ho hr hτ'B hτ'Tree (w (Fin.last k))
    refine ⟨τ, hτB, fun G hG hrG => ?_⟩
    rw [hτVal G hG hrG, hτ'Val G hG hrG, ← sacksSubtree_sacksBranch_succ (hTree G hG hrG) k w]

end BranchNames

/-! ## Section 2: Gluing `2^(n - 1)` Branch Continuations and Pure-`M` Souslin Density -/

section SouslinDense

attribute [local instance] sacksTreeIteration

/-- Replace coordinate `ξ` of `p` by a stronger name `τ ∈ laverNiceB` and its `ξ`-prefix by
`r ≤ restrict p ξ`. -/
private theorem splice_branch_cond (M : CTM.{u}) {β ξ p r τ : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hξ : ξ ∈ aleph2In M.carrier) (hξβ : ξ ∈ β)
    (hp : p ∈ (csIterPoset M (sacksIterSpec M) hβ).P) (hdξ : ξ ∈ dom p)
    (hr : (prev M hξ).Le r (restrict p ξ))
    (hτB : τ ∈ laverNiceB M.carrier (prev M hξ).P (prev M hξ).le)
    (hτLe : ∀ G (hG : IsGeneric (prev M hξ) G), r ∈ G →
      (sacksPoset (M.extend _ hG).carrier).Le (val G τ) (val G (apply p ξ))) :
    let δ := insert ξ ξ
    ∃ u ∈ (csIterPoset M (sacksIterSpec M) hβ).P,
      (csIterPoset M (sacksIterSpec M) hβ).Le u p ∧
      restrict u ξ = r ∧
      apply u ξ = τ ∧
      ∀ η ∈ dom p, η ∉ δ → apply u η = apply p η := by
  let S := sacksIterSpec M
  let P := csIterPoset M S hβ
  let Q := stage M hξ
  let δ := insert ξ ξ
  have hδ := succ_mem M hξ
  have hδβ : δ ⊆ β := fun η hη => by
    rcases ZFSet.mem_insert_iff.mp hη with rfl | h
    · exact hξβ
    exact (csIter_isOrdinal S hβ).isTransitive _ hξβ h
  have hξδ : ξ ∈ δ := ZFSet.mem_insert _ _
  have hτQB : τ ∈ Q.B := by
    rw [show Q.B = laverNiceB M.carrier (prev M hξ).P (prev M hξ).le from
      csIterStageQ_B (TreeIteration.spec M) hξ]
    exact hτB
  have hτM : τ ∈ M.carrier := M.model.trans Q.B_mem hτQB
  have hτN : IsName (prev M hξ).P τ := Q.B_names τ hτQB
  have hpR := (csIter_le_restrict S hδ hβ (.refl hp)).mem_left
  have hdR : ξ ∈ dom (restrict p δ) := by
    rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hdξ, hξδ⟩
  have hForcesP : ForcesMem (prev M hξ) r τ Q.qP := by
    refine (forcesMem_iff_forall_generic M (prev M hξ) hr.mem_left hτM Q.Q_P_mem hτN
      Q.Q_P_name).mpr fun G hG hrG => ?_
    rw [← Q.eval_P hG, TreeIteration.eval M hξ hG]
    exact mem_sacksP.mpr (sacksPoset_le_iff.mp (hτLe G hG hrG)).1
  have hForcesLe : ForcesMem (prev M hξ) r (opairName (prev M hξ).one τ (apply p ξ)) Q.qLe := by
    have hpB := ((mem_csIterP S hβ).mp hp).2.2.2.2 ξ hξβ hdξ |>.1
    refine (forcesMem_iff_forall_generic M (prev M hξ) hr.mem_left
      (opairName_mem (prev M hξ).one_mem hτM (M.model.trans Q.B_mem hpB)) Q.Q_le_mem
      (isName_opairName (prev M hξ).one_mem_P hτN (Q.B_names _ hpB)) Q.Q_le_name).mpr
      fun G hG hrG => ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG, TreeIteration.eval M hξ hG]
    exact hτLe G hG hrG
  obtain ⟨hwP, hwr, hwτ⟩ :=
    csIter_succ_insert S hξ hδ (mem_twoStepP.mpr ⟨hr.mem_left, hτQB, hForcesP⟩)
  let w := insert (ZFSet.pair ξ τ) r
  have hdw : ξ ∈ dom w := mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩
  have hwLe : (succPoset M hξ).Le w (restrict p δ) := by
    refine order_of_last hwP hpR hdw ?_ ?_
    · rw [hwr, restrict_restrict_of_subset (fun _ h => ZFSet.mem_insert_of_mem _ h)]
      exact hr
    · rw [hwr, hwτ, apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdξ hξδ]
      exact hForcesLe
  obtain ⟨huP, huRes, huLe, _⟩ := csIterConcat_props S hδ hβ hδβ hwP hp hwLe
  let u := csIterConcat w δ p
  have hξs : ξ ⊆ δ := fun _ h => ZFSet.mem_insert_of_mem _ h
  refine ⟨u, huP, huLe, ?_, ?_, fun η hηp hηδ =>
    concat_apply ((mem_csIterP S hβ).mp hp).2.1 ((mem_csIterP S hβ).mp huP).2.1 hηp hηδ⟩
  · rw [← restrict_restrict_of_subset hξs, huRes, hwr]
  · have hdu : ξ ∈ dom u := ((csIterPoset_le_iff S hβ).mp huLe).2.2.1 hdξ
    rw [← apply_restrict ((mem_csIterP S hβ).mp huP).2.1 hdu hξδ, huRes, hwτ]

/-- Helper: `sacksUnion m V` is a `P`-name whenever every `V w` is, and evaluates to the union of
the evaluations. -/
private theorem isName_sacksUnion {P : ZFSet.{u}} {m : ℕ} (V : (Fin m → Bool) → ZFSet.{u})
    (hV : ∀ w, IsName P (V w)) : IsName P (sacksUnion m V) := by
  induction m with
  | zero => exact hV Fin.elim0
  | succ m ih =>
    rw [isName_iff]
    intro z hz
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · exact (isName_iff.mp (ih _ fun _ => hV _)) z h1
    · exact (isName_iff.mp (ih _ fun _ => hV _)) z h2

private theorem val_sacksUnion (G : Set ZFSet.{u}) {m : ℕ} (V : (Fin m → Bool) → ZFSet.{u}) :
    val G (sacksUnion m V) = sacksUnion m (fun w => val G (V w)) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    dsimp only [sacksUnion]
    rw [← ih, ← ih]
    exact ZFSet.ext fun x => by
      rw [mem_val, ZFSet.mem_union, mem_val, mem_val]
      constructor
      · rintro ⟨a, b, hab, hbG, rfl⟩
        rcases ZFSet.mem_union.mp hab with h1 | h2
        · exact Or.inl ⟨a, b, h1, hbG, rfl⟩
        · exact Or.inr ⟨a, b, h2, hbG, rfl⟩
      · rintro (⟨a, b, h1, hbG, rfl⟩ | ⟨a, b, h2, hbG, rfl⟩)
        · exact ⟨a, b, ZFSet.mem_union.mpr (Or.inl h1), hbG, rfl⟩
        · exact ⟨a, b, ZFSet.mem_union.mpr (Or.inr h2), hbG, rfl⟩

/-- Mix `2^(n - 1)` branch continuations `q w` (each strengthening the `w`-th splitting cone at
coordinate `ξ` and sharing a common `ξ`-prefix `r*`) into a single `q* ≤ p` preserving level `n`
on `F ∪ {ξ}` with `{ q w | w }` predense below `q*`. -/
theorem sacksIter_mix_step (M : CTM.{u}) {β ξ p rStar : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hξ : ξ ∈ aleph2In M.carrier) (hξβ : ξ ∈ β)
    (hp : p ∈ (csIterPoset M (sacksIterSpec M) hβ).P) (hdξ : ξ ∈ dom p)
    (n : ℕ) (E : Finset ZFSet.{u}) (hE : ∀ η ∈ E, η ∈ dom p ∧ η ∉ insert ξ ξ)
    (hrStar : rStar ∈ (prev M hξ).P)
    (q : (Fin (n - 1) → Bool) → ZFSet.{u})
    (hqProt : ∀ w, Protected M hβ n E p (q w))
    (hqPref : ∀ w, (prev M hξ).Le rStar (restrict (q w) ξ))
    (hqCone : ∀ w, ∀ G (hG : IsGeneric (prev M hξ) G), rStar ∈ G →
      (sacksPoset (M.extend _ hG).carrier).Le (val G (apply (q w) ξ))
        (sacksSubtree (val G (apply p ξ)) (sacksBranch (val G (apply p ξ)) (n - 1) w))) :
    ∃ qStar, Protected M hβ n E p qStar ∧ TreeIterKeep M hξ (zfNat.{u} n) qStar p ∧
      IsPredenseBelow (csIterPoset M (sacksIterSpec M) hβ)
        (sacksUnion (n - 1) (fun w => {q w})) qStar := by
  let S := sacksIterSpec M
  let P := csIterPoset M S hβ
  let Q := stage M hξ
  let δ := insert ξ ξ
  have hδ := succ_mem M hξ
  have hδβ : δ ⊆ β := fun η hη => by
    rcases ZFSet.mem_insert_iff.mp hη with rfl | h
    · exact hξβ
    exact (csIter_isOrdinal S hβ).isTransitive _ hξβ h
  have hξδ : ξ ∈ δ := ZFSet.mem_insert _ _
  have hξs : ξ ⊆ δ := fun _ h => ZFSet.mem_insert_of_mem _ h
  let k := n - 1
  have hqP : ∀ w, q w ∈ P.P := fun w => (hqProt w).1.mem_left
  have hqDom : ∀ w, ξ ∈ dom (q w) := fun w => ((csIterPoset_le_iff S hβ).mp (hqProt w).1).2.2.1 hdξ
  have hqB : ∀ w, apply (q w) ξ ∈ Q.B := fun w =>
    (((mem_csIterP S hβ).mp (hqP w)).2.2.2.2 ξ hξβ (hqDom w)).1
  have hrLeP : (prev M hξ).Le rStar (restrict p ξ) := by
    let w0 : Fin k → Bool := fun _ => false
    exact (hqPref w0).trans (csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hβ (hqProt w0).1)
  let π := sacksUnion k (fun w => apply (q w) ξ)
  have hπM : π ∈ M.carrier := sacksUnion_mem fun w => M.model.trans Q.B_mem (hqB w)
  have hπN : IsName (prev M hξ).P π := isName_sacksUnion _ fun w => Q.B_names _ (hqB w)
  obtain ⟨τStar, hτStarB, hτStarVal⟩ := exists_laverNiceB_equiv M (prev M hξ) rfl hπM hπN
  have hValτStar : ∀ G (hG : IsGeneric (prev M hξ) G), rStar ∈ G →
      val G τStar = sacksUnion k (fun w => val G (apply (q w) ξ)) := by
    intro G hG hrG
    rw [hτStarVal G hG, val_sacksUnion]
    refine ZFSet.ext fun x => ?_
    rw [ZFSet.mem_inter]
    refine ⟨And.left, fun hx => ⟨hx, ?_⟩⟩
    obtain ⟨w, hxw⟩ := mem_sacksUnion_iff.mp hx
    exact (sacksPoset_le_iff.mp (hqCone w G hG hrG)).1.subset_finSeqs hxw
  have hLeAtStar : ∀ G (hG : IsGeneric (prev M hξ) G), rStar ∈ G →
      SacksLeAt (M.extend _ hG).carrier (zfNat.{u} n) (val G τStar) (val G (apply p ξ)) := by
    intro G hG hrG
    let : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
    have hpT : IsSacksTree (M.extend _ hG).carrier (val G (apply p ξ)) := by
      have hpG := hG.upward hrG hrLeP.mem_right hrLeP
      have hEval := eval_last hG (csIter_le_restrict S hδ hβ (.refl hp)).mem_left
        (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hdξ, hξδ⟩)
        (by rwa [restrict_restrict_of_subset hξs])
      rw [TreeIteration.eval M hξ hG,
        apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdξ hξδ] at hEval
      exact mem_sacksP.mp hEval
    rw [hValτStar G hG hrG]
    exact (sacks_keep_pieces hpT n (fun w => val G (apply (q w) ξ))
      (fun w => hqCone w G hG hrG)).1
  -- Build top condition `rTop = insert (ξ, τStar) rStar ∈ P_δ` and branch conditions `c w ∈ P_δ`.
  have hτStarQB : τStar ∈ Q.B := by
    rw [show Q.B = laverNiceB M.carrier (prev M hξ).P (prev M hξ).le from
      csIterStageQ_B (TreeIteration.spec M) hξ]
    exact hτStarB
  have hτStarM : τStar ∈ M.carrier := M.model.trans Q.B_mem hτStarQB
  have hτStarN : IsName (prev M hξ).P τStar := Q.B_names τStar hτStarQB
  have hForcesPStar : ForcesMem (prev M hξ) rStar τStar Q.qP := by
    refine (forcesMem_iff_forall_generic M (prev M hξ) hrStar hτStarM Q.Q_P_mem hτStarN
      Q.Q_P_name).mpr fun G hG hrG => ?_
    rw [← Q.eval_P hG, TreeIteration.eval M hξ hG]
    exact mem_sacksP.mpr (sacksPoset_le_iff.mp (hLeAtStar G hG hrG).le).1
  have hForcesLeStar : ForcesMem (prev M hξ) rStar
      (opairName (prev M hξ).one τStar (apply p ξ)) Q.qLe := by
    have hpB := (((mem_csIterP S hβ).mp hp).2.2.2.2 ξ hξβ hdξ).1
    refine (forcesMem_iff_forall_generic M (prev M hξ) hrStar
      (opairName_mem (prev M hξ).one_mem hτStarM (M.model.trans Q.B_mem hpB)) Q.Q_le_mem
      (isName_opairName (prev M hξ).one_mem_P hτStarN (Q.B_names _ hpB)) Q.Q_le_name).mpr
      fun G hG hrG => ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG, TreeIteration.eval M hξ hG]
    exact (hLeAtStar G hG hrG).le
  obtain ⟨hrTopP, hrTopRes, hrTopApp⟩ :=
    csIter_succ_insert S hξ hδ (mem_twoStepP.mpr ⟨hrStar, hτStarQB, hForcesPStar⟩)
  let rTop := insert (ZFSet.pair ξ τStar) rStar
  have hpR := (csIter_le_restrict S hδ hβ (.refl hp)).mem_left
  have hdTop : ξ ∈ dom rTop := mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩
  have hrTopLe : (succPoset M hξ).Le rTop (restrict p δ) := by
    refine order_of_last hrTopP hpR hdTop ?_ ?_
    · rw [hrTopRes, restrict_restrict_of_subset hξs]; exact hrLeP
    · rw [hrTopRes, hrTopApp, apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdξ hξδ]
      exact hForcesLeStar
  -- Define `v w := csIterConcat rStar ξ (q w)` and `c w := restrict (v w) δ ∈ P_δ`.
  let v : (Fin k → Bool) → ZFSet.{u} := fun w => csIterConcat rStar ξ (q w)
  have hvProps : ∀ w, v w ∈ P.P ∧ restrict (v w) ξ = rStar ∧ P.Le (v w) (q w) := fun w => by
    have h := csIterConcat_props S (ZFSet.mem_insert_of_mem _ hξ) hβ
      (fun _ h => (csIter_isOrdinal S hβ).isTransitive _ hξβ h) hrStar (hqP w) (hqPref w)
    exact ⟨h.1, h.2.1, h.2.2.1⟩
  have hvAppξ : ∀ w, apply (v w) ξ = apply (q w) ξ := fun w =>
    concat_apply ((mem_csIterP S hβ).mp (hqP w)).2.1 ((mem_csIterP S hβ).mp (hvProps w).1).2.1
      (hqDom w) (ZFSet.mem_irrefl ξ)
  let c : (Fin k → Bool) → ZFSet.{u} := fun w => restrict (v w) δ
  have hcP : ∀ w, c w ∈ (succPoset M hξ).P := fun w =>
    (csIter_le_restrict S hδ hβ (.refl (hvProps w).1)).mem_left
  have hcRes : ∀ w, restrict (c w) ξ = rStar := fun w => by
    dsimp only [c]; rw [restrict_restrict_of_subset hξs, (hvProps w).2.1]
  have hcDom : ∀ w, ξ ∈ dom (c w) := fun w => by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨((csIterPoset_le_iff S hβ).mp (hvProps w).2.2).2.2.1 (hqDom w), hξδ⟩
  have hcApp : ∀ w, apply (c w) ξ = apply (q w) ξ := fun w => by
    rw [apply_restrict ((mem_csIterP S hβ).mp (hvProps w).1).2.1
      (((csIterPoset_le_iff S hβ).mp (hvProps w).2.2).2.2.1 (hqDom w)) hξδ, hvAppξ w]
  let C := sacksUnion k (fun w => {c w})
  have hCM : C ∈ M.carrier := sacksUnion_mem fun w =>
    singleton_mem (M.model.trans (succPoset M hξ).P_mem (hcP w))
  have hCctbl : IsCountableIn M.carrier C := sacksUnion_isCountableIn
    (fun w => singleton_mem (M.model.trans (succPoset M hξ).P_mem (hcP w)))
    (fun w => isCountableIn_singleton (M.model.trans (succPoset M hξ).P_mem (hcP w)))
  have hCanti : (succPoset M hξ).IsAntichain C := by
    refine ⟨fun x hx => ?_, fun x hx y hy hne ⟨u, huP, hux, huy⟩ => ?_⟩
    · obtain ⟨w, hxw⟩ := mem_sacksUnion_iff.mp hx
      exact (ZFSet.mem_singleton.mp hxw) ▸ hcP w
    · obtain ⟨w₁, hxw₁⟩ := mem_sacksUnion_iff.mp hx
      obtain ⟨w₂, hyw₂⟩ := mem_sacksUnion_iff.mp hy
      obtain rfl : x = c w₁ := ZFSet.mem_singleton.mp hxw₁
      obtain rfl : y = c w₂ := ZFSet.mem_singleton.mp hyw₂
      have hwNe : w₁ ≠ w₂ := fun hEq => hne (by rw [hEq])
      have huRes := (csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hδ hux).mem_left
      obtain ⟨G, hG, huG⟩ := exists_generic M (prev M hξ) huRes
      have hrG : rStar ∈ G := by
        have hle := csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hδ hux
        rw [hcRes w₁] at hle
        exact hG.upward huG hle.mem_right hle
      have hComp := eval_compat hG (hcDom w₁) (hcDom w₂) hux huy huG
      rw [TreeIteration.eval M hξ hG, hcApp w₁, hcApp w₂] at hComp
      obtain ⟨R, _, hR1, hR2⟩ := hComp
      let : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
      have hR_le1 := (sacksPoset _).le_trans hR1 (hqCone w₁ G hG hrG)
      have hR_le2 := (sacksPoset _).le_trans hR2 (hqCone w₂ G hG hrG)
      have hRtree := (sacksPoset_le_iff.mp hR_le1).1
      have hpT := (sacksPoset_le_iff.mp (hLeAtStar G hG hrG).le).2.1
      have hSub1 := (sacksPoset_le_iff.mp hR_le1).2.2
      have hSub2 := (sacksPoset_le_iff.mp hR_le2).2.2
      have hsp1 := sacksMinSplit_spec hRtree hRtree.2.2.1
      rcases finSeqs_prefix_linear (hpT.subset_finSeqs (sacksBranch_mem hpT k w₁))
        (hpT.subset_finSeqs (sacksBranch_mem hpT k w₂)) (hRtree.subset_finSeqs hsp1.1)
        ((hsp1.2.2.1.mono hSub1).subtree_extends hpT (sacksBranch_mem hpT k w₁) (hSub1 hsp1.1))
        ((hsp1.2.2.1.mono hSub2).subtree_extends hpT (sacksBranch_mem hpT k w₂) (hSub2 hsp1.1))
        with h | h
      · exact sacksBranch_incomparable hpT hwNe h
      · exact sacksBranch_incomparable hpT (Ne.symm hwNe) h
  have hCpred : IsPredenseBelow (succPoset M hξ) C rTop := by
    intro u hur
    have huRes := (csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hδ hur).mem_left
    obtain ⟨G, hG, huG⟩ := exists_generic M (prev M hξ) huRes
    have hrG : rStar ∈ G := by
      have hle := csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hδ hur
      rw [hrTopRes] at hle
      exact hG.upward huG hle.mem_right hle
    have huDom : ξ ∈ dom u := ((csIterPoset_le_iff S hδ).mp hur).2.2.1 hdTop
    have hOrd := eval_order hG hur hdTop huG
    rw [TreeIteration.eval M hξ hG, hrTopApp, hValτStar G hG hrG] at hOrd
    let : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
    have hpT : IsSacksTree (M.extend _ hG).carrier (val G (apply p ξ)) :=
      (sacksPoset_le_iff.mp (hLeAtStar G hG hrG).le).2.1
    obtain ⟨w, R', hR'u, hR'q⟩ := (sacks_keep_pieces hpT n (fun w => val G (apply (q w) ξ))
      (fun w => hqCone w G hG hrG)).2 _ hOrd
    have hCompVal : ((stage M hξ).eval hG).Compat (val G (apply u ξ)) (val G (apply (c w) ξ)) := by
      rw [TreeIteration.eval M hξ hG, hcApp w]
      exact ⟨R', mem_sacksP.mpr (sacksPoset_le_iff.mp hR'u).1, hR'u, hR'q⟩
    exact ⟨c w, mem_sacksUnion_iff.mpr ⟨w, ZFSet.mem_singleton.mpr rfl⟩,
      lift_compat hG hur.mem_left huDom huG (hcP w) (hcDom w) (hcRes w ▸ hrG) hCompVal⟩
  let Qset := sacksUnion k (fun w => {q w})
  have hQsetM : Qset ∈ M.carrier := sacksUnion_mem fun w =>
    singleton_mem (M.model.trans P.P_mem (hqP w))
  have hCsub : C ⊆ branches M hβ hδ n E p Qset := by
    intro a haC
    obtain ⟨w, haw⟩ := mem_sacksUnion_iff.mp haC
    obtain rfl : a = c w := ZFSet.mem_singleton.mp haw
    unfold branches
    refine ZFSet.mem_sep.mpr ⟨hcP w, v w, (hvProps w).1, rfl,
      ⟨(hvProps w).2.2.trans (hqProt w).1, fun η hη hηE G hG hg => ?_⟩, fun z hz =>
        ⟨q w, mem_sacksUnion_iff.mpr ⟨w, ZFSet.mem_singleton.mpr rfl⟩,
          .of_le (hz.trans (hvProps w).2.2)⟩⟩
    have hηNotLt : η ∉ ξ := fun h => (hE η hηE).2 (ZFSet.mem_insert_of_mem _ h)
    have hvAppη : apply (v w) η = apply (q w) η :=
      concat_apply ((mem_csIterP S hβ).mp (hqP w)).2.1 ((mem_csIterP S hβ).mp (hvProps w).1).2.1
        (((csIterPoset_le_iff S hβ).mp (hqProt w).1).2.2.1 (hE η hηE).1) hηNotLt
    have hvResη := csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hη) hβ (hvProps w).2.2
    rw [hvAppη]
    exact (hqProt w).2 η hη hηE G hG (hG.upward hg hvResη.mem_right hvResη)
  obtain ⟨qStar, hqStarProt, hqStarRes, hqStarPred⟩ :=
    mix_branches hδβ hp hrTopLe n E hE hQsetM hCM hCctbl hCanti hCpred hCsub
  refine ⟨qStar, hqStarProt, fun G hG hg => ?_, hqStarPred⟩
  have hResEq : restrict qStar ξ = rStar := by
    rw [← restrict_restrict_of_subset hξs, hqStarRes, hrTopRes]
  rw [← apply_restrict ((mem_csIterP S hβ).mp hqStarProt.1.mem_left).2.1
    (((csIterPoset_le_iff S hβ).mp hqStarProt.1).2.2.1 hdξ) hξδ, hqStarRes, hrTopApp]
  exact hLeAtStar G hG (hResEq ▸ hg)

/-- **Pure-`M` Souslin Density Step:** for any normal binary Souslin tree `T ∈ M`, any condition
`p` forcing `τ` to be a maximal antichain of `T`, any `n : ℕ`, any finite `F ⊆ dom p`, and any
`x₀ ∈ T`, there exist `x ∈ T` extending `x₀`, a condition `q ≤ p` preserving level `n` on `F`,
and a finite `B ⊆ { a ∈ T | a ⊆ x }` such that `{ w ∈ P | ∃ a ∈ B, w ⊩ a ∈ τ }` is predense
below `q`. -/
theorem sacksIter_souslin_dense (M : CTM.{u}) {β T p τ : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (_hT : IsBinarySouslinTreeIn M.carrier T)
    (hp : p ∈ (csIterPoset M (sacksIterSpec M) hβ).P)
    (hMax : ∀ u, (csIterPoset M (sacksIterSpec M) hβ).Le u p → ∀ x ∈ T,
      ∃ v, (csIterPoset M (sacksIterSpec M) hβ).Le v u ∧ ∃ a ∈ T, (a ⊆ x ∨ x ⊆ a) ∧
        ForcesMem (csIterPoset M (sacksIterSpec M) hβ) v
          (check (csIterPoset M (sacksIterSpec M) hβ).one a) τ)
    (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p)
    {x₀ : ZFSet.{u}} (hx₀ : x₀ ∈ T) :
    ∃ x ∈ T, x₀ ⊆ x ∧
      ∃ q, (csIterPoset M (sacksIterSpec M) hβ).Le q p ∧
        (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat.{u} n) q p) ∧
        IsPredenseBelow (csIterPoset M (sacksIterSpec M) hβ)
          (ZFSet.sep (fun w => ∃ a ∈ T, a ⊆ x ∧
            ForcesMem (csIterPoset M (sacksIterSpec M) hβ) w
              (check (csIterPoset M (sacksIterSpec M) hβ).one a) τ)
            (csIterPoset M (sacksIterSpec M) hβ).P) q := by
  classical
  let S := sacksIterSpec M
  let P := csIterPoset M S hβ
  let Good (x : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun w => ∃ a ∈ T, a ⊆ x ∧ ForcesMem P w (check P.one a) τ) P.P
  induction F using Finset.strongInductionOn generalizing p x₀ with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨v, hvp, a, haT, hComp, hForc⟩ := hMax p (.refl hp) x₀ hx₀
      rcases hComp with hax | hxa
      · refine ⟨x₀, hx₀, fun _ h => h, v, hvp, by simp, fun z hz =>
          ⟨v, ZFSet.mem_sep.mpr ⟨hvp.mem_left, a, haT, hax, hForc⟩, .of_le hz⟩⟩
      · refine ⟨a, haT, hxa, v, hvp, by simp, fun z hz =>
          ⟨v, ZFSet.mem_sep.mpr ⟨hvp.mem_left, a, haT, fun _ h => h, hForc⟩, .of_le hz⟩⟩
    let X : Set Ordinal.{u} := {r | ∃ ξ ∈ F, ξ.rank = r}
    have hxNe : X.Nonempty := by obtain ⟨ξ, hξ⟩ := hne; exact ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ, hξF, hmin⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) X hxNe
    have hdξ := hF _ hξF
    have hξβ := ((mem_csIterP S hβ).mp hp).2.2.1 hdξ
    have hξ := csIter_subset_kappa S hβ hξβ
    let δ := insert ξ ξ
    let E := F.erase ξ
    have hE : ∀ η ∈ E, η ∈ dom p ∧ η ∉ δ := by
      intro η hη
      obtain ⟨hne, h⟩ := Finset.mem_erase.mp hη
      refine ⟨hF η h, fun h' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp h' with he | he
      · exact hne he
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) X
        ⟨η, h, rfl⟩ (hmin ▸ ZFSet.rank_lt_of_mem he)
    let k := n - 1
    let L := sacksWidth n
    have hCardEq : Fintype.card (Fin k → Bool) = L := by simp [L, sacksWidth, k]
    let e : Fin L ≃ (Fin k → Bool) :=
      (finCongr hCardEq.symm).trans (Fintype.equivFin (Fin k → Bool)).symm
    have hpRes := (csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hβ (.refl hp)).mem_left
    have hpB : apply p ξ ∈ laverNiceB M.carrier (prev M hξ).P (prev M hξ).le := by
      have h := (((mem_csIterP S hβ).mp hp).2.2.2.2 ξ hξβ hdξ).1
      rwa [csIterStageQ_B S hξ] at h
    have hpTree : ∀ G (hG : IsGeneric (prev M hξ) G), restrict p ξ ∈ G →
        IsSacksTree (M.extend _ hG).carrier (val G (apply p ξ)) := by
      intro G hG hpG
      have hEval := eval_last hG (csIter_le_restrict S (succ_mem M hξ) hβ (.refl hp)).mem_left
        (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hdξ, ZFSet.mem_insert _ _⟩)
        (by rwa [restrict_restrict_of_subset (fun _ h => ZFSet.mem_insert_of_mem _ h)])
      rw [TreeIteration.eval M hξ hG,
        apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdξ (ZFSet.mem_insert _ _)] at hEval
      exact mem_sacksP.mp hEval
    have hBrName : ∀ w : Fin k → Bool,
        ∃ τw ∈ laverNiceB M.carrier (prev M hξ).P (prev M hξ).le,
          ∀ G (hG : IsGeneric (prev M hξ) G), restrict p ξ ∈ G →
            val G τw = sacksSubtree (val G (apply p ξ)) (sacksBranch (val G (apply p ξ)) k w) :=
      fun w => exists_sacksBranch_name M (prev M hξ) rfl hpRes hpB hpTree k w
    choose brName hbrB hbrVal using hBrName
    -- Sequential `L`-step loop over `j = 0, ..., L` updating `(r_j, y_j)` and `q_0, ..., q_{j-1}`.
    have hLoop : ∀ (m : ℕ) (hmL : m ≤ L),
        ∃ r : ZFSet.{u}, (prev M hξ).Le r (restrict p ξ) ∧
        ∃ y ∈ T, x₀ ⊆ y ∧
        ∃ qFun : Fin m → ZFSet.{u},
          (∀ j : Fin m, Protected M hβ n E p (qFun j)) ∧
          (∀ j : Fin m, (prev M hξ).Le r (restrict (qFun j) ξ)) ∧
          (∀ j : Fin m, ∀ G (hG : IsGeneric (prev M hξ) G), r ∈ G →
            (sacksPoset (M.extend _ hG).carrier).Le (val G (apply (qFun j) ξ))
              (sacksSubtree (val G (apply p ξ))
                (sacksBranch (val G (apply p ξ)) k
                  (e ⟨j.val, Nat.lt_of_lt_of_le j.isLt hmL⟩)))) ∧
          (∀ j : Fin m, IsPredenseBelow P (Good y) (qFun j)) := by
      intro m hmL
      induction m with
      | zero =>
        exact ⟨restrict p ξ, .refl hpRes, x₀, hx₀, fun _ h => h, Fin.elim0,
          fun j => Fin.elim0 j, fun j => Fin.elim0 j, fun j => Fin.elim0 j, fun j => Fin.elim0 j⟩
      | succ m ihm =>
        obtain ⟨r, hrp, y, hyT, hx0y, qFun, hqProt, hqPref, hqCone, hqPred⟩ :=
          ihm (Nat.le_of_succ_le hmL)
        let wM : Fin k → Bool := e ⟨m, hmL⟩
        obtain ⟨u, huP, hup, huRes, huApp, huTail⟩ :=
          splice_branch_cond M hβ hξ hξβ hp hdξ hrp (hbrB wM) (fun G hG hrG => by
            have hpG := hG.upward hrG hrp.mem_right hrp
            rw [hbrVal wM G hG hpG]
            have hT' := hpTree G hG hpG
            exact sacksSubtree_le hT' (sacksBranch_mem hT' k wM))
        have hdomU := ((csIterPoset_le_iff S hβ).mp hup).2.2.1
        obtain ⟨y', hy'T, hyy', qNew, hqNewLe, hqNewKeep, hqNewPred⟩ :=
          ih E (Finset.erase_ssubset hξF) huP (fun v hv => hMax v (hv.trans hup))
            (fun η hη => hdomU (hE η hη).1) hyT
        let r' := restrict qNew ξ
        have hr'r : (prev M hξ).Le r' r := by
          have h1 := csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hβ hqNewLe
          rwa [huRes] at h1
        have hqNewProt : Protected M hβ n E p qNew := by
          refine ⟨hqNewLe.trans hup, fun η hη hηE G hG hg => ?_⟩
          have h := hqNewKeep η hη hηE G hG hg
          rwa [huTail η (hE η hηE).1 (hE η hηE).2] at h
        let qFun' : Fin (m + 1) → ZFSet.{u} := Fin.snoc qFun qNew
        refine ⟨r', hr'r.trans hrp, y', hy'T, fun _ hx => hyy' (hx0y hx), qFun', ?_, ?_, ?_, ?_⟩
        · intro j
          refine Fin.lastCases ?_ (fun i => ?_) j
          · simpa [qFun'] using hqNewProt
          · simpa [qFun'] using hqProt i
        · intro j
          refine Fin.lastCases ?_ (fun i => ?_) j
          · simpa [qFun'] using ForcingPoset.Le.refl hr'r.mem_left
          · simpa [qFun'] using hr'r.trans (hqPref i)
        · intro j G hG hr'G
          have hrG := hG.upward hr'G hr'r.mem_right hr'r
          have hpG := hG.upward hrG hrp.mem_right hrp
          refine Fin.lastCases ?_ (fun i => ?_) j
          · simp only [qFun', Fin.snoc_last]
            have h1 := eval_order hG (csIter_le_restrict S (succ_mem M hξ) hβ hqNewLe)
              (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hdomU hdξ, ZFSet.mem_insert _ _⟩)
              (by rwa [restrict_restrict_of_subset (fun _ h => ZFSet.mem_insert_of_mem _ h)])
            rw [TreeIteration.eval M hξ hG,
              apply_restrict ((mem_csIterP S hβ).mp hqNewLe.mem_left).2.1
                (((csIterPoset_le_iff S hβ).mp (hqNewLe.trans hup)).2.2.1 hdξ)
                (ZFSet.mem_insert _ _),
              apply_restrict ((mem_csIterP S hβ).mp huP).2.1 (hdomU hdξ)
                (ZFSet.mem_insert _ _), huApp, hbrVal wM G hG hpG] at h1
            exact h1
          · simpa only [qFun', Fin.snoc_castSucc, Fin.val_castSucc] using hqCone i G hG hrG
        · intro j
          refine Fin.lastCases ?_ (fun i => ?_) j
          · simpa [qFun'] using hqNewPred
          · simp only [qFun', Fin.snoc_castSucc]
            intro z hz
            obtain ⟨w, hwGood, hcomp⟩ := hqPred i z hz
            obtain ⟨hwP, a, haT, hay, hForc⟩ := ZFSet.mem_sep.mp hwGood
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haT, fun _ hx => hyy' (hay hx), hForc⟩, hcomp⟩
    obtain ⟨rStar, hrStarP, y, hyT, hx0y, qFun, hqProt, hqPref, hqCone, hqPred⟩ :=
      hLoop L le_rfl
    let qOfW : (Fin k → Bool) → ZFSet.{u} := fun w => qFun (e.symm w)
    obtain ⟨qStar, hqStarProt, hqStarKeepξ, hqStarPred⟩ :=
      sacksIter_mix_step M hβ hξ hξβ hp hdξ n E hE hrStarP.mem_left qOfW
        (fun w => hqProt (e.symm w)) (fun w => hqPref (e.symm w))
        (fun w G hG hrG => by
          have h := hqCone (e.symm w) G hG hrG
          simpa [qOfW] using h)
    refine ⟨y, hyT, hx0y, qStar, hqStarProt.1, fun η hη hmem => ?_, fun z hz => ?_⟩
    · by_cases heq : η = ξ
      · subst η; exact hqStarKeepξ
      exact hqStarProt.2 η hη (Finset.mem_erase.mpr ⟨heq, hmem⟩)
    · obtain ⟨qw, hqwMem, u, huP, huz, huq⟩ := hqStarPred z hz
      obtain ⟨w, hqwSing⟩ := mem_sacksUnion_iff.mp hqwMem
      obtain rfl : qw = qOfW w := ZFSet.mem_singleton.mp hqwSing
      obtain ⟨d, hdGood, v, hvP, hvu, hvd⟩ := hqPred (e.symm w) u huq
      exact ⟨d, hdGood, v, hvP, hvu.trans huz, hvd⟩

end SouslinDense

/-- Every normal binary Souslin tree `T ∈ M` remains a normal binary Souslin tree in any generic
extension `M[G]` by the length-`ω₂` countable-support iteration of Sacks forcing
`sacksIterPoset M`. -/
theorem sacksIter_preserves_binarySouslinTree (M : CTM.{u}) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (sacksIterPoset M) hG).carrier T :=
  letI := sacksTreeIteration.{u}
  treeIter_preserves_of_souslinDense M (ZFSet.mem_insert _ _) hTM hT
    (fun _ _ hp _ hm n F hF _ hx ↦ sacksIter_souslin_dense M _ hT hp hm n F hF hx) hG

end TopologyByExample.Forcing
