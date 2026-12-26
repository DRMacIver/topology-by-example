/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Internal
public import TopologyByExample.Forcing.JointProfiles.Keep
public import TopologyByExample.Theorems.BoundedLocalization.OneBound
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Layer007
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Theorems.OrdinalCardinalities
import all TopologyByExample.Forcing.BoundedLocalization.Internal
import all TopologyByExample.Forcing.Bridge.AgreementInBridge
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# Localisation below one bound in transitive models

Localisation below one bound, stated inside a transitive model with a slalom given by its graph.
The double exponential is the size of an iterated power set. A single closed sentence expresses the
principle in every transitive model, and its interpretation in the universe is the principle for
functions on the natural numbers. Extensions with the same reals and the same `ω₁` preserve it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- For each `k`, the power set of the power set of `k × w n` injects into `b n` for almost all
`n`. -/
@[expose] public def OutgrowsIn (M : Set ZFSet.{u}) [TransitiveModel M] (w b : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
    HasInjectionIn M (powersetIn M (powersetIn M (ZFSet.prod k (apply w n)))) (apply b n)

/-- Localisation below one bound in a transitive model. The slaloms are relations `T` whose sections
at `n` have at most `w n` elements. -/
@[expose] public def OneBoundLocalizationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ w ∈ omegaFunsIn M, ∃ b ∈ omegaFunsIn M, OutgrowsIn M w b ∧
    ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧
      (∀ T ∈ F, ∀ n ∈ ZFSet.omega, ∀ a ∈ M, a ⊆ ZFSet.omega → (∀ k ∈ a, ZFSet.pair n k ∈ T) →
        HasInjectionIn M a (apply w n)) ∧
      ∀ g ∈ omegaFunsIn M, (∀ n ∈ ZFSet.omega, apply g n ⊆ apply b n) →
        ∃ T ∈ F, ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply g n) ∈ T

/-! ### Sizes of finite sets -/

section Size

open PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem size_powersetIn_of_finite {A : ZFSet.{u}} {n : ℕ} (hA : A ∈ M)
    (hn : size A = n) : size (powersetIn M A) = (2 ^ n : ℕ) := by
  have hfin : {x | x ∈ A}.Finite := Set.finite_of_encard_eq_coe hn
  have hi : Function.Injective fun y : ZFSet.{u} ↦ {x | x ∈ y} :=
    fun _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  have h : (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' {y | y ∈ powersetIn M A} = 𝒫 {x | x ∈ A} := by
    ext s
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ((mem_powersetIn hA).mp hy).2
    · intro hs
      obtain ⟨y, hy, h⟩ := finite_mem (V := M) (hfin.subset hs) fun x hx ↦ trans hA (hs hx)
      exact ⟨y, (mem_powersetIn hA).mpr ⟨hy, fun x hx ↦ hs ((h x).mp hx)⟩, Set.ext h⟩
  rw [size, ← hi.encard_image, h, ← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
  rw [size, ← hfin.cast_ncard_eq] at hn
  rw [Nat.cast_inj.mp hn]

/-- The iterated power set of a product injects into a natural number if and only if the double
exponential is at most that number. -/
public theorem hasInjectionIn_powersetIn_powersetIn {k a b : ℕ} :
    HasInjectionIn M (powersetIn M (powersetIn M (ZFSet.prod (zfNat k) (zfNat a)))) (zfNat b) ↔
      2 ^ 2 ^ (k * a) ≤ b := by
  have hN (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  have hP := prod_mem (hN k) (hN a)
  rw [hasInjectionIn_iff_size (powersetIn_mem (powersetIn_mem hP)) (hN b)
    (size_zfNat b ▸ ENat.natCast_ne_top b), size_powersetIn_of_finite (powersetIn_mem hP)
      (size_powersetIn_of_finite hP (n := k * a) (by
        rw [size_prod, size_zfNat, size_zfNat, Nat.cast_mul])), size_zfNat, Nat.cast_le]

end Size

namespace OneBoundLocalizationIn

/-! ### The sentence -/

section Syntax

open PureDelta0 SparseAgreementIn BoundedLocalizationIn

private def ProdAt (k v P : ZFSet.{u}) : Prop :=
  (∀ z ∈ P, ∃ x ∈ k, ∃ y ∈ v, z = ZFSet.pair x y) ∧ ∀ x ∈ k, ∀ y ∈ v, ∃ z ∈ P, z = ZFSet.pair x y

private theorem prod_def (k v P : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ProdAt (ρ k) (ρ v) (ρ P)) :=
  (ball P (bex (k + 1) (bex (v + 2) (isPair 1 0 2)))).and
    (ball k (ball (v + 1) (bex (P + 2) (isPair 2 1 0))))

private theorem prodAt_iff {k v P : ZFSet.{u}} : ProdAt k v P ↔ P = ZFSet.prod k v := by
  constructor
  · rintro ⟨h, h'⟩
    ext z
    rw [ZFSet.mem_prod]
    refine ⟨h z, ?_⟩
    rintro ⟨x, hx, y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := h' x hx y hy
    exact hz
  · rintro rfl
    exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz,
      fun x hx y hy ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl⟩⟩

private def PowAt (M : Set ZFSet.{u}) (P Y : ZFSet.{u}) : Prop := ∀ A ∈ M, A ∈ Y ↔ A ⊆ P

private theorem pow_def (P Y : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ PowAt M (ρ P) (ρ Y)) :=
  PureFormula.all ((mem 0 (Y + 1)).iff (subset 0 (P + 1))).toPureFormula

private theorem powAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {P Y : ZFSet.{u}} (hP : P ∈ M)
    (hY : Y ∈ M) : PowAt M P Y ↔ Y = powersetIn M P := by
  constructor
  · intro h
    ext A
    rw [mem_powersetIn hP]
    exact ⟨fun hA ↦ ⟨trans hY hA, (h A (trans hY hA)).mp hA⟩, fun hA ↦ (h A hA.1).mpr hA.2⟩
  · rintro rfl A hA
    rw [mem_powersetIn hP, and_iff_right hA]

private def DoubleAt (M : Set ZFSet.{u}) (k v s : ZFSet.{u}) : Prop :=
  ∃ P ∈ M, ProdAt k v P ∧ ∃ Y ∈ M, PowAt M P Y ∧ ∃ Z ∈ M, PowAt M Y Z ∧ HasInjectionIn M Z s

private theorem double_def (k v s : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ DoubleAt M (ρ k) (ρ v) (ρ s)) :=
  PureFormula.ex ((prod_def (k + 1) (v + 1) 0).toPureFormula.and (PureFormula.ex ((pow_def 1 0).and
    (PureFormula.ex ((pow_def 1 0).and (hasInjection_def 0 (s + 3)))))))

private theorem doubleAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {k v s : ZFSet.{u}}
    (hk : k ∈ M) (hv : v ∈ M) : DoubleAt M k v s ↔
      HasInjectionIn M (powersetIn M (powersetIn M (ZFSet.prod k v))) s := by
  have hP := prod_mem hk hv
  constructor
  · rintro ⟨P, hPM, h, Y, hY, h', Z, hZ, h'', hi⟩
    obtain rfl := prodAt_iff.mp h
    obtain rfl := (powAt_iff hPM hY).mp h'
    obtain rfl := (powAt_iff hY hZ).mp h''
    exact hi
  · exact fun hi ↦ ⟨_, hP, prodAt_iff.mpr rfl, _, powersetIn_mem hP,
      (powAt_iff hP (powersetIn_mem hP)).mpr rfl, _, powersetIn_mem (powersetIn_mem hP),
      (powAt_iff (powersetIn_mem hP) (powersetIn_mem (powersetIn_mem hP))).mpr rfl, hi⟩

private def OutgrowsAt (M : Set ZFSet.{u}) (o w b : ZFSet.{u}) : Prop :=
  ∀ k ∈ o, ∃ m ∈ o, ∀ n ∈ o, m ⊆ n → ∀ v ∈ o, ZFSet.pair n v ∈ w →
    ∀ s ∈ o, ZFSet.pair n s ∈ b → DoubleAt M k v s

private theorem outgrows_def (o w b : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ OutgrowsAt M (ρ o) (ρ w) (ρ b)) :=
  PureFormula.ball o (PureFormula.bex (o + 1) (PureFormula.ball (o + 2)
    ((subset 1 0).toPureFormula.imp (PureFormula.ball (o + 3)
      ((pair_mem 1 0 (w + 4)).toPureFormula.imp (PureFormula.ball (o + 4)
        ((pair_mem 2 0 (b + 5)).toPureFormula.imp (double_def 4 1 0))))))))

private theorem outgrowsAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {w b : ZFSet.{u}}
    (hw : w ∈ omegaFunsIn M) (hb : b ∈ omegaFunsIn M) :
    OutgrowsAt M ZFSet.omega w b ↔ OutgrowsIn M w b := by
  refine forall_congr' fun k ↦ imp_congr_right fun hk ↦ exists_congr fun m ↦
    and_congr_right fun _ ↦ forall_congr' fun n ↦ imp_congr_right fun hn ↦
    imp_congr_right fun _ ↦ ?_
  refine (output_iff (mem_omegaFunsIn.mp hw).2 hn (fun v ↦ ∀ s ∈ ZFSet.omega,
    ZFSet.pair n s ∈ b → DoubleAt M k v s)).trans ?_
  refine (output_iff (mem_omegaFunsIn.mp hb).2 hn (fun s ↦ DoubleAt M k (apply w n) s)).trans ?_
  exact doubleAt_iff (trans omega_mem hk)
    (trans omega_mem (apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn))

private def BodyAt (M : Set ZFSet.{u}) (o a W : ZFSet.{u}) : Prop :=
  ∃ w ∈ W, ∃ b ∈ W, OutgrowsAt M o w b ∧ ∃ F ∈ M, HasInjectionIn M F a ∧
    (∀ T ∈ F, NarrowAt M o T w) ∧ ∀ g ∈ W, BelowAt o g b → CatchAt o F g

private theorem body_def (o a W : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ BodyAt M (ρ o) (ρ a) (ρ W)) :=
  PureFormula.bex W (PureFormula.bex (W + 1) ((outgrows_def (o + 2) 1 0).and (PureFormula.ex
    ((hasInjection_def 0 (a + 3)).and
      ((PureFormula.ball 0 (narrow_def (o + 4) 0 3)).and
        (ball (W + 3) ((below_def (o + 4) 0 2).imp (catch_def (o + 4) 1 0))).toPureFormula)))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ a ∈ T, PureFormula.AlephAt T w a ∧ ∃ W ∈ T, FunsAt T w W ∧ BodyAt T
    w a W

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and (PureFormula.ex ((funs_def 2 0).and
      (body_def 2 1 0))))))

private theorem body_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    BodyAt M ZFSet.omega (aleph1In M) (omegaFunsIn M) ↔ OneBoundLocalizationIn M := by
  refine exists_congr fun w ↦ and_congr_right fun hw ↦ exists_congr fun r ↦
    and_congr_right fun hr ↦ and_congr (outgrowsAt_iff hw hr) <| exists_congr fun F ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr ?_ ?_
  · refine forall_congr' fun T ↦ imp_congr_right fun _ ↦ forall_congr' fun n ↦
      imp_congr_right fun hn ↦ forall_congr' fun a ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
    exact output_iff (mem_omegaFunsIn.mp hw).2 hn (fun v ↦ HasInjectionIn M a v)
  · refine forall_congr' fun g ↦ imp_congr_right fun hg ↦ imp_congr ?_ ?_
    · refine forall_congr' fun n ↦ imp_congr_right fun hn ↦ ?_
      refine (output_iff (mem_omegaFunsIn.mp hg).2 hn
        (fun v ↦ ∀ s ∈ ZFSet.omega, ZFSet.pair n s ∈ r → v ⊆ s)).trans ?_
      exact output_iff (mem_omegaFunsIn.mp hr).2 hn (fun s ↦ apply g n ⊆ s)
    · refine exists_congr fun T ↦ and_congr_right fun _ ↦ forall_congr' fun n ↦
        imp_congr_right fun hn ↦ ?_
      exact output_iff (mem_omegaFunsIn.mp hg).2 hn (fun v ↦ ZFSet.pair n v ∈ T)

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ OneBoundLocalizationIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  rw [← body_iff]
  constructor
  · rintro ⟨_, _, rfl, a, _, ⟨ha, hn, hm⟩, W, hW, h, hb⟩
    have ea : a = aleph1In M := eq_cardSuccIn_of_char hw ha hn hm
    have eW : W = omegaFunsIn M := by
      ext f
      rw [mem_omegaFunsIn]
      exact ⟨fun hf ↦ ⟨trans hW hf, (h f (trans hW hf)).mp hf⟩,
        fun ⟨hf, hfunc⟩ ↦ (h f hf).mpr hfunc⟩
    exact ea ▸ eW ▸ hb
  · intro hb
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, omegaFunsIn_mem,
      fun _ hf ↦ by rw [mem_omegaFunsIn, and_iff_right hf], hb⟩

/-- A single closed sentence expresses localisation below one bound in every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ OneBoundLocalizationIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end Syntax

/-! ### The interpretation in the universe -/

section Bridge

open Set Cardinal SparseAgreementIn PartitionForcing BoundedLocalizationIn Filter

private theorem outgrowsIn_code {w b : ℕ → ℕ} :
    OutgrowsIn (univ : Set ZFSet.{0}) (code w) (code b) ↔
      ∀ k, ∀ᶠ n in atTop, 2 ^ 2 ^ (k * w n) ≤ b n := by
  constructor
  · intro h k
    obtain ⟨m, hm, h⟩ := h _ (zfNat_mem_omega k)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [eventually_ge_atTop m] with n hn
    have := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    rwa [apply_code, apply_code, hasInjectionIn_powersetIn_powersetIn] at this
  · intro h k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (h k)
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code, apply_code, hasInjectionIn_powersetIn_powersetIn]
    exact hm n (zfNat_subset_iff.mp hmn)

private theorem to_ambient (h : OneBoundLocalizationIn (univ : Set ZFSet.{0})) :
    SetTheory.OneBoundLocalization := by
  classical
  obtain ⟨W, hW, B, hB, ho, F, -, hF, hn, hc⟩ := h
  obtain ⟨w, rfl⟩ := exists_code hW
  obtain ⟨b, rfl⟩ := exists_code hB
  refine ⟨w, b, outgrowsIn_code.mp ho, ?_⟩
  have hne : Nonempty F := by
    obtain ⟨T, hT, -⟩ := hc _ (code_mem fun _ ↦ 0) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [apply_code, apply_code, zfNat_subset_iff]
      exact Nat.zero_le _
    exact ⟨⟨T, hT⟩⟩
  obtain ⟨T, hT⟩ : ∃ T : OmegaOne → F, Function.Surjective T := by
    have hle : #F ≤ #(aleph1In (univ : Set ZFSet.{0})) := by
      rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort]
      exact Cardinal.lift_le.mpr (hasInjectionIn_univ_iff.mp hF)
    obtain ⟨i⟩ := Cardinal.le_def _ _ |>.mp hle
    let j : F ↪ OmegaOne := i.trans aleph1InUnivOrderIso.symm.toEquiv.toEmbedding
    exact ⟨Function.invFun j, Function.invFun_surjective j.injective⟩
  -- The sections of the slaloms are finite.
  have hsub (ξ : OmegaOne) (n : ℕ) (s : Finset ℕ)
      (hs : ∀ k ∈ s, ZFSet.pair (zfNat n) (zfNat k) ∈ (T ξ).val) : s.card ≤ w n := by
    rw [size_le_iff, ← apply_code]
    refine hn _ (T ξ).property _ (zfNat_mem_omega n) _ (mem_univ _) ZFSet.sep_subset fun k hk ↦ ?_
    obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hk
    exact hs m hm
  have hfin (ξ : OmegaOne) (n : ℕ) :
      {k | ZFSet.pair (zfNat n) (zfNat k) ∈ (T ξ).val}.Finite := by
    by_contra hi
    obtain ⟨s, hs, hsc⟩ := Set.Infinite.exists_subset_card_eq hi (w n + 1)
    have := hsub ξ n s fun k hk ↦ hs hk
    omega
  refine ⟨fun ξ n ↦ (hfin ξ n).toFinset, fun ξ n ↦ hsub ξ n _ fun k hk ↦ ?_, fun g hg ↦ ?_⟩
  · exact (hfin ξ n).mem_toFinset.mp hk
  · obtain ⟨S, hS, hgS⟩ := hc _ (code_mem g) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [apply_code, apply_code, zfNat_subset_iff]
      exact hg n
    obtain ⟨ξ, hξ⟩ := hT ⟨S, hS⟩
    refine ⟨ξ, fun n ↦ (hfin ξ n).mem_toFinset.mpr ?_⟩
    have := hgS _ (zfNat_mem_omega n)
    rw [apply_code] at this
    rw [mem_ofPred_eq, hξ]
    exact this

private theorem of_ambient (h : SetTheory.OneBoundLocalization) :
    OneBoundLocalizationIn (univ : Set ZFSet.{0}) := by
  classical
  obtain ⟨w, b, ho, S, hS, hc⟩ := h
  refine ⟨_, code_mem w, _, code_mem b, outgrowsIn_code.mpr ho, ?_⟩
  let T (ξ : OmegaOne) : ZFSet.{0} := ZFSet.sep
    (fun z ↦ ∃ n, ∃ k ∈ S ξ n, z = ZFSet.pair (zfNat n) (zfNat k))
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hTi (ξ n k) : ZFSet.pair (zfNat n) (zfNat k) ∈ T ξ ↔ k ∈ S ξ n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, zfNat_mem_omega k⟩, n, k, h, rfl⟩⟩
    rintro ⟨-, m, l, hl, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    rwa [zfNat_injective h₁, zfNat_injective h₂]
  refine ⟨ZFSet.range T, mem_univ _, ?_, ?_, fun g hg hgb ↦ ?_⟩
  · rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    exact (card_range_le T).trans OrdinalCardinalities.omegaOne.le
  · intro R hR n hn a _ ha hak
    obtain ⟨ξ, rfl⟩ := ZFSet.mem_range.mp hR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code]
    have := size_le_iff.mp (hS ξ n)
    rw [hasInjectionIn_univ_iff] at this ⊢
    refine le_trans (ZFSet.card_mono fun k hk ↦ ?_) this
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ha hk)
    exact ZFSet.mem_sep.mpr ⟨ha hk, m, (hTi ξ n m).mp (hak _ hk), rfl⟩
  · obtain ⟨g, rfl⟩ := exists_code hg
    obtain ⟨ξ, hξ⟩ := hc g fun n ↦ by
      simpa only [apply_code, zfNat_subset_iff] using hgb _ (zfNat_mem_omega n)
    refine ⟨T ξ, ZFSet.mem_range.mpr ⟨ξ, rfl⟩, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code]
    exact (hTi ξ n _).mpr (hξ n)

/-- The interpretation of localisation below one bound in the universe is the principle for
functions on the natural numbers. -/
public theorem univ_iff :
    OneBoundLocalizationIn (univ : Set ZFSet.{0}) ↔ SetTheory.OneBoundLocalization :=
  ⟨to_ambient, of_ambient⟩

end Bridge

end OneBoundLocalizationIn

end TopologyByExample.Forcing
