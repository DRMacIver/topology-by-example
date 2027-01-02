/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyMemory
public import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Extension.ReadName

/-!
# The colours inside a smaller extension

In a forcing with the countable chain condition every subset of a countable ground set is read
from a countable table. A model containing the relevant part of the generic filter computes the
sets read from it, uniformly for a family of sets of conditions in the ground model.

Consider the model of the conditions at an index k. The relation between the indices at k and
the sets read at k of the corresponding colour belongs to this model.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P : ForcingPoset V}
  {X K Y g k l y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Every subset of a countable ground set is read from a countable table. -/
theorem exists_table (hc : HasCCC V P) (hX : X ∈ V) (hXc : IsCountableIn V X)
    (hG : IsGeneric P G) (hy : y ∈ genericExtension V P.P G) (hyX : y ⊆ X) :
    y ∈ Rd P X G P.P := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hy
  obtain ⟨E, hE, hdown, hread⟩ := P.exists_decisions_of_name hσ hσn hX
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hX (antichainsIn_mem P)
    (P := fun x A ↦ (∀ p ∈ A, ZFSet.pair p x ∈ E) ∧
      ∀ p ∈ P.P, ZFSet.pair p x ∈ E → ∃ q ∈ A, ∃ r ∈ P.P, P.Le r p ∧ P.Le r q)
    (by zfdef [hle]) (by
      intro x hx
      have hm := trans hX hx
      obtain ⟨A, ha, hsub, hmax⟩ := exists_max_antichain_in_subset P
        (S := ZFSet.sep (fun p ↦ ZFSet.pair p x ∈ E) P.P) (sep_mem_of_definable (by zfdef) hP)
        ZFSet.sep_subset
      exact ⟨A, ha, fun _ hq ↦ (ZFSet.mem_sep.1 (hsub hq)).2, fun p hq ht ↦
        hmax _ (ZFSet.mem_sep.2 ⟨hq, ht⟩)⟩)
  have hanti {x} (hx : x ∈ X) : apply F x ∈ V ∧ P.IsAntichain (apply F x) :=
    (mem_antichainsIn P).1 (apply_mem_codomain hFf hx)
  let R := ZFSet.pairSep (fun p x ↦ p ∈ apply F x) P.P X
  have hR : R ∈ V := pairSep_mem (by zfdef) hP hX
  have hRs : R ⊆ ZFSet.prod P.P X := fun z hz ↦ by
    obtain ⟨p, hp, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hp, hx⟩
  refine ⟨R, ⟨hR, hRs, ?_⟩, hRs, ?_⟩
  · refine isCountableIn_of_cover hX hR hXc (R := fun x z ↦ ∃ p ∈ P.P, z = ZFSet.pair p x)
      (by zfdef) (fun x hx ↦ ?_) fun z hz ↦ ?_
    · have hxV := trans hX hx
      obtain ⟨hAV, hA⟩ := hanti hx
      refine isCountableIn_of_injective (sep_mem_of_definable (by zfdef) hR) hAV (hc _ hAV hA)
        (R := fun p z ↦ z = ZFSet.pair p x) (by zfdef) ?_ ?_
      · intro z hz
        obtain ⟨hzR, p, -, rfl⟩ := ZFSet.mem_sep.1 hz
        exact ⟨p, (pair_mem_pairSep.1 hzR).2.2, rfl⟩
      · rintro p - z - z' - rfl rfl
        rfl
    · obtain ⟨p, hp, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
      exact ⟨x, hx, p, hp, rfl⟩
  ext x
  rw [P.mem_readRelation hG.subset]
  constructor
  · rintro ⟨hx, q, hq, hqR⟩
    exact (hread G hG x hx).2 ⟨q, hq, (h x hx).1 q (pair_mem_pairSep.1 hqR).2.2⟩
  intro hx
  have hxX := hyX hx
  have hxV := trans hX hxX
  have hAV := (hanti hxX).1
  obtain ⟨p, hp, hpE⟩ := (hread G hG x hxX).1 hx
  obtain ⟨r, hr, ⟨q, hq, hrq⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun r ↦ ∃ q ∈ apply F x, P.Le r q) (by zfdef [hle]) (by
      intro v hv hvp
      obtain ⟨q, hq, r, hr, hrv, hrq⟩ := (h x hxX).2 v hv (hdown p v x hvp hpE)
      exact ⟨r, hr, hrv, q, hq, hrq⟩)
  have hqP := hrq.mem_right
  exact ⟨hxX, q, hG.upward hr hqP hrq, pair_mem_pairSep.2 ⟨hqP, hxX, hq⟩⟩

/-- Let K list sets of conditions in the ground model. A transitive model containing the part of
the generic filter in these sets contains the relation listing the sets read from them. -/
theorem exists_reads {N : Set ZFSet.{u}} [TransitiveModel N] (hVN : V ⊆ N) (hX : X ∈ V)
    (hY : Y ∈ V) (hK : K ∈ V) (hg : g ∈ N) (hG : G ⊆ P.P)
    (hgG : ∀ l ∈ Y, ∀ p ∈ P.P, ZFSet.pair l p ∈ K → (p ∈ g ↔ p ∈ G)) :
    ∃ Z ∈ N, ∀ l y, ZFSet.pair l y ∈ Z ↔ l ∈ Y ∧ y ∈ Rd P X G (sectionIn K P.P l) := by
  let T := ZFSet.sep (IsCountableIn V) (powersetIn V (ZFSet.prod P.P X))
  have hTV : T ∈ V := sep_mem_of_definable (definable1_isCountableIn (M := V))
    (powersetIn_mem (prod_mem P.P_mem hX))
  have hT := hVN hTV
  have hKN := hVN hK
  have hXN := hVN hX
  have hYN := hVN hY
  have hPN := hVN P.P_mem
  have hpow : powersetIn N X ∈ N := powersetIn_mem hXN
  have hmT {R} : R ∈ T ↔ IsTable P X R := by
    rw [ZFSet.mem_sep, mem_powersetIn (prod_mem P.P_mem hX)]
    exact ⟨fun h ↦ ⟨h.1.1, h.1.2, h.2⟩, fun h ↦ ⟨⟨h.mem, h.sub⟩, h.count⟩⟩
  let Z := ZFSet.pairSep (fun l y ↦ ∃ R ∈ T,
    (∀ p ∈ P.P, ∀ n ∈ X, ZFSet.pair p n ∈ R → ZFSet.pair l p ∈ K) ∧
    ∀ n ∈ X, n ∈ y ↔ ∃ p ∈ g, ZFSet.pair p n ∈ R) Y (powersetIn N X)
  have hZ : Z ∈ N := pairSep_mem (by zfdef) hYN hpow
  refine ⟨Z, hZ, fun l y ↦ ?_⟩
  rw [pair_mem_pairSep]
  refine and_congr_right fun hl ↦ ?_
  -- The value of a table with conditions in the section of l is computed from g.
  have hval {R} (hR : IsTable P X R)
      (hs : ∀ p ∈ P.P, ∀ n ∈ X, ZFSet.pair p n ∈ R → ZFSet.pair l p ∈ K) (n : ZFSet.{u}) :
      n ∈ P.readRelation G X R ↔ n ∈ X ∧ ∃ p ∈ g, ZFSet.pair p n ∈ R := by
    rw [P.mem_readRelation hG]
    refine and_congr_right fun hn ↦ exists_congr fun p ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩ <;>
    · have hp := (ZFSet.pair_mem_prod.1 (hR.sub h.2)).1
      have hi := hgG l hl p hp (hs p hp n hn h.2)
      first
        | exact ⟨hi.2 h.1, h.2⟩
        | exact ⟨hi.1 h.1, h.2⟩
  have hsec {R} (hR : IsTable P X R) : R ⊆ ZFSet.prod (sectionIn K P.P l) X ↔
      ∀ p ∈ P.P, ∀ n ∈ X, ZFSet.pair p n ∈ R → ZFSet.pair l p ∈ K := by
    constructor
    · intro h p _ n _ hpn
      exact (mem_sectionIn.1 (ZFSet.pair_mem_prod.1 (h hpn)).1).2
    · intro h z hz
      obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hR.sub hz)
      exact ZFSet.pair_mem_prod.2 ⟨mem_sectionIn.2 ⟨hp, h p hp n hn hz⟩, hn⟩
  constructor
  · rintro ⟨hy, R, hR, hs, he⟩
    have hR' := hmT.1 hR
    refine ⟨R, hR', (hsec hR').2 hs, ZFSet.ext fun n ↦ ?_⟩
    rw [hval hR' hs]
    have hyX := ((mem_powersetIn hXN).1 hy).2
    exact ⟨fun h ↦ (he n h.1).2 h.2, fun h ↦ ⟨hyX h, (he n (hyX h)).1 h⟩⟩
  · rintro ⟨R, hR, hs, rfl⟩
    have hs' := (hsec hR).1 hs
    have hRN := hVN hR.mem
    refine ⟨(mem_powersetIn hXN).2 ⟨?_, fun n hn ↦ ((hval hR hs' n).1 hn).1⟩, R, hmT.2 hR, hs',
      fun n hn ↦ (hval hR hs' n).trans (and_iff_right hn)⟩
    have he : P.readRelation G X R = ZFSet.sep (fun n ↦ ∃ p ∈ g, ZFSet.pair p n ∈ R) X :=
      ZFSet.ext fun n ↦ by rw [hval hR hs' n, ZFSet.mem_sep]
    rw [he]
    exact sep_mem_of_definable (by zfdef) hXN

namespace Supported

variable {S : Supported D P}

/-- For each index l at k, the sets of colour l read at k, in terms of the part of the
conditions at l lying at k. -/
theorem color_inter_own (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hl : l ∈ own D k) :
    S.color X G l ∩ S.at_ X G k =
      Rd P X G (S.on (own D l ∩ own D k) (D.active l ∩ D.active k)) \
        Rd P X G (S.on (D.memIndices l ∩ own D k) (D.active l ∩ D.active k)) := by
  have hself (x : ZFSet.{u}) : x ∩ x = x := ZFSet.ext fun z ↦ by simp
  rcases ZFSet.mem_insert_iff.1 hl with rfl | hl
  · have hm : D.memIndices l ∩ own D l = D.memIndices l := ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_inter]
      exact and_iff_left_of_imp fun h ↦ memIndices_subset_own h
    rw [hself, hself, hm]
    exact Set.inter_eq_left.2 fun _ h ↦ h.1
  · have hkl := (D.mem_memIndices.1 hl).2
    have hn : k ∉ D.memIndices l := fun hm ↦ D.asymm _ _ hkl (D.mem_memIndices.1 hm).2
    have hne : k ∉ own D l := fun hm ↦ by
      rcases ZFSet.mem_insert_iff.1 hm with rfl | hm
      · exact D.irrefl _ hkl
      · exact hn hm
    have hcut {E : ZFSet.{u}} (hE : k ∉ E) : E ∩ own D k = E ∩ D.memIndices k := by
      ext z
      rw [ZFSet.mem_inter, ZFSet.mem_inter, own, ZFSet.mem_insert_iff]
      exact and_congr_right fun hz ↦ or_iff_right fun hzk ↦ hE (hzk ▸ hz)
    rw [hcut hne, hcut hn]
    exact color_inter_at h hc hX hG hk hl

private theorem family_mem (hk : k ∈ D.I) {E : ZFSet.{u} → ZFSet.{u}}
    (hE : Definable2 V fun l x ↦ x ∈ E l)
    (S : Supported D P) :
    ∃ K ∈ V, ∀ l ∈ own D k, sectionIn K P.P l =
      S.on (E l ∩ own D k) (D.active l ∩ D.active k) := by
  have hP := P.P_mem
  have hI := D.memI
  have hL := D.memL
  have hA := D.memA
  have ho := own_mem (D := D) hk
  have hak := D.active_mem hk
  have hoI {l} (hl : l ∈ own D k) : l ∈ D.I := by
    rcases ZFSet.mem_insert_iff.1 hl with rfl | h
    · exact hk
    · exact (D.mem_memIndices.1 h).1
  refine ⟨ZFSet.pairSep (fun l p ↦ (∀ x ∈ D.I, x ∈ S.idx p → x ∈ E l ∧ x ∈ own D k) ∧
    ∀ a ∈ D.L, a ∈ S.lab p → ZFSet.pair l a ∈ D.A ∧ a ∈ D.active k) (own D k) P.P,
    pairSep_mem (by zfdef [S.def_idx, S.def_lab, hE]) ho hP, fun l hl ↦ ?_⟩
  ext p
  rw [mem_sectionIn, pair_mem_pairSep, S.mem_on]
  constructor
  · rintro ⟨hp, -, -, h₁, h₂⟩
    refine ⟨hp, fun x hx ↦ ZFSet.mem_inter.2 (h₁ x (S.idx_sub p hp hx) hx), fun a ha ↦ ?_⟩
    have haL := S.lab_sub p hp ha
    obtain ⟨h, h'⟩ := h₂ a haL ha
    exact ZFSet.mem_inter.2 ⟨D.mem_active.2 ⟨haL, h⟩, h'⟩
  · rintro ⟨hp, h₁, h₂⟩
    refine ⟨hp, hl, hp, fun x _ hx ↦ ZFSet.mem_inter.1 (h₁ hx), fun a _ ha ↦ ?_⟩
    obtain ⟨h, h'⟩ := ZFSet.mem_inter.1 (h₂ ha)
    exact ⟨(D.mem_active.1 h).2, h'⟩

/-- The relation between the indices at k and the sets of their colours read at k belongs to
every transitive model which contains the ground model and the generic filter on the conditions
at k. -/
theorem exists_colors (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) {N : Set ZFSet.{u}} [TransitiveModel N] (hVN : V ⊆ N) (hg : g ∈ N)
    (hgG : ∀ p ∈ S.on (own D k) (D.active k), p ∈ g ↔ p ∈ G) :
    ∃ Z ∈ N, ∀ l y, ZFSet.pair l y ∈ Z ↔
      l ∈ own D k ∧ y ∈ S.color X G l ∩ S.at_ X G k := by
  have hI := D.memI
  have hR := D.memR
  have ho := own_mem (D := D) hk
  have hdm : Definable2 V fun l x ↦ x ∈ D.memIndices l := by
    have he : (fun l x ↦ x ∈ D.memIndices l) =
        fun l x : ZFSet.{u} ↦ x ∈ D.I ∧ ZFSet.pair l x ∈ D.R := by
      funext l x
      exact propext D.mem_memIndices
    rw [he]
    zfdef
  have hdo : Definable2 V fun l x ↦ x ∈ own D l := by
    have he : (fun l x ↦ x ∈ own D l) =
        fun l x : ZFSet.{u} ↦ x = l ∨ x ∈ D.memIndices l := by
      funext l x
      exact propext ZFSet.mem_insert_iff
    rw [he]
    zfdef [hdm]
  obtain ⟨K₁, hK₁, he₁⟩ := family_mem hk hdo S
  obtain ⟨K₂, hK₂, he₂⟩ := family_mem hk hdm S
  have hsub {E A : ZFSet.{u}} : S.on (E ∩ own D k) (A ∩ D.active k) ⊆
      S.on (own D k) (D.active k) :=
    S.on_mono (fun _ h ↦ (ZFSet.mem_inter.1 h).2) fun _ h ↦ (ZFSet.mem_inter.1 h).2
  obtain ⟨Z₁, hZ₁, hm₁⟩ := exists_reads (P := P) hVN hX ho hK₁ hg hG.subset fun l hl p hp hpK ↦
    hgG p (hsub (he₁ l hl ▸ mem_sectionIn.2 ⟨hp, hpK⟩))
  obtain ⟨Z₂, hZ₂, hm₂⟩ := exists_reads (P := P) hVN hX ho hK₂ hg hG.subset fun l hl p hp hpK ↦
    hgG p (hsub (he₂ l hl ▸ mem_sectionIn.2 ⟨hp, hpK⟩))
  refine ⟨Z₁ \ Z₂, sdiff_mem hZ₁ hZ₂, fun l y ↦ ?_⟩
  rw [ZFSet.mem_sdiff, hm₁, hm₂]
  constructor
  · rintro ⟨⟨hl, hy⟩, hn⟩
    rw [he₁ l hl] at hy
    refine ⟨hl, color_inter_own h hc hX hG hk hl ▸ ⟨hy, fun hy' ↦ hn ⟨hl, ?_⟩⟩⟩
    rwa [he₂ l hl]
  · rintro ⟨hl, hy⟩
    rw [color_inter_own h hc hX hG hk hl] at hy
    refine ⟨⟨hl, by rw [he₁ l hl]; exact hy.1⟩, fun hy' ↦ hy.2 ?_⟩
    rw [he₂ l hl] at hy'
    exact hy'.2

end Supported

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
