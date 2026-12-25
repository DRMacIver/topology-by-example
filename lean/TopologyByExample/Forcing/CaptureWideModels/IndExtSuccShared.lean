/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase

/-!
# Shared helpers for successor-step preservation of `IndExtState`

Provides reusable lemmas shared by `IndExtTree` (Case 1 `S`), `IndExtFan`
(`L`), and `IndExtBorel` (Case 2 `C_l ↾ B`):

1. `cast_sections_ies`, `cast_localizesIn_ies`, `cast_hasPosExt_ies`:
   transport trace properties across equal transitive models.
2. `forcingPoset_ext_ies`: extensionality for `ForcingPoset`.
3. `pair_stage_poset_eq`: whenever `restrict f' δ = restrict f δ`, the stage
   poset `(I'.stage δ _).poset` equals `I.poset`.
4. `pair_succ_proj_generic`: restricting a generic `G'` of `I'.poset` to
   `I.poset.P` yields a generic `G` of `I.poset` with `M[G] ⊆ M[G']`.
5. `towerRO_of_readTableTower_eq`: extract `TowerRO S` from any
   `ReadTableTower s.middle c.X` matching `roPoset (S.iters n).poset`,
   `roProjGraph (S.emb n k)`, and `iterZName S n`.
6. `modelParams_of_succ`: restrict `ModelParams S' gm` to `ModelParams S gm`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CreatureQSet
open CaptureBorelStep ZFFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Model-equality transport helpers -/

/-- Transport `CaptureTraces.Sections` across equal transitive models. -/
theorem cast_sections_ies {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {X : ZFSet.{u}} (h : W₁ = W₂) (hs : CaptureTraces.Sections W₁ X) :
    CaptureTraces.Sections W₂ X := by
  subst h; exact hs

/-- Transport `LocalizesIn` across equal transitive models. -/
@[nolint unusedArguments]
theorem cast_localizesIn_ies {M W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel W₁] [TransitiveModel W₂]
    {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop}
    (h : W₁ = W₂) (hl : LocalizesIn 𝒲 𝓑 M W₁) :
    LocalizesIn 𝒲 𝓑 M W₂ := by
  subst h; exact hl

/-- Transport `HasPosExt` across equal transitive models. -/
theorem cast_hasPosExt_ies {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {X : ZFSet.{u}} (h : W₁ = W₂) (hp : HasPosExt W₁ X) :
    HasPosExt W₂ X := by
  subst h; exact hp

/-- Extensionality for `ForcingPoset` on `P`, `le`, `one`. -/
theorem forcingPoset_ext_ies {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (hP : P.P = Q.P) (hL : P.le = Q.le) (h1 : P.one = Q.one) :
    P = Q := by
  cases P; cases Q
  dsimp only at hP hL h1
  subst hP; subst hL; subst h1; rfl

/-! ### 2. Stage poset equality and generic decomposition at a successor step -/

/-- If `I' : PairIter C B f' (insert δ δ)` and `I : PairIter C B f δ` agree on
all coordinates `< δ`, then `(I'.stage δ _).poset = I.poset`. -/
theorem pair_stage_poset_eq {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f f' : ZFSet.{u}}
    (I : PairIter C B f δ) (I' : PairIter C B f' (insert δ δ))
    (hres : restrict f' δ = restrict f δ) :
    (I'.stage δ (ZFSet.mem_insert _ _)).poset = I.poset := by
  have hlt : ∀ l ∈ δ, apply f' l = apply f l := fun l hl ↦ by
    have hm := pair_apply_mem I.fn (I.domain hl)
    have h2 : ZFSet.pair l (apply f l) ∈ restrict f' δ := by
      rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem I'.fn (mem_restrict.mp h2).1
  refine forcingPoset_ext_ies rfl ?_ rfl
  refine ZFSet.ext fun z ↦ ?_
  change z ∈ (I'.stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ I.rel
  unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
      pairExtends_congr_lt (fun l hl ↦ hlt l hl) (mem_pool.mp hv)

/-- Restricting a generic filter `G'` of `I'.poset` (at cut `insert δ δ`) to
`I.poset.P` (at cut `δ`) yields a generic filter `G` of `I.poset` with
`M[G] ⊆ M[G']`. -/
theorem pair_succ_proj_generic {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f f' : ZFSet.{u}}
    (I : PairIter C B f δ) (I' : PairIter C B f' (insert δ δ))
    (hres : restrict f' δ = restrict f δ)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric I'.poset G') :
    ∃ hG : IsGeneric I.poset { p | p ∈ I.poset.P ∧ p ∈ G' },
      (M.extend I.poset hG).carrier ⊆ (M.extend I'.poset hG').carrier := by
  have heq := pair_stage_poset_eq I I' hres
  let J := I'.stage δ (ZFSet.mem_insert _ _)
  have hsub : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hgJ : IsGeneric J.poset (I'.projFilter J G') := I'.projFilter_generic J hsub hG'
  have hfeq : { p | p ∈ I.poset.P ∧ p ∈ G' } = I'.projFilter J G' := by
    ext p; constructor
    · rintro ⟨hpP, hpG⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have hup : u ∈ C.pool (insert δ δ) := mem_pool.mpr ((mem_pool.mp hu).mono hsub)
      refine ⟨hpP, ZFSet.pair a u, hpG, ?_⟩
      rw [PairIter.apply_cutGraph I' J hsub ha hup, (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      exact J.poset.le_refl _ hpP
    · rintro ⟨hpP, q, hqG, hqle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG)
      rw [PairIter.apply_cutGraph I' J hsub hb hv] at hqle
      have hrv : C.Valid (insert δ δ) (restrict v δ) :=
        ((mem_pool.mp hv).cut J.mem).mono hsub
      have hqr : I'.poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v δ)) :=
        I'.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B.le_refl b hb,
          I'.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩
      have hrG : ZFSet.pair b (restrict v δ) ∈ G' :=
        hG'.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩) hqr
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have h1 := J.le_iff.mp hqle
      have hI'le : I'.poset.Le (ZFSet.pair b (restrict v δ)) (ZFSet.pair a u) :=
        I'.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha,
          mem_pool.mpr ((mem_pool.mp hu).mono hsub), h1.2.2.2.2.1, h1.2.2.2.2.2⟩
      exact ⟨hpP, hG'.upward hrG
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩) hI'le⟩
  have haux : ∀ {Q₁ Q₂ : ForcingPoset M.carrier} {H₁ H₂ : Set ZFSet.{u}},
      Q₁ = Q₂ → H₁ = H₂ → IsGeneric Q₂ H₂ → IsGeneric Q₁ H₁ := by
    rintro _ _ _ _ rfl rfl; exact id
  have hG : IsGeneric I.poset { p | p ∈ I.poset.P ∧ p ∈ G' } := haux heq.symm hfeq hgJ
  refine ⟨hG, ?_⟩
  have hsubJ : (M.extend J.poset hgJ).carrier ⊆ (M.extend I'.poset hG').carrier :=
    projImage_ext_sub (I'.hasProjection_cut J hsub) hG'
  have hceq : (M.extend I.poset hG).carrier = (M.extend J.poset hgJ).carrier := by
    have aux : ∀ {Q₁ Q₂ : ForcingPoset M.carrier} {H₁ H₂ : Set ZFSet.{u}}
        (hQ : Q₁ = Q₂) (hH : H₁ = H₂) (h1 : IsGeneric Q₁ H₁) (h2 : IsGeneric Q₂ H₂),
        (M.extend Q₁ h1).carrier = (M.extend Q₂ h2).carrier := by
      rintro _ _ _ _ rfl rfl _ _; rfl
    exact aux heq.symm hfeq hG hgJ
  rw [hceq]; exact hsubJ

/-! ### 3. `TowerRO` extraction from a matching `ReadTableTower` -/

/-- Helper: transport `TowerRO` fields across `P₁ = P₂`, `Q₁ = Q₂`, `g₁ = g₂`, `z₁ = z₂`. -/
theorem cast_tower_quot {M : CTM.{u}} {X : ZFSet.{u}} {k : ℕ} {G : Set ZFSet.{u}}
    {P₁ P₂ Q₁ Q₂ : ForcingPoset M.carrier} {g₁ g₂ : ZFSet.{u}}
    (hP : P₁ = P₂) (hQ : Q₁ = Q₂) (hg : g₁ = g₂)
    (h1 : IsGeneric P₁ G) (h2 : IsGeneric P₂ G)
    (hp1 : HasProjection P₁ Q₁ g₁) (hp2 : HasProjection P₂ Q₂ g₂)
    (h : ∃ e ∈ (M.extend P₁ h1).carrier,
      ZFSet.IsFunc (positives (M.extend P₁ h1).carrier X (zfNat k))
        (quotientCarrier P₁ Q₁ g₁ G) e ∧
      ∀ A ∈ positives (M.extend P₁ h1).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend P₁ h1).carrier X (zfNat k),
          (quotientPoset P₁ Q₁ g₁ hp1 h1).Compat (apply e A) (apply e B) →
          Positive (M.extend P₁ h1).carrier X (zfNat k) (A ∩ B)) :
    ∃ e ∈ (M.extend P₂ h2).carrier,
      ZFSet.IsFunc (positives (M.extend P₂ h2).carrier X (zfNat k))
        (quotientCarrier P₂ Q₂ g₂ G) e ∧
      ∀ A ∈ positives (M.extend P₂ h2).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend P₂ h2).carrier X (zfNat k),
          (quotientPoset P₂ Q₂ g₂ hp2 h2).Compat (apply e A) (apply e B) →
          Positive (M.extend P₂ h2).carrier X (zfNat k) (A ∩ B) := by
  subst hP; subst hQ; subst hg; exact h

/-- Construct `TowerRO S` from any `ReadTableTower s.middle c.X` whose
`order`, `forget`, and `z_name` match `roPoset (S.iters n).poset`,
`roProjGraph (S.emb n k)`, and `iterZName S n`. -/
@[nolint defsWithUnderscore]
def towerRO_of_readTableTower_eq {S : RemapStageData s c P_tag δ}
    (T : ReadTableTower s.middle c.X)
    (hord : ∀ n, T.order n = roPoset (S.iters n).poset)
    (hfor : ∀ n k, T.forget n k = roProjGraph (S.emb n k))
    (hz : ∀ n, T.z_name n = iterZName S n) :
    TowerRO S where
  quotient := fun n G hG k ↦
    cast_tower_quot (hord n) (hord (n + k)) (hfor n k) ((hord n).symm ▸ hG) hG
      (T.proj n k) (hasProjection_roProj (S.emb n k)) (T.quotient n G ((hord n).symm ▸ hG) k)
  code_nonpos_false := fun n k G₀ hG₀ C D hCm hCD hnp G₁ hG₁ hproj ↦ by
    have hG₀' : IsGeneric (T.order n) G₀ := (hord n).symm ▸ hG₀
    have hG₁' : IsGeneric (T.order (n + k)) G₁ := (hord (n + k)).symm ▸ hG₁
    have h := T.code_nonpos_false n k G₀ hG₀' C D
    have hP := hord n; have hQ := hord (n + k); have hg := hfor n k; have hz' := hz (n + k)
    have aux : ∀ {P₁ P₂ Q₁ Q₂ : ForcingPoset s.middle.carrier} {g₁ g₂ z₁ z₂ : ZFSet.{u}}
        (_ : P₁ = P₂) (_ : Q₁ = Q₂) (_ : g₁ = g₂) (_ : z₁ = z₂)
        (h0a : IsGeneric P₁ G₀) (h0b : IsGeneric P₂ G₀)
        (h1a : IsGeneric Q₁ G₁) (h1b : IsGeneric Q₂ G₁),
        (C ∈ (s.middle.extend P₁ h0a).carrier →
          HasEval (s.middle.extend P₁ h0a).carrier c.X (zfNat k) C D →
          ¬ Positive (s.middle.extend P₁ h0a).carrier c.X (zfNat k) D →
          projImage P₁ g₁ G₁ = G₀ →
          ¬ evalCodeOn (s.middle.extend Q₁ h1a).carrier k C (dropFirst n k (val G₁ z₁))) →
        (C ∈ (s.middle.extend P₂ h0b).carrier →
          HasEval (s.middle.extend P₂ h0b).carrier c.X (zfNat k) C D →
          ¬ Positive (s.middle.extend P₂ h0b).carrier c.X (zfNat k) D →
          projImage P₂ g₂ G₁ = G₀ →
          ¬ evalCodeOn (s.middle.extend Q₂ h1b).carrier k C (dropFirst n k (val G₁ z₂))) := by
      rintro _ _ _ _ _ _ _ _ rfl rfl rfl rfl _ _ _ _; exact id
    exact aux hP hQ hg hz' hG₀' hG₀ hG₁' hG₁
      (fun hc hb hn hp ↦ h hc hb hn G₁ hG₁' hp) hCm hCD hnp hproj
  code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hCB hpos ↦ by
    have hG₀' : IsGeneric (T.order n) G₀ := (hord n).symm ▸ hG₀
    have h := T.code_pos_mem_quotient n k G₀ hG₀' C B
    have aux : ∀ {P₁ P₂ Q₁ Q₂ : ForcingPoset s.middle.carrier} {g₁ g₂ z₁ z₂ : ZFSet.{u}}
        (_ : P₁ = P₂) (_ : Q₁ = Q₂) (_ : g₁ = g₂) (_ : z₁ = z₂)
        (h0a : IsGeneric P₁ G₀) (h0b : IsGeneric P₂ G₀),
        (C ∈ (s.middle.extend P₁ h0a).carrier →
          HasEval (s.middle.extend P₁ h0a).carrier c.X (zfNat k) C B →
          Positive (s.middle.extend P₁ h0a).carrier c.X (zfNat k) B →
          ∃ r ∈ quotientCarrier P₁ Q₁ g₁ G₀,
            ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric Q₁ G₁),
              r ∈ G₁ → projImage P₁ g₁ G₁ = G₀ →
              evalCodeOn (s.middle.extend Q₁ hG₁).carrier k C (dropFirst n k (val G₁ z₁))) →
        (C ∈ (s.middle.extend P₂ h0b).carrier →
          HasEval (s.middle.extend P₂ h0b).carrier c.X (zfNat k) C B →
          Positive (s.middle.extend P₂ h0b).carrier c.X (zfNat k) B →
          ∃ r ∈ quotientCarrier P₂ Q₂ g₂ G₀,
            ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric Q₂ G₁),
              r ∈ G₁ → projImage P₂ g₂ G₁ = G₀ →
              evalCodeOn (s.middle.extend Q₂ hG₁).carrier k C (dropFirst n k (val G₁ z₂))) := by
      rintro _ _ _ _ _ _ _ _ rfl rfl rfl rfl _ _; exact id
    exact aux (hord n) (hord (n + k)) (hfor n k) (hz (n + k)) hG₀' hG₀ h hCm hCB hpos
  read_cond := fun n hn q hq G₀ hG₀ ↦ by
    have hG₀' : IsGeneric (T.order 0) G₀ := (hord 0).symm ▸ hG₀
    have aux : ∀ {P₁ P₂ Q₁ Q₂ : ForcingPoset s.middle.carrier} {g₁ g₂ z₁ z₂ : ZFSet.{u}}
        (_ : P₁ = P₂) (_ : Q₁ = Q₂) (_ : g₁ = g₂) (_ : z₁ = z₂)
        (h0a : IsGeneric P₁ G₀) (h0b : IsGeneric P₂ G₀),
        (q ∈ Q₁.P → ∃ C ∈ (s.middle.extend P₁ h0a).carrier,
          C ⊆ codeBase (zfNat n) ∧
          (∃ B ∈ (s.middle.extend P₁ h0a).carrier,
            HasEval (s.middle.extend P₁ h0a).carrier
              (cantorRealsIn (s.middle.extend P₁ h0a).carrier) (zfNat n) C B) ∧
          ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q₁ G),
            projImage P₁ g₁ G = G₀ →
            (q ∈ G ↔ evalCodeOn (s.middle.extend Q₁ hG).carrier n C (val G z₁))) →
        (q ∈ Q₂.P → ∃ C ∈ (s.middle.extend P₂ h0b).carrier,
          C ⊆ codeBase (zfNat n) ∧
          (∃ B ∈ (s.middle.extend P₂ h0b).carrier,
            HasEval (s.middle.extend P₂ h0b).carrier
              (cantorRealsIn (s.middle.extend P₂ h0b).carrier) (zfNat n) C B) ∧
          ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q₂ G),
            projImage P₂ g₂ G = G₀ →
            (q ∈ G ↔ evalCodeOn (s.middle.extend Q₂ hG).carrier n C (val G z₂))) := by
      rintro _ _ _ _ _ _ _ _ rfl rfl rfl rfl _ _; exact id
    have hfor0 : T.forget 0 n = roProjGraph (S.emb 0 n) := hfor 0 n
    have hordn : T.order n = roPoset (S.iters n).poset := hord n
    exact aux (hord 0) hordn hfor0 (hz n) hG₀' hG₀ (fun h ↦ T.read_cond n hn q h G₀ hG₀') hq
  read_tab := fun n hn G₀ hG₀ ↦ by
    have hG₀' : IsGeneric (T.order 0) G₀ := (hord 0).symm ▸ hG₀
    have aux : ∀ {P₁ P₂ Q₁ Q₂ : ForcingPoset s.middle.carrier} {g₁ g₂ z₁ z₂ : ZFSet.{u}}
        (_ : P₁ = P₂) (_ : Q₁ = Q₂) (_ : g₁ = g₂) (_ : z₁ = z₂)
        (h0a : IsGeneric P₁ G₀) (h0b : IsGeneric P₂ G₀),
        (∃ f_read ∈ (s.middle.extend P₁ h0a).carrier,
          ZFSet.IsFunc Q₁.P
            (powersetIn (s.middle.extend P₁ h0a).carrier (codeBase (zfNat n))) f_read ∧
          (∀ q ∈ Q₁.P, ∃ B ∈ (s.middle.extend P₁ h0a).carrier,
            HasEval (s.middle.extend P₁ h0a).carrier
              (cantorRealsIn (s.middle.extend P₁ h0a).carrier) (zfNat n) (apply f_read q) B) ∧
          ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q₁ G),
            projImage P₁ g₁ G = G₀ →
            ∀ q ∈ Q₁.P, q ∈ G ↔
              evalCodeOn (s.middle.extend Q₁ hG).carrier n (apply f_read q) (val G z₁)) →
        (∃ f_read ∈ (s.middle.extend P₂ h0b).carrier,
          ZFSet.IsFunc Q₂.P
            (powersetIn (s.middle.extend P₂ h0b).carrier (codeBase (zfNat n))) f_read ∧
          (∀ q ∈ Q₂.P, ∃ B ∈ (s.middle.extend P₂ h0b).carrier,
            HasEval (s.middle.extend P₂ h0b).carrier
              (cantorRealsIn (s.middle.extend P₂ h0b).carrier) (zfNat n) (apply f_read q) B) ∧
          ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q₂ G),
            projImage P₂ g₂ G = G₀ →
            ∀ q ∈ Q₂.P, q ∈ G ↔
              evalCodeOn (s.middle.extend Q₂ hG).carrier n (apply f_read q) (val G z₂)) := by
      rintro _ _ _ _ _ _ _ _ rfl rfl rfl rfl _ _; exact id
    have hfor0 : T.forget 0 n = roProjGraph (S.emb 0 n) := hfor 0 n
    have hordn : T.order n = roPoset (S.iters n).poset := hord n
    exact aux (hord 0) hordn hfor0 (hz n) hG₀' hG₀ (T.read_tab n hn G₀ hG₀')

/-! ### 4. Restricting `ModelParams` from `insert δ δ` to `δ` -/

/-- If `S' : RemapStageData s c P_tag (insert δ δ)` extends `S` with
`S.kinds = restrict S'.kinds δ` and `S.books n = restrict (S'.books n) δ`,
then any `GoodCutModel` containing `S'`'s parameters also contains `S`'s
parameters. -/
theorem modelParams_of_succ {θ : ZFSet.{u}} {gm : GoodCutModel s θ}
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params params' : ZFSet.{u}}
    (mp' : ModelParams S' params' gm)
    (hδ_mem : δ ∈ gm.M₀)
    (hkinds : S.kinds = restrict S'.kinds δ)
    (hbooks : ∀ n, S.books n = restrict (S'.books n) δ)
    (hparams : params = restrict params' δ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ) :
    ModelParams S params gm := by
  have hθM : θ ∈ s.middle.carrier := subset_genericExtension _ s.generic.one_mem gm.theta_mem
  have hθReg : IsRegularCardinalIn s.middle.carrier θ := mp'.theta_reg_M
  have h1θ : aleph1In s.middle.carrier ∈ θ := mp'.aleph1_lt_theta
  have h1_0 : aleph1In s.ground.carrier ∈ θ := by
    have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
      fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel h1_0 hδ_mem
  have hHT := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn s.middle.carrier θ } :=
    fun _ _ hu hv ↦ hHT _ hu hv
  have hres_M₀ : ∀ {f : ZFSet.{u}}, f ∈ gm.M₀ → restrict f δ ∈ gm.M₀ := fun {f} hf ↦ by
    have hHT0 := heredCardLtIn_isTransitive gm.theta_mem gm.theta_reg.1
    have hT₀ : IsTransitiveClass { z | z ∈ heredCardLtIn s.ground.carrier θ } :=
      fun _ _ hu hv ↦ hHT0 _ hu hv
    have hfm := ((mem_heredCardLtIn gm.theta_mem gm.theta_reg.1).mp (gm.M₀_elem.2.2.1 hf)).1
    have hδm := ((mem_heredCardLtIn gm.theta_mem gm.theta_reg.1).mp (gm.M₀_elem.2.2.1 hδ_mem)).1
    refine elemSubmodel_sep_mem gm.M₀_elem.2.2 hHT0
      (φ := .ex (.ex (.and (isPair 1 0 2) (.mem 1 3))))
      (ρ := fun _ ↦ δ) (fun _ ↦ hδ_mem) hf
      (subset_mem_heredCardLtIn_of_mem gm.theta_mem gm.theta_reg.1
        (restrict_mem hfm hδm) (gm.M₀_elem.2.2.1 hf) (fun _ h ↦ (mem_restrict.mp h).1))
      (fun _ h ↦ (mem_restrict.mp h).1)
      fun z hz ↦ by
        rw [mem_restrict]
        simp only [realize_ex, realize_and, realize_mem, Set.mem_ofPred_eq,
          envCons_zero, envCons_succ]
        have hzH := hHT0 _ (gm.M₀_elem.2.2.1 hf) hz
        constructor
        · rintro ⟨-, i, hi, v, heq⟩
          have hp := heq ▸ hzH
          have hiH := hHT0 _ (hHT0 _ hp (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
          have hvH := hHT0 _ (hHT0 _ hp (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_pair.mpr (.inr rfl))
          exact ⟨i, hiH, v, hvH, (realize_isPair hT₀ hzH).mpr heq, hi⟩
        · rintro ⟨i, -, v, -, hp, hi⟩
          exact ⟨hz, i, hi, v, (realize_isPair hT₀ hzH).mp hp⟩
  have hP_N : ∀ n, (S.iters n).poset.P ∈ gm.middleSubmodel := fun n ↦ by
    have hPm : (S.iters n).poset.P ∈ s.middle.carrier := (S.iters n).poset.P_mem
    have hsub : (S.iters n).poset.P ⊆ (S'.iters n).poset.P := fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩
    have hPH : (S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (mp'.elem.2.2.1 (mp'.iterP_mem n)) hsub
    refine elemSubmodel_sep_mem mp'.elem.2.2 hHT
      (φ := .ex (.ex (.and (isPair 1 0 2) (.all (.imp (.mem 0 1)
        (.ex (.ex (.and (isPair 1 0 2) (.mem 1 6)))))))))
      (ρ := fun _ ↦ δ) (fun _ ↦ hδN) (mp'.iterP_mem n) hPH hsub fun p hp ↦ ?_
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have hpH := hHT _ (mp'.elem.2.2.1 (mp'.iterP_mem n)) hp
    have haH := hHT _ (hHT _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have huH := hHT _ (hHT _ hpH (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
    simp only [realize_ex, realize_and, realize_all, realize_imp, realize_mem,
      Set.mem_ofPred_eq, envCons_zero, envCons_succ]
    constructor
    · intro hpS
      obtain ⟨a', -, u', huS, heq'⟩ := ZFSet.mem_prod.mp hpS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      refine ⟨a, haH, u, huH, (realize_isPair hT hpH).mpr rfl, fun z hz hz_u ↦ ?_⟩
      obtain ⟨l, hl, v, hv, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp huS).sub hz_u)
      have hlH := hHT _ (hHT _ hz (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have hvH := hHT _ (hHT _ hz (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
      exact ⟨l, hlH, v, hvH, (realize_isPair hT hz).mpr rfl,
        (mem_pool.mp huS).bound (mem_dom.mpr ⟨v, hz_u⟩)⟩
    · rintro ⟨a', -, u', -, hpp, hbd⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((realize_isPair hT hpH).mp hpp)
      have hdom_sub : dom u ⊆ δ := fun l hl ↦ by
        obtain ⟨v, hv⟩ := mem_dom.mp hl
        have hzH := hHT _ huH hv
        obtain ⟨l', _, v', _, hlv, hl'δ⟩ := hbd _ hzH hv
        exact (ZFSet.pair_inj.mp ((realize_isPair hT hzH).mp hlv)).1 ▸ hl'δ
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub,
        (mem_pool.mp hu).fn, hdom_sub, (mem_pool.mp hu).pattern⟩⟩
  refine ⟨mp'.elem, mp'.theta_reg_M, mp'.aleph1_lt_theta, hδ_mem,
    hkinds ▸ hres_M₀ mp'.kinds_mem, fun n ↦ hbooks n ▸ hres_M₀ (mp'.books_mem n),
    hparams ▸ hres_M₀ mp'.params_mem,
    mp'.X_mem, mp'.forest_mem, mp'.pow_X_H, hP_N, ?_, mp'.baseP_mem, mp'.baseLe_mem,
    mp'.threads_gen⟩
  · intro n
    have hLe_eq : (S.iters n).poset.le =
        ZFSet.sep (fun z ↦ ∃ p ∈ (S.iters n).poset.P, ∃ q ∈ (S.iters n).poset.P,
          z = ZFSet.pair p q) (S'.iters n).poset.le := by
      ext z; simp only [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨p, hp, q, hq, hzeq, _⟩ := ZFSet.mem_pairSep.mp hz
        subst hzeq
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
        have h1 := (S.iters n).le_iff.mp hz
        have hsub : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
        have hlt : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
          have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
          have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
            rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
          exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
        refine ⟨(S'.iters n).le_iff.mpr ⟨h1.1, mem_pool.mpr ((mem_pool.mp h1.2.1).mono hsub),
          h1.2.2.1, mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).mono hsub), h1.2.2.2.2.1,
          (pairExtends_congr_lt hlt (mem_pool.mp h1.2.2.2.1)).mpr h1.2.2.2.2.2⟩,
          ZFSet.pair a u, hp, ZFSet.pair b v, hq, rfl⟩
      · rintro ⟨hz, p, hp, q, hq, rfl⟩
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
        have h1 := (S'.iters n).le_iff.mp hz
        have hlt : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
          have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
          have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
            rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
          exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
        exact (S.iters n).le_iff.mpr ⟨ha, hu, hb, hv, h1.2.2.2.2.1,
          (pairExtends_congr_lt hlt (mem_pool.mp hv)).mp h1.2.2.2.2.2⟩
    rw [hLe_eq]
    have hLeH : ZFSet.sep (fun z ↦ ∃ p ∈ (S.iters n).poset.P, ∃ q ∈ (S.iters n).poset.P,
          z = ZFSet.pair p q) (S'.iters n).poset.le ∈ heredCardLtIn s.middle.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (hLe_eq ▸ (S.iters n).poset.le_mem)
        (mp'.elem.2.2.1 (mp'.iterLe_mem n)) ZFSet.sep_subset
    exact elemSubmodel_sep_mem mp'.elem.2.2 hHT
      (φ := .bex 1 (.bex 2 (isPair 1 0 2)))
      (ρ := fun _ ↦ (S.iters n).poset.P) (fun _ ↦ hP_N n) (mp'.iterLe_mem n) hLeH
      ZFSet.sep_subset fun z hz ↦ by
        rw [ZFSet.mem_sep]
        have hzH := hHT _ (mp'.elem.2.2.1 (mp'.iterLe_mem n)) hz
        simp only [realize_bex, Set.mem_ofPred_eq, envCons_succ]
        constructor
        · rintro ⟨-, p, hp, q, hq, heq⟩
          exact ⟨p, hHT _ (mp'.elem.2.2.1 (hP_N n)) hp, hp,
            q, hHT _ (mp'.elem.2.2.1 (hP_N n)) hq, hq, (realize_isPair hT hzH).mpr heq⟩
        · rintro ⟨p, _, hp, q, _, hq, heq⟩
          exact ⟨hz, p, hp, q, hq, (realize_isPair hT hzH).mp heq⟩

end TopologyByExample.Forcing.CaptureWideModels
