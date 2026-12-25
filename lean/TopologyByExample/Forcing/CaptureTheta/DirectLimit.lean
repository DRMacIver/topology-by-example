/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanTower
public import TopologyByExample.Forcing.CaptureTheta.LimitStep
public import TopologyByExample.Forcing.CaptureSchedule.Bound

/-!
# Direct limits of coherent forcing towers and uncountable-cofinality closure

For any nonempty ordinal `δ ∈ M.carrier` and any directed system of forcing
posets `P : δ → ForcingPoset M.carrier` with commuting complete embeddings
`emb i j : P i → P j` (`i ⊆ j`, `i, j ∈ δ`) given internally in `M.carrier`:

1. `DirectSystem`: bundles the internal graph family `P_fn`, `le_fn`,
   `one_fn`, and `emb_fn` over `δ`.
2. `DirectSystem.poset`: the direct-limit forcing poset on pairs `(i, p)` with
   `i ∈ δ` and `p ∈ (P i).P`, ordered by eventual strengthening
   `∃ k ∈ δ, i ⊆ k ∧ j ⊆ k ∧ (P k).Le (emb j k q) (emb i k p)`.
3. `DirectSystem.stageEmbed`: every stage `P i` embeds completely into
   `DirectSystem.poset` via `p ↦ (i, p)`.
4. `DirectSystem.ccc_of_omega2`: when `δ = aleph2In M.carrier` and every
   `P i` has `HasCCC M.carrier`, the direct limit has `HasCCC M.carrier`
   (any `ℵ₁`-sized antichain has its stage indices bounded below some
   `γ ∈ ω₂`, contradicting `HasCCC (P γ)`).
5. `DirectSystem.subset_at_stage`: when `δ = aleph2In M.carrier` and every
   stage is ccc, every subset `A ⊆ T` in `M[G]` of any ground set
   `T ∈ M.carrier` with `HasInjectionIn M.carrier T (aleph1In M.carrier)`
   already belongs to a single earlier stage `M[G_i]` (`i ∈ ω₂`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureEvents
open CaptureIteration CaptureIteration.Plan
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ i j k p q r T A : ZFSet.{u}}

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

variable (S : DirectSystem M δ)
include S

/-- Convenience: any two ordinals in `δ` have a common upper bound in `δ`. -/
theorem ord_max {i j : ZFSet.{u}} (hi : i ∈ δ) (hj : j ∈ δ) :
    ∃ k ∈ δ, i ⊆ k ∧ j ⊆ k := by
  have hδOrd : δ.IsOrdinal := S.δ_ord
  have hio := hδOrd.mem hi
  have hjo := hδOrd.mem hj
  rcases hio.mem_or_subset hjo with h | h
  · exact ⟨j, hj, hjo.isTransitive i h, fun _ hx ↦ hx⟩
  · exact ⟨i, hi, fun _ hx ↦ hx, h⟩

/-- Ambient union bounding all stage carriers. -/
def pool : ZFSet.{u} := ZFSet.sUnion (ran S.P_fn)

/-- Carrier of the direct limit forcing poset: pairs `(i, p)` with `i ∈ δ`,
`p ∈ (stage i hi).P`. -/
def carrier : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, z = ZFSet.pair i p)
    (ZFSet.prod δ S.pool)

/-- `carrier` belongs to `M.carrier`. -/
theorem carrier_mem : S.carrier ∈ M.carrier := by
  have hδ := S.δ_mem
  have hP := S.P_fn_mem
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem hP)
  exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem hδ hpool)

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
    zfdef [def_app, app_mem]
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
  le_subset := Filling.pairSep_subset
  le_refl := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    exact Filling.pair_mem_pairSep.mpr ⟨ha, ha, i, hi, p, hp, i, hi, p, hp, rfl, rfl,
      i, hi, fun _ h ↦ h, fun _ h ↦ h,
      (S.stage i hi).le_refl _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)⟩
  le_trans := fun a b c hab hbc ↦ by
    obtain ⟨ha, -, i, hi, p, hp, j, hj, q, hq, rfl, rfl,
      k₁, hk₁, hik₁, hjk₁, hl1⟩ := Filling.pair_mem_pairSep.mp hab
    obtain ⟨-, hc, j', hj', q', hq', l, hl, s, hs, hej, rfl,
      k₂, hk₂, hjk₂, hlk₂, hl2⟩ := Filling.pair_mem_pairSep.mp hbc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hej
    obtain ⟨w, hw, hk₁w, hk₂w⟩ := S.ord_max hk₁ hk₂
    have hiw : i ⊆ w := fun _ x ↦ hk₁w (hik₁ x)
    have hjw : j ⊆ w := fun _ x ↦ hk₁w (hjk₁ x)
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
    exact Filling.pair_mem_pairSep.mpr ⟨ha, hc, i, hi, p, hp, l, hl, s, hs, rfl, rfl,
      w, hw, hiw, hlw, h1.trans h2⟩
  le_one := fun a ha ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp ha
    have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
    refine Filling.pair_mem_pairSep.mpr ⟨ha,
      S.mem_carrier.mpr ⟨∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl⟩,
      i, hi, p, hp, ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P, rfl, rfl,
      i, hi, fun _ h ↦ h, h0i, ?_⟩
    rw [(S.emb ∅ S.zero_mem i hi h0i).map_one]
    exact (S.stage i hi).le_one _ ((S.emb i hi i hi (fun _ h ↦ h)).apply_mem_P hp)

/-- `S.poset.Le a b` matches `S.leRel a b`. -/
theorem poset_le {a b : ZFSet.{u}} :
    S.poset.Le a b ↔ a ∈ S.carrier ∧ b ∈ S.carrier ∧ S.leRel a b :=
  Filling.pair_mem_pairSep

/-- Compatibility in `S.poset` reduces to compatibility at any common upper
bound `k ∈ δ` of the two stage indices. -/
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
    obtain ⟨_, _, i₁, hi₁, p₁, hp₁, j₁, hj₁, q₁, hq₁, he1, he2, w₁, hw₁, hmw₁, hiw₁, hl1⟩ :=
      S.poset_le.mp hci
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨_, _, i₂, hi₂, p₂, hp₂, j₂, hj₂, q₂, hq₂, he3, he4, w₂, hw₂, hmw₂, hjw₂, hl2⟩ :=
      S.poset_le.mp hcj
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
  let fn := ZFSet.pairSep (fun p z ↦
    (p = P.one ∧ z = S.poset.one) ∨ (p ≠ P.one ∧ z = ZFSet.pair i p)) P.P S.carrier
  have him : i ∈ M.carrier := trans S.δ_mem hi
  have hP1 : P.one ∈ M.carrier := P.one_mem
  have hO1 : S.poset.one ∈ M.carrier := S.poset.one_mem
  have hfn_mem : fn ∈ M.carrier := pairSep_mem (by zfdef) P.P_mem S.carrier_mem
  have hfunc : ZFSet.IsFunc P.P S.carrier fn := by
    refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
    by_cases h1 : p = P.one
    · refine ⟨S.poset.one,
        Filling.pair_mem_pairSep.mpr ⟨hp, S.poset.one_mem_P, .inl ⟨h1, rfl⟩⟩, fun z hz ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hz).2.2 with ⟨_, hz'⟩ | ⟨hne, _⟩
      · exact hz'
      · exact (hne h1).elim
    · refine ⟨ZFSet.pair i p,
        Filling.pair_mem_pairSep.mpr ⟨hp, S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
          .inr ⟨h1, rfl⟩⟩, fun z hz ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hz).2.2 with ⟨he, _⟩ | ⟨_, hz'⟩
      · exact (h1 he).elim
      · exact hz'
  have happ_one : apply fn P.one = S.poset.one :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨P.one_mem_P, S.poset.one_mem_P, .inl ⟨rfl, rfl⟩⟩)
  have happ_ne {p : ZFSet.{u}} (hp : p ∈ P.P) (hne : p ≠ P.one) :
      apply fn p = ZFSet.pair i p :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr
        ⟨hp, S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, .inr ⟨hne, rfl⟩⟩)
  have hle_pair {p : ZFSet.{u}} (hp : p ∈ P.P) :
      S.poset.Le (apply fn p) (ZFSet.pair i p) ∧
      S.poset.Le (ZFSet.pair i p) (apply fn p) := by
    by_cases h1 : p = P.one
    · subst h1
      rw [happ_one]
      have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
      refine ⟨S.poset_le.mpr ⟨S.poset.one_mem_P,
          S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
          ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P,
          i, hi, P.one, P.one_mem_P, rfl, rfl, i, hi, h0i, fun _ h ↦ h, ?_⟩,
        S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
      rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
      exact P.le_refl P.one P.one_mem_P
    · rw [happ_ne hp h1]
      exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
        S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩
  refine {
    fn := fn
    fn_mem := hfn_mem
    isFunc := hfunc
    map_one := happ_one
    mono := fun p hp q hq hle ↦ by
      have hmid : S.poset.Le (ZFSet.pair i p) (ZFSet.pair i q) :=
        S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
          S.mem_carrier.mpr ⟨i, hi, q, hq, rfl⟩,
          i, hi, p, hp, i, hi, q, hq, rfl, rfl, i, hi, fun _ h ↦ h, fun _ h ↦ h, by
            rwa [S.emb_refl i hi p hp, S.emb_refl i hi q hq]⟩
      exact (hle_pair hp).1.trans (hmid.trans (hle_pair hq).2)
    incompat := fun p hp q hq hinc ⟨c, hc, hcp, hcq⟩ ↦ by
      have hc' : S.poset.Compat (ZFSet.pair i p) (ZFSet.pair i q) :=
        ⟨c, hc, hcp.trans (hle_pair hp).1, hcq.trans (hle_pair hq).1⟩
      have hcp' := (S.compat_iff_at hi hp hi hq hi (fun _ h ↦ h) (fun _ h ↦ h)).mp hc'
      rw [S.emb_refl i hi p hp, S.emb_refl i hi q hq] at hcp'
      exact hinc hcp'
    reduction := fun b hb ↦ by
      obtain ⟨j, hj, q, hq, rfl⟩ := S.mem_carrier.mp hb
      have hδOrd : δ.IsOrdinal := S.δ_ord
      have hjo := hδOrd.mem hj
      have hio := hδOrd.mem hi
      rcases hjo.mem_or_subset hio with hlt | hsub
      · have hji : j ⊆ i := hio.isTransitive j hlt
        refine ⟨apply (S.emb j hj i hi hji).fn q,
          (S.emb j hj i hi hji).apply_mem_P hq, fun p hp hle ↦ ?_⟩
        have hcomp : S.poset.Compat (ZFSet.pair i p) (ZFSet.pair j q) :=
          (S.compat_iff_at hi hp hj hq hi (fun _ h ↦ h) hji).mpr
            ⟨p, hp, by rw [S.emb_refl i hi p hp]; exact P.le_refl p hp, hle⟩
        obtain ⟨c, hc, hcp, hcq⟩ := hcomp
        exact ⟨c, hc, hcp.trans (hle_pair hp).2, hcq⟩
      · obtain ⟨p₀, hp₀, hred⟩ := (S.emb i hi j hj hsub).reduction q hq
        refine ⟨p₀, hp₀, fun p hp hle ↦ ?_⟩
        have hcomp : S.poset.Compat (ZFSet.pair i p) (ZFSet.pair j q) :=
          (S.compat_iff_at hi hp hj hq hj hsub (fun _ h ↦ h)).mpr
            (by rw [S.emb_refl j hj q hq]; exact hred p hp hle)
        obtain ⟨c, hc, hcp, hcq⟩ := hcomp
        exact ⟨c, hc, hcp.trans (hle_pair hp).2, hcq⟩
  }

/-- When `δ = aleph2In M.carrier` and every stage satisfies `HasCCC M.carrier`,
the direct limit `S.poset` satisfies `HasCCC M.carrier`. -/
theorem ccc_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi)) :
    HasCCC M.carrier S.poset := by
  intro A hAm hanti
  by_contra hunc
  obtain ⟨inj, hinjM, hinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hAm hunc
  let B := ran inj
  have hBm : B ∈ M.carrier := ran_mem hinjM
  have hBA : B ⊆ A := fun b hb ↦ by
    obtain ⟨α, hα⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).2
  have hBanti : S.poset.IsAntichain B :=
    ⟨fun b hb ↦ hanti.1 (hBA hb), fun b₁ h1 b₂ h2 hne ↦ hanti.2 b₁ (hBA h1) b₂ (hBA h2) hne⟩
  have hBunc : ¬ IsCountableIn M.carrier B := fun hc ↦ by
    have h1 := hasInjectionIn_trans aleph1In_mem hBm omega_mem
      ⟨inj, hinjM, ⟨⟨fun z hz ↦ by
        obtain ⟨α, hα, b, _, he⟩ := ZFSet.mem_prod.mp (hinj.1.1 hz)
        exact he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, he ▸ hz⟩⟩, hinj.1.2⟩,
        fun x₁ hx₁ x₂ hx₂ y hy ↦ hinj.2 x₁ hx₁ x₂ hx₂ y (hBA hy)⟩⟩ hc
    exact not_isCountableIn_aleph1In (M := M.carrier) h1
  let Idx := ZFSet.sep (fun i ↦ ∃ p, ZFSet.pair i p ∈ B) δ
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem S.P_fn_mem)
  have hIdxM : Idx ∈ M.carrier := by
    have hdef : Definable1 M.carrier fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ B := by zfdef
    have heq : Idx = ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ B) δ := by
      ext i; simp only [Idx, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨fun ⟨p, hp⟩ ↦ ?_, fun ⟨p, _, hp⟩ ↦ ⟨p, hp⟩⟩
      obtain ⟨i', hi', p', hp', he⟩ := S.mem_carrier.mp (hBanti.1 hp)
      obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
      subst hei; subst hep
      exact ⟨p, ZFSet.mem_sUnion.mpr ⟨(S.stage i hi').P,
        mem_ran.mpr ⟨i, by
          rw [← S.apply_P i hi']
          exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi')⟩,
        hp'⟩, hp⟩
    rw [heq]
    exact sep_mem_of_definable hdef S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hdef : Definable2 M.carrier fun i α ↦
        ∃ p ∈ S.pool, ZFSet.pair α (ZFSet.pair i p) ∈ inj := by zfdef
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM aleph1In_mem hdef
      fun i hi ↦ by
        obtain ⟨_, p, hp⟩ := ZFSet.mem_sep.mp hi
        obtain ⟨i', hi', p', hp', he⟩ := S.mem_carrier.mp (hBanti.1 hp)
        obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
        subst hei; subst hep
        obtain ⟨α, hα⟩ := mem_ran.mp hp
        have hα1 := (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).1
        exact ⟨α, hα1, p, ZFSet.mem_sUnion.mpr ⟨(S.stage i hi').P,
          mem_ran.mpr ⟨i, by
            rw [← S.apply_P i hi']
            exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi')⟩, hp'⟩, hα⟩
    refine ⟨sel, hselM, isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩
    obtain ⟨p₁, -, h1⟩ := hselR i₁ hi₁
    obtain ⟨p₂, -, h2⟩ := hselR i₂ hi₂
    have he := apply_eq_of_mem (isFunction_of_isFunc hinj.1) h1
    rw [heq] at he
    exact (ZFSet.pair_inj.mp (he.symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hinj.1) h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦
    (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  have hmap_def : Definable2 M.carrier fun a q ↦
      ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, a = ZFSet.pair i p ∧
        ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ) := by
    have hδm := S.δ_mem; have hPm := S.P_fn_mem; have hEm := S.emb_fn_mem
    have hγm : γ ∈ M.carrier := trans S.δ_mem hγδ
    zfdef [def_app, app_mem]
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hBm (S.stage γ hγδ).P_mem hmap_def
    fun a ha ↦ by
      obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hBanti.1 ha)
      have hiγ : i ⊆ γ := hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, ha⟩)
      let q := apply (S.emb i hi γ hγδ hiγ).fn p
      refine ⟨q, (S.emb i hi γ hγδ hiγ).apply_mem_P hp,
        i, hi, p, by rwa [S.apply_P i hi], rfl, ?_⟩
      rw [S.apply_emb i hi γ hγδ hiγ]
      exact pair_apply_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc)
        ((dom_eq_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc).symm ▸ hp)
  have hfinj : IsInjection B (S.stage γ hγδ).P f :=
    isInjection_of_apply_inj hff fun a₁ ha₁ a₂ ha₂ heq ↦ by
      by_contra hne
      obtain ⟨i₁, hi₁, p₁, hp₁, rfl, h1⟩ := hfr a₁ ha₁
      obtain ⟨i₂, hi₂, p₂, hp₂, rfl, h2⟩ := hfr a₂ ha₂
      rw [S.apply_P i₁ hi₁] at hp₁
      rw [S.apply_P i₂ hi₂] at hp₂
      have hi₁γ : i₁ ⊆ γ := hle_γ i₁ (ZFSet.mem_sep.mpr ⟨hi₁, p₁, ha₁⟩)
      have hi₂γ : i₂ ⊆ γ := hle_γ i₂ (ZFSet.mem_sep.mpr ⟨hi₂, p₂, ha₂⟩)
      rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at h1
      rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at h2
      have hq1 := apply_eq_of_mem (isFunction_of_isFunc (S.emb i₁ hi₁ γ hγδ hi₁γ).isFunc) h1
      have hq2 := apply_eq_of_mem (isFunction_of_isFunc (S.emb i₂ hi₂ γ hγδ hi₂γ).isFunc) h2
      have hcomp := (S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr
        (by
          rw [hq1, hq2, heq]
          exact compat_refl (S.stage γ hγδ) (apply_mem_codomain hff ha₂))
      exact hBanti.2 _ ha₁ _ ha₂ hne hcomp
  have hRanti : (S.stage γ hγδ).IsAntichain (ran f) := by
    refine ⟨fun q hq ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hff.1 ha)).2,
      fun q₁ hq₁ q₂ hq₂ hne hcomp ↦ ?_⟩
    obtain ⟨a₁, ha₁⟩ := mem_ran.mp hq₁
    obtain ⟨a₂, ha₂⟩ := mem_ran.mp hq₂
    have ha₁B := (ZFSet.pair_mem_prod.mp (hff.1 ha₁)).1
    have ha₂B := (ZFSet.pair_mem_prod.mp (hff.1 ha₂)).1
    have hane : a₁ ≠ a₂ := fun e ↦ hne (by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hff) ha₁,
        ← apply_eq_of_mem (isFunction_of_isFunc hff) ha₂, e])
    obtain ⟨i₁, hi₁, p₁, hp₁, rfl, h1⟩ := hfr a₁ ha₁B
    obtain ⟨i₂, hi₂, p₂, hp₂, rfl, h2⟩ := hfr a₂ ha₂B
    rw [S.apply_P i₁ hi₁] at hp₁; rw [S.apply_P i₂ hi₂] at hp₂
    have hi₁γ : i₁ ⊆ γ := hle_γ i₁ (ZFSet.mem_sep.mpr ⟨hi₁, p₁, ha₁B⟩)
    have hi₂γ : i₂ ⊆ γ := hle_γ i₂ (ZFSet.mem_sep.mpr ⟨hi₂, p₂, ha₂B⟩)
    rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at h1
    rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at h2
    have hq1 := (apply_eq_of_mem (isFunction_of_isFunc (S.emb i₁ hi₁ γ hγδ hi₁γ).isFunc) h1).trans
      (apply_eq_of_mem (isFunction_of_isFunc hff) ha₁)
    have hq2 := (apply_eq_of_mem (isFunction_of_isFunc (S.emb i₂ hi₂ γ hγδ hi₂γ).isFunc) h2).trans
      (apply_eq_of_mem (isFunction_of_isFunc hff) ha₂)
    exact hBanti.2 _ ha₁B _ ha₂B hane
      ((S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr (by rwa [hq1, hq2]))
  exact hBunc (hasInjectionIn_trans hBm (ran_mem hfm) omega_mem
    ⟨f, hfm, ⟨⟨fun z hz ↦ by
      obtain ⟨a, ha, q, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩, hff.2⟩,
      fun x₁ hx₁ x₂ hx₂ y hy ↦ by
        obtain ⟨a, ha⟩ := mem_ran.mp hy
        exact hfinj.2 x₁ hx₁ x₂ hx₂ y (ZFSet.pair_mem_prod.mp (hff.1 ha)).2⟩⟩
    (hccc γ hγδ (ran f) (ran_mem hfm) hRanti))

end DirectSystem

end TopologyByExample.Forcing.CaptureTheta
