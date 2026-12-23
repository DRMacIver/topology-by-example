/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Generic
public import TopologyByExample.Forcing.FreePoints.IterandCopy
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.FreePoints.Ideal
import TopologyByExample.Forcing.FarRelationRows.Small
import all TopologyByExample.Forcing.FreePoints.Poset

/-!
# The poset for all point families

In a model of the continuum hypothesis we form the poset of `PointProduct` for the table of all
point families of the model. A generic filter adds an uncountable free set of points to each of
them. The components of the conditions are hereditarily of size at most `ℵ₁`. So the poset has a
copy whose conditions are pairs of members of a set `κ`, if `κ` contains the pairs of its members
and the power set of `ω₁` injects into `κ`.

* `fams_all`: the table of all point families.
* `exists_order_all`: the copy.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.FreeCopy

open TransitiveModel ProperIteration NamedOrder RowHitting TreePoset
open PartitionForcing (small_of_subset small_pair small_empty small_trans small_mem)
open FarRelationRows (fst snd fst_mem snd_mem fst_pair snd_pair definable_fst definable_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ x ξ A B : ZFSet.{u}}

/-! ### The table of all point families -/

variable (V) in
/-- The set of all point families of the model. -/
@[expose] noncomputable def allFams : ZFSet.{u} :=
  ZFSet.pairSep (IsPointFamilyIn V) (powersetIn V (rlsq V)) (powersetIn V (rls V))

variable (V) in
/-- The points of all point families. -/
@[expose] noncomputable def allPoints : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ t ↦ t ∈ fst ξ) (allFams V) (rlsq V)

variable (V) in
/-- The members of the covers of all point families. -/
@[expose] noncomputable def allCovers : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ A ↦ A ∈ snd ξ) (allFams V) (rls V)

theorem allFams_mem : allFams V ∈ V := by
  have h0 := omega_mem (M := V)
  have hs := sq_mem (V := V)
  have h : Definable2 V fun T F : ZFSet.{u} ↦ ((∀ t ∈ T, t ⊆ sq) ∧ (∀ A ∈ F, A ⊆ ZFSet.omega) ∧
      (∃ t ∈ T, t = t) ∧ (∀ t ∈ T, ∀ n ∈ ZFSet.omega, ∀ m ∈ n, ∀ j ∈ ZFSet.omega,
        ZFSet.pair n j ∈ t → ZFSet.pair m j ∈ t) ∧
      ∀ t ∈ T, ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t) ∧
      (∀ s ∈ V, ZFSet.IsFunc ZFSet.omega T s → ∃ t ∈ T, ∀ n ∈ ZFSet.omega,
        ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i ∈ k ∧ ∃ x ∈ T, ZFSet.pair k x ∈ s ∧
          NearIn x fun j ↦ ZFSet.pair n j ∈ t) ∧
      (∀ t ∈ T, ∃ n ∈ ZFSet.omega, ∃ A ∈ F, ∀ s ∈ T, NearIn s (· ∈ A) ∨
        NearIn s fun j ↦ ZFSet.pair n j ∉ t) ∧
      ∀ a ∈ V, ZFSet.IsFunc ZFSet.omega F a → ∃ t ∈ T, ∀ i ∈ ZFSet.omega, ∀ A ∈ F,
        ZFSet.pair i A ∈ a → ¬ NearIn t (· ∈ A) := by
    unfold NearIn
    zfdef
  refine pairSep_mem (h.of_iff fun ρ _ ↦ ⟨?_, ?_⟩) (powersetIn_mem rlsq_mem)
    (powersetIn_mem rls_mem)
  · rintro ⟨⟨h1, h2, ⟨t, ht, -⟩, h4, h5⟩, h6, h7, h8⟩
    exact ⟨h1, h2, ⟨t, ht⟩, h4, h5, h6, h7, h8⟩
  · rintro ⟨h1, h2, ⟨t, ht⟩, h4, h5, h6, h7, h8⟩
    exact ⟨⟨h1, h2, ⟨t, ht, rfl⟩, h4, h5⟩, h6, h7, h8⟩

theorem mem_allFams : ξ ∈ allFams V ↔
    ∃ T ∈ V, ∃ F ∈ V, ξ = ZFSet.pair T F ∧ IsPointFamilyIn V T F := by
  have hs := sq_mem (V := V)
  have hω := omega_mem (M := V)
  rw [allFams, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨T, hT, F, hF, rfl, h⟩
    exact ⟨T, trans (powersetIn_mem rlsq_mem) hT, F, trans (powersetIn_mem rls_mem) hF, rfl, h⟩
  · rintro ⟨T, hT, F, hF, rfl, h⟩
    exact ⟨T, (mem_powersetIn rlsq_mem).mpr ⟨hT, fun t ht ↦ (mem_powersetIn hs).mpr
      ⟨trans hT ht, h.subset t ht⟩⟩, F, (mem_powersetIn rls_mem).mpr ⟨hF, fun A hA ↦
        (mem_powersetIn hω).mpr ⟨trans hF hA, h.subset_omega A hA⟩⟩, rfl, h⟩

theorem sec_allPoints {T F : ZFSet.{u}} (h : ZFSet.pair T F ∈ allFams V) :
    sec V sq (allPoints V) (ZFSet.pair T F) = T := by
  obtain ⟨T', hT, F', -, he, hf⟩ := mem_allFams.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  ext t
  rw [mem_sec sq_mem, allPoints, pair_mem_sep, fst_pair]
  exact ⟨fun h ↦ h.2.2.2.2, fun ht ↦ ⟨trans hT ht, hf.subset t ht, h,
    (mem_powersetIn sq_mem).mpr ⟨trans hT ht, hf.subset t ht⟩, ht⟩⟩

theorem sec_allCovers {T F : ZFSet.{u}} (h : ZFSet.pair T F ∈ allFams V) :
    sec V ZFSet.omega (allCovers V) (ZFSet.pair T F) = F := by
  obtain ⟨T', -, F', hF, he, hf⟩ := mem_allFams.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  ext A
  rw [mem_sec omega_mem, allCovers, pair_mem_sep, snd_pair]
  exact ⟨fun h ↦ h.2.2.2.2, fun hA ↦ ⟨trans hF hA, hf.subset_omega A hA, h,
    (mem_powersetIn omega_mem).mpr ⟨trans hF hA, hf.subset_omega A hA⟩, hA⟩⟩

/-- **The table of all point families.** -/
theorem fams_all : Fams V (allFams V) (allPoints V) (allCovers V) where
  index_mem := allFams_mem
  points_mem := pairSep_mem (by zfdef [definable_fst]; exact fun _ ↦ fst_mem) allFams_mem rlsq_mem
  points_sub := fun z hz ↦ by
    obtain ⟨ξ, hξ, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, ht⟩
  cover_mem := pairSep_mem (by zfdef [definable_snd]; exact fun _ ↦ snd_mem) allFams_mem rls_mem
  family ξ hξ := by
    obtain ⟨T, -, F, -, rfl, h⟩ := mem_allFams.mp hξ
    rwa [sec_allPoints hξ, sec_allCovers hξ]
  ext ξ hξ η hη h h' := by
    obtain ⟨T, -, F, -, rfl, -⟩ := mem_allFams.mp hξ
    obtain ⟨T', -, F', -, rfl, -⟩ := mem_allFams.mp hη
    rw [sec_allPoints hξ, sec_allPoints hη] at h
    rw [sec_allCovers hξ, sec_allCovers hη] at h'
    rw [h, h']

/-! ### Sizes -/

section Size

local notation "Sm" => PartitionForcing.Small V

theorem small_subset (hA : A ∈ V) (hB : B ∈ Sm) (h : A ⊆ B) : A ∈ Sm :=
  subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In hA hB h

theorem small_prod (hA : A ∈ Sm) (hB : B ∈ Sm) : ZFSet.prod A B ∈ Sm :=
  prod_mem_heredCardLtIn aleph2In_mem PartitionForcing.aleph2_regular
    PartitionForcing.omega_mem_aleph2 hA hB

theorem small_countable (hA : A ∈ V) (hc : IsCountableIn V A) (h : A ⊆ Sm) : A ∈ Sm :=
  small_of_subset hA h (hasInjectionIn_trans hA omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))

theorem small_fin (hA : A ∈ Sm) : b3FinSubsetsIn V A ∈ Sm := by
  have hAV := trans small_mem hA
  have h2 := aleph2In_mem (M := V)
  have hr := PartitionForcing.aleph2_regular (V := V)
  have hS := finSeqs_mem_heredCardLtIn h2 hr PartitionForcing.omega_mem_aleph2 hA
  have hFV : b3FinSubsetsIn V A ∈ V := b3FinSubsetsIn_mem hAV
  obtain ⟨hSV, μ, hμ, hi⟩ := (mem_heredCardLtIn h2 hr.1).mp hS
  have hμV := trans h2 hμ
  exact mem_heredCardLtIn_of_subset h2 hr PartitionForcing.omega_mem_aleph2 hFV
    (fun E hE ↦ small_subset (trans hFV hE) hA ((mem_finSubsetsIn_iff hAV).mp hE).1)
      ⟨μ, hμ, hasInjectionIn_trans hFV hSV hμV (hasInjectionIn_of_hasSurjectionIn hFV hSV
        (hasSurjectionIn_finSeqs_nsvFinSubsetsIn hAV))
          (hasInjectionIn_trans hSV (tc_mem hSV) hμV
            (hasInjectionIn_of_subset hSV (subset_tc _)) hi)⟩

variable (hCH : CHIn V)

include hCH

theorem small_rls : rls V ∈ Sm := FarRelationRows.reals_small hCH

theorem small_rlsq : rlsq V ∈ Sm := by
  have hω := omega_mem (M := V)
  have hs := sq_mem (V := V)
  have hsS : sq ∈ Sm := small_prod PartitionForcing.omega_small PartitionForcing.omega_small
  refine small_of_subset rlsq_mem (fun t ht ↦ ?_) (hasInjectionIn_trans rlsq_mem
    (powersetIn_mem hω) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hs hω hasInjectionIn_omega_prod_omega) hCH)
  obtain ⟨h1, h2⟩ := (mem_powersetIn hs).mp ht
  exact small_subset h1 hsS h2

theorem allFams_small : allFams V ⊆ Sm := fun ξ hξ ↦ by
  obtain ⟨T, hT, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hξ
  obtain ⟨h1, h2⟩ := (mem_powersetIn rlsq_mem).mp hT
  obtain ⟨h3, h4⟩ := (mem_powersetIn rls_mem).mp hF
  exact small_pair (small_subset h1 (small_rlsq hCH) h2) (small_subset h3 (small_rls hCH) h4)

theorem fms_small {X : ZFSet.{u}} (hX : X ∈ V) (hXs : X ⊆ Sm) : fms V X ⊆ Sm := fun O hO ↦ by
  obtain ⟨hOV, hOb, u, hu, huX, huc, h⟩ := (mem_fms hX).mp hO
  have hus : u ∈ Sm := small_countable hu huc (huX.trans hXs)
  refine small_subset hOV (small_fin (small_prod hus (small_rls hCH))) fun b hb ↦ ?_
  obtain ⟨h1, h2⟩ := (mem_bxs hX).mp (hOb hb)
  refine (mem_finSubsetsIn_iff (prod_mem hu rls_mem)).mpr ⟨fun z hz ↦ ?_, h2⟩
  obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h b hb ξ hξ A hA hz, hA⟩

/-- The hereditary elements of the poset for all point families inject into `κ`. -/
theorem code_inject (hκ : κ ∈ V) (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
    (hpw : HasInjectionIn V (powersetIn V (aleph1In V)) κ) {J : ZFSet.{u}}
    (S : Setting V (allFams V) (allPoints V) (allCovers V) J) :
    HasInjectionIn V (tc ({code S.poset} : ZFSet.{u})) κ := by
  obtain ⟨l, hl, hr, hω, hSm, hlt⟩ := exists_large hκ hpair hpw
  have hH {a : ZFSet.{u}} (ha : a ∈ V) (h : a ⊆ Sm) : a ∈ heredCardLtIn V l :=
    subset_mem_heredCardLtIn_of_mem hl hr.1 ha hSm h
  have hp {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn V l) (hb : b ∈ heredCardLtIn V l) :
      ZFSet.pair a b ∈ heredCardLtIn V l := pair_mem_heredCardLtIn hl hr hω ha hb
  have hX := allFams_mem (V := V)
  have hXs := allFams_small hCH
  have hfs := fms_small hCH hX hXs
  have hR := small_rls hCH
  have hR2 := small_rlsq hCH
  have hτ : allPoints V ⊆ Sm := fun z hz ↦ by
    obtain ⟨ξ, hξ, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact small_pair (hXs hξ) (small_trans hR2 ht)
  have hφ : allCovers V ⊆ Sm := fun z hz ↦ by
    obtain ⟨ξ, hξ, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact small_pair (hXs hξ) (small_trans hR ht)
  have hb : bxs V (allFams V) ⊆ Sm := fun b hb ↦ by
    obtain ⟨h1, h2⟩ := (mem_finSubsetsIn_iff (prod_mem hX rls_mem)).mp hb
    refine small_countable (trans (bxs_mem hX) hb)
      (isCountableIn_of_isFiniteIn (trans (bxs_mem hX) hb)
        ((mem_b3FinSubsetsIn (prod_mem hX rls_mem)).mp hb).2.2) (h1.trans fun z hz ↦ ?_)
    obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (hXs hξ) (small_trans hR hA)
  have hpars : pars V (allFams V) (allPoints V) (allCovers V) J ∈ heredCardLtIn V l :=
    hp (hp (hp (hH hX hXs) (hH S.fams.points_mem hτ)) (hp (hH S.fams.cover_mem hφ)
      (hH S.ideal.mem (S.ideal.sub.trans hfs)))) (hp (hp (hH rls_mem fun _ h ↦ small_trans hR h)
        (hH rlsq_mem fun _ h ↦ small_trans hR2 h)) (hH (bxs_mem hX) hb))
  have hP : S.poset.P ∈ heredCardLtIn V l := by
    refine subset_mem_heredCardLtIn_of_mem hl hr.1 S.conds_mem (prod_mem_heredCardLtIn hl hr hω hSm
      (singleton_mem_heredCardLtIn hl hr hω hpars)) fun p hp ↦ ?_
    obtain ⟨h1, h2, -⟩ := mem_conds hp
    obtain ⟨h3, h4, h5⟩ := (mem_ctbl S.fams.points_mem).mp h1
    obtain ⟨h6, h7, h8⟩ := (mem_ctbl (proms_mem hX S.ideal.mem)).mp h2
    rw [eq_mk hp]
    exact ZFSet.pair_mem_prod.mpr ⟨small_pair (small_countable h3 h5 (h4.trans hτ))
      (small_countable h6 h8 fun O hO ↦ hfs (mem_proms.mp (h7 hO)).1), ZFSet.mem_singleton.mpr rfl⟩
  have hle : S.poset.le ∈ heredCardLtIn V l := subset_mem_heredCardLtIn_of_mem hl hr.1
    S.poset.le_mem (prod_mem_heredCardLtIn hl hr hω hP hP) S.poset.le_subset
  have ho := heredCardLtIn_isTransitive hl hr.1 _ hP S.poset.one_mem_P
  have hn (n : ℕ) : zfNat.{u} n ∈ heredCardLtIn V l :=
    heredCardLtIn_isTransitive hl hr.1 _ (omega_mem_heredCardLtIn hl hr.1 hω) (zfNat_mem_omega n)
  exact hlt _ (singleton_mem_heredCardLtIn hl hr hω (insert_mem_heredCardLtIn hl hr hω
    (hp (hn 0) hP) (insert_mem_heredCardLtIn hl hr hω (hp (hn 1) hle)
      (singleton_mem_heredCardLtIn hl hr hω (hp (hn 2) ho)))))

end Size

/-- **The order for all point families.** If CH holds in `N`, then some order on pairs of members of
`κ` satisfies the isomorphism condition, is totally proper, and adds an uncountable free set of
points to each point family of `N`. -/
theorem exists_order_all (N : CTM.{u}) (hCH : CHIn N.carrier) (hκ : κ ∈ N.carrier)
    (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
    (hpw : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) κ) :
    ∃ r, ∃ (hr : r ∈ N.carrier) (ho : IsOrderOn (pairs κ) r),
      (IsPicIn N.carrier (orderPoset (pairs_mem hκ) hr ho) ∧
        TotallyProper N.carrier (orderPoset (pairs_mem hκ) hr ho)) ∧
      ∀ H (hH : IsGeneric (orderPoset (pairs_mem hκ) hr ho) H),
        ∀ T ∈ N.carrier, ∀ F ∈ N.carrier, IsPointFamilyIn N.carrier T F →
          ∃ D ∈ (N.extend _ hH).carrier, D ⊆ T ∧
            ¬ IsCountableIn (N.extend _ hH).carrier D ∧ IsFreeIn D := by
  obtain ⟨J, hJ⟩ := (fams_all (V := N.carrier)).exists_maxIdeal
  let S : Setting N.carrier _ _ _ J := ⟨fams_all, hJ⟩
  obtain ⟨r, hr, ho, h⟩ := exists_copy_of_size hκ S.poset (code_inject hCH hκ hpair hpw S)
  obtain ⟨⟨π, C⟩, h1, h2⟩ := (FarRelationRows.copyF_iff (pairs_mem hκ) hr ho S.poset).mp h
  refine ⟨r, hr, ho, ⟨h1 S.isPicIn, h2 S.totallyProper⟩, fun H hH T hT F hF hTF ↦ ?_⟩
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  have hξ := mem_allFams.mpr ⟨T, hT, F, hF, rfl, hTF⟩
  obtain ⟨D, hD, hDT, hc, hf⟩ := S.exists_free hH' hξ
  rw [sec_allPoints hξ] at hDT
  have key {W : Set ZFSet.{u}} (W' : Set ZFSet.{u}) (hW : TransitiveModel W)
      (hW' : TransitiveModel W') (e : W = W') (h : ¬ IsCountableIn W D) :
      ¬ IsCountableIn W' D := e ▸ h
  exact ⟨D, he ▸ hD, hDT, key _ inferInstance inferInstance he hc, hf⟩

end TopologyByExample.Forcing.PointProduct.FreeCopy
