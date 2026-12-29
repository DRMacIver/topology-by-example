/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Widen

/-!
# Filters on submodels at a single step

At a stage `c` with common names, extend a generic filter on a submodel to stage `c + 1` so that
every suitable lower bound extends to a lower bound of the new filter.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ θ' C D N K W a b c g o p q r s t v w x y : ZFSet.{u}} {G G₀ : Set ZFSet.{u}}

/-- A submodel with the parameters of the iteration. -/
structure Params (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) : Prop where
  model : Model M.carrier θ K
  P_mem : (full S).P ∈ K
  le_mem : (full S).le ∈ K
  pow : powersetIn M.carrier (full S).P ∈ heredCardLtIn M.carrier θ
  top : o ∈ K
  pairs : binPairs M.carrier ∈ K

/-- The local fusion hypothesis at a successor stage. Extend the filter first.
The same extension must work for every suitable lower bound of the old filter. -/
@[expose] def ExtendsFilters (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) {c : ZFSet.{u}} (hc : c ∈ κ) :
    Prop :=
  ∀ {θ' N g p}, NoNew (before S hc) → Params S o θ K → Params S o θ' N → K ∈ N → c ∈ K →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ N → g ∈ M.carrier → Filt S K c g →
    p ∈ (full S).P → p ∈ K → dom p ⊆ insert c c → restrict p c ∈ g →
    (∃ q ∈ (full S).P, dom q ⊆ c ∧ LB S q g ∧ GenAt S c N q) →
    ∃ g' ∈ M.carrier, Filt S K (insert c c) g' ∧ p ∈ g' ∧ ∀ q ∈ (full S).P, dom q ⊆ c →
      LB S q g → GenAt S c N q → ∃ r ∈ (full S).P, dom r ⊆ insert c c ∧ restrict r c = q ∧
        LB S r g'

/-- Uniform extension using two auxiliary models related by `R`. The same
model can serve twice when the one-model criterion applies. -/
@[expose] def ExtendsFiltersWith (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) {c : ZFSet.{u}}
    (hc : c ∈ κ) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ {θ' N J g p}, NoNew (before S hc) → Params S o θ K → Params S o θ' N → Params S o θ' J →
    K ∈ N → K ∈ J → R N J → c ∈ K →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ N → g ∈ M.carrier → Filt S K c g →
    p ∈ (full S).P → p ∈ K → dom p ⊆ insert c c → restrict p c ∈ g →
    (∃ q ∈ (full S).P, dom q ⊆ c ∧ LB S q g ∧ GenAt S c N q ∧ GenAt S c J q) →
    ∃ g' ∈ M.carrier, Filt S K (insert c c) g' ∧ p ∈ g' ∧ ∀ q ∈ (full S).P, dom q ⊆ c →
      LB S q g → GenAt S c N q → GenAt S c J q →
        ∃ r ∈ (full S).P, dom r ⊆ insert c c ∧ restrict r c = q ∧ LB S r g'

/-- Uniform extension with both filters required to belong to a specified set. -/
@[expose] def ExtendsFiltersKeeping (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) {c : ZFSet.{u}}
    (hc : c ∈ κ) (R : ZFSet.{u} → ZFSet.{u} → Prop) (T : ZFSet.{u}) : Prop :=
  ∀ {θ' N J g p}, NoNew (before S hc) → Params S o θ K → Params S o θ' N → Params S o θ' J →
    K ∈ N → K ∈ J → R N J → c ∈ K →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ N → g ∈ M.carrier → Filt S K c g → g ∈ T →
    p ∈ (full S).P → p ∈ K → dom p ⊆ insert c c → restrict p c ∈ g →
    (∃ q ∈ (full S).P, dom q ⊆ c ∧ LB S q g ∧ GenAt S c N q ∧ GenAt S c J q) →
    ∃ g' ∈ M.carrier, g' ∈ T ∧ Filt S K (insert c c) g' ∧ p ∈ g' ∧ ∀ q ∈ (full S).P, dom q ⊆ c →
      LB S q g → GenAt S c N q → GenAt S c J q →
        ∃ r ∈ (full S).P, dom r ⊆ insert c c ∧ restrict r c = q ∧ LB S r g'

/-- At a fixed model, ask for a family of common names satisfying an additional condition
in the first generic extension. -/
@[expose] def CommonNamesKeeping (P : ForcingPoset M.carrier)
    (Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (K T : ZFSet.{u})
    (Y : ∀ G, IsGeneric P G → ZFSet.{u} → Prop) : Prop :=
  ∀ {C L θ θ' N J g G₀ σ}, g ∈ T → NoNew P → IsName P.P C → (∀ G hG, val G C = (Q G hG).P) →
    L ∈ names P K → (∀ G hG, val G L = (Q G hG).le) →
    Base P C θ K → Base P C θ' N → Base P C θ' J → K ∈ N → K ∈ J → R N J →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier
      (ZFSet.prod K (binPairs M.carrier)))) ∈ N → MeetsDense P K g →
    ∀ h₀ : Suits P K N g G₀, GenFor P J G₀ → σ ∈ names P K → val G₀ σ ∈ (Q G₀ h₀.generic).P →
      ∃ W ∈ M.carrier, W ⊆ names P K ∧ σ ∈ W ∧ Y G₀ h₀.generic W ∧
        (∀ x ∈ W, val G₀ x ∈ (Q G₀ h₀.generic).P) ∧
        (∀ D ∈ genericSubmodel P K G₀, D ⊆ (Q G₀ h₀.generic).P →
          (Q G₀ h₀.generic).IsDense D → ∃ x ∈ W, val G₀ x ∈ D) ∧
        ∀ G (hG : Suits P K N g G), GenFor P J G → ∃ ρ ∈ (Q G hG.generic).P,
          ∀ x ∈ W, (Q G hG.generic).Le ρ (val G x)

/-- The elements of the canonical name for the set of conditions at the coordinate `c`. -/
def IsConds (S : CSIterSpec M κ) (hc : c ∈ κ) (C : ZFSet.{u}) : Prop :=
  ∀ z, z ∈ C ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M (before S hc) (csIterStageQ M S hc) ∧
    z = ZFSet.pair b a

/-- The way the values of the new names determine the extended filter. -/
@[expose] def Transfers (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) {c : ZFSet.{u}}
    (hc : c ∈ κ) (T : ZFSet.{u})
    (Y : ∀ G, IsGeneric (before S hc) G → ZFSet.{u} → Prop) : Prop :=
  ∀ {θ' C N g G₀ W g'}, Params S o θ K → c ∈ K → IsConds S hc C →
    IsName (before S hc).P C →
    (∀ G (hG : IsGeneric (before S hc) G), val G C = ((csIterStageQ M S hc).eval hG).P) →
    Base (before S hc) C θ K →
    Base (before S hc) C θ' N → K ∈ N → g ∈ M.carrier → Filt S K c g → g ∈ T →
    MeetsDense (before S hc) K g → ∀ h₀ : Suits (before S hc) K N g G₀,
    W ∈ M.carrier → W ⊆ names (before S hc) K → Y G₀ h₀.generic W → g' ∈ M.carrier →
    (∀ t, t ∈ g' ↔ (t ∈ K ∧ t ∈ (full S).P) ∧ dom t ⊆ insert c c ∧ restrict t c ∈ g ∧
      ∃ π ∈ W, ((csIterStageQ M S hc).eval h₀.generic).Le (val G₀ π) (val G₀ (entryAt o c t))) →
    g' ∈ T

/-- The parameters of the stage before `c` belong to the submodel. -/
theorem Params.base (hK : Params S o θ K) (hc : c ∈ κ) (hcK : c ∈ K) :
    ∃ C, IsConds S hc C ∧ IsName (before S hc).P C ∧
      (∀ G (hG : IsGeneric (before S hc) G),
        val G C = ((csIterStageQ M S hc).eval hG).P) ∧ Base (before S hc) C θ K := by
  have h := hK.model
  have hκI := ZFSet.mem_insert κ κ
  obtain ⟨h₁, h₂, h₃⟩ := csIter_reflect_stage S h.mem h.regular hκI hK.pow h.elem hK.P_mem
    hK.le_mem (ZFSet.mem_insert_of_mem κ hc) (S.κ_ord.isTransitive _ hc) hcK
  obtain ⟨C, -, hn, -, -, hCK, hCm, hv⟩ := twoStep_canonical_QP_name M (before S hc)
    (csIterStageQ M S hc) h.mem h.regular h.omega h.elem (csIter_reflect_twoStep S h.mem h.regular
      h.omega hκI hK.pow h.elem hK.P_mem hK.le_mem hc hcK).1
  refine ⟨C, hCm, hn, fun G hG ↦ ?_, h, h₁, h₂, elemSubmodel_empty_mem h.mem h.regular h.omega
    h.elem.2.2 ⟨_, hcK⟩, h₃, hCK, hK.pairs⟩
  exact hv G hG

section Step

variable (htop : TopName S o) (hc : c ∈ κ)

include htop hc

/-- The restriction and the entry of a condition form an element of the canonical name. -/
theorem pair_mem_conds_name (hC : IsConds S hc C) (hp : p ∈ (full S).P) :
    ZFSet.pair (entryAt o c p) (restrict p c) ∈ C := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  obtain ⟨h₁, h₂, h₃⟩ := pad_args hc S.κ_mem
  obtain ⟨hB, hf⟩ := entry (pad_le htop h₁ h₂ h₃ hcI hp).mem_left hc
    (mem_dom_pad_self htop hc)
  rw [restrict_pad] at hf
  exact (hC _).mpr ⟨_, _, mem_twoStepP.mpr
    ⟨(mem_stage hcI).mpr ⟨restrict_mem_P hcI hp, dom_restrict_subset⟩, hB, hf⟩, rfl⟩

/-- The set of values of entries of elements of `D` whose restrictions belong to the generic filter.
It is dense if `D` is dense. -/
private theorem dense_values (hC : IsConds S hc C) (hCn : ∀ G (hG : IsGeneric (before S hc) G),
    val G C = ((csIterStageQ M S hc).eval hG).P) (hG : IsGeneric (before S hc) G)
    (hDM : D ∈ M.carrier)
    (hDd : ∀ x ∈ (full S).P, dom x ⊆ insert c c → ∃ d ∈ D, (full S).Le d x)
    (hy : y ∈ ((csIterStageQ M S hc).eval hG).P) :
    ∃ t ∈ D, restrict t c ∈ G ∧
      ((csIterStageQ M S hc).eval hG).Le (val G (entryAt o c t)) y := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hsI := succ_stage hc S
  rw [← hCn G hG] at hy
  obtain ⟨σ, r, hr, hrG, rfl⟩ := mem_val.mp hy
  obtain ⟨a, b, hab, he⟩ := (hC _).mp hr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hrP, hσB, hσf⟩ := mem_twoStepP.mp hab
  let F := ZFSet.sep (fun u ↦ ∃ t ∈ D, u = restrict t c ∧
    ZFSet.pair t (insert (ZFSet.pair c σ) r) ∈ (full S).le) (before S hc).P
  obtain ⟨hzP, hzr, hza⟩ := csIter_succ_insert S hc hsI hab
  obtain ⟨hz, hzd⟩ := (mem_stage hsI).mp hzP
  have hF : F ∈ M.carrier := by
    have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 1, ρ 0 = restrict t (ρ 2) ∧
        ZFSet.pair t (ρ 3) ∈ ρ 4 :=
      .bex 1 ((pureDelta0_isRestrict 1 0 3).and (PureDelta0.pair_mem 0 4 5))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier)
      [D, c, insert (ZFSet.pair c σ) r, (full S).le] (by
        simp [hDM, (spec_of hz).1, (full S).le_mem, TransitiveModel.trans S.κ_mem hc])).of_iff
          fun _ _ ↦ Iff.rfl) (before S hc).P_mem
  obtain ⟨u, huG, huF, -⟩ := hG.meets_denseBelow hrG hF fun u hu hur ↦ by
    obtain ⟨huP, hud⟩ := (mem_stage hcI).mp hu
    have hrd := ((mem_stage hcI).mp hrP).2
    have hur' := (le_stage hcI hud hrd).mp hur
    obtain ⟨hv, hvr, hvz, hvu⟩ := splice_spec hcI hz hud (by rwa [hzr])
    obtain ⟨t, htD, htv⟩ := hDd _ hv fun x hx ↦ by
      rcases mem_dom_splice.mp hx with h | h
      exacts [ZFSet.mem_insert_of_mem _ (hud h), hzd h.1]
    have hte := restrict_le_of_dom hcI (htv.trans hvu) hud
    exact ⟨restrict t c, ZFSet.mem_sep.mpr ⟨(mem_stage hcI).mpr ⟨hte.mem_left,
      dom_restrict_subset⟩, t, htD, rfl, htv.trans hvz⟩, (le_stage hcI dom_restrict_subset hud).mpr
        hte⟩
  obtain ⟨-, t, htD, rfl, htz⟩ := ZFSet.mem_sep.mp huF
  refine ⟨t, htD, huG, ?_⟩
  have := val_entryAt_le htop hc htz hzd hG huG
  rwa [entryAt_of htop hc hz (.inl (ZFSet.mem_insert _ _))] at this

omit htop in
/-- Suitable conditions give suitable generic filters. -/
private theorem suits_of (hg : Filt S K c g) (hG : IsGeneric (before S hc) G) (hqG : q ∈ G)
    (hq : q ∈ (full S).P) (hqc : dom q ⊆ c) (hl : LB S q g) (hqN : GenAt S c N q) :
    Suits (before S hc) K N g G := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  refine ⟨hG, fun u hu ↦ ?_, ⟨q, hqG, (genAt_iff hcI).mp (hg.genAt hq hqc hl)⟩,
    ⟨q, hqG, (genAt_iff hcI).mp hqN⟩⟩
  have hud := (hg.sub u hu).2.2
  have hle := (le_stage hcI hqc hud).mpr (hl u hu)
  exact hG.upward hqG hle.mem_right hle

omit htop hc in
/-- The bounded formula which defines the filter at the next stage. -/
private theorem pureDelta0_next :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ 0) ⊆ ρ 1 ∧
    (∃ s ∈ ρ 2, s = restrict (ρ 0) (ρ 3)) ∧ ∃ σ y, ZFSet.pair σ y ∈ ρ 4 ∧
      (ZFSet.pair (ρ 3) σ ∈ ρ 0 ∨ (ρ 3 ∉ dom (ρ 0) ∧ σ = ρ 5)) ∧
        ∃ π x, ZFSet.pair π x ∈ ρ 4 ∧ π ∈ ρ 6 ∧ ZFSet.pair x y ∈ ρ 7 :=
  (pureDelta0_dom_subset 0 1).and ((PureDelta0.bex 2 (pureDelta0_isRestrict 0 1 4)).and
    (.bex_pair_mem 4 (((PureDelta0.pair_mem 5 1 2).or ((PureDelta0.mem_dom 5 2).not.and
      (PureDelta0.eq 1 7))).and (.bex_pair_mem 6 ((PureDelta0.mem 1 10).and
        (PureDelta0.pair_mem 0 2 11))))))

omit htop hc in
/-- The bounded formula which defines the set of values of a dense set. -/
private theorem pureDelta0_values : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 1,
    (∃ s ∈ ρ 2, s = restrict t (ρ 3)) ∧ ∃ σ y, ZFSet.pair σ y ∈ ρ 4 ∧
      (ZFSet.pair (ρ 3) σ ∈ t ∨ (ρ 3 ∉ dom t ∧ σ = ρ 5)) ∧ y = ρ 0 :=
  .bex 1 ((PureDelta0.bex 3 (pureDelta0_isRestrict 0 1 5)).and
    (.bex_pair_mem 5 (((PureDelta0.pair_mem 6 1 2).or ((PureDelta0.mem_dom 6 2).not.and
      (PureDelta0.eq 1 8))).and (PureDelta0.eq 0 3))))

/-- The common names construction with an invariant on the successive filters. -/
theorem extendsFiltersKeeping {R : ZFSet.{u} → ZFSet.{u} → Prop} (hproper : CSIterAllProper M S)
    {T : ZFSet.{u}} {Y : ∀ G, IsGeneric (before S hc) G → ZFSet.{u} → Prop}
    (hcom : o ∈ K → c ∈ K → CommonNamesKeeping (before S hc)
      (fun _ hG ↦ (csIterStageQ M S hc).eval hG) R K T Y)
    (htr : Transfers S o θ K hc T Y) :
    ExtendsFiltersKeeping S o θ K hc R T := by
  intro θ' N J g p hnn hK hN hJ hKN hKJ hR hcK hU hgM hg hgT hp hpK hpc hpg hq₀
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hsI := succ_stage hc S
  have hcM := TransitiveModel.trans S.κ_mem hc
  have hKm := hK.model
  have hKc := hKm.elem.2.1
  have hocK := elemSubmodel_apply_mem hKm.mem hKm.regular hKm.elem.2.2 hK.top hcK
    htop.func (htop.dom_subset hc)
  obtain ⟨C, hC, hCn, hCv, hKb⟩ := hK.base hc hcK
  obtain ⟨C', hC', -, -, hNb⟩ := hN.base hc (hN.model.countable_subset hKN hKc hcK)
  obtain rfl : C' = C := ZFSet.ext fun z ↦ (hC' z).trans (hC z).symm
  obtain ⟨C'', hC'', -, -, hJb⟩ := hJ.base hc (hJ.model.countable_subset hKJ hKc hcK)
  obtain rfl : C'' = C' := ZFSet.ext fun z ↦ (hC'' z).trans (hC' z).symm
  set P := before S hc with hPd
  set Q := csIterStageQ M S hc with hQd
  obtain ⟨L, -, -, hLn, hLK, hLv⟩ := twoStep_canonical_Qle_name M P Q hKm.mem hKm.regular
    hKm.omega hKm.elem (csIter_reflect_twoStep S hKm.mem hKm.regular hKm.omega
      (ZFSet.mem_insert κ κ) hK.pow hKm.elem hK.P_mem hK.le_mem hc hcK).2.1
        hKb.one_mem P.one_mem_P P.le_one hC hCv
  have hL : L ∈ names P K := mem_names.mpr ⟨hLK, hLn⟩
  have hm {D} (hD : D ⊆ P.P) (x) (hx : x ∈ D) := (mem_stage hcI).mp (hD hx)
  have hgm : MeetsDense P K g := fun D hD hDs hDd ↦ hg.meets D hD (hm hDs) fun x hx hxc ↦ by
    obtain ⟨d, hd, hdx⟩ := hDd x ((mem_stage hcI).mpr ⟨hx, hxc⟩)
    exact ⟨d, hd, (le_stage hcI (hm hDs d hd).2 hxc).mp hdx⟩
  obtain ⟨q₀, hq₀, hq₀c, hq₀l, hq₀N, hq₀J⟩ := hq₀
  obtain ⟨G₀, hG₀, hqG₀⟩ := exists_generic M P ((mem_stage hcI).mpr ⟨hq₀, hq₀c⟩)
  have hs₀ := suits_of hc hg hG₀ hqG₀ hq₀ hq₀c hq₀l hq₀N
  have hnm {t} (ht : t ∈ (full S).P) (htK : t ∈ K) : entryAt o c t ∈ names P K :=
    mem_names.mpr ⟨entryAt_mem htop hc hKm hK.top hcK ht htK,
      Q.B_names _ (entryAt_B htop hc ht)⟩
  obtain ⟨W, hW, hWK, hσW, hYW, hWc, hWd, hWl⟩ := hcom hK.top hcK hgT hnn hCn hCv
    hL hLv
    hKb hNb hJb hKN hKJ hR hU hgm hs₀ ⟨q₀, hqG₀, (genAt_iff hcI).mp hq₀J⟩
      (hnm hp hpK) (val_entryAt_mem htop hc hp hG₀ (hs₀.sub _ hpg))
  change W ⊆ names P K at hWK
  have : TransitiveModel (M.extend P hG₀).carrier := (M.extend P hG₀).model
  have hMV {z} (hz : z ∈ M.carrier) : z ∈ (M.extend P hG₀).carrier :=
    subset_genericExtension P hG₀.one_mem hz
  -- the values of the names in the submodel
  have hnV : names P K ∈ N := names_mem hNb hKN
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hNb.one_mem hnV
    fun x hx ↦ (mem_names.mp hx).2
  let g' := ZFSet.sep (fun t ↦ dom t ⊆ insert c c ∧ restrict t c ∈ g ∧
    ∃ π ∈ W, (Q.eval hG₀).Le (val G₀ π) (val G₀ (entryAt o c t))) (K ∩ (full S).P)
  have hKP {t} : t ∈ K ∩ (full S).P ↔ t ∈ K ∧ t ∈ (full S).P := ZFSet.mem_inter
  have hKPM := inter_mem hKm.elem.1 (full S).P_mem
  have hgm' {t} : t ∈ g' ↔ (t ∈ K ∧ t ∈ (full S).P) ∧ dom t ⊆ insert c c ∧ restrict t c ∈ g ∧
      ∃ π ∈ W, (Q.eval hG₀).Le (val G₀ π) (val G₀ (entryAt o c t)) := by
    rw [ZFSet.mem_sep, hKP]
  have hrefl {x} (hx : x ∈ (Q.eval hG₀).P) : (Q.eval hG₀).Le x x := .refl hx
  have hg'V : g' ∈ (M.extend P hG₀).carrier := by
    have hQV : (Q.eval hG₀).le ∈ (M.extend P hG₀).carrier := (Q.eval hG₀).le_mem
    have h := sep_mem_of_definable (pureDelta0_next.toDefinable1 (M := (M.extend P hG₀).carrier)
      [insert c c, g, c, val G₀ E, apply o c, W, (Q.eval hG₀).le] (by
        simpa [hMV (insert_mem hcM hcM), hMV hgM, hMV hcM, hMV (hKm.trans hocK), hMV hW,
          hQV] using ⟨E, hN.model.trans hE, hEn, rfl⟩)) (hMV hKPM)
    convert h using 1
    ext t
    rw [hgm', ZFSet.mem_sep, hKP]
    refine and_congr_right fun ⟨htK, ht⟩ ↦ and_congr_right fun _ ↦ and_congr ?_ ?_
    · exact ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨_, h, h'⟩ ↦ h' ▸ h⟩
    · constructor
      · rintro ⟨π, hπ, h⟩
        exact ⟨_, _, (hEv G₀ hG₀ _).mpr ⟨_, hnm ht htK, rfl⟩, entryAt_eq htop hc ht, π, _,
          (hEv G₀ hG₀ _).mpr ⟨π, hWK hπ, rfl⟩, hπ, h⟩
      · rintro ⟨σ, y, h, hσ, π, x, h', hπ, hle⟩
        obtain ⟨σ', -, h⟩ := (hEv G₀ hG₀ _).mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        obtain ⟨π', -, h'⟩ := (hEv G₀ hG₀ _).mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
        rw [← entryAt_of htop hc ht hσ] at hle
        exact ⟨π, hπ, hle⟩
  have hg'M : g' ∈ M.carrier := by
    refine hnn G₀ hG₀ _ hKPM g' hg'V ZFSet.sep_subset ?_
    refine isCountableIn_of_subset hg'V (hMV hKm.elem.1) (fun t ht ↦ (hgm'.mp ht).1.1) ?_
    obtain ⟨f, hf, h⟩ := hKc
    exact ⟨f, hMV hf, h⟩
  have hg'T := htr hK hcK hC hCn hCv hKb hNb hKN hgM hg hgT hgm hs₀ hW hWK hYW hg'M
    (fun _ ↦ hgm')
  refine ⟨g', hg'M, hg'T, ⟨fun t ht ↦ ?_, fun t ht t' ht' htc' hle ↦ ?_, fun D hD hDs hDd ↦ ?_⟩,
    hgm'.mpr ⟨⟨hpK, hp⟩, hpc, hpg, _, hσW, ?_⟩, fun q hq hqc hql hqN hqJ ↦ ?_⟩
  · obtain ⟨⟨h₁, h₂⟩, h₃, -⟩ := hgm'.mp ht
    exact ⟨h₁, h₂, h₃⟩
  · obtain ⟨⟨h₁, h₂⟩, h₃, h₄, π, hπ, h₅⟩ := hgm'.mp ht
    exact hgm'.mpr ⟨⟨ht', hle.mem_right⟩, htc', hg.up _ h₄ _ (hKm.restrict_mem ht' hcK)
      dom_restrict_subset (restrict_le hcI hle), π, hπ,
        h₅.trans (val_entryAt_le htop hc hle htc' hG₀ (hs₀.sub _ h₄))⟩
  · obtain ⟨q, hq, h⟩ := hs₀.first
    have hKG := model_extend hG₀ (aleph1_stage hproper hcI hG₀) hKb.model
      hKb.P_mem hKb.le_mem hKb.pow h hq
    have hCM : (Q.eval hG₀).P ∈ genericSubmodel P K G₀ :=
      (mem_genericSubmodel_iff P hG₀.one_mem).mpr ⟨C'', hKb.name_mem, hCn, hCv G₀ hG₀⟩
    obtain ⟨E', hE', hEn', hEv'⟩ := exists_evalName hKm hKb.one_mem
      (model_dom_mem hKm hKb.name_mem) fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (hCn.of_pair_mem hy).1
    have hgd := gDot_mem_model hKm hKb.one_mem hKb.P_mem
    have hgG : genericSet P G₀ ∈ genericSubmodel P K G₀ :=
      (mem_genericSubmodel_iff P hG₀.one_mem).mpr ⟨_, hgd, isName_gDot P.one_mem_P,
        val_gDot hG₀.toIsFilter⟩
    have hKs {x} (hx : x ∈ K) := hKb.sub hG₀ hx
    let R (t y : ZFSet.{u}) := (∃ s ∈ genericSet P G₀, s = restrict t c) ∧
      ∃ σ y', ZFSet.pair σ y' ∈ val G₀ E' ∧
        (ZFSet.pair c σ ∈ t ∨ (c ∉ dom t ∧ σ = apply o c)) ∧ y' = y
    have hRi {t y} (ht : t ∈ (full S).P) : R t y ↔ restrict t c ∈ G₀ ∧
        y = val G₀ (entryAt o c t) := by
      constructor
      · rintro ⟨⟨s, hs, rfl⟩, σ, y', h, hσ, rfl⟩
        obtain ⟨σ', -, h⟩ := (hEv' G₀ hG₀ _).mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        rw [entryAt_of htop hc ht hσ]
        exact ⟨(mem_genericSet hG₀.subset).mp hs, rfl⟩
      · rintro ⟨h, rfl⟩
        exact ⟨⟨_, (mem_genericSet hG₀.subset).mpr h, rfl⟩, _, _, (hEv' G₀ hG₀ _).mpr
          ⟨_, mem_dom.mpr ⟨_, pair_mem_conds_name htop hc hC ht⟩, rfl⟩, entryAt_eq htop hc ht, rfl⟩
    have hEK : val G₀ E' ∈ genericSubmodel P K G₀ :=
      (mem_genericSubmodel_iff P hG₀.one_mem).mpr ⟨E', hE', hEn', rfl⟩
    have hDK : ZFSet.sep (fun y ↦ ∃ t ∈ D, R t y) ((Q.eval hG₀).P) ∈
        genericSubmodel P K G₀ := hKG.sep hCM pureDelta0_values
      [D, genericSet P G₀, c, val G₀ E', apply o c] (by
        simp [hKs hD, hgG, hKs hcK, hEK, hKs hocK])
        fun _ _ ↦ Iff.rfl
    obtain ⟨x, hx, hxD⟩ := hWd _ hDK ZFSet.sep_subset fun y hy ↦ by
      obtain ⟨t, ht, htG, hle⟩ := dense_values htop hc hC hCv hG₀ (hKm.trans hD) hDd hy
      have htP := (hDs t ht).1
      have hv := val_entryAt_mem htop hc htP hG₀ htG
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hv, t, ht, (hRi htP).mpr ⟨htG, rfl⟩⟩, hle⟩
    have hxK : val G₀ x ∈ genericSubmodel P K G₀ := (mem_genericSubmodel_iff P hG₀.one_mem).mpr
      ⟨x, (mem_names.mp (hWK hx)).1, (mem_names.mp (hWK hx)).2, rfl⟩
    have hR' : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (∃ s ∈ ρ 1, s = restrict (ρ 0) (ρ 2)) ∧
        ∃ σ y', ZFSet.pair σ y' ∈ ρ 3 ∧ (ZFSet.pair (ρ 2) σ ∈ ρ 0 ∨
          (ρ 2 ∉ dom (ρ 0) ∧ σ = ρ 4)) ∧ y' = ρ 5 :=
      (PureDelta0.bex 1 (pureDelta0_isRestrict 0 1 3)).and (.bex_pair_mem 3
        (((PureDelta0.pair_mem 4 1 2).or ((PureDelta0.mem_dom 4 2).not.and
          (PureDelta0.eq 1 6))).and (PureDelta0.eq 0 7)))
    obtain ⟨t, htK, htD, ht⟩ := hKG.witness (P := fun t ↦ R t (val G₀ x)) (hKs hD) hR'
      [genericSet P G₀, c, val G₀ E', apply o c, val G₀ x] (by
        simp [hgG, hKs hcK, hEK, hKs hocK, hxK])
        (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hxD).2
    obtain ⟨htP, htc⟩ := hDs t htD
    obtain ⟨htG, he⟩ := (hRi htP).mp ht
    have htK := hKb.ground hG₀ hs₀.first htK hD htD
    refine ⟨t, htD, hgm'.mpr ⟨⟨htK, htP⟩, htc, ?_, x, hx, he ▸ hrefl (hWc x hx)⟩⟩
    refine hg.mem_of hKm hK.P_mem hK.le_mem hcK (hKm.restrict_mem htK hcK) dom_restrict_subset
      fun s hs ↦ ?_
    obtain ⟨w, hwG, hws, hwt⟩ := hG₀.directed (hs₀.sub s hs) htG
    have hwc := ((mem_stage hcI).mp (hG₀.subset hwG)).2
    exact ⟨w, hwc, (le_stage hcI hwc (hg.sub s hs).2.2).mp hws,
      (le_stage hcI hwc dom_restrict_subset).mp hwt⟩
  · exact hrefl (hWc _ hσW)
  · obtain ⟨θ₁, K₁, hK₁, hKl⟩ := exists_model_list (V := M.carrier) [P.one, W]
      (by simp [P.one_mem, hW])
    obtain ⟨Y, hY, hYn, hYv⟩ := exists_evalName hK₁ (hKl _ (by simp)) (hKl W (by simp))
      fun x hx ↦ (mem_names.mp (hWK hx)).2
    have hqP : q ∈ P.P := (mem_stage hcI).mpr ⟨hq, hqc⟩
    obtain ⟨σ, hσ, hσf, hσR⟩ := exists_mix_name Q (R := fun ρ ↦ ∀ π x, ZFSet.pair π x ∈ ρ 1 →
      ZFSet.pair (ρ 0) x ∈ ρ 2) (.ball_pair_mem 1 (PureDelta0.pair_mem 2 0 4)) [Y, Q.qLe]
        (by simp [hK₁.trans hY, Q.Q_le_mem]) (by simpa [Q.Q_le_name] using hYn) hqP
        fun G hG hqG ↦ by
          obtain ⟨ρ, hρ, hρl⟩ := hWl G (suits_of hc hg hG hqG hq hqc hql hqN)
            ⟨q, hqG, (genAt_iff hcI).mp hqJ⟩
          refine ⟨ρ, hρ, fun π x h ↦ ?_⟩
          obtain ⟨π', hπ, h⟩ := (hYv G hG _).mp h
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          change ZFSet.pair ρ _ ∈ val G Q.qLe
          rw [← Q.eval_le hG]
          exact hρl π hπ
    obtain ⟨hr, hrr, hra⟩ := csIter_succ_insert S hc hsI (mem_twoStepP.mpr ⟨hqP, hσ, hσf⟩)
    obtain ⟨hr, hrd⟩ := (mem_stage hsI).mp hr
    refine ⟨_, hr, hrd, hrr, fun t ht ↦ ?_⟩
    obtain ⟨⟨htK, ht⟩, htc, htg, x, hx, hle⟩ := hgm'.mp ht
    refine insert_le_of_eval htop hc ht htc hqc (hql _ htg) hσ hσf fun G hG hqG ↦ ?_
    have hs := suits_of hc hg hG hqG hq hqc hql hqN
    have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    have hσx : (Q.eval hG).Le (val G σ) (val G x) := by
      rw [ForcingPoset.Le, Q.eval_le hG]
      exact hσR G hG hqG x _ ((hYv G hG _).mpr ⟨x, hx, rfl⟩)
    refine hσx.trans ?_
    rw [ForcingPoset.Le, ← hLv G hG]
    rw [ForcingPoset.Le, ← hLv G₀ hG₀] at hle
    exact (hKb.transfer hG₀ hG (hs₀.agree hs hgm) (PureDelta0.pair_mem 0 1 2)
      [x, entryAt o c t, L] (by simp [hWK hx, hnm ht htK, hL])).mp hle

/-- Common names at models satisfying `B` give uniform extension at each such model. -/
theorem extendsFiltersAt {R : ZFSet.{u} → ZFSet.{u} → Prop} (hproper : CSIterAllProper M S)
    (B : ZFSet.{u} → Prop) (hB : B K)
    (hcom : CommonNamesWith (before S hc) (fun _ hG ↦ (csIterStageQ M S hc).eval hG) R
      (fun K ↦ B K ∧ o ∈ K ∧ c ∈ K)) :
    ExtendsFiltersWith S o θ K hc R := by
  intro θ' N J g p hnn hK hN hJ hKN hKJ hR hcK hU hgM hg hp hpK hpc hpg hq₀
  let T := powersetIn M.carrier K
  have hgT : g ∈ T := (mem_powersetIn hK.model.elem.1).mpr
    ⟨hgM, fun t ht ↦ (hg.sub t ht).1⟩
  have hcom' : CommonNamesKeeping (before S hc) (fun _ hG ↦ (csIterStageQ M S hc).eval hG)
      R K T (fun _ _ _ ↦ True) := by
    intro C L θ₁ θ₂ N J g G₀ σ _ hnn hCn hCv hL hLv hKb hNb hJb hKN hKJ hR hU hgm hs hJ hσ hv
    obtain ⟨W, hm, hs, hx, hw⟩ := hcom ⟨hB, hK.top, hcK⟩ hnn hCn hCv hL hLv hKb hNb hJb
      hKN hKJ hR hU hgm hs hJ hσ hv
    exact ⟨W, hm, hs, hx, trivial, hw⟩
  have htr : Transfers S o θ K hc T (fun _ _ _ ↦ True) := by
    unfold Transfers
    intros
    rename_i hm hh
    exact (mem_powersetIn hK.model.elem.1).mpr ⟨hm, fun t ht ↦ ((hh t).mp ht).1.1⟩
  obtain ⟨g', hm, -, hf⟩ := extendsFiltersKeeping (Y := fun _ _ _ ↦ True) (T := T)
    (R := R) (K := K) (θ := θ) htop hc hproper (fun _ _ ↦ hcom') htr
    hnn hK hN hJ hKN hKJ hR hcK hU hgM hg hgT hp hpK hpc hpg hq₀
  exact ⟨g', hm, hf⟩

/-- Common names yield a uniform extension of a filter at a successor stage. -/
theorem extendsFiltersOf {R : ZFSet.{u} → ZFSet.{u} → Prop} (hproper : CSIterAllProper M S)
    (hcom : CommonNamesWith (before S hc) (fun _ hG ↦ (csIterStageQ M S hc).eval hG) R
      (fun K ↦ o ∈ K ∧ c ∈ K)) :
    ExtendsFiltersWith S o θ K hc R :=
  extendsFiltersAt htop hc hproper (fun _ ↦ True) trivial fun h ↦ hcom h.2

/-- Common names which need no extra parameters give the same extension. -/
theorem extendsFiltersWith {R : ZFSet.{u} → ZFSet.{u} → Prop} (hproper : CSIterAllProper M S)
    (hcom : CommonNamesWith (before S hc) (fun _ hG ↦ (csIterStageQ M S hc).eval hG) R) :
    ExtendsFiltersWith S o θ K hc R :=
  extendsFiltersOf htop hc hproper fun _ ↦ hcom trivial

end Step

/-- When the two auxiliary models coincide, one model suffices. -/
theorem ExtendsFiltersWith.single {hc : c ∈ κ} (h : ExtendsFiltersWith S o θ K hc Eq) :
    ExtendsFilters S o θ K hc := by
  intro θ' N g p hnn hK hN hKN hcK hU hgM hg hp hpK hpc hpg hq₀
  obtain ⟨q, hq, hd, hl, hn⟩ := hq₀
  obtain ⟨g', hm, hf, hpg', hu⟩ := h hnn hK hN hN hKN hKN rfl hcK hU hgM hg hp hpK hpc hpg
    ⟨q, hq, hd, hl, hn, hn⟩
  exact ⟨g', hm, hf, hpg', fun t ht htc htl htn ↦ hu t ht htc htl htn htn⟩

/-- Common names with absolute comparison use only one auxiliary model. -/
theorem UniformStage.extendsFilters {L : ZFSet.{u} → ZFSet.{u} → Prop}
    (hS : UniformStage S o c L) (hc : c ∈ κ) : ExtendsFilters S o θ K hc :=
  ExtendsFiltersWith.single (extendsFiltersWith hS.top hc hS.proper (hS.commonNamesWith hc Eq))

/-- The branch and promise argument gives uniform extensions at a tree stage. -/
theorem TreeStage.extendsFilters (hS : TreeStage S o c) (hc : c ∈ κ) :
    ExtendsFilters S o θ K hc :=
  hS.uniform.extendsFilters hc

end TopologyByExample.Forcing.NoNewReals
