/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.ProperPreservation.Localize
import Mathlib.Data.Set.Finite.Range
import Mathlib.Tactic.Linarith
import TopologyByExample.Forcing.Sequence.Binary

/-!
# The Laver property and coverings of Cantor space by nowhere dense sets

If `V` satisfies CH and `W` is an extension of `V` with the same `ω₁` and the Laver property over
`V`, then Cantor space in `W` is covered by `ℵ₁` closed nowhere dense sets, namely those which
belong to `V`. A slalom capturing the initial segments of length `(n + 1) ^ 2` of a real by sets of
size at most `n + 1` gives such a set containing the real.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PartitionForcing BinarySequence

/-- A finite binary sequence with prescribed values. -/
theorem exists_seq (N : ℕ) (g : ℕ → ℕ) (hg : ∀ i, g i < 2) :
    ∃ t ∈ rndBinSeqs.{u}, dom t = zfNat N ∧ ∀ z, z ∈ t ↔ ∃ i < N,
      z = ZFSet.pair (zfNat i) (zfNat (g i)) := by
  obtain ⟨t, -, ht⟩ := finite_mem (V := (Set.univ : Set ZFSet.{u}))
    (Set.finite_range fun i : Fin N ↦ ZFSet.pair (zfNat.{u} i) (zfNat (g i))) fun _ _ ↦ trivial
  have ht (z) : z ∈ t ↔ ∃ i < N, z = ZFSet.pair (zfNat i) (zfNat (g i)) :=
    (ht z).trans ⟨fun ⟨i, h⟩ ↦ ⟨i, i.isLt, h.symm⟩, fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h.symm⟩⟩
  have hf : ZFSet.IsFunc (zfNat N) (zfNat 2) t := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, rfl⟩ := (ht z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi, zfNat_mem_iff.mpr (hg i)⟩
    · obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
      refine ⟨_, (ht _).mpr ⟨i, hi', rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨j, -, h⟩ := (ht _).mp hy
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp h
      rw [zfNat_injective h₁]
  exact ⟨t, mem_finSeqs.mpr ⟨_, zfNat_mem_omega N, hf⟩, dom_eq_of_isFunc hf, ht⟩

/-- A set of `m` sequences of length `N` omits an extension of any sequence of length less
than `N - m`. -/
private theorem exists_omitted {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) {n₀ N m : ℕ}
    (hd : dom s = zfNat n₀) (hN : n₀ + m < N) {A : Set ZFSet.{u}} (hA : A.encard ≤ m) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ dom t = zfNat N ∧ t ∉ A := by
  classical
  have hsf := hd ▸ seq_isFunc hs
  have hbit (i : ℕ) : ∃ b < 2, i < n₀ → ZFSet.pair (zfNat.{u} i) (zfNat b) ∈ s := by
    by_cases hi : i < n₀
    · obtain ⟨v, hv, -⟩ := hsf.2 _ (zfNat_mem_iff.mpr hi)
      obtain ⟨b, hb, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hsf.1 hv)).2
      exact ⟨b, hb, fun _ ↦ hv⟩
    · exact ⟨0, by omega, fun h ↦ (hi h).elim⟩
  choose b hb2 hb using hbit
  let g (k i : ℕ) : ℕ := if i < n₀ then b i else if i = n₀ + k then 1 else 0
  have hg (k i) : g k i < 2 := by
    by_cases h : i < n₀
    · simpa [g, h] using hb2 i
    · by_cases h' : i = n₀ + k <;> simp [g, h, h']
  choose t ht htd hti using fun k ↦ exists_seq.{u} N (g k) (hg k)
  have hst (k : ℕ) : s ⊆ t k := fun z hz ↦ by
    obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    have := seq_unique hs hz (hb i hi')
    exact (hti k _).mpr ⟨i, by omega, by simp [g, hi', this]⟩
  by_contra hno
  push Not at hno
  have hinj : Set.InjOn t (Set.Iio (m + 1)) := fun k hk k' hk' he ↦ by
    have hk : k < m + 1 := hk
    have h := (hti k _).mpr ⟨n₀ + k, by omega, rfl⟩
    rw [he] at h
    obtain ⟨i, -, h⟩ := (hti k' _).mp h
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    obtain rfl := zfNat_injective h₁
    have h₂ := zfNat_injective h₂
    by_contra hne
    simp [g, hne] at h₂
  have hle := Set.encard_le_encard_of_injOn (t := A)
    (fun k _ ↦ hno (t k) (ht k) (hst k) (htd k)) hinj
  have hc : (Set.Iio (m + 1)).encard = (m + 1 : ℕ) := by
    rw [← Finset.coe_range, Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
  rw [hc] at hle
  have := hle.trans hA
  norm_cast at this
  omega

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- Under the Laver property every member of Cantor space lies in a closed nowhere dense set
of `V`. -/
theorem Localizes.exists_nowhereDense (hVW : V ⊆ W) (h : Localizes V V W) {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn W) : ∃ T ∈ V, IsNowhereDenseTree T ∧ InTreeBody x T := by
  obtain ⟨hxW, hxF⟩ := mem_cantorRealsIn.mp hx
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hBW := hVW hB
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨δ, hδ⟩ := hγ.mul hγ
  have hδV := hδ.mem
  have hδW := hVW hδV
  let F := ZFSet.pairSep (fun n s ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ ∧ dom s = a)
    ZFSet.omega rndBinSeqs
  have hF : F ∈ V := pairSep_mem (by zfdef) omega_mem hB
  have hFi {n : ℕ} {s} : ZFSet.pair (zfNat n) s ∈ F ↔
      s ∈ rndBinSeqs ∧ dom s = zfNat ((n + 1) * (n + 1)) := by
    constructor
    · intro h
      obtain ⟨_, -, _, hs, heq, a, -, ha, hd⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hs, hd.trans (hδ.eq ha)⟩
    · exact fun ⟨hs, hd⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hs, rfl, _,
        zfNat_mem_omega _, hδ.val n, hd⟩
  have hFs : F ⊆ ZFSet.prod ZFSet.omega rndBinSeqs := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  let f := ZFSet.pairSep (fun n s ↦ s ⊆ x ∧ ZFSet.pair n s ∈ F) ZFSet.omega rndBinSeqs
  have hFW := hVW hF
  have hf : f ∈ W := pairSep_mem (by zfdef) omega_mem hBW
  have hfi {n s} : ZFSet.pair n s ∈ f ↔ s ⊆ x ∧ ZFSet.pair n s ∈ F := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      have h' := ZFSet.pair_mem_prod.mp (hFs h.2)
      exact ZFSet.mem_pairSep.mpr ⟨_, h'.1, _, h'.2, rfl, h⟩
  have huniq {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (ht : t ∈ rndBinSeqs.{u}) (hsx : s ⊆ x)
      (htx : t ⊆ x) (hd : dom s ⊆ dom t) : s ⊆ t := fun z hz ↦ by
    obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp ((seq_isFunc hs).1 hz)
    obtain ⟨w, hw⟩ := mem_dom.mp (hd hi)
    exact (isFunction_of_isFunc hxF).2 _ _ _ (htx hw) (hsx hz) ▸ hw
  have hfF : ZFSet.IsFunc ZFSet.omega rndBinSeqs f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨q, hq, hqx, hqd⟩ := cut hxF (n := (n + 1) * (n + 1))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _))
      refine ⟨q, hfi.mpr ⟨hqx, hFi.mpr ⟨hq, hqd⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨hyx, hyF⟩ := hfi.mp hy
      obtain ⟨hy, hyd⟩ := hFi.mp hyF
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ huniq hy hq hyx hqx (hyd.trans hqd.symm).subset hz,
        fun hz ↦ huniq hq hy hqx hyx (hqd.trans hyd.symm).subset hz⟩
  obtain ⟨S, hS, hfS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hB F hF
    hFs (fun n ↦ (finite_level ((n + 1) * (n + 1))).subset fun s hs ↦
      ⟨(hFi.mp hs).1, (hFi.mp hs).2.subset⟩) f hf hfF
    fun z hz ↦ by
      obtain ⟨n, -, s, -, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
      exact (hfi.mp hz).2
  have hSm := hS.mem
  let R s := ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ → a ⊆ dom s →
    ∃ r ∈ rndBinSeqs.{u}, ZFSet.pair n r ∈ S ∧ r ⊆ s ∧ dom r = a
  let T := ZFSet.sep R rndBinSeqs
  refine ⟨T, sep_mem_of_definable (by unfold R; zfdef) hB, ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩,
    fun s hs hsx ↦ ZFSet.mem_sep.mpr ⟨hs, fun n hn a _ ha has ↦ ?_⟩⟩
  · obtain ⟨n₀, hd⟩ := seq_dom hs
    obtain ⟨t, ht, hst, htd, htS⟩ := exists_omitted hs hd
      (N := (n₀ + 1 + 1) * (n₀ + 1 + 1)) (m := n₀ + 1 + 1) (by nlinarith) (hS.bound (n₀ + 1))
    refine ⟨t, ht, hst, fun hT ↦ htS ?_⟩
    obtain ⟨r, hr, hrS, hrt, hrd⟩ := (ZFSet.mem_sep.mp hT).2 _ (zfNat_mem_omega (n₀ + 1)) _
      (zfNat_mem_omega _) (hδ.val (n₀ + 1)) htd.symm.subset
    have : r = t := ZFSet.ext fun z ↦ ⟨fun h ↦ hrt h, fun hz ↦ by
      obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp ((seq_isFunc ht).1 hz)
      obtain ⟨w, hw⟩ := mem_dom.mp (show i ∈ dom r from hrd ▸ htd ▸ hi)
      exact seq_unique ht (hrt hw) hz ▸ hw⟩
    exact this ▸ hrS
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := hδ.eq ha
    obtain ⟨r, hr, -⟩ := hfF.2 _ hn
    obtain ⟨hrx, hrF⟩ := hfi.mp hr
    obtain ⟨hrB, hrd⟩ := hFi.mp hrF
    exact ⟨r, hrB, hfS hr, huniq hrB hs hrx hsx (hrd ▸ has), hrd⟩

/-- **Covering by nowhere dense sets.** The Laver property over a model of CH gives
`cov(ℳ) = ℵ₁`. -/
theorem Localizes.meagreCoveringEqAleph1In (hVW : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (h : Localizes V V W) : MeagreCoveringEqAleph1In W := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hP := powersetIn_mem hB
  have hd : Definable1 V IsNowhereDenseTree := by unfold IsNowhereDenseTree; zfdef
  have hE := sep_mem_of_definable hd hP
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hE hP aleph1In_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) (hasInjectionIn_trans hP (powersetIn_mem hw)
      aleph1In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn hB hw isCountableIn_rndBinSeqs) hCH)
  refine ⟨_, hVW hE, ⟨i, hVW hi, h1 ▸ hinj⟩, fun T hT ↦ (ZFSet.mem_sep.mp hT).2, fun x hx ↦ ?_⟩
  obtain ⟨T, hT, hTn, hxT⟩ := h.exists_nowhereDense hVW hx
  exact ⟨T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨hT, hTn.1⟩, hTn⟩, hxT⟩

end TopologyByExample.Forcing.ProperPreservation
