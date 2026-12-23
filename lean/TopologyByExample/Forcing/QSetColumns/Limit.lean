/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetColumns.Shadow
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MeasuredModel.EarlyNames
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Miller.ReflectCodes
import TopologyByExample.Forcing.Proper.CountableWitnesses
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Shadows at limit stages of countable cofinality

Let `K` be a countable cofinal set of stages below a limit stage `α`, and let `A` be a set in the
extension by `α`. For `β ∈ K` let `A_β` be the set of all `m` which some condition with restriction
to `β` in the generic filter forces into `A`. It contains `A`, and it belongs to the extension by
`β`. A set of an earlier extension which is disjoint from `A` is disjoint from some `A_β`. So
shadows of the sets `A_β` can be put together to a shadow of `A`. The sequence of these shadows
need not belong to the earlier extension, but by the countable chain condition its terms belong to a
countable set there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel MillerReflect

variable {M : CTM.{u}} {B : Book M} {α γ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- At a limit of countable cofinality, shadows at the earlier stages give shadows. -/
theorem hasShadows_limit {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) {K : ZFSet.{u}}
    (hK : K ∈ M.carrier) (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α)
    (hcof : ∀ γ ∈ α, ¬ K ⊆ γ) (hG : IsGeneric (B.poset hα) G) (hγ : γ ∈ α)
    (hGγ : IsGeneric (B.poset (B.index_of_mem hα hγ)) (B.res G γ))
    (hE : ∀ β, ∀ hβ : β ∈ α, γ ⊆ β →
      ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
        HasShadows d M.carrier (M.extend _ hGγ).carrier (M.extend _ hK).carrier) :
    HasShadows d M.carrier (M.extend _ hGγ).carrier (M.extend _ hG).carrier := by
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hγi := B.index_of_mem hα hγ
  have hγs := B.subset_of_mem hα hγ
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hMW : M.carrier ⊆ (M.extend _ hGγ).carrier := subset_genericExtension _ hGγ.one_mem
  have hWN : (M.extend _ hGγ).carrier ⊆ (M.extend _ hG).carrier := extend_mono hα hγi hγs hG hGγ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωF := prod_mem hω hd.F
  rintro J hJ hJc _ ⟨τ, hτ, hτn, rfl⟩ hAJ
  have hJ' := prod_mem hJ hωF
  obtain ⟨F, hF, hFf, hFt⟩ := exists_forcing_relation M (B.poset hα) (names := [τ]) (consts := [])
    (PureDelta0.mem 0 2).toPureFormula hJ (by simpa using ⟨hτ, hτn⟩) (by simp)
  change ∀ p z, ZFSet.pair p z ∈ F ↔ p ∈ fsDomain M.carrier α ∧ z ∈ J ∧
    ∀ G, IsGeneric (B.poset hα) G → p ∈ G → z ∈ val G τ at hFf
  change ∀ G, IsGeneric (B.poset hα) G → ∀ z ∈ J, z ∈ val G τ ↔ ∃ p ∈ G, ZFSet.pair p z ∈ F at hFt
  -- The stages in `K` above `γ`.
  let L := ZFSet.sep (fun β ↦ γ ⊆ β) K
  have hγM := B.index_mem hγi
  have hL : L ∈ M.carrier := sep_mem_of_definable (by zfdef) hK
  have hLc : IsCountableIn M.carrier L := hasInjectionIn_trans hL hK hω
    (hasInjectionIn_of_subset hL ZFSet.sep_subset) hKc
  let Pγ := B.poset hγi
  let T := codes Pγ (ZFSet.prod J (ZFSet.prod ZFSet.omega d.F))
  have hT : T ∈ M.carrier := codes_mem _ hJ'
  let D := powersetIn (M.extend _ hGγ).carrier (ZFSet.prod J (ZFSet.prod ZFSet.omega d.F))
  have hD : D ∈ (M.extend _ hGγ).carrier := powersetIn_mem (hMW hJ')
  let U := powersetIn (M.extend _ hGγ).carrier J
  have hU : U ∈ (M.extend _ hGγ).carrier := powersetIn_mem (hMW hJ)
  let g := genericSet (B.poset hα) G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ G := mem_genericSet hG.subset
  let Q (β m : ZFSet.{u}) := ∃ p ∈ fsDomain M.carrier α, ZFSet.pair p m ∈ F ∧ restrict p β ∈ g
  have hPα : fsDomain M.carrier α ∈ M.carrier := (B.poset hα).P_mem
  have hQd : Definable2 (M.extend _ hG).carrier Q := by
    have h1 := hMN hF
    have h2 := hMN hPα
    zfdef
  have hsel : ∃ f ∈ (M.extend _ hG).carrier, ZFSet.IsFunc L T f ∧ ∀ β ∈ L,
      val (B.res G γ) (apply f β) ∈ D ∧ ∀ X ∈ U, (∀ m ∈ X, ¬ Q β m) → ∃ k ∈ ZFSet.omega, ∃ z ∈ d.Z,
        (∀ m ∈ J, Q β m → Near d (val (B.res G γ) (apply f β)) k z m) ∧
          ∀ m ∈ X, ¬ Near d (val (B.res G γ) (apply f β)) k z m := by
    have hP : Definable2 (M.extend _ hG).carrier (fun β σ ↦ ∃ x ∈ D,
        (σ ∈ T ∧ val (B.res G γ) σ = x) ∧ ∀ X ∈ U, (∀ m ∈ X, ¬ Q β m) → ∃ k ∈ ZFSet.omega,
          ∃ z ∈ d.Z, (∀ m ∈ J, Q β m → ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair k O) ∈ x ∧
            ∀ i ∈ O, i ∉ z) ∧
              ∀ m ∈ X, ¬ ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair k O) ∈ x ∧ ∀ i ∈ O, i ∉ z) := by
      have hev : Definable2 (M.extend _ hG).carrier
          (fun σ x ↦ σ ∈ T ∧ val (B.res G γ) σ = x) := code_eval_def Pγ hGγ hWN hJ'
      have h1 := hWN hD
      have h2 := hWN hU
      have h3 := hMN hd.F
      have h4 := hMN hd.Z
      have h5 := hMN hJ
      zfdef [hev, hQd]
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (hMN hL) (hMN hT) hP fun β hβL ↦ by
      obtain ⟨hβK, hγβ⟩ := ZFSet.mem_sep.mp hβL
      have hβ := hKα hβK
      have hβi := B.index_of_mem hα hβ
      have hβs := B.subset_of_mem hα hβ
      have hGβ := res_generic hα hβi hβs hG
      have hMβ : M.carrier ⊆ (M.extend _ hGβ).carrier := subset_genericExtension _ hGβ.one_mem
      have hgβ := genericSet_mem_genericExtension _ hGβ.toIsFilter
      have hQ (m : ZFSet.{u}) : Q β m ↔ ∃ p ∈ fsDomain M.carrier α, ZFSet.pair p m ∈ F ∧
          restrict p β ∈ genericSet (B.poset hβi) (B.res G β) := by
        refine exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦ ?_
        rw [hgm, mem_genericSet hGβ.subset]
        exact ⟨fun h ↦ ⟨h, restrict_mem_domain hα hβi hβs hp⟩, And.left⟩
      have hA : ZFSet.sep (Q β) J ∈ (M.extend _ hGβ).carrier := by
        have hD : Definable1 (M.extend _ hGβ).carrier (fun m ↦ ∃ p ∈ fsDomain M.carrier α,
            ZFSet.pair p m ∈ F ∧ restrict p β ∈ genericSet (B.poset hβi) (B.res G β)) := by
          have h1 := hMβ hF
          have h2 := hMβ hPα
          have h3 := hMβ (B.index_mem hβi)
          change genericSet _ _ ∈ (M.extend _ hGβ).carrier at hgβ
          zfdef
        convert sep_mem_of_definable hD (hMβ hJ) using 1
        exact ZFSet.ext fun m ↦ by rw [ZFSet.mem_sep, ZFSet.mem_sep, hQ]
      obtain ⟨C, hC, hCs⟩ := hE β hβ hγβ hGβ J hJ hJc _ hA ZFSet.sep_subset
      have hC' : ZFSet.sep (· ∈ C) (ZFSet.prod J (ZFSet.prod ZFSet.omega d.F)) ∈
          (M.extend _ hGγ).carrier := sep_mem_of_definable (by zfdef) (hMW hJ')
      obtain ⟨σ, hσ, hσC⟩ := exists_code Pγ hGγ hJ' hC' ZFSet.sep_subset
      have hnear {k z m : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hm : m ∈ J) : Near d C k z m ↔
          ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair k O) ∈ ZFSet.sep (· ∈ C)
            (ZFSet.prod J (ZFSet.prod ZFSet.omega d.F)) ∧ ∀ i ∈ O, i ∉ z := by
        refine exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_left fun _ ↦ ?_
        rw [ZFSet.mem_sep, and_iff_right]
        exact ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hk, hO⟩⟩
      refine ⟨σ, hσ, _, (mem_powersetIn (hMW hJ')).mpr ⟨hC', ZFSet.sep_subset⟩, ⟨hσ, hσC⟩,
        fun X hX hXQ ↦ ?_⟩
      obtain ⟨hXW, hXJ⟩ := (mem_powersetIn (hMW hJ)).mp hX
      obtain ⟨k, hk, z, hz, h1, h2⟩ := hCs X hXW hXJ fun m hm h ↦ hXQ m hm (ZFSet.mem_sep.mp h).2
      exact ⟨k, hk, z, hz, fun m hm hQm ↦ (hnear hk hm).mp (h1 m (ZFSet.mem_sep.mpr ⟨hm, hQm⟩)),
        fun m hm h ↦ h2 m hm ((hnear hk (hXJ hm)).mpr h)⟩
    refine ⟨f, hf, hff, fun β hβ ↦ ?_⟩
    obtain ⟨_, hD, ⟨-, rfl⟩, h⟩ := hfs β hβ
    exact ⟨hD, h⟩
  obtain ⟨f, hf, hff, hfs⟩ := hsel
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := ccc_countable_approx M _
    (fsIter_hasCCC M B.mem B.func α hα) hG hL hT hf hff
  let S := ZFSet.sUnion (ran Φ)
  have hS : S ∈ M.carrier := sUnion_mem (ran_mem hΦ)
  have hΦr {x : ZFSet.{u}} (hx : x ∈ ran Φ) : ∃ β ∈ L, x = apply Φ β := by
    obtain ⟨β, hβ⟩ := mem_ran.mp hx
    exact ⟨β, hΦd ▸ mem_dom.mpr ⟨x, hβ⟩, (apply_eq_of_mem hΦf hβ).symm⟩
  have hSc : IsCountableIn M.carrier S :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hΦ)
      (countable_ran_of_isFunction hΦ hΦf (hΦd ▸ hLc)) fun x hx ↦ by
        obtain ⟨β, hβ, rfl⟩ := hΦr hx
        exact (hΦc β hβ).2
  have hfS {β : ZFSet.{u}} (hβ : β ∈ L) : apply f β ∈ S :=
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨β, pair_apply_mem hΦf (hΦd ▸ hβ)⟩, hΦm β hβ⟩
  -- Put the countably many codes together.
  obtain ⟨C, hC, -, hCm⟩ := exists_triples (J := J) (Q := ZFSet.prod S ZFSet.omega)
    (P := fun m a O ↦ ∃ σ ∈ S, ∃ k ∈ ZFSet.omega, a = ZFSet.pair σ k ∧ ∃ x ∈ D,
      (σ ∈ T ∧ val (B.res G γ) σ = x) ∧ ZFSet.pair m (ZFSet.pair k O) ∈ x) (hMW hJ)
    (prod_mem (hMW hS) (hMW hω)) (hMW hd.F) (by
      have hev : Definable2 (M.extend _ hGγ).carrier
          (fun σ x ↦ σ ∈ T ∧ val (B.res G γ) σ = x) := code_eval_def Pγ hGγ (fun _ h ↦ h) hJ'
      have h1 := hMW hS
      zfdef [hev])
  refine IsShadow.reindex (hMW hd.F) (hMW hJ) (prod_mem (hMW hS) (hMW hω))
    (isCountableIn_prod (hMW hS) (hMW hω) (hSc.in_larger_model hMW)
      isCountableIn_omega) hAJ hC fun X hX hXJ hXA ↦ ?_
  -- Some condition forces that `X` is disjoint from the new set.
  have hXc := hX
  obtain ⟨χ, hχ, hχn, rfl⟩ := hXc
  have hχα := MeasuredModel.isName_of_subset (domain_mono hα hγi hγs) hχn
  have hχv {G' : Set ZFSet.{u}} (h : B.res G' γ = B.res G γ) :
      val G' χ = val (B.res G γ) χ := val_eq_of_inter_eq h hχn
  obtain ⟨E, hE', hEf, hEt⟩ := exists_forcing_relation M (B.poset hα) (names := [τ, χ])
    (consts := []) (T := fun _ ρ ↦ ∀ m ∈ ρ 3, m ∉ ρ 2)
    (PureDelta0.ball 3 (PureDelta0.mem 0 3).not).toPureFormula
    (insert_mem (empty_mem M.carrier) (empty_mem M.carrier))
    (by simpa using ⟨⟨hτ, hτn⟩, hχ, hχα⟩) (by simp)
  have h00 : (∅ : ZFSet.{u}) ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨r, hrG, hrE⟩ := (hEt G hG ∅ h00).mp fun m hm hmA ↦ hXA m (hχv rfl ▸ hm) hmA
  obtain ⟨-, hrs, -, hrf⟩ := (mem_fsDomain hαM).mp (hG.subset hrG)
  obtain ⟨δ, hδ, hrδ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hrs hy)).1) hrf
  obtain ⟨β, hβK, hδβ, hγβ⟩ : ∃ β ∈ K, δ ⊆ β ∧ γ ⊆ β := by
    obtain ⟨ε, hε, h1, h2⟩ : ∃ ε ∈ α, δ ⊆ ε ∧ γ ⊆ ε := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hδ) (hαo.mem hγ) with h | rfl | h
      exacts [⟨γ, hγ, (hαo.mem hγ).isTransitive _ h, fun _ h ↦ h⟩,
        ⟨δ, hδ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨δ, hδ, fun _ h ↦ h, (hαo.mem hδ).isTransitive _ h⟩]
    obtain ⟨β, hβ, hβε⟩ : ∃ β ∈ K, β ∉ ε := by
      by_contra! h
      exact hcof ε hε h
    have : ε ⊆ β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hε) (hαo.mem (hKα hβ)) with h | rfl | h
      exacts [(hαo.mem (hKα hβ)).isTransitive _ h, fun _ h ↦ h, (hβε h).elim]
    exact ⟨β, hβ, h1.trans this, h2.trans this⟩
  have hβL : β ∈ L := ZFSet.mem_sep.mpr ⟨hβK, hγβ⟩
  have hβ := hKα hβK
  have hβi := B.index_of_mem hα hβ
  have hβs := B.subset_of_mem hα hβ
  have hGβ := res_generic hα hβi hβs hG
  have hrβ : r ∈ B.res G β := ⟨hrG, (mem_fsDomain_iff_dom_subset (B.index_mem hβi) hαM hβs).mpr
    ⟨hG.subset hrG, hrδ.trans hδβ⟩⟩
  obtain ⟨k, hk, z, hz, h1, h2⟩ := (hfs β hβL).2 _ ((mem_powersetIn (hMW hJ)).mpr ⟨hX, hXJ⟩)
    fun m hmX ⟨p, hp, hpF, hpg⟩ ↦ by
      -- Otherwise a generic filter contains both `r` and the condition `p` forcing `m`.
      obtain ⟨G', hG', hpG', hres⟩ := exists_extend hα hβi hβs hGβ hp
        ⟨(hgm _).mp hpg, restrict_mem_domain hα hβi hβs hp⟩
      have hrG' : r ∈ G' := (hres ▸ hrβ : r ∈ B.res G' β).1
      have hresγ : B.res G' γ = B.res G γ := by
        rw [← res_res hβi hγi hγβ, hres, res_res hβi hγi hγβ]
      exact ((hEf r ∅).mp hrE).2.2 G' hG' hrG' m
        ((hχv hresγ).symm ▸ hmX : m ∈ val G' χ)
        (((hFf p m).mp hpF).2.2 G' hG' hpG')
  have hσ := hfS hβL
  have hσT : apply f β ∈ T := apply_mem_codomain hff hβL
  have hnear (m : ZFSet.{u}) (hm : m ∈ J) :
      Near d C (ZFSet.pair (apply f β) k) z m ↔ Near d (val (B.res G γ) (apply f β)) k z m := by
    refine exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_left fun _ ↦ ?_
    rw [hCm]
    constructor
    · rintro ⟨-, -, -, σ, -, l, -, he, _, -, ⟨-, rfl⟩, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · intro h
      exact ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hσ, hk⟩, hO, _, hσ, k, hk, rfl, _, (hfs β hβL).1,
        ⟨hσT, rfl⟩, h⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hσ, hk⟩, z, hz, fun m hm ↦ (hnear m (hAJ hm)).mpr
    (h1 m (hAJ hm) ?_), fun m hm h ↦ h2 m hm ((hnear m (hXJ hm)).mp h)⟩
  obtain ⟨p, hp, hpF⟩ := (hFt G hG m (hAJ hm)).mp hm
  exact ⟨p, hG.subset hp, hpF, (hgm _).mpr (restrict_mem_res hα hβi hβs hG hp).1⟩

end TopologyByExample.Forcing.Book
