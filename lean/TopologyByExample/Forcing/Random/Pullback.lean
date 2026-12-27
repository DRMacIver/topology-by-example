/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Changing the support of a tree

A tree on countably many coordinates gives a tree on any larger countable set of coordinates, with
the same measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Pullback of a pruned binary tree `T₁` along two support injections `e₁, e₂ : ω ↪ κ` with
`ran e₁ ⊆ ran e₂`. -/
def rndPullbackTree (e₁ e₂ T₁ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
    ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
      ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) rndBinSeqs.{u}

theorem rndPullbackTree_mem {e₁ e₂ T₁ : ZFSet.{u}}
    (he₁M : e₁ ∈ M) (he₂M : e₂ ∈ M) (hT₁M : T₁ ∈ M) :
    rndPullbackTree e₁ e₂ T₁ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ∃ s ∈ ρ 2, ((∀ i ∈ n, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ n)) ∧
        ∀ j ∈ dom (ρ 0), ∀ i ∈ n, ∀ x ∈ ran (ρ 3),
          ZFSet.pair j x ∈ ρ 4 → ZFSet.pair i x ∈ ρ 3 →
          ∀ b ∈ ρ 5, ZFSet.pair j b ∈ ρ 0 → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 1 (PureDelta0.bex 3
      (((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))).and
       (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 7
         ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 8).imp
           (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 0 6).imp
             (PureDelta0.pair_mem 2 0 4))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, T₁, e₁, e₂, zfNat.{u} 2] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine forall_congr' fun n => imp_congr_right fun _ => exists_congr fun s =>
    and_congr_right fun _ => and_congr ?_ Iff.rfl
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
    fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- Extending a node `s` in a pruned binary tree `T` by `d` steps to height `dom s + d`. -/
theorem rnd_pruned_extend {T : ZFSet.{u}} (hT : rndIsPrunedTree T) :
    ∀ (d : ℕ) {n : ℕ} {s : ZFSet.{u}}, s ∈ T → dom s = zfNat.{u} n →
      ∃ s' ∈ T, dom s' = zfNat.{u} (n + d) ∧ s ⊆ s' := by
  intro d; induction d with
  | zero => intro n s hs hdom; exact ⟨s, hs, hdom, fun _ h => h⟩
  | succ d ih =>
    intro n s hs hdom
    obtain ⟨s₁, hs₁T, hdom₁, hss₁⟩ := ih hs hdom
    obtain ⟨b, hb2, hIns⟩ := hT.2.2 s₁ hs₁T
    obtain ⟨m, _, hs₁F⟩ := mem_finSeqs.mp (hT.1.1 hs₁T)
    have hEqM : m = zfNat.{u} (n + d) := (dom_eq_of_isFunc hs₁F).symm.trans hdom₁
    subst hEqM
    refine ⟨insert (ZFSet.pair (dom s₁) b) s₁, hIns, ?_,
      fun z hz => ZFSet.mem_insert_of_mem _ (hss₁ hz)⟩
    rw [hdom₁]
    change dom (insert (ZFSet.pair (zfNat.{u} (n + d)) b) s₁) =
      insert (zfNat.{u} (n + d)) (zfNat.{u} (n + d))
    ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
    · rintro ⟨y, hp | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp hp).1
      · exact Or.inr (ZFSet.pair_mem_prod.mp (hs₁F.1 h)).1
    · rintro (rfl | hx)
      · exact ⟨b, Or.inl rfl⟩
      · obtain ⟨y, hxy, _⟩ := hs₁F.2 x hx; exact ⟨y, Or.inr hxy⟩

theorem rndPullbackTree_isPrunedTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndIsPrunedTree (rndPullbackTree e₁ e₂ T₁) := by
  have hTree : rndIsTree (rndPullbackTree e₁ e₂ T₁) := by
    refine ⟨ZFSet.sep_subset, fun t ht m hmW hmt => ?_⟩
    obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    have hDomT := dom_eq_of_isFunc htF
    have hResB : restrict t m ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨m, hmW,
      ⟨fun pr hpr => let ⟨h1, x, hx, y, hE⟩ := mem_restrict.mp hpr
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (htF.1 (hE ▸ h1))).2⟩,
       fun x hx => let ⟨y, hxy, hu⟩ := htF.2 x (hDomT ▸ hmt hx)
        ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩⟩
    refine ZFSet.mem_sep.mpr ⟨hResB, fun n hnW => ?_⟩
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := htSpec n hnW
    refine ⟨s, hsT₁, hDomS, fun j hj i hi x hx hjx hix b hb hjb =>
      hAgree j (hmt (by
        obtain ⟨y, hjy⟩ := mem_dom.mp hj
        exact (mem_restrict.mp hjy).2.choose_spec.1 |> fun _ => by
          obtain ⟨_, x', hx', _, hp⟩ := mem_restrict.mp hjy
          exact (ZFSet.pair_inj.mp hp).1 ▸ hx'))
        i hi x hx hjx hix b hb (mem_restrict.mp hjb).1⟩
  refine ⟨hTree, ?_, fun t ht => ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun n hnW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hDom0 : dom (∅ : ZFSet.{u}) = zfNat.{u} 0 := by
      ext x; simp only [mem_dom, ZFSet.notMem_empty, exists_false, false_iff]
      exact ZFSet.notMem_empty x
    obtain ⟨s, hsT₁, hDomS, _⟩ := rnd_pruned_extend hT₁ nv hT₁.2.1 hDom0
    exact ⟨s, hsT₁, by simpa only [zero_add] using hDomS, fun j hj => by
      obtain ⟨y, hy⟩ := mem_dom.mp hj
      exact (ZFSet.notMem_empty _ hy).elim⟩
  · obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmtW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    -- Find `n₀ : ℕ` large enough that `{ e₂(j) | j ≤ m } ∩ ran e₁ ⊆ { e₁(i) | i < n₀ }`.
    have hCover : ∃ n₀ : ℕ, ∀ j : Fin (m + 1), ∀ i ∈ ZFSet.omega.{u},
        apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n₀ := by
      let idxOf (j : Fin (m + 1)) : ℕ := open Classical in
        if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
      have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
      have hch : Classical.choose hex = iv := zfNat_injective
        (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
      have hidx : idxOf j = iv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact zfNat_mem_iff.mpr (by omega)
    obtain ⟨n₀, hn₀⟩ := hCover
    obtain ⟨s₀, hs₀T₁, hDomS₀, hAg₀⟩ := htSpec (zfNat n₀) (zfNat_mem_omega n₀)
    obtain ⟨_, _, hs₀F⟩ := mem_finSeqs.mp (hT₁.1.1 hs₀T₁)
    have hs₀Func : ZFSet.IsFunc (zfNat.{u} n₀) (zfNat.{u} 2) s₀ :=
      (dom_eq_of_isFunc hs₀F ▸ hDomS₀) ▸ hs₀F
    -- Choose the bit `b ∈ 2` for coordinate `e₂(m)` matching `s₀` if `e₂(m) ∈ ran e₁`.
    have hBit : ∃ b ∈ zfNat.{u} 2, ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair (zfNat.{u} m) x ∈ e₂ → ZFSet.pair i x ∈ e₁ → ZFSet.pair i b ∈ s₀ := by
      by_cases hex : ∃ i ∈ zfNat.{u} n₀, apply e₁ i = apply e₂ (zfNat.{u} m)
      · obtain ⟨i₀, hi₀, hi₀Eq⟩ := hex
        obtain ⟨b, hi₀b, _⟩ := hs₀Func.2 i₀ hi₀
        refine ⟨b, (ZFSet.pair_mem_prod.mp (hs₀Func.1 hi₀b)).2, fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        have hiEq : i = i₀ := he₁.apply_inj
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi)
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi₀)
          (hx1.trans (hx2.symm.trans hi₀Eq.symm))
        exact hiEq ▸ hi₀b
      · refine ⟨∅, by change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega),
          fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        exact (hex ⟨i, hi, hx1.trans hx2.symm⟩).elim
    obtain ⟨b, hb2, hbSpec⟩ := hBit
    let t' := insert (ZFSet.pair (dom t) b) t
    have ht'F : ZFSet.IsFunc (zfNat.{u} (m + 1)) (zfNat.{u} 2) t' := by
      refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨hDomT ▸ ZFSet.mem_insert _ _, hb2⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · refine ⟨b, hDomT ▸ ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hp | h
          · exact (ZFSet.pair_inj.mp hp).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (htF.1 h)).1).elim
        · obtain ⟨y, hxy, hu⟩ := htF.2 x hxm
          refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | h
          · exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp hp).1.trans hDomT) ▸ hxm)).elim
          · exact hu y' h
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat (m + 1),
      zfNat_mem_omega (m + 1), ht'F⟩, fun nW hnW => ?_⟩⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hAgreeS₀ : ∀ j ∈ dom t', ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ t' → ZFSet.pair i c ∈ s₀ := by
      intro j hj i hi x hx hjx hix c hc hjc
      rcases ZFSet.mem_insert_iff.mp hjc with hp | hjcOld
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hbSpec i hi x hx (hDomT ▸ hjx) hix
      · exact hAg₀ j (mem_dom.mpr ⟨c, hjcOld⟩) i hi x hx hjx hix c hc hjcOld
    by_cases hle : nv ≤ n₀
    · refine ⟨restrict s₀ (zfNat.{u} nv), hT₁.1.2 s₀ hs₀T₁ (zfNat nv) (zfNat_mem_omega nv)
        (hDomS₀ ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)), ?_,
        fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          have hx0 : x ∈ zfNat.{u} n₀ := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hx)
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hle)
          obtain ⟨y, hxy, _⟩ := hs₀Func.2 x hx0
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hi0 : i ∈ zfNat.{u} n₀ := by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hle)
        exact mem_restrict.mpr ⟨hAgreeS₀ j hj i hi0 x hx hjx hix c hc hjc, i, hi, c, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hs₀s'⟩ := rnd_pruned_extend hT₁ (nv - n₀) hs₀T₁ hDomS₀
      have hEqNv : n₀ + (nv - n₀) = nv := by omega
      rw [hEqNv] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      have hjM1 : j ∈ zfNat.{u} (m + 1) := dom_eq_of_isFunc ht'F ▸ hj
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hjM1)
      have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi
      have hEqApp : apply e₂ (zfNat.{u} jv) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hi0 : i ∈ zfNat.{u} n₀ := hn₀ ⟨jv, zfNat_mem_iff.mp hjM1⟩ i hiW hEqApp
      exact hs₀s' (hAgreeS₀ (zfNat jv) hj i hi0 x hx hjx hix c hc hjc)

/-- Upper bound of pullback measure: `rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁`. -/
theorem rndMeas_rndPullbackTree_le {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : T₁ ⊆ rndBinSeqs) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁ := by
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun n => ?_
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRanSub (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  let φ : Fin n → Fin m := fun i => Classical.choose (hm i)
  have hφSpec : ∀ i : Fin n, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} (φ i).val) :=
    fun i => Classical.choose_spec (hm i)
  have hφInj : Function.Injective φ := fun i₁ i₂ hEq => Fin.ext (zfNat_injective (he₁.apply_inj
    (zfNat_mem_omega _) (zfNat_mem_omega _)
    ((hφSpec i₁).trans (by rw [hEq]; exact (hφSpec i₂).symm))))
  let R : Finset (Fin m) := Finset.univ.image φ
  have hRCard : R.card = n := by
    rw [Finset.card_image_of_injective _ hφInj, Finset.card_fin]
  let C : Finset (Fin m) := Finset.univ \ R
  have hCCard : C.card = m - n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_fin, hRCard]
  have hnLeM : n ≤ m := by
    have := Fintype.card_le_of_injective φ hφInj
    simpa only [Fintype.card_fin] using this
  let split : (Fin m → Bool) → (Fin n → Bool) × ({ j : Fin m // j ∈ C } → Bool) :=
    fun w => (fun i => w (φ i), fun j => w j.val)
  have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
    funext j
    by_cases hj : j ∈ R
    · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
      exact congrFun (Prod.mk.inj hEq).1 i
    · exact congrFun (Prod.mk.inj hEq).2 ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, hj⟩⟩
  have hSub : (rndLevelSet S m).image split ⊆
      rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool)) := by
    intro p hp
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp (mem_rndLevelSet.mp hw)
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := hwSpec (zfNat n) (zfNat_mem_omega n)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT₁ hsT₁)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s :=
      (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hsEq : s = rndOfFinBool.{u} (fun i => w (φ i)) := by
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool hsFunc
      congr 1; funext i
      let x := apply e₁ (zfNat.{u} i.val)
      have hix : ZFSet.pair (zfNat.{u} i.val) x ∈ e₁ :=
        pair_apply_mem (isFunction_of_isFunc he₁.1)
          ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega _)
      have hjx : ZFSet.pair (zfNat.{u} (φ i).val) x ∈ e₂ := by
        have h := pair_apply_mem (isFunction_of_isFunc he₂.1)
          ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega (φ i).val)
        rw [← hφSpec i] at h; exact h
      have hjb : ZFSet.pair (zfNat.{u} (φ i).val) (if w (φ i) then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ i, rfl, rfl⟩
      have hb2 : (if w (φ i) then zfNat.{u} 1 else ∅) ∈ zfNat.{u} 2 := by
        split_ifs
        · exact zfNat_mem_iff.mpr (by omega)
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
      have hInU := hAgree (zfNat (φ i).val)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ i).isLt)
        (zfNat i.val) (zfNat_mem_iff.mpr i.isLt) x (mem_ran.mpr ⟨_, hix⟩) hjx hix _ hb2 hjb
      obtain ⟨i', hi'Eq, hbEq⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hInU
      have hii : i = i' := Fin.ext (zfNat_injective hi'Eq)
      subst hii
      cases h1 : u i <;> cases h2 : w (φ i)
      · rfl
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · rfl
    exact hsEq ▸ hsT₁
  have hCard : (rndLevelSet S m).card ≤ (rndLevelSet T₁ n).card * 2 ^ (m - n) := by
    calc (rndLevelSet S m).card
        = ((rndLevelSet S m).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet T₁ n).card * 2 ^ (m - n) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach, Fintype.card_bool,
          Finset.prod_const, Finset.card_attach, hCCard]
  refine le_trans (rndMeas_le_density S m) ?_
  unfold rndDensity
  have hPow : (2 : ℝ) ^ m = (2 : ℝ) ^ n * (2 : ℝ) ^ (m - n) := by
    rw [← pow_add, Nat.add_sub_of_le hnLeM]
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  have hReal : ((rndLevelSet S m).card : ℝ) ≤
      ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ (m - n)) := by exact_mod_cast hCard
  nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]

/-- Lower bound of pullback measure: `rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁)`. -/
private theorem rndMeas_rndPullbackTree_ge {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁) := by
  classical
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun m => ?_
  have hCov : ∃ n : ℕ, ∀ j : Fin m, ∀ i ∈ ZFSet.omega.{u},
      apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n := by
    let idxOf (j : Fin m) : ℕ :=
      if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
    obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
    have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
    have hch : Classical.choose hex = iv := zfNat_injective
      (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
    have hidx : idxOf j = iv + 1 := by simp only [idxOf, hex, ↓reduceDIte, hch]
    exact zfNat_mem_iff.mpr (by omega)
  obtain ⟨n, hn⟩ := hCov
  let Shared : Finset (Fin m) :=
    Finset.univ.filter
      (fun j => ∃ i : Fin n, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i.val))
  let Free : Finset (Fin m) := Finset.univ \ Shared
  let matchIdx (j : Fin m) (hj : j ∈ Shared) : Fin n :=
    Classical.choose (Finset.mem_filter.mp hj).2
  have hMatchSpec : ∀ j (hj : j ∈ Shared),
      apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} (matchIdx j hj).val) :=
    fun j hj => Classical.choose_spec (Finset.mem_filter.mp hj).2
  let S_img : Finset (Fin n) := Shared.attach.image (fun j => matchIdx j.val j.property)
  let Free1 : Finset (Fin n) := Finset.univ \ S_img
  have hMatchInj : Function.Injective
      (fun j : { j : Fin m // j ∈ Shared } => matchIdx j.val j.property) := fun j₁ j₂ hEq => by
    dsimp only at hEq
    exact Subtype.ext (Fin.ext (zfNat_injective (he₂.apply_inj
      (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec j₁.val j₁.property).trans
        (by rw [hEq]; exact (hMatchSpec j₂.val j₂.property).symm)))))
  have hSimgCard : S_img.card = Shared.card := by
    rw [Finset.card_image_of_injective _ hMatchInj, Finset.card_attach]
  have hFreeCard : Free.card + Shared.card = m := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ Shared)
    simpa only [Free, Finset.card_fin] using this
  have hFree1Card : Free1.card + Shared.card = n := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S_img)
    simpa only [Free1, hSimgCard, Finset.card_fin] using this
  let comb : (Fin n → Bool) × ({ j : Fin m // j ∈ Free } → Bool) →
      (Fin m → Bool) × ({ i : Fin n // i ∈ Free1 } → Bool) := fun ⟨u, c⟩ =>
    (fun j =>
      if h : j ∈ Shared then u (matchIdx j h)
      else c ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, h⟩⟩,
     fun i => u i.val)
  have hCombInj : Function.Injective comb := fun ⟨u₁, c₁⟩ ⟨u₂, c₂⟩ hEq => by
    obtain ⟨hW, hF1⟩ := Prod.mk.inj hEq
    have huEq : u₁ = u₂ := by
      funext i
      by_cases hi : i ∈ S_img
      · obtain ⟨⟨j, hj⟩, _, rfl⟩ := Finset.mem_image.mp hi
        have hMj := congrFun hW j
        simpa only [hj, ↓reduceDIte] using hMj
      · exact congrFun hF1 ⟨i, Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hi⟩⟩
    have hcEq : c₁ = c₂ := by
      funext ⟨j, hj⟩
      have hjNot : j ∉ Shared := (Finset.mem_sdiff.mp hj).2
      have hMj := congrFun hW j
      simpa only [hjNot, ↓reduceDIte] using hMj
    exact Prod.ext huEq hcEq
  have hSub :
      (rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb ⊆
      rndLevelSet S m ×ˢ (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool)) := by
    intro p hp
    obtain ⟨⟨u, c⟩, huc, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨huT₁, _⟩ := Finset.mem_product.mp huc
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    let w : Fin m → Bool := (comb (u, c)).1
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, rndOfFinBool_isFunc w⟩,
      fun kW hkW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    have huInT₁ := mem_rndLevelSet.mp huT₁
    have hDomU : dom (rndOfFinBool.{u} u) = zfNat.{u} n := dom_eq_of_isFunc (rndOfFinBool_isFunc u)
    have hAgU : ∀ j ∈ dom (rndOfFinBool.{u} w), ∀ i ∈ zfNat.{u} n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w →
          ZFSet.pair i b ∈ rndOfFinBool.{u} u := by
      intro j _ i hi x _ hjx hix b _ hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ (zfNat.{u} iv) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hjSh : jf ∈ Shared := Finset.mem_filter.mpr ⟨Finset.mem_univ jf, ⟨iv, hiv⟩, hEqApp⟩
      have hmiEq : matchIdx jf hjSh = ⟨iv, hiv⟩ := Fin.ext (zfNat_injective (he₁.apply_inj
        (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec jf hjSh).symm.trans hEqApp)))
      have hwVal : w jf = u ⟨iv, hiv⟩ := by simp only [w, comb, hjSh, ↓reduceDIte, hmiEq]
      rw [hwVal]; exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    by_cases hkn : k ≤ n
    · refine ⟨restrict (rndOfFinBool.{u} u) (zfNat.{u} k),
        hT₁.1.2 _ huInT₁ (zfNat k) (zfNat_mem_omega k) (hDomU ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hkn)),
        by rw [rndOfFinBool_restrict hkn u]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      have hiN : i ∈ zfNat.{u} n := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hkn)
      exact mem_restrict.mpr ⟨hAgU j hj i hiN x hx hjx hix b hb hjb, i, hi, b, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hus'⟩ := rnd_pruned_extend hT₁ (k - n) huInT₁ hDomU
      have hEqK : n + (k - n) = k := by omega
      rw [hEqK] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      obtain ⟨jf, rfl, _⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hiN : i ∈ zfNat.{u} n := hn jf i
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi) hEqApp
      exact hus' (hAgU (zfNat jf.val) hj i hiN x hx hjx hix b hb hjb)
  have hCard : (rndLevelSet T₁ n).card * 2 ^ Free.card ≤
      (rndLevelSet S m).card * 2 ^ Free1.card := by
    calc (rndLevelSet T₁ n).card * 2 ^ Free.card
        = (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).card := by simp only [
                Finset.card_product, Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach,
                Fintype.card_bool, Finset.prod_const, Finset.card_attach]
      _ = ((rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb).card :=
          (Finset.card_image_of_injective _ hCombInj).symm
      _ ≤ (rndLevelSet S m ×ˢ
            (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet S m).card * 2 ^ Free1.card := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach, Fintype.card_bool,
          Finset.prod_const, Finset.card_attach]
  refine le_trans (rndMeas_le_density T₁ n) ?_
  unfold rndDensity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hPowEq : (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card = (2 : ℝ) ^ n * (2 : ℝ) ^ Free.card := by
    rw [← pow_add, ← pow_add]; congr 1; omega
  have hReal : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card := by exact_mod_cast hCard
  have hMul : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by
    calc ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card
        = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card) := by ring
      _ = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ n * (2 : ℝ) ^ Free.card) := by rw [hPowEq]
      _ = (((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card) * (2 : ℝ) ^ n := by ring
      _ ≤ (((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card) * (2 : ℝ) ^ n := by
          nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
      _ = ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by ring
  exact le_of_mul_le_mul_right hMul (by positivity)

/-- If `ran e₁ ⊆ ran e₂` and `T₁` is a pruned binary tree, then `rndMeas (rndPullbackTree e₁ e₂
T₁) = rndMeas T₁`. -/
theorem rndMeas_rndPullbackTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : rndIsPrunedTree T₁) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) = rndMeas T₁ :=
  le_antisymm (rndMeas_rndPullbackTree_le he₁ he₂ hRanSub hT₁.1.1)
    (rndMeas_rndPullbackTree_ge he₁ he₂ hT₁)

/-- Pullback along the same support is the identity on pruned binary trees. -/
theorem rndPullbackTree_self {κ e T : ZFSet.{u}}
    (he : IsInjection ZFSet.omega.{u} κ e) (hT : rndIsPrunedTree T) :
    rndPullbackTree e e T = T := by
  ext t
  simp only [rndPullbackTree, ZFSet.mem_sep]
  constructor
  · rintro ⟨htBin, hSpec⟩
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp htBin
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    obtain ⟨s, hsT, hDomS, hAg⟩ := hSpec (zfNat m) (zfNat_mem_omega m)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT.1.1 hsT)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} m) (zfNat.{u} 2) s := (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hEq : t = s := by
      ext pr
      constructor
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        exact hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b hb hpr
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hpr)
        obtain ⟨b', hib', _⟩ := htF.2 i hi
        have hb'2 := (ZFSet.pair_mem_prod.mp (htF.1 hib')).2
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        have hInS := hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b' hb'2 hib'
        have hbb : b' = b := by
          obtain ⟨y, _, hyu⟩ := hsFunc.2 i hi
          exact (hyu b' hInS).trans (hyu b hpr).symm
        exact hbb ▸ hib'
    exact hEq ▸ hsT
  · intro htT
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hT.1.1 htT)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    refine ⟨hT.1.1 htT, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    by_cases hnm : n ≤ m
    · have hSubDom : zfNat.{u} n ⊆ dom t := by
        rw [hDomT]; intro z hz
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hnm)
      refine ⟨restrict t (zfNat.{u} n), hT.1.2 t htT (zfNat n) (zfNat_mem_omega n) hSubDom, ?_,
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          obtain ⟨y, hxy, _⟩ := htF.2 x (hDomT ▸ hSubDom hx)
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
        have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
        have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
        have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
        exact mem_restrict.mpr ⟨hjeqi ▸ hjb, i, hi, b, rfl⟩
    · obtain ⟨s, hsT, hDomS, hts⟩ := rnd_pruned_extend hT (n - m) htT hDomT
      have hEqN : m + (n - m) = n := by omega
      rw [hEqN] at hDomS
      refine ⟨s, hsT, hDomS, fun j _ i _ x _ hjx hix b _ hjb => ?_⟩
      have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
      have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
      have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
      have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
      exact hts (hjeqi ▸ hjb)

/-- Monotonicity of `rndPullbackTree` in the tree argument. -/
theorem rndPullbackTree_mono {e₁ e₂ T₁ T₂ : ZFSet.{u}} (hSub : T₁ ⊆ T₂) :
    rndPullbackTree e₁ e₂ T₁ ⊆ rndPullbackTree e₁ e₂ T₂ := by
  intro t ht
  obtain ⟨htBin, hSpec⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.mpr ⟨htBin, fun n hn => ?_⟩
  obtain ⟨s, hsT₁, hDom, hAg⟩ := hSpec n hn
  exact ⟨s, hSub hsT₁, hDom, hAg⟩

/-- Transitivity of pullback inclusion across three supports `ran e₁ ⊆ ran e₂ ⊆ ran e₃`. -/
theorem rndPullbackTree_trans {κ e₁ e₂ e₃ T₁ T₂ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRan12 : ran e₁ ⊆ ran e₂) (hSub : T₂ ⊆ rndPullbackTree e₁ e₂ T₁) :
    rndPullbackTree e₂ e₃ T₂ ⊆ rndPullbackTree e₁ e₃ T₁ := by
  intro u hu
  obtain ⟨huBin, huSpec⟩ := ZFSet.mem_sep.mp hu
  refine ZFSet.mem_sep.mpr ⟨huBin, fun nW hnW => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRan12 (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  obtain ⟨t, htT₂, hDomT, hAgUT⟩ := huSpec (zfNat m) (zfNat_mem_omega m)
  obtain ⟨_, htSpec⟩ := ZFSet.mem_sep.mp (hSub htT₂)
  obtain ⟨s, hsT₁, hDomS, hAgTS⟩ := htSpec (zfNat n) (zfNat_mem_omega n)
  refine ⟨s, hsT₁, hDomS, fun l hl i hi x hx hlx hix b hb hlb => ?_⟩
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
  have hiv : iv < n := zfNat_mem_iff.mp hi
  obtain ⟨jf, hjfEq⟩ := hm ⟨iv, hiv⟩
  have hxEq : x = apply e₂ (zfNat.{u} jf.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm.trans hjfEq
  have hjx : ZFSet.pair (zfNat.{u} jf.val) x ∈ e₂ := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc he₂.1)
      ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega jf.val)
  have hjb : ZFSet.pair (zfNat.{u} jf.val) b ∈ t :=
    hAgUT l hl (zfNat jf.val) (zfNat_mem_iff.mpr jf.isLt) x (mem_ran.mpr ⟨_, hjx⟩) hlx hjx b hb hlb
  exact hAgTS (zfNat jf.val) (hDomT ▸ zfNat_mem_iff.mpr jf.isLt) (zfNat iv) hi x hx hjx hix b hb hjb

end RandomForcingTrees

end TopologyByExample.Forcing
