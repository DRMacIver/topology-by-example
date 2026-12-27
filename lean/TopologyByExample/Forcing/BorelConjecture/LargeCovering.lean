/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelConjecture.Criteria
public import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals

/-!
# Borel's conjecture fails when the covering number of the meagre ideal is large

If `cov(ℳ) > ℵ₁`, then for every family of `ℵ₁` functions on `ω` there is a function which agrees
infinitely often with each of them, so every family of `ℵ₁` slowly growing codes is predicted along
every function.

* `not_borelIn_of_exists_predicts`: if every family of `ℵ₁` functions is predicted along every
  function, then Borel's conjecture fails.
* `not_borelIn_of_not_meagreCoveringEqAleph1In`: if `cov(ℳ) > ℵ₁` in a transitive model, then
  Borel's conjecture fails in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The value `k` at `n` is read off a binary sequence `s` whose bits in the column of `n`
are `0` below `k` and `1` at `k`. -/
private def SetReads (e s n k : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    q = ZFSet.pair n j → ZFSet.pair q m ∈ e →
      (j ∈ k → ZFSet.pair m (zfNat 0) ∈ s) ∧ (j = k → ZFSet.pair m (zfNat 1) ∈ s)

private theorem pureDelta0_setReads (s n k w q e o l : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ j ∈ ρ w, ∀ m ∈ ρ w, ∀ r ∈ ρ q, r = ZFSet.pair (ρ n) j → ZFSet.pair r m ∈ ρ e →
      (j ∈ ρ k → ZFSet.pair m (ρ o) ∈ ρ s) ∧ (j = ρ k → ZFSet.pair m (ρ l) ∈ ρ s)) :=
  PureDelta0.ball w (PureDelta0.ball (w + 1) (PureDelta0.ball (q + 2)
    ((PureDelta0.isPair (n + 3) 2 0).imp ((PureDelta0.pair_mem 0 1 (e + 3)).imp
      (((PureDelta0.mem 2 (k + 3)).imp (PureDelta0.pair_mem 1 (o + 3) (s + 3))).and
        ((PureDelta0.eq 2 (k + 3)).imp (PureDelta0.pair_mem 1 (l + 3) (s + 3))))))))

/-- If `cov(ℳ) > ℵ₁`, one function agrees infinitely often along `f` with every member of a
family of size `ℵ₁`. -/
private theorem exists_predicts_of_covering (hcov : ¬ MeagreCoveringEqAleph1In M)
    {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M X (aleph1In M)) {f : ℕ → ℕ} (hf : code.{u} f ∈ M) :
    ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts X f g := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M := prod_mem hW hW
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0 : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hI : ZFSet.prod X ZFSet.omega ∈ M := prod_mem hX hW
  obtain ⟨e, he, p, hp, hpi⟩ := exists_pairing M
  have hread (s : ZFSet.{u}) (n k : ℕ) : SetReads e s (zfNat n) (zfNat k) ↔
      (∀ j < k, ZFSet.pair (zfNat (p n j)) (zfNat 0) ∈ s) ∧
        ZFSet.pair (zfNat (p n k)) (zfNat 1) ∈ s := by
    simp only [SetReads, forall_mem_omega, zfNat_mem_iff, zfNat_injective.eq_iff]
    constructor
    · intro h
      have h' (j) := h j _ _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩) rfl
        ((hp n j _).mpr rfl)
      exact ⟨fun j ↦ (h' j).1, (h' k).2 rfl⟩
    · rintro ⟨h, h'⟩ j m q - rfl hm
      obtain rfl := (hp n j m).mp hm
      exact ⟨h j, fun hj ↦ hj ▸ h'⟩
  let Hit (s x N : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    N ⊆ n ∧ ZFSet.pair n m ∈ code f ∧ ZFSet.pair m k ∈ x ∧ SetReads e s n k
  have hHit (s : ZFSet.{u}) (a : ℕ → ℕ) (N : ℕ) : Hit s (code a) (zfNat N) ↔
      ∃ n, N ≤ n ∧ SetReads e s (zfNat n) (zfNat (a (f n))) := by
    simp only [Hit, exists_mem_omega, zfNat_subset_iff, pair_code]
    exact ⟨fun ⟨n, _, _, hn, hm, hk, h⟩ ↦ ⟨n, hn, hm ▸ hk ▸ h⟩,
      fun ⟨n, hn, h⟩ ↦ ⟨n, _, _, hn, rfl, rfl, h⟩⟩
  let P (i T : ZFSet.{u}) := ∀ x ∈ X, ∀ N ∈ ZFSet.omega, i = ZFSet.pair x N →
    ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ¬ Hit s x N
  have hHitD (s x N w q e' o l g : ℕ) := PureDelta0.bex.{u} w (PureDelta0.bex (w + 1)
    (PureDelta0.bex (w + 2) ((PureDelta0.subset (N + 3) 2).and
      ((PureDelta0.pair_mem 2 1 (g + 3)).and ((PureDelta0.pair_mem 1 0 (x + 3)).and
        (pureDelta0_setReads (s + 3) 2 0 (w + 3) (q + 3) (e' + 3) (o + 3) (l + 3)))))))
  have hP : Definable2 M P := by
    have h := PureDelta0.ball.{u} 2 (PureDelta0.ball 4 ((PureDelta0.isPair 1 0 2).imp
      (PureDelta0.ball 6 ((PureDelta0.mem 0 4).iff (hHitD 0 2 1 6 8 9 10 11 12).not))))
    exact (h.toDefinable2 (M := M) [X, ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega ZFSet.omega,
      e, zfNat 0, zfNat 1, code f] (by simp [hX, hW, hB, hWW, he, h0, h1, hf])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨S, hS, hSf, hSs⟩ := exists_selector_of_definable hI (powersetIn_mem hB) hP fun i hi ↦ by
    obtain ⟨x, hx, N, hN, rfl⟩ := ZFSet.mem_prod.mp hi
    have hd : Definable1 M (fun s ↦ ¬ Hit s x N) :=
      ((hHitD 0 1 2 3 4 5 6 7 8).not.toDefinable1 (M := M) [x, N, ZFSet.omega,
        ZFSet.prod ZFSet.omega ZFSet.omega, e, zfNat 0, zfNat 1, code f]
        (by simp [TransitiveModel.trans hX hx, TransitiveModel.trans hW hN, hW, hWW, he, h0, h1,
          hf])).of_iff fun _ _ ↦ Iff.rfl
    refine ⟨_, (mem_powersetIn hB).mpr ⟨sep_mem_of_definable hd hB, ZFSet.sep_subset⟩, ?_⟩
    intro y _ K _ hyK s hs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hyK
    exact ZFSet.mem_sep.trans (and_iff_right hs)
  have hT (a : ℕ → ℕ) (ha : code a ∈ X) (N : ℕ) (s) (hs : s ∈ rndBinSeqs.{u}) :
      s ∈ apply S (ZFSet.pair (code a) (zfNat N)) ↔
        ¬ ∃ n, N ≤ n ∧ SetReads e s (zfNat n) (zfNat (a (f n))) := by
    rw [← hHit]
    exact hSs _ (ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega N⟩) _ ha _ (zfNat_mem_omega N) rfl
      s hs
  have hcard : HasInjectionIn M (ran S) (aleph1In M) := by
    refine hasInjectionIn_trans (ran_mem hS) hI aleph1In_mem
      (hasInjectionIn_ran_of_func hI hS hSf) ?_
    exact hasInjectionIn_trans hI (prod_mem aleph1In_mem hW) aleph1In_mem
      (hasInjectionIn_prod_map hX hW aleph1In_mem hW hc (hasInjectionIn_refl hW))
      (hasInjectionIn_infinite_ord_prod_omega aleph1In_mem isOrdinal_aleph1In
        omega_subset_aleph1In)
  have hex : ∃ z ∈ cantorRealsIn M, ∀ T ∈ ran S, ¬ InTreeBody z T := by
    by_contra! hno
    refine hcov ⟨ran S, ran_mem hS, hcard, fun T hTr ↦ ?_, hno⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hTr
    obtain ⟨hiI, hTB⟩ := ZFSet.pair_mem_prod.mp (hSf.1 hi)
    refine ⟨((mem_powersetIn hB).mp hTB).2, fun s hsB ↦ ?_⟩
    obtain ⟨x, hx, N, hN, rfl⟩ := ZFSet.mem_prod.mp hiI
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    rw [← apply_eq_of_mem (isFunction_of_isFunc hSf) hi]
    obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hsB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hfin : {n | ∃ j, p n j < m}.Finite := by
      have : {q : ℕ × ℕ | p q.1 q.2 < m}.Finite :=
        Set.Finite.of_finite_image ((Set.finite_lt_nat m).subset
          (Set.image_subset_iff.mpr fun _ h ↦ h)) (f := fun q : ℕ × ℕ ↦ p q.1 q.2)
          fun q _ r _ h ↦ Prod.ext (hpi _ _ _ _ h).1 (hpi _ _ _ _ h).2
      exact (this.image Prod.fst).subset fun n ⟨j, hj⟩ ↦ ⟨(n, j), hj, rfl⟩
    obtain ⟨n, hnN, hn⟩ : ∃ n, N ≤ n ∧ ∀ j, m ≤ p n j := by
      obtain ⟨n, hn, hn'⟩ := (hfin.union (Set.finite_lt_nat N)).infinite_compl.nonempty
        |>.imp fun n hn ↦ not_or.mp hn
      exact ⟨n, not_lt.mp hn', fun j ↦ not_lt.mp fun h ↦ hn ⟨j, h⟩⟩
    let k := a (f n)
    let L := m + (Finset.range (k + 1)).sup (p n) + 1
    have hL (j) (hj : j ≤ k) : p n j < L := by
      have : p n j ≤ (Finset.range (k + 1)).sup (p n) :=
        Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
      omega
    classical
    let w (i : Fin L) : Bool :=
      if i.val < m then decide (ZFSet.pair (zfNat.{u} i.val) (zfNat 1) ∈ s) else i.val = p n k
    have hwB : rndOfFinBool.{u} w ∈ rndBinSeqs :=
      mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, rndOfFinBool_isFunc w⟩
    refine ⟨rndOfFinBool w, hwB, fun q hq ↦ ?_, fun hmem ↦ (hT a hx N _ hwB).mp hmem
      ⟨n, hnN, (hread _ n _).mpr ⟨fun j hj ↦ ?_, ?_⟩⟩⟩
    · obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hq)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
      have him := zfNat_mem_iff.mp hi
      refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, by omega⟩, rfl, ?_⟩
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
      have hb2 := zfNat_mem_iff.mp hb
      by_cases h : ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s
      · simpa [w, him, h] using (isFunction_of_isFunc hsf).2 _ _ _ hq h
      · have : b ≠ 1 := fun h' ↦ h (h' ▸ hq)
        obtain rfl : b = 0 := by omega
        simp [w, him, h]
        rfl
    · refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨_, hL j hj.le⟩, rfl, ?_⟩
      have : p n j ≠ p n k := fun h ↦ hj.ne (hpi _ _ _ _ h).2
      simp [w, (hn j).not_gt, this]
      rfl
    · refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨_, hL k le_rfl⟩, rfl, ?_⟩
      simp [w, (hn k).not_gt]
  obtain ⟨z, hz, hzT⟩ := hex
  obtain ⟨hzM, hzf⟩ := mem_cantorRealsIn.mp hz
  have huniq {n j k : ℕ} (hj : SetReads e z (zfNat n) (zfNat j))
      (hk : SetReads e z (zfNat n) (zfNat k)) : j = k := by
    have key {j k : ℕ} (hj : SetReads e z (zfNat n) (zfNat j))
        (hk : SetReads e z (zfNat n) (zfNat k)) : ¬ j < k := fun h ↦
      Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hzf).2 _ _ _
        (((hread z n k).mp hk).1 j h) ((hread z n j).mp hj).2))
    exact le_antisymm (not_lt.mp (key hk hj)) (not_lt.mp (key hj hk))
  have hG : Definable2 M (fun n k ↦ ∀ j ∈ ZFSet.omega, SetReads e z n j → j = k) := by
    have h := PureDelta0.ball.{u} 2 ((pureDelta0_setReads 8 1 0 3 4 5 6 7).imp (PureDelta0.eq 0 2))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, e, zfNat 0,
      zfNat 1, z] (by simp [hW, hWW, he, h0, h1, hzM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgs⟩ := choose_fun hG fun n ↦ by
    simp only [forall_mem_omega, zfNat_injective.eq_iff]
    by_cases h : ∃ k : ℕ, SetReads e z (zfNat n) (zfNat k)
    · obtain ⟨k, hk⟩ := h
      exact ⟨k, fun j hj ↦ huniq hj hk⟩
    · exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  simp only [forall_mem_omega, zfNat_injective.eq_iff] at hgs
  refine ⟨g, hg, fun a ha N ↦ ?_⟩
  have hi : ZFSet.pair (code a) (zfNat N) ∈ ZFSet.prod X ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega N⟩
  have hno := hzT _ (mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hSf)
    ((dom_eq_of_isFunc hSf).symm ▸ hi)⟩)
  unfold InTreeBody at hno
  push Not at hno
  obtain ⟨s, hsB, hsz, hsT⟩ := hno
  rw [hT a ha N s hsB, not_not] at hsT
  obtain ⟨n, hn, h⟩ := hsT
  refine ⟨n, hn, hgs n _ ((hread z n _).mpr ?_)⟩
  have h := (hread s n _).mp h
  exact ⟨fun j hj ↦ hsz (h.1 j hj), hsz h.2⟩

/-- If every family of `ℵ₁` functions is predicted along every function, then Borel's conjecture
fails, since there are uncountable families of `ℵ₁` codes. -/
theorem not_borelIn_of_exists_predicts
    (hp : ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
      ∀ f : ℕ → ℕ, code.{u} f ∈ M → ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts X f g) :
    ¬ BorelIn M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hu : ¬ IsCountableIn M (omegaFunsIn M) := fun hc ↦ by
    obtain ⟨b, hb, hbs⟩ := exists_bound_of_countable hO hc fun _ h ↦ h
    have hP : Definable2 M (fun n k ↦ ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ code b → i ∈ k) :=
      ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 0 2))).toDefinable2
        (M := M) [ZFSet.omega, code b] (by simp [omega_mem (M := M), hb])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨c, hc, hcs⟩ := choose_fun hP fun n ↦ by
      simp only [forall_mem_omega, zfNat_mem_iff, pair_code]
      exact ⟨b n + 1, fun i hi ↦ hi ▸ Nat.lt_succ_self _⟩
    simp only [forall_mem_omega, zfNat_mem_iff, pair_code] at hcs
    obtain ⟨N, hN⟩ := hbs c (code_mem_iff.mpr hc)
    exact (hcs N _ rfl).not_ge (hN N le_rfl)
  obtain ⟨j, hj, hji⟩ : HasInjectionIn M (aleph1In M) (omegaFunsIn M) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hO omega_mem hu
  have hF : ran j ∈ M := ran_mem hj
  have hFu : ¬ IsCountableIn M (ran j) := fun hc ↦ not_isCountableIn_aleph1In (M := M)
    (isCountableIn_of_hasInjectionIn h1 hF ⟨j, hj, ⟨fun q hq ↦ by
      obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hji.1.1 hq)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hq⟩⟩, hji.1.2⟩,
      fun x hx y hy z _ hxz hyz ↦ hji.2 x hx y hy z
        (ZFSet.pair_mem_prod.mp (hji.1.1 hxz)).2 hxz hyz⟩ hc)
  obtain ⟨-, -, C, -, -, -, hX, hXs, hXc, hXu, hXb, hXn⟩ := exists_nested_family hF
    (fun x hx ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hji.1.1 ha)).2)
    (hasInjectionIn_ran_of_func h1 hj hji.1) hFu
  refine not_borelIn_of_predicts hX hXs hXc hXu hXb hXn fun f hf _ ↦ ?_
  obtain ⟨g, hg, hgp⟩ := hp _ hX hXs hXc f hf
  refine ⟨g, g, hg, hg, fun a ha N ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hgp a ha N
  exact ⟨n, hn, Or.inl he⟩

/-- If `cov(ℳ) > ℵ₁` then Borel's conjecture fails. -/
theorem _root_.TopologyByExample.Forcing.not_borelIn_of_not_meagreCoveringEqAleph1In
    (hcov : ¬ MeagreCoveringEqAleph1In M) : ¬ BorelIn M :=
  not_borelIn_of_exists_predicts fun _ hX hs hc _ hf ↦ exists_predicts_of_covering hcov hX hs hc hf

end TopologyByExample.Forcing.BorelIn
