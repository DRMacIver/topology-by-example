/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Localize
public import TopologyByExample.Forcing.PPoint.LimitReflect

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
4. `sacksIter_preserves_binarySouslinTree`: takes a countable `N ≺ H(θ)^M` closed under
   `sacksIter_souslin_dense` via `PPointLimit.code_sections`, runs internal fusion over `T_δ`
   (`δ = N ∩ ω₁^M`), and obtains `q* ≤ p` forcing `τ ⊆ T_{< δ}`.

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
        obtain ⟨hdlt, _⟩ := snoc_apply_subset_of_ssubset (hT.subset_finSeqs hvT)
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

/-! ## Section 3: Preservation of Binary Souslin Trees under `sacksIterPoset M` -/

section Preservation

attribute [local instance] sacksTreeIteration

private theorem pureDelta0_dom_eq (i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) = ρ j) :=
  ((PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))).and
    (PureDelta0.ball j (PureDelta0.mem_dom 0 (i + 1)))).of_iff fun ρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
        fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩

/-- A level of a normal binary Souslin tree is countable in `M`. -/
private theorem isCountableIn_treeLevel {N : Set ZFSet.{u}} [TransitiveModel N] {T α : ZFSet.{u}}
    (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T) (hα : α ∈ aleph1In N) :
    IsCountableIn N (ZFSet.sep (fun t => dom t = α) T) := by
  have hαM : α ∈ N := trans aleph1In_mem hα
  have hLevM : ZFSet.sep (fun t => dom t = α) T ∈ N :=
    sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
      (fun | 0 => 1 | _ => 0) |>.spec hαM |>.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
  refine hT.2.2.2.2.2 _ hLevM ZFSet.sep_subset fun s hs t ht hne hst => ?_
  obtain ⟨hsT, hds⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨htT, hdt⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨γ₁, _, hsF⟩ := hT.1 s hsT
  obtain ⟨γ₂, _, htF⟩ := hT.1 t htT
  have hEq : s = t := ZFSet.ext fun pr => ⟨fun h => hst h, fun h => by
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc htF).1 pr h
    have hxDom : x ∈ dom s := hds.symm ▸ hdt ▸ mem_dom.mpr ⟨y, h⟩
    obtain ⟨y', hy'⟩ := mem_dom.mp hxDom
    have hyEq : y' = y := (isFunction_of_isFunc htF).2 x y' y (hst hy') h
    exact hyEq ▸ hy'⟩
  exact hne hEq

/-- The initial segment `T_{< δ} = { t ∈ T | dom t ∈ δ }` of a normal binary Souslin tree is
countable in `M` whenever `δ ∈ ω₁^M`. -/
private theorem isCountableIn_treeBelow {N : Set ZFSet.{u}} [TransitiveModel N] {T δ : ZFSet.{u}}
    (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T) (hδ : δ ∈ aleph1In N) :
    IsCountableIn N (ZFSet.sep (fun t => dom t ∈ δ) T) := by
  have hδM : δ ∈ N := trans aleph1In_mem hδ
  have hδCtbl : IsCountableIn N δ := isCountableIn_of_mem_aleph1In hδ
  let F := ZFSet.sep (fun L => ∃ α ∈ δ, L = ZFSet.sep (fun t => dom t = α) T) (powersetIn N T)
  have hFM : F ∈ N := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, (∀ t ∈ ρ 0, t ∈ ρ 2 ∧ dom t = α) ∧
          (∀ t ∈ ρ 2, dom t = α → t ∈ ρ 0)) :=
      (PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and (pureDelta0_dom_eq 0 1))).and
          (PureDelta0.ball 3 ((pureDelta0_dom_eq 0 1).imp (PureDelta0.mem 0 2))))).of_iff
        fun ρ => by simp only [envCons_zero, envCons_succ]
    refine sep_mem_of_definable ((hForm.toDefinable1 [δ, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)).of_iff fun ρ _ => ?_) (powersetIn_mem hTM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some]
    refine exists_congr fun α => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2⟩
      exact ZFSet.ext fun t => by
        rw [ZFSet.mem_sep]
        exact ⟨fun ht => h1 t ht, fun ⟨htT, hdt⟩ => h2 t htT hdt⟩
    · intro hEq
      rw [hEq]
      exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t htT hdt => ZFSet.mem_sep.mpr ⟨htT, hdt⟩⟩
  have hFCtbl : IsCountableIn N F := by
    -- Surjection from `δ` to `F` via `α ↦ { t ∈ T | dom t = α }`.
    have hSurjDef : Definable2 N (fun α L => L = ZFSet.sep (fun t => dom t = α) T) := by
      have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ t ∈ ρ 1, t ∈ ρ 2 ∧ dom t = ρ 0) ∧
          (∀ t ∈ ρ 2, dom t = ρ 0 → t ∈ ρ 1)) :=
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 3).and (pureDelta0_dom_eq 0 1))).and
          (PureDelta0.ball 2 ((pureDelta0_dom_eq 0 1).imp (PureDelta0.mem 0 2)))).of_iff
          fun ρ => by simp only [envCons_zero, envCons_succ]
      refine ((hForm.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hTM).of_iff
        fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩
          exact ZFSet.ext fun t => by
            rw [ZFSet.mem_sep]
            exact ⟨fun ht => h1 t ht, fun ⟨htT, hdt⟩ => h2 t htT hdt⟩
        · intro hEq
          rw [hEq]
          exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t htT hdt => ZFSet.mem_sep.mpr ⟨htT, hdt⟩⟩
    obtain ⟨g, hgM, hgF, hgSpec⟩ := exists_selector_of_definable hδM hFM hSurjDef (fun α hα => by
      have hαM := trans hδM hα
      have hLM : ZFSet.sep (fun t => dom t = α) T ∈ N :=
        sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
          (fun | 0 => 1 | _ => 0) |>.spec hαM |>.of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
      exact ⟨_, ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hTM).mpr ⟨hLM, ZFSet.sep_subset⟩, α, hα, rfl⟩, rfl⟩)
    have hInj : HasInjectionIn N F δ := hasInjectionIn_of_hasSurjectionIn hFM hδM
      ⟨g, hgM, hgF, fun L hLF => by
        obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
        refine ⟨α, hα, ?_⟩
        rw [← hgSpec α hα]
        exact pair_apply_mem (isFunction_of_isFunc hgF) (dom_eq_of_isFunc hgF ▸ hα)⟩
    exact hasInjectionIn_trans hFM hδM omega_mem hInj hδCtbl
  have hEq : ZFSet.sep (fun t => dom t ∈ δ) T = ZFSet.sUnion F := ZFSet.ext fun t => by
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨htT, hdt⟩
      have hdtM := trans hδM hdt
      have hLM : ZFSet.sep (fun s => dom s = dom t) T ∈ N :=
        sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
          (fun | 0 => 1 | _ => 0) |>.spec hdtM |>.of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
      exact ⟨ZFSet.sep (fun s => dom s = dom t) T,
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTM).mpr ⟨hLM, ZFSet.sep_subset⟩, dom t, hdt, rfl⟩,
        ZFSet.mem_sep.mpr ⟨htT, rfl⟩⟩
    · rintro ⟨L, hLF, htL⟩
      obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
      obtain ⟨htT, hdt⟩ := ZFSet.mem_sep.mp htL
      exact ⟨htT, hdt ▸ hα⟩
  rw [hEq]
  refine isCountableIn_sUnion_of_isCountableIn hFM hFCtbl fun L hLF => ?_
  obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
  exact isCountableIn_treeLevel hTM hT (isOrdinal_aleph1In.isTransitive _ hδ hα)

/-- Every dense subset of a normal binary Souslin tree `T` contains a maximal antichain of `T`. -/
private theorem exists_maxAntichain_in_dense {N : Set ZFSet.{u}} [TransitiveModel N]
    {T W : ZFSet.{u}} (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T)
    (hWM : W ∈ N) (hWT : W ⊆ T) (hDense : ∀ x ∈ T, ∃ y ∈ W, x ⊆ y) :
    ∃ A ∈ N, A ⊆ W ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
      ∀ t ∈ T, ∃ a ∈ A, a ⊆ t ∨ t ⊆ a := by
  -- Use `exists_max_antichain_in_subset` on the tree poset `(T, ⊇)` (reversed inclusion!).
  have h0T : ∃ r₀, r₀ ∈ T := by
    by_contra hNo; push Not at hNo
    exact hT.2.1 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty x hx).elim⟩)
  obtain ⟨r₀, hr₀⟩ := h0T
  have hEmptyT : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨α, hα, hrF⟩ := hT.1 r₀ hr₀
    rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨γ, hγ⟩
    · have : r₀ = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => by
          obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hrF).1 z hz
          exact (ZFSet.notMem_empty a (ZFSet.pair_mem_prod.mp (hrF.1 hz)).1).elim,
         fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact this ▸ hr₀
    · have h0α : (∅ : ZFSet.{u}) ∈ dom r₀ := by
        rw [dom_eq_of_isFunc hrF]
        rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
        · exact h
        · exact (ZFSet.notMem_empty γ (h ▸ hγ)).elim
        · exact (ZFSet.notMem_empty α h).elim
      have hSep := hT.2.2.1 r₀ hr₀ ∅ h0α
      have hEq : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
          p = ZFSet.pair γ b) r₀ = ∅ :=
        ZFSet.ext fun p => ⟨fun hp => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hp
          (ZFSet.notMem_empty γ hγ).elim, fun hp => (ZFSet.notMem_empty p hp).elim⟩
      exact hEq ▸ hSep
  let Tle := ZFSet.sep (fun p => ∃ s t, p = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  have hTleM : Tle ∈ N := sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 0 1)).toDefinable1 [] (by simp)) (prod_mem hTM hTM)
  let Tpos : ForcingPoset N :=
    { P := T, le := Tle, one := ∅, P_mem := hTM, le_mem := hTleM, one_mem := empty_mem N,
      one_mem_P := hEmptyT, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, s, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨hp1, s', t', hE1, hts⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨hp2, t'', u', hE2, hut⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp hp1).1, (ZFSet.pair_mem_prod.mp hp2).2⟩,
          s, u, rfl, fun _ h => hts (hut h)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hEmptyT⟩, s, ∅, rfl, ZFSet.empty_subset s⟩ }
  obtain ⟨A, hA, hAW, hmax⟩ := exists_max_antichain_in_subset Tpos hWM hWT
  obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn Tpos).mp hA
  refine ⟨A, hAM, hAW, fun s hs t ht hne hst => ?_, fun t ht => ?_⟩
  · exact hAnti.2 s hs t ht hne ⟨t, hWT (hAW ht),
      show ZFSet.pair t s ∈ Tle from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hWT (hAW ht), hWT (hAW hs)⟩, t, s, rfl, hst⟩,
      .refl (hWT (hAW ht))⟩
  · obtain ⟨y, hyW, hty⟩ := hDense t ht
    obtain ⟨a, haA, u, huT, huy, hua⟩ := hmax y hyW
    have hya : y ⊆ u := by
      obtain ⟨_, _, _, hE, h⟩ := ZFSet.mem_sep.mp (show u.pair y ∈ Tle from huy)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact h
    have hau : a ⊆ u := by
      obtain ⟨_, _, _, hE, h⟩ := ZFSet.mem_sep.mp (show u.pair a ∈ Tle from hua)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact h
    have htu : t ⊆ u := fun _ h => hya (hty h)
    -- Two subsets of a function `u : α → 2` with ordinal domains are comparable!
    obtain ⟨α, hα, haF⟩ := hT.1 a (hWT (hAW haA))
    obtain ⟨γ, hγ, htF⟩ := hT.1 t ht
    obtain ⟨_, _, huF⟩ := hT.1 u huT
    have hda : dom a = α := dom_eq_of_isFunc haF
    have hdt : dom t = γ := dom_eq_of_isFunc htF
    refine ⟨a, haA, ?_⟩
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc haF).1 pr hpr
      have hiγ : i ∈ dom t := hdt ▸ (isOrdinal_aleph1In.mem hγ).isTransitive _ h
        (ZFSet.pair_mem_prod.mp (haF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (hau hpr) (htu hb')
      exact hEqb.symm ▸ hb'
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc haF).1 pr hpr
      have hiγ : i ∈ dom t := hdt ▸ h ▸ (ZFSet.pair_mem_prod.mp (haF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (hau hpr) (htu hb')
      exact hEqb.symm ▸ hb'
    · right; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc htF).1 pr hpr
      have hiα : i ∈ dom a := hda ▸ (isOrdinal_aleph1In.mem hα).isTransitive _ h
        (ZFSet.pair_mem_prod.mp (htF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiα
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (htu hpr) (hau hb')
      exact hEqb.symm ▸ hb'

/-- Helper: finite subsets of `aleph2In M` as a `ZFSet` in `M`. -/
private def finSubsetsAleph2 (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (IsFiniteIn M) (powersetIn M (aleph2In M))

private theorem finSubsetsAleph2_mem {N : Set ZFSet.{u}} [TransitiveModel N] :
    finSubsetsAleph2 N ∈ N :=
  sep_mem_of_definable definable1_isFiniteIn (powersetIn_mem aleph2In_mem)

/-- Helper: every `Finset ZFSet` whose elements lie in `N ∩ aleph2In M` corresponds to a `ZFSet`
member of `N ∩ finSubsetsAleph2 M`. -/
private theorem finset_toZFSet_mem_submodel {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hm : PPointLimit.Model M θ N) (hNe : ∃ a, a ∈ N)
    (F : Finset ZFSet.{u}) (hFN : ∀ ξ ∈ F, ξ ∈ N) (hFA : ∀ ξ ∈ F, ξ ∈ aleph2In M) :
    ∃ Fz ∈ N, Fz ∈ finSubsetsAleph2 M ∧ ∀ ξ, ξ ∈ Fz ↔ ξ ∈ F := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have h0N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hNe
    exact ⟨∅, h0N, ZFSet.mem_sep.mpr ⟨(mem_powersetIn aleph2In_mem).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩, isFiniteIn_empty⟩, fun ξ => by simp⟩
  | @insert a s ha ih =>
    obtain ⟨sz, hszN, hszFin, hszIff⟩ := ih (fun ξ h => hFN ξ (Finset.mem_insert_of_mem h))
      (fun ξ h => hFA ξ (Finset.mem_insert_of_mem h))
    have haN := hFN a (Finset.mem_insert_self a s)
    have haA := hFA a (Finset.mem_insert_self a s)
    have hInsN := elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2 haN hszN
    have hInsM : insert a sz ∈ M := hm.trans hInsN
    have hSub : insert a sz ⊆ aleph2In M := fun x hx => by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hxs
      · exact haA
      exact ((mem_powersetIn aleph2In_mem).mp (ZFSet.mem_sep.mp hszFin).1).2 hxs
    obtain ⟨k, hbij⟩ := (ZFSet.mem_sep.mp hszFin).2
    have haNot : a ∉ sz := fun h => ha ((hszIff a).mp h)
    have hFin : IsFiniteIn M (insert a sz) :=
      ⟨k + 1, hasBijectionIn_insert_of_notMem (hm.trans hszN) (hm.trans haN) haNot hbij⟩
    refine ⟨insert a sz, hInsN, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn aleph2In_mem).mpr ⟨hInsM, hSub⟩, hFin⟩, fun ξ => ?_⟩
    rw [ZFSet.mem_insert_iff, Finset.mem_insert, hszIff]

/-- Helper: extend any antichain `A` of a binary Souslin tree `T` inside `N` to a maximal
antichain `Amax ⊇ A` of `T` inside `N`. -/
private theorem extend_antichain_maximal {N : Set ZFSet.{u}} [TransitiveModel N]
    {T A : ZFSet.{u}} (hTM : T ∈ N)
    (hT1 : ∀ t ∈ T, ∃ α ∈ aleph1In N, ZFSet.IsFunc α (zfNat.{u} 2) t)
    (hT2 : T ≠ ∅)
    (hT3 : ∀ t ∈ T, ∀ β ∈ dom t,
      ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t ∈ T)
    (hAM : A ∈ N) (hAT : A ⊆ T) (hAntiA : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ Amax ∈ N, Amax ⊆ T ∧ (∀ s ∈ Amax, ∀ t ∈ Amax, s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ t ∈ T, ∃ a ∈ Amax, a ⊆ t ∨ t ⊆ a) ∧ A ⊆ Amax := by
  let W := ZFSet.sep (fun t => ∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) T
  have hWM : W ∈ N := sep_mem_of_definable
    ((PureDelta0.ball 1 (((PureDelta0.subset 0 1).not).and
      ((PureDelta0.subset 1 0).not))).toDefinablePred.reindex (fun | 0 => 1 | _ => 0) |>.spec
      hAM |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
  have hEmptyT : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨r₀, hr₀⟩ : ∃ r₀, r₀ ∈ T := by
      by_contra hNo; push Not at hNo
      exact hT2 (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
        fun hx => (ZFSet.notMem_empty x hx).elim⟩)
    obtain ⟨α, hα, hrF⟩ := hT1 r₀ hr₀
    rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨γ, hγ⟩
    · have : r₀ = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => by
          obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hrF).1 z hz
          exact (ZFSet.notMem_empty a (ZFSet.pair_mem_prod.mp (hrF.1 hz)).1).elim,
         fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact this ▸ hr₀
    · have h0α : (∅ : ZFSet.{u}) ∈ dom r₀ := by
        rw [dom_eq_of_isFunc hrF]
        rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
        · exact h
        · exact (ZFSet.notMem_empty γ (h ▸ hγ)).elim
        · exact (ZFSet.notMem_empty α h).elim
      have hSep := hT3 r₀ hr₀ ∅ h0α
      have hEq : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
          p = ZFSet.pair γ b) r₀ = ∅ := ZFSet.ext fun p =>
        ⟨fun hp => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hp; (ZFSet.notMem_empty γ hγ).elim,
         fun hp => (ZFSet.notMem_empty p hp).elim⟩
      exact hEq ▸ hSep
  let Tle := ZFSet.sep (fun p => ∃ s t, p = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  have hTleM : Tle ∈ N := sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 0 1)).toDefinable1 [] (by simp)) (prod_mem hTM hTM)
  let Tpos : ForcingPoset N :=
    { P := T, le := Tle, one := ∅, P_mem := hTM, le_mem := hTleM,
      one_mem := empty_mem N, one_mem_P := hEmptyT, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, s, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨hp1, s', t', hE1, hts⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨hp2, t'', u', hE2, hut⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp hp1).1, (ZFSet.pair_mem_prod.mp hp2).2⟩,
          s, u, rfl, fun _ h => hts (hut h)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hEmptyT⟩, s, ∅, rfl, ZFSet.empty_subset s⟩ }
  obtain ⟨B, hB, hBW, hBmax⟩ := exists_max_antichain_in_subset Tpos hWM ZFSet.sep_subset
  obtain ⟨hBM, hBAnti⟩ := (mem_antichainsIn Tpos).mp hB
  have hCompOfCompat : ∀ {x y : ZFSet.{u}}, x ∈ T → y ∈ T → Tpos.Compat x y → x ⊆ y ∨ y ⊆ x := by
    intro x y hxT hyT ⟨u, huT, hux, huy⟩
    obtain ⟨_, _, _, hE1, hxu⟩ := ZFSet.mem_sep.mp (show u.pair x ∈ Tle from hux)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, hE2, hyu⟩ := ZFSet.mem_sep.mp (show u.pair y ∈ Tle from huy)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨α, hα, hxF⟩ := hT1 x hxT; obtain ⟨γ, hγ, hyF⟩ := hT1 y hyT
    obtain ⟨_, _, huF⟩ := hT1 u huT
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc hxF).1 pr hpr
      have hiγ : i ∈ dom y := dom_eq_of_isFunc hyF ▸
        (isOrdinal_aleph1In.mem hγ).isTransitive _ h (ZFSet.pair_mem_prod.mp (hxF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      exact ((isFunction_of_isFunc huF).2 i b b' (hxu hpr) (hyu hb')).symm ▸ hb'
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc hxF).1 pr hpr
      have hiγ : i ∈ dom y := dom_eq_of_isFunc hyF ▸ h ▸ (ZFSet.pair_mem_prod.mp (hxF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      exact ((isFunction_of_isFunc huF).2 i b b' (hxu hpr) (hyu hb')).symm ▸ hb'
    · right; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc hyF).1 pr hpr
      have hiα : i ∈ dom x := dom_eq_of_isFunc hxF ▸
        (isOrdinal_aleph1In.mem hα).isTransitive _ h (ZFSet.pair_mem_prod.mp (hyF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiα
      exact ((isFunction_of_isFunc huF).2 i b b' (hyu hpr) (hxu hb')).symm ▸ hb'
  refine ⟨A ∪ B, union_mem hAM hBM, fun x hx => ?_, fun s hs t ht hne hst => ?_,
    fun t ht => ?_, fun x hx => ZFSet.mem_union.mpr (Or.inl hx)⟩
  · rcases ZFSet.mem_union.mp hx with h | h
    · exact hAT h
    · exact (ZFSet.mem_sep.mp (hBW h)).1
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAntiA s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBW htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBW hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ⟨t, (ZFSet.mem_sep.mp (hBW htB)).1,
        show ZFSet.pair t s ∈ Tle from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.mem_sep.mp (hBW htB)).1, (ZFSet.mem_sep.mp (hBW hsB)).1⟩, t, s, rfl, hst⟩,
        .refl (ZFSet.mem_sep.mp (hBW htB)).1⟩
  · by_cases hHit : ∃ a ∈ A, a ⊆ t ∨ t ⊆ a
    · obtain ⟨a, haA, hc⟩ := hHit; exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hc⟩
    · push Not at hHit
      obtain ⟨b, hbB, hcomp⟩ := hBmax t (ZFSet.mem_sep.mpr ⟨ht, hHit⟩)
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        hCompOfCompat (ZFSet.mem_sep.mp (hBW hbB)).1 ht hcomp.symm⟩

/-- Helper: if `x ∈ N` where `N ≺ H(θ)^M` is a countable elementary submodel, then `dom x ∈ N`. -/
private theorem elemSubmodel_dom_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x : ZFSet.{u}} (hm : PPointLimit.Model M θ N) (hxN : x ∈ N) :
    dom x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hDomH : dom x ∈ heredCardLtIn M θ := by
    have hxH := hm.elem.2.2.1 hxN
    have hDomM := dom_mem (hm.trans hxN)
    have hSub : dom x ⊆ ZFSet.sUnion (ZFSet.sUnion x) := fun a ha => by
      obtain ⟨b, hab⟩ := mem_dom.mp ha
      refine ZFSet.mem_sUnion.mpr ⟨{a}, ?_, ZFSet.mem_singleton.mpr rfl⟩
      exact ZFSet.mem_sUnion.mpr ⟨ZFSet.pair a b, hab, by
        rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)⟩
    exact subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hDomM
      (sUnion_mem_heredCardLtIn hm.mem hm.regular hm.omega
        (sUnion_mem_heredCardLtIn hm.mem hm.regular hm.omega hxH)) hSub
  have hDomP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = dom (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
          fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩
  obtain ⟨φ, _, hφ⟩ := hDomP
  refine elemSubmodel_mem_of_unique_def hm.elem.2.2 (φ := φ) (ρ := fun _ => x) (fun _ => hxN)
    hDomH fun y hyH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    cases i with
    | zero => exact hyH
    | succ _ => exact hm.elem.2.2.1 hxN)]
  simp only [envCons_zero, envCons_succ]

/-- Witness relation for internal fusion in Souslin tree preservation. -/
private def souslinWitRel (M : CTM.{u}) (T τ q u n Fz x : ZFSet.{u}) : Prop :=
  let P := sacksIterPoset M
  P.Le q u ∧
  (∀ ξ ∈ Fz, ξ ∈ dom u → ∀ hξ : ξ ∈ aleph2In M.carrier, TreeIterKeep M hξ n q u) ∧
  ∀ r ∈ P.P, P.Le r q → ∃ w ∈ P.P, P.Le w r ∧ ∃ a ∈ T, a ⊆ x ∧
    ForcesMem P w (check P.one a) τ

/-- Maximal-antichain witness relation for internal fusion in Souslin tree preservation. -/
private def souslinAntRel (M : CTM.{u}) (T τ A u n Fz : ZFSet.{u}) : Prop :=
  A ⊆ T ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
  (∀ t ∈ T, ∃ a ∈ A, a ⊆ t ∨ t ⊆ a) ∧
  ∀ x ∈ A, ∃ q ∈ (sacksIterPoset M).P, souslinWitRel M T τ q u n Fz x

/-- Helper: construct a countable elementary submodel `N ≺ H(θ)^M` containing `v` and `ω` that is
closed under sections of `souslinWitRel` and `souslinAntRel`. -/
private theorem sacksIter_souslin_submodel (M : CTM.{u}) {T v τ : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hvP : v ∈ (sacksIterPoset M).P)
    (hForcMemDef : Definable2 M.carrier (fun w a =>
      ForcesMem (sacksIterPoset M) w (check (sacksIterPoset M).one a) τ)) :
    DefinablePred M.carrier (fun ρ => souslinWitRel M T τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) ∧
    ∃ θ N, PPointLimit.Model M.carrier θ N ∧ v ∈ N ∧ ZFSet.omega.{u} ∈ N ∧
      PPointLimit.ClosedSections N (sacksIterPoset M).P
        [(sacksIterPoset M).P, ZFSet.omega.{u}, finSubsetsAleph2 M.carrier, T]
        (fun ρ => souslinWitRel M T τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) ∧
      PPointLimit.ClosedSections N (powersetIn M.carrier T)
        [(sacksIterPoset M).P, ZFSet.omega.{u}, finSubsetsAleph2 M.carrier]
        (fun ρ => souslinAntRel M T τ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  let P := sacksIterPoset M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hwM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFinM : finSubsetsAleph2 M.carrier ∈ M.carrier := finSubsetsAleph2_mem
  have hWitDef : DefinablePred M.carrier (fun ρ =>
      souslinWitRel M T τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    have hKeep := (definable_treeIterKeep M hβ).reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2)
    have hPred : DefinablePred M.carrier (fun ρ =>
        ∀ r ∈ P.P, P.Le r (ρ 0) → ∃ w ∈ P.P, P.Le w r ∧ ∃ a ∈ T, a ⊆ ρ 4 ∧
          ForcesMem P w (check P.one a) τ) :=
      DefinablePred.ball_const M.model.trans P.P_mem
        ((P.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const M.model.trans P.P_mem
            ((P.delta0_le 0 1).toDefinable.and
              (DefinablePred.bex_const M.model.trans hTM
                ((PureDelta0.subset 0 7).toDefinablePred.and
                  (hForcMemDef.reindex (fun | 0 => 1 | _ => 0)))))))
    refine ((P.delta0_le 0 1).toDefinable.and
      ((DefinablePred.ball M.model.trans 3
        ((PureDelta0.mem_dom 0 2).toDefinablePred.imp hKeep)).and hPred)).of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, souslinWitRel]
    refine and_congr_right fun hle => and_congr_left fun _ =>
      forall_congr' fun ξ => imp_congr_right fun _ => imp_congr_right fun hdom =>
        ⟨fun h hξ => h.2.2 hξ, fun h => ⟨hle, hdom, h⟩⟩
  have hAntDef : DefinablePred M.carrier (fun ρ =>
      souslinAntRel M T τ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
    have hSubT : DefinablePred M.carrier (fun ρ => ρ 0 ⊆ T) :=
      ((PureDelta0.subset 1 0).toDefinablePred.spec hTM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hAntiA : DefinablePred M.carrier (fun ρ => ∀ s ∈ ρ 0, ∀ t ∈ ρ 0, s ≠ t → ¬ (s ⊆ t)) :=
      (PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))).toDefinablePred
    have hMaxA : DefinablePred M.carrier (fun ρ => ∀ t ∈ T, ∃ a ∈ ρ 0, a ⊆ t ∨ t ⊆ a) :=
      DefinablePred.ball_const M.model.trans hTM
        (PureDelta0.bex 1 ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0))).toDefinablePred
    have hAllWit : DefinablePred M.carrier (fun ρ =>
        ∀ x ∈ ρ 0, ∃ q ∈ P.P, souslinWitRel M T τ q (ρ 1) (ρ 2) (ρ 3) x) :=
      DefinablePred.ball M.model.trans 0
        (DefinablePred.bex_const M.model.trans P.P_mem
          (hWitDef.reindex (fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 1)))
    exact hSubT.and (hAntiA.and (hMaxA.and hAllWit))
  obtain ⟨cWit, hcWitM, hcWitSpec⟩ := PPointLimit.code_sections P.P_mem
    (domains := [P.P, ZFSet.omega.{u}, finSubsetsAleph2 M.carrier, T])
    (fun B hB => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hB
      rcases hB with rfl | rfl | rfl | rfl
      · exact P.P_mem
      · exact hwM
      · exact hFinM
      · exact hTM) hWitDef
  obtain ⟨cAnt, hcAntM, hcAntSpec⟩ := PPointLimit.code_sections (powersetIn_mem hTM)
    (domains := [P.P, ZFSet.omega.{u}, finSubsetsAleph2 M.carrier])
    (fun B hB => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hB
      rcases hB with rfl | rfl | rfl
      · exact P.P_mem
      · exact hwM
      · exact hFinM) hAntDef
  let seed : ZFSet.{u} :=
    {P.P, T, v, cWit, cAnt, ZFSet.omega.{u}, aleph1In M.carrier, finSubsetsAleph2 M.carrier}
  have hSeedM : seed ∈ M.carrier :=
    insert_mem P.P_mem (insert_mem hTM (insert_mem (M.model.trans P.P_mem hvP)
      (insert_mem hcWitM (insert_mem hcAntM (insert_mem hwM
        (insert_mem aleph1In_mem (singleton_mem hFinM)))))))
  obtain ⟨θ, hθM, hθReg, h1Inθ, hSeedMemH⟩ := exists_regular_uncountable_cardinal_with hSeedM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hSeedCtbl : IsCountableIn M.carrier seed := by
    have h1 := singleton_mem hFinM
    have h2 := insert_mem aleph1In_mem h1
    have h3 := insert_mem hwM h2
    have h4 := insert_mem hcAntM h3
    have h5 := insert_mem hcWitM h4
    have h6 := insert_mem (M.model.trans P.P_mem hvP) h5
    have h7 := insert_mem hTM h6
    exact isCountableIn_insert P.P_mem h7 (isCountableIn_insert hTM h6
      (isCountableIn_insert (M.model.trans P.P_mem hvP) h5
        (isCountableIn_insert hcWitM h4 (isCountableIn_insert hcAntM h3
          (isCountableIn_insert hwM h2 (isCountableIn_insert aleph1In_mem h1
            (isCountableIn_singleton hFinM)))))))
  obtain ⟨N, -, hSeedN, hElN⟩ := exists_countable_elemSubmodel
    (heredCardLtIn_mem hθM) hSeedM (fun _ hx => hHTrans _ hSeedMemH hx) hSeedCtbl
  have hm : PPointLimit.Model M.carrier θ N := ⟨hθM, hθReg, h1Inθ, hElN⟩
  exact ⟨hWitDef, θ, N, hm, hSeedN (by simp [seed]), hSeedN (by simp [seed]),
    hcWitSpec θ N hm (hSeedN (by simp [seed])), hcAntSpec θ N hm (hSeedN (by simp [seed]))⟩

/-- Helper: for a countable elementary submodel `N ≺ H(θ)^M`, `δ = N ∩ ω₁^M` is a countable
ordinal in `ω₁^M` and level `T_δ` admits a surjection `enumT : ω ↠ T_δ` in `M`. -/
private theorem sacksIter_souslin_level_enum (M : CTM.{u}) {T θ N : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hm : PPointLimit.Model M.carrier θ N) :
    let δ := ZFSet.sep (fun α => α ∈ N) (aleph1In M.carrier)
    let Tδ := ZFSet.sep (fun t => dom t = δ) T
    δ ∈ M.carrier ∧ ZFSet.IsOrdinal δ ∧ δ ∈ aleph1In M.carrier ∧ Tδ ∈ M.carrier ∧
      ∃ enumT ∈ M.carrier, IsSurjection ZFSet.omega.{u} Tδ enumT := by
  have hNM : N ∈ M.carrier := hm.elem.1
  let δ := ZFSet.sep (fun α => α ∈ N) (aleph1In M.carrier)
  have hδM : δ ∈ M.carrier :=
    sep_mem_of_definable (Delta0Pred.mem_const hNM 0).toDefinable aleph1In_mem
  have hδOrd : ZFSet.IsOrdinal δ := by
    refine ⟨?_, ?_⟩
    · intro x hx y hy
      obtain ⟨hx1, hxN⟩ := ZFSet.mem_sep.mp hx
      exact ZFSet.mem_sep.mpr ⟨isOrdinal_aleph1In.isTransitive _ hx1 hy,
        elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hxN
          (isCountableIn_of_mem_aleph1In hx1) hy⟩
    · intro x y z hxy hyz hz
      exact isOrdinal_aleph1In.mem_trans' hxy hyz (ZFSet.mem_sep.mp hz).1
  have hδ1 : δ ∈ aleph1In M.carrier := by
    have hδCtbl : IsCountableIn M.carrier δ :=
      isCountableIn_of_subset hδM hNM (fun _ h => (ZFSet.mem_sep.mp h).2) hm.elem.2.1
    rcases hδOrd.mem_trichotomous (isOrdinal_aleph1In (M := M.carrier)) with h | h | h
    · exact h
    · exact (not_isCountableIn_aleph1In (M := M.carrier) (h ▸ hδCtbl)).elim
    · exact (ZFSet.mem_irrefl (aleph1In M.carrier) (ZFSet.mem_sep.mp h).1).elim
  let Tδ := ZFSet.sep (fun t => dom t = δ) T
  have hTδM : Tδ ∈ M.carrier := sep_mem_of_definable
    ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex (fun | 0 => 1 | _ => 0) |>.spec hδM
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
  have hTδNe : ∃ t₀, t₀ ∈ Tδ := by
    obtain ⟨r₀, hr₀⟩ : ∃ r₀, r₀ ∈ T := by
      by_contra hNo; push Not at hNo
      exact hT.2.1 (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
        fun hx => (ZFSet.notMem_empty x hx).elim⟩)
    obtain ⟨α, hα, hrF⟩ := hT.1 r₀ hr₀
    have h0T : (∅ : ZFSet.{u}) ∈ T := by
      rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨γ, hγ⟩
      · have : r₀ = ∅ := ZFSet.ext fun z =>
          ⟨fun hz => by
            obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hrF).1 z hz
            exact (ZFSet.notMem_empty a (ZFSet.pair_mem_prod.mp (hrF.1 hz)).1).elim,
           fun hz => (ZFSet.notMem_empty _ hz).elim⟩
        exact this ▸ hr₀
      · have h0α : (∅ : ZFSet.{u}) ∈ dom r₀ := by
          rw [dom_eq_of_isFunc hrF]
          rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
          · exact h
          · exact (ZFSet.notMem_empty γ (h ▸ hγ)).elim
          · exact (ZFSet.notMem_empty α h).elim
        have hEq : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
            p = ZFSet.pair γ b) r₀ = ∅ := ZFSet.ext fun p =>
          ⟨fun hp => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hp; (ZFSet.notMem_empty γ hγ).elim,
           fun hp => (ZFSet.notMem_empty p hp).elim⟩
        exact hEq ▸ hT.2.2.1 r₀ hr₀ ∅ h0α
    have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun a =>
      ⟨fun ha => let ⟨_, hy⟩ := mem_dom.mp ha; (ZFSet.notMem_empty _ hy).elim,
       fun ha => (ZFSet.notMem_empty _ ha).elim⟩
    obtain ⟨s, hsT, hds, _⟩ := hT.2.2.2.2.1 ∅ h0T δ hδ1 (by rw [hDom0]; exact ZFSet.empty_subset δ)
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsT, hds⟩⟩
  obtain ⟨t₀, ht₀⟩ := hTδNe
  obtain ⟨enumT, henumM, henumSurj⟩ := hasSurjectionIn_of_hasInjectionIn hTδM omega_mem ht₀
    (isCountableIn_treeLevel hTM hT hδ1)
  exact ⟨hδM, hδOrd, hδ1, hTδM, enumT, henumM, henumSurj⟩

/-- Density step for Souslin preservation: given `v ≤ p` where `v` forces `τ` to be a maximal
antichain of `T`, there exist `q ≤ v` and `δ ∈ ω₁^M` such that no extension of `q` forces any
node at or above level `δ` into `τ`. -/
private theorem sacksIter_souslin_denseBelow (M : CTM.{u}) {T v τ : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hvP : v ∈ (sacksIterPoset M).P)
    (hForcMemDef : Definable2 M.carrier (fun w a =>
      ForcesMem (sacksIterPoset M) w (check (sacksIterPoset M).one a) τ))
    (hMaxV : ∀ u, (sacksIterPoset M).Le u v → ∀ x ∈ T,
      ∃ w, (sacksIterPoset M).Le w u ∧ ∃ a ∈ T, (a ⊆ x ∨ x ⊆ a) ∧
        ForcesMem (sacksIterPoset M) w (check (sacksIterPoset M).one a) τ)
    (hAntiV : ∀ u, (sacksIterPoset M).Le u v → ∀ a ∈ T, ∀ b ∈ T,
      ForcesMem (sacksIterPoset M) u (check (sacksIterPoset M).one a) τ →
      ForcesMem (sacksIterPoset M) u (check (sacksIterPoset M).one b) τ →
      a ≠ b → ¬ (a ⊆ b)) :
    ∃ q ∈ (sacksIterPoset M).P, (sacksIterPoset M).Le q v ∧ ∃ δ ∈ aleph1In M.carrier,
      ∀ r ∈ (sacksIterPoset M).P, (sacksIterPoset M).Le r q → ∀ a ∈ T,
        ForcesMem (sacksIterPoset M) r (check (sacksIterPoset M).one a) τ → dom a ∈ δ := by
  classical
  let P := sacksIterPoset M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hwM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨hWitDef, θ, N, hm, hvN, hwN, hClosedWit, hClosedAnt⟩ :=
    sacksIter_souslin_submodel M hTM hvP hForcMemDef
  have hNM : N ∈ M.carrier := hm.elem.1
  have hwSubN : ZFSet.omega.{u} ⊆ N :=
    elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hwN
      (hasInjectionIn_refl hwM)
  let δ := ZFSet.sep (fun α => α ∈ N) (aleph1In M.carrier)
  let Tδ := ZFSet.sep (fun t => dom t = δ) T
  obtain ⟨hδM, hδOrd, hδ1, hTδM, enumT, henumM, henumSurj⟩ :=
    sacksIter_souslin_level_enum M hTM hT hm
  -- Define requirement `R n u` cleanly for all `n` (without using `apply enumT n`).
  let R (n u : ZFSet.{u}) : Prop :=
    ∀ t ∈ Tδ, ZFSet.pair n t ∈ enumT → ∀ r ∈ P.P, P.Le r u →
      ∃ w ∈ P.P, P.Le w r ∧ ∃ a ∈ T, a ⊆ t ∧ dom a ∈ δ ∧ ForcesMem P w (check P.one a) τ
  have hR_def : Definable2 M.carrier R :=
    (DefinablePred.ball_const M.model.trans hTδM
      ((Delta0Pred.pair_mem_const M.model.trans TransitiveModel.nonempty henumM 1 0).toDefinable.imp
        (DefinablePred.ball_const M.model.trans P.P_mem
          ((P.delta0_le 0 3).toDefinable.imp
            (DefinablePred.bex_const M.model.trans P.P_mem
              ((P.delta0_le 0 1).toDefinable.and
                (DefinablePred.bex_const M.model.trans hTM
                  ((PureDelta0.subset 0 3).toDefinablePred.and
                    (((PureDelta0.bex 0 (pureDelta0_dom_eq 2 0)).toDefinablePred.spec hδM).and
                      (hForcMemDef.reindex (fun | 0 => 1 | _ => 0))))))))))).of_iff fun ρ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, R]
      refine forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun w => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ =>
              and_congr_left fun _ => ⟨fun ⟨γ, hγ, he⟩ => he ▸ hγ, fun h => ⟨dom a, h, rfl⟩⟩
  -- Run fusion inside `A_state := { u ∈ P.P | u ∈ N ∧ P.Le u v }`.
  let A_state := ZFSet.sep (fun u => u ∈ N ∧ P.Le u v) P.P
  let B := finSeqs (rows M.carrier (aleph2In M.carrier))
  have hA_mem : A_state ∈ M.carrier := sep_mem_of_definable
    (((Delta0Pred.mem_const hNM 0).toDefinable.and
      ((P.delta0_le 1 0).spec (M.model.trans P.P_mem hvP)).toDefinable).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
  have hB_mem : B ∈ M.carrier := finSeqs_mem_of_mem (rows_mem aleph2In_mem)
  have hvA : v ∈ A_state := ZFSet.mem_sep.mpr ⟨hvP, hvN, .refl hvP⟩
  have heB : (∅ : ZFSet.{u}) ∈ B := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hTrans : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ A_state, ∀ h ∈ B,
      ∃ q ∈ A_state, ∃ h' ∈ B, TreeIterSchedule.Step M hβ R n u h q h' := by
    intro n hn u huA h hhB
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨huP, huN, huv⟩ := ZFSet.mem_sep.mp huA
    have hspec := (mem_csIterP (sacksIterSpec M) hβ).mp huP
    obtain ⟨h', hh'B, hrec⟩ :=
      TreeIterSchedule.record_support aleph2In_mem hspec.2.2.1 hspec.2.2.2.1 hhB
    have hf := TreeIterSchedule.finite_marked hspec.2.2.1 hhB i
    let F := hf.toFinset
    have hF : ∀ ξ ∈ F, ξ ∈ dom u := fun _ hx => (hf.mem_toFinset.mp hx).1
    have hdomSubN : dom u ⊆ N := elemSubmodel_countable_subset hm.mem hm.regular hm.omega
      hm.elem.2.2 (elemSubmodel_dom_mem hm huN) hspec.2.2.2.1
    obtain ⟨Fz, hFzN, hFzFin, hFzIff⟩ := finset_toZFSet_mem_submodel hm ⟨v, hvN⟩ F
      (fun ξ hξ => hdomSubN (hF ξ hξ)) (fun ξ hξ => hspec.2.2.1 (hF ξ hξ))
    -- Build an antichain in `M`, then pick one inside `N` via `hClosedAnt`.
    have hExAnt : ∃ A ∈ powersetIn M.carrier T, souslinAntRel M T τ A u (zfNat.{u} i) Fz := by
      let W := ZFSet.sep (fun x => ∃ q ∈ P.P, souslinWitRel M T τ q u (zfNat.{u} i) Fz x) T
      have hWM : W ∈ M.carrier := by
        have hWDef : Definable1 M.carrier (fun x =>
            ∃ q ∈ P.P, souslinWitRel M T τ q u (zfNat.{u} i) Fz x) := by
          have h1 := DefinablePred.bex_const M.model.trans P.P_mem hWitDef
          have h2 := ((h1.spec (M.model.trans P.P_mem huP)).spec
            (M.model.trans hwM (zfNat_mem_omega i))).spec (hm.trans hFzN)
          exact h2.of_iff fun ρ _ => by
            simp only [envCons_zero, envCons_succ]
        exact sep_mem_of_definable hWDef hTM
      have hWDense : ∀ x₀ ∈ T, ∃ y ∈ W, x₀ ⊆ y := by
        intro x₀ hx₀
        obtain ⟨y, hyT, hx0y, qStar, hqLe, hqKeep, hqPred⟩ :=
          sacksIter_souslin_dense M hβ hT huP (fun w hw => hMaxV w (hw.trans huv)) i F hF hx₀
        refine ⟨y, ZFSet.mem_sep.mpr ⟨hyT, qStar, hqLe.mem_left, hqLe, ?_, ?_⟩, hx0y⟩
        · intro ξ hξFz _ hξ
          exact hqKeep ξ hξ ((hFzIff ξ).mp hξFz)
        · intro r _ hrq
          obtain ⟨d, hdGood, w, hwP, hwr, hwd⟩ := hqPred r hrq
          obtain ⟨_, a, haT, hay, hForc⟩ := ZFSet.mem_sep.mp hdGood
          exact ⟨w, hwP, hwr, a, haT, hay, hForc.mono hwd⟩
      obtain ⟨A, hAM, hAW, hAnti, hMax⟩ :=
        exists_maxAntichain_in_dense hTM hT hWM ZFSet.sep_subset hWDense
      exact ⟨A, (mem_powersetIn hTM).mpr ⟨hAM, fun _ h => (ZFSet.mem_sep.mp (hAW h)).1⟩,
        fun _ h => (ZFSet.mem_sep.mp (hAW h)).1, hAnti, hMax,
        fun x hx => (ZFSet.mem_sep.mp (hAW hx)).2⟩
    have hSantN : ZFSet.sep (fun A => souslinAntRel M T τ A u (zfNat.{u} i) Fz)
        (powersetIn M.carrier T) ∈ N := by
      have h := hClosedAnt [u, zfNat.{u} i, Fz] (.cons ⟨huN, huP⟩
        (.cons ⟨hwSubN (zfNat_mem_omega i), zfNat_mem_omega i⟩ (.cons ⟨hFzN, hFzFin⟩ .nil)))
      simpa only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
        List.getElem?_cons_succ, Option.getD_some] using h
    obtain ⟨AW, hAWN, hAWMem⟩ := hm.pick hSantN (by
      obtain ⟨A, hAP, hAR⟩ := hExAnt; exact ⟨A, ZFSet.mem_sep.mpr ⟨hAP, hAR⟩⟩)
    obtain ⟨hAWPow, hAWSubT, hAWAnti, hAWMax, hAWWit⟩ := ZFSet.mem_sep.mp hAWMem
    have hAWSubN : AW ⊆ N := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2
      hAWN (hT.2.2.2.2.2 AW ((mem_powersetIn hTM).mp hAWPow).1 hAWSubT hAWAnti)
    let t := apply enumT (zfNat.{u} i)
    have htTδ : t ∈ Tδ := apply_mem_codomain henumSurj.1 (zfNat_mem_omega i)
    obtain ⟨htT, hdt⟩ := ZFSet.mem_sep.mp htTδ
    obtain ⟨x, hxAW, hComp⟩ := hAWMax t htT
    have hxT : x ∈ T := hAWSubT hxAW
    have hxN : x ∈ N := hAWSubN hxAW
    have hdxδ : dom x ∈ δ := by
      obtain ⟨α, hα1, hxF⟩ := hT.1 x hxT
      exact ZFSet.mem_sep.mpr ⟨dom_eq_of_isFunc hxF ▸ hα1, elemSubmodel_dom_mem hm hxN⟩
    have hxt : x ⊆ t := by
      rcases hComp with h | h
      · exact h
      · exfalso
        have hδSub : δ ⊆ dom x := fun γ hγ => by
          obtain ⟨b, hb⟩ := mem_dom.mp (hdt ▸ hγ)
          exact mem_dom.mpr ⟨b, h hb⟩
        exact ZFSet.mem_irrefl (dom x) (hδSub hdxδ)
    have hSwitN : ZFSet.sep (fun q => souslinWitRel M T τ q u (zfNat.{u} i) Fz x) P.P ∈ N := by
      have h := hClosedWit [u, zfNat.{u} i, Fz, x] (.cons ⟨huN, huP⟩
        (.cons ⟨hwSubN (zfNat_mem_omega i), zfNat_mem_omega i⟩
          (.cons ⟨hFzN, hFzFin⟩ (.cons ⟨hxN, hxT⟩ .nil))))
      simpa only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
        List.getElem?_cons_succ, Option.getD_some] using h
    obtain ⟨q, hqN, hqMem⟩ := hm.pick hSwitN (by
      obtain ⟨q₀, hq₀P, hq₀W⟩ := hAWWit x hxAW; exact ⟨q₀, ZFSet.mem_sep.mpr ⟨hq₀P, hq₀W⟩⟩)
    obtain ⟨hqP, hqLe, hqKeep, hqPred⟩ := ZFSet.mem_sep.mp hqMem
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, hqN, hqLe.trans huv⟩, h', hh'B, hqLe, ?_, hrec, ?_⟩
    · intro t' _ hpt' r hrP hrq
      have ht'Eq : t' = t := (apply_eq_of_mem (isFunction_of_isFunc henumSurj.1) hpt').symm
      obtain ⟨w, hwP, hwr, a, haT, hax, hForc⟩ := hqPred r hrP hrq
      have hdaδ : dom a ∈ δ := by
        obtain ⟨α, hα1, haF⟩ := hT.1 a haT
        obtain ⟨γ, hγ1, hxF⟩ := hT.1 x hxT
        have hdaSub : dom a ⊆ dom x := fun ξ hξ => by
          obtain ⟨b, hb⟩ := mem_dom.mp hξ; exact mem_dom.mpr ⟨b, hax hb⟩
        have hOrdA : ZFSet.IsOrdinal (dom a) := dom_eq_of_isFunc haF ▸ isOrdinal_aleph1In.mem hα1
        have hOrdX : ZFSet.IsOrdinal (dom x) := dom_eq_of_isFunc hxF ▸ isOrdinal_aleph1In.mem hγ1
        rcases hOrdA.mem_trichotomous hOrdX with hlt | heq | hgt
        · exact hδOrd.isTransitive _ hdxδ hlt
        · exact heq ▸ hdxδ
        · exact (ZFSet.mem_irrefl (dom x) (hdaSub hgt)).elim
      exact ⟨w, hwP, hwr, a, haT, fun _ hz => ht'Eq ▸ hxt (hax hz), hdaδ, hForc⟩
    · intro ξ _ hMark hξ
      exact hqKeep ξ ((hFzIff ξ).mpr (hf.mem_toFinset.mpr hMark)) hMark.1 hξ
  obtain ⟨s, hsM, hsF, hs0, g, hstep⟩ := exists_sequence_with_state hA_mem hB_mem hvA heB
    (R := TreeIterSchedule.Step M hβ R) (TreeIterSchedule.step_def M hβ hR_def) hTrans
  have hF : ZFSet.IsFunc ZFSet.omega.{u} P.P s := ⟨fun z hz => by
    obtain ⟨i, hi, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.sep_subset hq⟩, hsF.2⟩
  have hDec : ∀ n ∈ ZFSet.omega.{u}, P.Le (apply s (insert n n)) (apply s n) := fun n hn => by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn; exact (hstep i).1
  obtain ⟨qStar, hqStarP, -, hqStarLe⟩ := treeIterFusion M hβ hsM hF hDec
    (TreeIterSchedule.eventual M hβ hF g hstep)
  have hqStarV : P.Le qStar v := hs0 ▸ hqStarLe _ ZFSet.omega_zero
  refine ⟨qStar, hqStarP, hqStarV, δ, hδ1, fun r hrP hrq a haT hForcA => ?_⟩
  by_contra hNotBelow
  obtain ⟨α, hα1, haF⟩ := hT.1 a haT
  have hOrdA : ZFSet.IsOrdinal (dom a) := dom_eq_of_isFunc haF ▸ isOrdinal_aleph1In.mem hα1
  have htTδ : ∃ t ∈ Tδ, t ⊆ a := by
    rcases hOrdA.mem_trichotomous hδOrd with hlt | heq | hgt
    · exact (hNotBelow hlt).elim
    · exact ⟨a, ZFSet.mem_sep.mpr ⟨haT, heq⟩, fun _ h => h⟩
    · let t := ZFSet.sep (fun p => ∃ γ ∈ δ, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) a
      have htT : t ∈ T := hT.2.2.1 a haT δ hgt
      have hdt : dom t = δ := ZFSet.ext fun γ => by
        rw [mem_dom]
        constructor
        · rintro ⟨b, hb⟩
          obtain ⟨_, γ', hγ', _, _, hE⟩ := ZFSet.mem_sep.mp hb
          exact (ZFSet.pair_inj.mp hE).1 ▸ hγ'
        · intro hγ
          have hγa : γ ∈ dom a := hOrdA.isTransitive _ hgt hγ
          obtain ⟨b, hb⟩ := mem_dom.mp hγa
          have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (haF.1 hb)).2
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, γ, hγ, b, hb2, rfl⟩⟩
      exact ⟨t, ZFSet.mem_sep.mpr ⟨htT, hdt⟩, ZFSet.sep_subset⟩
  obtain ⟨t, htMem, hta⟩ := htTδ
  obtain ⟨n, hnW, hnt⟩ := henumSurj.2 t htMem
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hnW
  have hRq := (hstep i).2.1
  have hrNext : P.Le r (apply s (zfNat.{u} (i + 1))) :=
    hrq.trans (hqStarLe _ (zfNat_mem_omega (i + 1)))
  obtain ⟨w, _, hwr, a', ha'T, ha't, hda'δ, hForcA'⟩ := hRq t htMem hnt r hrP hrNext
  have hne : a' ≠ a := fun h => hNotBelow (h ▸ hda'δ)
  exact hAntiV w ((hwr.trans hrq).trans hqStarV) a' ha'T a haT hForcA' (hForcA.mono hwr)
    hne (fun _ hz => hta (ha't hz))

/-- Every normal binary Souslin tree `T ∈ M` remains a normal binary Souslin tree in any generic
extension `M[G]` by the length-`ω₂` countable-support iteration of Sacks forcing
`sacksIterPoset M`. -/
theorem sacksIter_preserves_binarySouslinTree (M : CTM.{u}) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (sacksIterPoset M) hG).carrier T := by
  let P := sacksIterPoset M
  let MG := (M.extend P hG).carrier
  have hMG : TransitiveModel MG := (M.extend P hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_preserves_aleph1 M P (sacksIterPoset_isProper M) hG
  refine ⟨h1Eq.symm ▸ hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, h1Eq.symm ▸ hT.2.2.2.2.1, ?_⟩
  intro A hAMG hAT hAntiA
  obtain ⟨Amax, hAmaxMG, hAmaxT, hAmaxAnti, hAmaxMax, hASubAmax⟩ :=
    extend_antichain_maximal (N := MG) (hSub hTM) (h1Eq.symm ▸ hT.1) hT.2.1 hT.2.2.1
      hAMG hAT hAntiA
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hAmaxMG
  have hMaxForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ s ∈ ρ 0, s ∈ ρ 1) ∧
      (∀ s ∈ ρ 0, ∀ t ∈ ρ 0, s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ t ∈ ρ 1, ∃ a ∈ ρ 0, a ⊆ t ∨ t ⊆ a)) :=
    (PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
          ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))).and
        (PureDelta0.ball 1 (PureDelta0.bex 1
          ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)))))
  obtain ⟨φM, _, hφM⟩ := hMaxForm
  let envM : ℕ → ZFSet.{u} := fun | 0 => τ | _ => check ∅ T
  have hEnvMM : ∀ i, envM i ∈ M.carrier := fun i => by
    cases i with
    | zero => exact hτM
    | succ _ => exact check_mem (empty_mem M.carrier) hTM
  have hEnvMN : ∀ i, IsName P.P (envM i) := fun i => by
    cases i with
    | zero => exact hτName
    | succ _ => exact isName_check P.one_mem_P T
  have hRealM : Realize MG φM (val G ∘ envM) :=
    (hφM MG hMG.trans (val G ∘ envM) (fun i => ⟨_, hEnvMM i, hEnvMN i, rfl⟩)).mpr (by
      have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
      simpa only [Function.comp_apply, envM, val_check h0G, hτVal] using
        ⟨hAmaxT, hAmaxAnti, hAmaxMax⟩)
  obtain ⟨p, hpG, hpM⟩ := (truth_lemma hG φM hEnvMM hEnvMN).mp hRealM
  have hpP : p ∈ P.P := hG.subset hpG
  have hForcMemDef : Definable2 M.carrier (fun w a => ForcesMem P w (check P.one a) τ) := by
    have hCk := definable2_check (M := M.carrier) P.one_mem
    have hFM := definable3_forcesMem P
    refine (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
      (((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτM).reindex
        (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, _, he, h⟩ => he ▸ h,
      fun h => ⟨check P.one (ρ 1), check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  have hBoundedDef : Definable1 M.carrier (fun q =>
      ∃ δ ∈ aleph1In M.carrier, ∀ r ∈ P.P, P.Le r q → ∀ a ∈ T,
        ForcesMem P r (check P.one a) τ → dom a ∈ δ) :=
    (DefinablePred.bex_const M.model.trans aleph1In_mem
      (DefinablePred.ball_const M.model.trans P.P_mem
        ((P.delta0_le 0 2).toDefinable.imp
          (DefinablePred.ball_const M.model.trans hTM
            ((hForcMemDef.reindex (fun | 0 => 1 | _ => 0)).imp
              ((PureDelta0.bex 2 (pureDelta0_dom_eq 1 0)).toDefinablePred.of_iff fun ρ _ => by
                simp only [envCons_zero, envCons_succ]
                exact ⟨fun ⟨γ, hγ, he⟩ => he ▸ hγ, fun h => ⟨dom (ρ 0), h, rfl⟩⟩)))))).of_iff
      fun ρ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hDenseBelow : ∀ v ∈ P.P, P.Le v p →
      ∃ q ∈ P.P, P.Le q v ∧ ∃ δ ∈ aleph1In M.carrier,
        ∀ r ∈ P.P, P.Le r q → ∀ a ∈ T, ForcesMem P r (check P.one a) τ → dom a ∈ δ := by
    intro v hvP hvp
    refine sacksIter_souslin_denseBelow M hTM hT hvP hForcMemDef (fun u huv x hxT => ?_)
      (fun u huv a haT b hbT hFa hFb hne hab => ?_)
    · obtain ⟨H, hH, huH⟩ := exists_generic M P huv.mem_left
      have hpH := hH.upward huH hpP (huv.trans hvp)
      have h0H : (∅ : ZFSet.{u}) ∈ H := hH.one_mem
      have hMH := (hφM (M.extend P hH).carrier (M.extend P hH).model.trans (val H ∘ envM)
        (fun i => ⟨_, hEnvMM i, hEnvMN i, rfl⟩)).mp ((truth_lemma hH φM hEnvMM hEnvMN).mpr
          ⟨p, hpH, hpM⟩)
      simp only [Function.comp_apply, envM, val_check h0H] at hMH
      obtain ⟨a, haτ, hComp⟩ := hMH.2.2 x hxT
      have haT : a ∈ T := hMH.1 a haτ
      obtain ⟨s, hsH, hsF⟩ := (truth_mem hH (check_mem P.one_mem (M.model.trans hTM haT)) hτM
        (isName_check P.one_mem_P a) hτName).mp (by rwa [val_check hH.one_mem])
      obtain ⟨w, hwH, hwu, hws⟩ := hH.directed huH hsH
      exact ⟨w, hwu, a, haT, hComp, hsF.mono hws⟩
    · obtain ⟨H, hH, huH⟩ := exists_generic M P huv.mem_left
      have hpH := hH.upward huH hpP (huv.trans hvp)
      have h0H : (∅ : ZFSet.{u}) ∈ H := hH.one_mem
      have hMH := (hφM (M.extend P hH).carrier (M.extend P hH).model.trans (val H ∘ envM)
        (fun i => ⟨_, hEnvMM i, hEnvMN i, rfl⟩)).mp ((truth_lemma hH φM hEnvMM hEnvMN).mpr
          ⟨p, hpH, hpM⟩)
      simp only [Function.comp_apply, envM, val_check h0H] at hMH
      have haτ : a ∈ val H τ := by
        rw [← val_check hH.one_mem a]
        exact (truth_mem hH (check_mem P.one_mem (M.model.trans hTM haT)) hτM
          (isName_check P.one_mem_P a) hτName).mpr ⟨u, huH, hFa⟩
      have hbτ : b ∈ val H τ := by
        rw [← val_check hH.one_mem b]
        exact (truth_mem hH (check_mem P.one_mem (M.model.trans hTM hbT)) hτM
          (isName_check P.one_mem_P b) hτName).mpr ⟨u, huH, hFb⟩
      exact hMH.2.1 a haτ b hbτ hne hab
  obtain ⟨q, hqG, ⟨δ, hδ1, hqBnd⟩, -⟩ := hG.meets_definable_denseBelow hpG hBoundedDef hDenseBelow
  have hSubBelow : A ⊆ ZFSet.sep (fun t => dom t ∈ δ) T := by
    intro a haA
    have haAmax : a ∈ Amax := hASubAmax haA
    have haT : a ∈ T := hAmaxT haAmax
    obtain ⟨s, hsG, hsF⟩ := (truth_mem hG (check_mem P.one_mem (M.model.trans hTM haT)) hτM
      (isName_check P.one_mem_P a) hτName).mp (by rw [val_check hG.one_mem, hτVal]; exact haAmax)
    obtain ⟨r, hrG, hrq, hrs⟩ := hG.directed hqG hsG
    exact ZFSet.mem_sep.mpr ⟨haT, hqBnd r (hG.subset hrG) hrq a haT (hsF.mono hrs)⟩
  have hBelowM : ZFSet.sep (fun t => dom t ∈ δ) T ∈ M.carrier :=
    sep_mem_of_definable (((PureDelta0.bex 0 (pureDelta0_dom_eq 2 0)).toDefinablePred.spec
      (M.model.trans aleph1In_mem hδ1)).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨γ, hγ, he⟩ => he ▸ hγ, fun h => ⟨dom (ρ 0), h, rfl⟩⟩) hTM
  have hBelowCtbl : IsCountableIn MG (ZFSet.sep (fun t => dom t ∈ δ) T) := by
    obtain ⟨f, hfM, hfInj⟩ := isCountableIn_treeBelow hTM hT hδ1
    exact ⟨f, hSub hfM, hfInj⟩
  exact isCountableIn_of_subset hAMG (hSub hBelowM) hSubBelow hBelowCtbl

end Preservation

end TopologyByExample.Forcing
