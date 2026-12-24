/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTree
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepFan
public import TopologyByExample.Forcing.CaptureWideModels.PosExtLimit
public import TopologyByExample.Forcing.CaptureWideModels.FanLiftStep
public import TopologyByExample.Forcing.CaptureFan.Localize
public import TopologyByExample.Forcing.CaptureRank.Frame
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Laver-fan (`L`) preservation of `IndExtState` (Part 1)

Proves the two-step forcing decomposition, trace-property preservation
(`HasPosExt`, `Sections`, `LocalizesIn`), and dense regular-open map
construction across a Laver-fan (`L`) successor step `δ → insert δ δ` of
`RemapStageData.push_fan_remap`:

1. Shared helpers (`def_restrict_eq_fan`, `def_mem_dom_fan`, `pair_le_res_fan`,
   `fan_stem_mono`, `fan_table_rep`, `laverToNicePool`, `val_laverToNicePool`).
2. `pair_fan_extension`: decomposes any generic `G'` of `(S'.iters n).poset`
   into the restricted generic `G` of `(S.iters n).poset` and the Laver-fan
   generic `K` of `((L n).fan.system hGn).poset`, with
   `s.middle[G'] = s.middle[G][K]`.
3. `hasPosExt_fan_step`, `sections_fan_step`, `localizes_fan_step`:
   preserves `HasPosExt`, `CaptureTraces.Sections`, and `LocalizesIn`.
4. `rawFanMap`, `fanProd_roMap_of_table`: builds the dense, monotone,
   compatibility-reflecting map `(S'.iters n).poset → RO(fanProdPoset ...)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureRank CaptureEvents CreatureQSet TagPartition FormulaMeta TreePoset

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Shared helpers for Laver-fan (`L`) steps -/

/-- Definability of `ur = restrict u δ` in any transitive model containing `δ`. -/
theorem def_restrict_eq_fan {W : Set ZFSet.{u}} [TransitiveModel W] {d : ZFSet.{u}}
    (hdW : d ∈ W) : Definable2 W fun ur u ↦ ur = restrict u d := by
  have hd : Definable2 W fun ur u ↦ ∀ z ∈ W,
      z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ d, ∃ y ∈ W, z = ZFSet.pair l y := by zfdef_auto
  refine hd.of_iff fun ρ hρ ↦ ?_
  dsimp only; rw [internal_ext (hρ 0) (restrict_mem (hρ 1) hdW)]
  exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
    rw [mem_restrict]
    exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
        ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)

/-- Definability of `d ∈ dom u` in any transitive model containing `d`. -/
theorem def_mem_dom_fan {W : Set ZFSet.{u}} [TransitiveModel W] {d : ZFSet.{u}}
    (hdW : d ∈ W) : Definable1 W fun u ↦ d ∈ dom u := by
  have hd : Definable1 W fun u ↦ ∃ y ∈ W, ZFSet.pair d y ∈ u := by zfdef_auto
  exact hd.of_iff fun ρ hρ ↦
    ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
     fun h ↦ let ⟨y, hy⟩ := mem_dom.mp h
       ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨d, hy⟩), hy⟩⟩

/-- Restricting `(a₁, u₁) ≤ (a₂, u₂)` at `insert δ δ` down to `δ`. -/
theorem pair_le_res_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {n : ℕ}
    (hres : restrict (S'.books n) δ = restrict (S.books n) δ)
    {a₁ u₁ a₂ u₂ : ZFSet.{u}}
    (hle : (S'.iters n).poset.Le (ZFSet.pair a₁ u₁) (ZFSet.pair a₂ u₂)) :
    (S.iters n).poset.Le (ZFSet.pair a₁ (restrict u₁ δ)) (ZFSet.pair a₂ (restrict u₂ δ)) := by
  have hlt : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have h1 := (S'.iters n).le_iff.mp hle
  have hr1 := mem_pool.mpr ((mem_pool.mp h1.2.1).cut (S.iters n).mem)
  have hr2 := mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).cut (S.iters n).mem)
  refine (S.iters n).le_iff.mpr ⟨h1.1, hr1, h1.2.2.1, hr2, h1.2.2.2.2.1,
    fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · have hld := ((mem_pool.mp h1.2.2.2.1).cut (S.iters n).mem).bound hl
    have hlu : l ∈ dom u₂ := let ⟨z, hz⟩ := mem_dom.mp hl; mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
    obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hlu)
    exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩
  · have hld := ((mem_pool.mp h1.2.2.2.1).cut (S.iters n).mem).bound hl
    have hlu : l ∈ dom u₂ := let ⟨z, hz⟩ := mem_dom.mp hl; mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
    have hrl : restrict (restrict u₁ δ) l = restrict u₁ l := ZFSet.ext fun z ↦ by
      simp only [mem_restrict]
      exact ⟨fun ⟨⟨h', _⟩, j, hj, y, he⟩ ↦ ⟨h', j, hj, y, he⟩,
        fun ⟨h', j, hj, y, he⟩ ↦
          ⟨⟨h', j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
    have hu1l := apply_eq_of_mem (mem_pool.mp hr1).fn
      (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.1).fn
        (h1.2.2.2.2.2.1 hlu), hld⟩)
    have hu2l := apply_eq_of_mem (mem_pool.mp hr2).fn
      (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
    rw [hrl, hu1l, hu2l]
    simpa only [PairTest, hlt l hld] using h1.2.2.2.2.2.2 l hlu

/-- Inclusion of Laver trees reverses inclusion of their stems. -/
theorem fan_stem_mono {V : Set ZFSet.{u}} [TransitiveModel V] {F : CaptureFan.System V}
    {T₁ T₂ s₁ s₂ : ZFSet.{u}} (hT₁ : IsLaverTree V T₁) (hT₂ : IsLaverTree V T₂)
    (h₁ : F.Stem T₁ s₁) (h₂ : F.Stem T₂ s₂) (hsub : T₁ ⊆ T₂) : s₂ ⊆ s₁ := by
  rcases h₂.2.1 s₁ (hsub h₁.1) with hs | hs
  · by_cases heq : s₁ = s₂
    · exact heq ▸ fun _ h ↦ h
    · exfalso
      have hs1f := hT₁.2.1 h₁.1
      have hs2f := hT₂.2.1 h₂.1
      obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs1f
      obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs2f
      have hd1 : dom s₁ = n₁ := dom_eq_of_isFunc hf₁
      have hd2 : dom s₂ = n₂ := dom_eq_of_isFunc hf₂
      have hlt : n₁ ∈ n₂ := by
        obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
        by_contra hno
        have hle : k₂ ≤ k₁ := Nat.le_of_not_lt fun h ↦ hno (zfNat_mem_iff.mpr h)
        have hdom_eq : k₁ = k₂ := by
          by_contra hne
          have hkl : k₂ < k₁ := Nat.lt_of_le_of_ne hle (Ne.symm hne)
          obtain ⟨y, hy, _⟩ := hf₁.2 (zfNat k₂) (zfNat_mem_iff.mpr hkl)
          have h2y := hs hy
          exact ZFSet.mem_irrefl (zfNat k₂) (ZFSet.pair_mem_prod.mp (hf₂.1 h2y)).1
        have hfe : ∀ {a b : ℕ}, a = b →
            ZFSet.IsFunc (zfNat a) ZFSet.omega.{u} s₁ →
            ZFSet.IsFunc (zfNat b) ZFSet.omega.{u} s₂ →
            s₁ ⊆ s₂ → s₁ = s₂ := by
          intro a b hab f₁ f₂ hsub'
          subst hab
          exact ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub' hz, fun hz ↦ by
            obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (f₂.1 hz)
            obtain ⟨y', hy', _⟩ := f₁.2 i hi
            have heqy : y' = y := (isFunction_of_isFunc f₂).2 i y' y (hsub' hy') hz
            rwa [← heqy]⟩
        exact heq (hfe hdom_eq hf₁ hf₂ hs)
      let k₀ := apply s₂ n₁
      have hA := h₁.2.2 s₁ h₁.1 (fun _ h ↦ h)
      have hA_sub : CreatureQSet.lab T₁ s₁ ⊆ {k₀} := fun k hk ↦ by
        obtain ⟨_, hsn⟩ := ZFSet.mem_sep.mp hk
        rw [ZFSet.mem_singleton]
        have hsn2 := hsub hsn
        have hp := pair_apply_mem (isFunction_of_isFunc hf₂) (hd2 ▸ hlt)
        have hsn_pair : ZFSet.pair (dom s₁) k ∈ snoc s₁ k := mem_snoc.mpr (.inl rfl)
        rcases h₂.2.1 _ hsn2 with hle | hge
        · have hmem := hle hsn_pair; rw [hd1] at hmem
          exact (apply_eq_of_mem (isFunction_of_isFunc hf₂) hmem).symm
        · have hmem := hge hp; rw [← hd1] at hmem
          rcases mem_snoc.mp hmem with he | hmem'
          · exact (ZFSet.pair_inj.mp he).2.symm.trans (by rw [hd1])
          · exact (ZFSet.mem_irrefl n₁ (hd1 ▸ ZFSet.pair_mem_prod.mp (hf₁.1 hmem')).1).elim
      have hU := F.ultra s₁ hs1f
      have hk0ω : k₀ ∈ ZFSet.omega.{u} :=
        (ZFSet.pair_mem_prod.mp (hf₂.1 (pair_apply_mem (isFunction_of_isFunc hf₂)
          (hd2 ▸ hlt)))).2
      obtain ⟨m, _, hlt', hmA⟩ := hU.unbounded (CreatureQSet.lab T₁ s₁) hA k₀ hk0ω
      have hmeq : m = k₀ := ZFSet.mem_singleton.mp (hA_sub hmA)
      exact ZFSet.mem_irrefl k₀ (hmeq ▸ hlt')
  · exact hs

/-- `row` membership for `CaptureIteration.Table` yields inclusion of evaluated
Laver trees in any `normFilter` extension containing the condition. -/
theorem fan_sub_of_pairTest {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (n : ℕ) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G)
    {a u e e' : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true)
    (hGmem : ZFSet.pair a u ∈ G) (hpt : PairTest (S'.books n) δ a u e e') :
    val (normFilter (S.iters n).poset G) (apply (X n) e) ⊆
      val (normFilter (S.iters n).poset G) (apply (X n) e') := by
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  exact ((L n).row_iff hnp he he').mp ((htest_iff n a ha u hu e he e' he').mp hpt)
    _ (normFilter_generic hG) ⟨ZFSet.pair a u, hGmem, rfl⟩

/-- Entry representing any condition `T ∈ (L.fan.system hG).poset.P`. -/
theorem fan_table_rep {M : CTM.{u}} {P : ForcingPoset M.carrier} {m U X : ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset P) m U X true)
    {G : Set ZFSet.{u}} (hG : IsGeneric (normPoset P) G)
    {T : ZFSet.{u}} (hTP : T ∈ (L.fan.system hG).poset.P) :
    ∃ e ∈ entries M.carrier true, val G (apply X e) = T := by
  obtain ⟨hTl, s₀, hs₀⟩ := (L.fan.system hG).mem_poset.mp hTP
  obtain ⟨idx, hidx, hmidx⟩ := L.numbering.onto s₀ (hTl.2.1 hs₀.1)
  have hidx_l : idx ∈ letters M.carrier true := omega_subset_aleph1In hidx
  obtain ⟨τ, hτ, hτg, hτeq⟩ := L.fan.represent L.top hG hTP (hmidx.symm ▸ hs₀)
  obtain ⟨ξ, hξ, hξeq⟩ := L.indexes.2.2 idx hidx_l τ hτ hτg
  exact ⟨ZFSet.pair idx ξ, ZFSet.pair_mem_prod.mpr ⟨hidx_l, hξ⟩, by rw [hξeq, hτeq]⟩

/-- Helper: `val_map` for `entries s.middle.carrier true` in a `normPoset` extension. -/
theorem exists_val_map_fan {P : ForcingPoset s.middle.carrier} {m U X : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (L : CaptureIteration.Table (normPoset P) m U X true) :
    ∃ ev ∈ (s.middle.extend P hG).carrier,
      IsFunction ev ∧
      ∀ e ∈ entries s.middle.carrier true,
        apply ev e = val (normFilter P G) (apply X e) := by
  have hEq : (s.middle.extend (normPoset P) (normFilter_generic hG)).carrier =
      (s.middle.extend P hG).carrier := genericExtension_normFilter_eq hG
  obtain ⟨ev, hevm, hevf, hevp⟩ := exists_val_map_in_ext P hG
    (entries_mem true) L.mem fun e he ↦ L.name he
  exact ⟨ev, hEq ▸ hevm, hevf, fun e he ↦ apply_eq_of_mem hevf (hevp e he)⟩

/-- Helper: `Uniform` for `∃ x ∈ ρ a, P V (envCons x ρ)`. -/
private theorem u_ex_mem_fan {a : ℕ}
    {P : ∀ (_V : Set ZFSet.{u}) [TransitiveModel _V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  (Uniform.ex ((CaptureFormula.mem (.var 0) (.var (a + 1))).and h)).of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hxa, hp⟩ ↦ ⟨x, hxa, hp⟩,
     fun ⟨x, hxa, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hxa, hxa, hp⟩⟩

/-- Definability of `C = roCone P p` inside `M.carrier`. -/
theorem def_roCone_eq_fan {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun p C ↦ C = roCone P p := by
  have _ := P.P_mem
  have hd : Definable2 M.carrier fun p C ↦
      ∀ x ∈ M.carrier, x ∈ C ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p := by
    zfdef_auto
  refine hd.of_iff fun ρ hρ ↦ ?_
  have hbody : Definable1 M.carrier fun x ↦ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' (ρ 0) := by
    have _ := hρ 0; zfdef_auto
  have hm : roCone P (ρ 0) ∈ M.carrier := by
    have heq : roCone P (ρ 0) =
        ZFSet.sep (fun x ↦ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' (ρ 0)) P.P :=
      ZFSet.ext fun x ↦ by
        change x ∈ roElem P (ρ 0) ↔ _; rw [mem_roElem, ZFSet.mem_sep]
    rw [heq]; exact sep_mem_of_definable hbody P.P_mem
  dsimp only; rw [internal_ext (hρ 1) hm]
  exact forall₂_congr fun x _ ↦ iff_congr Iff.rfl mem_roElem.symm

/-- Uniform requirement: `D` is dense in `(familySystem U).poset`. -/
def fanDenseReq : Requirement.{u} where
  test V _ U D F _ :=
    ∀ T ∈ V, (∃ st ∈ F, fanCondReq.test V U st ∅ T) →
      ∃ T' ∈ D, ∃ st' ∈ F, fanCondReq.test V U st' ∅ T' ∧ T' ⊆ T
  uniform := by
    have hcond := fanCondReq.uniform
    have hsub : Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ ρ 1 := CaptureFormula.sub (.var 0) (.var 1)
    have h1 : Uniform.{u} fun V _ ρ ↦
        ∃ st ∈ ρ 3, fanCondReq.test V (ρ 1) st (ρ 4) (ρ 0) :=
      u_ex_mem_fan (a := 3) (hcond.reindex fun | 0 => 2 | 1 => 0 | 2 => 5 | _ => 1)
    have h2 : Uniform.{u} fun V _ ρ ↦
        ∃ T' ∈ ρ 2, ∃ st' ∈ ρ 3, fanCondReq.test V (ρ 1) st' (ρ 4) T' ∧ T' ⊆ ρ 0 :=
      u_ex_mem_fan (a := 2) (u_ex_mem_fan (a := 4)
        ((hcond.reindex fun | 0 => 3 | 1 => 0 | 2 => 6 | _ => 1).and
          (hsub.reindex fun | 0 => 1 | _ => 2)))
    refine (Uniform.ex (h1.and h2.not)).not.of_iff fun V _ ρ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hno T hTV hT ↦ by_contra fun hb ↦ hno ⟨T, hTV, hT, hb⟩,
      fun hall ⟨T, hTV, hT, hb⟩ ↦ hb (hall T hTV hT)⟩

/-- Exact meaning of `fanDenseReq`. -/
theorem fanDenseReq_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {U D : ZFSet.{u}} (hU : U ∈ V) (hD : D ∈ V) (hfam : IsFamily V U) :
    fanDenseReq.test V U D (finSeqs ZFSet.omega.{u}) ∅ ↔
      (familySystem hU hfam).poset.IsDense D := by
  constructor
  · intro hd T hTP
    obtain ⟨hTl, st, hstem⟩ := (familySystem hU hfam).mem_poset.mp hTP
    have hstF := hTl.2.1 hstem.1
    obtain ⟨T', hT'D, st', _, hc', hsub⟩ :=
      hd T hTl.1 ⟨st, hstF, (fanCondReq_iff hU hTl.1).mpr ⟨hfam, hTP, hstem⟩⟩
    have hT'P := ((fanCondReq_iff hU (TransitiveModel.trans hD hT'D)).mp hc').2.1
    exact ⟨T', hT'D, (familySystem hU hfam).le_iff.mpr ⟨hT'P, hTP, hsub⟩⟩
  · intro hd T hTV ⟨st, _, hc⟩
    have hTP := ((fanCondReq_iff hU hTV).mp hc).2.1
    obtain ⟨T', hT'D, hle⟩ := hd T hTP
    obtain ⟨hT'P, _, hsub⟩ := (familySystem hU hfam).le_iff.mp hle
    obtain ⟨hT'l, st', hstem'⟩ := (familySystem hU hfam).mem_poset.mp hT'P
    have hst'F := hT'l.2.1 hstem'.1
    exact ⟨T', hT'D, st', hst'F, (fanCondReq_iff hU hT'l.1).mpr ⟨hfam, hT'P, hstem'⟩, hsub⟩

/-- Convert a `laverNiceB` name over `normPoset P` into a `nicePool (roPoset P)`
name with identical evaluation in every `roFilter P G` extension. -/
def laverToNicePool {M : CTM.{u}} (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
    ZFSet.pair (check ∅ t) (normElem P.one q) ∈ τ ∧
      z = ZFSet.pair (check (roPoset P).one t) (roCone P q))
    (ZFSet.prod (checkSeqs (roPoset P).one) (roPoset P).P)

/-- `laverToNicePool P τ ∈ M.carrier` and definability of `σ = laverToNicePool P τ`. -/
private theorem def_mem_laverToNicePool {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun z τ ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
        ZFSet.pair (check ∅ t) (normElem P.one q) ∈ τ ∧
        z = ZFSet.pair (check (roPoset P).one t) (roCone P q) := by
  have _ : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have _ := P.P_mem; have _ := P.one_mem; have _ := (roPoset P).one_mem
  have hck0 : Definable2 M.carrier fun y t ↦ y = check ∅ t :=
    ((definable2_check (M := M.carrier) (empty_mem _)).reindex fun | 0 => 1 | _ => 0).of_iff
      fun _ _ ↦ Iff.rfl
  have hck1 : Definable2 M.carrier fun y t ↦ y = check (roPoset P).one t :=
    ((definable2_check (M := M.carrier) (roPoset P).one_mem).reindex fun | 0 => 1 | _ => 0).of_iff
      fun _ _ ↦ Iff.rfl
  have hne := def_normElem_eq_rf P.one P.one_mem
  have hrc : Definable2 M.carrier fun A q ↦ A = roCone P q :=
    ((def_roCone_eq_fan P).reindex fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
  have hd : Definable2 M.carrier fun z τ ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
        (∃ c0 ∈ M.carrier, c0 = check ∅ t ∧
          ∃ x ∈ M.carrier, x = normElem P.one q ∧ ZFSet.pair c0 x ∈ τ) ∧
        (∃ c1 ∈ M.carrier, c1 = check (roPoset P).one t ∧
          ∃ A ∈ M.carrier, A = roCone P q ∧ z = ZFSet.pair c1 A) := by
    zfdef [hck0, hck1, hne, hrc]
  exact hd.of_iff fun _ _ ↦
    exists_congr fun t ↦ and_congr_right fun ht ↦
    exists_congr fun q ↦ and_congr_right fun hq ↦ by
      have htm : t ∈ M.carrier := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht
      have hqm : q ∈ M.carrier := TransitiveModel.trans P.P_mem hq
      exact and_congr
        ⟨fun ⟨_, _, h1, _, _, h2, hp⟩ ↦ h1 ▸ h2 ▸ hp,
         fun hp ↦ ⟨_, check_mem (empty_mem _) htm, rfl,
           _, Tools.normElemFn_mem_M hqm, rfl, hp⟩⟩
        ⟨fun ⟨_, _, h1, _, _, h2, hp⟩ ↦ h1 ▸ h2 ▸ hp,
         fun hp ↦ ⟨_, check_mem (roPoset P).one_mem htm, rfl,
           _, TransitiveModel.trans (roPoset P).P_mem (roCone_mem_ro hq), rfl, hp⟩⟩

/-- `laverToNicePool P τ ∈ nicePool (roPoset P)` for any `τ ∈ M.carrier`. -/
theorem laverToNicePool_mem_nicePool {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {τ : ZFSet.{u}} (hτm : τ ∈ M.carrier) :
    laverToNicePool P τ ∈ nicePool (roPoset P) := by
  have hprod := prod_mem (checkSeqs_mem (roPoset P).one_mem) (roPoset P).P_mem
  have hm := def_mem_laverToNicePool P
  have hpred : Definable1 M.carrier fun z ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
        ZFSet.pair (check ∅ t) (normElem P.one q) ∈ τ ∧
        z = ZFSet.pair (check (roPoset P).one t) (roCone P q) :=
    ((hm.reindex fun | 0 => 1 | _ => 0).spec hτm).of_iff fun _ _ ↦ Iff.rfl
  refine (mem_powersetIn hprod).mpr ⟨sep_mem_of_definable hpred hprod, ZFSet.sep_subset⟩

/-- Definability of `σ = laverToNicePool P τ` inside `M.carrier`. -/
theorem def_laverToNicePool {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun σ τ ↦ σ = laverToNicePool P τ := by
  have hprod := prod_mem (checkSeqs_mem (roPoset P).one_mem) (roPoset P).P_mem
  have hm := def_mem_laverToNicePool P
  have hd : Definable2 M.carrier fun σ τ ↦ ∀ z ∈ M.carrier,
      z ∈ σ ↔ z ∈ ZFSet.prod (checkSeqs (roPoset P).one) (roPoset P).P ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
          ZFSet.pair (check ∅ t) (normElem P.one q) ∈ τ ∧
          z = ZFSet.pair (check (roPoset P).one t) (roCone P q) := by zfdef_auto [hm]
  refine hd.of_iff fun ρ hρ ↦ ?_
  have hlm : laverToNicePool P (ρ 1) ∈ M.carrier :=
    ((mem_powersetIn hprod).mp (laverToNicePool_mem_nicePool P (hρ 1))).1
  dsimp only; rw [internal_ext (hρ 0) hlm]
  exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by rw [laverToNicePool, ZFSet.mem_sep])

/-- `val (roFilter P G) (laverToNicePool P τ) = val (normFilter P G) τ`
for every `τ ∈ laverNiceB M.carrier (normPoset P).P (normPoset P).le`. -/
theorem val_laverToNicePool {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {τ : ZFSet.{u}}
    (hτ : τ ∈ laverNiceB M.carrier (normPoset P).P (normPoset P).le) :
    val (roFilter P G) (laverToNicePool P τ) = val (normFilter P G) τ := by
  have hGn := normFilter_generic hG
  have hGr := (ro_generic_of hG).1
  obtain ⟨hτm, hτsub, _⟩ := (mem_laverNiceB (normPoset P).P_mem).mp hτ
  ext t
  rw [mem_val_nicePool hGr (laverToNicePool_mem_nicePool P hτm)]
  constructor
  · rintro ⟨ht, A, hAG, hmem⟩
    obtain ⟨_, t', ht', q, hq, hqτ, heq⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨hc_eq, rfl⟩ := ZFSet.pair_inj.mp heq
    have hteq : t' = t := by
      have h1 := congrArg (val (roFilter P G)) hc_eq
      rw [val_check hGr.one_mem, val_check hGr.one_mem] at h1
      exact h1.symm
    subst hteq
    have hqG : q ∈ G := by
      have hmem_pre : q ∈ roPreFilter P (roFilter P G) := ⟨hq, hAG⟩
      rwa [roPreFilter_roFilter_eq hG] at hmem_pre
    exact Forcing.mem_val.mpr ⟨check ∅ t', normElem P.one q, hqτ, ⟨q, hqG, rfl⟩,
      val_check hGn.one_mem t'⟩
  · intro ht_val
    obtain ⟨σ, x, hσx, hxG, rfl⟩ := Forcing.mem_val.mp ht_val
    obtain ⟨hσc, _⟩ := ZFSet.pair_mem_prod.mp (hτsub hσx)
    obtain ⟨t', ht', rfl⟩ := mem_finSeqsCkImg.mp hσc
    obtain ⟨q, hqG, rfl⟩ := hxG
    have hqP := hG.subset hqG
    have hvc : val (normFilter P G) (check ∅ t') = t' := by
      have := val_check (one := (normPoset P).one) hGn.one_mem t'
      rwa [normPoset_one] at this
    rw [hvc]
    refine ⟨ht', roCone P q, ⟨roCone_mem_ro hqP, q, hqG, mem_roCone_self hqP⟩,
      ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t', ht', rfl⟩, roCone_mem_ro hqP⟩,
          t', ht', q, hqP, hσx, rfl⟩⟩

/-! ### 2. Two-step forcing decomposition `M[G'] = M[G][K]` for `L` steps -/

set_option linter.longDeclaration false in
/-- Two-step forcing decomposition for a Laver-fan (`L`) successor step:
every generic `G'` of `(S'.iters n).poset` splits into the restricted generic `G`
of `(S.iters n).poset` and the Laver-fan generic `K` of `((L n).fan.system hGn).poset`,
with `s.middle[G'] = s.middle[G][K]`. -/
theorem pair_fan_extension {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (n : ℕ) {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters n).poset G') :
    let G : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }
    ∃ hG : IsGeneric (S.iters n).poset G,
      let hGn := normFilter_generic hG
      let F := (L n).fan.system hGn
      let K : Set ZFSet.{u} :=
        { T | T ∈ F.poset.P ∧
          ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
            val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) ⊆ T }
      ∃ hK : IsGeneric F.poset K,
        (s.middle.extend (S'.iters n).poset hG').carrier =
          ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend F.poset hK).carrier := by
  intro G
  obtain ⟨hG, hsub_G⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG'
  let PN := normPoset (S.iters n).poset
  let hGn := normFilter_generic hG
  let F := (L n).fan.system hGn
  let W := (s.middle.extend PN hGn).carrier
  let K : Set ZFSet.{u} :=
    { T | T ∈ F.poset.P ∧
      ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) ⊆ T }
  have hEqN : W = (s.middle.extend (S.iters n).poset hG).carrier :=
    genericExtension_normFilter_eq hG
  have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have hG_of_G' : ∀ {a u}, ZFSet.pair a u ∈ G' →
      a ∈ (extraZeroLift s c n).P ∧ restrict u δ ∈ s.base.pool δ ∧
      ZFSet.pair a (restrict u δ) ∈ G := fun {a u} hpG' ↦ by
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hpG')
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hsub_d : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    exact ⟨ha, hur, ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩,
      hG'.upward hpG' (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hur).mono hsub_d)⟩)
        ((S'.iters n).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr ((mem_pool.mp hur).mono hsub_d),
          (extraZeroLift s c n).le_refl a ha,
          (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
            ((mem_pool.mp hur).mono hsub_d) fun _ h ↦ (mem_restrict.mp h).1⟩)⟩
  have hval_cond : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
      {a u}, ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)) ∈
        ((L n).fan.system (normFilter_generic hG₁)).poset.P := fun {G₁} hG₁ {a u} hp hδu ↦
    (L n).condition (normFilter_generic hG₁)
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hp).2).sub
        (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hp).2).fn hδu))).2
  have hres_d := def_restrict_eq_fan hδM
  have hdom_d := def_mem_dom_fan hδM
  have hK : IsGeneric F.poset K := by
    have hK_one : F.poset.one ∈ K := by
      obtain ⟨idx, hidx, _⟩ := (L n).numbering.onto ∅ empty_mem_finSeqs_omega
      have hidx_l : idx ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx
      obtain ⟨τ, hτ, hτg⟩ := (L n).fan.cone (L n).top ((L n).numbering.stem_at idx)
      obtain ⟨ξ, hξ, _⟩ := (L n).indexes.2.2 idx hidx_l τ hτ hτg
      let e₀ := ZFSet.pair idx ξ
      have he₀ : e₀ ∈ entries s.middle.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx_l, hξ⟩
      let D := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
        ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u) (S'.iters n).poset.P
      have hDm : D ∈ s.middle.carrier := by
        have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S'.iters n).mem
        exact sep_mem_of_definable (by zfdef_auto [hdom_d]) (S'.iters n).poset.P_mem
      have hDd : (S'.iters n).poset.IsDense D := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        by_cases hδu : δ ∈ dom u
        · exact ⟨_, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, hδu⟩,
            (S'.iters n).poset.le_refl _ hp⟩
        · have hur : u ∈ s.base.pool δ := mem_pool.mpr ⟨(mem_pool.mp hu).mem,
            (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
            fun l hl ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl)).resolve_left
              fun h ↦ hδu (h ▸ hl), (mem_pool.mp hu).pattern⟩
          obtain ⟨hm, hle⟩ := le_insert_entry_iet (S'.iters n) hδ ha hur he₀
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hm, a, ha, _, (ZFSet.pair_mem_prod.mp hm).2, rfl,
            mem_dom.mpr ⟨e₀, ZFSet.mem_insert _ _⟩⟩, hle⟩
      obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense D hDm hDd
      obtain ⟨_, a, _, u, _, rfl, hδu⟩ := ZFSet.mem_sep.mp hpD
      exact ⟨F.poset.one_mem_P, a, u, hpG', hδu,
        (F.le_iff.mp (F.poset.le_one _ (hval_cond hG (hG'.subset hpG') hδu))).2.2⟩
    refine ⟨⟨fun _ h ↦ h.1, hK_one, ?_, ?_⟩, fun D hDW hDd ↦ ?_⟩
    · rintro T₁ T₂ ⟨_, a, u, hau, hδu, hsub⟩ hT₂ hle
      exact ⟨hT₂, a, u, hau, hδu, hsub.trans (F.le_iff.mp hle).2.2⟩
    · rintro T₁ T₂ ⟨hT₁, a₁, u₁, h1, hδ1, hs1⟩ ⟨hT₂, a₂, u₂, h2, hδ2, hs2⟩
      obtain ⟨q, hqG', hq1, hq2⟩ := hG'.directed h1 h2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG')
      obtain ⟨_, hvr, hqG⟩ := hG_of_G' hqG'
      have h1e := ((S'.iters n).le_iff.mp hq1).2.2.2.2.2
      have h2e := ((S'.iters n).le_iff.mp hq2).2.2.2.2.2
      have hδv : δ ∈ dom v := h1e.1 hδ1
      have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
        (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
      have he1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset h1)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
          (hG'.subset h1)).2).fn hδ1))).2
      have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset h2)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
          (hG'.subset h2)).2).fn hδ2))).2
      have hTv := hval_cond hG (hG'.subset hqG') hδv
      have hsub1 :=
        (fan_sub_of_pairTest L htest_iff n hG hb hvr hev he1 hqG (h1e.2 δ hδ1)).trans hs1
      have hsub2 :=
        (fan_sub_of_pairTest L htest_iff n hG hb hvr hev he2 hqG (h2e.2 δ hδ2)).trans hs2
      exact ⟨_, ⟨hTv, b, v, hqG', hδv, fun _ h ↦ h⟩,
        F.le_iff.mpr ⟨hTv, hT₁, hsub1⟩, F.le_iff.mpr ⟨hTv, hT₂, hsub2⟩⟩
    · obtain ⟨τ, hτm, hτn, hτv⟩ := hDW
      have hFm : finSeqs ZFSet.omega.{u} ∈ s.middle.carrier := finSeqs_mem_of_mem omega_mem
      have hFck := check_mem PN.one_mem hFm
      have hck0 := check_mem PN.one_mem (empty_mem s.middle.carrier)
      have hτN : Name PN τ := ⟨hτm, hτn⟩
      have hFN : Name PN (check PN.one (finSeqs ZFSet.omega.{u})) :=
        ⟨hFck, isName_check PN.one_mem_P _⟩
      have h0N : Name PN (check PN.one ∅) := ⟨hck0, isName_check PN.one_mem_P _⟩
      have htest : fanDenseReq.test W (val (normFilter (S.iters n).poset G) (U n))
          (val (normFilter (S.iters n).poset G) τ)
          (val (normFilter (S.iters n).poset G) (check PN.one (finSeqs ZFSet.omega.{u})))
          (val (normFilter (S.iters n).poset G) (check PN.one ∅)) := by
        rw [hτv, val_check hGn.one_mem, val_check hGn.one_mem]
        exact (fanDenseReq_iff ((L n).fan.toName.value hGn) (hτv ▸ hτN.value hGn)
          ((L n).fan.filters _ hGn)).mpr hDd
      obtain ⟨q₀, hq₀G, hfq₀⟩ :=
        (fanDenseReq.truth (L n).fan.toName hτN hFN h0N hGn).mp htest
      obtain ⟨p₀, hp₀G, rfl⟩ := hq₀G
      have hp₀P := hG.subset hp₀G
      let E_D := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
        ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
        (¬ (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀ ∨
         ((S.iters n).poset.Le (ZFSet.pair a (restrict u δ)) p₀ ∧ δ ∈ dom u ∧
          ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
            ForcesMem PN (normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)))
              (apply (X n) e) τ))) (S'.iters n).poset.P
      have hED_m : E_D ∈ s.middle.carrier := by
        have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S'.iters n).mem
        have _ := s.base.pool_mem (S.iters n).mem
        have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
        have _ := (S.iters n).poset.one_mem; have _ := PN.P_mem
        have _ := TransitiveModel.trans (S.iters n).poset.P_mem hp₀P
        have _ := entries_mem (V := s.middle.carrier) true
        have _ := (L n).mem; have _ := hτm
        have hfm := definable3_forcesMem PN
        have hne := def_normElem_eq_rf (S.iters n).poset.one (S.iters n).poset.one_mem
        have hcp := compat_def (S.iters n).poset
        have hleS := CapturePatterns.le_def (S.iters n).poset
        have hfm_part : Definable3 s.middle.carrier fun a ur u ↦
            δ ∈ dom u ∧ ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ∃ q ∈ PN.P, q = normElem (S.iters n).poset.one (ZFSet.pair a ur) ∧
                ∃ σ ∈ s.middle.carrier, σ = apply (X n) e ∧ ForcesMem PN q σ τ := by
          zfdef [hdom_d, hne, hfm, def_app, app_mem]
        have hd_raw : Definable1 s.middle.carrier fun p ↦
            ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
              p = ZFSet.pair a u ∧ ∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
                (¬ (S.iters n).poset.Compat (ZFSet.pair a ur) p₀ ∨
                 ((S.iters n).poset.Le (ZFSet.pair a ur) p₀ ∧
                  (δ ∈ dom u ∧ ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
                    ∃ q ∈ PN.P, q = normElem (S.iters n).poset.one (ZFSet.pair a ur) ∧
                      ∃ σ ∈ s.middle.carrier, σ = apply (X n) e ∧ ForcesMem PN q σ τ))) := by
          zfdef [hres_d, hcp, hleS, hfm_part]
        exact sep_mem_of_definable (hd_raw.of_iff fun _ _ ↦
          exists_congr fun a ↦ and_congr_right fun ha ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦ by
            have hur := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
            have hnm : normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)) ∈ PN.P :=
              mem_normDom.mpr ⟨ZFSet.pair a (restrict u δ),
                ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩, rfl⟩
            exact ⟨fun ⟨ur, _, hreq, hr⟩ ↦ hreq ▸ hr.imp id
                fun ⟨hle, hδu, e, he, hpe, _, _, hq, _, _, hσ, hf⟩ ↦
                  ⟨hle, hδu, e, he, hpe, hq ▸ hσ ▸ hf⟩,
              fun hr ↦ ⟨restrict u δ, hur, rfl, hr.imp id
                fun ⟨hle, hδu, e, he, hpe, hf⟩ ↦
                  ⟨hle, hδu, e, he, hpe, _, hnm, rfl, apply (X n) e,
                    ((L n).name he).mem, rfl, hf⟩⟩⟩)
          (S'.iters n).poset.P_mem
      have hED_d : (S'.iters n).poset.IsDense E_D := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        by_cases hc : (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀
        · obtain ⟨p₁, hp₁, hp₁u, hp₁0⟩ := hc
          obtain ⟨G₁, hG₁, hp₁G₁⟩ := exists_generic s.middle (S.iters n).poset hp₁
          have hG₁n := normFilter_generic hG₁
          have hdense₁ : ((L n).fan.system hG₁n).poset.IsDense
              (val (normFilter (S.iters n).poset G₁) τ) := by
            have htr := (fanDenseReq.forced_iff (L n).fan.toName hτN hFN h0N
              (mem_normDom.mpr ⟨p₀, hp₀P, rfl⟩)).mp hfq₀ _ hG₁n
              ⟨p₀, hG₁.upward hp₁G₁ hp₀P hp₁0, rfl⟩
            rw [val_check hG₁n.one_mem, val_check hG₁n.one_mem] at htr
            exact (fanDenseReq_iff ((L n).fan.toName.value hG₁n) (hτN.value hG₁n)
              ((L n).fan.filters _ hG₁n)).mp htr
          have hT_init : ∃ T_i ∈ ((L n).fan.system hG₁n).poset.P,
              (δ ∈ dom u →
                T_i = val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ))) := by
            by_cases hδu : δ ∈ dom u
            · exact ⟨_, hval_cond hG₁ hp hδu, fun _ ↦ rfl⟩
            · exact ⟨_, ((L n).fan.system hG₁n).poset.one_mem_P, fun h ↦ (hδu h).elim⟩
          obtain ⟨T_i, hTi, hTi_eq⟩ := hT_init
          obtain ⟨T', hT'τ, hT'le⟩ := hdense₁ T_i hTi
          obtain ⟨e', he', he'_val⟩ := fan_table_rep (L n) hG₁n hT'le.mem_left
          have htr_m := truth_mem hG₁n ((L n).name he').mem hτm ((L n).name he').isName hτn
          rw [he'_val] at htr_m
          obtain ⟨q₁, hq₁G, hf_mem⟩ := htr_m.mp hT'τ
          obtain ⟨r_mem, hr_memG, rfl⟩ := hq₁G
          obtain ⟨r_sub, hr_subG, hr_sub_row⟩ : ∃ r_s ∈ G₁,
              ∀ hδu : δ ∈ dom u,
                ZFSet.pair (normElem (S.iters n).poset.one r_s)
                  (ZFSet.pair e' (apply u δ)) ∈
                  row s.middle.carrier PN.P PN.le (X n) true := by
            by_cases hδu : δ ∈ dom u
            · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
              have hsub_ev : val (normFilter (S.iters n).poset G₁) (apply (X n) e') ⊆
                  val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)) := by
                rw [he'_val, ← hTi_eq hδu]
                exact (((L n).fan.system hG₁n).le_iff.mp hT'le).2.2
              obtain ⟨x_s, hx_sG, hx_row⟩ := ((L n).row_truth hG₁n he' heu).mp hsub_ev
              obtain ⟨r_s, hr_sG, rfl⟩ := hx_sG
              exact ⟨r_s, hr_sG, fun _ ↦ hx_row⟩
            · exact ⟨p₁, hp₁G₁, fun h ↦ (hδu h).elim⟩
          obtain ⟨r₁, hr₁G, hr₁a, hr₁b⟩ := hG₁.directed hp₁G₁ hr_memG
          obtain ⟨r₂, hr₂G, hr₂a, hr₂b⟩ := hG₁.directed hr₁G hr_subG
          obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hr₂G)
          have hfm_b := ForcesMem.mono hf_mem
            ((normPoset_le (hG₁.subset hr₂G) (hG₁.subset hr_memG)).mpr (hr₂a.trans hr₁b))
          have hle_b := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
            hb hv₀ ha hu he' ((hr₂a.trans hr₁a).trans hp₁u)
            fun hδu ↦ by
              have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
              have hnb := mem_normDom.mpr ⟨ZFSet.pair b v₀, hG₁.subset hr₂G, rfl⟩
              have hns := mem_normDom.mpr ⟨r_sub, hG₁.subset hr_subG, rfl⟩
              exact (htest_iff n b hb v₀ hv₀ e' he' _ heu).mpr
                (((L n).row_iff hnb he' heu).mpr fun G₂ hG₂ hm ↦
                  ((L n).row_iff hns he' heu).mp (hr_sub_row hδu) G₂ hG₂
                    (hG₂.upward hm hns ((normPoset_le (hG₁.subset hr₂G)
                      (hG₁.subset hr_subG)).mpr hr₂b)))
          refine ⟨_, ZFSet.mem_sep.mpr ⟨hle_b.mem_left, b, hb, _,
            (ZFSet.pair_mem_prod.mp hle_b.mem_left).2, rfl,
            .inr ⟨by rw [restrict_insert_self_iet hv₀]; exact (hr₂a.trans hr₁a).trans hp₁0,
              mem_dom.mpr ⟨e', ZFSet.mem_insert _ _⟩, e', he', ZFSet.mem_insert _ _,
              by rw [restrict_insert_self_iet hv₀]; exact hfm_b⟩⟩, hle_b⟩
        · exact ⟨_, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, .inl hc⟩,
            (S'.iters n).poset.le_refl _ hp⟩
      obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense E_D hED_m hED_d
      obtain ⟨_, a, ha, u, hu, rfl, hcase⟩ := ZFSet.mem_sep.mp hpD
      obtain ⟨_, hur, hprG⟩ := hG_of_G' hpG'
      rcases hcase with hnc | ⟨-, hδu, e, he, hpe, hfm⟩
      · obtain ⟨w, hwG, hw1, hw2⟩ := hG.directed hprG hp₀G
        exact (hnc ⟨w, hG.subset hwG, hw1, hw2⟩).elim
      · have heq_e : e = apply u δ := (apply_eq_of_mem (mem_pool.mp hu).fn hpe).symm
        subst heq_e
        have htr := truth_mem hGn ((L n).name he).mem hτm ((L n).name he).isName hτn
        rw [hτv] at htr
        exact ⟨_, ⟨hval_cond hG (hG'.subset hpG') hδu, a, u, hpG', hδu, fun _ h ↦ h⟩,
          htr.mpr ⟨_, ⟨ZFSet.pair a (restrict u δ), hprG, rfl⟩, hfm⟩⟩
  refine ⟨hG, hK, ?_⟩
  let V := (s.middle.extend (S'.iters n).poset hG').carrier
  let WK := ((s.middle.extend PN hGn).extend F.poset hK).carrier
  have hsubWV' : W ⊆ V := hEqN.subset.trans hsub_G
  refine Set.Subset.antisymm ?_ ?_
  · refine genericExtension_subset_of_mem (S'.iters n).poset hG'.subset
      ((subset_genericExtension PN hGn.one_mem).trans (subset_genericExtension F.poset hK.one_mem))
      ?_
    have hK_in : genericSet F.poset K ∈ WK := genericSet_mem_genericExtension F.poset hK.toIsFilter
    have hG_in : genericSet (S.iters n).poset G ∈ WK :=
      subset_genericExtension F.poset hK.one_mem (by
        change _ ∈ W; rw [hEqN]
        exact genericSet_mem_genericExtension (S.iters n).poset hG.toIsFilter)
    obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_fan hG (L n)
    have hev_in : ev ∈ WK := subset_genericExtension F.poset hK.one_mem (by
      change _ ∈ W; rw [hEqN]; exact hevm)
    have heq_G' : genericSet (S'.iters n).poset G' =
        ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
          ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
            ZFSet.pair a (restrict u δ) ∈ genericSet (S.iters n).poset G ∧
            (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet F.poset K))
          (S'.iters n).poset.P := by
      ext p; rw [mem_genericSet hG'.subset, ZFSet.mem_sep]
      constructor
      · intro hpG'
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hpG')
        obtain ⟨-, -, hprG⟩ := hG_of_G' hpG'
        refine ⟨hG'.subset hpG', a, ha, u, hu, rfl,
          (mem_genericSet hG.subset).mpr hprG, fun hδu ↦ ?_⟩
        have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        rw [hevp _ heu, mem_genericSet hK.subset]
        exact ⟨hval_cond hG (hG'.subset hpG') hδu, a, u, hpG', hδu, fun _ h ↦ h⟩
      · rintro ⟨hpP, a, ha, u, hu, rfl, hprG, hhit⟩
        rw [mem_genericSet hG.subset] at hprG
        let D_dec := ZFSet.sep (fun q ↦
          (S'.iters n).poset.Le q (ZFSet.pair a u) ∨
          ¬ (S'.iters n).poset.Compat q (ZFSet.pair a u)) (S'.iters n).poset.P
        have hD_m : D_dec ∈ s.middle.carrier := by
          have _ := (S'.iters n).poset.P_mem; have _ := (S'.iters n).poset.le_mem
          have _ := TransitiveModel.trans (S'.iters n).poset.P_mem hpP
          exact sep_mem_of_definable
            (by zfdef_auto [CapturePatterns.le_def (S'.iters n).poset,
              compat_def (S'.iters n).poset]) (S'.iters n).poset.P_mem
        have hD_d : (S'.iters n).poset.IsDense D_dec := fun q hq ↦ by
          by_cases hc : (S'.iters n).poset.Compat q (ZFSet.pair a u)
          · obtain ⟨r, hr, hrq, hru⟩ := hc; exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hru⟩, hrq⟩
          · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, (S'.iters n).poset.le_refl _ hq⟩
        obtain ⟨q, hqG', hqD⟩ := hG'.meets_dense D_dec hD_m hD_d
        rcases (ZFSet.mem_sep.mp hqD).2 with hqu | hnc
        · exact hG'.upward hqG' hpP hqu
        · exfalso
          by_cases hδu : δ ∈ dom u
          · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
            have hT_K : val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) ∈ K := by
              have h := hhit hδu; rw [hevp _ heu, mem_genericSet hK.subset] at h; exact h
            obtain ⟨T₁, hT₁K, hT₁u⟩ := hK.directed hT_K hK.one_mem
            obtain ⟨_, b₀, v₀, hbv₀, hδv₀, hsub_v₀⟩ := hT₁K
            obtain ⟨q₁, hq₁G', hq₁q, hq₁v⟩ := hG'.directed hqG' hbv₀
            obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hq₁G')
            have hδv : δ ∈ dom v := ((S'.iters n).le_iff.mp hq₁v).2.2.2.2.2.1 hδv₀
            have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
              (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
            have he_v₀ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
              (hG'.subset hbv₀)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
                (hG'.subset hbv₀)).2).fn hδv₀))).2
            have hsub_u : val (normFilter (S.iters n).poset G) (apply (X n) (apply v δ)) ⊆
                val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) :=
              (fan_sub_of_pairTest L htest_iff n hG hb (hG_of_G' hq₁G').2.1 hev he_v₀
                (hG_of_G' hq₁G').2.2 (((S'.iters n).le_iff.mp hq₁v).2.2.2.2.2.2 δ hδv₀)).trans
                (hsub_v₀.trans (F.le_iff.mp hT₁u.1).2.2)
            obtain ⟨x_s, hx_sG, hx_row⟩ := ((L n).row_truth hGn hev heu).mp hsub_u
            obtain ⟨r_s, hr_sG, rfl⟩ := hx_sG
            obtain ⟨r₁, hr₁G, hr₁a, hr₁b⟩ := hG.directed (hG_of_G' hq₁G').2.2 hprG
            obtain ⟨r₂, hr₂G, hr₂a, hr₂b⟩ := hG.directed hr₁G hr_sG
            obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₂G)
            have hpt_du : PairTest (S'.books n) δ d w (apply v δ) (apply u δ) :=
              (htest_iff n d hd w hw _ hev _ heu).mpr
                (((L n).row_iff (mem_normDom.mpr ⟨_, hG.subset hr₂G, rfl⟩) hev heu).mpr
                  fun G₂ hG₂ hm ↦ ((L n).row_iff
                    (mem_normDom.mpr ⟨_, hG.subset hr_sG, rfl⟩) hev heu).mp hx_row G₂ hG₂
                    (hG₂.upward hm (mem_normDom.mpr ⟨_, hG.subset hr_sG, rfl⟩)
                      ((normPoset_le (hG.subset hr₂G) (hG.subset hr_sG)).mpr hr₂b)))
            have hpt_dv : PairTest (S'.books n) δ d w (apply v δ) (apply v δ) :=
              (htest_iff n d hd w hw _ hev _ hev).mpr
                (((L n).row_iff (mem_normDom.mpr ⟨_, hG.subset hr₂G, rfl⟩) hev hev).mpr
                  fun _ _ _ _ hx ↦ hx)
            have hle_dv := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
              hd hw hb hv hev (hr₂a.trans hr₁a) (fun _ ↦ hpt_dv)
            have hle_du := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
              hd hw ha hu hev (hr₂a.trans hr₁b) (fun _ ↦ hpt_du)
            exact hnc ⟨_, hle_du.mem_left, hle_dv.trans hq₁q, hle_du⟩
          · obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG')
            obtain ⟨r, hrG, hrq, hru⟩ := hG.directed (hG_of_G' hqG').2.2 hprG
            obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
            have he_ch : ∃ e ∈ entries s.middle.carrier true,
                (δ ∈ dom v → PairTest (S'.books n) δ d w e (apply v δ)) := by
              by_cases hδv : δ ∈ dom v
              · have hev_m := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
                  (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
                exact ⟨apply v δ, hev_m, fun _ ↦ (htest_iff n d hd w hw _ hev_m _ hev_m).mpr
                  (((L n).row_iff (mem_normDom.mpr ⟨_, hG.subset hrG, rfl⟩)
                    hev_m hev_m).mpr fun _ _ _ _ hx ↦ hx)⟩
              · exact ⟨ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr
                  ⟨omega_subset_aleph1In ZFSet.omega_zero,
                   omega_subset_aleph1In ZFSet.omega_zero⟩,
                  fun h ↦ (hδv h).elim⟩
            obtain ⟨e, he, hpt_v⟩ := he_ch
            have hle_dv := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
              hd hw hb hv he hrq hpt_v
            have hle_du := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
              hd hw ha hu he hru (fun h ↦ (hδu h).elim)
            exact hnc ⟨_, hle_du.mem_left, hle_dv, hle_du⟩
    rw [heq_G']
    have hPm := subset_genericExtension _ hK.one_mem
      (subset_genericExtension _ hGn.one_mem (S'.iters n).poset.P_mem)
    have hBPm := subset_genericExtension _ hK.one_mem
      (subset_genericExtension _ hGn.one_mem (extraZeroLift s c n).P_mem)
    have hpoolm := subset_genericExtension _ hK.one_mem
      (subset_genericExtension _ hGn.one_mem (s.base.pool_mem (S'.iters n).mem))
    have hδWK : δ ∈ WK :=
      subset_genericExtension _ hK.one_mem (subset_genericExtension _ hGn.one_mem hδM)
    let : TransitiveModel WK := ((s.middle.extend PN hGn).extend F.poset hK).model
    exact sep_mem_of_definable ((by zfdef_auto [def_restrict_eq_fan hδWK, def_mem_dom_fan hδWK] :
      Definable1 WK fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
        ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
          (∃ ur ∈ WK, ur = restrict u δ ∧ ZFSet.pair a ur ∈ genericSet (S.iters n).poset G) ∧
          (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet F.poset K)).of_iff fun _ _ ↦
      exists_congr fun a ↦ and_congr_right fun _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦
      and_congr_left fun _ ↦
        ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ hm,
         fun hm ↦ ⟨restrict u δ, restrict_mem (TransitiveModel.trans hpoolm hu) hδWK, rfl, hm⟩⟩)
      hPm
  · refine genericExtension_subset_of_mem F.poset hK.subset hsubWV' ?_
    obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_fan hG (L n)
    have hG'_in := genericSet_mem_genericExtension (S'.iters n).poset hG'.toIsFilter
    have hFPm : F.poset.P ∈ V := hsubWV' F.poset.P_mem
    have hBPm : (extraZeroLift s c n).P ∈ V :=
      subset_genericExtension _ hG'.one_mem (extraZeroLift s c n).P_mem
    have hpoolm : s.base.pool (insert δ δ) ∈ V :=
      subset_genericExtension _ hG'.one_mem (s.base.pool_mem (S'.iters n).mem)
    have hevV : ev ∈ V := hsubWV' (hEqN ▸ hevm)
    have hδV : δ ∈ V := subset_genericExtension _ hG'.one_mem hδM
    have heq_K : genericSet F.poset K =
        ZFSet.sep (fun T ↦ ∃ a ∈ (extraZeroLift s c n).P,
          ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ genericSet (S'.iters n).poset G' ∧
            δ ∈ dom u ∧ apply ev (apply u δ) ⊆ T) F.poset.P := by
      ext T; rw [mem_genericSet hK.subset, ZFSet.mem_sep]
      refine ⟨fun ⟨hTP, a, u, hau, hδu, hsub⟩ ↦ ?_,
        fun ⟨hTP, a, ha, u, hu, hau, hδu, hsub⟩ ↦ ?_⟩
      · obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hau)
        have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        exact ⟨hTP, a, ha, u, hu, (mem_genericSet hG'.subset).mpr hau, hδu, by rwa [hevp _ heu]⟩
      · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        exact ⟨hTP, a, u, (mem_genericSet hG'.subset).mp hau, hδu, by rwa [← hevp _ heu]⟩
    rw [heq_K]; exact sep_mem_of_definable (by zfdef_auto [def_mem_dom_fan hδV]) hFPm

/-! ### 3. Preservation of `HasPosExt`, `Sections`, and `LocalizesIn` -/

/-- Preservation of `HasPosExt` across a Laver-fan (`L`) successor step. -/
theorem hasPosExt_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (htr : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      TraceCCC (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hlim : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G, ∀ k : ℕ,
      CaptureRank.Limits ((L 0).fan.system (normFilter_generic hG)) c.X (zfNat k))
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    HasPosExt (s.middle.extend (S'.iters 0).poset hG').carrier c.X := by
  obtain ⟨hG, hK, heq⟩ := pair_fan_extension hδ hres L htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  have hres' := hasPosExt_of_fan_step ((L 0).fan.system (normFilter_generic hG))
    (subset_genericExtension _ (normFilter_generic hG).one_mem (s.ground_sub c.mem_X))
    (by
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → TraceCCC W₁ c.X → TraceCCC W₂ c.X := by rintro _ _ _ _ rfl; exact id
      exact aux hEn.symm (htr _ hG))
    (hlim _ hG) (cast_hasPosExt_ies hEn.symm (hpe _ hG)) hK
  exact cast_hasPosExt_ies heq.symm hres'

/-- Preservation of `LocalizesIn` across a Laver-fan (`L`) successor step. -/
theorem localizes_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hloc : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG).carrier)
    (hlists : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        HasLists (widths s.middle.carrier) (Bound s.middle.carrier)
          (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
          (((L 0).fan.system (normFilter_generic hG)).fan t))
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (S'.iters 0).poset hG').carrier := by
  obtain ⟨hG, hK, heq⟩ := pair_fan_extension hδ hres L htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  have hloc1 : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier :=
    cast_localizesIn_ies hEn.symm (hloc _ hG)
  have hloc2 := CaptureFan.System.localizesIn (F := (L 0).fan.system (normFilter_generic hG))
    (subset_genericExtension _ (normFilter_generic hG).one_mem) (hlists _ hG) hK
  have hloc2 := CaptureFan.System.localizesIn (F := (L 0).fan.system (normFilter_generic hG))
    (subset_genericExtension _ (normFilter_generic hG).one_mem) (hlists _ hG) hK
  exact cast_localizesIn_ies heq.symm
    (LocalizesIn.trans (W := (s.middle.extend (normPoset (S.iters 0).poset)
      (normFilter_generic hG)).carrier)
      (W' := ((s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).extend
        ((L 0).fan.system (normFilter_generic hG)).poset hK).carrier)
      (fun _ h ↦ h) (subset_genericExtension _ (normFilter_generic hG).one_mem)
      (fun _ hb ↦ hb.pow) hloc1 hloc2)

/-- Uniform requirement asserting `¬ Found (zfNat k) A D t`. -/
private def fanNotFoundReq (k : ℕ) : Requirement.{u} where
  test _ _ A D t _ := ¬ Found (zfNat k) A D t
  uniform := by
    have hsame : Uniform.{u} fun _ _ ρ ↦ Same (zfNat k) (ρ 3) (ρ 0) := by
      have h1 : Uniform.{u} fun _ _ ρ ↦
          apply (ρ 4) (ρ 0) = apply (ρ 1) (ρ 0) :=
        CaptureFormula.eq (FormulaMeta.term_apply (.var 4) (.var 0))
          (FormulaMeta.term_apply (.var 1) (.var 0))
      refine (Uniform.ex ((CaptureFormula.mem (.var 0)
        (FormulaMeta.term_zfNat.{u} k)).and h1.not)).not.of_iff fun V _ ρ _ ↦ ?_
      have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      exact ⟨fun hno i hi ↦ by_contra fun hne ↦ hno ⟨i, TransitiveModel.trans hkm hi, hi, hne⟩,
        fun hall ⟨i, _, hi, hne⟩ ↦ hne (hall i hi)⟩
    have hlast : Uniform.{u} fun _ _ ρ ↦
        apply (ρ 0) (zfNat k) ∈ ρ 2 ∨
          ∃ i ∈ zfNat k, apply (ρ 0) (zfNat k) = apply (ρ 3) i := by
      have h1 : Uniform.{u} fun _ _ ρ ↦ apply (ρ 0) (zfNat k) ∈ ρ 2 :=
        CaptureFormula.mem (FormulaMeta.term_apply (.var 0) (FormulaMeta.term_zfNat.{u} k)) (.var 2)
      have h2 : Uniform.{u} fun _ _ ρ ↦
          ∃ i ∈ zfNat k, apply (ρ 0) (zfNat k) = apply (ρ 3) i :=
        (Uniform.ex ((CaptureFormula.mem (.var 0) (FormulaMeta.term_zfNat.{u} k)).and
          (CaptureFormula.eq
            (FormulaMeta.term_apply (.var 1) (FormulaMeta.term_zfNat.{u} k))
            (FormulaMeta.term_apply (.var 4) (.var 0))))).of_iff fun V _ ρ _ ↦ by
          have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
          exact ⟨fun ⟨i, _, hi, he⟩ ↦ ⟨i, hi, he⟩,
            fun ⟨i, hi, he⟩ ↦ ⟨i, TransitiveModel.trans hkm hi, hi, he⟩⟩
      exact h1.or h2
    refine (u_ex_mem_fan (a := 0) (hsame.and hlast)).not.of_iff fun _ _ ρ _ ↦ ?_
    simp only [Found, envCons_zero, envCons_succ]

set_option linter.longDeclaration false in
/-- Any ultrafilter Laver-fan forcing `F : CaptureFan.System W.carrier` satisfying
`CaptureRank.Limits F X (zfNat m)` preserves `CaptureTraces.Sections W.carrier X`. -/
theorem sections_of_fan_step {W : CTM.{u}} (F : CaptureFan.System W.carrier)
    {X : ZFSet.{u}} (hX : X ∈ W.carrier) (htr : TraceCCC W.carrier X)
    (hlim : ∀ m : ℕ, CaptureRank.Limits F X (zfNat m))
    (hsec : CaptureTraces.Sections W.carrier X)
    {H : Set ZFSet.{u}} (hK : IsGeneric F.poset H) :
    CaptureTraces.Sections (W.extend F.poset hK).carrier X := by
  let W' := (W.extend F.poset hK).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension F.poset hK.one_mem
  have hcc : HasCCC W.carrier F.poset := isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  intro n hn A hA
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hkw : zfNat.{u} (k + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (k + 1)
  have hkm : zfNat.{u} (k + 1) ∈ W.carrier := TransitiveModel.trans omega_mem hkw
  have hmore : more (zfNat.{u} k) = zfNat.{u} (k + 1) := rfl
  rw [hmore] at hA
  let T := tuples W.carrier X (zfNat (k + 1))
  have hTm : T ∈ W.carrier := tuples_mem _ hX _ hkm
  have hA_gen : A ∈ generated W' T (cylinders W.carrier X (zfNat (k + 1))) := by
    change A ∈ generated W' (tuples W' X (zfNat (k + 1)))
      (cylinders W' X (zfNat (k + 1))) at hA
    rwa [tuples_ext hWW' hX hkw, cylinders_ext hWW' hX hkw] at hA
  obtain ⟨E, hE, hEval⟩ := CaptureEvents.named_of_mem hcc (cylinders_basis hX hkm) hK hA_gen
  let Slice (st : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ Value F (At E) st t) T
  have hAtE_def : Definable2 W.carrier (At E) := by
    have _ := hE.toCode.mem; have hd := CaptureEvents.def_at (V := W.carrier)
    exact by zfdef_auto [hd]
  have hval_def := CaptureRank.def_value F hAtE_def
  have hfm : finSeqs ZFSet.omega.{u} ∈ W.carrier := finSeqs_mem_of_mem omega_mem
  have hGood_def : Definable2 W.carrier fun st D ↦
      D ⊆ X ∧ IsCountableIn W.carrier D ∧ Hits (zfNat k) (Slice st) D := by
    have hcnt := definable1_isCountableIn (M := W.carrier)
    have hhits_d : Definable2 W.carrier fun st D ↦ Hits (zfNat k) (Slice st) D := by
      have _ : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      have hd : Definable2 W.carrier fun st D ↦ ∀ t ∈ T, Value F (At E) st t →
          ∃ u ∈ T, Value F (At E) st u ∧ (∀ i ∈ zfNat k, apply t i = apply u i) ∧
            (apply u (zfNat k) ∈ D ∨ ∃ i ∈ zfNat k, apply u (zfNat k) = apply t i) := by
        zfdef_auto [hval_def]
      exact hd.of_iff fun _ _ ↦ by
        simp only [Hits, Found, Slice, ZFSet.mem_sep]
        exact forall_congr' fun t ↦
          ⟨fun h ⟨ht, hv⟩ ↦ let ⟨u, hu, hvu, hs, hl⟩ := h ht hv; ⟨u, ⟨hu, hvu⟩, hs, hl⟩,
           fun h ht hv ↦ let ⟨u, ⟨hu, hvu⟩, hs, hl⟩ := h ⟨ht, hv⟩; ⟨u, hu, hvu, hs, hl⟩⟩
    zfdef_auto [hcnt, hhits_d]
  obtain ⟨df, hdfm, hdff, hdfspec⟩ := exists_selector_of_definable hfm (powersetIn_mem hX)
    hGood_def fun st hs ↦ by
      obtain ⟨D, hDm, hDX, hDc, hhits⟩ := hsec (zfNat k) hn (Slice st)
        (CaptureRank.successor hX hkw htr (hlim (k + 1)) hE hs)
      exact ⟨D, (mem_powersetIn hX).mpr ⟨hDm, hDX⟩, hDX, hDc, hhits⟩
  let D₀ := ZFSet.sUnion (ran df)
  have hD₀m : D₀ ∈ W.carrier := sUnion_mem (ran_mem hdfm)
  have hD₀X : D₀ ⊆ X := fun a ha ↦ by
    obtain ⟨D, hD, haD⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨st, hs⟩ := mem_ran.mp hD
    exact ((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hdff.1 hs)).2).2 haD
  have hD₀c : IsCountableIn W.carrier D₀ :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hdfm)
      (countable_range hfm isCountableIn_finSeqs_omega hdfm hdff) fun D hD ↦ by
        obtain ⟨st, hs⟩ := mem_ran.mp hD
        exact (apply_eq_of_mem (isFunction_of_isFunc hdff) hs).symm ▸
          (hdfspec st (ZFSet.pair_mem_prod.mp (hdff.1 hs)).1).2.1
  have hD_sub : ∀ st ∈ finSeqs ZFSet.omega.{u}, apply df st ⊆ D₀ := fun st hs a ha ↦
    ZFSet.mem_sUnion.mpr ⟨apply df st, mem_ran.mpr ⟨st, CaptureVertices.graph hdff hs⟩, ha⟩
  refine ⟨D₀, hWW' hD₀m, hD₀X, let ⟨g, hgm, hgi⟩ := hD₀c; ⟨g, hWW' hgm, hgi⟩, fun t htA ↦ ?_⟩
  obtain ⟨htT, p, hpH, hpAt⟩ := ZFSet.mem_sep.mp (hEval.symm ▸ htA)
  have htm : t ∈ W.carrier := TransitiveModel.trans hTm htT
  let A_name : ZFSet.{u} := ZFSet.sep (fun pr ↦ ∃ u ∈ T, ∃ q ∈ F.poset.P,
    pr = ZFSet.pair (check F.poset.one u) q ∧ At E q u)
    (ZFSet.prod (RandomGuess.checks F.poset.one T) F.poset.P)
  have hAm : A_name ∈ W.carrier := by
    have hck : Definable2 W.carrier fun w u ↦ w = check F.poset.one u :=
      ((definable2_check (M := W.carrier) F.poset.one_mem).reindex
        fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
    have _ := F.poset.P_mem; have _ := hTm
    exact sep_mem_of_definable ((by zfdef_auto [hck, hAtE_def] :
      Definable1 W.carrier fun pr ↦ ∃ u ∈ T, ∃ q ∈ F.poset.P,
        (∃ w ∈ W.carrier, w = check F.poset.one u ∧ pr = ZFSet.pair w q) ∧ At E q u).of_iff
      fun _ _ ↦ exists_congr fun u ↦ and_congr_right fun hu ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
          ⟨fun ⟨_, _, hw, hp⟩ ↦ hw ▸ hp,
           fun hp ↦ ⟨_, check_mem F.poset.one_mem (TransitiveModel.trans hTm hu), rfl, hp⟩⟩)
      (prod_mem (RandomGuess.checks_mem F.poset.one_mem hTm) F.poset.P_mem)
  have hAN : Name F.poset A_name := ⟨hAm, isName_iff.mpr fun pr hpr ↦ by
    obtain ⟨_, u, _, q, hq, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨check F.poset.one u, q, rfl, hq, isName_check F.poset.one_mem_P u⟩⟩
  have hAval : ∀ H', ∀ hH' : IsGeneric F.poset H', val H' A_name = eval T E H' := fun H' hH' ↦ by
    ext u; constructor
    · intro hu; obtain ⟨σ, q, hσq, hqH, rfl⟩ := Forcing.mem_val.mp hu
      obtain ⟨_, u₀, hu₀, q', _, hpair, hat⟩ := ZFSet.mem_sep.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      rw [val_check hH'.one_mem]; exact ZFSet.mem_sep.mpr ⟨hu₀, q, hqH, hat⟩
    · intro hu; obtain ⟨huT, q, hqH, hat⟩ := ZFSet.mem_sep.mp hu
      exact Forcing.mem_val.mpr ⟨check F.poset.one u, q, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨u, huT, rfl⟩, hH'.subset hqH⟩,
          u, huT, q, hH'.subset hqH, rfl, hat⟩, hqH, val_check hH'.one_mem u⟩
  have hDN : Name F.poset (check F.poset.one D₀) :=
    ⟨check_mem F.poset.one_mem hD₀m, isName_check F.poset.one_mem_P D₀⟩
  have htN : Name F.poset (check F.poset.one t) :=
    ⟨check_mem F.poset.one_mem htm, isName_check F.poset.one_mem_P t⟩
  have h0N : Name F.poset ∅ := ⟨empty_mem _, isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  by_contra hnot
  obtain ⟨q₀, hq₀H, hfq₀⟩ := ((fanNotFoundReq k).truth hAN hDN htN h0N hK).mp (by
    rw [hAval H hK, hEval, val_check hK.one_mem, val_check hK.one_mem]; exact hnot)
  obtain ⟨w, hwH, hwp, hwq⟩ := hK.directed hpH hq₀H
  have hwP := hK.subset hwH
  obtain ⟨_, st, hsw⟩ := F.mem_poset.mp hwP
  have hst_fin := (F.mem_poset.mp hwP).1.2.1 hsw.1
  have hval_t : Value F (At E) st t := CaptureRank.value_iff.mpr
    ⟨w, hwP, hsw, fun r hr hrw ↦ ⟨r, hr, F.poset.le_refl r hr, hE.toCode.down (hrw.trans hwp) hpAt⟩⟩
  obtain ⟨u, huS, hsame, hhit⟩ := (hdfspec st hst_fin).2.2 t (ZFSet.mem_sep.mpr ⟨htT, hval_t⟩)
  obtain ⟨p_u, hpuP, hspu, hpuF⟩ := CaptureRank.value_iff.mp (ZFSet.mem_sep.mp huS).2
  obtain ⟨hinterP, _⟩ := hsw.inter hwP hspu hpuP
  have hle_w := F.le_iff.mpr ⟨hinterP, hwP, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  have hle_pu := F.le_iff.mpr ⟨hinterP, hpuP, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨r_u, hruP, hru_le, hru_at⟩ := hpuF (w ∩ p_u) hinterP hle_pu
  obtain ⟨H', hH', hruH⟩ := exists_generic W F.poset hruP
  have hq₀H' := hH'.upward hruH (hK.subset hq₀H) ((hru_le.trans hle_w).trans hwq)
  have hu_in : u ∈ val H' A_name := by
    rw [hAval H' hH']; exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp huS).1, r_u, hruH, hru_at⟩
  have hnot' := ((fanNotFoundReq k).forced_iff hAN hDN htN h0N (hK.subset hq₀H)).mp
    hfq₀ H' hH' hq₀H'
  simp only [fanNotFoundReq, val_check hH'.one_mem] at hnot'
  exact hnot' ⟨u, hu_in, hsame, hhit.imp_left fun h ↦ hD_sub st hst_fin h⟩

/-- Preservation of `CaptureTraces.Sections` across a Laver-fan (`L`) successor step. -/
theorem sections_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (htr : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      TraceCCC (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hlim : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G, ∀ k : ℕ,
      CaptureRank.Limits ((L 0).fan.system (normFilter_generic hG)) c.X (zfNat k))
    (hsec : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG').carrier c.X := by
  obtain ⟨hG, hK, heq⟩ := pair_fan_extension hδ hres L htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  have hres' := sections_of_fan_step ((L 0).fan.system (normFilter_generic hG))
    (subset_genericExtension _ (normFilter_generic hG).one_mem (s.ground_sub c.mem_X))
    (by
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → TraceCCC W₁ c.X → TraceCCC W₂ c.X := by rintro _ _ _ _ rfl; exact id
      exact aux hEn.symm (htr _ hG))
    (hlim _ hG) (cast_sections_ies hEn.symm (hsec _ hG)) hK
  exact cast_sections_ies heq.symm hres'

/-! ### 4. Dense regular-open map `(S'.iters n).poset → RO(fanProdPoset ...)` -/

/-- Raw image of `p ∈ (S'.iters n).poset.P` inside
`fanProdPoset (roPoset (S.iters n).poset) U_ro`. -/
def rawFanMap {S : RemapStageData s c P_tag δ}
    (_S' : RemapStageData s c P_tag (insert δ δ))
    (n : ℕ) (m U_ro X : ZFSet.{u})
    (hUn : Name (roPoset (S.iters n).poset) U_ro)
    (hfam : ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters n).poset) hG).carrier (val G U_ro))
    (p : ZFSet.{u}) : ZFSet.{u} :=
  let P_n := (S.iters n).poset
  let R_n := roPoset P_n
  let Q := fanProdPoset R_n U_ro hUn hfam
  ZFSet.sep (fun z ↦ ∃ a ∈ (extraZeroLift s c n).P,
    ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
    ∃ A ∈ R_n.P, A ⊆ roCone P_n (ZFSet.pair a (restrict u δ)) ∧
    ∃ st ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool R_n,
      z = ZFSet.pair A (ZFSet.pair st τ) ∧
      (δ ∈ dom u →
        apply m (Capture.Trace.unpack (apply u δ)).1 ⊆ st ∧
        fanSubReq.Forced s.middle.carrier R_n.P R_n.le A τ
          (laverToNicePool P_n (apply X (apply u δ))) (check R_n.one ∅) (check R_n.one ∅))) Q.P

set_option linter.longDeclaration false in
/-- Dense, monotone, compatibility-reflecting map
`(S'.iters n).poset → RO(fanProdPoset (roPoset (S.iters n).poset) U_ro)`
built from `L : CaptureIteration.Table (normPoset (S.iters n).poset) m U X true`. -/
theorem fanProd_roMap_of_table
    {S : RemapStageData s c P_tag δ}
    (S' : RemapStageData s c P_tag (insert δ δ))
    (n : ℕ) (m U U_ro X : ZFSet.{u})
    (hδ : δ ∈ s.base.κ)
    (hres : restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : CaptureIteration.Table (normPoset (S.iters n).poset) m U X true)
    (hUn : Name (roPoset (S.iters n).poset) U_ro)
    (hfam : ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters n).poset) hG).carrier (val G U_ro))
    (hU_eq : ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
      val (normFilter (S.iters n).poset G) U = val (roFilter (S.iters n).poset G) U_ro)
    (htest_iff : ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le X true) :
    let Q := fanProdPoset (roPoset (S.iters n).poset) U_ro hUn hfam
    ∃ f ∈ s.middle.carrier,
      ZFSet.IsFunc (S'.iters n).poset.P (roPoset Q).P f ∧
      (∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
        (S'.iters n).poset.Le p p' → (roPoset Q).Le (apply f p) (apply f p')) ∧
      (∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
        (roPoset Q).Compat (apply f p) (apply f p') → (S'.iters n).poset.Compat p p') ∧
      (∀ B ∈ (roPoset Q).P, ∃ p ∈ (S'.iters n).poset.P, (roPoset Q).Le (apply f p) B) ∧
      (∀ p ∈ (S'.iters n).poset.P, ∀ B ∈ Q.P,
        B ∈ apply f p ↔ B ∈ roClose Q (rawFanMap S' n m U_ro X hUn hfam p)) := by
  classical
  intro Q
  let P_n := (S.iters n).poset
  let R_n := roPoset P_n
  have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have hraw_ne : ∀ p ∈ (S'.iters n).poset.P,
      ∃ z ∈ Q.P, z ∈ rawFanMap S' n m U_ro X hUn hfam p := fun p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hpar : ZFSet.pair a (restrict u δ) ∈ P_n.P := ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
    have hAp := roCone_mem_ro hpar
    by_cases hδu : δ ∈ dom u
    · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      obtain ⟨idx, hidx, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp heu
      let st := apply m idx
      have hst : st ∈ finSeqs ZFSet.omega.{u} := L.numbering.stem_at idx
      let τ₀ := laverToNicePool P_n (apply X (apply u δ))
      have hnice := apply_mem_codomain L.indexes.1 heu
      have hτ₀_m : τ₀ ∈ nicePool R_n :=
        laverToNicePool_mem_nicePool P_n ((mem_laverNiceB (normPoset P_n).P_mem).mp hnice).1
      have hzQ : ZFSet.pair (roCone P_n (ZFSet.pair a (restrict u δ))) (ZFSet.pair st τ₀) ∈ Q.P :=
        mem_fanCarrier.mpr ⟨_, hAp, st, hst, τ₀, hτ₀_m, rfl,
          forced_fanCond (hUn := hUn) (hp := hAp) (hs := hst) (hτ := hτ₀_m) fun Hr hHr _ ↦ by
            obtain ⟨hG, hHrF, hCE⟩ := roPreFilter_generic hHr
            let G := roPreFilter P_n Hr
            have hGn := normFilter_generic hG
            have hEqN := genericExtension_normFilter_eq hG
            have hval_u : val Hr U_ro = val (normFilter P_n G) U := by
              rw [← hHrF]; exact (hU_eq G hG).symm
            have hval_τ : val Hr τ₀ = val (normFilter P_n G) (apply X (apply u δ)) := by
              rw [← hHrF]; exact val_laverToNicePool P_n hG hnice
            have hgood := L.indexes.2.1 idx hidx ξ hξ
            have hcond_g := (good_iff (normPoset_one P_n) L.fan (L.numbering.stem_at idx)
              (L.name (by rwa [← he_eq]))).mp hgood _ hGn
            rw [← he_eq] at hcond_g
            have hW_eq : (s.middle.extend (normPoset P_n) hGn).carrier =
                (s.middle.extend R_n hHr).carrier := hEqN.trans hCE
            have hcond_req : fanCondReq.test (s.middle.extend (normPoset P_n) hGn).carrier
                (val (normFilter P_n G) U) st ∅ (val (normFilter P_n G) (apply X (apply u δ))) :=
              (fanCondReq_iff (L.fan.toName.value hGn)
                (by rw [← hval_τ]; exact hW_eq ▸ (name_of_mem_nicePool hτ₀_m).value hHr)).mpr
                ⟨L.fan.filters _ hGn, hcond_g⟩
            have hcond_req' : fanCondReq.test (s.middle.extend R_n hHr).carrier
                (val Hr U_ro) st ∅ (val Hr τ₀) := by
              rw [hval_u, hval_τ]
              have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
                  W₁ = W₂ → ∀ a b c d, fanCondReq.test W₁ a b c d → fanCondReq.test W₂ a b c d := by
                intro W₁ W₂ _ _ he; subst he; exact fun _ _ _ _ h ↦ h
              exact hcast hW_eq _ _ _ _ hcond_req
            have hres_r := (fanCondReq_iff (hUn.value hHr)
              ((name_of_mem_nicePool hτ₀_m).value hHr)).mp hcond_req'
            exact ⟨hfam Hr hHr, hres_r.2.1, hres_r.2.2⟩⟩
      exact ⟨_, hzQ, by
        dsimp only [rawFanMap]
        exact ZFSet.mem_sep.mpr ⟨hzQ, a, ha, u, hu, rfl, _, hAp, fun _ h ↦ h,
          st, hst, τ₀, hτ₀_m, rfl, fun _ ↦
            ⟨by rw [he_eq, Capture.Trace.unpack_pair],
             (forced_fanSub_iff (hq := hAp) (hσ := hτ₀_m) (hτ := hτ₀_m)).mpr
               fun _ _ _ _ h ↦ h⟩⟩⟩
    · have hzQ : ZFSet.pair (roCone P_n (ZFSet.pair a (restrict u δ)))
          (ZFSet.pair ∅ (fullTreeName R_n)) ∈ Q.P :=
        mem_fanCarrier.mpr ⟨_, hAp, ∅, empty_mem_finSeqs_omega,
          fullTreeName R_n, fullTreeName_mem R_n, rfl,
          forced_fanCond (hUn := hUn) (hp := hAp) (hs := empty_mem_finSeqs_omega)
            (hτ := fullTreeName_mem R_n) fun Hr hHr _ ↦
              ⟨hfam Hr hHr, by
                rw [val_fullTreeName hHr]
                exact (familySystem (hUn.value hHr) (hfam Hr hHr)).poset.one_mem_P,
              by rw [val_fullTreeName hHr]
                 exact (familySystem (hUn.value hHr) (hfam Hr hHr)).stem_full⟩⟩
      exact ⟨_, hzQ, by
        dsimp only [rawFanMap]
        exact ZFSet.mem_sep.mpr ⟨hzQ, a, ha, u, hu, rfl, _, hAp, fun _ h ↦ h,
          ∅, empty_mem_finSeqs_omega, fullTreeName R_n, fullTreeName_mem R_n, rfl,
          fun h ↦ (hδu h).elim⟩⟩
  have hraw_def : Definable2 s.middle.carrier fun p z ↦
      z ∈ rawFanMap S' n m U_ro X hUn hfam p := by
    have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S'.iters n).mem
    have _ := s.base.pool_mem (S.iters n).mem; have _ := R_n.P_mem; have _ := R_n.le_mem
    have _ := finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier))
    have _ := nicePool_mem R_n; have _ := L.numbering.mem; have _ := L.mem; have _ := hδM
    have _ := letters_mem (V := s.middle.carrier) (wide := true)
    have _ := aleph1In_mem (M := s.middle.carrier)
    have hrc : Definable2 s.middle.carrier fun C q ↦ C = roCone P_n q :=
      ((def_roCone_eq_fan P_n).reindex fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
    have hlp := def_laverToNicePool P_n
    have hfs := fanSubReq.forced_term (V := s.middle.carrier)
      (P := fun _ ↦ R_n.P) (l := fun _ ↦ R_n.le) (p := fun ρ ↦ ρ 0)
      (a := fun ρ ↦ ρ 1) (b := fun ρ ↦ ρ 2)
      (c := fun _ ↦ check R_n.one ∅) (d := fun _ ↦ check R_n.one ∅)
      (.const R_n.P_mem) (.const R_n.le_mem) (.var 0) (.var 1) (.var 2)
      (.const (check_mem R_n.one_mem (empty_mem _)))
      (.const (check_mem R_n.one_mem (empty_mem _)))
    have hd : Definable2 s.middle.carrier fun p z ↦
        z ∈ Q.P ∧ ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
          p = ZFSet.pair a u ∧ ∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
          ∃ C ∈ R_n.P, C = roCone P_n (ZFSet.pair a ur) ∧
          ∃ A ∈ R_n.P, A ⊆ C ∧ ∃ st ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool R_n,
            z = ZFSet.pair A (ZFSet.pair st τ) ∧
            (¬ δ ∈ dom u ∨ ∃ idx ∈ letters s.middle.carrier true,
              ∃ ξ ∈ aleph1In s.middle.carrier, ZFSet.pair δ (ZFSet.pair idx ξ) ∈ u ∧
                apply m idx ⊆ st ∧ ∃ σ ∈ s.middle.carrier,
                  σ = laverToNicePool P_n (apply X (ZFSet.pair idx ξ)) ∧
                  fanSubReq.Forced s.middle.carrier R_n.P R_n.le A τ σ
                    (check R_n.one ∅) (check R_n.one ∅)) := by
      have happ_mem : ∀ {f a : ZFSet.{u}}, f ∈ s.middle.carrier → a ∈ s.middle.carrier →
          apply f a ∈ s.middle.carrier := fun {f a} hf ha ↦
        sUnion_mem (sep_mem_of_definable (by zfdef) (ran_mem hf))
      have hσ_def : Definable3 s.middle.carrier fun idx ξ σ ↦
          σ = laverToNicePool P_n (apply X (ZFSet.pair idx ξ)) := by
        have h1 : Definable3 s.middle.carrier fun idx ξ σ ↦
            ∃ e ∈ s.middle.carrier, e = ZFSet.pair idx ξ ∧
              ∃ y ∈ s.middle.carrier, y = apply X e ∧ σ = laverToNicePool P_n y := by
          zfdef [hlp, def_app, app_mem]
        exact h1.of_iff fun ρ hρ ↦ by
          have he : ZFSet.pair (ρ 0) (ρ 1) ∈ s.middle.carrier := pair_mem (hρ 0) (hρ 1)
          have hy : apply X (ZFSet.pair (ρ 0) (ρ 1)) ∈ s.middle.carrier := happ_mem L.mem he
          exact ⟨fun ⟨_, _, h1', _, _, h2', hs⟩ ↦ by subst h1'; subst h2'; exact hs,
            fun hs ↦ ⟨_, he, rfl, _, hy, rfl, hs⟩⟩
      have hst_sub : Definable2 s.middle.carrier fun idx st ↦ apply m idx ⊆ st := by
        have h1 : Definable2 s.middle.carrier fun idx st ↦
            ∀ w ∈ s.middle.carrier, w ∈ apply m idx → w ∈ st := by
          zfdef [def_app, app_mem]
        exact h1.of_iff fun ρ hρ ↦
          ⟨fun h _ hw ↦ h _ (TransitiveModel.trans (happ_mem L.numbering.mem (hρ 0)) hw) hw,
           fun h _ _ hw ↦ h hw⟩
      have hfs_d : DefinablePred s.middle.carrier fun ρ ↦
          fanSubReq.Forced s.middle.carrier R_n.P R_n.le (ρ 5) (ρ 3) (ρ 0)
            (check R_n.one ∅) (check R_n.one ∅) :=
        hfs.reindex fun | 0 => 5 | 1 => 3 | _ => 0
      have hhd : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := def_mem_dom_fan hδM
      have hre : Definable2 s.middle.carrier fun ur u ↦ ur = restrict u δ :=
        def_restrict_eq_fan hδM
      have hq : Definable2 s.middle.carrier fun A C ↦ A ⊆ C := by zfdef
      have hp1 : DefinablePred s.middle.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0) := by zfdef
      have hp2 : DefinablePred s.middle.carrier fun ρ ↦
          ρ 0 = roCone P_n (ZFSet.pair (ρ 3) (ρ 1)) := by zfdef [hrc]
      have hp3 : DefinablePred s.middle.carrier fun ρ ↦
          ρ 8 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
      have hp4 : DefinablePred s.middle.carrier fun ρ ↦
          ZFSet.pair δ (ZFSet.pair (ρ 1) (ρ 0)) ∈ ρ 7 := by zfdef
      have hT : IsTransitiveClass s.middle.carrier := TransitiveModel.trans
      have hor_d : DefinablePred s.middle.carrier fun ρ ↦
          ¬ δ ∈ dom (ρ 5) ∨ ∃ idx ∈ letters s.middle.carrier true,
            ∃ ξ ∈ aleph1In s.middle.carrier, ZFSet.pair δ (ZFSet.pair idx ξ) ∈ ρ 5 ∧
              apply m idx ⊆ ρ 1 ∧ ∃ σ ∈ s.middle.carrier,
                σ = laverToNicePool P_n (apply X (ZFSet.pair idx ξ)) ∧
                fanSubReq.Forced s.middle.carrier R_n.P R_n.le (ρ 2) (ρ 0) σ
                  (check R_n.one ∅) (check R_n.one ∅) := by
        refine (hhd.reindex fun | _ => 5).not.or ?_
        have h := DefinablePred.bex_const hT (letters_mem (wide := true)) <|
          DefinablePred.bex_const hT aleph1In_mem <|
            hp4.and <| (hst_sub.reindex fun | 0 => 1 | _ => 3).and <|
              DefinablePred.ex ((hσ_def.reindex fun | 0 => 2 | 1 => 1 | _ => 0).and hfs_d)
        exact h.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hfull := (DefinablePred.mem_const Q.P_mem 1).and <|
        DefinablePred.bex_const hT (extraZeroLift s c n).P_mem <|
          DefinablePred.bex_const hT (s.base.pool_mem (S'.iters n).mem) <|
            hp1.and <|
              DefinablePred.bex_const hT (s.base.pool_mem (S.iters n).mem) <|
                (hre.reindex fun | 0 => 0 | _ => 1).and <|
                  DefinablePred.bex_const hT R_n.P_mem <|
                    hp2.and <|
                      DefinablePred.bex_const hT R_n.P_mem <|
                        (hq.reindex fun | 0 => 0 | _ => 1).and <|
                          DefinablePred.bex_const hT (finSeqs_mem_of_mem omega_mem) <|
                            DefinablePred.bex_const hT (nicePool_mem R_n) <|
                              hp3.and hor_d
      exact hfull.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact hd.of_iff fun _ _ ↦ by
      dsimp only [rawFanMap]; rw [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦ ?_
      have hur := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
      have hap := ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
      constructor
      · rintro ⟨ur, _, hreq, C, _, hCe, A, hA, hAs, st, hst, τ, hτ, hz, hor⟩
        subst hreq; subst hCe
        refine ⟨A, hA, hAs, st, hst, τ, hτ, hz, fun hδu ↦ ?_⟩
        rcases hor with hno | ⟨idx, _, ξ, _, hpe, hst_s, σ, _, hσ, hfs'⟩
        · exact (hno hδu).elim
        · have heq := (apply_eq_of_mem (mem_pool.mp hu).fn hpe).symm
          exact ⟨by rw [← heq, Capture.Trace.unpack_pair]; exact hst_s,
            by rw [← heq]; exact hσ ▸ hfs'⟩
      · rintro ⟨A, hA, hAs, st, hst, τ, hτ, hz, hδf⟩
        refine ⟨restrict u δ, hur, rfl, _, roCone_mem_ro hap, rfl, A, hA, hAs,
          st, hst, τ, hτ, hz, ?_⟩
        by_cases hδu : δ ∈ dom u
        · obtain ⟨hst_s, hfs'⟩ := hδf hδu
          have hpe := pair_apply_mem (mem_pool.mp hu).fn hδu
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub hpe)).2
          obtain ⟨idx, hidx, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp heu
          exact .inr ⟨idx, hidx, ξ, hξ, heq ▸ hpe,
            by rw [heq, Capture.Trace.unpack_pair] at hst_s; exact hst_s,
            _, (name_of_mem_nicePool (laverToNicePool_mem_nicePool P_n
              ((mem_laverNiceB (normPoset P_n).P_mem).mp
                (apply_mem_codomain L.indexes.1 heu)).1)).mem,
            by rw [heq], hfs'⟩
        · exact .inl hδu
  have hraw_mem : ∀ p ∈ (S'.iters n).poset.P,
      rawFanMap S' n m U_ro X hUn hfam p ∈ s.middle.carrier := fun p hp ↦ by
    have hp_d : Definable1 s.middle.carrier fun z ↦
        z ∈ rawFanMap S' n m U_ro X hUn hfam p :=
      (hraw_def.spec (TransitiveModel.trans (S'.iters n).poset.P_mem hp)).of_iff fun _ _ ↦ Iff.rfl
    have hsm := sep_mem_of_definable hp_d Q.P_mem
    have heq : ZFSet.sep (fun z ↦ z ∈ rawFanMap S' n m U_ro X hUn hfam p) Q.P =
        rawFanMap S' n m U_ro X hUn hfam p := ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨And.right, fun h ↦ ⟨ZFSet.sep_subset (by dsimp only [rawFanMap] at h; exact h), h⟩⟩
    rwa [heq] at hsm
  let f := ZFSet.pairSep (fun p B ↦
    B = roClose Q (rawFanMap S' n m U_ro X hUn hfam p)) (S'.iters n).poset.P (roPoset Q).P
  have hf_m : f ∈ s.middle.carrier := by
    have _ := Q.P_mem; have _ := Q.le_mem
    have hf_def : Definable2 s.middle.carrier fun p B ↦ ∀ z ∈ s.middle.carrier,
        z ∈ B ↔ z ∈ Q.P ∧ ∀ z' ∈ Q.P, Q.Le z' z →
          ∃ r ∈ Q.P, r ∈ rawFanMap S' n m U_ro X hUn hfam p ∧ Q.Compat z' r := by
      zfdef [hraw_def, compat_def Q, CapturePatterns.le_def Q]
    have hEq : f = ZFSet.pairSep (fun p B ↦ ∀ z ∈ s.middle.carrier,
        z ∈ B ↔ z ∈ Q.P ∧ ∀ z' ∈ Q.P, Q.Le z' z →
          ∃ r ∈ Q.P, r ∈ rawFanMap S' n m U_ro X hUn hfam p ∧ Q.Compat z' r)
        (S'.iters n).poset.P (roPoset Q).P := by
      ext w; simp only [f, ZFSet.mem_pairSep]
      refine exists_congr fun p ↦ and_congr_right fun hp ↦
        exists_congr fun B ↦ and_congr_right fun hB ↦ and_congr_right fun _ ↦ ?_
      rw [internal_ext (TransitiveModel.trans (roPoset Q).P_mem hB) (roClose_mem (hraw_mem p hp))]
      exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
        rw [mem_roClose]
        exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
          exists_congr fun r ↦
            ⟨fun ⟨hr, hc⟩ ↦ ⟨ZFSet.sep_subset (by dsimp only [rawFanMap] at hr; exact hr), hr, hc⟩,
             fun ⟨_, hr, hc⟩ ↦ ⟨hr, hc⟩⟩)
    rw [hEq]; exact pairSep_mem hf_def (S'.iters n).poset.P_mem (roPoset Q).P_mem
  have hf_f : ZFSet.IsFunc (S'.iters n).poset.P (roPoset Q).P f :=
    ⟨Filling.pairSep_subset, fun p hp ↦
      ⟨roClose Q (rawFanMap S' n m U_ro X hUn hfam p),
       Filling.pair_mem_pairSep.mpr ⟨hp, roClose_mem_ro (hraw_mem p hp) (hraw_ne p hp), rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hf_app : ∀ p ∈ (S'.iters n).poset.P,
      apply f p = roClose Q (rawFanMap S' n m U_ro X hUn hfam p) := fun p hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hp, roClose_mem_ro (hraw_mem p hp) (hraw_ne p hp), rfl⟩)
  refine ⟨f, hf_m, hf_f, ?_, ?_, ?_, fun p hp B _ ↦ by rw [hf_app p hp]⟩
  · -- Monotonicity.
    intro p hp p' hp' hle
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
    rw [hf_app _ hp, hf_app _ hp']
    refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem _ hp) (hraw_ne _ hp),
      roClose_mem_ro (hraw_mem _ hp') (hraw_ne _ hp'), roClose_mono fun z hz ↦ ?_⟩
    obtain ⟨hzQ, _, _, _, _, he, A, hA, hAs, st, hst, τ, hτ, hz_eq, hδf⟩ :=
      ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hz; exact hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hlr := pair_le_res_fan hres hle
    dsimp only [rawFanMap]
    refine ZFSet.mem_sep.mpr ⟨hzQ, a', ha', u', hu', rfl, A, hA,
      hAs.trans (roCone_mono hlr), st, hst, τ, hτ, hz_eq, fun hδu' ↦ ?_⟩
    have h1 := ((S'.iters n).le_iff.mp hle).2.2.2.2.2
    have hδu := h1.1 hδu'
    obtain ⟨hst_s, hfs⟩ := hδf hδu
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have heu' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
      (pair_apply_mem (mem_pool.mp hu').fn hδu'))).2
    have hpt := h1.2 δ hδu'
    have hst_le : apply m (Capture.Trace.unpack (apply u' δ)).1 ⊆
        apply m (Capture.Trace.unpack (apply u δ)).1 := by
      obtain ⟨G₀, hG₀, hp₀G⟩ := exists_generic s.middle P_n hlr.mem_left
      have hGn := normFilter_generic hG₀
      have hnp : normElem P_n.one (ZFSet.pair a (restrict u δ)) ∈ (normPoset P_n).P :=
        mem_normDom.mpr ⟨_, hlr.mem_left, rfl⟩
      have hsub_u : val (normFilter P_n G₀) (apply X (apply u δ)) ⊆
          val (normFilter P_n G₀) (apply X (apply u' δ)) :=
        (L.row_iff hnp heu heu').mp
          ((htest_iff a ha _ (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))
            _ heu _ heu').mp hpt) _ hGn ⟨_, hp₀G, rfl⟩
      obtain ⟨idx, hidx, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp heu
      obtain ⟨idx', hidx', ξ', hξ', heq'⟩ := ZFSet.mem_prod.mp heu'
      have hc1 := (good_iff (normPoset_one P_n) L.fan (L.numbering.stem_at idx)
        (L.name (by rwa [← heq]))).mp (L.indexes.2.1 idx hidx ξ hξ) _ hGn
      have hc2 := (good_iff (normPoset_one P_n) L.fan (L.numbering.stem_at idx')
        (L.name (by rwa [← heq']))).mp (L.indexes.2.1 idx' hidx' ξ' hξ') _ hGn
      rw [heq, heq', Capture.Trace.unpack_pair, Capture.Trace.unpack_pair]
      exact fan_stem_mono ((L.fan.system hGn).mem_poset.mp hc1.1).1
        ((L.fan.system hGn).mem_poset.mp hc2.1).1 hc1.2 hc2.2 (by rwa [← heq, ← heq'])
    refine ⟨hst_le.trans hst_s, (forced_fanSub_iff (hq := hA) (hσ := hτ)
      (hτ := laverToNicePool_mem_nicePool P_n
        ((mem_laverNiceB (normPoset P_n).P_mem).mp (apply_mem_codomain L.indexes.1 heu')).1)).mpr
      fun Hr hHr hAH ↦ ?_⟩
    obtain ⟨hG, hHrF, _⟩ := roPreFilter_generic hHr
    let G := roPreFilter P_n Hr
    have hsub1 := (forced_fanSub_iff (hq := hA) (hσ := hτ)
      (hτ := laverToNicePool_mem_nicePool P_n
        ((mem_laverNiceB (normPoset P_n).P_mem).mp (apply_mem_codomain L.indexes.1 heu)).1)).mp
      hfs Hr hHr hAH
    have hpre_mem : ZFSet.pair a (restrict u δ) ∈ G := by
      have hcH := hHr.upward hAH (roCone_mem_ro hlr.mem_left)
        (roPoset_le.mpr ⟨hA, roCone_mem_ro hlr.mem_left, hAs⟩)
      have := show ZFSet.pair a (restrict u δ) ∈ roPreFilter P_n Hr from ⟨hlr.mem_left, hcH⟩
      rwa [← hHrF, roPreFilter_roFilter_eq hG] at this
    have hsub2 : val (normFilter P_n G) (apply X (apply u δ)) ⊆
        val (normFilter P_n G) (apply X (apply u' δ)) :=
      (L.row_iff (mem_normDom.mpr ⟨_, hlr.mem_left, rfl⟩) heu heu').mp
        ((htest_iff a ha _ (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))
          _ heu _ heu').mp hpt) _ (normFilter_generic hG) ⟨_, hpre_mem, rfl⟩
    rw [← hHrF, val_laverToNicePool P_n hG (apply_mem_codomain L.indexes.1 heu')]
    rw [← hHrF, val_laverToNicePool P_n hG (apply_mem_codomain L.indexes.1 heu)] at hsub1
    exact hsub1.trans hsub2
  · -- Incompatibility reflection.
    intro p hp p' hp' ⟨B, hB, hBp, hBp'⟩
    rw [hf_app p hp] at hBp; rw [hf_app p' hp'] at hBp'
    obtain ⟨z₀, hz₀B⟩ := ro_nonempty hB
    have hz₀Q := (mem_roCarrier.mp hB).2.1 hz₀B
    obtain ⟨r₁, hr₁, w₁, hw₁, hw₁z, hw₁r₁⟩ := (mem_roClose.mp ((roPoset_le.mp hBp).2.2 hz₀B)).2
      z₀ hz₀Q (Q.le_refl z₀ hz₀Q)
    obtain ⟨r₂, hr₂, w₂, hw₂, hw₂w₁, hw₂r₂⟩ := (mem_roClose.mp ((roPoset_le.mp hBp').2.2
      (ro_down hB hz₀B hw₁z))).2 w₁ hw₁ (Q.le_refl w₁ hw₁)
    obtain ⟨A, hA, st, hst, τ, hτ, rfl, hfc⟩ := mem_fanCarrier.mp hw₂
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
    obtain ⟨_, _, _, _, _, he1, A₁, hA₁, hA₁s, st₁, hst₁, τ₁, hτ₁, hz₁, hδ₁⟩ :=
      ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hr₁; exact hr₁)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨_, _, _, _, _, he2, A₂, hA₂, hA₂s, st₂, hst₂, τ₂, hτ₂, hz₂, hδ₂⟩ :=
      ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hr₂; exact hr₂)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    have hA_le_1 : R_n.Le A A₁ := by
      obtain ⟨_, _, q', _, _, _, τ', _, p'', _, _, _, σ', _, eq1, eq2, hleA, _, _⟩ :=
        fanProd_le_iff.mp (hz₁ ▸ (hw₂w₁.trans hw₁r₁))
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp eq2; exact hleA
    have hA_le_2 : R_n.Le A A₂ := by
      obtain ⟨_, _, q', _, _, _, τ', _, p'', _, _, _, σ', _, eq1, eq2, hleA, _, _⟩ :=
        fanProd_le_iff.mp (hz₂ ▸ hw₂r₂)
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp eq2; exact hleA
    have hf_sub1 : fanSubReq.Forced s.middle.carrier R_n.P R_n.le A τ τ₁
        (check R_n.one ∅) (check R_n.one ∅) := by
      obtain ⟨_, _, q', _, _, _, τ', _, p'', _, _, _, σ', _, eq1, eq2, _, _, hfs⟩ :=
        fanProd_le_iff.mp (hz₁ ▸ (hw₂w₁.trans hw₁r₁))
      obtain ⟨rfl, r1⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp r1
      obtain ⟨rfl, r2⟩ := ZFSet.pair_inj.mp eq2; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp r2
      exact hfs
    have hf_sub2 : fanSubReq.Forced s.middle.carrier R_n.P R_n.le A τ τ₂
        (check R_n.one ∅) (check R_n.one ∅) := by
      obtain ⟨_, _, q', _, _, _, τ', _, p'', _, _, _, σ', _, eq1, eq2, _, _, hfs⟩ :=
        fanProd_le_iff.mp (hz₂ ▸ hw₂r₂)
      obtain ⟨rfl, r1⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp r1
      obtain ⟨rfl, r2⟩ := ZFSet.pair_inj.mp eq2; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp r2
      exact hfs
    obtain ⟨q₀, hq₀A⟩ := ro_nonempty hA
    obtain ⟨G, hG, hq₀G⟩ := exists_generic s.middle P_n ((mem_roCarrier.mp hA).2.1 hq₀A)
    have hGn := normFilter_generic hG
    have hGr := (ro_generic_of hG).1
    have hAG : A ∈ roFilter P_n G := ⟨hA, q₀, hq₀G, hq₀A⟩
    have hpar1 : ZFSet.pair a (restrict u δ) ∈ P_n.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
    have hpar2 : ZFSet.pair a' (restrict u' δ) ∈ P_n.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut (S.iters n).mem)⟩
    have hpu_G : ZFSet.pair a (restrict u δ) ∈ G := by
      have h1 : ZFSet.pair a (restrict u δ) ∈ roPreFilter P_n (roFilter P_n G) :=
        ⟨hpar1, hGr.upward hAG (roCone_mem_ro hpar1) (roPoset_le.mpr
          ⟨hA, roCone_mem_ro hpar1, (roPoset_le.mp hA_le_1).2.2.trans hA₁s⟩)⟩
      rwa [roPreFilter_roFilter_eq hG] at h1
    have hpu'_G : ZFSet.pair a' (restrict u' δ) ∈ G := by
      have h1 : ZFSet.pair a' (restrict u' δ) ∈ roPreFilter P_n (roFilter P_n G) :=
        ⟨hpar2, hGr.upward hAG (roCone_mem_ro hpar2) (roPoset_le.mpr
          ⟨hA, roCone_mem_ro hpar2, (roPoset_le.mp hA_le_2).2.2.trans hA₂s⟩)⟩
      rwa [roPreFilter_roFilter_eq hG] at h1
    by_cases h1d : δ ∈ dom u
    · by_cases h2d : δ ∈ dom u'
      · have he1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn h1d))).2
        have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
          (pair_apply_mem (mem_pool.mp hu').fn h2d))).2
        have hT_sub1 : val (roFilter P_n G) τ ⊆ val (normFilter P_n G) (apply X (apply u δ)) := by
          rw [← val_laverToNicePool P_n hG (apply_mem_codomain L.indexes.1 he1)]
          exact ((forced_fanSub_iff (hq := hA) (hσ := hτ) (hτ := hτ₁)).mp hf_sub1 _ hGr hAG).trans
            ((forced_fanSub_iff (hq := hA₁) (hσ := hτ₁)
              (hτ := laverToNicePool_mem_nicePool P_n
                ((mem_laverNiceB (normPoset P_n).P_mem).mp
                  (apply_mem_codomain L.indexes.1 he1)).1)).mp
              (hδ₁ h1d).2 _ hGr (hGr.upward hAG hA₁ hA_le_1))
        have hT_sub2 : val (roFilter P_n G) τ ⊆ val (normFilter P_n G) (apply X (apply u' δ)) := by
          rw [← val_laverToNicePool P_n hG (apply_mem_codomain L.indexes.1 he2)]
          exact ((forced_fanSub_iff (hq := hA) (hσ := hτ) (hτ := hτ₂)).mp hf_sub2 _ hGr hAG).trans
            ((forced_fanSub_iff (hq := hA₂) (hσ := hτ₂)
              (hτ := laverToNicePool_mem_nicePool P_n
                ((mem_laverNiceB (normPoset P_n).P_mem).mp
                  (apply_mem_codomain L.indexes.1 he2)).1)).mp
              (hδ₂ h2d).2 _ hGr (hGr.upward hAG hA₂ hA_le_2))
        have hTP_r := (fanCondReq.forced_iff hUn
          ⟨check_mem R_n.one_mem (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hst),
            isName_check R_n.one_mem_P st⟩
          ⟨check_mem R_n.one_mem (empty_mem _), isName_check R_n.one_mem_P ∅⟩
          (name_of_mem_nicePool hτ) hA).mp hfc _ hGr hAG
        rw [val_check hGr.one_mem st, val_check hGr.one_mem ∅] at hTP_r
        have hTP_ro := ((fanCondReq_iff (hUn.value hGr)
          ((name_of_mem_nicePool hτ).value hGr)).mp hTP_r).2.1
        have hTP : val (roFilter P_n G) τ ∈ (L.fan.system hGn).poset.P := by
          have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
              W₁ = W₂ → ∀ {u₁ u₂ t_v} (hm1 : u₁ ∈ W₁) (hm2 : u₂ ∈ W₂)
              (hf1 : IsFamily W₁ u₁) (hf2 : IsFamily W₂ u₂), u₁ = u₂ →
              t_v ∈ (familySystem hm1 hf1).poset.P → t_v ∈ (familySystem hm2 hf2).poset.P := by
            rintro _ _ _ _ rfl _ _ _ _ _ _ _ rfl; exact id
          exact aux ((ro_generic_of hG).2.trans (genericExtension_normFilter_eq hG).symm)
            (hUn.value hGr) (L.fan.toName.value hGn) (hfam _ hGr) (L.fan.filters _ hGn)
            (hU_eq G hG).symm hTP_ro
        obtain ⟨e₃, he₃, he₃_eq⟩ := fan_table_rep L hGn hTP
        obtain ⟨x₁, hx₁G, hxr₁⟩ := (L.row_truth hGn he₃ he1).mp (he₃_eq ▸ hT_sub1)
        obtain ⟨x₂, hx₂G, hxr₂⟩ := (L.row_truth hGn he₃ he2).mp (he₃_eq ▸ hT_sub2)
        obtain ⟨p₁, hp₁G, rfl⟩ := hx₁G; obtain ⟨p₂, hp₂G, rfl⟩ := hx₂G
        obtain ⟨r₁', hr₁'G, hr₁a, hr₁b⟩ := hG.directed hpu_G hpu'_G
        obtain ⟨r₂', hr₂'G, hr₂1, hr₂2⟩ := hG.directed hp₁G hp₂G
        obtain ⟨r₃, hr₃G, hr₃a, hr₃b⟩ := hG.directed hr₁'G hr₂'G
        obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₃G)
        have hpt_m : ∀ {p_x e_x}, p_x ∈ P_n.P → P_n.Le (ZFSet.pair b w) p_x →
            ∀ hex : e_x ∈ entries s.middle.carrier true,
            ZFSet.pair (normElem P_n.one p_x) (ZFSet.pair e₃ e_x) ∈
              row s.middle.carrier (normPoset P_n).P (normPoset P_n).le X true →
            PairTest (S'.books n) δ b w e₃ e_x := fun px hle hex hrow ↦
          (htest_iff b hb w hw e₃ he₃ _ hex).mpr
            ((L.row_iff (mem_normDom.mpr ⟨_, hG.subset hr₃G, rfl⟩) he₃ hex).mpr
              fun G₂ hG₂ hm ↦ (L.row_iff (mem_normDom.mpr ⟨_, px, rfl⟩) he₃ hex).mp hrow G₂ hG₂
                (hG₂.upward hm (mem_normDom.mpr ⟨_, px, rfl⟩)
                  ((normPoset_le (hG.subset hr₃G) px).mpr hle)))
        have hle_1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
          hb hw ha hu he₃ (hr₃a.trans hr₁a)
          (fun _ ↦ hpt_m (hG.subset hp₁G) (hr₃b.trans hr₂1) he1 hxr₁)
        have hle_2 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
          hb hw ha' hu' he₃ (hr₃a.trans hr₁b)
          (fun _ ↦ hpt_m (hG.subset hp₂G) (hr₃b.trans hr₂2) he2 hxr₂)
        exact ⟨_, hle_1.mem_left, hle_1, hle_2⟩
      · obtain ⟨r₁', hr₁'G, hr₁a, hr₁b⟩ := hG.directed hpu_G hpu'_G
        obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₁'G)
        have he1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn h1d))).2
        have hpt1 : PairTest (S'.books n) δ b w (apply u δ) (apply u δ) :=
          (htest_iff b hb w hw _ he1 _ he1).mpr
            ((L.row_iff (mem_normDom.mpr ⟨_, hG.subset hr₁'G, rfl⟩) he1 he1).mpr
              fun _ _ _ _ hx ↦ hx)
        have hle_1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
          hb hw ha hu he1 hr₁a (fun _ ↦ hpt1)
        exact ⟨_, hle_1.mem_left, hle_1,
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
            hb hw ha' hu' he1 hr₁b (fun h ↦ (h2d h).elim)⟩
    · obtain ⟨r₁', hr₁'G, hr₁a, hr₁b⟩ := hG.directed hpu_G hpu'_G
      obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₁'G)
      have he_ch : ∃ e ∈ entries s.middle.carrier true,
          (δ ∈ dom u' → PairTest (S'.books n) δ b w e (apply u' δ)) := by
        by_cases h2d : δ ∈ dom u'
        · have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
            (pair_apply_mem (mem_pool.mp hu').fn h2d))).2
          exact ⟨apply u' δ, he2, fun _ ↦ (htest_iff b hb w hw _ he2 _ he2).mpr
            ((L.row_iff (mem_normDom.mpr ⟨_, hG.subset hr₁'G, rfl⟩) he2 he2).mpr
              fun _ _ _ _ hx ↦ hx)⟩
        · exact ⟨ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr
            ⟨omega_subset_aleph1In ZFSet.omega_zero, omega_subset_aleph1In ZFSet.omega_zero⟩,
            fun h ↦ (h2d h).elim⟩
      obtain ⟨e, he, hpt2⟩ := he_ch
      have hle_1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
        hb hw ha hu he hr₁a (fun h ↦ (h1d h).elim)
      exact ⟨_, hle_1.mem_left, hle_1,
        le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha' hu' he hr₁b hpt2⟩
  · -- Density in `roPoset Q`.
    intro B hB
    obtain ⟨z, hzB⟩ := ro_nonempty hB
    have hzQ := (mem_roCarrier.mp hB).2.1 hzB
    obtain ⟨A, hA, st, hst, τ, hτ, rfl, hfc⟩ := mem_fanCarrier.mp hzQ
    obtain ⟨p₀, hp₀A⟩ := ro_nonempty hA
    obtain ⟨G, hG, hp₀G⟩ := exists_generic s.middle P_n ((mem_roCarrier.mp hA).2.1 hp₀A)
    have hGn := normFilter_generic hG
    have hGr := (ro_generic_of hG).1
    have hAG : A ∈ roFilter P_n G := ⟨hA, p₀, hp₀G, hp₀A⟩
    have hTP_r := (fanCondReq.forced_iff hUn
      ⟨check_mem R_n.one_mem (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hst),
        isName_check R_n.one_mem_P st⟩
      ⟨check_mem R_n.one_mem (empty_mem _), isName_check R_n.one_mem_P ∅⟩
      (name_of_mem_nicePool hτ) hA).mp hfc _ hGr hAG
    rw [val_check hGr.one_mem st, val_check hGr.one_mem ∅] at hTP_r
    obtain ⟨_, hTP_ro, hst_ro⟩ := (fanCondReq_iff (hUn.value hGr)
      ((name_of_mem_nicePool hτ).value hGr)).mp hTP_r
    have hTP : val (roFilter P_n G) τ ∈ (L.fan.system hGn).poset.P := by
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {u₁ u₂ t_v} (hm1 : u₁ ∈ W₁) (hm2 : u₂ ∈ W₂)
          (hf1 : IsFamily W₁ u₁) (hf2 : IsFamily W₂ u₂), u₁ = u₂ →
          t_v ∈ (familySystem hm1 hf1).poset.P → t_v ∈ (familySystem hm2 hf2).poset.P := by
        rintro _ _ _ _ rfl _ _ _ _ _ _ _ rfl; exact id
      exact aux ((ro_generic_of hG).2.trans (genericExtension_normFilter_eq hG).symm)
        (hUn.value hGr) (L.fan.toName.value hGn) (hfam _ hGr) (L.fan.filters _ hGn)
        (hU_eq G hG).symm hTP_ro
    obtain ⟨hTl, s₀, hs₀⟩ := (L.fan.system hGn).mem_poset.mp hTP
    obtain ⟨idx, hidx, hmidx⟩ := L.numbering.onto s₀ (hTl.2.1 hs₀.1)
    have hidx_l : idx ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx
    obtain ⟨σ, hσ, hσg, hσeq⟩ := L.fan.represent L.top hGn hTP (hmidx.symm ▸ hs₀)
    obtain ⟨ξ, hξ, hξeq⟩ := L.indexes.2.2 idx hidx_l σ hσ hσg
    let e := ZFSet.pair idx ξ
    have he : e ∈ entries s.middle.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx_l, hξ⟩
    have hnice := apply_mem_codomain L.indexes.1 he
    have hτe_m := laverToNicePool_mem_nicePool P_n
      ((mem_laverNiceB (normPoset P_n).P_mem).mp hnice).1
    have hsub_eq : val (roFilter P_n G) (laverToNicePool P_n (apply X e)) ⊆
        val (roFilter P_n G) τ := by
      rw [val_laverToNicePool P_n hG hnice, hξeq, hσeq]
    obtain ⟨r_eq, hr_eqG, hf_sub⟩ :=
      (fanSubReq.truth (name_of_mem_nicePool hτe_m) (name_of_mem_nicePool hτ)
        ⟨check_mem R_n.one_mem (empty_mem _), isName_check R_n.one_mem_P ∅⟩
        ⟨check_mem R_n.one_mem (empty_mem _), isName_check R_n.one_mem_P ∅⟩ hGr).mp hsub_eq
    obtain ⟨C, hC, hCA, hCr⟩ := hGr.directed hAG hr_eqG
    obtain ⟨q, hqC⟩ := ro_nonempty hC.1
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp ((mem_roCarrier.mp hC.1).2.1 hqC)
    obtain ⟨hp', _⟩ := le_insert_entry_iet (S'.iters n) hδ ha hu he
    refine ⟨ZFSet.pair a (insert (ZFSet.pair δ e) u), hp', ?_⟩
    rw [hf_app _ hp']
    refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem _ hp') (hraw_ne _ hp'), hB, ?_⟩
    have hsub_raw : ∀ z' ∈ rawFanMap S' n m U_ro X hUn hfam
        (ZFSet.pair a (insert (ZFSet.pair δ e) u)), z' ∈ B := fun z' hz' ↦ by
      obtain ⟨hz'Q, _, _, _, _, heq', A', hA', hA's, st', hst', τ', hτ', rfl, hδf⟩ :=
        ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hz'; exact hz')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      rw [restrict_insert_self_iet hu] at hA's
      rw [apply_insert_self_iet hu] at hδf
      obtain ⟨hst_sub, hfs'⟩ := hδf (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
      have hA'C : R_n.Le A' C := roPoset_le.mpr ⟨hA', hC.1, hA's.trans (roCone_sub_of_mem hC.1 hqC)⟩
      refine ro_down hB hzB (fanProd_le_iff.mpr ⟨hz'Q, hzQ, A', hA', st', hst', τ', hτ',
        A, hA, st, hst, τ, hτ, rfl, rfl, hA'C.trans hCA, ?_, ?_⟩)
      · rw [Capture.Trace.unpack_pair] at hst_sub
        have hst_sub' : s₀ ⊆ st' := hmidx.symm ▸ hst_sub
        have hW_eq : (s.middle.extend (normPoset P_n) hGn).carrier =
            (s.middle.extend R_n hGr).carrier :=
          (genericExtension_normFilter_eq hG).trans (ro_generic_of hG).2.symm
        have hst_r := (fanCondReq_iff (hUn.value hGr)
          ((name_of_mem_nicePool hτ).value hGr)).mpr ⟨hfam _ hGr, hTP_ro, hst_ro⟩
        have hst_n : fanCondReq.test (s.middle.extend (normPoset P_n) hGn).carrier
            (val (normFilter P_n G) U) st ∅ (val (roFilter P_n G) τ) := by
          rw [hU_eq G hG]
          have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
              W₁ = W₂ → ∀ a b c d, fanCondReq.test W₁ a b c d → fanCondReq.test W₂ a b c d := by
            intro W₁ W₂ _ _ he; subst he; exact fun _ _ _ _ h ↦ h
          exact hcast hW_eq.symm _ _ _ _ hst_r
        have hst_sys := ((fanCondReq_iff (L.fan.toName.value hGn)
          (hW_eq.symm ▸ (name_of_mem_nicePool hτ).value hGr)).mp hst_n).2.2
        rcases hst_sys.2.1 s₀ hs₀.1 with hle | hge
        · exact (fan_stem_mono hTl hTl hs₀ hst_sys (fun _ h ↦ h)).trans hst_sub'
        · exact hge.trans hst_sub'
      · exact (forced_fanSub_iff (hq := hA') (hσ := hτ') (hτ := hτ)).mpr fun Hr hHr hA'H ↦
          ((forced_fanSub_iff (hq := hA') (hσ := hτ') (hτ := hτe_m)).mp hfs' Hr hHr hA'H).trans
            ((forced_fanSub_iff (hq := hr_eqG.1) (hσ := hτe_m) (hτ := hτ)).mp hf_sub Hr hHr
              (hHr.upward hA'H hr_eqG.1 (hA'C.trans hCr)))
    have := roClose_eq_of_regular (mem_roCarrier.mp hB).2.1 (mem_roCarrier.mp hB).2.2.2
    rw [← this]; exact roClose_mono hsub_raw

end TopologyByExample.Forcing.CaptureWideModels
