/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Data.Set.Finite.Lattice
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.Miller.Uniformity

/-!
# Cardinals from the slalom property

If `V` satisfies CH and `W` is an extension with the same `ω₁` and the slalom property, then
`𝔡 = ℵ₁` and `non(ℳ) = ℵ₁` hold in `W`. The functions of `V` dominate, and the reals of `V` form
a nonmeagre set. The second proof is that for the Miller model, with the slalom property in place
of the Laver property and a P-point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel MillerUniformity

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {f : ZFSet.{u}}

/-- Every function of an extension with the slalom property is dominated by one of the ground
model. -/
theorem Slalom.dominated (hs : Slalom V W) (hf : f ∈ omegaFunsIn W) :
    ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨S, hS, hfS⟩ := hs _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hw f
    hfW hfF
  have hSm := hS.mem
  obtain ⟨g, hg, hgF, hgs⟩ := exists_selector_of_definable hw hw
    (P := fun n b ↦ ∀ x ∈ ZFSet.omega, ZFSet.pair n x ∈ S → x ∈ b) (by zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hfin : (slice S n).Finite := Set.finite_of_encard_le_coe (hS.bound n)
      obtain ⟨b, hb⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
      refine ⟨_, zfNat_mem_omega (b + 1), fun x hxw hx ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxw
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hb hx))
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgF⟩, fun n hn ↦ hgs n hn _ (apply_mem_codomain hfF hn)
    (hfS (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn)))⟩

/-- The slalom property over a model of CH gives `𝔡 = ℵ₁`. -/
theorem Slalom.dominatingNumberEqAleph1In (hVW : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (hs : Slalom V W) : DominatingNumberEqAleph1In W := by
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    aleph1In_mem (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hCH
  refine ⟨omegaFunsIn V, hVW omegaFunsIn_mem, ⟨i, hVW hi, h1 ▸ hinj⟩, fun f hf ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨h, hf⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨hVW h, hf⟩
  · obtain ⟨g, hg, hfg⟩ := hs.dominated hf
    exact ⟨g, hg, ∅, ZFSet.omega_zero, fun n hn _ ↦ (isOrdinal_omega.mem
      (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn)).isTransitive _ (hfg n hn)⟩

/-- The ground model has an infinite set with gaps longer than a given function. -/
private theorem exists_gaps' (hs : Slalom V W) (hf : f ∈ omegaFunsIn W) :
    ∃ b ∈ V, IsInfiniteSubOmega b ∧ ∀ K : ℕ, ∃ n m c : ℕ, K ≤ n ∧ n ≤ c ∧ n < m ∧
      zfNat n ∈ b ∧ zfNat m ∈ b ∧ (∀ k, n < k → k < m → zfNat.{u} k ∉ b) ∧
        apply f (zfNat c) ∈ zfNat m := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨g, hg, hfg⟩ := hs.dominated hf
  obtain ⟨hgV, hgF⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨s, hsV, hsF, -, hstep⟩ := exists_sequence_of_definable hw ZFSet.omega_zero
    (R := fun _ x y ↦ x ∈ y ∧ ∀ z ∈ ZFSet.omega, ZFSet.pair x z ∈ g → z ∈ y) (by zfdef)
    fun _ _ x hx ↦ by
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨z, hz, hp⟩ := nat_apply hg x
      refine ⟨_, zfNat_mem_omega (max x z + 1), zfNat_mem_iff.mpr (by omega), fun z' _ h ↦ ?_⟩
      obtain rfl := (isFunction_of_isFunc hgF).2 _ _ _ hp h
      exact zfNat_mem_iff.mpr (by omega)
  have hval (i : ℕ) : ∃ a : ℕ, apply s (zfNat i) = zfNat a :=
    mem_omega_iff.mp (apply_mem_codomain hsF (zfNat_mem_omega i))
  choose a ha using hval
  have hpair (i : ℕ) : ZFSet.pair (zfNat i) (zfNat (a i)) ∈ s := ha i ▸
    pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ zfNat_mem_omega i)
  have hst (i : ℕ) := hstep _ (zfNat_mem_omega i)
  have hsucc (i : ℕ) : apply s (insert (zfNat i) (zfNat i)) = zfNat (a (i + 1)) := ha (i + 1)
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun i ↦ by
    have h := (hst i).1
    rw [ha, hsucc] at h
    exact zfNat_mem_iff.mp h
  have hb {k : ℕ} : zfNat k ∈ ran s ↔ ∃ i, a i = k := by
    constructor
    · intro h
      obtain ⟨i, hi⟩ := mem_ran.mp h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hsF.1 hi)).1
      exact ⟨i, zfNat_injective ((isFunction_of_isFunc hsF).2 _ _ _ (hpair i) hi)⟩
    · rintro ⟨i, rfl⟩
      exact mem_ran.mpr ⟨_, hpair i⟩
  refine ⟨ran s, ran_mem hsV, ⟨fun x hx ↦ ?_, fun n hn ↦ ?_⟩, fun K ↦
    ⟨a K, a (K + 1), a K, hmono.id_le K, le_rfl, hmono (Nat.lt_succ_self K), hb.mpr ⟨K, rfl⟩,
      hb.mpr ⟨K + 1, rfl⟩, fun k h1 h2 hk ↦ ?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hsF.1 hi)).2
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hb.mpr ⟨n + 1, rfl⟩, zfNat_mem_iff.mpr (hmono.id_le (n + 1))⟩
  · obtain ⟨i, rfl⟩ := hb.mp hk
    have := hmono.lt_iff_lt.mp h1
    have := hmono.lt_iff_lt.mp h2
    omega
  · obtain ⟨z, hz, hp⟩ := nat_apply hg (a K)
    have h := (hst K).2 _ (zfNat_mem_omega z) (ha K ▸ hp)
    rw [hsucc] at h
    have h' := hfg _ (zfNat_mem_omega (a K))
    rw [hz] at h'
    exact (isOrdinal_zfNat _).isTransitive _ h h'

/-- The slalom property in terms of a sequence of small sets. -/
private theorem localize (hs : Slalom V W) {U : ZFSet.{u}} (hU : U ∈ omegaFunsIn V) {v : ℕ → ℕ}
    (hv : ∀ n, apply U (zfNat n) = zfNat (v n)) (hg1 : Grows v) (h1 : ∀ n, 1 ≤ v n)
    (hf : f ∈ omegaFunsIn W) :
    ∃ A ∈ V, ZFSet.IsFunc ZFSet.omega (powersetIn V ZFSet.omega) A ∧
      ∀ n ∈ ZFSet.omega, apply f n ∈ apply A n ∧ HasInjectionIn V (apply A n) (apply U n) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hUV, hUF⟩ := mem_omegaFunsIn.mp hU
  have hγ : Width V v U := ⟨hUV, hUF, fun n ↦ hv n ▸ pair_apply_mem (isFunction_of_isFunc hUF)
    ((dom_eq_of_isFunc hUF).symm ▸ zfNat_mem_omega n)⟩
  obtain ⟨S, hS, hfS⟩ := hs _ U hγ hg1 h1 _ hw f hfW hfF
  have hSm := hS.mem
  obtain ⟨A, hA, hAF, hAs⟩ := exists_selector_of_definable hw (powersetIn_mem hw)
    (P := fun n y ↦ ∀ x ∈ ZFSet.omega, x ∈ y ↔ ZFSet.pair n x ∈ S) (by zfdef) fun n hn ↦
      ⟨ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ S) ZFSet.omega,
        (mem_powersetIn hw).mpr ⟨slice_sep_mem hSm hw (trans hw hn), ZFSet.sep_subset⟩,
        fun x hx ↦ by simp [ZFSet.mem_sep, hx]⟩
  refine ⟨A, hA, hAF, fun n hn ↦ ⟨(hAs n hn _ (apply_mem_codomain hfF hn)).mpr (hfS
    (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn))), ?_⟩⟩
  obtain ⟨hAn, hAn'⟩ := (mem_powersetIn hw).mp (apply_mem_codomain hAF hn)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [hv, hasInjectionIn_iff_size hAn (trans hw (zfNat_mem_omega _)) (by simp [size_zfNat]),
    size_zfNat]
  exact (Set.encard_le_encard fun x hx ↦ (hAs _ hn x (hAn' hx)).mp hx).trans (hS.bound n)

/-- The slalom property over a model of CH gives `non(ℳ) = ℵ₁`. -/
theorem Slalom.meagreUniformityEqAleph1In (hsub : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (hs : Slalom V W) : MeagreUniformityEqAleph1In W := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hX : cantorRealsIn V ∈ V := cantorRealsIn_mem
  refine ⟨cantorRealsIn V, hsub hX, ?_, fun x hx ↦ ?_, fun F hF hFc hFn ↦ ?_⟩
  · obtain ⟨i, hi, hiI⟩ := hasInjectionIn_trans hX (powersetIn_mem hw) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH
    rw [h1]
    exact ⟨i, hsub hi, hiI⟩
  · obtain ⟨h, hx⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hsub h, hx⟩
  obtain ⟨S, hS, hSF, hstep, havoid⟩ := exists_chain hF hFc hFn
  have hlen : StrictMono fun i : ℕ ↦ len (apply S (zfNat i)) :=
    strictMono_nat_of_lt_succ fun i ↦ (hstep i).2
  have hSB (i : ℕ) : apply S (zfNat i) ∈ rndBinSeqs := apply_mem_codomain hSF (zfNat_mem_omega i)
  obtain ⟨U, hV, v, hv, hwidth, hmono, hid, hadd⟩ := exists_tower (M := V)
  have hup {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn V) :
      f ∈ omegaFunsIn W :=
    mem_omegaFunsIn.mpr ⟨hsub (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2⟩
  obtain ⟨f, hf, hfS⟩ := exists_lengths (hup hV) hv hS hSF
  obtain ⟨b, hb, hbi, hgap⟩ := exists_gaps' hs hf
  obtain ⟨e, he, hnext⟩ := exists_next hb hbi
  have hBM : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  obtain ⟨κ, hκ, hκI⟩ : HasInjectionIn V (finSeqs rndBinSeqs.{u}) ZFSet.omega :=
    hasInjectionIn_trans (finSeqs_mem_of_mem hBM) (finSeqs_mem_of_mem hw) hw
      (hasInjectionIn_finSeqs_map hBM hw isCountableIn_rndBinSeqs)
      (hasInjectionIn_finSeqs_card hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        (finSeqs_mem_of_mem hw))
  obtain ⟨d, hd, hbound⟩ := exists_bound he hκ hκI.1
  obtain ⟨g, hg, hgz⟩ := exists_codes (hup he) (hsub hκ) hκI.1 hS hSF hlen
  obtain ⟨A, hA, hAF, hAg⟩ := localize hs hV hv (fun k ↦ ⟨k, fun n hn ↦ hn.trans (hid n)⟩)
    (fun n ↦ (show 1 ≤ v 0 by simpa using hwidth 0).trans (hmono.monotone n.zero_le)) hg
  obtain ⟨x, hx, hxF, hxs⟩ := exists_guess he hκ hκI hV hv hmono hadd hA hAF
    fun n hn ↦ (hAg n hn).2
  obtain ⟨r, hr, hrx⟩ := exists_real hb hbi.1 he hnext hx hxF fun n hn ↦ (hxs n hn).1
  refine ⟨r, hr, fun T hT hbody ↦ ?_⟩
  have hrF := (mem_cantorRealsIn.mp hr).2
  obtain ⟨t, ht⟩ := havoid T hT
  obtain ⟨n, m, c, hKn, hnc, hnm, hnb, hmb, hnone, hfm⟩ := hgap (len (apply S (zfNat t)) + 1)
  have hnw := zfNat_mem_omega.{u} n
  have hem : apply e (zfNat n) = zfNat m := by
    obtain ⟨m', hm', -⟩ := nat_apply he n
    obtain ⟨h₁, h₂, h₃⟩ := hnext n m' hm'
    have h₄ := h₃ m hmb hnm
    have h₅ : m ≤ m' := not_lt.mp fun h ↦ hnone m' h₂ h h₁
    rw [hm', le_antisymm h₄ h₅]
  rw [hfS c] at hfm
  have hfm := zfNat_mem_iff.mp hfm
  obtain ⟨z, hz, hzg, hzS, hl, hall⟩ := hgz n m hem
  have hzA : apply κ z ∈ apply A (zfNat n) := hzg.symm ▸ (hAg _ hnw).1
  have hread {i s : ZFSet.{u}} (h : ZFSet.pair i s ∈ z) : apply S i = s :=
    apply_eq_of_mem (isFunction_of_isFunc hSF) (hzS h)
  have hchain : Chain ZFSet.omega rndBinSeqs z := by
    intro i hi _ _ hi' s hs s' hs' his his'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    subst hi'
    have h₁ : apply S (zfNat i) = s := hread his
    have h₂ : apply S (zfNat (i + 1)) = s' := hread his'
    obtain ⟨h₃, h₄⟩ := hstep i
    rw [h₁, h₂] at h₃ h₄
    exact ⟨h₃, _, zfNat_mem_omega _, dom_len hs, (dom_len hs').symm ▸ zfNat_mem_iff.mpr h₄⟩
  have hrich : Rich ZFSet.omega rndBinSeqs U (zfNat n) z := by
    have hVF := (mem_omegaFunsIn.mp hV).2
    exact ⟨_, zfNat_mem_omega c, zfNat_subset_iff.mpr hnc, _, zfNat_mem_omega (c + 1), rfl, _,
      zfNat_mem_omega (v (c + 1)), hv (c + 1) ▸ pair_apply_mem (isFunction_of_isFunc hVF)
        ((dom_eq_of_isFunc hVF).symm ▸ zfNat_mem_omega _), _, hSB _, hall _ hfm.le⟩
  obtain ⟨hdx, hhit⟩ := hxs _ hnw
  obtain ⟨i, hi, _, -, rfl, s, hs, s', hs', his, his', hns, hp⟩ :=
    hhit z hz hzA (hem.symm ▸ hl) hchain hrich
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain rfl : apply S (zfNat i) = s := hread his
  obtain rfl : apply S (zfNat (i + 1)) = s' := hread his'
  have hni : n ≤ len (apply S (zfNat i)) := by
    rw [dom_len hs] at hns
    exact zfNat_subset_iff.mp fun _ h ↦ hns _ h
  have hti : t < i := hlen.lt_iff_lt.mp (show len (apply S (zfNat t)) < _ by omega)
  obtain ⟨q, hq, hqr, hdq⟩ := cut hrF (n := len (apply S (zfNat (i + 1))))
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _))
  obtain ⟨r', hr', hrq, hrT⟩ := ht i hti q hq (hdq.trans (dom_len hs').symm) (by
    intro p hps
    refine or_iff_not_imp_left.mpr fun hpi ↦ ?_
    have hpx := (hp p hps).resolve_left hpi
    obtain ⟨j, hj, a, -, rfl⟩ := seq_pair hs' hps
    have hjd : j ∉ dom (apply S (zfNat i)) := fun hj' ↦ by
      obtain ⟨w, hw⟩ := mem_dom.mp hj'
      exact hpi (seq_unique hs' ((hstep i).1 hw) hps ▸ hw)
    have hjx : j ∈ dom (apply x (zfNat n)) := mem_dom.mpr ⟨a, hpx⟩
    rw [hdx, hem] at hjx
    obtain ⟨j, hjm, rfl⟩ := mem_zfNat_nat_iff.mp hjx
    rw [dom_len hs, zfNat_mem_iff, not_lt] at hjd
    have hjr := hrx n m j hnb hem (hni.trans hjd) hjm a hpx
    rw [dom_len hs', ← hdq] at hj
    obtain ⟨w, hw⟩ := mem_dom.mp hj
    exact (isFunction_of_isFunc hrF).2 _ _ _ (hqr hw) hjr ▸ hw)
  exact hrT (hbody r' hr' fun _ h ↦ hqr (hrq h))

end TopologyByExample.Forcing.PartitionForcing
