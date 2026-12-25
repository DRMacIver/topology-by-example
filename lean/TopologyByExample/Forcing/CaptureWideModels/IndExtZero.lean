/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtState
public import TopologyByExample.Forcing.CaptureTraces.SectionProperty
public import TopologyByExample.Forcing.CaptureWideModels.WidePresent

/-!
# `TowerRO`, `IndExtState`, and the `δ = ∅` base case for `2 Q S`

Defines the exact cast-free inductive state maintained along the `ω₂`-length
wide iteration over `s : WideSource` with ground construction
`c : Construction s.ground.carrier`:

1. `TowerRO S`: the 5 remaining `ReadTableTower` obligations on
   `S : RemapStageData s c P_tag δ` (`quotient`, `code_nonpos_false`,
   `code_pos_mem_quotient`, `read_cond`, `read_tab`), with
   `TowerRO.toReadTableTower` yielding a `ReadTableTower s.middle c.X` whose
   `order n`, `forget n k`, and `z_name n` are definitionally
   `roPoset (S.iters n).poset`, `roProjGraph (S.emb n k)`, and `iterZName S n`.
2. `HasIndGen S θ` and `HasElemExt S θ`: Statements 2 and 3 of
   `notes/forcing/eight-models/extensions.md` formulated directly over
   `GoodCutModel s θ` and `IsElemGeneric`.
3. `IndExtState s c P_tag δ θ`: bundles `stage`, `towerRO`, `hasPosExt`,
   `sections`, `localizes`, `ind_gen`, and `elem_ext`.
4. `TowerRO.zero` and `IndExtState.zero`: unconditional `δ = ∅` base case
   derived from `baseTowerLift s c`, `CaptureTraces.sections`,
   `HasPosExt.of_construction`, and `s.fixed_closed`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Cast-free `TowerRO` wrapper on `RemapStageData` -/

/-- The five `ReadTableTower` fields not already implied by `RemapStageData`
and `BaseEmbed`, expressed directly on `roPoset (S.iters n).poset`,
`roProjGraph (S.emb n k)`, and `iterZName S n` (no dependent-type casts). -/
@[nolint structureInType]
structure TowerRO (S : RemapStageData s c P_tag δ) : Type (u + 1) where
  /-- Quotient link mapping positive `k`-ary sets into the quotient poset. -/
  quotient : ∀ (n : ℕ) (G : Set ZFSet.{u})
    (hG : IsGeneric (roPoset (S.iters n).poset) G) (k : ℕ),
    ∃ e ∈ (s.middle.extend (roPoset (S.iters n).poset) hG).carrier,
      ZFSet.IsFunc
        (positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k))
        (quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G) e ∧
      ∀ A ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
        ∀ B ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
          (quotientPoset (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
            (roProjGraph (S.emb n k)) (hasProjection_roProj (S.emb n k)) hG).Compat
            (apply e A) (apply e B) →
          Positive (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k) (A ∩ B)
  /-- Non-positive Borel codes never hold at the fresh tail tuple. -/
  code_nonpos_false : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
    C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
    HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
    ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
    ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
      projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
      ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
        (dropFirst n k (val G₁ (iterZName S (n + k))))
  /-- Positive Borel codes are forced on the fresh tail tuple by a quotient condition. -/
  code_pos_mem_quotient : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
    C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
    HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
    Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
    ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
        (roProjGraph (S.emb n k)) G₀,
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        r ∈ G₁ →
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k))))
  /-- Individual condition reading by a Cantor code in `W₀`. -/
  read_cond : ∀ (n : ℕ), 0 < n → ∀ (q : ZFSet.{u}),
    q ∈ (roPoset (S.iters n).poset).P → ∀ (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
    ∃ C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
      C ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) C B) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
        (q ∈ G ↔ evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n C
          (val G (iterZName S n)))
  /-- Uniform internal condition-reading table on `(roPoset (S.iters n).poset).P` in `W₀`. -/
  read_tab : ∀ (n : ℕ), 0 < n → ∀ (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
    ∃ f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
      ZFSet.IsFunc (roPoset (S.iters n).poset).P
        (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ (roPoset (S.iters n).poset).P,
        ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
          HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
            (zfNat n) (apply f_read q) B) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (roPoset (S.iters n).poset) G),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G = G₀ →
        ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G ↔
          evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG).carrier n
            (apply f_read q) (val G (iterZName S n))

/-- Assemble a `ReadTableTower s.middle c.X` with definitionally equal
`order`, `forget`, and `z_name` from `S` and `R : TowerRO S`. -/
def TowerRO.toReadTableTower {S : RemapStageData s c P_tag δ} (R : TowerRO S) :
    ReadTableTower s.middle c.X where
  toStrongThetaTower := S.limit_strongThetaTower R.quotient
  X_mem := s.ground_sub c.mem_X
  X_sub_cantor := (baseTowerLift s c).X_sub_cantor
  z_name := iterZName S
  z_isName := iterZName_isName S
  z_mem_tuples := fun n _ hH ↦ iterZName_mem_tuples S n hH
  z_dropLast := fun n k _ hH ↦ iterZName_dropLast S n k hH
  code_nonpos_false := R.code_nonpos_false
  code_pos_mem_quotient := R.code_pos_mem_quotient
  forget_add_zero := fun m _ hq ↦ S.apply_roProj_zero m hq
  forget_comp := fun m n k _ hq ↦ S.apply_roProj_comp m n k hq
  read_cond := R.read_cond
  read_tab := R.read_tab

/-! ### 2. Statements 2 & 3 over `GoodCutModel` and `IndExtState` -/

/-- Projection compatibility between two elementary generic filters on
`(S.iters n).poset` and `(S.iters (n + k)).poset`. -/
def ExtendsElem (S : RemapStageData s c P_tag δ) (n k : ℕ) (N : ZFSet.{u})
    (G_n G_nk : Set ZFSet.{u}) : Prop :=
  ∀ p ∈ (S.iters n).poset.P, p ∈ N →
    (p ∈ G_n ↔ ∃ q ∈ G_nk, (S.iters (n + k)).poset.Le q (apply (S.emb n k).fn p))

/-- Membership in `G_x` on the base cut `0` agrees with `On (zfNat n) x`. -/
def MatchesBase (_S : RemapStageData s c P_tag δ) (n : ℕ) (N x : ZFSet.{u})
    (G_x : Set ZFSet.{u}) : Prop :=
  ∀ a ∈ (extraZeroLift s c n).P, a ∈ N → (ZFSet.pair a ∅ ∈ G_x ↔ On (zfNat n) x a)

/-- Bundled elementarity and parameter-membership data for a `GoodCutModel`
at cut `δ` of `S : RemapStageData s c P_tag δ`. -/
structure ModelParams (S : RemapStageData s c P_tag δ) (params : ZFSet.{u}) {θ : ZFSet.{u}}
    (gm : GoodCutModel s θ) : Prop where
  /-- Countable elementarity of `N := gm.middleSubmodel` in `H(θ)^{s.middle}`. -/
  elem : IsCountableElemSubmodel s.middle.carrier gm.middleSubmodel
    (heredCardLtIn s.middle.carrier θ)
  /-- Regularity of `θ` in `s.middle.carrier`. -/
  theta_reg_M : IsRegularCardinalIn s.middle.carrier θ
  /-- `aleph1In s.middle.carrier ∈ θ`. -/
  aleph1_lt_theta : aleph1In s.middle.carrier ∈ θ
  /-- `δ ∈ gm.M₀`. -/
  delta_mem : δ ∈ gm.M₀
  /-- `S.kinds ∈ gm.middleSubmodel`. -/
  kinds_mem : S.kinds ∈ gm.middleSubmodel
  /-- Every book `S.books n ∈ gm.middleSubmodel`. -/
  books_mem : ∀ n, S.books n ∈ gm.middleSubmodel
  /-- Per-stage auxiliary parameter map (tree/fan/borel names) lies in `gm.middleSubmodel`. -/
  params_mem : params ∈ gm.middleSubmodel
  /-- `c.X ∈ gm.M₀`. -/
  X_mem : c.X ∈ gm.M₀
  /-- `c.J ∈ gm.M₀`. -/
  forest_mem : c.J ∈ gm.M₀
  /-- `𝒫^{s.middle}(c.X) ∈ H(θ)^{s.middle}` so `H(θ)` reflects countable covers of `c.X`. -/
  pow_X_H : TransitiveModel.powersetIn s.middle.carrier c.X ∈
    heredCardLtIn s.middle.carrier θ
  /-- `(S.iters n).poset.P ∈ gm.middleSubmodel`. -/
  iterP_mem : ∀ n, (S.iters n).poset.P ∈ gm.middleSubmodel
  /-- `(S.iters n).poset.le ∈ gm.middleSubmodel`. -/
  iterLe_mem : ∀ n, (S.iters n).poset.le ∈ gm.middleSubmodel
  /-- `(extraZeroLift s c n).P ∈ gm.middleSubmodel`. -/
  baseP_mem : ∀ n, (extraZeroLift s c n).P ∈ gm.middleSubmodel
  /-- `(extraZeroLift s c n).le ∈ gm.middleSubmodel`. -/
  baseLe_mem : ∀ n, (extraZeroLift s c n).le ∈ gm.middleSubmodel
  /-- `gm.threadsFilter` is `T₀`-generic over `gm.middleSubmodel`. -/
  threads_gen : IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter

/-- Statement 2 (`notes/forcing/eight-models/extensions.md`): for every
`GoodCutModel s θ` containing the stage parameters and every actual
`(S.iters 0).poset`-generic `G₀`, there exists a countable forbidden set
`V₀ ⊆ c.X` in `s.middle` (covering the vertices touched by `G₀` on `δ ∩ N`)
such that every tuple `x` of `n` distinct vertices in `c.X \ (N ∪ V₀)`
induces an `(S.iters n).poset`-generic filter `G_x ∈ s.middle[G₀]` over
`N := gm.middleSubmodel` extending `G₀ ∩ N` and matching `On (zfNat n) x`
on base conditions. -/
def IndGenAt (S : RemapStageData s c P_tag δ) {θ : ZFSet.{u}}
    (gm : GoodCutModel s θ) (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (S.iters 0).poset G₀) (V₀ : ZFSet.{u}) : Prop :=
  ∀ (n : ℕ) (x : ZFSet.{u}),
    x ∈ tuples s.middle.carrier c.X (zfNat n) →
    Distinct (zfNat n) x →
    CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
    CaptureVertices.Avoids (zfNat n) x V₀ →
    ∃ G_x : Set ZFSet.{u},
      (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        ∀ p, p ∈ G_x ↔ p ∈ g) ∧
      IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x ∧
      MatchesBase S n gm.middleSubmodel x G_x ∧
      (∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        (p ∈ G₀ ↔ ∃ q ∈ G_x,
          (S.iters n).poset.Le q (apply (S.emb 0 n).fn p)))

/-- Statement 2 predicate at stage `S`. -/
def HasIndGen (S : RemapStageData s c P_tag δ) (params : ZFSet.{u}) (θ : ZFSet.{u}) : Prop :=
  ∀ (gm : GoodCutModel s θ), ModelParams S params gm →
    ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        IndGenAt S gm G₀ hG₀ V₀

/-- Statement 3 body relative to a stage-0 generic `G₀` and its countable
forbidden set `V₀ ⊆ c.X` in `s.middle` (matching `IndGenAt`). -/
def ElemExtAt (S : RemapStageData s c P_tag δ) {θ : ZFSet.{u}}
    (gm : GoodCutModel s θ) (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric (S.iters 0).poset G₀) (V₀ : ZFSet.{u}) : Prop :=
  ∀ (n k : ℕ) (q : ZFSet.{u}),
    q ∈ (S.iters (n + k)).poset.P → q ∈ gm.middleSubmodel →
    ∀ (x : ZFSet.{u}),
      x ∈ tuples s.middle.carrier c.X (zfNat n) →
      Distinct (zfNat n) x →
      CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
      CaptureVertices.Avoids (zfNat n) x V₀ →
      ∀ (G_x : Set ZFSet.{u}),
        (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
          ∀ p, p ∈ G_x ↔ p ∈ g) →
        IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x →
        MatchesBase S n gm.middleSubmodel x G_x →
        ExtendsElem S 0 n gm.middleSubmodel G₀ G_x →
        (∀ r ∈ G_x,
          (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) q) →
        ∀ E₀ ∈ s.middle.carrier, E₀ ⊆ c.X → IsCountableIn s.middle.carrier E₀ →
          ∃ y ∈ tuples s.middle.carrier c.X (zfNat k),
            Distinct (zfNat k) y ∧
            CaptureVertices.Avoids (zfNat k) y E₀ ∧
            CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel ∧
            CaptureVertices.Avoids (zfNat k) y V₀ ∧
            (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) ∧
            ∃ G_xy : Set ZFSet.{u},
              (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
                ∀ p, p ∈ G_xy ↔ p ∈ g) ∧
              IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy ∧
              MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy ∧
              ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy ∧
              q ∈ G_xy ∧
              ExtendsElem S n k gm.middleSubmodel G_x G_xy

/-- Combined Statements 2 & 3 with a shared countable forbidden set
`V₀ ⊆ c.X` in `s.middle` covering the vertices touched by `G₀` on `δ ∩ N`. -/
def HasIndExt (S : RemapStageData s c P_tag δ) (params : ZFSet.{u}) (θ : ZFSet.{u}) : Prop :=
  ∀ (gm : GoodCutModel s θ), ModelParams S params gm →
    ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        IndGenAt S gm G₀ hG₀ V₀ ∧ ElemExtAt S gm G₀ hG₀ V₀

/-- The full inductive state at cut `δ ⊆ s.base.κ` for the `2 Q S` recursion. -/
structure IndExtState (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (δ θ : ZFSet.{u}) : Type (u + 1) where
  /-- Coherent `PairIter` tower with guide-preserving remapping. -/
  stage : RemapStageData s c P_tag δ
  /-- Auxiliary stage-parameter map on `δ` (`π_name`/`U_n`/`X_n`/`B_name`, etc.). -/
  params : ZFSet.{u}
  /-- `params` lies in `s.middle.carrier`. -/
  params_mem : params ∈ s.middle.carrier
  /-- `ReadTableTower` completion data on `roPoset (stage.iters n).poset`. -/
  towerRO : TowerRO stage
  /-- Statement 3 Borel-fiber equivalence in every stage-0 extension. -/
  hasPosExt : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (stage.iters 0).poset G₀),
    HasPosExt (s.middle.extend (stage.iters 0).poset hG₀).carrier c.X
  /-- `Sections` property in every stage-0 extension. -/
  sections : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (stage.iters 0).poset G₀),
    CaptureTraces.Sections (s.middle.extend (stage.iters 0).poset hG₀).carrier c.X
  /-- Ground-list localization in every stage-0 extension. -/
  localizes : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (stage.iters 0).poset G₀),
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (stage.iters 0).poset hG₀).carrier
  /-- Statements 2 & 3 over `GoodCutModel` with a shared countable forbidden set `V₀`. -/
  ind_ext : HasIndExt stage params θ

/-! ### 3. Base case `δ = ∅`: `TowerRO.zero` and `IndExtState.zero` -/

/-- Helper: every condition in `s.base.pool ∅` is `∅`. -/
theorem eq_empty_of_mem_pool_empty {u : ZFSet.{u}} (hu : u ∈ s.base.pool ∅) : u = ∅ :=
  ZFSet.ext fun z ↦
    ⟨fun hz ↦ by
        obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
        exact (ZFSet.notMem_empty l ((mem_pool.mp hu).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
     fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩

/-- Order isomorphism `extraZeroLift s c n ≃ ((RemapStageData.zero s c P_tag).iters n).poset`. -/
def baseIsoZero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (n : ℕ) :
    ForcingOrderIso (extraZeroLift s c n)
      ((RemapStageData.zero s c P_tag).iters n).poset :=
  let B₀ := extraZeroLift s c n
  let Q := ((RemapStageData.zero s c P_tag).iters n).poset
  let h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  let toFn := ZFSet.pairSep (fun a q ↦ q = ZFSet.pair a ∅) B₀.P Q.P
  let invFn := ZFSet.pairSep (fun q a ↦ q = ZFSet.pair a ∅) Q.P B₀.P
  have hto_m : toFn ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    exact pairSep_mem (by zfdef) B₀.P_mem Q.P_mem
  have hinv_m : invFn ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    exact pairSep_mem (by zfdef) Q.P_mem B₀.P_mem
  have hto_f : ZFSet.IsFunc B₀.P Q.P toFn :=
    ⟨Filling.pairSep_subset, fun a ha ↦
      ⟨ZFSet.pair a ∅, Filling.pair_mem_pairSep.mpr
        ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hinv_f : ZFSet.IsFunc Q.P B₀.P invFn :=
    ⟨Filling.pairSep_subset, fun q hq ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      have hu0 : u = ∅ := eq_empty_of_mem_pool_empty hu
      subst hu0
      exact ⟨a, Filling.pair_mem_pairSep.mpr ⟨hq, ha, rfl⟩,
        fun _ h ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp h).2.2).1.symm⟩⟩
  have hto_app : ∀ a ∈ B₀.P, apply toFn a = ZFSet.pair a ∅ := fun a ha ↦
    apply_eq_of_mem (isFunction_of_isFunc hto_f)
      (Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩)
  have hinv_app : ∀ a ∈ B₀.P, apply invFn (ZFSet.pair a ∅) = a := fun a ha ↦
    apply_eq_of_mem (isFunction_of_isFunc hinv_f)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, ha, rfl⟩)
  ForcingOrderIso.ofMutual hto_m hinv_m hto_f hinv_f
    (hto_app _ B₀.one_mem_P)
    (hinv_app _ B₀.one_mem_P)
    (fun a ha b hb hle ↦ by
      rw [hto_app a ha, hto_app b hb]
      exact (PairIter.zero_le_iff _ _).mpr hle)
    (fun q hq q' hq' hle ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq'
      have hu0 := eq_empty_of_mem_pool_empty hu
      have hv0 := eq_empty_of_mem_pool_empty hv
      subst hu0 hv0
      rw [hinv_app a ha, hinv_app b hb]
      exact (PairIter.zero_le_iff _ _).mp hle)
    (fun a ha ↦ by rw [hto_app a ha, hinv_app a ha])
    (fun q hq ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
      rw [hinv_app a ha, hto_app a ha])

/-- Helper: `baseIsoZero` agrees with `baseEmbedIter` on `extraZeroLift s c n`. -/
theorem apply_baseIsoZero_to (n : ℕ) {a : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) :
    apply (baseIsoZero s c P_tag n).toEmb.fn a = ZFSet.pair a ∅ := by
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  exact apply_eq_of_mem (isFunction_of_isFunc (baseIsoZero s c P_tag n).toEmb.isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩)

/-- Helper: `baseIsoZero` inverse recovers the base coordinate. -/
theorem apply_baseIsoZero_inv (n : ℕ) {a : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) :
    apply (baseIsoZero s c P_tag n).invEmb.fn (ZFSet.pair a ∅) = a := by
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  exact apply_eq_of_mem (isFunction_of_isFunc (baseIsoZero s c P_tag n).invEmb.isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, ha, rfl⟩)

/-- Helper: `baseIsoZero` commutes with `forgetZero` and `RemapStageData.zero.emb`. -/
theorem baseIsoZero_preimage_eq (n k : ℕ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric ((RemapStageData.zero s c P_tag).iters (n + k)).poset G) :
    projImage (extraZeroLift s c n) (forgetZero c n k)
      ((baseIsoZero s c P_tag (n + k)).toEmb.preimage G) =
    (baseIsoZero s c P_tag n).toEmb.preimage
      (((RemapStageData.zero s c P_tag).emb n k).preimage G) := by
  let S₀ := RemapStageData.zero s c P_tag
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  have hcomm : ∀ a ∈ (extraZeroLift s c n).P,
      apply (S₀.emb n k).fn (ZFSet.pair a ∅) =
        ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ := fun a ha ↦ by
    have h := baseEmbedIter_comm S₀ n k ha
    rw [apply_baseEmbedIter S₀ n ha,
      apply_baseEmbedIter S₀ (n + k)
        (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha)] at h
    exact h
  ext a; constructor
  · rintro ⟨ha, b, ⟨hb, hbG⟩, hle⟩
    rw [apply_baseIsoZero_to (n + k) hb] at hbG
    have hpull : (extraZeroLift s c (n + k)).Le b
        (apply (padRightEmbedLift s c n k).fn a) := by
      have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
      rw [hfn, apply_padZeroGraph c ha]
      exact (baseTowerLift s c).pull_cone n k b a hb ha hle
    have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
    refine ⟨ha, ?_⟩
    rw [apply_baseIsoZero_to n ha]
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, ?_⟩
    rw [hcomm a ha]
    exact hG.upward hbG (ZFSet.pair_mem_prod.mpr ⟨hpa, h0_pool⟩)
      ((PairIter.zero_le_iff _ _).mpr hpull)
  · rintro ⟨ha, _, hmem⟩
    rw [apply_baseIsoZero_to n ha, hcomm a ha] at hmem
    have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
    refine ⟨ha, apply (padRightEmbedLift s c n k).fn a,
      ⟨hpa, by rwa [apply_baseIsoZero_to (n + k) hpa]⟩, ?_⟩
    have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
    have hfe : apply (forgetZero c n k) (padRight n k a) = a :=
      (baseTowerLift s c).forget_embed n k a ha
    rw [hfn, apply_padZeroGraph c ha, hfe]
    exact (extraZeroLift s c n).le_refl a ha

/-- Helper: `val_iterZName` at `δ = ∅` matches `baseTowerLift.z_name` along `baseIsoZero`. -/
theorem val_iterZName_zero (n : ℕ)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset ((RemapStageData.zero s c P_tag).iters n).poset) H) :
    val H (iterZName (RemapStageData.zero s c P_tag) n) =
      val ((baseIsoZero s c P_tag n).toEmb.preimage
            (roPreFilter ((RemapStageData.zero s c P_tag).iters n).poset H))
        ((baseTowerLift s c).z_name n) := by
  let S₀ := RemapStageData.zero s c P_tag
  let G := roPreFilter (S₀.iters n).poset H
  obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH
  rw [← hHF, val_iterZName S₀ n hG]
  have heq : (baseEmbedIter S₀ n).preimage G = (baseIsoZero s c P_tag n).toEmb.preimage G := by
    ext a; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
    exact and_congr_right fun ha ↦ by
      rw [apply_baseEmbedIter S₀ n ha, apply_baseIsoZero_to n ha]
  rw [heq, roPreFilter_roFilter_eq hG]

/-- Helper: extension-carrier equality at `δ = ∅` between `roPoset (S₀.iters n).poset`
and `extraZeroLift s c n`. -/
theorem extend_zero_eq (n : ℕ)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset ((RemapStageData.zero s c P_tag).iters n).poset) H) :
    (s.middle.extend (roPoset ((RemapStageData.zero s c P_tag).iters n).poset) hH).carrier =
    (s.middle.extend (extraZeroLift s c n)
      ((baseIsoZero s c P_tag n).toEmb.preimage_isGeneric (roPreFilter_generic hH).1)).carrier := by
  let S₀ := RemapStageData.zero s c P_tag
  obtain ⟨hG, -, hCE⟩ := roPreFilter_generic hH
  exact hCE.symm.trans ((baseIsoZero s c P_tag n).extend_preimage_eq hG).symm

/-- Helper: every `b ∈ quotientCarrier` lifts to `roCone (b, ∅) ∈ quotientCarrier` at `δ = ∅`. -/
theorem roCone_mem_quotient_zero {n k : ℕ}
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset ((RemapStageData.zero s c P_tag).iters n).poset) H)
    {b : ZFSet.{u}} (hb : b ∈ (extraZeroLift s c (n + k)).P)
    (hbq : b ∈ quotientCarrier (extraZeroLift s c n) (extraZeroLift s c (n + k))
      (forgetZero c n k)
      ((baseIsoZero s c P_tag n).toEmb.preimage
        (roPreFilter ((RemapStageData.zero s c P_tag).iters n).poset H))) :
    roCone ((RemapStageData.zero s c P_tag).iters (n + k)).poset (ZFSet.pair b ∅) ∈
      quotientCarrier
        (roPoset ((RemapStageData.zero s c P_tag).iters n).poset)
        (roPoset ((RemapStageData.zero s c P_tag).iters (n + k)).poset)
        (roProjGraph ((RemapStageData.zero s c P_tag).emb n k)) H := by
  let S₀ := RemapStageData.zero s c P_tag
  let T₀ := baseTowerLift s c
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  let G := roPreFilter (S₀.iters n).poset H
  obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH
  let G₀ := (baseIsoZero s c P_tag n).toEmb.preimage G
  have hG₀ : IsGeneric (extraZeroLift s c n) G₀ :=
    (baseIsoZero s c P_tag n).toEmb.preimage_isGeneric hG
  have hbf : apply (forgetZero c n k) b ∈ G₀ :=
    ((mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp hbq).2
  have hpair : ZFSet.pair b ∅ ∈ (S₀.iters (n + k)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hb, h0_pool⟩
  have hfg_P : apply (forgetZero c n k) b ∈ (extraZeroLift s c n).P :=
    apply_mem_codomain (T₀.proj n k).func hb
  have hfg_pair : ZFSet.pair (apply (forgetZero c n k) b) ∅ ∈ (S₀.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hfg_P, h0_pool⟩
  have hfg_G : ZFSet.pair (apply (forgetZero c n k) b) ∅ ∈ G := by
    have hm := hbf.2; rwa [apply_baseIsoZero_to n hfg_P] at hm
  refine (mem_quotientCarrier (hπ := hasProjection_roProj (S₀.emb n k)) hH).mpr
    ⟨roCone_mem_ro hpair, ?_⟩
  rw [← hHF]
  refine ⟨apply_mem_codomain (hasProjection_roProj (S₀.emb n k)).func (roCone_mem_ro hpair),
    ZFSet.pair (apply (forgetZero c n k) b) ∅, hfg_G, ?_⟩
  rw [roProjGraph_apply (S₀.emb n k) (roCone_mem_ro hpair)]
  refine (mem_roProjFn (S₀.emb n k)).mpr ⟨hfg_pair, fun p' hp' hle ↦ ?_⟩
  obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
  have hu0 := eq_empty_of_mem_pool_empty hu'; subst hu0
  have hle' : (extraZeroLift s c n).Le a' (apply (forgetZero c n k) b) :=
    (PairIter.zero_le_iff _ _).mp hle
  obtain ⟨r, hr, hrb, hfg_r⟩ := (T₀.proj n k).lift b hb a' ha' hle'
  have hpull : (extraZeroLift s c (n + k)).Le r (apply (padRightEmbedLift s c n k).fn a') := by
    have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
    rw [hfn, apply_padZeroGraph c ha']
    exact T₀.pull_cone n k r a' hr ha' hfg_r
  have hpa' := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha'
  have hcomm : apply (S₀.emb n k).fn (ZFSet.pair a' ∅) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a') ∅ := by
    have h := baseEmbedIter_comm S₀ n k ha'
    rw [apply_baseEmbedIter S₀ n ha', apply_baseEmbedIter S₀ (n + k) hpa'] at h
    exact h
  refine ⟨ZFSet.pair b ∅, mem_roCone_self hpair, ZFSet.pair r ∅,
    ZFSet.pair_mem_prod.mpr ⟨hr, h0_pool⟩, ?_, (PairIter.zero_le_iff _ _).mpr hrb⟩
  rw [hcomm]; exact (PairIter.zero_le_iff _ _).mpr hpull

set_option linter.longDeclaration false in
/-- Unconditional `δ = ∅` `TowerRO` built directly from `baseTowerLift s c`. -/
def TowerRO.zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) :
    TowerRO (RemapStageData.zero s c P_tag) := by
  let S₀ := RemapStageData.zero s c P_tag
  let T₀ := baseTowerLift s c
  have hproj_ro_eq : ∀ n k {H : Set ZFSet.{u}}
      (hH : IsGeneric (roPoset (S₀.iters (n + k)).poset) H),
      projImage (roPoset (S₀.iters n).poset) (roProjGraph (S₀.emb n k)) H =
        roFilter (S₀.iters n).poset
          ((S₀.emb n k).preimage (roPreFilter (S₀.iters (n + k)).poset H)) :=
    fun n k _ hH ↦ roProjImage_eq_roFilter_preimage (S₀.emb n k) hH
  have hCE_eq : ∀ n {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (S₀.iters n).poset) H),
      (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier =
      (s.middle.extend (extraZeroLift s c n)
        ((baseIsoZero s c P_tag n).toEmb.preimage_isGeneric (roPreFilter_generic hH).1)).carrier :=
    fun n _ hH ↦ extend_zero_eq n hH
  have hpos_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {k}, positives W₁ c.X (zfNat k) = positives W₂ c.X (zfNat k) := by
    rintro _ _ _ _ rfl _; rfl
  have hPositive_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {k B}, Positive W₁ c.X (zfNat k) B ↔ Positive W₂ c.X (zfNat k) B := by
    rintro _ _ _ _ rfl _ _; exact Iff.rfl
  have hHasEval_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {Y k C B}, HasEval W₁ Y (zfNat k) C B ↔ HasEval W₂ Y (zfNat k) C B := by
    rintro _ _ _ _ rfl _ _ _ _; exact Iff.rfl
  have heval_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {k C z}, evalCodeOn W₁ k C z ↔ evalCodeOn W₂ k C z := by
    rintro _ _ _ _ rfl _ _ _; exact Iff.rfl
  have hcantor_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → cantorRealsIn W₁ = cantorRealsIn W₂ := by
    rintro _ _ _ _ rfl; rfl
  have hpow_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {Y}, powersetIn W₁ Y = powersetIn W₂ Y := by
    rintro _ _ _ _ rfl _; rfl
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  have hread_tab : ∀ (n : ℕ), 0 < n → ∀ (H₀ : Set ZFSet.{u})
      (hH₀ : IsGeneric (roPoset (S₀.iters 0).poset) H₀),
      ∃ f_read ∈ (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier,
        ZFSet.IsFunc (roPoset (S₀.iters n).poset).P
          (powersetIn (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
            (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (roPoset (S₀.iters n).poset).P,
          ∃ B ∈ (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier,
            HasEval (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier)
              (zfNat n) (apply f_read q) B) ∧
        ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (S₀.iters n).poset) H),
          projImage (roPoset (S₀.iters 0).poset) (roProjGraph (S₀.emb 0 n)) H = H₀ →
          ∀ q ∈ (roPoset (S₀.iters n).poset).P, q ∈ H ↔
            evalCodeOn (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier n
              (apply f_read q) (val H (iterZName S₀ n)) := by
    intro n hn H₀ hH₀
    have hG₀ := (baseIsoZero s c P_tag 0).toEmb.preimage_isGeneric (roPreFilter_generic hH₀).1
    have hCE₀ := hCE_eq 0 hH₀
    let W₀ := (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
    obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T₀.read_tab n hn _ hG₀
    let f_raw := ZFSet.pairSep (fun q C ↦
      C = apply f_read (apply (baseIsoZero s c P_tag n).invEmb.fn q))
      (S₀.iters n).poset.P (powersetIn W₀ (codeBase (zfNat n)))
    have hP_W₀ := subset_genericExtension _ hH₀.one_mem (S₀.iters n).poset.P_mem
    have hR_W₀ : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ :=
      powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
    have hf_raw_m : f_raw ∈ W₀ := by
      have _ : f_read ∈ W₀ := by
        change f_read ∈ (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
        rw [hCE₀]; exact hfM
      have hinv_m : (baseIsoZero s c P_tag n).invEmb.fn ∈ W₀ :=
        subset_genericExtension _ hH₀.one_mem (baseIsoZero s c P_tag n).invEmb.fn_mem
      have _ : zfNat.{u} n ∈ W₀ :=
        TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n)
      exact pairSep_mem (by zfdef [def_app, app_mem]) hP_W₀ hR_W₀
    have hf_raw_f : ZFSet.IsFunc (S₀.iters n).poset.P
        (powersetIn W₀ (codeBase (zfNat n))) f_raw :=
      ⟨Filling.pairSep_subset, fun q hq ↦
        ⟨apply f_read (apply (baseIsoZero s c P_tag n).invEmb.fn q),
         Filling.pair_mem_pairSep.mpr ⟨hq,
           hpow_cast hCE₀ ▸ apply_mem_codomain hfF
             ((baseIsoZero s c P_tag n).invEmb.apply_mem_P hq), rfl⟩,
         fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    have hf_raw_app : ∀ q ∈ (S₀.iters n).poset.P,
        apply f_raw q = apply f_read (apply (baseIsoZero s c P_tag n).invEmb.fn q) := fun q hq ↦
      apply_eq_of_mem (isFunction_of_isFunc hf_raw_f)
        (Filling.pair_mem_pairSep.mpr ⟨hq,
          hpow_cast hCE₀ ▸ apply_mem_codomain hfF
            ((baseIsoZero s c P_tag n).invEmb.apply_mem_P hq), rfl⟩)
    have hf_raw_ev : ∀ q ∈ (S₀.iters n).poset.P,
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_raw q) B := fun q hq ↦ by
      rw [hf_raw_app q hq]
      obtain ⟨B, hBm, hBe⟩ := hfEv _ ((baseIsoZero s c P_tag n).invEmb.apply_mem_P hq)
      have hB' : B ∈ W₀ := by
        change B ∈ (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
        rw [hCE₀]; exact hBm
      have hBe' : HasEval W₀ (cantorRealsIn W₀) (zfNat n)
          (apply f_read (apply (baseIsoZero s c P_tag n).invEmb.fn q)) B := by
        have h1 : HasEval (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier)
            (zfNat n) (apply f_read (apply (baseIsoZero s c P_tag n).invEmb.fn q)) B := by
          rw [hcantor_cast hCE₀]; exact (hHasEval_cast hCE₀).mpr hBe
        exact h1
      exact ⟨B, hB', hBe'⟩
    obtain ⟨f_ro, hroM, hroF, hroEv, hroRead⟩ :=
      roReadTab_of_rawReadTab (W₀ := W₀) (S₀.cccs n)
        (subset_genericExtension _ hH₀.one_mem) hf_raw_m hf_raw_f hf_raw_ev
    refine ⟨f_ro, hroM, hroF, hroEv, fun H hH hproj A hA ↦ ?_⟩
    obtain ⟨hG, hHF, hCE⟩ := roPreFilter_generic hH
    have hG_n := (baseIsoZero s c P_tag n).toEmb.preimage_isGeneric hG
    have hCE_n := hCE_eq n hH
    have hproj' : projImage (extraZeroLift s c 0) (forgetZero c 0 n)
        ((baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H)) =
        (baseIsoZero s c P_tag 0).toEmb.preimage (roPreFilter (S₀.iters 0).poset H₀) := by
      have haux : ∀ m (hm : m = 0 + n) (hHm : IsGeneric (roPoset (S₀.iters m).poset) H),
          projImage (roPoset (S₀.iters 0).poset) (roProjGraph (S₀.emb 0 n)) H = H₀ →
          projImage (extraZeroLift s c 0) (forgetZero c 0 n)
            ((baseIsoZero s c P_tag m).toEmb.preimage (roPreFilter (S₀.iters m).poset H)) =
            (baseIsoZero s c P_tag 0).toEmb.preimage (roPreFilter (S₀.iters 0).poset H₀) := by
        rintro _ rfl hHm hpm
        rw [baseIsoZero_preimage_eq 0 n (roPreFilter_generic hHm).1]
        have h1 := congrArg (roPreFilter (S₀.iters 0).poset) (hproj_ro_eq 0 n hHm ▸ hpm)
        rw [roPreFilter_roFilter_eq ((S₀.emb 0 n).preimage_isGeneric
          (roPreFilter_generic hHm).1)] at h1
        rw [h1]
      exact haux n (Nat.zero_add n).symm hH hproj
    have hW₀_sub : W₀ ⊆ (s.middle.extend (S₀.iters n).poset hG).carrier := by
      have hW_n_eq : (s.middle.extend (S₀.iters n).poset hG).carrier =
          (s.middle.extend (extraZeroLift s c n) hG_n).carrier :=
        ((baseIsoZero s c P_tag n).extend_preimage_eq hG).symm
      rw [hW_n_eq]
      change (s.middle.extend (roPoset (S₀.iters 0).poset) hH₀).carrier ⊆ _
      rw [hCE₀]
      have hG0n : IsGeneric (extraZeroLift s c (0 + n))
          ((baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H)) := by
        simpa [Nat.zero_add] using hG_n
      have h1 := projImage_ext_sub (T₀.proj 0 n) hG0n
      have hcast1 : ∀ {F₁ F₂ : Set ZFSet.{u}} (hf : F₁ = F₂)
          (h1' : IsGeneric (T₀.order 0) F₁) (h2' : IsGeneric (T₀.order 0) F₂),
          (s.middle.extend (T₀.order 0) h1').carrier =
          (s.middle.extend (T₀.order 0) h2').carrier := by
        rintro _ _ rfl _ _; rfl
      have hcast2 : ∀ {a b : ℕ} (he : a = b) (h1' : IsGeneric (T₀.order a)
          ((baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H)))
          (h2' : IsGeneric (T₀.order b)
          ((baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H))),
          (s.middle.extend (T₀.order a) h1').carrier =
          (s.middle.extend (T₀.order b) h2').carrier := by
        rintro _ _ rfl _ _; rfl
      exact (hcast1 (by simpa [Nat.zero_add] using
        (show projImage (T₀.order 0) (T₀.forget 0 n) _ = _ from hproj')) _ hG₀).symm.subset.trans
        (h1.trans (hcast2 (Nat.zero_add n) hG0n hG_n).subset)
    have hz_mem := iterZName_mem_tuples S₀ n hH
    have hz_raw : val H (iterZName S₀ n) ∈
        tuples (s.middle.extend (S₀.iters n).poset hG).carrier
          (cantorRealsIn (s.middle.extend (S₀.iters n).poset hG).carrier) (zfNat n) := by
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
            z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
        rintro _ _ _ _ rfl _ h; exact h
      exact aux hCE.symm hz_mem
    have hiff := hroRead (roPreFilter (S₀.iters n).poset H) hG hW₀_sub
      (val H (iterZName S₀ n)) hz_raw (fun q hq ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
        have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
        rw [hf_raw_app _ hq, apply_baseIsoZero_inv n ha, val_iterZName_zero n hH]
        have hmem_iff : ZFSet.pair a ∅ ∈ roPreFilter (S₀.iters n).poset H ↔
            a ∈ (baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H) :=
          ⟨fun h ↦ ⟨ha, by rwa [apply_baseIsoZero_to n ha]⟩,
           fun ⟨_, h⟩ ↦ by rwa [apply_baseIsoZero_to n ha] at h⟩
        rw [hmem_iff, hfRead _ hG_n hproj' a ha]
        exact heval_cast (hCE_n.symm.trans hCE.symm)) A hA
    rw [hHF] at hiff
    exact hiff.trans (heval_cast hCE)
  refine
    { quotient := ?_
      code_nonpos_false := ?_
      code_pos_mem_quotient := ?_
      read_cond := fun n hn A hA H₀ hH₀ ↦ by
        obtain ⟨f_ro, hroM, hroF, hroEv, hroRead⟩ := hread_tab n hn H₀ hH₀
        have hAp := apply_mem_codomain hroF hA
        obtain ⟨hCm, hCsub⟩ := (mem_powersetIn (codeBase_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))).mp hAp
        exact ⟨apply f_ro A, hCm, hCsub, hroEv A hA,
          fun H hH hproj ↦ hroRead H hH hproj A hA⟩
      read_tab := hread_tab }
  · intro n H hH k
    let G := roPreFilter (S₀.iters n).poset H
    obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH
    let G₀ := (baseIsoZero s c P_tag n).toEmb.preimage G
    have hG₀ : IsGeneric (extraZeroLift s c n) G₀ :=
      (baseIsoZero s c P_tag n).toEmb.preimage_isGeneric hG
    have hCE := hCE_eq n hH
    obtain ⟨e, heM, heF, heC⟩ := T₀.quotient n G₀ hG₀ k
    let P_set := positives (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier c.X (zfNat k)
    let Q_set := quotientCarrier (roPoset (S₀.iters n).poset) (roPoset (S₀.iters (n + k)).poset)
      (roProjGraph (S₀.emb n k)) H
    let toQ (b : ZFSet.{u}) : ZFSet.{u} :=
      roCone (S₀.iters (n + k)).poset (ZFSet.pair b ∅)
    let e' := ZFSet.pairSep (fun A B ↦ B = toQ (apply e A)) P_set Q_set
    have htoQ_mem : ∀ {b}, b ∈ (extraZeroLift s c (n + k)).P →
        b ∈ quotientCarrier (extraZeroLift s c n) (extraZeroLift s c (n + k))
          (forgetZero c n k) G₀ →
        toQ b ∈ Q_set := fun hb hbq ↦ roCone_mem_quotient_zero hH hb hbq
    have hP_m : P_set ∈ (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier :=
      positives_mem (subset_genericExtension _ hH.one_mem (s.ground_sub c.mem_X))
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have hQ_m : Q_set ∈ (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier := by
      let W := (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier
      have _ : genericSet (roPoset (S₀.iters n).poset) H ∈ W :=
        genericSet_mem_genericExtension (roPoset (S₀.iters n).poset) hH.toIsFilter
      have hPQ : (roPoset (S₀.iters (n + k)).poset).P ∈ W :=
        subset_genericExtension _ hH.one_mem (roPoset (S₀.iters (n + k)).poset).P_mem
      have hg : roProjGraph (S₀.emb n k) ∈ W :=
        subset_genericExtension _ hH.one_mem (hasProjection_roProj (S₀.emb n k)).mem
      have h1m : (roPoset (S₀.iters n).poset).one ∈ W :=
        subset_genericExtension _ hH.one_mem (roPoset (S₀.iters n).poset).one_mem
      have hEq : Q_set = ZFSet.sep (fun q ↦
          ∃ p ∈ (roPoset (S₀.iters n).poset).P,
            ZFSet.pair q p ∈ roProjGraph (S₀.emb n k) ∧
            p ∈ genericSet (roPoset (S₀.iters n).poset) H)
          (roPoset (S₀.iters (n + k)).poset).P := by
        ext q; simp only [Q_set, mem_quotientCarrier (hπ := hasProjection_roProj (S₀.emb n k)) hH,
          ZFSet.mem_sep]
        refine and_congr_right fun hq ↦ ?_
        have hfp := apply_mem_codomain (hasProjection_roProj (S₀.emb n k)).func hq
        constructor
        · intro hmem
          exact ⟨apply (roProjGraph (S₀.emb n k)) q, hfp,
            pair_apply_mem (isFunction_of_isFunc (hasProjection_roProj (S₀.emb n k)).func)
              ((dom_eq_of_isFunc (hasProjection_roProj (S₀.emb n k)).func).symm ▸ hq),
            (mem_genericSet hH.subset).mpr hmem⟩
        · rintro ⟨p, _, hpq, hpg⟩
          have hp_eq := apply_eq_of_mem
            (isFunction_of_isFunc (hasProjection_roProj (S₀.emb n k)).func) hpq
          rw [hp_eq]
          exact (mem_genericSet hH.subset).mp hpg
      have hPn : (roPoset (S₀.iters n).poset).P ∈ W :=
        subset_genericExtension _ hH.one_mem (roPoset (S₀.iters n).poset).P_mem
      change Q_set ∈ W
      rw [hEq]
      exact sep_mem_of_definable (by zfdef) hPQ
    have hdef_toQ : Definable2 (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier
        fun b B ↦ b ∈ (extraZeroLift s c (n + k)).P ∧ B = toQ b := by
      let W := (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier
      have hP1 : (extraZeroLift s c (n + k)).P ∈ W :=
        subset_genericExtension _ hH.one_mem (extraZeroLift s c (n + k)).P_mem
      have hP2 : (S₀.iters (n + k)).poset.P ∈ W :=
        subset_genericExtension _ hH.one_mem (S₀.iters (n + k)).poset.P_mem
      have hL2 : (S₀.iters (n + k)).poset.le ∈ W :=
        subset_genericExtension _ hH.one_mem (S₀.iters (n + k)).poset.le_mem
      have h0W : (∅ : ZFSet.{u}) ∈ W := empty_mem _
      have hle_d : Definable2 W (S₀.iters (n + k)).poset.Le := by
        unfold ForcingPoset.Le; zfdef
      have h1 : Definable2 W fun b B ↦ b ∈ (extraZeroLift s c (n + k)).P ∧
          ∀ q ∈ W, q ∈ B ↔ q ∈ (S₀.iters (n + k)).poset.P ∧
            ∀ q' ∈ (S₀.iters (n + k)).poset.P, (S₀.iters (n + k)).poset.Le q' q →
              ∃ r ∈ (S₀.iters (n + k)).poset.P, (S₀.iters (n + k)).poset.Le r q' ∧
                (S₀.iters (n + k)).poset.Le r (ZFSet.pair b ∅) := by
        zfdef [hle_d]
      refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hb ↦ ?_
      have hpair : ZFSet.pair (ρ 0) ∅ ∈ (S₀.iters (n + k)).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, h0_pool⟩
      have htm : toQ (ρ 0) ∈ W := subset_genericExtension _ hH.one_mem
        (TransitiveModel.trans (roPoset (S₀.iters (n + k)).poset).P_mem (roCone_mem_ro hpair))
      have hmem_c : ∀ q, q ∈ toQ (ρ 0) ↔ q ∈ (S₀.iters (n + k)).poset.P ∧
          ∀ q' ∈ (S₀.iters (n + k)).poset.P, (S₀.iters (n + k)).poset.Le q' q →
            ∃ r ∈ (S₀.iters (n + k)).poset.P, (S₀.iters (n + k)).poset.Le r q' ∧
              (S₀.iters (n + k)).poset.Le r (ZFSet.pair (ρ 0) ∅) := fun q ↦ by
        change q ∈ roClose (S₀.iters (n + k)).poset {ZFSet.pair (ρ 0) ∅} ↔ _
        rw [mem_roClose]
        exact and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ forall_congr' fun _ ↦
          ⟨fun ⟨a, ha, r, hr, h1', h2'⟩ ↦ ⟨r, hr, h1', ZFSet.mem_singleton.mp ha ▸ h2'⟩,
           fun ⟨r, hr, h1', h2'⟩ ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, r, hr, h1', h2'⟩⟩
      constructor
      · intro hall; exact ZFSet.ext fun q ↦ by
          by_cases hq : q ∈ W
          · exact (hall q hq).trans (hmem_c q).symm
          · exact ⟨fun h' ↦ (hq (TransitiveModel.trans (hρ 1) h')).elim,
              fun h' ↦ (hq (TransitiveModel.trans htm h')).elim⟩
      · intro he q _; rw [he]; exact hmem_c q
    have he'_m : e' ∈ (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier := by
      let W := (s.middle.extend (roPoset (S₀.iters n).poset) hH).carrier
      have heW : e ∈ W := by change e ∈ (s.middle.extend _ hH).carrier; rw [hCE]; exact heM
      have hP1 : (extraZeroLift s c (n + k)).P ∈ W :=
        subset_genericExtension _ hH.one_mem (extraZeroLift s c (n + k)).P_mem
      have hd : Definable2 W
          fun A B ↦ ∃ b ∈ (extraZeroLift s c (n + k)).P, b = apply e A ∧
            (b ∈ (extraZeroLift s c (n + k)).P ∧ B = toQ b) := by
        zfdef [def_app, app_mem, hdef_toQ]
      have hEq : e' = ZFSet.pairSep (fun A B ↦
          ∃ b ∈ (extraZeroLift s c (n + k)).P, b = apply e A ∧
            (b ∈ (extraZeroLift s c (n + k)).P ∧ B = toQ b)) P_set Q_set := by
        ext z; simp only [e', ZFSet.mem_pairSep]
        refine exists_congr fun A ↦ and_congr_right fun hA ↦
          exists_congr fun B ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        have hA' : A ∈ positives
            (s.middle.extend (extraZeroLift s c n) hG₀).carrier c.X (zfNat k) :=
          hpos_cast hCE ▸ hA
        have hbP := ((mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp
          (apply_mem_codomain heF hA')).1
        exact ⟨fun hB ↦ ⟨apply e A, hbP, rfl, hbP, hB⟩,
          fun ⟨_, _, heq, _, hB⟩ ↦ heq ▸ hB⟩
      rw [hEq]; exact pairSep_mem hd hP_m hQ_m
    have he'_f : ZFSet.IsFunc P_set Q_set e' :=
      ⟨Filling.pairSep_subset, fun A hA ↦ by
        have hA' : A ∈ positives
            (s.middle.extend (extraZeroLift s c n) hG₀).carrier c.X (zfNat k) :=
          hpos_cast hCE ▸ hA
        have hq := apply_mem_codomain heF hA'
        have hbP := ((mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp hq).1
        exact ⟨toQ (apply e A), Filling.pair_mem_pairSep.mpr ⟨hA, htoQ_mem hbP hq, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    refine ⟨e', he'_m, he'_f, fun A hA B hB ⟨w, hw, hwA, hwB⟩ ↦ ?_⟩
    have hA' : A ∈ positives (s.middle.extend (extraZeroLift s c n) hG₀).carrier c.X (zfNat k) :=
      hpos_cast hCE ▸ hA
    have hB' : B ∈ positives (s.middle.extend (extraZeroLift s c n) hG₀).carrier c.X (zfNat k) :=
      hpos_cast hCE ▸ hB
    have hqA := apply_mem_codomain heF hA'
    have hqB := apply_mem_codomain heF hB'
    have hbA := ((mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp hqA).1
    have hbB := ((mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp hqB).1
    have heA : apply e' A = toQ (apply e A) :=
      apply_eq_of_mem (isFunction_of_isFunc he'_f)
        (Filling.pair_mem_pairSep.mpr ⟨hA, htoQ_mem hbA hqA, rfl⟩)
    have heB : apply e' B = toQ (apply e B) :=
      apply_eq_of_mem (isFunction_of_isFunc he'_f)
        (Filling.pair_mem_pairSep.mpr ⟨hB, htoQ_mem hbB hqB, rfl⟩)
    obtain ⟨hw_ro, hwfH⟩ :=
      (mem_quotientCarrier (hπ := hasProjection_roProj (S₀.emb n k)) hH).mp hw
    have hw_subA := heA ▸ (roPoset_le.mp ((quotientPoset_le
      (hπ := hasProjection_roProj (S₀.emb n k)) hH).mp hwA).1).2.2
    have hw_subB := heB ▸ (roPoset_le.mp ((quotientPoset_le
      (hπ := hasProjection_roProj (S₀.emb n k)) hH).mp hwB).1).2.2
    have hproj_mem : apply (roProjGraph (S₀.emb n k)) w ∈ H := hwfH
    rw [roProjGraph_apply (S₀.emb n k) hw_ro] at hproj_mem
    obtain ⟨hG_n, hHF_n, -⟩ := roPreFilter_generic hH
    have hq_ex : ∃ a_g ∈ G₀, ZFSet.pair a_g ∅ ∈ roProjFn (S₀.emb n k) w := by
      obtain ⟨_, q_ro, hq_G, hq_in⟩ := hHF_n ▸ hproj_mem
      obtain ⟨a_g, ha_g, u_g, hu_g, rfl⟩ := ZFSet.mem_prod.mp (hG_n.subset hq_G)
      have hug0 := eq_empty_of_mem_pool_empty hu_g; subst hug0
      exact ⟨a_g, ⟨ha_g, by rwa [apply_baseIsoZero_to n ha_g]⟩, hq_in⟩
    obtain ⟨a_g, ha_g_G₀, ha_g_in⟩ := hq_ex
    have hcomm_fn : ∀ a' ∈ (extraZeroLift s c n).P,
        apply (S₀.emb n k).fn (ZFSet.pair a' ∅) =
          ZFSet.pair (apply (padRightEmbedLift s c n k).fn a') ∅ := fun a' ha' ↦ by
      have hpa' := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha'
      have h := baseEmbedIter_comm S₀ n k ha'
      rw [apply_baseEmbedIter S₀ n ha', apply_baseEmbedIter S₀ (n + k) hpa'] at h
      exact h
    have hcompat_z : ∀ {z₀ b₀}, z₀ ∈ (extraZeroLift s c (n + k)).P →
        b₀ ∈ (extraZeroLift s c (n + k)).P →
        ZFSet.pair z₀ ∅ ∈ toQ b₀ →
        (extraZeroLift s c (n + k)).Compat z₀ b₀ := fun {z₀ b₀} hz₀ hb₀ hzm ↦ by
      have hzp : ZFSet.pair z₀ ∅ ∈ (S₀.iters (n + k)).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hz₀, h0_pool⟩
      obtain ⟨_, hd⟩ := mem_roClose.mp hzm
      obtain ⟨a, ha, r, hr, h1', h2'⟩ := hd _ hzp ((S₀.iters (n + k)).poset.le_refl _ hzp)
      obtain ⟨r₀, hr₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp hr
      have hv0 := eq_empty_of_mem_pool_empty hv₀; subst hv0
      exact ⟨r₀, hr₀, (PairIter.zero_le_iff _ _).mp h1',
        (PairIter.zero_le_iff _ _).mp (ZFSet.mem_singleton.mp ha ▸ h2')⟩
    have hdown_q : ∀ {z₁ z₂ b₀}, z₁ ∈ (extraZeroLift s c (n + k)).P →
        z₂ ∈ (extraZeroLift s c (n + k)).P →
        (extraZeroLift s c (n + k)).Le z₁ z₂ →
        ZFSet.pair z₂ ∅ ∈ toQ b₀ →
        ZFSet.pair z₁ ∅ ∈ toQ b₀ := fun {z₁ z₂ b₀} hz₁ hz₂ hle h2m ↦ by
      refine mem_roClose.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz₁, h0_pool⟩, fun q' hq' hq'1 ↦ ?_⟩
      obtain ⟨_, hd⟩ := mem_roClose.mp h2m
      exact hd q' hq' (hq'1.trans ((PairIter.zero_le_iff _ _).mpr hle))
    let D_hit := ZFSet.sep (fun p ↦ ¬ (extraZeroLift s c n).Compat p a_g ∨
      ∃ r ∈ (extraZeroLift s c (n + k)).P,
        (extraZeroLift s c (n + k)).Le r (apply e A) ∧
        (extraZeroLift s c (n + k)).Le r (apply e B) ∧
        apply (forgetZero c n k) r = p) (extraZeroLift s c n).P
    have hD_m : D_hit ∈ s.middle.carrier := by
      have _ : a_g ∈ s.middle.carrier :=
        TransitiveModel.trans (extraZeroLift s c n).P_mem ha_g_G₀.1
      have _ : apply e A ∈ s.middle.carrier :=
        TransitiveModel.trans (extraZeroLift s c (n + k)).P_mem hbA
      have _ : apply e B ∈ s.middle.carrier :=
        TransitiveModel.trans (extraZeroLift s c (n + k)).P_mem hbB
      have hPn : (extraZeroLift s c n).P ∈ s.middle.carrier := (extraZeroLift s c n).P_mem
      have hPnk : (extraZeroLift s c (n + k)).P ∈ s.middle.carrier :=
        (extraZeroLift s c (n + k)).P_mem
      have hfgm : forgetZero c n k ∈ s.middle.carrier := (T₀.proj n k).mem
      have hlnk : Definable2 s.middle.carrier (extraZeroLift s c (n + k)).Le :=
        CapturePatterns.le_def _
      have hcn : Definable2 s.middle.carrier (extraZeroLift s c n).Compat :=
        compat_def _
      exact sep_mem_of_definable (by zfdef [hcn, hlnk, def_app, app_mem]) hPn
    obtain ⟨p₀, hp₀G₀, hp₀D⟩ := hG₀.meets_dense D_hit hD_m fun p hp ↦ by
      by_cases hc : (extraZeroLift s c n).Compat p a_g
      · obtain ⟨a', ha', ha'p, ha'ag⟩ := hc
        obtain ⟨b_w, hb_w, z_w, hz_w, hz_a, hz_b⟩ :=
          ((mem_roProjFn (S₀.emb n k)).mp ha_g_in).2 (ZFSet.pair a' ∅)
            (ZFSet.pair_mem_prod.mpr ⟨ha', h0_pool⟩) ((PairIter.zero_le_iff _ _).mpr ha'ag)
        obtain ⟨z₀, hz₀, vz₀, hvz₀, rfl⟩ := ZFSet.mem_prod.mp hz_w
        have hvz0 := eq_empty_of_mem_pool_empty hvz₀; subst hvz0
        rw [hcomm_fn a' ha'] at hz_a
        have hza' := (PairIter.zero_le_iff _ _).mp hz_a
        have hzb_A : ZFSet.pair z₀ ∅ ∈ toQ (apply e A) :=
          mem_roClose.mpr ⟨hz_w, fun q' hq' hq'z ↦ by
            obtain ⟨_, hd⟩ := mem_roClose.mp (hw_subA hb_w)
            exact hd q' hq' (hq'z.trans hz_b)⟩
        have hzb_B : ZFSet.pair z₀ ∅ ∈ toQ (apply e B) :=
          mem_roClose.mpr ⟨hz_w, fun q' hq' hq'z ↦ by
            obtain ⟨_, hd⟩ := mem_roClose.mp (hw_subB hb_w)
            exact hd q' hq' (hq'z.trans hz_b)⟩
        obtain ⟨w₁, hw₁, hw₁z, hw₁A⟩ := hcompat_z hz₀ hbA hzb_A
        obtain ⟨w₂, hw₂, hw₂w₁, hw₂B⟩ := hcompat_z hw₁ hbB (hdown_q hw₁ hz₀ hw₁z hzb_B)
        have hfg_le : (extraZeroLift s c n).Le (apply (forgetZero c n k) w₂) a' := by
          have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
          have hfe : apply (forgetZero c n k) (padRight n k a') = a' :=
            (baseTowerLift s c).forget_embed n k a' ha'
          have h1 := (T₀.proj n k).mono w₂ hw₂ _
            (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha')
            (hw₂w₁.trans (hw₁z.trans hza'))
          rw [hfn, apply_padZeroGraph c ha'] at h1
          exact hfe ▸ h1
        exact ⟨apply (forgetZero c n k) w₂,
          ZFSet.mem_sep.mpr ⟨apply_mem_codomain (T₀.proj n k).func hw₂,
            .inr ⟨w₂, hw₂, hw₂w₁.trans hw₁A, hw₂B, rfl⟩⟩,
          hfg_le.trans ha'p⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hc⟩, (extraZeroLift s c n).le_refl p hp⟩
    rcases (ZFSet.mem_sep.mp hp₀D).2 with hnc | ⟨w₂, hw₂, hw₂A, hw₂B, hfg_eq⟩
    · exfalso
      obtain ⟨u, huG₀, hup, huag⟩ := hG₀.directed hp₀G₀ ha_g_G₀
      exact hnc ⟨u, hG₀.subset huG₀, hup, huag⟩
    · have hw₂_q : w₂ ∈ quotientCarrier (extraZeroLift s c n) (extraZeroLift s c (n + k))
          (forgetZero c n k) G₀ :=
        (mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mpr ⟨hw₂, hfg_eq.symm ▸ hp₀G₀⟩
      exact (hPositive_cast hCE).mpr (heC A hA' B hB'
        ⟨w₂, hw₂_q,
          (quotientPoset_le (hπ := T₀.proj n k) hG₀).mpr ⟨hw₂A, hw₂_q, hqA⟩,
          (quotientPoset_le (hπ := T₀.proj n k) hG₀).mpr ⟨hw₂B, hw₂_q, hqB⟩⟩)
  · intro n k H₀ hH₀ C B hCm hEv hnp H₁ hH₁ hproj
    have hG₀ := (baseIsoZero s c P_tag n).toEmb.preimage_isGeneric (roPreFilter_generic hH₀).1
    have hG₁ := (baseIsoZero s c P_tag (n + k)).toEmb.preimage_isGeneric
      (roPreFilter_generic hH₁).1
    have hCE₀ := hCE_eq n hH₀
    have hCE₁ := hCE_eq (n + k) hH₁
    have hproj' : projImage (extraZeroLift s c n) (forgetZero c n k)
        ((baseIsoZero s c P_tag (n + k)).toEmb.preimage (roPreFilter (S₀.iters (n + k)).poset H₁)) =
        (baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H₀) := by
      rw [baseIsoZero_preimage_eq n k (roPreFilter_generic hH₁).1]
      have h1 := congrArg (roPreFilter (S₀.iters n).poset) (hproj_ro_eq n k hH₁ ▸ hproj)
      rw [roPreFilter_roFilter_eq
        ((S₀.emb n k).preimage_isGeneric (roPreFilter_generic hH₁).1)] at h1
      rw [h1]
    rw [val_iterZName_zero (n + k) hH₁]
    exact fun hev ↦ T₀.code_nonpos_false n k _ hG₀ C B (hCE₀ ▸ hCm)
      ((hHasEval_cast hCE₀).mp hEv) (mt (hPositive_cast hCE₀).mpr hnp) _ hG₁ hproj'
      ((heval_cast hCE₁).mp hev)
  · intro n k H₀ hH₀ C B hCm hEv hpos
    have hG₀ := (baseIsoZero s c P_tag n).toEmb.preimage_isGeneric (roPreFilter_generic hH₀).1
    have hCE₀ := hCE_eq n hH₀
    obtain ⟨r, hrQ, hhit⟩ := T₀.code_pos_mem_quotient n k _ hG₀ C B (hCE₀ ▸ hCm)
      ((hHasEval_cast hCE₀).mp hEv) ((hPositive_cast hCE₀).mp hpos)
    obtain ⟨hrP, hrfG⟩ := (mem_quotientCarrier (hπ := T₀.proj n k) hG₀).mp hrQ
    have hpair : ZFSet.pair r ∅ ∈ (S₀.iters (n + k)).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨hrP, h0_pool⟩
    refine ⟨roCone (S₀.iters (n + k)).poset (ZFSet.pair r ∅),
      roCone_mem_quotient_zero hH₀ hrP hrQ,
      fun H₁ hH₁ hrH₁ hproj ↦ ?_⟩
    have hG₁ := (baseIsoZero s c P_tag (n + k)).toEmb.preimage_isGeneric
      (roPreFilter_generic hH₁).1
    have hCE₁ := hCE_eq (n + k) hH₁
    have hproj' : projImage (extraZeroLift s c n) (forgetZero c n k)
        ((baseIsoZero s c P_tag (n + k)).toEmb.preimage (roPreFilter (S₀.iters (n + k)).poset H₁)) =
        (baseIsoZero s c P_tag n).toEmb.preimage (roPreFilter (S₀.iters n).poset H₀) := by
      rw [baseIsoZero_preimage_eq n k (roPreFilter_generic hH₁).1]
      have h1 := congrArg (roPreFilter (S₀.iters n).poset) (hproj_ro_eq n k hH₁ ▸ hproj)
      rw [roPreFilter_roFilter_eq
        ((S₀.emb n k).preimage_isGeneric (roPreFilter_generic hH₁).1)] at h1
      rw [h1]
    have hrG₁ : r ∈ (baseIsoZero s c P_tag (n + k)).toEmb.preimage
        (roPreFilter (S₀.iters (n + k)).poset H₁) :=
      ⟨hrP, by rw [apply_baseIsoZero_to (n + k) hrP]; exact ⟨hpair, hrH₁⟩⟩
    rw [val_iterZName_zero (n + k) hH₁]
    exact (heval_cast hCE₁).mpr (hhit _ hG₁ hrG₁ hproj')

end TopologyByExample.Forcing.CaptureWideModels
