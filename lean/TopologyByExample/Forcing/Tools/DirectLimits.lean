/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.WideBookkeeping
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.SuslinNSVModel
public import TopologyByExample.Forcing.Universe.Properties

/-!
# Direct limits of coherent forcing towers and `ω₂` closure

Provides a self-contained, zero-`Capture*`-dependency API for directed systems
of forcing posets over a nonempty ordinal `δ ∈ M.carrier`:

1. `DirectSystem M δ`: internal graph family (`P_fn`, `le_fn`, `one_fn`,
   `emb_fn`) with commuting complete embeddings `emb i j : stage i → stage j`.
2. `DirectSystem.poset` and `DirectSystem.stageEmbed`: direct-limit poset on
   pairs `(i, p)` with canonical complete embeddings from every stage.
3. `DirectSystem.ccc_of_omega2` and `DirectSystem.aleph1_of_omega2`: at
   `δ = aleph2In M.carrier`, ccc stages yield a ccc direct limit preserving `ω₁`.
4. `DirectSystem.stageFilter`, `stage_generic`, `stage_generic_mono`,
   `stage_ext_sub`: pulled-back coherent generics inside `M[G]`.
5. `DirectSystem.subset_at_stage` and `omega_fun_at_stage`: every subset of an
   `ℵ₁`-sized ground set (in particular every `f : ω → ω`) in `M[G]` already
   belongs to an earlier stage `M[G_γ]`.
6. `DirectSystem.localizes_of_omega2`, `sections_of_omega2`,
   `appears_family_omega2`, `not_bounding_omega2`, `not_splitting_omega2`, and
   `qset_omega2`: general transfer and endpoint theorems at `δ = ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- An internal directed system of forcing posets over a nonempty ordinal `δ`
in `M.carrier`, with commuting complete embeddings for `i ⊆ j`. -/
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
  emb : ∀ i (hi : i ∈ δ) j (hj : j ∈ δ), i ⊆ j →
    CompleteEmbedding (stage i hi) (stage j hj)
  /-- `emb_fn` evaluates to `(emb i hi j hj hij).fn`. -/
  apply_emb : ∀ i (hi : i ∈ δ) j (hj : j ∈ δ) (hij : i ⊆ j),
    apply emb_fn (ZFSet.pair i j) = (emb i hi j hj hij).fn
  /-- `emb_fn` is defined on all ordered pairs `(i, j)` with `i ⊆ j`. -/
  emb_dom : ∀ i, i ∈ δ → ∀ j, j ∈ δ → i ⊆ j →
    ZFSet.pair i j ∈ dom emb_fn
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

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ T A : ZFSet.{u}}
variable (S : DirectSystem M δ)
include S

/-- Any two ordinals in `δ` have a common upper bound in `δ`. -/
theorem ord_max {i j : ZFSet.{u}} (hi : i ∈ δ) (hj : j ∈ δ) :
    ∃ k ∈ δ, i ⊆ k ∧ j ⊆ k := by
  have hio := S.δ_ord.mem hi
  have hjo := S.δ_ord.mem hj
  rcases hio.mem_or_subset hjo with h | h
  · exact ⟨j, hj, hjo.isTransitive i h, fun _ hx ↦ hx⟩
  · exact ⟨i, hi, fun _ hx ↦ hx, h⟩

/-- Ambient union bounding all stage carriers. -/
def pool : ZFSet.{u} := ZFSet.sUnion (ran S.P_fn)

/-- Carrier of the direct-limit forcing poset: pairs `(i, p)` with `i ∈ δ`,
`p ∈ (stage i hi).P`. -/
def carrier : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, z = ZFSet.pair i p)
    (ZFSet.prod δ S.pool)

/-- `carrier` belongs to `M.carrier`. -/
theorem carrier_mem : S.carrier ∈ M.carrier := by
  have hδ := S.δ_mem
  have hP := S.P_fn_mem
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem hP)
  exact sep_mem_of_definable (by zfdef_auto) (prod_mem hδ hpool)

/-- Membership in `carrier`. -/
theorem mem_carrier {z : ZFSet.{u}} :
    z ∈ S.carrier ↔ ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P, z = ZFSet.pair i p := by
  rw [carrier, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, i, hi, p, hp, rfl⟩
    rw [S.apply_P i hi] at hp
    exact ⟨i, hi, p, hp, rfl⟩
  · rintro ⟨i, hi, p, hp, rfl⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ?_⟩, i, hi, p, by rwa [S.apply_P i hi], rfl⟩
    refine ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P, ?_, hp⟩
    refine mem_ran.mpr ⟨i, ?_⟩
    rw [← S.apply_P i hi]
    exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)

/-- Direct-limit ordering relation on `S.carrier`. -/
def leRel (a b : ZFSet.{u}) : Prop :=
  ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P,
  ∃ j, ∃ hj : j ∈ δ, ∃ q ∈ (S.stage j hj).P,
    a = ZFSet.pair i p ∧ b = ZFSet.pair j q ∧
    ∃ k, ∃ hk : k ∈ δ, ∃ hik : i ⊆ k, ∃ hjk : j ⊆ k,
      (S.stage k hk).Le
        (apply (S.emb i hi k hk hik).fn p)
        (apply (S.emb j hj k hk hjk).fn q)

/-- The direct-limit ordering is definable in `M.carrier`. -/
theorem def_leRel : Definable2 M.carrier S.leRel := by
  have hδ := S.δ_mem
  have hP := S.P_fn_mem
  have hL := S.le_fn_mem
  have hE := S.emb_fn_mem
  have hdef : Definable2 M.carrier fun a b ↦
      ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, ∃ j ∈ δ, ∃ q ∈ apply S.P_fn j,
        a = ZFSet.pair i p ∧ b = ZFSet.pair j q ∧
        ∃ k ∈ δ, i ⊆ k ∧ j ⊆ k ∧
          ZFSet.pair (apply (apply S.emb_fn (ZFSet.pair i k)) p)
            (apply (apply S.emb_fn (ZFSet.pair j k)) q) ∈ apply S.le_fn k := by
    zfdef_auto
  refine hdef.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
    rw [S.apply_P i hi] at hp
    rw [S.apply_P j hj] at hq
    rw [S.apply_emb i hi k hk hik, S.apply_emb j hj k hk hjk, S.apply_le k hk] at hle
    exact ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
  · rintro ⟨i, hi, p, hp, j, hj, q, hq, ha, hb, k, hk, hik, hjk, hle⟩
    refine ⟨i, hi, p, by rwa [S.apply_P i hi], j, hj, q, by rwa [S.apply_P j hj],
      ha, hb, k, hk, hik, hjk, ?_⟩
    rwa [S.apply_emb i hi k hk hik, S.apply_emb j hj k hk hjk, S.apply_le k hk]

/-- The direct-limit forcing poset. -/
def poset : ForcingPoset M.carrier where
  P := S.carrier
  le := ZFSet.pairSep S.leRel S.carrier S.carrier
  one := ZFSet.pair ∅ (S.stage ∅ S.zero_mem).one
  P_mem := S.carrier_mem
  le_mem := pairSep_mem S.def_leRel S.carrier_mem S.carrier_mem
  one_mem := pair_mem (empty_mem M.carrier) (S.stage ∅ S.zero_mem).one_mem
  one_mem_P := S.mem_carrier.mpr ⟨∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl⟩
  le_subset := pairSep_subset_prod
  le_refl := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    exact pair_mem_pairSep_iff.mpr ⟨ha, ha, i, hi, p, hp, i, hi, p, hp, rfl, rfl,
      i, hi, fun _ h ↦ h, fun _ h ↦ h,
      (S.stage i hi).le_refl _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)⟩
  le_trans := fun a b c hab hbc ↦ by
    obtain ⟨ha, -, i, hi, p, hp, j, hj, q, hq, rfl, rfl,
      k₁, hk₁, hik₁, hjk₁, hl1⟩ := pair_mem_pairSep_iff.mp hab
    obtain ⟨-, hc, j', hj', q', hq', l, hl, s, hs, hej, rfl,
      k₂, hk₂, hjk₂, hlk₂, hl2⟩ := pair_mem_pairSep_iff.mp hbc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hej
    obtain ⟨w, hw, hk₁w, hk₂w⟩ := S.ord_max hk₁ hk₂
    have hiw : i ⊆ w := fun _ x ↦ hk₁w (hik₁ x)
    have hlw : l ⊆ w := fun _ x ↦ hk₂w (hlk₂ x)
    have h1 := (S.emb k₁ hk₁ w hw hk₁w).mono _
      ((S.emb i hi k₁ hk₁ hik₁).apply_mem_P hp) _
      ((S.emb j hj k₁ hk₁ hjk₁).apply_mem_P hq) hl1
    have h2 := (S.emb k₂ hk₂ w hw hk₂w).mono _
      ((S.emb j hj k₂ hk₂ hjk₂).apply_mem_P hq) _
      ((S.emb l hl k₂ hk₂ hlk₂).apply_mem_P hs) hl2
    rw [S.emb_trans i hi k₁ hk₁ w hw hik₁ hk₁w p hp,
      S.emb_trans j hj k₁ hk₁ w hw hjk₁ hk₁w q hq] at h1
    rw [S.emb_trans j hj k₂ hk₂ w hw hjk₂ hk₂w q hq,
      S.emb_trans l hl k₂ hk₂ w hw hlk₂ hk₂w s hs] at h2
    exact pair_mem_pairSep_iff.mpr ⟨ha, hc, i, hi, p, hp, l, hl, s, hs, rfl, rfl,
      w, hw, hiw, hlw, h1.trans h2⟩
  le_one := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
    refine pair_mem_pairSep_iff.mpr ⟨ha,
      S.mem_carrier.mpr ⟨∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl⟩,
      i, hi, p, hp, ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl, rfl,
      i, hi, fun _ h ↦ h, h0i, ?_⟩
    rw [(S.emb ∅ S.zero_mem i hi h0i).map_one]
    exact (S.stage i hi).le_one _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)

/-- `S.poset.Le a b` matches `S.leRel a b`. -/
theorem poset_le {a b : ZFSet.{u}} :
    S.poset.Le a b ↔ a ∈ S.carrier ∧ b ∈ S.carrier ∧ S.leRel a b :=
  pair_mem_pairSep_iff

/-- Compatibility in `S.poset` reduces to compatibility at any common upper bound `k ∈ δ`. -/
theorem compat_iff_at {i j k p q : ZFSet.{u}}
    (hi : i ∈ δ) (hp : p ∈ (S.stage i hi).P)
    (hj : j ∈ δ) (hq : q ∈ (S.stage j hj).P)
    (hk : k ∈ δ) (hik : i ⊆ k) (hjk : j ⊆ k) :
    S.poset.Compat (ZFSet.pair i p) (ZFSet.pair j q) ↔
      (S.stage k hk).Compat
        (apply (S.emb i hi k hk hik).fn p)
        (apply (S.emb j hj k hk hjk).fn q) := by
  constructor
  · rintro ⟨c, hc, hci, hcj⟩
    obtain ⟨m, hm, r, hr, rfl⟩ := S.mem_carrier.mp hc
    obtain ⟨_, _, i₁, hi₁, p₁, hp₁, j₁, hj₁, q₁, hq₁, he1, he2,
      w₁, hw₁, hmw₁, hiw₁, hl1⟩ := S.poset_le.mp hci
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨_, _, i₂, hi₂, p₂, hp₂, j₂, hj₂, q₂, hq₂, he3, he4,
      w₂, hw₂, hmw₂, hjw₂, hl2⟩ := S.poset_le.mp hcj
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he4
    obtain ⟨w₀, hw₀, hw₁₀, hw₂₀⟩ := S.ord_max hw₁ hw₂
    obtain ⟨w, hw, hkw, hw₀w⟩ := S.ord_max hk hw₀
    have hw₁w : w₁ ⊆ w := fun _ x ↦ hw₀w (hw₁₀ x)
    have hw₂w : w₂ ⊆ w := fun _ x ↦ hw₀w (hw₂₀ x)
    have h1 := (S.emb w₁ hw₁ w hw hw₁w).mono _
      ((S.emb m hm w₁ hw₁ hmw₁).apply_mem_P hr) _
      ((S.emb i hi w₁ hw₁ hiw₁).apply_mem_P hp) hl1
    have h2 := (S.emb w₂ hw₂ w hw hw₂w).mono _
      ((S.emb m hm w₂ hw₂ hmw₂).apply_mem_P hr) _
      ((S.emb j hj w₂ hw₂ hjw₂).apply_mem_P hq) hl2
    rw [S.emb_trans m hm w₁ hw₁ w hw hmw₁ hw₁w r hr,
      S.emb_trans i hi w₁ hw₁ w hw hiw₁ hw₁w p hp,
      ← S.emb_trans i hi k hk w hw hik hkw p hp] at h1
    rw [S.emb_trans m hm w₂ hw₂ w hw hmw₂ hw₂w r hr,
      S.emb_trans j hj w₂ hw₂ w hw hjw₂ hw₂w q hq,
      ← S.emb_trans j hj k hk w hw hjk hkw q hq] at h2
    by_contra hinc
    exact (S.emb k hk w hw hkw).incompat
      _ ((S.emb i hi k hk hik).apply_mem_P hp)
      _ ((S.emb j hj k hk hjk).apply_mem_P hq) hinc
      ⟨apply (S.emb m hm w hw (fun _ x ↦ hw₁w (hmw₁ x))).fn r,
       (S.emb m hm w hw (fun _ x ↦ hw₁w (hmw₁ x))).apply_mem_P hr, h1, h2⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    have hcm : ZFSet.pair k r ∈ S.carrier := S.mem_carrier.mpr ⟨k, hk, r, hr, rfl⟩
    have hpm : ZFSet.pair i p ∈ S.carrier := S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩
    have hqm : ZFSet.pair j q ∈ S.carrier := S.mem_carrier.mpr ⟨j, hj, q, hq, rfl⟩
    refine ⟨ZFSet.pair k r, hcm,
      S.poset_le.mpr ⟨hcm, hpm, k, hk, r, hr, i, hi, p, hp, rfl, rfl,
        k, hk, fun _ h ↦ h, hik, by rwa [S.emb_refl k hk r hr]⟩,
      S.poset_le.mpr ⟨hcm, hqm, k, hk, r, hr, j, hj, q, hq, rfl, rfl,
        k, hk, fun _ h ↦ h, hjk, by rwa [S.emb_refl k hk r hr]⟩⟩

/-- Canonical complete embedding of `stage i hi` into `S.poset`
(`p ↦ (i, p)`, normalizing `(i, one) ↦ (∅, one)`). -/
def stageEmbed (i : ZFSet.{u}) (hi : i ∈ δ) :
    CompleteEmbedding (S.stage i hi) S.poset := by
  let P := S.stage i hi
  let fn := ZFSet.pairSep
    (fun p z ↦ (p = P.one ∧ z = S.poset.one) ∨ (p ≠ P.one ∧ z = ZFSet.pair i p))
    P.P S.carrier
  have hfn_mem : fn ∈ M.carrier := by
    have h1 := P.one_mem
    have h2 := S.poset.one_mem
    have hiM := trans S.δ_mem hi
    exact pairSep_mem (by zfdef_auto) P.P_mem S.carrier_mem
  have hfn_func : ZFSet.IsFunc P.P S.carrier fn := by
    refine ⟨pairSep_subset_prod, fun p hp ↦ ?_⟩
    by_cases h1 : p = P.one
    · refine ⟨S.poset.one, pair_mem_pairSep_iff.mpr
        ⟨hp, S.poset.one_mem_P, .inl ⟨h1, rfl⟩⟩, fun z hz ↦ ?_⟩
      rcases (pair_mem_pairSep_iff.mp hz).2.2 with ⟨_, hz⟩ | ⟨hne, _⟩
      · exact hz
      · exact (hne h1).elim
    · refine ⟨ZFSet.pair i p, pair_mem_pairSep_iff.mpr
        ⟨hp, S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, .inr ⟨h1, rfl⟩⟩, fun z hz ↦ ?_⟩
      rcases (pair_mem_pairSep_iff.mp hz).2.2 with ⟨he, _⟩ | ⟨_, hz⟩
      · exact (h1 he).elim
      · exact hz
  have happ : ∀ {p}, p ∈ P.P →
      apply fn p = by classical exact if p = P.one then S.poset.one else ZFSet.pair i p := by
    intro p hp
    classical
    refine apply_eq_of_mem (isFunction_of_isFunc hfn_func) ?_
    by_cases h1 : p = P.one
    · simp only [h1, ite_true]
      exact pair_mem_pairSep_iff.mpr ⟨h1 ▸ hp, S.poset.one_mem_P, .inl ⟨rfl, rfl⟩⟩
    · simp only [h1, ite_false]
      exact pair_mem_pairSep_iff.mpr
        ⟨hp, S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, .inr ⟨h1, rfl⟩⟩
  have hle_pair : ∀ {p}, p ∈ P.P →
      S.poset.Le (apply fn p) (ZFSet.pair i p) ∧
      S.poset.Le (ZFSet.pair i p) (apply fn p) := by
    intro p hp
    classical
    rw [happ hp]
    by_cases h1 : p = P.one
    · simp only [h1, ite_true]
      have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
      refine ⟨S.poset_le.mpr ⟨S.poset.one_mem_P,
          S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
          ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P,
          i, hi, P.one, P.one_mem_P, rfl, rfl, i, hi, h0i, fun _ h ↦ h, ?_⟩,
        S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
      rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
      exact P.le_refl P.one P.one_mem_P
    · simp only [h1, ite_false]
      exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
        S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩
  refine
    { fn := fn
      fn_mem := hfn_mem
      isFunc := hfn_func
      map_one := by classical rw [happ P.one_mem_P]; simp
      mono := fun p hp q hq hpq ↦ by
        have hpair : S.poset.Le (ZFSet.pair i p) (ZFSet.pair i q) :=
          S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
            S.mem_carrier.mpr ⟨i, hi, q, hq, rfl⟩,
            i, hi, p, hp, i, hi, q, hq, rfl, rfl,
            i, hi, fun _ h ↦ h, fun _ h ↦ h, by
              rw [S.emb_refl i hi p hp, S.emb_refl i hi q hq]; exact hpq⟩
        exact ((hle_pair hp).1.trans hpair).trans (hle_pair hq).2
      incompat := fun p hp q hq hinc ⟨c, hc, hcp, hcq⟩ ↦ by
        have hcp' := hcp.trans (hle_pair hp).1
        have hcq' := hcq.trans (hle_pair hq).1
        have := (S.compat_iff_at hi hp hi hq hi (fun _ h ↦ h) (fun _ h ↦ h)).mp ⟨c, hc, hcp', hcq'⟩
        rw [S.emb_refl i hi p hp, S.emb_refl i hi q hq] at this
        exact hinc this
      reduction := fun r hr ↦ by
        obtain ⟨j, hj, q, hq, rfl⟩ := S.mem_carrier.mp hr
        obtain ⟨k, hk, hik, hjk⟩ := S.ord_max hi hj
        let qk := apply (S.emb j hj k hk hjk).fn q
        have hqk : qk ∈ (S.stage k hk).P := (S.emb j hj k hk hjk).apply_mem_P hq
        obtain ⟨p, hp, hred⟩ := (S.emb i hi k hk hik).reduction qk hqk
        refine ⟨p, hp, fun p' hp' hp'p ↦ ?_⟩
        have hc := hred p' hp' hp'p
        have hcmp : S.poset.Compat (ZFSet.pair i p') (ZFSet.pair j q) :=
          (S.compat_iff_at hi hp' hj hq hk hik hjk).mpr hc
        obtain ⟨c, hc', h1, h2⟩ := hcmp
        exact ⟨c, hc', h1.trans (hle_pair hp').2, h2⟩ }

/-- When `δ = aleph2In M.carrier` and every stage is ccc, the direct limit is ccc. -/
theorem ccc_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi)) :
    HasCCC M.carrier S.poset := by
  intro A hA hanti
  by_contra hunc
  have hω₁M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω₂M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨inj, hinjM, hinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  let B := ran inj
  have hBm : B ∈ M.carrier := ran_mem hinjM
  have hBA : B ⊆ A := fun b hb ↦ by
    obtain ⟨α, hα⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).2
  have hBanti : S.poset.IsAntichain B :=
    ⟨hBA.trans hanti.1, fun x hx y hy hne hc ↦ hanti.2 x (hBA hx) y (hBA hy) hne hc⟩
  have hBunc : ¬ IsCountableIn M.carrier B := fun hc ↦
    not_isCountableIn_aleph1In (M := M.carrier)
      (hasInjectionIn_trans hω₁M hBm omega_mem
        ⟨inj, hinjM, ⟨⟨fun z hz ↦ by
            obtain ⟨α, hα, b, _, he⟩ := ZFSet.mem_prod.mp (hinj.1.1 hz)
            exact he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, he ▸ hz⟩⟩,
            hinj.1.2⟩,
          fun x₁ hx₁ x₂ hx₂ y hy ↦ hinj.2 x₁ hx₁ x₂ hx₂ y (hBA hy)⟩⟩ hc)
  have hB1 : HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_of_hasSurjectionIn hBm hω₁M
      ⟨inj, hinjM, ⟨fun z hz ↦ by
          obtain ⟨α, hα, b, _, he⟩ := ZFSet.mem_prod.mp (hinj.1.1 hz)
          exact he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, he ▸ hz⟩⟩,
          hinj.1.2⟩,
        fun b hb ↦ let ⟨α, hα⟩ := mem_ran.mp hb
          ⟨α, (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).1, hα⟩⟩
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem S.P_fn_mem)
  let Idx := ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ B) δ
  have hIdxM : Idx ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hdef : Definable2 M.carrier fun i z ↦
        z ∈ B ∧ ∃ p ∈ S.pool, z = ZFSet.pair i p := by zfdef_auto
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM hBm hdef
      fun i hi ↦ by
        obtain ⟨_, p, hp, hmem⟩ := ZFSet.mem_sep.mp hi
        exact ⟨ZFSet.pair i p, hmem, hmem, p, hp, rfl⟩
    refine hasInjectionIn_trans hIdxM hBm hω₁M
      ⟨sel, hselM, isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩ hB1
    obtain ⟨-, p₁, -, h1⟩ := hselR i₁ hi₁
    obtain ⟨-, p₂, -, h2⟩ := hselR i₂ hi₂
    exact (ZFSet.pair_inj.mp (h1.symm.trans (heq.trans h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦
    (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  let R (z q : ZFSet.{u}) :=
    ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, i ⊆ γ ∧ z = ZFSet.pair i p ∧
      q = apply (apply S.emb_fn (ZFSet.pair i γ)) p
  have hδM := S.δ_mem; have hPM := S.P_fn_mem; have hEM := S.emb_fn_mem
  have hγM := trans S.δ_mem hγδ
  have hRdef : Definable2 M.carrier R := by unfold R; zfdef_auto
  obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hBm (S.stage γ hγδ).P_mem hRdef
    fun z hz ↦ by
      obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hBanti.1 hz)
      have hp_pool : p ∈ S.pool := ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P,
        mem_ran.mpr ⟨i, by
          rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩, hp⟩
      have hiγ : i ⊆ γ := hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, hp_pool, hz⟩)
      refine ⟨apply (S.emb i hi γ hγδ hiγ).fn p, (S.emb i hi γ hγδ hiγ).apply_mem_P hp,
        i, hi, p, by rwa [S.apply_P i hi], hiγ, rfl, ?_⟩
      rw [S.apply_emb i hi γ hγδ hiγ]
  have hfinj : IsInjection B (ran f) f :=
    isInjection_of_apply_inj
      ⟨fun z hz ↦ by
          obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩,
        fun a ha ↦ hff.2 a ha⟩
      fun a₁ ha₁ a₂ ha₂ heq ↦ by
        by_contra hne
        obtain ⟨i₁, hi₁, p₁, hp₁, hi₁γ, rfl, hq₁⟩ := hfR a₁ ha₁
        obtain ⟨i₂, hi₂, p₂, hp₂, hi₂γ, rfl, hq₂⟩ := hfR a₂ ha₂
        rw [S.apply_P i₁ hi₁] at hp₁; rw [S.apply_P i₂ hi₂] at hp₂
        rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at hq₁; rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at hq₂
        have hcmp : (S.stage γ hγδ).Compat
            (apply (S.emb i₁ hi₁ γ hγδ hi₁γ).fn p₁)
            (apply (S.emb i₂ hi₂ γ hγδ hi₂γ).fn p₂) := by
          rw [← hq₁, ← hq₂, heq]
          exact compat_refl_tools (S.stage γ hγδ) (apply_mem_codomain hff ha₂)
        exact hBanti.2 _ ha₁ _ ha₂ hne
          ((S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr hcmp)
  have hran_anti : (S.stage γ hγδ).IsAntichain (ran f) := by
    refine ⟨fun q hq ↦ by
        obtain ⟨a, ha⟩ := mem_ran.mp hq
        exact (ZFSet.pair_mem_prod.mp (hff.1 ha)).2,
      fun q₁ hq₁ q₂ hq₂ hne hcmp ↦ ?_⟩
    obtain ⟨a₁, ha₁⟩ := mem_ran.mp hq₁; obtain ⟨a₂, ha₂⟩ := mem_ran.mp hq₂
    have ha₁B := (ZFSet.pair_mem_prod.mp (hff.1 ha₁)).1
    have ha₂B := (ZFSet.pair_mem_prod.mp (hff.1 ha₂)).1
    have hne' : a₁ ≠ a₂ := fun he ↦ by
      subst he
      exact hne ((apply_eq_of_mem (isFunction_of_isFunc hff) ha₁).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hff) ha₂))
    obtain ⟨i₁, hi₁, p₁, hp₁, hi₁γ, rfl, hq₁e⟩ := hfR a₁ ha₁B
    obtain ⟨i₂, hi₂, p₂, hp₂, hi₂γ, rfl, hq₂e⟩ := hfR a₂ ha₂B
    rw [S.apply_P i₁ hi₁] at hp₁; rw [S.apply_P i₂ hi₂] at hp₂
    rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at hq₁e; rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at hq₂e
    have he1 : q₁ = apply (S.emb i₁ hi₁ γ hγδ hi₁γ).fn p₁ :=
      (apply_eq_of_mem (isFunction_of_isFunc hff) ha₁).symm.trans hq₁e
    have he2 : q₂ = apply (S.emb i₂ hi₂ γ hγδ hi₂γ).fn p₂ :=
      (apply_eq_of_mem (isFunction_of_isFunc hff) ha₂).symm.trans hq₂e
    rw [he1, he2] at hcmp
    exact hBanti.2 _ ha₁B _ ha₂B hne'
      ((S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr hcmp)
  exact hBunc (hasInjectionIn_trans hBm (ran_mem hfm) omega_mem
    ⟨f, hfm, hfinj⟩ (hccc γ hγδ (ran f) (ran_mem hfm) hran_anti))

/-- Pulled-back filter at stage `i ∈ δ`. -/
def stageFilter (i : ZFSet.{u}) (hi : i ∈ δ) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (S.stageEmbed i hi).preimage G

/-- Pulled-back filter at stage `i ∈ δ` is generic for `S.stage i hi`. -/
theorem stage_generic (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    IsGeneric (S.stage i hi) (S.stageFilter i hi G) :=
  (S.stageEmbed i hi).preimage_isGeneric hG

/-- `S.stageEmbed i hi` maps `p` to a condition order-equivalent to `ZFSet.pair i p`. -/
theorem stageEmbed_equiv_pair (i : ZFSet.{u}) (hi : i ∈ δ) {p : ZFSet.{u}}
    (hp : p ∈ (S.stage i hi).P) :
    S.poset.Le (apply (S.stageEmbed i hi).fn p) (ZFSet.pair i p) ∧
    S.poset.Le (ZFSet.pair i p) (apply (S.stageEmbed i hi).fn p) := by
  let P := S.stage i hi
  by_cases h1 : p = P.one
  · subst h1
    rw [(S.stageEmbed i hi).map_one]
    have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
    refine ⟨S.poset_le.mpr ⟨S.poset.one_mem_P,
        S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
        ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P,
        i, hi, P.one, P.one_mem_P, rfl, rfl, i, hi, h0i, fun _ h ↦ h, ?_⟩,
      S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
    rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
    exact P.le_refl P.one P.one_mem_P
  · have hgp := pair_apply_mem (isFunction_of_isFunc (S.stageEmbed i hi).isFunc)
      ((dom_eq_of_isFunc (S.stageEmbed i hi).isFunc).symm ▸ hp)
    have hne : apply (S.stageEmbed i hi).fn p = ZFSet.pair i p := by
      rcases (pair_mem_pairSep_iff.mp hgp).2.2 with ⟨he, _⟩ | ⟨_, hz⟩
      · exact (h1 he).elim
      · exact hz
    rw [hne]
    exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
      S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩

/-- Membership in `stageFilter i hi G` equals membership of `ZFSet.pair i p` in `G`. -/
theorem mem_stageFilter_iff (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G)
    {p : ZFSet.{u}} (hp : p ∈ (S.stage i hi).P) :
    p ∈ S.stageFilter i hi G ↔ ZFSet.pair i p ∈ G := by
  have heq := S.stageEmbed_equiv_pair i hi hp
  constructor
  · rintro ⟨_, hpG⟩
    exact hG.upward hpG (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) heq.1
  · intro hpG
    exact ⟨hp, hG.upward hpG ((S.stageEmbed i hi).apply_mem_P hp) heq.2⟩

/-- Pulled-back generics are coherent along transition embeddings `i ⊆ j`. -/
theorem stage_generic_mono (i : ZFSet.{u}) (hi : i ∈ δ) (j : ZFSet.{u}) (hj : j ∈ δ)
    (hij : i ⊆ j) (hG : IsGeneric S.poset G) :
    (S.emb i hi j hj hij).preimage (S.stageFilter j hj G) = S.stageFilter i hi G := by
  ext p
  simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hp, hmem⟩
    rw [S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)] at hmem
    rw [S.mem_stageFilter_iff i hi hG hp]
    refine hG.upward hmem (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) ?_
    refine S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨j, hj, _,
        (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
      S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
      j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp,
      i, hi, p, hp, rfl, rfl, j, hj, fun _ h ↦ h, hij, ?_⟩
    rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
    exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)
  · intro hmem
    have hp : p ∈ (S.stage i hi).P := hmem.1
    rw [S.mem_stageFilter_iff i hi hG hp] at hmem
    refine ⟨hp, (S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)).mpr ?_⟩
    refine hG.upward hmem (S.mem_carrier.mpr ⟨j, hj, _,
        (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩) ?_
    refine S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
      S.mem_carrier.mpr ⟨j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
      i, hi, p, hp, j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp,
      rfl, rfl, j, hj, hij, fun _ h ↦ h, ?_⟩
    rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
    exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)

/-- Every stage generic extension sits inside the direct-limit extension. -/
theorem stage_ext_sub (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier ⊆
      (M.extend S.poset hG).carrier := by
  let P := S.stage i hi
  let Gi := S.stageFilter i hi G
  have hGi := S.stage_generic i hi hG
  refine genericExtension_subset_of_mem _ hGi.subset
    (subset_genericExtension S.poset hG.one_mem) ?_
  have heq : genericSet P Gi =
      ZFSet.sep (fun p ↦ ZFSet.pair i p ∈ genericSet S.poset G) P.P := by
    ext p
    rw [mem_genericSet hGi.subset, ZFSet.mem_sep]
    exact ⟨fun hm ↦ ⟨hm.1, (mem_genericSet hG.subset).mpr
        ((S.mem_stageFilter_iff i hi hG hm.1).mp hm)⟩,
      fun ⟨hp, hm⟩ ↦ (S.mem_stageFilter_iff i hi hG hp).mpr
        ((mem_genericSet hG.subset).mp hm)⟩
  rw [heq]
  let W := (M.extend S.poset hG).carrier
  have hsub := subset_genericExtension S.poset hG.one_mem
  have hGm : genericSet S.poset G ∈ W := genericSet_mem_genericExtension S.poset hG.toIsFilter
  have him : i ∈ W := hsub (trans S.δ_mem hi)
  exact sep_mem_of_definable (M := W) (by zfdef_auto) (hsub P.P_mem)

/-- When `δ = ω₂` and every stage is ccc, the direct limit preserves `ω₁`. -/
theorem aleph1_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) :
    aleph1In (M.extend S.poset hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M S.poset (S.ccc_of_omega2 hδ hccc) hG

/-- When `δ = ω₂` and every stage is ccc, every subset `A ⊆ T` in `M[G]` of a
ground set `T` of size `≤ ℵ₁` already belongs to some earlier stage `M[G_γ]`. -/
theorem subset_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hT : T ∈ M.carrier) (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hAT : A ⊆ T) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      A ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  have hc := S.ccc_of_omega2 hδ hccc
  obtain ⟨a, ha, rfl⟩ := wide_catalog_read hc hG hT hA hAT
  have hsup_small : HasInjectionIn M.carrier (ZFSet.sUnion (ran a)) (aleph1In M.carrier) :=
    wideCatalog_support_small S.carrier_mem hT hTsmall ha
  obtain ⟨ham, haf⟩ := (mem_funsIn hT (ctbl_mem S.carrier_mem)).mp ha
  have hsup_sub : ZFSet.sUnion (ran a) ⊆ S.carrier := by
    intro z hz
    obtain ⟨C, hC, hzC⟩ := ZFSet.mem_sUnion.mp hz
    have hCct := (ZFSet.pair_mem_prod.mp (haf.1 (mem_ran.mp hC).choose_spec)).2
    exact ((mem_ctbl S.carrier_mem).mp hCct).2.1 hzC
  have hsup_mem : ZFSet.sUnion (ran a) ∈ M.carrier := sUnion_mem (ran_mem ham)
  let Idx := ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ ZFSet.sUnion (ran a)) δ
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem S.P_fn_mem)
  have hIdxM : Idx ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hdef : Definable2 M.carrier fun i z ↦
        z ∈ ZFSet.sUnion (ran a) ∧ ∃ p ∈ S.pool, z = ZFSet.pair i p := by zfdef_auto
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM hsup_mem hdef
      fun i hi ↦ by
        obtain ⟨_, p, hp, hmem⟩ := ZFSet.mem_sep.mp hi
        exact ⟨ZFSet.pair i p, hmem, hmem, p, hp, rfl⟩
    refine hasInjectionIn_trans hIdxM hsup_mem aleph1In_mem
      ⟨sel, hselM, isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩ hsup_small
    obtain ⟨-, p₁, -, h1⟩ := hselR i₁ hi₁
    obtain ⟨-, p₂, -, h2⟩ := hselR i₂ hi₂
    exact (ZFSet.pair_inj.mp (h1.symm.trans (heq.trans h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦
    (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  have hmem_idx : ∀ z ∈ ZFSet.sUnion (ran a),
      ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P, z = ZFSet.pair i p ∧ i ⊆ γ := by
    intro z hz
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hsup_sub hz)
    have hp_pool : p ∈ S.pool := ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P,
      mem_ran.mpr ⟨i, by
        rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩, hp⟩
    exact ⟨i, hi, p, hp, rfl, hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, hp_pool, hz⟩)⟩
  let Wγ := (M.extend (S.stage γ hγδ) (S.stage_generic γ hγδ hG)).carrier
  have hsubγ := subset_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).one_mem
  have hGγm : genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G) ∈ Wγ :=
    genericSet_mem_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).toIsFilter
  have hmem_eq : wideDecoded T a G =
      ZFSet.sep (fun t ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i,
        ZFSet.pair i p ∈ apply a t ∧
        ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
          ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ)) T := by
    ext t
    rw [mem_wideDecoded, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have hat : apply a t ∈ ran a := mem_ran.mpr ⟨t, pair_apply_mem (isFunction_of_isFunc haf)
      ((dom_eq_of_isFunc haf).symm ▸ ht)⟩
    constructor
    · rintro ⟨z, hzG, hza⟩
      obtain ⟨i, hi, p, hp, rfl, hiγ⟩ := hmem_idx z (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      have hfi : p ∈ S.stageFilter i hi G := (S.mem_stageFilter_iff i hi hG hp).mpr hzG
      have hqG : apply (S.emb i hi γ hγδ hiγ).fn p ∈ S.stageFilter γ hγδ G := by
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG] at hfi
        exact hfi.2
      refine ⟨i, hi, p, by rwa [S.apply_P i hi], hza,
        apply (S.emb i hi γ hγδ hiγ).fn p,
        (mem_genericSet (S.stage_generic γ hγδ hG).subset).mpr hqG, ?_⟩
      rw [S.apply_emb i hi γ hγδ hiγ]
      exact pair_apply_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc)
        ((dom_eq_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc).symm ▸ hp)
    · rintro ⟨i, hi, p, hp, hza, q, hqG, hpair⟩
      rw [S.apply_P i hi] at hp
      obtain ⟨i', hi', p', hp', he, hiγ⟩ :=
        hmem_idx (ZFSet.pair i p) (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
      subst hei; subst hep
      rw [S.apply_emb i hi γ hγδ hiγ] at hpair
      have hqeq : q = apply (S.emb i hi γ hγδ hiγ).fn p :=
        (apply_eq_of_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc) hpair).symm
      subst hqeq
      have hq_mem : apply (S.emb i hi γ hγδ hiγ).fn p ∈ S.stageFilter γ hγδ G :=
        (mem_genericSet (S.stage_generic γ hγδ hG).subset).mp hqG
      have hpi : p ∈ S.stageFilter i hi G := by
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG]
        exact ⟨hp, hq_mem⟩
      exact ⟨ZFSet.pair i p, (S.mem_stageFilter_iff i hi hG hp).mp hpi, hza⟩
  refine ⟨γ, hγδ, ?_⟩
  rw [hmem_eq]
  have hδW := hsubγ S.δ_mem
  have hPW := hsubγ S.P_fn_mem
  have hEW := hsubγ S.emb_fn_mem
  have haW := hsubγ ham
  have hγW := hsubγ (TransitiveModel.trans S.δ_mem hγδ)
  have hTW := hsubγ hT
  have hdef : Definable1 Wγ fun t ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i,
      ZFSet.pair i p ∈ apply a t ∧
      ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
        ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ) := by
    have hd : Definable1 Wγ fun t ↦ ∃ i ∈ δ, ∃ P_i ∈ Wγ, ZFSet.pair i P_i ∈ S.P_fn ∧
        ∃ p ∈ P_i, ∃ C ∈ Wγ, ZFSet.pair t C ∈ a ∧ ZFSet.pair i p ∈ C ∧
        ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
        ∃ E ∈ Wγ, ZFSet.pair (ZFSet.pair i γ) E ∈ S.emb_fn ∧ ZFSet.pair p q ∈ E := by
      zfdef_auto
    exact hd.of_iff fun ρ _ ↦ by
      refine exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
      have hPi : ZFSet.pair i (apply S.P_fn i) ∈ S.P_fn :=
        pair_apply_mem S.P_fn_func (S.P_fn_dom hi)
      have hPiW : apply S.P_fn i ∈ Wγ :=
        hsubγ (apply_mem S.P_fn_mem (TransitiveModel.trans S.δ_mem hi))
      have hCt : ∀ {C : ZFSet.{u}}, ZFSet.pair (ρ 0) C ∈ a → C = apply a (ρ 0) :=
        fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc haf) h).symm
      have hE_eq : ∀ {E : ZFSet.{u}}, ZFSet.pair (ZFSet.pair i γ) E ∈ S.emb_fn →
          E = apply S.emb_fn (ZFSet.pair i γ) :=
        fun h ↦ (apply_eq_of_mem S.emb_fn_func h).symm
      constructor
      · rintro ⟨P_i, -, hPi', p, hp, C, -, htC, hC, q, hq, E, -, hE', hpq⟩
        have hPe := (apply_eq_of_mem S.P_fn_func hPi').symm
        rw [hPe] at hp; rw [hCt htC] at hC; rw [hE_eq hE'] at hpq
        exact ⟨p, hp, hC, q, hq, hpq⟩
      · rintro ⟨p, hp, hC, q, hq, hpq⟩
        rw [S.apply_P i hi] at hp
        by_cases ht : ρ 0 ∈ T
        · have ht_pair : ZFSet.pair (ρ 0) (apply a (ρ 0)) ∈ a :=
            pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ ht)
          have hCW : apply a (ρ 0) ∈ Wγ := hsubγ (apply_mem ham (TransitiveModel.trans hT ht))
          obtain ⟨i', hi', p', hp', he, hiγ⟩ :=
            hmem_idx (ZFSet.pair i p) (ZFSet.mem_sUnion.mpr ⟨apply a (ρ 0),
              mem_ran.mpr ⟨ρ 0, ht_pair⟩, hC⟩)
          obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
          subst hei; subst hep
          have hE_pair : ZFSet.pair (ZFSet.pair i γ) (apply S.emb_fn (ZFSet.pair i γ)) ∈ S.emb_fn :=
            pair_apply_mem S.emb_fn_func (S.emb_dom i hi γ hγδ hiγ)
          have hEW' : apply S.emb_fn (ZFSet.pair i γ) ∈ Wγ :=
            hsubγ (apply_mem S.emb_fn_mem (pair_mem (TransitiveModel.trans S.δ_mem hi)
              (TransitiveModel.trans S.δ_mem hγδ)))
          exact ⟨apply S.P_fn i, hPiW, hPi, p, by rwa [S.apply_P i hi],
            apply a (ρ 0), hCW, ht_pair, hC, q, hq,
            apply S.emb_fn (ZFSet.pair i γ), hEW', hE_pair, hpq⟩
        · exfalso
          have hndom : ρ 0 ∉ dom a := by rwa [dom_eq_of_isFunc haf]
          have hno : apply a (ρ 0) = ∅ := ZFSet.ext fun z ↦ by
            simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
            rintro ⟨b, ⟨_, hpair⟩, _⟩
            exact hndom (mem_dom.mpr ⟨b, hpair⟩)
          rw [hno] at hC
          exact ZFSet.notMem_empty _ hC
  exact sep_mem_of_definable (M := Wγ) hdef hTW

/-- When `δ = ω₂` and every stage is ccc, every function `f : ω → ω` in `M[G]`
already belongs to some earlier stage `M[G_γ]`. -/
theorem omega_fun_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) {f : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn (M.extend S.poset hG).carrier) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      f ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  obtain ⟨hfm, hfunc⟩ := mem_omegaFunsIn.mp hf
  have hsp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    prod_mem omega_mem omega_mem
  have hsp_cnt : HasInjectionIn M.carrier
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (aleph1In M.carrier) :=
    hasInjectionIn_trans hsp omega_mem aleph1In_mem
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨γ, hγ, hfγ⟩ := S.subset_at_stage hδ hccc hG hsp hsp_cnt hfm hfunc.1
  exact ⟨γ, hγ, mem_omegaFunsIn.mpr ⟨hfγ, hfunc⟩⟩

/-- General `ω₂` localization transfer: any property satisfied by all elements
`f ∈ M[G]` contained in an `ℵ₁`-sized ground set `F` transfers from stages. -/
theorem localizes_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    {P : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hstage : ∀ γ (hγ : γ ∈ δ) F, F ∈ M.carrier →
      HasInjectionIn M.carrier F (aleph1In M.carrier) →
      ∀ f ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
        f ⊆ F → P (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier F f)
    (hmono : ∀ γ (hγ : γ ∈ δ) F f,
      P (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier F f →
      P (M.extend S.poset hG).carrier F f)
    {F f : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFsmall : HasInjectionIn M.carrier F (aleph1In M.carrier))
    (hf : f ∈ (M.extend S.poset hG).carrier) (hfF : f ⊆ F) :
    P (M.extend S.poset hG).carrier F f := by
  obtain ⟨γ, hγ, hfγ⟩ := S.subset_at_stage hδ hccc hG hF hFsmall hf hfF
  exact hmono γ hγ F f (hstage γ hγ F hF hFsmall f hfγ hfF)

/-- General `ω₂` section transfer: any countable-section property on a family
`B` transfers from stages to `M[G]` once every `A ∈ B M[G]` lies in some stage. -/
theorem sections_of_omega2 (hG : IsGeneric S.poset G)
    {B : Set ZFSet.{u} → ZFSet.{u} → Prop}
    {HasSec : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hsec : ∀ i (hi : i ∈ δ) A,
      B (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A →
      HasSec (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A)
    (hmono : ∀ i (hi : i ∈ δ) A,
      HasSec (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A →
      HasSec (M.extend S.poset hG).carrier A)
    (hstage : ∀ A, B (M.extend S.poset hG).carrier A →
      ∃ i, ∃ hi : i ∈ δ,
        B (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A)
    {A : ZFSet.{u}} (hA : B (M.extend S.poset hG).carrier A) :
    HasSec (M.extend S.poset hG).carrier A := by
  obtain ⟨i, hi, hAi⟩ := hstage A hA
  exact hmono i hi A (hsec i hi A hAi)

/-- Every `ℵ₁`-sized family of subsets of a ground set `T` of size `≤ ℵ₁` in
the `ω₂`-length `DirectSystem` extension `M[G]` lies in a single earlier
stage `M[G_γ]`. -/
theorem appears_family_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hT : T ∈ M.carrier) (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hs : ∀ x ∈ A, x ⊆ T)
    (ha : HasInjectionIn (M.extend S.poset hG).carrier A (aleph1In (M.extend S.poset hG).carrier)) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      ∀ x ∈ A, x ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  let W := (M.extend S.poset hG).carrier
  rw [S.aleph1_of_omega2 hδ hccc hG] at ha
  have hg : M.carrier ⊆ W := subset_genericExtension S.poset hG.one_mem
  obtain ⟨f, hfm, hfinj⟩ := ha
  let E := ZFSet.sep (fun z ↦ ∃ j ∈ aleph1In M.carrier, ∃ t ∈ T, ∃ x ∈ A,
      z = ZFSet.pair j t ∧ ZFSet.pair x j ∈ f ∧ t ∈ x) (ZFSet.prod (aleph1In M.carrier) T)
  have h1W := hg (aleph1In_mem (M := M.carrier))
  have hTW := hg hT
  have hEm : E ∈ W := sep_mem_of_definable (by zfdef_auto) (prod_mem h1W hTW)
  have hp : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) T) (aleph1In M.carrier) :=
    hasInjectionIn_trans (prod_mem aleph1In_mem hT) (prod_mem aleph1In_mem aleph1In_mem)
      aleph1In_mem (hasInjectionIn_prod_map aleph1In_mem hT aleph1In_mem aleph1In_mem
        (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) hTsmall)
      (hasInjectionIn_card_prod_self aleph1In_mem (isCardinalIn_alephNatIn 1)
        (omega_subset_alephNatIn 1))
  obtain ⟨γ, hγ, hEγ⟩ := S.subset_at_stage hδ hccc hG (prod_mem aleph1In_mem hT) hp
    hEm ZFSet.sep_subset
  let Wγ := (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier
  have hsubγ : M.carrier ⊆ Wγ :=
    subset_genericExtension (S.stage γ hγ) (S.stage_generic γ hγ hG).one_mem
  refine ⟨γ, hγ, fun x hx ↦ ?_⟩
  let j := apply f x
  have hj : j ∈ aleph1In M.carrier := apply_mem_codomain hfinj.1 hx
  have hjW : j ∈ Wγ := hsubγ (trans aleph1In_mem hj)
  have hxeq : x = ZFSet.sep (fun t ↦ ZFSet.pair j t ∈ E) T := by
    ext t
    rw [ZFSet.mem_sep]
    constructor
    · intro ht
      refine ⟨hs x hx ht, (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hs x hx ht⟩,
        j, hj, t, hs x hx ht, x, hx, rfl,
        pair_apply_mem (isFunction_of_isFunc hfinj.1)
          ((dom_eq_of_isFunc hfinj.1).symm ▸ hx), ht⟩)⟩
    · rintro ⟨-, hmem⟩
      obtain ⟨-, j', -, t', -, x', hx', heq, hfx', htx'⟩ := ZFSet.mem_sep.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hxx : x' = x := hfinj.apply_inj hx' hx (by
        rw [apply_eq_of_mem (isFunction_of_isFunc hfinj.1) hfx'])
      rwa [← hxx]
  rw [hxeq]
  exact sep_mem_of_definable (M := Wγ) (by zfdef_auto) (hsubγ hT)

/-- If every stage `γ ∈ ω₂` is followed by a dominating real in `M[G]`,
then `𝔟 > ℵ₁` in `M[G]`. -/
theorem not_bounding_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ),
      ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          EventuallyLe x g) :
    ¬ BoundingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hsp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    prod_mem omega_mem omega_mem
  have hsp_cnt : HasInjectionIn M.carrier
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (aleph1In M.carrier) :=
    hasInjectionIn_trans hsp omega_mem aleph1In_mem
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hs : ∀ x ∈ A, x ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨γ, hγ, hh⟩ := S.appears_family_omega2 hδ hccc hG hsp hsp_cnt hA hs ha
  obtain ⟨g, hg, hd⟩ := hdom γ hγ
  obtain ⟨x, hx, hn⟩ := hu _ hg
  exact hn (hd x (mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩))

/-- If every stage `γ ∈ ω₂` has an infinite `Y ⊆ ω` in `M[G]` left unsplit by
every element of `M[G_γ]`, then `𝔰 > ℵ₁` in `M[G]`. -/
theorem not_splitting_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hunsplit : ∀ γ (hγ : γ ∈ δ),
      ∃ Y ∈ (M.extend S.poset hG).carrier, IsInfiniteSubOmega Y ∧
        ∀ B ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B))) :
    ¬ SplittingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨γ, hγ, hh⟩ := S.appears_family_omega2 hδ hccc hG omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hY, hinf, hn⟩ := hunsplit γ hγ
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨hY, hinf.1⟩) hinf
  exact hn x (hh _ hx) h

/-- General `ω₂` Q-set endpoint: lifts any `ω₁`-coding principle (`Codes`)
from ground model `N ⊆ M` to `M[G]` using `aleph1_of_omega2`. -/
theorem qset_omega2 {N : Set ZFSet.{u}} [TransitiveModel N]
    {Codes : ZFSet.{u} → ZFSet.{u} → Prop}
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hbuild : ∀ (W : Set ZFSet.{u}) [TransitiveModel W],
      N ⊆ W → aleph1In W = aleph1In N →
      (∀ Y ∈ W, Y ⊆ aleph1In N →
        ∃ U, Codes Y U ∧
          ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) →
      ExistsQSetIn W)
    (hcode : ∀ Y ∈ (M.extend S.poset hG).carrier, Y ⊆ aleph1In N →
      ∃ U, Codes Y U ∧
        ∃ L ∈ (M.extend S.poset hG).carrier,
          IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) :
    ExistsQSetIn (M.extend S.poset hG).carrier := by
  have hm : N ⊆ (M.extend S.poset hG).carrier :=
    hNM.trans (subset_genericExtension S.poset hG.one_mem)
  have he := (S.aleph1_of_omega2 hδ hccc hG).trans h₁
  exact hbuild (M.extend S.poset hG).carrier hm he hcode

end DirectSystem

end TopologyByExample.Forcing.Tools
