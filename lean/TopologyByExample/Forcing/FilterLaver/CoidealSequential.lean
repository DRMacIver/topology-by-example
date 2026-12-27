/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Step
public import TopologyByExample.Forcing.FilterLaver.Internal

/-!
# The positive sets of a sequential family form a selective coideal

For a sequential family of sets of natural numbers, the sets which meet every member of the family
in an infinite set form a selective coideal. Diagonal intersections are found in two steps. There
is a pseudo-intersection, and it contains a sequence of infinite sets such that any set which
meets all of them in infinite sets is again positive. A sparse set which meets all of them is chosen
from these. Hence Mathias forcing relative to the positive sets is proper and has the
Laver property, and it adds an infinite pseudo-intersection of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias CreatureTower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A B f o v Y k n : ZFSet.{u}}

/-- The sets of natural numbers which meet every member of a family in an infinite set. -/
noncomputable def positives (N : Set ZFSet.{u}) [TransitiveModel N] (o v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ PositiveOn o v (· ∈ A)) (powersetIn N ZFSet.omega)

/-- The members of `positives`. -/
theorem mem_positives : A ∈ positives N o v ↔
    A ∈ N ∧ A ⊆ ZFSet.omega ∧ PositiveOn o v (· ∈ A) := by
  refine ZFSet.mem_sep.trans ?_
  rw [mem_powersetIn omega_mem, and_assoc]

/-- The set of the positive sets belongs to the model. -/
theorem positives_mem (ho : o ∈ N) (hv : v ∈ N) : positives N o v ∈ N :=
  sep_mem_of_definable (by unfold PositiveOn; zfdef) (powersetIn_mem omega_mem)

omit [TransitiveModel N] in
/-- A set with a positive subset is positive. -/
theorem PositiveOn.mono {P Q : ZFSet.{u} → Prop} (h : PositiveOn o v P)
    (hPQ : ∀ n ∈ ZFSet.omega, P n → Q n) : PositiveOn o v Q := fun a ha k hk ↦ by
  obtain ⟨n, hn, hkn, hP, hv⟩ := h a ha k hk
  exact ⟨n, hn, hkn, hPQ n hn hP, hv⟩

/-- A positive set meets each member of the family in a positive set. -/
theorem inter_positives (hs : IsSequentialIn N o v) {a : ZFSet.{u}}
    (ha : a ∈ o) (hA : A ∈ positives N o v)
    (hY : Y ∈ N) (hYv : ∀ n ∈ ZFSet.omega, n ∈ Y ↔ ZFSet.pair a n ∈ v) :
    A ∩ Y ∈ positives N o v := by
  obtain ⟨hAN, hAo, hA⟩ := mem_positives.mp hA
  refine mem_positives.mpr ⟨inter_mem hAN hY, fun _ h ↦ hAo (ZFSet.mem_inter.mp h).1, ?_⟩
  refine PositiveOn.mono ((hs.split A hAN Y hY hA).resolve_right fun h ↦ ?_)
    fun n _ h ↦ ZFSet.mem_inter.mpr h
  obtain ⟨n, hn, -, h1, h2⟩ := h a ha ∅ ZFSet.omega_zero
  exact h1.2 ((hYv n hn).mpr h2)

/-- A sparse subset of a set `B` which contains infinitely many members of each of countably many
infinite subsets of `B`. -/
private theorem exists_sparse {E g : ZFSet.{u}} (hE : E ∈ N) (hg : g ∈ omegaFunsIn N)
    (hEB : ∀ i ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ E → n ∈ B) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair i n ∈ E) :
    ∃ D ∈ N, D ⊆ ZFSet.omega ∧ D ⊆ B ∧ (∀ n ∈ D, ∀ k ∈ D, n ∈ k → apply g n ∈ k) ∧
      ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ D ∧
        ZFSet.pair i n ∈ E := by
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgi := isFunction_of_isFunc hgf
  have hP : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  obtain ⟨e, he, hef⟩ := hasSurjectionIn_of_hasInjectionIn hP omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩) hasInjectionIn_omega_prod_omega
  have hei := isFunction_of_isFunc hef.1
  obtain ⟨d, hd, -, hds⟩ := exists_omega_chain_of_step (M := N) omega_mem (ZFSet.omega_zero.{u})
    (Step := fun n x y ↦ x ∈ y ∧ (∀ b ∈ ZFSet.omega, ZFSet.pair x b ∈ g → b ∈ y) ∧
      ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair i j) ∈ e →
        ZFSet.pair i y ∈ E ∧ j ∈ y) (by zfdef) fun n hn x hx ↦ by
      have hen := pair_apply_mem hei ((dom_eq_of_isFunc hef.1).symm ▸ hn)
      obtain ⟨i, hi, j, hj, hij⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hef.1 hn)
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (apply_mem_codomain hgf hx)
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨y, hy, hky, hyE⟩ := (hEB i hi).2 _ (zfNat_mem_omega (max a (max b c)))
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      have hky := zfNat_mem_iff.mp hky
      refine ⟨_, hy, zfNat_mem_iff.mpr (by omega), fun b' _ hb' ↦ ?_, fun i' _ j' _ h ↦ ?_⟩
      · rw [← apply_eq_of_mem hgi hb', hb]
        exact zfNat_mem_iff.mpr (by omega)
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hei.2 _ _ _ h hen).trans hij)
        exact ⟨hyE, zfNat_mem_iff.mpr (by omega)⟩
  obtain ⟨hdN, hdf⟩ := (mem_funsIn omega_mem omega_mem).mp hd
  have hdi := isFunction_of_isFunc hdf
  have hdv (n : ℕ) : ∃ a : ℕ, apply d (zfNat n) = zfNat a :=
    mem_omega_iff.mp (apply_mem_codomain hdf (zfNat_mem_omega n))
  choose a ha using hdv
  have ham : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ by
    have := (hds n).1
    rw [ha, ha] at this
    exact zfNat_mem_iff.mp this
  let D := ZFSet.sep (fun y ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair (insert n n) y ∈ d) ZFSet.omega
  have hD : D ∈ N := sep_mem_of_definable (by zfdef) omega_mem
  have hDi {y} : y ∈ D ↔ ∃ n : ℕ, y = zfNat (a (n + 1)) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, n, hn, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (apply_eq_of_mem hdi h).symm.trans (ha (n + 1))⟩
    · rintro ⟨n, rfl⟩
      refine ⟨zfNat_mem_omega _, _, zfNat_mem_omega n, ha (n + 1) ▸ ?_⟩
      exact pair_apply_mem hdi ((dom_eq_of_isFunc hdf).symm ▸ zfNat_mem_omega (n + 1))
  have hstep (n : ℕ) : ∃ i ∈ ZFSet.omega, ZFSet.pair i (zfNat (a (n + 1))) ∈ E := by
    obtain ⟨i, hi, j, hj, hij⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hef.1 (zfNat_mem_omega n))
    have hen := pair_apply_mem hei ((dom_eq_of_isFunc hef.1).symm ▸ zfNat_mem_omega n)
    exact ⟨i, hi, ha (n + 1) ▸ ((hds n).2.2 i hi j hj (hij ▸ hen)).1⟩
  refine ⟨D, hD, ZFSet.sep_subset, fun y hy ↦ ?_, fun x hx y hy hxy ↦ ?_, fun i hi k hk ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := hDi.mp hy
    obtain ⟨i, hi, h⟩ := hstep n
    exact (hEB i hi).1 _ (zfNat_mem_omega _) h
  · obtain ⟨n, rfl⟩ := hDi.mp hx
    obtain ⟨m, rfl⟩ := hDi.mp hy
    have hnm := ham.lt_iff_lt.mp (zfNat_mem_iff.mp hxy)
    have h1 := (hds (n + 1)).2.1 _ (apply_mem_codomain hgf (zfNat_mem_omega (a (n + 1))))
      (ha (n + 1) ▸ pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸
        apply_mem_codomain hdf (zfNat_mem_omega (n + 1))))
    rw [ha] at h1
    exact zfNat_subset_iff.mpr (ham.monotone (by omega)) h1
  · obtain ⟨n, hn⟩ := (hef.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩))
    obtain ⟨hn, hne⟩ := hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨h1, h2⟩ := (hds n).2.2 i hi k hk hne
    rw [ha] at h1 h2
    exact ⟨_, zfNat_mem_omega _, h2, hDi.mpr ⟨n, rfl⟩, h1⟩

/-- **The positive sets of a sequential family form a selective coideal.** -/
theorem coideal_positives (hs : IsSequentialIn N o v) (ho : o ∈ N) (hv : v ∈ N)
    (hne : o.Nonempty) : Coideal N (positives N o v) where
  mem := positives_mem ho hv
  inf A hA := by
    obtain ⟨-, hAo, hA⟩ := mem_positives.mp hA
    obtain ⟨a, ha⟩ := hne
    refine ⟨hAo, fun k hk ↦ ?_⟩
    obtain ⟨n, -, hkn, hn, -⟩ := hA a ha k hk
    exact ⟨n, hn, hkn⟩
  top := mem_positives.mpr ⟨omega_mem, fun _ h ↦ h, PositiveOn.mono hs.univ fun _ h _ ↦ h⟩
  up A hA B hB hAB hBo := mem_positives.mpr
    ⟨hB, hBo, PositiveOn.mono (mem_positives.mp hA).2.2 fun _ _ h ↦ hAB h⟩
  split A hA B hB := by
    obtain ⟨hAN, hAo, hA⟩ := mem_positives.mp hA
    refine (hs.split A hAN B hB hA).imp (fun h ↦ mem_positives.mpr ⟨inter_mem hAN hB,
      fun _ h ↦ hAo (ZFSet.mem_inter.mp h).1, PositiveOn.mono h fun _ _ h ↦ ZFSet.mem_inter.mpr h⟩)
      fun h ↦ mem_positives.mpr ⟨sdiff_mem hAN hB, fun _ h ↦ hAo (ZFSet.mem_sdiff.mp h).1,
        PositiveOn.mono h fun _ _ h ↦ ZFSet.mem_sdiff.mpr h⟩
  diag f hf hff hdec := by
    have hPV : positives N o v ∈ N := positives_mem ho hv
    have hfi := isFunction_of_isFunc hff
    have hfp (n : ℕ) := mem_positives.mp (apply_mem_codomain hff (zfNat_mem_omega n))
    have hfn {n : ℕ} {Y} : ZFSet.pair (zfNat n) Y ∈ f ↔ Y = apply f (zfNat n) :=
      ⟨fun h ↦ (apply_eq_of_mem hfi h).symm, fun h ↦ h ▸ pair_apply_mem hfi
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩
    have hmono {i j : ℕ} (hij : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
      induction j, hij using Nat.le_induction with
      | base => exact fun _ h ↦ h
      | succ j _ ih => exact fun _ h ↦ ih (hdec j h)
    let A := ZFSet.pairSep (fun i n ↦ ∃ Y ∈ positives N o v, ZFSet.pair i Y ∈ f ∧ n ∈ Y)
      ZFSet.omega ZFSet.omega
    have hA : A ∈ N := pairSep_mem (by zfdef) omega_mem omega_mem
    have hAi {i : ℕ} {n} : ZFSet.pair (zfNat i) n ∈ A ↔ n ∈ apply f (zfNat i) := by
      refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega i, _, (hfp i).2.1 h, rfl, _,
        apply_mem_codomain hff (zfNat_mem_omega i), hfn.mpr rfl, h⟩⟩
      rintro ⟨_, -, _, -, he, Y, -, hY, hn⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hfn.mp hY ▸ hn
    obtain ⟨B₀, hB₀, hB₀p, hB₀A⟩ := hs.decreasing A hA (fun i hi j hj n _ h ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hj
      exact hAi.mpr (hmono (zfNat_mem_iff.mp hj).le (hAi.mp h))) fun i hi ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        exact PositiveOn.mono (hfp i).2.2 fun _ _ h ↦ hAi.mpr h
    let B := B₀ ∩ apply f ∅
    have hB : B ∈ N := inter_mem hB₀ (hfp 0).1
    have hBp : PositiveOn o v (· ∈ B) := by
      obtain ⟨k₀, hk₀, h₀⟩ := hB₀A _ ZFSet.omega_zero
      obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hk₀
      intro a ha k hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨n, hn, hkn, hnB, hnv⟩ := hB₀p a ha _ (zfNat_mem_omega (max k k₀))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hkn := zfNat_mem_iff.mp hkn
      exact ⟨_, hn, zfNat_mem_iff.mpr (by omega), ZFSet.mem_inter.mpr ⟨hnB,
        (hAi (i := 0)).mp (h₀ _ hn (zfNat_mem_iff.mpr (by omega)) hnB)⟩, hnv⟩
    obtain ⟨g, hg, hgf, hgA⟩ := Singular.select_rel (M := N) omega_mem omega_mem
      (R := fun i k ↦ ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ B₀ → ZFSet.pair (insert i i) n ∈ A)
      (by zfdef) fun i hi ↦ hB₀A _ (ZFSet.omega_succ hi)
    obtain ⟨E, hE, hEB, hEC⟩ := hs.sequences B hB hBp
    obtain ⟨D, hD, hDo, hDB, hDg, hDE⟩ := exists_sparse hE (mem_omegaFunsIn.mpr ⟨hg, hgf⟩) hEB
    refine ⟨D, mem_positives.mpr ⟨hD, hDo, hEC D hD (fun n _ h ↦ hDB h) hDE⟩,
      fun _ h ↦ (ZFSet.mem_inter.mp (hDB h)).2, fun n hn k hk hnk ↦ ?_⟩
    have hp := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)
    exact hAi.mp (hgA _ _ hp k (hDo hk) (hDg _ hn k hk hnk) (ZFSet.mem_inter.mp (hDB hk)).1)

/-- Mathias forcing relative to the positive sets of a sequential family adds an infinite
pseudo-intersection of the family. -/
theorem isFilledIn_coidealPoset (M : CTM.{u}) (hs : IsSequentialIn M.carrier o v)
    (ho : o ∈ M.carrier) (hv : v ∈ M.carrier) (hH : Coideal M.carrier (positives M.carrier o v))
    {G : Set ZFSet.{u}} (hG : IsGeneric (coidealPoset hH) G) :
    IsFilledIn (M.extend (coidealPoset hH) hG).carrier o v := by
  have hi := towerSet_inf hG
  refine ⟨towerSet M.carrier G, towerSet_mem M hH hG, fun k hk ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := hi.2 k hk
    exact ⟨n, hi.1 hn, hkn, hn⟩
  · have haM := trans ho ha
    let Y := ZFSet.sep (fun n ↦ ZFSet.pair a n ∈ v) ZFSet.omega
    have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef) omega_mem
    obtain ⟨m, hm, h⟩ := towerSet_almostSubset hG hY fun X hX ↦
      inter_positives hs ha hX hY fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)
    exact ⟨m, hm, fun n _ hmn hn ↦ (ZFSet.mem_sep.mp (h n hn hmn)).2⟩

end TopologyByExample.Forcing.CoidealTree
