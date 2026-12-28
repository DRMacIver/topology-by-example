/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Codes for finite sequences of labels

The labels are the subsets of `ω` of a model. An injection of `ω × ω` in `ω` shows that each label
codes a sequence of labels, which depends continuously on it, and that every finite sequence of
labels is coded. Hence the construction of the ultrafilter applies to these labels in any larger
model of the continuum hypothesis in which the family is unbounded with labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- The subsets of `ω` in a model code their finite sequences. -/
theorem exists_sections {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] (hN : N₀ ⊆ N) :
    ∃ p, Sections N (powersetIn N₀ ZFSet.omega) (finSubsetsIn N₀ ZFSet.omega) p := by
  have hω : ZFSet.omega.{u} ∈ N₀ := omega_mem
  have hZ := powersetIn_mem hω
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_omega_prod_omega (M := N₀)
  have hef' := isFunction_of_isFunc hef
  let p := ZFSet.sep (fun x ↦ ∃ w ∈ powersetIn N₀ ZFSet.omega, ∃ i ∈ ZFSet.omega.{u},
    ∃ y ∈ powersetIn N₀ ZFSet.omega, x = ZFSet.pair w (ZFSet.pair i y) ∧ ∀ m ∈ ZFSet.omega.{u},
      m ∈ y ↔ ∃ n ∈ w, ZFSet.pair (ZFSet.pair i m) n ∈ e)
    (ZFSet.prod (powersetIn N₀ ZFSet.omega) (ZFSet.prod ZFSet.omega (powersetIn N₀ ZFSet.omega)))
  have hp : p ∈ N₀ := by
    refine sep_mem' (prod_mem hZ (prod_mem hω hZ)) ?_
    zfdef
  have hpm {w i y : ZFSet.{u}} : ZFSet.pair w (ZFSet.pair i y) ∈ p ↔
      w ∈ powersetIn N₀ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ y ∈ powersetIn N₀ ZFSet.omega ∧
        ∀ m ∈ ZFSet.omega.{u}, m ∈ y ↔ ∃ n ∈ w, ZFSet.pair (ZFSet.pair i m) n ∈ e := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hw, hi, hy, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hw,
      ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩⟩, w, hw, i, hi, y, hy, rfl, h⟩⟩
    rintro ⟨-, w', hw, i', hi, y', hy, h, h'⟩
    obtain ⟨h1, h⟩ := ZFSet.pair_inj.mp h
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h
    subst h1 h2 h3
    exact ⟨hw, hi, hy, h'⟩
  have hsub {y : ZFSet.{u}} (hy : y ∈ powersetIn N₀ ZFSet.omega) : y ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp hy).2
  refine ⟨p, hN hp, fun w hw i hi y hwy U hU hUy ↦ ?_, fun w i y y' h h' ↦ ?_, fun k y hy ↦ ?_⟩
  · obtain ⟨-, -, hyZ, hy⟩ := hpm.mp hwy
    obtain ⟨hUω, hUf⟩ := (mem_finSubsetsIn_iff hω).mp hU
    let V := ZFSet.sep (fun n ↦ ∃ m ∈ U, ZFSet.pair (ZFSet.pair i m) n ∈ e) ZFSet.omega
    have hV : V ∈ finSubsetsIn N₀ ZFSet.omega := by
      refine (mem_finSubsetsIn_iff hω).mpr ⟨ZFSet.sep_subset, (hUf.image
        fun m ↦ apply e (ZFSet.pair i m)).subset fun n hn ↦ ?_⟩
      obtain ⟨-, m, hm, h⟩ := ZFSet.mem_sep.mp hn
      exact ⟨m, hm, apply_eq_of_mem hef' h⟩
    refine ⟨V, hV, fun n hn hnw ↦ ?_, fun w' hw' hVw' ↦ ?_⟩
    · obtain ⟨-, m, hm, h⟩ := ZFSet.mem_sep.mp hn
      exact hUy m hm ((hy m (hUω hm)).mpr ⟨n, hnw, h⟩)
    · have hw'N := TransitiveModel.trans hZ hw'
      have hiN := TransitiveModel.trans hω hi
      let y' := ZFSet.sep (fun m ↦ ∃ n ∈ w', ZFSet.pair (ZFSet.pair i m) n ∈ e) ZFSet.omega
      have hy' : y' ∈ powersetIn N₀ ZFSet.omega := by
        refine (mem_powersetIn hω).mpr ⟨sep_mem' hω ?_, ZFSet.sep_subset⟩
        zfdef
      refine ⟨y', hy', hpm.mpr ⟨hw', hi, hy', fun m hm ↦ ZFSet.mem_sep.trans (and_iff_right hm)⟩,
        fun m hm hmy ↦ ?_⟩
      obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp hmy
      exact hVw' n (ZFSet.mem_sep.mpr ⟨hsub hw' hn, m, hm, h⟩) hn
  · obtain ⟨-, -, hy, h⟩ := hpm.mp h
    obtain ⟨-, -, hy', h'⟩ := hpm.mp h'
    ext m
    exact ⟨fun hm ↦ (h' m (hsub hy hm)).mpr ((h m (hsub hy hm)).mp hm),
      fun hm ↦ (h m (hsub hy' hm)).mpr ((h' m (hsub hy' hm)).mp hm)⟩
  · obtain ⟨w, hw, hwm⟩ : ∃ w ∈ powersetIn N₀ ZFSet.omega, ∀ n, n ∈ w ↔ ∃ i < k, ∃ m ∈ y i,
        ZFSet.pair (ZFSet.pair (zfNat i) m) n ∈ e := by
      induction k with
      | zero =>
        exact ⟨∅, (mem_powersetIn hω).mpr ⟨empty_mem N₀, ZFSet.empty_subset _⟩, fun n ↦
          ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun ⟨_, h, _⟩ ↦ (Nat.not_lt_zero _ h).elim⟩⟩
      | succ k ih =>
        obtain ⟨w, hw, h⟩ := ih fun i hi ↦ hy i (Nat.lt_succ_of_lt hi)
        have hyk := TransitiveModel.trans hZ (hy k k.lt_succ_self)
        have hkN := TransitiveModel.trans hω (zfNat_mem_omega.{u} k)
        let x := ZFSet.sep (fun n ↦ ∃ m ∈ y k, ZFSet.pair (ZFSet.pair (zfNat k) m) n ∈ e)
          ZFSet.omega
        have hx : x ∈ N₀ := by
          refine sep_mem' hω ?_
          zfdef
        refine ⟨w ∪ x, (mem_powersetIn hω).mpr ⟨union_mem (TransitiveModel.trans hZ hw) hx,
          fun n hn ↦ (ZFSet.mem_union.mp hn).elim (hsub hw ·) (ZFSet.sep_subset ·)⟩, fun n ↦ ?_⟩
        rw [ZFSet.mem_union, h n]
        constructor
        · rintro (⟨i, hi, h⟩ | h)
          · exact ⟨i, Nat.lt_succ_of_lt hi, h⟩
          · exact ⟨k, k.lt_succ_self, (ZFSet.mem_sep.mp h).2⟩
        · rintro ⟨i, hi, m, hm, hin⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · exact .inl ⟨i, hi, m, hm, hin⟩
          · exact .inr (ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hef.1 hin)).2, m, hm, hin⟩)
    refine ⟨w, hw, fun i hi ↦ hpm.mpr ⟨hw, zfNat_mem_omega i, hy i hi, fun m hm ↦
      ⟨fun hmy ↦ ?_, fun ⟨n, hn, h⟩ ↦ ?_⟩⟩⟩
    · obtain ⟨n, hn, -⟩ := hef.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hm⟩)
      exact ⟨n, (hwm n).mpr ⟨i, hi, m, hmy, hn⟩, hn⟩
    · obtain ⟨i', hi', m', hm', h'⟩ := (hwm n).mp hn
      have h1 := (ZFSet.pair_mem_prod.mp (hef.1 h))
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp (hei _ h1.1 _
        (ZFSet.pair_mem_prod.mp (hef.1 h')).1 _ h1.2 h h')
      rw [zfNat_injective h2, h3]
      exact hm'

/-- In a model of the continuum hypothesis, a family which is unbounded with labels in a smaller
model stays so for some ultrafilter, and the order of pairs of a stem and a member of this
ultrafilter is a stage. -/
theorem exists_labelled_order {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
    (hN : N₀ ⊆ N) (hch : CHIn N) {B : ZFSet.{u}} (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ B)
    (hu : LabelledUnbounded N (aleph1In N) B (powersetIn N₀ ZFSet.omega)
      (finSubsetsIn N₀ ZFSet.omega)) :
    ∃ U e R, Preserving N (aleph1In N) B (powersetIn N₀ ZFSet.omega)
        (finSubsetsIn N₀ ZFSet.omega) (finSubsetsIn N₀ ZFSet.omega) U ∧
      Order N (finSubsetsIn N₀ ZFSet.omega) U e R ∧ LabelledStage N (aleph1In N)
        (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B (powersetIn N₀ ZFSet.omega)
          (finSubsetsIn N₀ ZFSet.omega) R := by
  have hω₀ : ZFSet.omega.{u} ∈ N₀ := omega_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF₀ := finSubsetsIn_mem hω₀
  have hF := hN hF₀
  have hZ := hN (powersetIn_mem hω₀)
  have hFc : IsCountableIn N (finSubsetsIn N₀ ZFSet.omega.{u}) :=
    (hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega).in_larger_model hN
  have hX := prod_mem hF (prod_mem hω (prod_mem hω hF))
  obtain ⟨C, hC, hcodes⟩ := exists_enumeration hch hX (isCountableIn_prod hF
    (prod_mem hω (prod_mem hω hF)) hFc (isCountableIn_prod hω (prod_mem hω hF)
      isCountableIn_omega (isCountableIn_prod hω hF isCountableIn_omega hFc)))
  obtain ⟨p, hp⟩ := exists_sections hN
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N₀ ZFSet.omega :=
    (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  have hfin (t : ZFSet.{u}) : t ∈ finSubsetsIn N₀ ZFSet.omega ↔
      t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t} := mem_finSubsetsIn_iff hω₀
  let d : Frame.{u} := ⟨aleph1In N, B, powersetIn N₀ ZFSet.omega, finSubsetsIn N₀ ZFSet.omega,
    finSubsetsIn N₀ ZFSet.omega, C, p⟩
  have hd : d.In N :=
    { index := rfl
      B := hB
      Z := hZ
      F := hF
      S := hF
      C := hC
      p := hp
      zero_finite := empty_mem_finSubsetsIn hω₀
      zero_label := h0
      union := fun U hU V hV ↦ by
        obtain ⟨hU, hU'⟩ := (hfin U).mp hU
        obtain ⟨hV, hV'⟩ := (hfin V).mp hV
        exact (hfin _).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hU ·) (hV ·),
          (hU'.union hV').subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
      finite := hfin
      codes := hcodes
      increasing := hinc
      unbounded := hu
      down := hdown
      mono := hmono }
  have hPω := powersetIn_mem hω
  obtain ⟨U, hU⟩ := hd.exists_preserving hch (hasSurjectionIn_trans h1 hPω hZ
    (chIn_iff_hasSurjectionIn.mp hch) (hasSurjectionIn_of_hasInjectionIn hZ hPω h0
      (hasInjectionIn_of_subset hZ fun x hx ↦ by
        obtain ⟨hx, hxω⟩ := (mem_powersetIn hω₀).mp hx
        exact (mem_powersetIn hω).mpr ⟨hN hx, hxω⟩)))
  obtain ⟨e, R, h⟩ := hU.exists_order hch hF hFc (empty_mem_finSubsetsIn hω₀)
  exact ⟨U, e, R, hU, h, h.labelledStage hU hinc hB hZ hF hF hFc hfin⟩

/-- In a model of the continuum hypothesis, a family which is unbounded with labels in a smaller
model admits a stage. -/
theorem exists_labelledStage {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
    (hN : N₀ ⊆ N) (hch : CHIn N) {B : ZFSet.{u}} (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ B)
    (hu : LabelledUnbounded N (aleph1In N) B (powersetIn N₀ ZFSet.omega)
      (finSubsetsIn N₀ ZFSet.omega)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ LabelledStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B (powersetIn N₀ ZFSet.omega)
        (finSubsetsIn N₀ ZFSet.omega) R := by
  obtain ⟨_, _, R, -, h, hR⟩ := exists_labelled_order hN hch hB hinc hdown hmono hu
  exact ⟨R, h.rel, h.sub, hR⟩

end TopologyByExample.Forcing.CanjarQSet
