/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FarRelationRows.InfStage
public import TopologyByExample.Forcing.JointFar.JoinFree
public import TopologyByExample.Forcing.JointFar.Setting
public import TopologyByExample.Forcing.JointFar.Wide
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# All relations of being far after adding a generic filter for the infinite sets

Let `M` be a model of the continuum hypothesis and let `U` be a generic filter for the infinite sets
of natural numbers modulo finite sets. We consider all splitting relations of being far in `M` which
have no free sequence of length `ω₁` in `M[U]`, any list of `ω₁` ultrafilters of `M`, all
nonprincipal ultrafilters of `M`, and any decreasing base of `U` of length `ω₁`. These satisfy the
hypotheses under which the joint poset is totally proper and has the isomorphism condition.

* `ultras`, `ultTab`: the nonprincipal ultrafilters of the model.
* `exists_ultraList`: a list of `ω₁` ultrafilters exists under the continuum hypothesis.
* `farRels`: the set of relations.
* `IsTower`: a decreasing base of the generic filter.
* `IsTower.tame`: the hypotheses are satisfied.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C R R' W a k q z ξ : ZFSet.{u}}

/-! ### All ultrafilters -/

/-- The nonprincipal ultrafilters of the model on the natural numbers. -/
noncomputable def ultras (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ (∀ A ∈ z, IsInfiniteSubOmega A) ∧ (∀ A ∈ z, ∀ C ∈ z, A ∩ C ∈ z) ∧
    ∀ A ∈ realsIn V, A ∈ z ∨ co A ∈ z) (powersetIn V (realsIn V))

/-- The pairs of a nonprincipal ultrafilter and one of its members. -/
noncomputable def ultTab (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun z A ↦ A ∈ z) (ultras V) (realsIn V)

theorem ultras_mem : ultras V ∈ V := by
  have hP := realsIn_mem (V := V)
  refine sep_mem_of_definable ?_ (powersetIn_mem hP)
  refine .and (.ball' (.var 0) (definable1_infiniteSubOmega.app (.var 0))) (.and
    (.ball' (.var 0) (.ball' (.var 1) (.mem' (.inter (.var 1) (.var 0)) (.var 2))))
    (.ball' (.const hP) (.or (.mem' (.var 0) (.var 1)) (.mem' (defTerm_co (.var 0)) (.var 1)))))

theorem mem_ultras : z ∈ ultras V ↔ z ∈ V ∧ IsUltra V z ∧ ∀ A ∈ z, IsInfiniteSubOmega A := by
  rw [ultras, ZFSet.mem_sep, mem_powersetIn realsIn_mem]
  refine ⟨fun ⟨⟨h1, h2⟩, h3, h4, h5⟩ ↦ ⟨h1, ⟨h2, fun h ↦ ?_, h4, h5⟩, h3⟩,
    fun ⟨h1, h2, h3⟩ ↦ ⟨⟨h1, h2.sub⟩, h3, h2.inter, h2.ultra⟩⟩
  obtain ⟨n, hn, -⟩ := (h3 ∅ h).2 _ ZFSet.omega_zero
  exact ZFSet.notMem_empty n hn

theorem in_ultTab : In (ultTab V) z A ↔ z ∈ ultras V ∧ A ∈ z := by
  refine pair_mem_pairSep.trans ⟨fun ⟨h, _, h'⟩ ↦ ⟨h, h'⟩, fun ⟨h, h'⟩ ↦ ⟨h, ?_, h'⟩⟩
  exact (mem_ultras.mp h).2.1.sub h'

/-- The members of a set `Z` of ultrafilters with property as in `ultras` contain almost larger
sets. -/
theorem up_of_mem_ultras (hz : z ∈ ultras V) (hA : A ∈ z) (hC : C ∈ realsIn V)
    (hs : AlmostSubset A C) : C ∈ z := by
  obtain ⟨-, hU, hi⟩ := mem_ultras.mp hz
  refine (hU.ultra C hC).resolve_right fun h ↦ ?_
  obtain ⟨N, hN, hs⟩ := hs
  obtain ⟨n, hn, hNn⟩ := (hi _ (hU.inter _ hA _ h)).2 N hN
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact (mem_co.mp h2).2 (hs n h1 hNn)

/-- Each infinite set belongs to a nonprincipal ultrafilter. -/
theorem exists_mem_ultras (hA : A ∈ infs V) : ∃ z ∈ ultras V, A ∈ z := by
  obtain ⟨z, hz, hzU, h⟩ := exists_ultrafilter_mem hA
  have hP := realsIn_mem (V := V)
  obtain ⟨hzV, hzP⟩ := (mem_powersetIn hP).mp hz
  refine ⟨z, ZFSet.mem_sep.mpr ⟨hz, fun A hA ↦ ⟨sub_omega (hzP hA), fun N hN ↦ ?_⟩, hzU.inter,
    fun A hA ↦ hzU.ultra A (mem_reals.mp hA).1 (sub_omega hA)⟩, h⟩
  obtain ⟨n, -, h1, h2⟩ := hzU.often A hA N hN
  exact ⟨n, h2, h1⟩

/-- All nonprincipal ultrafilters form a list. -/
theorem ultraList_ultras : UltraList V (ultras V) (ultTab V) where
  filt_mem := pairSep_mem (by zfdef) ultras_mem realsIn_mem
  filt_sub x hx := by
    obtain ⟨z, hz, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hz, hA⟩
  infinite h := (mem_ultras.mp (in_ultTab.mp h).1).2.2 _ (in_ultTab.mp h).2
  inter h h' := in_ultTab.mpr ⟨(in_ultTab.mp h).1, (mem_ultras.mp (in_ultTab.mp h).1).2.1.inter _
    (in_ultTab.mp h).2 _ (in_ultTab.mp h').2⟩
  up h hW hs := in_ultTab.mpr ⟨(in_ultTab.mp h).1,
    up_of_mem_ultras (in_ultTab.mp h).1 (in_ultTab.mp h).2 hW hs⟩
  ultra hz hW := ((mem_ultras.mp hz).2.1.ultra _ hW).imp (in_ultTab.mpr ⟨hz, ·⟩)
    (in_ultTab.mpr ⟨hz, ·⟩)
  exists_in hW hi :=
    let ⟨z, hz, h⟩ := exists_mem_ultras (mem_infs.mpr ⟨(mem_reals.mp hW).1, hi⟩)
    ⟨z, hz, in_ultTab.mpr ⟨hz, h⟩⟩

/-- **A list of ultrafilters.** Under the continuum hypothesis there is a list of `ω₁` ultrafilters
such that each infinite set belongs to one of them. -/
theorem exists_ultraList (hCH : CHIn V) : ∃ k, UltraList V (aleph1In V) k := by
  have h1 := aleph1In_mem (M := V)
  have hi := infs_mem (V := V)
  have hZ := ultras_mem (V := V)
  have L := ultraList_ultras (V := V)
  obtain ⟨r, hr, hrf, hrs⟩ := hasSurjectionIn_of_hasInjectionIn hi h1 omega_mem_infs
    (hasInjectionIn_trans hi realsIn_mem h1 (hasInjectionIn_of_subset hi infs_sub) hCH)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := V)
    (P := fun i z ↦ apply r i ∈ z) h1 hZ (.mem' (.apply (.const hr) (.var 0)) (.var 1))
    fun i hi ↦ exists_mem_ultras (apply_mem_codomain hrf hi)
  have hm {ξ A} : In (ZFSet.pairSep (fun ξ A ↦ A ∈ apply F ξ) (aleph1In V) (realsIn V)) ξ A ↔
      ξ ∈ aleph1In V ∧ In (ultTab V) (apply F ξ) A := by
    refine pair_mem_pairSep.trans ⟨fun ⟨h, _, h'⟩ ↦ ⟨h, in_ultTab.mpr
      ⟨apply_mem_codomain hFf h, h'⟩⟩, fun ⟨h, h'⟩ ↦ ⟨h, ?_, (in_ultTab.mp h').2⟩⟩
    exact (ZFSet.pair_mem_prod.mp (L.filt_sub h')).2
  have hk : ZFSet.pairSep (fun ξ A ↦ A ∈ apply F ξ) (aleph1In V) (realsIn V) ∈ V := by
    refine pairSep_mem ?_ h1 realsIn_mem
    exact .mem' (.var 1) (.apply (.const hF) (.var 0))
  refine ⟨ZFSet.pairSep (fun ξ A ↦ A ∈ apply F ξ) (aleph1In V) (realsIn V), {
    filt_mem := hk
    filt_sub := fun x hx ↦ ?_
    infinite := fun h ↦ L.infinite (hm.mp h).2
    inter := fun h h' ↦ hm.mpr ⟨(hm.mp h).1, L.inter (hm.mp h).2 (hm.mp h').2⟩
    up := fun h hW hs ↦ hm.mpr ⟨(hm.mp h).1, L.up (hm.mp h).2 hW hs⟩
    ultra := fun hξ hW ↦ (L.ultra (apply_mem_codomain hFf hξ) hW).imp (hm.mpr ⟨hξ, ·⟩)
      (hm.mpr ⟨hξ, ·⟩)
    exists_in := fun hW hi ↦ ?_ }⟩
  · obtain ⟨z, hz, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hz, hA⟩
  · obtain ⟨ξ, hξ, h⟩ := hrs _ (mem_infs.mpr ⟨(mem_reals.mp hW).1, hi⟩)
    refine ⟨ξ, hξ, hm.mpr ⟨hξ, in_ultTab.mpr ⟨apply_mem_codomain hFf hξ, ?_⟩⟩⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hrf) h ▸ hFs ξ hξ

/-! ### Limits -/

/-- **Limits.** Let `𝒩` be a family of nonempty sets of numbers of ultrafilters, any two of which
contain a third. Then there is an ultrafilter each member of which belongs, for each set in `𝒩`, to
an ultrafilter with number in this set. -/
theorem exists_isLimitOf (hCH : CHIn V) {J 𝒩 : ZFSet.{u}} (L : UltraList V J k) (h𝒩 : 𝒩 ∈ V)
    (hne : ∃ Y, Y ∈ 𝒩) (hY : ∀ Y ∈ 𝒩, Y ⊆ J ∧ ∃ ξ, ξ ∈ Y)
    (hd : ∀ Y ∈ 𝒩, ∀ Y' ∈ 𝒩, ∃ X ∈ 𝒩, X ⊆ Y ∧ X ⊆ Y') : ∃ z ∈ ultras V, IsLimitOf k 𝒩 z := by
  have hk := L.filt_mem
  have hP := realsIn_mem (V := V)
  have hω {ξ} (hξ : ξ ∈ J) : In k ξ ZFSet.omega := by
    refine (L.ultra hξ omega_reals).resolve_right fun h ↦ ?_
    obtain ⟨n, hn, -⟩ := (L.infinite h).2 _ ZFSet.omega_zero
    exact (mem_co.mp hn).2 (mem_co.mp hn).1
  let F := ZFSet.sep (fun X ↦ ∃ Y ∈ 𝒩, ∀ ξ ∈ Y, ZFSet.pair ξ X ∈ k) (realsIn V)
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨Y₀, hY₀⟩ := hne
  obtain ⟨z, hz, hzU, hFz⟩ := exists_isUltra hCH hF ZFSet.sep_subset (fun X hX X' hX' ↦ by
    obtain ⟨hX, Y, hY, h⟩ := ZFSet.mem_sep.mp hX
    obtain ⟨hX', Y', hY', h'⟩ := ZFSet.mem_sep.mp hX'
    obtain ⟨T, hT, h1, h2⟩ := hd Y hY Y' hY'
    exact ZFSet.mem_sep.mpr ⟨inter_reals hX hX', T, hT, fun ξ hξ ↦
      L.inter (h ξ (h1 hξ)) (h' ξ (h2 hξ))⟩) (fun h ↦ by
    obtain ⟨-, Y, hYn, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨ξ, hξ⟩ := (hY Y hYn).2
    obtain ⟨n, hn, -⟩ := (L.infinite (h ξ hξ)).2 _ ZFSet.omega_zero
    exact ZFSet.notMem_empty n hn) ⟨_, ZFSet.mem_sep.mpr ⟨omega_reals, Y₀, hY₀, fun ξ hξ ↦
      hω ((hY Y₀ hY₀).1 hξ)⟩⟩
  have hl : IsLimitOf k 𝒩 z := fun X hX Y hYn ↦ by
    by_contra! hno
    have hXr := hzU.sub hX
    have h : co X ∈ z := hFz (ZFSet.mem_sep.mpr ⟨co_mem hXr, Y, hYn, fun ξ hξ ↦
      (L.ultra ((hY Y hYn).1 hξ) hXr).resolve_left (hno ξ hξ)⟩)
    refine hzU.empty ?_
    convert hzU.inter _ hX _ h
    symm
    rw [ZFSet.eq_empty]
    exact fun n hn ↦ (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (ZFSet.mem_inter.mp hn).1
  exact ⟨z, mem_ultras.mpr ⟨hz, hzU, fun X hX ↦
    let ⟨_, _, h⟩ := hl X hX Y₀ hY₀
    L.infinite h⟩, hl⟩

/-! ### The relations -/

/-- The splitting relations of being far in `V` without a free sequence of length `ω₁` in `N`. -/
noncomputable def farRels (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N] :
    ZFSet.{u} :=
  ZFSet.sep (fun R ↦ IsFarOn ZFSet.omega (realsIn V) R ∧
    IsSplittingFarOn ZFSet.omega (realsIn V) R ∧ NoFree N R)
    (powersetIn V (ZFSet.prod (realsIn V) (realsIn V)))

theorem mem_farRels {N : Set ZFSet.{u}} [TransitiveModel N] : R ∈ farRels V N ↔ FarRel V R ∧
    R ⊆ ZFSet.prod (realsIn V) (realsIn V) ∧ IsSplittingFarOn ZFSet.omega (realsIn V) R ∧
      NoFree N R := by
  rw [farRels, ZFSet.mem_sep, mem_powersetIn (prod_mem realsIn_mem realsIn_mem)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3, h4, h5⟩ ↦ ⟨⟨h1, h3⟩, h2, h4, h5⟩,
    fun ⟨h1, h2, h4, h5⟩ ↦ ⟨⟨h1.rel_mem, h2⟩, h1.far, h4, h5⟩⟩

theorem farRels_mem {N : Set ZFSet.{u}} [TransitiveModel N] (h : V ⊆ N) : farRels V N ∈ N := by
  have h1 := aleph1In_mem (M := N)
  have h2 := realsIn_mem (V := N)
  have h3 := h (realsIn_mem (V := V))
  refine sep_mem_of_definable ?_ (h (powersetIn_mem (prod_mem realsIn_mem realsIn_mem)))
  unfold IsFarOn IsSplittingFarOn NoFree IsFreeSequenceOn HasInjectionIn IsInjection
  zfdef

/-- The join is the same in two models with the same sets of natural numbers. -/
theorem joinRel_eq {N : Set ZFSet.{u}} [TransitiveModel N] (hr : realsIn N = realsIn V) :
    joinRel N R R' = joinRel V R R' := by
  have hf : finSubsetsIn N (realsIn N) = finSubsetsIn V (realsIn V) := by
    ext P
    constructor <;> intro hP
    · exact mem_finSubsetsIn_of_finite realsIn_mem
        (finite_of_mem_finSubsetsIn realsIn_mem hP)
        (hr ▸ ((mem_finSubsetsIn realsIn_mem).mp hP).2.1)
    · exact mem_finSubsetsIn_of_finite realsIn_mem
        (finite_of_mem_finSubsetsIn realsIn_mem hP)
        (hr ▸ ((mem_finSubsetsIn realsIn_mem).mp hP).2.1)
  unfold joinRel
  rw [hf, hr]

/-- Any two of the relations are contained in a third. -/
theorem directed_farRels {N : Set ZFSet.{u}} [TransitiveModel N] (h : V ⊆ N)
    (hr : realsIn N = realsIn V) (hCH : CHIn N) (hR : R ∈ farRels V N) (hR' : R' ∈ farRels V N) :
    ∃ S ∈ farRels V N, R ⊆ S ∧ R' ⊆ S := by
  obtain ⟨h1, h2, h3, h4⟩ := mem_farRels.mp hR
  obtain ⟨h1', h2', h3', h4'⟩ := mem_farRels.mp hR'
  have hs := subset_join h2 (.inl fun _ h ↦ h) (R := R) (R' := R')
  refine ⟨_, mem_farRels.mpr ⟨h1.join h1', fun x hx ↦ ?_, fun b hb hi ↦ ?_, ?_⟩, hs,
    subset_join h2' (.inr fun _ h ↦ h)⟩
  · obtain ⟨A, hA, C, hC, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hA, hC⟩
  · obtain ⟨A, hA, C, hC, h5, h6⟩ := h3 b hb hi
    exact ⟨A, hA, C, hC, hs h5, h6⟩
  · exact joinRel_eq hr ▸ noFree_join hCH (h1.mono_model h hr) (h1'.mono_model h hr)
      (h1.far_empty h3) (h1'.far_empty h3') h4 h4'

/-- Each infinite set has an infinite subset which is far from a member of a given ultrafilter. -/
theorem exists_apart_mem (S : FarRel V R) (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R)
    (hz : IsUltra V z) (hq : q ∈ infs V) : ∃ W ∈ z, ∃ a ∈ infs V, a ⊆ q ∧ Far R W a := by
  have hqr := infs_sub hq
  obtain ⟨A, hA, C, hC, hAC, h1, h2⟩ := hs q hqr (mem_infs.mp hq).2.2
  obtain ⟨D, hD, h3, h4⟩ := S.between hA hC hAC
  have hi {A} (hA : A ∈ realsIn V) (h : ∀ m ∈ ZFSet.omega, ∃ n ∈ q, m ∈ n ∧ n ∈ A) :
      q ∩ A ∈ infs V := by
    have h' := inter_reals hqr hA
    refine mem_infs.mpr ⟨(mem_reals.mp h').1, sub_omega h', fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, hnA⟩ := h m hm
    exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, hnA⟩, hmn⟩
  have hl {A : ZFSet.{u}} : q ∩ A ⊆ q := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hr {A : ZFSet.{u}} : q ∩ A ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  rcases hz.ultra D hD with h | h
  · exact ⟨D, h, _, hi hA h1, hl, S.mono_right hD (inter_reals hqr hA) hA hr (S.symm hA hD h3)⟩
  · exact ⟨_, h, _, hi hC h2, hl, S.mono_right (co_mem hD) (inter_reals hqr hC) hC hr h4⟩

/-! ### The extension -/

variable (M : CTM.{u}) {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)

/-- The function `B` is a decreasing base of length `ω₁` of the generic filter which starts with the
set of all natural numbers. -/
structure IsTower (M : CTM.{u}) {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)
    (B : ZFSet.{u}) : Prop where
  /-- The sequence belongs to the extension. -/
  mem : B ∈ (M.extend _ hU).carrier
  /-- The sequence is a function. -/
  func : ZFSet.IsFunc (aleph1In M.carrier) (realsIn M.carrier) B
  /-- The first member is the set of all natural numbers. -/
  zero : apply B ∅ = ZFSet.omega
  /-- The members belong to the filter. -/
  gen : ∀ α ∈ aleph1In M.carrier, apply B α ∈ U
  /-- The sequence decreases. -/
  anti : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, AlmostSubset (apply B α) (apply B β)
  /-- The sequence is a base of the filter. -/
  base : ∀ b ∈ U, ∃ α ∈ aleph1In M.carrier, AlmostSubset (apply B α) b

theorem exists_isTower (hCH : CHIn M.carrier) : ∃ B, IsTower M hU B :=
  let ⟨B, h1, h2, h3, h4, h5, h6⟩ := exists_tower M hU hCH
  ⟨B, h1, h2, h3, h4, h5, h6⟩

variable {M hU}

/-- A countable set of the extension whose members lie in a set of the ground model belongs to the
ground model. -/
theorem mem_ground_of_countable {A Y : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hY : Y ∈ (M.extend _ hU).carrier) (hYA : Y ⊆ A)
    (hc : IsCountableIn (M.extend _ hU).carrier Y) : Y ∈ M.carrier := by
  rcases ZFSet.eq_empty_or_nonempty Y with rfl | ⟨y, hy⟩
  · exact empty_mem _
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hY omega_mem hy hc
  have hef' : ZFSet.IsFunc ZFSet.omega A e := ⟨fun z hz ↦ by
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hYA hx⟩, hef.2⟩
  have hAN : A ∈ (M.extend _ hU).carrier :=
    subset_genericExtension (infPoset M.carrier) hU.one_mem hA
  have heM := countablyClosed_no_new_funs_omega M _ infPoset_isCountablyClosed hU hA e
    ((mem_funsIn omega_mem hAN).mpr ⟨he, hef'⟩)
  convert ran_mem heM
  ext x
  rw [mem_ran]
  refine ⟨fun hx ↦ ?_, fun ⟨n, hn⟩ ↦ (ZFSet.pair_mem_prod.mp (hef.1 hn)).2⟩
  obtain ⟨n, -, h⟩ := hes x hx
  exact ⟨n, h⟩

/-- **All relations of being far at once.** The splitting relations of being far in the ground model
which have no free sequence in the extension, a list of `ω₁` ultrafilters, all nonprincipal
ultrafilters of the ground model and a decreasing base of the generic filter satisfy the hypotheses
under which the joint poset is totally proper. -/
theorem IsTower.tame (hB : IsTower M hU B) (hCH : CHIn M.carrier)
    (L : UltraList M.carrier (aleph1In M.carrier) k)
    (hne : ∃ R, R ∈ farRels M.carrier (M.extend _ hU).carrier) :
    Tame (M.extend _ hU).carrier (farRels M.carrier (M.extend _ hU).carrier) (ultras M.carrier)
      k B := by
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have h1 := aleph1In_infStage M hU
  have hr := reals_infStage M hU
  have hCH' := countablyClosed_preserves_chIn M _ infPoset_isCountablyClosed hU hCH
  have hBi {α} (hα : α ∈ aleph1In M.carrier) : apply B α ∈ infs M.carrier :=
    hU.subset (hB.gen α hα)
  have hUr {b} (hb : b ∈ U) : b ∈ realsIn M.carrier := infs_sub (hU.subset hb)
  have L' := L.mono hsub hr
  rw [← h1] at L'
  have LZ := (ultraList_ultras (V := M.carrier)).mono hsub hr
  have hS : ∀ R ∈ farRels M.carrier (M.extend _ hU).carrier,
      Setting (M.extend _ hU).carrier R k B := fun R hR ↦ by
    obtain ⟨S, -, hs, -⟩ := mem_farRels.mp hR
    exact { S.mono_model hsub hr, L' with
      far_empty := S.far_empty hs
      seq_mem := hB.mem
      seq_func := by rw [h1, hr]; exact hB.func
      seq_zero := hB.zero
      seq_infinite := fun hα ↦ (mem_infs.mp (hBi (h1 ▸ hα))).2
      seq_anti := fun hβ hα ↦ hB.anti _ (h1 ▸ hβ) _ hα }
  have hZ {z} (hz : z ∈ ultras M.carrier) := (mem_ultras.mp hz).2.1
  refine {
    rels_mem := farRels_mem hsub
    rels_nonempty := hne
    setting := hS
    directed := fun R hR R' hR' ↦ directed_farRels hsub hr hCH' hR hR'
    ults_mem := hsub ultras_mem
    ults_nonempty := let ⟨z, hz, _⟩ := exists_mem_ultras (V := M.carrier) omega_mem_infs; ⟨z, hz⟩
    ults_sub := fun z hz ↦ hr ▸ (hZ hz).sub
    ults_inter := fun z hz ↦ (hZ hz).inter
    ults_ultra := fun z hz ↦ hr ▸ (hZ hz).ultra
    no_free := fun R hR ↦ (mem_farRels.mp hR).2.2.2
    exists_limit := fun 𝒩 h𝒩 hc hn δ hδ hY hd ↦ ?_
    exists_bound := fun R hR f hf hfp ↦ ?_
    exists_apart := fun R hR z hz ↦ ?_ }
  · have hδ' : δ ∈ aleph1In M.carrier := h1 ▸ hδ
    have hδM := trans aleph1In_mem hδ'
    have hδc := isCountableIn_of_mem_aleph1In hδ
    refine exists_isLimitOf hCH L (mem_ground_of_countable (powersetIn_mem hδM) h𝒩
      (fun Y hYn ↦ (mem_powersetIn hδM).mpr ⟨mem_ground_of_countable hδM (trans h𝒩 hYn) (hY Y hYn).1
        (isCountableIn_of_subset (trans h𝒩 hYn) (hsub hδM) (hY Y hYn).1 hδc), (hY Y hYn).1⟩) hc)
      hn (fun Y hYn ↦ ⟨(hY Y hYn).1.trans (isOrdinal_aleph1In.isTransitive _ hδ'), (hY Y hYn).2⟩) hd
  · obtain ⟨S, -, -, hF⟩ := mem_farRels.mp hR
    have hF' : NoFree M.carrier R := fun A hA C hC h ↦ by
      refine hF A (hsub hA) C (hsub hC) ?_
      rw [h1, hr]
      exact h.of_model_subset aleph1In_mem
    have hC : CloseOn (M.extend _ hU).carrier R (ultras M.carrier) (ultTab M.carrier) B := by
      intro H hH hHs hHB
      rw [h1] at hHB
      obtain ⟨c, hc, hcH, hcc, b, hb, h⟩ := exists_close_wide M hU S ultraList_ultras ultras_mem hF'
        hH hHs fun b hb ↦ by
          obtain ⟨β, hβ, hs⟩ := hB.base b hb
          obtain ⟨ξ, hξ, h⟩ := hHB β hβ
          exact ⟨ξ, hξ, ultraList_ultras.up h (hUr hb) hs⟩
      obtain ⟨β, hβ, hβb⟩ := hB.base b hb
      rw [h1, hr]
      refine ⟨c, hsub hc, hcH, hcc.in_larger_model hsub, β, hβ, fun a ha hai haB A hA hAc hAa ↦ ?_⟩
      have hab := inter_reals ha (hUr hb)
      refine h (a ∩ b) (mem_infs.mpr ⟨(mem_reals.mp hab).1, hai.mono_almost
        ((AlmostSubset.of_subset fun _ h ↦ h).inter ((AlmostSubset.of_subset haB).trans hβb
          (sub_omega ha)) (sub_omega ha)) fun _ h' ↦ sub_omega ha (ZFSet.mem_inter.mp h').1⟩)
          (fun _ h ↦ (ZFSet.mem_inter.mp h).2) A hA hAc
          (S.mono_right hA hab ha (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hAa)
    obtain ⟨β, hβ, h⟩ := hC.exists_bound (hS R hR) LZ (hsub ultras_mem) hf hfp
    refine ⟨β, hβ, fun z hz hz' ↦ (h z hz (in_ultTab.mpr ⟨hz, hz'⟩)).mono
      fun α W _ hαW ⟨F, hF, h, h'⟩ ↦ ⟨hαW, F, hF, (in_ultTab.mp h).2, h'⟩⟩
  · obtain ⟨S, -, hs, -⟩ := mem_farRels.mp hR
    have hzM := trans ultras_mem hz
    have hRM := S.rel_mem
    have hd : Definable1 M.carrier fun b ↦ ∃ W ∈ z, ZFSet.pair W b ∈ R := by zfdef
    obtain ⟨b, hb, ⟨W, hW, h⟩, -⟩ := hU.meets_definable_denseBelow hU.one_mem hd fun q hq _ ↦ by
        obtain ⟨W, hW, a, ha, haq, h⟩ := exists_apart_mem S hs (hZ hz) hq
        exact ⟨a, ha, infPoset_le.mpr ⟨ha, hq, .of_subset haq⟩, W, hW, h⟩
    obtain ⟨γ, hγ, h'⟩ := hB.base b hb
    exact ⟨W, hW, b, hr.symm ▸ hUr hb, h, γ, h1.symm ▸ hγ, h'⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
