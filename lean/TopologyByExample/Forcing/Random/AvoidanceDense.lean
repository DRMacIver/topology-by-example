/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.AvoidanceMeasure
public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.ExhaustionSequence
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Avoiding a null set is dense

Let the code of a null set have a name whose support is disjoint from the block of coordinates of a
random real. The conditions which force the random real to avoid the null set, or which refute that
the name gives a code of a null set, are dense.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `rndPullbackTree e₁ e₂ A` is always downward-closed (a binary tree). -/
theorem rndPullbackTree_isTree (e₁ e₂ A : ZFSet.{u}) :
    rndIsTree (rndPullbackTree e₁ e₂ A) := by
  refine ⟨fun _ h => (ZFSet.mem_sep.mp h).1, fun t ht l hlW hlt => ?_⟩
  obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 t htB l hlW hlt, fun n hn => ?_⟩
  obtain ⟨s, hsA, hDomS, hAg⟩ := htSpec n hn
  exact ⟨s, hsA, hDomS, fun j hj i hi x hx hje hie b hb hjb =>
    hAg j (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).1 i hi x hx hje hie b hb (mem_restrict.mp hjb).1⟩

/-- Pullback of a union of two trees is contained in the union of their pullbacks. -/
private theorem rndPullbackTree_union_subset {e₁ e₂ A B : ZFSet.{u}}
    (hA : rndIsTree A) (hB : rndIsTree B) :
    rndPullbackTree e₁ e₂ (A ∪ B) ⊆ rndPullbackTree e₁ e₂ A ∪ rndPullbackTree e₁ e₂ B := by
  intro t ht
  obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
  by_contra hNot
  rw [ZFSet.mem_union, not_or] at hNot
  have hNoA : ∃ k₁ : ℕ, ¬ ∃ s ∈ A, dom s = zfNat.{u} k₁ ∧
      ∀ j ∈ dom t, ∀ i ∈ zfNat.{u} k₁, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s := by
    by_contra hAll; push Not at hAll
    exact hNot.1 (ZFSet.mem_sep.mpr ⟨htB, fun n hn => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hAll k⟩)
  have hNoB : ∃ k₂ : ℕ, ¬ ∃ s ∈ B, dom s = zfNat.{u} k₂ ∧
      ∀ j ∈ dom t, ∀ i ∈ zfNat.{u} k₂, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s := by
    by_contra hAll; push Not at hAll
    exact hNot.2 (ZFSet.mem_sep.mpr ⟨htB, fun n hn => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hAll k⟩)
  obtain ⟨k₁, hk₁⟩ := hNoA
  obtain ⟨k₂, hk₂⟩ := hNoB
  obtain ⟨s, hsAB, hDomS, hAg⟩ := htSpec (zfNat (max k₁ k₂)) (zfNat_mem_omega _)
  rcases ZFSet.mem_union.mp hsAB with hsA | hsB
  · have hSub1 : zfNat.{u} k₁ ⊆ dom s := hDomS ▸ zfNat_subset_of_le (le_max_left k₁ k₂)
    refine hk₁ ⟨restrict s (zfNat.{u} k₁), hA.2 s hsA (zfNat k₁) (zfNat_mem_omega k₁) hSub1,
      ?_, fun j hj i hi x hx hje hie b hb hjb =>
        mem_restrict.mpr ⟨hAg j hj i (zfNat_subset_of_le (le_max_left k₁ k₂) hi) x hx hje hie b hb
          hjb,
          i, hi, b, rfl⟩⟩
    rw [dom_restrict]; ext x; rw [ZFSet.mem_inter]; exact ⟨fun h => h.2, fun h => ⟨hSub1 h, h⟩⟩
  · have hSub2 : zfNat.{u} k₂ ⊆ dom s := hDomS ▸ zfNat_subset_of_le (le_max_right k₁ k₂)
    refine hk₂ ⟨restrict s (zfNat.{u} k₂), hB.2 s hsB (zfNat k₂) (zfNat_mem_omega k₂) hSub2,
      ?_, fun j hj i hi x hx hje hie b hb hjb =>
        mem_restrict.mpr ⟨hAg j hj i (zfNat_subset_of_le (le_max_right k₁ k₂) hi) x hx hje hie b
          hb hjb,
          i, hi, b, rfl⟩⟩
    rw [dom_restrict]; ext x; rw [ZFSet.mem_inter]; exact ⟨fun h => h.2, fun h => ⟨hSub2 h, h⟩⟩

/-- Pullback of a finite union of trees is contained in the finite union of their pullbacks. -/
private theorem rndPullbackTree_finUnion_subset {e₁ e₂ : ZFSet.{u}} :
    ∀ {m : ℕ} {f : Fin m → ZFSet.{u}}, (∀ i, rndIsTree (f i)) →
      rndPullbackTree e₁ e₂ (rndFinUnion f) ⊆
        rndFinUnion (fun i => rndPullbackTree e₁ e₂ (f i)) := by
  intro m; induction m with
  | zero =>
    intro f _ t ht
    obtain ⟨_, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨s, hs, _, _⟩ := htSpec (zfNat 0) (zfNat_mem_omega 0)
    exact (ZFSet.notMem_empty s hs).elim
  | succ m ih =>
    intro f hf t ht
    have hU : rndFinUnion f = rndFinUnion (fun i : Fin m => f i.castSucc) ∪ f (Fin.last m) := by
      ext s; simp only [mem_rndFinUnion, ZFSet.mem_union]
      exact ⟨fun ⟨i, hi⟩ => i.lastCases (motive := fun i => s ∈ f i → _)
          (fun h => Or.inr h) (fun j h => Or.inl ⟨j, h⟩) hi,
        fun h => h.elim (fun ⟨j, hj⟩ => ⟨j.castSucc, hj⟩) (fun hl => ⟨Fin.last m, hl⟩)⟩
    rw [hU] at ht
    rcases ZFSet.mem_union.mp (rndPullbackTree_union_subset
        (rndFinUnion_isTree fun j => hf j.castSucc) (hf (Fin.last m)) ht) with hInit | hLast
    · obtain ⟨j, hj⟩ := mem_rndFinUnion.mp (ih (fun j => hf j.castSucc) hInit)
      exact mem_rndFinUnion.mpr ⟨j.castSucc, hj⟩
    · exact mem_rndFinUnion.mpr ⟨Fin.last m, hLast⟩

/-- Build a common enumeration `e : ω ↪ κ` in `M` covering `ran e₀ ∪ ran e_I ∪ J_α`, together with
an injective coordinate map `idxOf : ℕ → ℕ` locating `J_α` inside `e`. -/
private theorem rnd_avoid_nullCode_common_enum {κ π α e₀ e_I : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M)
    (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he₀F : e₀ ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he₀Inj : IsInjection ZFSet.omega.{u} κ e₀) (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧ ran e_I ⊆ ran e ∧
      ∃ idxOf : ℕ → ℕ, Function.Injective idxOf ∧
        ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  let Jα := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ZFSet.pair pa x ∈ π) κ
  have hJαM : Jα ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
      (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, α, π]
      (by simp [hW, TransitiveModel.prod_mem hκM hW, hαM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hJαCnt : IsCountableIn M Jα := by
    let sur := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ Jα, pr = ZFSet.pair n x ∧
        ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧ ZFSet.pair pa x ∈ π)
      (ZFSet.prod ZFSet.omega.{u} Jα)
    have hSurM : sur ∈ M := by
      have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, Jα, ZFSet.prod κ ZFSet.omega.{u}, α, π]
        (by simp [hW, hJαM, TransitiveModel.prod_mem hκM hW, hαM, hπM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hJαM)
    refine isCountableIn_of_hasSurjectionIn hJαM hW ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩,
        fun x hx => ?_⟩ isCountableIn_omega
    · have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, hn⟩
      have hxπ := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      have hxJ : apply π (ZFSet.pair α n) ∈ Jα := ZFSet.mem_sep.mpr
        ⟨apply_mem_codomain hπInj.1 hpa, n, hn, _, hpa, rfl, hxπ⟩
      refine ⟨apply π (ZFSet.pair α n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hxJ⟩,
        n, hn, _, hxJ, rfl, _, hpa, rfl, hxπ⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, _, _, rfl, hπ'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (isFunction_of_isFunc hπInj.1).2 _ _ _ hπ' hxπ
    · obtain ⟨_, n, hn, pa, hpa, rfl, hπx⟩ := ZFSet.mem_sep.mp hx
      exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩, n, hn, x, hx, rfl,
        _, hpa, rfl, hπx⟩⟩
  have hRanCnt : ∀ f ∈ M, IsInjection ZFSet.omega.{u} κ f → IsCountableIn M (ran f) :=
    fun f hfM hfInj => isCountableIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM,
      ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, hfInj.1.2⟩,
      fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
        ⟨i, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
  let U := (ran e₀ ∪ ran e_I) ∪ Jα
  have hUM : U ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem (ran_mem he₀M) (ran_mem he_IM)) hJαM
  have hUκ : U ⊆ κ := fun x hx => (ZFSet.mem_union.mp hx).elim
    (fun h => (ZFSet.mem_union.mp h).elim
      (fun h0 => let ⟨_, hix⟩ := mem_ran.mp h0; (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2)
      (fun hI => let ⟨_, hix⟩ := mem_ran.mp hI; (ZFSet.pair_mem_prod.mp (he_IInj.1.1 hix)).2))
    (fun hJ => ZFSet.sep_subset hJ)
  obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (hCov₀ hx))))) hUκ
    (isCountableIn_union (TransitiveModel.union_mem (ran_mem he₀M) (ran_mem he_IM)) hJαM
      (isCountableIn_union (ran_mem he₀M) (ran_mem he_IM)
        (hRanCnt e₀ he₀M he₀Inj) (hRanCnt e_I he_IM he_IInj)) hJαCnt)
  have hRan0 : ran e₀ ⊆ ran e :=
    hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl h)))
  have hRanI : ran e_I ⊆ ran e :=
    hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr h)))
  have hJαSub : Jα ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
  have hIdxEx : ∀ r : ℕ, ∃ l : ℕ, apply e (zfNat.{u} l) = apply π (ZFSet.pair α (zfNat.{u} r)) := by
    intro r
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r⟩
    have hxπ := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    have hxRan : apply π (ZFSet.pair α (zfNat.{u} r)) ∈ ran e := hJαSub (ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hπInj.1 hpa, zfNat r, zfNat_mem_omega r, _, hpa, rfl, hxπ⟩)
    obtain ⟨lW, hlx⟩ := mem_ran.mp hxRan
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hlx)).1
    exact ⟨l, apply_eq_of_mem (isFunction_of_isFunc heInj.1) hlx⟩
  let idxOf (r : ℕ) : ℕ := Classical.choose (hIdxEx r)
  have hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)) :=
    fun r => Classical.choose_spec (hIdxEx r)
  have hIdxInjAll : Function.Injective idxOf := fun r₁ r₂ hEq => by
    have h1 : apply π (ZFSet.pair α (zfNat.{u} r₁)) =
        apply π (ZFSet.pair α (zfNat.{u} r₂)) := by
      rw [← hIdxSpec r₁, hEq, hIdxSpec r₂]
    have h2 := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₂⟩) h1
    exact zfNat_injective (ZFSet.pair_inj.mp h2).2
  exact ⟨e, heF, heInj, hRan0, hRanI, idxOf, hIdxInjAll, hIdxSpec⟩

/-- If a tree `Q` lies in the union of the trees `G m i` for each `m`, then the condition `(e, Q)`
satisfies `rndNullAvoidB1`. Here `G m i` is the part of the pullback of `R m i` on which the first
`m` bits along `J_α` form a sequence that `(e_I, R m i)` puts into the tree with index `k`. -/
private theorem rnd_avoid_nullCode_b1_step {κ π α e_I e Φ Q : ZFSet.{u}} {k : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (_hακ : α ∈ κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (idxOf : ℕ → ℕ)
    (hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)))
    (jSeq : ℕ → ℕ) (RSeq : (m : ℕ) → Fin (jSeq m) → ZFSet.{u})
    (hRPr : ∀ m i, rndIsPrunedTree (RSeq m i))
    (hRP : ∀ m i, ZFSet.pair e_I (RSeq m i) ∈ (randomPoset M κ hκM hωκ).P)
    (hQSubG : ∀ m : ℕ, Q ⊆ rndFinUnion fun i : Fin (jSeq m) =>
      rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (fun r : Fin m => idxOf r.val)
        (open Classical in Finset.univ.filter fun v =>
          ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
            (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (RSeq m i)) u)) :
    rndNullAvoidB1 M κ hκM hωκ π α Φ (ZFSet.pair e Q) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
  let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (RSeq m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (jSeq m) =>
      rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
  refine ⟨zfNat k, zfNat_mem_omega k, fun s hsB w hwP hwLe hwFSeq => ?_⟩
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hsF
  obtain ⟨e_w, he_wF, T_w, hT_wP, rfl, he_wInj, _, hPrw, hPosw⟩ :=
    (mem_randomPoset_P hκM hωκ).mp hwP
  obtain ⟨_, _, hRanEw, hTwSub⟩ := (randomPoset_le_iff hκM hωκ).mp hwLe
  let Piece (i : Fin (jSeq n)) : ZFSet.{u} :=
    T_w ∩ rndPullbackTree e e_w (rndPullbackTree e_I e (RSeq n i) ∩ rndCylTree (idx n) (Pat n i))
  have hPieceTree : ∀ i : Fin (jSeq n), rndIsTree (Piece i) :=
    fun i => rndIsTree_inter hPrw.1 (rndPullbackTree_isTree _ _ _)
  have hTwCov : T_w ⊆ rndFinUnion Piece := fun t ht => by
    have htGn : t ∈ rndPullbackTree e e_w (G n) := rndPullbackTree_mono (hQSubG n) (hTwSub ht)
    obtain ⟨i, hi⟩ := mem_rndFinUnion.mp (rndPullbackTree_finUnion_subset
      (fun i => rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr n i)).1
        (rndCylTree_isTree _ _)) htGn)
    exact mem_rndFinUnion.mpr ⟨i, ZFSet.mem_inter.mpr ⟨ht, hi⟩⟩
  have hExPos : ∃ i : Fin (jSeq n), 0 < rndMeas (Piece i) := by
    by_contra hAll; push Not at hAll
    have hLe0 : rndMeas T_w ≤ 0 := calc
      rndMeas T_w ≤ rndMeas (rndFinUnion Piece) := rndMeas_mono hTwCov
      _ ≤ ∑ i : Fin (jSeq n), rndMeas (Piece i) := rndMeas_rndFinUnion_le hPieceTree
      _ ≤ ∑ _ : Fin (jSeq n), (0 : ℝ) := Finset.sum_le_sum fun i _ => hAll i
      _ = 0 := by simp
    linarith
  obtain ⟨i, hiPos⟩ := hExPos
  have hIdxWEx : ∀ r : Fin n, ∃ l : ℕ,
      apply e_w (zfNat.{u} l) = apply π (ZFSet.pair α (zfNat.{u} r.val)) := fun r => by
    have hxRan : apply π (ZFSet.pair α (zfNat.{u} r.val)) ∈ ran e_w :=
      hRanEw (hIdxSpec r.val ▸ mem_ran.mpr ⟨zfNat (idxOf r.val),
        pair_apply_mem (isFunction_of_isFunc heInj.1)
          ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)⟩)
    obtain ⟨lW, hlx⟩ := mem_ran.mp hxRan
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he_wInj.1.1 hlx)).1
    exact ⟨l, apply_eq_of_mem (isFunction_of_isFunc he_wInj.1) hlx⟩
  let idxW (r : Fin n) : ℕ := Classical.choose (hIdxWEx r)
  have hIdxWSpec : ∀ r : Fin n,
      apply e_w (zfNat.{u} (idxW r)) = apply π (ZFSet.pair α (zfNat.{u} r.val)) :=
    fun r => Classical.choose_spec (hIdxWEx r)
  let Lw : ℕ := Finset.univ.sup (fun r : Fin n => idxW r + 1)
  let Le_ : ℕ := Finset.univ.sup (fun r : Fin n => idx n r + 1)
  have hPrPiece : rndIsPrunedTree (rndPrune (Piece i)) :=
    rndPrune_isPrunedTree_of_pos (hPieceTree i) hiPos
  have hExNode : ∀ L : ℕ, ∃ t ∈ rndPrune (Piece i), dom t = zfNat.{u} L := by
    intro L; induction L with
    | zero =>
      refine ⟨∅, hPrPiece.2.1, ?_⟩
      ext x; simp only [mem_dom, zfNat, ZFSet.notMem_empty, exists_false]
    | succ L ih =>
      obtain ⟨t, ht, hDomT⟩ := ih
      obtain ⟨b, _, hExt⟩ := hPrPiece.2.2 t ht
      refine ⟨insert (ZFSet.pair (dom t) b) t, hExt, ?_⟩
      ext x; rw [mem_dom]; change _ ↔ x ∈ insert (zfNat.{u} L) (zfNat.{u} L)
      rw [ZFSet.mem_insert_iff, ← hDomT, mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hyt
        · exact Or.inl (ZFSet.pair_inj.mp hEq).1
        · exact Or.inr ⟨y, hyt⟩
      · rintro (rfl | ⟨y, hyt⟩)
        · exact ⟨b, ZFSet.mem_insert _ _⟩
        · exact ⟨y, ZFSet.mem_insert_of_mem _ hyt⟩
  obtain ⟨t, htPr, hDomT⟩ := hExNode Lw
  obtain ⟨htTw, htPull⟩ := ZFSet.mem_inter.mp (ZFSet.sep_subset htPr)
  obtain ⟨s, hsBoth, hDomS, hAg⟩ := (ZFSet.mem_sep.mp htPull).2 (zfNat Le_) (zfNat_mem_omega Le_)
  obtain ⟨_, hsCyl⟩ := ZFSet.mem_inter.mp hsBoth
  have hDomAllS : ∀ r : Fin n, zfNat.{u} (idx n r) ∈ dom s := fun r =>
    hDomS.symm ▸ zfNat_mem_iff.mpr (Nat.lt_of_succ_le
      (Finset.le_sup (f := fun r : Fin n => idx n r + 1) (Finset.mem_univ r)))
  obtain ⟨wp, hwpPat, hwpS⟩ := (ZFSet.mem_sep.mp hsCyl).2 hDomAllS
  have hvEq : v = wp := by
    funext r
    have hLtW : idxW r < Lw := Nat.lt_of_succ_le
      (Finset.le_sup (f := fun r : Fin n => idxW r + 1) (Finset.mem_univ r))
    have hInDomT : zfNat.{u} (idxW r) ∈ dom t := hDomT.symm ▸ zfNat_mem_iff.mpr hLtW
    obtain ⟨b, hbT⟩ := mem_dom.mp hInDomT
    obtain ⟨_, _, htF⟩ := mem_finSeqs.mp (hPrw.1.1 htTw)
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hbT)).2
    obtain ⟨e_w', _, T_w', _, hPairW, hFAll⟩ := hwFSeq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPairW
    have hMemV : ZFSet.pair (zfNat.{u} r.val) (if v r then zfNat.{u} 1 else zfNat.{u} 0) ∈
        rndOfFinBool.{u} v := (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨r, rfl, rfl⟩
    have hDomV : zfNat.{u} r.val ∈ dom (rndOfFinBool.{u} v) :=
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr r.isLt
    have hBv2 : (if v r then zfNat.{u} 1 else zfNat.{u} 0) ∈ zfNat.{u} 2 := by
      cases v r <;> simp [zfNat_mem_iff]
    obtain ⟨iw, hiwW, pa, _, rfl, x, _, hπx, hiwx, hForb0, hForb1⟩ :=
      hFAll (zfNat r.val) hDomV _ hBv2 hMemV
    have hxEq : apply π (ZFSet.pair α (zfNat.{u} r.val)) = x :=
      apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
    have hiwEq : iw = zfNat.{u} (idxW r) :=
      he_wInj.apply_inj hiwW (zfNat_mem_omega _)
        ((apply_eq_of_mem (isFunction_of_isFunc he_wInj.1) hiwx).trans
          (hxEq.symm.trans (hIdxWSpec r).symm))
    subst hiwEq
    have hbEqV : b = if v r then zfNat.{u} 1 else zfNat.{u} 0 := by
      rcases mem_zfNat_two.mp hb2 with rfl | rfl
      · cases hvr : v r
        · rfl
        · exfalso; simp only [hvr, ↓reduceIte] at hForb0; exact hForb0 trivial t htTw hbT
      · cases hvr : v r
        · exfalso; simp only [hvr, Bool.false_eq_true, ↓reduceIte] at hForb1
          exact hForb1 trivial t htTw hbT
        · rfl
    have hxEqE : apply e (zfNat.{u} (idxOf r.val)) = x := (hIdxSpec r.val).trans hxEq
    have hxRanE : x ∈ ran e := hxEqE ▸ mem_ran.mpr ⟨zfNat (idxOf r.val),
      pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)⟩
    have hieE : ZFSet.pair (zfNat.{u} (idx n r)) x ∈ e :=
      hxEqE ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)
    have hbS := hAg (zfNat (idxW r)) hInDomT (zfNat (idx n r))
      (hDomS ▸ hDomAllS r) x hxRanE hiwx hieE b hb2 hbT
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (ZFSet.sep_subset hsCyl)
    have hEqWp := (isFunction_of_isFunc hsF).2 _ b _ hbS (hwpS r)
    rw [hbEqV] at hEqWp
    cases hvr : v r <;> cases hwp : wp r <;>
      simp only [hvr, hwp, Bool.false_eq_true, ↓reduceIte] at hEqWp ⊢
    · exact (zfNat_injective.ne (by decide) hEqWp).elim
    · exact (zfNat_injective.ne (by decide) hEqWp).elim
  subst hvEq
  obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hwpPat).2
  have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)⟩
  have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
  have hPieceSub : Piece i ⊆ T_w ∩ rndPullbackTree e_I e_w (RSeq n i) := fun q hq => by
    obtain ⟨hq1, hq2⟩ := ZFSet.mem_inter.mp hq
    refine ZFSet.mem_inter.mpr ⟨hq1, rndPullbackTree_trans he_IInj heInj hRanI (fun _ h => h)
      (rndPullbackTree_mono (fun _ h => (ZFSet.mem_inter.mp h).1) hq2)⟩
  have hPosInter : 0 < rndMeas (rndPullbackTree e_w e_w T_w ∩ rndPullbackTree e_I e_w (RSeq n i))
    := by
    rw [rndPullbackTree_self he_wInj hPrw]
    exact lt_of_lt_of_le hiPos (rndMeas_mono hPieceSub)
  obtain ⟨r, hrP, hrW, hrR⟩ := (randomPoset_compat_iff hκM hωκ hwP (hRP n i)
    he_wF he_wInj (fun _ h => h) (fun _ h => hRanEw (hRanI h))).mpr hPosInter
  exact ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
    r, hrP, hrW, poset.le_trans hrR huLe⟩

/-- Construct the infinite intersection tree `Q₀ = S₀ ∩ ⋂_m G m` inside `M`. -/
private theorem rnd_avoid_nullCode_Q0_mem_and_char {κ π α e_I e Φ FFun S₀ : ZFSet.{u}} {k : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IM : e_I ∈ M) (heM : e ∈ M) (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hFFunM : FFun ∈ M)
    (hFFunFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (randomPoset M κ hκM hωκ).P) FFun)
    (hS₀M : S₀ ∈ M) (hS₀Pr : rndIsPrunedTree S₀)
    (idxOf : ℕ → ℕ)
    (hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)))
    (jSeq : ℕ → ℕ) (RSeq : (m : ℕ) → Fin (jSeq m) → ZFSet.{u})
    (hRSeqM : ∀ m i, RSeq m i ∈ M ∧ rndIsPrunedTree (RSeq m i))
    (hRSeqIff : ∀ m p, p ∈ apply FFun (zfNat.{u} m) ↔
      ∃ i : Fin (jSeq m), p = ZFSet.pair e_I (RSeq m i)) :
    let poset := randomPoset M κ hκM hωκ
    let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
    let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (jSeq m) =>
        rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
    ∃ Q₀ ∈ M, ∀ s, s ∈ Q₀ ↔ s ∈ S₀ ∧ ∀ m : ℕ, s ∈ G m := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let PowP := TransitiveModel.powersetIn M poset.P
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Q₀ := ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, ∀ Fn ∈ PowP, ZFSet.pair n Fn ∈ FFun →
      ∃ p ∈ Fn, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
        (∀ l ∈ ZFSet.omega.{u}, ∃ t ∈ R, dom t = l ∧
          ∀ j ∈ dom s, ∀ i ∈ l, ∀ x ∈ ran e_I,
            ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ e_I →
            ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ t) ∧
        ((∀ r ∈ n, ∃ i ∈ dom s, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α r ∧
            ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e) →
          ∃ t ∈ rndBinSeqs.{u}, dom t = n ∧
            (∃ A ∈ ran Φ, ∃ kt ∈ Dom, kt = ZFSet.pair (zfNat.{u} k) t ∧ ZFSet.pair kt A ∈ Φ ∧
              ∃ u ∈ A, poset.Le p u) ∧
            ∀ r ∈ n, ∀ i ∈ dom s, ∀ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α r →
              ∀ x ∈ κ, ZFSet.pair pa x ∈ π → ZFSet.pair i x ∈ e →
                ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ s → ZFSet.pair r b ∈ t)) S₀
  have hQ₀M : Q₀ ∈ M := by
    let shPull : ℕ → ℕ := fun i => match i with
      | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 9 | 4 => 10 | _ => 11
    let covCond := PureDelta0.ball 3 (PureDelta0.bex_dom 5 (PureDelta0.bex 14
      ((PureDelta0.isPair 16 2 0).and (PureDelta0.bex 17
        ((PureDelta0.pair_mem 1 0 19).and (PureDelta0.pair_mem 2 0 14))))))
    let hasLeT := PureDelta0.bex_ran 18 (PureDelta0.bex 20 ((PureDelta0.isPair 22 2 0).and
      ((PureDelta0.pair_mem 0 1 20).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 24)))))
    let matchT := PureDelta0.ball 4 (PureDelta0.ball_dom 6 (PureDelta0.ball 15
      ((PureDelta0.isPair 17 2 0).imp (PureDelta0.ball 18 ((PureDelta0.pair_mem 1 0 20).imp
        ((PureDelta0.pair_mem 2 0 15).imp (PureDelta0.ball 16
          ((PureDelta0.pair_mem 3 0 10).imp (PureDelta0.pair_mem 4 0 5)))))))))
    have hRaw := PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 0 (PureDelta0.bex 7 ((PureDelta0.isPair 9 0 1).and
        ((rnd_pureDelta0_memPullback.reindex shPull).and
         (covCond.imp (PureDelta0.bex 16 ((rnd_pureDelta0_domEq 0 4).and
           (hasLeT.and matchT))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, PowP, FFun, TSet, e_I, e, zfNat.{u} 2, ZFSet.prod κ ZFSet.omega.{u},
        α, κ, π, rndBinSeqs.{u}, Φ, Dom, zfNat.{u} k, poset.le]
      (by simp [hW, hPowPM, hFFunM, hTSetM, he_IM, heM, h2M, TransitiveModel.prod_mem hκM hW,
        hαM, hκM, hπM, hB, hΦM, hDomM, TransitiveModel.trans hW (zfNat_mem_omega k), poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, Function.comp_apply,
        shPull, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hS₀M
  refine ⟨Q₀, hQ₀M, fun s => ?_⟩
  rw [ZFSet.mem_sep]
  refine and_congr_right fun hsS₀ => ⟨fun hAll m => ?_, fun hAll n hn Fn _ hFn => ?_⟩
  · have hPair := pair_apply_mem (isFunction_of_isFunc hFFunFunc)
      ((dom_eq_of_isFunc hFFunFunc).symm ▸ zfNat_mem_omega m)
    obtain ⟨p, hpFn, R, _, hpEq, hsPull, hCyl⟩ :=
      hAll (zfNat m) (zfNat_mem_omega m) _ (apply_mem_codomain hFFunFunc (zfNat_mem_omega m)) hPair
    obtain ⟨i, hiEq⟩ := (hRSeqIff m p).mp hpFn
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hpEq)
    refine mem_rndFinUnion.mpr ⟨i, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hS₀Pr.1.1 hsS₀, hsPull⟩,
      ZFSet.mem_sep.mpr ⟨hS₀Pr.1.1 hsS₀, fun hDomAll => ?_⟩⟩⟩
    have hCov : ∀ r ∈ zfNat.{u} m, ∃ i_s ∈ dom s, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
        pa = ZFSet.pair α r ∧ ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i_s x ∈ e := by
      intro r hr
      obtain ⟨rv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hr)
      have hrv : rv < m := zfNat_mem_iff.mp hr
      have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega rv⟩
      have hπx := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      have hex := (hIdxSpec rv).symm ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega (idxOf rv))
      exact ⟨zfNat (idxOf rv), hDomAll ⟨rv, hrv⟩, _, hpa, rfl, _, apply_mem_codomain hπInj.1 hpa,
        hπx, hex⟩
    obtain ⟨t, htB, hDomT, ⟨A, _, kt, _, hktEq, hktA, u, huA, huLe⟩, hMatch⟩ := hCyl hCov
    obtain ⟨w, rfl⟩ := exists_rndOfFinBool
      ((mem_rndLevel (zfNat_mem_omega m)).mp (ZFSet.mem_sep.mpr ⟨htB, hDomT⟩))
    have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} w)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hktEq ▸ hktA)).symm
    have hwPat : w ∈ (open Classical in Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u) := by
      classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u, hAEq ▸ huA, hiEq ▸ huLe⟩
    refine ⟨w, hwPat, fun r => ?_⟩
    obtain ⟨b, hbS⟩ := mem_dom.mp (hDomAll r)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hS₀Pr.1.1 hsS₀)
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hbS)).2
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r.val⟩
    have hπx := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    have hex := (hIdxSpec r.val).symm ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega (idxOf r.val))
    have hInW := hMatch (zfNat r.val) (zfNat_mem_iff.mpr r.isLt) (zfNat (idxOf r.val))
      (hDomAll r) _ hpa rfl _ (apply_mem_codomain hπInj.1 hpa) hπx hex b hb2 hbS
    obtain ⟨r', hr', hbEq⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hInW
    have hEqR : r = r' := Fin.ext (zfNat_injective hr')
    subst hEqR; rw [hbEq] at hbS
    cases hwr : w r <;> simp only [hwr, Bool.false_eq_true, ↓reduceIte] at hbS ⊢
    · exact hbS
    · exact hbS
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    have hFnEq : Fn = apply FFun (zfNat.{u} m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunFunc) hFn).symm
    subst hFnEq
    obtain ⟨i, hi⟩ := mem_rndFinUnion.mp (hAll m)
    obtain ⟨hsPull, hsCyl⟩ := ZFSet.mem_inter.mp hi
    refine ⟨ZFSet.pair e_I (RSeq m i), (hRSeqIff m _).mpr ⟨i, rfl⟩, RSeq m i,
      (TransitiveModel.mem_powersetIn hB).mpr ⟨(hRSeqM m i).1, (hRSeqM m i).2.1.1⟩,
      rfl, (ZFSet.mem_sep.mp hsPull).2, fun hCov => ?_⟩
    have hDomAll : ∀ r : Fin m, zfNat.{u} (idxOf r.val) ∈ dom s := fun r => by
      obtain ⟨i_s, hi_s, pa, _, rfl, x, _, hπx, hi_sx⟩ :=
        hCov (zfNat r.val) (zfNat_mem_iff.mpr r.isLt)
      have hxEq : apply π (ZFSet.pair α (zfNat.{u} r.val)) = x :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
      have hiEq : i_s = zfNat.{u} (idxOf r.val) :=
        heInj.apply_inj (ZFSet.pair_mem_prod.mp (heInj.1.1 hi_sx)).1 (zfNat_mem_omega _)
          ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hi_sx).trans
            (hxEq.symm.trans (hIdxSpec r.val).symm))
      exact hiEq ▸ hi_s
    obtain ⟨w, hwPat, hwS⟩ := (ZFSet.mem_sep.mp hsCyl).2 hDomAll
    obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hwPat).2
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} w) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel w)⟩
    have hPairΦ :=
      pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    refine ⟨rndOfFinBool.{u} w, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel w),
      dom_eq_of_isFunc (rndOfFinBool_isFunc w),
      ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ, huLe⟩,
      fun r hr i_s hi_s pa _ hpaEq x _ hπx hi_sx b _ hsb => ?_⟩
    subst hpaEq
    obtain ⟨rv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hr)
    have hrv : rv < m := zfNat_mem_iff.mp hr
    have hxEq := apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
    have hiEq : i_s = zfNat.{u} (idxOf rv) :=
      heInj.apply_inj (ZFSet.pair_mem_prod.mp (heInj.1.1 hi_sx)).1 (zfNat_mem_omega _)
        ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hi_sx).trans
          (hxEq.symm.trans (hIdxSpec rv).symm))
    subst hiEq
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hS₀Pr.1.1 hsS₀)
    have hEqb := (isFunction_of_isFunc hsF).2 _ b _ hsb (hwS ⟨rv, hrv⟩)
    rw [hEqb]
    refine (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨⟨rv, hrv⟩, rfl, ?_⟩
    cases w ⟨rv, hrv⟩ <;> rfl

/-- If `Φ` is supported on `ran e_I` and `J_α = {π(α, n) | n ∈ ω}` is disjoint from `ran e_I`, then
the set of conditions which satisfy `rndNullAvoidB1` or `rndNullAvoidB2` is dense. -/
theorem rnd_avoid_nullCode_dense {κ π α e_I Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    (randomPoset M κ hκM hωκ).IsDense
      (ZFSet.sep (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q ∨
        rndNullAvoidB2 M κ hκM hωκ Φ q) (randomPoset M κ hκM hωκ).P) := by
  let poset := randomPoset M κ hκM hωκ
  intro p₀ hp₀
  by_cases hB2 : ∃ q ∈ poset.P, poset.Le q p₀ ∧ rndNullAvoidB2 M κ hκM hωκ Φ q
  · obtain ⟨q, hqP, hqLe, hqB2⟩ := hB2
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hqB2⟩, hqLe⟩
  · push Not at hB2
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
    have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
    have hαM : α ∈ M := TransitiveModel.trans hκM hακ
    let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let PowP := TransitiveModel.powersetIn M poset.P
    have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
    have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
    have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
    obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hp₀
    have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
    have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
    have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
    obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
    -- Choose `k, m₀ : ℕ` so `1 / (k + 1) < rndMeas T₀ / 4` and `1 / (4 * m₀) < rndMeas T₀ / 4`.
    obtain ⟨k, hkGt⟩ := exists_nat_gt (4 / rndMeas T₀)
    have hkSmall : (1 : ℝ) / ((k : ℝ) + 1) < rndMeas T₀ / 4 := by
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      have := (div_lt_iff₀ hPos₀).mp hkGt; linarith
    obtain ⟨m₀, hm₀Gt⟩ := exists_nat_gt (1 / rndMeas T₀)
    have hm₀Pos : 0 < m₀ := by
      by_contra h0; push Not at h0
      have hm0 : m₀ = 0 := Nat.eq_zero_of_le_zero h0
      rw [hm0] at hm₀Gt; simp only [Nat.cast_zero] at hm₀Gt
      have : (0 : ℝ) < 1 / rndMeas T₀ := by positivity
      linarith
    have hmSmall : (1 : ℝ) / (4 * (m₀ : ℝ)) < rndMeas T₀ / 4 := by
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      have := (div_lt_iff₀ hPos₀).mp hm₀Gt; linarith
    -- Build common support `e : ω ↪ κ` covering `ran e₀ ∪ ran e_I ∪ J_α`.
    obtain ⟨e, heF, heInj, hRan0, hRanI, idxOf, hIdxInjAll, hIdxSpec⟩ :=
      rnd_avoid_nullCode_common_enum hκM hπM hπInj hακ he₀F he₀Inj hCov₀ he_IF he_IInj
    have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
    -- Build `FFun : ω → PowP` inside `M` via `rnd_build_exhaustion_fun`.
    obtain ⟨FFun, hFFunM, hFFunFunc, hFFunSpec⟩ :=
      rnd_build_exhaustion_fun (k := k) (m₀ := m₀) hκM hωκ hm₀Pos he_IF he_IInj hCovI hΦFuns hΦSupp
    let S₀ := rndPullbackTree e₀ e T₀
    have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
    have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
    -- Unpack `FFun` into concrete `j m`, `R m`, `Pat m`, `G m` and build `Q₀ ⊆ S₀` inside `M`.
    let jSeq (m : ℕ) : ℕ := Classical.choose (hFFunSpec m).2.2
    let RSeq (m : ℕ) : Fin (jSeq m) → ZFSet.{u} :=
      Classical.choose (Classical.choose_spec (hFFunSpec m).2.2)
    have hRSeqSpec : ∀ m,
        (∀ i, RSeq m i ∈ M ∧ rndIsPrunedTree (RSeq m i)) ∧
        (∀ a b, a ≠ b → RSeq m a ≠ RSeq m b) ∧
        (∀ p, p ∈ apply FFun (zfNat.{u} m) ↔ ∃ i : Fin (jSeq m), p = ZFSet.pair e_I (RSeq m i)) ∧
        (∀ i, ∀ s ∈ rndLevel (zfNat.{u} m),
          (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Le (ZFSet.pair e_I (RSeq m i)) u) ∨
          (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
            ¬ poset.Compat (ZFSet.pair e_I (RSeq m i)) u)) ∧
        1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (RSeq m)) :=
      fun m => Classical.choose_spec (Classical.choose_spec (hFFunSpec m).2.2)
    let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
    let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (jSeq m) =>
        rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
    obtain ⟨Q₀, hQ₀M, hQ₀Char⟩ := rnd_avoid_nullCode_Q0_mem_and_char (k := k) hκM hωκ hπM hπInj
      hακ he_IM heM heInj hΦFuns hFFunM hFFunFunc hS₀M hS₀Pr idxOf hIdxSpec jSeq RSeq
      (fun m i => (hRSeqSpec m).1 i) (fun m => (hRSeqSpec m).2.2.1)
    -- `Q₀` is a tree of measure `≥ rndMeas T₀ / 2 > 0`.
    have hQ₀Tree : rndIsTree Q₀ :=
      ⟨fun s h => hS₀Pr.1.1 ((hQ₀Char s).mp h).1, fun s hs l hl hsub => by
        obtain ⟨hsS₀, hAll⟩ := (hQ₀Char s).mp hs
        exact (hQ₀Char _).mpr ⟨hS₀Pr.1.2 s hsS₀ l hl hsub, fun m =>
          (rndFinUnion_isTree fun i => rndIsTree_inter
            (rndPullbackTree_isPrunedTree he_IInj heInj (hRSeqSpec m |>.1 i |>.2)).1
            (rndCylTree_isTree _ _)).2 s (hAll m) l hl hsub⟩⟩
    have hQ₀Meas : rndMeas T₀ / 2 ≤ rndMeas Q₀ := rndMeas_iInter_ge hQ₀Char
      (rnd_avoid_nullCode_level_meas hκM hωκ hm₀Pos hp₀ he_IF he_IInj hCovI heF heInj hRan0 hRanI
        hΦFuns hB2 hkSmall hmSmall idx (fun _ _ _ h => Fin.ext (hIdxInjAll h))
        (fun _ r => (hIdxSpec r.val).symm ▸ hDisj (zfNat r.val) (zfNat_mem_omega r.val))
        (fun _ _ _ _ => rfl) jSeq RSeq (fun m i => (hRSeqSpec m).1 i |>.1)
        (fun m i => (hRSeqSpec m).1 i |>.2)
        (fun m i => by
          obtain ⟨_, _, _, _, hEq, _, _, _, hP⟩ := (mem_randomPoset_P hκM hωκ).mp
            ((hFFunSpec m).1 ((hRSeqSpec m).2.2.1 _ |>.mpr ⟨i, rfl⟩))
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP)
        (fun m a b hab => by
          apply le_antisymm _ (rndMeas_nonneg _)
          by_contra hPos; push Not at hPos
          have hpA := (hRSeqSpec m).2.2.1 _ |>.mpr ⟨a, rfl⟩
          have hpB := (hRSeqSpec m).2.2.1 _ |>.mpr ⟨b, rfl⟩
          have hComp := (randomPoset_compat_iff hκM hωκ ((hFFunSpec m).1 hpA) ((hFFunSpec m).1 hpB)
            he_IF he_IInj (fun _ h => h) (fun _ h => h)).mpr (by
              rwa [rndPullbackTree_self he_IInj (hRSeqSpec m |>.1 a |>.2),
                rndPullbackTree_self he_IInj (hRSeqSpec m |>.1 b |>.2)])
          exact (hFFunSpec m).2.1.2 _ hpA _ hpB (fun h =>
            (hRSeqSpec m).2.1 a b hab (ZFSet.pair_inj.mp h).2)
            hComp)
        (fun m => (hRSeqSpec m).2.2.2.1) (fun m => (hRSeqSpec m).2.2.2.2))
    let Q := rndPrune Q₀
    have hQPos0 : 0 < rndMeas Q₀ := by linarith
    have hQM : Q ∈ M := rndPrune_mem hQ₀M
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hQ₀Tree hQPos0
    have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hQ₀Tree).symm ▸ hQPos0
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heF, Q, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩, rfl,
       heInj, fun x hx => hRan0 (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0, fun s hs =>
        ((hQ₀Char s).mp (ZFSet.sep_subset hs)).1⟩
    -- Prove `(e, Q)` satisfies `rndNullAvoidB1` with witness `zfNat k`.
    exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, Or.inl (rnd_avoid_nullCode_b1_step hκM hωκ hπInj
      hακ he_IInj heInj hRanI hΦFuns idxOf hIdxSpec jSeq RSeq (fun m i => (hRSeqSpec m).1 i |>.2)
      (fun m i => (hFFunSpec m).1 ((hRSeqSpec m).2.2.1 _ |>.mpr ⟨i, rfl⟩))
      (fun m s hs => ((hQ₀Char s).mp (ZFSet.sep_subset hs)).2 m))⟩, hQLe⟩

end NullCodeAvoidance

end TopologyByExample.Forcing
