/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Exhaust
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

/-!
# Bounding Number Step Lemmas for FS-Iterated Random Forcing

This module proves the inductive escaping and successor-stage `(3/4)`-cylinder covering steps used
in `FSRandom/Bounding.lean` to show `𝔟 = ℵ₁` in the length-`ω₂` finite-support iteration of
single-real random forcing:

1. **Section 1 — Amalgamation, Predense Names, and Escaping**:
   - `fsIter_amalgamate_restrict`, `fsRndPredenseName`, `fsRndEscapes`, `fsRndSuccCovers`
   - `fsRndNameProj_mem_and_predense`, `fsRndEscapes_zero`, `fsRndEscapes_limit_bdd`,
     `fsRndEscapes_limit_cof`, `fsRndEscapes_succ`.
2. **Section 2 — Successor-Stage Cover Name Construction**:
   - `fsRndSuccCoversAt`, `definablePred_fsRndSuccCoversAt`, `exists_succ_predenseName`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomBounding

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Amalgamation, Predense Names, and Escaping -/

/-- Helper: if `r ∈ fsDomain M α`, `β ∈ α` (`α ≤ ω₂^M`), `w₀ ∈ fsDomain M β`, and
`w₀ ≤_β restrict r β`, then `w := w₀ ∪ (r \ restrict r β) ∈ fsDomain M α` satisfies
`w ≤_α r` and `w ≤_α w₀`. -/
theorem fsIter_amalgamate_restrict {book α β r w₀ : ZFSet.{u}}
    (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβα : β ∈ α)
    (hr : r ∈ fsDomain M α) (hw₀ : w₀ ∈ fsDomain M β)
    (hle : ZFSet.pair w₀ (restrict r β) ∈ fsIterLe M book (aleph2In M)) :
    ∃ w ∈ fsDomain M α,
      ZFSet.pair w r ∈ fsIterLe M book (aleph2In M) ∧
      ZFSet.pair w w₀ ∈ fsIterLe M book (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact hTrans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact hω2Ord.isTransitive _ h
  have hβM : β ∈ M := hTrans hαM hβα
  have hβOrd : ZFSet.IsOrdinal β := hαOrd.mem hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  have hβSub2 : β ⊆ aleph2In M := fun _ h => hαSub (hβSubα h)
  have hβOrd : ZFSet.IsOrdinal β := hαOrd.mem hβα
  obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hr
  obtain ⟨hw₀M, hw₀Sub, hw₀Fn, hw₀Fin⟩ := (mem_fsDomain hβM).mp hw₀
  let rTail := r \ restrict r β
  have hrTailM : rTail ∈ M := TransitiveModel.sdiff_mem hrM (restrict_mem hrM hβM)
  let w := w₀ ∪ rTail
  have hwM : w ∈ M := TransitiveModel.union_mem hw₀M hrTailM
  have hwSub : w ⊆ ZFSet.prod α (aleph1In M) := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with h | h
    · obtain ⟨γ, hγ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hw₀Sub h)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hη⟩
    · exact hrSub (ZFSet.mem_sdiff.mp h).1
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => let ⟨a, _, b, _, hE⟩ := ZFSet.mem_prod.mp (hwSub hz); ⟨a, b, hE⟩,
      fun a b₁ b₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1' | h1' <;> rcases ZFSet.mem_union.mp h2 with h2' | h2'
    · exact hw₀Fn.2 a b₁ b₂ h1' h2'
    · exfalso
      have haβ : a ∈ β := (ZFSet.pair_mem_prod.mp (hw₀Sub h1')).1
      exact (ZFSet.mem_sdiff.mp h2').2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2').1, a, haβ, b₂, rfl⟩)
    · exfalso
      have haβ : a ∈ β := (ZFSet.pair_mem_prod.mp (hw₀Sub h2')).1
      exact (ZFSet.mem_sdiff.mp h1').2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1').1, a, haβ, b₁, rfl⟩)
    · exact hrFn.2 a b₁ b₂ (ZFSet.mem_sdiff.mp h1').1 (ZFSet.mem_sdiff.mp h2').1
  have hwFin : IsFiniteIn M (dom w) := by
    have hDomEq : dom w = dom w₀ ∪ dom rTail := by
      ext x; simp only [mem_dom, ZFSet.mem_union]
      exact ⟨fun ⟨y, hy⟩ => (ZFSet.mem_union.mp hy).imp (fun h => ⟨y, h⟩) (fun h => ⟨y, h⟩),
        fun h => h.elim (fun ⟨y, hy⟩ => ⟨y, ZFSet.mem_union.mpr (Or.inl hy)⟩)
          (fun ⟨y, hy⟩ => ⟨y, ZFSet.mem_union.mpr (Or.inr hy)⟩)⟩
    have hTailFin : IsFiniteIn M (dom rTail) :=
      isFiniteIn_of_subset (dom_mem hrTailM) (dom_mem hrM)
        (fun x hx => let ⟨y, hy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, (ZFSet.mem_sdiff.mp hy).1⟩) hrFin
    rw [hDomEq]
    exact isFiniteIn_union (dom_mem hw₀M) (dom_mem hrTailM) hw₀Fin hTailFin
  have hwα : w ∈ fsDomain M α := (mem_fsDomain hαM).mpr ⟨hwM, hwSub, hwFn, hwFin⟩
  have hw2 : w ∈ fsDomain M (aleph2In M) := fsDomain_mono hαM aleph2In_mem hαSub hwα
  have hr2 : r ∈ fsDomain M (aleph2In M) := fsDomain_mono hαM aleph2In_mem hαSub hr
  have hw₀2 : w₀ ∈ fsDomain M (aleph2In M) := fsDomain_mono hβM aleph2In_mem hβSub2 hw₀
  have hResWβ : restrict w β = w₀ := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, a, haβ, b, rfl⟩
      rcases ZFSet.mem_union.mp hzw with h | h
      · exact h
      · exfalso
        exact (ZFSet.mem_sdiff.mp h).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, a, haβ, b, rfl⟩)
    · intro hz
      obtain ⟨a, haβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (hw₀Sub hz)
      exact ⟨ZFSet.mem_union.mpr (Or.inl hz), a, haβ, b, rfl⟩
  have hResW_lt : ∀ γ ∈ β, restrict w γ = restrict w₀ γ := fun γ hγβ => by
    ext z; rw [mem_restrict, mem_restrict]; constructor
    · rintro ⟨hzw, a, haγ, b, rfl⟩
      have haβ : a ∈ β := hβOrd.isTransitive _ hγβ haγ
      have hzw₀ : ZFSet.pair a b ∈ w₀ := hResWβ ▸ mem_restrict.mpr ⟨hzw, a, haβ, b, rfl⟩
      exact ⟨hzw₀, a, haγ, b, rfl⟩
    · rintro ⟨hzw₀, a, haγ, b, rfl⟩
      exact ⟨ZFSet.mem_union.mpr (Or.inl hzw₀), a, haγ, b, rfl⟩
  let P2 := fsIterPoset M book hBookM hBookFunc (aleph2In M) (ZFSet.mem_insert _ _)
  have hwRefl := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp (P2.le_refl w hw2)
  have hw₀Refl := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp (P2.le_refl w₀ hw₀2)
  have hle' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hle
  refine ⟨w, hwα, (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mpr ⟨hw2, hr2, ?_, ?_⟩,
    (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mpr ⟨hw2, hw₀2, ?_, ?_⟩⟩
  · intro γ hγr
    by_cases hγβ : γ ∈ β
    · have hγRes : γ ∈ dom (restrict r β) := by
        obtain ⟨y, hy⟩ := mem_dom.mp hγr
        exact mem_dom.mpr ⟨y, mem_restrict.mpr ⟨hy, γ, hγβ, y, rfl⟩⟩
      have hγw₀ := hle'.2.2.1 hγRes
      obtain ⟨y, hy⟩ := mem_dom.mp hγw₀; exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (Or.inl hy)⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hγr
      refine mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hy, fun hIn => ?_⟩))⟩
      obtain ⟨_, a, haβ, b, hP⟩ := mem_restrict.mp hIn
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact hγβ haβ
  · intro γ hγr hGoodγ
    by_cases hγβ : γ ∈ β
    · have hγRes : γ ∈ dom (restrict r β) := by
        obtain ⟨y, hy⟩ := mem_dom.mp hγr
        exact mem_dom.mpr ⟨y, mem_restrict.mpr ⟨hy, γ, hγβ, y, rfl⟩⟩
      have hγw₀ := hle'.2.2.1 hγRes
      have hAppW : apply w γ = apply w₀ γ := apply_eq_of_mem hwFn
        (ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hw₀Fn hγw₀)))
      have hAppR : apply (restrict r β) γ = apply r γ := apply_eq_of_mem (isFunction_restrict hrFn)
        (mem_restrict.mpr ⟨pair_apply_mem hrFn hγr, γ, hγβ, apply r γ, rfl⟩)
      rw [hResW_lt γ hγβ, hAppW, ← hAppR]
      exact hle'.2.2.2 γ hγRes hGoodγ
    · have hAppW : apply w γ = apply r γ := by
        refine apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr
          ⟨pair_apply_mem hrFn hγr, fun hIn => ?_⟩)))
        obtain ⟨_, a, haβ, b, hP⟩ := mem_restrict.mp hIn
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact hγβ haβ
      have hγw : γ ∈ dom w := by
        obtain ⟨y, hy⟩ := mem_dom.mp hγr
        refine mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (Or.inr
          (ZFSet.mem_sdiff.mpr ⟨hy, fun hIn => ?_⟩))⟩
        obtain ⟨_, a, haβ, b, hP⟩ := mem_restrict.mp hIn
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact hγβ haβ
      rw [← hAppW]; exact hwRefl.2.2.2 γ hγw hGoodγ
  · intro γ hγw₀
    obtain ⟨y, hy⟩ := mem_dom.mp hγw₀; exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (Or.inl hy)⟩
  · intro γ hγw₀ hGoodγ
    have hγβ : γ ∈ β := (ZFSet.pair_mem_prod.mp (hw₀Sub (pair_apply_mem hw₀Fn hγw₀))).1
    have hAppW : apply w γ = apply w₀ γ :=
      apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hw₀Fn hγw₀)))
    rw [hResW_lt γ hγβ, hAppW]
    exact hw₀Refl.2.2.2 γ hγw₀ hGoodγ

/-- A predense stage-`α` name `U` for a function `ω → ω`: a countable subset of
`(ω × ω) × P_α` in `M` that is predense in `P_α` at every `m ∈ ω`. -/
def fsRndPredenseName (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ α U : ZFSet.{u}) : Prop :=
  U ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M α) ∧
  IsCountableIn M U ∧
  ∀ m ∈ ZFSet.omega.{u}, ∀ p ∈ fsDomain M α,
    ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M α,
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ∃ q ∈ fsDomain M α, ZFSet.pair q p ∈ le₂ ∧ ZFSet.pair q r ∈ le₂

/-- `f ∈ omegaFunsIn M` escapes the stage-`α` predense name `U`: for every `p ∈ P_α` and
`N ∈ ω`, some `q ≤_α p` meets an entry `((m, k), r) ∈ U` with `m ≥ N` and `k ∈ f(m)`. -/
def fsRndEscapes (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ f α U : ZFSet.{u}) : Prop :=
  ∀ p ∈ fsDomain M α, ∀ N ∈ ZFSet.omega.{u},
    ∃ m ∈ ZFSet.omega.{u}, N ⊆ m ∧ ∃ k ∈ apply f m, ∃ r ∈ fsDomain M α,
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ∃ q ∈ fsDomain M α, ZFSet.pair q p ∈ le₂ ∧ ZFSet.pair q r ∈ le₂

/-- Limit-stage projection of a predense name `U` down to stage `β`. -/
noncomputable def fsRndNameProj (M : Set ZFSet.{u}) [TransitiveModel M]
    (β U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (aleph2In M),
    ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ z = ZFSet.pair (ZFSet.pair m k) (restrict r β))
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M β))

/-- Successor-stage covering witness between a `P_{β+1}`-name `U` and a `P_β`-name `V` at
cylinder `s ∈ rndBinSeqs`. -/
def fsRndSuccCovers (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ eBook β U s V : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ K₀ ∈ ZFSet.omega.{u}, ∀ w ∈ fsDomain M β,
    ZFSet.pair (ZFSet.pair m K₀) w ∈ V →
      ∃ F ∈ finSubsetsIn M U, ∃ S ∈ finSubsetsIn M (aleph1In M),
        (∀ ξ ∈ S, ∃ k ∈ K₀, ∃ r ∈ fsDomain M (insert β β),
          ZFSet.pair (ZFSet.pair m k) r ∈ F ∧
          ZFSet.pair w (restrict r β) ∈ le₂ ∧
          (ZFSet.pair β ξ ∈ r ∨ (ξ = ∅ ∧ β ∉ dom r))) ∧
        fsRndUnionCovers M β le₂ eBook w s S

/-- `fsRndNameProj M β U ∈ M` and is a `fsRndPredenseName` whenever `U` is a `fsRndPredenseName`
at stage `α > β`. -/
theorem fsRndNameProj_mem_and_predense {book α β U : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβα : β ∈ α)
    (hUM : U ∈ M) (hU : fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    fsRndNameProj M β U ∈ M ∧
    fsRndPredenseName M (fsIterLe M book (aleph2In M)) β (fsRndNameProj M β U) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact hTrans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact hω2Ord.isTransitive _ h
  have hβM : β ∈ M := hTrans hαM hβα
  have hβOrd : ZFSet.IsOrdinal β := hαOrd.mem hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  have hβSub2 : β ⊆ aleph2In M := fun _ h => hαSub (hβSubα h)
  have hPβM := fsDomain_mem (M := M) hβM
  have hP2M := fsDomain_mem (M := M) aleph2In_mem
  have hProjM : fsRndNameProj M β U ∈ M := by
    -- Env: `0=z, 1=ω, 2=P2, 3=U, 4=Pβ, 5=β, 6=ω₁, 7=ω×ω`.
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ m ∈ σ 1, ∃ k ∈ σ 1, ∃ r ∈ σ 2, ∃ mk ∈ σ 7, mk = ZFSet.pair m k ∧
          ZFSet.pair mk r ∈ σ 3 ∧ ∃ q ∈ σ 4, σ 0 = ZFSet.pair mk q ∧
            (∀ x ∈ q, x ∈ r ∧ ∃ γ ∈ σ 5, ∃ η ∈ σ 6, x = ZFSet.pair γ η) ∧
            (∀ x ∈ r, (∃ γ ∈ σ 5, ∃ η ∈ σ 6, x = ZFSet.pair γ η) → x ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 10
        ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 7).and
          (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 5).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
              (PureDelta0.bex 11 (PureDelta0.bex 13 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 2 ((PureDelta0.bex 11 (PureDelta0.bex 13
               (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, fsDomain M (aleph2In M), U,
      fsDomain M β, β, aleph1In M, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hP2M
        · exact hUM
        · exact hPβM
        · exact hβM
        · exact aleph1In_mem
        · exact hWW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun z _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨m, hm, k, hk, r, hr2, mk, _, rfl, hInU, q, hqβ, hZ, h1, h2⟩
        refine ⟨m, hm, k, hk, r, hr2, hInU, ?_⟩
        rw [hZ]; congr 1; ext x; constructor
        · intro hx; obtain ⟨hxr, γ, hγβ, η, _, rfl⟩ := h1 x hx
          exact mem_restrict.mpr ⟨hxr, γ, hγβ, η, rfl⟩
        · intro hx; obtain ⟨hxr, γ, hγβ, η, rfl⟩ := mem_restrict.mp hx
          have hη1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 hxr)).2
          exact h2 _ hxr ⟨γ, hγβ, η, hη1, rfl⟩
      · rintro ⟨m, hm, k, hk, r, hr2, hInU, hZ⟩
        have hResβ := restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hr2
        refine ⟨m, hm, k, hk, r, hr2, ZFSet.pair m k, ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩, rfl, hInU,
          restrict r β, hResβ, hZ, fun x hx => ?_, fun x hxr ⟨γ, hγβ, η, _, hE⟩ =>
            mem_restrict.mpr ⟨hxr, γ, hγβ, η, hE⟩⟩
        obtain ⟨hxr, γ, hγβ, η, rfl⟩ := mem_restrict.mp hx
        exact ⟨hxr, γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 hxr)).2, rfl⟩)
      (TransitiveModel.prod_mem hWW hPβM)
  have hProjCnt : IsCountableIn M (fsRndNameProj M β U) := by
    let mp := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ y ∈ fsRndNameProj M β U, pr = ZFSet.pair x y ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (aleph2In M),
          x = ZFSet.pair (ZFSet.pair m k) r ∧ y = ZFSet.pair (ZFSet.pair m k) (restrict r β))
      (ZFSet.prod U (fsRndNameProj M β U))
    have hmpM : mp ∈ M := by
      -- Env: `0=pr, 1=U, 2=Proj, 3=ω, 4=P2, 5=ω×ω, 6=β, 7=ω₁, 8=Pβ`.
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ x ∈ σ 1, ∃ y ∈ σ 2, σ 0 = ZFSet.pair x y ∧
            ∃ m ∈ σ 3, ∃ k ∈ σ 3, ∃ r ∈ σ 4, ∃ mk ∈ σ 5, mk = ZFSet.pair m k ∧
              x = ZFSet.pair mk r ∧ ∃ q ∈ σ 8, y = ZFSet.pair mk q ∧
                (∀ a ∈ q, a ∈ r ∧ ∃ γ ∈ σ 6, ∃ η ∈ σ 7, a = ZFSet.pair γ η) ∧
                (∀ a ∈ r, (∃ γ ∈ σ 6, ∃ η ∈ σ 7, a = ZFSet.pair γ η) → a ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
            ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 5).and
              (PureDelta0.bex 14 ((PureDelta0.isPair 1 0 5).and
                ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
                  (PureDelta0.bex 14 (PureDelta0.bex 16 (PureDelta0.isPair 1 0 2))))).and
                 (PureDelta0.ball 2 ((PureDelta0.bex 14 (PureDelta0.bex 16
                   (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [U, fsRndNameProj M β U, ZFSet.omega.{u},
        fsDomain M (aleph2In M), ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, β, aleph1In M,
        fsDomain M β] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hUM
          · exact hProjM
          · exact hW
          · exact hP2M
          · exact hWW
          · exact hβM
          · exact aleph1In_mem
          · exact hPβM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun pr _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        constructor
        · rintro ⟨x, hx, y, hy, hPr, m, hm, k, hk, r, hr2, mk, _, rfl, rfl, q, _, rfl, h1, h2⟩
          refine ⟨_, hx, _, hy, hPr, m, hm, k, hk, r, hr2, rfl, ?_⟩
          congr 1; ext a; constructor
          · intro ha; obtain ⟨har, γ, hγβ, η, _, rfl⟩ := h1 a ha
            exact mem_restrict.mpr ⟨har, γ, hγβ, η, rfl⟩
          · intro ha; obtain ⟨har, γ, hγβ, η, rfl⟩ := mem_restrict.mp ha
            exact h2 _ har ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 har)).2, rfl⟩
        · rintro ⟨x, hx, y, hy, hPr, m, hm, k, hk, r, hr2, rfl, rfl⟩
          refine ⟨_, hx, _, hy, hPr, m, hm, k, hk, r, hr2, ZFSet.pair m k,
            ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩, rfl, rfl, restrict r β,
            restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hr2, rfl, fun a ha => ?_,
            fun a har ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨har, γ, hγβ, η, hE⟩⟩
          obtain ⟨har, γ, hγβ, η, rfl⟩ := mem_restrict.mp ha
          exact ⟨har, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 har)).2, rfl⟩)
        (TransitiveModel.prod_mem hUM hProjM)
    have hmpFunc : ZFSet.IsFunc U (fsRndNameProj M β U) mp := by
      refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
      obtain ⟨mk, hmk, r, hrα, rfl⟩ := ZFSet.mem_prod.mp (hU.1 hx)
      obtain ⟨m, hm, k, hk, rfl⟩ := ZFSet.mem_prod.mp hmk
      have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
      have hyIn : ZFSet.pair (ZFSet.pair m k) (restrict r β) ∈ fsRndNameProj M β U :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩,
          restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hr2⟩, m, hm, k, hk, r, hr2, hx, rfl⟩
      refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hyIn⟩, _, hx, _, hyIn, rfl,
        m, hm, k, hk, r, hr2, rfl, rfl⟩, fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, m', _, k', _, r', _, hX, rfl⟩ := ZFSet.mem_sep.mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      obtain ⟨hMK, rfl⟩ := ZFSet.pair_inj.mp hX; rw [hMK]
    have hmpSurj : ∀ y ∈ fsRndNameProj M β U, ∃ x ∈ U, ZFSet.pair x y ∈ mp := by
      intro y hy
      obtain ⟨_, m, hm, k, hk, r, hr2, hxU, rfl⟩ := ZFSet.mem_sep.mp hy
      exact ⟨ZFSet.pair (ZFSet.pair m k) r, hxU, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, hy⟩, _, hxU, _, hy, rfl, m, hm, k, hk, r, hr2, rfl, rfl⟩⟩
    exact hasInjectionIn_trans hProjM hUM hW
      (hasInjectionIn_of_hasSurjectionIn hProjM hUM ⟨mp, hmpM, hmpFunc, hmpSurj⟩) hU.2.1
  refine ⟨hProjM, ZFSet.sep_subset, hProjCnt, fun m hm p hpβ => ?_⟩
  have hpα := fsDomain_mono hβM hαM hβSubα hpβ
  obtain ⟨k, hk, r, hrα, hrU, q, hqα, hqp, hqr⟩ := hU.2.2 m hm p hpα
  have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
  have hResR := restrict_mem_fsDomain hαM hβM hβSubα hrα
  have hResQ := restrict_mem_fsDomain hαM hβM hβSubα hqα
  have hResP : restrict p β = p := by
    obtain ⟨_, hpSub, _, _⟩ := (mem_fsDomain hβM).mp hpβ
    ext z; rw [mem_restrict]; constructor
    · exact fun h => h.1
    · intro hz; obtain ⟨γ, hγβ, η, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact ⟨hz, γ, hγβ, η, rfl⟩
  have hResMono : ∀ a b, a ∈ fsDomain M α → b ∈ fsDomain M α →
      ZFSet.pair a b ∈ fsIterLe M book (aleph2In M) →
      ZFSet.pair (restrict a β) (restrict b β) ∈ fsIterLe M book (aleph2In M) := by
    intro a b ha hb hab
    have hab' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hab
    have haRes := restrict_mem_fsDomain hαM hβM hβSubα ha
    have hbRes := restrict_mem_fsDomain hαM hβM hβSubα hb
    have haFn := ((mem_fsDomain hαM).mp ha).2.2.1
    have hbFn := ((mem_fsDomain hαM).mp hb).2.2.1
    rw [mem_fsIterLe_iff (fun _ h => h) aleph2In_mem]
    refine ⟨fsDomain_mono hβM aleph2In_mem hβSub2 haRes,
      fsDomain_mono hβM aleph2In_mem hβSub2 hbRes, fun γ hγ => ?_, fun γ hγ hGoodγ => ?_⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hγ
      obtain ⟨hyb, _, hγβ, _, hP⟩ := mem_restrict.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      have hγa := hab'.2.2.1 (mem_dom.mpr ⟨y, hyb⟩)
      obtain ⟨y', hy'⟩ := mem_dom.mp hγa
      exact mem_dom.mpr ⟨y', mem_restrict.mpr ⟨hy', γ, hγβ, y', rfl⟩⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hγ
      obtain ⟨hyb, _, hγβ, _, hP⟩ := mem_restrict.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      have hγb : γ ∈ dom b := mem_dom.mpr ⟨y, hyb⟩
      have hγa : γ ∈ dom a := hab'.2.2.1 hγb
      have hResEq : restrict (restrict a β) γ = restrict a γ := by
        ext z; simp only [mem_restrict]
        exact ⟨fun ⟨⟨hz, _⟩, c, hc, d, hE⟩ => ⟨hz, c, hc, d, hE⟩,
          fun ⟨hz, c, hc, d, hE⟩ => ⟨⟨hz, c, hβOrd.isTransitive _ hγβ hc, d, hE⟩, c, hc, d, hE⟩⟩
      have hAppA : apply (restrict a β) γ = apply a γ := apply_eq_of_mem (isFunction_restrict haFn)
        (mem_restrict.mpr ⟨pair_apply_mem haFn hγa, γ, hγβ, apply a γ, rfl⟩)
      have hAppB : apply (restrict b β) γ = apply b γ := apply_eq_of_mem (isFunction_restrict hbFn)
        (mem_restrict.mpr ⟨pair_apply_mem hbFn hγb, γ, hγβ, apply b γ, rfl⟩)
      rw [hResEq, hAppA, hAppB]; exact hab'.2.2.2 γ hγb hGoodγ
  refine ⟨k, hk, restrict r β, hResR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩, hResR⟩, m, hm, k, hk, r, hr2, hrU, rfl⟩,
    restrict q β, hResQ, hResP ▸ hResMono q p hqα hpα hqp, hResMono q r hqα hrα hqr⟩

/-- Base case `α = ∅` of `fsRndEscapes`: if `f` eventually dominates the least `k` for each `m`
appearing in `U`, then `fsRndEscapes M le₂ f ∅ U`. -/
theorem fsRndEscapes_zero {book f U : ZFSet.{u}}
    (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hDom : ∃ N₀ ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, N₀ ⊆ m →
      ∃ k ∈ apply f m, ZFSet.pair (ZFSet.pair m k) ∅ ∈ U) :
    fsRndEscapes M (fsIterLe M book (aleph2In M)) f ∅ U := by
  intro p hp N hNW
  have hp0 : p = ∅ := by
    obtain ⟨_, hpSub, _, _⟩ := (mem_fsDomain (TransitiveModel.empty_mem M)).mp hp
    exact ZFSet.ext fun z => ⟨fun hz => by
      obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact (ZFSet.notMem_empty _ ha).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
  subst hp0
  obtain ⟨N₀, hN₀W, hDom'⟩ := hDom
  obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hNW
  obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₀W
  let m := zfNat.{u} (max n₁ n₂)
  obtain ⟨k, hkf, hmkU⟩ := hDom' m (zfNat_mem_omega _) (zfNat_subset_iff.mpr (le_max_right n₁ n₂))
  let P2 := fsIterPoset M book hBookM hBookFunc (aleph2In M) (ZFSet.mem_insert _ _)
  have h02 : (∅ : ZFSet.{u}) ∈ P2.P := P2.one_mem_P
  exact ⟨m, zfNat_mem_omega _, zfNat_subset_iff.mpr (le_max_left n₁ n₂), k, hkf, ∅, hp, hmkU,
    ∅, hp, P2.le_refl ∅ h02, P2.le_refl ∅ h02⟩

/-- Limit case L1 (bounded support `supp(U) ⊆ γ ∈ α`) of `fsRndEscapes`. -/
theorem fsRndEscapes_limit_bdd {book f α γ U : ZFSet.{u}}
    (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hγα : γ ∈ α)
    (hEscγ : fsRndEscapes M (fsIterLe M book (aleph2In M)) f γ U) :
    fsRndEscapes M (fsIterLe M book (aleph2In M)) f α U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact hTrans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hγM : γ ∈ M := hTrans hαM hγα
  have hγSubα : γ ⊆ α := hαOrd.isTransitive _ hγα
  let P2 := fsIterPoset M book hBookM hBookFunc (aleph2In M) (ZFSet.mem_insert _ _)
  intro p hpα N hNW
  have hResP := restrict_mem_fsDomain hαM hγM hγSubα hpα
  obtain ⟨m, hmW, hNm, k, hkf, r, hrγ, hmkU, q₀, hq₀γ, hq₀p, hq₀r⟩ :=
    hEscγ (restrict p γ) hResP N hNW
  obtain ⟨w, hwα, hwp, hwq₀⟩ := fsIter_amalgamate_restrict hBookM hBookFunc hα hγα hpα hq₀γ hq₀p
  exact ⟨m, hmW, hNm, k, hkf, r, fsDomain_mono hγM hαM hγSubα hrγ, hmkU, w, hwα, hwp,
    P2.le_trans hwq₀ hq₀r⟩

/-- Limit case L2 (cofinal support `sup(supp(U)) = α`) of `fsRndEscapes`. -/
theorem fsRndEscapes_limit_cof {book f α U : ZFSet.{u}}
    (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hUSub : U ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M α))
    (hCof : ∀ δ ∈ α, ∃ β ∈ α, δ ∈ β ∧ ∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ∃ r ∈ fsDomain M α, pr = ZFSet.pair (ZFSet.pair m k) r ∧ β ∈ dom r)
    (hEscProj : ∀ β ∈ α, (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ∃ r ∈ fsDomain M α, pr = ZFSet.pair (ZFSet.pair m k) r ∧ β ∈ dom r) →
      fsRndEscapes M (fsIterLe M book (aleph2In M)) f β (fsRndNameProj M β U)) :
    fsRndEscapes M (fsIterLe M book (aleph2In M)) f α U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact hTrans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact hω2Ord.isTransitive _ h
  let P2 := fsIterPoset M book hBookM hBookFunc (aleph2In M) (ZFSet.mem_insert _ _)
  intro p hpα N hNW
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hpα
  -- Find `δ ∈ α` with `dom p ⊆ δ` (since `dom p` is finite and `α` is a nonempty limit ordinal!).
  have hExBound : ∃ δ ∈ α, dom p ⊆ δ := by
    obtain ⟨d, g, _, hgBij⟩ := hpFin
    have hDomSub : dom p ⊆ α := fun x hx =>
      (ZFSet.pair_mem_prod.mp (hpSub (mem_dom.mp hx).choose_spec)).1
    -- Induct on `k ≤ d` to bound `{ g(i) | i < k }`.
    have hInd : ∀ k : ℕ, k ≤ d → ∃ δ ∈ α, ∀ i : ℕ, i < k →
        ∀ x ∈ dom p, ZFSet.pair (zfNat.{u} i) x ∈ g → x ∈ δ := by
      intro k; induction k with
      | zero =>
        intro _
        obtain ⟨δ₀, hδ₀⟩ := ZFSet.eq_empty_or_nonempty α |>.resolve_left hαNe
        exact ⟨δ₀, hδ₀, fun _ hi => (Nat.not_lt_zero _ hi).elim⟩
      | succ k ih =>
        intro hkd
        obtain ⟨δ₁, hδ₁α, hBound₁⟩ := ih (Nat.le_of_succ_le hkd)
        obtain ⟨x, hkx, _⟩ := hgBij.1.1.2 (zfNat k) (zfNat_mem_iff.mpr hkd)
        have hxα : x ∈ α := hDomSub (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hkx)).2
        -- Pick `δ₂ ∈ α` strictly above `max(δ₁, x)` via `hCof`!
        have hMaxα : δ₁ ∪ x ∈ α := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hδ₁α) (hαOrd.mem hxα) with h | hEq | h
          · have hU' : δ₁ ∪ x = x := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim
                  (fun h1 => (hαOrd.mem hxα).isTransitive _ h h1) id,
               fun hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
            rw [hU']; exact hxα
          · have hU' : δ₁ ∪ x = δ₁ := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim id (hEq ▸ id),
               fun hz => ZFSet.mem_union.mpr (Or.inl hz)⟩
            rw [hU']; exact hδ₁α
          · have hU' : δ₁ ∪ x = δ₁ := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
                  (fun h1 => (hαOrd.mem hδ₁α).isTransitive _ h h1),
               fun hz => ZFSet.mem_union.mpr (Or.inl hz)⟩
            rw [hU']; exact hδ₁α
        obtain ⟨δ₂, hδ₂α, hMaxLt, _⟩ := hCof (δ₁ ∪ x) hMaxα
        refine ⟨δ₂, hδ₂α, fun i hi y hy hiy => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
        · have hy1 := hBound₁ i hlt y hy hiy
          exact (hαOrd.mem hδ₂α).isTransitive _ hMaxLt (ZFSet.mem_union.mpr (Or.inl hy1))
        · have hxy : y = x := (isFunction_of_isFunc hgBij.1.1).2 _ _ _ hiy hkx
          rw [hxy]
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hδ₁α) (hαOrd.mem hxα) with h | hEq | h
          · have hU' : δ₁ ∪ x = x := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim
                  (fun h1 => (hαOrd.mem hxα).isTransitive _ h h1) id,
               fun hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
            rw [hU'] at hMaxLt; exact hMaxLt
          · have hU' : δ₁ ∪ x = x := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim (hEq ▸ id) id,
               fun hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
            rw [hU'] at hMaxLt; exact hMaxLt
          · have hU' : δ₁ ∪ x = δ₁ := ZFSet.ext fun z =>
              ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
                  (fun h1 => (hαOrd.mem hδ₁α).isTransitive _ h h1),
               fun hz => ZFSet.mem_union.mpr (Or.inl hz)⟩
            rw [hU'] at hMaxLt
            exact (hαOrd.mem hδ₂α).isTransitive _ hMaxLt h
    obtain ⟨δ, hδα, hAll⟩ := hInd d (le_refl d)
    refine ⟨δ, hδα, fun x hx => ?_⟩
    obtain ⟨iW, hiW, hix⟩ := hgBij.2.2 x hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) hiW)
    exact hAll i (zfNat_mem_iff.mp hiW) x hx hix
  obtain ⟨δ, hδα, hDomSubδ⟩ := hExBound
  obtain ⟨β, hβα, hδβ, hSuppβ⟩ := hCof δ hδα
  have hβM : β ∈ M := hTrans hαM hβα
  have hβOrd : ZFSet.IsOrdinal β := hαOrd.mem hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  have hpβ : p ∈ fsDomain M β := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr
    ⟨hpα, fun x hx => (hαOrd.mem hβα).isTransitive _ hδβ (hDomSubδ hx)⟩
  obtain ⟨m, hmW, hNm, k, hkf, rProj, hrProjβ, hInProj, q₀, hq₀β, hq₀p, hq₀r⟩ :=
    hEscProj β hβα hSuppβ p hpβ N hNW
  obtain ⟨_, m', _, k', _, r, hr2, hInU, hEqProj⟩ := ZFSet.mem_sep.mp hInProj
  obtain ⟨hMK, hResEq⟩ := ZFSet.pair_inj.mp hEqProj
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hMK
  have hrα : r ∈ fsDomain M α := (ZFSet.pair_mem_prod.mp (hUSub hInU)).2
  obtain ⟨w, hwα, hwr, hwq₀⟩ := fsIter_amalgamate_restrict hBookM hBookFunc hα hβα hrα hq₀β
    (hResEq ▸ hq₀r)
  exact ⟨m, hmW, hNm, k, hkf, r, hrα, hInU, w, hwα, P2.le_trans hwq₀ hq₀p, hwr⟩

/-- Helper: extending `w₂ ∈ fsDomain M β` by `(β, ζ)` produces `q ∈ fsDomain M (insert β β)`
lying below any `x ∈ fsDomain M (insert β β)` whose restriction `restrict x β ≥_β w₂` and
whose `β`-coordinate (if present) is forced `≥ ζ` by `w₂`. -/
theorem fsIter_succ_extend_le {book β w₂ ζ : ZFSet.{u}}
    (hβ2 : β ∈ aleph2In M) (hw₂P : w₂ ∈ fsDomain M β) (hζ1 : ζ ∈ aleph1In M) :
    let q := insert (ZFSet.pair β ζ) w₂
    q ∈ fsDomain M (insert β β) ∧
    ∀ x ∈ fsDomain M (insert β β),
      ZFSet.pair w₂ (restrict x β) ∈ fsIterLe M book β →
      (β ∈ dom x → FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) w₂ ζ (apply x β)) →
      ZFSet.pair q x ∈ fsIterLe M book (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hβM : β ∈ M := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M := hω2Ord.isTransitive _ hβ2
  have hSucc2 : insert β β ∈ aleph2In M := succ_mem_aleph2In hβ2
  have hSuccM : insert β β ∈ M := hTrans aleph2In_mem hSucc2
  have hSuccSub : insert β β ⊆ aleph2In M := hω2Ord.isTransitive _ hSucc2
  let q := insert (ZFSet.pair β ζ) w₂
  have hqSucc : q ∈ fsDomain M (insert β β) := by
    obtain ⟨hw₂M, hw₂Sub, hw₂Fn, hw₂Fin⟩ := (mem_fsDomain hβM).mp hw₂P
    have hζM : ζ ∈ M := hTrans aleph1In_mem hζ1
    have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hβM hζM) hw₂M
    have hqSub : q ⊆ ZFSet.prod (insert β β) (aleph1In M) := fun z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | h
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ1⟩
      · obtain ⟨γ, hγ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hw₂Sub h)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hη⟩
    have hqFn : IsFunction q := by
      refine ⟨fun z hz => let ⟨a, _, b, _, hE⟩ := ZFSet.mem_prod.mp (hqSub hz); ⟨a, b, hE⟩,
        fun a b₁ b₂ h1 h2 => ?_⟩
      rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · exfalso; obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp h1'
        exact ZFSet.mem_irrefl β (haEq ▸ (ZFSet.pair_mem_prod.mp (hw₂Sub h2')).1)
      · exfalso; obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp h2'
        exact ZFSet.mem_irrefl β (haEq ▸ (ZFSet.pair_mem_prod.mp (hw₂Sub h1')).1)
      · exact hw₂Fn.2 a b₁ b₂ h1' h2'
    have hDomQ : dom q = insert β (dom w₂) := by
      ext x; simp only [mem_dom, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨y, hy⟩; rcases ZFSet.mem_insert_iff.mp hy with hP | hW
        · exact Or.inl (ZFSet.pair_inj.mp hP).1
        · exact Or.inr ⟨y, hW⟩
      · rintro (rfl | ⟨y, hy⟩)
        · exact ⟨ζ, ZFSet.mem_insert _ _⟩
        · exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
    exact (mem_fsDomain hSuccM).mpr ⟨hqM, hqSub, hqFn,
      hDomQ ▸ isFiniteIn_insert hβM (dom_mem hw₂M) hw₂Fin⟩
  have hResQβ : restrict q β = w₂ := by
    obtain ⟨_, hw₂Sub, _, _⟩ := (mem_fsDomain hβM).mp hw₂P
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzq, a, haβ, b, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzq with hP | hW
      · exfalso; obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hP
        exact ZFSet.mem_irrefl β (haEq ▸ haβ)
      · exact hW
    · intro hz; obtain ⟨a, haβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (hw₂Sub hz)
      exact ⟨ZFSet.mem_insert_of_mem _ hz, a, haβ, b, rfl⟩
  have hResQ_lt : ∀ γ ∈ β, restrict q γ = restrict w₂ γ := fun γ hγβ => by
    ext z; rw [mem_restrict, mem_restrict]; constructor
    · rintro ⟨hzq, a, haγ, b, rfl⟩
      have haβ : a ∈ β := (hω2Ord.mem hβ2).isTransitive _ hγβ haγ
      exact ⟨hResQβ ▸ mem_restrict.mpr ⟨hzq, a, haβ, b, rfl⟩, a, haγ, b, rfl⟩
    · rintro ⟨hzw₂, a, haγ, b, rfl⟩; exact ⟨ZFSet.mem_insert_of_mem _ hzw₂, a, haγ, b, rfl⟩
  have hqFn := ((mem_fsDomain hSuccM).mp hqSucc).2.2.1
  have hw₂Fn := ((mem_fsDomain hβM).mp hw₂P).2.2.1
  have hAppQβ : apply q β = ζ := apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)
  have hAppQ_lt : ∀ γ ∈ dom w₂, apply q γ = apply w₂ γ := fun γ hγ =>
    apply_eq_of_mem hqFn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hw₂Fn hγ))
  refine ⟨hqSucc, fun x hxSucc hw₂x hAtβ => ?_⟩
  have hxFn := ((mem_fsDomain hSuccM).mp hxSucc).2.2.1
  have hxSub := ((mem_fsDomain hSuccM).mp hxSucc).2.1
  have hw₂x' := (mem_fsIterLe_iff hβSub hβM).mp hw₂x
  rw [mem_fsIterLe_iff (fun _ h => h) aleph2In_mem]
  refine ⟨fsDomain_mono hSuccM aleph2In_mem hSuccSub hqSucc,
    fsDomain_mono hSuccM aleph2In_mem hSuccSub hxSucc, fun γ hγx => ?_, fun γ hγx hGoodγ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (hxSub (pair_apply_mem hxFn hγx))).1 with
      rfl | hγβ
    · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert _ _⟩
    · have hγRes : γ ∈ dom (restrict x β) := mem_dom.mpr
        ⟨apply x γ, mem_restrict.mpr ⟨pair_apply_mem hxFn hγx, γ, hγβ, apply x γ, rfl⟩⟩
      obtain ⟨y, hy⟩ := mem_dom.mp (hw₂x'.2.2.1 hγRes)
      exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
  · rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (hxSub (pair_apply_mem hxFn hγx))).1 with
      rfl | hγβ
    · rw [hResQβ, hAppQβ]; exact hAtβ hγx
    · have hγRes : γ ∈ dom (restrict x β) := mem_dom.mpr
        ⟨apply x γ, mem_restrict.mpr ⟨pair_apply_mem hxFn hγx, γ, hγβ, apply x γ, rfl⟩⟩
      have hγw₂ := hw₂x'.2.2.1 hγRes
      have hAppX : apply (restrict x β) γ = apply x γ :=
        apply_eq_of_mem (isFunction_restrict hxFn)
          (mem_restrict.mpr ⟨pair_apply_mem hxFn hγx, γ, hγβ, apply x γ, rfl⟩)
      rw [hResQ_lt γ hγβ, hAppQ_lt γ hγw₂, ← hAppX]
      exact hw₂x'.2.2.2 γ hγRes hGoodγ

/-- Successor case `α = insert β β` of `fsRndEscapes`: using `fsRnd_exists_dense_cyl` with `3/4`,
`exists_cond_fsRndUnionCovers`, and `fsRndUnionCovers_sound` on both `p(β)` and the cover `V`. -/
theorem fsRndEscapes_succ (M : CTM.{u}) {book eBook f β U : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hfW : ∀ m ∈ ZFSet.omega.{u}, apply f m ∈ ZFSet.omega.{u})
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hSuccCov : ∀ s ∈ rndBinSeqs.{u}, ∃ V,
      fsRndSuccCovers M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook β U s V ∧
      fsRndEscapes M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) f β V) :
    fsRndEscapes M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) f (insert β β) U := by
  classical
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := hω2Ord.isTransitive _ hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  have hSucc2 : insert β β ∈ aleph2In M.carrier := succ_mem_aleph2In hβ2
  have hSuccM : insert β β ∈ M.carrier := hTrans aleph2In_mem hSucc2
  have hSuccSub : insert β β ⊆ aleph2In M.carrier := hω2Ord.isTransitive _ hSucc2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hP2 := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn aleph1In_mem
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  have heβFunc := (heBookSpec β hβ2).2.2.1
  have heβM : apply eBook β ∈ M.carrier := apply_mem heBookM hβM
  intro p hpSucc N hNW
  have hpβ := restrict_mem_fsDomain hSuccM hβM (fun _ h => ZFSet.mem_insert_of_mem _ h) hpSucc
  -- Extract `ξ_p := if β ∈ dom p then apply p β else ∅ ∈ ω₁^M`.
  let ξp : ZFSet.{u} := if β ∈ dom p then apply p β else ∅
  have hξp1 : ξp ∈ aleph1In M.carrier := by
    dsimp only [ξp]; split_ifs with h
    · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hpSucc).2.1
        (pair_apply_mem ((mem_fsDomain hSuccM).mp hpSucc).2.2.1 h))).2
    · exact omega_subset_aleph1In ZFSet.omega_zero
  have hξpM : ξp ∈ M.carrier := hTrans aleph1In_mem hξp1
  -- Step 1: Pick a generic `K ∋ restrict p β` on `Pβ` and a `3/4`-dense cylinder `s` for `ξp`.
  obtain ⟨K, hK, hpβK⟩ := exists_generic M Pβ hpβ
  have hTpTree := (fsRndEffTree_isPrunedTree (apply eBook β) (genericSet Pβ K) ξp).1
  have hTpPos := fsRndEffTree_posMeas (apply eBook β) (genericSet Pβ K) ξp
  obtain ⟨n, s, hsL, hsDens⟩ :=
    fsRnd_exists_dense_cyl hTpTree hTpPos (θ := 3 / 4) (by norm_num) (by norm_num)
  have hsB := mem_rndLevel_mem_binSeqs hsL
  -- Force `(3/4) / 2^n ≤ fsRndMeas (cyl s ∩ effTree ξp)` via `exists_cond_fsRndUnionCovers`.
  let Sp : ZFSet.{u} := {ξp}
  have hSpM : Sp ∈ M.carrier := TransitiveModel.singleton_mem hξpM
  have hSpSub : Sp ⊆ aleph1In M.carrier := fun x hx => (ZFSet.mem_singleton.mp hx) ▸ hξp1
  have hSpEq : fsRndCylTree s ∩
      ZFSet.sep (fun t => ∃ ξ ∈ Sp, t ∈ fsRndEffTree (apply eBook β) (genericSet Pβ K) ξ)
        rndBinSeqs.{u} = fsRndEffTree (apply eBook β) (genericSet Pβ K) ξp ∩ fsRndCylTree s := by
    ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep, Sp, ZFSet.mem_singleton]
    exact ⟨fun ⟨h1, _, _, rfl, h2⟩ => ⟨h2, h1⟩,
      fun ⟨h2, h1⟩ => ⟨h1, hTpTree.1 h2, ξp, rfl, h2⟩⟩
  obtain ⟨w_cov, hw_covK, hw_cov⟩ := exists_cond_fsRndUnionCovers M hBookM hBookFunc heBookM
    heFunsAll hβ2 hsL hSpM hSpSub hK (by dsimp only; rw [hSpEq]; exact hsDens.le)
  obtain ⟨w₀, hw₀K, hw₀p, hw₀cov⟩ := hK.directed hpβK hw_covK
  have hw₀P := hK.subset hw₀K
  have hw₀p2 := (mem_fsIterLe_iff_aleph2 hβSub hβM hw₀P hpβ).mp hw₀p
  have hw₀cov2 := (mem_fsIterLe_iff_aleph2 hβSub hβM hw₀P (hK.subset hw_covK)).mp hw₀cov
  -- Step 2: Apply IH at stage `β` to `(β, V)` on `w₀`!
  obtain ⟨V, hVSucc, hVEsc⟩ := hSuccCov s hsB
  obtain ⟨m, hmW, hNm, K₀, hK₀f, wV, hwVβ, hInV, w₁, hw₁β, hw₁w₀, hw₁wV⟩ := hVEsc w₀ hw₀P N hNW
  have hK₀W : K₀ ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (hfW m hmW) hK₀f
  obtain ⟨F, hFFin, S, hSFin, hSFromF, hWCov⟩ := hVSucc m hmW K₀ hK₀W wV hwVβ hInV
  obtain ⟨hSM, hSSub, hSFinIn⟩ := (mem_finSubsetsIn aleph1In_mem).mp hSFin
  -- Step 3: Take any generic `K' ∋ w₁` on `Pβ`! Both `effTree ξp` and `⋃_{ξ ∈ S} effTree ξ` have
  -- measure `≥ (3/4) / 2^n` inside `fsRndCylTree s`, so their intersection has positive measure!
  obtain ⟨K', hK', hw₁K'⟩ := exists_generic M Pβ hw₁β
  have hw₀K' : w₀ ∈ K' :=
    hK'.upward hw₁K' hw₀P ((mem_fsIterLe_iff_aleph2 hβSub hβM hw₁β hw₀P).mpr hw₁w₀)
  have hw_covK' : w_cov ∈ K' := hK'.upward hw₀K' (hK.subset hw_covK) hw₀cov
  have hwVK' : wV ∈ K' :=
    hK'.upward hw₁K' hwVβ ((mem_fsIterLe_iff_aleph2 hβSub hβM hw₁β hwVβ).mpr hw₁wV)
  have hMeasP := fsRndUnionCovers_sound M hBookM hBookFunc heFunsAll hβ2 hsL hSpM hSpSub hK'
    hw_covK' hw_cov
  have hMeasS := fsRndUnionCovers_sound M hBookM hBookFunc heFunsAll hβ2 hsL hSM hSSub hK'
    hwVK' hWCov
  let GSet' := genericSet Pβ K'
  let Ap := fsRndCylTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ Sp, t ∈ fsRndEffTree (apply eBook β) GSet' ξ) rndBinSeqs.{u}
  let BS := fsRndCylTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet' ξ) rndBinSeqs.{u}
  have hInterPos : 0 < fsRndMeas (Ap ∩ BS) := by
    have hGe := fsRndMeas_inter_cyl_ge (A := Ap) (B := BS) hsL
      (fun _ ht => (ZFSet.mem_inter.mp ht).1) (fun _ ht => (ZFSet.mem_inter.mp ht).1)
    have hPos2 : (0 : ℝ) < (1 / 2 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    linarith
  -- Express `S` as a finite list via `hSFinIn` and apply `exists_pos_fsRndMeas_of_biUnion`!
  obtain ⟨dS, gS, _, hgSBij⟩ := hSFinIn
  let ξOf : Fin dS → ZFSet.{u} := fun i => apply gS (zfNat.{u} i.val)
  have hξOfMem : ∀ i : Fin dS, ξOf i ∈ S := fun i =>
    apply_mem_codomain hgSBij.1.1 (zfNat_mem_iff.mpr i.isLt)
  have hSubBiU : Ap ∩ BS ⊆ fsRndEffTree (apply eBook β) GSet' ξp ∩
      ZFSet.sep (fun t => ∃ i ∈ (Finset.univ : Finset (Fin dS)),
        t ∈ fsRndEffTree (apply eBook β) GSet' (ξOf i)) rndBinSeqs.{u} := by
    intro t ht
    obtain ⟨⟨_, _, _, hξEq, htP⟩, ⟨_, htB, ξ, hξS, htξ⟩⟩ :=
      (ZFSet.mem_inter.mp ht).imp (fun h => (ZFSet.mem_inter.mp h).imp id ZFSet.mem_sep.mp)
        (fun h => (ZFSet.mem_inter.mp h).imp id ZFSet.mem_sep.mp)
    obtain rfl := ZFSet.mem_singleton.mp hξEq
    obtain ⟨iW, hiW, hiξ⟩ := hgSBij.2.2 ξ hξS
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega dS) hiW)
    have hiLt : i < dS := zfNat_mem_iff.mp hiW
    have hEqξ : ξOf ⟨i, hiLt⟩ = ξ := apply_eq_of_mem (isFunction_of_isFunc hgSBij.1.1) hiξ
    exact ZFSet.mem_inter.mpr ⟨htP, ZFSet.mem_sep.mpr
      ⟨htB, ⟨i, hiLt⟩, Finset.mem_univ _, hEqξ.symm ▸ htξ⟩⟩
  have hBiUPos : 0 < fsRndMeas (fsRndEffTree (apply eBook β) GSet' ξp ∩
      ZFSet.sep (fun t => ∃ i ∈ (Finset.univ : Finset (Fin dS)),
        t ∈ fsRndEffTree (apply eBook β) GSet' (ξOf i)) rndBinSeqs.{u}) :=
    lt_of_lt_of_le hInterPos (fsRndMeas_mono hSubBiU)
  obtain ⟨i₀, _, hi₀Pos⟩ := exists_pos_fsRndMeas_of_biUnion (Finset.univ : Finset (Fin dS))
    (fun i => fsRndEffTree (apply eBook β) GSet' (ξOf i))
    (fun i _ => (fsRndEffTree_isPrunedTree (apply eBook β) GSet' (ξOf i)).1)
    (fsRndEffTree (apply eBook β) GSet' ξp)
    (fsRndEffTree_isPrunedTree (apply eBook β) GSet' ξp).1 hBiUPos
  let ξ := ξOf i₀
  have hξS : ξ ∈ S := hξOfMem i₀
  have hξ1 : ξ ∈ aleph1In M.carrier := hSSub hξS
  obtain ⟨k, hkK₀, r, hrSucc, hInF, hwVr, hξFromR⟩ := hSFromF ξ hξS
  have hInU : ZFSet.pair (ZFSet.pair m k) r ∈ U := ((mem_finSubsetsIn hUM).mp hFFin).2.1 hInF
  have hkf : k ∈ apply f m := (isOrdinal_omega.mem (hfW m hmW)).isTransitive _ hK₀f hkK₀
  -- Step 4: Prune `effTree ξp ∩ effTree ξ` in `M[K']` to get `ζ ∈ ω₁^M` below both `ξp` and `ξ`!
  let MK' := (M.extend Pβ hK').carrier
  have hSubK' : M.carrier ⊆ MK' := subset_genericExtension Pβ hK'.one_mem
  have hGSet'M : GSet' ∈ MK' := genericSet_mem_genericExtension Pβ hK'.toIsFilter
  have hTpMK' := fsRndEffTree_mem_ext hSubK' hβM heβFunc hξp1 hGSet'M
  have hTξMK' := fsRndEffTree_mem_ext hSubK' hβM heβFunc hξ1 hGSet'M
  have hInterTree : rndIsTree (fsRndEffTree (apply eBook β) GSet' ξp ∩
      fsRndEffTree (apply eBook β) GSet' ξ) :=
    ⟨fun t ht => (fsRndEffTree_isPrunedTree _ _ _).1.1 (ZFSet.mem_inter.mp ht).1,
     fun t ht d hd hSub => ZFSet.mem_inter.mpr
      ⟨(fsRndEffTree_isPrunedTree _ _ _).1.2 t (ZFSet.mem_inter.mp ht).1 d hd hSub,
       (fsRndEffTree_isPrunedTree _ _ _).1.2 t (ZFSet.mem_inter.mp ht).2 d hd hSub⟩⟩
  let Qpr := rndPrune (fsRndEffTree (apply eBook β) GSet' ξp ∩ fsRndEffTree (apply eBook β) GSet' ξ)
  have hQprMK' : Qpr ∈ MK' := @rndPrune_mem MK' (M.extend Pβ hK').model _
    (@TransitiveModel.inter_mem MK' (M.extend Pβ hK').model _ _ hTpMK' hTξMK')
  have hQprMeas : fsRndMeas Qpr =
      fsRndMeas (fsRndEffTree (apply eBook β) GSet' ξp ∩ fsRndEffTree (apply eBook β) GSet' ξ) := by
    rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]; exact rndMeas_rndPrune hInterTree
  have hQprPos : 0 < fsRndMeas Qpr := hQprMeas ▸ hi₀Pos
  have hQprPruned : rndIsPrunedTree Qpr :=
    rndPrune_isPrunedTree_of_pos hInterTree (fsRndMeas_eq_rndMeas _ ▸ hi₀Pos)
  obtain ⟨ζ, hζ1, hζEq⟩ := (fsRandomStageWith_eval_spec M hBookM hBookFunc hβ2 heβM
    (heBookSpec β hβ2) K' hK').2 Qpr hQprMK' hQprPruned hQprPos
  have hSubP : fsRndEffTree (apply eBook β) GSet' ζ ⊆ fsRndEffTree (apply eBook β) GSet' ξp := by
    rw [hζEq]; exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).1
  have hSubξ : fsRndEffTree (apply eBook β) GSet' ζ ⊆ fsRndEffTree (apply eBook β) GSet' ξ := by
    rw [hζEq]; exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).2
  obtain ⟨u₁, hu₁K', hu₁Sub⟩ := exists_cond_forcing_effSub M hBookM hBookFunc hβ2 heβM heβFunc
    hζ1 hξp1 hK' hSubP
  obtain ⟨u₂, hu₂K', hu₂Sub⟩ := exists_cond_forcing_effSub M hBookM hBookFunc hβ2 heβM heβFunc
    hζ1 hξ1 hK' hSubξ
  obtain ⟨u₁₂, hu₁₂K', hu₁₂1, hu₁₂2⟩ := hK'.directed hu₁K' hu₂K'
  obtain ⟨w₂, hw₂K', hw₂w₁, hw₂u₁₂⟩ := hK'.directed hw₁K' hu₁₂K'
  have hw₂P := hK'.subset hw₂K'
  have hw₂pβ : ZFSet.pair w₂ (restrict p β) ∈ Pβ.le :=
    Pβ.le_trans hw₂w₁ (Pβ.le_trans ((mem_fsIterLe_iff_aleph2 hβSub hβM hw₁β hw₀P).mpr hw₁w₀) hw₀p)
  have hw₂rβ : ZFSet.pair w₂ (restrict r β) ∈ Pβ.le :=
    Pβ.le_trans hw₂w₁ (Pβ.le_trans ((mem_fsIterLe_iff_aleph2 hβSub hβM hw₁β hwVβ).mpr hw₁wV)
      ((mem_fsIterLe_iff_aleph2 hβSub hβM hwVβ
        (restrict_mem_fsDomain hSuccM hβM
          (fun _ h => ZFSet.mem_insert_of_mem _ h) hrSucc)).mpr hwVr))
  have hw₂NMp : FSNameMem Pβ.P Pβ.le (apply book β) w₂ ζ ξp :=
    ((heBookSpec β hβ2).2.2.2.2 w₂ hw₂P ζ hζ1 ξp hξp1).mpr
      (fun s hs q hq hqw₂ => hu₁Sub s hs q hq (Pβ.le_trans hqw₂ (Pβ.le_trans hw₂u₁₂ hu₁₂1)))
  have hw₂NMξ : FSNameMem Pβ.P Pβ.le (apply book β) w₂ ζ ξ :=
    ((heBookSpec β hβ2).2.2.2.2 w₂ hw₂P ζ hζ1 ξ hξ1).mpr
      (fun s hs q hq hqw₂ => hu₂Sub s hs q hq (Pβ.le_trans hqw₂ (Pβ.le_trans hw₂u₁₂ hu₁₂2)))
  -- Step 5: Assemble `q := insert (pair β ζ) w₂ ∈ fsDomain M (insert β β)` below both `p` and `r`!
  obtain ⟨hqSucc, hLeCheck⟩ := fsIter_succ_extend_le (book := book) hβ2 hw₂P hζ1
  have hqp : ZFSet.pair (insert (ZFSet.pair β ζ) w₂) p ∈ le₂ :=
    hLeCheck p hpSucc hw₂pβ fun hβp => by
      have hEq : ξp = apply p β := by simp only [ξp, hβp, ↓reduceIte]
      exact hEq ▸ hw₂NMp
  have hqr : ZFSet.pair (insert (ZFSet.pair β ζ) w₂) r ∈ le₂ :=
    hLeCheck r hrSucc hw₂rβ fun hβr => by
    rcases hξFromR with hPair | ⟨_, hNotDom⟩
    · have hEq : ξ = apply r β :=
        (apply_eq_of_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hPair).symm
      exact hEq ▸ hw₂NMξ
    · exact (hNotDom hβr).elim
  exact ⟨m, hmW, hNm, k, hkf, r, hrSucc, hInU, insert (ZFSet.pair β ζ) w₂, hqSucc, hqp, hqr⟩

/-! ## Section 2: Successor-Stage Cover Name Construction -/

/-- Pointwise successor-stage covering predicate at `(m, K₀, w)`. -/
def fsRndSuccCoversAt (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ eBook β U s m K₀ w : ZFSet.{u}) : Prop :=
  ∃ F ∈ finSubsetsIn M U, ∃ S ∈ finSubsetsIn M (aleph1In M),
    (∀ ξ ∈ S, ∃ k ∈ K₀, ∃ r ∈ fsDomain M (insert β β),
      ZFSet.pair (ZFSet.pair m k) r ∈ F ∧
      ZFSet.pair w (restrict r β) ∈ le₂ ∧
      (ZFSet.pair β ξ ∈ r ∨ (ξ = ∅ ∧ β ∉ dom r))) ∧
    fsRndUnionCovers M β le₂ eBook w s S

/-- `DefinablePred` for `fsRndSuccCoversAt M le₂ eBook (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)`
when `ρ 0 ∈ ω₂^M` (with `le₂`, `eBook` fixed constants in `M`). -/
theorem definablePred_fsRndSuccCoversAt {le₂ eBook : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heBookSpec : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α)) :
    DefinablePred M (fun ρ =>
      ρ 0 ∈ aleph2In M → ρ 3 ∈ ZFSet.omega.{u} → ρ 4 ∈ ZFSet.omega.{u} →
        fsRndSuccCoversAt M le₂ eBook (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hFin1M : finSubsetsIn M (aleph1In M) ∈ M := finSubsetsIn_mem h1M
  -- Outer vars: `0=β, 1=U, 2=s, 3=m, 4=K₀, 5=w`.
  -- Under `∃ F, ∃ S`: `0=S, 1=F, 2=β, 3=U, 4=s, 5=m, 6=K₀, 7=w`.
  -- Under `∀ ξ ∈ S, ∃ k ∈ K₀, ∃ r ∈ P₂`: `0=r, 1=k, 2=ξ, 3=S, 4=F, 5=β, 6=U, 7=s, 8=m, 9=K₀, 10=w`.
  -- Let's certify the `∀ ξ ∈ S` conjunct first on `(S, F, β, U, s, m, K₀, w)`.
  -- Inside `∃ r`:
  --   `dom r ⊆ insert β β` ↔ `∀ x ∈ dom r, x ∈ β ∨ x = β`
  --   `pair (pair m k) r ∈ F` ↔ `∃ mk ∈ ω × ω, mk = pair m k ∧ pair mk r ∈ F`
  --   `pair w (restrict r β) ∈ le₂` ↔ `∃ q ∈ P₂, q = restrict r β ∧ (w, q) ∈ le₂`
  --   `pair β ξ ∈ r ∨ (ξ = ∅ ∧ ∀ η ∈ ω₁, pair β η ∉ r)`.
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  -- PureDelta0 for the inner relation on `(q, r, k, ξ, S, F, β, U, s, m, K₀, w)` with
  -- params `[ω×ω, ω₁, le₂]` at indices `12, 13, 14`.
  have hInnerRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      (∀ x ∈ dom (σ 1), x ∈ σ 6 ∨ x = σ 6) ∧
      (∃ mk ∈ σ 12, mk = ZFSet.pair (σ 9) (σ 2) ∧ ZFSet.pair mk (σ 1) ∈ σ 5) ∧
      (∀ z ∈ σ 0, z ∈ σ 1 ∧ ∃ γ ∈ σ 6, ∃ η ∈ σ 13, z = ZFSet.pair γ η) ∧
      (∀ z ∈ σ 1, (∃ γ ∈ σ 6, ∃ η ∈ σ 13, z = ZFSet.pair γ η) → z ∈ σ 0) ∧
      ZFSet.pair (σ 11) (σ 0) ∈ σ 14 ∧
      (ZFSet.pair (σ 6) (σ 3) ∈ σ 1 ∨
        ((∀ y ∈ σ 3, y ∉ σ 3) ∧ ∀ η ∈ σ 13, ZFSet.pair (σ 6) η ∉ σ 1))) :=
    (PureDelta0.ball_dom 1 ((PureDelta0.mem 0 7).or (PureDelta0.eq 0 7))).and
      ((PureDelta0.bex 12 ((PureDelta0.isPair 10 3 0).and (PureDelta0.pair_mem 0 2 6))).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 7 (PureDelta0.bex 15 (PureDelta0.isPair 1 0 2))))).and
         ((PureDelta0.ball 1 ((PureDelta0.bex 7 (PureDelta0.bex 15
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))).and
          ((PureDelta0.pair_mem 11 0 14).and
           ((PureDelta0.pair_mem 6 3 1).or
             ((PureDelta0.ball 3 (PureDelta0.mem 0 4).not).and
              (PureDelta0.ball 13 (PureDelta0.pair_mem 7 0 2).not)))))))
  have hInnerDef : DefinablePred M (fun σ =>
      (∀ x ∈ dom (σ 1), x ∈ σ 6 ∨ x = σ 6) ∧
      (∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        mk = ZFSet.pair (σ 9) (σ 2) ∧ ZFSet.pair mk (σ 1) ∈ σ 5) ∧
      (∀ z ∈ σ 0, z ∈ σ 1 ∧ ∃ γ ∈ σ 6, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) ∧
      (∀ z ∈ σ 1, (∃ γ ∈ σ 6, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) → z ∈ σ 0) ∧
      ZFSet.pair (σ 11) (σ 0) ∈ le₂ ∧
      (ZFSet.pair (σ 6) (σ 3) ∈ σ 1 ∨
        ((∀ y ∈ σ 3, y ∉ σ 3) ∧ ∀ η ∈ aleph1In M, ZFSet.pair (σ 6) η ∉ σ 1))) := by
    have hD0 := PureDelta0.toDefinablePred (M := M) hInnerRaw
    have hRe := hD0.reindex (fun
      | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 10
      | 8 => 11 | 9 => 12 | 10 => 13 | 11 => 14 | 12 => 0 | 13 => 1 | _ => 2)
    exact (((hRe.spec hWW).spec h1M).spec hle₂M).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Existentially quantify `q ∈ P₂` (`0=q`), then `r ∈ P₂`, `k ∈ K₀`, `∀ ξ ∈ S`.
  have hExQ := ((DefinablePred.mem_const hP2M 0).and hInnerDef).ex
  have hExR := ((DefinablePred.mem_const hP2M 0).and hExQ).ex
  have hKMem : DefinablePred M (fun σ => σ 0 ∈ σ 8) := (Delta0Pred.mem hNe 0 8).toDefinable
  have hExK := (hKMem.and hExR).ex
  have hXiMem : DefinablePred M (fun σ => σ 0 ∈ σ 1) := (Delta0Pred.mem hNe 0 1).toDefinable
  have hAllXi := (hXiMem.imp hExK).all
  -- `fsRndUnionCovers M β le₂ eBook w s S` on `(S, F, β, U, s, m, K₀, w)`:
  -- original `(β, w, s, S)` = `(2, 7, 4, 0)`.
  have hCovDef : DefinablePred M (fun σ =>
      σ 2 ∈ aleph2In M → σ 0 ⊆ aleph1In M →
        fsRndUnionCovers M (σ 2) le₂ eBook (σ 7) (σ 4) (σ 0)) :=
    (definablePred_fsRndUnionCovers (M := M) hle₂M heBookM heBookSpec).reindex
      (fun | 0 => 2 | 1 => 7 | 2 => 4 | _ => 0)
  -- `F ∈ finSubsetsIn M U` ↔ `F ⊆ U ∧ IsFiniteIn M F`
  -- (definable via `∃ n ∈ ω, ∃ g, IsBijection n F g`).
  have hFinDef : DefinablePred M (fun σ => σ 0 ⊆ σ 2 ∧ IsFiniteIn M (σ 0)) := by
    have hSub : DefinablePred M (fun σ => σ 0 ⊆ σ 2) :=
      (Delta0Pred.subset hTrans hNe 0 2).toDefinable
    have hBij : DefinablePred M (fun σ =>
        ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ M, IsBijection n (σ 0) g) :=
      ((DefinablePred.mem_const hW 0).and
        ((Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable).ex).ex.of_iff fun σ _ => by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨n, _, hn, g, hgM, hB⟩ => ⟨n, hn, g, hgM, hB⟩,
            fun ⟨n, hn, g, hgM, hB⟩ => ⟨n, hTrans hW hn, hn, g, hgM, hB⟩⟩
    exact (hSub.and hBij).of_iff fun σ _ => by
      refine and_congr_right fun _ => ⟨fun ⟨n, hn, g, hgM, hB⟩ => ?_, fun ⟨d, g, hgM, hB⟩ =>
        ⟨zfNat d, zfNat_mem_omega d, g, hgM, hB⟩⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn; exact ⟨d, g, hgM, hB⟩
  have hExS := ((DefinablePred.mem_const hFin1M 0).and (hAllXi.and hCovDef)).ex
  have hExF := (hFinDef.and hExS).ex
  have hβ2 : DefinablePred M (fun ρ => ρ 0 ∈ aleph2In M) := DefinablePred.mem_const aleph2In_mem 0
  have hmW : DefinablePred M (fun ρ => ρ 3 ∈ ZFSet.omega.{u}) := DefinablePred.mem_const hW 3
  have hK₀W : DefinablePred M (fun ρ => ρ 4 ∈ ZFSet.omega.{u}) := DefinablePred.mem_const hW 4
  refine (hβ2.imp (hmW.imp (hK₀W.imp hExF))).of_iff fun ρ hρM => ?_
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun hβ => imp_congr_right fun hm => imp_congr_right fun hK₀ => ?_
  have hβM : ρ 0 ∈ M := hTrans aleph2In_mem hβ
  have hβSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ
  have hSucc2 : insert (ρ 0) (ρ 0) ∈ aleph2In M := succ_mem_aleph2In hβ
  have hSuccM : insert (ρ 0) (ρ 0) ∈ M := hTrans aleph2In_mem hSucc2
  have hSuccSub : insert (ρ 0) (ρ 0) ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hSucc2
  constructor
  · rintro ⟨F, hFM, ⟨hFSub, hFFin⟩, S, _, hSFin, hAll, hCov⟩
    have hSSub : S ⊆ aleph1In M := ((mem_finSubsetsIn h1M).mp hSFin).2.1
    have hSM : S ∈ M := hTrans hFin1M hSFin
    refine ⟨F, (mem_finSubsetsIn (hρM 1)).mpr ⟨hFM, hFSub, hFFin⟩, S, hSFin, fun ξ hξS => ?_,
      hCov hβ hSSub⟩
    obtain ⟨k, _, hkK₀, r, _, hr2, q, _, _, hDomR, ⟨mk, _, rfl, hInF⟩, hq1, hq2, hwq, hAtβ⟩ :=
      hAll ξ (hTrans hSM hξS) hξS
    have hrSucc : r ∈ fsDomain M (insert (ρ 0) (ρ 0)) :=
      (mem_fsDomain_iff_dom_subset hSuccM aleph2In_mem hSuccSub).mpr ⟨hr2, fun x hx =>
        (ZFSet.mem_insert_iff.mpr (hDomR x hx).symm)⟩
    have hqEq : q = restrict r (ρ 0) := by
      ext z; rw [mem_restrict]; constructor
      · intro hz; obtain ⟨hzr, γ, hγβ, η, _, rfl⟩ := hq1 z hz; exact ⟨hzr, γ, hγβ, η, rfl⟩
      · intro hz; obtain ⟨hzr, γ, hγβ, η, rfl⟩ := hz
        exact hq2 _ hzr ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 hzr)).2, rfl⟩
    refine ⟨k, hkK₀, r, hrSucc, hInF, hqEq ▸ hwq, ?_⟩
    rcases hAtβ with hIn | ⟨hE0, hNotβ⟩
    · exact Or.inl hIn
    · refine Or.inr ⟨ZFSet.ext fun y => ⟨fun hy => (hE0 y hy hy).elim,
        fun h => (ZFSet.notMem_empty _ h).elim⟩, fun hDom => ?_⟩
      obtain ⟨η, hη⟩ := mem_dom.mp hDom
      have hη1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 hη)).2
      exact hNotβ η hη1 hη
  · rintro ⟨F, hFFin, S, hSFin, hAll, hCov⟩
    obtain ⟨hFM, hFSub, hFFinIn⟩ := (mem_finSubsetsIn (hρM 1)).mp hFFin
    have hSM : S ∈ M := hTrans hFin1M hSFin
    refine ⟨F, hFM, ⟨hFSub, hFFinIn⟩, S, hSM, hSFin, fun ξ _ hξS => ?_, fun _ _ => hCov⟩
    obtain ⟨k, hkK₀, r, hrSucc, hInF, hwr, hAtβ⟩ := hAll ξ hξS
    have hr2 := fsDomain_mono hSuccM aleph2In_mem hSuccSub hrSucc
    have hrM : r ∈ M := hTrans hP2M hr2
    have hResβ := restrict_mem_fsDomain aleph2In_mem hβM hβSub hr2
    have hRes2 := fsDomain_mono hβM aleph2In_mem hβSub hResβ
    have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hK₀ hkK₀
    refine ⟨k, hTrans (hρM 4) hkK₀, hkK₀, r, hrM, hr2, restrict r (ρ 0), hTrans hP2M hRes2, hRes2,
      fun x hx => (ZFSet.mem_insert_iff.mp
        (((mem_fsDomain_iff_dom_subset hSuccM aleph2In_mem hSuccSub).mp hrSucc).2 hx)).symm,
      ⟨ZFSet.pair (ρ 3) k, ZFSet.pair_mem_prod.mpr ⟨hm, hkW⟩, rfl, hInF⟩,
      fun z hz => let ⟨hzr, γ, hγβ, η, hE⟩ := mem_restrict.mp hz
        ⟨hzr, γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 (hE ▸ hzr))).2, hE⟩,
      fun z hzr ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hzr, γ, hγβ, η, hE⟩, hwr, ?_⟩
    rcases hAtβ with hIn | ⟨rfl, hNotDom⟩
    · exact Or.inl hIn
    · exact Or.inr ⟨fun y hy => (ZFSet.notMem_empty _ hy).elim,
        fun η _ hη => hNotDom (mem_dom.mpr ⟨η, hη⟩)⟩

/-- Subhelper: membership of `Fseq` in `MK`. -/
private theorem fsRndSucc_Fseq_mem {M MK : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel MK]
    {β U eU GSet m effMap : ZFSet.{u}}
    (hSubK : M ⊆ MK) (hβM : β ∈ M) (hSuccM : insert β β ∈ M) (hUM : U ∈ M) (heUM : eU ∈ M)
    (heUFunc : ZFSet.IsFunc ZFSet.omega.{u} U eU) (hGSetM : GSet ∈ MK) (hmW : m ∈ ZFSet.omega.{u})
    (heffMapM : effMap ∈ MK) :
    let PWB := TransitiveModel.powersetIn MK rndBinSeqs.{u}
    ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u}, ∃ T ∈ PWB, pr = ZFSet.pair j T ∧
      ((∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (insert β β),
          ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet ∧
          ((∃ ξ ∈ aleph1In M, ZFSet.pair β ξ ∈ r ∧ ZFSet.pair ξ T ∈ effMap) ∨
           ((∀ η ∈ aleph1In M, ZFSet.pair β η ∉ r) ∧ ZFSet.pair ∅ T ∈ effMap))) ∨
       ((∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ fsDomain M (insert β β),
          ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ eU → restrict r β ∉ GSet) ∧ T = ∅)))
      (ZFSet.prod ZFSet.omega.{u} PWB) ∈ MK := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PWB := TransitiveModel.powersetIn MK rndBinSeqs.{u}
  have hPWBM : PWB ∈ MK := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hWK : ZFSet.omega.{u} ∈ MK := TransitiveModel.omega_mem
  have hWWK := TransitiveModel.prod_mem hWK hWK
  have hPSuccK : fsDomain M (insert β β) ∈ MK := hSubK (fsDomain_mem hSuccM)
  have hUK : U ∈ MK := hSubK hUM
  have heUK : eU ∈ MK := hSubK heUM
  have hmK : m ∈ MK := hSubK (hTrans hW hmW)
  have hβK : β ∈ MK := hSubK hβM
  have h1K : aleph1In M ∈ MK := hSubK h1M
  have h0K : (∅ : ZFSet.{u}) ∈ MK := TransitiveModel.empty_mem MK
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ j ∈ σ 1, ∃ T ∈ σ 2, σ 0 = ZFSet.pair j T ∧
        ((∃ k ∈ σ 1, ∃ r ∈ σ 3, ∃ mk ∈ σ 4, mk = ZFSet.pair (σ 5) k ∧
            ∃ x ∈ σ 6, x = ZFSet.pair mk r ∧ ZFSet.pair j x ∈ σ 7 ∧
            (∃ q ∈ σ 8, (∀ z ∈ q, z ∈ r ∧ ∃ γ ∈ σ 9, ∃ η ∈ σ 10, z = ZFSet.pair γ η) ∧
              (∀ z ∈ r, (∃ γ ∈ σ 9, ∃ η ∈ σ 10, z = ZFSet.pair γ η) → z ∈ q)) ∧
            ((∃ ξ ∈ σ 10, ZFSet.pair (σ 9) ξ ∈ r ∧ ZFSet.pair ξ T ∈ σ 11) ∨
             ((∀ η ∈ σ 10, ZFSet.pair (σ 9) η ∉ r) ∧ ZFSet.pair (σ 12) T ∈ σ 11))) ∨
         ((∀ k ∈ σ 1, ∀ r ∈ σ 3, ∀ mk ∈ σ 4, mk = ZFSet.pair (σ 5) k →
            ∀ x ∈ σ 6, x = ZFSet.pair mk r → ZFSet.pair j x ∈ σ 7 →
            ∀ q ∈ σ 8, ¬ ((∀ z ∈ q, z ∈ r ∧ ∃ γ ∈ σ 9, ∃ η ∈ σ 10, z = ZFSet.pair γ η) ∧
              (∀ z ∈ r, (∃ γ ∈ σ 9, ∃ η ∈ σ 10, z = ZFSet.pair γ η) → z ∈ q))) ∧ T = σ 12))) := by
    let hResQ : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        (∀ z ∈ τ 0, z ∈ τ 3 ∧ ∃ γ ∈ τ 16, ∃ η ∈ τ 17, z = ZFSet.pair γ η) ∧
        (∀ z ∈ τ 3, (∃ γ ∈ τ 16, ∃ η ∈ τ 17, z = ZFSet.pair γ η) → z ∈ τ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 17 (PureDelta0.bex 19 (PureDelta0.isPair 1 0 2))))).and
       (PureDelta0.ball 3 ((PureDelta0.bex 17 (PureDelta0.bex 19
          (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))
    let hLeft := PureDelta0.bex 3 (PureDelta0.bex 6 (PureDelta0.bex 8
      ((PureDelta0.isPair 10 2 0).and (PureDelta0.bex 11 ((PureDelta0.isPair 1 2 0).and
        ((PureDelta0.pair_mem 5 0 13).and
          ((PureDelta0.bex 14 hResQ).and
           ((PureDelta0.bex 16 ((PureDelta0.pair_mem 16 0 3).and (PureDelta0.pair_mem 0 5 18))).or
            ((PureDelta0.ball 16 (PureDelta0.pair_mem 16 0 3).not).and
              (PureDelta0.pair_mem 18 4 17))))))))))
    let hRight := (PureDelta0.ball 3 (PureDelta0.ball 6 (PureDelta0.ball 8
      ((PureDelta0.isPair 10 2 0).imp (PureDelta0.ball 11 ((PureDelta0.isPair 1 2 0).imp
        ((PureDelta0.pair_mem 5 0 13).imp (PureDelta0.ball 14 hResQ.not)))))))).and
      (PureDelta0.eq 0 14)
    exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (hLeft.or hRight)))
  have hD1 := hRaw.toDefinable1 (M := MK) [ZFSet.omega.{u}, PWB,
    fsDomain M (insert β β), ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, m, U, eU,
    GSet, β, aleph1In M, effMap, (∅ : ZFSet.{u})] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun pr _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hResIff : ∀ r ∈ fsDomain M (insert β β),
        (∃ q ∈ GSet, (∀ z ∈ q, z ∈ r ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) ∧
          (∀ z ∈ r, (∃ γ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) → z ∈ q)) ↔
        restrict r β ∈ GSet := fun r hr => by
      constructor
      · rintro ⟨q, hqG, h1, h2⟩
        have hqEq : q = restrict r β := by
          ext z; rw [mem_restrict]; constructor
          · intro hz; obtain ⟨hzr, γ, hγ, η, _, rfl⟩ := h1 z hz; exact ⟨hzr, γ, hγ, η, rfl⟩
          · rintro ⟨hzr, γ, hγ, η, rfl⟩
            exact h2 _ hzr ⟨γ, hγ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hr).2.1 hzr)).2, rfl⟩
        exact hqEq ▸ hqG
      · intro hG
        refine ⟨restrict r β, hG, fun z hz => ?_,
          fun z hzr ⟨γ, hγ, η, _, hE⟩ => mem_restrict.mpr ⟨hzr, γ, hγ, η, hE⟩⟩
        obtain ⟨hzr, γ, hγ, η, rfl⟩ := mem_restrict.mp hz
        exact ⟨hzr, γ, hγ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hr).2.1 hzr)).2, rfl⟩
    refine exists_congr fun j => and_congr_right fun hjW => exists_congr fun T =>
      and_congr_right fun _ => and_congr_right fun _ => or_congr ?_ (and_congr_left fun _ => ?_)
    · refine exists_congr fun k => and_congr_right fun hkW => exists_congr fun r =>
        and_congr_right fun hr => ?_
      constructor
      · rintro ⟨mk, _, rfl, x, _, rfl, hjx, hq, hT⟩; exact ⟨hjx, (hResIff r hr).mp hq, hT⟩
      · rintro ⟨hjx, hG, hT⟩
        exact ⟨ZFSet.pair m k, ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩, rfl,
          ZFSet.pair (ZFSet.pair m k) r, (ZFSet.pair_mem_prod.mp (heUFunc.1 hjx)).2, rfl,
          hjx, (hResIff r hr).mpr hG, hT⟩
    · constructor
      · intro h k hkW r hr hjx hG
        obtain ⟨q, hqG, hqR⟩ := (hResIff r hr).mpr hG
        exact h k hkW r hr (ZFSet.pair m k) (ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩) rfl
          (ZFSet.pair (ZFSet.pair m k) r) (ZFSet.pair_mem_prod.mp (heUFunc.1 hjx)).2 rfl
          hjx q hqG hqR
      · intro h k hkW r hr mk _ rfl x _ rfl hjx q hqG hqR
        exact h k hkW r hr hjx ((hResIff r hr).mp ⟨q, hqG, hqR⟩))
    (TransitiveModel.prod_mem hWK hPWBM)

/-- Helper 1 for `exists_cond_succCovers_dense`: build `Fseq : ω → 𝒫^{MK}(2^{<ω})` mapping `j` to
the effective random tree of the `j`-th entry of `eU` when active at `m` and `GSet`, else `∅`. -/
private theorem fsRndSucc_build_Fseq {M MK : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel MK]
    {eβ β U eU GSet m effMap : ZFSet.{u}}
    (hSubK : M ⊆ MK) (hβM : β ∈ M) (hSuccM : insert β β ∈ M) (hUM : U ∈ M) (heUM : eU ∈ M)
    (heUFunc : ZFSet.IsFunc ZFSet.omega.{u} U eU) (hGSetM : GSet ∈ MK) (hmW : m ∈ ZFSet.omega.{u})
    (heffMapM : effMap ∈ MK)
    (heffMapFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn MK rndBinSeqs.{u}) effMap)
    (heffMapApp : ∀ ξ ∈ aleph1In M, apply effMap ξ = fsRndEffTree eβ GSet ξ) :
    open Classical in
    ∃ Fseq ∈ MK, ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn MK rndBinSeqs.{u}) Fseq ∧
      (∀ j : ℕ, rndIsTree (apply Fseq (zfNat.{u} j))) ∧
      (∀ j : ℕ, ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ fsDomain M (insert β β),
        ZFSet.pair (zfNat.{u} j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU → restrict r β ∈ GSet →
        apply Fseq (zfNat.{u} j) =
          fsRndEffTree eβ GSet (if β ∈ dom r then apply r β else ∅)) ∧
      (∀ j : ℕ, ∀ t ∈ apply Fseq (zfNat.{u} j),
        ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (insert β β),
          ZFSet.pair (zfNat.{u} j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet ∧
          t ∈ fsRndEffTree eβ GSet (if β ∈ dom r then apply r β else ∅)) := by
  classical
  let PWB := TransitiveModel.powersetIn MK rndBinSeqs.{u}
  let Fseq := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u}, ∃ T ∈ PWB, pr = ZFSet.pair j T ∧
      ((∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (insert β β),
          ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet ∧
          ((∃ ξ ∈ aleph1In M, ZFSet.pair β ξ ∈ r ∧ ZFSet.pair ξ T ∈ effMap) ∨
           ((∀ η ∈ aleph1In M, ZFSet.pair β η ∉ r) ∧ ZFSet.pair ∅ T ∈ effMap))) ∨
       ((∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ fsDomain M (insert β β),
          ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ eU → restrict r β ∉ GSet) ∧ T = ∅)))
    (ZFSet.prod ZFSet.omega.{u} PWB)
  have hFseqM : Fseq ∈ MK :=
    fsRndSucc_Fseq_mem hSubK hβM hSuccM hUM heUM heUFunc hGSetM hmW heffMapM
  have hFseqFunc : ZFSet.IsFunc ZFSet.omega.{u} PWB Fseq := by
    refine ⟨ZFSet.sep_subset, fun j hjW => ?_⟩
    have h0PWB : (∅ : ZFSet.{u}) ∈ PWB := (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr
      ⟨TransitiveModel.empty_mem MK, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    by_cases hHit : ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (insert β β),
        ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet
    · obtain ⟨k, hkW, r, hrSucc, hjx, hResG⟩ := hHit
      let ξr : ZFSet.{u} := if β ∈ dom r then apply r β else ∅
      have hξr1 : ξr ∈ aleph1In M := by
        dsimp only [ξr]; split_ifs with h
        · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1
            (pair_apply_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 h))).2
        · exact omega_subset_aleph1In ZFSet.omega_zero
      let T := apply effMap ξr
      have hTPWB : T ∈ PWB := apply_mem_codomain heffMapFunc hξr1
      have hPairT := pair_apply_mem (isFunction_of_isFunc heffMapFunc)
        ((dom_eq_of_isFunc heffMapFunc).symm ▸ hξr1)
      have hCaseT : (∃ ξ ∈ aleph1In M, ZFSet.pair β ξ ∈ r ∧ ZFSet.pair ξ T ∈ effMap) ∨
          ((∀ η ∈ aleph1In M, ZFSet.pair β η ∉ r) ∧ ZFSet.pair ∅ T ∈ effMap) := by
        by_cases hβr : β ∈ dom r
        · left; have hEqξ : ξr = apply r β := by simp only [ξr, hβr, ↓reduceIte]
          exact ⟨ξr, hξr1,
            hEqξ ▸ pair_apply_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβr, hPairT⟩
        · right; have hEqξ : ξr = ∅ := by simp only [ξr, hβr, ↓reduceIte]
          exact ⟨fun η _ hη => hβr (mem_dom.mpr ⟨η, hη⟩), hEqξ ▸ hPairT⟩
      refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjW, hTPWB⟩, j, hjW, T, hTPWB, rfl,
        Or.inl ⟨k, hkW, r, hrSucc, hjx, hResG, hCaseT⟩⟩, fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hOr⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hOr with ⟨k', _, r', _, hjx', _, hCase'⟩ | ⟨hNo, _⟩
      · have hrEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heUFunc).2 j _ _ hjx' hjx)).2
        rw [hrEq] at hCase'
        rcases hCase' with ⟨ξ', _, hβξ', hPair'⟩ | ⟨hNoβ', hPair'⟩
        · have hβr : β ∈ dom r := mem_dom.mpr ⟨ξ', hβξ'⟩
          have hEqξ : ξ' = ξr := by
            simp only [ξr, hβr, ↓reduceIte]
            exact (apply_eq_of_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβξ').symm
          exact (isFunction_of_isFunc heffMapFunc).2 ξr T' T (hEqξ ▸ hPair') hPairT
        · have hNoβ : β ∉ dom r := fun hD => by
            obtain ⟨η, hη⟩ := mem_dom.mp hD
            exact hNoβ' η (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1 hη)).2 hη
          have hEqξ : ξr = ∅ := by simp only [ξr, hNoβ, ↓reduceIte]
          exact (isFunction_of_isFunc heffMapFunc).2 ξr T' T (hEqξ.symm ▸ hPair') hPairT
      · exact (hNo k hkW r hrSucc hjx hResG).elim
    · push Not at hHit
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjW, h0PWB⟩, j, hjW, ∅, h0PWB, rfl,
        Or.inr ⟨hHit, rfl⟩⟩, fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hOr⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hOr with ⟨k, hkW, r, hrSucc, hjx, hResG, _⟩ | ⟨_, hEq0⟩
      · exact (hHit k hkW r hrSucc hjx hResG).elim
      · exact hEq0
  have hExtract : ∀ j : ℕ, (apply Fseq (zfNat.{u} j) = ∅ ∧
        ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ fsDomain M (insert β β),
          ZFSet.pair (zfNat.{u} j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU → restrict r β ∉ GSet) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M (insert β β),
        ZFSet.pair (zfNat.{u} j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet ∧
        apply Fseq (zfNat.{u} j) =
          fsRndEffTree eβ GSet (if β ∈ dom r then apply r β else ∅) := fun j => by
    have hPair := pair_apply_mem (isFunction_of_isFunc hFseqFunc)
      ((dom_eq_of_isFunc hFseqFunc).symm ▸ zfNat_mem_omega j)
    obtain ⟨_, _, _, T, _, hP, hOr⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨hJEq, hTEq⟩ := ZFSet.pair_inj.mp hP
    rw [← hJEq, ← hTEq] at hOr
    rcases hOr with ⟨k, hkW, r, hrSucc, hjx, hResG, hCase⟩ | ⟨hNo, hEq0⟩
    · refine Or.inr ⟨k, hkW, r, hrSucc, hjx, hResG, ?_⟩
      rcases hCase with ⟨ξ', hξ'1, hβξ', hPairE⟩ | ⟨hNoβ', hPairE⟩
      · have hβr : β ∈ dom r := mem_dom.mpr ⟨ξ', hβξ'⟩
        have hEqξ : ξ' = if β ∈ dom r then apply r β else ∅ := by
          simp only [hβr, ↓reduceIte]
          exact (apply_eq_of_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβξ').symm
        rw [← apply_eq_of_mem (isFunction_of_isFunc heffMapFunc) hPairE, heffMapApp ξ' hξ'1, hEqξ]
      · have hNoβ : β ∉ dom r := fun hD => by
          obtain ⟨η, hη⟩ := mem_dom.mp hD
          exact hNoβ' η (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1 hη)).2 hη
        rw [← apply_eq_of_mem (isFunction_of_isFunc heffMapFunc) hPairE,
          heffMapApp ∅ (omega_subset_aleph1In ZFSet.omega_zero)]
        simp only [hNoβ, ↓reduceIte]
    · exact Or.inl ⟨hEq0, hNo⟩
  refine ⟨Fseq, hFseqM, hFseqFunc, fun j => ?_, fun j k hkW r hrSucc hjx hResG => ?_,
    fun j t ht => ?_⟩
  · rcases hExtract j with ⟨hEq0, _⟩ | ⟨_, _, _, _, _, _, hEq⟩
    · rw [hEq0]
      exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    · rw [hEq]; exact (fsRndEffTree_isPrunedTree _ _ _).1
  · rcases hExtract j with ⟨_, hNo⟩ | ⟨k', _, r', _, hjx', _, hEq⟩
    · exact (hNo k hkW r hrSucc hjx hResG).elim
    · have hrEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heUFunc).2 (zfNat j) _ _ hjx' hjx)).2
      exact hrEq ▸ hEq
  · rcases hExtract j with ⟨hEq0, _⟩ | ⟨k, hkW, r, hrSucc, hjx, hResG, hEq⟩
    · exact (ZFSet.notMem_empty _ (hEq0 ▸ ht)).elim
    · exact ⟨k, hkW, r, hrSucc, hjx, hResG, hEq ▸ ht⟩

/-- Subhelper: membership of `D_ξ` in `M`. -/
private theorem fsRndSucc_Dξ_mem (M : CTM.{u}) {book eBook β U m ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hmW : m ∈ ZFSet.omega.{u}) (hξ1 : ξ ∈ aleph1In M.carrier) :
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
    ZFSet.sep (fun w => ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
        ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ ZFSet.pair w (restrict r β) ∈ Pβ.le ∧
        ∃ ζ ∈ aleph1In M.carrier,
          FSNameMem Pβ.P Pβ.le (apply book β) w ζ ξ ∧
          (∀ η ∈ aleph1In M.carrier, ZFSet.pair β η ∈ r →
            FSNameMem Pβ.P Pβ.le (apply book β) w ζ η)) Pβ.P ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  have hSuccM : insert β β ∈ M.carrier := hTrans aleph2In_mem (succ_mem_aleph2In hβ2)
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  have hFβM : apply book β ∈ M.carrier := apply_mem hBookM hβM
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem hW hW
  have hPSuccM : fsDomain M.carrier (insert β β) ∈ M.carrier := fsDomain_mem hSuccM
  have hmM : m ∈ M.carrier := hTrans hW hmW
  have hξM : ξ ∈ M.carrier := hTrans h1M hξ1
  have hRanFβM : ran (apply book β) ∈ M.carrier := ran_mem hFβM
  have h11M : ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∈ M.carrier :=
    TransitiveModel.prod_mem h1M h1M
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ k ∈ σ 1, ∃ r ∈ σ 2, ∃ mk ∈ σ 3, mk = ZFSet.pair (σ 4) k ∧ ZFSet.pair mk r ∈ σ 5 ∧
        (∃ q ∈ σ 6, (∀ z ∈ q, z ∈ r ∧ ∃ γ ∈ σ 8, ∃ η ∈ σ 9, z = ZFSet.pair γ η) ∧
          (∀ z ∈ r, (∃ γ ∈ σ 8, ∃ η ∈ σ 9, z = ZFSet.pair γ η) → z ∈ q) ∧
          ZFSet.pair (σ 0) q ∈ σ 7) ∧
        ∃ ζ ∈ σ 9,
          (∀ a ∈ σ 6, ZFSet.pair a (σ 0) ∈ σ 7 → ∃ b ∈ σ 6, ZFSet.pair b a ∈ σ 7 ∧
            ∃ pr ∈ σ 12, pr = ZFSet.pair ζ (σ 11) ∧ ∃ A ∈ σ 13, ZFSet.pair pr A ∈ σ 10 ∧
              ∃ t ∈ A, t ∈ σ 6 ∧ ZFSet.pair b t ∈ σ 7) ∧
          (∀ η ∈ σ 9, ZFSet.pair (σ 8) η ∈ r →
            ∀ a ∈ σ 6, ZFSet.pair a (σ 0) ∈ σ 7 → ∃ b ∈ σ 6, ZFSet.pair b a ∈ σ 7 ∧
              ∃ pr ∈ σ 12, pr = ZFSet.pair ζ η ∧ ∃ A ∈ σ 13, ZFSet.pair pr A ∈ σ 10 ∧
                ∃ t ∈ A, t ∈ σ 6 ∧ ZFSet.pair b t ∈ σ 7)) := by
    let hQ := PureDelta0.bex 9
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
          (PureDelta0.bex 13 (PureDelta0.bex 15 (PureDelta0.isPair 1 0 2))))).and
       ((PureDelta0.ball 2 ((PureDelta0.bex 13 (PureDelta0.bex 15
          (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))).and
        (PureDelta0.pair_mem 4 0 11)))
    let hNM1 := PureDelta0.ball 10 ((PureDelta0.pair_mem 0 5 12).imp
      (PureDelta0.bex 11 ((PureDelta0.pair_mem 0 1 13).and
        (PureDelta0.bex 18 ((PureDelta0.isPair 3 18 0).and
          (PureDelta0.bex 20 ((PureDelta0.pair_mem 1 0 18).and
            (PureDelta0.bex 0 ((PureDelta0.mem 0 15).and (PureDelta0.pair_mem 3 0 16))))))))))
    let hNM2 := PureDelta0.ball 13 ((PureDelta0.pair_mem 13 0 3).imp
      (PureDelta0.ball 11 ((PureDelta0.pair_mem 0 6 13).imp
        (PureDelta0.bex 12 ((PureDelta0.pair_mem 0 1 14).and
          (PureDelta0.bex 19 ((PureDelta0.isPair 4 3 0).and
            (PureDelta0.bex 21 ((PureDelta0.pair_mem 1 0 19).and
              (PureDelta0.bex 0
                ((PureDelta0.mem 0 16).and (PureDelta0.pair_mem 3 0 17))))))))))))
    exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.isPair 7 2 0).and ((PureDelta0.pair_mem 0 1 8).and
        (hQ.and (PureDelta0.bex 12 (hNM1.and hNM2)))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u},
    fsDomain M.carrier (insert β β), ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, m, U, Pβ.P,
    Pβ.le, β, aleph1In M.carrier, apply book β, ξ,
    ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ran (apply book β)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hW
      · exact hPSuccM
      · exact hWW
      · exact hmM
      · exact hUM
      · exact Pβ.P_mem
      · exact Pβ.le_mem
      · exact hβM
      · exact h1M
      · exact hFβM
      · exact hξM
      · exact h11M
      · exact hRanFβM)
  have hFβFunc := ((TransitiveModel.mem_funsIn h11M
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp (heBookSpec β hβ2).2.1).2
  have hNMIff : ∀ w ζ η, ζ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      ((∀ a ∈ Pβ.P, ZFSet.pair a w ∈ Pβ.le → ∃ b ∈ Pβ.P, ZFSet.pair b a ∈ Pβ.le ∧
        ∃ pr ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), pr = ZFSet.pair ζ η ∧
        ∃ A ∈ ran (apply book β), ZFSet.pair pr A ∈ apply book β ∧
          ∃ t ∈ A, t ∈ Pβ.P ∧ ZFSet.pair b t ∈ Pβ.le) ↔
      FSNameMem Pβ.P Pβ.le (apply book β) w ζ η) := fun w ζ η hζ hη => by
    have hPr := ZFSet.pair_mem_prod.mpr ⟨hζ, hη⟩
    have hApp := pair_apply_mem (isFunction_of_isFunc hFβFunc)
      ((dom_eq_of_isFunc hFβFunc).symm ▸ hPr)
    refine forall_congr' fun a => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun b => and_congr_right fun _ => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨_, _, rfl, A, _, hPrA, t, htA, htP, hbt⟩
      have hAEq : A = apply (apply book β) (ZFSet.pair ζ η) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFβFunc) hPrA).symm
      exact ⟨t, hAEq ▸ htA, htP, hbt⟩
    · rintro ⟨t, htA, htP, hbt⟩
      exact ⟨ZFSet.pair ζ η, hPr, rfl, apply (apply book β) (ZFSet.pair ζ η),
        mem_ran.mpr ⟨_, hApp⟩, hApp, t, htA, htP, hbt⟩
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hkW => exists_congr fun r =>
      and_congr_right fun hrSucc => ?_
    have hResIff : (∃ q ∈ Pβ.P,
        (∀ z ∈ q, z ∈ r ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ r, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q) ∧
        ZFSet.pair (σ 0) q ∈ Pβ.le) ↔ ZFSet.pair (σ 0) (restrict r β) ∈ Pβ.le := by
      constructor
      · rintro ⟨q, _, h1, h2, hwq⟩
        have hqEq : q = restrict r β := by
          ext z; rw [mem_restrict]; constructor
          · intro hz; obtain ⟨hzr, γ, hγ, η, _, rfl⟩ := h1 z hz; exact ⟨hzr, γ, hγ, η, rfl⟩
          · rintro ⟨hzr, γ, hγ, η, rfl⟩
            exact h2 _ hzr ⟨γ, hγ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1 hzr)).2, rfl⟩
        exact hqEq ▸ hwq
      · intro hwr
        refine ⟨restrict r β, restrict_mem_fsDomain hSuccM hβM
          (fun _ h => ZFSet.mem_insert_of_mem _ h) hrSucc, fun z hz => ?_,
          fun z hzr ⟨γ, hγ, η, _, hE⟩ => mem_restrict.mpr ⟨hzr, γ, hγ, η, hE⟩, hwr⟩
        obtain ⟨hzr, γ, hγ, η, rfl⟩ := mem_restrict.mp hz
        exact ⟨hzr, γ, hγ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1 hzr)).2, rfl⟩
    constructor
    · rintro ⟨mk, _, rfl, hInU, hq, ζ, hζ1, h1, h2⟩
      exact ⟨hInU, hResIff.mp hq, ζ, hζ1, (hNMIff (σ 0) ζ ξ hζ1 hξ1).mp h1,
        fun η hη1 hβη => (hNMIff (σ 0) ζ η hζ1 hη1).mp (h2 η hη1 hβη)⟩
    · rintro ⟨hInU, hwr, ζ, hζ1, h1, h2⟩
      exact ⟨ZFSet.pair m k, ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩, rfl, hInU, hResIff.mpr hwr,
        ζ, hζ1, (hNMIff (σ 0) ζ ξ hζ1 hξ1).mpr h1,
        fun η hη1 hβη => (hNMIff (σ 0) ζ η hζ1 hη1).mpr (h2 η hη1 hβη)⟩) Pβ.P_mem

/-- Helper 2 for `exists_cond_succCovers_dense`: `D_ξ` is in `M` and dense in `P_β`. -/
private theorem fsRndSucc_Dξ_mem_and_dense (M : CTM.{u}) {book eBook β U m ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hU : fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
      (insert β β) U)
    (hmW : m ∈ ZFSet.omega.{u}) (hξ1 : ξ ∈ aleph1In M.carrier) :
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
    let Dξ := ZFSet.sep (fun w => ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
        ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ ZFSet.pair w (restrict r β) ∈ Pβ.le ∧
        ∃ ζ ∈ aleph1In M.carrier,
          FSNameMem Pβ.P Pβ.le (apply book β) w ζ ξ ∧
          (∀ η ∈ aleph1In M.carrier, ZFSet.pair β η ∈ r →
            FSNameMem Pβ.P Pβ.le (apply book β) w ζ η)) Pβ.P
    Dξ ∈ M.carrier ∧ Pβ.IsDense Dξ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  have hSuccM : insert β β ∈ M.carrier := hTrans aleph2In_mem (succ_mem_aleph2In hβ2)
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have heβM : apply eBook β ∈ M.carrier := apply_mem heBookM hβM
  have hGoodβ : FSStageGood M.carrier β Pβ.le (apply book β) :=
    fsRandomStage_implies_stageGood M hBookM hBookFunc hβ2
      ⟨hβ2, apply_mem_codomain hBookFunc hβ2, apply eBook β, heβM, (heBookSpec β hβ2).2.2⟩
  dsimp only
  refine ⟨fsRndSucc_Dξ_mem M hBookM hBookFunc heBookSpec hβ2 hUM hmW hξ1, ?_⟩
  · intro u huP
    obtain ⟨hpSucc, _⟩ := fsIter_succ_extend_le (book := book) hβ2 huP hξ1
    let p := insert (ZFSet.pair β ξ) u
    obtain ⟨k, hkW, r, hrSucc, hInU, q, hqSucc, hqp, hqr⟩ := hU.2.2 m hmW p hpSucc
    have hwP := restrict_mem_fsDomain hSuccM hβM (fun _ h => ZFSet.mem_insert_of_mem _ h) hqSucc
    have hResP : restrict p β = u := by
      obtain ⟨_, huSub, _, _⟩ := (mem_fsDomain hβM).mp huP
      ext z; rw [mem_restrict]; constructor
      · rintro ⟨hzp, a, haβ, b, rfl⟩
        rcases ZFSet.mem_insert_iff.mp hzp with hP | hU'
        · exfalso; obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hP; exact ZFSet.mem_irrefl β (haEq ▸ haβ)
        · exact hU'
      · intro hzu
        obtain ⟨a, haβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ⟨ZFSet.mem_insert_of_mem _ hzu, a, haβ, b, rfl⟩
    have hqp' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hqp
    have hqr' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hqr
    have hβp : β ∈ dom p := mem_dom.mpr ⟨ξ, ZFSet.mem_insert _ _⟩
    have hAppPβ : apply p β = ξ :=
      apply_eq_of_mem ((mem_fsDomain hSuccM).mp hpSucc).2.2.1 (ZFSet.mem_insert _ _)
    have hβq : β ∈ dom q := hqp'.2.2.1 hβp
    have hqFn := ((mem_fsDomain hSuccM).mp hqSucc).2.2.1
    have hζ1 : apply q β ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hqSucc).2.1
        (pair_apply_mem hqFn hβq))).2
    have hResMono : ∀ x ∈ fsDomain M.carrier (insert β β), ZFSet.pair q x ∈ le₂ →
        ZFSet.pair (restrict q β) (restrict x β) ∈ Pβ.le := by
      intro x hxSucc hqx
      have hqx' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hqx
      have hxFn := ((mem_fsDomain hSuccM).mp hxSucc).2.2.1
      change ZFSet.pair (restrict q β) (restrict x β) ∈ fsIterLe M.carrier book β
      rw [mem_fsIterLe_iff hβSub hβM]
      refine ⟨hwP, restrict_mem_fsDomain hSuccM hβM
        (fun _ h => ZFSet.mem_insert_of_mem _ h) hxSucc,
        fun γ hγ => ?_, fun γ hγ hGoodγ => ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hγ
        obtain ⟨hyx, _, hγβ, _, hP⟩ := mem_restrict.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        obtain ⟨y', hy'⟩ := mem_dom.mp (hqx'.2.2.1 (mem_dom.mpr ⟨y, hyx⟩))
        exact mem_dom.mpr ⟨y', mem_restrict.mpr ⟨hy', γ, hγβ, y', rfl⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hγ
        obtain ⟨hyx, _, hγβ, _, hP⟩ := mem_restrict.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        have hγx : γ ∈ dom x := mem_dom.mpr ⟨y, hyx⟩
        have hγq : γ ∈ dom q := hqx'.2.2.1 hγx
        have hResEq : restrict (restrict q β) γ = restrict q γ := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨hz, _⟩, c, hc, d, hE⟩ => ⟨hz, c, hc, d, hE⟩,
            fun ⟨hz, c, hc, d, hE⟩ => ⟨⟨hz, c, (isOrdinal_aleph2In.mem hβ2).isTransitive _ hγβ hc,
              d, hE⟩, c, hc, d, hE⟩⟩
        have hAppQ : apply (restrict q β) γ = apply q γ :=
          apply_eq_of_mem (isFunction_restrict hqFn)
            (mem_restrict.mpr ⟨pair_apply_mem hqFn hγq, γ, hγβ, apply q γ, rfl⟩)
        have hAppX : apply (restrict x β) γ = apply x γ :=
          apply_eq_of_mem (isFunction_restrict hxFn)
            (mem_restrict.mpr ⟨pair_apply_mem hxFn hγx, γ, hγβ, apply x γ, rfl⟩)
        rw [hResEq, hAppQ, hAppX]; exact hqx'.2.2.2 γ hγx hGoodγ
    refine ⟨restrict q β, ZFSet.mem_sep.mpr ⟨hwP, k, hkW, r, hrSucc, hInU,
      hResMono r hrSucc hqr, apply q β, hζ1, hAppPβ ▸ hqp'.2.2.2 β hβp hGoodβ,
      fun η _ hβη => ?_⟩, hResP ▸ hResMono p hpSucc hqp⟩
    have hβr : β ∈ dom r := mem_dom.mpr ⟨η, hβη⟩
    have hAppR : apply r β = η :=
      apply_eq_of_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβη
    exact hAppR ▸ hqr'.2.2.2 β hβr hGoodβ

/-- Subhelper: construct the `effMap : ω₁^M → 𝒫^{MK}(2^{<ω})` function in `MK`. -/
private theorem fsRndSucc_effMap {M MK : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel MK]
    {eβ β GSet : ZFSet.{u}}
    (hSubK : M ⊆ MK) (hβM : β ∈ M) (heβM : eβ ∈ M)
    (heβFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M β) eβ) (hGSetM : GSet ∈ MK) :
    ∃ effMap ∈ MK,
      ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn MK rndBinSeqs.{u}) effMap ∧
      ∀ ξ ∈ aleph1In M, apply effMap ξ = fsRndEffTree eβ GSet ξ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨effMap₀, heffMap₀M, heffMap₀Spec⟩ :=
    fsRndEffTree_map_mem_ext hSubK hβM heβM heβFunc hGSetM (hSubK h1M) (fun _ h => h)
  let PWB := TransitiveModel.powersetIn MK rndBinSeqs.{u}
  have hPWBM : PWB ∈ MK := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  let effMap := effMap₀ ∩ ZFSet.prod (aleph1In M) PWB
  have heffMapM : effMap ∈ MK :=
    TransitiveModel.inter_mem heffMap₀M (TransitiveModel.prod_mem (hSubK h1M) hPWBM)
  have heffMapSpec : ∀ ξ T, ZFSet.pair ξ T ∈ effMap ↔
      ξ ∈ aleph1In M ∧ T = fsRndEffTree eβ GSet ξ := fun ξ T => by
    simp only [effMap, ZFSet.mem_inter, ZFSet.pair_mem_prod, heffMap₀Spec]
    exact ⟨fun ⟨h, _⟩ => h, fun ⟨hξ, hEq⟩ => ⟨⟨hξ, hEq⟩, hξ,
      (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr
        ⟨hEq ▸ fsRndEffTree_mem_ext hSubK hβM heβFunc hξ hGSetM,
         hEq ▸ (fsRndEffTree_isPrunedTree _ _ _).1.1⟩⟩⟩
  have heffMapFunc : ZFSet.IsFunc (aleph1In M) PWB effMap :=
    ⟨fun _ hz => (ZFSet.mem_inter.mp hz).2, fun ξ hξ =>
      ⟨fsRndEffTree eβ GSet ξ, (heffMapSpec ξ _).mpr ⟨hξ, rfl⟩,
        fun T hT => ((heffMapSpec ξ T).mp hT).2⟩⟩
  exact ⟨effMap, heffMapM, heffMapFunc, fun ξ hξ =>
    apply_eq_of_mem (isFunction_of_isFunc heffMapFunc) ((heffMapSpec ξ _).mpr ⟨hξ, rfl⟩)⟩

/-- Density lemma for successor-stage covering: for any `U` predense at `insert β β`,
cylinder `s ∈ rndLevel n`, and `m ∈ ω`, the set of `w ∈ P_β` satisfying
`∃ K₀ ∈ ω, fsRndSuccCoversAt M le₂ eBook β U s m K₀ w` is dense in `P_β`! -/
private theorem exists_cond_succCovers_dense (M : CTM.{u}) {book eBook β U s m v : ZFSet.{u}}
    {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hU : fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
      (insert β β) U)
    (hs : s ∈ rndLevel (zfNat.{u} n)) (hmW : m ∈ ZFSet.omega.{u})
    (hv : v ∈ fsDomain M.carrier β) :
    ∃ w ∈ fsDomain M.carrier β,
      ZFSet.pair w v ∈ fsIterLe M.carrier book (aleph2In M.carrier) ∧
      ∃ K₀ ∈ ZFSet.omega.{u},
        fsRndSuccCoversAt M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
          eBook β U s m K₀ w := by
  classical
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  have hSucc2 : insert β β ∈ aleph2In M.carrier := succ_mem_aleph2In hβ2
  have hSuccM : insert β β ∈ M.carrier := hTrans aleph2In_mem hSucc2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have heβM : apply eBook β ∈ M.carrier := apply_mem heBookM hβM
  have heβFunc := (heBookSpec β hβ2).2.2.1
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn h1M
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  have h0Succ : (∅ : ZFSet.{u}) ∈ fsDomain M.carrier (insert β β) := empty_mem_fsDomain hSuccM
  obtain ⟨k₀, _, r₀, _, hu₀, _⟩ := hU.2.2 m hmW ∅ h0Succ
  obtain ⟨eU, heUM, heUFunc, heUSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hUM hW hu₀ hU.2.1
  obtain ⟨K, hK, hvK⟩ := exists_generic M Pβ hv
  let MK := (M.extend Pβ hK).carrier
  have : TransitiveModel MK := (M.extend Pβ hK).model
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pβ hK.one_mem
  let GSet := genericSet Pβ K
  have hGSetM : GSet ∈ MK := genericSet_mem_genericExtension Pβ hK.toIsFilter
  obtain ⟨effMap, heffMapM, heffMapFunc, heffMapApp⟩ :=
    fsRndSucc_effMap hSubK hβM heβM heβFunc hGSetM
  obtain ⟨Fseq, hFseqM, hFseqFunc, hFseqTree, hFseqAct, hFseqMem⟩ :=
    fsRndSucc_build_Fseq hSubK hβM hSuccM hUM heUM heUFunc hGSetM hmW
      heffMapM heffMapFunc heffMapApp
  have hFseqPred : ∀ Q ∈ MK, rndIsPrunedTree Q → 0 < fsRndMeas Q → Q ⊆ fsRndCylTree s →
      ∃ j : ℕ, 0 < fsRndMeas (Q ∩ apply Fseq (zfNat.{u} j)) := by
    intro Q hQMK hQPr hQPos _
    obtain ⟨ξ, hξ1, hξEq⟩ := (fsRandomStageWith_eval_spec M hBookM hBookFunc hβ2 heβM
      (heBookSpec β hβ2) K hK).2 Q hQMK hQPr hQPos
    obtain ⟨hDξM, hDξDense⟩ :=
      fsRndSucc_Dξ_mem_and_dense M hBookM hBookFunc heBookM heBookSpec hβ2 hUM hU hmW hξ1
    obtain ⟨w, hwK, hwD⟩ := hK.meets_dense _ hDξM hDξDense
    obtain ⟨hwP, k, hkW, r, hrSucc, hInU, hwr, ζ, hζ1, hNMξ, hNMr⟩ := ZFSet.mem_sep.mp hwD
    have hResRK : restrict r β ∈ K := hK.upward hwK
      (restrict_mem_fsDomain hSuccM hβM (fun _ h => ZFSet.mem_insert_of_mem _ h) hrSucc) hwr
    have hResRG : restrict r β ∈ GSet := (mem_genericSet hK.subset).mpr hResRK
    obtain ⟨jW, hjW, hjx⟩ := heUSurj _ hInU
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    have hFseqEq := hFseqAct j k hkW r hrSucc hjx hResRG
    have hEvalSpec := (fsRandomStageWith_eval_spec M hBookM hBookFunc hβ2 heβM
      (heBookSpec β hβ2) K hK).1
    have hSubQ : fsRndEffTree (apply eBook β) GSet ζ ⊆ Q := by
      rw [← hξEq, ← hEvalSpec ζ hζ1 ξ hξ1]
      exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hβIns (heBookSpec β hβ2).2.1
        hwP hζ1 hξ1).mp hNMξ K hK hwK
    have hSubR : fsRndEffTree (apply eBook β) GSet ζ ⊆ apply Fseq (zfNat j) := by
      rw [hFseqEq]
      by_cases hβr : β ∈ dom r
      · simp only [hβr, ↓reduceIte]
        have hξr1 : apply r β ∈ aleph1In M.carrier :=
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hrSucc).2.1
            (pair_apply_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβr))).2
        rw [← hEvalSpec ζ hζ1 (apply r β) hξr1]
        exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hβIns (heBookSpec β hβ2).2.1
          hwP hζ1 hξr1).mp
            (hNMr (apply r β) hξr1 (pair_apply_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβr))
            K hK hwK
      · simp only [hβr, ↓reduceIte, fsRndEffTree_empty]
        exact (fsRndEffTree_isPrunedTree _ _ _).1.1
    refine ⟨j, lt_of_lt_of_le (fsRndEffTree_posMeas (apply eBook β) GSet ζ)
      (fsRndMeas_mono fun t ht => ZFSet.mem_inter.mpr ⟨hSubQ ht, hSubR ht⟩)⟩
  obtain ⟨J₀, hJ₀⟩ := rnd_predense_exhaust_cyl hs hFseqM hFseqFunc hFseqTree hFseqPred
  let isActive : ℕ → Prop := fun j =>
    ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
      ZFSet.pair (zfNat.{u} j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU ∧ restrict r β ∈ GSet
  let Iact : Finset ℕ := (Finset.range J₀).filter isActive
  let entryOf : ℕ → ZFSet.{u} := fun j => apply eU (zfNat.{u} j)
  have hEntryInU : ∀ j ∈ Iact, entryOf j ∈ U := fun j _ =>
    apply_mem_codomain heUFunc (zfNat_mem_omega j)
  let F := ZFSet.sep (fun z => ∃ j ∈ Iact, z = entryOf j) U
  have hFFin : F ∈ finSubsetsIn M.carrier U :=
    finset_image_mem_finSubsetsIn hUM Iact entryOf hEntryInU (fun z => by
      simp only [F, ZFSet.mem_sep]
      exact ⟨fun ⟨_, j, hj, h⟩ => ⟨j, hj, h.symm⟩,
        fun ⟨j, hj, h⟩ => ⟨h ▸ hEntryInU j hj, j, hj, h.symm⟩⟩)
  let xiOf : ℕ → ZFSet.{u} := fun j =>
    if h : isActive j then
      let r := h.choose_spec.2.choose
      if β ∈ dom r then apply r β else ∅
    else ∅
  have hXiIn1 : ∀ j ∈ Iact, xiOf j ∈ aleph1In M.carrier := fun j hj => by
    have hAct : isActive j := (Finset.mem_filter.mp hj).2
    simp only [xiOf, hAct, ↓reduceDIte]
    split_ifs with hβr
    · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hAct.choose_spec.2.choose_spec.1).2.1
        (pair_apply_mem ((mem_fsDomain hSuccM).mp hAct.choose_spec.2.choose_spec.1).2.2.1 hβr))).2
    · exact omega_subset_aleph1In ZFSet.omega_zero
  let S := ZFSet.sep (fun ξ => ∃ j ∈ Iact, ξ = xiOf j) (aleph1In M.carrier)
  have hSFin : S ∈ finSubsetsIn M.carrier (aleph1In M.carrier) :=
    finset_image_mem_finSubsetsIn h1M Iact xiOf hXiIn1 (fun ξ => by
      simp only [S, ZFSet.mem_sep]
      exact ⟨fun ⟨_, j, hj, h⟩ => ⟨j, hj, h.symm⟩,
        fun ⟨j, hj, h⟩ => ⟨h ▸ hXiIn1 j hj, j, hj, h.symm⟩⟩)
  have hSubS : ZFSet.sep (fun t => ∃ jW ∈ zfNat.{u} J₀, t ∈ apply Fseq jW) rndBinSeqs.{u} ⊆
      ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u} := by
    intro t ht
    obtain ⟨htB, jW, hjW, htF⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega J₀) hjW)
    obtain ⟨k, hkW, r, hrSucc, hjx, hResG, htEff⟩ := hFseqMem j t htF
    have hAct : isActive j := ⟨k, hkW, r, hrSucc, hjx, hResG⟩
    have hjIact : j ∈ Iact := Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (zfNat_mem_iff.mp hjW), hAct⟩
    have hEqR : hAct.choose_spec.2.choose = r :=
      (ZFSet.pair_inj.mp ((isFunction_of_isFunc heUFunc).2 (zfNat j) _ _
        hAct.choose_spec.2.choose_spec.2.1 hjx)).2
    have hξEq : xiOf j = if β ∈ dom r then apply r β else ∅ := by
      simp only [xiOf, hAct, ↓reduceDIte, hEqR]
    exact ZFSet.mem_sep.mpr ⟨htB, xiOf j, ZFSet.mem_sep.mpr ⟨hXiIn1 j hjIact, j, hjIact, rfl⟩,
      hξEq.symm ▸ htEff⟩
  have hSMeasGe : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
      fsRndMeas (fsRndCylTree s ∩
        ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}) :=
    le_trans hJ₀.le (fsRndMeas_mono fun t ht =>
      ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp ht).1, hSubS (ZFSet.mem_inter.mp ht).2⟩)
  obtain ⟨hSM, hSSub, _⟩ := (mem_finSubsetsIn h1M).mp hSFin
  obtain ⟨w₁, hw₁K, hw₁Cov⟩ := exists_cond_fsRndUnionCovers M hBookM hBookFunc heBookM
    heFunsAll hβ2 hs hSM hSSub hK hSMeasGe
  have hFoldK : ∀ T : Finset ℕ, T ⊆ Iact →
      ∃ w ∈ K, ZFSet.pair w v ∈ Pβ.le ∧ ZFSet.pair w w₁ ∈ Pβ.le ∧
        ∀ j ∈ T, ∀ hAct : isActive j,
          ZFSet.pair w (restrict hAct.choose_spec.2.choose β) ∈ Pβ.le := by
    intro T; induction T using Finset.induction_on with
    | empty =>
      intro _; obtain ⟨w, hwK, hwv, hww₁⟩ := hK.directed hvK hw₁K
      exact ⟨w, hwK, hwv, hww₁, fun _ h => (Finset.notMem_empty _ h).elim⟩
    | @insert j T hj ih =>
      intro hSub
      obtain ⟨w', hw'K, hw'v, hw'w₁, hw'All⟩ := ih (fun x hx => hSub (Finset.mem_insert_of_mem hx))
      have hActj : isActive j := (Finset.mem_filter.mp (hSub (Finset.mem_insert_self j T))).2
      have hResK : restrict hActj.choose_spec.2.choose β ∈ K :=
        (mem_genericSet hK.subset).mp hActj.choose_spec.2.choose_spec.2.2
      obtain ⟨w, hwK, hww', hwr⟩ := hK.directed hw'K hResK
      refine ⟨w, hwK, Pβ.le_trans hww' hw'v, Pβ.le_trans hww' hw'w₁, fun x hx hActx => ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hxT
      · exact hwr
      · exact Pβ.le_trans hww' (hw'All x hxT hActx)
  obtain ⟨w, hwK, hwv, hww₁, hwAll⟩ := hFoldK Iact (fun _ h => h)
  have hwP := hK.subset hwK
  let kOf : ℕ → ℕ := fun j =>
    if h : isActive j then (mem_omega_iff.mp h.choose_spec.1).choose else 0
  let K₀ : ZFSet.{u} := zfNat.{u} (1 + Iact.sup kOf)
  refine ⟨w, hwP, (mem_fsIterLe_iff_aleph2 hβSub hβM hwP hv).mp hwv, K₀, zfNat_mem_omega _,
    F, hFFin, S, hSFin, fun ξ hξS => ?_, fun L hLW hDomS q hq hqw =>
      hw₁Cov L hLW hDomS q hq ((mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset hw₁K)).mp
        (Pβ.le_trans ((mem_fsIterLe_iff_aleph2 hβSub hβM hq hwP).mpr hqw) hww₁))⟩
  obtain ⟨_, j, hjIact, rfl⟩ := ZFSet.mem_sep.mp hξS
  have hAct : isActive j := (Finset.mem_filter.mp hjIact).2
  let k := hAct.choose
  let r := hAct.choose_spec.2.choose
  have hkW : k ∈ ZFSet.omega.{u} := hAct.choose_spec.1
  have hrSucc : r ∈ fsDomain M.carrier (insert β β) := hAct.choose_spec.2.choose_spec.1
  have hjx : ZFSet.pair (zfNat j) (ZFSet.pair (ZFSet.pair m k) r) ∈ eU :=
    hAct.choose_spec.2.choose_spec.2.1
  have hkK₀ : k ∈ K₀ := by
    have hkEq : k = zfNat.{u} (kOf j) := by
      simp only [kOf, hAct, ↓reduceDIte]; exact (mem_omega_iff.mp hkW).choose_spec
    rw [hkEq]; exact zfNat_mem_iff.mpr (by have := Finset.le_sup (f := kOf) hjIact; omega)
  have hInF : ZFSet.pair (ZFSet.pair m k) r ∈ F := by
    have hApp : entryOf j = ZFSet.pair (ZFSet.pair m k) r :=
      apply_eq_of_mem (isFunction_of_isFunc heUFunc) hjx
    exact ZFSet.mem_sep.mpr ⟨hApp ▸ hEntryInU j hjIact, j, hjIact, hApp.symm⟩
  have hwr2 : ZFSet.pair w (restrict r β) ∈ le₂ :=
    (mem_fsIterLe_iff_aleph2 hβSub hβM hwP
      (restrict_mem_fsDomain hSuccM hβM (fun _ h => ZFSet.mem_insert_of_mem _ h) hrSucc)).mp
        (hwAll j hjIact hAct)
  refine ⟨k, hkK₀, r, hrSucc, hInF, hwr2, ?_⟩
  simp only [xiOf, hAct, ↓reduceDIte]
  split_ifs with hβr
  · exact Or.inl (pair_apply_mem ((mem_fsDomain hSuccM).mp hrSucc).2.2.1 hβr)
  · exact Or.inr ⟨rfl, hβr⟩

/-- Helper: definability of the `ω`-recursion step predicate in `exists_succ_predenseName`. -/
private theorem definable3_fsRndSuccStep {le₂ eBook β U s : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heFunsAll : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α))
    (hβ2 : β ∈ aleph2In M) (hUM : U ∈ M) (hsM : s ∈ M) :
    Definable3 M (fun m _ Y =>
      m ∈ ZFSet.omega.{u} ∧
      IsCountableIn M Y ∧
      (∀ pr ∈ Y, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M β,
        pr = ZFSet.pair (ZFSet.pair m K₀) w ∧
        fsRndSuccCoversAt M le₂ eBook β U s m K₀ w) ∧
      (∀ p ∈ fsDomain M β, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M β,
        ZFSet.pair (ZFSet.pair m K₀) w ∈ Y ∧
        ∃ q ∈ fsDomain M β, ZFSet.pair q p ∈ le₂ ∧ ZFSet.pair q w ∈ le₂)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hβM : β ∈ M := hTrans aleph2In_mem hβ2
  have hPβM : fsDomain M β ∈ M := fsDomain_mem hβM
  have hCovFix : DefinablePred M (fun σ =>
      σ 0 ∈ ZFSet.omega.{u} → σ 1 ∈ ZFSet.omega.{u} →
        fsRndSuccCoversAt M le₂ eBook β U s (σ 0) (σ 1) (σ 2)) := by
    have hD :=
      (((definablePred_fsRndSuccCoversAt hle₂M heBookM heFunsAll).spec hβM).spec hUM).spec hsM
    exact hD.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ]; exact ⟨fun h => h hβ2, fun h _ => h⟩
  have hmWDef : DefinablePred M (fun σ => σ 0 ∈ ZFSet.omega.{u}) :=
    DefinablePred.mem_const hW 0
  have hCnt : DefinablePred M (fun σ => IsCountableIn M (σ 2)) :=
    ((Delta0Pred.isInjection hTrans hNe 3 0 1).toDefinable.spec hW |>.reindex
      (fun | 0 => 0 | _ => 3)).ex.of_iff fun σ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, IsCountableIn, HasInjectionIn]
  have hC2 : DefinablePred M (fun σ =>
      σ 0 ∈ ZFSet.omega.{u} →
      ∀ pr ∈ σ 2, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M β,
        pr = ZFSet.pair (ZFSet.pair (σ 0) K₀) w ∧
        fsRndSuccCoversAt M le₂ eBook β U s (σ 0) K₀ w) := by
    have hIsMK := (Delta0Pred.isPair hTrans hNe 4 2 0).toDefinable
    have hIsPr := (Delta0Pred.isPair hTrans hNe 0 1 3).toDefinable
    have hCovSh := hCovFix.reindex (fun | 0 => 4 | 1 => 2 | _ => 1)
    have hExMK := ((DefinablePred.mem_const hWW 0).and (hIsMK.and (hIsPr.and hCovSh))).ex
    have hExW := ((DefinablePred.mem_const hPβM 0).and hExMK).ex
    have hExK := ((DefinablePred.mem_const hW 0).and hExW).ex
    have hMemPr := (Delta0Pred.mem hNe 0 3).toDefinable
    exact (hmWDef.imp (hMemPr.imp hExK).all).of_iff fun σ hσM => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine imp_congr_right fun hm => ⟨fun h pr hpr => ?_, fun h pr _ hpr => ?_⟩
      · obtain ⟨K₀, _, hK₀, w, _, hw, mk, _, _, rfl, hEq, hCov⟩ := h pr (hTrans (hσM 2) hpr) hpr
        exact ⟨K₀, hK₀, w, hw, hEq, hCov hm hK₀⟩
      · obtain ⟨K₀, hK₀, w, hw, hEq, hCov⟩ := h pr hpr
        have hmkM := ZFSet.pair_mem_prod.mpr ⟨hm, hK₀⟩
        exact ⟨K₀, hTrans hW hK₀, hK₀, w, hTrans hPβM hw, hw, ZFSet.pair (σ 0) K₀,
          hTrans hWW hmkM, hmkM, rfl, hEq, fun _ _ => hCov⟩
  have hC3 : DefinablePred M (fun σ =>
      σ 0 ∈ ZFSet.omega.{u} →
      ∀ p ∈ fsDomain M β, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M β,
        ZFSet.pair (ZFSet.pair (σ 0) K₀) w ∈ σ 2 ∧
        ∃ q ∈ fsDomain M β, ZFSet.pair q p ∈ le₂ ∧ ZFSet.pair q w ∈ le₂) := by
    have hRaw : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∀ p ∈ τ 3, ∃ K₀ ∈ τ 4, ∃ w ∈ τ 3, ∃ mk ∈ τ 5, mk = ZFSet.pair (τ 0) K₀ ∧
          ZFSet.pair mk w ∈ τ 2 ∧ ∃ q ∈ τ 3, ZFSet.pair q p ∈ τ 6 ∧ ZFSet.pair q w ∈ τ 6) :=
      PureDelta0.ball 3 (PureDelta0.bex 5 (PureDelta0.bex 5 (PureDelta0.bex 8
        ((PureDelta0.isPair 4 2 0).and ((PureDelta0.pair_mem 0 1 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 2 11))))))))
    have hD3 := hRaw.toDefinable3 (M := M) [fsDomain M β, ZFSet.omega.{u},
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, le₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPβM
        · exact hW
        · exact hWW
        · exact hle₂M)
    exact (hmWDef.imp hD3).of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine imp_congr_right fun hm => forall_congr' fun p => imp_congr_right fun _ =>
        exists_congr fun K₀ => and_congr_right fun hK₀ => exists_congr fun w =>
        and_congr_right fun _ => ?_
      exact ⟨fun ⟨_, _, rfl, h1, h2⟩ => ⟨h1, h2⟩,
        fun ⟨h1, h2⟩ => ⟨ZFSet.pair (σ 0) K₀, ZFSet.pair_mem_prod.mpr ⟨hm, hK₀⟩, rfl, h1, h2⟩⟩
  exact (hmWDef.and (hCnt.and (hC2.and hC3))).of_iff fun σ _ =>
    ⟨fun ⟨h1, h2, h3, h4⟩ => ⟨h1, h2, h3 h1, h4 h1⟩,
      fun ⟨h1, h2, h3, h4⟩ => ⟨h1, h2, fun _ => h3, fun _ => h4⟩⟩

/-- Helper: pointwise step existence for a fixed `m ∈ ω` in `exists_succ_predenseName`. -/
private theorem fsRndSucc_step_exists (M : CTM.{u}) {book eBook β U s m : ZFSet.{u}} {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hU : fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
      (insert β β) U)
    (hsL : s ∈ rndLevel (zfNat.{u} n)) (hmW : m ∈ ZFSet.omega.{u}) :
    let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M.carrier β)
    ∃ Y ∈ TransitiveModel.powersetIn M.carrier Cont,
      IsCountableIn M.carrier Y ∧
      (∀ pr ∈ Y, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M.carrier β,
        pr = ZFSet.pair (ZFSet.pair m K₀) w ∧
        fsRndSuccCoversAt M.carrier le₂ eBook β U s m K₀ w) ∧
      (∀ p ∈ fsDomain M.carrier β, ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M.carrier β,
        ZFSet.pair (ZFSet.pair m K₀) w ∈ Y ∧
        ∃ q ∈ fsDomain M.carrier β, ZFSet.pair q p ∈ le₂ ∧ ZFSet.pair q w ∈ le₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have hsM : s ∈ M.carrier := hTrans rndBinSeqs_mem (mem_rndLevel_mem_binSeqs hsL)
  have hCCCβ : HasCCC M.carrier Pβ := fsIter_hasCCC M hBookM hBookFunc β hβIns
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn h1M
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) Pβ.P
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW Pβ.P_mem
  have hmM : m ∈ M.carrier := hTrans hW hmW
  have hCovM : DefinablePred M.carrier (fun σ =>
      σ 0 ∈ ZFSet.omega.{u} → fsRndSuccCoversAt M.carrier le₂ eBook β U s m (σ 0) (σ 1)) := by
    have hD :=
      ((((definablePred_fsRndSuccCoversAt hle₂M heBookM heFunsAll).spec hβM).spec hUM).spec
        hsM).spec hmM
    exact hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h hK => h hβ2 hmW hK, fun h _ _ hK => h hK⟩
  let Dm := ZFSet.sep (fun w => ∃ K₀ ∈ ZFSet.omega.{u},
    fsRndSuccCoversAt M.carrier le₂ eBook β U s m K₀ w) Pβ.P
  have hDmM : Dm ∈ M.carrier := by
    have hExK := ((DefinablePred.mem_const hW 0).and hCovM).ex
    exact TransitiveModel.sep_mem_of_definable (hExK.of_iff fun w _ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨K₀, _, hK₀, hC⟩ => ⟨K₀, hK₀, hC hK₀⟩,
        fun ⟨K₀, hK₀, hC⟩ => ⟨K₀, hTrans hW hK₀, hK₀, fun _ => hC⟩⟩) Pβ.P_mem
  obtain ⟨Am, hAmM, hAmSub, hAmAnti, hAmMax⟩ :=
    exists_maximal_antichain_in_subset Pβ hDmM ZFSet.sep_subset
  have hAmCnt : IsCountableIn M.carrier Am := hCCCβ Am hAmM hAmAnti
  let Y := ZFSet.sep (fun pr => ∃ K₀ ∈ ZFSet.omega.{u}, ∃ w ∈ Am,
      pr = ZFSet.pair (ZFSet.pair m K₀) w ∧
      fsRndSuccCoversAt M.carrier le₂ eBook β U s m K₀ w ∧
      ∀ K' ∈ K₀, ¬ fsRndSuccCoversAt M.carrier le₂ eBook β U s m K' w) Cont
  have hYM : Y ∈ M.carrier := by
    have hIsMK : DefinablePred M.carrier (fun σ => σ 0 = ZFSet.pair m (σ 2)) :=
      (((Delta0Pred.isPair hTrans hNe 0 3 1).toDefinable).spec hmM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hIsPr := (Delta0Pred.isPair hTrans hNe 0 1 3).toDefinable
    have hCov21 := hCovM.reindex (fun | 0 => 2 | _ => 1)
    have hMemK := (Delta0Pred.mem hNe 0 3).toDefinable
    have hCov02 := hCovM.reindex (fun | 0 => 0 | _ => 2)
    have hAllK' := (hMemK.imp hCov02.not).all
    have hExMK := ((DefinablePred.mem_const hWW 0).and
      (hIsMK.and (hIsPr.and (hCov21.and hAllK')))).ex
    have hExW := ((DefinablePred.mem_const hAmM 0).and hExMK).ex
    have hExK := ((DefinablePred.mem_const hW 0).and hExW).ex
    exact TransitiveModel.sep_mem_of_definable (hExK.of_iff fun pr _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨K₀, _, hK₀, w, _, hw, mk, _, _, rfl, hEq, hC, hMin⟩
        refine ⟨K₀, hK₀, w, hw, hEq, hC hK₀, fun K' hK' hC' => ?_⟩
        exact hMin K' (hTrans (hTrans hW hK₀) hK') hK' (fun _ => hC')
      · rintro ⟨K₀, hK₀, w, hw, hEq, hC, hMin⟩
        have hmk := ZFSet.pair_mem_prod.mpr ⟨hmW, hK₀⟩
        refine ⟨K₀, hTrans hW hK₀, hK₀, w, hTrans hAmM hw, hw, ZFSet.pair m K₀,
          hTrans hWW hmk, hmk, rfl, hEq, fun _ => hC, fun K' _ hK' hC' => ?_⟩
        exact hMin K' hK' (hC' (isOrdinal_omega.isTransitive _ hK₀ hK'))) hContM
  have hYCnt : IsCountableIn M.carrier Y := by
    let projW := ZFSet.sep (fun pr => ∃ y ∈ Y, ∃ w ∈ Am, pr = ZFSet.pair y w ∧
        ∃ K₀ ∈ ZFSet.omega.{u}, y = ZFSet.pair (ZFSet.pair m K₀) w) (ZFSet.prod Y Am)
    have hProjWM : projW ∈ M.carrier := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ y ∈ σ 1, ∃ w ∈ σ 2, σ 0 = ZFSet.pair y w ∧
            ∃ K₀ ∈ σ 3, ∃ mk ∈ σ 4, mk = ZFSet.pair (σ 5) K₀ ∧ y = ZFSet.pair mk w) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 9 1 0).and
            (PureDelta0.isPair 0 2 3))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [Y, Am, ZFSet.omega.{u},
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, m] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun pr _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun y => and_congr_right fun _ => exists_congr fun w =>
          and_congr_right fun _ => and_congr_right fun _ => exists_congr fun K₀ =>
          and_congr_right fun hK₀ => ?_
        exact ⟨fun ⟨_, _, rfl, h⟩ => h,
          fun h => ⟨ZFSet.pair m K₀, ZFSet.pair_mem_prod.mpr ⟨hmW, hK₀⟩, rfl, h⟩⟩)
        (TransitiveModel.prod_mem hYM hAmM)
    have hYInjAm : HasInjectionIn M.carrier Y Am := by
      refine ⟨projW, hProjWM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun y₁ _ y₂ _ w _ h1 h2 => ?_⟩
      · obtain ⟨_, K₀, hK₀, w, hw, rfl, _, _⟩ := ZFSet.mem_sep.mp hy
        refine ⟨w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hw⟩, _, hy, w, hw, rfl,
          K₀, hK₀, rfl⟩, fun w' hw' => ?_⟩
        obtain ⟨_, _, _, _, _, hP, _, _, hY⟩ := ZFSet.mem_sep.mp hw'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact (ZFSet.pair_inj.mp hY).2.symm
      · obtain ⟨_, y₁', hy₁, w₁', _, hP1, K₁, hK₁, hEqY1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, y₂', hy₂, w₂', _, hP2, K₂, hK₂, hEqY2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨hY1a, hW1a⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨hY2a, hW2a⟩ := ZFSet.pair_inj.mp hP2
        rw [← hY1a] at hy₁ hEqY1; rw [← hW1a] at hEqY1
        rw [← hY2a] at hy₂ hEqY2; rw [← hW2a] at hEqY2
        obtain ⟨_, _, _, _, _, hEq1, hC1, hMin1⟩ := ZFSet.mem_sep.mp hy₁
        obtain ⟨_, _, _, _, _, hEq2, hC2, hMin2⟩ := ZFSet.mem_sep.mp hy₂
        obtain ⟨hMK1, hW1b⟩ := ZFSet.pair_inj.mp (hEqY1.symm.trans hEq1)
        obtain ⟨hMK2, hW2b⟩ := ZFSet.pair_inj.mp (hEqY2.symm.trans hEq2)
        obtain ⟨_, hK1b⟩ := ZFSet.pair_inj.mp hMK1
        obtain ⟨_, hK2b⟩ := ZFSet.pair_inj.mp hMK2
        rw [← hK1b, ← hW1b] at hC1 hMin1; rw [← hK2b, ← hW2b] at hC2 hMin2
        have hKEq : K₁ = K₂ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hK₁)
            (isOrdinal_omega.mem hK₂) with h | h | h
          · exact (hMin2 K₁ h hC1).elim
          · exact h
          · exact (hMin1 K₂ h hC2).elim
        rw [hEqY1, hEqY2, hKEq]
    exact hasInjectionIn_trans hYM hAmM hW hYInjAm hAmCnt
  refine ⟨Y, (TransitiveModel.mem_powersetIn hContM).mpr ⟨hYM, ZFSet.sep_subset⟩,
    hYCnt, fun pr hpr => ?_, fun p hp => ?_⟩
  · obtain ⟨_, K₀, hK₀, w, hw, rfl, hC, _⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨K₀, hK₀, w, (ZFSet.mem_sep.mp (hAmSub hw)).1, rfl, hC⟩
  · obtain ⟨w₀, hw₀P, hw₀p2, K₀, hK₀, hC₀⟩ :=
      exists_cond_succCovers_dense M hBookM hBookFunc heBookM heBookSpec hβ2 hUM hU hsL hmW hp
    have hw₀Dm : w₀ ∈ Dm := ZFSet.mem_sep.mpr ⟨hw₀P, K₀, hK₀, hC₀⟩
    obtain ⟨w, hwAm, q, hqP, hqw₀, hqw⟩ := hAmMax w₀ hw₀Dm
    obtain ⟨hwP, K₁, hK₁, hC₁⟩ := ZFSet.mem_sep.mp (hAmSub hwAm)
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hK₁
    classical
    have hExNat : ∃ k : ℕ, fsRndSuccCoversAt M.carrier le₂ eBook β U s m (zfNat.{u} k) w :=
      ⟨k₁, hC₁⟩
    let kMin := Nat.find hExNat
    have hInY : ZFSet.pair (ZFSet.pair m (zfNat.{u} kMin)) w ∈ Y :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hmW, zfNat_mem_omega _⟩, hwP⟩, zfNat kMin, zfNat_mem_omega _, w, hwAm, rfl,
        Nat.find_spec hExNat, fun K' hK' => by
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega kMin) hK')
          exact Nat.find_min hExNat (zfNat_mem_iff.mp hK')⟩
    exact ⟨zfNat kMin, zfNat_mem_omega _, w, hwP, hInY, q, hqP,
      (mem_fsIterLe_iff_aleph2 hβSub hβM hqP hp).mp
        (Pβ.le_trans hqw₀ ((mem_fsIterLe_iff_aleph2 hβSub hβM hw₀P hp).mpr hw₀p2)),
      (mem_fsIterLe_iff_aleph2 hβSub hβM hqP hwP).mp hqw⟩

/-- Existence of a countable predense `P_β`-name `V ∈ M` satisfying `fsRndSuccCovers` for any
stage-`(β + 1)` predense name `U` and cylinder `s ∈ rndBinSeqs`. -/
theorem exists_succ_predenseName (M : CTM.{u}) {book eBook β U s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hU : fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
      (insert β β) U)
    (hsB : s ∈ rndBinSeqs.{u}) :
    ∃ V ∈ M.carrier,
      fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) β V ∧
      fsRndSuccCovers M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook β U s V := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have hsM : s ∈ M.carrier := hTrans rndBinSeqs_mem hsB
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn h1M
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hsL : s ∈ rndLevel (zfNat.{u} n) := (mem_rndLevel (zfNat_mem_omega n)).mpr hsF
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) Pβ.P
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW Pβ.P_mem
  have hPContM := TransitiveModel.powersetIn_mem hContM
  have h0Cont : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M.carrier Cont :=
    (TransitiveModel.mem_powersetIn hContM).mpr
      ⟨TransitiveModel.empty_mem M.carrier, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hStepDef := definable3_fsRndSuccStep hle₂M heBookM heFunsAll hβ2 hUM hsM
  obtain ⟨seq, hSeqFuns, hSeqStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega hPContM h0Cont
    hStepDef (fun m hmW _ _ _ _ =>
      let ⟨Y, hYP, h1, h2, h3⟩ :=
        fsRndSucc_step_exists M hBookM hBookFunc heBookM heBookSpec hβ2 hUM hU hsL hmW
      ⟨Y, hYP, hmW, h1, h2, h3⟩)
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPContM).mp hSeqFuns
  let V := ZFSet.sUnion (ran seq)
  have hVM : V ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hRanCnt : IsCountableIn M.carrier (ran seq) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW
      ⟨seq, hSeqM, ⟨fun z hz => by
        obtain ⟨n', hn', y, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn', mem_ran.mpr ⟨n', hz⟩⟩, hSeqFunc.2⟩,
       fun y hy => let ⟨n', hn'y⟩ := mem_ran.mp hy
        ⟨n', (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hn'y)).1, hn'y⟩⟩
  have hVCnt : IsCountableIn M.carrier V :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hSeqM) hRanCnt fun Y hY => by
      obtain ⟨m, hmY⟩ := mem_ran.mp hY
      have hmW := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hmY)).1
      have hEq : Y = apply seq m := (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hmY).symm
      exact hEq ▸ (hSeqStep m hmW).2.1
  refine ⟨V, hVM, ⟨fun pr hpr => ?_, hVCnt, fun m hmW p hp => ?_⟩, fun m hmW K₀ hK₀ w hw hInV => ?_⟩
  · obtain ⟨Y, hYR, hprY⟩ := ZFSet.mem_sUnion.mp hpr
    obtain ⟨m, hmY⟩ := mem_ran.mp hYR
    have hYP := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hmY)).2
    exact ((TransitiveModel.mem_powersetIn hContM).mp hYP).2 hprY
  · obtain ⟨K₀, hK₀, w, hw, hInY, q, hq, hqp, hqw⟩ := (hSeqStep m hmW).2.2.2 p hp
    have hPair := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ hmW)
    exact ⟨K₀, hK₀, w, hw, ZFSet.mem_sUnion.mpr ⟨apply seq m, mem_ran.mpr ⟨m, hPair⟩, hInY⟩,
      q, hq, hqp, hqw⟩
  · obtain ⟨Y, hYR, hInY⟩ := ZFSet.mem_sUnion.mp hInV
    obtain ⟨m', hm'Y⟩ := mem_ran.mp hYR
    have hm'W := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hm'Y)).1
    have hEqY : Y = apply seq m' := (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hm'Y).symm
    obtain ⟨K₀', _, w', _, hEq, hCov⟩ := (hSeqStep m' hm'W).2.2.1 _ (hEqY ▸ hInY)
    obtain ⟨hMK, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hMK
    exact hCov

end FSRandomBounding

end TopologyByExample.Forcing
