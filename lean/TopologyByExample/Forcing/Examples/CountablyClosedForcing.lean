/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Countably Closed Forcing, `Add(ω₁, κ)`, and `ℵ₂`-cc Cardinal Bounds

Develops `IsCountablyClosedIn`, preservation of `CH` and normal binary Souslin trees,
the forcing poset `addOmega1Poset` (`Add(ω₁, κ)`), its `ℵ₂`-cc under `CH`, and the
cardinal bounds used for Models 5a and 5b, split out from
`CountablyClosedAndCardinals.lean` so proper forcing and iterated forcing models
compile in parallel with `FiniteSupport` and `MartinAxiom`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 2: Countably Closed Forcing, `Add(ω₁, κ)`, and Models 5a & 5b -/

section CountablyClosedForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A forcing poset `poset` in `M` is **countably closed** if every descending `ω`-sequence in
`poset.P` belonging to `M` has a lower bound in `poset.P`. -/
def IsCountablyClosedIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega poset.P,
    (∀ n ∈ ZFSet.omega, poset.Le (apply f (insert n n)) (apply f n)) →
    ∃ q ∈ poset.P, ∀ n ∈ ZFSet.omega, poset.Le q (apply f n)

/-- `IsCountablyClosedIn` is equivalent to `IsSigmaClosed` from `Preservation.lean`. -/
theorem isCountablyClosedIn_iff_isSigmaClosed (poset : ForcingPoset M) :
    IsCountablyClosedIn M poset ↔ IsSigmaClosed M poset := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  constructor
  · intro hC f hfM hfFunc hDesc
    obtain ⟨q, hqP, hqLe⟩ := hC f ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr ⟨hfM, hfFunc⟩)
      fun n hnW => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hDesc k
    exact ⟨q, hqP, fun k => hqLe (zfNat k) (zfNat_mem_omega k)⟩
  · intro hS f hfFuns hDesc
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hfFuns
    obtain ⟨q, hqP, hqLe⟩ := hS f hfM hfFunc (fun k => hDesc (zfNat k) (zfNat_mem_omega k))
    refine ⟨q, hqP, fun n hnW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hqLe k

/-- **No-New-Countable-Sequences Theorem**: countably closed forcing adds no new functions
`f : ω → a` for any ground-model set `a ∈ M`. -/
theorem countablyClosed_no_new_funs_omega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a : ZFSet.{u}} (haM : a ∈ M.carrier) :
    ∀ f ∈ TransitiveModel.funsIn (M.extend poset hG).carrier ZFSet.omega a, f ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have haMG : a ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem haM
  intro f hf
  obtain ⟨hfMG, hfFunc⟩ := (TransitiveModel.mem_funsIn TransitiveModel.omega_mem haMG).mp hf
  exact sigmaClosed_no_new_omega_seq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG haM hfMG hfFunc

/-- Countably closed forcing adds no new subsets of `ω`: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem countablyClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
  sigmaClosed_powersetIn_omega_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `ω₁`: `ω₁^{M[G]} = ω₁^M`. -/
theorem countablyClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `CH`. -/
theorem countablyClosed_preserves_chIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hCH : CHIn M.carrier) :
    CHIn (M.extend poset hG).carrier := by
  obtain ⟨f, hfM, hfInj⟩ := hCH
  refine ⟨f, subset_genericExtension poset hG.one_mem hfM, ?_⟩
  rw [countablyClosed_powersetIn_omega_eq M poset hClosed hG,
    countablyClosed_aleph1In_eq M poset hClosed hG]
  exact hfInj

/-! ### Preservation of Normal Binary Souslin Trees under Countably Closed Forcing -/

private theorem b2_definable2_forcesCheckMem (poset : ForcingPoset M) {τ : ZFSet.{u}}
    (hτM : τ ∈ M) :
    Definable2 M (fun q y => ForcesMem poset q (check poset.one y) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cy ∈ M, cy = check poset.one (ρ 1) ∧ ForcesMem poset (ρ 0) cy τ) :=
    (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFMτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, hEq, hF⟩ => by dsimp only at hEq hF ⊢; rw [← hEq]; exact hF,
     fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩

private theorem b2_empty_mem_souslinTree {T : ZFSet.{u}} (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T := by
  have hex : ∃ t, t ∈ T := by
    by_contra hno; push Not at hno
    apply hT.2.1; ext z; simp only [hno z, ZFSet.notMem_empty]
  obtain ⟨t, htT⟩ := hex
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  by_cases hα0 : α = ∅
  · subst hα0
    have ht0 : t = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨γ, hγ, _, _, _⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ht0 ▸ htT
  · have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
        (isOrdinal_aleph1In.mem hα1) with h | h | h
      · exact h
      · exact (hα0 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    have h0Dom : (∅ : ZFSet.{u}) ∈ dom t := by rw [dom_eq_of_isFunc htF]; exact h0α
    have hInit := hT.2.2.1 t htT ∅ h0Dom
    have hEq0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t = ∅ := by
      ext z; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, hγ, _⟩; exact hγ
    exact hEq0 ▸ hInit

/-- Reversed-inclusion forcing poset on a normal binary Souslin tree `T ∈ M` (top element `∅`). -/
private def b2TreePoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) :=
      (Delta0Pred.bex_const hTrans hTM (Delta0Pred.bex_const hTrans hTM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTM hTM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := b2_empty_mem_souslinTree hT
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, h1, hSub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨_, q'', _, r', hr', h2, hSub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hSub1 (hSub2 hx)⟩
  le_one := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, b2_empty_mem_souslinTree hT⟩,
      p, hp, ∅, b2_empty_mem_souslinTree hT, rfl, ZFSet.empty_subset p⟩

private theorem b2TreePoset_le_iff {T : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} :
    (b2TreePoset M hTM hT).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b2TreePoset M hTM hT).le ↔ _
  dsimp only [b2TreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, s', _, t', _, hEq, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hs, ht, hSub⟩
  · rintro ⟨hs, ht, hSub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hSub⟩

private theorem b2TreePoset_compat_iff {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} (hs : s ∈ T) (ht : t ∈ T) :
    (b2TreePoset M hTM hT).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨r, hrT, hrs, hrt⟩
    have hsr : s ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrs).2.2
    have htr : t ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrt).2.2
    obtain ⟨α, hα1, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ1, htF⟩ := hT.1 t ht
    obtain ⟨_, _, hrF⟩ := hT.1 r hrT
    have hFnR := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      have hγβ := (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hγα
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγβ
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · right; intro z hz
      obtain ⟨γ, hγβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      have hγα := (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hγβ
      obtain ⟨b', hγb', _⟩ := hsF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (htr hz) (hsr hγb')
      exact hbEq ▸ hγb'
  · rintro (h | h)
    · exact ⟨t, ht, (b2TreePoset_le_iff hTM hT).mpr ⟨ht, hs, h⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨ht, ht, fun _ x => x⟩⟩
    · exact ⟨s, hs, (b2TreePoset_le_iff hTM hT).mpr ⟨hs, hs, fun _ x => x⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨hs, ht, h⟩⟩

private theorem b2_extend_tree_antichain {T A : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hAM : A ∈ M) (hASub : A ⊆ T)
    (hAAnti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ A' ∈ M, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s ∈ A', ∀ t ∈ A', s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ x ∈ T, ∃ y ∈ A', x ⊆ y ∨ y ⊆ x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let tp := b2TreePoset M hTM hT
  let U := ZFSet.sep (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) T
  have hUM : U ∈ M := by
    have hP : Definable1 M (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) :=
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.subset hTrans hNe 0 1).not.and
          (Delta0Pred.subset hTrans hNe 1 0).not)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  obtain ⟨B, hBAnt, hBSubU, hBMax⟩ := exists_max_antichain_in_subset tp hUM ZFSet.sep_subset
  obtain ⟨hBM, hBAnti⟩ := (mem_antichainsIn tp).mp hBAnt
  refine ⟨A ∪ B, TransitiveModel.union_mem hAM hBM,
    fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
    fun x hx => by
      rcases ZFSet.mem_union.mp hx with h | h
      · exact hASub h
      · exact ZFSet.sep_subset (hBSubU h),
    fun s hs t ht hne hst => ?_, fun x hxT => ?_⟩
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAAnti s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBSubU htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBSubU hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ((b2TreePoset_compat_iff hTM hT
        (ZFSet.sep_subset (hBSubU hsB)) (ZFSet.sep_subset (hBSubU htB))).mpr (Or.inl hst))
  · by_cases hExA : ∃ a ∈ A, x ⊆ a ∨ a ⊆ x
    · obtain ⟨a, haA, hComp⟩ := hExA
      exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hComp⟩
    · push Not at hExA
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxT, fun a haA => ⟨(hExA a haA).2, (hExA a haA).1⟩⟩
      obtain ⟨b, hbB, hComp⟩ := hBMax x hxU
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        (b2TreePoset_compat_iff hTM hT hxT (ZFSet.sep_subset (hBSubU hbB))).mp hComp⟩

private theorem b2_souslin_level_and_below {T α : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hα1 : α ∈ aleph1In M) :
    let L := ZFSet.sep (fun t => dom t = α) T
    let B := ZFSet.sep (fun t => dom t ∈ α) T
    L ∈ M ∧ (∃ t, t ∈ L) ∧ IsCountableIn M L ∧ B ∈ M ∧ IsCountableIn M B := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  let B := ZFSet.sep (fun t => dom t ∈ α) T
  have hLM : L ∈ M := TransitiveModel.sep_mem_of_definable
    (((Delta0Pred.isDom hTrans hNe 1 0).spec hαM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, eq_comm]) hTM
  have hBM : B ∈ M := by
    have hP : Definable1 M (fun t => ∃ d ∈ α, d = dom t) :=
      (Delta0Pred.bex_const hTrans hαM (Delta0Pred.isDom hTrans hNe 1 0)).toDefinable
    exact TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ =>
      ⟨fun ⟨d, hd, hEq⟩ => hEq ▸ hd, fun h => ⟨dom (ρ 0), h, rfl⟩⟩) hTM
  have hLNe : ∃ t, t ∈ L := by
    have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree hT
    have hdom0 : dom (∅ : ZFSet.{u}) ⊆ α := fun z hz => by
      obtain ⟨y, hy⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hy).elim
    obtain ⟨s, hsT, hsDom, _⟩ := hT.2.2.2.2.1 ∅ h0T α hα1 hdom0
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsT, hsDom⟩⟩
  have hLevelCnt : ∀ β ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t = β) T) := by
    intro β hβ1
    have hβM : β ∈ M := hTrans aleph1In_mem hβ1
    have hLβM : ZFSet.sep (fun t => dom t = β) T ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, eq_comm]) hTM
    refine hT.2.2.2.2.2 _ hLβM ZFSet.sep_subset fun s hs t ht hne hst => hne ?_
    obtain ⟨hsT, hsDom⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨γs, _, hsF⟩ := hT.1 s hsT
    obtain ⟨γt, _, htF⟩ := hT.1 t htT
    have hEqs : γs = β := (dom_eq_of_isFunc hsF).symm.trans hsDom
    have hEqt : γt = β := (dom_eq_of_isFunc htF).symm.trans htDom
    subst hEqs; subst hEqt
    ext z; refine ⟨fun h => hst h, fun hzt => ?_⟩
    obtain ⟨δ, hδβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
    obtain ⟨b', hδb', _⟩ := hsF.2 δ hδβ
    have hbEq : b = b' := (isFunction_of_isFunc htF).2 δ b b' hzt (hst hδb')
    exact hbEq ▸ hδb'
  have hLCnt : IsCountableIn M L := hLevelCnt α hα1
  -- `B = ⋃_{β ∈ α} L_β` is a countable union of countable sets!
  have hBCnt : IsCountableIn M B := by
    let F := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
      pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β)
      (ZFSet.prod α (TransitiveModel.powersetIn M T))
    have hPTM := TransitiveModel.powersetIn_mem hTM
    have hFM : F ∈ M := by
      have hP : Definable1 M (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
          pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β) :=
        ((Delta0Pred.bex_const hTrans hαM (Delta0Pred.bex_const hTrans hPTM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.ball_const hTrans hTM
              ((Delta0Pred.mem hNe 0 1).iff
                (Delta0Pred.isDom hTrans hNe 0 2)))))).toDefinable).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, eq_comm]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hPTM)
    have hFFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M T) F := by
      refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
      have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
      have hβM := hTrans aleph1In_mem hβ1
      let Lβ := ZFSet.sep (fun t => dom t = β) T
      have hLβP : Lβ ∈ TransitiveModel.powersetIn M T :=
        (TransitiveModel.mem_powersetIn hTM).mpr
          ⟨TransitiveModel.sep_mem_of_definable
            (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ, eq_comm]) hTM, ZFSet.sep_subset⟩
      refine ⟨Lβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hLβP⟩,
        β, hβ, Lβ, hLβP, rfl, fun t ht => by simp [Lβ, ht]⟩, fun S hS => ?_⟩
      obtain ⟨_, β', _, S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
      ext t; rw [ZFSet.mem_sep]
      exact ⟨fun ht => ⟨hS'Sub ht, (hIff t (hS'Sub ht)).mp ht⟩,
        fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
    have hBSub : B ⊆ ZFSet.sUnion (ran F) := by
      intro t htB
      obtain ⟨htT, hdom⟩ := ZFSet.mem_sep.mp htB
      have hdomDom : dom t ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hdom
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hdomDom
      obtain ⟨_, _, _, _, _, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.mem_sUnion.mpr ⟨apply F (dom t), mem_ran.mpr ⟨dom t, hPair⟩,
        hSEq ▸ (hIff t htT).mpr rfl⟩
    have hRanCnt : IsCountableIn M (ran F) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hFM) hαM
        ⟨F, hFM, ⟨fun z hz => by
          obtain ⟨β, hβ, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hFFunc.2⟩,
          fun S hS => let ⟨β, hβS⟩ := mem_ran.mp hS
            ⟨β, (ZFSet.pair_mem_prod.mp (hFFunc.1 hβS)).1, hβS⟩⟩
        (isCountableIn_of_mem_aleph1In hα1)
    have hUCnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt fun S hS => by
        obtain ⟨β, hβS⟩ := mem_ran.mp hS
        obtain ⟨_, β', hβ', S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hSEq : S = ZFSet.sep (fun t => dom t = β) T := by
          ext t; rw [ZFSet.mem_sep]
          have hSub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
          exact ⟨fun ht => ⟨hSub ht, (hIff t (hSub ht)).mp ht⟩,
            fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
        rw [hSEq]; exact hLevelCnt β (isOrdinal_aleph1In.isTransitive _ hα1 hβ')
    exact isCountableIn_of_subset hBM (TransitiveModel.sUnion_mem (ran_mem hFM)) hBSub hUCnt
  exact ⟨hLM, hLNe, hLCnt, hBM, hBCnt⟩

private theorem b2_souslin_closure_step_cnt (poset : ForcingPoset M)
    {T p₀ S Y : ZFSet.{u}} (hTM : T ∈ M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r')
    (hSP : S ∈ TransitiveModel.powersetIn M poset.P) (hSCnt : IsCountableIn M S)
    (hSLe : ∀ r ∈ S, poset.Le r p₀) (hYP : Y ∈ TransitiveModel.powersetIn M poset.P)
    (hSt : ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ S ∨ ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :
    IsCountableIn M Y ∧ (∀ r ∈ Y, poset.Le r p₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hSP
  obtain ⟨hYM, hYSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hYP
  have hYLe : ∀ w ∈ Y, poset.Le w p₀ := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, _, s, hsA, hNext⟩
    · exact hSLe w hwS
    · have hsT := ((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA
      exact poset.le_trans (hNextSpec r (hSSub hrS) (hSLe r hrS) s hsT w (hYSub hwY) hNext).1
        (hSLe r hrS)
  let imgFam := ZFSet.sep (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
    IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w)
    (TransitiveModel.powersetIn M poset.P)
  have hImgM : imgFam ∈ M := by
    have hD : Definable1 M (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
        IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
      (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hPT
        ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (DefinablePred.ball_const hTrans poset.P_mem
            ((Delta0Pred.mem hNe 0 3).toDefinable.iff
              (DefinablePred.bex hTrans 1
                (hNextDef.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | n => n)))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPP
  have hZrMem : ∀ r ∈ S, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ imgFam := by
    intro r hrS A hAP hBest
    have hAM := ((TransitiveModel.mem_powersetIn hTM).mp hAP).1
    have hZrM : ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ M := by
      have hD : Definable1 M (fun w => ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM
          ((hNextDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).spec
            (hTrans hSM hrS))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    exact ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hZrM, ZFSet.sep_subset⟩,
        r, hrS, A, hAP, hBest, fun w hw => by simp only [ZFSet.mem_sep, hw, true_and]⟩
  have hImgSurj : HasSurjectionIn M S imgFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) (ZFSet.prod S imgFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
            ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hImgM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.mem hNe 0 2).toDefinable.iff
                    (DefinablePred.bex hTrans 1
                      (hNextDef.reindex
                        (fun | 0 => 4 | 1 => 0 | 2 => 1 | n => n)))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hSM hImgM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrS => ?_⟩, fun Z hZ => ?_⟩
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
      let Zr := ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P
      have hZrImg : Zr ∈ imgFam := hZrMem r hrS A hAP hBest
      refine ⟨Zr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZrImg⟩, r, hrS, Zr, hZrImg,
        rfl, A, hAP, hBest, fun w hw => by simp [Zr, hw]⟩, fun Z' hZ' => ?_⟩
      obtain ⟨_, _, _, Z'', hZ''Img, hEq, A', hA'P, hBest', hIff'⟩ := ZFSet.mem_sep.mp hZ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hA'Eq : A' = A := hUniq A' hA'P hBest'
      subst hA'Eq
      have hZ''Sub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp
        (ZFSet.mem_sep.mp hZ''Img).1).2
      ext w; rw [ZFSet.mem_sep]
      exact ⟨fun hw => ⟨hZ''Sub hw, (hIff' w (hZ''Sub hw)).mp hw⟩,
        fun ⟨hwP, hEx⟩ => (hIff' w hwP).mpr hEx⟩
    · obtain ⟨_, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨r, hrS, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZ⟩, r, hrS, Z, hZ, rfl, A, hAP, hBest, hIff⟩⟩
  have hImgCnt : IsCountableIn M imgFam := isCountableIn_of_hasSurjectionIn hImgM hSM hImgSurj hSCnt
  have hEachCnt : ∀ Z ∈ imgFam, IsCountableIn M Z := by
    intro Z hZ
    obtain ⟨hZP, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
    obtain ⟨hZM, hZSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hZP
    obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hTM).mp hAP
    obtain ⟨A₀, hA₀P, _, hUniq₀, hA₀Cnt, hExNext₀⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
    have hAEq : A = A₀ := hUniq₀ A hAP hBest
    subst hAEq
    let fn := ZFSet.sep (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧ IsBestNext r s w)
      (ZFSet.prod A Z)
    have hfnM : fn ∈ M := by
      have hD : Definable1 M (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧
          IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hZM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            ((hNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
              (hTrans hSM hrS))))).of_iff fun _ _ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hAM hZM)
    refine isCountableIn_of_hasSurjectionIn hZM hAM ⟨fn, hfnM, ⟨ZFSet.sep_subset, fun s hsA => ?_⟩,
      fun w hwZ => ?_⟩ hA₀Cnt
    · obtain ⟨w, hwP, hwN⟩ := hExNext₀ s hsA
      have hwZ : w ∈ Z := (hIff w hwP).mpr ⟨s, hsA, hwN⟩
      refine ⟨w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩,
        fun w' hw' => ?_⟩
      obtain ⟨_, _, _, w'', hw''Z, hEq, hw''N⟩ := ZFSet.mem_sep.mp hw'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hNextSpec r (hSSub hrS) (hSLe r hrS) s (hASub hsA) w hwP hwN).2 w' (hZSub hw''Z) hw''N
    · obtain ⟨s, hsA, hwN⟩ := (hIff w (hZSub hwZ)).mp hwZ
      exact ⟨s, hsA, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩⟩
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion imgFam) :=
    isCountableIn_sUnion_of_isCountableIn hImgM hImgCnt hEachCnt
  have hYSubU : Y ⊆ S ∪ ZFSet.sUnion imgFam := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩
    · exact ZFSet.mem_union.mpr (Or.inl hwS)
    · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
        ⟨ZFSet.sep (fun w' => ∃ s' ∈ A, IsBestNext r s' w') poset.P,
          hZrMem r hrS A hAP hBest, ZFSet.mem_sep.mpr ⟨hYSub hwY, s, hsA, hNext⟩⟩))
  have hSU := TransitiveModel.union_mem hSM (TransitiveModel.sUnion_mem hImgM)
  have hSUCnt : IsCountableIn M (S ∪ ZFSet.sUnion imgFam) := by
    have hPairM := TransitiveModel.upair_mem hSM (TransitiveModel.sUnion_mem hImgM)
    have hEq : S ∪ ZFSet.sUnion imgFam = ZFSet.sUnion {S, ZFSet.sUnion imgFam} := by
      ext x; simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.sUnion_pair]
    rw [hEq]
    have hSingM := TransitiveModel.singleton_mem (TransitiveModel.sUnion_mem hImgM)
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert hSM hSingM
        (isFiniteIn_insert (TransitiveModel.sUnion_mem hImgM) (TransitiveModel.empty_mem M)
          isFiniteIn_empty))) fun Z hZ => ?_
    rcases ZFSet.mem_pair.mp hZ with rfl | rfl <;> assumption
  exact ⟨isCountableIn_of_subset hYM hSU hYSubU hSUCnt, hYLe⟩

private theorem b2_souslin_countable_closure (poset : ForcingPoset M)
    {T p₀ p : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r') :
    ∃ R ∈ M, R ⊆ poset.P ∧ p ∈ R ∧ (∀ r ∈ R, poset.Le r p₀) ∧
      (∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R) ∧
      ∃ α ∈ aleph1In M, ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, dom s ∈ α := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  let StepR (_ prev Y : ZFSet.{u}) : Prop :=
    ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)
  have hStepRDef : Definable3 M StepR := by
    have hP : DefinablePred M (fun ρ =>
        ∀ w ∈ poset.P, w ∈ ρ 2 ↔ (w ∈ ρ 1 ∨ ∃ r ∈ ρ 1, ∃ A ∈ TransitiveModel.powersetIn M T,
          IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((Delta0Pred.mem hNe 0 3).toDefinable.iff
          ((Delta0Pred.mem hNe 0 2).toDefinable.or
            (DefinablePred.bex hTrans 2
              (DefinablePred.bex_const hTrans hPT
                ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (DefinablePred.bex hTrans 0
                    (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))))
    exact hP.of_iff fun _ _ => by simp only [StepR]
  have hStepREx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ TransitiveModel.powersetIn M poset.P,
      ∃ Y ∈ TransitiveModel.powersetIn M poset.P, StepR n prev Y := by
    intro _ _ prev hprevP
    have hprevM : prev ∈ M := ((TransitiveModel.mem_powersetIn poset.P_mem).mp hprevP).1
    let Y := ZFSet.sep (fun w => w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) poset.P
    have hYM : Y ∈ M := by
      have hD : Definable1 M (fun w => w ∈ prev ∨ ∃ r ∈ prev,
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) :=
        ((Delta0Pred.mem_const hprevM 0).toDefinable.or
          (DefinablePred.bex_const hTrans hprevM
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.bex hTrans 0
                  (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    refine ⟨Y, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hYM, ZFSet.sep_subset⟩,
      fun w hw => by simp only [ZFSet.mem_sep, hw, true_and, Y]⟩
  have hpSingP : ({p} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M poset.P :=
    (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨TransitiveModel.singleton_mem (hTrans poset.P_mem hpP),
        fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hpP⟩
  obtain ⟨RSeq, hRSeqFuns, hRSeq0, hRSeqStep⟩ :=
    exists_omega_chain_of_step hPP hpSingP hStepRDef hStepREx
  obtain ⟨hRSeqM, hRSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPP).mp hRSeqFuns
  have hRnProps : ∀ n : ℕ, IsCountableIn M (apply RSeq (zfNat.{u} n)) ∧
      ∀ r ∈ apply RSeq (zfNat.{u} n), poset.Le r p₀ := by
    intro n; induction n with
    | zero =>
      have h0 : apply RSeq (zfNat.{u} 0) = {p} := hRSeq0
      rw [h0]
      exact ⟨isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hTrans poset.P_mem hpP))
          (isFiniteIn_insert (hTrans poset.P_mem hpP)
            (TransitiveModel.empty_mem M) isFiniteIn_empty),
        fun r hr => (ZFSet.mem_singleton.mp hr) ▸ hpp₀⟩
    | succ n ih =>
      exact b2_souslin_closure_step_cnt poset hTM hAntiDef hNextDef hAntiSpec hNextSpec
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega n)) ih.1 ih.2
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega (n + 1))) (hRSeqStep n)
  let R := ZFSet.sUnion (ran RSeq)
  have hRM : R ∈ M := TransitiveModel.sUnion_mem (ran_mem hRSeqM)
  have hRanCnt : IsCountableIn M (ran RSeq) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hRSeqM) hW
      ⟨RSeq, hRSeqM, ⟨fun z hz => by
        obtain ⟨n, hn, S, _, rfl⟩ := ZFSet.mem_prod.mp (hRSeqFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hRSeqFunc.2⟩,
        fun S hS => let ⟨n, hnS⟩ := mem_ran.mp hS
          ⟨n, (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1, hnS⟩⟩ isCountableIn_omega
  have hRCnt : IsCountableIn M R :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hRSeqM) hRanCnt fun S hS => by
      obtain ⟨nW, hnS⟩ := mem_ran.mp hS
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS]; exact (hRnProps n).1
  have hRSub : R ⊆ poset.P := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨n, hnS⟩ := mem_ran.mp hSR
    exact ((TransitiveModel.mem_powersetIn poset.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).2).2 hrS
  have hpR : p ∈ R := ZFSet.mem_sUnion.mpr ⟨apply RSeq ∅, mem_ran.mpr ⟨∅,
    pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
      (by rw [dom_eq_of_isFunc hRSeqFunc]; exact ZFSet.omega_zero)⟩,
    hRSeq0 ▸ ZFSet.mem_singleton.mpr rfl⟩
  have hRLe : ∀ r ∈ R, poset.Le r p₀ := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    exact (hRnProps n).2 r hrS
  have hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R := by
    intro r hrR A hAP hBest s hsA r' hr'P hNext
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hrR
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    have hr'Next : r' ∈ apply RSeq (zfNat (n + 1)) :=
      (hRSeqStep n r' hr'P).mpr (Or.inr ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩)
    exact ZFSet.mem_sUnion.mpr ⟨apply RSeq (zfNat (n + 1)), mem_ran.mpr ⟨zfNat (n + 1),
      pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
        (by rw [dom_eq_of_isFunc hRSeqFunc]; exact zfNat_mem_omega (n + 1))⟩, hr'Next⟩
  -- Collect all `A(r)` for `r ∈ R`, show their union is countable, and bound their domains in `ω₁`.
  let antiFam := ZFSet.sep (fun A => ∃ r ∈ R, IsBestAnti r A) (TransitiveModel.powersetIn M T)
  have hAFamM : antiFam ∈ M := by
    have hD : Definable1 M (fun A => ∃ r ∈ R, IsBestAnti r A) :=
      (DefinablePred.bex_const hTrans hRM
        (hAntiDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPT
  have hAFamCnt : IsCountableIn M antiFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam, pr = ZFSet.pair r A ∧ IsBestAnti r A)
      (ZFSet.prod R antiFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam,
          pr = ZFSet.pair r A ∧ IsBestAnti r A) :=
        (DefinablePred.bex_const hTrans hRM (DefinablePred.bex_const hTrans hAFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hRM hAFamM)
    refine isCountableIn_of_hasSurjectionIn hAFamM hRM ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrR => ?_⟩,
      fun A hA => ?_⟩ hRCnt
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have hAF : A ∈ antiFam := ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩
      refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hAF⟩, r, hrR, A, hAF, rfl,
        hBest⟩, fun A' hA' => ?_⟩
      obtain ⟨_, _, _, A'', hA''F, hEq, hBest'⟩ := ZFSet.mem_sep.mp hA'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hUniq A' (ZFSet.mem_sep.mp hA''F).1 hBest'
    · obtain ⟨_, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      exact ⟨r, hrR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hA⟩, r, hrR, A, hA, rfl,
        hBest⟩⟩
  let allNodes := ZFSet.sUnion antiFam
  have hNodesM : allNodes ∈ M := TransitiveModel.sUnion_mem hAFamM
  have hNodesCnt : IsCountableIn M allNodes :=
    isCountableIn_sUnion_of_isCountableIn hAFamM hAFamCnt fun A hA => by
      obtain ⟨hAP, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      obtain ⟨A₀, _, _, hUniq, hA₀Cnt, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      rw [hUniq A hAP hBest]; exact hA₀Cnt
  let doms := ZFSet.sep (fun β => ∃ s ∈ allNodes, β = dom s) (aleph1In M)
  have hDomsM : doms ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.isDom hTrans hNe 0 1)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) aleph1In_mem
  have hDomsCnt : IsCountableIn M doms := by
    let g := ZFSet.sep (fun pr => ∃ s ∈ allNodes, ∃ β ∈ doms, pr = ZFSet.pair s β ∧ β = dom s)
      (ZFSet.prod allNodes doms)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.bex_const hTrans hDomsM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.isDom hTrans hNe 1 0)))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hNodesM hDomsM)
    refine isCountableIn_of_hasSurjectionIn hDomsM hNodesM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun β hβ => ?_⟩ hNodesCnt
    · obtain ⟨A, hAF, hsA⟩ := ZFSet.mem_sUnion.mp hs
      have hsT := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hAF).1).2 hsA
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s hsT
      have hDom1 : dom s ∈ aleph1In M := (dom_eq_of_isFunc hsF) ▸ hγ1
      have hDomD : dom s ∈ doms := ZFSet.mem_sep.mpr ⟨hDom1, s, hs, rfl⟩
      refine ⟨dom s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hDomD⟩, s, hs, dom s, hDomD,
        rfl, rfl⟩, fun β hβ => ?_⟩
      obtain ⟨_, _, _, β', _, hEq, hDom⟩ := ZFSet.mem_sep.mp hβ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hDom
    · obtain ⟨_, s, hs, hEq⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hβ⟩, s, hs, β, hβ, rfl, hEq⟩⟩
  obtain ⟨α, hα1, hαBound⟩ := exists_bound_of_isCountableIn_aleph1 hDomsM ZFSet.sep_subset hDomsCnt
  refine ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, fun r hrR A hAP hBest s hsA => ?_⟩
  have hsN : s ∈ allNodes := ZFSet.mem_sUnion.mpr ⟨A, ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩, hsA⟩
  obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA)
  exact hαBound (dom s) (ZFSet.mem_sep.mpr ⟨(dom_eq_of_isFunc hsF) ▸ hγ1, s, hsN, rfl⟩)

private theorem b2_souslin_chain_bound (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ R p α : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hRM : R ∈ M) (hRSub : R ⊆ poset.P) (hpR : p ∈ R) (hα1 : α ∈ aleph1In M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R)
    (hαAbove : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, dom s ∈ α)
    (hAntiAt : ∀ r ∈ R, ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
      (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x) ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextLe : ∀ r s r', IsBestNext r s r' →
      poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hLM, ⟨t₀, ht₀L⟩, hLCnt, _, _⟩ := b2_souslin_level_and_below hTM hT hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  obtain ⟨enum, hEnumFuns, hEnumRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hLM hLM (fun _ h => h) hLCnt ht₀L
  obtain ⟨hEnumM, hEnumFunc⟩ := (TransitiveModel.mem_funsIn hW hLM).mp hEnumFuns
  let StepChain (k prev nxt : ZFSet.{u}) : Prop :=
    ∃ t ∈ L, ZFSet.pair k t ∈ enum ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti prev A ∧ ∃ s ∈ A, s ⊆ t ∧ IsBestNext prev s nxt
  have hStepChainDef : Definable3 M StepChain :=
    (DefinablePred.bex_const hTrans hLM
      ((Delta0Pred.pair_mem_const hTrans hNe hEnumM 1 0).toDefinable.and
        (DefinablePred.bex_const hTrans hPT
          ((hAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
            (DefinablePred.bex hTrans 0
              ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
                (hNextDef.reindex (fun | 0 => 4 | 1 => 0 | 2 => 5 | n => n)))))))).of_iff
      fun _ _ => by simp only [StepChain, L, Function.comp_apply, envCons_zero, envCons_succ]
  have hStepChainEx : ∀ k ∈ ZFSet.omega.{u}, ∀ prev ∈ R, ∃ nxt ∈ R, StepChain k prev nxt := by
    intro k hkW prev hprevR
    have hkDom : k ∈ dom enum := by rw [dom_eq_of_isFunc hEnumFunc]; exact hkW
    let t := apply enum k
    have htL : t ∈ L := apply_mem_codomain hEnumFunc hkW
    have htT : t ∈ T := (ZFSet.mem_sep.mp htL).1
    have htDom : dom t = α := (ZFSet.mem_sep.mp htL).2
    obtain ⟨A, hAP, hBest, hMax, hExNext⟩ := hAntiAt prev hprevR
    obtain ⟨s, hsA, hComp⟩ := hMax t htT
    have hst : s ⊆ t := by
      rcases hComp with hts | hst
      · exfalso
        have hsDomα : dom s ∈ α := hαAbove prev hprevR A hAP hBest s hsA
        have hSubDom : dom t ⊆ dom s := fun x hx =>
          let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, hts hxy⟩
        exact ZFSet.mem_irrefl (dom s) (hSubDom (htDom.symm ▸ hsDomα))
      · exact hst
    obtain ⟨nxt, hnxtP, hnxtBest⟩ := hExNext s hsA
    exact ⟨nxt, hRClosed prev hprevR A hAP hBest s hsA nxt hnxtP hnxtBest,
      t, htL, pair_apply_mem (isFunction_of_isFunc hEnumFunc) hkDom, A, hAP, hBest, s, hsA, hst,
      hnxtBest⟩
  obtain ⟨rSeq, hrSeqFuns, hrSeq0, hrSeqStep⟩ :=
    exists_omega_chain_of_step hRM hpR hStepChainDef hStepChainEx
  obtain ⟨hrSeqM, hrSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hRM).mp hrSeqFuns
  have hrSeqPFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P rSeq :=
    ⟨fun z hz => by
      obtain ⟨k, hk, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hrSeqFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hRSub hr⟩, hrSeqFunc.2⟩
  obtain ⟨q, hqP, hqLe⟩ := hClosed rSeq ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr
    ⟨hrSeqM, hrSeqPFunc⟩) fun k hkW => by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      obtain ⟨_, _, _, _, _, _, s, _, _, hBestN⟩ := hrSeqStep n
      exact (hNextLe _ s _ hBestN).1
  refine ⟨q, hqP, hrSeq0 ▸ hqLe ∅ ZFSet.omega_zero, fun t htT htDom => ?_⟩
  have htRan : t ∈ ran enum := by rw [hEnumRan]; exact ZFSet.mem_sep.mpr ⟨htT, htDom⟩
  obtain ⟨kW, hkt⟩ := mem_ran.mp htRan
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hkt)).1
  obtain ⟨t', _, hkt', _, _, _, s, _, hst', hBestN⟩ := hrSeqStep k
  have htEq : t' = t := (isFunction_of_isFunc hEnumFunc).2 (zfNat k) t' t hkt' hkt
  subst htEq
  obtain ⟨y, hyT, hys, hyF⟩ := (hNextLe _ s _ hBestN).2
  exact ⟨y, hyT, fun z hz => hst' (hys hz),
    ForcesMem.mono hyF (hqLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1)))⟩

/-- Helper for `countablyClosed_preserves_souslin_tree`: Kunen V.7.12 density step inside `M`. -/
private theorem b2_countablyClosed_souslin_dense_step (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ p₀ p : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hτM : τ ∈ M)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    (hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧ ∃ α ∈ aleph1In M,
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  have hFM := b2_definable2_forcesCheckMem poset hτM
  obtain ⟨γP, hγPM, hγPOrd, eP, hePM, hePBij⟩ := exists_hasBijectionIn_ordinal poset.P_mem
  obtain ⟨γPT, hγPTM, hγPTOrd, ePT, hePTM, hePTBij⟩ := exists_hasBijectionIn_ordinal hPT
  -- Define canonical definable selectors `IsBestAnti` and `IsBestNext`.
  let GoodNext (r s r' : ZFSet.{u}) : Prop :=
    r' ∈ poset.P ∧ poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ
  have hGoodNextDef : Definable3 M GoodNext :=
    ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
      ((poset.delta0_le 2 0).toDefinable.and
        (DefinablePred.bex_const hTrans hTM
          ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
            (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [GoodNext, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestNext (r s r' : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γP, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' ∧
      ∀ η ∈ ξ, ∀ r'' ∈ poset.P, ZFSet.pair η r'' ∈ eP → ¬ GoodNext r s r''
  have hNextDef : Definable3 M IsBestNext :=
    (DefinablePred.bex_const hTrans hγPM
      ((Delta0Pred.pair_mem_const hTrans hNe hePM 0 3).toDefinable.and
        ((hGoodNextDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hePM 1 0).toDefinable.imp
                (hGoodNextDef.reindex
                  (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [IsBestNext, Function.comp_apply, envCons_zero, envCons_succ]
  let GoodAnti (r A : ZFSet.{u}) : Prop :=
    A ∈ TransitiveModel.powersetIn M T ∧
    (∀ s ∈ A, ∃ r' ∈ poset.P, GoodNext r s r') ∧
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
    (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x)
  have hGoodAntiDef : Definable2 M GoodAnti :=
    ((Delta0Pred.mem_const hPT 1).toDefinable.and
      ((DefinablePred.ball hTrans 1
        (DefinablePred.bex_const hTrans poset.P_mem
          (hGoodNextDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))).and
        ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball hTrans 2
          ((Delta0Pred.eq hNe 1 0).not.imp (Delta0Pred.subset hTrans hNe 1 0).not))).toDefinable.and
          (Delta0Pred.ball_const hTrans hTM (Delta0Pred.bex hTrans 2
            ((Delta0Pred.subset hTrans hNe 1 0).or
              (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable))).of_iff fun _ _ => by
      simp only [GoodAnti, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestAnti (r A : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γPT, ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A ∧
      ∀ η ∈ ξ, ∀ A' ∈ TransitiveModel.powersetIn M T, ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A'
  have hAntiDef : Definable2 M IsBestAnti :=
    (DefinablePred.bex_const hTrans hγPTM
      ((Delta0Pred.pair_mem_const hTrans hNe hePTM 0 2).toDefinable.and
        ((hGoodAntiDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans hPT
              ((Delta0Pred.pair_mem_const hTrans hNe hePTM 1 0).toDefinable.imp
                (hGoodAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff
      fun _ _ => by simp only [IsBestAnti, Function.comp_apply, envCons_zero, envCons_succ]
  -- Verify `hNextSpec` and `hAntiSpec`.
  have hExBestNext : ∀ r s, (∃ r' ∈ poset.P, GoodNext r s r') →
      ∃ r' ∈ poset.P, IsBestNext r s r' := by
    intro r s ⟨r₁, hr₁P, hr₁G⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γP, γ = ξ.rank ∧ ∃ r' ∈ poset.P, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξr₁⟩ := hePBij.2.2 r₁ hr₁P
      exact ⟨ξ.rank, ξ, hξ, rfl, r₁, hr₁P, hξr₁, hr₁G⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, r₀, hr₀P, hξ₀r₀, hr₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    refine ⟨r₀, hr₀P, ξ₀, hξ₀, hξ₀r₀, hr₀G, fun η hη r'' hr''P hηr'' hG'' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPOrd.isTransitive _ hξ₀ hη, rfl, r'', hr''P, hηr'', hG''⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
  have hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧ ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r' := by
    intro r _ _ s _ r' _ ⟨ξ, hξ, hξr', hG', hMin'⟩
    refine ⟨hG'.2.1, fun r'' hr''P ⟨ξ', hξ', hξ'r'', hG'', hMin''⟩ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPOrd.mem hξ') (hγPOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin' ξ' hlt r'' hr''P hξ'r'' hG'').elim
    · exact (isFunction_of_isFunc hePBij.1.1).2 ξ' r'' r' hξ'r'' hξr'
    · exact (hMin'' ξ hgt r' hG'.1 hξr' hG').elim
  have hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r') := by
    intro r hrP hrp₀
    let Er := ZFSet.sep (fun s => ∃ r' ∈ poset.P, GoodNext r s r') T
    have hErM : Er ∈ M := by
      have hD : Definable1 M (fun s => ∃ r' ∈ poset.P, GoodNext r s r') :=
        (DefinablePred.bex_const hTrans poset.P_mem
          ((hGoodNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
            (hTrans poset.P_mem hrP))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD hTM
    obtain ⟨A₁, hA₁Ant, hA₁Sub, hA₁Max⟩ :=
      exists_max_antichain_in_subset (b2TreePoset M hTM hT) hErM ZFSet.sep_subset
    obtain ⟨hA₁M, hA₁Anti⟩ := (mem_antichainsIn (b2TreePoset M hTM hT)).mp hA₁Ant
    have hA₁Good : GoodAnti r A₁ := by
      refine ⟨(TransitiveModel.mem_powersetIn hTM).mpr
          ⟨hA₁M, fun s hs => ZFSet.sep_subset (hA₁Sub hs)⟩,
        fun s hs => (ZFSet.mem_sep.mp (hA₁Sub hs)).2,
        fun s hs t ht hne hst => hA₁Anti.2 s hs t ht hne
          ((b2TreePoset_compat_iff hTM hT (ZFSet.sep_subset (hA₁Sub hs))
            (ZFSet.sep_subset (hA₁Sub ht))).mpr (Or.inl hst)),
        fun x hxT => ?_⟩
      obtain ⟨s, hsT, hxs, r', hr'P, hr'r, y, hyT, hys, hr'F⟩ := hDenseE r hrP hrp₀ x hxT
      have hsEr : s ∈ Er := ZFSet.mem_sep.mpr ⟨hsT, r', hr'P, hr'P, hr'r, y, hyT, hys, hr'F⟩
      obtain ⟨a, haA₁, hComp⟩ := hA₁Max s hsEr
      have haT := ZFSet.sep_subset (hA₁Sub haA₁)
      rcases (b2TreePoset_compat_iff hTM hT hsT haT).mp hComp with hsa | has
      · exact ⟨a, haA₁, Or.inl (fun z hz => hsa (hxs hz))⟩
      · exact ⟨a, haA₁, (b2TreePoset_compat_iff hTM hT hxT haT).mp
          ⟨s, hsT, (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, hxT, hxs⟩,
            (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, haT, has⟩⟩⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γPT, γ = ξ.rank ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
          ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξA₁⟩ := hePTBij.2.2 A₁ hA₁Good.1
      exact ⟨ξ.rank, ξ, hξ, rfl, A₁, hA₁Good.1, hξA₁, hA₁Good⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, A₀, hA₀P, hξ₀A₀, hA₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin₀ : ∀ η ∈ ξ₀, ∀ A' ∈ TransitiveModel.powersetIn M T,
        ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A' := fun η hη A' hA'P hηA' hG' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPTOrd.isTransitive _ hξ₀ hη, rfl, A', hA'P, hηA', hG'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : IsBestAnti r A₀ := ⟨ξ₀, hξ₀, hξ₀A₀, hA₀G, hMin₀⟩
    have hA₀M := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).1
    have hA₀SubT := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).2
    refine ⟨A₀, hA₀P, hBest₀, fun A' hA'P ⟨ξ', hξ', hξ'A', hG', hMin'⟩ => ?_,
      hT.2.2.2.2.2 A₀ hA₀M hA₀SubT hA₀G.2.2.1, fun s hsA₀ => hExBestNext r s (hA₀G.2.1 s hsA₀)⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPTOrd.mem hξ') (hγPTOrd.mem hξ₀) with hlt | rfl | hgt
    · exact (hMin₀ ξ' hlt A' hA'P hξ'A' hG').elim
    · exact (isFunction_of_isFunc hePTBij.1.1).2 ξ' A' A₀ hξ'A' hξ₀A₀
    · exact (hMin' ξ₀ hgt A₀ hA₀P hξ₀A₀ hA₀G).elim
  -- Run the countable closure to get `R` and level `α ∈ ω₁^M`, then descend along `T_α`.
  obtain ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, hαAbove⟩ :=
    b2_souslin_countable_closure poset hTM hT hpP hpp₀ hAntiDef hNextDef hAntiSpec hNextSpec
  obtain ⟨q, hqP, hqp, hqSpec⟩ := b2_souslin_chain_bound poset hClosed hTM hT hRM hRSub hpR hα1
    hAntiDef hNextDef hRClosed hαAbove
    (fun r hrR => by
      obtain ⟨A, hAP, hBest, _, _, hExNext⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have ⟨_, _, _, hG, _⟩ := hBest
      exact ⟨A, hAP, hBest, hG.2.2.2, hExNext⟩)
    (fun _ _ _ ⟨_, _, _, hG, _⟩ => ⟨hG.2.1, hG.2.2⟩)
  exact ⟨q, hqP, hqp, α, hα1, hqSpec⟩

private theorem b2_extend_tree_antichain_mg (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {T A : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hAMG : A ∈ (M.extend poset hG).carrier) (hASub : A ⊆ T)
    (hAAnti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ A' ∈ (M.extend poset hG).carrier, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s ∈ A', ∀ t ∈ A', s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ x ∈ T, ∃ y ∈ A', x ⊆ y ∨ y ⊆ x) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hTMG : T ∈ MG := subset_genericExtension poset hG.one_mem hTM
  have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree (M := M.carrier) hT
  let tpMG : ForcingPoset MG :=
    { P := T,
      le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T),
      one := ∅, P_mem := hTMG,
      le_mem := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTransMG hTMG (Delta0Pred.bex_const hTransMG hTMG
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).and
            (Delta0Pred.subset hTransMG hNeMG 0 1)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hTMG hTMG),
      one_mem := TransitiveModel.empty_mem MG, one_mem_P := h0T, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨_, _, hs, _, _, he1, hsub1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨_, _, _, _, hu, he2, hsub2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩, s, hs, u, hu, rfl,
          fun z hz => hsub1 (hsub2 hz)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0T⟩, s, hs, ∅, h0T, rfl, ZFSet.empty_subset s⟩ }
  have hCompIff : ∀ s ∈ T, ∀ t ∈ T, tpMG.Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht
    have hT_M := hT
    have : TransitiveModel M.carrier := M.model
    rw [← b2TreePoset_compat_iff hTM hT_M hs ht]
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      dsimp only [ForcingPoset.Le, tpMG] at h1 h2
      obtain ⟨_, _, _, _, _, he1, hs1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨_, _, _, _, _, he2, hs2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact ⟨r, hr, (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, hs, hs1⟩,
        (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, ht, hs2⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      have h1' : tpMG.Le r s := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hs⟩, r, hr, s, hs, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h1).2.2⟩
      have h2' : tpMG.Le r t := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩, r, hr, t, ht, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h2).2.2⟩
      exact ⟨r, hr, h1', h2'⟩
  let U := ZFSet.sep (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) T
  have hUMG : U ∈ MG := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.ball_const hTransMG hAMG
      ((Delta0Pred.subset hTransMG hNeMG 0 1).not.and
        (Delta0Pred.subset hTransMG hNeMG 1 0).not)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hTMG
  obtain ⟨B, hBAnt, hBSubU, hBMax⟩ := exists_max_antichain_in_subset tpMG hUMG ZFSet.sep_subset
  obtain ⟨hBMG, hBAnti⟩ := (mem_antichainsIn tpMG).mp hBAnt
  refine ⟨A ∪ B, TransitiveModel.union_mem hAMG hBMG,
    fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
    fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hASub h)
      (fun h => ZFSet.sep_subset (hBSubU h)),
    fun s hs t ht hne hst => ?_, fun x hxT => ?_⟩
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAAnti s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBSubU htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBSubU hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ((hCompIff s (ZFSet.sep_subset (hBSubU hsB)) t
        (ZFSet.sep_subset (hBSubU htB))).mpr (Or.inl hst))
  · by_cases hEx : ∃ a ∈ A, x ⊆ a ∨ a ⊆ x
    · obtain ⟨a, haA, hC⟩ := hEx; exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hC⟩
    · push Not at hEx
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxT, fun a haA => ⟨(hEx a haA).2, (hEx a haA).1⟩⟩
      obtain ⟨b, hbB, hComp⟩ := hBMax x hxU
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        (hCompIff x hxT b (ZFSet.sep_subset (hBSubU hbB))).mp hComp⟩

/-- **Kunen's Preservation Theorem**: every countably closed forcing poset preserves every normal
binary Souslin tree `T ∈ M`. -/
theorem countablyClosed_preserves_souslin_tree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {T : ZFSet.{u}} (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  let MG := (M.extend poset hG).carrier
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  refine ⟨by rw [h1Eq]; exact hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, by rw [h1Eq]; exact hT.2.2.2.2.1,
    fun A hAMG hASub hAAnti => ?_⟩
  obtain ⟨A', hA'MG, hAA', hA'Sub, hA'Anti, hA'Max⟩ :=
    b2_extend_tree_antichain_mg M poset hG hTM hT hAMG hASub hAAnti
  obtain ⟨τ, hτM, hτName, rfl⟩ := hA'MG
  -- Express maximality of `val H τ` as a `ZFFormula` and apply `truth_lemma`.
  let φMax : ZFFormula :=
    (ZFFormula.subset 1 0).and
      ((ZFFormula.ball 1 (ZFFormula.ball 2
        ((ZFFormula.not (.eq 1 0)).imp (.not (ZFFormula.subset 1 0))))).and
       (ZFFormula.ball 0 (ZFFormula.bex 2
        ((ZFFormula.subset 1 0).or (ZFFormula.subset 0 1)))))
  let ρMax : ℕ → ZFSet.{u} := envCons (check poset.one T) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρMax i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem hTM
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρMax i) := fun
    | 0 => isName_check poset.one_mem_P T | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealMax : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φMax (val H ∘ ρMax) ↔
        val H τ ⊆ T ∧ (∀ s ∈ val H τ, ∀ t ∈ val H τ, s ≠ t → ¬ (s ⊆ t)) ∧
        (∀ x ∈ T, ∃ y ∈ val H τ, x ⊆ y ∨ y ⊆ x)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φMax]
    rw [realize_and, realize_and, ZFFormula.realize_subset hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax, val_check hH.one_mem] using hTH)]
    simp only [Function.comp_apply, ρMax, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (and_congr (forall_congr' fun s => imp_congr_right fun hs => ?_)
      (forall_congr' fun x => imp_congr_right fun hx => ?_))
    · rw [realize_ball_of_transitive hTransH (by simpa using hτH)]
      refine forall_congr' fun t => imp_congr_right fun ht => ?_
      rw [realize_imp, realize_not, realize_eq, realize_not,
        ZFFormula.realize_subset hTransH (by simpa using hTransH hτH hs)]
      simp only [envCons_zero, envCons_succ]
    · rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      refine exists_congr fun y => and_congr_right fun hy => ?_
      rw [realize_or, ZFFormula.realize_subset hTransH (by simpa using hTransH hTH hx),
        ZFFormula.realize_subset hTransH (hTransH hτH hy)]
      simp only [envCons_zero, envCons_succ]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φMax hρM hρN).mp
    ((hRealMax G hG).mpr ⟨hA'Sub, hA'Anti, hA'Max⟩)
  -- Apply `b2_countablyClosed_souslin_dense_step` and `hG.meets_definable_denseBelow`.
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFM := b2_definable2_forcesCheckMem poset hτM
  let Q (q : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ T, dom t = α →
      ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ
  have hQDef : Definable1 M.carrier Q :=
    (DefinablePred.bex_const hTrans aleph1In_mem
      (DefinablePred.ball_const hTrans hTM
        ((Delta0Pred.isDom hTrans hNe 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans hTM
            ((Delta0Pred.subset hTrans hNe 0 1).toDefinable.and
              (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))).of_iff fun _ _ => by
      simp only [Q, Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
  have hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ := by
    intro r hrP hrp₀ x hxT
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH (hG.subset hp₀G) hrp₀
    obtain ⟨hHSub, _, hHMax⟩ :=
      (hRealMax H hH).mp ((truth_lemma hH φMax hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨y, hyH, hxy⟩ := hHMax x hxT
    have hyT := hHSub hyH
    obtain ⟨r₁, hr₁H, hr₁F⟩ := (truth_mem hH (check_mem poset.one_mem (hTrans hTM hyT)) hτM
      (isName_check poset.one_mem_P y) hτName).mp (by rwa [val_check hH.one_mem])
    obtain ⟨r', hr'H, hr'r, hr'r₁⟩ := hH.directed hrH hr₁H
    have hr'F := ForcesMem.mono hr₁F hr'r₁
    rcases hxy with hsub | hsub
    · exact ⟨y, hyT, hsub, r', hH.subset hr'H, hr'r, y, hyT, fun _ h => h, hr'F⟩
    · exact ⟨x, hxT, fun _ h => h, r', hH.subset hr'H, hr'r, y, hyT, hsub, hr'F⟩
  have hQDense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ q ∈ poset.P, poset.Le q p ∧ Q q :=
    fun p hpP hpp₀ =>
      b2_countablyClosed_souslin_dense_step poset hClosed hTM hT hτM hpP hpp₀ hDenseE
  obtain ⟨q, hqG, ⟨α, hα1, hqSpec⟩, _⟩ := hG.meets_definable_denseBelow hp₀G hQDef hQDense
  -- Every `x ∈ val G τ` has `dom x ∈ insert α α ∈ ω₁^M`!
  have hαSucc1 : insert α α ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 α hα1
  obtain ⟨_, _, _, hBM, hBCnt⟩ := b2_souslin_level_and_below hTM hT hαSucc1
  have hA'SubB : val G τ ⊆ ZFSet.sep (fun t => dom t ∈ insert α α) T := by
    intro x hxG
    have hxT := hA'Sub hxG
    refine ZFSet.mem_sep.mpr ⟨hxT, ?_⟩
    obtain ⟨β, hβ1, hxF⟩ := hT.1 x hxT
    have hDomEq : dom x = β := dom_eq_of_isFunc hxF
    rw [hDomEq, ZFSet.mem_insert_iff]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · exact Or.inr hlt
    · exact Or.inl rfl
    · exfalso
      have hαDom : α ∈ dom x := hDomEq.symm ▸ hgt
      let t := ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) x
      have htT : t ∈ T := hT.2.2.1 x hxT α hαDom
      have htSubx : t ⊆ x := ZFSet.sep_subset
      have htDom : dom t = α := by
        ext γ; rw [mem_dom]; constructor
        · rintro ⟨b, hgb⟩
          obtain ⟨_, γ', hγ', _, _, hEq⟩ := ZFSet.mem_sep.mp hgb
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'
        · intro hγα
          obtain ⟨b, hgb, _⟩ := hxF.2 γ ((isOrdinal_aleph1In.mem hβ1).isTransitive _ hgt hγα)
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hgb, γ, hγα, b, (ZFSet.pair_mem_prod.mp (hxF.1 hgb)).2, rfl⟩⟩
      obtain ⟨y, hyT, hyt, hyF⟩ := hqSpec t htT htDom
      have hyG : y ∈ val G τ := by
        have hm := (truth_mem hG (check_mem poset.one_mem (hTrans hTM hyT)) hτM
          (isName_check poset.one_mem_P y) hτName).mpr ⟨q, hqG, hyF⟩
        rwa [val_check hG.one_mem] at hm
      have hyx : y ⊆ x := fun z hz => htSubx (hyt hz)
      have hyNe : y ≠ x := fun hEq => by
        subst hEq
        have hSub : dom y ⊆ dom t := fun z hz =>
          let ⟨w, hzw⟩ := mem_dom.mp hz; mem_dom.mpr ⟨w, hyt hzw⟩
        have hαDomT : α ∈ dom t := hSub hαDom
        rw [htDom] at hαDomT
        exact ZFSet.mem_irrefl α hαDomT
      exact hA'Anti y hyG x hxG hyNe hyx
  have : TransitiveModel MG := (M.extend poset hG).model
  have hBCntMG : IsCountableIn MG (ZFSet.sep (fun t => dom t ∈ insert α α) T) :=
    let ⟨f, hfM, hfInj⟩ := hBCnt; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfInj⟩
  exact isCountableIn_of_subset hAMG (subset_genericExtension poset hG.one_mem hBM)
    (fun z hz => hA'SubB (hAA' hz)) hBCntMG

end CountablyClosedForcing

/-! ### `Add(ω₁, κ)`, `ℵ₂`-cc, Cardinal Preservation, and Adding `κ` Subsets of `ω₁` -/

section AddOmega1AndAleph2CC

section AddOmega1Defs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The countably closed forcing poset `Add(ω₁, κ)` of countable partial functions
`κ × ω₁^M ⇀ 2` inside `M`, ordered by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def addOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
      ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2))
      (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)))
  one := ∅
  P_mem := cntPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM := cntPartialFunsIn_mem (M := M) (TransitiveModel.prod_mem hκM aleph1In_mem)
      (hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM (Delta0Pred.bex_const hTrans hPM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp', _, _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, _, _, _, hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
      rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_addOmega1Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega1Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega1Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega1Poset M κ hκM).Le p q ↔
      p ∈ (addOmega1Poset M κ hκM).P ∧ q ∈ (addOmega1Poset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (addOmega1Poset M κ hκM).le ↔ _
  dsimp only [addOmega1Poset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, _, _, _, _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- Union of two agreeing conditions in `Add(ω₁, κ)` witnesses compatibility. -/
theorem addOmega1Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega1Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega1Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega1Poset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₂
  let r := p₁ ∪ p₂
  have hrM : r ∈ M := TransitiveModel.union_mem hp₁M hp₂M
  have hrSub : r ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := fun z hz =>
    (ZFSet.mem_union.mp hz).elim (fun h => hp₁Sub h) (fun h => hp₂Sub h)
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomEq : dom r = ZFSet.sUnion {dom p₁, dom p₂} := by
    ext x; simp only [r, mem_dom, ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair]
    constructor
    · rintro ⟨y, h1 | h2⟩
      · exact ⟨dom p₁, Or.inl rfl, mem_dom.mpr ⟨y, h1⟩⟩
      · exact ⟨dom p₂, Or.inr rfl, mem_dom.mpr ⟨y, h2⟩⟩
    · rintro ⟨d, rfl | rfl, hx⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inl hy⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inr hy⟩
  have hPairM := TransitiveModel.upair_mem (dom_mem hp₁M) (dom_mem hp₂M)
  have hrCnt : IsCountableIn M (dom r) := by
    rw [hDomEq]
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert (dom_mem hp₁M)
        (TransitiveModel.singleton_mem (dom_mem hp₂M))
        (isFiniteIn_insert (dom_mem hp₂M) (TransitiveModel.empty_mem M) isFiniteIn_empty)))
      fun d hd => ?_
    rcases ZFSet.mem_pair.mp hd with rfl | rfl <;> assumption
  have hrP : r ∈ (addOmega1Poset M κ hκM).P :=
    (mem_addOmega1Poset_P hκM).mpr ⟨hrM, hrSub, hrFn, hrCnt⟩
  exact ⟨r, hrP,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₁, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₂, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩

/-- `Add(ω₁, κ)` is countably closed inside `M`. -/
theorem addOmega1Poset_isCountablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega1Poset M κ hκM) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn
      have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := ((addOmega1Poset_le_iff hκM).mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (addOmega1Poset M κ hκM).P := fun p hp =>
    let ⟨_, hwp⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩)
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩)
      have hp₁eq : p₁ = apply s (zfNat.{u} n₁) := (apply_eq_of_mem hsFn hw₁).symm
      have hp₂eq : p₂ = apply s (zfNat.{u} n₂) := (apply_eq_of_mem hsFn hw₂).symm
      let m := max n₁ n₂
      have hmP := apply_mem_codomain hsFunc (zfNat_mem_omega m)
      exact ((mem_addOmega1Poset_P hκM).mp hmP).2.2.1.2 a b₁ b₂
        (hmono m n₁ (Nat.le_max_left n₁ n₂) (hp₁eq ▸ h1'))
        (hmono m n₂ (Nat.le_max_right n₁ n₂) (hp₂eq ▸ h2'))
  -- `dom q = ⋃_{d ∈ doms} d` where `doms = { dom p | p ∈ ran s }` is countable.
  let doms := ZFSet.sep (fun d => ∃ p ∈ ran s, d = dom p) (TransitiveModel.powersetIn M (dom q))
  have hDomsM : doms ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans (ran_mem hsM)
      (Delta0Pred.isDom hTrans hNe 0 1)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ])
    (TransitiveModel.powersetIn_mem (dom_mem hqM))
  have hRanCnt : IsCountableIn M (ran s) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hsM) hW
      ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩ isCountableIn_omega
  have hDomsCnt : IsCountableIn M doms := by
    let g := ZFSet.sep (fun pr => ∃ p ∈ ran s, ∃ d ∈ doms, pr = ZFSet.pair p d ∧ d = dom p)
      (ZFSet.prod (ran s) doms)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans (ran_mem hsM) (Delta0Pred.bex_const hTrans hDomsM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.isDom hTrans hNe 1 0)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem (ran_mem hsM) hDomsM)
    refine isCountableIn_of_hasSurjectionIn hDomsM (ran_mem hsM)
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun d hd => ?_⟩ hRanCnt
    · have hdpM := dom_mem (hTrans (ran_mem hsM) hp)
      have hdpSub : dom p ⊆ dom q := fun x hx =>
        let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.mem_sUnion.mpr ⟨p, hp, hxy⟩⟩
      have hdpD : dom p ∈ doms := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn (dom_mem hqM)).mpr ⟨hdpM, hdpSub⟩, p, hp, rfl⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdpD⟩,
        p, hp, dom p, hdpD, rfl, rfl⟩, fun d hd => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hDom⟩ := ZFSet.mem_sep.mp hd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hDom
    · obtain ⟨_, p, hp, hEq⟩ := ZFSet.mem_sep.mp hd
      exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hd⟩, p, hp, d, hd, rfl, hEq⟩⟩
  have hDomSub : dom q ⊆ ZFSet.sUnion doms := fun x hx => by
    obtain ⟨y, hxy⟩ := mem_dom.mp hx
    obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
    have hdpM := dom_mem (hTrans (ran_mem hsM) hp)
    have hdpSub : dom p ⊆ dom q := fun x' hx' =>
      let ⟨y', hxy'⟩ := mem_dom.mp hx'; mem_dom.mpr ⟨y', ZFSet.mem_sUnion.mpr ⟨p, hp, hxy'⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨dom p, ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn (dom_mem hqM)).mpr ⟨hdpM, hdpSub⟩, p, hp, rfl⟩,
      mem_dom.mpr ⟨y, hxyp⟩⟩
  have hDomCnt : IsCountableIn M (dom q) :=
    isCountableIn_of_subset (dom_mem hqM) (TransitiveModel.sUnion_mem hDomsM) hDomSub
      (isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => by
        obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.2.2)
  have hqP : q ∈ (addOmega1Poset M κ hκM).P :=
    (mem_addOmega1Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hDomCnt⟩
  refine ⟨q, hqP, fun n => (addOmega1Poset_le_iff hκM).mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-- A forcing poset `poset` in `M` has the **`ℵ₂`-chain condition (`ℵ₂`-cc)** if every antichain
`A ∈ M` of `poset` has size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
def HasAleph2CC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M)

end AddOmega1Defs

/-! ### `ℵ₂`-cc Approximations and Preservation of Cardinals `≥ ℵ₂` -/

section Aleph2CCPreservation

private theorem b2_definable3_forcesPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧ ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
        (DefinablePred.ex ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
          (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, hF⟩ => by
      dsimp only at h1 h2 h3 hF ⊢; rw [← h1, ← h2, ← h3]; exact hF,
    fun hF => by
      have hcxM := check_mem poset.one_mem (hρ 1)
      have hcyM := check_mem poset.one_mem (hρ 2)
      exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, opairName_mem poset.one_mem hcxM hcyM, rfl, hF⟩⟩

private theorem aleph2CC_approx_point (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    HasInjectionIn M.carrier
      (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b)
      (aleph1In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := b2_definable3_forcesPairMem poset hτM
  let S := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hFPMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hSM : S ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPMx)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let MinQ (y q : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ q ∈ poset.P ∧ poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
      ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
        ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hMinQDef : Definable2 M.carrier MinQ :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
          ((((poset.delta0_le 3 0).spec hp₀M).toDefinable).and
            ((hFPMx.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hTrans 0
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                    ((((poset.delta0_le 1 0).spec hp₀M).toDefinable).imp
                      (hFPMx.reindex (fun | 0 => 0 | 1 => 3 | n => n)).not))))))))).of_iff
      fun _ _ => by simp only [MinQ, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ y ∈ S, ∃ q ∈ poset.P, pr = ZFSet.pair y q ∧ MinQ y q)
    (ZFSet.prod S poset.P)
  have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans poset.P_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hMinQDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hSM poset.P_mem)
  have hDisj : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ ∈ poset.P, ∀ q₂ ∈ poset.P,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ _ q₂ _ hq₁p₀ _ hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH hp₀P (poset.le_trans hrq₁ hq₁p₀)
    have hq₁H := hH.upward hrH (hF₁.mem_P) hrq₁
    have hq₂H := hH.upward hrH (hF₂.mem_P) hrq₂
    let ρF := envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
    have hρM : ∀ i, ρF i ∈ M.carrier := fun
      | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
      | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
    have hρN : ∀ i, IsName poset.P (ρF i) := fun
      | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
      | 2 => hτName | _ + 3 => isName_empty poset.P
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransH ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρF, envCons_zero, envCons_succ, val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgInj : IsInjection S (ran g) g := by
    refine ⟨⟨fun pr hpr => by
        obtain ⟨_, y, hyS, q, _, rfl, _⟩ := ZFSet.mem_sep.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hyS, mem_ran.mpr ⟨y, hpr⟩⟩,
      fun y hyS => ?_⟩, fun y₁ hy₁ y₂ hy₂ q _ h1 h2 => ?_⟩
    · obtain ⟨hyb, q₁, hq₁P, hq₁p₀, hq₁F⟩ := ZFSet.mem_sep.mp hyS
      let T : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      have hTne : T.Nonempty := by
        obtain ⟨ξ, hξ, hξq₁⟩ := heSurj q₁ hq₁P
        exact ⟨ξ.rank, ξ, hξ, rfl, q₁, hq₁P, hξq₁, hq₁p₀, hq₁F⟩
      obtain ⟨ξ₀, hξ₀, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p₀, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T hTne
      have hMin₀Spec : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
            (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
        fun η hη q' hq'P hηq' hq'p₀ hq'F =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
            ⟨η, hγOrd.isTransitive _ hξ₀ hη, rfl, q', hq'P, hηq', hq'p₀, hq'F⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hMin₀ : MinQ y q₀ := ⟨ξ₀, hξ₀, hξ₀q₀, hq₀P, hq₀p₀, hq₀F, hMin₀Spec⟩
      refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyS, hq₀P⟩, y, hyS, q₀, hq₀P, rfl,
        hMin₀⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, hq'P, hEq, ξ', hξ', hξ'q', _, hq'p₀, hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ') (hγOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hMin₀Spec ξ' hlt q' hq'P hξ'q' hq'p₀ hq'F).elim
      · exact (isFunction_of_isFunc heFunc).2 ξ' q' q₀ hξ'q' hξ₀q₀
      · exact (hMin' ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p₀ hq₀F).elim
    · obtain ⟨_, _, hy₁S, _, hqP, hEq1, _, _, _, _, hqp₀, hF₁, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, hy₂S, _, _, hEq2, _, _, _, _, _, hF₂, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      exact hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S) q hqP q hqP hqp₀ hqp₀
        hF₁ hF₂ ⟨q, hqP, poset.le_refl q hqP, poset.le_refl q hqP⟩
  have hRanAnti : poset.IsAntichain (ran g) := by
    refine ⟨fun q hq =>
        let ⟨y, hyq⟩ := mem_ran.mp hq; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hyq)).2,
      fun q₁ hq₁ q₂ hq₂ hne hComp => hne ?_⟩
    obtain ⟨y₁, hy₁q₁⟩ := mem_ran.mp hq₁
    obtain ⟨y₂, hy₂q₂⟩ := mem_ran.mp hq₂
    obtain ⟨_, _, hy₁S, _, hq₁P, hEq1, _, _, _, _, hq₁p₀, hF₁, _⟩ := ZFSet.mem_sep.mp hy₁q₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, hy₂S, _, hq₂P, hEq2, _, _, _, _, hq₂p₀, hF₂, _⟩ := ZFSet.mem_sep.mp hy₂q₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hyEq : y₁ = y₂ := hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S)
      q₁ hq₁P q₂ hq₂P hq₁p₀ hq₂p₀ hF₁ hF₂ hComp
    subst hyEq
    exact (isFunction_of_isFunc hgInj.1).2 y₁ q₁ q₂ hy₁q₁ hy₂q₂
  exact hasInjectionIn_trans hSM (ran_mem hgM) aleph1In_mem ⟨g, hgM, hgInj⟩
    (hcc (ran g) (ran_mem hgM) hRanAnti)

private theorem aleph2CC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ (M.extend poset hG).carrier) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ HasInjectionIn M.carrier (apply F x) (aleph1In M.carrier)) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R (x y : ZFSet.{u}) : Prop := ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hFPM := b2_definable3_forcesPairMem poset hτM
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPM)).of_iff fun _ _ => by
      simp only [R, envCons_zero, envCons_succ]
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const hb 0).toDefinable.and
        (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ => ⟨fun ⟨hf, hb'⟩ => by
        ext y; rw [ZFSet.mem_sep]; exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩,
      fun heq => by
        rw [heq]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
          fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset, aleph2CC_approx_point M poset hcc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans ha hx))
        (check_mem poset.one_mem (hTrans hb hyb))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- Indexed union of `μ`-many sets of size `≤ ℵ₁` injects into `μ × ω₁` inside `M`. -/
private theorem hasInjectionIn_sUnion_of_indexed_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {I F : ZFSet.{u}} (hIM : I ∈ M) (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = I)
    (hEach : ∀ i ∈ I, HasInjectionIn M (apply F i) (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) (ZFSet.prod I (aleph1In M)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let AllInjs := TransitiveModel.powersetIn M (ZFSet.prod U (aleph1In M))
  have hAIM : AllInjs ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM h1M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAIM
  obtain ⟨γI, hγIM, hγIOrd, eI, heIM, heIFunc, heISurj⟩ := TransitiveModel.choice hIM
  -- For each `i ∈ I`, let `BestInj i f` pick the `e`-least injection `apply F i ↪ ω₁`.
  let IsInjAt (i f : ZFSet.{u}) : Prop :=
    ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ IsInjection S (aleph1In M) f
  have hIsInjDef : Definable2 M IsInjAt := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=i, 1=f, 2=F, 3=ω₁`
        ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 0) S ∈ ρ 2 ∧
          (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ ρ 3, z = ZFSet.pair a b) ∧
          (∀ a ∈ S, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 1 ∧
            ∀ b' ∈ ρ 3, ZFSet.pair a b' ∈ ρ 1 → b' = b) ∧
          (∀ a₁ ∈ S, ∀ a₂ ∈ S, ∀ b ∈ ρ 3,
            ZFSet.pair a₁ b ∈ ρ 1 → ZFSet.pair a₂ b ∈ ρ 1 → a₁ = a₂)) :=
      PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        ((PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))).and
        (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 6
          ((PureDelta0.pair_mem 2 0 5).imp
            ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.eq 2 1)))))))))
    have hD2 := hRaw.toDefinable2 (M := M) [F, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine hD2.of_iff fun ρ _ => ?_
    simp only [IsInjAt, IsInjection, ZFSet.IsFunc, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hSubIff : (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ aleph1In M, z = ZFSet.pair a b) ↔
        ρ 1 ⊆ ZFSet.prod S (aleph1In M) :=
      ⟨fun h z hz => ZFSet.mem_prod.mpr (h z hz), fun h z hz => ZFSet.mem_prod.mp (h hz)⟩
    constructor
    · rintro ⟨hSub, hTot, hInj⟩
      have hSub' := hSubIff.mp hSub
      refine ⟨⟨hSub', fun a ha => ?_⟩, hInj⟩
      obtain ⟨b, _, hab, hu⟩ := hTot a ha
      exact ⟨b, hab, fun b' hab' => hu b' (ZFSet.pair_mem_prod.mp (hSub' hab')).2 hab'⟩
    · rintro ⟨⟨hSub', hTot⟩, hInj⟩
      refine ⟨hSubIff.mpr hSub', fun a ha => ?_, hInj⟩
      obtain ⟨b, hab, hu⟩ := hTot a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (hSub' hab)).2, hab, fun b' _ hab' => hu b' hab'⟩
  let BestInj (i f : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ f ∈ e ∧ f ∈ AllInjs ∧ IsInjAt i f ∧
      ∀ η ∈ ξ, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i f'
  have hBestInjDef : Definable2 M BestInj :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hAIM 2).toDefinable.and
          ((hIsInjDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hAIM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                  (hIsInjDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff
      fun _ _ => by simp only [BestInj, Function.comp_apply, envCons_zero, envCons_succ]
  -- For each `x ∈ U`, pick the `eI`-least `i ∈ I` with `x ∈ apply F i`, then pair `(i, f_i(x))`.
  let FirstI (x i : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γI, ZFSet.pair ξ i ∈ eI ∧ i ∈ I ∧ (∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) ∧
      ∀ η ∈ ξ, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI → ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S
  have hFirstIDef : Definable2 M FirstI := by
    have hHit : Definable2 M (fun x i => ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) :=
      (Delta0Pred.bex_const hTrans (ran_mem hFM)
        ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
          (Delta0Pred.mem hNe 1 0))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hTrans hγIM
      ((Delta0Pred.pair_mem_const hTrans hNe heIM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hIM 2).toDefinable.and
          ((hHit.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hIM
                ((Delta0Pred.pair_mem_const hTrans hNe heIM 1 0).toDefinable.imp
                  (hHit.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff fun _ _ => by
      simp only [FirstI, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
    pr = ZFSet.pair x (ZFSet.pair i β) ∧ FirstI x i ∧
      ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) (ZFSet.prod U (ZFSet.prod I (aleph1In M)))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
        (∃ u ∈ ZFSet.prod I (aleph1In M), pr = ZFSet.pair x u ∧ u = ZFSet.pair i β) ∧
        FirstI x i ∧ ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) :=
      (DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans hIM
        (DefinablePred.bex_const hTrans h1M
          ((DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hIM h1M)
            ((Delta0Pred.isPair hTrans hNe 3 0 4).and
              (Delta0Pred.isPair hTrans hNe 2 1 0)).toDefinable).and
            ((hFirstIDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.bex_const hTrans hAIM
                ((hBestInjDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  (Delta0Pred.pair_mem hTrans hNe 3 1 0).toDefinable))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hIM h1M))
    refine exists_congr fun x => and_congr_right fun _ => exists_congr fun i =>
      and_congr_right fun hi => exists_congr fun β => and_congr_right fun hβ =>
      and_congr ⟨fun ⟨u, _, h1, h2⟩ => h2 ▸ h1,
        fun h => ⟨ZFSet.pair i β, ZFSet.pair_mem_prod.mpr ⟨hi, hβ⟩, h, rfl⟩⟩ Iff.rfl
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hxU => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
  · -- Existence & uniqueness of `(i₀, β₀)` for `x ∈ U`.
    obtain ⟨S₁, hS₁Ran, hxS₁⟩ := ZFSet.mem_sUnion.mp hxU
    obtain ⟨i₁, hi₁S₁⟩ := mem_ran.mp hS₁Ran
    have hi₁I : i₁ ∈ I := hFdom ▸ mem_dom.mpr ⟨S₁, hi₁S₁⟩
    let TI : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γI, α = ξ.rank ∧ ∃ i ∈ I, ZFSet.pair ξ i ∈ eI ∧
          ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S }
    have hTIne : TI.Nonempty := by
      obtain ⟨ξ, hξ, hξi₁⟩ := heISurj i₁ hi₁I
      exact ⟨ξ.rank, ξ, hξ, rfl, i₁, hi₁I, hξi₁, S₁, hS₁Ran, hi₁S₁, hxS₁⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, i₀, hi₀I, hξ₀i₀, S₀, hS₀Ran, hi₀S₀, hxS₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TI hTIne
    have hFirstMin₀ : ∀ η ∈ ξ₀, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI →
        ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S :=
      fun η hη i' hi'I hηi' hHit' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TI
        ⟨η, hγIOrd.isTransitive _ hξ₀ hη, rfl, i', hi'I, hηi', hHit'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hFirst₀ : FirstI x i₀ := ⟨ξ₀, hξ₀, hξ₀i₀, hi₀I, ⟨S₀, hS₀Ran, hi₀S₀, hxS₀⟩, hFirstMin₀⟩
    have hS₀Eq : S₀ = apply F i₀ := (apply_eq_of_mem hFFn hi₀S₀).symm
    obtain ⟨f₁, hf₁M, hf₁Inj⟩ := hEach i₀ hi₀I
    have hf₁All : f₁ ∈ AllInjs := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hUM h1M)).mpr ⟨hf₁M, fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Inj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨S₀, hS₀Ran, hS₀Eq ▸ ha⟩, hb⟩⟩
    let TF : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ f ∈ AllInjs, ZFSet.pair ξ f ∈ e ∧ IsInjAt i₀ f }
    have hTFne : TF.Nonempty := by
      obtain ⟨ξ, hξ, hξf₁⟩ := heSurj f₁ hf₁All
      exact ⟨ξ.rank, ξ, hξ, rfl, f₁, hf₁All, hξf₁, S₀, hS₀Ran, hi₀S₀, hS₀Eq ▸ hf₁Inj⟩
    obtain ⟨ζ₀, hζ₀, hζ₀r, f₀, hf₀All, hζ₀f₀, hInj₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TF hTFne
    have hBestMin₀ : ∀ η ∈ ζ₀, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i₀ f' :=
      fun η hη f' hf'All hηf' hI' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TF
        ⟨η, hγOrd.isTransitive _ hζ₀ hη, rfl, f', hf'All, hηf', hI'⟩
        (hζ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : BestInj i₀ f₀ := ⟨ζ₀, hζ₀, hζ₀f₀, hf₀All, hInj₀, hBestMin₀⟩
    obtain ⟨S₀', _, hi₀S₀', hf₀Inj⟩ := hInj₀
    have hS₀'Eq : S₀' = S₀ := hFFn.2 i₀ S₀' S₀ hi₀S₀' hi₀S₀
    subst hS₀'Eq
    obtain ⟨β₀, hxβ₀, _⟩ := hf₀Inj.1.2 x hxS₀
    have hβ₀1 : β₀ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hf₀Inj.1.1 hxβ₀)).2
    refine ⟨ZFSet.pair i₀ β₀, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, ZFSet.pair_mem_prod.mpr ⟨hi₀I, hβ₀1⟩⟩,
        x, hxU, i₀, hi₀I, β₀, hβ₀1, rfl, hFirst₀, f₀, hf₀All, hBest₀, hxβ₀⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, i', hi'I, β', hβ'1, hEq, ⟨ξ', hξ', hξ'i', _, hHit', hMinI'⟩,
      f', hf'All, ⟨ζ', hζ', hζ'f', _, hInj', hMinF'⟩, hxβ'⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hiEq : i' = i₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγIOrd.mem hξ') (hγIOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hFirstMin₀ ξ' hlt i' hi'I hξ'i' hHit').elim
      · exact (isFunction_of_isFunc heIFunc).2 ξ' i' i₀ hξ'i' hξ₀i₀
      · exact (hMinI' ξ₀ hgt i₀ hi₀I hξ₀i₀ ⟨S₀', hS₀Ran, hi₀S₀, hxS₀⟩).elim
    subst hiEq
    have hfEq : f' = f₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ') (hγOrd.mem hζ₀) with hlt | rfl | hgt
      · exact (hBestMin₀ ζ' hlt f' hf'All hζ'f' hInj').elim
      · exact (isFunction_of_isFunc heFunc).2 ζ' f' f₀ hζ'f' hζ₀f₀
      · exact (hMinF' ζ₀ hgt f₀ hf₀All hζ₀f₀ ⟨S₀', hS₀Ran, hi₀S₀, hf₀Inj⟩).elim
    subst hfEq
    rw [(isFunction_of_isFunc hf₀Inj.1).2 x β' β₀ hxβ' hxβ₀]
  · obtain ⟨_, _, _, i₁, hi₁I, β₁, hβ₁1, hEq1, _, f₁, hf₁All,
      ⟨ζ₁, hζ₁, hζ₁f₁, _, hInj₁, hMin₁⟩, hx₁β₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, _, i₂, hi₂I, β₂, hβ₂1, hEq2, _, f₂, hf₂All,
      ⟨ζ₂, hζ₂, hζ₂f₂, _, hInj₂, hMin₂⟩, hx₂β₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, hP2⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    have hfEq : f₁ = f₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ₁) (hγOrd.mem hζ₂) with hlt | rfl | hgt
      · exact (hMin₂ ζ₁ hlt f₁ hf₁All hζ₁f₁ hInj₁).elim
      · exact (isFunction_of_isFunc heFunc).2 ζ₁ f₁ f₂ hζ₁f₁ hζ₂f₂
      · exact (hMin₁ ζ₂ hgt f₂ hf₂All hζ₂f₂ hInj₂).elim
    subst hfEq
    obtain ⟨S₁, _, hiS₁, hfInj⟩ := hInj₁
    exact hfInj.2 x₁ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₁β₁)).1
      x₂ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₂β₂)).1 β₁ hβ₁1 hx₁β₁ hx₂β₂

/-- **`ℵ₂`-cc Preserves All Cardinals `≥ ℵ₂`**: if `poset` has the `ℵ₂`-cc in `M : CTM`, then
every cardinal `κ ∈ M` with `ℵ₂^M ⊆ κ` remains a cardinal in `M[G]`. -/
theorem aleph2CC_preserves_cardinals_ge_aleph2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h2Sub : aleph2In M.carrier ⊆ κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem h1M
  refine ⟨hκCard.1, fun α hακ hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
  have hαOrd : ZFSet.IsOrdinal α := hκCard.1.mem hακ
  -- Replace `α` by `α' = max(α, ℵ₁^M) ∈ κ`.
  obtain ⟨α', hα'κ, hα'M, hα'Ord, h1Subα', hinj'⟩ :
      ∃ α' ∈ κ, α' ∈ M.carrier ∧ ZFSet.IsOrdinal α' ∧ aleph1In M.carrier ⊆ α' ∧
        HasInjectionIn MG κ α' := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M.carrier)) with
      hlt | rfl | hgt
    · have hSub : α ⊆ aleph1In M.carrier := (isOrdinal_aleph1In (M := M.carrier)).isTransitive _ hlt
      exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h,
        hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hαM) h1MG hinj
          (hasInjectionIn_of_subset (subset_genericExtension poset hG.one_mem hαM) hSub)⟩
    · exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h, hinj⟩
    · exact ⟨α, hακ, hαM, hαOrd, hαOrd.isTransitive _ hgt, hinj⟩
  -- Pick the least ordinal `μ ≤ α'` with `HasInjectionIn M α' μ`; `μ` is a cardinal `≥ ℵ₁^M`.
  let S : Set Ordinal.{u} :=
    { γ | ∃ μ ∈ M.carrier, γ = μ.rank ∧ ZFSet.IsOrdinal μ ∧ μ ⊆ α' ∧
        HasInjectionIn M.carrier α' μ }
  have hSne : S.Nonempty := ⟨α'.rank, α', hα'M, rfl, hα'Ord, fun _ h => h, hasInjectionIn_refl hα'M⟩
  obtain ⟨μ, hμM, hμr, hμOrd, hμSub, hα'Toμ⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  have hμCard : IsCardinalIn M.carrier μ := ⟨hμOrd, fun β hβμ hμToβ =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨β, TransitiveModel.trans hμM hβμ, rfl, hμOrd.mem hβμ,
        fun z hz => hμSub (hμOrd.isTransitive _ hβμ hz),
        hasInjectionIn_trans hα'M hμM (TransitiveModel.trans hμM hβμ) hα'Toμ hμToβ⟩
      (hμr ▸ ZFSet.rank_lt_of_mem hβμ)⟩
  have hμκ : μ ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμOrd hα'Ord with hlt | rfl | hgt
    · exact hκCard.1.isTransitive _ hα'κ hlt
    · exact hα'κ
    · exact (ZFSet.mem_irrefl _ (hμSub hgt)).elim
  have h1Subμ : aleph1In M.carrier ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M.carrier)) hμOrd with
      hlt | heq | hgt
    · exact hμOrd.isTransitive _ hlt
    · rw [heq]
    · exfalso
      exact (isCardinalIn_aleph1In (M := M.carrier)).2 μ hgt
        (hasInjectionIn_trans h1M hα'M hμM (hasInjectionIn_of_subset h1M h1Subα') hα'Toμ)
  have hμMG : μ ∈ MG := subset_genericExtension poset hG.one_mem hμM
  have hκToμ : HasInjectionIn MG κ μ :=
    hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hα'M) hμMG hinj'
      (let ⟨f, hfM, hfI⟩ := hα'Toμ; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩)
  obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hκMG hμMG hμκ hκToμ
  obtain ⟨F, hFM, hFFn, hFdom, hF1, hFcov⟩ :=
    aleph2CC_approx M poset hcc hG hμM hκM hgMG hgFunc
  have hκSub : κ ⊆ ZFSet.sUnion (ran F) := fun β hβ => by
    obtain ⟨ξ, hξμ, hξβ⟩ := hgSurj β hβ
    have hβEq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
    exact ZFSet.mem_sUnion.mpr ⟨apply F ξ,
      mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξμ)⟩, hβEq ▸ hFcov ξ hξμ⟩
  have hUProd :
      HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) (ZFSet.prod μ (aleph1In M.carrier)) :=
    hasInjectionIn_sUnion_of_indexed_aleph1 hμM hFM hFFn hFdom fun ξ hξ => (hF1 ξ hξ).2
  have hProdμ : HasInjectionIn M.carrier (ZFSet.prod μ (aleph1In M.carrier)) μ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hμM h1M) (TransitiveModel.prod_mem hμM hμM) hμM
      (hasInjectionIn_prod_map hμM h1M hμM hμM (hasInjectionIn_refl hμM)
        (hasInjectionIn_of_subset h1M h1Subμ))
      (hasInjectionIn_card_prod_self hμM hμCard
        (fun z hz => h1Subμ (omega_subset_alephNatIn (M := M.carrier) 1 hz)))
  exact hκCard.2 μ hμκ (hasInjectionIn_trans hκM (TransitiveModel.sUnion_mem (ran_mem hFM)) hμM
    (hasInjectionIn_of_subset hκM hκSub)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem hμM h1M) hμM hUProd hProdμ))

/-- Countably closed + `ℵ₂`-cc forcing preserves `cardSuccIn M κ` for any cardinal `κ ≥ ℵ₁^M`. -/
theorem aleph2CC_and_countablyClosed_preserves_cardSuccIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (_hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephNat (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact countablyClosed_aleph1In_eq M poset hClosed hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend poset hG).carrier
          (alephNatIn (M.extend poset hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephOmegaIn M`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephOmega (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hcc hG n]

end Aleph2CCPreservation

/-! ### Under `CH`, `Add(ω₁, κ)` Has the `ℵ₂`-cc -/

section AddOmega1Aleph2CC

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntPartialFunsIn M ω₁ 2| ≤ ℵ₁` inside `M`. -/
private theorem b2_hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  let C := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCM : C ∈ M := cntPartialFunsIn_mem h1M h2M
  have hP12M := TransitiveModel.powersetIn_mem (M := M) (TransitiveModel.prod_mem h1M h2M)
  let fam := ZFSet.sep (fun S => ∃ α ∈ aleph1In M,
    ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
      z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
    (TransitiveModel.powersetIn M
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2))))
  have hFamM : fam ∈ M := by
    have hD : Definable1 M (fun S => ∃ α ∈ aleph1In M,
        ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) :=
      (Delta0Pred.bex_const hTrans h1M (Delta0Pred.ball_const hTrans hP12M
        ((Delta0Pred.mem hNe 0 2).iff
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
            (Delta0Pred.bex_const hTrans h2M
              (Delta0Pred.isPair hTrans hNe 1 0 2))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.powersetIn_mem hP12M)
  have hPowAt : ∀ α ∈ aleph1In M,
      TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ∈ fam := by
    intro α hα1
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSub : TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ⊆
        TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) := fun z hz => by
      obtain ⟨hzM, hzSub⟩ := (TransitiveModel.mem_powersetIn hα2M).mp hz
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
        ⟨hzM, fun p hp => ?_⟩
      obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩
    refine ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hP12M).mpr ⟨TransitiveModel.powersetIn_mem hα2M, hSub⟩,
        α, hα1, fun z hz => ?_⟩
    have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
    rw [TransitiveModel.mem_powersetIn hα2M]
    exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
      fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
  have hFamInj1 : HasInjectionIn M fam (aleph1In M) := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ S ∈ fam, pr = ZFSet.pair α S ∧
      ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
        z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
      (ZFSet.prod (aleph1In M) fam)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans h1M (Delta0Pred.bex_const hTrans hFamM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.ball_const hTrans hP12M
            ((Delta0Pred.mem hNe 0 1).iff
              (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 3
                (Delta0Pred.bex_const hTrans h2M
                  (Delta0Pred.isPair hTrans hNe 1 0 2))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h1M hFamM)
    refine hasInjectionIn_of_hasSurjectionIn hFamM h1M
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun S hS => ?_⟩
    · have hSαF := hPowAt α hα1
      have hIffα := (ZFSet.mem_sep.mp hSαF).2
      have hαM := hTrans h1M hα1
      have hα2M := TransitiveModel.prod_mem hαM h2M
      have hSαSpec : ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ↔
            ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b := fun z hz => by
        have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
        rw [TransitiveModel.mem_powersetIn hα2M]
        exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
          fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
      refine ⟨TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hSαF⟩, α, hα1, _, hSαF, rfl, hSαSpec⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hS'F).1).2
      have hSαSub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hSαF).1).2
      ext z; constructor
      · intro hz; exact (hSαSpec z (hS'Sub hz)).mpr ((hIff' z (hS'Sub hz)).mp hz)
      · intro hz; exact (hIff' z (hSαSub hz)).mpr ((hSαSpec z (hSαSub hz)).mp hz)
    · obtain ⟨_, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
      exact ⟨α, hα1, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hS⟩, α, hα1, S, hS, rfl, hIff⟩⟩
  have hEachInj1 : ∀ S ∈ fam, HasInjectionIn M S (aleph1In M) := by
    intro S hS
    obtain ⟨hSP, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hP12M).mp hSP
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSEq : S = TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) := by
      ext z; rw [TransitiveModel.mem_powersetIn hα2M]; constructor
      · intro hz
        have hzP := hSSub hz
        exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hzP).1,
          fun p hp => ZFSet.mem_prod.mpr ((hIff z hzP).mp hz p hp)⟩
      · rintro ⟨hzM, hzSub⟩
        have hzP : z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) :=
          (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
            ⟨hzM, fun p hp => by
            obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
            exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩⟩
        exact (hIff z hzP).mpr fun p hp => ZFSet.mem_prod.mp (hzSub hp)
    rw [hSEq]
    have hα2Cnt : HasInjectionIn M (ZFSet.prod α (zfNat.{u} 2)) ZFSet.omega :=
      hasInjectionIn_trans hα2M (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hαM h2M hW hW (isCountableIn_of_mem_aleph1In hα1)
          (hasInjectionIn_of_subset h2M fun z hz =>
            isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz))
        hasInjectionIn_omega_prod_omega
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hα2M) hPW h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hα2M hW hα2Cnt) hCH
  have hCSub : C ⊆ ZFSet.sUnion fam := by
    intro f hfC
    obtain ⟨hfM, hfSub, _, hfDomCnt⟩ := (mem_cntPartialFunsIn h1M h2M).mp hfC
    have hDomSub : dom f ⊆ aleph1In M := fun x hx =>
      let ⟨y, hxy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hfSub hxy)).1
    obtain ⟨α, hα1, hαBound⟩ :=
      exists_bound_of_isCountableIn_aleph1 (dom_mem hfM) hDomSub hfDomCnt
    have hαM := hTrans h1M hα1
    have hfIn : f ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) :=
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM h2M)).mpr ⟨hfM, fun p hp => by
        obtain ⟨β, _, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hfSub hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hαBound β (mem_dom.mpr ⟨b, hp⟩), hb2⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨_, hPowAt α hα1, hfIn⟩
  exact hasInjectionIn_trans hCM (TransitiveModel.sUnion_mem hFamM) h1M
    (hasInjectionIn_of_subset hCM hCSub)
    (hasInjectionIn_sUnion_of_aleph1 hFamM hFamInj1 hEachInj1)

/-- Under `CH`, for any `δ ∈ ω₂^M`, `|cntPartialFunsIn M δ 2| ≤ ℵ₁^M`. -/
private theorem b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch (hCH : CHIn M)
    {δ : ZFSet.{u}} (hδ2 : δ ∈ aleph2In M) :
    HasInjectionIn M (cntPartialFunsIn M δ (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδM : δ ∈ M := hTrans aleph2In_mem hδ2
  obtain ⟨ι, hιM, hιInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ2
  let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
  let C1 := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM h2M
  have hC1M : C1 ∈ M := cntPartialFunsIn_mem h1M h2M
  let push := ZFSet.sep (fun pr => ∃ f ∈ Cδ, ∃ g ∈ C1, pr = ZFSet.pair f g ∧
    (∀ z ∈ g, ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
    (∀ x ∈ δ, ∀ y ∈ aleph1In M, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) (ZFSet.prod Cδ C1)
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=Cδ, 2=C1, 3=δ, 4=ω₁, 5=2, 6=ι`
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          (∀ z ∈ g, ∃ x ∈ ρ 3, ∃ y ∈ ρ 4, ∃ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
          (∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ∀ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.pair_mem 2 1 12).and
            ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isPair 1 0 3))))))).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((PureDelta0.pair_mem 2 1 11).imp
            ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.pair_mem 1 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ, C1, δ, aleph1In M, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCδM hC1M)
  have hPushInj : IsInjection Cδ C1 push := by
    refine ⟨⟨ZFSet.sep_subset, fun f hfCδ => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfSub, hfFn, hfDomCnt⟩ := (mem_cntPartialFunsIn hδM h2M).mp hfCδ
      let g := ZFSet.sep (fun z => ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b)
        (ZFSet.prod (aleph1In M) (zfNat.{u} 2))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ b ∈ ρ 3,
              ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair y b) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 2 1 7).and
              ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
        have hD1 := hRaw.toDefinable1 (M := M) [δ, aleph1In M, zfNat.{u} 2, ι, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M h2M)
      have hgFn : IsFunction g := by
        refine ⟨fun z hz => by
            obtain ⟨_, _, _, y, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨y, b, rfl⟩,
          fun y b₁ b₂ h1 h2 => ?_⟩
        obtain ⟨_, x₁, hx₁, y₁, hy₁, _, _, hι1, hf1, hE1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hf2, hE2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hxEq : x₁ = x₂ := hιInj.2 x₁ hx₁ x₂ hx₂ y hy₁ hι1 hι2
        subst hxEq; exact hfFn.2 x₁ b₁ b₂ hf1 hf2
      have hgDomCnt : IsCountableIn M (dom g) := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ dom f, ∃ y ∈ dom g, pr = ZFSet.pair x y ∧
          ZFSet.pair x y ∈ ι) (ZFSet.prod (dom f) (dom g))
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans (dom_mem hfM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hfM) (dom_mem hgM))
        refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hfM)
          ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun y hy => ?_⟩ hfDomCnt
        · obtain ⟨b, hxb⟩ := mem_dom.mp hx
          have hxδ := (ZFSet.pair_mem_prod.mp (hfSub hxb)).1
          have hb2 := (ZFSet.pair_mem_prod.mp (hfSub hxb)).2
          obtain ⟨y, hxy, hyu⟩ := hιInj.1.2 x hxδ
          have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
          have hyDom : y ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hy1, hb2⟩, x, hxδ, y, hy1, b, hb2, hxy, hxb, rfl⟩⟩
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hyDom⟩, x, hx, y, hyDom,
            rfl, hxy⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxy'⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hyu y' hxy'
        · obtain ⟨b, hyb⟩ := mem_dom.mp hy
          obtain ⟨_, x, _, _, _, _, _, hxy, hxb, hEq⟩ := ZFSet.mem_sep.mp hyb
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hxDom : x ∈ dom f := mem_dom.mpr ⟨b, hxb⟩
          exact ⟨x, hxDom, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hy⟩,
            x, hxDom, y, hy, rfl, hxy⟩⟩
      have hgC1 : g ∈ C1 :=
        (mem_cntPartialFunsIn h1M h2M).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfCδ, hgC1⟩, f, hfCδ, g, hgC1, rfl,
        fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx y hy b hb hxy hxb =>
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩⟩,
        fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨x, hx, y, hy, b, hb, hxy, hxb, rfl⟩ := hFwd z hz
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩
      · rintro ⟨_, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩; exact hBwd x hx y hy b hb hxy hxb
    · obtain ⟨_, _, _, _, _, hEq1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hf₁Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₁).2.1
      have hf₂Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₂).2.1
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd2 _ (hBwd1 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₂Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd1 _ (hBwd2 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
  exact hasInjectionIn_trans hCδM hC1M h1M ⟨push, hPushM, hPushInj⟩
    (b2_hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch hCH)

private theorem b2_addOmega1_cc_bound_D2 (hCH : CHIn M) {F δ₀ : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F)
    (hδ₀2 : δ₀ ∈ aleph2In M) :
    ∃ δ₂ ∈ aleph2In M, ∀ d ∈ δ₀, ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
      ∃ ξ ∈ δ₂, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
        ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδ₀M := hTrans h2M hδ₀2
  let Cδ₀ := cntPartialFunsIn M δ₀ (zfNat.{u} 2)
  have hCδ₀M : Cδ₀ ∈ M := cntPartialFunsIn_mem hδ₀M hTwoM
  have hCδ₀Inj1 : HasInjectionIn M Cδ₀ (aleph1In M) :=
    b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ₀2
  let D₂ := ZFSet.sep (fun ξ => ∃ h ∈ Cδ₀, (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
    ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (aleph2In M)
  have hD₂M : D₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ h ∈ ρ 1, (∃ T ∈ ran (ρ 2), ZFSet.pair (ρ 0) T ∈ ρ 2 ∧ h ⊆ T) ∧
          ∀ ξ' ∈ ρ 0, ∀ T' ∈ ran (ρ 2), ZFSet.pair ξ' T' ∈ ρ 2 → ¬ (h ⊆ T')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.subset 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.subset 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ₀, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) h2M
  have hD₂Inj1 : HasInjectionIn M D₂ (aleph1In M) := by
    let Cgood := ZFSet.sep
      (fun h => ∃ ξ ∈ aleph2In M, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) Cδ₀
    have hCgoodM : Cgood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ T ∈ ran (ρ 2), ZFSet.pair ξ T ∈ ρ 2 ∧ ρ 0 ⊆ T) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.subset 2 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hCδ₀M
    let g := ZFSet.sep (fun pr => ∃ h ∈ Cgood, ∃ ξ ∈ D₂, pr = ZFSet.pair h ξ ∧
      (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
      ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (ZFSet.prod Cgood D₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ h ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair h ξ ∧
            (∃ T ∈ ran (ρ 3), ZFSet.pair ξ T ∈ ρ 3 ∧ h ⊆ T) ∧
            ∀ ξ' ∈ ξ, ∀ T' ∈ ran (ρ 3), ZFSet.pair ξ' T' ∈ ρ 3 → ¬ (h ⊆ T')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.subset 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.subset 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Cgood, D₂, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCgoodM hD₂M)
    refine hasInjectionIn_trans hD₂M hCgoodM h1M (hasInjectionIn_of_hasSurjectionIn hD₂M hCgoodM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun h hh => ?_⟩, fun ξ hξ => ?_⟩)
      (hasInjectionIn_trans hCgoodM hCδ₀M h1M (hasInjectionIn_of_subset hCgoodM ZFSet.sep_subset)
        hCδ₀Inj1)
    · obtain ⟨hhCδ₀, ξ₁, hξ₁2, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩ := ZFSet.mem_sep.mp hh
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
      have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁2, rfl, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩
      obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ ξ' ∈ ξ₀, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T') :=
        fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩
      refine ⟨ξ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hh, hξ₀D₂⟩, h, hh, ξ₀, hξ₀D₂, rfl,
        ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, hξ'D₂, hEq, ⟨T', hT'Ran, hξ'T', hhT'⟩, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ'D₂).1) (isOrdinal_aleph2In.mem hξ₀2) with
        hlt | rfl | hgt
      · exact (hMin₀ ξ' hlt T' hT'Ran hξ'T' hhT').elim
      · rfl
      · exact (hMin' ξ₀ hgt T₀ hT₀Ran hξ₀T₀ hhT₀).elim
    · obtain ⟨hξ2, h, hhCδ₀, hHit, hMin⟩ := ZFSet.mem_sep.mp hξ
      have hhGood : h ∈ Cgood := ZFSet.mem_sep.mpr ⟨hhCδ₀, ξ, hξ2, hHit⟩
      exact ⟨h, hhGood, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hhGood, hξ⟩, h, hhGood, ξ, hξ, rfl, hHit, hMin⟩⟩
  obtain ⟨δ₂, hδ₂2, hδ₂Bound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₂M ZFSet.sep_subset hD₂Inj1
  refine ⟨δ₂, hδ₂2, fun d hdδ₀ η hη2 S hSRan hηS => ?_⟩
  have hdSubδ₀ : d ⊆ δ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀
  have hSM : S ∈ M := hTrans (ran_mem hFM) hSRan
  have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hηS)).2
  let h := ZFSet.sep (fun z => ∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) S
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair u b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
    have hD1 := hRaw.toDefinable1 (M := M) [d, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTrans hδ₀M hdδ₀
      · exact hTwoM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hSM
  have hhCδ₀ : h ∈ Cδ₀ := (mem_cntPartialFunsIn hδ₀M hTwoM).mpr
    ⟨hhM, fun z hz => by
        obtain ⟨_, u, hud, b, hb2, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hdSubδ₀ hud, hb2⟩,
      ⟨fun z hz => hSCnt.2.2.1.1 z (ZFSet.sep_subset hz),
        fun x y₁ y₂ h1 h2 => hSCnt.2.2.1.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩,
      isCountableIn_of_subset (dom_mem hhM) (dom_mem hSM)
        (fun x hx => let ⟨b, hxb⟩ := mem_dom.mp hx; mem_dom.mpr ⟨b, ZFSet.sep_subset hxb⟩)
        hSCnt.2.2.2⟩
  let Smin : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
  have hSminNe : Smin.Nonempty := ⟨η.rank, η, hη2, rfl, S, hSRan, hηS, ZFSet.sep_subset⟩
  obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Smin hSminNe
  have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩,
    fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Smin
        ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')⟩
  exact ⟨ξ₀, hδ₂Bound hξ₀D₂, T₀, hT₀Ran, hξ₀T₀, fun z hz hIn => hhT₀ (ZFSet.mem_sep.mpr ⟨hz, hIn⟩)⟩

/-- Helper for `addOmega1Poset_aleph2_cc_of_ch`: builds the `ω₁`-chain `γ : ω₁ → ω₂` closing
under domains and restrictions of `F : ω₂ → cntPartialFunsIn M ω₂ 2`. -/
private theorem b2_addOmega1_cc_closing_chain (hCH : CHIn M) {F : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F) :
    ∃ γ ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
      (∀ α ∈ aleph1In M, ∀ β ∈ α, apply γ β ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξ ∈ apply γ β,
        ∀ z ∈ apply F ξ, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
          z = ZFSet.pair u b → u ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ η ∈ aleph2In M, ∃ ξ ∈ apply γ α,
        ∀ z ∈ apply F η, (∃ u ∈ apply γ β, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) →
          z ∈ apply F ξ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let Step (α r y : ZFSet.{u}) : Prop :=
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r → d ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ ξ ∈ d, ∀ S ∈ ran F, ZFSet.pair ξ S ∈ F →
        ∀ z ∈ S, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2, z = ZFSet.pair u b → u ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
        ∃ ξ ∈ y, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
          ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T)
  have hStepDef : Definable3 M Step := by
    -- Env: `0=α, 1=r, 2=y, 3=ω₂, 4=F, 5=2`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 → d ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ ξ ∈ d, ∀ S ∈ ran (ρ 4), ZFSet.pair ξ S ∈ ρ 4 →
            ∀ z ∈ S, ∀ u ∈ ρ 3, ∀ b ∈ ρ 5, z = ZFSet.pair u b → u ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ η ∈ ρ 3, ∀ S ∈ ran (ρ 4), ZFSet.pair η S ∈ ρ 4 →
            ∃ ξ ∈ ρ 2, ∃ T ∈ ran (ρ 4), ZFSet.pair ξ T ∈ ρ 4 ∧
              ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ ρ 5, z = ZFSet.pair u b) → z ∈ T)) :=
      (PureDelta0.ball 0 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4)))).and
      ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 0 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.ball 0 (PureDelta0.ball 8 (PureDelta0.ball 11
            ((PureDelta0.isPair 1 0 2).imp (PureDelta0.mem 1 9))))))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 5 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.bex 6 (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 1 0 10).and
            (PureDelta0.ball 2 ((PureDelta0.bex 5 (PureDelta0.bex 13
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))))
    have hD3 := hRaw.toDefinable3 (M := M) [aleph2In M, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact hD3.of_iff fun _ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hStepEx : ∀ α ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc α (aleph2In M) r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ aleph2In M, Step α r y := by
    intro α hα1 r hrM hrFunc _
    -- Bound `ran r` below `δ₀ ∈ ω₂`.
    have hRanRCnt : HasInjectionIn M (ran r) (aleph1In M) :=
      hasInjectionIn_trans (ran_mem hrM) (hTrans h1M hα1) h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hrM) (hTrans h1M hα1)
          ⟨r, hrM, ⟨fun z hz => by
            obtain ⟨β, hβ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hrFunc.2⟩,
            fun d hd => let ⟨β, hβd⟩ := mem_ran.mp hd
              ⟨β, (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).1, hβd⟩⟩)
        (hasInjectionIn_of_subset (hTrans h1M hα1) (isOrdinal_aleph1In.isTransitive _ hα1))
    have hRanRSub : ran r ⊆ aleph2In M := fun d hd =>
      let ⟨_, hβd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).2
    obtain ⟨δ₀, hδ₀2, hδ₀Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hrM) hRanRSub hRanRCnt
    have hδ₀M := hTrans h2M hδ₀2
    have hδ₀Inj1 : HasInjectionIn M δ₀ (aleph1In M) :=
      hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ₀2
    -- Set 1: `D₁ = ⋃_{ξ ∈ δ₀} dom (apply F ξ) ⊆ ω₂` has size `≤ ℵ₁`, bounded by `δ₁ ∈ ω₂`.
    let D₁ := ZFSet.sep (fun u => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair u b ∈ S) (aleph2In M)
    have hD₁M : D₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 2), ZFSet.pair ξ S ∈ ρ 2 ∧ ∃ b ∈ ρ 3, ZFSet.pair (ρ 0) b ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 (PureDelta0.pair_mem 3 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [δ₀, F, zfNat.{u} 2] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) h2M
    have hD₁Inj1 : HasInjectionIn M D₁ (aleph1In M) := by
      let domFam := ZFSet.sep (fun D => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S)
        (TransitiveModel.powersetIn M (aleph2In M))
      have hDFamM : domFam ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans hNe hFM 1 0).and
            (Delta0Pred.isDom hTrans hNe 0 2)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem h2M)
      have hDFamInj1 : HasInjectionIn M domFam (aleph1In M) := by
        let g := ZFSet.sep (fun pr => ∃ ξ ∈ δ₀, ∃ D ∈ domFam, pr = ZFSet.pair ξ D ∧
          ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S) (ZFSet.prod δ₀ domFam)
        have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans hDFamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.bex_const hTrans (ran_mem hFM)
                ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
                  (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hδ₀M hDFamM)
        refine hasInjectionIn_trans hDFamM hδ₀M h1M (hasInjectionIn_of_hasSurjectionIn hDFamM hδ₀M
          ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξδ₀ => ?_⟩, fun D hD => ?_⟩) hδ₀Inj1
        · have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
          have hξDom : ξ ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hξ2
          have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hξDom
          have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)
          have hDomP : dom (apply F ξ) ∈ TransitiveModel.powersetIn M (aleph2In M) :=
            (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u hu =>
              let ⟨b, hub⟩ := mem_dom.mp hu; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub)).1⟩
          have hDomDF : dom (apply F ξ) ∈ domFam := ZFSet.mem_sep.mpr
            ⟨hDomP, ξ, hξδ₀, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩
          refine ⟨dom (apply F ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hDomDF⟩,
            ξ, hξδ₀, dom (apply F ξ), hDomDF, rfl, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩,
            fun D hD => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, S, _, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rw [hDEq, (isFunction_of_isFunc hFFunc).2 ξ S (apply F ξ) hξS hPair]
        · obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          exact ⟨ξ, hξδ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hD⟩,
            ξ, hξδ₀, D, hD, rfl, S, hSRan, hξS, hDEq⟩⟩
      have hD₁Sub : D₁ ⊆ ZFSet.sUnion domFam := fun u hu => by
        obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, b, _, hub⟩ := ZFSet.mem_sep.mp hu
        have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
        have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
        have hDomP : dom S ∈ TransitiveModel.powersetIn M (aleph2In M) :=
          (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u' hu' =>
            let ⟨b', hub'⟩ := mem_dom.mp hu'; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub')).1⟩
        exact ZFSet.mem_sUnion.mpr ⟨dom S, ZFSet.mem_sep.mpr ⟨hDomP, ξ, hξδ₀, S, hSRan, hξS, rfl⟩,
          mem_dom.mpr ⟨b, hub⟩⟩
      refine hasInjectionIn_trans hD₁M (TransitiveModel.sUnion_mem hDFamM) h1M
        (hasInjectionIn_of_subset hD₁M hD₁Sub)
        (hasInjectionIn_sUnion_of_aleph1 hDFamM hDFamInj1 fun D hD => ?_)
      obtain ⟨_, ξ, hξδ₀, S, _, hξS, rfl⟩ := ZFSet.mem_sep.mp hD
      have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
      exact hasInjectionIn_trans (dom_mem hSCnt.1) hW h1M hSCnt.2.2.2
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ₁, hδ₁2, hδ₁Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₁M ZFSet.sep_subset hD₁Inj1
    obtain ⟨δ₂, hδ₂2, hδ₂Spec⟩ := b2_addOmega1_cc_bound_D2 hCH hFM hFFunc hδ₀2
    -- Take `y = max(δ₀, δ₁, δ₂) ∈ ω₂`!
    obtain ⟨y, hy2, hδ₀y, hδ₁y, hδ₂y⟩ : ∃ y ∈ aleph2In M, δ₀ ⊆ y ∧ δ₁ ⊆ y ∧ δ₂ ⊆ y := by
      have hMax : ∀ a ∈ aleph2In M, ∀ b ∈ aleph2In M, ∃ c ∈ aleph2In M, a ⊆ c ∧ b ⊆ c := by
        intro a ha b hb
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
            (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
        · exact ⟨b, hb, (isOrdinal_aleph2In.mem hb).isTransitive _ hlt, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, (isOrdinal_aleph2In.mem ha).isTransitive _ hgt⟩
      obtain ⟨c, hc2, h0c, h1c⟩ := hMax δ₀ hδ₀2 δ₁ hδ₁2
      obtain ⟨y, hy2, hcy, h2y⟩ := hMax c hc2 δ₂ hδ₂2
      exact ⟨y, hy2, fun z hz => hcy (h0c hz), fun z hz => hcy (h1c hz), h2y⟩
    refine ⟨y, hy2, fun β _ d _ hβd => hδ₀y (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)),
      fun β _ d _ hβd ξ hξd S hSRan hξS z hz u hu2 b hb2 hEq => ?_,
      fun β _ d _ hβd η hη2 S hSRan hηS => ?_⟩
    · have hdδ₀ := hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)
      have hξδ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀ hξd
      exact hδ₁y (hδ₁Bound (ZFSet.mem_sep.mpr ⟨hu2, ξ, hξδ₀, S, hSRan, hξS, b, hb2, hEq ▸ hz⟩))
    · obtain ⟨ξ₀, hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩ :=
        hδ₂Spec d (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)) η hη2 S hSRan hηS
      exact ⟨ξ₀, hδ₂y hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩
  obtain ⟨γ, hγFuns, hγSpec⟩ :=
    exists_ord_seq_of_step h1M isOrdinal_aleph1In h2M h02 hStepDef hStepEx
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  have hPairγ : ∀ α ∈ aleph1In M, ∀ β ∈ α, ZFSet.pair β (apply γ β) ∈ restrict γ α :=
    fun α hα1 β hβα => mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hγFunc)
        (by rw [dom_eq_of_isFunc hγFunc]; exact isOrdinal_aleph1In.isTransitive _ hα1 hβα),
       β, hβα, apply γ β, rfl⟩
  have hPairF : ∀ ξ ∈ aleph2In M, ZFSet.pair ξ (apply F ξ) ∈ F := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hFFunc) (by rw [dom_eq_of_isFunc hFFunc]; exact hξ)
  refine ⟨γ, hγFuns,
    fun α hα1 β hβα => (hγSpec α hα1).1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα),
    fun α hα1 β hβα ξ hξ z hz u hu2 b hb2 hEq => ?_,
    fun α hα1 β hβα η hη2 => ?_⟩
  · have hξ2 := isOrdinal_aleph2In.isTransitive _
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) hξ
    exact (hγSpec α hα1).2.1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      ξ hξ (apply F ξ) (mem_ran.mpr ⟨ξ, hPairF ξ hξ2⟩) (hPairF ξ hξ2) z hz u hu2 b hb2 hEq
  · obtain ⟨ξ, hξ, T, _, hξT, hSub⟩ := (hγSpec α hα1).2.2 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      η hη2 (apply F η) (mem_ran.mpr ⟨η, hPairF η hη2⟩) (hPairF η hη2)
    have hTEq : T = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hξT).symm
    exact ⟨ξ, hξ, hTEq ▸ hSub⟩

/-- Helper for `addOmega1Poset_aleph2_cc_of_ch`: reindexes an `ω₂`-indexed antichain of
`Add(ω₁, κ)` onto domain `ω₂`, yielding `F : ω₂ → cntPartialFunsIn M ω₂ 2` with pairwise
disagreeing values. -/
private theorem b2_addOmega1_cc_reindex_to_aleph2 {κ A e : ZFSet.{u}}
    (hκM : κ ∈ M) (hAM : A ∈ M) (hAAnti : (addOmega1Poset M κ hκM).IsAntichain A)
    (heM : e ∈ M) (heInj : IsInjection (aleph2In M) A e) :
    ∃ F ∈ M, ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F ∧
      ∀ ξ₁ ∈ aleph2In M, ∀ ξ₂ ∈ aleph2In M, ξ₁ ≠ ξ₂ →
        ∃ u ∈ aleph2In M, ∃ b₁ ∈ zfNat.{u} 2, ∃ b₂ ∈ zfNat.{u} 2,
          ZFSet.pair u b₁ ∈ apply F ξ₁ ∧ ZFSet.pair u b₂ ∈ apply F ξ₂ ∧ b₁ ≠ b₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hK1M := TransitiveModel.prod_mem hκM h1M
  -- `domMap : ω₂ → 𝒫(κ × ω₁)` sends `ξ ↦ dom (apply e ξ)`.
  let domMap := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M,
    ∃ D ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)),
    pr = ZFSet.pair ξ D ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ D = dom p)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))))
  have hDomMapM : domMap ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M
      (Delta0Pred.bex_const hTrans (TransitiveModel.powersetIn_mem hK1M)
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.bex_const hTrans hAM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 2 0).and
              (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M (TransitiveModel.powersetIn_mem hK1M))
  have hDomMapFunc : ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))) domMap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hξDom : ξ ∈ dom e := by rw [dom_eq_of_isFunc heInj.1]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc heInj.1) hξDom
    have hpA := apply_mem_codomain heInj.1 hξ
    have hpP := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    have hDP : dom (apply e ξ) ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)) :=
      (TransitiveModel.mem_powersetIn hK1M).mpr ⟨dom_mem hpP.1, fun x hx =>
        let ⟨b, hxb⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpP.2.1 hxb)).1⟩
    refine ⟨dom (apply e ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDP⟩,
      ξ, hξ, dom (apply e ξ), hDP, rfl, apply e ξ, hpA, hPair, rfl⟩, fun D hD => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hDEq, (isFunction_of_isFunc heInj.1).2 ξ p (apply e ξ) hξp hPair]
  have hDomMapApp : ∀ ξ ∈ aleph2In M, apply domMap ξ = dom (apply e ξ) := fun ξ hξ => by
    have hξDom : ξ ∈ dom domMap := by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc hDomMapFunc) hξDom
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, hD⟩ := ZFSet.pair_inj.mp hEq
    rw [hD, hDEq, apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξp]
  let U := ZFSet.sUnion (ran domMap)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hDomMapM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) :=
    hasInjectionIn_sUnion_of_indexed_countable h2M
      (hasInjectionIn_infinite_ord_prod_omega h2M isOrdinal_aleph2In (omega_subset_alephNatIn 2))
      hDomMapM (isFunction_of_isFunc hDomMapFunc) (dom_eq_of_isFunc hDomMapFunc) fun ξ hξ => by
        rw [hDomMapApp ξ hξ]
        exact ((mem_addOmega1Poset_P hκM).mp (hAAnti.1 (apply_mem_codomain heInj.1 hξ))).2.2.2
  obtain ⟨ι, hιM, hιInj⟩ := hUInj2
  let C2 := cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)
  have hC2M : C2 ∈ M := cntPartialFunsIn_mem h2M hTwoM
  let F := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M, ∃ g ∈ C2, pr = ZFSet.pair ξ g ∧
    ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧
      (∀ z ∈ g, ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
      (∀ x ∈ U, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) (ZFSet.prod (aleph2In M) C2)
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=C2, 3=A, 4=e, 5=U, 6=2, 7=ι`
        ∃ ξ ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair ξ g ∧ ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
          (∀ z ∈ g, ∃ x ∈ ρ 5, ∃ u ∈ ρ 1, ∃ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
          (∀ x ∈ ρ 5, ∀ u ∈ ρ 1, ∀ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.bex 12
            ((PureDelta0.pair_mem 2 1 14).and
              ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.isPair 1 0 3))))))).and
          (PureDelta0.ball 8 (PureDelta0.ball 5 (PureDelta0.ball 11
            ((PureDelta0.pair_mem 2 1 13).imp
              ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.pair_mem 1 0 4)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, C2, A, e, U, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hC2M)
  have hDomSubU : ∀ ξ ∈ aleph2In M, dom (apply e ξ) ⊆ U := fun ξ hξ x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply domMap ξ, mem_ran.mpr ⟨ξ, pair_apply_mem
      (isFunction_of_isFunc hDomMapFunc) (by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ)⟩,
      (hDomMapApp ξ hξ).symm ▸ hx⟩
  have hFFunc : ZFSet.IsFunc (aleph2In M) C2 F := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    let p := apply e ξ
    have hpA : p ∈ A := apply_mem_codomain heInj.1 hξ
    have hξp : ZFSet.pair ξ p ∈ e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      (by rw [dom_eq_of_isFunc heInj.1]; exact hξ)
    obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    let g := ZFSet.sep (fun z => ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ u ∈ ρ 2, ∃ b ∈ ρ 3,
            ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair u b) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.pair_mem 2 1 7).and
            ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
      have hD1 := hRaw.toDefinable1 (M := M) [U, aleph2In M, zfNat.{u} 2, ι, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h2M hTwoM)
    have hgFn : IsFunction g := by
      refine ⟨fun z hz => by
          obtain ⟨_, _, _, u, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨u, b, rfl⟩,
        fun u b₁ b₂ h1 h2 => ?_⟩
      obtain ⟨_, x₁, hx₁, u₁, hu₁, _, _, hι1, hp1, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hp2, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hιInj.2 x₁ hx₁ x₂ hx₂ u hu₁ hι1 hι2] at hp1
      exact hpFn.2 x₂ b₁ b₂ hp1 hp2
    have hgDomCnt : IsCountableIn M (dom g) := by
      let surj := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ u ∈ dom g, pr = ZFSet.pair x u ∧
        ZFSet.pair x u ∈ ι) (ZFSet.prod (dom p) (dom g))
      have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans (dom_mem hpM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hpM) (dom_mem hgM))
      refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hpM)
        ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun u hu => ?_⟩ hpDomCnt
      · obtain ⟨b, hxb⟩ := mem_dom.mp hx
        have hxU := hDomSubU ξ hξ hx
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x hxU
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        have huDom : u ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu2, hb2⟩, x, hxU, u, hu2, b, hb2, hxu, hxb, rfl⟩⟩
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huDom⟩,
          x, hx, u, huDom, rfl, hxu⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, x, _, _, _, _, _, hxu, hxb, hEq⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨x, mem_dom.mpr ⟨b, hxb⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hxb⟩, hu⟩, x, mem_dom.mpr ⟨b, hxb⟩, u, hu,
            rfl, hxu⟩⟩
    have hgC2 : g ∈ C2 :=
      (mem_cntPartialFunsIn h2M hTwoM).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgC2⟩, ξ, hξ, g, hgC2, rfl,
      p, hpA, hξp, fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx u hu b hb hxu hxb =>
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, rfl⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hp'Eq : p' = p := (isFunction_of_isFunc heInj.1).2 ξ p' p hξp' hξp
    subst hp'Eq
    ext z; rw [ZFSet.mem_sep]
    exact ⟨fun hz => let ⟨x, hx, u, hu, b, hb, hxu, hxb, hE⟩ := hFwd z hz
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, hE⟩,
      fun ⟨_, x, hx, u, hu, b, hb, hxu, hxb, hE⟩ => hE ▸ hBwd x hx u hu b hb hxu hxb⟩
  refine ⟨F, hFM, hFFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hne => ?_⟩
  have hPair1 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₁)
  have hPair2 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₂)
  obtain ⟨_, _, _, _, _, hE1, p₁, hp₁A, hξ₁p₁, _, hBwd1⟩ := ZFSet.mem_sep.mp hPair1
  obtain ⟨rfl, hGEq1⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨_, _, _, _, _, hE2, p₂, hp₂A, hξ₂p₂, _, hBwd2⟩ := ZFSet.mem_sep.mp hPair2
  obtain ⟨rfl, hGEq2⟩ := ZFSet.pair_inj.mp hE2
  have hpNe : p₁ ≠ p₂ := fun hEq => hne (heInj.2 ξ₁ hξ₁ ξ₂ hξ₂ p₁ hp₁A hξ₁p₁ (hEq ▸ hξ₂p₂))
  have hNotAgree : ¬ ∀ x b₁ b₂, ZFSet.pair x b₁ ∈ p₁ → ZFSet.pair x b₂ ∈ p₂ → b₁ = b₂ :=
    fun hAg => hAAnti.2 p₁ hp₁A p₂ hp₂A hpNe
      (addOmega1Poset_union_compat hκM (hAAnti.1 hp₁A) (hAAnti.1 hp₂A) hAg)
  push Not at hNotAgree
  obtain ⟨x, b₁, b₂, h1, h2, hbNe⟩ := hNotAgree
  have hp₁Eq : p₁ = apply e ξ₁ := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξ₁p₁).symm
  have hxU : x ∈ U := hDomSubU ξ₁ hξ₁ (hp₁Eq ▸ mem_dom.mpr ⟨b₁, h1⟩)
  have hb₁2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₁A)).2.1 h1)).2
  have hb₂2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₂A)).2.1 h2)).2
  obtain ⟨u, hxu, _⟩ := hιInj.1.2 x hxU
  have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
  exact ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, hGEq1 ▸ hBwd1 x hxU u hu2 b₁ hb₁2 hxu h1,
    hGEq2 ▸ hBwd2 x hxU u hu2 b₂ hb₂2 hxu h2, hbNe⟩

/-- **Under `CH`, `Add(ω₁, κ)` Has the `ℵ₂`-cc**: every antichain `A ∈ M` of `Add(ω₁, κ)` has size
`≤ ℵ₁^M`. -/
theorem addOmega1Poset_aleph2_cc_of_ch (hCH : CHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasAleph2CC M (addOmega1Poset M κ hκM) := by
  intro A hAM hAAnti
  by_contra hNotInj
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAM h1M hNotInj
  obtain ⟨F, hFM, hFFunc, hFDisj⟩ := b2_addOmega1_cc_reindex_to_aleph2 hκM hAM hAAnti heM heInj
  obtain ⟨γ, hγFuns, hγMono, hγDom, hγRefl⟩ := b2_addOmega1_cc_closing_chain hCH hFM hFFunc
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  -- `γStar = sUnion (ran γ) ∈ ω₂`.
  have hRanγInj1 : HasInjectionIn M (ran γ) (aleph1In M) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun z hz => by
        obtain ⟨α, hα, d, _, rfl⟩ := ZFSet.mem_prod.mp (hγFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hγFunc.2⟩,
        fun d hd => let ⟨α, hαd⟩ := mem_ran.mp hd
          ⟨α, (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).1, hαd⟩⟩
  have hRanγSub : ran γ ⊆ aleph2In M := fun d hd =>
    let ⟨_, hαd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).2
  let γStar := ZFSet.sUnion (ran γ)
  have hγStarM : γStar ∈ M := TransitiveModel.sUnion_mem (ran_mem hγM)
  have hγStarOrd : ZFSet.IsOrdinal γStar := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨d, hd, (isOrdinal_aleph2In.mem (hRanγSub hd)).isTransitive _ hxd hy⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem (hRanγSub hd)).mem hxd
  have hγStar2 : γStar ∈ aleph2In M := by
    obtain ⟨δ, hδ2, hδBound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hγM) hRanγSub hRanγInj1
    have hSubδ : γStar ⊆ δ := fun x hx => by
      obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδBound hd) hxd
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (isOrdinal_aleph2In.mem hδ2) with
      hlt | rfl | hgt
    · exact isOrdinal_aleph2In.isTransitive _ hδ2 hlt
    · exact hδ2
    · exact (ZFSet.mem_irrefl _ (hSubδ hgt)).elim
  have hγSubStar : ∀ α ∈ aleph1In M, apply γ α ⊆ γStar := fun α hα x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply γ α, mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hγFunc)
      (by rw [dom_eq_of_isFunc hγFunc]; exact hα)⟩, hx⟩
  -- `dom (apply F γStar) ∩ γStar` is countable, so bounded below `apply γ α₀` for some `α₀ ∈ ω₁`.
  have hFS := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hγStar2)
  let D := dom (apply F γStar) ∩ γStar
  have hDM : D ∈ M := TransitiveModel.inter_mem (dom_mem hFS.1) hγStarM
  have hDCnt : IsCountableIn M D :=
    isCountableIn_of_subset hDM (dom_mem hFS.1) (fun x hx => (ZFSet.mem_inter.mp hx).1) hFS.2.2.2
  -- For each `u ∈ D`, pick the least `α ∈ ω₁` with `u ∈ apply γ α`; the image is countable in `ω₁`.
  let hits := ZFSet.sep (fun α => ∃ u ∈ D, (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
    ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (aleph1In M)
  have hHitsM : hits ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, (∃ d ∈ ran (ρ 2), ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ u ∈ d) ∧
          ∀ β ∈ ρ 0, ∀ d' ∈ ran (ρ 2), ZFSet.pair β d' ∈ ρ 2 → ¬ (u ∈ d')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.mem 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  have hHitsCnt : IsCountableIn M hits := by
    let g := ZFSet.sep (fun pr => ∃ u ∈ D, ∃ α ∈ hits, pr = ZFSet.pair u α ∧
      (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
      ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (ZFSet.prod D hits)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ u ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair u α ∧
            (∃ d ∈ ran (ρ 3), ZFSet.pair α d ∈ ρ 3 ∧ u ∈ d) ∧
            ∀ β ∈ α, ∀ d' ∈ ran (ρ 3), ZFSet.pair β d' ∈ ρ 3 → ¬ (u ∈ d')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, hits, γ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hDM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hDM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huD => ?_⟩, fun α hα => ?_⟩ hDCnt
    · obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
      obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
      have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
      let S : Set Ordinal.{u} :=
        { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
      have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
      obtain ⟨α₀, hα₀1, hα₀r, d₀, hd₀Ran, hα₀d₀, hud₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ β ∈ α₀, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d' :=
        fun β hβ d' hd'Ran hβd' hud' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, isOrdinal_aleph1In.isTransitive _ hα₀1 hβ, rfl, d', hd'Ran, hβd', hud'⟩
          (hα₀r ▸ ZFSet.rank_lt_of_mem hβ)
      have hα₀H : α₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hα₀1, u, huD, ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩
      refine ⟨α₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα₀H⟩, u, huD, α₀, hα₀H, rfl,
        ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'H, hEq, ⟨d', hd'Ran, hα'd', hud'⟩, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hα'H).1) (isOrdinal_aleph1In.mem hα₀1) with
        hlt | rfl | hgt
      · exact (hMin₀ α' hlt d' hd'Ran hα'd' hud').elim
      · rfl
      · exact (hMin' α₀ hgt d₀ hd₀Ran hα₀d₀ hud₀).elim
    · obtain ⟨_, u, huD, hHit, hMin⟩ := ZFSet.mem_sep.mp hα
      exact ⟨u, huD, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα⟩, u, huD, α, hα, rfl, hHit, hMin⟩⟩
  obtain ⟨α₀, hα₀1, hα₀Bound⟩ :=
    exists_bound_of_isCountableIn_aleph1 hHitsM ZFSet.sep_subset hHitsCnt
  -- Every `u ∈ D` belongs to `apply γ α₀`!
  have hDSubγ : D ⊆ apply γ α₀ := by
    intro u huD
    obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
    obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
    have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
    let S : Set Ordinal.{u} :=
      { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
    have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
    obtain ⟨β, hβ1, hβr, d, hdRan, hβd, hud⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hβHits : β ∈ hits := ZFSet.mem_sep.mpr ⟨hβ1, u, huD, ⟨d, hdRan, hβd, hud⟩,
      fun β' hβ' d' hd'Ran hβ'd' hud' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨β', isOrdinal_aleph1In.isTransitive _ hβ1 hβ', rfl, d', hd'Ran, hβ'd', hud'⟩
        (hβr ▸ ZFSet.rank_lt_of_mem hβ')⟩
    have hβα₀ := hα₀Bound β hβHits
    have hdEq : d = apply γ β := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hβd).symm
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₀1)).isTransitive _
      (hγMono α₀ hα₀1 β hβα₀) (hdEq ▸ hud)
  -- Apply `hγRefl` at `α₁ = α₀ + 1` and `hγDom` at `α₂ = α₀ + 2`!
  let α₁ := insert α₀ α₀
  let α₂ := insert α₁ α₁
  have hα₁1 : α₁ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₀ hα₀1
  have hα₂1 : α₂ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₁ hα₁1
  obtain ⟨ξ, hξγ₁, hRefl⟩ := hγRefl α₁ hα₁1 α₀ (ZFSet.mem_insert _ _) γStar hγStar2
  have hξ2 : ξ ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ (apply_mem_codomain hγFunc hα₁1) hξγ₁
  have hξLtStar : ξ ∈ γStar := hγSubStar α₂ hα₂1
    ((isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₂1)).isTransitive _
      (hγMono α₂ hα₂1 α₁ (ZFSet.mem_insert _ _)) hξγ₁)
  have hξNe : ξ ≠ γStar := fun hEq => ZFSet.mem_irrefl γStar (hEq ▸ hξLtStar)
  obtain ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, huF₁, huF₂, hbNe⟩ := hFDisj ξ hξ2 γStar hγStar2 hξNe
  have huγ₂ : u ∈ apply γ α₂ := hγDom α₂ hα₂1 α₁ (ZFSet.mem_insert _ _) ξ hξγ₁
    (ZFSet.pair u b₁) huF₁ u hu2 b₁ hb₁2 rfl
  have huStar : u ∈ γStar := hγSubStar α₂ hα₂1 huγ₂
  have huD : u ∈ D := ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨b₂, huF₂⟩, huStar⟩
  have huF₁' : ZFSet.pair u b₂ ∈ apply F ξ :=
    hRefl (ZFSet.pair u b₂) huF₂ ⟨u, hDSubγ huD, b₂, hb₂2, rfl⟩
  have hFξFn := ((mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)).2.2.1
  exact hbNe (hFξFn.2 u b₁ b₂ huF₁ huF₁')

private theorem b2_addOmega1_dense_split_pair {κ ξ₁ ξ₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₁ : ξ₁ ∈ κ) (hξ₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) (addOmega1Poset M κ hκM).P
    D ∈ M ∧ (addOmega1Poset M κ hκM).IsDense D := by
  let poset := addOmega1Poset M κ hκM
  have hTransM := TransitiveModel.trans (M := M)
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M' : aleph1In M ∈ M := aleph1In_mem
  have h0M : zfNat.{u} 0 ∈ M := hTransM hWM (zfNat_mem_omega 0)
  have h1NumM : zfNat.{u} 1 ∈ M := hTransM hWM (zfNat_mem_omega 1)
  have h2NumM : zfNat.{u} 2 ∈ M := hTransM hWM (zfNat_mem_omega 2)
  let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
    ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair (ρ 2) α) ∧
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 5) ∧ u = ZFSet.pair (ρ 3) α)) :=
      PureDelta0.bex 1
        ((PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 6 3 0))))).and
         (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 9 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ξ₁, ξ₂, zfNat.{u} 1, zfNat.{u} 0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M'
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂
        · exact h1NumM
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) poset.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => and_congr ?_ ?_
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₁ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₁ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₂ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₂ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp hpP
  let used := ZFSet.sep (fun α => ZFSet.pair ξ₁ α ∈ dom p ∨ ZFSet.pair ξ₂ α ∈ dom p) (aleph1In M)
  have hUsedM : used ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) b) ∨
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 0)) b)) :=
      have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
        (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
          (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
      (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 4 2 0 1))).or
        (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 5 2 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [p, ξ₁, ξ₂, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hpM
      · exact hTransM hκM hξ₁
      · exact hTransM hκM hξ₂
      · exact h2NumM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M'
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      mem_dom]
    refine or_congr ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
      ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
  have hUsedCnt : IsCountableIn M used := by
    let domP0 := ZFSet.sep (fun x => ∃ α ∈ used, x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)
      (dom p)
    have hDP0M : domP0 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) α ∨ ρ 0 = ZFSet.pair (ρ 3) α) :=
        PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).or (PureDelta0.isPair 4 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (dom_mem hpM)
    let surj' := ZFSet.sep (fun pr => ∃ x ∈ domP0, ∃ α ∈ used, pr = ZFSet.pair x α ∧
      (x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)) (ZFSet.prod domP0 used)
    have hSurj'M : surj' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
            (x = ZFSet.pair (ρ 3) α ∨ x = ZFSet.pair (ρ 4) α)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isPair 5 0 1).or (PureDelta0.isPair 6 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [domP0, used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hDP0M
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDP0M hUsedM)
    refine isCountableIn_of_hasSurjectionIn hUsedM hDP0M
      ⟨surj', hSurj'M, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun α hα => ?_⟩
      (isCountableIn_of_subset hDP0M (dom_mem hpM) ZFSet.sep_subset hpDomCnt)
    · obtain ⟨_, α, hαU, hEq⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hαU⟩,
        x, hx, α, hαU, rfl, hEq⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hEq'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hEq with rfl | rfl <;> rcases hEq' with h | h
      · exact (ZFSet.pair_inj.mp h).2.symm
      · exact (hne (ZFSet.pair_inj.mp h).1).elim
      · exact (hne (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2.symm
    · obtain ⟨_, h1 | h2⟩ := ZFSet.mem_sep.mp hα
      · have hx : ZFSet.pair ξ₁ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h1, α, hα, Or.inl rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inl rfl⟩⟩
      · have hx : ZFSet.pair ξ₂ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h2, α, hα, Or.inr rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inr rfl⟩⟩
  obtain ⟨α, hα1, hαFresh⟩ : ∃ α ∈ aleph1In M, α ∉ used := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset h1M' hUsedM hAll hUsedCnt)
  have hαM := hTransM h1M' hα1
  have hNot1 : ZFSet.pair ξ₁ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inl h⟩)
  have hNot2 : ZFSet.pair ξ₂ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inr h⟩)
  let e1 := ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1)
  let e2 := ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0)
  let q := insert e1 (insert e2 p)
  have he1M : e1 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM) h1NumM
  have he2M : e2 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) h0M
  have hqM : q ∈ M := TransitiveModel.insert_mem he1M (TransitiveModel.insert_mem he2M hpM)
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁, hα1⟩,
        zfNat_mem_iff.mpr (by omega)⟩
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₂, hα1⟩,
          zfNat_mem_iff.mpr (by omega)⟩
      · exact hpSub hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ⟨_, _, rfl⟩
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
          · exact ⟨_, _, rfl⟩
          · exact hpFn.1 z hzp,
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₂, h2⟩)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₁, h1⟩)).elim
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; exact (hNot2 (mem_dom.mpr ⟨y₂, h2⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; exact (hNot2 (mem_dom.mpr ⟨y₁, h1⟩)).elim
      · exact hpFn.2 x y₁ y₂ h1 h2
  have hDomqEq : dom q = insert (ZFSet.pair ξ₁ α) (insert (ZFSet.pair ξ₂ α) (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, h | h | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp h).1
      · exact Or.inr (Or.inl (ZFSet.pair_inj.mp h).1)
      · exact Or.inr (Or.inr ⟨y, h⟩)
    · rintro (rfl | rfl | ⟨y, hy⟩)
      · exact ⟨zfNat 1, Or.inl rfl⟩
      · exact ⟨zfNat 0, Or.inr (Or.inl rfl)⟩
      · exact ⟨y, Or.inr (Or.inr hy)⟩
  have hqDomCnt : IsCountableIn M (dom q) := by
    rw [hDomqEq]
    exact isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM)
      (TransitiveModel.insert_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM))
      (isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM)
        hpDomCnt)
  have hqP : q ∈ poset.P := (mem_addOmega1Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hqDomCnt⟩
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hqP, hpP, fun z hz =>
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩

/-- **Adding `κ` Subsets of `ω₁`**: forcing over `M : CTM` with `Add(ω₁, κ)` produces an injection
`κ ↪ 𝒫^{M[G]}(ω₁^{M[G]})` in `M[G]`. -/
theorem addOmega1Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    let MG := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph1In MG)) := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ genericSet poset G ↔ p ∈ G := fun p => mem_genericSet hG.subset
  -- `U = ⋃ G ∈ MG` is a partial function `(κ × ω₁^M) ⇀ 2`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : aleph1In MG ∈ MG := aleph1In_mem
  have h1M : aleph1In M.carrier ∈ MG := h1Eq ▸ h1MG
  have hOneMG : zfNat.{u} 1 ∈ MG := hTransMG hW (zfNat_mem_omega 1)
  have hU_MG : ZFSet.sUnion (genericSet poset G) ∈ MG := TransitiveModel.sUnion_mem hGSetMG
  let U := ZFSet.sUnion (genericSet poset G)
  have hP1MG := TransitiveModel.powersetIn_mem (M := MG) h1MG
  -- Define `Φ : κ → 𝒫^{MG}(ω₁^{MG})` sending `ξ ↦ { α ∈ ω₁^{MG} | pair (pair ξ α) 1 ∈ U }`.
  let Φ := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ S ∈ TransitiveModel.powersetIn MG (aleph1In MG),
    pr = ZFSet.pair ξ S ∧ ∀ α ∈ aleph1In MG,
      α ∈ S ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U)
    (ZFSet.prod κ (TransitiveModel.powersetIn MG (aleph1In MG)))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=κ, 2=𝒫(ω₁), 3=ω₁, 4=1, 5=U`
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧ ∀ α ∈ ρ 3,
          α ∈ S ↔ ∃ z ∈ ρ 5, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair ξ α) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 8 (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 10 2).and (PureDelta0.isPair 5 3 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG (aleph1In MG), aleph1In MG, zfNat.{u} 1, U] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hκMG hP1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun S =>
      and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun α =>
      imp_congr_right fun _ => iff_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨z, hzU, _, _, u, _, rfl, rfl⟩; exact hzU
    · intro hzU
      exact ⟨ZFSet.pair (ZFSet.pair ξ α) (zfNat 1), hzU, {ZFSet.pair ξ α},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U` is a function (since `G` is directed!).
  have hUFn : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ U → ZFSet.pair x y₂ ∈ U → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨p₁, hp₁, hx1⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, hx2⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed ((hMemGSet p₁).mp hp₁) ((hMemGSet p₂).mp hp₂)
    have : TransitiveModel M.carrier := M.model
    have hrFn := ((mem_addOmega1Poset_P hκM).mp (hG.subset hrG)).2.2.1
    exact hrFn.2 x y₁ y₂ (((addOmega1Poset_le_iff hκM).mp hrp₁).2.2 hx1)
      (((addOmega1Poset_le_iff hκM).mp hrp₂).2.2 hx2)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun ξ hξκ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ S _ h1 h2 => ?_⟩
  · let Aξ := ZFSet.sep (fun α => ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U) (aleph1In MG)
    have hAξM : Aξ ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 2) ∧ u = ZFSet.pair (ρ 3) (ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 5 2).and (PureDelta0.isPair 6 3 0))))
      have hD1 := hRaw.toDefinable1 (M := MG) [U, zfNat.{u} 1, ξ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hU_MG
        · exact hOneMG
        · exact hTransMG hκMG hξκ)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1MG
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine ⟨?_, fun hz =>
        ⟨ZFSet.pair (ZFSet.pair ξ (ρ 0)) (zfNat 1), hz, {ZFSet.pair ξ (ρ 0)},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
      rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz
    have hAξP : Aξ ∈ TransitiveModel.powersetIn MG (aleph1In MG) :=
      (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hAξM, ZFSet.sep_subset⟩
    refine ⟨Aξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hAξP⟩, ξ, hξκ, Aξ, hAξP, rfl,
      fun α hα => by simp only [ZFSet.mem_sep, hα, true_and, Aξ]⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hS'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hS'P).2
    ext α; rw [ZFSet.mem_sep]
    exact ⟨fun hα => ⟨hS'Sub hα, (hIff' α (hS'Sub hα)).mp hα⟩,
      fun ⟨hα1, hIn⟩ => (hIff' α hα1).mpr hIn⟩
  · -- Injectivity: for `ξ₁ ≠ ξ₂`, density gives `α ∈ ω₁^M` with
    -- `((ξ₁, α), 1) ∈ U` and `((ξ₂, α), 0) ∈ U`.
    by_contra hne
    obtain ⟨_, _, _, _, _, hE1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hWitness : ∃ p ∈ G, ∃ α ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p := by
      obtain ⟨hDM, hDDense⟩ := b2_addOmega1_dense_split_pair (M := M.carrier) hκM hξ₁ hξ₂ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩
    obtain ⟨p, hpG, α, hα1, h1p, h2p⟩ := hWitness
    have hα1MG : α ∈ aleph1In MG := h1Eq.symm ▸ hα1
    have h1U : ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h1p⟩
    have h2U : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h2p⟩
    have hαS : α ∈ S := (hIff1 α hα1MG).mpr h1U
    have h2U1 : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 1) ∈ U := (hIff2 α hα1MG).mp hαS
    have h10 : zfNat.{u} 1 = zfNat.{u} 0 := hUFn _ _ _ h2U1 h2U
    exact Nat.one_ne_zero (zfNat_injective h10)

end AddOmega1Aleph2CC

end AddOmega1AndAleph2CC

section CHCardinalBounds

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntSubsetsIn M ω₂| ≤ ℵ₂` inside `M` (without needing `GCH`). -/
private theorem b2_hasInjectionIn_cntSubsets_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntSubsetsIn M (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hC2M : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  -- `F : ω₂ → 𝒫(cntSubsetsIn M ω₂)` sends `δ ↦ { S ∈ cntSubsetsIn M ω₂ | S ⊆ δ }`.
  let F := ZFSet.sep (fun pr => ∃ δ ∈ aleph2In M,
    ∃ B ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)), pr = ZFSet.pair δ B ∧
      ∀ S ∈ cntSubsetsIn M (aleph2In M), S ∈ B ↔ S ⊆ δ)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M))))
  have hPC2M := TransitiveModel.powersetIn_mem hC2M
  have hFM : F ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M (Delta0Pred.bex_const hTrans hPC2M
      ((Delta0Pred.isPair hTrans hNe 1 0 2).and
        (Delta0Pred.ball_const hTrans hC2M
          ((Delta0Pred.mem hNe 0 1).iff (Delta0Pred.subset hTrans hNe 0 2)))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h2M hPC2M)
  have hFFunc :
      ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)))
        F := by
    refine ⟨ZFSet.sep_subset, fun δ hδ2 => ?_⟩
    have hδM := hTrans h2M hδ2
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    have hBδP : Bδ ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)) :=
      (TransitiveModel.mem_powersetIn hC2M).mpr ⟨hBδM, ZFSet.sep_subset⟩
    refine ⟨Bδ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ2, hBδP⟩, δ, hδ2, Bδ, hBδP, rfl,
      fun S hS => by simp only [ZFSet.mem_sep, hS, true_and, Bδ]⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, hB'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hB'Sub := ((TransitiveModel.mem_powersetIn hC2M).mp hB'P).2
    ext S; rw [ZFSet.mem_sep]
    exact ⟨fun hS => ⟨hB'Sub hS, (hIff' S (hB'Sub hS)).mp hS⟩,
      fun ⟨hSC, hSub⟩ => (hIff' S hSC).mpr hSub⟩
  have hFApp : ∀ δ ∈ aleph2In M,
      apply F δ = ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M)) :=
    fun δ hδ2 => by
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
        (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
      obtain ⟨_, _, _, _, hBP, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
      have hBSub := ((TransitiveModel.mem_powersetIn hC2M).mp hBP).2
      rw [hBEq]; ext S; rw [ZFSet.mem_sep]
      exact ⟨fun hS => ⟨hBSub hS, (hIff S (hBSub hS)).mp hS⟩,
        fun ⟨hSC, hSub⟩ => (hIff S hSC).mpr hSub⟩
  -- Every `S ∈ cntSubsetsIn M ω₂` is bounded below some `δ ∈ ω₂`.
  have hSubU : cntSubsetsIn M (aleph2In M) ⊆ ZFSet.sUnion (ran F) := fun S hS => by
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hS
    have hSInj1 : HasInjectionIn M S (aleph1In M) :=
      hasInjectionIn_trans hSM hW h1M hSCnt
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ, hδ2, hδBound⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hSSub hSInj1
    have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
      (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
    refine ZFSet.mem_sUnion.mpr ⟨apply F δ, mem_ran.mpr ⟨δ, hPair⟩, ?_⟩
    rw [hFApp δ hδ2]
    exact ZFSet.mem_sep.mpr ⟨hS, fun x hx => hδBound hx⟩
  -- For each `δ ∈ ω₂`, `apply F δ ↪ cntPartialFunsIn M δ 2 ↪ ω₁` via `S ↦ S × {∅}`.
  have hEach1 : ∀ δ ∈ aleph2In M, HasInjectionIn M (apply F δ) (aleph1In M) := by
    intro δ hδ2
    have hδM := hTrans h2M hδ2
    rw [hFApp δ hδ2]
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
    have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM hTwoM
    let emb := ZFSet.sep (fun pr => ∃ S ∈ Bδ, ∃ f ∈ Cδ, pr = ZFSet.pair S f ∧
      (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x ∅) ∧ (∀ x ∈ S, ZFSet.pair x ∅ ∈ f)) (ZFSet.prod Bδ Cδ)
    have hEmbM : emb ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ S ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair S f ∧
            (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x (ρ 3)) ∧
            (∀ x ∈ S, ZFSet.pair x (ρ 3) ∈ f)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.isPair 0 7 1))).and
           (PureDelta0.ball 1 (PureDelta0.pair_mem 0 6 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [Bδ, Cδ, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hBδM hCδM)
    have hEmbInj : IsInjection Bδ Cδ emb := by
      refine ⟨⟨ZFSet.sep_subset, fun S hSB => ?_⟩, fun S₁ _ S₂ _ f _ h1 h2 => ?_⟩
      · obtain ⟨hSC, hSSub⟩ := ZFSet.mem_sep.mp hSB
        obtain ⟨hSM, _, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hSC
        let f := ZFSet.prod S {∅}
        have hfM : f ∈ M := TransitiveModel.prod_mem hSM (TransitiveModel.singleton_mem h0M)
        have hDomEq : dom f = S := by
          ext x; rw [mem_dom]; constructor
          · rintro ⟨y, hxy⟩; exact (ZFSet.pair_mem_prod.mp hxy).1
          · intro hx; exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩
        have hfCδ : f ∈ Cδ := (mem_cntPartialFunsIn hδM hTwoM).mpr
          ⟨hfM, fun z hz => by
              obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hSSub hx, (ZFSet.mem_singleton.mp hy) ▸
                zfNat_mem_iff.mpr (by omega : 0 < 2)⟩,
            ⟨fun z hz => let ⟨x, _, y, _, h⟩ := ZFSet.mem_prod.mp hz; ⟨x, y, h⟩,
              fun _ y₁ y₂ h1 h2 => (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2).trans
                (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h2).2).symm⟩,
            hDomEq.symm ▸ hSCnt⟩
        refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSB, hfCδ⟩, S, hSB, f, hfCδ, rfl,
          fun z hz => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
            exact ⟨x, hx, by rw [ZFSet.mem_singleton.mp hy]⟩,
          fun x hx => ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩, fun f' hf' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hf'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        ext z; rw [ZFSet.mem_prod]; constructor
        · intro hz
          obtain ⟨x, hx, rfl⟩ := hFwd z hz
          exact ⟨x, hx, ∅, ZFSet.mem_singleton.mpr rfl, rfl⟩
        · rintro ⟨x, hx, y, hy, rfl⟩; rw [ZFSet.mem_singleton.mp hy]; exact hBwd x hx
      · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        ext x; constructor
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd2 _ (hBwd1 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd1 _ (hBwd2 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
    exact hasInjectionIn_trans hBδM hCδM h1M ⟨emb, hEmbM, hEmbInj⟩
      (b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ2)
  have hUProd := hasInjectionIn_sUnion_of_indexed_aleph1 h2M hFM (isFunction_of_isFunc hFFunc)
    (dom_eq_of_isFunc hFFunc) hEach1
  have hProd2 : HasInjectionIn M (ZFSet.prod (aleph2In M) (aleph1In M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h2M h1M) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M h1M h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _
          (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans hC2M (TransitiveModel.sUnion_mem (ran_mem hFM)) h2M
    (hasInjectionIn_of_subset hC2M hSubU)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem h2M h1M) h2M hUProd hProd2)

/-- Under `CH`, `|funsIn M ω ω₂| ≤ ℵ₂` inside `M` (Hausdorff's formula under `CH` alone). -/
private theorem b2_hasInjectionIn_funsIn_omega_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2M := TransitiveModel.prod_mem hW h2M
  have hFW2M := TransitiveModel.funsIn_mem hW h2M
  -- Every `f ∈ funsIn M ω ω₂` is a countable subset of `ω × ω₂`, and `ω × ω₂ ↪ ω₂`!
  have hSub : TransitiveModel.funsIn M ZFSet.omega (aleph2In M) ⊆
      cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hf
    refine (mem_cntSubsetsIn hW2M).mpr ⟨hfM, hfFunc.1, ?_⟩
    -- `f` is bijective with `ω` via `n ↦ (n, f(n))`!
    let e := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ z ∈ f,
      pr = ZFSet.pair z n ∧ ∃ y ∈ aleph2In M, z = ZFSet.pair n y) (ZFSet.prod f ZFSet.omega.{u})
    have heM : e ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair z n ∧ ∃ y ∈ ρ 3, z = ZFSet.pair n y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
          (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, f, aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hfM hW)
    refine ⟨e, heM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ n _ h1 h2 => ?_⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      refine ⟨n,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩, n, hn, _, hz, rfl, y, hy, rfl⟩,
        fun n' hn' => ?_⟩
      obtain ⟨_, n'', _, _, _, hEq, y', _, hZ⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ZFSet.pair_inj.mp hZ).1.symm
    · obtain ⟨_, n₁, _, _, hz1, hE1, y₁, _, hZ1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, n₂, _, _, hz2, hE2, y₂, _, hZ2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hZ1] at hz1; rw [hZ2] at hz2
      rw [hZ1, hZ2, (isFunction_of_isFunc hfFunc).2 n y₁ y₂ hz1 hz2]
  have hW2Inj2 : HasInjectionIn M (ZFSet.prod ZFSet.omega (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_trans hW2M (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hW h2M h2M h2M
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2)) (hasInjectionIn_refl h2M))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  -- Push `cntSubsetsIn M (ω × ω₂)` into `cntSubsetsIn M ω₂` along `hW2Inj2`!
  obtain ⟨ι, hιM, hιInj⟩ := hW2Inj2
  let push := ZFSet.sep (fun pr => ∃ S ∈ cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)),
    ∃ T ∈ cntSubsetsIn M (aleph2In M), pr = ZFSet.pair S T ∧
      (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ι) ∧
      (∀ x ∈ S, ∀ u ∈ aleph2In M, ZFSet.pair x u ∈ ι → u ∈ T))
    (ZFSet.prod (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)))
  have hCW2M := cntSubsetsIn_mem hW2M
  have hC2M := cntSubsetsIn_mem h2M
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair S T ∧
          (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ρ 3) ∧
          (∀ x ∈ S, ∀ u ∈ ρ 4, ZFSet.pair x u ∈ ρ 3 → u ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
         (PureDelta0.ball 1 (PureDelta0.ball 7
           ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)), cntSubsetsIn M (aleph2In M), ι,
        aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCW2M hC2M)
  have hPushInj : IsInjection (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)) push := by
    refine ⟨⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 => ?_⟩
    · obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn hW2M).mp hS
      let T := ZFSet.sep (fun u => ∃ x ∈ S, ZFSet.pair x u ∈ ι) (aleph2In M)
      have hTM : T ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hSM
          (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
            hιM 0 1)).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]) h2M
      have hTCnt : IsCountableIn M T := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ S, ∃ u ∈ T, pr = ZFSet.pair x u ∧ ZFSet.pair x u ∈ ι)
          (ZFSet.prod S T)
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hSM (Delta0Pred.bex_const hTrans hTM
            ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M)) 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
                hιM 1 0)))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hSM hTM)
        refine isCountableIn_of_hasSurjectionIn hTM hSM ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
          fun x hx => ?_⟩, fun u hu => ?_⟩ hSCnt
        · obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x (hSSub hx)
          have huT : u ∈ T := ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2, x, hx, hxu⟩
          refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huT⟩, x, hx, u, huT, rfl, hxu⟩,
            fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
        · obtain ⟨_, x, hx, hxu⟩ := ZFSet.mem_sep.mp hu
          exact ⟨x, hx,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hu⟩, x, hx, u, hu, rfl, hxu⟩⟩
      have hTC2 : T ∈ cntSubsetsIn M (aleph2In M) :=
        (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
      refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hTC2⟩, S, hS, T, hTC2, rfl,
        fun u hu => (ZFSet.mem_sep.mp hu).2,
        fun x hx u hu hxu => ZFSet.mem_sep.mpr ⟨hu, x, hx, hxu⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
      ext u; rw [ZFSet.mem_sep]
      exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, x, hx, hxu⟩ => hBwd x hx u hu2 hxu⟩
    · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hS₁Sub := ((mem_cntSubsetsIn hW2M).mp hS₁).2.1
      have hS₂Sub := ((mem_cntSubsetsIn hW2M).mp hS₂).2.1
      ext x; constructor
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₁Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd2 u (hBwd1 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₁Sub hx) x' (hS₂Sub hx') u hu2 hxu hx'u]
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₂Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd1 u (hBwd2 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₂Sub hx) x' (hS₁Sub hx') u hu2 hxu hx'u]
  exact hasInjectionIn_trans hFW2M hCW2M h2M (hasInjectionIn_of_subset hFW2M hSub)
    (hasInjectionIn_trans hCW2M hC2M h2M ⟨push, hPushM, hPushInj⟩
      (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH))

/-- Over ANY `M ⊨ CH` (without requiring `GCH`), forcing with `Add(ω, ω₂)` yields `𝔠 = ℵ₂`. -/
theorem cohenPoset_aleph2_continuumEqAleph2_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ContinuumEqAleph2In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := cohenPoset_hasCCC (M := M.carrier) aleph2In_mem
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  -- Ground-model bound: `funsIn M ω (antichainsIn M poset) ↪ ω₂^M`.
  obtain ⟨fW, hfWM, hfWInj, hFWM⟩ : ∃ fW ∈ M.carrier,
      IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
        (aleph2In M.carrier) fW ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    have hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier) :=
      hasInjectionIn_cohenPoset_card h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    -- Push `antichainsIn M poset ⊆ cntSubsetsIn M poset.P` into `cntSubsetsIn M ω₂ ↪ ω₂`.
    obtain ⟨ι, hιM, hιInj⟩ := hPInj
    have hAntTo2 :
        HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) := by
      let push := ZFSet.sep (fun pr => ∃ A ∈ antichainsIn M.carrier poset,
        ∃ T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier), pr = ZFSet.pair A T ∧
          (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ι) ∧
          (∀ p ∈ A, ∀ u ∈ aleph2In M.carrier, ZFSet.pair p u ∈ ι → u ∈ T))
        (ZFSet.prod (antichainsIn M.carrier poset) (cntSubsetsIn M.carrier (aleph2In M.carrier)))
      have hAM := antichainsIn_mem poset
      have hC2M := cntSubsetsIn_mem h2M
      have hPushM : push ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ A ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair A T ∧
              (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ρ 3) ∧
              (∀ p ∈ A, ∀ u ∈ ρ 4, ZFSet.pair p u ∈ ρ 3 → u ∈ T)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
             (PureDelta0.ball 1 (PureDelta0.ball 7
               ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [antichainsIn M.carrier poset, cntSubsetsIn M.carrier (aleph2In M.carrier), ι,
            aleph2In M.carrier] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hC2M)
      have hTrans := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hPushInj : IsInjection (antichainsIn M.carrier poset)
          (cntSubsetsIn M.carrier (aleph2In M.carrier)) push := by
        refine ⟨⟨ZFSet.sep_subset, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ T _ h1 h2 => ?_⟩
        · obtain ⟨hAM', hAAnti⟩ := (mem_antichainsIn poset).mp hA
          have hACnt := hccc A hAM' hAAnti
          let T := ZFSet.sep (fun u => ∃ p ∈ A, ZFSet.pair p u ∈ ι) (aleph2In M.carrier)
          have hTM : T ∈ M.carrier := TransitiveModel.sep_mem_of_definable
            ((Delta0Pred.bex_const hTrans hAM'
              (Delta0Pred.pair_mem_const hTrans hNe hιM 0 1)).toDefinable.of_iff fun _ _ => by
                simp only [envCons_zero, envCons_succ]) h2M
          have hTCnt : IsCountableIn M.carrier T := by
            let surj := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ u ∈ T, pr = ZFSet.pair p u ∧
              ZFSet.pair p u ∈ ι) (ZFSet.prod A T)
            have hSurjM : surj ∈ M.carrier := TransitiveModel.sep_mem_of_definable
              ((Delta0Pred.bex_const hTrans hAM' (Delta0Pred.bex_const hTrans hTM
                ((Delta0Pred.isPair hTrans hNe 1 0 2).and
                  (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
                    simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hAM' hTM)
            refine isCountableIn_of_hasSurjectionIn hTM hAM' ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
              fun p hp => ?_⟩, fun u hu => ?_⟩ hACnt
            · obtain ⟨u, hpu, huu⟩ := hιInj.1.2 p (hAAnti.1 hp)
              have huT : u ∈ T := ZFSet.mem_sep.mpr
                ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2, p, hp, hpu⟩
              refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, huT⟩, p, hp, u, huT, rfl,
                hpu⟩, fun u' hu' => ?_⟩
              obtain ⟨_, _, _, _, _, hEq, hpu'⟩ := ZFSet.mem_sep.mp hu'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hpu'
            · obtain ⟨_, p, hp, hpu⟩ := ZFSet.mem_sep.mp hu
              exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩, p, hp, u, hu, rfl,
                hpu⟩⟩
          have hTC2 : T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier) :=
            (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
          refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hTC2⟩, A, hA, T, hTC2, rfl,
            fun u hu => (ZFSet.mem_sep.mp hu).2, fun p hp u hu hpu =>
              ZFSet.mem_sep.mpr ⟨hu, p, hp, hpu⟩⟩, fun T' hT' => ?_⟩
          obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
          ext u; rw [ZFSet.mem_sep]
          exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, p, hp, hpu⟩ => hBwd p hp u hu2 hpu⟩
        · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          have hA₁Sub := ((mem_antichainsIn poset).mp hA₁).2.1
          have hA₂Sub := ((mem_antichainsIn poset).mp hA₂).2.1
          ext p; constructor
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₁Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd2 u (hBwd1 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₁Sub hp) p' (hA₂Sub hp') u hu2 hpu hp'u]
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₂Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd1 u (hBwd2 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₂Sub hp) p' (hA₁Sub hp') u hu2 hpu hp'u]
      exact hasInjectionIn_trans hAM hC2M h2M ⟨push, hPushM, hPushInj⟩
        (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem h2M) h2M
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset) h2M
        hAntTo2)
      (b2_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH)
    exact ⟨fW, hfWM, hfWInj, hFWM⟩
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2ToPowW := cohenPoset_hasInjectionIn_powersetIn_omega M (aleph2In_mem (M := M.carrier)) hG
  have : TransitiveModel MG := (M.extend poset hG).model
  refine ⟨by rw [h2Eq]; exact h2ToPowW,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem h1
      ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩⟩

end CHCardinalBounds

end TopologyByExample.Forcing
