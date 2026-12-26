/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Tree
public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Model.Countable

/-!
# Failure of the continuum hypothesis

Cohen's theorem: adding `ω₂` Cohen reals to a countable transitive model gives an extension in which
the continuum hypothesis fails. Hence it fails in some countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

omit [TransitiveModel M] in
/-- Given a finite set `d` in `M` and two indices `α, β`, there exists `n : ℕ` such that neither
`(α, n)` nor `(β, n)` lies in `d`. -/
theorem exists_nat_notMem_pair_dom {d : ZFSet.{u}} (hfin : IsFiniteIn M d)
    (α β : ZFSet.{u}) :
    ∃ n : ℕ, ZFSet.pair α (zfNat.{u} n) ∉ d ∧ ZFSet.pair β (zfNat.{u} n) ∉ d := by
  obtain ⟨k, f, _, hfI, hfS⟩ := hfin
  open Classical in
  let bound : Fin k → ℕ := fun i =>
    if h : ∃ n : ℕ, apply f (zfNat.{u} i.val) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i.val) = ZFSet.pair β (zfNat.{u} n) then
      Classical.choose h
    else 0
  let N := (Finset.univ.sup bound) + 1
  have hle : ∀ i : Fin k, bound i < N := fun i =>
    Nat.lt_succ_of_le (Finset.le_sup (f := bound) (Finset.mem_univ i))
  refine ⟨N, fun hα => ?_, fun hβ => ?_⟩
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hα
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inl happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hβ
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inr happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega

/-- For distinct `α ≠ β ∈ κ`, the set of Cohen conditions distinguishing the `α`-th and `β`-th
Cohen reals is in `M` and dense in `cohenPoset M κ hκM`. -/
theorem cohenPoset_dense_diff {κ α β : ZFSet.{u}} (hκM : κ ∈ M)
    (hα : α ∈ κ) (hβ : β ∈ κ) (hne : α ≠ β) :
    let D := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) (cohenPoset M κ hκM).P
    D ∈ M ∧ (cohenPoset M κ hκM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans hκM hα
  have hβM : β ∈ M := hTrans hκM hβ
  have h0M : zfNat.{u} 0 ∈ M := hTrans zfNat_two_mem zfNat_zero_mem_two
  have h1M : zfNat.{u} 1 ∈ M := hTrans zfNat_two_mem zfNat_one_mem_two
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        (∃ u ∈ M, u = ZFSet.pair α n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ p) ∧
        (∃ v ∈ M, v = ZFSet.pair β n ∧ ZFSet.pair v (zfNat.{u} 0) ∈ p)) :=
      (DefinablePred.bex_const hTrans TransitiveModel.omega_mem
        ((DefinablePred.ex
          (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hαM).toDefinable.and
            ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h1M).toDefinable)).and
          (DefinablePred.ex
            (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hβM).toDefinable.and
              ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h0M).toDefinable)))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun hn => ?_
      have hnM := hTrans TransitiveModel.omega_mem hn
      exact and_congr
        ⟨fun ⟨u, _, hu, hmem⟩ => hu ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hαM hnM, rfl, hmem⟩⟩
        ⟨fun ⟨v, _, hv, hmem⟩ => hv ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hβM hnM, rfl, hmem⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (cohenPoset M κ hκM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
  obtain ⟨n, hαn, hβn⟩ := exists_nat_notMem_pair_dom hpFin α β
  have hnw : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
  have hnM : zfNat.{u} n ∈ M := hTrans TransitiveModel.omega_mem hnw
  let u := ZFSet.pair α (zfNat.{u} n)
  let v := ZFSet.pair β (zfNat.{u} n)
  have huv : u ≠ v := fun h => hne (ZFSet.pair_inj.mp h).1
  have huM : u ∈ M := TransitiveModel.pair_mem hαM hnM
  have hvM : v ∈ M := TransitiveModel.pair_mem hβM hnM
  let q := insert (ZFSet.pair u (zfNat.{u} 1)) (insert (ZFSet.pair v (zfNat.{u} 0)) p)
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM h1M)
    (TransitiveModel.insert_mem (TransitiveModel.pair_mem hvM h0M) hpM)
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨u, zfNat.{u} 1, rfl⟩
      · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
        · exact ⟨v, zfNat.{u} 0, rfl⟩
        · exact hpFn.1 z h''
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp h2).2.symm
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1).elim
          · exact (hαn (mem_dom.mpr ⟨b₂, h2⟩)).elim
      · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
          rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1.symm).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · exact (ZFSet.pair_inj.mp h2).2.symm
            · exact (hβn (mem_dom.mpr ⟨b₂, h2⟩)).elim
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hαn (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
              exact (hβn (mem_dom.mpr ⟨b₁, h1⟩)).elim
            · exact hpFn.2 a b₁ b₂ h1 h2
  have hdomq : dom q = insert u (insert v (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    constructor
    · rintro ⟨y, ⟨rfl, _⟩ | ⟨rfl, _⟩ | hp⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨y, hp⟩)
    · rintro (rfl | rfl | ⟨y, hp⟩)
      · exact ⟨zfNat.{u} 1, Or.inl ⟨rfl, rfl⟩⟩
      · exact ⟨zfNat.{u} 0, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
      · exact ⟨y, Or.inr (Or.inr hp)⟩
  have hqP : q ∈ (cohenPoset M κ hκM).P := by
    rw [mem_cohenPoset_P hκM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isFiniteIn_insert huM
      (TransitiveModel.insert_mem hvM (dom_mem hpM)) (isFiniteIn_insert hvM (dom_mem hpM) hpFin)⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hnw⟩, zfNat_one_mem_two⟩
    · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hnw⟩, zfNat_zero_mem_two⟩
      · exact hpsub h''
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, zfNat.{u} n, hnw, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
  have hpq : p ⊆ q := fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)
  exact ⟨q, hqD, (cohenPoset_le_iff hκM).mpr ⟨hqP, hpP, hpq⟩⟩

/-- **Cohen's Theorem (`¬ CH` in a generic extension):** forcing with `Add(ω, ω₂^M)` over a
countable transitive model `M` produces a generic extension `M[G]` in which `CH` fails. -/
theorem cohenPoset_not_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ CHIn (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let κ := aleph2In M.carrier
  let poset := cohenPoset M.carrier κ aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem aleph2In_mem
  have h1MG : zfNat.{u} 1 ∈ MG := hTransMG hWMG (zfNat_mem_omega 1)
  -- `F = ⋃₀ G ∈ MG` is a partial function `(κ × ω) ⇀ 2`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff aleph2In_mem).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff aleph2In_mem).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Build the map `α ↦ { n ∈ ω | ((α, n), 1) ∈ F }` from `κ` into `powersetIn MG ω`.
  let realOf : ZFSet.{u} → ZFSet.{u} := fun α =>
    ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) ZFSet.omega
  have hRealMem : ∀ α ∈ κ, realOf α ∈ MG := by
    intro α hα
    have hαMG := hTransMG hκMG hα
    have hP : Definable1 MG (fun n => ∃ u ∈ MG, u = ZFSet.pair α n ∧
        ZFSet.pair u (zfNat.{u} 1) ∈ F) :=
      (DefinablePred.ex
        (((Delta0Pred.isPair hTransMG hNeMG 0 2 1).spec hαMG).toDefinable.and
          ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 MG (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) := by
      refine hP.of_iff fun ρ hρ => ?_
      exact ⟨fun ⟨u, _, hu, hm⟩ => by simpa [hu] using hm,
        fun hm => ⟨_, TransitiveModel.pair_mem hαMG (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hWMG
  have hRealDef : Definable2 MG (fun α a => a = realOf α) := by
    have h1 : DefinablePred MG (fun ρ =>
        (∀ n ∈ ρ 1, n ∈ ZFSet.omega ∧
          ∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ∧
        (∀ n ∈ ZFSet.omega,
          (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) → n ∈ ρ 1)) :=
      ((DefinablePred.ball hTransMG 1
        ((Delta0Pred.mem_const hWMG 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
              ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)))).and
      (DefinablePred.ball_const hTransMG hWMG
        ((DefinablePred.ex
          ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).imp
          (Delta0Pred.mem hNeMG 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine h1.of_iff fun ρ hρ => ?_
    have hex_iff : ∀ n ∈ ZFSet.omega,
        (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ↔
        ZFSet.pair (ZFSet.pair (ρ 0) n) (zfNat.{u} 1) ∈ F := fun n hn =>
      ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
        fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTransMG hWMG hn), rfl, hm⟩⟩
    constructor
    · rintro ⟨hf, hb⟩; ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => let ⟨hw, hu⟩ := hf n hn; ⟨hw, (hex_iff n hw).mp hu⟩,
        fun ⟨hw, hm⟩ => hb n hw ((hex_iff n hw).mpr hm)⟩
    · intro heq; rw [heq]
      exact ⟨fun n hn => let ⟨hw, hm⟩ := ZFSet.mem_sep.mp hn; ⟨hw, (hex_iff n hw).mpr hm⟩,
        fun n hw hu => ZFSet.mem_sep.mpr ⟨hw, (hex_iff n hw).mp hu⟩⟩
  obtain ⟨h, hhMG, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hκMG hRealMem hRealDef
  -- Show `h : κ ↪ powersetIn MG ω` is injective using `cohenPoset_dense_diff`.
  have hinj : HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨h, hhMG, ⟨fun z hz => ?_, fun α hα => ?_⟩, fun α hα β hβ a _ h1 h2 => ?_⟩
    · obtain ⟨α, a, rfl⟩ := hhFn.1 z hz
      have hακ : α ∈ κ := hhdom ▸ mem_dom.mpr ⟨a, hz⟩
      have ha : a = realOf α := (apply_eq_of_mem hhFn hz).symm.trans (hhapp α hακ)
      exact ZFSet.pair_mem_prod.mpr ⟨hακ,
        (TransitiveModel.mem_powersetIn hWMG).mpr ⟨ha ▸ hRealMem α hακ, ha ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨a, ha⟩ := mem_dom.mp (hhdom.symm ▸ hα)
      exact ⟨a, ha, fun a' ha' => hhFn.2 α a' a ha' ha⟩
    · by_contra hne
      have ha1 : a = realOf α := (apply_eq_of_mem hhFn h1).symm.trans (hhapp α hα)
      have ha2 : a = realOf β := (apply_eq_of_mem hhFn h2).symm.trans (hhapp β hβ)
      have hrealEq : realOf α = realOf β := ha1.symm.trans ha2
      obtain ⟨hDM, hDdense⟩ := cohenPoset_dense_diff (M := M.carrier) aleph2In_mem hα hβ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
      obtain ⟨_, n, hnw, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
      have h1F : ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
      have h0F : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
      have hnα : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnw, h1F⟩
      rw [hrealEq] at hnα
      have h1Fβ : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 1) ∈ F := (ZFSet.mem_sep.mp hnα).2
      exact zfNat_zero_ne_zfNat_one (hFFn.2 (ZFSet.pair β n) (zfNat.{u} 0) (zfNat.{u} 1) h0F h1Fβ)
  -- CCC preserves `ω₁` and `ω₂`, so `CHIn MG` would give `ω₂^{M[G]} ↪ ω₁^{M[G]}`, contradiction!
  intro hCH
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have h1eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2eq : aleph2In MG = κ := ccc_aleph2In_eq M poset hccc hG
  have hinj2 : HasInjectionIn MG (aleph2In MG) (aleph1In MG) :=
    hasInjectionIn_trans (aleph2In_mem (M := MG))
      (TransitiveModel.powersetIn_mem hWMG) (aleph1In_mem (M := MG)) (h2eq ▸ hinj) hCH
  exact not_hasInjectionIn_aleph2In_aleph1In (M := MG) hinj2

/-- Every countable transitive model of ZFC has a generic extension in which `CH` fails. -/
theorem exists_extension_not_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ¬ CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, cohenPoset_not_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis fails. -/
theorem exists_ctm_not_CH : ∃ M : CTM.{u}, ¬ CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hnotCH⟩ := exists_extension_not_CH M₀
  exact ⟨M₀.extend poset hG, hnotCH⟩

end TopologyByExample.Forcing
