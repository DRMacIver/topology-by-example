/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Step
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# A single name covering candidates of all indices

By the Laver property of the extension at stage `k` over that at stage `d`, some slalom from
stage `d` covers the slaloms of candidates of all indices. We find a name for it, and a condition
at stage `k` below which this is forced.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β d k l s p X D B Z ρ σ : ZFSet.{u}} {hβ : β ∈ insert κ κ}
  {hk : k ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- The extension at an earlier stage is contained in that at a later stage. -/
theorem restrict_extension_subset (hdk : d ⊆ k) (hG : IsGeneric (P S hk) G) :
    (M.extend _ (csIter_generic_restrict S hd hk hdk hG)).carrier ⊆ (M.extend _ hG).carrier := by
  have h := (csIterInclEmbedding M S hd hk hdk).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- In the extension at stage `k` the slaloms of a sequence of names are covered by a single
slalom from stage `d`, where the width is above the index. -/
private theorem exists_cover (hdk : d ⊆ k) (hX : X ∈ M.carrier)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hL : LaverBetween S hd hk hdk) (hG : IsGeneric (P S hk) G) {e : ZFSet.{u}}
    (he : e ∈ (M.extend _ hG).carrier) {a : ℕ → ZFSet.{u}}
    (ha : ∀ j, Named (P S hd) X ρ B (a j))
    (hea : ∀ (j : ℕ) y, ZFSet.pair (zfNat j) y ∈ e ↔ y = a j) :
    ∃ T, Small (P S hd) X (Narrow M.carrier σ) T ∧ ∀ (j n : ℕ) x, Thr ρ (zfNat j) (zfNat n) →
      Reads G (a j) (zfNat n) x → Reads G T (zfNat n) x := by
  let W := (M.extend _ hG).carrier
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hXW := hVW hX
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hYW := hVW hY
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  have htW := definable_thr (hVW hc.mem)
  let U := ZFSet.pairSep (fun n x ↦ ∃ j ∈ ZFSet.omega.{u}, Thr ρ j n ∧ ∃ Z' ∈
    names (P S hd) X, ZFSet.pair j Z' ∈ e ∧ ∃ v ∈ genericSet (P S hk) G,
      ZFSet.pair n (ZFSet.pair v x) ∈ Z') ZFSet.omega X
  have hU : U ∈ W := pairSep_mem (by zfdef [htW]) omega_mem hXW
  have hUi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ U ↔
      ∃ j : ℕ, Thr ρ (zfNat j) (zfNat n) ∧ Reads G (a j) (zfNat n) x := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, j, hj, hthr, Z', -, hjZ, v, hv, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (hea j Z').mp hjZ
      exact ⟨j, hthr, v, hgs.mp hv, h⟩
    · rintro ⟨j, hthr, v, hv, h⟩
      have hs := (ha j).1.sub h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hs).2).2, rfl,
        _, zfNat_mem_omega j, hthr, _, (ha j).1.mem_names hX, (hea j _).mpr rfl, v, hgs.mpr hv, h⟩
  have hUs : Slim W X (fun n ↦ c n * c n) U := by
    refine ⟨hU, fun z hz ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · have hsub : slice U n ⊆ ⋃ j ∈ Finset.range (c n), slice (read H X (a j)) n := fun x hx ↦ by
        obtain ⟨j, hj, h⟩ := hUi.mp hx
        exact Set.mem_biUnion (x := j)
          (Finset.mem_range.mpr ((hc.thr_iff j n).mp hj n le_rfl))
          ((mem_read (ha j).1.sub).mpr ((reads_restrict (ha j).1.sub).mpr h))
      refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ (d := c n)
        fun j _ ↦ ((ha j).1.slim hc hX hH).bound n).trans ?_)
      rw [Finset.card_range]
      norm_cast
  have hUB : U ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hUs.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, -, h⟩ := hUi.mp hz
    exact (mem_read hB.sub).mpr
      ((ha j).2.reads (ha j).1.sub hH ((reads_restrict (ha j).1.sub).mpr h))
  have := (M.extend _ hG).model
  have := (M.extend _ hH).model
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨T₀, hT₀, hUT⟩ := Localizes.cover (V := (M.extend _ hH).carrier)
    (W := (M.extend _ hG).carrier) (subset_genericExtension _ hH.one_mem)
    (restrict_extension_subset hdk hG) (hL G hG) hδ hc hcg h1 hX (read_mem hH hX hB.mem)
    (hB.finite hX hH) hUs hUB
  obtain ⟨T, hT, hTT⟩ := exists_slim hσ hX hH hT₀
  exact ⟨T, hT, fun j n x ht h ↦ (reads_restrict hT.sub).mp
    ((hTT _ x).mpr (hUT (hUi.mpr ⟨j, ht, h⟩)))⟩

/-- Some name covers candidates of all indices. -/
theorem exists_nfound (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hL : LaverBetween S hd hk hdk)
    (hs : s ∈ (P S hβ).P) (hl : l ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hG : IsGeneric (P S hk) G)
    (h : ∀ j : ℕ, ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z') :
    ∃ u ∈ G, NFound (P S hd) (P S hβ) D ρ σ X B k l s Z u := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_named (R := P S hd) hX hc.mem hB.mem
  let C := ZFSet.pairSep (fun j z ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X,
    z = ZFSet.pair q Z' ∧ NCand (P S hd) (P S hβ) D ρ X B l s Z j q Z')
    ZFSet.omega (ZFSet.prod (P S hβ).P (names (P S hd) X))
  have hC : C ∈ M.carrier := pairSep_mem (by unfold NCand; zfdef [hle, hh, hap, ht, hsd])
    omega_mem (prod_mem hP hY)
  have hCi {j q Z'} : ZFSet.pair j (ZFSet.pair q Z') ∈ C ↔ j ∈ ZFSet.omega ∧ q ∈ (P S hβ).P ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z j q Z' := by
    constructor
    · intro h
      obtain ⟨_, hj, _, -, heq, q', hq, Z'', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hj, hq, h⟩
    · rintro ⟨hj, hq, h⟩
      have hZ' := h.2.1.1.mem_names hX
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨hq, hZ'⟩, rfl, _, hq, _, hZ',
        rfl, h⟩
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hCW := hVW hC
  have hYW := hVW hY
  have hkW := hVW hkV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (fun j Z' ↦ ∃ q ∈ (P S hβ).P, restrict q k ∈ genericSet (P S hk) G ∧
    ZFSet.pair j (ZFSet.pair q Z') ∈ C) ZFSet.omega (names (P S hd) X)
  have hF : F ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  obtain ⟨e, he, a, ha, hea⟩ := exists_selection hYW hF fun j ↦ by
    obtain ⟨q, hq, hqG, Z', h⟩ := h j
    exact ⟨Z', h.2.1.1.mem_names hX, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _,
      h.2.1.1.mem_names hX, rfl, q, hq, hgs.mpr hqG, hCi.mpr ⟨zfNat_mem_omega j, hq, h⟩⟩⟩
  have haF (j : ℕ) : ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q (a j) := by
    obtain ⟨_, -, _, -, heq, q, hq, hqG, h⟩ := ZFSet.mem_pairSep.mp (ha j).2
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
    rw [← h₁, ← h₂] at h
    exact ⟨q, hq, hgs.mp hqG, (hCi.mp h).2.2⟩
  obtain ⟨T, hT, hTr⟩ := exists_cover hdk hX hB hc hσ hcg h1 hL hG he (fun j ↦ by
    obtain ⟨_, _, _, h⟩ := haF j
    exact h.2.1) hea
  have hTm := hT.mem
  have hmeet := simultaneous_dense hG hG.one_mem omega_mem
    (R := NMeet (P S hd) (P S hβ) D ρ X B k l s Z T)
    (by unfold NMeet NCand NBig Covers; zfdef [hle, hh, hap, ht, hsd])
    (fun j _ t h v hv ↦ h.below hkl hlb hv) (fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨q, hq, hqG, h⟩ := haF j
      have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem hj
      have hZm := h.2.1.1.mem
      obtain ⟨w, hw, hcov⟩ := exists_covers (Q := P S hk) hG hX hZm hTm (A := Thr ρ (zfNat j))
        (by zfdef [ht]) (fun n hn hthr x hx ↦ by
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          exact hTr j n x hthr hx)
      obtain ⟨v, hv, hvq, hvw⟩ := hG.directed hqG hw
      obtain ⟨hcm, hce, -, hcv⟩ := csIterConcat_props S hk hβ hkb hvq.mem_left hq hvq
      have hvv := lift_le hβ hkb (.refl hvq.mem_left)
      exact ⟨v, hv, _, hcm, _, h.2.1.1.mem_names hX, ⟨hce.symm ▸ hvv, hcv⟩,
        h.refine hkl hlb hvq, fun n hn hthr ↦
          (hcov n hn hthr).lift hkb hdk h.2.1.1.sub hvw.mem_right (lift_le hβ hkb hvw)⟩)
  obtain ⟨u, hu, -, hd'⟩ := hmeet
  refine ⟨u, hu, T, hT.mem_names hX, hT, fun j hj v hv hvk hvu ↦ ?_⟩
  have hvk' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hv, hvk⟩
  obtain ⟨t, ht, h⟩ := hd' j hj v
    ((csIter_le_iff_of_mem S hk hβ hkb hvk' (hG.subset hu)).mp hvu)
  have := (prefix_iff (S := S) (hβ := hβ) hk hkb).mp ht.mem_left
  exact ⟨t, this.1, this.2, lift_le hβ hkb ht, h⟩

end TopologyByExample.Forcing.ProperPreservation
