/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteCode
public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesFusion
public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesSecLoc
public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesThreads

/-!
# Concrete `cf(δ) = ω` bridges assembling `RecChainInvariant`

Packages the concrete `cf(δ) = ω` chain-level bridges needed by
`WideHooksPrepCfOmega.RecChainInvariant` and
`IndExtState.limit_cf_omega_done`:

1. `StageSeqData`: internalized cofinal monotone sequence `seq : ℕ → δ`
   together with coherent prefix `IndExtState`s `stm m` and `seq_zf` in
   every `GoodCutModel`.
2. `ChainFusionInvariant`: bundles `LimitFusionWitness` across all arities
   `n : ℕ` together with the thread-agreement invariant along `seq` on every
   `N`-generic `G_xy`, discharging `hmeet` and `hq_lift` directly via
   `LimitFusionWitness.meet_of_clashes` and `hq_lift_of_bounded_or_thread`.
3. `StageSecLocData`: concrete stage-indexed `hsec_cov` and `hloc_fam`
   covering families along `ran seq_zf` (`hsec_cov_of_ran_seq`,
   `hloc_fam_of_stage_family`, and `localizes_in_of_seq_lists`).
4. `build_recChainInvariant_concrete`: assembles the full
   `RecChainInvariant T S params` using:
   - `hgm_of_of_ground_params_auto` (`WideCfOmegaBridgesThreads.lean`),
   - `hasPosExt_ext_of_nice_bundles` (`WidePackConcreteCode.lean`),
   - `hsec_cov_of_ran_seq` / `hloc_fam_of_stage_family`
     (`WideCfOmegaBridgesSecLoc.lean`),
   - `LimitFusionWitness.meet_of_clashes` and `hq_lift_of_bounded_or_thread`
     (`WideCfOmegaBridgesFusion.lean`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing PairIter

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Thread-agreement invariant and `LimitFusionWitness` along `seq` -/

/-- Thread-agreement invariant along a cofinal sequence `seq : ℕ → δ` for a
`GoodCutModel s θ`: conditions in an `N`-generic `G_xy` agree in guide with
`gm.t` outside `seq m`. -/
def AgreesWithThread {θ : ZFSet.{u}} (_S : RemapStageData s c P_tag δ) (_n : ℕ)
    (gm : GoodCutModel s θ) (seq_m : ZFSet.{u}) (G_xy : Set ZFSet.{u}) : Prop :=
  ∀ b v, ZFSet.pair b v ∈ G_xy →
    ∀ l y₁ y₂, l ∉ seq_m →
      ZFSet.pair l y₁ ∈ guide v s.base.indices →
      ZFSet.pair l y₂ ∈ gm.t → y₁ = y₂

/-- Bundles `LimitFusionWitness` across all arities `n : ℕ` along `seq : ℕ → δ`
together with the `AntichainRank` meeting data and thread-agreement / bounded
support condition for `hq_lift`. -/
structure ChainFusionInvariant (S : RemapStageData s c P_tag δ)
    (params θ : ZFSet.{u}) (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ) : Prop where
  /-- `LimitFusionWitness` for every arity `n : ℕ`. -/
  fusion : ∀ n : ℕ, LimitFusionWitness S n seq hseq
  /-- Maximal-antichain rank witness at each stage `seq m` for `hmeet`. -/
  meet_ranks : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
    ∀ (G₀ : Set ZFSet.{u}) (_hG₀ : IsGeneric (S.iters 0).poset G₀)
      (V₀ : ZFSet.{u}) (stm : ∀ m, IndExtState s c P_tag (seq m) θ),
      (∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m)) →
      ∀ (n : ℕ) (x : ZFSet.{u}),
        x ∈ tuples s.middle.carrier c.X (zfNat n) →
        Distinct (zfNat n) x →
        CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
        CaptureVertices.Avoids (zfNat n) x V₀ →
        ∀ (G_seq : ℕ → Set ZFSet.{u}),
          (∀ m, IsElemGeneric ((stm m).stage.iters n).poset gm.middleSubmodel (G_seq m)) →
          (∀ m, MatchesBase (stm m).stage n gm.middleSubmodel x (G_seq m)) →
          (∀ m, ExtendsElem (stm m).stage 0 n gm.middleSubmodel
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) (G_seq m)) →
          ∀ A ∈ gm.middleSubmodel, A ⊆ gm.middleSubmodel →
            IsCountableIn s.middle.carrier A →
            (S.iters n).poset.IsMaxAntichain A →
            ∃ w ∈ A, ∀ m,
              apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) w ∈
                G_seq m
  /-- Bounded support or thread-agreement witness for `hq_lift`. -/
  lift_support : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
    ∀ (G₀ : Set ZFSet.{u}) (_hG₀ : IsGeneric (S.iters 0).poset G₀)
      (_V₀ : ZFSet.{u}) (n k : ℕ) (q : ZFSet.{u}),
      q ∈ (S.iters (n + k)).poset.P → q ∈ gm.middleSubmodel →
      (∃ m : ℕ, ∃ a u, q = ZFSet.pair a u ∧ dom u ⊆ seq m) ∨
      ((∃ a u, q = ZFSet.pair a u ∧ dom (guide u s.base.indices) ⊆ dom gm.t) ∧
        ∀ m (G_xy : Set ZFSet.{u}),
          IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
          AgreesWithThread S (n + k) gm (seq m) G_xy)

/-- Discharge `hq_lift` unconditionally from `ChainFusionInvariant` via
`hq_lift_of_bounded_or_thread`. -/
theorem ChainFusionInvariant.hq_lift {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}} {seq : ℕ → ZFSet.{u}} {hseq : ∀ m, seq m ∈ δ}
    (F : ChainFusionInvariant S params θ seq hseq)
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (V₀ : ZFSet.{u}) {n k : ℕ} {q : ZFSet.{u}}
    (hqP : q ∈ (S.iters (n + k)).poset.P) (hqN : q ∈ gm.middleSubmodel) :
    ∃ m : ℕ, ∀ (y : ZFSet.{u}),
      y ∈ tuples s.middle.carrier c.X (zfNat k) →
      Distinct (zfNat k) y →
      CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel →
      CaptureVertices.Avoids (zfNat k) y V₀ →
      ∀ (x : ZFSet.{u}),
        (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) →
        ∀ (G_xy : Set ZFSet.{u}),
          IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
          MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy →
          ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy →
          apply (PairIter.cutGraph (S.iters (n + k))
            ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
          q ∈ G_xy := by
  have W0 := F.fusion 0
  rcases F.lift_support gm mp G₀ hG₀ V₀ n k q hqP hqN with hb | ⟨hd, hag⟩
  · obtain ⟨m, hm⟩ := hq_lift_of_bounded_support S seq hseq hqP hb
    exact ⟨m, fun _ _ _ _ _ _ _ G_xy _ _ _ hcut ↦ hm G_xy hcut⟩
  · obtain ⟨m, hm⟩ := hq_lift_of_matches_thread mp W0.h0 W0.hlim seq hseq W0.hstep W0.hcof
      hqP hqN hd
    exact ⟨m, fun _ _ _ _ _ _ _ G_xy hGel _ _ hcut ↦
      hm G_xy hGel (hag m G_xy hGel) hcut⟩

/-! ### 2. Concrete stage-indexed `hsec_cov` and `hloc_fam` covering families -/

/-- Stage-indexed covering data along `seq : ℕ → δ` feeding
`hsec_cov_of_ran_seq` and `hloc_fam_of_stage_family`. -/
structure StageSecLocData (S : RemapStageData s c P_tag δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ) : Prop where
  /-- For every generic `G₀`, `seq` is internalized as a function
  `seq_zf : ω → δ` in `W₀ = s.middle[G₀]` (giving `J = ran seq_zf`)
  and every Borel set `A ∈ borel W₀ c.X (more n)` admits a definable
  countable hitting family `Y (seq m) ⊆ c.X`. -/
  sec_cov : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
    ∃ seq_zf ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
      ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧
      (∀ m, apply seq_zf (zfNat m) = seq m) ∧
      ∀ n ∈ ZFSet.omega.{u},
        ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
          ∃ Y : ZFSet.{u} → ZFSet.{u},
            (∀ m : ℕ, Y (seq m) ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
            (∀ m : ℕ, Y (seq m) ⊆ c.X) ∧
            (∀ m : ℕ,
              IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y (seq m))) ∧
            ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
              t ∈ A →
              ∃ m : ℕ, ∃ u ∈ A, Same n t u ∧
                (apply u n ∈ Y (seq m) ∨ ∃ r ∈ n, apply u n = apply t r)
  /-- `FixedCounts s.middle.carrier W₀` and ground-indexed countable stage
  lists `L` covering every `f ⊆ F` whose countable ground unions are `Slim`. -/
  loc_fam : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
    FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
    ∀ (d : ℕ → ℕ) (γ : ZFSet.{u}), Width s.middle.carrier d γ →
      Grows d → (∀ n, 1 ≤ d n) → (widths s.middle.carrier).Wide d →
      ∀ Y ∈ s.middle.carrier, ∀ F ∈ s.middle.carrier,
        F ⊆ ZFSet.prod ZFSet.omega.{u} Y → BoundedIn (Bound s.middle.carrier) F →
        ∀ f ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
          ZFSet.IsFunc ZFSet.omega.{u} Y f → f ⊆ F →
          ∃ J ∈ s.middle.carrier, IsCountableIn s.middle.carrier J ∧
          ∃ L : ZFSet.{u} → ZFSet.{u},
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k) ∧
            (∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            (∀ k ∈ J, L k ⊆ F) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) ∧
            (∀ p ∈ f, ∃ k ∈ J, p ∈ L k) ∧
            (∀ U ∈ s.middle.carrier, U ⊆ F → IsCountableIn s.middle.carrier U →
              (∀ k ∈ J, L k ⊆ U) → Slim s.middle.carrier Y d U)

/-- Discharge `hsec_cov` of `RecChainInvariant` via `hsec_cov_of_ran_seq`. -/
theorem StageSecLocData.to_hsec_cov {S : RemapStageData s c P_tag δ}
    {seq : ℕ → ZFSet.{u}} {hseq : ∀ m, seq m ∈ δ}
    (D : StageSecLocData S seq hseq) :
    ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            ∃ Y : ZFSet.{u} → ZFSet.{u},
              (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
              Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
              (∀ k ∈ J, Y k ⊆ c.X) ∧
              (∀ k ∈ J,
                IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
              ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
                t ∈ A →
                ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                  (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r) :=
  fun G₀ hG₀ ↦ by
  obtain ⟨seq_zf, hsm, hsf, hsapp, hhit⟩ := D.sec_cov G₀ hG₀
  exact hsec_cov_of_ran_seq S seq hseq hG₀ hsm hsf hsapp hhit

/-! ### 3. Concrete `RecChainInvariant` assembler -/

/-- Assemble `RecChainInvariant T S params` (and hence
`IndExtState s c P_tag δ T.θ` via `.to_limit_cf_omega_state`) by combining:
- `hgm_of_of_ground_params_auto` (using the ground-membership fields of
  `ModelParams`; see `ModelParams` typing note in `WideHooksPrepGoodModel.lean`),
- `hasPosExt_ext_of_nice_bundles` (`WidePackConcreteCode.lean`),
- `StageSecLocData.to_hsec_cov` and `StageSecLocData.loc_fam`,
- `ChainFusionInvariant` (`LimitFusionWitness` + thread agreement). -/
@[nolint defsWithUnderscore]
def build_recChainInvariant_concrete
    (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) T.θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    (hδ_H : δ ∈ heredCardLtIn s.ground.carrier T.θ)
    (hkinds_H : S.kinds ∈ heredCardLtIn s.ground.carrier T.θ)
    (hparams_H : params ∈ heredCardLtIn s.ground.carrier T.θ)
    {Bset : ZFSet.{u}} (hBM : Bset ∈ s.ground.carrier)
    (hBH : Bset ⊆ heredCardLtIn s.ground.carrier T.θ)
    (hBC : IsCountableIn s.ground.carrier Bset)
    (hBin : ∀ n, S.books n ∈ Bset)
    {Mset : ZFSet.{u}} (hMM : Mset ∈ s.middle.carrier)
    (hMH : Mset ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hMC : IsCountableIn s.middle.carrier Mset)
    (hMin : ∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
      (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset)
    (hEmbin : ∀ n k, (S.emb n k).fn ∈ Mset)
    (hcode_data : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∀ r l B,
        B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
        ∃ (gm : GoodCutModel s T.θ) (_mp : ModelParams S params gm)
          (_R : TowerRO S) (V₀ : ZFSet.{u}),
          (∀ a b, (S.emb a b).fn ∈ gm.middleSubmodel) ∧
          (∀ a b, ∀ p ∈ (S.iters a).poset.P, p ∈ gm.middleSubmodel →
            apply (S.emb a b).fn p ∈ gm.middleSubmodel) ∧
          V₀ ∈ s.middle.carrier ∧ V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          V₀ ⊆ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
          c.X ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
          B ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
          ElemExtAt S gm G₀ hG₀ V₀ ∧
          ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
            (∀ i a, spec i = .inl a →
              a ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧ a ∈ c.X) →
            ∃ C_pb C_nice p₀ Hpos Hneg E₀ α rk : ZFSet.{u},
              C_nice ∈ s.middle.carrier ∧
              C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + (m + l)))) (S.iters 0).poset.P ∧
              p₀ ∈ G₀ ∧ C_nice ∈ gm.middleSubmodel ∧ p₀ ∈ gm.middleSubmodel ∧
              Hpos ∈ gm.middleSubmodel ∧ Hneg ∈ gm.middleSubmodel ∧
              val G₀ (nameOfNice (S.iters 0).poset.one (codeBase (zfNat (0 + (m + l))))
                (S.iters 0).poset.P C_nice) = C_pb ∧
              CodeDecRel s c δ (S.emb 0 (m + l)) (0 + (m + l)) C_nice p₀ Hpos Hneg ∧
              IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
                (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
                (zfNat (0 + (m + l))) C_pb E₀ α rk ∧
              E₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
              α ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
              rk ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
              ∅ ∈ dom E₀ ∧ C_pb ⊆ codeBase (zfNat (0 + (m + l))) ∧
              (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X
                  (zfNat (m + l)),
                t ∈ pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                  c.X B r l m spec ↔ t ∈ apply E₀ ∅))
    (hsecloc : StageSecLocData S seq hseq)
    (hfusion : ChainFusionInvariant S params T.θ seq hseq)
    (hstage_V0 : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ m, IndGenAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀) ∧
          (∀ m, ElemExtAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)) :
    RecChainInvariant T S params where
  hparams := hparams
  h0_mem_δ := h0_mem_δ
  hlim := hlim
  seq := seq
  hseq := hseq
  hcof := hcof
  hseq_in_N := hseq_in_N
  stm := stm
  hkinds := hkinds
  hres := hres
  hEmbN := hEmbN
  hemb_appN := hemb_appN
  hmp_prev := hmp_prev
  hgm_of := hgm_of_of_ground_params_auto T S params hδ_H hkinds_H hparams_H
    hBM hBH hBC hBin hMM hMH hMC hMin hEmbin
  hpos_ext_ext := fun G₀ hG₀ ↦
    hasPosExt_ext_of_nice_bundles (T.pow_P0_H S) G₀ hG₀ (hcode_data G₀ hG₀)
  hsec_cov := hsecloc.to_hsec_cov
  hloc_fam := hsecloc.loc_fam
  hshared := fun gm mp G₀ hG₀ ↦ by
    obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE⟩ := hstage_V0 gm mp G₀ hG₀
    exact ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE,
      fun n x hx hxd hxN hxV G_seq hGel hGmb hGext A hAN hAs hAc hAm ↦
        hfusion.meet_ranks gm mp G₀ hG₀ V₀ stm hres n x hx hxd hxN hxV
          G_seq hGel hGmb hGext A hAN hAs hAc hAm,
      fun n k q hqP hqN x _ _ _ _ _ _ _ _ _ ↦ by
        obtain ⟨m, hm⟩ := hfusion.hq_lift mp hG₀ V₀ hqP hqN
        exact ⟨m, fun y hy hyd hyN hyV hdisj G_xy hGel hGmb hGext hcut ↦
          hm y hy hyd hyN hyV x hdisj G_xy hGel hGmb hGext hcut⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
