/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Examples.RandomModel

/-!
# Internal Rothberger Decomposition, CH Constructions, and Cohen Model 2 Certifications

This module completes the internal `ZFSet` ZFC implications on Cantor space `2^ω` and certifies
the Cichoń and Luzin/Sierpiński profile of Cohen forcing (`Add(ω, κ)`):

* **ZFC implications**:
  - `chIn_implies_meagreCoveringEqAleph1In` (`CH → cov(ℳ) = ℵ₁`).
  - `existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In` (Sierpiński `→ cov(ℳ) = ℵ₁`, via
    a bitwise-XOR Rothberger decomposition on `2^ω`).
  - `chIn_implies_existsLuzinSetIn` and `chIn_implies_existsSierpinskiSetIn` (`CH →` both).
* **Cohen Model 2 (`Add(ω, κ)`) certifications**:
  - `cohenPoset_fresh_real_avoids_nwd_tree`: a Cohen real outside the countable support of a
    nice name for a nowhere-dense tree avoids its closed body.
  - `cohenPoset_not_meagreCoveringEqAleph1In` (`cov(ℳ) > ℵ₁`, hence `¬ ExistsSierpinskiSetIn`).
  - `cohenPoset_existsLuzinSetIn` (the first `ω₁` Cohen reals form a Luzin set, hence
    `MeagreUniformityEqAleph1In`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RothbergerAndCH

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **ZFC implication**: `CHIn M` implies `MeagreCoveringEqAleph1In M`. -/
theorem chIn_implies_meagreCoveringEqAleph1In (hCH : CHIn M) : MeagreCoveringEqAleph1In M :=
  dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (chIn_implies_dominatingNumberEqAleph1In hCH)

/-! ### Part 1: Bitwise-XOR Rothberger Decomposition (`Sierpiński → cov(ℳ) = ℵ₁`) -/

/-- Helper: `PureDelta0` predicate for `ρ y = insert (insert (ρ x) (ρ x)) (insert (ρ x) (ρ x))`. -/
private theorem pureDelta0_isAddTwo (x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ z ∈ ρ y, z = insert (ρ x) (ρ x) ∧ ρ y = insert z z) :=
  PureDelta0.bex y ((PureDelta0.isSucc (x + 1) 0).and (PureDelta0.isSucc 0 (y + 1)))

/-- Helper: `s` disagrees with `y` at coordinate `a` (both `0/1`-valued). -/
private def bitsDifferAt (s y a : ZFSet.{u}) : Prop :=
  (ZFSet.pair a (zfNat.{u} 1) ∈ s ∧ ZFSet.pair a ∅ ∈ y) ∨
  (ZFSet.pair a ∅ ∈ s ∧ ZFSet.pair a (zfNat.{u} 1) ∈ y)

/-- Bitwise-XOR Rothberger tree `xorRothTree π y k`: finite binary sequences `s ∈ 2^{<ω}` such
that for every `m ≥ k`, whenever the entire `(m + 2)`-element block `{π(m, j) | j < m + 2}` lies
in `dom s`, `s` differs from `y` at some coordinate in that block. -/
private def xorRothTree (π y k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s =>
    ∀ m ∈ ZFSet.omega.{u}, k ⊆ m →
      (∀ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π) →
      ∃ j ∈ insert (insert m m) (insert m m),
        ∃ a ∈ dom s, ZFSet.pair (ZFSet.pair m j) a ∈ π ∧ bitsDifferAt s y a)
    rndBinSeqs.{u}

/-- `PureDelta0` core predicate for `s ∈ xorRothTree π y k` (assuming `s ∈ rndBinSeqs`).
Env indices: `0=s, 1=ω, 2=k, 3=π, 4=1, 5=∅, 6=y`. -/
private theorem pureDelta0_xorRothCore :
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

private theorem xorRothCore_iff {s k π y : ZFSet.{u}} :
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
      · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_one.symm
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

/-- Extending `s ∈ rndBinSeqs` to length `M ≥ |dom s|` by copying `y` on `dom s ≤ a < M`. -/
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

private theorem xorRothTree_isNowhereDense {π y k : ZFSet.{u}}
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
    exact zfNat_zero_ne_one ((isFunction_of_isFunc htF).2 a ∅ (zfNat 1) h0t h1t)
  · have h1t := hAgreeY a haDomT haNotS (zfNat 1) (zfNat_mem_iff.mpr (by omega)) h1y
    exact zfNat_zero_ne_one ((isFunction_of_isFunc htF).2 a ∅ (zfNat 1) h0t h1t)

/-- Helper: `∑ i ∈ range r, 2 ^ i < 2 ^ r`. -/
private theorem sum_range_two_pow_le (r : ℕ) :
    ∑ i ∈ Finset.range r, (2 : ℕ) ^ i ≤ 2 ^ r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ, pow_succ]
    omega

/-- Helper: `k + 1 ≤ 2 ^ (k + 1)` for all `k : ℕ`. -/
private theorem succ_le_two_pow_succ (k : ℕ) : k + 1 ≤ 2 ^ (k + 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    have h1 : 1 ≤ 2 ^ (k + 1) := Nat.one_le_two_pow
    omega

/-- Helper: for any finset `F ⊆ {m | k ≤ m ∧ m + 2 ≤ n}`,
`(k + 1) * ∑ m ∈ F, 2 ^ (n - (m + 2)) ≤ 2 ^ n`. -/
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
        zfNat_zero_ne_one ((isFunction_of_isFunc hyF).2 _ _ _ hab h1)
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

/-- Symmetry of `InTreeBody` for `xorRothTree`:
`x ∈ [xorRothTree π y k] ↔ y ∈ [xorRothTree π x k]`. -/
private theorem xorRothTree_inTreeBody_symm {π x y k : ZFSet.{u}}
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

/-- Helper: construct the null code `c_x(k) = xorRothTree π x k` inside `M`. -/
private theorem exists_xorRothCode {π x : ZFSet.{u}} (hπM : π ∈ M)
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

/-- **ZFC implication (Rothberger)**: `ExistsSierpinskiSetIn M` implies
`MeagreCoveringEqAleph1In M`. -/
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

/-! ### Part 2: CH Constructions of Luzin and Sierpiński Sets -/

/-- Helper: any countable set `B ⊆ aleph1In M` in `M` has a strict upper bound `α ∈ aleph1In M`. -/
private theorem exists_upperBound_aleph1_of_countable {B : ZFSet.{u}}
    (hBM : B ∈ M) (hBSub : B ⊆ aleph1In M) (hBCnt : IsCountableIn M B) :
    ∃ α ∈ aleph1In M, ∀ β ∈ B, β ∈ α := by
  have hUOrd : ZFSet.IsOrdinal (ZFSet.sUnion B) :=
    isOrdinal_sUnion (fun β hβ => isOrdinal_aleph1In.mem (hBSub hβ))
  have hUM : ZFSet.sUnion B ∈ M := TransitiveModel.sUnion_mem hBM
  have hEachCnt : ∀ β ∈ B, IsCountableIn M β := fun β hβ =>
    hasInjectionIn_of_mem_cardSuccIn TransitiveModel.omega_mem (hBSub hβ)
  have hUCnt : IsCountableIn M (ZFSet.sUnion B) :=
    isCountableIn_sUnion_of_isCountableIn hBM hBCnt hEachCnt
  let α := insert (ZFSet.sUnion B) (ZFSet.sUnion B)
  have hαM : α ∈ M := TransitiveModel.insert_mem hUM hUM
  have hαOrd : ZFSet.IsOrdinal α := ZFSet.isOrdinal_succ hUOrd
  have hαCnt : IsCountableIn M α := by
    have hEq : α = ZFSet.sUnion B ∪ {ZFSet.sUnion B} := by
      ext z; rw [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]; tauto
    rw [hEq]
    refine isCountableIn_union hUM (TransitiveModel.singleton_mem hUM) hUCnt ?_
    have h0W : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := ZFSet.omega_zero
    let f : ZFSet.{u} := {ZFSet.pair (ZFSet.sUnion B) ∅}
    have hfM : f ∈ M := TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem hUM (TransitiveModel.empty_mem M))
    refine ⟨f, hfM, ⟨fun z hz => by
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0W⟩,
      fun x hx => by
        rw [ZFSet.mem_singleton.mp hx]
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl, fun y hy =>
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ => (ZFSet.mem_singleton.mp hx₁).trans
        (ZFSet.mem_singleton.mp hx₂).symm⟩
  have hαIn1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M)) with
      hlt | heq | hgt
    · exact hlt
    · exfalso
      have hInj : HasInjectionIn M (aleph1In M) ZFSet.omega.{u} := heq ▸ hαCnt
      exact not_hasInjectionIn_cardSuccIn (M := M) TransitiveModel.omega_mem hInj
    · exact (not_hasInjectionIn_cardSuccIn (M := M) TransitiveModel.omega_mem
        (hasInjectionIn_trans aleph1In_mem hαM TransitiveModel.omega_mem
          (hasInjectionIn_of_subset aleph1In_mem (hαOrd.isTransitive _ hgt)) hαCnt)).elim
  refine ⟨α, hαIn1, fun β hβ => ?_⟩
  have hβSub : β ⊆ ZFSet.sUnion B := fun z hz => ZFSet.mem_sUnion.mpr ⟨β, hβ, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hBSub hβ)) hUOrd with
    hlt | heq | hgt
  · exact ZFSet.mem_insert_iff.mpr (Or.inr hlt)
  · exact heq ▸ ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl _ (hβSub hgt)).elim

/-- Baire category theorem in `2^ω` inside `M`: every countable family of nowhere-dense trees in
`M` is avoided by some Cantor real `x ∈ cantorRealsIn M`. -/
private theorem baire_avoid_countable_nwd {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M)
    (hℱCnt : IsCountableIn M ℱ) (hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T) :
    ∃ x ∈ cantorRealsIn M, ∀ T ∈ ℱ, ¬ InTreeBody x T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  by_cases hEmp : ∃ T₀, T₀ ∈ ℱ
  · obtain ⟨T₀, hT₀ℱ⟩ := hEmp
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hℱM hW hT₀ℱ hℱCnt
    let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n prev y =>
      prev ⊆ y ∧ n ∈ dom y ∧ ∀ T ∈ ℱ, ZFSet.pair n T ∈ g → y ∉ T
    have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ⊆ ρ 2 ∧ ρ 0 ∈ dom (ρ 2) ∧ ∀ T ∈ ρ 3, ZFSet.pair (ρ 0) T ∈ ρ 4 → ρ 2 ∉ T) :=
      (PureDelta0.subset 1 2).and ((PureDelta0.mem_dom 0 2).and
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 3 0).not)))
    have hStepDef : Definable3 M Step :=
      (hStepRaw.toDefinable3 (M := M) [ℱ, g] (by simp [hℱM, hgM])).of_iff fun ρ _ => by
        simp only [Step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
    have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    have hStepEx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ rndBinSeqs.{u},
        ∃ y ∈ rndBinSeqs.{u}, Step n prev y := by
      intro n hnW prev hprev
      obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨s', hs'B, hps', hLt, _⟩ := extend_const_mem_rndBinSeqs hprev zero_mem_two (nN + 1)
      have hnDomS' : zfNat.{u} nN ∈ dom s' := hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self nN))
      obtain ⟨T, hnT, hTUniq⟩ := hgFunc.2 (zfNat nN) hnW
      have hTℱ : T ∈ ℱ := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnT)).2
      obtain ⟨y, hyB, hs'y, hyNotT⟩ := (hℱNwd T hTℱ).2 s' hs'B
      refine ⟨y, hyB, fun z hz => hs'y (hps' hz), ?_, fun T' _ hnT' => ?_⟩
      · obtain ⟨b, hnb⟩ := mem_dom.mp hnDomS'
        exact mem_dom.mpr ⟨b, hs'y hnb⟩
      · exact (hTUniq T' hnT').symm ▸ hyNotT
    obtain ⟨c, hcFuns, _, hcStep⟩ := exists_omega_chain_of_step hB h0B hStepDef hStepEx
    obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hB).mp hcFuns
    have hcMono : ∀ m n : ℕ, m ≤ n → apply c (zfNat.{u} m) ⊆ apply c (zfNat.{u} n) := by
      intro m n hmn
      induction n with
      | zero =>
        have hm0 : m = 0 := by omega
        rw [hm0]
      | succ k ih =>
        rcases Nat.le_succ_iff.mp hmn with hle | rfl
        · exact fun z hz => (hcStep k).1 (ih hle hz)
        · exact fun _ h => h
    let x := ZFSet.sUnion (ran c)
    have hxM : x ∈ M := TransitiveModel.sUnion_mem (ran_mem hcM)
    have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x := by
      refine ⟨fun pr hpr => ?_, fun n hnW => ?_⟩
      · obtain ⟨s, hsRan, hprs⟩ := ZFSet.mem_sUnion.mp hpr
        obtain ⟨k, hks⟩ := mem_ran.mp hsRan
        have hsB : s ∈ rndBinSeqs.{u} := (ZFSet.pair_mem_prod.mp (hcFunc.1 hks)).2
        obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hmW ha, hb⟩
      · obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        have hCn1Ran : apply c (zfNat.{u} (nN + 1)) ∈ ran c := mem_ran.mpr ⟨zfNat (nN + 1),
          pair_apply_mem (isFunction_of_isFunc hcFunc)
            ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega (nN + 1))⟩
        obtain ⟨b, hnb⟩ := mem_dom.mp (hcStep nN).2.1
        refine ⟨b, ZFSet.mem_sUnion.mpr ⟨_, hCn1Ran, hnb⟩, fun b' hb' => ?_⟩
        obtain ⟨s', hs'Ran, hnb'⟩ := ZFSet.mem_sUnion.mp hb'
        obtain ⟨kW, hks'⟩ := mem_ran.mp hs'Ran
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcFunc.1 hks')).1
        have hs'Eq : s' = apply c (zfNat.{u} k) :=
          (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hks').symm
        subst hs'Eq
        let M_max := max (nN + 1) k
        have hIn1 := hcMono (nN + 1) M_max (le_max_left _ _) hnb
        have hIn2 := hcMono k M_max (le_max_right _ _) hnb'
        have hMaxB : apply c (zfNat.{u} M_max) ∈ rndBinSeqs.{u} :=
          apply_mem_codomain hcFunc (zfNat_mem_omega M_max)
        obtain ⟨_, _, hMaxF⟩ := mem_finSeqs.mp hMaxB
        exact (isFunction_of_isFunc hMaxF).2 _ b' b hIn2 hIn1
    refine ⟨x, mem_cantorRealsIn.mpr ⟨hxM, hxF⟩, fun T hTℱ hxT => ?_⟩
    obtain ⟨nW, hnW, hnT⟩ := hgSurj T hTℱ
    obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
    have hCn1B : apply c (zfNat.{u} (nN + 1)) ∈ rndBinSeqs.{u} :=
      apply_mem_codomain hcFunc (zfNat_mem_omega (nN + 1))
    have hCn1Sub : apply c (zfNat.{u} (nN + 1)) ⊆ x := fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨zfNat (nN + 1),
        pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega (nN + 1))⟩, hz⟩
    exact (hcStep nN).2.2 T hTℱ hnT (hxT _ hCn1B hCn1Sub)
  · push Not at hEmp
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem h0M),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    exact ⟨z0, hz0In, fun T hT => (hEmp T hT).elim⟩

/-- The closed singleton tree `{s ∈ 2^{<ω} | s ⊆ y}` of a Cantor real `y`. -/
private def singletonTree (y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => s ⊆ y) rndBinSeqs.{u}

private theorem singletonTree_mem {y : ZFSet.{u}} (hyM : y ∈ M) : singletonTree y ∈ M := by
  have hD1 := (PureDelta0.subset 0 1).toDefinable1 (M := M) [y] (by simp [hyM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) rndBinSeqs_mem

private theorem singletonTree_isNowhereDense {y : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    IsNowhereDenseTree (singletonTree y) := by
  classical
  refine ⟨ZFSet.sep_subset, fun s hs => ?_⟩
  obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
  have hdom : dom s = n := dom_eq_of_isFunc hsF
  obtain ⟨yb, hnyb, _⟩ := hyF.2 n hnW
  have hyb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hnyb)).2
  let b : ZFSet.{u} := if yb = ∅ then zfNat.{u} 1 else ∅
  have hb2 : b ∈ zfNat.{u} 2 := by
    dsimp only [b]; split_ifs
    · exact zfNat_mem_iff.mpr (by omega)
    · exact zero_mem_two
  refine ⟨insert (ZFSet.pair (dom s) b) s, extend_mem_rndBinSeqs hs hb2,
    fun _ h => ZFSet.mem_insert_iff.mpr (Or.inr h), fun hIn => ?_⟩
  have hSub := (ZFSet.mem_sep.mp hIn).2
  have hnbY : ZFSet.pair n b ∈ y := hSub (hdom ▸ ZFSet.mem_insert _ _)
  have hEq : b = yb := (isFunction_of_isFunc hyF).2 n b yb hnbY hnyb
  rcases eq_zero_or_one_of_mem_two hyb2 with hy0 | hy1
  · have hb1 : b = zfNat.{u} 1 := by simp only [b, hy0, ↓reduceIte]
    exact zfNat_zero_ne_one (hy0.symm.trans (hEq.symm.trans hb1))
  · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_one.symm
    have hb0 : b = ∅ := by simp only [b, hy1, hne, ↓reduceIte]
    exact zfNat_zero_ne_one (hb0.symm.trans (hEq.trans hy1))

/-- Helper: the ordinal successor of any element of `aleph1In M` belongs to `aleph1In M`. -/
private theorem insert_self_mem_aleph1In {β₀ : ZFSet.{u}} (hβ₀1 : β₀ ∈ aleph1In M) :
    insert β₀ β₀ ∈ aleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hβ₁M : insert β₀ β₀ ∈ M := TransitiveModel.insert_mem (hT hω1M hβ₀1) (hT hω1M hβ₀1)
  have hSingCnt : IsCountableIn M ({β₀} : ZFSet.{u}) :=
    ⟨{ZFSet.pair β₀ ∅}, TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (hT hω1M hβ₀1) (TransitiveModel.empty_mem M)),
      ⟨fun z hz => by
        rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.omega_zero⟩,
       fun x hx => by
        rw [ZFSet.mem_singleton.mp hx]
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
          fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ =>
        (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
  obtain ⟨α, hα1, hαGt⟩ := exists_upperBound_aleph1_of_countable
    (TransitiveModel.singleton_mem (hT hω1M hβ₀1))
    (fun z hz => ZFSet.mem_singleton.mp hz ▸ hβ₀1) hSingCnt
  have hβ₀α := hαGt β₀ (ZFSet.mem_singleton.mpr rfl)
  have hSub : insert β₀ β₀ ⊆ α := fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => h ▸ hβ₀α)
    (fun hz0 => (isOrdinal_aleph1In.mem hα1).isTransitive β₀ hβ₀α hz0)
  have hCnt := hasInjectionIn_trans hβ₁M (hT hω1M hα1) hW (hasInjectionIn_of_subset hβ₁M hSub)
    (hasInjectionIn_of_mem_cardSuccIn hW hα1)
  have hβ₁Ord : ZFSet.IsOrdinal (insert β₀ β₀) := ZFSet.isOrdinal_succ (isOrdinal_aleph1In.mem hβ₀1)
  rcases ZFSet.IsOrdinal.mem_trichotomous hβ₁Ord (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact hlt
  · exfalso
    have hInj : HasInjectionIn M (aleph1In M) ZFSet.omega.{u} := heq ▸ hCnt
    exact not_hasInjectionIn_cardSuccIn (M := M) hW hInj
  · exact (not_hasInjectionIn_cardSuccIn (M := M) hW (hasInjectionIn_trans hω1M hβ₁M hW
      (hasInjectionIn_of_subset hω1M (hβ₁Ord.isTransitive _ hgt)) hCnt)).elim

/-- Abstract CH diagonalization in `2^ω`: given a nonempty family `ℐ ∈ M` of size `≤ ℵ₁` and
a `Definable2 M` avoidance relation `Avoid x I` such that every countable subfamily of `ℐ` is
avoided by some `x ∈ 2^ω` and every `y ∈ 2^ω` fails to avoid some `I ∈ ℐ`, there exists an
uncountable `L ⊆ 2^ω` in `M` such that `{x ∈ L | ¬ Avoid x I}` is countable for every `I ∈ ℐ`. -/
private theorem chIn_exists_diagonal_set (hCH : CHIn M)
    {ℐ I₀ : ZFSet.{u}} (hℐM : ℐ ∈ M) (hI₀ : I₀ ∈ ℐ)
    (hℐInj1 : HasInjectionIn M ℐ (aleph1In M))
    {Avoid : ZFSet.{u} → ZFSet.{u} → Prop} (hAvDef : Definable2 M Avoid)
    (hCntAv : ∀ ℱ ∈ M, IsCountableIn M ℱ → ℱ ⊆ ℐ →
      ∃ x ∈ cantorRealsIn M, ∀ I ∈ ℱ, Avoid x I)
    (hSingCov : ∀ y ∈ cantorRealsIn M, ∃ I ∈ ℐ, ¬ Avoid y I) :
    ∃ L ∈ M, ¬ IsCountableIn M L ∧ L ⊆ cantorRealsIn M ∧
      ∀ I ∈ ℐ, IsCountableIn M (ZFSet.sep (fun x => ¬ Avoid x I) L) := by
  have hT := TransitiveModel.trans (M := M); have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨φ, hφM, hφFunc, hφSurj⟩ := hasSurjectionIn_of_hasInjectionIn hℐM hω1M hI₀ hℐInj1
  obtain ⟨w, hwM, hwInj⟩ := hasInjectionIn_trans cantorRealsIn_mem
    (TransitiveModel.powersetIn_mem hW) hω1M hasInjectionIn_cantorRealsIn_powerset_omega hCH
  let AvBefore (x α : ZFSet.{u}) : Prop := ∀ β ∈ α, ∀ I ∈ ℐ, ZFSet.pair β I ∈ φ → Avoid x I
  have hAvBeforeDef : Definable2 M AvBefore := (DefinablePred.ball hT 1
      (DefinablePred.ball_const hT hℐM ((Delta0Pred.pair_mem_const hT hNe hφM 1 0).toDefinable.imp
        (hAvDef.reindex (fun | 0 => 2 | 1 => 0 | n => n))))).of_iff fun ρ _ => by
    simp only [AvBefore, Function.comp_apply, envCons_zero, envCons_succ]
  let IsWitness (α x : ZFSet.{u}) : Prop :=
    AvBefore x α ∧ ∀ y ∈ cantorRealsIn M, AvBefore y α →
      ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
        ZFSet.pair x γ₁ ∈ w ∧ ZFSet.pair y γ₂ ∈ w ∧ γ₁ ⊆ γ₂
  have hWitDef : Definable2 M IsWitness := by
    have hCmp : DefinablePred M (fun ρ =>
        ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
          ZFSet.pair (ρ 2) γ₁ ∈ w ∧ ZFSet.pair (ρ 0) γ₂ ∈ w ∧ γ₁ ⊆ γ₂) :=
      DefinablePred.bex_const hT hω1M (DefinablePred.bex_const hT hω1M
        ((Delta0Pred.pair_mem_const hT hNe hwM 4 1).toDefinable.and
         ((Delta0Pred.pair_mem_const hT hNe hwM 2 0).toDefinable.and
          (Delta0Pred.subset hT hNe 1 0).toDefinable)))
    have hAllY : DefinablePred M (fun ρ =>
        ∀ y ∈ cantorRealsIn M, AvBefore y (ρ 0) →
          ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
            ZFSet.pair (ρ 1) γ₁ ∈ w ∧ ZFSet.pair y γ₂ ∈ w ∧ γ₁ ⊆ γ₂) :=
      DefinablePred.ball_const hT cantorRealsIn_mem
        ((hAvBeforeDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).imp hCmp)
    exact ((hAvBeforeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and hAllY).of_iff fun ρ _ => by
      simp only [IsWitness, Function.comp_apply]
  let L := ZFSet.sep (fun x => ∃ α ∈ aleph1In M, IsWitness α x) (cantorRealsIn M)
  have hLM : L ∈ M :=
    TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hT hω1M hWitDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) cantorRealsIn_mem
  have hExAt : ∀ α ∈ aleph1In M, ∃ x ∈ L, IsWitness α x ∧
      ∀ y ∈ cantorRealsIn M, AvBefore y α → apply w x ⊆ apply w y := by
    intro α hα1
    have hαM := hT hω1M hα1
    let ℱα := ran (restrict φ α)
    have hℱαM : ℱα ∈ M := ran_mem (restrict_mem hφM hαM)
    have hℱαCnt : IsCountableIn M ℱα := isCountableIn_of_hasSurjectionIn hℱαM hαM
      ⟨restrict φ α, restrict_mem hφM hαM,
        ⟨fun pr hpr => by
          obtain ⟨_, β, hβα, I, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hβα, mem_ran.mpr ⟨β, hpr⟩⟩,
         fun β hβα => by
          obtain ⟨I, hβI, hU⟩ := hφFunc.2 β (isOrdinal_aleph1In.isTransitive _ hα1 hβα)
          exact ⟨I, mem_restrict.mpr ⟨hβI, β, hβα, I, rfl⟩,
            fun I' hI' => hU I' (mem_restrict.mp hI').1⟩⟩,
        fun I hI => by
          obtain ⟨β, hβI⟩ := mem_ran.mp hI
          obtain ⟨_, β', hβ'α, _, hp⟩ := mem_restrict.mp hβI
          exact ⟨β, (ZFSet.pair_inj.mp hp).1 ▸ hβ'α, hβI⟩⟩
      (hasInjectionIn_of_mem_cardSuccIn hW hα1)
    have hℱαSub : ℱα ⊆ ℐ := fun I hI => by
      obtain ⟨β, hβI⟩ := mem_ran.mp hI
      exact (ZFSet.pair_mem_prod.mp (hφFunc.1 (mem_restrict.mp hβI).1)).2
    obtain ⟨x₀, hx₀C, hx₀Av⟩ := hCntAv ℱα hℱαM hℱαCnt hℱαSub
    have hx₀AvB : AvBefore x₀ α := fun β hβα I _ hβI =>
      hx₀Av I (mem_ran.mpr ⟨β, mem_restrict.mpr ⟨hβI, β, hβα, I, rfl⟩⟩)
    let S : Set Ordinal.{u} :=
      { rk | ∃ x ∈ cantorRealsIn M, AvBefore x α ∧ rk = (apply w x).rank }
    obtain ⟨x, hxC, hxAv, hxRk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨(apply w x₀).rank, x₀, hx₀C, hx₀AvB, rfl⟩
    have hMin : ∀ y ∈ cantorRealsIn M, AvBefore y α → apply w x ⊆ apply w y := by
      intro y hyC hyAv
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hxC))
          (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hyC)) with hlt | heq | hgt
      · exact (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hyC)).isTransitive _ hlt
      · rw [heq]
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨y, hyC, hyAv, rfl⟩ (hxRk ▸ ZFSet.rank_lt_of_mem hgt)).elim
    have hWit : IsWitness α x := ⟨hxAv, fun y hyC hyAv =>
      ⟨apply w x, apply_mem_codomain hwInj.1 hxC, apply w y, apply_mem_codomain hwInj.1 hyC,
        pair_apply_mem (isFunction_of_isFunc hwInj.1) ((dom_eq_of_isFunc hwInj.1).symm ▸ hxC),
        pair_apply_mem (isFunction_of_isFunc hwInj.1) ((dom_eq_of_isFunc hwInj.1).symm ▸ hyC),
        hMin y hyC hyAv⟩⟩
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hxC, α, hα1, hWit⟩, hWit, hMin⟩
  refine ⟨L, hLM, ?_, ZFSet.sep_subset, ?_⟩
  · -- `L` is uncountable: map each `y ∈ L` to the least `β ∈ ω₁` with `¬ Avoid y (φ β)`.
    intro hLCnt
    let PickRel (y β : ZFSet.{u}) : Prop :=
      (∃ I ∈ ℐ, ZFSet.pair β I ∈ φ ∧ ¬ Avoid y I) ∧
      ∀ β' ∈ β, ∀ I ∈ ℐ, ZFSet.pair β' I ∈ φ → Avoid y I
    have hPickDef : Definable2 M PickRel := by
      have h1 : DefinablePred M (fun ρ => ∃ I ∈ ℐ, ZFSet.pair (ρ 1) I ∈ φ ∧ ¬ Avoid (ρ 0) I) :=
        DefinablePred.bex_const hT hℐM
          ((Delta0Pred.pair_mem_const hT hNe hφM 2 0).toDefinable.and
            (hAvDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not)
      exact (h1.and hAvBeforeDef).of_iff fun ρ _ => by
        simp only [PickRel, AvBefore]
    let pick := ZFSet.pairSep PickRel L (aleph1In M)
    have hPickM : pick ∈ M := TransitiveModel.pairSep_mem hPickDef hLM hω1M
    have hPickFunc : ZFSet.IsFunc L (aleph1In M) pick := by
      refine ⟨fun pr hpr => let ⟨y, hy, β, hβ, hp, _⟩ := ZFSet.mem_pairSep.mp hpr
          hp ▸ ZFSet.pair_mem_prod.mpr ⟨hy, hβ⟩, fun y hyL => ?_⟩
      obtain ⟨I, hIℐ, hNotAv⟩ := hSingCov y (ZFSet.sep_subset hyL)
      obtain ⟨β₀, hβ₀1, hβ₀φ⟩ := hφSurj I hIℐ
      let S : Set Ordinal.{u} :=
        { rk | ∃ β ∈ aleph1In M, (∃ I' ∈ ℐ, ZFSet.pair β I' ∈ φ ∧ ¬ Avoid y I') ∧ rk = β.rank }
      obtain ⟨β, hβ1, hβEx, hβRk⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β₀.rank, β₀, hβ₀1, ⟨I, hIℐ, hβ₀φ, hNotAv⟩, rfl⟩
      have hMin : ∀ β' ∈ β, ∀ I' ∈ ℐ, ZFSet.pair β' I' ∈ φ → Avoid y I' := by
        intro β' hβ' I' hI' hβ'I'
        by_contra hNo
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β', isOrdinal_aleph1In.isTransitive _ hβ1 hβ', ⟨I', hI', hβ'I', hNo⟩, rfl⟩
          (hβRk ▸ ZFSet.rank_lt_of_mem hβ')
      refine ⟨β, ZFSet.mem_pairSep.mpr ⟨y, hyL, β, hβ1, rfl, hβEx, hMin⟩, fun β' hβ' => ?_⟩
      obtain ⟨_, _, _, hβ'1, hp, ⟨I', hI', hβ'I', hNo'⟩, hMin'⟩ := ZFSet.mem_pairSep.mp hβ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ'1)
          (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
      · exact (hNo' (hMin β' hlt I' hI' hβ'I')).elim
      · exact heq
      · obtain ⟨I₁, hI₁, hβI₁, hNo₁⟩ := hβEx
        exact (hNo₁ (hMin' β hgt I₁ hI₁ hβI₁)).elim
    let B := ran pick
    have hBM : B ∈ M := ran_mem hPickM
    have hBSub : B ⊆ aleph1In M := fun β hβ => by
      obtain ⟨y, hyβ⟩ := mem_ran.mp hβ
      exact (ZFSet.pair_mem_prod.mp (hPickFunc.1 hyβ)).2
    have hBCnt : IsCountableIn M B := isCountableIn_of_hasSurjectionIn hBM hLM
      ⟨pick, hPickM, ⟨fun pr hpr => by
        obtain ⟨y, hy, β, _, rfl⟩ := ZFSet.mem_prod.mp (hPickFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hy, mem_ran.mpr ⟨y, hpr⟩⟩, hPickFunc.2⟩,
       fun β hβ => let ⟨y, hyβ⟩ := mem_ran.mp hβ
        ⟨y, (ZFSet.pair_mem_prod.mp (hPickFunc.1 hyβ)).1, hyβ⟩⟩ hLCnt
    obtain ⟨α, hα1, hαGt⟩ := exists_upperBound_aleph1_of_countable hBM hBSub hBCnt
    obtain ⟨x, hxL, hxWit, _⟩ := hExAt α hα1
    obtain ⟨β, hxβ, _⟩ := hPickFunc.2 x hxL
    obtain ⟨_, _, _, _, hp, ⟨I, hIℐ, hβI, hNotAv⟩, _⟩ := ZFSet.mem_pairSep.mp hxβ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hNotAv (hxWit.1 β (hαGt β (mem_ran.mpr ⟨x, hxβ⟩)) I hIℐ hβI)
  · -- For every `I ∈ ℐ`, `{x ∈ L | ¬ Avoid x I}` is covered by `{x_α | α ∈ β₀ + 1}`.
    intro I hIℐ
    obtain ⟨β₀, hβ₀1, hβ₀φ⟩ := hφSurj I hIℐ
    have hSM : ZFSet.sep (fun x => ¬ Avoid x I) L ∈ M :=
      TransitiveModel.sep_mem_of_definable
        ((((hAvDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec (hT hℐM hIℐ)).not).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hLM
    let β₁ := insert β₀ β₀
    have hβ₁M : β₁ ∈ M := TransitiveModel.insert_mem (hT hω1M hβ₀1) (hT hω1M hβ₀1)
    have hβ₁In1 : β₁ ∈ aleph1In M := insert_self_mem_aleph1In hβ₀1
    let eval := ZFSet.pairSep IsWitness β₁ L
    have hEvalM : eval ∈ M := TransitiveModel.pairSep_mem hWitDef hβ₁M hLM
    have hEvalFunc : ZFSet.IsFunc β₁ L eval := by
      refine ⟨fun pr hpr => let ⟨α, hα, x, hx, hp, _⟩ := ZFSet.mem_pairSep.mp hpr
          hp ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩, fun α hαβ₁ => ?_⟩
      obtain ⟨x, hxL, hxWit, hxMin⟩ := hExAt α (isOrdinal_aleph1In.isTransitive _ hβ₁In1 hαβ₁)
      refine ⟨x, ZFSet.mem_pairSep.mpr ⟨α, hαβ₁, x, hxL, rfl, hxWit⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, hx'L, hp, hx'Wit⟩ := ZFSet.mem_pairSep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hxC : x ∈ cantorRealsIn M := ZFSet.sep_subset hxL
      have hx'C : x' ∈ cantorRealsIn M := ZFSet.sep_subset hx'L
      obtain ⟨γ₁, _, γ₂, _, hx'γ₁, hxγ₂, hγ₁₂⟩ := hx'Wit.2 x hxC hxWit.1
      have h1 : apply w x' ⊆ apply w x := by
        rw [apply_eq_of_mem (isFunction_of_isFunc hwInj.1) hx'γ₁,
          apply_eq_of_mem (isFunction_of_isFunc hwInj.1) hxγ₂]
        exact hγ₁₂
      have h2 := hxMin x' hx'C hx'Wit.1
      exact hwInj.apply_inj hx'C hxC (ZFSet.ext fun z => ⟨fun h => h1 h, fun h => h2 h⟩)
    have hSSubRan : ZFSet.sep (fun x => ¬ Avoid x I) L ⊆ ran eval := by
      intro x hxS
      obtain ⟨hxL, hNotAv⟩ := ZFSet.mem_sep.mp hxS
      obtain ⟨_, α, hα1, hxWit⟩ := ZFSet.mem_sep.mp hxL
      have hαInβ₁ : α ∈ β₁ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
            (isOrdinal_aleph1In.mem hβ₀1) with hlt | heq | hgt
        · exact ZFSet.mem_insert_iff.mpr (Or.inr hlt)
        · exact heq ▸ ZFSet.mem_insert _ _
        · exact (hNotAv (hxWit.1 β₀ hgt I hIℐ hβ₀φ)).elim
      exact mem_ran.mpr ⟨α, ZFSet.mem_pairSep.mpr ⟨α, hαInβ₁, x, hxL, rfl, hxWit⟩⟩
    have hRanCnt := isCountableIn_of_hasSurjectionIn (ran_mem hEvalM) hβ₁M
      ⟨eval, hEvalM, ⟨fun pr hpr =>
        let ⟨α, hα, _, _, hE⟩ := ZFSet.mem_prod.mp (hEvalFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩, hEvalFunc.2⟩,
       fun x hx => let ⟨α, hαx⟩ := mem_ran.mp hx
        ⟨α, (ZFSet.pair_mem_prod.mp (hEvalFunc.1 hαx)).1, hαx⟩⟩
      (hasInjectionIn_of_mem_cardSuccIn hW hβ₁In1)
    exact hasInjectionIn_trans hSM (ran_mem hEvalM) hW
      (hasInjectionIn_of_subset hSM hSSubRan) hRanCnt

/-- **ZFC implication (`CH → ExistsLuzinSet`)**: under `CHIn M`, there exists a Luzin set in
`2^ω` inside `M`. -/
theorem chIn_implies_existsLuzinSetIn (hCH : CHIn M) : ExistsLuzinSetIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let 𝒩 := ZFSet.sep (fun T => ∀ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ t ∉ T) PowB
  have h𝒩M : 𝒩 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ s ∈ ρ 1, ∃ t ∈ ρ 1, s ⊆ t ∧ t ∉ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.bex 2 ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not))
    have hD1 := hRaw.toDefinable1 (M := M) [rndBinSeqs.{u}] (by simp [hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPowB
  have hMem𝒩 : ∀ T, T ∈ 𝒩 ↔ T ∈ M ∧ IsNowhereDenseTree T := fun T => by
    constructor
    · intro hT; obtain ⟨hTP, hNwd⟩ := ZFSet.mem_sep.mp hT
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      exact ⟨hTM, hTSub, hNwd⟩
    · rintro ⟨hTM, hTSub, hNwd⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hTM, hTSub⟩, hNwd⟩
  have h0𝒩 : (∅ : ZFSet.{u}) ∈ 𝒩 := (hMem𝒩 ∅).mpr
    ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
     fun s hs => ⟨s, hs, fun _ h => h, ZFSet.notMem_empty s⟩⟩
  have h𝒩Inj1 : HasInjectionIn M 𝒩 (aleph1In M) :=
    hasInjectionIn_trans h𝒩M (TransitiveModel.powersetIn_mem hW) aleph1In_mem
      (hasInjectionIn_trans h𝒩M hPowB (TransitiveModel.powersetIn_mem hW)
        (hasInjectionIn_of_subset h𝒩M ZFSet.sep_subset)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs)) hCH
  have hAvDef : Definable2 M (fun x T => ¬ InTreeBody x T) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 2, s ⊆ ρ 0 ∧ s ∉ ρ 1) :=
      PureDelta0.bex 2 ((PureDelta0.subset 0 1).and (PureDelta0.mem 0 2).not)
    exact (hRaw.toDefinable2 (M := M) [rndBinSeqs.{u}] (by simp [hB])).of_iff fun ρ _ => by
      simp only [InTreeBody, not_forall, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun _ => by tauto
  obtain ⟨L, hLM, hLUnc, hLSub, hLMeet⟩ := chIn_exists_diagonal_set hCH h𝒩M h0𝒩 h𝒩Inj1 hAvDef
    (fun ℱ hℱM hℱCnt hℱSub => baire_avoid_countable_nwd hℱM hℱCnt fun T hT =>
      ((hMem𝒩 T).mp (hℱSub hT)).2)
    (fun y hy => ⟨singletonTree y, (hMem𝒩 _).mpr
      ⟨singletonTree_mem (mem_cantorRealsIn.mp hy).1,
       singletonTree_isNowhereDense (mem_cantorRealsIn.mp hy).2⟩,
      fun hNot => hNot fun s hs hsy => ZFSet.mem_sep.mpr ⟨hs, hsy⟩⟩)
  refine ⟨L, hLM, hLUnc, hLSub, fun T hTM hTNwd => ?_⟩
  have hEq : ZFSet.sep (fun x => ¬ ¬ InTreeBody x T) L = ZFSet.sep (fun x => InTreeBody x T) L := by
    ext x; simp only [ZFSet.mem_sep, not_not]
  exact hEq ▸ hLMeet T ((hMem𝒩 T).mpr ⟨hTM, hTNwd⟩)

/-! ### Part 2B: `CH → ExistsSierpinskiSetIn` -/

/-- The pruned tree `avoidPrefixTree y k`: finite binary sequences `s` that, once they reach
length `k + 1`, disagree with `y` at some coordinate `i ≤ k`. -/
private def avoidPrefixTree (y k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s =>
    (∀ i ∈ insert k k, i ∈ dom s) → ∃ i ∈ insert k k, bitsDifferAt s y i) rndBinSeqs.{u}

private theorem avoidPrefixTree_mem {y k : ZFSet.{u}}
    (hyM : y ∈ M) (hkW : k ∈ ZFSet.omega.{u}) : avoidPrefixTree y k ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hk1M : insert k k ∈ M := TransitiveModel.trans hW (ZFSet.omega_succ hkW)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) →
        ∃ i ∈ ρ 1, (ZFSet.pair i (ρ 2) ∈ ρ 0 ∧ ZFSet.pair i (ρ 3) ∈ ρ 4) ∨
          (ZFSet.pair i (ρ 3) ∈ ρ 0 ∧ ZFSet.pair i (ρ 2) ∈ ρ 4)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp
      (PureDelta0.bex 1 (((PureDelta0.pair_mem 0 3 1).and (PureDelta0.pair_mem 0 4 5)).or
        ((PureDelta0.pair_mem 0 4 1).and (PureDelta0.pair_mem 0 3 5))))
  have hD1 := hRaw.toDefinable1 (M := M) [insert k k, zfNat.{u} 1, ∅, y]
    (by simp [hk1M, h1M, h0M, hyM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [bitsDifferAt, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

private theorem avoidPrefixTree_isPrunedTree {y k : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    rndIsPrunedTree (avoidPrefixTree y k) := by
  classical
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
    refine ZFSet.mem_sep.mpr ⟨hResB, fun hAll => ?_⟩
    obtain ⟨i, hi, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 fun j hj => hSub (hDomRes ▸ hAll j hj)
    have him : i ∈ m := hDomRes ▸ hAll i hi
    refine ⟨i, hi, ?_⟩
    rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
    · exact Or.inl ⟨mem_restrict.mpr ⟨h1, i, him, zfNat 1, rfl⟩, h0⟩
    · exact Or.inr ⟨mem_restrict.mpr ⟨h0, i, him, ∅, rfl⟩, h1⟩
  · refine ZFSet.mem_sep.mpr ⟨h0B, fun hAll => ?_⟩
    obtain ⟨_, h⟩ := mem_dom.mp (hAll k (ZFSet.mem_insert k k))
    exact (ZFSet.notMem_empty _ h).elim
  · have hsB := (ZFSet.mem_sep.mp hs).1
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
        rw [hb1]; exact Or.inl ⟨hdomS ▸ ZFSet.mem_insert _ _, hy0 ▸ hnyb⟩
      · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_one.symm
        have hb0 : b = ∅ := by simp only [b, hy1, hne, ↓reduceIte]
        rw [hb0]; exact Or.inr ⟨hdomS ▸ ZFSet.mem_insert _ _, hy1 ▸ hnyb⟩
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs hsB hb2, fun hAll => ?_⟩⟩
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
    by_cases hOld : ∀ i ∈ insert k k, i ∈ dom s
    · obtain ⟨i, hi, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 hOld
      refine ⟨i, hi, ?_⟩
      rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
      · exact Or.inl ⟨ZFSet.mem_insert_iff.mpr (Or.inr h1), h0⟩
      · exact Or.inr ⟨ZFSet.mem_insert_iff.mpr (Or.inr h0), h1⟩
    · push Not at hOld
      obtain ⟨i, hi, hiNotS⟩ := hOld
      have hiEq : i = n := (ZFSet.mem_insert_iff.mp (hDomIns ▸ hAll i hi)).resolve_right
        (fun h => hiNotS (hdomS.symm ▸ h))
      exact ⟨n, hiEq ▸ hi, hDiffN⟩

private theorem avoidPrefixTree_density {y : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) (k n : ℕ) :
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (avoidPrefixTree y (zfNat.{u} k)) n).card := by
  classical
  let L := cantorLevelSet (avoidPrefixTree y (zfNat.{u} k)) n
  let yBool (a : Fin n) : Bool := decide (ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∈ y)
  have hyBoolSpec : ∀ a : Fin n,
      ZFSet.pair (zfNat.{u} a.val) (if yBool a then zfNat.{u} 1 else ∅) ∈ y := by
    intro a
    obtain ⟨b, hab, _⟩ := hyF.2 (zfNat a.val) (zfNat_mem_omega a.val)
    have hb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hab)).2
    rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∉ y := fun h1 =>
        zfNat_zero_ne_one ((isFunction_of_isFunc hyF).2 _ _ _ hab h1)
      simp only [yBool, hNot1, decide_false, Bool.false_eq_true, ↓reduceIte]
      exact hab
    · simp only [yBool, hab, decide_true, ↓reduceIte]
  have hSplit : (Finset.univ \ L).card + L.card = 2 ^ n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
    have hLe : L.card ≤ Fintype.card (Fin n → Bool) :=
      (Finset.card_le_card (Finset.subset_univ L)).trans (by simp)
    have hCard : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
    omega
  by_cases hkn : k + 1 ≤ n
  · let Bad : Finset (Fin n → Bool) :=
      Finset.univ.filter fun f => ∀ i : Fin (k + 1),
        f ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ = yBool ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩
    have hSub : Finset.univ \ L ⊆ Bad := by
      intro f hf
      have hfNotL : f ∉ L := (Finset.mem_sdiff.mp hf).2
      have hBin : rndOfFinBool.{u} f ∈ rndBinSeqs.{u} :=
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩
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
      have hNotIn : rndOfFinBool.{u} f ∉ avoidPrefixTree y (zfNat.{u} k) := fun hIn =>
        hfNotL (Finset.mem_filter.mpr ⟨Finset.mem_univ f, hEqSep ▸ hIn⟩)
      have hNotCond : ¬ ((∀ i ∈ insert (zfNat.{u} k) (zfNat k), i ∈ dom (rndOfFinBool.{u} f)) →
          ∃ i ∈ insert (zfNat.{u} k) (zfNat k), bitsDifferAt (rndOfFinBool.{u} f) y i) :=
        fun h => hNotIn (ZFSet.mem_sep.mpr ⟨hBin, h⟩)
      push Not at hNotCond
      obtain ⟨_, hNoDiff⟩ := hNotCond
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ f, fun i => ?_⟩
      let af : Fin n := ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩
      have hNotD := hNoDiff (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
      have hfPair : ZFSet.pair (zfNat.{u} af.val) (if f af then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} f := (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨af, rfl, rfl⟩
      have hyPair := hyBoolSpec af
      cases hfa : f af <;> cases hya : yBool af
      · rfl
      · exfalso; apply hNotD; right; rw [hfa] at hfPair; rw [hya] at hyPair; exact ⟨hfPair, hyPair⟩
      · exfalso; apply hNotD; left; rw [hfa] at hfPair; rw [hya] at hyPair; exact ⟨hfPair, hyPair⟩
      · rfl
    let rest : Finset (Fin n) := Finset.univ.filter fun a : Fin n => k + 1 ≤ a.val
    have hRestCard : rest.card = n - (k + 1) := by
      let blk : Finset (Fin n) := Finset.univ.filter fun a : Fin n => a.val < k + 1
      have hRestEq : rest = Finset.univ \ blk := by
        ext a; simp only [rest, blk, Finset.mem_filter, Finset.mem_sdiff, Finset.mem_univ,
          true_and, not_lt]
      have hBlkCard : blk.card = k + 1 := by
        have hEq : blk = Finset.univ.image (fun i : Fin (k + 1) =>
            (⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ : Fin n)) := by
          ext a; simp only [blk, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
          exact ⟨fun ha => ⟨⟨a.val, ha⟩, Fin.ext rfl⟩, fun ⟨i, hi⟩ => hi ▸ i.isLt⟩
        rw [hEq, Finset.card_image_of_injective _ (show Function.Injective (fun i : Fin (k + 1) =>
          (⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ : Fin n)) from
          fun i₁ i₂ h => Fin.ext (by
            have hv := congrArg Fin.val h
            exact hv))]
        simp
      rw [hRestEq, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
        Fintype.card_fin, hBlkCard]
    let proj : (Fin n → Bool) → (rest → Bool) := fun f a => f a.val
    have hProjInj : Set.InjOn proj (Bad : Set (Fin n → Bool)) := by
      intro f₁ hf₁ f₂ hf₂ heq; funext a
      by_cases ha : a.val < k + 1
      · exact ((Finset.mem_filter.mp hf₁).2 ⟨a.val, ha⟩).trans
          ((Finset.mem_filter.mp hf₂).2 ⟨a.val, ha⟩).symm
      · exact congrFun heq ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ a, Nat.le_of_not_lt ha⟩⟩
    have hBadCard : Bad.card ≤ 2 ^ (n - (k + 1)) := by
      calc Bad.card = (Bad.image proj).card := (Finset.card_image_of_injOn hProjInj).symm
        _ ≤ (Finset.univ : Finset (rest → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
        _ = 2 ^ rest.card := by simp
        _ = 2 ^ (n - (k + 1)) := by rw [hRestCard]
    have hBound : (k + 1) * (Finset.univ \ L).card ≤ 2 ^ n := by
      calc (k + 1) * (Finset.univ \ L).card
          ≤ 2 ^ (k + 1) * 2 ^ (n - (k + 1)) :=
            Nat.mul_le_mul (succ_le_two_pow_succ k) ((Finset.card_le_card hSub).trans hBadCard)
        _ = 2 ^ ((k + 1) + (n - (k + 1))) := (pow_add 2 _ _).symm
        _ = 2 ^ n := by congr 1; omega
    nlinarith
  · have hAllIn : (Finset.univ \ L).card = 0 := by
      rw [Finset.card_eq_zero, Finset.sdiff_eq_empty_iff_subset]
      intro f _
      have hBin : rndOfFinBool.{u} f ∈ rndBinSeqs.{u} :=
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩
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
      refine Finset.mem_filter.mpr
        ⟨Finset.mem_univ f, hEqSep ▸ ZFSet.mem_sep.mpr ⟨hBin, fun h => ?_⟩⟩
      have hkDom : zfNat.{u} k ∈ dom (rndOfFinBool.{u} f) := h (zfNat k) (ZFSet.mem_insert _ _)
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc f)] at hkDom
      have := zfNat_mem_iff.mp hkDom; omega
    nlinarith

private theorem exists_avoidPrefixCode {y : ZFSet.{u}} (hy : y ∈ cantorRealsIn M) :
    ∃ c ∈ M, IsNullCodeIn M c ∧ InNullCode y c := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  obtain ⟨hyM, hyF⟩ := mem_cantorRealsIn.mp hy
  let c := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB,
      pr = ZFSet.pair k T ∧ T = avoidPrefixTree y k) (ZFSet.prod ZFSet.omega.{u} PowB)
  have hcM : c ∈ M := by
    -- Env: `0=pr, 1=ω, 2=PowB, 3=1, 4=∅, 5=y, 6=B`
    -- After bex 1 (k), bex 3 (T), bex 3 (k1):
    -- `0=k1, 1=T, 2=k, 3=pr, 4=ω, 5=PowB, 6=1, 7=∅, 8=y, 9=B`
    -- Core on `s` (after ball 1/9):
    -- `0=s, 1=k1, 2=T, 3=k, 4=pr, 5=ω, 6=PowB, 7=1, 8=∅, 9=y, 10=B`
    have hCore : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) →
          ∃ i ∈ ρ 1, (ZFSet.pair i (ρ 7) ∈ ρ 0 ∧ ZFSet.pair i (ρ 8) ∈ ρ 9) ∨
            (ZFSet.pair i (ρ 8) ∈ ρ 0 ∧ ZFSet.pair i (ρ 7) ∈ ρ 9)) :=
      (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp
        (PureDelta0.bex 1 (((PureDelta0.pair_mem 0 8 1).and (PureDelta0.pair_mem 0 9 10)).or
          ((PureDelta0.pair_mem 0 9 1).and (PureDelta0.pair_mem 0 8 10))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair k T ∧
          ∃ k1 ∈ ρ 1, k1 = insert k k ∧
            (∀ s ∈ T, (∀ i ∈ k1, i ∈ dom s) →
              ∃ i ∈ k1, (ZFSet.pair i (ρ 3) ∈ s ∧ ZFSet.pair i (ρ 4) ∈ ρ 5) ∨
                (ZFSet.pair i (ρ 4) ∈ s ∧ ZFSet.pair i (ρ 3) ∈ ρ 5)) ∧
            (∀ s ∈ ρ 6, ((∀ i ∈ k1, i ∈ dom s) →
              ∃ i ∈ k1, (ZFSet.pair i (ρ 3) ∈ s ∧ ZFSet.pair i (ρ 4) ∈ ρ 5) ∨
                (ZFSet.pair i (ρ 4) ∈ s ∧ ZFSet.pair i (ρ 3) ∈ ρ 5)) → s ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
          ((PureDelta0.ball 1 hCore).and
           (PureDelta0.ball 9 (hCore.imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, PowB, zfNat.{u} 1, ∅, y, rndBinSeqs.{u}]
      (by simp [hW, hPowB, h1M, h0M, hyM, hB])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hW hPowB)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hkW =>
      exists_congr fun T => and_congr_right fun hTP => and_congr_right fun _ => ?_
    have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTP).2
    constructor
    · rintro ⟨k1, _, rfl, h1, h2⟩
      exact ZFSet.ext fun s =>
        ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
         fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · rintro rfl
      exact ⟨insert k k, ZFSet.omega_succ hkW, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hcF : ZFSet.IsFunc ZFSet.omega.{u} PowB c := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    have hTP : avoidPrefixTree y k ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨avoidPrefixTree_mem hyM hkW, ZFSet.sep_subset⟩
    refine ⟨avoidPrefixTree y k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hTP⟩,
      k, hkW, _, hTP, rfl, rfl⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hTEq
  have hcApp : ∀ k : ℕ, apply c (zfNat.{u} k) = avoidPrefixTree y (zfNat.{u} k) := fun k => by
    have hTP : avoidPrefixTree y (zfNat.{u} k) ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨avoidPrefixTree_mem hyM (zfNat_mem_omega k), ZFSet.sep_subset⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hcF) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hTP⟩, zfNat k, zfNat_mem_omega k, _, hTP,
        rfl, rfl⟩)
  refine ⟨c, hcM, ⟨(TransitiveModel.mem_funsIn hW hPowB).mpr ⟨hcM, hcF⟩, fun k => by
    rw [hcApp k]
    exact ⟨avoidPrefixTree_isPrunedTree hyF,
      fun n => avoidPrefixTree_density hyF k n⟩⟩, fun k hyIn => ?_⟩
  rw [hcApp k] at hyIn
  have hResIn := hyIn _ (restrict_mem_rndBinSeqs_of_cantor hyF (k + 1))
    (fun _ h => (mem_restrict.mp h).1)
  have hDomRes : ∀ i ∈ zfNat.{u} (k + 1), i ∈ dom (restrict y (zfNat.{u} (k + 1))) := fun i hi => by
    obtain ⟨b, hib, _⟩ := hyF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hi)
    exact mem_dom.mpr ⟨b, mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩⟩
  obtain ⟨i, _, hDiff⟩ := (ZFSet.mem_sep.mp hResIn).2 hDomRes
  rcases hDiff with ⟨h1r, h0y⟩ | ⟨h0r, h1y⟩
  · exact zfNat_zero_ne_one ((isFunction_of_isFunc hyF).2 i ∅ (zfNat 1) h0y (mem_restrict.mp h1r).1)
  · exact zfNat_zero_ne_one ((isFunction_of_isFunc hyF).2 i ∅ (zfNat 1) (mem_restrict.mp h0r).1 h1y)

/-- Finite-level cardinality bridge for `k * 2 ^ n ≤ (k + 1) * |cantorLevelSet T n|`. -/
private theorem hasRatioInj_iff {T : ZFSet.{u}} (hTM : T ∈ M) (k n : ℕ) :
    HasInjectionIn M (ZFSet.prod (zfNat.{u} k) (rndLevel (zfNat.{u} n)))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet T n).card := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hkM := TransitiveModel.trans hW (zfNat_mem_omega k)
  have hk1M := TransitiveModel.trans hW (zfNat_mem_omega (k + 1))
  have hLnM := rndLevel_mem (M := M) (zfNat_mem_omega n)
  have hTLnM := TransitiveModel.inter_mem hTM hLnM
  have hEqSep : ∀ f : Fin n → Bool, rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ i : Fin n,
      pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
      (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := fun f => by
    apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
    · intro hpr
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
      obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
      cases f i <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
    · rintro ⟨_, i, rfl⟩
      exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩
  let eA : Fin (k * 2 ^ n) ≃ Fin k × (Fin n → Bool) :=
    (finCongr (by simp [Fintype.card_pi, Fintype.card_bool])).trans
      (Fintype.equivFin (Fin k × (Fin n → Bool))).symm
  let eB : Fin ((k + 1) * (cantorLevelSet T n).card) ≃
      Fin (k + 1) × { f : Fin n → Bool // f ∈ cantorLevelSet T n } :=
    (finCongr (by simp)).trans
      (Fintype.equivFin (Fin (k + 1) × { f : Fin n → Bool // f ∈ cantorLevelSet T n })).symm
  refine rnd_hasInjectionIn_of_fin_card (TransitiveModel.prod_mem hkM hLnM)
    (TransitiveModel.prod_mem hk1M hTLnM)
    (fun i => ZFSet.pair (zfNat.{u} (eA i).1.val) (rndOfFinBool.{u} (eA i).2))
    (fun i₁ i₂ h => eA.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).1))
      (rndOfFinBool_injective (ZFSet.pair_inj.mp h).2)))
    (fun x => ⟨fun hx => by
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha)
      obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
      exact ⟨eA.symm (⟨av, zfNat_mem_iff.mp ha⟩, f), by simp⟩,
     fun ⟨i, hi⟩ => hi ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eA i).1.isLt,
       (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc _)⟩⟩)
    (fun j => ZFSet.pair (zfNat.{u} (eB j).1.val) (rndOfFinBool.{u} (eB j).2.val))
    (fun j₁ j₂ h => eB.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).1))
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp h).2))))
    (fun y => ⟨fun hy => by
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨bv, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb)
      obtain ⟨htT, htL⟩ := ZFSet.mem_inter.mp ht
      obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp htL)
      have hfL : f ∈ cantorLevelSet T n :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ f, (hEqSep f) ▸ htT⟩
      exact ⟨eB.symm (⟨bv, zfNat_mem_iff.mp hb⟩, ⟨f, hfL⟩), by simp⟩,
     fun ⟨j, hj⟩ => hj ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eB j).1.isLt,
       ZFSet.mem_inter.mpr ⟨(hEqSep _).symm ▸ (Finset.mem_filter.mp (eB j).2.property).2,
         (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc _)⟩⟩⟩)

/-- `PureDelta0` predicate for `HasInjectionIn M (k × rndLevel n) ((k+1) × (T ∩ rndLevel n))`.
Env: `0=T, 1=k, 2=n, 3=ω, 4=B, 5=WSet, 6=FSet`. -/
private theorem pureDelta0_hasRatioInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ 6,
        (∀ pr ∈ f, ∃ p ∈ ρ 5, ∃ q ∈ ρ 5, pr = ZFSet.pair p q ∧
          (∃ a ∈ ρ 1, ∃ s ∈ ρ 4, p = ZFSet.pair a s ∧ dom s = ρ 2) ∧
          (∃ b ∈ ρ 3, ∃ t ∈ ρ 0, q = ZFSet.pair b t ∧ (b ∈ ρ 1 ∨ b = ρ 1) ∧ dom t = ρ 2)) ∧
        (∀ p ∈ ρ 5, (∃ a ∈ ρ 1, ∃ s ∈ ρ 4, p = ZFSet.pair a s ∧ dom s = ρ 2) →
          ∃ q ∈ ρ 5, ZFSet.pair p q ∈ f) ∧
        (∀ p ∈ ρ 5, ∀ q₁ ∈ ρ 5, ∀ q₂ ∈ ρ 5,
          ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
        (∀ p₁ ∈ ρ 5, ∀ p₂ ∈ ρ 5, ∀ q ∈ ρ 5,
          ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂)) := by
  -- Inside `bex 6 (f)`: `0=f, 1=T, 2=k, 3=n, 4=ω, 5=B, 6=WSet, 7=FSet`
  -- `hInA pIdx`: `∃ a ∈ σ (k), ∃ s ∈ σ (B), σ pIdx = pair a s ∧ dom s = σ n`
  have hInA (p k n B : ℕ) : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ a ∈ σ k, ∃ s ∈ σ B, σ p = ZFSet.pair a s ∧ dom s = σ n) :=
    PureDelta0.bex k (PureDelta0.bex (B + 1)
      ((PureDelta0.isPair 1 0 (p + 2)).and (rnd_pureDelta0_domEq 0 (n + 2))))
  have hInB (q T k n ω : ℕ) : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ b ∈ σ ω, ∃ t ∈ σ T, σ q = ZFSet.pair b t ∧ (b ∈ σ k ∨ b = σ k) ∧ dom t = σ n) :=
    PureDelta0.bex ω (PureDelta0.bex (T + 1)
      ((PureDelta0.isPair 1 0 (q + 2)).and
        (((PureDelta0.mem 1 (k + 2)).or (PureDelta0.eq 1 (k + 2))).and
          (rnd_pureDelta0_domEq 0 (n + 2)))))
  have hC1 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ σ 0, ∃ p ∈ σ 6, ∃ q ∈ σ 6, pr = ZFSet.pair p q ∧
        (∃ a ∈ σ 2, ∃ s ∈ σ 5, p = ZFSet.pair a s ∧ dom s = σ 3) ∧
        (∃ b ∈ σ 4, ∃ t ∈ σ 1, q = ZFSet.pair b t ∧ (b ∈ σ 2 ∨ b = σ 2) ∧ dom t = σ 3)) :=
    PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 2).and
      ((hInA 1 5 6 8).and (hInB 0 4 5 6 7)))))
  have hC2 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p ∈ σ 6, (∃ a ∈ σ 2, ∃ s ∈ σ 5, p = ZFSet.pair a s ∧ dom s = σ 3) →
        ∃ q ∈ σ 6, ZFSet.pair p q ∈ σ 0) :=
    PureDelta0.ball 6 ((hInA 0 3 4 6).imp (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 2)))
  have hC3 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p ∈ σ 6, ∀ q₁ ∈ σ 6, ∀ q₂ ∈ σ 6,
        ZFSet.pair p q₁ ∈ σ 0 → ZFSet.pair p q₂ ∈ σ 0 → q₁ = q₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p₁ ∈ σ 6, ∀ p₂ ∈ σ 6, ∀ q ∈ σ 6,
        ZFSet.pair p₁ q ∈ σ 0 → ZFSet.pair p₂ q ∈ σ 0 → p₁ = p₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4)))

private theorem hasRatioInj_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs.{u})
    (k n : ℕ) :
    HasInjectionIn M (ZFSet.prod (zfNat.{u} k) (rndLevel (zfNat.{u} n)))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    ∃ f ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
          (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
      (∀ pr ∈ f, ∃ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∃ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, pr = ZFSet.pair p q ∧
        (∃ a ∈ zfNat.{u} k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = zfNat.{u} n) ∧
        (∃ b ∈ ZFSet.omega.{u}, ∃ t ∈ T, q = ZFSet.pair b t ∧
          (b ∈ zfNat.{u} k ∨ b = zfNat.{u} k) ∧ dom t = zfNat.{u} n)) ∧
      (∀ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        (∃ a ∈ zfNat.{u} k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = zfNat.{u} n) →
        ∃ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair p q ∈ f) ∧
      (∀ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
      (∀ p₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ p₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hProdM : ZFSet.prod WSet WSet ∈ M := TransitiveModel.prod_mem hWSetM hWSetM
  constructor
  · rintro ⟨f, hfM, hfInj⟩
    have hfSub : f ⊆ ZFSet.prod WSet WSet := fun pr hpr => by
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha,
          (ZFSet.mem_sep.mp hs).1⟩,
         ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb,
          hTSub (ZFSet.mem_inter.mp ht).1⟩⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hq
      have hW1 := (ZFSet.pair_mem_prod.mp (hfSub hpr)).1
      have hW2 := (ZFSet.pair_mem_prod.mp (hfSub hpr)).2
      exact ⟨_, hW1, _, hW2, rfl,
        ⟨a, ha, s, (ZFSet.mem_sep.mp hs).1, rfl, (ZFSet.mem_sep.mp hs).2⟩,
        ⟨b, isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb, t,
          (ZFSet.mem_inter.mp ht).1, rfl, (ZFSet.mem_insert_iff.mp hb).symm,
          (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).2⟩⟩
    · intro p _ hEx
      obtain ⟨a, ha, s, hsB, rfl, hDom⟩ := hEx
      obtain ⟨q, hpq, _⟩ :=
        hfInj.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩⟩)
      exact ⟨q, (ZFSet.pair_mem_prod.mp (hfSub hpq)).2, hpq⟩
    · intro p _ q₁ _ q₂ _ h1 h2
      exact (isFunction_of_isFunc hfInj.1).2 p q₁ q₂ h1 h2
    · intro p₁ _ p₂ _ q _ h1 h2
      have hP1 := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have hP2 := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 p₁ hP1.1 p₂ hP2.1 q hP1.2 h1 h2
  · rintro ⟨f, hfPow, hC1, hC2, hC3, hC4⟩
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
    · obtain ⟨p, _, q, _, hpq, ⟨a, ha, s, hsB, hpEq, hDomS⟩, ⟨b, _, t, htT, hqEq, hbk, hDomT⟩⟩ :=
        hC1 pr hpr
      subst hpq; subst hpEq; subst hqEq
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hbk.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨a, ha, s, hsL, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hsL
      have hpW : ZFSet.pair a s ∈ WSet :=
        ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha, hsB⟩
      obtain ⟨q, hqW, hpq⟩ := hC2 _ hpW ⟨a, ha, s, hsB, rfl, hDomS⟩
      refine ⟨q, hpq, fun q' hq' => ?_⟩
      obtain ⟨_, _, q'', hq''W, hEq, _⟩ := hC1 _ hq'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hC3 _ hpW q' hq''W q hqW hq' hpq
    · obtain ⟨p₁', hp₁'W, q', hq'W, hEq1, _⟩ := hC1 _ h1
      obtain ⟨p₂', hp₂'W, _, _, hEq2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq2
      exact hC4 p₁ hp₁'W p₂ hp₂'W q hq'W h1 h2

/-- The set `nullCodesIn M` of all `G_δ` null codes belonging to `M`. -/
private def nullCodesIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun c => IsNullCodeIn M c)
    (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))

private theorem nullCodesIn_mem : nullCodesIn M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod WSet WSet)
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWSetM hWSetM)
  -- Env: `0=c, 1=ω, 2=PowB, 3=B, 4=WSet, 5=FSet`
  -- After ball 1 (k), ball 3 (T): `0=T, 1=k, 2=c, 3=ω, 4=PowB, 5=B, 6=WSet, 7=FSet`
  -- After ball 3 (n): `0=n, 1=T, 2=k, 3=c, 4=ω, 5=PowB, 6=B, 7=WSet, 8=FSet`
  let shPr : ℕ → ℕ := fun i => match i with | 0 => 0 | _ => 3
  let shRt : ℕ → ℕ := fun i =>
    match i with | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 4 | 4 => 6 | 5 => 7 | _ => 8
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 1, ∀ T ∈ ρ 2, ZFSet.pair k T ∈ ρ 0 →
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ρ 1, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        ∀ n ∈ ρ 1,
          ∃ f ∈ ρ 5,
            (∀ pr ∈ f, ∃ p ∈ ρ 4, ∃ q ∈ ρ 4, pr = ZFSet.pair p q ∧
              (∃ a ∈ k, ∃ s ∈ ρ 3, p = ZFSet.pair a s ∧ dom s = n) ∧
              (∃ b ∈ ρ 1, ∃ t ∈ T, q = ZFSet.pair b t ∧ (b ∈ k ∨ b = k) ∧ dom t = n)) ∧
            (∀ p ∈ ρ 4, (∃ a ∈ k, ∃ s ∈ ρ 3, p = ZFSet.pair a s ∧ dom s = n) →
              ∃ q ∈ ρ 4, ZFSet.pair p q ∈ f) ∧
            (∀ p ∈ ρ 4, ∀ q₁ ∈ ρ 4, ∀ q₂ ∈ ρ 4,
              ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
            (∀ p₁ ∈ ρ 4, ∀ p₂ ∈ ρ 4, ∀ q ∈ ρ 4,
              ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂)) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 2).imp
      ((rnd_pureDelta0_isPrunedTree.reindex shPr).and
       (PureDelta0.ball 3 (pureDelta0_hasRatioInj.reindex shRt)))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, PowB, rndBinSeqs.{u}, WSet, FSet]
    (by simp [hW, hPowB, hB, hWSetM, hFSetM])
  have hSepM := TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.funsIn_mem hW hPowB)
  have hEq : nullCodesIn M = ZFSet.sep (fun c =>
      ∀ k ∈ ZFSet.omega.{u}, ∀ T ∈ PowB, ZFSet.pair k T ∈ c →
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∃ f ∈ FSet,
            (∀ pr ∈ f, ∃ p ∈ WSet, ∃ q ∈ WSet, pr = ZFSet.pair p q ∧
              (∃ a ∈ k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = n) ∧
              (∃ b ∈ ZFSet.omega.{u}, ∃ t ∈ T, q = ZFSet.pair b t ∧
                (b ∈ k ∨ b = k) ∧ dom t = n)) ∧
            (∀ p ∈ WSet, (∃ a ∈ k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = n) →
              ∃ q ∈ WSet, ZFSet.pair p q ∈ f) ∧
            (∀ p ∈ WSet, ∀ q₁ ∈ WSet, ∀ q₂ ∈ WSet,
              ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
            (∀ p₁ ∈ WSet, ∀ p₂ ∈ WSet, ∀ q ∈ WSet,
              ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂))
      (TransitiveModel.funsIn M ZFSet.omega.{u} PowB) := by
    ext c; rw [nullCodesIn, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hcFuns => ?_
    have hcFunc := ((TransitiveModel.mem_funsIn hW hPowB).mp hcFuns).2
    constructor
    · rintro ⟨_, hNull⟩ kW hkW T hTP hpair
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hTeq : T = apply c (zfNat.{u} k) :=
        (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hpair).symm
      subst hTeq
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      exact ⟨(rnd_isPrunedTree_iff_delta0 hTSub).mp (hNull k).1, fun nW hnW => by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
        exact (hasRatioInj_iff_delta0 hTSub k n).mp
          ((hasRatioInj_iff hTM k n).mpr ((hNull k).2 n))⟩
    · intro h
      refine ⟨hcFuns, fun k => ?_⟩
      have hpair := pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega k)
      have hTP := (ZFSet.pair_mem_prod.mp (hcFunc.1 hpair)).2
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      obtain ⟨hPrD, hRatD⟩ := h (zfNat k) (zfNat_mem_omega k) _ hTP hpair
      exact ⟨(rnd_isPrunedTree_iff_delta0 hTSub).mpr hPrD, fun n =>
        (hasRatioInj_iff hTM k n).mp
          ((hasRatioInj_iff_delta0 hTSub k n).mpr (hRatD (zfNat n) (zfNat_mem_omega n)))⟩
  rw [hEq]
  exact hSepM

/-- Cardinality of `funsIn M ω (𝒫^M(ω))`: it injects into `𝒫^M(ω × ω)` in `M`. -/
private theorem hasInjectionIn_funsIn_omega_powerset_omega :
    HasInjectionIn M
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M ZFSet.omega.{u}))
      (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW := TransitiveModel.powersetIn_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hPowWW := TransitiveModel.powersetIn_mem hWW
  let Dom := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M ZFSet.omega.{u})
  have hDomM : Dom ∈ M := TransitiveModel.funsIn_mem hW hPowW
  let PowWW := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hPowWWM : PowWW ∈ M := hPowWW
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ Dom, ∃ R ∈ PowWW,
      pr = ZFSet.pair f R ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        (ZFSet.pair n m ∈ R ↔ ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
          ZFSet.pair n A ∈ f ∧ m ∈ A)) (ZFSet.prod Dom PowWW)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ R ∈ ρ 2, ρ 0 = ZFSet.pair f R ∧
          ∀ n ∈ ρ 3, ∀ m ∈ ρ 3, (ZFSet.pair n m ∈ R ↔ ∃ A ∈ ρ 4, ZFSet.pair n A ∈ f ∧ m ∈ A)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).iff
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Dom, PowWW, ZFSet.omega.{u}, TransitiveModel.powersetIn M ZFSet.omega.{u}]
      (by simp [hDomM, hPowWWM, hW, hPowW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hDomM hPowWW)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ R _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hPowW).mp hf
    let R := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        pr = ZFSet.pair n m ∧ ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
          ZFSet.pair n A ∈ f ∧ m ∈ A) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hRM : R ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ m ∈ ρ 1, ρ 0 = ZFSet.pair n m ∧ ∃ A ∈ ρ 2, ZFSet.pair n A ∈ ρ 3 ∧ m ∈ A) :=
        PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, TransitiveModel.powersetIn M ZFSet.omega.{u}, f]
        (by simp [hW, hPowW, hfM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hWW
    have hRP : R ∈ TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn hWW).mpr ⟨hRM, ZFSet.sep_subset⟩
    refine ⟨R, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hRP⟩, f, hf, R, hRP, rfl,
      fun n hn m hm => ⟨fun h => by
        obtain ⟨_, _, _, _, _, hp, A, hAP, hnA, hmA⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨A, hAP, hnA, hmA⟩,
       fun ⟨A, hAP, hnA, hmA⟩ => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, n, hn, m, hm, rfl, A, hAP, hnA, hmA⟩⟩⟩,
      fun R' hR' => ?_⟩
    obtain ⟨_, _, _, _, hR'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hR'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hR'Sub := ((TransitiveModel.mem_powersetIn hWW).mp hR'P).2
    apply ZFSet.ext; intro pr; constructor
    · intro hpr
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hR'Sub hpr)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, n, hn, m, hm, rfl,
        (hIff n hn m hm).mp hpr⟩
    · intro hpr
      obtain ⟨_, n, hn, m, hm, rfl, hEx⟩ := ZFSet.mem_sep.mp hpr
      exact (hIff n hn m hm).mpr hEx
  · obtain ⟨_, _, _, _, _, hEq1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hEq2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hF1 := ((TransitiveModel.mem_funsIn hW hPowW).mp hf₁).2
    have hF2 := ((TransitiveModel.mem_funsIn hW hPowW).mp hf₂).2
    apply ZFSet.ext; intro pr; constructor
    · intro hpr
      obtain ⟨n, hn, A, hAP, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hpr)
      obtain ⟨B, hnB, _⟩ := hF2.2 n hn
      have hBP := (ZFSet.pair_mem_prod.mp (hF2.1 hnB)).2
      have hAB : A = B := ZFSet.ext fun m => by
        constructor
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hAP).2 hm
          obtain ⟨B', _, hnB', hmB'⟩ :=
            (hIff2 n hn m hmW).mp ((hIff1 n hn m hmW).mpr ⟨A, hAP, hpr, hm⟩)
          exact ((isFunction_of_isFunc hF2).2 n B' B hnB' hnB) ▸ hmB'
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hBP).2 hm
          obtain ⟨A', _, hnA', hmA'⟩ :=
            (hIff1 n hn m hmW).mp ((hIff2 n hn m hmW).mpr ⟨B, hBP, hnB, hm⟩)
          exact ((isFunction_of_isFunc hF1).2 n A' A hnA' hpr) ▸ hmA'
      exact hAB ▸ hnB
    · intro hpr
      obtain ⟨n, hn, B, hBP, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hpr)
      obtain ⟨A, hnA, _⟩ := hF1.2 n hn
      have hAP := (ZFSet.pair_mem_prod.mp (hF1.1 hnA)).2
      have hAB : B = A := ZFSet.ext fun m => by
        constructor
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hBP).2 hm
          obtain ⟨A', _, hnA', hmA'⟩ :=
            (hIff1 n hn m hmW).mp ((hIff2 n hn m hmW).mpr ⟨B, hBP, hpr, hm⟩)
          exact ((isFunction_of_isFunc hF1).2 n A' A hnA' hnA) ▸ hmA'
        · intro hm
          have hmW := ((TransitiveModel.mem_powersetIn hW).mp hAP).2 hm
          obtain ⟨B', _, hnB', hmB'⟩ :=
            (hIff2 n hn m hmW).mp ((hIff1 n hn m hmW).mpr ⟨A, hAP, hnA, hm⟩)
          exact ((isFunction_of_isFunc hF2).2 n B' B hnB' hpr) ▸ hmB'
      exact hAB ▸ hnA

/-- Helper: `HasInjectionIn M (rndLevel m) k` holds iff `2 ^ m ≤ k`. -/
private theorem hasInj_rndLevel_nat_iff (m k : ℕ) :
    HasInjectionIn M (rndLevel (zfNat.{u} m)) (zfNat.{u} k) ↔ 2 ^ m ≤ k := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let e : Fin (2 ^ m) ≃ (Fin m → Bool) :=
    (finCongr (by simp [Fintype.card_pi, Fintype.card_bool])).trans
      (Fintype.equivFin (Fin m → Bool)).symm
  exact rnd_hasInjectionIn_of_fin_card (rndLevel_mem (zfNat_mem_omega m))
    (TransitiveModel.trans hW (zfNat_mem_omega k))
    (fun i => rndOfFinBool.{u} (e i))
    (fun i₁ i₂ h => e.injective (rndOfFinBool_injective h))
    (fun s => ⟨fun hs =>
        let ⟨f, hf⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp hs)
        ⟨e.symm f, by simp [hf]⟩,
      fun ⟨i, hi⟩ => hi ▸ (mem_rndLevel (zfNat_mem_omega m)).mpr (rndOfFinBool_isFunc _)⟩)
    (fun j : Fin k => zfNat.{u} j.val)
    (fun j₁ j₂ h => Fin.ext (zfNat_injective h))
    (fun y => ⟨fun hy => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hy)
      exact ⟨⟨j, zfNat_mem_iff.mp hy⟩, rfl⟩,
      fun ⟨j, hj⟩ => hj ▸ zfNat_mem_iff.mpr j.isLt⟩)

/-- Helper: membership of the diagonal intersection
`S = {s ∈ rndBinSeqs | ∀ i : ℕ, s ∈ apply (apply g i) (2^(i+2))}` in `M`. -/
private theorem nullCodeInter_mem {𝒞₀ g : ZFSet.{u}} (h𝒞M : 𝒞₀ ∈ M) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc ZFSet.omega.{u} 𝒞₀ g) (h𝒞Sub : 𝒞₀ ⊆ nullCodesIn M) :
    ZFSet.sep (fun s => ∀ i : ℕ,
      s ∈ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) rndBinSeqs.{u} ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} ZFSet.omega.{u})
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hW)
  have hLvInjDef : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ 4,
        (∀ pr ∈ f, ∃ s ∈ ρ 2, ∃ y ∈ ρ 1, pr = ZFSet.pair s y ∧ dom s = ρ 0) ∧
        (∀ s ∈ ρ 2, dom s = ρ 0 → ∃ y ∈ ρ 1, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 2, ∀ y₁ ∈ ρ 1, ∀ y₂ ∈ ρ 1,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 2, ∀ s₂ ∈ ρ 2, ∀ y ∈ ρ 1,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
    PureDelta0.bex 4
      ((PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex 4
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_domEq 1 4))))).and
       ((PureDelta0.ball 3 ((rnd_pureDelta0_domEq 0 2).imp
          (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 2)))).and
        ((PureDelta0.ball 3 (PureDelta0.ball 3 (PureDelta0.ball 4
          ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
            (PureDelta0.eq 1 0)))))).and
         (PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 4
          ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
            (PureDelta0.eq 2 1)))))))))
  have hLvInjIff : ∀ m k : ℕ, HasInjectionIn M (rndLevel (zfNat.{u} m)) (zfNat.{u} k) ↔
      ∃ f ∈ FSet,
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ zfNat.{u} k,
          pr = ZFSet.pair s y ∧ dom s = zfNat.{u} m) ∧
        (∀ s ∈ rndBinSeqs.{u}, dom s = zfNat.{u} m → ∃ y ∈ zfNat.{u} k, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ zfNat.{u} k, ∀ y₂ ∈ zfNat.{u} k,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u}, ∀ y ∈ zfNat.{u} k,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂) := by
    intro m k; constructor
    · rintro ⟨f, hfM, hfInj⟩
      have hfSub : f ⊆ ZFSet.prod rndBinSeqs.{u} ZFSet.omega.{u} := fun pr hpr => by
        obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.mem_sep.mp hs).1, isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hy⟩
      refine ⟨f, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hB hW)).mpr
        ⟨hfM, hfSub⟩, fun pr hpr => ?_, fun s hs hDom => ?_, fun s _ y₁ _ y₂ _ h1 h2 => ?_,
        fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ⟨s, (ZFSet.mem_sep.mp hs).1, y, hy, rfl, (ZFSet.mem_sep.mp hs).2⟩
      · obtain ⟨y, hsy, _⟩ := hfInj.1.2 s (ZFSet.mem_sep.mpr ⟨hs, hDom⟩)
        exact ⟨y, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hsy)).2, hsy⟩
      · exact (isFunction_of_isFunc hfInj.1).2 s y₁ y₂ h1 h2
      · have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
        have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
        exact hfInj.2 s₁ h1P.1 s₂ h2P.1 y h1P.2 h1 h2
    · rintro ⟨f, hfPow, h1, h2, h3, h4⟩
      obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hB hW)).mp hfPow
      refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1' h2' => ?_⟩
      · obtain ⟨s, hsB, y, hy, rfl, hDom⟩ := h1 pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDom⟩, hy⟩
      · obtain ⟨hsB, hDom⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨y, hy, hsy⟩ := h2 s hsB hDom
        refine ⟨y, hsy, fun y' hy' => ?_⟩
        obtain ⟨_, _, y'', hy'', hp, _⟩ := h1 _ hy'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact h3 s hsB y' hy'' y hy hy' hsy
      · obtain ⟨s₁', hs₁', y', hy', hp1, _⟩ := h1 _ h1'
        obtain ⟨s₂', hs₂', _, _, hp2, _⟩ := h1 _ h2'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
        exact h4 s₁ hs₁' s₂ hs₂' y hy' h1' h2'
  let sh1 : ℕ → ℕ := fun j => match j with | 0 => 1 | 1 => 0 | 2 => 8 | 3 => 4 | _ => 9
  let sh2 : ℕ → ℕ := fun j => match j with | 0 => 2 | 1 => 0 | 2 => 9 | 3 => 5 | _ => 10
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ i ∈ ρ 1, ∀ m ∈ ρ 1, (∃ z ∈ m, z = insert i i ∧ m = insert z z) →
        ∀ k ∈ ρ 1,
          (∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s' ∈ ρ 5, ∃ y ∈ k, pr = ZFSet.pair s' y ∧ dom s' = m) ∧
            (∀ s' ∈ ρ 5, dom s' = m → ∃ y ∈ k, ZFSet.pair s' y ∈ f) ∧
            (∀ s' ∈ ρ 5, ∀ y₁ ∈ k, ∀ y₂ ∈ k,
              ZFSet.pair s' y₁ ∈ f → ZFSet.pair s' y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ k,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) →
          (∀ k' ∈ k, ¬ ∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s' ∈ ρ 5, ∃ y ∈ k', pr = ZFSet.pair s' y ∧ dom s' = m) ∧
            (∀ s' ∈ ρ 5, dom s' = m → ∃ y ∈ k', ZFSet.pair s' y ∈ f) ∧
            (∀ s' ∈ ρ 5, ∀ y₁ ∈ k', ∀ y₂ ∈ k',
              ZFSet.pair s' y₁ ∈ f → ZFSet.pair s' y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ k',
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) →
          ∀ c ∈ ρ 2, ZFSet.pair i c ∈ ρ 3 → ∀ T ∈ ρ 4, ZFSet.pair k T ∈ c → ρ 0 ∈ T) :=
    PureDelta0.ball 1 (PureDelta0.ball 2 ((pureDelta0_isAddTwo 1 0).imp
      (PureDelta0.ball 3 ((hLvInjDef.reindex sh1).imp
        ((PureDelta0.ball 0 (hLvInjDef.reindex sh2).not).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 3 0 7).imp
            (PureDelta0.ball 8 ((PureDelta0.pair_mem 2 0 1).imp (PureDelta0.mem 5 0))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, 𝒞₀, g, PowB, rndBinSeqs.{u}, FSet]
    (by simp [hW, h𝒞M, hgM, hPowB, hB, hFSetM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · intro h i
    have hi2W := zfNat_mem_omega (i + 2)
    have hkW := zfNat_mem_omega (2 ^ (i + 2))
    have hGe := (hLvInjIff (i + 2) (2 ^ (i + 2))).mp
      ((hasInj_rndLevel_nat_iff (i + 2) (2 ^ (i + 2))).mpr (le_refl _))
    have hcPair := pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((dom_eq_of_isFunc hgFunc).symm ▸ zfNat_mem_omega i)
    have hcMem : apply g (zfNat.{u} i) ∈ 𝒞₀ := (ZFSet.pair_mem_prod.mp (hgFunc.1 hcPair)).2
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp
      ((ZFSet.mem_sep.mp (h𝒞Sub hcMem)).2.1)).2
    have hTPair := pair_apply_mem (isFunction_of_isFunc hcF)
      ((dom_eq_of_isFunc hcF).symm ▸ hkW)
    have hTMem := (ZFSet.pair_mem_prod.mp (hcF.1 hTPair)).2
    refine h (zfNat i) (zfNat_mem_omega i) (zfNat (i + 2)) hi2W
      ⟨zfNat (i + 1), ZFSet.mem_insert _ _, rfl, rfl⟩ (zfNat (2 ^ (i + 2))) hkW hGe
      (fun k' hk' hBad => ?_) _ hcMem hcPair _ hTMem hTPair
    obtain ⟨kv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hkW hk')
    have hle := (hasInj_rndLevel_nat_iff (i + 2) kv).mp ((hLvInjIff (i + 2) kv).mpr hBad)
    have hlt := zfNat_mem_iff.mp hk'
    omega
  · intro h iW hiW mW hmW ⟨z, _, hz, hm2⟩ kW hkW hGe hMin c _ hic T _ hkT
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
    obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW
    have hmEq : mW = zfNat.{u} (i + 2) := by rw [hm2, hz]; rfl
    subst hmEq
    have hle := (hasInj_rndLevel_nat_iff (i + 2) kv).mp ((hLvInjIff (i + 2) kv).mpr hGe)
    have hEqK : kv = 2 ^ (i + 2) := by
      rcases eq_or_lt_of_le hle with hEq | hlt
      · exact hEq.symm
      · exfalso
        exact hMin (zfNat (2 ^ (i + 2))) (zfNat_mem_iff.mpr hlt)
          ((hLvInjIff (i + 2) (2 ^ (i + 2))).mp
            ((hasInj_rndLevel_nat_iff (i + 2) (2 ^ (i + 2))).mpr (le_refl _)))
    subst hEqK
    have hcEq : c = apply g (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hic).symm
    subst hcEq
    have hcMem : apply g (zfNat.{u} i) ∈ 𝒞₀ := apply_mem_codomain hgFunc (zfNat_mem_omega i)
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp
      ((ZFSet.mem_sep.mp (h𝒞Sub hcMem)).2.1)).2
    have hTEq : T = apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2))) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcF) hkT).symm
    exact hTEq.symm ▸ h i

/-- Measure-theoretic avoidance of countably many `G_δ` null codes inside `M`:
for every countable `𝒞₀ ⊆ nullCodesIn M` in `M`, there is `x ∈ 2^ω` avoiding all `c ∈ 𝒞₀`. -/
private theorem measure_avoid_countable_nullCodes {𝒞₀ : ZFSet.{u}} (h𝒞M : 𝒞₀ ∈ M)
    (h𝒞Cnt : IsCountableIn M 𝒞₀) (h𝒞Sub : 𝒞₀ ⊆ nullCodesIn M) :
    ∃ x ∈ cantorRealsIn M, ∀ c ∈ 𝒞₀, ¬ InNullCode x c := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  by_cases hEmp : ∃ c₀, c₀ ∈ 𝒞₀
  · obtain ⟨c₀, hc₀⟩ := hEmp
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒞M hW hc₀ h𝒞Cnt
    let S := ZFSet.sep (fun s => ∀ i : ℕ,
        s ∈ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) rndBinSeqs.{u}
    have hSM : S ∈ M := nullCodeInter_mem h𝒞M hgM hgFunc h𝒞Sub
    have hNullAt : ∀ i : ℕ, IsNullCodeIn M (apply g (zfNat.{u} i)) := fun i =>
      (ZFSet.mem_sep.mp (h𝒞Sub (apply_mem_codomain hgFunc (zfNat_mem_omega i)))).2
    have hSTree : rndIsTree S := ⟨ZFSet.sep_subset, fun s hs m hmW hSub => by
      obtain ⟨_, hsAll⟩ := ZFSet.mem_sep.mp hs
      have h0Pr := ((hNullAt 0).2 (2 ^ 2)).1
      exact ZFSet.mem_sep.mpr ⟨h0Pr.1.1 (h0Pr.1.2 s (hsAll 0) m hmW hSub),
        fun i => ((hNullAt i).2 (2 ^ (i + 2))).1.1.2 s (hsAll i) m hmW hSub⟩⟩
    have hSMeas : (1 : ℝ) / 2 ≤ rndMeas S := by
      rw [le_rndMeas_iff]
      intro n
      let L := rndLevelSet S n
      let Bad := Finset.univ \ L
      have hExIdx : ∀ f ∈ Bad, ∃ i : ℕ,
          rndOfFinBool.{u} f ∉ apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2))) := by
        intro f hf
        have hfNotL : rndOfFinBool.{u} f ∉ S := fun hIn =>
          (Finset.mem_sdiff.mp hf).2 (mem_rndLevelSet.mpr hIn)
        by_contra hAll; push Not at hAll
        exact hfNotL (ZFSet.mem_sep.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩, hAll⟩)
      let idxOf (f : Fin n → Bool) : ℕ := if h : f ∈ Bad then Classical.choose (hExIdx f h) else 0
      let N : ℕ := Bad.sup idxOf + 1
      have hBadSub : Bad ⊆ (Finset.range N).biUnion (fun i =>
          Finset.univ \ rndLevelSet
            (apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) n) := by
        intro f hf
        have hLt : idxOf f < N := Nat.lt_succ_of_le (Finset.le_sup hf)
        have hNot := Classical.choose_spec (hExIdx f hf)
        have hEq : idxOf f = Classical.choose (hExIdx f hf) := by simp only [idxOf, hf, ↓reduceDIte]
        refine Finset.mem_biUnion.mpr ⟨idxOf f, Finset.mem_range.mpr hLt,
          Finset.mem_sdiff.mpr ⟨Finset.mem_univ f, fun hIn => hNot (hEq ▸ mem_rndLevelSet.mp hIn)⟩⟩
      have hEachLe : ∀ i : ℕ,
          ((Finset.univ \ rndLevelSet
            (apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) ≤
          (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) := by
        intro i
        let Ti := apply (apply g (zfNat.{u} i)) (zfNat.{u} (2 ^ (i + 2)))
        have hCardEq : (rndLevelSet Ti n).card = (cantorLevelSet Ti n).card := by
          congr 1; ext f
          simp only [rndLevelSet, cantorLevelSet, Finset.mem_filter, Finset.mem_univ, true_and]
          have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ j : Fin n,
              pr = ZFSet.pair (zfNat.{u} j.val) (if f j then zfNat.{u} 1 else ∅))
              (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
            apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
            · intro hpr
              obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
              obtain ⟨j, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
              refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, ?_⟩, j, rfl⟩
              cases f j <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
            · rintro ⟨_, j, rfl⟩
              exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨j, rfl, rfl⟩
          rw [hEqSep]
        have hDen : 2 ^ (i + 2) * 2 ^ n ≤ (2 ^ (i + 2) + 1) * (rndLevelSet Ti n).card := by
          rw [hCardEq]; exact ((hNullAt i).2 (2 ^ (i + 2))).2 n
        have hSp : (Finset.univ \ rndLevelSet Ti n).card + (rndLevelSet Ti n).card = 2 ^ n := by
          rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
          have hLe : (rndLevelSet Ti n).card ≤ Fintype.card (Fin n → Bool) :=
            (Finset.card_le_card (Finset.subset_univ _)).trans (by simp)
          have hC : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
          omega
        have hNatLe : (2 ^ (i + 2)) * (Finset.univ \ rndLevelSet Ti n).card ≤ 2 ^ n := by
          have hMul : (2 ^ (i + 2) + 1) * (Finset.univ \ rndLevelSet Ti n).card +
              (2 ^ (i + 2) + 1) * (rndLevelSet Ti n).card = (2 ^ (i + 2) + 1) * 2 ^ n := by
            rw [← Nat.mul_add, hSp]
          have hExp : (2 ^ (i + 2) + 1) * 2 ^ n = 2 ^ (i + 2) * 2 ^ n + 2 ^ n := by ring
          have hLe1 : (2 ^ (i + 2) + 1) * (Finset.univ \ rndLevelSet Ti n).card ≤ 2 ^ n := by
            omega
          exact (Nat.mul_le_mul_right _ (Nat.le_succ _)).trans hLe1
        rw [le_div_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ) ^ (i + 2))]
        have hR : ((2 ^ (i + 2) : ℕ) : ℝ) * ((Finset.univ \ rndLevelSet Ti n).card : ℝ) ≤
            ((2 ^ n : ℕ) : ℝ) := by exact_mod_cast hNatLe
        push_cast at hR
        linarith
      have hGeo : ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) ≤ 1 / 2 := by
        have hInd : ∀ r : ℕ, ∑ i ∈ Finset.range r, (1 : ℝ) / (2 : ℝ) ^ (i + 2) =
            1 / 2 - 1 / (2 : ℝ) ^ (r + 1) := by
          intro r; induction r with
          | zero => norm_num
          | succ r ih =>
            rw [Finset.sum_range_succ, ih]
            have hPow : (2 : ℝ) ^ (r + 1 + 1) = 2 * (2 : ℝ) ^ (r + 1) := by ring
            have hPos : (0 : ℝ) < (2 : ℝ) ^ (r + 1) := by positivity
            field_simp [hPow]; ring
        rw [hInd N]
        have hPos : (0 : ℝ) < 1 / (2 : ℝ) ^ (N + 1) := by positivity
        linarith
      have hBadReal : (Bad.card : ℝ) ≤ (2 : ℝ) ^ n / 2 := by
        have h1 : (Bad.card : ℝ) ≤ ∑ i ∈ Finset.range N,
            ((Finset.univ \ rndLevelSet (apply (apply g (zfNat.{u} i))
              (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) := by
          exact_mod_cast (Finset.card_le_card hBadSub).trans Finset.card_biUnion_le
        have h2 : ∑ i ∈ Finset.range N,
            ((Finset.univ \ rndLevelSet (apply (apply g (zfNat.{u} i))
              (zfNat.{u} (2 ^ (i + 2)))) n).card : ℝ) ≤
            ∑ i ∈ Finset.range N, (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) :=
          Finset.sum_le_sum fun i _ => hEachLe i
        have h3 : ∑ i ∈ Finset.range N, (2 : ℝ) ^ n / (2 : ℝ) ^ (i + 2) =
            (2 : ℝ) ^ n * ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) := by
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
        calc (Bad.card : ℝ) ≤ (2 : ℝ) ^ n * ∑ i ∈ Finset.range N, (1 : ℝ) / (2 : ℝ) ^ (i + 2) :=
              h1.trans (h2.trans (le_of_eq h3))
          _ ≤ (2 : ℝ) ^ n * (1 / 2) := mul_le_mul_of_nonneg_left hGeo (by positivity)
          _ = (2 : ℝ) ^ n / 2 := by ring
      have hSp : (Bad.card : ℝ) + (L.card : ℝ) = (2 : ℝ) ^ n := by
        have hNat : Bad.card + L.card = 2 ^ n := by
          rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
          have hLe : L.card ≤ Fintype.card (Fin n → Bool) :=
            (Finset.card_le_card (Finset.subset_univ L)).trans (by simp)
          have hC : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
          omega
        exact_mod_cast hNat
      unfold rndDensity
      rw [le_div_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ) ^ n)]
      linarith
    have hPrunePr : rndIsPrunedTree (rndPrune S) :=
      rndPrune_isPrunedTree_of_pos hSTree (by linarith)
    obtain ⟨x, hxC, hxInPr⟩ := exists_branch_of_rndIsPrunedTree (rndPrune_mem hSM) hPrunePr
    refine ⟨x, hxC, fun c hc𝒞 hNull => ?_⟩
    obtain ⟨iW, hiW, hic⟩ := hgSurj c hc𝒞
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
    have hcEq : c = apply g (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hic).symm
    refine hNull (2 ^ (i + 2)) fun s hsB hsx => ?_
    have hsS : s ∈ S := ZFSet.sep_subset (hxInPr s hsB hsx)
    exact hcEq ▸ (ZFSet.mem_sep.mp hsS).2 i
  · push Not at hEmp
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    exact ⟨z0, hz0In, fun c hc => (hEmp c hc).elim⟩

/-- **ZFC implication (`CH → ExistsSierpinskiSet`)**: under `CHIn M`, there exists a Sierpiński
set in `2^ω` inside `M`. -/
theorem chIn_implies_existsSierpinskiSetIn (hCH : CHIn M) : ExistsSierpinskiSetIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have hPowW := TransitiveModel.powersetIn_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hFunsM := TransitiveModel.funsIn_mem hW hPowB
  have hFunsWM := TransitiveModel.funsIn_mem hW hPowW
  have h𝒞Inj1 : HasInjectionIn M (nullCodesIn M) (aleph1In M) :=
    hasInjectionIn_trans nullCodesIn_mem hPowW aleph1In_mem
      (hasInjectionIn_trans nullCodesIn_mem hFunsM hPowW
        (hasInjectionIn_of_subset nullCodesIn_mem ZFSet.sep_subset)
        (hasInjectionIn_trans hFunsM hFunsWM hPowW
          (hasInjectionIn_funsIn_of_codomain hW hPowB hPowW
            (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs))
          (hasInjectionIn_trans hFunsWM (TransitiveModel.powersetIn_mem hWW) hPowW
            hasInjectionIn_funsIn_omega_powerset_omega
            (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW
              hasInjectionIn_omega_prod_omega)))) hCH
  let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
  have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
    ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
     fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
       hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
     fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
       fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
  obtain ⟨c₀, _, hc₀Null, _⟩ := exists_avoidPrefixCode hz0In
  have hc₀In : c₀ ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hc₀Null.1, hc₀Null⟩
  -- `Avoid x c` is `¬ InNullCode x c`, i.e., `∃ k ∈ ω, ∃ T ∈ PowB, pair k T ∈ c ∧ InTreeBody x T`.
  have hAvDef : Definable2 M (fun x c =>
      ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB, ZFSet.pair k T ∈ c ∧ InTreeBody x T) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 2, ∃ T ∈ ρ 3, ZFSet.pair k T ∈ ρ 1 ∧ ∀ s ∈ ρ 4, s ⊆ ρ 0 → s ∈ T) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.ball 6 ((PureDelta0.subset 0 3).imp (PureDelta0.mem 0 1)))))
    exact (hRaw.toDefinable2 (M := M) [ZFSet.omega.{u}, PowB, rndBinSeqs.{u}]
      (by simp [hW, hPowB, hB])).of_iff fun _ _ => by
        simp only [InTreeBody, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
  have hAvIff : ∀ x c, c ∈ nullCodesIn M →
      ((∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB, ZFSet.pair k T ∈ c ∧ InTreeBody x T) ↔
        ¬ InNullCode x c) := by
    intro x c hc
    have hcF := ((TransitiveModel.mem_funsIn hW hPowB).mp (ZFSet.mem_sep.mp hc).1).2
    constructor
    · rintro ⟨kW, hkW, T, _, hkT, hxT⟩ hNull
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hTeq := apply_eq_of_mem (isFunction_of_isFunc hcF) hkT
      exact hNull k (hTeq ▸ hxT)
    · intro hNot
      unfold InNullCode at hNot; push Not at hNot
      obtain ⟨k, hxIn⟩ := hNot
      have hkT := pair_apply_mem (isFunction_of_isFunc hcF)
        ((dom_eq_of_isFunc hcF).symm ▸ zfNat_mem_omega k)
      exact ⟨zfNat k, zfNat_mem_omega k, apply c (zfNat k),
        (ZFSet.pair_mem_prod.mp (hcF.1 hkT)).2, hkT, hxIn⟩
  obtain ⟨S, hSM, hSUnc, hSSub, hSMeet⟩ := chIn_exists_diagonal_set hCH nullCodesIn_mem hc₀In
    h𝒞Inj1 hAvDef
    (fun 𝒞₀ h𝒞M h𝒞Cnt h𝒞Sub => by
      obtain ⟨x, hxC, hxAv⟩ := measure_avoid_countable_nullCodes h𝒞M h𝒞Cnt h𝒞Sub
      exact ⟨x, hxC, fun c hc => (hAvIff x c (h𝒞Sub hc)).mpr (hxAv c hc)⟩)
    (fun y hy => by
      obtain ⟨c, _, hcNull, hyNull⟩ := exists_avoidPrefixCode hy
      have hcIn : c ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hcNull.1, hcNull⟩
      exact ⟨c, hcIn, fun hAv => ((hAvIff y c hcIn).mp hAv) hyNull⟩)
  refine ⟨S, hSM, hSUnc, hSSub, fun c _ hcNull => ?_⟩
  have hcIn : c ∈ nullCodesIn M := ZFSet.mem_sep.mpr ⟨hcNull.1, hcNull⟩
  have hEq : ZFSet.sep (fun x => ¬ ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB,
      ZFSet.pair k T ∈ c ∧ InTreeBody x T) S = ZFSet.sep (fun x => InNullCode x c) S := by
    ext x; simp only [ZFSet.mem_sep, hAvIff x c hcIn, not_not]
  exact hEq ▸ hSMeet c hcIn

end RothbergerAndCH

/-! ### Part 3: Cohen Model 2 Certifications (`cov(ℳ) > ℵ₁`, Luzin Set, `non(ℳ) = ℵ₁`) -/

section CohenCichon

/-- The `ξ`-th Cohen real in the generic extension `M[G]` of `Add(ω, κ)`, as a function
`ω → 2`. -/
private def cohenReal (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (G : Set ZFSet.{u}) (ξ : ZFSet.{u}) : ZFSet.{u} :=
  let F := ZFSet.sUnion (genericSet (cohenPoset M.carrier κ hκM) G)
  ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    pr = ZFSet.pair m b ∧ ZFSet.pair (ZFSet.pair ξ m) b ∈ F)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

private theorem mem_cohenReal (M : CTM.{u}) {κ ξ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}} {pr : ZFSet.{u}} :
    pr ∈ cohenReal M hκM G ξ ↔
      pr ∈ ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair m b ∧
        ZFSet.pair (ZFSet.pair ξ m) b ∈
          ZFSet.sUnion (genericSet (cohenPoset M.carrier κ hκM) G) := by
  unfold cohenReal
  exact ZFSet.mem_sep

private theorem cohenReal_mem_cantorRealsIn (M : CTM.{u}) {κ ξ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξκ : ξ ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    letI : TransitiveModel MG := (M.extend (cohenPoset M.carrier κ hκM) hG).model
    cohenReal M hκM G ξ ∈ cantorRealsIn MG ∧
    ∀ p ∈ G, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ p → ZFSet.pair m b ∈ cohenReal M hκM G ξ := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpG)
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp hpP).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1p⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2p⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨q, hqG, hqp₁, hqp₂⟩ := hG.directed ((mem_genericSet hG.subset).mp hp₁G)
        ((mem_genericSet hG.subset).mp hp₂G)
      have : TransitiveModel M.carrier := M.model
      have hSub1 := ((cohenPoset_le_iff hκM).mp hqp₁).2.2
      have hSub2 := ((cohenPoset_le_iff hκM).mp hqp₂).2.2
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.2.1.2 x y₁ y₂ (hSub1 h1p) (hSub2 h2p)
  have hξMG : ξ ∈ MG := subset_genericExtension poset hG.one_mem (M.model.trans hκM hξκ)
  have hRealM : cohenReal M hκM G ξ ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    have h2M : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 2)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair m b ∧
          ZFSet.pair (ZFSet.pair (ρ 3) m) b ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, zfNat.{u} 2, ξ, F]
      (by simp [hW, h2M, hξMG, hFMG])
    unfold cohenReal
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [F, poset, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW h2M)
  have hRealF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (cohenReal M hκM G ξ) := by
    refine ⟨fun _ h => (mem_cohenReal M hκM).mp h |>.1, fun m hmW => ?_⟩
    have hDomDense : ∃ q ∈ G, ZFSet.pair ξ m ∈ dom q := by
      have : TransitiveModel M.carrier := M.model
      have hξM := TransitiveModel.trans hκM hξκ
      have hmM := TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem hmW
      let D := ZFSet.sep (fun q => ZFSet.pair ξ m ∈ dom q) poset.P
      have hDM : D ∈ M.carrier := by
        have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [ZFSet.pair ξ m]
          (by simp [TransitiveModel.pair_mem hξM hmM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) poset.P_mem
      have hDDense : poset.IsDense D := fun p hpP => by
        by_cases hIn : ZFSet.pair ξ m ∈ dom p
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, hIn⟩, poset.le_refl p hpP⟩
        · obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
          let q := insert (ZFSet.pair (ZFSet.pair ξ m) ∅) p
          have hqM : q ∈ M.carrier := TransitiveModel.insert_mem
            (TransitiveModel.pair_mem (TransitiveModel.pair_mem hξM hmM)
              (TransitiveModel.empty_mem M.carrier)) hpM
          have hDomQ : dom q = insert (ZFSet.pair ξ m) (dom p) := by
            ext u; simp only [q, mem_dom, ZFSet.mem_insert_iff]; constructor
            · rintro ⟨b, hEq | hup⟩
              · exact Or.inl (ZFSet.pair_inj.mp hEq).1
              · exact Or.inr ⟨b, hup⟩
            · rintro (rfl | ⟨b, hup⟩)
              · exact ⟨∅, Or.inl rfl⟩
              · exact ⟨b, Or.inr hup⟩
          have hqP : q ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hqM, fun z hz => by
              rcases ZFSet.mem_insert_iff.mp hz with rfl | hzp
              · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hmW⟩, zero_mem_two⟩
              · exact hpSub hzp,
            ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨_, _, h⟩) (hpFn.1 z),
             fun x y₁ y₂ h1 h2 => by
              rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
                rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
              · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
              · exact (hIn ((ZFSet.pair_inj.mp h1').1 ▸ mem_dom.mpr ⟨y₂, h2'⟩)).elim
              · exact (hIn ((ZFSet.pair_inj.mp h2').1 ▸ mem_dom.mpr ⟨y₁, h1'⟩)).elim
              · exact hpFn.2 x y₁ y₂ h1' h2'⟩,
            hDomQ ▸ isFiniteIn_insert (TransitiveModel.pair_mem hξM hmM) (dom_mem hpM) hpFin⟩
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, hDomQ ▸ ZFSet.mem_insert _ _⟩,
            (cohenPoset_le_iff hκM).mpr ⟨hqP, hpP, fun _ h => ZFSet.mem_insert_iff.mpr (Or.inr h)⟩⟩
      obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
      exact ⟨q, hqG, (ZFSet.mem_sep.mp hqD).2⟩
    obtain ⟨q, hqG, hDomQ⟩ := hDomDense
    obtain ⟨b, hqb⟩ := mem_dom.mp hDomQ
    have hb2 : b ∈ zfNat.{u} 2 := by
      have : TransitiveModel M.carrier := M.model
      exact (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.1 hqb)).2
    have hInF : ZFSet.pair (ZFSet.pair ξ m) b ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, hqb⟩
    refine ⟨b, (mem_cohenReal M hκM).mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hb2⟩, m, hmW, b, hb2, rfl, hInF⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hInF'⟩ := (mem_cohenReal M hκM).mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hFFn.2 (ZFSet.pair ξ m) b' b hInF' hInF
  have : TransitiveModel MG := (M.extend poset hG).model
  refine ⟨mem_cantorRealsIn.mpr ⟨hRealM, hRealF⟩, fun p hpG m hmW b hb2 hmp =>
    (mem_cohenReal M hκM).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hb2⟩, m, hmW, b, hb2, rfl,
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, hmp⟩⟩⟩

/-- Union of a family `S ↪ λ` of countable sets injects into `λ` for any infinite ordinal `λ`. -/
private theorem hasInjectionIn_sUnion_countable_of_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {S lam : ZFSet.{u}} (hSM : S ∈ M) (hLamM : lam ∈ M) (hLamOrd : lam.IsOrdinal)
    (hWSub : ZFSet.omega.{u} ⊆ lam) (hSInj : HasInjectionIn M S lam)
    (hMemCnt : ∀ A ∈ S, IsCountableIn M A) :
    HasInjectionIn M (ZFSet.sUnion S) lam := by
  by_cases hEmpty : S = ∅
  · have hU0 : ZFSet.sUnion S = ∅ := by
      rw [hEmpty]; ext x; simp only [ZFSet.mem_sUnion, ZFSet.notMem_empty, false_and, exists_false]
    exact hU0 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  · obtain ⟨A₀, hA₀S⟩ : ∃ A₀, A₀ ∈ S := by
      by_contra hNo; push Not at hNo
      exact hEmpty (ZFSet.ext fun x =>
        ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
    obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSM hLamM hA₀S hSInj
    have hRanEq : ran e = S := ZFSet.ext fun A =>
      ⟨fun h => let ⟨α, hαA⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (heFunc.1 hαA)).2,
       fun h => let ⟨α, _, hαA⟩ := heSurj A h; mem_ran.mpr ⟨α, hαA⟩⟩
    rw [← hRanEq]
    exact hasInjectionIn_sUnion_of_indexed_countable hLamM
      (hasInjectionIn_infinite_ord_prod_omega hLamM hLamOrd hWSub) heM (isFunction_of_isFunc heFunc)
      (dom_eq_of_isFunc heFunc) fun α hα => hMemCnt _ (apply_mem_codomain heFunc hα)

/-- General coordinate-support cardinality bound for a nice-name antichain family
`Φ : Dom → antichainsIn M (Add(ω, κ))`: if `Dom ↪ λ` for an infinite ordinal `λ ∈ M`, then the
coordinate support `I ⊆ κ` of `Φ` lies in `M` and injects into `λ`. -/
private theorem cohenPoset_support_card_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ Dom lam Φ : ZFSet.{u}} (hκM : κ ∈ M) (hDomM : Dom ∈ M) (hLamM : lam ∈ M)
    (hLamOrd : lam.IsOrdinal) (hWSub : ZFSet.omega.{u} ⊆ lam)
    (hDomInj : HasInjectionIn M Dom lam)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
    I ∈ M ∧ HasInjectionIn M I lam := by
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj : HasInjectionIn M (ran Φ) lam :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM hLamM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM ⟨Φ, hΦM,
        ⟨fun pr hpr => let ⟨u, hu, _, _, hE⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hE ▸ hpr⟩⟩, hΦFunc.2⟩,
        fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj
  have hUInj : HasInjectionIn M U lam := by
    refine hasInjectionIn_sUnion_countable_of_inj (ran_mem hΦM) hLamM hLamOrd hWSub hRanInj
      fun A hA => ?_
    obtain ⟨u, huA⟩ := mem_ran.mp hA
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAP
    exact cohenPoset_hasCCC hκM A hAM hAnti
  let E := ZFSet.sUnion U
  have hEM : E ∈ M := TransitiveModel.sUnion_mem hUM
  have hEInj : HasInjectionIn M E lam := by
    refine hasInjectionIn_sUnion_countable_of_inj hUM hLamM hLamOrd hWSub hUInj fun p hpU => ?_
    obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
    obtain ⟨u, huA⟩ := mem_ran.mp hAF
    have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2).2.1 hpA
    obtain ⟨hpM, _, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    have hpCnt : IsCountableIn M p := by
      have hDomCnt : IsCountableIn M (dom p) := by
        obtain ⟨k, e, heM, _, heS⟩ := hpFin
        exact isCountableIn_of_hasSurjectionIn (dom_mem hpM)
          (TransitiveModel.trans hW (zfNat_mem_omega k)) ⟨e, heM, heS⟩
          (hasInjectionIn_of_subset (TransitiveModel.trans hW (zfNat_mem_omega k))
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)))
      let proj := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ y,
          ZFSet.pair x y ∈ p ∧ pr = ZFSet.pair (ZFSet.pair x y) x) (ZFSet.prod p (dom p))
      have hProjM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair z x ∧
              ∃ x' y, z = ZFSet.pair x' y ∧ x' = x) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
            (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
        have hD1 := hRaw.toDefinable1 (M := M) [dom p, p] (by simp [dom_mem hpM, hpM])
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
          (TransitiveModel.prod_mem hpM (dom_mem hpM))
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun x => and_congr_right fun _ => ⟨?_, ?_⟩
        · rintro ⟨z, hzp, hp, x', y, rfl, rfl⟩; exact ⟨y, hzp, hp⟩
        · rintro ⟨y, hxp, hp⟩; exact ⟨ZFSet.pair x y, hxp, hp, x, y, rfl, rfl⟩
      have hInjD : HasInjectionIn M p (dom p) := ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => by
          obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
          have hxDom : x ∈ dom p := mem_dom.mpr ⟨y, hz⟩
          refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hxDom⟩,
            x, hxDom, y, hz, rfl⟩, fun x' hx' => ?_⟩
          obtain ⟨_, _, _, _, _, hp⟩ := ZFSet.mem_sep.mp hx'
          obtain ⟨hpair, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp hpair).1.symm⟩,
        fun z₁ _ z₂ _ x _ h1 h2 => by
          obtain ⟨_, x₁, _, y₁, hz1, hp1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, x₂, _, y₂, hz2, hp2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          rw [hpFn.2 x y₁ y₂ hz1 hz2]⟩
      exact hasInjectionIn_trans hpM (dom_mem hpM) hW hInjD hDomCnt
    exact hpCnt
  let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun ξ => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ E) κ := by
    ext ξ; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, m, hm, b, hb, hmem⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨m, hm, b, hb, ZFSet.mem_sUnion.mpr
        ⟨p, ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩, hmem⟩⟩
    · rintro ⟨m, hm, b, hb, hmem⟩
      obtain ⟨p, hpU, hpm⟩ := ZFSet.mem_sUnion.mp hmem
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, m, hm, b, hb, hpm⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ZFSet.pair (ZFSet.pair (ρ 0) m) b ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (rnd_pureDelta0_pairPairMem 2 1 0 5))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 2, E]
      (by simp [hW, h2M, hEM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  let E₀ := ZFSet.sep (fun z => ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ m) b) E
  have hE₀M : E₀ ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (by simp [hIM, hW, h2M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hEM
  let proj := ZFSet.sep (fun pr => ∃ z ∈ E₀, ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) (ZFSet.prod E₀ I)
  have hProjM : proj ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ m ∈ ρ 3, ∃ b ∈ ρ 4,
          ρ 0 = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 3 2 4).and (hPP 2 1 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [E₀, I, ZFSet.omega.{u}, zfNat.{u} 2]
      (by simp [hE₀M, hIM, hW, h2M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hE₀M hIM)
  have hSurj : HasSurjectionIn M E₀ I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun ξ hξ => ?_⟩
    · obtain ⟨_, ξ, hξ, m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hξ⟩, _, hz, ξ, hξ, m, hm, b, hb,
        rfl, rfl⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, _, _, hpr, hEq⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hpr
      rw [← h1] at hEq
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).1).1.symm
    · obtain ⟨_, m, hm, b, hb, hmem⟩ := ZFSet.mem_sep.mp (hIEq ▸ hξ)
      have hzE₀ : ZFSet.pair (ZFSet.pair ξ m) b ∈ E₀ :=
        ZFSet.mem_sep.mpr ⟨hmem, ξ, hξ, m, hm, b, hb, rfl⟩
      exact ⟨_, hzE₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzE₀, hξ⟩,
        _, hzE₀, ξ, hξ, m, hm, b, hb, rfl, rfl⟩⟩
  exact ⟨hIM, hasInjectionIn_trans hIM hE₀M hLamM (hasInjectionIn_of_hasSurjectionIn hIM hE₀M hSurj)
    (hasInjectionIn_trans hE₀M hEM hLamM (hasInjectionIn_of_subset hE₀M ZFSet.sep_subset) hEInj)⟩

/-- Helper: lifting a finite binary sequence `t ∈ 2^{<ω}` onto coordinate `ξ₀ ∈ κ` yields a set
with finite domain in `M`. -/
private theorem cohenPoset_lift_fin {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ξ₀ t : ZFSet.{u}} (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ) (htB : t ∈ rndBinSeqs.{u}) :
    let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
      (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
    tLift ∈ M ∧ IsFiniteIn M (dom tLift) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans hκM hξ₀κ
  have htM : t ∈ M := TransitiveModel.trans hB htB
  obtain ⟨ntW, hntW, htF⟩ := mem_finSeqs.mp htB
  obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hntW
  have hdomT : dom t = zfNat.{u} nt := dom_eq_of_isFunc htF
  have hntM : zfNat.{u} nt ∈ M := TransitiveModel.trans hW (zfNat_mem_omega nt)
  let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
    (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
  have htLiftM : tLift ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ dom (ρ 1), ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair (ρ 3) m) b ∧
          ZFSet.pair m b ∈ ρ 1) :=
      PureDelta0.bex_dom 1 (PureDelta0.bex 3 ((hPP 5 1 0 2).and (PureDelta0.pair_mem 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [t, zfNat.{u} 2, ξ₀] (by simp [htM, h2M, hξ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (TransitiveModel.prod_mem hκM hW) h2M)
  have hDomTLift : dom tLift = ZFSet.prod {ξ₀} (zfNat.{u} nt) := by
    ext u; rw [mem_dom, ZFSet.mem_prod]; constructor
    · rintro ⟨b, hub⟩
      obtain ⟨_, m, hm, _, _, hEq, _⟩ := ZFSet.mem_sep.mp hub
      exact ⟨ξ₀, ZFSet.mem_singleton.mpr rfl, m, hdomT ▸ hm, (ZFSet.pair_inj.mp hEq).1⟩
    · rintro ⟨_, hξ, m, hm, rfl⟩
      rw [ZFSet.mem_singleton.mp hξ]
      obtain ⟨b, hmb, _⟩ := htF.2 m hm
      have hb2 := (ZFSet.pair_mem_prod.mp (htF.1 hmb)).2
      exact ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hξ₀κ, isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt) hm⟩, hb2⟩,
        m, hdomT.symm ▸ hm, b, hb2, rfl, hmb⟩⟩
  refine ⟨htLiftM, ?_⟩
  rw [hDomTLift]
  have hProdM := TransitiveModel.prod_mem (TransitiveModel.singleton_mem hξ₀M) hntM
  let e := ZFSet.sep (fun pr => ∃ m ∈ zfNat.{u} nt, pr = ZFSet.pair m (ZFSet.pair ξ₀ m))
    (ZFSet.prod (zfNat.{u} nt) (ZFSet.prod {ξ₀} (zfNat.{u} nt)))
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ u ∈ ρ 2, u = ZFSet.pair (ρ 3) m ∧ ρ 0 = ZFSet.pair m u) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 1 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} nt, ZFSet.prod {ξ₀} (zfNat.{u} nt), ξ₀]
      (by simp [hntM, hProdM, hξ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun m => and_congr_right fun hm =>
        ⟨fun ⟨u, _, hu, h0⟩ => hu ▸ h0, fun h0 => ⟨ZFSet.pair ξ₀ m,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, rfl, h0⟩⟩)
      (TransitiveModel.prod_mem hntM hProdM)
  have heFunc : ZFSet.IsFunc (zfNat.{u} nt) (ZFSet.prod {ξ₀} (zfNat.{u} nt)) e :=
    ⟨ZFSet.sep_subset, fun m hm => ⟨ZFSet.pair ξ₀ m,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, hm⟩⟩, m, hm, rfl⟩,
      fun u hu => by
        obtain ⟨_, m', _, hEq⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
  refine ⟨nt, e, heM, ⟨heFunc, fun m₁ _ m₂ _ u _ h1 h2 => ?_⟩, heFunc, fun u hu => by
      obtain ⟨x, hξ, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain rfl := ZFSet.mem_singleton.mp hξ
      exact ⟨m, hm, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hu⟩, m, hm, rfl⟩⟩⟩
  obtain ⟨_, _, _, h1'⟩ := ZFSet.mem_sep.mp h1
  obtain ⟨_, _, _, h2'⟩ := ZFSet.mem_sep.mp h2
  obtain ⟨rfl, hu1⟩ := ZFSet.pair_inj.mp h1'
  obtain ⟨rfl, hu2⟩ := ZFSet.pair_inj.mp h2'
  exact (ZFSet.pair_inj.mp (hu1.symm.trans hu2)).2

/-- Key dense set for avoiding a nowhere-dense tree name `Φ : 2^{<ω} → antichainsIn M (Add(ω, κ))`
at a fresh Cohen coordinate `ξ₀ ∈ κ` outside the support of `Φ`. -/
private theorem cohenPoset_nwd_avoid_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ξ₀ Φ : ZFSet.{u}} (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M rndBinSeqs.{u} (antichainsIn M (cohenPoset M κ hκM)))
    (hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ u) :
    let poset := cohenPoset M κ hκM
    let D := ZFSet.sep (fun q =>
      (∃ s ∈ rndBinSeqs.{u},
        (∀ m ∈ dom s, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair m b ∈ s → ZFSet.pair (ZFSet.pair ξ₀ m) b ∈ q) ∧
        ∀ A ∈ ran Φ, ZFSet.pair s A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat q u) ∨
      (∃ s₀ ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s₀ ⊆ t →
        ∀ r ∈ poset.P, poset.Le r q →
          ∃ A ∈ ran Φ, ZFSet.pair t A ∈ Φ ∧ ∃ u ∈ A, poset.Compat r u)) poset.P
    D ∈ M ∧ poset.IsDense D := by
  classical
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans hκM hξ₀κ
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mp hΦFuns
  constructor
  · have hBr1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1,
          (∀ m ∈ dom s, ∀ b ∈ ρ 2,
            ZFSet.pair m b ∈ s → ZFSet.pair (ZFSet.pair (ρ 3) m) b ∈ ρ 0) ∧
          ∀ A ∈ ran (ρ 4), ZFSet.pair s A ∈ ρ 4 → ∀ u ∈ A,
            ¬ ∃ w ∈ ρ 5, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w u ∈ ρ 6) :=
      PureDelta0.bex 1
        ((PureDelta0.ball_dom 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
          (rnd_pureDelta0_pairPairMem 6 1 0 3)))).and
         (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
           (PureDelta0.ball 0 (PureDelta0.bex 8
             ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10))).not))))
    have hBr2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s₀ ∈ ρ 1, ∀ t ∈ ρ 1, s₀ ⊆ t → ∀ r ∈ ρ 5, ZFSet.pair r (ρ 0) ∈ ρ 6 →
          ∃ A ∈ ran (ρ 4), ZFSet.pair t A ∈ ρ 4 ∧ ∃ u ∈ A,
            ∃ w ∈ ρ 5, ZFSet.pair w r ∈ ρ 6 ∧ ZFSet.pair w u ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 0 3 9).imp
          (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 2 0 8).and
            (PureDelta0.bex 0 (PureDelta0.bex 10
              ((PureDelta0.pair_mem 0 3 12).and (PureDelta0.pair_mem 0 1 12))))))))))
    have hD1 := (hBr1.or hBr2).toDefinable1 (M := M)
      [rndBinSeqs.{u}, zfNat.{u} 2, ξ₀, Φ, poset.P, poset.le]
      (by simp [hB, h2M, hξ₀M, hΦM, poset.P_mem, poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
        envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  · intro p hpP
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    obtain ⟨sz, eD, _, heI, heS⟩ := hpFin
    let idxOf (i : Fin sz) : ℕ :=
      if h : ∃ m : ℕ, ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair ξ₀ (zfNat.{u} m)) ∈ eD
      then Classical.choose h + 1 else 0
    let m₀ : ℕ := Finset.univ.sup idxOf
    have hm₀Bound : ∀ m : ℕ, ZFSet.pair ξ₀ (zfNat.{u} m) ∈ dom p → m < m₀ := fun m hmDom => by
      obtain ⟨jW, hjW, hje⟩ := heS.2 _ hmDom
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega sz) hjW)
      let jf : Fin sz := ⟨j, zfNat_mem_iff.mp hjW⟩
      have hex : ∃ m' : ℕ, ZFSet.pair (zfNat.{u} jf.val) (ZFSet.pair ξ₀ (zfNat.{u} m')) ∈ eD :=
        ⟨m, hje⟩
      have hch : Classical.choose hex = m := zfNat_injective
        (ZFSet.pair_inj.mp ((isFunction_of_isFunc heI.1).2 _ _ _
          (Classical.choose_spec hex) hje)).2
      have hle : idxOf jf ≤ m₀ := Finset.le_sup (Finset.mem_univ jf)
      have hidx : idxOf jf = m + 1 := by simp only [idxOf, hex, ↓reduceDIte, hch]
      omega
    let v₀ : Fin m₀ → Bool := fun i =>
      decide (ZFSet.pair (ZFSet.pair ξ₀ (zfNat.{u} i.val)) (zfNat.{u} 1) ∈ p)
    let s₀ : ZFSet.{u} := rndOfFinBool.{u} v₀
    have hs₀B : s₀ ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨zfNat m₀, zfNat_mem_omega m₀, rndOfFinBool_isFunc v₀⟩
    have hs₀Agree : ∀ m ∈ zfNat.{u} m₀, ∀ b₁ b₂,
        ZFSet.pair (ZFSet.pair ξ₀ m) b₁ ∈ p → ZFSet.pair m b₂ ∈ s₀ → b₁ = b₂ := by
      intro m hm b₁ b₂ h1p h2s
      obtain ⟨mv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m₀) hm)
      obtain ⟨i, hiEq, rfl⟩ := (pair_mem_rndOfFinBool_iff v₀ _ _).mp h2s
      have hEqI : mv = i.val := zfNat_injective hiEq; subst hEqI
      have hb12 := (ZFSet.pair_mem_prod.mp (hpSub h1p)).2
      rcases eq_zero_or_one_of_mem_two hb12 with rfl | rfl
      · have hNot1 : ZFSet.pair (ZFSet.pair ξ₀ (zfNat.{u} i.val)) (zfNat.{u} 1) ∉ p := fun h =>
          zfNat_zero_ne_one (hpFn.2 _ _ _ h1p h)
        simp only [v₀, hNot1, decide_false, Bool.false_eq_true, ↓reduceIte]
      · simp only [v₀, h1p, decide_true, ↓reduceIte]
    by_cases hCase : ∃ t ∈ rndBinSeqs.{u}, s₀ ⊆ t ∧ ∃ r ∈ poset.P, poset.Le r p ∧
        ∀ A ∈ ran Φ, ZFSet.pair t A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat r u
    · obtain ⟨t, htB, hs₀t, r, hrP, hrp, hrIncompat⟩ := hCase
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_cohenPoset_P hκM).mp hrP
      have hprSub : p ⊆ r := ((cohenPoset_le_iff hκM).mp hrp).2.2
      -- Strip coordinates `(ξ₀, m)` not already in `p` from `r` to obtain `r'`.
      let r' := ZFSet.sep (fun z =>
          (∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, z ≠ ZFSet.pair (ZFSet.pair ξ₀ m) b) ∨
          z ∈ p) r
      have hr'M : r' ∈ M := by
        have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
          (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
            (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
              ⟨fun ⟨u, w, huw, hu, hw⟩ => by
                simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
               fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            (∀ m ∈ ρ 1, ∀ b ∈ ρ 2, ρ 0 ≠ ZFSet.pair (ZFSet.pair (ρ 3) m) b) ∨ ρ 0 ∈ ρ 4) :=
          (PureDelta0.ball 1 (PureDelta0.ball 3 (hPP 5 1 0 2).not)).or (PureDelta0.mem 0 4)
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 2, ξ₀, p]
          (by simp [hW, h2M, hξ₀M, hpM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hrM
      have hpr'Sub : p ⊆ r' := fun z hz => ZFSet.mem_sep.mpr ⟨hprSub hz, Or.inr hz⟩
      obtain ⟨ntW, hntW, htF⟩ := mem_finSeqs.mp htB
      obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hntW
      let tLift := ZFSet.sep (fun z => ∃ m ∈ dom t, ∃ b ∈ zfNat.{u} 2,
          z = ZFSet.pair (ZFSet.pair ξ₀ m) b ∧ ZFSet.pair m b ∈ t)
        (ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2))
      obtain ⟨htLiftM, hTLiftFin⟩ := cohenPoset_lift_fin hκM hξ₀κ htB
      let q := r' ∪ tLift
      have hqM : q ∈ M := TransitiveModel.union_mem hr'M htLiftM
      have hDomR'Sub : dom r' ⊆ dom r := fun x hx =>
        let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩
      have hDomQ : dom q = dom r' ∪ dom tLift := by
        ext u; simp only [q, mem_dom, ZFSet.mem_union]
        exact ⟨fun ⟨b, h⟩ => h.elim (fun h => Or.inl ⟨b, h⟩) (fun h => Or.inr ⟨b, h⟩),
          fun h => h.elim (fun ⟨b, h⟩ => ⟨b, Or.inl h⟩) (fun ⟨b, h⟩ => ⟨b, Or.inr h⟩)⟩
      have hAgreeR'T : ∀ x b₁ b₂, ZFSet.pair x b₁ ∈ r' → ZFSet.pair x b₂ ∈ tLift → b₁ = b₂ := by
        intro x b₁ b₂ h1' h2'
        obtain ⟨_, m, hm, b₂', hb₂', hEq, hmb₂⟩ := ZFSet.mem_sep.mp h2'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt) (dom_eq_of_isFunc htF ▸ hm)
        have hb₁2 := (ZFSet.pair_mem_prod.mp (hrSub (ZFSet.sep_subset h1'))).2
        have h1p : ZFSet.pair (ZFSet.pair ξ₀ m) b₁ ∈ p :=
          (ZFSet.mem_sep.mp h1').2.resolve_left (fun h => h m hmW b₁ hb₁2 rfl)
        obtain ⟨mv, rfl⟩ := mem_omega_iff.mp hmW
        have hmvLt : mv < m₀ := hm₀Bound mv (mem_dom.mpr ⟨b₁, h1p⟩)
        obtain ⟨b₀, hmb₀, _⟩ := (rndOfFinBool_isFunc v₀).2 (zfNat mv) (zfNat_mem_iff.mpr hmvLt)
        exact (hs₀Agree (zfNat mv) (zfNat_mem_iff.mpr hmvLt) b₁ b₀ h1p hmb₀).trans
          ((isFunction_of_isFunc htF).2 (zfNat mv) b₀ b₂ (hs₀t hmb₀) hmb₂)
      have hqP : q ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hqM, fun z hz =>
          (ZFSet.mem_union.mp hz).elim (fun h => hrSub (ZFSet.sep_subset h))
            (fun h => (ZFSet.mem_sep.mp h).1),
        ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hrFn.1 z (ZFSet.sep_subset h))
          (fun h => let ⟨_, m, _, b, _, hEq, _⟩ := ZFSet.mem_sep.mp h; ⟨ZFSet.pair ξ₀ m, b, hEq⟩),
         fun x b₁ b₂ h1 h2 => by
          rcases ZFSet.mem_union.mp h1 with h1' | h1' <;>
            rcases ZFSet.mem_union.mp h2 with h2' | h2'
          · exact hrFn.2 x b₁ b₂ (ZFSet.sep_subset h1') (ZFSet.sep_subset h2')
          · exact hAgreeR'T x b₁ b₂ h1' h2'
          · exact (hAgreeR'T x b₂ b₁ h2' h1').symm
          · obtain ⟨_, m₁, _, _, _, hEq1, hm1⟩ := ZFSet.mem_sep.mp h1'
            obtain ⟨_, m₂, _, _, _, hEq2, hm2⟩ := ZFSet.mem_sep.mp h2'
            obtain ⟨hx1, rfl⟩ := ZFSet.pair_inj.mp hEq1
            obtain ⟨hx2, rfl⟩ := ZFSet.pair_inj.mp hEq2
            have hmEq : m₁ = m₂ := (ZFSet.pair_inj.mp (hx1.symm.trans hx2)).2
            exact (isFunction_of_isFunc htF).2 m₁ b₁ b₂ hm1 (hmEq ▸ hm2)⟩,
        hDomQ ▸ isFiniteIn_union (dom_mem hr'M) (dom_mem htLiftM)
          (isFiniteIn_of_subset (dom_mem hr'M) (dom_mem hrM) hDomR'Sub hrFin) hTLiftFin⟩
      have hqIncompat : ∀ A ∈ ran Φ, ZFSet.pair t A ∈ Φ → ∀ u ∈ A, ¬ poset.Compat q u := by
        intro A hA htA u huA ⟨w, hwP, hwq, hwu⟩
        have hAEq : A = apply Φ t := (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) htA).symm
        have huΦ : u ∈ apply Φ t := hAEq ▸ huA
        have huP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 htA)).2).2.1 huA
        have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
        have hwqSub := ((cohenPoset_le_iff hκM).mp hwq).2.2
        have hwuSub := ((cohenPoset_le_iff hκM).mp hwu).2.2
        have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
        refine hrIncompat A hA htA u huA
          (cohenPoset_union_compat hκM hrP huP fun x b₁ b₂ h1 h2 => ?_)
        obtain ⟨x', hx', b₂', hb₂', hEq⟩ := ZFSet.mem_prod.mp (huSub h2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨ξ, _, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hx'
        have hNe : ξ ≠ ξ₀ := fun hEqξ => hFresh t htB u huΦ m hmW b₂ hb₂' (hEqξ ▸ h2)
        have h1r' : ZFSet.pair (ZFSet.pair ξ m) b₁ ∈ r' := ZFSet.mem_sep.mpr ⟨h1, Or.inl
          fun _ _ _ _ hEq' => hNe (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq').1).1⟩
        exact hwFn.2 _ b₁ b₂ (hwqSub (ZFSet.mem_union.mpr (Or.inl h1r'))) (hwuSub h2)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨t, htB, fun m hmDom b hb2 hmb => ?_,
        hqIncompat⟩⟩, (cohenPoset_le_iff hκM).mpr
          ⟨hqP, hpP, fun z hz => ZFSet.mem_union.mpr (Or.inl (hpr'Sub hz))⟩⟩
      exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀κ, isOrdinal_omega.isTransitive _ (zfNat_mem_omega nt)
          (dom_eq_of_isFunc htF ▸ hmDom)⟩, hb2⟩, m, hmDom, b, hb2, rfl, hmb⟩))
    · push Not at hCase
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr ⟨s₀, hs₀B, hCase⟩⟩, poset.le_refl p hpP⟩

/-- **Cohen Generic Avoidance of Nowhere-Dense Trees**: if `T ∈ M[G]` is a nowhere-dense tree in
`2^ω` represented by a nice antichain map `Φ : 2^{<ω} → antichainsIn M (Add(ω, κ))`, and `ξ₀ ∈ κ`
does not occur in the coordinate support of `Φ`, then `cohenReal M hκM G ξ₀` avoids `[T]`. -/
private theorem cohenPoset_fresh_real_avoids_nwd_tree (M : CTM.{u}) {κ ξ₀ Φ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξ₀κ : ξ₀ ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hΦFuns : letI : TransitiveModel M.carrier := M.model
      Φ ∈ TransitiveModel.funsIn M.carrier rndBinSeqs.{u}
        (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)))
    (hΦIff : ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ∃ u ∈ apply Φ s, u ∈ G)
    (hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ u)
    (hTNwd : IsNowhereDenseTree T) :
    ¬ InTreeBody (cohenReal M hκM G ξ₀) T := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mp hΦFuns
  obtain ⟨hDM, hDDense⟩ := cohenPoset_nwd_avoid_dense hκM hξ₀κ hΦFuns hFresh
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hDDense
  rcases (ZFSet.mem_sep.mp hqD).2 with ⟨s, hsB, hsAgree, hqIncompat⟩ | ⟨s₀, hs₀B, hqBranch⟩
  · -- Branch 1: `s ⊆ cohenReal G ξ₀` and `s ∉ T`.
    intro hxIn
    have hsSub : s ⊆ cohenReal M hκM G ξ₀ := fun pr hpr => by
      obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hsB
      obtain ⟨m, hm, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).2 q hqG m
        (isOrdinal_omega.isTransitive _ hmW hm) b hb2
        (hsAgree m (dom_eq_of_isFunc hsF ▸ hm) b hb2 hpr)
    obtain ⟨u, huΦ, huG⟩ := (hΦIff s hsB).mp (hxIn s hsB hsSub)
    obtain ⟨w, hwG, hwq, hwu⟩ := hG.directed hqG huG
    have hsPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hsB)
    exact hqIncompat (apply Φ s) (mem_ran.mpr ⟨s, hsPair⟩) hsPair u huΦ ⟨w, hG.subset hwG, hwq, hwu⟩
  · -- Branch 2: contradicts `IsNowhereDenseTree T`!
    exfalso
    obtain ⟨t, htB, hs₀t, htNotT⟩ := hTNwd.2 s₀ hs₀B
    have hqP : q ∈ poset.P := hG.subset hqG
    have hqM : q ∈ M.carrier := TransitiveModel.trans poset.P_mem hqP
    have hAtM : apply Φ t ∈ M.carrier :=
      TransitiveModel.trans (antichainsIn_mem poset) (apply_mem_codomain hΦFunc htB)
    -- Dense set `E_t = {w ∈ P | (∃ u ∈ apply Φ t, w ≤ u) ∨ ¬ Compat w q}`.
    let Et := ZFSet.sep (fun w =>
        (∃ u ∈ apply Φ t, poset.Le w u) ∨ ¬ poset.Compat w q) poset.P
    have hEtM : Et ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ u ∈ ρ 1, ZFSet.pair (ρ 0) u ∈ ρ 2) ∨
          ¬ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 2 ∧ ZFSet.pair r (ρ 4) ∈ ρ 2) :=
        (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply Φ t, poset.le, poset.P, q]
        (by simp [hAtM, poset.le_mem, poset.P_mem, hqM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hEtDense : poset.IsDense Et := fun p hpP => by
      by_cases hComp : poset.Compat p q
      · obtain ⟨r, hrP, hrp, hrq⟩ := hComp
        obtain ⟨A, _, htA, u, huA, w, hwP, hwr, hwu⟩ := hqBranch t htB hs₀t r hrP hrq
        have hAEq : A = apply Φ t := (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) htA).symm
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl ⟨u, hAEq ▸ huA, hwu⟩⟩, poset.le_trans hwr hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr hComp⟩, poset.le_refl p hpP⟩
    obtain ⟨w, hwG, hwEt⟩ := hG.meets_dense Et hEtM hEtDense
    rcases (ZFSet.mem_sep.mp hwEt).2 with ⟨u, huΦ, hwu⟩ | hIncompat
    · have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc htB)).2.1 huΦ
      exact htNotT ((hΦIff t htB).mpr ⟨u, huΦ, hG.upward hwG huP hwu⟩)
    · obtain ⟨r, hrG, hrw, hrq⟩ := hG.directed hwG hqG
      exact hIncompat ⟨r, hG.subset hrG, hrw, hrq⟩

/-- **Cohen Separation of `cov(ℳ) = ℵ₁`**: forcing with `Add(ω, κ)` over any CTM `M` with
`|κ| ≥ ℵ₂` (i.e. `¬ HasInjectionIn M κ (aleph1In M)`) refutes `MeagreCoveringEqAleph1In`. -/
theorem cohenPoset_not_meagreCoveringEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hℱNe : ∃ T₀, T₀ ∈ ℱ := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn MG := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨T₀, hT₀, _⟩ := hℱCov z0 hz0In
    exact ⟨T₀, hT₀⟩
  obtain ⟨T₀, hT₀ℱ⟩ := hℱNe
  let Dom := ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u}
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) ℱ e ∧
        (∀ T ∈ ℱ, ∃ α ∈ aleph1In M.carrier, ZFSet.pair α T ∈ e) ∧
      ∃ X ∈ MG, ∀ α ∈ aleph1In M.carrier, ∀ s ∈ rndBinSeqs.{u},
          ZFSet.pair α s ∈ X ↔ s ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hℱMG h1MG hT₀ℱ (h1Eq ▸ hℱInj)
    let X := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ s ∈ rndBinSeqs.{u},
        pr = ZFSet.pair α s ∧ ∃ T ∈ ℱ, ZFSet.pair α T ∈ e ∧ s ∈ T) Dom
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair α s ∧ ∃ T ∈ ρ 3, ZFSet.pair α T ∈ ρ 4 ∧ s ∈ T) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, rndBinSeqs.{u}, ℱ, e]
        (by simp [MG, poset, h1MG, rndBinSeqs_mem, hℱMG, heMG])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem h1MG rndBinSeqs_mem)
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, fun α hα s hs => ?_⟩
    simp only [X, Dom, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, T, _, hαT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT) ▸ hsT
    · intro hsT
      have hαT := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      exact ⟨⟨hα, hs⟩, α, hα, s, hs, rfl, apply e α,
        (ZFSet.pair_mem_prod.mp (heFunc.1 hαT)).2, hαT, hsT⟩
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem aleph1In_mem rndBinSeqs_mem
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  -- Find a fresh coordinate `ξ₀ ∈ κ` outside the `≤ ℵ₁` coordinate support of `Φ`.
  obtain ⟨ξ₀, hξ₀κ, hξ₀Fresh⟩ : ∃ ξ₀ ∈ κ, ∀ u ∈ Dom, ∀ p ∈ apply Φ u,
      ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hDomInj1 : HasInjectionIn M.carrier Dom (aleph1In M.carrier) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map hω1M rndBinSeqs_mem hω1M hω1M
          (hasInjectionIn_of_subset hω1M fun _ h => h)
          (hasInjectionIn_trans rndBinSeqs_mem hW hω1M isCountableIn_rndBinSeqs
            (hasInjectionIn_of_subset hW omega_subset_aleph1In)))
        (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    obtain ⟨hIM, hIInj1⟩ := cohenPoset_support_card_le hκM hDomM hω1M isOrdinal_aleph1In
      omega_subset_aleph1In hDomInj1 hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM hω1M (hasInjectionIn_of_subset hκM hAll) hIInj1)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩)⟩
  -- `cohenReal M hκM G ξ₀` must lie in `[T]` for some `T = e(α) ∈ ℱ`.
  obtain ⟨T, hTℱ, hxInT⟩ := hℱCov (cohenReal M hκM G ξ₀)
    (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).1
  obtain ⟨α, hα1, hαT⟩ := heSurj T hTℱ
  have hTeq : apply e α = T := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT
  -- Slice `Φ` at `α` to obtain `Φα : rndBinSeqs → antichainsIn M poset`.
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα1
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Φα := ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{u}, ∃ A ∈ antichainsIn M.carrier poset,
      pr = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair α s) A ∈ Φ)
    (ZFSet.prod rndBinSeqs.{u} (antichainsIn M.carrier poset))
  have hΦαM : Φα ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair (ρ 3) s) A ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [rndBinSeqs.{u}, antichainsIn M.carrier poset, α, Φ]
      (by simp [hB, antichainsIn_mem poset, hαM, hΦM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hB (antichainsIn_mem poset))
  have hΦαFunc : ZFSet.IsFunc rndBinSeqs.{u} (antichainsIn M.carrier poset) Φα := by
    refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
    obtain ⟨A, hαsA, hU⟩ := hΦFunc.2 (ZFSet.pair α s) (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, A, hAP, rfl, hαsA⟩,
      fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hαsA'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hU A' hαsA'
  have hΦαApp : ∀ s ∈ rndBinSeqs.{u}, apply Φα s = apply Φ (ZFSet.pair α s) := fun s hsB => by
    have hαsDom : ZFSet.pair α s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩
    have hαsA := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hαsDom)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hΦαFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, apply Φ (ZFSet.pair α s), hAP, rfl, hαsA⟩)
  exact cohenPoset_fresh_real_avoids_nwd_tree M hκM hξ₀κ hG
    ((TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mpr ⟨hΦαM, hΦαFunc⟩)
    (fun s hsB => by
      rw [hΦαApp s hsB, ← hTeq, ← hXMem α hα1 s hsB, ← hXeq]
      exact hΦIff _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) G hG)
    (fun s hsB u hu => hξ₀Fresh _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) u (hΦαApp s hsB ▸ hu))
    (hℱNwd T hTℱ) hxInT

/-- **Cohen Separation of Sierpiński Sets**: forcing with `Add(ω, κ)` (`|κ| ≥ ℵ₂`) refutes
`ExistsSierpinskiSetIn`. -/
theorem cohenPoset_not_existsSierpinskiSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ ExistsSierpinskiSetIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
  fun hS => cohenPoset_not_meagreCoveringEqAleph1In M hκM hκBig hG
    (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS)

/-- **Cohen Luzin Set Theorem**: for any `κ ∈ M` with `ℵ₁^M ⊆ κ`, the first `ℵ₁` Cohen reals
added by `Add(ω, κ)` form a Luzin set in `2^ω` inside `M[G]`. -/
theorem cohenPoset_existsLuzinSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h1Sub : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ExistsLuzinSetIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  let F := ZFSet.sUnion (genericSet poset G)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp
        (hG.subset ((mem_genericSet hG.subset).mp hpG))).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1p⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2p⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨q, hqG, hqp₁, hqp₂⟩ := hG.directed ((mem_genericSet hG.subset).mp hp₁G)
        ((mem_genericSet hG.subset).mp hp₂G)
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.2.1.2 x y₁ y₂
        (((cohenPoset_le_iff hκM).mp hqp₁).2.2 h1p) (((cohenPoset_le_iff hκM).mp hqp₂).2.2 h2p)
  -- Build the indexing map `e : aleph1In MG → cantorRealsIn MG` sending `ξ ↦ cohenReal M hκM G ξ`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  let e := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In MG, ∃ x ∈ cantorRealsIn MG,
      pr = ZFSet.pair ξ x ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        (ZFSet.pair m b ∈ x ↔ ZFSet.pair (ZFSet.pair ξ m) b ∈ F))
    (ZFSet.prod (aleph1In MG) (cantorRealsIn MG))
  have heMG : e ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∀ m ∈ ρ 3, ∀ b ∈ ρ 4, (ZFSet.pair m b ∈ x ↔ ZFSet.pair (ZFSet.pair ξ m) b ∈ ρ 5)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 2).iff
          (rnd_pureDelta0_pairPairMem 3 1 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, cantorRealsIn MG, ZFSet.omega.{u}, zfNat.{u} 2, F]
      (by simp [hω1MG, cantorRealsIn_mem, hW, h2M, hFMG])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hω1MG cantorRealsIn_mem)
  have heInj : IsInjection (aleph1In MG) (cantorRealsIn MG) e := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ1 => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ x hxC h1 h2 => ?_⟩
    · have hξκ : ξ ∈ κ := h1Sub (h1Eq ▸ hξ1)
      have hxC := (cohenReal_mem_cantorRealsIn M hκM hξκ hG).1
      refine ⟨cohenReal M hκM G ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxC⟩,
        ξ, hξ1, cohenReal M hκM G ξ, hxC, rfl, fun m hm b hb =>
          ⟨fun h => by
            obtain ⟨_, _, _, _, _, hp, hF⟩ := (mem_cohenReal M hκM).mp h
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hF,
           fun hF => (mem_cohenReal M hκM).mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl, hF⟩⟩⟩,
        fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'C, hp, hIff⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hx'F := (mem_cantorRealsIn.mp hx'C).2
      apply ZFSet.ext; intro pr; constructor
      · intro hpr
        obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx'F.1 hpr)
        exact (mem_cohenReal M hκM).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl,
          (hIff m hm b hb).mp hpr⟩
      · intro hpr
        obtain ⟨_, m, hm, b, hb, rfl, hF⟩ := (mem_cohenReal M hκM).mp hpr
        exact (hIff m hm b hb).mpr hF
    · by_contra hne
      obtain ⟨_, _, _, _, _, hp1, hIff1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hIff2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨hDM, hDDense⟩ :=
        cohenPoset_dense_diff (M := M.carrier) hκM (h1Sub (h1Eq ▸ hξ₁)) (h1Sub (h1Eq ▸ hξ₂)) hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      obtain ⟨_, m, hmW, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
      have h1F : ZFSet.pair (ZFSet.pair ξ₁ m) (zfNat.{u} 1) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
      have h0F : ZFSet.pair (ZFSet.pair ξ₂ m) ∅ ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
      have h1x : ZFSet.pair m (zfNat.{u} 1) ∈ x :=
        (hIff1 m hmW (zfNat 1) (zfNat_mem_iff.mpr (by omega))).mpr h1F
      have h1F2 : ZFSet.pair (ZFSet.pair ξ₂ m) (zfNat.{u} 1) ∈ F :=
        (hIff2 m hmW (zfNat 1) (zfNat_mem_iff.mpr (by omega))).mp h1x
      exact zfNat_zero_ne_one (hFFn.2 _ ∅ (zfNat 1) h0F h1F2)
  have heApp : ∀ ξ ∈ aleph1In MG, apply e ξ = cohenReal M hκM G ξ := fun ξ hξ1 => by
    have hξκ : ξ ∈ κ := h1Sub (h1Eq ▸ hξ1)
    have hxC := (cohenReal_mem_cantorRealsIn M hκM hξκ hG).1
    exact apply_eq_of_mem (isFunction_of_isFunc heInj.1) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxC⟩, ξ, hξ1, cohenReal M hκM G ξ, hxC, rfl,
        fun m hm b hb => ⟨fun h => by
            obtain ⟨_, _, _, _, _, hp, hF⟩ := (mem_cohenReal M hκM).mp h
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hF,
          fun hF => (mem_cohenReal M hκM).mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl, hF⟩⟩⟩)
  let L := ran e
  have hLMG : L ∈ MG := ran_mem heMG
  have hLSub : L ⊆ cantorRealsIn MG := fun x hx => by
    obtain ⟨ξ, hξx⟩ := mem_ran.mp hx; exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hξx)).2
  have hLUnc : ¬ IsCountableIn MG L := fun hLCnt =>
    not_hasInjectionIn_cardSuccIn (M := MG) hW (hasInjectionIn_trans hω1MG hLMG hW
      ⟨e, heMG, ⟨fun pr hpr => let ⟨ξ, hξ, _, _, hE⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hE ▸ hpr⟩⟩, heInj.1.2⟩,
       fun ξ₁ hξ₁ ξ₂ hξ₂ x hx h1 h2 => heInj.2 ξ₁ hξ₁ ξ₂ hξ₂ x (hLSub hx) h1 h2⟩ hLCnt)
  refine ⟨L, hLMG, hLUnc, hLSub, fun T hTMG hTNwd => ?_⟩
  -- Find a nice antichain map `Φ : rndBinSeqs → antichainsIn M poset` for `T ⊆ rndBinSeqs`.
  have ⟨τ, hτM, hτName, hTeq⟩ := hTMG
  have hBM : rndBinSeqs.{u} ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model; exact rndBinSeqs_mem
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hBM hτM hτName
  -- The coordinate support `I ⊆ κ` of `Φ` is countable in `M` (hence in `MG`).
  obtain ⟨hIM, hICntM⟩ :
      let I := ZFSet.sep (fun ξ => ∃ s ∈ rndBinSeqs.{u}, ∃ p ∈ apply Φ s,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
      I ∈ M.carrier ∧ IsCountableIn M.carrier I := by
    have : TransitiveModel M.carrier := M.model
    exact cohenPoset_support_card_le hκM rndBinSeqs_mem TransitiveModel.omega_mem
      isOrdinal_omega (fun _ h => h) isCountableIn_rndBinSeqs hΦFuns
  let I := ZFSet.sep (fun ξ => ∃ s ∈ rndBinSeqs.{u}, ∃ p ∈ apply Φ s,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIMG : I ∈ MG := subset_genericExtension poset hG.one_mem hIM
  have hICntMG : IsCountableIn MG I := by
    obtain ⟨g, hgM, hgInj⟩ := hICntM
    exact ⟨g, subset_genericExtension poset hG.one_mem hgM, hgInj⟩
  -- Every `x ∈ L ∩ [T]` must equal `e(ξ)` for some `ξ ∈ aleph1In MG ∩ I`.
  let J := aleph1In MG ∩ I
  have hJMG : J ∈ MG := TransitiveModel.inter_mem hω1MG hIMG
  have hJCntMG : IsCountableIn MG J := hasInjectionIn_trans hJMG hIMG hW
    (hasInjectionIn_of_subset hJMG fun _ h => (ZFSet.mem_inter.mp h).2) hICntMG
  have hSepSub : ZFSet.sep (fun x => InTreeBody x T) L ⊆ ran (restrict e J) := by
    intro x hx
    obtain ⟨hxL, hxInT⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨ξ, hξx⟩ := mem_ran.mp hxL
    have hξ1 : ξ ∈ aleph1In MG := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξx)).1
    have hxEq : x = cohenReal M hκM G ξ :=
      (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξx).symm.trans (heApp ξ hξ1)
    have hξI : ξ ∈ I := by
      by_contra hNotI
      have hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s,
          ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∉ u :=
        fun s hs u hu m hm b hb hmem =>
          hNotI (ZFSet.mem_sep.mpr ⟨h1Sub (h1Eq ▸ hξ1), s, hs, u, hu, m, hm, b, hb, hmem⟩)
      exact cohenPoset_fresh_real_avoids_nwd_tree M hκM (h1Sub (h1Eq ▸ hξ1)) hG hΦFuns
        (fun s hs => hTeq ▸ hΦIff s hs G hG) hFresh hTNwd (hxEq ▸ hxInT)
    exact mem_ran.mpr ⟨ξ, mem_restrict.mpr ⟨hξx, ξ, ZFSet.mem_inter.mpr ⟨hξ1, hξI⟩, x, rfl⟩⟩
  have hRanCnt : IsCountableIn MG (ran (restrict e J)) := isCountableIn_of_hasSurjectionIn
    (ran_mem (restrict_mem heMG hJMG)) hJMG ⟨restrict e J, restrict_mem heMG hJMG,
      ⟨fun pr hpr => let ⟨_, ξ, hξJ, _, hE⟩ := mem_restrict.mp hpr
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hξJ, mem_ran.mpr ⟨ξ, hE ▸ hpr⟩⟩,
       fun ξ hξJ => let ⟨x, hξx, hU⟩ := heInj.1.2 ξ (ZFSet.mem_inter.mp hξJ).1
          ⟨x, mem_restrict.mpr ⟨hξx, ξ, hξJ, x, rfl⟩, fun x' hx' => hU x' (mem_restrict.mp hx').1⟩⟩,
      fun x hx => by
        obtain ⟨ξ, hξx⟩ := mem_ran.mp hx
        obtain ⟨_, ξ', hξ'J, _, hp⟩ := mem_restrict.mp hξx
        exact ⟨ξ, (ZFSet.pair_inj.mp hp).1 ▸ hξ'J, hξx⟩⟩ hJCntMG
  exact hasInjectionIn_trans (sep_inTreeBody_mem hLMG hTMG) (ran_mem (restrict_mem heMG hJMG)) hW
    (hasInjectionIn_of_subset (sep_inTreeBody_mem hLMG hTMG) hSepSub) hRanCnt

/-- **Cohen `non(ℳ) = ℵ₁` Theorem**: for any `κ ∈ M` with `ℵ₁^M ⊆ κ`, forcing with `Add(ω, κ)`
satisfies `MeagreUniformityEqAleph1In`. -/
theorem cohenPoset_meagreUniformityEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h1Sub : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    MeagreUniformityEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
  letI : TransitiveModel (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
    (M.extend (cohenPoset M.carrier κ hκM) hG).model
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (cohenPoset_existsLuzinSetIn M hκM h1Sub hG)

end CohenCichon

end TopologyByExample.Forcing
