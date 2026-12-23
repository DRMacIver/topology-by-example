/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.Unpredictable.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.RandomGuess.System

/-!
# The unpredictability principle in the models with wide trees

The nodes of the full tree are the finite sequences `s` with `s n ≤ n`. The conditions are trees of
nodes whose splitting tends to infinity. The exchange of the values `0` and `1` at the place `1`
gives an automorphism of the full tree, and so an automorphism of the forcing. So the
unpredictability principle holds in the models of Souslin's hypothesis obtained from this forcing,
together with their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile DiamondModels TreePoset
  CanjarIteration PartitionForcing.Different Runs

/-! ### The involution of the nodes -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {n i j s t x J T : ZFSet.{u}}

/-- Exchange the values `0` and `1` at the place `1`. -/
private noncomputable def second : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    z = ZFSet.pair n (ZFSet.pair i j) ∧ ((n = zfNat 1 ∧ i = ∅ ∧ j = zfNat 1) ∨
      (n = zfNat 1 ∧ i = zfNat 1 ∧ j = ∅) ∨ (i = j ∧ (n = zfNat 1 → i ≠ ∅ ∧ i ≠ zfNat 1))))
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

private theorem second_mem : second.{u} ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  exact sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem hw hw))

private theorem tr_second : Tr second n i j ↔ n ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧
    j ∈ ZFSet.omega ∧ ((n = zfNat 1 ∧ i = ∅ ∧ j = zfNat 1) ∨ (n = zfNat 1 ∧ i = zfNat 1 ∧ j = ∅) ∨
      (i = j ∧ (n = zfNat 1 → i ≠ ∅ ∧ i ≠ zfNat 1))) := by
  rw [Tr, second, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', hn, i', hi, j', hj, he, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hn, hi, hj, h⟩
  · rintro ⟨hn, hi, hj, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩, n, hn, i, hi, j, hj,
      rfl, h⟩

private theorem second_isLevelwise : IsLevelwise ZFSet.omega second.{u} := by
  have h01 := empty_ne_zfNat_one.{u}
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ ZFSet.omega := zfNat_mem_omega 1
  refine ⟨fun h ↦ ?_, fun n hn i hi ↦ ?_, fun {n i j j'} h h' ↦ ?_, fun {n i j} h ↦ ?_⟩
  · obtain ⟨hn, hi, hj, -⟩ := tr_second.mp h
    exact ⟨hn, hi, hj⟩
  · simp only [tr_second]
    by_cases hi0 : i = ∅
    · by_cases hn1 : n = zfNat 1
      · exact ⟨_, hn, hi, h1, .inl ⟨hn1, hi0, rfl⟩⟩
      · exact ⟨_, hn, hi, hi, .inr (.inr ⟨rfl, fun h ↦ absurd h hn1⟩)⟩
    · by_cases hi1 : i = zfNat 1
      · by_cases hn1 : n = zfNat 1
        · exact ⟨_, hn, hi, h0, .inr (.inl ⟨hn1, hi1, rfl⟩)⟩
        · exact ⟨_, hn, hi, hi, .inr (.inr ⟨rfl, fun h ↦ absurd h hn1⟩)⟩
      · exact ⟨_, hn, hi, hi, .inr (.inr ⟨rfl, fun _ ↦ ⟨hi0, hi1⟩⟩)⟩
  · obtain ⟨-, -, -, h⟩ := tr_second.mp h
    obtain ⟨-, -, -, h'⟩ := tr_second.mp h'
    grind
  · obtain ⟨hn, hi, hj, h⟩ := tr_second.mp h
    refine tr_second.mpr ⟨hn, hj, hi, ?_⟩
    grind

/-- The involution of the nodes. -/
private noncomputable abbrev σ (s : ZFSet.{u}) : ZFSet.{u} := turn ZFSet.omega second s

private theorem σ_full (hs : s ∈ full) : σ s ∈ full := by
  have hsF := full_sub hs
  refine ZFSet.mem_sep.mpr ⟨turn_mem second_isLevelwise hsF, fun n hn j hj h ↦ ?_⟩
  obtain ⟨i, hi, hij⟩ := (mem_turn second_isLevelwise hsF).mp h
  obtain ⟨-, hiω, -, h⟩ := tr_second.mp hij
  rcases h with ⟨rfl, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨rfl, -⟩
  · exact fun _ h ↦ h
  · exact ZFSet.empty_subset _
  · exact (ZFSet.mem_sep.mp hs).2 n hn i hiω hi

private theorem σ_σ (hs : s ∈ full) : σ (σ s) = s := turn_turn second_isLevelwise (full_sub hs)

private theorem lh_σ (hs : s ∈ full) : lh (σ s) = lh s :=
  lh_eq (full_sub (σ_full hs)) ((dom_turn second_isLevelwise (full_sub hs)).trans
    (dom_eq (full_sub hs)))

private theorem σ_mono (hs : s ∈ full) (ht : t ∈ full) (h : s ⊆ t) : σ s ⊆ σ t :=
  turn_mono second_isLevelwise (full_sub hs) (full_sub ht) h

/-- The graph of the involution. -/
private noncomputable def graphσ : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ ZFSet.pair s t ∈ turns ZFSet.omega second) full full

private theorem graphσ_mem : graphσ.{u} ∈ V := by
  have h := turns_mem omega_mem second_mem (V := V)
  exact pairSep_mem (by zfdef) full_mem full_mem

private theorem mem_graphσ : ZFSet.pair s t ∈ graphσ ↔ s ∈ full ∧ t = σ s := by
  rw [graphσ, RandomGuess.pair_mem_pairSep, pair_mem_turns second_isLevelwise]
  constructor
  · exact fun h ↦ ⟨h.1, h.2.2.2⟩
  · rintro ⟨hs, rfl⟩
    exact ⟨hs, σ_full hs, full_sub hs, rfl⟩

private theorem graphσ_isInvolution : IsInvolution full graphσ.{u} where
  sub z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  total s hs := ⟨_, mem_graphσ.mpr ⟨hs, rfl⟩⟩
  unique h h' := (mem_graphσ.mp h).2.trans (mem_graphσ.mp h').2.symm
  symm h := by
    obtain ⟨hs, rfl⟩ := mem_graphσ.mp h
    exact mem_graphσ.mpr ⟨σ_full hs, (σ_σ hs).symm⟩

/-! ### The images of the trees -/

section

variable (hJ : IsInjection full ZFSet.omega J)

include hJ

private theorem mem_treeOf_img :
    s ∈ treeOf J (img base (onBase (onCodes full J graphσ)) x) ↔ s ∈ full ∧ σ s ∈ treeOf J x := by
  rw [mem_treeOf, mem_treeOf]
  refine and_congr_right fun hs ↦ ?_
  have hs' := σ_full hs
  rw [and_iff_right hs']
  obtain ⟨c, -, hc⟩ := exists_code hJ hs
  obtain ⟨d, -, hd⟩ := exists_code hJ hs'
  have key {y a e : ZFSet.{u}} (h : ZFSet.pair a e ∈ J) : Keeps J y a ↔ e ∉ y :=
    ⟨fun hk he ↦ hk e he h, fun he i hi hai ↦
      he ((isFunction_of_isFunc hJ.1).2 _ _ _ hai h ▸ hi)⟩
  rw [key hc, key hd, code_mem_img hJ graphσ_isInvolution
    (mem_graphσ.mpr ⟨hs', (σ_σ hs).symm⟩) hd hc]

private theorem isWide_img (hJV : J ∈ V) (hx : img base (onBase (onCodes full J graphσ)) x ∈ V)
    (h : IsWide V (treeOf J x)) :
    IsWide V (treeOf J (img base (onBase (onCodes full J graphσ)) x)) := by
  have hm {s : ZFSet.{u}} := mem_treeOf_img (s := s) (x := x) hJ
  have hb {t : ZFSet.{u}} (ht : t ∈ treeOf J x) :
      σ t ∈ treeOf J (img base (onBase (onCodes full J graphσ)) x) :=
    hm.mpr ⟨σ_full (h.sub ht), (σ_σ (h.sub ht)).symm ▸ ht⟩
  have hsub : treeOf J (img base (onBase (onCodes full J graphσ)) x) ⊆ full := ZFSet.sep_subset
  have hsucc {s t : ZFSet.{u}} (hs : s ∈ full) (hsT : σ s ∈ treeOf J x)
      (ht : t ∈ succs (treeOf J x) (σ s)) :
      σ t ∈ succs (treeOf J (img base (onBase (onCodes full J graphσ)) x)) s := by
    obtain ⟨htT, hst, hl⟩ := (h.mem_succs hsT).mp ht
    refine (mem_succs hsub (full_sub hs)).mpr ⟨hb htT, ?_, ?_⟩
    · have h1 := σ_mono (h.sub hsT) (h.sub htT) hst
      rwa [σ_σ hs] at h1
    · rw [lh_σ (h.sub htT), hl, lh_σ hs]
  refine ⟨treeOf_mem hJV hx, hsub, ?_, fun t ht s hs hst ↦ ?_, fun s hs ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨t, ht⟩ := h.ne
    exact ⟨_, hb ht⟩
  · obtain ⟨ht, htT⟩ := hm.mp ht
    have hs' := full_down ht hs hst
    exact hm.mpr ⟨hs', h.down _ htT _ (full_sub (σ_full hs')) (σ_mono hs' ht hst)⟩
  · obtain ⟨hs, hsT⟩ := hm.mp hs
    obtain ⟨t, ht⟩ := h.next _ hsT
    exact ⟨_, hsucc hs hsT ht⟩
  · obtain ⟨m, hmk⟩ := h.wide k
    refine ⟨m, fun s hs hl ↦ ?_⟩
    obtain ⟨hs, hsT⟩ := hm.mp hs
    refine (hmk _ hsT ((lh_σ hs).symm ▸ hl)).trans (Set.encard_le_encard_of_injOn (f := σ)
      (fun t ht ↦ hsucc hs hsT ht) fun t ht t' ht' he ↦ ?_)
    have h1 := h.sub ((h.mem_succs hsT).mp ht).1
    have h2 := h.sub ((h.mem_succs hsT).mp ht').1
    rw [← σ_σ h1, ← σ_σ h2, he]

end

/-! ### The local involution -/

private theorem empty_full : (∅ : ZFSet.{u}) ∈ full :=
  ZFSet.mem_sep.mpr ⟨empty_mem_finSeqs_omega, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

private theorem lh_empty : lh (∅ : ZFSet.{u}) = 0 :=
  lh_eq empty_mem_finSeqs_omega ((ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hz
    exact ZFSet.notMem_empty _ hy)

/-- There is a node of length `2` which the involution moves. -/
private theorem exists_node : ∃ s ∈ full.{u}, lh s = 2 ∧ σ s ≠ s := by
  obtain ⟨h1, -, hl1⟩ := (mem_succs (fun _ h ↦ h) (full_sub empty_full)).mp
    (snoc_full empty_full.{u} (Nat.zero_le _))
  obtain ⟨h2, -, hl2⟩ := (mem_succs (fun _ h ↦ h) (full_sub h1)).mp
    (snoc_full h1 (Nat.zero_le _))
  refine ⟨_, h2, by rw [hl2, hl1, lh_empty], fun h ↦ ?_⟩
  have h3 : ZFSet.pair (zfNat.{u} 1) ∅ ∈ snoc (snoc ∅ (zfNat 0)) (zfNat.{u} 0) := by
    refine mem_snoc.mpr (.inl ?_)
    rw [dom_eq (full_sub h1), hl1, lh_empty]
    rfl
  have h4 := (mem_turn second_isLevelwise (full_sub h2)).mpr ⟨∅, h3, tr_second.mpr
    ⟨zfNat_mem_omega 1, ZFSet.omega_zero, zfNat_mem_omega 1, .inl ⟨rfl, rfl, rfl⟩⟩⟩
  rw [show turn _ _ _ = _ from h] at h4
  obtain ⟨m, -, hm⟩ := mem_finSeqs.mp (full_sub h2)
  exact empty_ne_zfNat_one ((isFunction_of_isFunc hm).2 _ _ _ h3 h4)

variable (M : CTM.{u})

private theorem isLocalSwap_wide (hs : s ∈ full.{u}) (hl : lh s = 2) (hne : σ s ≠ s) :
    IsLocalSwap (wideBounded M (nodeCode_mem M)) (onBase (onCodes full (nodeCode M) graphσ))
      ZFSet.omega (codeOf (nodeCode M) (cone full s)) := by
  have := M.model
  have hJ := isInjection_nodeCode M
  have hJM := nodeCode_mem M
  have hsM : s ∈ M.carrier := trans full_mem hs
  have hinv := onCodes_isInvolution hJ graphσ_isInvolution
  have hcone : treeOf (nodeCode M) (codeOf (nodeCode M) (cone full s)) = cone full s :=
    treeOf_codeOf hJ cone_sub
  have hcm : codeOf (nodeCode M) (cone full s) ∈ M.carrier :=
    codeOf_mem hJM (cone_mem full_mem hsM)
  have hiff {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {x : ZFSet.{u}}
      (hx : x ∈ V) : (wideBounded M hJM).Cond x ↔
        (∀ i ∈ x, ∃ s ∈ full.{u}, ZFSet.pair s i ∈ nodeCode M) ∧ IsWide V (treeOf (nodeCode M) x) :=
    ((and_iff_right hx).symm.trans (BoundedPoset.mem_poset hV).symm).trans
      ((mem_code_iff hJ hJM hV).trans (and_iff_right hx))
  have he : (wideBounded M hJM).Cond (codeOf (nodeCode M) (cone full s)) := by
    refine (hiff (fun _ h ↦ h) hcm).mpr ⟨fun i hi ↦ ?_,
      by rw [hcone]; exact isWide_full.cone hs⟩
    obtain ⟨-, t, ht, -, h⟩ := ZFSet.mem_sep.mp hi
    exact ⟨t, ht, h⟩
  have hnotMem : σ s ∉ cone full s := fun h ↦ by
    have h1 := σ_full hs
    rcases (mem_cone.mp h).2 with h | h
    · exact hne (eq_of_lh (full_sub h1) (full_sub hs) h (lh_σ hs).ge)
    · exact hne (eq_of_lh (full_sub hs) (full_sub h1) h (lh_σ hs).le).symm
  refine ⟨onBase_isInvolution hinv, onBase_mem (onCodes_mem full_mem hJM graphσ_mem), omega_mem,
    hcm, he, fun _ _ h ↦ h.2.2, fun c d h hc ↦ ?_, fun V _ hV x hxV hx ↦ ?_,
    fun V _ hV x hxV hx _ ↦ ?_, fun x y h _ ↦ (onBase_isInvolution hinv).img_mono h.2.2,
    fun V _ hV x hxV hx h1 h2 ↦ ?_⟩
  · exact (ZFSet.pair_mem_prod.mp (hinv.sub ((number_mem_onBase hinv hc).mp h))).2
  · by_cases h0 : ∃ z, z ∈ x
    · obtain ⟨z, hz⟩ := h0
      obtain ⟨t, -, ht⟩ := ((hiff hV hxV).mp hx).1 z hz
      exact ⟨x, hxV, ⟨hx, hx, fun _ h ↦ h⟩, z, hz, (ZFSet.pair_mem_prod.mp (hJ.1.1 ht)).2⟩
    · obtain rfl : x = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ h0 ⟨z, hz⟩
      obtain ⟨c, hc, hsc⟩ := exists_code hJ (σ_full hs)
      exact ⟨_, hV hcm, ⟨he, hx, ZFSet.empty_subset _⟩, c,
        ZFSet.mem_sep.mpr ⟨hc, _, σ_full hs, hnotMem, hsc⟩, hc⟩
  · obtain ⟨hxJ, hw⟩ := (hiff hV hxV).mp hx
    have himg : img base (onBase (onCodes full (nodeCode M) graphσ)) x ∈ V := by
      have hΦ : onBase (onCodes full (nodeCode M) graphσ) ∈ V :=
        hV (onBase_mem (onCodes_mem full_mem hJM graphσ_mem))
      exact sep_mem_of_definable (by zfdef) base_mem
    refine (hiff hV himg).mpr ⟨fun d hd ↦ ?_, isWide_img hJ (hV hJM) himg hw⟩
    obtain ⟨c, hc, hcd⟩ := (onBase_isInvolution hinv).mem_img.mp hd
    obtain ⟨t, -, ht⟩ := hxJ c hc
    obtain ⟨b, hb, hbd⟩ := (pair_mem_onCodes hJ ht).mp
      ((number_mem_onBase hinv (ZFSet.pair_mem_prod.mp (hJ.1.1 ht)).2).mp hcd)
    exact ⟨b, (ZFSet.pair_mem_prod.mp (graphσ_isInvolution.sub hb)).2, hbd⟩
  · have hw := ((hiff hV hxV).mp hx).2
    obtain ⟨t, ht⟩ := hw.ne
    have h0 := hw.down t ht ∅ empty_mem_finSeqs_omega (ZFSet.empty_subset _)
    obtain ⟨t, ht, -, htl⟩ := hw.exists_above h0 (n := 2) (by rw [lh_empty]; omega)
    have key {r : ZFSet.{u}} (hr : r ∈ cone full s) (hrl : lh r = 2) : r = s := by
      obtain ⟨hr, h | h⟩ := mem_cone.mp hr
      · exact eq_of_lh (full_sub hr) (full_sub hs) h (by omega)
      · exact (eq_of_lh (full_sub hs) (full_sub hr) h (by omega)).symm
    have h3 := key (hcone ▸ treeOf_mono h1 ht) htl
    have h4 := ((mem_treeOf_img hJ).mp (treeOf_mono h2 ht)).2
    rw [hcone, h3] at h4
    exact hnotMem h4

/-- **The unpredictability principle in the models with wide trees and without Souslin trees**,
with `𝔡 = ℵ₁ < non(ℳ)`, with partitions into closed sets, and with either value of
`2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_wide_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine exists_unpredictable_of_hasSwap (exists_partition_uniformity_noTree power)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦
      PartitionPromise.addsReal_of_makesMeagre)
    (fun M ↦ (isDetermined_niceSpec _ _ _).invariant_souslinFree) fun M ↦ ?_
  obtain ⟨s, hs, hl, hne⟩ := exists_node.{u}
  have h := isLocalSwap_wide M hs hl hne
  obtain ⟨T, c, hT, hc, hi⟩ := h.exists_hasSwap 3 fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  exact ⟨T, c, _, hT, hc, h.cond_mem, Supplies.atLimits_alternate (supplies_niceSpec _ _ _ hi)⟩

end TopologyByExample.Forcing.Unpredictable
