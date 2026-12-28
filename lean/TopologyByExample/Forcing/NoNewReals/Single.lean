/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Complete
public import TopologyByExample.Forcing.NoNewReals.Filter

/-!
# Filters on submodels at a single step

A generic filter on a submodel of a stage `c` of an iteration of the tree poset is extended to the
stage `c + 1`, such that every suitable lower bound extends to a lower bound of the new filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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

/-- The elements of the canonical name for the set of conditions at the coordinate `c`. -/
def IsConds (S : CSIterSpec M κ) (hc : c ∈ κ) (C : ZFSet.{u}) : Prop :=
  ∀ z, z ∈ C ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M (before S hc) (csIterStageQ M S hc) ∧
    z = ZFSet.pair b a

/-- The parameters of the stage before `c` belong to the submodel. -/
theorem Params.base (hS : TreeIter S o) (hK : Params S o θ K) (hc : c ∈ κ) (hcK : c ∈ K) :
    ∃ C, IsConds S hc C ∧ IsName (before S hc).P C ∧
      (∀ G (hG : IsGeneric (before S hc) G),
        val G C = conds (M.extend (before S hc) hG).carrier) ∧ Base (before S hc) C θ K := by
  have h := hK.model
  have hκI := ZFSet.mem_insert κ κ
  obtain ⟨h₁, h₂, h₃⟩ := csIter_reflect_stage S h.mem h.regular hκI hK.pow h.elem hK.P_mem
    hK.le_mem (ZFSet.mem_insert_of_mem κ hc) (S.κ_ord.isTransitive _ hc) hcK
  obtain ⟨C, -, hn, -, -, hCK, hCm, hv⟩ := twoStep_canonical_QP_name M (before S hc)
    (csIterStageQ M S hc) h.mem h.regular h.omega h.elem (csIter_reflect_twoStep S h.mem h.regular
      h.omega hκI hK.pow h.elem hK.P_mem hK.le_mem hc hcK).1
  refine ⟨C, hCm, hn, fun G hG ↦ ?_, h, h₁, h₂, elemSubmodel_empty_mem h.mem h.regular h.omega
    h.elem.2.2 ⟨_, hcK⟩, h₃, hCK, hK.pairs⟩
  rw [hv G hG, hS.eval c hc G hG]
  rfl

section Step

variable (hS : TreeIter S o) (hc : c ∈ κ)

include hS hc

/-- The restriction and the entry of a condition form an element of the canonical name. -/
theorem pair_mem_conds_name (hC : IsConds S hc C) (hp : p ∈ (full S).P) :
    ZFSet.pair (entryAt o c p) (restrict p c) ∈ C := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  obtain ⟨h₁, h₂, h₃⟩ := pad_args hc S.κ_mem
  obtain ⟨hB, hf⟩ := entry (pad_le hS.top h₁ h₂ h₃ hcI hp).mem_left hc
    (mem_dom_pad_self hS.top hc)
  rw [restrict_pad] at hf
  exact (hC _).mpr ⟨_, _, mem_twoStepP.mpr
    ⟨(mem_stage hcI).mpr ⟨restrict_mem_P hcI hp, dom_restrict_subset⟩, hB, hf⟩, rfl⟩

/-- The value of an entry is a condition of the tree poset. -/
theorem val_entry_conds (hp : p ∈ (full S).P) (hG : IsGeneric (before S hc) G)
    (hpG : restrict p c ∈ G) :
    val G (entryAt o c p) ∈ conds (M.extend (before S hc) hG).carrier := by
  have := val_entryAt_mem hS.top hc hp hG hpG
  rwa [hS.eval c hc G hG] at this

/-- The description of an entry by a bounded formula. -/
theorem entry_iff (hp : p ∈ (full S).P) {σ : ZFSet.{u}} :
    entryAt o c p = σ ↔ (ZFSet.pair c σ ∈ p ∨ (c ∉ dom p ∧ σ = apply o c)) :=
  ⟨fun h ↦ h ▸ entryAt_eq hS.top hc hp, entryAt_of hS.top hc hp⟩

/-- The set of values of entries of elements of `D` whose restrictions belong to the generic filter.
It is dense if `D` is dense. -/
private theorem dense_values (hC : IsConds S hc C) (hCn : ∀ G (hG : IsGeneric (before S hc) G),
    val G C = conds (M.extend (before S hc) hG).carrier) (hG : IsGeneric (before S hc) G)
    (hDM : D ∈ M.carrier)
    (hDd : ∀ x ∈ (full S).P, dom x ⊆ insert c c → ∃ d ∈ D, (full S).Le d x)
    (hy : y ∈ conds (M.extend (before S hc) hG).carrier) :
    ∃ t ∈ D, restrict t c ∈ G ∧ CondLe (val G (entryAt o c t)) y := by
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
  have := hS.entry_condLe hc htz hzd hG huG
  rwa [entryAt_of hS.top hc hz (.inl (ZFSet.mem_insert _ _))] at this

omit hS in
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

omit hS hc in
/-- The bounded formula which defines the filter at the next stage. -/
private theorem pureDelta0_next : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ 0) ⊆ ρ 1 ∧
    (∃ s ∈ ρ 2, s = restrict (ρ 0) (ρ 3)) ∧ ∃ σ y, ZFSet.pair σ y ∈ ρ 4 ∧
      (ZFSet.pair (ρ 3) σ ∈ ρ 0 ∨ (ρ 3 ∉ dom (ρ 0) ∧ σ = ρ 5)) ∧
        ∃ π x, ZFSet.pair π x ∈ ρ 4 ∧ π ∈ ρ 6 ∧ CondLe x y :=
  (pureDelta0_dom_subset 0 1).and ((PureDelta0.bex 2 (pureDelta0_isRestrict 0 1 4)).and
    (.bex_pair_mem 4 (((PureDelta0.pair_mem 5 1 2).or ((PureDelta0.mem_dom 5 2).not.and
      (PureDelta0.eq 1 7))).and (.bex_pair_mem 6 ((PureDelta0.mem 1 10).and
        (pureDelta0_condLe 0 2))))))

omit hS hc in
/-- The bounded formula which defines the set of values of a dense set. -/
private theorem pureDelta0_values : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 1,
    (∃ s ∈ ρ 2, s = restrict t (ρ 3)) ∧ ∃ σ y, ZFSet.pair σ y ∈ ρ 4 ∧
      (ZFSet.pair (ρ 3) σ ∈ t ∨ (ρ 3 ∉ dom t ∧ σ = ρ 5)) ∧ y = ρ 0 :=
  .bex 1 ((PureDelta0.bex 3 (pureDelta0_isRestrict 0 1 5)).and
    (.bex_pair_mem 5 (((PureDelta0.pair_mem 6 1 2).or ((PureDelta0.mem_dom 6 2).not.and
      (PureDelta0.eq 1 8))).and (PureDelta0.eq 0 3))))

/-- **Single steps.** Extension of filters. -/
theorem exists_filter_succ (hnn : NoNew (before S hc)) (hK : Params S o θ K)
    (hN : Params S o θ' N) (hKN : K ∈ N) (hcK : c ∈ K)
    (hU : powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ N) (hgM : g ∈ M.carrier) (hg : Filt S K c g)
    (hp : p ∈ (full S).P) (hpK : p ∈ K) (hpc : dom p ⊆ insert c c) (hpg : restrict p c ∈ g)
    (hq₀ : ∃ q ∈ (full S).P, dom q ⊆ c ∧ LB S q g ∧ GenAt S c N q) :
    ∃ g' ∈ M.carrier, Filt S K (insert c c) g' ∧ p ∈ g' ∧ ∀ q ∈ (full S).P, dom q ⊆ c →
      LB S q g → GenAt S c N q → ∃ r ∈ (full S).P, dom r ⊆ insert c c ∧ restrict r c = q ∧
        LB S r g' := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hsI := succ_stage hc S
  have hcM := TransitiveModel.trans S.κ_mem hc
  have hKm := hK.model
  have hKc := hKm.elem.2.1
  have hocK := elemSubmodel_apply_mem hKm.mem hKm.regular hKm.elem.2.2 hK.top hcK
    hS.top.func (hS.top.dom_subset hc)
  obtain ⟨C, hC, hCn, hCv, hKb⟩ := hK.base hS hc hcK
  obtain ⟨C', hC', -, -, hNb⟩ := hN.base hS hc (hN.model.countable_subset hKN hKc hcK)
  obtain rfl : C' = C := ZFSet.ext fun z ↦ (hC' z).trans (hC z).symm
  set P := before S hc with hPd
  set Q := csIterStageQ M S hc with hQd
  have hset : Setting P C' := ⟨hCn, hCv, fun G hG ↦ aleph1_stage hS.proper hcI hG, hnn⟩
  have hm {D} (hD : D ⊆ P.P) (x) (hx : x ∈ D) := (mem_stage hcI).mp (hD hx)
  have hgm : MeetsDense P K g := fun D hD hDs hDd ↦ hg.meets D hD (hm hDs) fun x hx hxc ↦ by
    obtain ⟨d, hd, hdx⟩ := hDd x ((mem_stage hcI).mpr ⟨hx, hxc⟩)
    exact ⟨d, hd, (le_stage hcI (hm hDs d hd).2 hxc).mp hdx⟩
  obtain ⟨q₀, hq₀, hq₀c, hq₀l, hq₀N⟩ := hq₀
  obtain ⟨G₀, hG₀, hqG₀⟩ := exists_generic M P ((mem_stage hcI).mpr ⟨hq₀, hq₀c⟩)
  have hs₀ := suits_of hc hg hG₀ hqG₀ hq₀ hq₀c hq₀l hq₀N
  have hnm {t} (ht : t ∈ (full S).P) (htK : t ∈ K) : entryAt o c t ∈ names P K :=
    mem_names.mpr ⟨entryAt_mem hS.top hc hKm hK.top hcK ht htK,
      Q.B_names _ (entryAt_B hS.top hc ht)⟩
  obtain ⟨W, hW, hWK, hσW, hWc, hWd, hWl⟩ := exists_common hset hKb hNb hKN hU hgm hs₀
    (hnm hp hpK) (val_entry_conds hS hc hp hG₀ (hs₀.sub _ hpg))
  have : TransitiveModel (M.extend P hG₀).carrier := (M.extend P hG₀).model
  have hMV {z} (hz : z ∈ M.carrier) : z ∈ (M.extend P hG₀).carrier :=
    subset_genericExtension P hG₀.one_mem hz
  -- the values of the names in the submodel
  have hnV : names P K ∈ N := names_mem hNb hKN
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hNb.one_mem hnV
    fun x hx ↦ (mem_names.mp hx).2
  let g' := ZFSet.sep (fun t ↦ dom t ⊆ insert c c ∧ restrict t c ∈ g ∧
    ∃ π ∈ W, CondLe (val G₀ π) (val G₀ (entryAt o c t))) (K ∩ (full S).P)
  have hKP {t} : t ∈ K ∩ (full S).P ↔ t ∈ K ∧ t ∈ (full S).P := ZFSet.mem_inter
  have hKPM := inter_mem hKm.elem.1 (full S).P_mem
  have hgm' {t} : t ∈ g' ↔ (t ∈ K ∧ t ∈ (full S).P) ∧ dom t ⊆ insert c c ∧ restrict t c ∈ g ∧
      ∃ π ∈ W, CondLe (val G₀ π) (val G₀ (entryAt o c t)) := by
    rw [ZFSet.mem_sep, hKP]
  have hrefl {x} (hx : x ∈ conds (M.extend P hG₀).carrier) : CondLe x x :=
    (le_iff.mp (ForcingPoset.Le.refl (poset := treePoset (M.extend P hG₀).carrier) hx)).2.2
  have hg'V : g' ∈ (M.extend P hG₀).carrier := by
    have h := sep_mem_of_definable (pureDelta0_next.toDefinable1
      (M := (M.extend P hG₀).carrier) [insert c c, g, c, val G₀ E, apply o c, W] (by
        simpa [hMV (insert_mem hcM hcM), hMV hgM, hMV hcM, hMV (hKm.trans hocK), hMV hW] using
          ⟨E, hN.model.trans hE, hEn, rfl⟩)) (hMV hKPM)
    convert h using 1
    ext t
    rw [hgm', ZFSet.mem_sep, hKP]
    refine and_congr_right fun ⟨htK, ht⟩ ↦ and_congr_right fun _ ↦ and_congr ?_ ?_
    · exact ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨_, h, h'⟩ ↦ h' ▸ h⟩
    · constructor
      · rintro ⟨π, hπ, h⟩
        exact ⟨_, _, (hEv G₀ hG₀ _).mpr ⟨_, hnm ht htK, rfl⟩, entryAt_eq hS.top hc ht, π, _,
          (hEv G₀ hG₀ _).mpr ⟨π, hWK hπ, rfl⟩, hπ, h⟩
      · rintro ⟨σ, y, h, hσ, π, x, h', hπ, hle⟩
        obtain ⟨σ', -, h⟩ := (hEv G₀ hG₀ _).mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        obtain ⟨π', -, h'⟩ := (hEv G₀ hG₀ _).mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
        rw [← entryAt_of hS.top hc ht hσ] at hle
        exact ⟨π, hπ, hle⟩
  have hg'M : g' ∈ M.carrier := by
    refine hnn G₀ hG₀ _ hKPM g' hg'V ZFSet.sep_subset ?_
    refine isCountableIn_of_subset hg'V (hMV hKm.elem.1) (fun t ht ↦ (hgm'.mp ht).1.1) ?_
    obtain ⟨f, hf, h⟩ := hKc
    exact ⟨f, hMV hf, h⟩
  refine ⟨g', hg'M, ⟨fun t ht ↦ ?_, fun t ht t' ht' htc' hle ↦ ?_, fun D hD hDs hDd ↦ ?_⟩,
    hgm'.mpr ⟨⟨hpK, hp⟩, hpc, hpg, _, hσW, ?_⟩, fun q hq hqc hql hqN ↦ ?_⟩
  · obtain ⟨⟨h₁, h₂⟩, h₃, -⟩ := hgm'.mp ht
    exact ⟨h₁, h₂, h₃⟩
  · obtain ⟨⟨h₁, h₂⟩, h₃, h₄, π, hπ, h₅⟩ := hgm'.mp ht
    exact hgm'.mpr ⟨⟨ht', hle.mem_right⟩, htc', hg.up _ h₄ _ (hKm.restrict_mem ht' hcK)
      dom_restrict_subset (restrict_le hcI hle), π, hπ,
        h₅.trans (hS.entry_condLe hc hle htc' hG₀ (hs₀.sub _ h₄))⟩
  · have hKG := hKb.extend hset hG₀ hs₀.first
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
        rw [entryAt_of hS.top hc ht hσ]
        exact ⟨(mem_genericSet hG₀.subset).mp hs, rfl⟩
      · rintro ⟨h, rfl⟩
        exact ⟨⟨_, (mem_genericSet hG₀.subset).mpr h, rfl⟩, _, _, (hEv' G₀ hG₀ _).mpr
          ⟨_, mem_dom.mpr ⟨_, pair_mem_conds_name hS hc hC ht⟩, rfl⟩, entryAt_eq hS.top hc ht, rfl⟩
    have hEK : val G₀ E' ∈ genericSubmodel P K G₀ :=
      (mem_genericSubmodel_iff P hG₀.one_mem).mpr ⟨E', hE', hEn', rfl⟩
    have hDK : ZFSet.sep (fun y ↦ ∃ t ∈ D, R t y) (conds (M.extend P hG₀).carrier) ∈
        genericSubmodel P K G₀ := hKG.sep (hKb.conds_mem hset hG₀) pureDelta0_values
      [D, genericSet P G₀, c, val G₀ E', apply o c] (by
        simp [hKs hD, hgG, hKs hcK, hEK, hKs hocK])
        fun _ _ ↦ Iff.rfl
    obtain ⟨x, hx, hxD⟩ := hWd _ hDK ZFSet.sep_subset fun y hy ↦ by
      obtain ⟨t, ht, htG, hle⟩ := dense_values hS hc hC hCv hG₀ (hKm.trans hD) hDd hy
      have htP := (hDs t ht).1
      have hv := val_entry_conds hS hc htP hG₀ htG
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hv, t, ht, (hRi htP).mpr ⟨htG, rfl⟩⟩, le_iff.mpr ⟨hv, hy, hle⟩⟩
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
      CondLe (ρ 0) x) (.ball_pair_mem 1 (pureDelta0_condLe 2 0)) [Y] (by simpa using hK₁.trans hY)
        (by simpa using hYn) hqP fun G hG hqG ↦ by
          obtain ⟨ρ, hρ, hρl⟩ := hWl G (suits_of hc hg hG hqG hq hqc hql hqN)
          refine ⟨ρ, by rwa [hS.eval c hc G hG], fun π x h ↦ ?_⟩
          obtain ⟨π', hπ, h⟩ := (hYv G hG _).mp h
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact hρl π hπ
    obtain ⟨hr, hrr, hra⟩ := csIter_succ_insert S hc hsI (mem_twoStepP.mpr ⟨hqP, hσ, hσf⟩)
    obtain ⟨hr, hrd⟩ := (mem_stage hsI).mp hr
    refine ⟨_, hr, hrd, hrr, fun t ht ↦ ?_⟩
    obtain ⟨⟨htK, ht⟩, htc, htg, x, hx, hle⟩ := hgm'.mp ht
    obtain ⟨hz, hzr, hzt, -⟩ := splice_spec hcI ht hqc (hql _ htg)
    have hzd : dom (splice q c t) ⊆ insert c c := fun y hy ↦ by
      rcases mem_dom_splice.mp hy with h | h
      exacts [ZFSet.mem_insert_of_mem _ (hqc h), htc h.1]
    have hze : entryAt o c (splice q c t) = entryAt o c t := by
      refine entryAt_of hS.top hc hz ((entryAt_eq hS.top hc ht).imp (fun h ↦ ?_) fun h ↦
        ⟨fun h' ↦ ?_, h.2⟩)
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨h, _, _, rfl, ZFSet.mem_irrefl _⟩))
      · rcases mem_dom_splice.mp h' with h' | h'
        exacts [ZFSet.mem_irrefl _ (hqc h'), h.1 h'.1]
    have hσM := TransitiveModel.trans Q.B_mem hσ
    have heB := entryAt_B hS.top hc ht
    have hins := insert_le hS.top hc hz hzd hσ (by rwa [hzr]) (by
      rw [hzr, hze]
      refine (forcesMem_iff_forall_generic M P hqP (opairName_mem (empty_mem _) hσM
        (TransitiveModel.trans Q.B_mem heB)) Q.Q_le_mem (isName_opairName P.one_mem_P
          (Q.B_names _ hσ) (Q.B_names _ heB)) Q.Q_le_name).mpr fun G hG hqG ↦ ?_
      have hs := suits_of hc hg hG hqG hq hqc hql hqN
      have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
      rw [val_opairName (show ∅ ∈ G from hG.one_mem), ← Q.eval_le hG, hS.eval c hc G hG]
      refine le_iff.mpr ⟨?_, val_entry_conds hS hc ht hG (hs.sub _ htg), ?_⟩
      · have := (truth_mem hG hσM Q.Q_P_mem (Q.B_names _ hσ) Q.Q_P_name).mpr ⟨_, hqG, hσf⟩
        rwa [← Q.eval_P hG, hS.eval c hc G hG] at this
      · refine (hσR G hG hqG x _ ((hYv G hG _).mpr ⟨x, hx, rfl⟩)).trans ?_
        exact (hKb.transfer hG₀ hG (hs₀.agree hs hgm) (pureDelta0_condLe 0 1)
          [x, entryAt o c t] (by simp [hWK hx, hnm ht htK])).mp hle)
    rw [hzr] at hins
    exact hins.trans hzt

end Step

end TopologyByExample.Forcing.NoNewReals
