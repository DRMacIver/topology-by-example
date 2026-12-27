/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Rothberger's decomposition

Cantor space is the union of a null set and a meagre set. The translates of these sets show that a
Sierpiński set gives `cov(ℳ) = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `CHIn M` implies `MeagreCoveringEqAleph1In M`. -/
theorem chIn_implies_meagreCoveringEqAleph1In (hCH : CHIn M) : MeagreCoveringEqAleph1In M :=
  dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (chIn_implies_dominatingNumberEqAleph1In hCH)

/-! ### Bitwise-XOR Rothberger Decomposition (`Sierpiński → cov(ℳ) = ℵ₁`) -/

/-- `PureDelta0` predicate for `ρ y = insert (insert (ρ x) (ρ x)) (insert (ρ x) (ρ x))`. -/
theorem pureDelta0_isAddTwo (x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ z ∈ ρ y, z = insert (ρ x) (ρ x) ∧ ρ y = insert z z) :=
  PureDelta0.bex y ((PureDelta0.isSucc (x + 1) 0).and (PureDelta0.isSucc 0 (y + 1)))

/-- `s` disagrees with `y` at coordinate `a` (both `0/1`-valued). -/
def bitsDifferAt (s y a : ZFSet.{u}) : Prop :=
  (ZFSet.pair a (zfNat.{u} 1) ∈ s ∧ ZFSet.pair a ∅ ∈ y) ∨
  (ZFSet.pair a ∅ ∈ s ∧ ZFSet.pair a (zfNat.{u} 1) ∈ y)

/-- Bitwise-XOR Rothberger tree `xorRothTree π y k`: finite binary sequences `s ∈ 2^{<ω}` such
that for every `m ≥ k`, whenever the entire `(m + 2)`-element block `{π(m, j) | j < m + 2}` lies
in `dom s`, `s` differs from `y` at some coordinate in that block. -/
def xorRothTree (π y k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s =>
    ∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
      (∀ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
      ∃ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧ bitsDifferAt s y a)
    rndBinSeqs.{u}

/-- `PureDelta0` core predicate for `s ∈ xorRothTree π y k` (assuming `s ∈ rndBinSeqs`).
Env indices: `0=s, 1=ω, 2=k, 3=π, 4=1, 5=∅, 6=y`. -/
theorem pureDelta0_xorRothCore :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ m ∈ ρ 1, ρ 2 ⊆ m →
        ∀ m2 ∈ ρ 1, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
          (∀ j ∈ m2, ∃ a ∈ dom (ρ 0), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3) →
          ∃ j ∈ m2, ∃ a ∈ dom (ρ 0), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3 ∧
            ((ZFSet.pair a (ρ 4) ∈ ρ 0 ∧ ZFSet.pair a (ρ 5) ∈ ρ 6) ∨
             (ZFSet.pair a (ρ 5) ∈ ρ 0 ∧ ZFSet.pair a (ρ 4) ∈ ρ 6))) :=
  PureDelta0.ball 1 ((PureDelta0.subset 3 0).imp
    (PureDelta0.ball 2 ((pureDelta0_isAddTwo 1 0).imp
      ((PureDelta0.ball 0 (PureDelta0.bex_dom 3 (rnd_pureDelta0_pairPairMem 3 1 0 7))).imp
        (PureDelta0.bex 0 (PureDelta0.bex_dom 3 ((rnd_pureDelta0_pairPairMem 3 1 0 7).and
          (((PureDelta0.pair_mem 0 8 4).and (PureDelta0.pair_mem 0 9 10)).or
           ((PureDelta0.pair_mem 0 9 4).and (PureDelta0.pair_mem 0 8 10))))))))))

theorem xorRothCore_iff {s k π y : ZFSet.{u}} :
    (∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
      ∀ m2 ∈ ZFSet.omega.{u}, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
        (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
        ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧
          ((ZFSet.pair a (zfNat.{u} 1) ∈ s ∧ ZFSet.pair a ∅ ∈ y) ∨
           (ZFSet.pair a ∅ ∈ s ∧ ZFSet.pair a (zfNat.{u} 1) ∈ y))) ↔
    (∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
      (∀ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
      ∃ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧ bitsDifferAt s y a) := by
  refine forall_congr' fun m => imp_congr_right fun hmW => imp_congr_right fun _ => ?_
  constructor
  · intro h hAll
    have hm2W := ZFSet.omega_succ (ZFSet.omega_succ hmW)
    exact h _ hm2W ⟨insert m m, ZFSet.mem_insert _ _, rfl, rfl⟩ hAll
  · intro h m2 _ ⟨z, _, hz, hm2⟩ hAll
    subst hz; subst hm2
    exact h hAll

private theorem xorRothTree_mem {π y k : ZFSet.{u}}
    (hπM : π ∈ M) (hyM : y ∈ M) (hkW : k ∈ ZFSet.omega.{u}) :
    xorRothTree π y k ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hkM : k ∈ M := TransitiveModel.trans hW hkW
  have hD1 := pureDelta0_xorRothCore.toDefinable1 (M := M)
    [ZFSet.omega.{u}, k, π, zfNat.{u} 1, ∅, y] (by simp [hW, hkM, hπM, h1M, h0M, hyM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact xorRothCore_iff

private theorem xorRothTree_isPrunedTree {π y k : ZFSet.{u}}
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    rndIsPrunedTree (xorRothTree π y k) := by
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨⟨ZFSet.sep_subset, fun s hs m hmW hSub => ?_⟩, ?_, fun s hs => ?_⟩
  · have hsB := (ZFSet.mem_sep.mp hs).1
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsB
    have hdomS : dom s = n := dom_eq_of_isFunc hsF
    have hResB : restrict s m ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr ⟨m, hmW, fun pr hpr => ?_, fun i hi => ?_⟩
      · obtain ⟨hprs, a, ha, b, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hsF.1 hprs)).2⟩
      · obtain ⟨b, hib, huniq⟩ := hsF.2 i (hdomS ▸ hSub hi)
        exact ⟨b, mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩,
          fun b' hb' => huniq b' (mem_restrict.mp hb').1⟩
    have hDomRes : dom (restrict s m) = m := by
      apply ZFSet.ext; intro a; rw [mem_dom]; constructor
      · rintro ⟨b, hab⟩; obtain ⟨_, i, hi, _, hp⟩ := mem_restrict.mp hab
        exact (ZFSet.pair_inj.mp hp).1 ▸ hi
      · intro ha; obtain ⟨b, hab, _⟩ := hsF.2 a (hdomS ▸ hSub ha)
        exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩⟩
    refine ZFSet.mem_sep.mpr ⟨hResB, fun m' hm'W hkm' hAll => ?_⟩
    obtain ⟨j, hj, a, _, hπa, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 m' hm'W hkm'
      fun j' hj' => let ⟨a', ha'R, hπ'⟩ := hAll j' hj'; ⟨a', hSub (hDomRes ▸ ha'R), hπ'⟩
    obtain ⟨a', ha'R, hπa'⟩ := hAll j hj
    have haEq : a = a' := (isFunction_of_isFunc hπInj.1).2 (ZFSet.pair m' j) a a' hπa hπa'
    subst haEq
    have ham : a ∈ m := hDomRes ▸ ha'R
    refine ⟨j, hj, a, ha'R, hπa, ?_⟩
    rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
    · exact Or.inl ⟨mem_restrict.mpr ⟨h1, a, ham, zfNat 1, rfl⟩, h0⟩
    · exact Or.inr ⟨mem_restrict.mpr ⟨h0, a, ham, ∅, rfl⟩, h1⟩
  · refine ZFSet.mem_sep.mpr ⟨h0B, fun m _ _ hAll => ?_⟩
    obtain ⟨a, haDom, _⟩ := hAll m (ZFSet.mem_insert_iff.mpr (Or.inr (ZFSet.mem_insert m m)))
    obtain ⟨b, hab⟩ := mem_dom.mp haDom
    exact (ZFSet.notMem_empty _ hab).elim
  · -- Pruned: extend `s` at `d = dom s` with `b ≠ y(d)`!
    classical
    have hsB := (ZFSet.mem_sep.mp hs).1
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsB
    have hdomS : dom s = n := dom_eq_of_isFunc hsF
    obtain ⟨yb, hnyb, _⟩ := hyF.2 n hnW
    have hyb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hnyb)).2
    let b : ZFSet.{u} := if yb = ∅ then zfNat.{u} 1 else ∅
    have hb2 : b ∈ zfNat.{u} 2 := by
      dsimp only [b]; split_ifs
      · exact zfNat_mem_iff.mpr (by omega)
      · exact zero_mem_two
    have hDiffN : bitsDifferAt (insert (ZFSet.pair (dom s) b) s) y n := by
      rcases eq_zero_or_one_of_mem_two hyb2 with hy0 | hy1
      · have hb1 : b = zfNat.{u} 1 := by simp only [b, hy0, ↓reduceIte]
        rw [hb1]
        exact Or.inl ⟨hdomS ▸ ZFSet.mem_insert _ _, hy0 ▸ hnyb⟩
      · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_zfNat_one.symm
        have hb0 : b = ∅ := by simp only [b, hy1, hne, ↓reduceIte]
        rw [hb0]
        exact Or.inr ⟨hdomS ▸ ZFSet.mem_insert _ _, hy1 ▸ hnyb⟩
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs hsB hb2, fun m hmW hkm hAll => ?_⟩⟩
    have hDomIns : dom (insert (ZFSet.pair (dom s) b) s) = insert n n := by
      apply ZFSet.ext; intro a; rw [mem_dom]; constructor
      · rintro ⟨c, hc⟩
        rcases ZFSet.mem_insert_iff.mp hc with hp | hcs
        · rw [(ZFSet.pair_inj.mp hp).1, hdomS]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_iff.mpr (Or.inr (hdomS ▸ mem_dom.mpr ⟨c, hcs⟩))
      · intro ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | han
        · exact ⟨b, hdomS ▸ ZFSet.mem_insert _ _⟩
        · obtain ⟨c, hac⟩ := mem_dom.mp (hdomS.symm ▸ han)
          exact ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac)⟩
    by_cases hOld : ∀ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π
    · obtain ⟨j, hj, a, haDom, hπa, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 m hmW hkm hOld
      refine ⟨j, hj, a, hDomIns.symm ▸ ZFSet.mem_insert_iff.mpr (Or.inr (hdomS ▸ haDom)), hπa, ?_⟩
      rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
      · exact Or.inl ⟨ZFSet.mem_insert_iff.mpr (Or.inr h1), h0⟩
      · exact Or.inr ⟨ZFSet.mem_insert_iff.mpr (Or.inr h0), h1⟩
    · push Not at hOld
      obtain ⟨j, hj, hNotS⟩ := hOld
      obtain ⟨a, haIns, hπa⟩ := hAll j hj
      have haEq : a = n := by
        rcases ZFSet.mem_insert_iff.mp (hDomIns ▸ haIns) with rfl | han
        · rfl
        · exact (hNotS a (hdomS.symm ▸ han) hπa).elim
      exact ⟨j, hj, n, haEq ▸ haIns, haEq ▸ hπa, hDiffN⟩

/-- Every `s ∈ rndBinSeqs` extends to some `t ∈ rndBinSeqs` of length at least `M_len` which agrees
with `y` outside `dom s`. -/
private theorem extend_agree_with_y {s y : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) (M_len : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat.{u} M_len ⊆ dom t ∧
      ∀ a ∈ dom t, a ∉ dom s → ∀ b ∈ zfNat.{u} 2, ZFSet.pair a b ∈ y → ZFSet.pair a b ∈ t := by
  obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
  have hdomS : dom s = zfNat.{u} m := dom_eq_of_isFunc hsF
  let d : ℕ := max m M_len
  let t : ZFSet.{u} := s ∪ ZFSet.sep (fun pr => ∃ a ∈ zfNat.{u} d, a ∉ zfNat.{u} m ∧
      ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair a b) y
  have htF : ZFSet.IsFunc (zfNat.{u} d) (zfNat.{u} 2) t := by
    refine ⟨fun pr hpr => ?_, fun a ha => ?_⟩
    · rcases ZFSet.mem_union.mp hpr with h1 | h2
      · obtain ⟨a, ham, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 h1)
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_subset_of_le (le_max_left m M_len) ham, hb⟩
      · obtain ⟨_, a, had, _, b, hb, rfl⟩ := ZFSet.mem_sep.mp h2
        exact ZFSet.pair_mem_prod.mpr ⟨had, hb⟩
    · by_cases ham : a ∈ zfNat.{u} m
      · obtain ⟨b, hab, huniq⟩ := hsF.2 a ham
        refine ⟨b, ZFSet.mem_union.mpr (Or.inl hab), fun b' hb' => ?_⟩
        rcases ZFSet.mem_union.mp hb' with h1 | h2
        · exact huniq b' h1
        · obtain ⟨_, a', _, ha'm, _, _, hp⟩ := ZFSet.mem_sep.mp h2
          exact (ha'm ((ZFSet.pair_inj.mp hp).1 ▸ ham)).elim
      · have haW : a ∈ ZFSet.omega.{u} :=
          isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) ha
        obtain ⟨b, hab, huniq⟩ := hyF.2 a haW
        have hb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hab)).2
        refine ⟨b, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hab, a, ha, ham, b, hb2, rfl⟩)),
          fun b' hb' => ?_⟩
        rcases ZFSet.mem_union.mp hb' with h1 | h2
        · exact (ham (ZFSet.pair_mem_prod.mp (hsF.1 h1)).1).elim
        · exact huniq b' (ZFSet.mem_sep.mp h2).1
  refine ⟨t, mem_finSeqs.mpr ⟨zfNat d, zfNat_mem_omega d, htF⟩,
    fun _ h => ZFSet.mem_union.mpr (Or.inl h),
    by rw [dom_eq_of_isFunc htF]; exact zfNat_subset_of_le (le_max_right m M_len),
    fun a ha haNot b hb hab => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
      ⟨hab, a, dom_eq_of_isFunc htF ▸ ha, hdomS ▸ haNot, b, hb, rfl⟩))⟩

theorem xorRothTree_isNowhereDense {π y k : ZFSet.{u}}
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y)
    (hkW : k ∈ ZFSet.omega.{u}) :
    IsNowhereDenseTree (xorRothTree π y k) := by
  classical
  refine ⟨ZFSet.sep_subset, fun s hs => ?_⟩
  obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
  obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW
  have hdomS : dom s = zfNat.{u} m := dom_eq_of_isFunc hsF
  -- Find `r ≥ kv` whose entire block `{π(r, j) | j < r + 2}` avoids `dom s = zfNat m`.
  have hExR : ∃ r : ℕ, kv ≤ r ∧
      ∀ j : Fin (r + 2), ∀ a ∈ dom s,
        ZFSet.pair (ZFSet.pair (zfNat.{u} r) (zfNat.{u} j.val)) a ∉ π := by
    by_contra hAll; push Not at hAll
    have hMap : ∀ i : Fin (m + 1), ∃ a : Fin m, ∃ j : ℕ,
        ZFSet.pair (ZFSet.pair (zfNat.{u} (kv + i.val)) (zfNat.{u} j)) (zfNat.{u} a.val) ∈ π := by
      intro i
      obtain ⟨j, a, haDom, hπa⟩ := hAll (kv + i.val) (Nat.le_add_right kv i.val)
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hdomS ▸ haDom))
      exact ⟨⟨av, zfNat_mem_iff.mp (hdomS ▸ haDom)⟩, j.val, hπa⟩
    let φ : Fin (m + 1) → Fin m := fun i => Classical.choose (hMap i)
    have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
      obtain ⟨j₁, h1⟩ := Classical.choose_spec (hMap i₁)
      obtain ⟨j₂, h2⟩ := Classical.choose_spec (hMap i₂)
      change ZFSet.pair (ZFSet.pair (zfNat.{u} (kv + i₁.val)) (zfNat.{u} j₁))
        (zfNat.{u} (φ i₁).val) ∈ π at h1
      change ZFSet.pair (ZFSet.pair (zfNat.{u} (kv + i₂.val)) (zfNat.{u} j₂))
        (zfNat.{u} (φ i₂).val) ∈ π at h2
      rw [heq] at h1
      have hPEq := hπInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)
        _ (zfNat_mem_omega _) h1 h2
      have hEq1 := zfNat_injective (ZFSet.pair_inj.mp hPEq).1
      exact Fin.ext (by omega)
    have := Fintype.card_le_of_injective φ hφInj
    simp only [Fintype.card_fin] at this; omega
  obtain ⟨r, hkr, hrFresh⟩ := hExR
  -- Take `M_len` exceeding all `π(r, j)` for `j < r + 2`.
  let valOf (j : Fin (r + 2)) : ℕ :=
    Classical.choose (mem_omega_iff.mp (apply_mem_codomain hπInj.1
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega r, zfNat_mem_omega j.val⟩)))
  have hValSpec : ∀ j : Fin (r + 2),
      apply π (ZFSet.pair (zfNat.{u} r) (zfNat.{u} j.val)) = zfNat.{u} (valOf j) := fun j =>
    Classical.choose_spec (mem_omega_iff.mp (apply_mem_codomain hπInj.1
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega r, zfNat_mem_omega j.val⟩)))
  let M_len : ℕ := Finset.univ.sup valOf + 1
  obtain ⟨t, htB, hst, hMSub, hAgreeY⟩ := extend_agree_with_y hs hyF M_len
  obtain ⟨_, _, htF⟩ := mem_finSeqs.mp htB
  refine ⟨t, htB, hst, fun htIn => ?_⟩
  have hAllInT : ∀ j ∈ insert (insert (zfNat.{u} r) (zfNat r)) (insert (zfNat r) (zfNat r)),
      ∃ a ∈ dom t, ZFSet.pair (ZFSet.pair (zfNat.{u} r) j) a ∈ π := by
    intro j hj
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (r + 2)) hj)
    have hjLt : jv < r + 2 := zfNat_mem_iff.mp hj
    let jf : Fin (r + 2) := ⟨jv, hjLt⟩
    have hPair :
        ZFSet.pair (ZFSet.pair (zfNat.{u} r) (zfNat.{u} jv)) (zfNat.{u} (valOf jf)) ∈ π := by
      rw [← hValSpec jf]
      exact pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega r, zfNat_mem_omega jv⟩)
    have hLe : valOf jf < M_len := Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_univ jf))
    exact ⟨zfNat (valOf jf), hMSub (zfNat_mem_iff.mpr hLe), hPair⟩
  obtain ⟨j, hj, a, haDomT, hπa, hDiff⟩ :=
    (ZFSet.mem_sep.mp htIn).2 (zfNat r) (zfNat_mem_omega r) (zfNat_subset_of_le hkr) hAllInT
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (r + 2)) hj)
  have haNotS : a ∉ dom s := fun haS => hrFresh ⟨jv, zfNat_mem_iff.mp hj⟩ a haS hπa
  rcases hDiff with ⟨h1t, h0y⟩ | ⟨h0t, h1y⟩
  · have h0t := hAgreeY a haDomT haNotS ∅ zero_mem_two h0y
    exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc htF).2 a ∅ (zfNat 1) h0t h1t)
  · have h1t := hAgreeY a haDomT haNotS (zfNat 1) (zfNat_mem_iff.mpr (by omega)) h1y
    exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc htF).2 a ∅ (zfNat 1) h0t h1t)

/-- `∑ i ∈ range r, 2 ^ i ≤ 2 ^ r`. -/
private theorem sum_range_two_pow_le (r : ℕ) :
    ∑ i ∈ Finset.range r, (2 : ℕ) ^ i ≤ 2 ^ r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ, pow_succ]
    omega

/-- `k + 1 ≤ 2 ^ (k + 1)` for all `k : ℕ`. -/
theorem succ_le_two_pow_succ (k : ℕ) : k + 1 ≤ 2 ^ (k + 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    have h1 : 1 ≤ 2 ^ (k + 1) := Nat.one_le_two_pow
    omega

/-- For any finset `F ⊆ {m | k ≤ m ∧ m + 2 ≤ n}`, `(k + 1) * ∑ m ∈ F, 2 ^ (n - (m + 2)) ≤ 2 ^ n`.
-/
private theorem roth_union_bound (k n : ℕ) (F : Finset ℕ)
    (hF : ∀ m ∈ F, k ≤ m ∧ m + 2 ≤ n) :
    (k + 1) * (∑ m ∈ F, 2 ^ (n - (m + 2))) ≤ 2 ^ n := by
  by_cases hkn : k + 2 ≤ n
  · have hSub : F.image (fun m => n - 2 - m) ⊆ Finset.range (n - 1 - k) := by
      intro i hi
      obtain ⟨m, hmF, rfl⟩ := Finset.mem_image.mp hi
      obtain ⟨hkm, hmn⟩ := hF m hmF
      exact Finset.mem_range.mpr (by omega)
    have hInj : Set.InjOn (fun m => n - 2 - m) (F : Set ℕ) := by
      intro m₁ hm₁ m₂ hm₂ heq
      dsimp only at heq
      have h1 := (hF m₁ hm₁).2
      have h2 := (hF m₂ hm₂).2
      omega
    have hSumEq : ∑ m ∈ F, 2 ^ (n - (m + 2)) =
        ∑ i ∈ F.image (fun m => n - 2 - m), 2 ^ i := by
      rw [Finset.sum_image hInj]
      refine Finset.sum_congr rfl fun m _ => ?_
      congr 1; omega
    have hSumLe : ∑ m ∈ F, 2 ^ (n - (m + 2)) ≤ 2 ^ (n - 1 - k) := by
      rw [hSumEq]
      exact (Finset.sum_le_sum_of_subset hSub).trans (sum_range_two_pow_le _)
    calc (k + 1) * (∑ m ∈ F, 2 ^ (n - (m + 2)))
        ≤ 2 ^ (k + 1) * 2 ^ (n - 1 - k) :=
          Nat.mul_le_mul (succ_le_two_pow_succ k) hSumLe
      _ = 2 ^ ((k + 1) + (n - 1 - k)) := (pow_add 2 _ _).symm
      _ = 2 ^ n := by congr 1; omega
  · have hEmp : F = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro m hm
      obtain ⟨hkm, hmn⟩ := hF m hm
      omega
    rw [hEmp]; simp

/-- Level-`n` density bound for `xorRothTree π y (zfNat k)`:
`k * 2 ^ n ≤ (k + 1) * |cantorLevelSet (xorRothTree π y (zfNat k)) n|`. -/
private theorem xorRothTree_density {π y : ZFSet.{u}}
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) (k n : ℕ) :
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (xorRothTree π y (zfNat.{u} k)) n).card := by
  classical
  let L := cantorLevelSet (xorRothTree π y (zfNat.{u} k)) n
  -- Extract the Bool function `yBool : Fin n → Bool` matching `y`.
  let yBool (a : Fin n) : Bool := decide (ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∈ y)
  have hyBoolSpec : ∀ a : Fin n,
      ZFSet.pair (zfNat.{u} a.val) (if yBool a then zfNat.{u} 1 else ∅) ∈ y := by
    intro a
    obtain ⟨b, hab, _⟩ := hyF.2 (zfNat a.val) (zfNat_mem_omega a.val)
    have hb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hab)).2
    rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∉ y := fun h1 =>
        zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 _ _ _ hab h1)
      simp only [yBool, hNot1, decide_false, Bool.false_eq_true, ↓reduceIte]
      exact hab
    · simp only [yBool, hab, decide_true, ↓reduceIte]
  -- For each `m : ℕ` with `k ≤ m` and the entire block `{π(m, j) | j < m + 2}` inside `Fin n`,
  -- collect `m` into `Kn : Finset ℕ`.
  have hDomOf (m j : ℕ) : ∃ a : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat.{u} m) (zfNat.{u} j)) (zfNat.{u} a) ∈ π := by
    have hMem := apply_mem_codomain hπInj.1
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩)
    obtain ⟨a, ha⟩ := mem_omega_iff.mp hMem
    exact ⟨a, ha ▸ pair_apply_mem (isFunction_of_isFunc hπInj.1)
      ((dom_eq_of_isFunc hπInj.1).symm ▸
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩)⟩
  let piNat (m j : ℕ) : ℕ := Classical.choose (hDomOf m j)
  have hpiSpec (m j : ℕ) :
      ZFSet.pair (ZFSet.pair (zfNat.{u} m) (zfNat.{u} j)) (zfNat.{u} (piNat m j)) ∈ π :=
    Classical.choose_spec (hDomOf m j)
  have hpiInj : ∀ m₁ j₁ m₂ j₂, piNat m₁ j₁ = piNat m₂ j₂ → m₁ = m₂ ∧ j₁ = j₂ := by
    intro m₁ j₁ m₂ j₂ heq
    have h1 := hpiSpec m₁ j₁
    have h2 := heq ▸ hpiSpec m₂ j₂
    have hP := hπInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₁, zfNat_mem_omega j₁⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₂, zfNat_mem_omega j₂⟩)
      _ (zfNat_mem_omega _) h1 h2
    exact ⟨zfNat_injective (ZFSet.pair_inj.mp hP).1, zfNat_injective (ZFSet.pair_inj.mp hP).2⟩
  -- Every `m` with `∀ j < m + 2, piNat m j < n` satisfies `m + 2 ≤ n`.
  have hmLeN : ∀ m : ℕ, (∀ j < m + 2, piNat m j < n) → m + 2 ≤ n := by
    intro m hAll
    let ψ : Fin (m + 2) → Fin n := fun j => ⟨piNat m j.val, hAll j.val j.isLt⟩
    have hψInj : Function.Injective ψ := fun j₁ j₂ heq =>
      Fin.ext (hpiInj m j₁.val m j₂.val (congrArg Fin.val heq)).2
    have hC := Fintype.card_le_of_injective ψ hψInj
    simpa only [Fintype.card_fin] using hC
  -- Build the finite set `Kn ⊆ Finset.range n` of active blocks.
  let Kn : Finset ℕ := (Finset.range n).filter fun m => k ≤ m ∧ ∀ j < m + 2, piNat m j < n
  -- Bad set for block `m ∈ Kn`: functions agreeing with `yBool` on `{piNat m j | j < m + 2}`.
  let Bad (m : ℕ) : Finset (Fin n → Bool) :=
    Finset.univ.filter fun f => ∀ j : Fin (m + 2),
      ∀ hlt : piNat m j.val < n, f ⟨piNat m j.val, hlt⟩ = yBool ⟨piNat m j.val, hlt⟩
  have hBadCard : ∀ m ∈ Kn, (Bad m).card ≤ 2 ^ (n - (m + 2)) := by
    intro m hmKn
    have hAllLt : ∀ j < m + 2, piNat m j < n := (Finset.mem_filter.mp hmKn).2.2
    let blk : Finset (Fin n) := Finset.univ.image fun j : Fin (m + 2) =>
      (⟨piNat m j.val, hAllLt j.val j.isLt⟩ : Fin n)
    have hBlkCard : blk.card = m + 2 := by
      rw [Finset.card_image_of_injective _ (fun j₁ j₂ heq =>
        Fin.ext (hpiInj m j₁.val m j₂.val (congrArg Fin.val heq)).2)]
      simp
    let rest : Finset (Fin n) := Finset.univ \ blk
    have hRestCard : rest.card = n - (m + 2) := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin,
        hBlkCard]
    let proj : (Fin n → Bool) → (rest → Bool) := fun f a => f a.val
    have hProjInj : Set.InjOn proj (Bad m : Set (Fin n → Bool)) := by
      intro f₁ hf₁ f₂ hf₂ heq
      funext a
      by_cases ha : a ∈ blk
      · obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp ha
        have h1 := (Finset.mem_filter.mp hf₁).2 j (hAllLt j.val j.isLt)
        have h2 := (Finset.mem_filter.mp hf₂).2 j (hAllLt j.val j.isLt)
        exact h1.trans h2.symm
      · have haR : a ∈ rest := Finset.mem_sdiff.mpr ⟨Finset.mem_univ a, ha⟩
        exact congrFun heq ⟨a, haR⟩
    calc (Bad m).card
        = ((Bad m).image proj).card := (Finset.card_image_of_injOn hProjInj).symm
      _ ≤ (Finset.univ : Finset (rest → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ rest.card := by simp
      _ = 2 ^ (n - (m + 2)) := by rw [hRestCard]
  -- Every `f ∉ L` belongs to `Bad m` for some `m ∈ Kn`.
  have hComplSub : Finset.univ \ L ⊆ Kn.biUnion Bad := by
    intro f hf
    have hfNotL : f ∉ L := (Finset.mem_sdiff.mp hf).2
    have hBin : rndOfFinBool.{u} f ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩
    have hDomF : dom (rndOfFinBool.{u} f) = zfNat.{u} n :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc f)
    have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ i : Fin n,
        pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
        (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
      apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
      · intro hpr
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
        obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
        cases f i <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
      · rintro ⟨_, i, rfl⟩
        exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩
    have hNotInTree : rndOfFinBool.{u} f ∉ xorRothTree π y (zfNat.{u} k) := fun hIn =>
      hfNotL (Finset.mem_filter.mpr ⟨Finset.mem_univ f, hEqSep ▸ hIn⟩)
    have hNotCond : ¬ (∀ m ∈ ZFSet.omega.{u}, zfNat.{u} k ⊆ m →
        (∀ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom (rndOfFinBool.{u} f), ZFSet.pair (ZFSet.pair m j) a ∈ π) →
        ∃ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom (rndOfFinBool.{u} f), ZFSet.pair (ZFSet.pair m j) a ∈ π ∧
            bitsDifferAt (rndOfFinBool.{u} f) y a) := fun h =>
      hNotInTree (ZFSet.mem_sep.mpr ⟨hBin, h⟩)
    push Not at hNotCond
    obtain ⟨mW, hmW, hkm, hAllDom, hNoDiff⟩ := hNotCond
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hkmNat : k ≤ m := by
      by_contra hlt; push Not at hlt
      exact ZFSet.mem_irrefl _ (hkm (zfNat_mem_iff.mpr hlt))
    have hAllLt : ∀ j < m + 2, piNat m j < n := by
      intro j hj
      obtain ⟨a, haDom, hπa⟩ := hAllDom (zfNat j) (zfNat_mem_iff.mpr hj)
      have haEq : a = zfNat.{u} (piNat m j) :=
        (isFunction_of_isFunc hπInj.1).2 _ _ _ hπa (hpiSpec m j)
      exact zfNat_mem_iff.mp (haEq ▸ hDomF ▸ haDom)
    have hmLtN : m < n := by have := hmLeN m hAllLt; omega
    have hmKn : m ∈ Kn := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hmLtN, hkmNat, hAllLt⟩
    refine Finset.mem_biUnion.mpr
      ⟨m, hmKn, Finset.mem_filter.mpr ⟨Finset.mem_univ f, fun j hlt => ?_⟩⟩
    let af : Fin n := ⟨piNat m j.val, hlt⟩
    have haDom : zfNat.{u} af.val ∈ dom (rndOfFinBool.{u} f) :=
      hDomF.symm ▸ zfNat_mem_iff.mpr af.isLt
    have hNotD := hNoDiff (zfNat j.val) (zfNat_mem_iff.mpr j.isLt)
      (zfNat af.val) haDom (hpiSpec m j.val)
    have hfPair : ZFSet.pair (zfNat.{u} af.val) (if f af then zfNat.{u} 1 else ∅) ∈
        rndOfFinBool.{u} f := (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨af, rfl, rfl⟩
    have hyPair := hyBoolSpec af
    cases hfa : f af <;> cases hya : yBool af
    · rfl
    · exfalso; apply hNotD; right
      rw [hfa] at hfPair; rw [hya] at hyPair
      exact ⟨hfPair, hyPair⟩
    · exfalso; apply hNotD; left
      rw [hfa] at hfPair; rw [hya] at hyPair
      exact ⟨hfPair, hyPair⟩
    · rfl
  have hComplCard : (Finset.univ \ L).card ≤ ∑ m ∈ Kn, 2 ^ (n - (m + 2)) :=
    (Finset.card_le_card hComplSub).trans (Finset.card_biUnion_le.trans
      (Finset.sum_le_sum hBadCard))
  have hBound : (k + 1) * (Finset.univ \ L).card ≤ 2 ^ n :=
    (Nat.mul_le_mul_left (k + 1) hComplCard).trans (roth_union_bound k n Kn fun m hm =>
      ⟨(Finset.mem_filter.mp hm).2.1, hmLeN m (Finset.mem_filter.mp hm).2.2⟩)
  have hSplit : (Finset.univ \ L).card + L.card = 2 ^ n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
    have hLe : L.card ≤ Fintype.card (Fin n → Bool) :=
      (Finset.card_le_card (Finset.subset_univ L)).trans (by simp)
    have hCard : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
    omega
  nlinarith

/-- If `x ∈ [xorRothTree π y k]`, then `y ∈ [xorRothTree π x k]`. -/
theorem xorRothTree_inTreeBody_symm {π x y k : ZFSet.{u}}
    (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    InTreeBody x (xorRothTree π y k) → InTreeBody y (xorRothTree π x k) := by
  intro hxIn s hsB hsy
  refine ZFSet.mem_sep.mpr ⟨hsB, fun m hmW hkm hAll => ?_⟩
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hdomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
  have hrxSub : restrict x (zfNat.{u} n) ⊆ x := fun _ h => (mem_restrict.mp h).1
  have hrxIn := hxIn _ (restrict_mem_rndBinSeqs_of_cantor hxF n) hrxSub
  have hDomRx : dom (restrict x (zfNat.{u} n)) = zfNat.{u} n := by
    apply ZFSet.ext; intro a; rw [mem_dom]; constructor
    · rintro ⟨b, hab⟩; obtain ⟨_, i, hi, _, hp⟩ := mem_restrict.mp hab
      exact (ZFSet.pair_inj.mp hp).1 ▸ hi
    · intro ha
      obtain ⟨b, hab, _⟩ := hxF.2 a (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
      exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩⟩
  obtain ⟨j, hj, a, haDomRx, hπa, hDiff⟩ := (ZFSet.mem_sep.mp hrxIn).2 m hmW hkm
    fun j' hj' => let ⟨a', ha'S, hπ'⟩ := hAll j' hj'; ⟨a', hDomRx.symm ▸ hdomS ▸ ha'S, hπ'⟩
  have haDomS : a ∈ dom s := hdomS.symm ▸ hDomRx ▸ haDomRx
  have haN : a ∈ zfNat.{u} n := hDomRx ▸ haDomRx
  refine ⟨j, hj, a, haDomS, hπa, ?_⟩
  rcases hDiff with ⟨h1rx, h0y⟩ | ⟨h0rx, h1y⟩
  · have h1x : ZFSet.pair a (zfNat.{u} 1) ∈ x := (mem_restrict.mp h1rx).1
    have h0s : ZFSet.pair a ∅ ∈ s := by
      rw [eq_restrict_of_subset_cantor hyF hsB hsy]
      exact mem_restrict.mpr ⟨h0y, a, haDomS, ∅, rfl⟩
    exact Or.inr ⟨h0s, h1x⟩
  · have h0x : ZFSet.pair a ∅ ∈ x := (mem_restrict.mp h0rx).1
    have h1s : ZFSet.pair a (zfNat.{u} 1) ∈ s := by
      rw [eq_restrict_of_subset_cantor hyF hsB hsy]
      exact mem_restrict.mpr ⟨h1y, a, haDomS, zfNat 1, rfl⟩
    exact Or.inl ⟨h1s, h0x⟩

/-- Construct the null code `c_x(k) = xorRothTree π x k` inside `M`. -/
theorem exists_xorRothCode {π x : ZFSet.{u}} (hπM : π ∈ M)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hxM : x ∈ M) (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x) :
    ∃ cx ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) cx ∧
      IsNullCodeIn M cx ∧ ∀ k : ℕ, apply cx (zfNat.{u} k) = xorRothTree π x (zfNat.{u} k) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let cx := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB,
      pr = ZFSet.pair k T ∧ T = xorRothTree π x k) (ZFSet.prod ZFSet.omega.{u} PowB)
  let shC : ℕ → ℕ := fun i =>
    match i with | 0 => 0 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 7 | 5 => 8 | _ => 9
  have hcxM : cx ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair k T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 1, k ⊆ m →
            ∀ m2 ∈ ρ 1, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
              (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3) →
              ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3 ∧
                ((ZFSet.pair a (ρ 4) ∈ s ∧ ZFSet.pair a (ρ 5) ∈ ρ 6) ∨
                 (ZFSet.pair a (ρ 5) ∈ s ∧ ZFSet.pair a (ρ 4) ∈ ρ 6))) ∧
          (∀ s ∈ ρ 7, (∀ m ∈ ρ 1, k ⊆ m →
            ∀ m2 ∈ ρ 1, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
              (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3) →
              ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3 ∧
                ((ZFSet.pair a (ρ 4) ∈ s ∧ ZFSet.pair a (ρ 5) ∈ ρ 6) ∨
                 (ZFSet.pair a (ρ 5) ∈ s ∧ ZFSet.pair a (ρ 4) ∈ ρ 6))) → s ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (pureDelta0_xorRothCore.reindex shC)).and
         (PureDelta0.ball 9 ((pureDelta0_xorRothCore.reindex shC).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, PowB, π, zfNat.{u} 1, ∅, x, rndBinSeqs.{u}]
      (by simp [hW, hPowB, hπM, h1M, h0M, hxM, hB])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hW hPowB)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun _ =>
      exists_congr fun T => and_congr_right fun hTP => and_congr_right fun _ => ?_
    have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTP).2
    constructor
    · rintro ⟨h1, h2⟩
      exact ZFSet.ext fun s =>
        ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, xorRothCore_iff.mp (h1 s hs)⟩,
         fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (xorRothCore_iff.mpr (ZFSet.mem_sep.mp hs).2)⟩
    · rintro rfl
      exact ⟨fun s hs => xorRothCore_iff.mpr (ZFSet.mem_sep.mp hs).2,
        fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, xorRothCore_iff.mp h⟩⟩
  have hcxF : ZFSet.IsFunc ZFSet.omega.{u} PowB cx := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    have hTP : xorRothTree π x k ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨xorRothTree_mem hπM hxM hkW, ZFSet.sep_subset⟩
    refine ⟨xorRothTree π x k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hTP⟩,
      k, hkW, _, hTP, rfl, rfl⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hTEq
  have hcxApp : ∀ k : ℕ, apply cx (zfNat.{u} k) = xorRothTree π x (zfNat.{u} k) := fun k => by
    have hTP : xorRothTree π x (zfNat.{u} k) ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨xorRothTree_mem hπM hxM (zfNat_mem_omega k), ZFSet.sep_subset⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hcxF) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hTP⟩, zfNat k, zfNat_mem_omega k, _, hTP,
        rfl, rfl⟩)
  exact ⟨cx, hcxM, hcxF, ⟨(TransitiveModel.mem_funsIn hW hPowB).mpr ⟨hcxM, hcxF⟩, fun k => by
    rw [hcxApp k]
    exact ⟨xorRothTree_isPrunedTree hπInj hxF, fun n => xorRothTree_density hπInj hxF k n⟩⟩, hcxApp⟩

/-- `ExistsSierpinskiSetIn M` implies `MeagreCoveringEqAleph1In M`. -/
theorem existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In
    (hS : ExistsSierpinskiSetIn M) : MeagreCoveringEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨S, hSM, hSUnc, hSSub, hSSierp⟩ := hS
  -- Take a subset `X ⊆ S` of size `ℵ₁`.
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hSM hSUnc
  let X := ran f
  have hXM : X ∈ M := ran_mem hfM
  have hXSubS : X ⊆ S := fun y hy => by
    obtain ⟨α, hαy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαy)).2
  have hXInj : HasInjectionIn M X (aleph1In M) :=
    hasInjectionIn_of_hasSurjectionIn hXM hω1M
      ⟨f, hfM, ⟨fun pr hpr => by
        obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
       fun y hy => let ⟨α, hαy⟩ := mem_ran.mp hy
        ⟨α, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαy)).1, hαy⟩⟩
  have hXUnc : ¬ IsCountableIn M X := fun hXCnt =>
    not_hasInjectionIn_cardSuccIn (M := M) hW
      (hasInjectionIn_trans hω1M hXM hW
        ⟨f, hfM, ⟨fun pr hpr => by
          obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
         fun α₁ hα₁ α₂ hα₂ y hy h1 h2 => hfInj.2 α₁ hα₁ α₂ hα₂ y (hXSubS hy) h1 h2⟩ hXCnt)
  obtain ⟨π, hπM, hπInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  -- Helper `PureDelta0` for `T = xorRothTree π y k` inside `PowB`.
  -- Reindex `pureDelta0_xorRothCore` (0=s, 1=ω, 2=k, 3=π, 4=1, 5=∅, 6=y) into a general context.
  let ℱ := ZFSet.sep (fun T => ∃ y ∈ X, ∃ k ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
        (∀ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
        ∃ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧ bitsDifferAt s y a) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
        (∀ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
        ∃ j ∈ insert (insert m m) (insert m m),
          ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧ bitsDifferAt s y a) → s ∈ T)) PowB
  -- Env for `ℱ`: `0=T, 1=X, 2=ω, 3=π, 4=1, 5=∅, 6=B`
  -- After bex 1 (y), bex 3 (k): `0=k, 1=y, 2=T, 3=X, 4=ω, 5=π, 6=1, 7=∅, 8=B`
  -- After ball 2 (s) or ball 8 (s): `0=s, 1=k, 2=y, 3=T, 4=X, 5=ω, 6=π, 7=1, 8=∅, 9=B`
  let shF : ℕ → ℕ := fun i =>
    match i with | 0 => 0 | 1 => 5 | 2 => 1 | 3 => 6 | 4 => 7 | 5 => 8 | _ => 2
  have hℱM : ℱ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ k ∈ ρ 2,
          (∀ s ∈ ρ 0, ∀ m ∈ ρ 2, k ⊆ m →
            ∀ m2 ∈ ρ 2, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
              (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3) →
              ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3 ∧
                ((ZFSet.pair a (ρ 4) ∈ s ∧ ZFSet.pair a (ρ 5) ∈ y) ∨
                 (ZFSet.pair a (ρ 5) ∈ s ∧ ZFSet.pair a (ρ 4) ∈ y))) ∧
          (∀ s ∈ ρ 6, (∀ m ∈ ρ 2, k ⊆ m →
            ∀ m2 ∈ ρ 2, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
              (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3) →
              ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 3 ∧
                ((ZFSet.pair a (ρ 4) ∈ s ∧ ZFSet.pair a (ρ 5) ∈ y) ∨
                 (ZFSet.pair a (ρ 5) ∈ s ∧ ZFSet.pair a (ρ 4) ∈ y))) → s ∈ ρ 0)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.ball 2 (pureDelta0_xorRothCore.reindex shF)).and
         (PureDelta0.ball 8 ((pureDelta0_xorRothCore.reindex shF).imp (PureDelta0.mem 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, ZFSet.omega.{u}, π, zfNat.{u} 1, ∅, rndBinSeqs.{u}]
      (by simp [hXM, hW, hπM, h1M, h0M, hB])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hPowB
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun y => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
        and_congr (forall_congr' fun s => imp_congr_right fun _ => xorRothCore_iff)
          (forall_congr' fun s => imp_congr_right fun _ => imp_congr xorRothCore_iff Iff.rfl)
  have hMemℱ : ∀ T, T ∈ ℱ ↔ ∃ y ∈ X, ∃ k ∈ ZFSet.omega.{u}, T = xorRothTree π y k := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, y, hyX, k, hkW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      exact ⟨y, hyX, k, hkW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨y, hyX, k, hkW, rfl⟩
      have hyM := TransitiveModel.trans hXM hyX
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨xorRothTree_mem hπM hyM hkW, ZFSet.sep_subset⟩, y, hyX, k, hkW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱInj : HasInjectionIn M ℱ (aleph1In M) := by
    let Dom := ZFSet.prod X ZFSet.omega.{u}
    have hDomM : Dom ∈ M := TransitiveModel.prod_mem hXM hW
    let sur := ZFSet.sep (fun pr => ∃ y ∈ X, ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ,
        pr = ZFSet.pair (ZFSet.pair y k) T ∧ T = xorRothTree π y k) (ZFSet.prod Dom ℱ)
    -- Env: `0=pr, 1=X, 2=ω, 3=ℱ, 4=Dom, 5=π, 6=1, 7=∅, 8=B`
    -- After bex 1 (y), bex 3 (k), bex 5 (T):
    -- `0=T, 1=k, 2=y, 3=pr, 4=X, 5=ω, 6=ℱ, 7=Dom, 8=π, 9=1, 10=∅, 11=B`
    -- After ball 0/11 (s): `0=s, 1=T, 2=k, 3=y, 4=pr, 5=X, 6=ω, 7=ℱ, 8=Dom, 9=π, 10=1, 11=∅, 12=B`
    let shS : ℕ → ℕ := fun i =>
      match i with | 0 => 0 | 1 => 6 | 2 => 2 | 3 => 9 | 4 => 10 | 5 => 11 | _ => 3
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ y ∈ ρ 1, ∃ k ∈ ρ 2, ∃ T ∈ ρ 3,
            (∃ p ∈ ρ 4, p = ZFSet.pair y k ∧ ρ 0 = ZFSet.pair p T) ∧
            (∀ s ∈ T, ∀ m ∈ ρ 2, k ⊆ m →
              ∀ m2 ∈ ρ 2, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
                (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 5) →
                ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 5 ∧
                  ((ZFSet.pair a (ρ 6) ∈ s ∧ ZFSet.pair a (ρ 7) ∈ y) ∨
                   (ZFSet.pair a (ρ 7) ∈ s ∧ ZFSet.pair a (ρ 6) ∈ y))) ∧
            (∀ s ∈ ρ 8, (∀ m ∈ ρ 2, k ⊆ m →
              ∀ m2 ∈ ρ 2, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
                (∀ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 5) →
                ∃ j ∈ m2, ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ ρ 5 ∧
                  ((ZFSet.pair a (ρ 6) ∈ s ∧ ZFSet.pair a (ρ 7) ∈ y) ∨
                   (ZFSet.pair a (ρ 7) ∈ s ∧ ZFSet.pair a (ρ 6) ∈ y))) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 7 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
           ((PureDelta0.ball 0 (pureDelta0_xorRothCore.reindex shS)).and
            (PureDelta0.ball 11 ((pureDelta0_xorRothCore.reindex shS).imp (PureDelta0.mem 0 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [X, ZFSet.omega.{u}, ℱ, Dom, π, zfNat.{u} 1, ∅, rndBinSeqs.{u}]
        (by simp [hXM, hW, hℱM, hDomM, hπM, h1M, h0M, hB])
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hDomM hℱM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun y => and_congr_right fun hy =>
        exists_congr fun k => and_congr_right fun hk =>
        exists_congr fun T => and_congr_right fun hTℱ => and_congr ?_ ?_
      · exact ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0,
          fun h0 => ⟨ZFSet.pair y k, ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩, rfl, h0⟩⟩
      · have hTSub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hTℱ).1).2
        constructor
        · rintro ⟨h1, h2⟩
          exact ZFSet.ext fun s =>
            ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, xorRothCore_iff.mp (h1 s hs)⟩,
             fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (xorRothCore_iff.mpr (ZFSet.mem_sep.mp hs).2)⟩
        · rintro rfl
          exact ⟨fun s hs => xorRothCore_iff.mpr (ZFSet.mem_sep.mp hs).2,
            fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, xorRothCore_iff.mp h⟩⟩
    have hSur : HasSurjectionIn M Dom ℱ := by
      refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun T hT => ?_⟩
      · obtain ⟨y, hyX, k, hkW, rfl⟩ := ZFSet.mem_prod.mp hpr
        refine ⟨xorRothTree π y k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hpr, (hMemℱ _).mpr ⟨y, hyX, k, hkW, rfl⟩⟩, y, hyX, k, hkW, _,
          (hMemℱ _).mpr ⟨y, hyX, k, hkW, rfl⟩, rfl, rfl⟩, fun T' hT' => ?_⟩
        obtain ⟨_, y', _, k', _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hT'
        obtain ⟨hpEq, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        exact hTEq
      · obtain ⟨y, hyX, k, hkW, rfl⟩ := (hMemℱ T).mp hT
        exact ⟨ZFSet.pair y k, ZFSet.pair_mem_prod.mpr ⟨hyX, hkW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyX, hkW⟩, hT⟩,
            y, hyX, k, hkW, _, hT, rfl, rfl⟩⟩
    have hDomInj : HasInjectionIn M Dom (aleph1In M) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map hXM hW hω1M hω1M hXInj
          (hasInjectionIn_of_subset hW omega_subset_aleph1In))
        (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    exact hasInjectionIn_trans hℱM hDomM hω1M (hasInjectionIn_of_hasSurjectionIn hℱM hDomM hSur)
      hDomInj
  refine ⟨ℱ, hℱM, hℱInj, ?_, ?_⟩
  · intro T hT
    obtain ⟨y, hyX, k, hkW, rfl⟩ := (hMemℱ T).mp hT
    exact xorRothTree_isNowhereDense hπInj (mem_cantorRealsIn.mp (hSSub (hXSubS hyX))).2 hkW
  · -- For each `x ∈ 2^ω`, form the null code `c_x(k) = xorRothTree π x k`.
    intro x hx
    obtain ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp hx
    obtain ⟨cx, hcxM, hcxF, hcxNull, hcxApp⟩ := exists_xorRothCode hπM hπInj hxM hxF
    have hExY : ∃ y ∈ X, ¬ InNullCode y cx := by
      by_contra hAll; push Not at hAll
      have hCntS := hSSierp cx hcxM hcxNull
      have hSepSM : ZFSet.sep (fun y => InNullCode y cx) S ∈ M :=
        sep_inNullCode_mem hSM hcxM hcxF
      have hXSubNull : X ⊆ ZFSet.sep (fun y => InNullCode y cx) S :=
        fun y hy => ZFSet.mem_sep.mpr ⟨hXSubS hy, hAll y hy⟩
      exact hXUnc (hasInjectionIn_trans hXM hSepSM hW
        (hasInjectionIn_of_subset hXM hXSubNull) hCntS)
    obtain ⟨y, hyX, hyNotNull⟩ := hExY
    unfold InNullCode at hyNotNull
    push Not at hyNotNull
    obtain ⟨k, hyIn⟩ := hyNotNull
    rw [hcxApp k] at hyIn
    have hyF := (mem_cantorRealsIn.mp (hSSub (hXSubS hyX))).2
    exact ⟨xorRothTree π y (zfNat k), (hMemℱ _).mpr ⟨y, hyX, zfNat k, zfNat_mem_omega k, rfl⟩,
      xorRothTree_inTreeBody_symm hyF hxF hyIn⟩

end

end TopologyByExample.Forcing
