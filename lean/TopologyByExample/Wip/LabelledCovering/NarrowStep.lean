/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Limit
public import TopologyByExample.Forcing.RandomTreeIteration.Copy
import TopologyByExample.Forcing.FilterLaver.CoidealTree
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property with labels and sequences that avoid narrow sets

The poset of sequences that avoid narrow sets keeps the covering property with labels. For
stationarily many conditions `(s, Y γ)` with the same sequence `s` and the same width, the limit of
the sets `Y γ` along a joint set is narrow, and it gives the condition we want.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber Hechler Narrow

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {Z U R v e h lev : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The second coordinates of the members of a finite sequence of numbers are bounded. -/
theorem exists_values_bound {s : ZFSet.{u}} (hs : s ∈ FS.{u}) :
    ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ i j, ZFSet.pair i j ∈ s → j ∈ n := by
  refine CoidealTree.seq_induction empty_mem_finSeqs_omega (P := fun s ↦ ∃ n ∈
    (ZFSet.omega : ZFSet.{u}),
    ∀ i j, ZFSet.pair i j ∈ s → j ∈ n) ⟨∅, ZFSet.omega_zero, fun _ _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩ (fun t ht _ k hk ⟨n, hn, h⟩ ↦ ?_) hs (ZFSet.empty_subset _)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨zfNat (max n (k + 1)), zfNat_mem_omega _, fun i j hij ↦ ?_⟩
  rcases mem_snoc.mp hij with he | hij
  · rw [(ZFSet.pair_inj.mp he).2]
    exact zfNat_mem_iff.mpr (lt_of_lt_of_le k.lt_succ_self (le_max_right _ _))
  · exact zfNat_subset_iff.mpr (le_max_left _ _) (h i j hij)

/-- The poset of sequences that avoid narrow sets keeps the covering property with labels. -/
theorem narrow_labelledCoveringIn (hX : IsGenExt N N' (aleph1In N) R H) (hZ : IsLabels N Z U)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hv : v ∈ N) (hlev : lev ∈ N)
    (hcp : IsCopy N ZFSet.omega FS lev R (aleph1In N) v)
    (hLab : LabelledCoveringIn N Z U e h) : LabelledCoveringIn N' Z U e h := by
  refine labelledCoveringIn_of_dense hX hZ hi he hh fun Y hY hmono p hp hS ↦ ?_
  have hO := aleph1In_mem (M := N)
  have hR := hX.R_mem
  have hZN := hZ.mem
  have hw := omega_mem (M := N)
  have hFS := FS_mem (N := N)
  have hpw := powersetIn_mem hw
  have hpN := trans hO hp
  -- the conditions have the same sequence and the same width
  let C (s k q : ZFSet.{u}) : Prop := ∃ X ∈ powersetIn N ZFSet.omega, Thin lev k X ∧
    ZFSet.pair q (ZFSet.pair s X) ∈ v
  have hC : Definable3 N C := by
    unfold C Thin
    tvdef
  obtain ⟨s, hs, hS1⟩ := hS.press_countable (sep_mem_of_definable (by tvdef) hO) hFS
    isCountableIn_finSeqs_omega (R := fun s γ ↦ ∃ q ∈ aleph1In N, ZFSet.pair q p ∈ R ∧
      (∃ k ∈ (ZFSet.omega : ZFSet.{u}), C s k q) ∧ ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y)
      (by tvdef [hC]) fun γ hγ ↦ by
      obtain ⟨-, q, hq, hqp, y, hy, hqY⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨s, hs, X, hX, ⟨h1, k, hk, h2⟩, h3⟩ := hcp.total q hq
      exact ⟨s, hs, q, hq, hqp, ⟨k, hk, X, (mem_powersetIn hw).mpr ⟨hX, h1⟩, h2, h3⟩, y, hy, hqY⟩
  have hsN := trans hFS hs
  obtain ⟨k, hk, hS2⟩ := hS1.press_countable (sep_mem_of_definable (by tvdef [hC])
    (sep_mem_of_definable (by tvdef) hO)) hw isCountableIn_omega (R := fun k γ ↦ ∃ q ∈ aleph1In N,
      ZFSet.pair q p ∈ R ∧ C s k q ∧ ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y)
      (by tvdef [hC]) fun γ hγ ↦ by
      obtain ⟨-, q, hq, hqp, ⟨k, hk, h1⟩, h2⟩ := ZFSet.mem_sep.mp hγ
      exact ⟨k, hk, q, hq, hqp, h1, h2⟩
  have hkN := trans hw hk
  let S₀ := ZFSet.sep (fun γ ↦ ∃ q ∈ aleph1In N, ZFSet.pair q p ∈ R ∧ C s k q ∧
    ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (aleph1In N)
  have hS₀ : S₀ ∈ N := sep_mem_of_definable (by tvdef [hC]) hO
  have hS₀s : IsStationaryIn N S₀ := hS2.mono (fun γ hγ ↦ by
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hγ
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h1).1).1, h2⟩) ZFSet.sep_subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hS₀ hO (P := fun γ q ↦
    ZFSet.pair q p ∈ R ∧ C s k q ∧ ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (by tvdef [hC])
    fun γ hγ ↦ let ⟨_, q, hq, h1⟩ := ZFSet.mem_sep.mp hγ; ⟨q, hq, h1⟩
  have hffun := isFunction_of_isFunc hff
  have hfp {γ : ZFSet.{u}} (hγ : γ ∈ S₀) : ZFSet.pair γ (apply f γ) ∈ f :=
    pair_apply_mem hffun ((dom_eq_of_isFunc hff).symm ▸ hγ)
  -- the relation of the chosen conditions and their labels
  let L := ZFSet.pairSep (fun γ y ↦ ∃ q ∈ aleph1In N, ZFSet.pair γ q ∈ f ∧
    ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (aleph1In N) Z
  have hLN : L ∈ N := pairSep_mem (by tvdef) hO hZN
  have hLm {γ y : ZFSet.{u}} (h : ZFSet.pair γ y ∈ L) : γ ∈ S₀ ∧ y ∈ Z ∧
      ZFSet.pair (apply f γ) (ZFSet.pair γ y) ∈ Y := by
    obtain ⟨-, hy, q, hq, h1, h2⟩ := Filling.pair_mem_pairSep.mp h
    exact ⟨(ZFSet.pair_mem_prod.mp (hff.1 h1)).1, hy, apply_eq_of_mem hffun h1 ▸ h2⟩
  let K := ZFSet.pairSep (fun γ i ↦ ∃ q ∈ aleph1In N, ZFSet.pair γ q ∈ f ∧
    ∃ X ∈ powersetIn N ZFSet.omega, Thin lev k X ∧ ZFSet.pair q (ZFSet.pair s X) ∈ v ∧ i ∈ X)
      (aleph1In N) ZFSet.omega
  have hKN : K ∈ N := pairSep_mem (by
    unfold Thin
    tvdef) hO hw
  have hK {γ X i : ZFSet.{u}} (hγ : γ ∈ S₀) (hXN : X ∈ N) (hXw : X ⊆ ZFSet.omega)
      (hXk : Thin lev k X) (h1 : ZFSet.pair (apply f γ) (ZFSet.pair s X) ∈ v) :
      ZFSet.pair γ i ∈ K ↔ i ∈ X := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨(ZFSet.mem_sep.mp hγ).1, hXw h, _,
      apply_mem_codomain hff hγ, hfp hγ, X, (mem_powersetIn hw).mpr ⟨hXN, hXw⟩, hXk, h1, h⟩⟩
    rintro ⟨-, -, q, hq, h2, X', hX', hXk', h3, hi⟩
    obtain rfl := apply_eq_of_mem hffun h2
    obtain ⟨h4, h5⟩ := (mem_powersetIn hw).mp hX'
    exact (hcp.unique hq hs hs h4 hXN ⟨h5, k, hk, hXk'⟩ ⟨hXw, k, hk, hXk⟩ h3 h1).2 ▸ hi
  obtain ⟨F, hF, γ, y, hγ, hj⟩ := hLab L hLN (fun z hz ↦ by
    obtain ⟨γ, hγ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩) (hS₀s.mono (fun γ hγ ↦ by
      obtain ⟨-, -, y, hy, h1⟩ := hfs γ hγ
      have hγO := (ZFSet.mem_sep.mp hγ).1
      exact mem_near.mpr ⟨hγO, y, hy, Filling.pair_mem_pairSep.mpr ⟨hγO, hy, _,
        apply_mem_codomain hff hγ, hfp hγ, h1⟩, avoids_empty⟩) near_subset)
  obtain ⟨hγS, hy, hγY⟩ := hLm hγ
  obtain ⟨W, hW, hWw, hlim⟩ := exists_limit hZ hi he hh hLN hKN hy hF hj
  -- the limit is narrow
  have hdata {γ : ZFSet.{u}} (hγ : γ ∈ S₀) : ∃ X ∈ N, X ⊆ ZFSet.omega ∧ Thin lev k X ∧
      ZFSet.pair (apply f γ) (ZFSet.pair s X) ∈ v := by
    obtain ⟨X, hX, h1, h2⟩ := (hfs γ hγ).2.1
    exact ⟨X, ((mem_powersetIn hw).mp hX).1, ((mem_powersetIn hw).mp hX).2, h1, h2⟩
  have hag {n O δ : ZFSet.{u}} (hδ : δ ∈ agree N Z L K W n O) : δ ∈ S₀ ∧
      (∃ z ∈ Z, Avoids O z ∧ ZFSet.pair (apply f δ) (ZFSet.pair δ z) ∈ Y) ∧
        ∀ X ∈ N, X ⊆ ZFSet.omega → Thin lev k X →
          ZFSet.pair (apply f δ) (ZFSet.pair s X) ∈ v → ∀ i ∈ n, i ∈ X ↔ i ∈ W := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hδ
    obtain ⟨-, z, hz, h3, h4⟩ := mem_near.mp h1
    obtain ⟨h5, -, h6⟩ := hLm h3
    exact ⟨h5, ⟨z, hz, h4, h6⟩, fun X h7 h8 h9 h10 i hi ↦ (hK h5 h7 h8 h9 h10).symm.trans (h2 i hi)⟩
  have hWn : IsNarrow ZFSet.omega FS lev W := by
    refine ⟨hWw, k, hk, ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine (thin_iff hWw).mpr fun n hn ↦ ?_
    by_contra! hlt
    obtain ⟨A, hA, hAc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt hlt)
    have hAf : A.Finite := Set.finite_of_encard_eq_coe (k := k + 1) (by simpa using hAc)
    obtain ⟨m, hm⟩ := (hAf.preimage (f := zfNat.{u}) fun _ _ _ _ h ↦ zfNat_injective h).bddAbove
    obtain ⟨δ, hδ⟩ := (hlim _ (zfNat_mem_omega (m + 1)) ∅ hZ.empty avoids_empty).nonempty
    obtain ⟨hδS, -, h1⟩ := hag hδ
    obtain ⟨X, hX, hXw, hXk, h2⟩ := hdata hδS
    have h3 := Set.encard_le_encard (show A ⊆ {i | i ∈ X ∧ ZFSet.pair i n ∈ lev} from fun a ha ↦ by
      obtain ⟨haW, han⟩ := hA ha
      refine ⟨(h1 X hX hXw hXk h2 a ?_).mpr haW, han⟩
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hWw haW)
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm ha)))
    rw [hAc] at h3
    exact absurd (h3.trans ((thin_iff hXw).mp hXk n hn)) (by
      rw [not_le]
      exact_mod_cast Nat.lt_succ_self k)
  -- the condition
  obtain ⟨X, hXN, hXw, hXk, hXv⟩ := hdata hγS
  have hXn : IsNarrow ZFSet.omega FS lev X := ⟨hXw, k, hk, hXk⟩
  have hWX := union_mem hW hXN
  have hWXn := hWn.union hXn
  have hfγ := apply_mem_codomain hff hγS
  obtain ⟨q, hq, hqv⟩ := hcp.surj s hs _ hWX hWXn
  have hqf : ZFSet.pair q (apply f γ) ∈ R := (hcp.le_iff q hq _ hfγ s hs s hs _ hWX X hXN hWXn hXn
    hqv hXv).mpr ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩
  refine ⟨q, hq, hX.le_trans q hq _ hfγ p hp hqf (hfs γ hγS).1, γ, (ZFSet.mem_sep.mp hγS).1, y, hy,
    hmono _ hfγ q hq _ hqf hγY, F, hF, fun O hOU ha D hD q' hq' hq'q ↦ ?_⟩
  obtain ⟨s', hs', X', hX', hXn', hv'⟩ := hcp.total q' hq'
  obtain ⟨h1, h2, h3⟩ := (hcp.le_iff q' hq' q hq s' hs' s hs X' hX' _ hWX hXn' hWXn hv' hqv).mp hq'q
  obtain ⟨n, hn, hnb⟩ := exists_values_bound hs'
  obtain ⟨T, hT, hTs, hTj⟩ := (hlim n hn O hOU ha).exists_jointFor hi agree_subset hD
  -- one narrow set contains those of all the conditions
  obtain ⟨V, hV, hVn, hVX, hVT⟩ : ∃ V ∈ N, IsNarrow ZFSet.omega FS lev V ∧ X' ⊆ V ∧
      ∀ δ ∈ {δ | δ ∈ T}, ∀ X ∈ N, X ⊆ ZFSet.omega → Thin lev k X →
        ZFSet.pair (apply f δ) (ZFSet.pair s X) ∈ v → X ⊆ V := by
    have hTm : ∀ δ ∈ {δ | δ ∈ T}, δ ∈ S₀ := fun δ hδ ↦ (hag (hTs hδ)).1
    have hTf := finite_of_mem_fin hO hT
    generalize {δ | δ ∈ T} = T' at hTm hTf
    induction T', hTf using Set.Finite.induction_on with
    | empty => exact ⟨X', hX', hXn', fun _ h ↦ h, fun _ h ↦ h.elim⟩
    | @insert δ T' _ _ ih =>
      obtain ⟨V, hV, hVn, h4, h5⟩ := ih fun ξ hξ ↦ hTm ξ (.inr hξ)
      obtain ⟨A, hA, hAw, hAk, hAv⟩ := hdata (hTm δ (.inl rfl))
      have hAn : IsNarrow ZFSet.omega FS lev A := ⟨hAw, k, hk, hAk⟩
      refine ⟨A ∪ V, union_mem hA hV, hAn.union hVn,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr (h4 h)), fun ξ hξ B hB hBw hBk hBv ↦ ?_⟩
      rcases hξ with rfl | hξ
      · rw [(hcp.unique (apply_mem_codomain hff (hTm ξ (.inl rfl))) hs hs hB hA ⟨hBw, k, hk, hBk⟩
          hAn hBv hAv).2]
        exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      · exact fun _ h ↦ ZFSet.mem_union.mpr (.inr (h5 ξ hξ B hB hBw hBk hBv h))
  obtain ⟨r, hr, hrv⟩ := hcp.surj s' hs' V hV hVn
  refine ⟨r, hr, (hcp.le_iff r hr q' hq' s' hs' s' hs' V hV X' hX' hVn hXn' hrv hv').mpr
    ⟨fun _ h ↦ h, hVX, fun _ _ _ _ h ↦ h⟩, T, hT, fun δ hδ ↦ ?_, hTj⟩
  obtain ⟨hδS, ⟨z, hz, h4, h5⟩, h6⟩ := hag (hTs hδ)
  obtain ⟨A, hA, hAw, hAk, hAv⟩ := hdata hδS
  have hfδ := apply_mem_codomain hff hδS
  refine ⟨z, hz, h4, hmono _ hfδ r hr _ ((hcp.le_iff r hr _ hfδ s' hs' s hs V hV A hA hVn
    ⟨hAw, k, hk, hAk⟩ hrv hAv).mpr ⟨h1, hVT δ hδ A hA hAw hAk hAv, fun j hj i hi' hij ↦ ?_⟩) h5⟩
  exact h3 j (ZFSet.mem_union.mpr (.inl ((h6 A hA hAw hAk hAv j (hnb i j hij)).mp hj))) i hi' hij

end TopologyByExample.IndependentSplitting.Labelled
