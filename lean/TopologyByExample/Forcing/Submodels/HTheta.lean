/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Model.Rank

/-!
# The sets of hereditary cardinality below `θ`

The levels `V_α` of the cumulative hierarchy in a transitive model `M` and the set `H(θ)` of the
sets in `M` whose transitive closure has size less than `θ` in `M`. Both are elements of `M`. For
regular `θ`, a subset of `H(θ)` of size less than `θ` belongs to `H(θ)`. Every set of the model lies
in `H(θ)` for some regular `θ`. If a member of `H(θ)` injects into a set with power set in `H(θ)`,
then its own power set is in `H(θ)`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One step of the cumulative hierarchy inside `M`: `V_α^M = ⋃_{β ∈ α} 𝒫^M(V_β^M)`. -/
def vStageStep (M : Set ZFSet.{u}) [TransitiveModel M] (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ v ∈ ran r, y ⊆ v)
    (TransitiveModel.powersetIn M (ZFSet.sUnion (ran r)))

theorem mem_vStageStep {x r y : ZFSet.{u}} (hr : r ∈ M) :
    y ∈ vStageStep M x r ↔ y ∈ M ∧ ∃ v ∈ ran r, y ⊆ v := by
  unfold vStageStep
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.sUnion_mem (ran_mem hr))]
  constructor
  · rintro ⟨⟨hyM, _⟩, h⟩; exact ⟨hyM, h⟩
  · rintro ⟨hyM, v, hv, hyv⟩
    exact ⟨⟨hyM, fun z hz => ZFSet.mem_sUnion.mpr ⟨v, hv, hyv hz⟩⟩, v, hv, hyv⟩

theorem vStageStep_mem {x r : ZFSet.{u}} (hr : r ∈ M) : vStageStep M x r ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ v ∈ ran (ρ 1), ρ 0 ⊆ v) :=
    PureDelta0.bex_ran 1 (PureDelta0.subset 1 0)
  have hD1 := hRaw.toDefinable1 (M := M) [r] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hr)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
    (TransitiveModel.powersetIn_mem (TransitiveModel.sUnion_mem (ran_mem hr)))

theorem definable3_vStageStep : Definable3 M (fun x r z => z = vStageStep M x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ y ∈ ρ 2, ∃ v ∈ ran (ρ 1), y ⊆ v) :=
    PureDelta0.ball 2 (PureDelta0.bex_ran 2 (PureDelta0.subset 1 0))
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (∃ v ∈ ran (ρ 2), ρ 0 ⊆ v) → ρ 0 ∈ ρ 3) :=
    (PureDelta0.bex_ran 2 (PureDelta0.subset 1 0)).imp (PureDelta0.mem 0 3)
  have hDef : DefinablePred M (fun ρ =>
      (∀ y ∈ ρ 2, ∃ v ∈ ran (ρ 1), y ⊆ v) ∧
      ∀ y ∈ M, (∃ v ∈ ran (ρ 1), y ⊆ v) → y ∈ ρ 2) :=
    (hRaw1.toDefinablePred (M := M)).and (DefinablePred.all (hRaw2.toDefinablePred (M := M)))
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext y
    rw [mem_vStageStep (hρ 1)]
    exact ⟨fun hy => ⟨hTrans (hρ 2) hy, h1 y hy⟩, fun ⟨hyM, hv⟩ => h2 y hyM hv⟩
  · intro heq; rw [heq]
    exact ⟨fun y hy => ((mem_vStageStep (hρ 1)).mp hy).2,
      fun y hyM hv => (mem_vStageStep (hρ 1)).mpr ⟨hyM, hv⟩⟩

/-- Cumulative hierarchy `V_α^M` inside `M`. -/
def vStageIn (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (vStageStep M) α

theorem vStageIn_mem {α : ZFSet.{u}} (hα : α ∈ M) : vStageIn M α ∈ M :=
  wfRec_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hα

theorem mem_vStageIn_iff {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    {y : ZFSet.{u}} :
    y ∈ vStageIn M α ↔ y ∈ M ∧ y.rank < α.rank := by
  induction α using ZFSet.inductionOn generalizing y with
  | h α ih =>
    unfold vStageIn
    rw [wfRec_eq]
    have hGrM : wfRecGraph (vStageStep M) α ∈ M :=
      wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hαM
    rw [mem_vStageStep hGrM]
    refine and_congr_right fun hyM => ?_
    constructor
    · rintro ⟨v, hvRan, hyv⟩
      obtain ⟨β, hβv⟩ := mem_ran.mp hvRan
      obtain ⟨β', hβ'α, hp⟩ := mem_wfRecGraph.mp hβv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hSubRank : y.rank ≤ β.rank := by
        rw [ZFSet.rank_le_iff]
        intro z hzy
        exact ((ih β hβ'α (TransitiveModel.trans hαM hβ'α) (hαOrd.mem hβ'α)).mp (hyv hzy)).2
      exact lt_of_le_of_lt hSubRank (ZFSet.rank_lt_of_mem hβ'α)
    · intro hyrk
      let β := y.rank.toZFSet
      have hβα : β ∈ α := by
        rw [← hαOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, hyrk, rfl⟩
      refine ⟨vStageIn M β, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩⟩, fun z hzy => ?_⟩
      refine (ih β hβα (TransitiveModel.trans hαM hβα) (hαOrd.mem hβα)).mpr
        ⟨TransitiveModel.trans hyM hzy, ?_⟩
      rw [Ordinal.rank_toZFSet]
      exact ZFSet.rank_lt_of_mem hzy

/-- Every ordinal `< x.rank` is the rank of some element of `tc x`. -/
theorem exists_mem_tc_rank_eq (x : ZFSet.{u}) {α : Ordinal.{u}} (hα : α < x.rank) :
    ∃ y ∈ tc x, y.rank = α := by
  induction x using ZFSet.inductionOn generalizing α with
  | h x ih =>
    obtain ⟨z, hzx, hαz⟩ := ZFSet.lt_rank_iff.mp hα
    rcases hαz.eq_or_lt with rfl | hlt
    · exact ⟨z, subset_tc x hzx, rfl⟩
    · obtain ⟨y, hyz, hyrk⟩ := ih z hzx hlt
      exact ⟨y, mem_tc_iff.mpr (Or.inr ⟨z, hzx, hyz⟩), hyrk⟩

/-- Every element of `tc x` has strictly smaller rank than `x`. -/
theorem rank_lt_of_mem_tc {x y : ZFSet.{u}} (hy : y ∈ tc x) : y.rank < x.rank := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    rcases mem_tc_iff.mp hy with hyx | ⟨z, hzx, hyz⟩
    · exact ZFSet.rank_lt_of_mem hyx
    · exact (ih z hzx hyz).trans (ZFSet.rank_lt_of_mem hzx)

/-- If `θ ∈ M` is a cardinal and `tc x` injects into some `κ ∈ θ`, then `x.rank < θ.rank`. -/
theorem rank_lt_of_tc_hasInjectionIn {θ x κ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (hxM : x ∈ M)
    (hκθ : κ ∈ θ) (hinj : HasInjectionIn M (tc x) κ) :
    x.rank < θ.rank := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let r := x.rank.toZFSet
  have hrM : r ∈ M := rank_toZFSet_mem hxM
  have hrOrd : ZFSet.IsOrdinal r := ZFSet.isOrdinal_toZFSet _
  have htcM : tc x ∈ M := tc_mem hxM
  -- The rank map `y ↦ y.rank.toZFSet` surjects `tc x` onto `r` inside `M`.
  have hRkDef := definable2_rank (M := M)
  let f := ZFSet.sep (fun p => ∃ y ∈ tc x, ∃ α ∈ r, α = y.rank.toZFSet ∧ p = ZFSet.pair y α)
    (ZFSet.prod (tc x) r)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ tc x, ∃ α ∈ r, α = y.rank.toZFSet ∧
        p = ZFSet.pair y α) :=
      (DefinablePred.bex_const hTrans htcM
        (DefinablePred.bex_const hTrans hrM
          ((hRkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem htcM hrM)
  have hfSurj : IsSurjection (tc x) r f := by
    refine ⟨⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun α hα => ?_⟩
    · have hyr : y.rank.toZFSet ∈ r := Ordinal.toZFSet_mem_toZFSet_iff.mpr (rank_lt_of_mem_tc hy)
      refine ⟨y.rank.toZFSet, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hyr⟩,
        y, hy, y.rank.toZFSet, hyr, rfl, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, y', _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rfl
    · obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
      obtain ⟨y, hy, hyrk⟩ := exists_mem_tc_rank_eq x ha
      exact ⟨y, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hα⟩,
        y, hy, a.toZFSet, hα, hyrk ▸ rfl, rfl⟩⟩
  have hrκ : HasInjectionIn M r κ :=
    hasInjectionIn_trans hrM htcM (hTrans hθM hκθ)
      (hasInjectionIn_of_hasSurjectionIn hrM htcM ⟨f, hfM, hfSurj⟩) hinj
  by_contra hge
  have hle : θ.rank ≤ r.rank := by rw [Ordinal.rank_toZFSet]; exact le_of_not_gt hge
  have hθSubr : θ ⊆ r := by
    rcases lt_or_eq_of_le hle with hlt | heq
    · have hθr : θ ∈ r := by
        rw [Ordinal.rank_toZFSet] at hlt
        rw [← hθCard.1.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
      exact hrOrd.isTransitive _ hθr
    · have : θ = r := by rw [← hθCard.1.toZFSet_rank_eq, heq, hrOrd.toZFSet_rank_eq]
      exact this ▸ fun _ h => h
  exact hθCard.2 κ hκθ
    (hasInjectionIn_trans hθM hrM (hTrans hθM hκθ) (hasInjectionIn_of_subset hθM hθSubr) hrκ)

/-- `t = tc x` is definable inside `M`. -/
theorem definable2_tc : Definable2 M (fun x t => t = tc x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hIsTrans (k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (ρ k).IsTransitive) :=
    (PureDelta0.ball k (PureDelta0.ball 0 (PureDelta0.mem 0 (k + 2)))).of_iff fun ρ => Iff.rfl
  have hDef : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 1 ∧ (ρ 1).IsTransitive ∧
      ∀ s ∈ M, ρ 0 ⊆ s → s.IsTransitive → ρ 1 ⊆ s) :=
    ((Delta0Pred.subset hTrans hNe 0 1).toDefinable).and
      (((hIsTrans 1).toDefinablePred (M := M)).and
        (DefinablePred.all
          (((Delta0Pred.subset hTrans hNe 1 0).toDefinable).imp
            (((hIsTrans 0).toDefinablePred (M := M)).imp
              (Delta0Pred.subset hTrans hNe 2 0).toDefinable))))
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨hsub, htTrans, hmin⟩
    exact ZFSet.ext fun z =>
      ⟨fun hz => hmin (tc (ρ 0)) (tc_mem (hρ 0)) (subset_tc (ρ 0)) (isTransitive_tc (ρ 0)) hz,
       fun hz => tc_subset_of_isTransitive hsub htTrans hz⟩
  · intro heq; rw [heq]
    exact ⟨subset_tc _, isTransitive_tc _, fun _ _ hsub hs => tc_subset_of_isTransitive hsub hs⟩

/-- Internal `H(θ)^M`: sets `x ∈ M` whose transitive closure has cardinality `< θ` in `M`. -/
def heredCardLtIn (M : Set ZFSet.{u}) [TransitiveModel M] (θ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ κ ∈ θ, HasInjectionIn M (tc x) κ) (vStageIn M θ)

theorem heredCardLtIn_mem {θ : ZFSet.{u}} (hθM : θ ∈ M) : heredCardLtIn M θ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hTcDef := definable2_tc (M := M)
  have hP : Definable1 M (fun x =>
      ∃ t ∈ M, t = tc x ∧ ∃ κ ∈ θ, ∃ f ∈ M, IsInjection t κ f) :=
    (DefinablePred.ex
      ((hTcDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (DefinablePred.bex_const hTrans hθM
          (DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 2 1 0).toDefinable)))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP' : Definable1 M (fun x => ∃ κ ∈ θ, HasInjectionIn M (tc x) κ) :=
    hP.of_iff fun ρ hρ =>
      ⟨fun ⟨t, _, ht, κ, hκ, f, hfM, hf⟩ => ⟨κ, hκ, f, hfM, ht ▸ hf⟩,
       fun ⟨κ, hκ, f, hfM, hf⟩ => ⟨tc (ρ 0), tc_mem (hρ 0), rfl, κ, hκ, f, hfM, hf⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP' (vStageIn_mem hθM)

/-- Characterization of `H(θ)^M` for any cardinal `θ ∈ M`: `x ∈ H(θ)^M ↔ x ∈ M ∧ |tc x|^M < θ`. -/
theorem mem_heredCardLtIn {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) :
    x ∈ heredCardLtIn M θ ↔ x ∈ M ∧ ∃ κ ∈ θ, HasInjectionIn M (tc x) κ := by
  unfold heredCardLtIn
  rw [ZFSet.mem_sep, mem_vStageIn_iff hθM hθCard.1]
  constructor
  · rintro ⟨⟨hxM, _⟩, h⟩; exact ⟨hxM, h⟩
  · rintro ⟨hxM, κ, hκθ, hinj⟩
    exact ⟨⟨hxM, rank_lt_of_tc_hasInjectionIn hθM hθCard hxM hκθ hinj⟩, κ, hκθ, hinj⟩

/-- `H(θ)^M` is transitive for any cardinal `θ ∈ M`. -/
theorem heredCardLtIn_isTransitive {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) :
    (heredCardLtIn M θ).IsTransitive := by
  intro x hx y hyx
  obtain ⟨hxM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
  have hyM := TransitiveModel.trans hxM hyx
  have hsub : tc y ⊆ tc x := fun z hz => mem_tc_iff.mpr (Or.inr ⟨y, hyx, hz⟩)
  exact (mem_heredCardLtIn hθM hθCard).mpr ⟨hyM, κ, hκθ,
    hasInjectionIn_trans (tc_mem hyM) (tc_mem hxM) (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem hyM) hsub) hinj⟩

/-- Every `M`-subset of an element of `H(θ)^M` belongs to `H(θ)^M`. -/
theorem subset_mem_heredCardLtIn_of_mem {θ a b : ZFSet.{u}} (hθM : θ ∈ M)
    (hθCard : IsCardinalIn M θ) (haM : a ∈ M) (hb : b ∈ heredCardLtIn M θ) (hab : a ⊆ b) :
    a ∈ heredCardLtIn M θ := by
  obtain ⟨hbM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθCard).mp hb
  have htcSub : tc a ⊆ tc b :=
    tc_subset_of_isTransitive (fun z hz => subset_tc b (hab hz)) (isTransitive_tc b)
  exact (mem_heredCardLtIn hθM hθCard).mpr ⟨haM, κ, hκθ,
    hasInjectionIn_trans (tc_mem haM) (tc_mem hbM) (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem haM) htcSub) hinj⟩

/-- Any ordinal `α ∈ θ` belongs to `H(θ)^M` (for any cardinal `θ ∈ M`). -/
theorem ordinal_mem_heredCardLtIn {θ α : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hαθ : α ∈ θ) : α ∈ heredCardLtIn M θ := by
  have hαM := TransitiveModel.trans hθM hαθ
  have htcEq : tc α = α := ZFSet.ext fun z =>
    ⟨fun hz => tc_subset_of_isTransitive (fun _ h => h) (hθCard.1.mem hαθ).isTransitive hz,
     fun hz => subset_tc α hz⟩
  refine (mem_heredCardLtIn hθM hθCard).mpr ⟨hαM, α, hαθ, ?_⟩
  rw [htcEq]; exact hasInjectionIn_refl hαM

theorem omega_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) : ZFSet.omega.{u} ∈ heredCardLtIn M θ :=
  ordinal_mem_heredCardLtIn hθM hθCard hWθ

theorem aleph1In_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ) : aleph1In M ∈ heredCardLtIn M θ :=
  ordinal_mem_heredCardLtIn hθM hθCard h1θ

theorem empty_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ :=
  heredCardLtIn_isTransitive hθM hθCard _ (omega_mem_heredCardLtIn hθM hθCard hWθ) ZFSet.omega_zero

/-- For a regular uncountable cardinal `θ ∈ M`, any set `a ∈ M` of size `< θ` whose elements all
lie in `H(θ)^M` belongs to `H(θ)^M`. -/
theorem mem_heredCardLtIn_of_subset {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (haM : a ∈ M) (haSub : a ⊆ heredCardLtIn M θ) (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ) :
    a ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hTcDef := definable2_tc (M := M)
  -- Collect `F = { tc y | y ∈ a } ∈ M` via Replacement!
  have hFun : ∀ y ∈ a, ∃! t, t ∈ M ∧ t = tc y := fun y hy =>
    ⟨tc y, ⟨tc_mem (hTrans haM hy), rfl⟩, fun _ ⟨_, heq⟩ => heq⟩
  obtain ⟨F, hFM, hF⟩ := TransitiveModel.replacement_of_definable hTcDef haM hFun
  have hFlt : ∃ κ ∈ θ, HasInjectionIn M F κ := by
    obtain ⟨κ, hκθ, haκ⟩ := haLt
    have hκM := hTrans hθM hκθ
    let surj := ZFSet.sep (fun p => ∃ y ∈ a, ∃ t ∈ F, t = tc y ∧ p = ZFSet.pair y t)
      (ZFSet.prod a F)
    have hSurjM : surj ∈ M := by
      have hP : Definable1 M (fun p => ∃ y ∈ a, ∃ t ∈ F, t = tc y ∧ p = ZFSet.pair y t) :=
        (DefinablePred.bex_const hTrans haM
          (DefinablePred.bex_const hTrans hFM
            ((hTcDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem haM hFM)
    have hSurj : HasSurjectionIn M a F := by
      refine ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun t ht => ?_⟩
      · have htcF : tc y ∈ F := (hF (tc y)).mpr ⟨tc_mem (hTrans haM hy), y, hy, rfl⟩
        refine ⟨tc y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, htcF⟩,
          y, hy, tc y, htcF, rfl, rfl⟩, fun t' ht' => ?_⟩
        obtain ⟨_, y', _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp ht'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
      · obtain ⟨_, y, hya, rfl⟩ := (hF t).mp ht
        exact ⟨y, hya, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hya, ht⟩,
          y, hya, tc y, ht, rfl, rfl⟩⟩
    exact ⟨κ, hκθ, hasInjectionIn_trans hFM haM hκM
      (hasInjectionIn_of_hasSurjectionIn hFM haM hSurj) haκ⟩
  have hFmemLt : ∀ t ∈ F, ∃ κ ∈ θ, HasInjectionIn M t κ := fun t ht => by
    obtain ⟨_, y, hya, rfl⟩ := (hF t).mp ht
    exact ((mem_heredCardLtIn hθM hθReg.1).mp (haSub hya)).2
  obtain ⟨κ₁, hκ₁θ, hUκ₁⟩ :=
    hasInjectionIn_sUnion_lt_of_regular hθM hθReg hWθ hFM hFlt hFmemLt
  -- Now `tc a = a ∪ ⋃₀ F = ⋃₀ {a, ⋃₀ F}`, a 2-element union of `< θ`-sized sets!
  have htcEq : tc a = ZFSet.sUnion ({a, ZFSet.sUnion F} : ZFSet.{u}) := by
    ext z
    rw [mem_tc_iff, ZFSet.mem_sUnion]
    constructor
    · rintro (hza | ⟨y, hya, hzy⟩)
      · exact ⟨a, ZFSet.mem_pair.mpr (Or.inl rfl), hza⟩
      · exact ⟨ZFSet.sUnion F, ZFSet.mem_pair.mpr (Or.inr rfl),
          ZFSet.mem_sUnion.mpr ⟨tc y, (hF (tc y)).mpr ⟨tc_mem (hTrans haM hya), y, hya, rfl⟩, hzy⟩⟩
    · rintro ⟨w, hw, hzw⟩
      rcases ZFSet.mem_pair.mp hw with rfl | rfl
      · exact Or.inl hzw
      · obtain ⟨t, htF, hzt⟩ := ZFSet.mem_sUnion.mp hzw
        obtain ⟨_, y, hya, rfl⟩ := (hF t).mp htF
        exact Or.inr ⟨y, hya, hzt⟩
  have hPairM : ({a, ZFSet.sUnion F} : ZFSet.{u}) ∈ M :=
    TransitiveModel.upair_mem haM (TransitiveModel.sUnion_mem hFM)
  have hPairLt : ∃ κ ∈ θ, HasInjectionIn M ({a, ZFSet.sUnion F} : ZFSet.{u}) κ :=
    ⟨ZFSet.omega, hWθ, isCountableIn_upair haM (TransitiveModel.sUnion_mem hFM)⟩
  have hPairMemLt : ∀ w ∈ ({a, ZFSet.sUnion F} : ZFSet.{u}), ∃ κ ∈ θ, HasInjectionIn M w κ := by
    intro w hw; rcases ZFSet.mem_pair.mp hw with rfl | rfl
    · exact haLt
    · exact ⟨κ₁, hκ₁θ, hUκ₁⟩
  obtain ⟨κ, hκθ, hκInj⟩ :=
    hasInjectionIn_sUnion_lt_of_regular hθM hθReg hWθ hPairM hPairLt hPairMemLt
  exact (mem_heredCardLtIn hθM hθReg.1).mpr ⟨haM, κ, hκθ, htcEq ▸ hκInj⟩

theorem upair_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    ({x, y} : ZFSet.{u}) ∈ heredCardLtIn M θ := by
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hx).1
  have hyM := ((mem_heredCardLtIn hθM hθReg.1).mp hy).1
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.upair_mem hxM hyM)
    (fun z hz => by rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    ⟨ZFSet.omega, hWθ, isCountableIn_upair hxM hyM⟩

theorem singleton_mem_heredCardLtIn {θ x : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) : ({x} : ZFSet.{u}) ∈ heredCardLtIn M θ := by
  simpa only [ZFSet.pair_eq_singleton] using upair_mem_heredCardLtIn hθM hθReg hWθ hx hx

theorem pair_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    ZFSet.pair x y ∈ heredCardLtIn M θ :=
  upair_mem_heredCardLtIn hθM hθReg hWθ
    (singleton_mem_heredCardLtIn hθM hθReg hWθ hx)
    (upair_mem_heredCardLtIn hθM hθReg hWθ hx hy)

theorem sUnion_mem_heredCardLtIn {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (_hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) : ZFSet.sUnion a ∈ heredCardLtIn M θ := by
  obtain ⟨haM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  have hSub : ZFSet.sUnion a ⊆ tc a := fun z hz => by
    obtain ⟨y, hya, hzy⟩ := ZFSet.mem_sUnion.mp hz
    exact mem_tc_iff.mpr (Or.inr ⟨y, hya, subset_tc y hzy⟩)
  have htcSub : tc (ZFSet.sUnion a) ⊆ tc a := tc_subset_of_isTransitive hSub (isTransitive_tc a)
  exact (mem_heredCardLtIn hθM hθReg.1).mpr ⟨TransitiveModel.sUnion_mem haM, κ, hκθ,
    hasInjectionIn_trans (tc_mem (TransitiveModel.sUnion_mem haM)) (tc_mem haM)
      (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem (TransitiveModel.sUnion_mem haM)) htcSub) hinj⟩

theorem union_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    x ∪ y ∈ heredCardLtIn M θ := by
  have : x ∪ y = ZFSet.sUnion ({x, y} : ZFSet.{u}) := by
    ext z; simp only [ZFSet.mem_union, ZFSet.sUnion_pair]
  rw [this]
  exact sUnion_mem_heredCardLtIn hθM hθReg hWθ (upair_mem_heredCardLtIn hθM hθReg hWθ hx hy)

theorem insert_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    insert x y ∈ heredCardLtIn M θ := by
  rw [ZFSet.insert_eq]
  exact union_mem_heredCardLtIn hθM hθReg hWθ (singleton_mem_heredCardLtIn hθM hθReg hWθ hx) hy

theorem prod_mem_heredCardLtIn {θ a b : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ZFSet.prod a b ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨haM, κ₁, hκ₁θ, haInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  obtain ⟨hbM, κ₂, hκ₂θ, hbInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hb
  have haκ₁ : HasInjectionIn M a κ₁ :=
    hasInjectionIn_trans haM (tc_mem haM) (hTrans hθM hκ₁θ)
      (hasInjectionIn_of_subset haM (subset_tc a)) haInj
  have hbκ₂ : HasInjectionIn M b κ₂ :=
    hasInjectionIn_trans hbM (tc_mem hbM) (hTrans hθM hκ₂θ)
      (hasInjectionIn_of_subset hbM (subset_tc b)) hbInj
  -- Bound `|a × b|` using an infinite cardinal `μ < θ` above `ω, κ₁, κ₂`.
  let γ := ZFSet.omega.{u} ∪ κ₁ ∪ κ₂
  have hγθ : γ ∈ θ :=
    union_mem_of_isOrdinal hθReg.1.1 (union_mem_of_isOrdinal hθReg.1.1 hWθ hκ₁θ) hκ₂θ
  have hγM : γ ∈ M := hTrans hθM hγθ
  have hγOrd : ZFSet.IsOrdinal γ :=
    isOrdinal_union (isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hκ₁θ)) (hθReg.1.1.mem hκ₂θ)
  let μ := cardIn M γ
  have hμM : μ ∈ M := cardIn_mem hγM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
  have hμSubγ : μ ⊆ γ := cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
  have hμθ : μ ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
    · exact heq ▸ hγθ
    · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hμCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))
          (hasInjectionIn_cardIn hγM)
      exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
  have haμ : HasInjectionIn M a μ :=
    hasInjectionIn_trans haM (hTrans hθM hκ₁θ) hμM haκ₁
      (hasInjectionIn_trans (hTrans hθM hκ₁θ) hγM hμM
        (hasInjectionIn_of_subset (hTrans hθM hκ₁θ) fun z hz =>
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))
        (hasInjectionIn_cardIn hγM))
  have hbμ : HasInjectionIn M b μ :=
    hasInjectionIn_trans hbM (hTrans hθM hκ₂θ) hμM hbκ₂
      (hasInjectionIn_trans (hTrans hθM hκ₂θ) hγM hμM
        (hasInjectionIn_of_subset (hTrans hθM hκ₂θ) fun z hz =>
          ZFSet.mem_union.mpr (Or.inr hz)) (hasInjectionIn_cardIn hγM))
  -- Build injection `a × b ↪ μ × μ ↪ μ`.
  have hProdInj : HasInjectionIn M (ZFSet.prod a b) μ := by
    obtain ⟨f, hfM, hfInj⟩ := haμ
    obtain ⟨g, hgM, hgInj⟩ := hbμ
    let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ μ, ∃ v ∈ μ,
        ZFSet.pair x u ∈ f ∧ ZFSet.pair y v ∈ g ∧
        p = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v))
      (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod μ μ))
    have hhM : h ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ u ∈ ρ 3, ∃ v ∈ ρ 3,
            ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair y v ∈ ρ 5 ∧
            ∃ q₁ q₂, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₁ = ZFSet.pair x y ∧ q₂ = ZFSet.pair u v) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 2 0 9).and
            (PureDelta0.bex_pair 4 ((PureDelta0.isPair 5 4 1).and (PureDelta0.isPair 3 2 0))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [a, b, μ, f, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun x => and_congr_right fun _ =>
          exists_congr fun y => and_congr_right fun _ =>
          exists_congr fun u => and_congr_right fun _ =>
          exists_congr fun v => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨q₁, q₂, h0, h1, h2⟩ => by rw [h1, h2] at h0; exact h0,
         fun h0 => ⟨_, _, h0, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem haM hbM)
          (TransitiveModel.prod_mem hμM hμM))
    have hhInj : HasInjectionIn M (ZFSet.prod a b) (ZFSet.prod μ μ) := by
      refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨u, hxu, _⟩ := hfInj.1.2 x hx
        obtain ⟨v, hyv, _⟩ := hgInj.1.2 y hy
        have huμ := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxu)).2
        have hvμ := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hyv)).2
        refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨huμ, hvμ⟩⟩,
            x, hx, y, hy, u, huμ, v, hvμ, hxu, hyv, rfl⟩, fun w' hw' => ?_⟩
        obtain ⟨_, x', _, y', _, u', _, v', _, hx'u', hy'v', hp⟩ := ZFSet.mem_sep.mp hw'
        obtain ⟨hxy, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
        rw [(isFunction_of_isFunc hfInj.1).2 x u' u hx'u' hxu,
            (isFunction_of_isFunc hgInj.1).2 y v' v hy'v' hyv]
      · obtain ⟨_, x₁, hx₁, y₁, hy₁, u₁, hu₁, v₁, hv₁, hf₁, hg₁, hp₁⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, x₂, hx₂, y₂, hy₂, u₂, _, v₂, _, hf₂, hg₂, hp₂⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
        rw [hfInj.2 x₁ hx₁ x₂ hx₂ u₁ hu₁ hf₁ hf₂, hgInj.2 y₁ hy₁ y₂ hy₂ v₁ hv₁ hg₁ hg₂]
    exact hasInjectionIn_trans (TransitiveModel.prod_mem haM hbM)
      (TransitiveModel.prod_mem hμM hμM) hμM hhInj (hasInjectionIn_card_prod_self hμM hμCard hWμ)
  refine mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.prod_mem haM hbM)
    (fun z hz => ?_) ⟨μ, hμθ, hProdInj⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact pair_mem_heredCardLtIn hθM hθReg hWθ
    (heredCardLtIn_isTransitive hθM hθReg.1 a ha hx)
    (heredCardLtIn_isTransitive hθM hθReg.1 b hb hy)

theorem finSeqs_mem_heredCardLtIn {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) : finSeqs a ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨haM, κ, hκθ, haInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  have hWa : ZFSet.prod ZFSet.omega.{u} a ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) ha
  have hFSub : finSeqs a ⊆ heredCardLtIn M θ := fun s hs => by
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    have hsM : s ∈ M := hTrans (finSeqs_mem_of_mem haM) hs
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsM hWa fun p hp => ?_
    obtain ⟨i, hin, y, hya, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hnW hin, hya⟩
  -- Bound `|finSeqs a|` using an infinite cardinal `μ < θ` with `a ↪ μ`.
  let γ := ZFSet.omega.{u} ∪ κ
  have hγθ : γ ∈ θ := union_mem_of_isOrdinal hθReg.1.1 hWθ hκθ
  have hγM : γ ∈ M := hTrans hθM hγθ
  have hγOrd : ZFSet.IsOrdinal γ := isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hκθ)
  let μ := cardIn M γ
  have hμM : μ ∈ M := cardIn_mem hγM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
  have hμSubγ : μ ⊆ γ := cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
  have hμθ : μ ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
    · exact heq ▸ hγθ
    · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hμCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl hz)) (hasInjectionIn_cardIn hγM)
      exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
  have haμ : HasInjectionIn M a μ :=
    hasInjectionIn_trans haM (tc_mem haM) hμM (hasInjectionIn_of_subset haM (subset_tc a))
      (hasInjectionIn_trans (tc_mem haM) (hTrans hθM hκθ) hμM haInj
        (hasInjectionIn_trans (hTrans hθM hκθ) hγM hμM
          (hasInjectionIn_of_subset (hTrans hθM hκθ) fun z hz =>
            ZFSet.mem_union.mpr (Or.inr hz)) (hasInjectionIn_cardIn hγM)))
  have hFinInj : HasInjectionIn M (finSeqs a) μ :=
    hasInjectionIn_trans (finSeqs_mem_of_mem haM) (finSeqs_mem_of_mem hμM) hμM
      (hasInjectionIn_finSeqs_map haM hμM haμ)
      (hasInjectionIn_finSeqs_card hμM hμCard hWμ (finSeqs_mem_of_mem hμM))
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (finSeqs_mem_of_mem haM) hFSub ⟨μ, hμθ, hFinInj⟩

/-- For every `x ∈ M`, there exists a regular uncountable cardinal `θ ∈ M` with `ω₁^M ∈ θ` and
`x ∈ H(θ)^M`. -/
theorem exists_regular_uncountable_cardinal_with {x : ZFSet.{u}} (hxM : x ∈ M) :
    ∃ θ ∈ M, IsRegularCardinalIn M θ ∧ aleph1In M ∈ θ ∧ x ∈ heredCardLtIn M θ := by
  let α := cardIn M (tc x)
  have hαM : α ∈ M := cardIn_mem (tc_mem hxM)
  have hαOrd : ZFSet.IsOrdinal α := isOrdinal_cardIn (tc_mem hxM)
  let β := aleph1In M ∪ α
  have hβM : β ∈ M := TransitiveModel.union_mem aleph1In_mem hαM
  have hβOrd : ZFSet.IsOrdinal β := isOrdinal_union (isOrdinal_aleph1In (M := M)) hαOrd
  let μ := cardSuccIn M β
  have hμM : μ ∈ M := cardSuccIn_mem hβM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardSuccIn hβM
  have hβμ : β ∈ μ := mem_cardSuccIn_of_isOrdinal hβM hβOrd
  have hWμ : ZFSet.omega.{u} ⊆ μ := fun z hz =>
    hμCard.1.isTransitive _ hβμ (ZFSet.mem_union.mpr (Or.inl (omega_subset_aleph1In hz)))
  let θ := cardSuccIn M μ
  have hθM : θ ∈ M := cardSuccIn_mem hμM
  obtain ⟨hθReg, _⟩ := isRegularCardinalIn_cardSuccIn hμM hμCard hWμ
  have hμθ : μ ∈ θ := mem_cardSuccIn_of_isOrdinal hμM hμCard.1
  have hβθ : β ∈ θ := hθReg.1.1.isTransitive.mem_trans hβμ hμθ
  have h1θ : aleph1In M ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hβOrd with
      hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hβθ
    · exact heq ▸ hβθ
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hαθ : α ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hβOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hβθ
    · exact heq ▸ hβθ
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  exact ⟨θ, hθM, hθReg, h1θ,
    (mem_heredCardLtIn hθM hθReg.1).mpr ⟨hxM, α, hαθ, hasInjectionIn_cardIn (tc_mem hxM)⟩⟩

open TransitiveModel in
/-- If `A` injects into `B` and the power set of `B` is in `H(θ)`, then so is that of `A`. -/
theorem powersetIn_mem_heredCardLtIn_of_injection {θ A B : ZFSet.{u}} (hθ : θ ∈ M)
    (hreg : IsRegularCardinalIn M θ) (hω : ZFSet.omega.{u} ∈ θ) (hA : A ∈ heredCardLtIn M θ)
    (hB : B ∈ M) (hi : HasInjectionIn M A B) (hp : powersetIn M B ∈ heredCardLtIn M θ) :
    powersetIn M A ∈ heredCardLtIn M θ := by
  have hAV := ((mem_heredCardLtIn hθ hreg.1).mp hA).1
  obtain ⟨-, μ, hμ, hc⟩ := (mem_heredCardLtIn hθ hreg.1).mp hp
  have hm := powersetIn_mem hAV
  have hpB := powersetIn_mem hB
  refine mem_heredCardLtIn_of_subset hθ hreg hω hm (fun x hx ↦ ?_) ⟨μ, hμ, ?_⟩
  · obtain ⟨hx, hxA⟩ := (mem_powersetIn hAV).mp hx
    exact subset_mem_heredCardLtIn_of_mem hθ hreg.1 hx hA hxA
  · exact hasInjectionIn_trans hm (tc_mem hpB) (trans hθ hμ)
      (hasInjectionIn_trans hm hpB (tc_mem hpB)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hAV hB hi)
        (hasInjectionIn_of_subset hpB (subset_tc _))) hc

open TransitiveModel in
/-- The ordinals in `H(θ)` are members of `θ`. -/
theorem mem_of_isOrdinal_of_mem_heredCardLtIn {θ A : ZFSet.{u}} (hθ : θ ∈ M)
    (hc : IsCardinalIn M θ) (hA : A.IsOrdinal) (h : A ∈ heredCardLtIn M θ) : A ∈ θ := by
  obtain ⟨hAV, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hc).mp h
  have hθA : ¬ θ ⊆ A := fun hs ↦ hc.2 μ hμ (hasInjectionIn_trans hθ (tc_mem hAV) (trans hθ hμ)
    (hasInjectionIn_of_subset hθ (hs.trans (subset_tc A))) hi)
  rcases hA.mem_trichotomous hc.1 with h | h | h
  · exact h
  · exact (hθA h.symm.subset).elim
  · exact (hθA (hA.isTransitive _ h)).elim

end TopologyByExample.Forcing
