/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PPoint.Chain

/-!
# A Sierpiński set gives a splitting family of size ℵ₁

Fix an infinite subset `A` of `ω`. A binary sequence which is eventually constant on `A`
belongs to one of two null sets. To see this, enumerate infinitely many disjoint blocks inside
`A`, with block `m` having `m + 2` members, and use the null set of sequences agreeing with a
given constant on infinitely many blocks. A Sierpiński set meets the two null sets in a
countable set. So some member of any uncountable subset splits `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An infinite subset of `ω` contains an internal copy of `ω`. -/
theorem hasInjectionIn_omega_of_infinite {A : ZFSet.{u}} (hA : A ∈ M)
    (hi : IsInfiniteSubOmega A) : HasInjectionIn M ZFSet.omega A := by
  obtain ⟨γ, hγ, ho, f, hf, hinj, hsurj⟩ := exists_hasBijectionIn_ordinal (M := M) hA
  have hsub : ZFSet.omega ⊆ γ := by
    by_contra hns
    have hγω : γ ∈ ZFSet.omega := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ho isOrdinal_omega with h | rfl | h
      · exact h
      · exact (hns fun _ h ↦ h).elim
      · exact (hns fun _ hx ↦ ho.isTransitive _ h hx).elim
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hγω
    have hval (i : Fin n) : ∃ k : ℕ, ZFSet.pair (zfNat.{u} i) (zfNat.{u} k) ∈ f := by
      obtain ⟨b, hb, -⟩ := hinj.1.2 _ (zfNat_mem_iff.mpr i.isLt)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hi.1 (ZFSet.pair_mem_prod.mp (hinj.1.1 hb)).2)
      exact ⟨k, hb⟩
    choose g hg using hval
    obtain ⟨a, ha, hlt⟩ := hi.2 _ (zfNat_mem_omega (Finset.univ.sup g))
    obtain ⟨x, hx, hxa⟩ := hsurj.2 a ha
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    have hin := zfNat_mem_iff.mp hx
    have heq := (isFunction_of_isFunc hinj.1).2 _ _ _ hxa (hg ⟨i, hin⟩)
    rw [heq, zfNat_mem_iff] at hlt
    exact (Finset.le_sup (f := g) (Finset.mem_univ ⟨i, hin⟩)).not_gt hlt
  exact hasInjectionIn_trans omega_mem hγ hA (hasInjectionIn_of_subset omega_mem hsub)
    ⟨f, hf, hinj⟩

/-- Injectively indexed blocks eventually leave every initial segment. -/
theorem exists_late_block {p : ℕ → ℕ → ℕ}
    (hp : ∀ m j m' j', p m j = p m' j' → m = m' ∧ j = j') (k N : ℕ) :
    ∃ m ≥ k, ∀ j, N < p m j := by
  by_contra! h
  choose! g hg using h
  have hinj : Function.Injective fun i : Fin (N + 2) ↦
      (⟨p (k + i) (g (k + i)), Nat.lt_succ_of_le (hg _ (by omega))⟩ : Fin (N + 1)) := by
    intro i j hij
    have := (hp _ _ _ _ (congrArg Fin.val hij)).1
    exact Fin.ext (by omega)
  simpa using Fintype.card_le_of_injective _ hinj

/-- The sequences eventually equal to `b` on an infinite set lie in one internal null set. The
sequences need not belong to the model. -/
theorem exists_nullCode_of_eventually_const {A b : ZFSet.{u}} (hA : A ∈ M)
    (hi : IsInfiniteSubOmega A) (hb : b ∈ zfNat.{u} 2) :
    ∃ c ∈ M, IsNullCodeIn M c ∧ ∀ x, ZFSet.IsFunc ZFSet.omega (zfNat.{u} 2) x →
      (∃ N ∈ ZFSet.omega, ∀ n ∈ A, N ∈ n → ZFSet.pair n b ∈ x) → InNullCode x c := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hWW := prod_mem hW hW
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_trans hWW hW hA hasInjectionIn_omega_prod_omega
    (hasInjectionIn_omega_of_infinite hA hi)
  have hπω : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π := by
    refine ⟨⟨fun p hp ↦ ?_, hπi.1.2⟩, fun x hx y hy z _ h1 h2 ↦
      hπi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hπi.1.1 h1)).2 h1 h2⟩
    obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hπi.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hi.1 hc⟩
  have hbM : b ∈ M :=
    trans (trans hW (zfNat_mem_omega 2)) hb
  let y := ZFSet.prod ZFSet.omega.{u} ({b} : ZFSet.{u})
  have hy : y ∈ M := prod_mem hW (singleton_mem hbM)
  have hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y := by
    refine ⟨fun p hp ↦ ?_, fun n hn ↦ ⟨b, ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun d hd ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hd).2⟩⟩
    obtain ⟨a, ha, d, hd, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hd ▸ hb⟩
  obtain ⟨c, hc, -, hnull, happ⟩ := exists_xorRothCode hπ hπω hy hyF
  refine ⟨c, hc, hnull, fun x hxF ⟨N, hN, hN'⟩ k hbody ↦ ?_⟩
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  have hval (m j : ℕ) : ∃ a : ℕ, zfNat.{u} a ∈ A ∧
      ZFSet.pair (ZFSet.pair (zfNat.{u} m) (zfNat.{u} j)) (zfNat.{u} a) ∈ π := by
    obtain ⟨a, ha, -⟩ := hπi.1.2 _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩)
    have haA := (ZFSet.pair_mem_prod.mp (hπi.1.1 ha)).2
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hi.1 haA)
    exact ⟨a, haA, ha⟩
  choose p hpA hp using hval
  have hpinj (m j m' j') (h : p m j = p m' j') : m = m' ∧ j = j' := by
    have he := hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m', zfNat_mem_omega j'⟩) _ (hpA m j) (hp m j)
      (h ▸ hp m' j')
    exact ⟨zfNat_injective (ZFSet.pair_inj.mp he).1, zfNat_injective (ZFSet.pair_inj.mp he).2⟩
  obtain ⟨m, hkm, hlate⟩ := exists_late_block hpinj k N
  let n := (Finset.range (m + 2)).sup (p m) + 1
  have hlt (j : ℕ) (hj : j < m + 2) : p m j < n :=
    Nat.lt_succ_of_le (Finset.le_sup (f := p m) (Finset.mem_range.mpr hj))
  rw [happ, inTreeBody_iff_restrict hxF] at hbody
  have hdom : dom (restrict x (zfNat.{u} n)) = zfNat.{u} n := by
    ext a
    rw [mem_dom]
    constructor
    · rintro ⟨d, hd⟩
      obtain ⟨-, a', ha', d', he⟩ := mem_restrict.mp hd
      exact (ZFSet.pair_inj.mp he).1 ▸ ha'
    · intro ha
      obtain ⟨d, hd, -⟩ := hxF.2 a (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
      exact ⟨d, mem_restrict.mpr ⟨hd, a, ha, d, rfl⟩⟩
  have hsucc : insert (insert (zfNat.{u} m) (zfNat.{u} m)) (insert (zfNat.{u} m) (zfNat.{u} m)) =
      zfNat.{u} (m + 2) := rfl
  obtain ⟨j, hj, a, -, hja, hdiff⟩ := (ZFSet.mem_sep.mp (hbody n)).2 _ (zfNat_mem_omega m)
    (zfNat_subset_iff.mpr hkm) (by
      intro j hj
      rw [hsucc] at hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
      exact ⟨_, hdom.symm.subset (zfNat_mem_iff.mpr (hlt j (zfNat_mem_iff.mp hj))), hp m j⟩)
  rw [hsucc] at hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
  obtain rfl := (isFunction_of_isFunc hπi.1).2 _ _ _ hja (hp m j)
  have hxb := hN' _ (hpA m j) (zfNat_mem_iff.mpr (hlate j))
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := zfNat_zero_ne_zfNat_one
  rcases hdiff with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
  · have e1 := (isFunction_of_isFunc hxF).2 _ _ _ (mem_restrict.mp h1).1 hxb
    have e2 := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h2).2
    first
      | exact h01 (e2.trans e1.symm)
      | exact h01 (e1.trans e2.symm)

/-- The places where a binary sequence takes the value one. -/
@[expose] def ones (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ZFSet.pair n (zfNat 1) ∈ x) ZFSet.omega

theorem mem_ones {x n : ZFSet.{u}} :
    n ∈ ones x ↔ n ∈ ZFSet.omega ∧ ZFSet.pair n (zfNat 1) ∈ x :=
  ZFSet.mem_sep

theorem ones_mem {x : ZFSet.{u}} (hx : x ∈ M) : ones x ∈ M := by
  have hD := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [zfNat.{u} 1, x]
    (by simp [hx, trans omega_mem (zfNat_mem_omega 1)])
  exact sep_mem_of_definable (hD.of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    omega_mem

theorem definable2_eq_ones :
    Definable2 M (fun B x ↦ ∀ n ∈ ZFSet.omega, n ∈ B ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x) := by
  have hraw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ n ∈ ρ 2, n ∈ ρ 0 ↔ ZFSet.pair n (ρ 3) ∈ ρ 1) :=
    PureDelta0.ball 2 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 0 4 2))
  exact (hraw.toDefinable2 (M := M) [ZFSet.omega, zfNat.{u} 1]
    (by simp [omega_mem (M := M), trans omega_mem (zfNat_mem_omega 1)])).of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

/-- A Sierpiński set yields a splitting family of size at most `ℵ₁`. -/
theorem existsSierpinskiSetIn_implies_splittingNumberEqAleph1In
    (hS : ExistsSierpinskiSetIn M) : SplittingNumberEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hW
  have h1 := aleph1In_mem (M := M)
  obtain ⟨S, hSM, hSU, hSS, hnull⟩ := hS
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hSM hSU
  let X := ran f
  have hX : X ∈ M := ran_mem hf
  have hXS : X ⊆ S := fun y hy ↦ by
    obtain ⟨α, h⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).2
  have hfX : ZFSet.IsFunc (aleph1In M) X f := ⟨fun p hp ↦ by
    obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hp⟩⟩, hfi.1.2⟩
  have hX1 : HasInjectionIn M X (aleph1In M) := hasInjectionIn_of_hasSurjectionIn hX h1
    ⟨f, hf, hfX, fun y hy ↦ let ⟨α, h⟩ := mem_ran.mp hy
      ⟨α, (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).1, h⟩⟩
  have hXU : ¬ IsCountableIn M X := fun h ↦ not_hasInjectionIn_cardSuccIn (M := M) hW
    (hasInjectionIn_trans h1 hX hW ⟨f, hf, hfX, fun α hα β hβ y hy ↦
      hfi.2 α hα β hβ y (hXS hy)⟩ h)
  let C := ZFSet.sep (fun B ↦ IsInfiniteSubOmega B ∧
    ∃ x ∈ X, ∀ n ∈ ZFSet.omega, n ∈ B ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x) (powersetIn M ZFSet.omega)
  have hC : C ∈ M := sep_mem_of_definable
    ((definable1_infiniteSubOmega.and (DefinablePred.bex_const trans hX
      (definable2_eq_ones.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl) hP
  have hC1 : HasInjectionIn M C (aleph1In M) := by
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hC hX definable2_eq_ones
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2)
    refine hasInjectionIn_trans hC hX h1 ⟨F, hF, hFf, fun A hA B hB x _ hAx hBx ↦ ?_⟩ hX1
    have hAe := hFs A hA
    have hBe := hFs B hB
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hAx] at hAe
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hBx] at hBe
    have hAs := (ZFSet.mem_sep.mp hA).2.1.1
    have hBs := (ZFSet.mem_sep.mp hB).2.1.1
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hBe n (hAs h)).mpr ((hAe n (hAs h)).mp h),
      fun h ↦ (hAe n (hBs h)).mpr ((hBe n (hBs h)).mp h)⟩
  refine ⟨C, hC, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1, hC1, fun A hA hi ↦ ?_⟩
  have hAM := ((mem_powersetIn hW).mp hA).1
  obtain ⟨c, hc, hcn, hc0⟩ := exists_nullCode_of_eventually_const hAM hi (b := ∅) zero_mem_two
  obtain ⟨d, hd, hdn, hd1⟩ := exists_nullCode_of_eventually_const hAM hi (b := zfNat 1)
    (zfNat_mem_iff.mpr (by omega))
  have hPB := powersetIn_mem (rndBinSeqs_mem (M := M))
  have hcM := sep_inNullCode_mem hSM hc ((mem_funsIn hW hPB).mp hcn.1).2
  have hdM := sep_inNullCode_mem hSM hd ((mem_funsIn hW hPB).mp hdn.1).2
  have hcount := isCountableIn_union hcM hdM (hnull c hc hcn) (hnull d hd hdn)
  obtain ⟨x, hxX, hxn⟩ : ∃ x ∈ X, x ∉ ZFSet.sep (fun x ↦ InNullCode x c) S ∪
      ZFSet.sep (fun x ↦ InNullCode x d) S := by
    by_contra! h
    exact hXU (isCountableIn_of_subset hX (union_mem hcM hdM) h hcount)
  have hxS := hXS hxX
  have hxC := hSS hxS
  have hxF := (mem_cantorRealsIn.mp hxC).2
  have hxc : ¬ InNullCode x c := fun h ↦
    hxn (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hxS, h⟩)))
  have hxd : ¬ InNullCode x d := fun h ↦
    hxn (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hxS, h⟩)))
  have hin : IsInfiniteSubOmega (A ∩ ones x) := by
    refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_inter.mp h).1, fun N hN ↦ ?_⟩
    by_contra! h
    refine hxc (hc0 x hxF ⟨N, hN, fun n hn hNn ↦ ?_⟩)
    obtain ⟨b, hb, -⟩ := hxF.2 n (hi.1 hn)
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hxF.1 hb)).2 with rfl | rfl
    · exact hb
    · exact (h n (ZFSet.mem_inter.mpr ⟨hn, mem_ones.mpr ⟨hi.1 hn, hb⟩⟩) hNn).elim
  have hout : IsInfiniteSubOmega (A \ ones x) := by
    refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_sdiff.mp h).1, fun N hN ↦ ?_⟩
    by_contra! h
    refine hxd (hd1 x hxF ⟨N, hN, fun n hn hNn ↦ ?_⟩)
    by_contra hb
    exact h n (ZFSet.mem_sdiff.mpr ⟨hn, fun ho ↦ hb (mem_ones.mp ho).2⟩) hNn
  refine ⟨ones x, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hW).mpr
    ⟨ones_mem (trans hSM hxS), ZFSet.sep_subset⟩, ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩, x, hxX,
      fun n hn ↦ by simp only [mem_ones, hn, true_and]⟩, hin, hout⟩
  obtain ⟨n, hn, hNn⟩ := hin.2 N hN
  exact ⟨n, (ZFSet.mem_inter.mp hn).2, hNn⟩

end TopologyByExample.Forcing
