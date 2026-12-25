/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.Bookkeeping
public import TopologyByExample.Forcing.Boolean.Extension

/-!
# Directed systems of forcing posets and direct-limit embeddings

Slim `DirectSystem M δ` structure with internal graph functions (`P_fn`,
`le_fn`, `one_fn`, `emb_fn`), the direct-limit poset `DirectSystem.poset`,
compatibility reduction `compat_iff_at`, canonical `CompleteEmbedding`s
`stageEmbed`, coherent pulled-back generics `stageFilter` / `stage_generic` /
`stage_generic_mono`, and extension inclusion `stage_ext_sub`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta

/-- An internal directed system of forcing posets over a nonempty ordinal `δ` in `M`. -/
structure DirectSystem (M : CTM.{u}) (δ : ZFSet.{u}) where
  /-- `δ ∈ M.carrier`. -/
  δ_mem : δ ∈ M.carrier
  /-- `δ` is an ordinal. -/
  δ_ord : δ.IsOrdinal
  /-- `∅ ∈ δ`. -/
  zero_mem : (∅ : ZFSet.{u}) ∈ δ
  /-- Internal function `i ↦ (P i).P` on `δ`. -/
  P_fn : ZFSet.{u}
  /-- `P_fn ∈ M.carrier`. -/
  P_fn_mem : P_fn ∈ M.carrier
  /-- `P_fn` is a function graph. -/
  P_fn_func : IsFunction P_fn
  /-- `δ ⊆ dom P_fn`. -/
  P_fn_dom : δ ⊆ dom P_fn
  /-- Internal function `i ↦ (P i).le` on `δ`. -/
  le_fn : ZFSet.{u}
  /-- `le_fn ∈ M.carrier`. -/
  le_fn_mem : le_fn ∈ M.carrier
  /-- `le_fn` is a function graph. -/
  le_fn_func : IsFunction le_fn
  /-- `δ ⊆ dom le_fn`. -/
  le_fn_dom : δ ⊆ dom le_fn
  /-- Internal function `i ↦ (P i).one` on `δ`. -/
  one_fn : ZFSet.{u}
  /-- `one_fn ∈ M.carrier`. -/
  one_fn_mem : one_fn ∈ M.carrier
  /-- Internal function `(i, j) ↦ emb_ij.fn` for `i, j ∈ δ` with `i ⊆ j`. -/
  emb_fn : ZFSet.{u}
  /-- `emb_fn ∈ M.carrier`. -/
  emb_fn_mem : emb_fn ∈ M.carrier
  /-- `emb_fn` is a function graph. -/
  emb_fn_func : IsFunction emb_fn
  /-- The underlying `ForcingPoset` at each `i ∈ δ`. -/
  stage : ∀ i ∈ δ, ForcingPoset M.carrier
  /-- `P_fn` evaluates to `(stage i hi).P`. -/
  apply_P : ∀ i (hi : i ∈ δ), apply P_fn i = (stage i hi).P
  /-- `le_fn` evaluates to `(stage i hi).le`. -/
  apply_le : ∀ i (hi : i ∈ δ), apply le_fn i = (stage i hi).le
  /-- `one_fn` evaluates to `(stage i hi).one`. -/
  apply_one : ∀ i (hi : i ∈ δ), apply one_fn i = (stage i hi).one
  /-- Complete embedding from `stage i hi` into `stage j hj` whenever `i ⊆ j`. -/
  emb : ∀ i (hi : i ∈ δ) j (hj : j ∈ δ), i ⊆ j → CompleteEmbedding (stage i hi) (stage j hj)
  /-- `emb_fn` evaluates to `(emb i hi j hj hij).fn`. -/
  apply_emb : ∀ i (hi : i ∈ δ) j (hj : j ∈ δ) (hij : i ⊆ j),
    apply emb_fn (ZFSet.pair i j) = (emb i hi j hj hij).fn
  /-- `emb_fn` is defined on all ordered pairs `(i, j)` with `i ⊆ j`. -/
  emb_dom : ∀ i, i ∈ δ → ∀ j, j ∈ δ → i ⊆ j → ZFSet.pair i j ∈ dom emb_fn
  /-- Identity embedding at `i = j` fixes every condition. -/
  emb_refl : ∀ i (hi : i ∈ δ) p, p ∈ (stage i hi).P →
    apply (emb i hi i hi (fun _ h ↦ h)).fn p = p
  /-- Commutativity of transition embeddings on `i ⊆ j ⊆ k`. -/
  emb_trans : ∀ i (hi : i ∈ δ) j (hj : j ∈ δ) k (hk : k ∈ δ)
    (hij : i ⊆ j) (hjk : j ⊆ k) p, p ∈ (stage i hi).P →
    apply (emb j hj k hk hjk).fn (apply (emb i hi j hj hij).fn p) =
      apply (emb i hi k hk (fun _ h ↦ hjk (hij h))).fn p

attribute [nolint defsWithUnderscore]
  DirectSystem.P_fn DirectSystem.le_fn DirectSystem.one_fn DirectSystem.emb_fn

namespace DirectSystem

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ : ZFSet.{u}} (S : DirectSystem M δ)
include S

/-- Any two ordinals in `δ` have a common upper bound in `δ`. -/
theorem ord_max {i j : ZFSet.{u}} (hi : i ∈ δ) (hj : j ∈ δ) : ∃ k ∈ δ, i ⊆ k ∧ j ⊆ k := by
  rcases (S.δ_ord.mem hi).mem_or_subset (S.δ_ord.mem hj) with h | h
  · exact ⟨j, hj, (S.δ_ord.mem hj).isTransitive i h, fun _ hx ↦ hx⟩
  · exact ⟨i, hi, fun _ hx ↦ hx, h⟩

/-- Ambient union bounding all stage carriers. -/
def pool : ZFSet.{u} := ZFSet.sUnion (ran S.P_fn)

/-- Carrier of the direct-limit poset: pairs `(i, p)` with `i ∈ δ`, `p ∈ (stage i hi).P`. -/
def carrier : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, z = ZFSet.pair i p)
    (ZFSet.prod δ S.pool)

/-- `S.carrier ∈ M.carrier`. -/
theorem carrier_mem : S.carrier ∈ M.carrier := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ i ∈ ρ 1, ∃ p ∈ apply (ρ 2) i, ρ 0 = ZFSet.pair i p := by uform_auto
  exact sep_mem_of_definable
    (def1_spec3 (Q := fun _ _ z d f ↦ ∃ i ∈ d, ∃ p ∈ apply f i, z = ZFSet.pair i p)
      hu S.δ_mem S.P_fn_mem)
    (prod_mem S.δ_mem (sUnion_mem (ran_mem S.P_fn_mem)))

/-- Membership in `S.carrier`. -/
theorem mem_carrier {z : ZFSet.{u}} :
    z ∈ S.carrier ↔ ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P, z = ZFSet.pair i p := by
  rw [carrier, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, i, hi, p, hp, rfl⟩; rw [S.apply_P i hi] at hp; exact ⟨i, hi, p, hp, rfl⟩
  · rintro ⟨i, hi, p, hp, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P,
      mem_ran.mpr ⟨i, by rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩,
      hp⟩⟩, i, hi, p, by rwa [S.apply_P i hi], rfl⟩

/-- Direct-limit ordering relation on `S.carrier`. -/
def leRel (a b : ZFSet.{u}) : Prop :=
  ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P,
  ∃ j, ∃ hj : j ∈ δ, ∃ q ∈ (S.stage j hj).P,
    a = ZFSet.pair i p ∧ b = ZFSet.pair j q ∧
    ∃ k, ∃ hk : k ∈ δ, ∃ hik : i ⊆ k, ∃ hjk : j ⊆ k,
      (S.stage k hk).Le (apply (S.emb i hi k hk hik).fn p) (apply (S.emb j hj k hk hjk).fn q)

/-- `S.leRel` is definable in `M.carrier`. -/
theorem def_leRel : Definable2 M.carrier S.leRel := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ i ∈ ρ 2, ∃ p ∈ apply (ρ 3) i, ∃ j ∈ ρ 2, ∃ q ∈ apply (ρ 3) j,
        ρ 0 = ZFSet.pair i p ∧ ρ 1 = ZFSet.pair j q ∧
        ∃ k ∈ ρ 2, i ⊆ k ∧ j ⊆ k ∧
          ZFSet.pair (apply (apply (ρ 5) (ZFSet.pair i k)) p)
            (apply (apply (ρ 5) (ZFSet.pair j k)) q) ∈ apply (ρ 4) k := by uform_auto
  refine (((((uniform_toDefinablePred hu M.carrier).reindex
      fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0).spec S.emb_fn_mem).spec
      S.le_fn_mem).spec S.P_fn_mem |>.spec S.δ_mem).of_iff fun _ _ ↦ by
    simp only [Function.comp_def, envCons_zero, envCons_succ, leRel]
    constructor
    · rintro ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
      rw [S.apply_P i hi] at hp; rw [S.apply_P j hj] at hq
      rw [S.apply_emb i hi k hk hik, S.apply_emb j hj k hk hjk, S.apply_le k hk] at hle
      exact ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
    · rintro ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
      exact ⟨i, hi, p, by rwa [S.apply_P i hi], j, hj, q, by rwa [S.apply_P j hj],
        ha, hb, k, hk, hik, hjk,
        by rwa [S.apply_emb i hi k hk hik, S.apply_emb j hj k hk hjk, S.apply_le k hk]⟩

/-- The direct-limit forcing poset. -/
def poset : ForcingPoset M.carrier where
  P := S.carrier
  le := ZFSet.pairSep S.leRel S.carrier S.carrier
  one := ZFSet.pair ∅ (S.stage ∅ S.zero_mem).one
  P_mem := S.carrier_mem
  le_mem := pairSep_mem S.def_leRel S.carrier_mem S.carrier_mem
  one_mem := pair_mem (empty_mem M.carrier) (S.stage ∅ S.zero_mem).one_mem
  one_mem_P := S.mem_carrier.mpr ⟨∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl⟩
  le_subset := fun _ h ↦ by
    obtain ⟨_, ha, _, hb, he, -⟩ := ZFSet.mem_pairSep.mp h
    exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    exact ZFSet.mem_pairSep.mpr ⟨_, ha, _, ha, rfl, i, hi, p, hp, i, hi, p, hp, rfl, rfl,
      i, hi, fun _ h ↦ h, fun _ h ↦ h,
      (S.stage i hi).le_refl _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)⟩
  le_trans := fun _ _ _ hab hbc ↦ by
    obtain ⟨_, ha, _, -, he1, i, hi, p, hp, j, hj, q, hq, rfl, rfl, k₁, hk₁, hik₁, hjk₁, hl1⟩ :=
      ZFSet.mem_pairSep.mp hab
    obtain ⟨_, -, _, hc, he2, _, _, _, _, l, hl, s, hs, hej, rfl, k₂, hk₂, hjk₂, hlk₂, hl2⟩ :=
      ZFSet.mem_pairSep.mp hbc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hej
    obtain ⟨w, hw, hk₁w, hk₂w⟩ := S.ord_max hk₁ hk₂
    have h1 := (S.emb k₁ hk₁ w hw hk₁w).mono _ ((S.emb i hi k₁ hk₁ hik₁).apply_mem_P hp)
      _ ((S.emb j hj k₁ hk₁ hjk₁).apply_mem_P hq) hl1
    have h2 := (S.emb k₂ hk₂ w hw hk₂w).mono _ ((S.emb j hj k₂ hk₂ hjk₂).apply_mem_P hq)
      _ ((S.emb l hl k₂ hk₂ hlk₂).apply_mem_P hs) hl2
    rw [S.emb_trans i hi k₁ hk₁ w hw hik₁ hk₁w p hp,
      S.emb_trans j hj k₁ hk₁ w hw hjk₁ hk₁w q hq] at h1
    rw [S.emb_trans j hj k₂ hk₂ w hw hjk₂ hk₂w q hq,
      S.emb_trans l hl k₂ hk₂ w hw hlk₂ hk₂w s hs] at h2
    exact ZFSet.mem_pairSep.mpr ⟨_, ha, _, hc, rfl, i, hi, p, hp, l, hl, s, hs, rfl, rfl,
      w, hw, fun _ x ↦ hk₁w (hik₁ x), fun _ x ↦ hk₂w (hlk₂ x), h1.trans h2⟩
  le_one := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
    exact ZFSet.mem_pairSep.mpr ⟨_, ha, _, S.mem_carrier.mpr
        ⟨∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl⟩, rfl,
      i, hi, p, hp, ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl, rfl,
      i, hi, fun _ h ↦ h, h0i, by
        rw [(S.emb ∅ S.zero_mem i hi h0i).map_one]
        exact (S.stage i hi).le_one _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)⟩

/-- `S.poset.Le a b` matches `S.leRel a b`. -/
theorem poset_le {a b : ZFSet.{u}} :
    S.poset.Le a b ↔ a ∈ S.carrier ∧ b ∈ S.carrier ∧ S.leRel a b := by
  change ZFSet.pair a b ∈ ZFSet.pairSep S.leRel S.carrier S.carrier ↔ _
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, ha, _, hb, he, hr⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨ha, hb, hr⟩,
    fun ⟨ha, hb, hr⟩ ↦ ⟨a, ha, b, hb, rfl, hr⟩⟩

/-- Compatibility in `S.poset` reduces to compatibility at any common upper bound `k ∈ δ`. -/
theorem compat_iff_at {i j k p q : ZFSet.{u}}
    (hi : i ∈ δ) (hp : p ∈ (S.stage i hi).P) (hj : j ∈ δ) (hq : q ∈ (S.stage j hj).P)
    (hk : k ∈ δ) (hik : i ⊆ k) (hjk : j ⊆ k) :
    S.poset.Compat (ZFSet.pair i p) (ZFSet.pair j q) ↔
      (S.stage k hk).Compat
        (apply (S.emb i hi k hk hik).fn p) (apply (S.emb j hj k hk hjk).fn q) := by
  constructor
  · rintro ⟨c, hc, hci, hcj⟩
    obtain ⟨m, hm, r, hr, rfl⟩ := S.mem_carrier.mp hc
    obtain ⟨_, _, _, _, _, _, _, _, _, _, he1, he2, w₁, hw₁, hmw₁, hiw₁, hl1⟩ := S.poset_le.mp hci
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨_, _, _, _, _, _, _, _, _, _, he3, he4, w₂, hw₂, hmw₂, hjw₂, hl2⟩ := S.poset_le.mp hcj
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he3; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he4
    obtain ⟨w₀, hw₀, hw₁₀, hw₂₀⟩ := S.ord_max hw₁ hw₂
    obtain ⟨w, hw, hkw, hw₀w⟩ := S.ord_max hk hw₀
    have hw₁w : w₁ ⊆ w := fun _ x ↦ hw₀w (hw₁₀ x)
    have hw₂w : w₂ ⊆ w := fun _ x ↦ hw₀w (hw₂₀ x)
    have h1 := (S.emb w₁ hw₁ w hw hw₁w).mono _ ((S.emb m hm w₁ hw₁ hmw₁).apply_mem_P hr)
      _ ((S.emb i hi w₁ hw₁ hiw₁).apply_mem_P hp) hl1
    have h2 := (S.emb w₂ hw₂ w hw hw₂w).mono _ ((S.emb m hm w₂ hw₂ hmw₂).apply_mem_P hr)
      _ ((S.emb j hj w₂ hw₂ hjw₂).apply_mem_P hq) hl2
    rw [S.emb_trans m hm w₁ hw₁ w hw hmw₁ hw₁w r hr, S.emb_trans i hi w₁ hw₁ w hw hiw₁ hw₁w p hp,
      ← S.emb_trans i hi k hk w hw hik hkw p hp] at h1
    rw [S.emb_trans m hm w₂ hw₂ w hw hmw₂ hw₂w r hr, S.emb_trans j hj w₂ hw₂ w hw hjw₂ hw₂w q hq,
      ← S.emb_trans j hj k hk w hw hjk hkw q hq] at h2
    exact (S.emb k hk w hw hkw).compat_of_apply ((S.emb i hi k hk hik).apply_mem_P hp)
      ((S.emb j hj k hk hjk).apply_mem_P hq)
      ⟨_, (S.emb m hm w hw (fun _ x ↦ hw₁w (hmw₁ x))).apply_mem_P hr, h1, h2⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    have hcm := S.mem_carrier.mpr ⟨k, hk, r, hr, rfl⟩
    exact ⟨ZFSet.pair k r, hcm,
      S.poset_le.mpr ⟨hcm, S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, k, hk, r, hr, i, hi, p, hp,
        rfl, rfl, k, hk, fun _ h ↦ h, hik, by rwa [S.emb_refl k hk r hr]⟩,
      S.poset_le.mpr ⟨hcm, S.mem_carrier.mpr ⟨j, hj, q, hq, rfl⟩, k, hk, r, hr, j, hj, q, hq,
        rfl, rfl, k, hk, fun _ h ↦ h, hjk, by rwa [S.emb_refl k hk r hr]⟩⟩

/-- Canonical complete embedding of `stage i hi` into `S.poset`. -/
def stageEmbed (i : ZFSet.{u}) (hi : i ∈ δ) : CompleteEmbedding (S.stage i hi) S.poset := by
  let P := S.stage i hi
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      (ρ 0 = ρ 2 ∧ ρ 1 = ρ 3) ∨ (ρ 0 ≠ ρ 2 ∧ ρ 1 = ZFSet.pair (ρ 4) (ρ 0)) := by uform_auto
  let fn := ZFSet.pairSep
    (fun p z ↦ (p = P.one ∧ z = S.poset.one) ∨ (p ≠ P.one ∧ z = ZFSet.pair i p))
    P.P S.carrier
  have hfn_mem : fn ∈ M.carrier := pairSep_mem
    (((((uniform_toDefinablePred hu M.carrier).reindex
      fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 1 | _ => 0).spec
      (TransitiveModel.trans S.δ_mem hi)).spec S.poset.one_mem).spec P.one_mem |>.of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ])
    P.P_mem S.carrier_mem
  have hfn_func : ZFSet.IsFunc P.P S.carrier fn := ⟨fun _ h ↦ by
      obtain ⟨_, ha, _, hb, he, -⟩ := ZFSet.mem_pairSep.mp h
      exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun p hp ↦ by
    by_cases h1 : p = P.one
    · exact ⟨S.poset.one, ZFSet.mem_pairSep.mpr ⟨p, hp, S.poset.one, S.poset.one_mem_P, rfl,
        .inl ⟨h1, rfl⟩⟩, fun _ hz ↦ by
          obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h.elim And.right fun hc ↦ (hc.1 h1).elim⟩
    · exact ⟨ZFSet.pair i p, ZFSet.mem_pairSep.mpr ⟨p, hp, ZFSet.pair i p,
        S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, rfl, .inr ⟨h1, rfl⟩⟩, fun _ hz ↦ by
          obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h.elim (fun hc ↦ (h1 hc.1).elim) And.right⟩⟩
  have hle_pair {p} (hp : p ∈ P.P) :
      S.poset.Le (apply fn p) (ZFSet.pair i p) ∧ S.poset.Le (ZFSet.pair i p) (apply fn p) := by
    have hg := pair_apply_mem (isFunction_of_isFunc hfn_func)
      ((dom_eq_of_isFunc hfn_func).symm ▸ hp)
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hg
    obtain ⟨rfl, hz⟩ := ZFSet.pair_inj.mp he
    rcases h with ⟨rfl, h1⟩ | ⟨_, h1⟩
    · rw [hz, h1]
      have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
      exact ⟨S.poset_le.mpr ⟨S.poset.one_mem_P, S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
          ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, i, hi, P.one, P.one_mem_P, rfl, rfl,
          i, hi, h0i, fun _ h ↦ h, by
            rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
            exact P.le_refl P.one P.one_mem_P⟩,
        S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
    · rw [hz, h1]
      exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
        S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩
  exact
    { fn := fn
      fn_mem := hfn_mem
      isFunc := hfn_func
      map_one := apply_eq_of_mem (isFunction_of_isFunc hfn_func)
        (ZFSet.mem_pairSep.mpr ⟨P.one, P.one_mem_P, S.poset.one, S.poset.one_mem_P, rfl,
          .inl ⟨rfl, rfl⟩⟩)
      mono := fun p hp q hq hpq ↦ ((hle_pair hp).1.trans (S.poset_le.mpr
        ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, S.mem_carrier.mpr ⟨i, hi, q, hq, rfl⟩,
          i, hi, p, hp, i, hi, q, hq, rfl, rfl, i, hi, fun _ h ↦ h, fun _ h ↦ h, by
            rwa [S.emb_refl i hi p hp, S.emb_refl i hi q hq]⟩)).trans (hle_pair hq).2
      incompat := fun p hp q hq hinc ⟨c, hc, hcp, hcq⟩ ↦ by
        have := (S.compat_iff_at hi hp hi hq hi (fun _ h ↦ h) (fun _ h ↦ h)).mp
          ⟨c, hc, hcp.trans (hle_pair hp).1, hcq.trans (hle_pair hq).1⟩
        rw [S.emb_refl i hi p hp, S.emb_refl i hi q hq] at this; exact hinc this
      reduction := fun r hr ↦ by
        obtain ⟨j, hj, q, hq, rfl⟩ := S.mem_carrier.mp hr
        obtain ⟨k, hk, hik, hjk⟩ := S.ord_max hi hj
        obtain ⟨p, hp, hred⟩ :=
          (S.emb i hi k hk hik).reduction _ ((S.emb j hj k hk hjk).apply_mem_P hq)
        exact ⟨p, hp, fun p' hp' hp'p ↦
          let ⟨c, hc', h1, h2⟩ := (S.compat_iff_at hi hp' hj hq hk hik hjk).mpr (hred p' hp' hp'p)
          ⟨c, hc', h1.trans (hle_pair hp').2, h2⟩⟩ }

/-- Pulled-back filter at stage `i ∈ δ`. -/
def stageFilter (i : ZFSet.{u}) (hi : i ∈ δ) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (S.stageEmbed i hi).preimage G

/-- Pulled-back filter at stage `i ∈ δ` is generic for `S.stage i hi`. -/
theorem stage_generic (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    IsGeneric (S.stage i hi) (S.stageFilter i hi G) :=
  (S.stageEmbed i hi).preimage_isGeneric hG

/-- Membership in `stageFilter i hi G` equals membership of `ZFSet.pair i p` in `G`. -/
theorem mem_stageFilter_iff (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G)
    {p : ZFSet.{u}} (hp : p ∈ (S.stage i hi).P) :
    p ∈ S.stageFilter i hi G ↔ ZFSet.pair i p ∈ G := by
  let P := S.stage i hi
  have hle : S.poset.Le (apply (S.stageEmbed i hi).fn p) (ZFSet.pair i p) ∧
      S.poset.Le (ZFSet.pair i p) (apply (S.stageEmbed i hi).fn p) := by
    by_cases h1 : p = P.one
    · subst h1; rw [(S.stageEmbed i hi).map_one]
      have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
      exact ⟨S.poset_le.mpr ⟨S.poset.one_mem_P, S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
          ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, i, hi, P.one, P.one_mem_P, rfl, rfl,
          i, hi, h0i, fun _ h ↦ h, by
            rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
            exact P.le_refl P.one P.one_mem_P⟩,
        S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
    · have hg := (S.stageEmbed i hi).graph_pair hp
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hg
      obtain ⟨rfl, hz⟩ := ZFSet.pair_inj.mp he
      have hne : apply (S.stageEmbed i hi).fn p = ZFSet.pair i p :=
        hz.trans (h.elim (fun hc ↦ (h1 hc.1).elim) And.right)
      rw [hne]; exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
        S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩
  exact ⟨fun ⟨_, hpG⟩ ↦ hG.upward hpG (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) hle.1,
    fun hpG ↦ ⟨hp, hG.upward hpG ((S.stageEmbed i hi).apply_mem_P hp) hle.2⟩⟩

/-- Pulled-back generics are coherent along transition embeddings `i ⊆ j`. -/
theorem stage_generic_mono (i : ZFSet.{u}) (hi : i ∈ δ) (j : ZFSet.{u}) (hj : j ∈ δ)
    (hij : i ⊆ j) (hG : IsGeneric S.poset G) :
    (S.emb i hi j hj hij).preimage (S.stageFilter j hj G) = S.stageFilter i hi G := by
  ext p; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hp, hm⟩
    rw [S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)] at hm
    exact (S.mem_stageFilter_iff i hi hG hp).mpr (hG.upward hm
      (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) (S.poset_le.mpr
        ⟨S.mem_carrier.mpr ⟨j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
         S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
         j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, i, hi, p, hp, rfl, rfl,
         j, hj, fun _ h ↦ h, hij, by
           rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
           exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)⟩))
  · intro hm; have hp : p ∈ (S.stage i hi).P := hm.1
    rw [S.mem_stageFilter_iff i hi hG hp] at hm
    exact ⟨hp, (S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)).mpr
      (hG.upward hm (S.mem_carrier.mpr ⟨j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩)
        (S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
          S.mem_carrier.mpr ⟨j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
          i, hi, p, hp, j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl, rfl,
          j, hj, hij, fun _ h ↦ h, by
            rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
            exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)⟩))⟩

/-- Every stage generic extension sits inside the direct-limit extension. -/
theorem stage_ext_sub (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier ⊆
      (M.extend S.poset hG).carrier :=
  (S.stageEmbed i hi).genericExtension_subset G

end DirectSystem

end TopologyByExample.Forcing.Boolean.Reading
