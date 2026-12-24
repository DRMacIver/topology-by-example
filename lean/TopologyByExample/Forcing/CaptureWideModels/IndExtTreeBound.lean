/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeCheck

/-!
# `N ≺ H(θ)` closure helpers and `exists_elem_from_bound` for Case 1 `S`

Provides:
1. `elemSubmodel_apply_mem_h`, `elemSubmodel_restrict_mem_h`,
   `elemSubmodel_insert_mem_h`, `elemSubmodel_dom_mem_h`.
2. `D0F.fromAboveRecordD0` and `D0F.eval_fromAboveRecordD0`: bounded forcing
   formula for `FromAbove Ω (apply U Ω) R γ` operating directly on the
   `CaptureBranch.TreeName` record name `U` (no separate `π`-name needed).
3. `exists_elem_from_bound`: for any countable `𝒜 ∈ N` of conditions
   `(a, u) ∈ (S'.iters n).poset.P`, finds a single level `γ ∈ N ∩ Ω` such
   that forcing `D0F.fromAboveRecordD0` at `γ` is dense in `(S.iters n).poset`
   for every `(a, u) ∈ 𝒜` with `δ ∈ dom u`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureGuides CaptureBranch ZFFormula
open CaptureIteration CaptureIteration.Plan CaptureWide CaptureTheta

/-! ### 1. Basic `N ≺ H(θ)` closure helpers -/

/-- `w ∈ H(θ)^M` whenever `ZFSet.pair x w ∈ H(θ)^M`. -/
private theorem snd_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x w : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hp : ZFSet.pair x w ∈ heredCardLtIn M θ) : w ∈ heredCardLtIn M θ :=
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  hHTrans _ (hHTrans _ hp (ZFSet.mem_pair.mpr (.inr rfl)))
    (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))

/-- `apply F x ∈ N` whenever `N ≺ H(θ)^M` contains `F` and `x`. -/
theorem elemSubmodel_apply_mem_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N F x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hFN : F ∈ N) (hxN : x ∈ N) :
    apply F x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hFH := hEl.1 hFN
  have hxH := hEl.1 hxN
  have hFM := ((mem_heredCardLtIn hθM hθReg.1).mp hFH).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1
  have haH : apply F x ∈ heredCardLtIn M θ := by
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (apply_mem hFM hxM)
      (tc_mem_heredCardLtIn hθM hθReg.1 hFH) fun z hz ↦ ?_
    obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
    have hxw := (ZFSet.mem_sep.mp hw).2
    have hwtc : w ∈ tc F :=
      isTransitive_tc F _ (isTransitive_tc F _ (subset_tc F hxw)
        (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
    exact isTransitive_tc F w hwtc hzw
  let φ : ZFFormula :=
    .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3) (.ex (.and (isPair 5 0 1) (.mem 2 0))))))
  -- `0=y, 1=F, 2=x`
  have hφ_iff : ∀ y ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons y (envCons F (fun _ ↦ x))) ↔
      y = apply F x := fun y hyH ↦ by
    simp only [φ, realize_all, realize_iff, realize_mem, realize_ex, realize_and,
      envCons_zero, envCons_succ]
    constructor
    · intro h; refine ZFSet.ext fun z ↦ ?_
      by_cases hzH : z ∈ heredCardLtIn M θ
      · rw [h z hzH, apply, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨p, hpH, hpF, w, _, hpw, hzw⟩
          have hpeq : p = ZFSet.pair x w := by
            simpa [envCons_zero, envCons_succ] using (realize_isPair hT hpH).mp hpw
          rw [hpeq] at hpF
          exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hpF⟩, hpF⟩, hzw⟩
        · rintro ⟨w, hw, hzw⟩
          have hxw := (ZFSet.mem_sep.mp hw).2
          have hpH := hHTrans _ hFH hxw
          have hwH := snd_mem_heredCardLtIn_h hθM hθReg.1 hpH
          exact ⟨ZFSet.pair x w, hpH, hxw, w, hwH,
            (realize_isPair hT hpH).mpr (by simp [envCons_zero, envCons_succ]), hzw⟩
      · exact ⟨fun hz ↦ (hzH (hHTrans _ hyH hz)).elim,
          fun hz ↦ (hzH (hHTrans _ haH hz)).elim⟩
    · intro he z hzH
      rw [he, apply, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨w, hw, hzw⟩
        have hxw := (ZFSet.mem_sep.mp hw).2
        have hpH := hHTrans _ hFH hxw
        have hwH := snd_mem_heredCardLtIn_h hθM hθReg.1 hpH
        exact ⟨ZFSet.pair x w, hpH, hxw, w, hwH,
          (realize_isPair hT hpH).mpr (by simp [envCons_zero, envCons_succ]), hzw⟩
      · rintro ⟨p, hpH, hpF, w, _, hpw, hzw⟩
        have hpeq : p = ZFSet.pair x w := by
          simpa [envCons_zero, envCons_succ] using (realize_isPair hT hpH).mp hpw
        rw [hpeq] at hpF
        exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hpF⟩, hpF⟩, hzw⟩
  obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := φ)
    (ρ := envCons F (fun _ ↦ x))
    (fun i ↦ by cases i with | zero => exact hFN | succ _ => exact hxN)
    ⟨apply F x, haH, (hφ_iff _ haH).mpr rfl⟩
  exact ((hφ_iff y (hEl.1 hyN)).mp hyR) ▸ hyN

/-- `dom x ∈ N` whenever `N ≺ H(θ)^M` contains `x`. -/
theorem elemSubmodel_dom_mem_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hxN : x ∈ N) :
    dom x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hxH := hEl.1 hxN
  have hdH := dom_mem_heredCardLtIn_h hθM hθReg.1 hxH
  let φ : ZFFormula := .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3) (.ex (isPair 2 0 1)))))
  have hφ_iff : ∀ d ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons d (fun _ ↦ x)) ↔ d = dom x :=
    fun d hdH' ↦ by
      simp only [φ, realize_all, realize_iff, realize_mem, realize_ex, realize_and,
        envCons_zero, envCons_succ]
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hzH : z ∈ heredCardLtIn M θ
        · rw [h z hzH, mem_dom]
          constructor
          · rintro ⟨p, hpH, hpx, y, _, hp⟩
            exact ⟨y, (realize_isPair hT hpH).mp hp ▸ hpx⟩
          · rintro ⟨y, hxy⟩
            have hpH := hHTrans _ hxH hxy
            have hyH := snd_mem_heredCardLtIn_h hθM hθReg.1 hpH
            exact ⟨ZFSet.pair z y, hpH, hxy, y, hyH, (realize_isPair hT hpH).mpr rfl⟩
        · exact ⟨fun hz ↦ (hzH (hHTrans _ hdH' hz)).elim,
            fun hz ↦ (hzH (hHTrans _ hdH hz)).elim⟩
      · intro he z hzH
        rw [he, mem_dom]
        constructor
        · rintro ⟨y, hxy⟩
          have hpH := hHTrans _ hxH hxy
          have hyH := snd_mem_heredCardLtIn_h hθM hθReg.1 hpH
          exact ⟨ZFSet.pair z y, hpH, hxy, y, hyH, (realize_isPair hT hpH).mpr rfl⟩
        · rintro ⟨p, hpH, hpx, y, _, hp⟩
          exact ⟨y, (realize_isPair hT hpH).mp hp ▸ hpx⟩
  have _ := hωθ
  obtain ⟨d, hdN, hdR⟩ := elemSubmodel_witness hEl (φ := φ) (ρ := fun _ ↦ x) (fun _ ↦ hxN)
    ⟨dom x, hdH, (hφ_iff _ hdH).mpr rfl⟩
  exact ((hφ_iff d (hEl.1 hdN)).mp hdR) ▸ hdN

/-- `restrict u δ ∈ N` whenever `N ≺ H(θ)^M` contains `u` and `δ`. -/
theorem elemSubmodel_restrict_mem_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N u δ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (huN : u ∈ N) (hδN : δ ∈ N) :
    restrict u δ ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have huH := hEl.1 huN
  have huM := ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
  have hδM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
  have hrH : restrict u δ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem huM hδM) huH
      (fun _ h ↦ (mem_restrict.mp h).1)
  refine elemSubmodel_sep_mem hEl hHTrans
    (φ := .ex (.and (.mem 0 2) (.ex (isPair 1 0 2))))
    (ρ := fun _ ↦ δ) (fun _ ↦ hδN) huN hrH (fun _ h ↦ (mem_restrict.mp h).1) fun z hz ↦ ?_
  have hzH := hHTrans _ huH hz
  rw [mem_restrict]
  simp only [realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, l, hl, y, he⟩
    have hlH := hHTrans _ (hEl.1 hδN) hl
    have hyH := snd_mem_heredCardLtIn_h hθM hθReg.1 (he ▸ hzH)
    exact ⟨l, hlH, hl, y, hyH, (realize_isPair hT hzH).mpr he⟩
  · rintro ⟨l, _, hl, y, _, hp⟩
    exact ⟨hz, l, hl, y, (realize_isPair hT hzH).mp hp⟩

/-- `insert x y ∈ N` whenever `N ≺ H(θ)^M` contains `x` and `y`. -/
theorem elemSubmodel_insert_mem_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x y : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hxN : x ∈ N) (hyN : y ∈ N) : insert x y ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hiH := insert_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hxN) (hEl.1 hyN)
  obtain ⟨z, hzN, hzR⟩ := elemSubmodel_witness hEl
    (φ := .all (.iff (.mem 0 1) (.or (.eq 0 2) (.mem 0 3))))
    (ρ := envCons x (fun _ ↦ y))
    (fun i ↦ by cases i with | zero => exact hxN | succ _ => exact hyN)
    ⟨insert x y, hiH, by
      simp [realize_all, realize_iff, realize_mem, realize_or, realize_eq, ZFSet.mem_insert_iff]⟩
  have hze : z = insert x y := ZFSet.ext fun w ↦ by
    by_cases hw : w ∈ heredCardLtIn M θ
    · have h := (realize_all { z | z ∈ heredCardLtIn M θ } _ _).mp hzR w hw
      simpa [realize_iff, realize_mem, realize_or, realize_eq, ZFSet.mem_insert_iff] using h
    · exact ⟨fun h ↦ (hw (hHTrans _ (hEl.1 hzN) h)).elim,
        fun h ↦ (hw (hHTrans _ hiH h)).elim⟩
  exact hze ▸ hzN

/-! ### 2. `D0F.fromAboveRecordD0` directly on a `CaptureBranch.TreeName` record `U` -/

/-- `D0F` formula for `∃ π, ZFSet.pair (ρ 0) π ∈ ρ 1 ∧ ∃ f, ZFSet.pair (pair (ρ 2) (ρ 3)) f ∈ π ∧
ZFSet.pair (ρ 4) (ρ 5) ∈ f` (free: `0=Ω, 1=U, 2=β, 3=γ, 4=l, 5=k`). -/
def D0F.downRecordRel : D0F :=
  -- ∃ p₁ ∈ U (0=p₁, 1=Ω, 2=U, 3=β, 4=γ, 5=l, 6=k)
  -- ∃ u₁ ∈ p₁ (0=u₁, 1=p₁, ...)
  -- ∃ π ∈ u₁ (0=π, 1=u₁, 2=p₁, 3=Ω, 4=U, 5=β, 6=γ, 7=l, 8=k)
  D0F.bex 1 (D0F.bex 0 (D0F.bex 0
    ((D0F.isPair 2 3 0).and
      (D0F.downRel.reindex fun | 0 => 0 | 1 => 5 | 2 => 6 | 3 => 7 | _ => 8))))

/-- Semantic equivalence for `D0F.downRecordRel`. -/
theorem D0F.eval_downRecordRel (ρ : ℕ → ZFSet.{u}) :
    D0F.downRecordRel.eval ρ ↔
      ∃ π, ZFSet.pair (ρ 0) π ∈ ρ 1 ∧
        ∃ f, ZFSet.pair (ZFSet.pair (ρ 2) (ρ 3)) f ∈ π ∧ ZFSet.pair (ρ 4) (ρ 5) ∈ f := by
  simp only [D0F.downRecordRel, D0F.eval, D0F.eval_isPair, D0F.eval_reindex,
    D0F.eval_downRel, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨p₁, hp₁, u₁, _, π, _, hp₁e, h⟩
    exact ⟨π, hp₁e ▸ hp₁, h⟩
  · rintro ⟨π, hp₁, h⟩
    let p₁ := ZFSet.pair (ρ 0) π
    let u₁ := ({ρ 0, π} : ZFSet.{u})
    have hup : u₁ ∈ p₁ := by simp [p₁, u₁, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    have hπu : π ∈ u₁ := by simp [u₁, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    exact ⟨p₁, hp₁, u₁, hup, π, hπu, rfl, h⟩

/-- `D0F` formula for `FromAbove (ρ 0) (apply (ρ 1) (ρ 0)) (ρ 2) (ρ 3)`
(with `ρ 4 = ω`). -/
def D0F.fromAboveRecordD0 : D0F :=
  -- ∀ β ∈ Ω (0=β, 1=Ω, 2=U, 3=R, 4=γ, 5=ω)
  D0F.ball 0
    (D0F.imp (D0F.ball 4 (D0F.mem 0 1))
      (D0F.ball 5
        -- `0=l, 1=β, 2=Ω, 3=U, 4=R, 5=γ, 6=ω`
        (D0F.iff (D0F.pairMem 4 1 0)
          (D0F.bex 6
            -- `0=k, 1=l, 2=β, 3=Ω, 4=U, 5=R, 6=γ, 7=ω`
            ((D0F.downRecordRel.reindex fun
                | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 1 | _ => 0).and
              (D0F.pairMem 5 6 0))))))

/-- Exact semantic equivalence between `D0F.fromAboveRecordD0` and
`FromAbove Ω (apply U Ω) R γ`. -/
theorem D0F.eval_fromAboveRecordD0 {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω U R γ : ZFSet.{u}} (hL : Levels W Ω (apply U Ω)) (hγ : γ ∈ Ω) :
    D0F.fromAboveRecordD0.eval
      (envCons Ω (envCons U (envCons R (envCons γ (fun _ ↦ ZFSet.omega.{u}))))) ↔
      FromAbove Ω (apply U Ω) R γ := by
  simp only [D0F.fromAboveRecordD0, D0F.eval_ball, D0F.eval_imp, D0F.eval_iff, D0F.eval_pairMem,
    D0F.eval, D0F.eval_reindex, D0F.eval_downRecordRel, envCons_zero, envCons_succ]
  refine forall₂_congr fun β hβ ↦ imp_congr_right fun hγβ ↦ forall₂_congr fun l hl ↦ ?_
  have hf := hL.func β hβ γ hγ hγβ
  have hfn := isFunction_of_isFunc hf
  have hdown_mem : ∀ k,
      (∃ π, ZFSet.pair Ω π ∈ U ∧ ∃ g, ZFSet.pair (ZFSet.pair β γ) g ∈ π ∧ ZFSet.pair l k ∈ g) ↔
      ZFSet.pair l k ∈ apply (apply U Ω) (ZFSet.pair β γ) := fun k ↦ by
    rw [apply, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨π, hΩπ, g, hbg, hlk⟩
      have hbg' : ZFSet.pair (ZFSet.pair β γ) g ∈ apply U Ω := by
        rw [apply, ZFSet.mem_sUnion]
        exact ⟨π, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨Ω, hΩπ⟩, hΩπ⟩, hbg⟩
      exact ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hbg'⟩, hbg'⟩, hlk⟩
    · rintro ⟨g, hg, hlk⟩
      have hbg' := (ZFSet.mem_sep.mp hg).2
      rw [apply, ZFSet.mem_sUnion] at hbg'
      obtain ⟨π, hπ, hbg⟩ := hbg'
      exact ⟨π, (ZFSet.mem_sep.mp hπ).2, g, hbg, hlk⟩
  have hren : ∀ k,
      (envCons k (envCons l (envCons β (envCons Ω (envCons U (envCons R (envCons γ
        (fun _ ↦ ZFSet.omega.{u})))))))) ∘
        (fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 1 | _ => 0) =
      envCons Ω (envCons U (envCons β (envCons γ (envCons l (fun _ ↦ k))))) := fun _ ↦ by
    funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
  refine iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨k, -, hrel, hkR⟩
    rw [hren k] at hrel
    have hkeq : down (apply U Ω) β γ l = k := apply_eq_of_mem hfn ((hdown_mem k).mp hrel)
    rwa [hkeq]
  · intro hR
    have hdk : down (apply U Ω) β γ l ∈ ZFSet.omega.{u} := apply_mem_codomain hf hl
    refine ⟨down (apply U Ω) β γ l, hdk, ?_, hR⟩
    rw [hren (down (apply U Ω) β γ l)]
    exact (hdown_mem (down (apply U Ω) β γ l)).mpr (pair_apply_mem hfn (by
      obtain ⟨y, hy, _⟩ := hf.2 l hl; exact mem_dom.mpr ⟨y, hy⟩))

/-! ### 3. Elementary `FromAbove` level bound `exists_elem_from_bound` -/

set_option linter.longDeclaration false in
/-- For any countable set `𝒜 ∈ N` of conditions in `(S'.iters n).poset.P`
(with `N := gm.middleSubmodel`, `U n, X n ∈ N`, and `(S.iters n).poset` ccc),
there exists a single level `γ ∈ N ∩ aleph1In s.middle.carrier` such that for
every `p ∈ 𝒜` with `δ ∈ dom (snd p)`, forcing `D0F.fromAboveRecordD0` on
`apply (X n) (apply (snd p) δ)` at level `γ` is dense in `(S.iters n).poset`. -/
theorem exists_elem_from_bound {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hUN : U n ∈ gm.middleSubmodel) (hXN : X n ∈ gm.middleSubmodel)
    {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel)
    (h𝒜sub : 𝒜 ⊆ (S'.iters n).poset.P) (h𝒜cnt : IsCountableIn s.middle.carrier 𝒜) :
    ∃ γ ∈ aleph1In s.middle.carrier, γ ∈ gm.middleSubmodel ∧
      ∀ a u, ZFSet.pair a u ∈ 𝒜 → δ ∈ dom u →
        ∀ q ∈ (S.iters n).poset.P, ∃ r ∈ (S.iters n).poset.P,
          (S.iters n).poset.Le r q ∧
          D0F.fromAboveRecordD0.Forces (normPoset (S.iters n).poset)
            (normElem (S.iters n).poset.one r)
            (envCons (check (normPoset (S.iters n).poset).one (aleph1In s.middle.carrier))
              (envCons (U n) (envCons (apply (X n) (apply u δ))
                (envCons (check (normPoset (S.iters n).poset).one γ)
                  (fun _ ↦ check (normPoset (S.iters n).poset).one ZFSet.omega.{u}))))) := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN : P.P ∈ N := mp.iterP_mem n
  have hLN : P.le ∈ N := mp.iterLe_mem n
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨Ω,
    elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨P.P, hPN⟩⟩
  have h1P_eq : PN.one = ∅ := normPoset_one P
  have h1P_N : P.one ∈ N := by
    have h1H := hHTrans _ (hEl.1 hPN) P.one_mem_P
    let φ₁ : ZFFormula := .and (.mem 0 1)
      (.all (.imp (.mem 0 2) (.ex (.and (.mem 0 4) (isPair 1 2 0)))))
    obtain ⟨o, hoN, hoR⟩ := elemSubmodel_witness hEl (φ := φ₁)
      (ρ := envCons P.P (fun _ ↦ P.le))
      (fun i ↦ by cases i with | zero => exact hPN | succ _ => exact hLN)
      ⟨P.one, h1H, by
        simp only [φ₁, realize_and, realize_mem, realize_all, realize_imp, realize_ex,
          envCons_zero, envCons_succ]
        refine ⟨P.one_mem_P, fun q hqH hqP ↦ ?_⟩
        have hle := P.le_one q hqP
        have hleH := hHTrans _ (hEl.1 hLN) hle
        exact ⟨ZFSet.pair q P.one, hleH, hle,
          (realize_isPair hT hleH).mpr (by simp [envCons_zero, envCons_succ])⟩⟩
    simp only [φ₁, realize_and, realize_mem, realize_all, realize_imp, realize_ex,
      envCons_zero, envCons_succ] at hoR
    have h1_le_o : P.Le P.one o := by
      obtain ⟨pr, hpH, hple, hpr⟩ := hoR.2 P.one h1H P.one_mem_P
      have hpeq : pr = ZFSet.pair P.one o := by
        simpa [envCons_zero, envCons_succ] using (realize_isPair hT hpH).mp hpr
      change ZFSet.pair P.one o ∈ P.le; exact hpeq ▸ hple
    have ho_le_1 : P.Le o P.one := P.le_one o hoR.1
    have hoeq : o = P.one := by
      have h1_eq : P.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
      obtain ⟨a₁, _, u₁, _, he₂⟩ := ZFSet.mem_prod.mp hoR.1
      rw [h1_eq, he₂] at h1_le_o ho_le_1
      have ha1 := (S.iters n).le_iff.mp h1_le_o
      have ha2 := (S.iters n).le_iff.mp ho_le_1
      have hu1_e : u₁ = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨l, v, rfl⟩ := (mem_pool.mp ha1.2.2.2.1).fn.1 z hz
            obtain ⟨y, hy⟩ := mem_dom.mp (ha1.2.2.2.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
            exact (ZFSet.notMem_empty _ hy).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      have ha1_e : a₁ = (extraZeroLift s c n).one :=
        CaptureTraces.func_ext (c.forest.mem_power.mp ha2.1) (c.forest.mem_power.mp ha1.1)
          fun i hi ↦ ZFSet.ext fun z ↦
            ⟨fun hz ↦ (c.forest.le_iff.mp ha2.2.2.2.2.1).2.2 i hi hz,
             fun hz ↦ (c.forest.le_iff.mp ha1.2.2.2.2.1).2.2 i hi hz⟩
      rw [he₂, h1_eq, ha1_e, hu1_e]
    exact hoeq ▸ hoN
  have hΩN : Ω ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨P.P, hPN⟩
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]
    exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hQPN : PN.P ∈ N := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1P_N
  have hQLN : PN.le ∈ N := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN hLN h1P_N
  have hckΩ_N : check ∅ Ω ∈ N := check_mem_N hθM hθReg hωθ hEl h0N hΩN
  have hckω_N : check ∅ ZFSet.omega.{u} ∈ N := check_mem_N hθM hθReg hωθ hEl h0N hωN
  have h𝒜subN : 𝒜 ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl h𝒜N h𝒜cnt
  -- Step 1: for every `e ∈ entries s.middle true`, forcing `fromAboveRecordD0` at some
  -- `α ∈ Ω` is dense in `P`.
  have hden_ex : ∀ e ∈ entries s.middle.carrier true, ∀ q ∈ P.P,
      ∃ r ∈ P.P, P.Le r q ∧ ∃ α ∈ Ω,
        D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
          (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) e)
            (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) := by
    intro e he q hq
    obtain ⟨G, hG, hqG⟩ := exists_generic s.middle P hq
    have hGn := normFilter_generic hG
    obtain ⟨η, hη, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    have hval := (H.valid hGn hη hξ).1
    obtain ⟨-, -, α, hα, -, hfrom⟩ := (mem_regions (H.tree.system hGn).levels.indices).mp hval
    have hfa : FromAbove Ω (apply (val (normFilter P G) (U n)) Ω)
        (val (normFilter P G) (apply (X n) (ZFSet.pair η ξ))) α := fromAbove_of_from hfrom
    let ρ := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (ZFSet.pair η ξ))
      (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
    have hρM : ∀ i, ρ i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact check_mem PN.one_mem aleph1In_mem
      · exact H.tree.mem
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) (mem_entries.mpr ⟨hη, hξ⟩))
      · exact check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hα)
      · exact check_mem PN.one_mem omega_mem
    have hρN : ∀ i, IsName PN.P (ρ i) := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact isName_check PN.one_mem_P Ω
      · exact H.tree.isName
      · exact (H.name (mem_entries.mpr ⟨hη, hξ⟩)).isName
      · exact isName_check PN.one_mem_P α
      · exact isName_check PN.one_mem_P ZFSet.omega.{u}
    have hev : D0F.fromAboveRecordD0.eval (val (normFilter P G) ∘ ρ) := by
      have hce : val (normFilter P G) ∘ ρ =
          envCons Ω (envCons (val (normFilter P G) (U n))
            (envCons (val (normFilter P G) (apply (X n) (ZFSet.pair η ξ)))
              (envCons α (fun _ ↦ ZFSet.omega.{u})))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN.one) hGn.one_mem _
      rw [hce]; exact (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hα).mpr hfa
    obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM hρN).mp hev
    obtain ⟨z, hzG, hzq, hzw⟩ := hGn.directed ⟨q, hqG, rfl⟩ hwG
    obtain ⟨r, hrG, rfl⟩ := hzG
    exact ⟨r, hG.subset hrG, (normPoset_le (hG.subset hrG) hq).mp hzq, α, hα, hwf.mono hzw⟩
  -- Step 2: in `s.middle`, pick `γ₀ ∈ Ω` bounding the least `α` across a maximal antichain
  -- for every `(a, u) ∈ 𝒜` with `δ ∈ dom u`.
  have h𝒜M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
  have hbound_ex : ∃ γ₀ ∈ Ω, ∀ a u, ZFSet.pair a u ∈ 𝒜 → δ ∈ dom u →
      ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧
        D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
          (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
            (envCons (check PN.one γ₀) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) := by
    let α_set (p q : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.sep (fun α ↦ ∃ a ∈ (extraZeroLift s c n).P,
        ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u ∧
          ∃ r ∈ P.P, P.Le r q ∧
            D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
              (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
                (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u})))))) Ω
    -- For each `p ∈ 𝒜` with `δ ∈ dom u`, pick a countable maximal antichain `ℬ_p` of `D_p`.
    let good_r (p r : ZFSet.{u}) : Prop :=
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        p = ZFSet.pair a u ∧ (δ ∈ dom u → ∃ α ∈ Ω,
          D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
            (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u}))))))
    -- Direct `Definable3` for `fromAboveRecordD0.Forces PN (normElem P.one r)`
    -- on `[ckΩ, U n, R, ckα, ckω]`.
    have hfa_def : Definable3 s.middle.carrier fun r R α ↦
        D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
          (envCons (check PN.one Ω) (envCons (U n) (envCons R
            (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) := by
      have _ : check PN.one Ω ∈ s.middle.carrier := check_mem PN.one_mem aleph1In_mem
      have _ : check PN.one ZFSet.omega.{u} ∈ s.middle.carrier := check_mem PN.one_mem omega_mem
      have _ := H.tree.mem
      have _ := PN.P_mem
      have hfm := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem D0F.fromAboveRecordD0
      have hck := definable2_check (M := s.middle.carrier) PN.one_mem
      have hne := def_normElem_eq_rf P.one P.one_mem
      have hcore : DefinablePred s.middle.carrier fun env ↦
          env 0 = normElem P.one (env 5) ∧
          env 1 = check PN.one (env 7) ∧
          env 2 = check PN.one Ω ∧
          env 3 = U n ∧
          env 4 = check PN.one ZFSet.omega.{u} ∧
          D0F.fromAboveRecordD0.Forces PN (env 0)
            (envCons (env 2) (envCons (env 3) (envCons (env 6)
              (envCons (env 1) (fun _ ↦ env 4))))) := by
        have h2 := hfm.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 1 | _ => 4)
        refine (hne.reindex fun | 0 => 0 | 1 => 5 | k => k).and
          ((hck.reindex fun | 0 => 7 | 1 => 1 | k => k).and
          ((DefinablePred.eq_const (check_mem PN.one_mem aleph1In_mem) 2).and
          ((DefinablePred.eq_const H.tree.mem 3).and
          ((DefinablePred.eq_const (check_mem PN.one_mem omega_mem) 4).and
          (h2.of_iff fun env _ ↦ by
            have he : (fun i ↦ (env ∘ fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 1 | _ => 4)
                (i + 1)) =
                envCons (env 2) (envCons (env 3) (envCons (env 6)
                  (envCons (env 1) (fun _ ↦ env 4)))) := by
              funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
            change D0F.fromAboveRecordD0.Forces PN (env 0) _ ↔ _
            rw [he])))))
      have hex := (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        (DefinablePred.ex (DefinablePred.ex hcore)))))
      refine hex.of_iff fun env henv ↦ ?_
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨q, _, cα, _, cΩ, _, u, _, cω, _, hq, hcα, hcΩ, hu, hcω, hf⟩
        rwa [hq, hcα, hcΩ, hu, hcω] at hf
      · intro hf
        have hne_m : normElem P.one (env 0) ∈ s.middle.carrier := by
          unfold normElem; split_ifs
          · exact empty_mem _
          · exact singleton_mem (henv 0)
        exact ⟨check PN.one ZFSet.omega.{u}, check_mem PN.one_mem omega_mem,
          U n, H.tree.mem,
          check PN.one Ω, check_mem PN.one_mem aleph1In_mem,
          check PN.one (env 2), check_mem PN.one_mem (henv 2),
          normElem P.one (env 0), hne_m,
          rfl, rfl, rfl, rfl, rfl, hf⟩
    have hD_def : Definable2 s.middle.carrier good_r := by
      have _ := (extraZeroLift s c n).P_mem
      have _ := s.base.pool_mem (S'.iters n).mem
      have _ := H.mem
      have _ : Ω ∈ s.middle.carrier := aleph1In_mem
      have _ : δ ∈ s.middle.carrier :=
        ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
      have hdom_d : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := by
        have hd : Definable1 s.middle.carrier fun u ↦
            ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
        exact hd.of_iff fun ρ hρ ↦
          ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
           fun h ↦ by
             obtain ⟨y, hy⟩ := mem_dom.mp h
             exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
      unfold good_r
      zfdef [hfa_def, hdom_d, def_app, app_mem]
    have hpick : ∀ p ∈ 𝒜, ∃ B ∈ antichainsIn s.middle.carrier P,
        (∀ r ∈ B, good_r p r) ∧ ∀ q ∈ P.P, ∃ r ∈ B, P.Compat q r := fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜sub hp)
      let Dp := ZFSet.sep (good_r (ZFSet.pair a u)) P.P
      have hDpM : Dp ∈ s.middle.carrier :=
        sep_mem_of_definable
          ((hD_def.spec (TransitiveModel.trans h𝒜M hp)).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
      obtain ⟨B, hBa, hBDp, hBmax⟩ := exists_max_antichain_in_subset P hDpM ZFSet.sep_subset
      refine ⟨B, hBa, fun r hr ↦ (ZFSet.mem_sep.mp (hBDp hr)).2, fun q hq ↦ ?_⟩
      have hq_hit : ∃ r' ∈ Dp, P.Le r' q := by
        by_cases hδu : δ ∈ dom u
        · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          obtain ⟨r', hr', hr'q, α, hα, hfr⟩ := hden_ex (apply u δ) heu q hq
          exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', a, ha, u, hu, rfl, fun _ ↦ ⟨α, hα, hfr⟩⟩, hr'q⟩
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, a, ha, u, hu, rfl, fun h ↦ (hδu h).elim⟩,
            P.le_refl q hq⟩
      obtain ⟨r', hr'Dp, hr'q⟩ := hq_hit
      obtain ⟨r, hrB, w, hw, hwr, hwr'⟩ := hBmax r' hr'Dp
      exact ⟨r, hrB, w, hw, hwr.trans hr'q, hwr'⟩
    -- Collect `B_p` for `p ∈ 𝒜` and pick `α_{p,r} ∈ Ω` for each `r ∈ B_p`, then bound by `γ₀ ∈ Ω`.
    have hbp_ex : ∀ p ∈ 𝒜, ∃ γ ∈ Ω,
        ∀ a u, p = ZFSet.pair a u → δ ∈ dom u →
          ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧
            D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
              (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
                (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) := by
      intro p hp
      obtain ⟨B, hBa, hBgood, hBmax⟩ := hpick p hp
      obtain ⟨hBM, hBsub, hBanti⟩ := (mem_antichainsIn P).mp hBa
      have hBcnt : IsCountableIn s.middle.carrier B := S.cccs n B hBM ⟨hBsub, hBanti⟩
      let a_sel (r α : ZFSet.{u}) : Prop :=
        ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
          p = ZFSet.pair a u → δ ∈ dom u →
            D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
              (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
                (envCons (check PN.one α) (fun _ ↦ check PN.one ZFSet.omega.{u})))))
      have has_def : Definable2 s.middle.carrier a_sel := by
        have _ := (extraZeroLift s c n).P_mem
        have _ := s.base.pool_mem (S'.iters n).mem
        have _ := H.mem
        have _ : p ∈ s.middle.carrier := TransitiveModel.trans h𝒜M hp
        have _ : δ ∈ s.middle.carrier :=
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
        have hdom_d : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := by
          have hd : Definable1 s.middle.carrier fun u ↦
              ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
          exact hd.of_iff fun ρ hρ ↦
            ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
             fun h ↦ by
               obtain ⟨y, hy⟩ := mem_dom.mp h
               exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
        unfold a_sel
        zfdef [hfa_def, hdom_d, def_app, app_mem]
      obtain ⟨fs, hfsM, hfsF, hfsS⟩ := exists_selector_of_definable hBM aleph1In_mem has_def
        fun r hr ↦ by
          obtain ⟨a, ha, u, hu, hpe, hgood⟩ := hBgood r hr
          by_cases hδu : δ ∈ dom u
          · obtain ⟨α, hα, hf⟩ := hgood hδu
            exact ⟨α, hα, fun a' _ u' _ hp' _ ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp')
              exact hf⟩
          · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun a' _ u' _ hp' hδ' ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp')
              exact (hδu hδ').elim⟩
      have hran_sub : ran fs ⊆ Ω := fun α hα ↦ by
        obtain ⟨r, hr⟩ := mem_ran.mp hα
        exact (ZFSet.pair_mem_prod.mp (hfsF.1 hr)).2
      have hran_cnt : IsCountableIn s.middle.carrier (ran fs) :=
        countable_range hBM hBcnt hfsM hfsF
      let γ := ZFSet.sUnion (ran fs)
      have hγM : γ ∈ s.middle.carrier := sUnion_mem (ran_mem hfsM)
      have hγΩ : γ ∈ Ω := by
        have hγ_ord : ZFSet.IsOrdinal γ :=
          isOrdinal_sUnion fun α hα ↦ isOrdinal_aleph1In.mem (hran_sub hα)
        have hγ_cnt : IsCountableIn s.middle.carrier γ :=
          isCountableIn_sUnion_of_isCountableIn (ran_mem hfsM) hran_cnt fun α hα ↦
            isCountableIn_of_mem_aleph1In (hran_sub hα)
        rcases hγ_ord.mem_trichotomous (isOrdinal_aleph1In (M := s.middle.carrier)) with h | h | h
        · exact h
        · exact (not_isCountableIn_aleph1In (h ▸ hγ_cnt)).elim
        · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem hγM
            (hγ_ord.isTransitive _ h) hγ_cnt)).elim
      refine ⟨γ, hγΩ, fun a u hpe hδu q hq ↦ ?_⟩
      obtain ⟨r₀, hr₀B, w, hw, hwq, hwr₀⟩ := hBmax q hq
      obtain ⟨a', ha', u', hu', hp'⟩ := ZFSet.mem_prod.mp (h𝒜sub hp)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp')
      have hα₀Ω : apply fs r₀ ∈ Ω := apply_mem_codomain hfsF hr₀B
      have hα₀_le : apply fs r₀ ⊆ γ := fun z hz ↦
        ZFSet.mem_sUnion.mpr ⟨apply fs r₀, mem_ran.mpr ⟨r₀, CaptureVertices.graph hfsF hr₀B⟩, hz⟩
      have hf₀ := hfsS r₀ hr₀B a ha' u hu' hp' hδu
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
        (pair_apply_mem (mem_pool.mp hu').fn hδu))).2
      refine ⟨w, hw, hwq, D0F.Forces.of_dense (mem_normDom.mpr ⟨w, hw, rfl⟩) fun z hz hzw ↦ ?_⟩
      obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
      have htw : P.Le t w := (normPoset_le ht hw).mp hzw
      obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
      have hGn := normFilter_generic hG
      have hr₀G : normElem P.one r₀ ∈ normFilter P G :=
        ⟨r₀, hG.upward htG (hBsub hr₀B) (htw.trans hwr₀), rfl⟩
      let ρ_α := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
        (envCons (check PN.one (apply fs r₀)) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
      have hρM_α : ∀ i, ρ_α i ∈ s.middle.carrier := fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact check_mem PN.one_mem aleph1In_mem
        · exact H.tree.mem
        · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) heu)
        · exact check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hα₀Ω)
        · exact check_mem PN.one_mem omega_mem
      have hρN_α : ∀ i, IsName PN.P (ρ_α i) := fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact isName_check PN.one_mem_P Ω
        · exact H.tree.isName
        · exact (H.name heu).isName
        · exact isName_check PN.one_mem_P (apply fs r₀)
        · exact isName_check PN.one_mem_P ZFSet.omega.{u}
      have hev_α := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM_α hρN_α).mpr
        ⟨_, hr₀G, hf₀⟩
      have hfa_α : FromAbove Ω (apply (val (normFilter P G) (U n)) Ω)
          (val (normFilter P G) (apply (X n) (apply u δ))) (apply fs r₀) := by
        have hce : val (normFilter P G) ∘ ρ_α =
            envCons Ω (envCons (val (normFilter P G) (U n))
              (envCons (val (normFilter P G) (apply (X n) (apply u δ)))
                (envCons (apply fs r₀) (fun _ ↦ ZFSet.omega.{u})))) := by
          funext i; rcases i with _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, ρ_α, envCons_zero, envCons_succ] <;>
            exact val_check (one := PN.one) hGn.one_mem _
        exact (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hα₀Ω).mp (hce ▸ hev_α)
      have hfa_γ := fromAbove_mono_level (H.tree.system hGn).levels hα₀Ω hγΩ hα₀_le hfa_α
      let ρ_γ := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
        (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
      have hρM_γ : ∀ i, ρ_γ i ∈ s.middle.carrier := fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact check_mem PN.one_mem aleph1In_mem
        · exact H.tree.mem
        · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) heu)
        · exact check_mem PN.one_mem hγM
        · exact check_mem PN.one_mem omega_mem
      have hρN_γ : ∀ i, IsName PN.P (ρ_γ i) := fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact isName_check PN.one_mem_P Ω
        · exact H.tree.isName
        · exact (H.name heu).isName
        · exact isName_check PN.one_mem_P γ
        · exact isName_check PN.one_mem_P ZFSet.omega.{u}
      have hev_γ : D0F.fromAboveRecordD0.eval (val (normFilter P G) ∘ ρ_γ) := by
        have hce : val (normFilter P G) ∘ ρ_γ =
            envCons Ω (envCons (val (normFilter P G) (U n))
              (envCons (val (normFilter P G) (apply (X n) (apply u δ)))
                (envCons γ (fun _ ↦ ZFSet.omega.{u})))) := by
          funext i; rcases i with _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, ρ_γ, envCons_zero, envCons_succ] <;>
            exact val_check (one := PN.one) hGn.one_mem _
        rw [hce]; exact (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hγΩ).mpr hfa_γ
      obtain ⟨v, hvG, hvf⟩ := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM_γ hρN_γ).mp hev_γ
      obtain ⟨s', hs'G, hs't, hs'v⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
      exact ⟨s', hGn.subset hs'G, hs't, hvf.mono hs'v⟩
    -- Union across `p ∈ 𝒜`!
    let p_sel (p γ : ZFSet.{u}) : Prop :=
      ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
        p = ZFSet.pair a u → δ ∈ dom u →
          ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧
            D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
              (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
                (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u})))))
    have hps_def : Definable2 s.middle.carrier p_sel := by
      have _ := (extraZeroLift s c n).P_mem
      have _ := s.base.pool_mem (S'.iters n).mem
      have _ := P.P_mem; have _ := P.le_mem; have _ := H.mem
      have _ : δ ∈ s.middle.carrier :=
        ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
      have hdom_d : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := by
        have hd : Definable1 s.middle.carrier fun u ↦
            ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
        exact hd.of_iff fun ρ hρ ↦
          ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
           fun h ↦ by
             obtain ⟨y, hy⟩ := mem_dom.mp h
             exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
      unfold p_sel
      zfdef [hfa_def, hdom_d, def_app, app_mem, CapturePatterns.le_def P]
    obtain ⟨gp, hgpM, hgpF, hgpS⟩ := exists_selector_of_definable h𝒜M aleph1In_mem hps_def
      fun p hp ↦ by
        obtain ⟨γ, hγΩ, hγ⟩ := hbp_ex p hp
        exact ⟨γ, hγΩ, fun a _ u _ hpe hδu ↦ hγ a u hpe hδu⟩
    have hgp_sub : ran gp ⊆ Ω := fun γ hγ ↦ by
      obtain ⟨p, hp⟩ := mem_ran.mp hγ
      exact (ZFSet.pair_mem_prod.mp (hgpF.1 hp)).2
    have hgp_cnt : IsCountableIn s.middle.carrier (ran gp) :=
      countable_range h𝒜M h𝒜cnt hgpM hgpF
    let γ₀ := ZFSet.sUnion (ran gp)
    have hγ₀M : γ₀ ∈ s.middle.carrier := sUnion_mem (ran_mem hgpM)
    have hγ₀Ω : γ₀ ∈ Ω := by
      have hord := isOrdinal_sUnion fun α hα ↦ isOrdinal_aleph1In.mem (hgp_sub hα)
      have hcnt := isCountableIn_sUnion_of_isCountableIn (ran_mem hgpM) hgp_cnt fun α hα ↦
        isCountableIn_of_mem_aleph1In (hgp_sub hα)
      rcases hord.mem_trichotomous (isOrdinal_aleph1In (M := s.middle.carrier)) with h | h | h
      · exact h
      · exact (not_isCountableIn_aleph1In (h ▸ hcnt)).elim
      · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem hγ₀M
          (hord.isTransitive _ h) hcnt)).elim
    refine ⟨γ₀, hγ₀Ω, fun a u hpu hδu q hq ↦ ?_⟩
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (h𝒜sub hpu)
    have hγpΩ : apply gp (ZFSet.pair a u) ∈ Ω := apply_mem_codomain hgpF hpu
    have hγp_le : apply gp (ZFSet.pair a u) ⊆ γ₀ := fun z hz ↦
      ZFSet.mem_sUnion.mpr ⟨apply gp (ZFSet.pair a u),
        mem_ran.mpr ⟨_, CaptureVertices.graph hgpF hpu⟩, hz⟩
    obtain ⟨r₀, hr₀, hr₀q, hfr₀⟩ := hgpS _ hpu a ha u hu rfl hδu q hq
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    refine ⟨r₀, hr₀, hr₀q, D0F.Forces.of_dense (mem_normDom.mpr ⟨r₀, hr₀, rfl⟩) fun z hz hzr ↦ ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
    have htr₀ : P.Le t r₀ := (normPoset_le ht hr₀).mp hzr
    obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
    have hGn := normFilter_generic hG
    let ρ_p := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
      (envCons (check PN.one (apply gp (ZFSet.pair a u))) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
    have hρM_p : ∀ i, ρ_p i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact check_mem PN.one_mem aleph1In_mem
      · exact H.tree.mem
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) heu)
      · exact check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hγpΩ)
      · exact check_mem PN.one_mem omega_mem
    have hρN_p : ∀ i, IsName PN.P (ρ_p i) := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact isName_check PN.one_mem_P Ω
      · exact H.tree.isName
      · exact (H.name heu).isName
      · exact isName_check PN.one_mem_P (apply gp (ZFSet.pair a u))
      · exact isName_check PN.one_mem_P ZFSet.omega.{u}
    have hev_p := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM_p hρN_p).mpr
      ⟨_, ⟨r₀, hG.upward htG hr₀ htr₀, rfl⟩, hfr₀⟩
    have hfa_p : FromAbove Ω (apply (val (normFilter P G) (U n)) Ω)
        (val (normFilter P G) (apply (X n) (apply u δ))) (apply gp (ZFSet.pair a u)) := by
      have hce : val (normFilter P G) ∘ ρ_p =
          envCons Ω (envCons (val (normFilter P G) (U n))
            (envCons (val (normFilter P G) (apply (X n) (apply u δ)))
              (envCons (apply gp (ZFSet.pair a u)) (fun _ ↦ ZFSet.omega.{u})))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, ρ_p, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN.one) hGn.one_mem _
      exact (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hγpΩ).mp (hce ▸ hev_p)
    have hfa_γ₀ := fromAbove_mono_level (H.tree.system hGn).levels hγpΩ hγ₀Ω hγp_le hfa_p
    let ρ_γ₀ := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
      (envCons (check PN.one γ₀) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
    have hρM_γ₀ : ∀ i, ρ_γ₀ i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact check_mem PN.one_mem aleph1In_mem
      · exact H.tree.mem
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) heu)
      · exact check_mem PN.one_mem hγ₀M
      · exact check_mem PN.one_mem omega_mem
    have hρN_γ₀ : ∀ i, IsName PN.P (ρ_γ₀ i) := fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact isName_check PN.one_mem_P Ω
      · exact H.tree.isName
      · exact (H.name heu).isName
      · exact isName_check PN.one_mem_P γ₀
      · exact isName_check PN.one_mem_P ZFSet.omega.{u}
    have hev_γ₀ : D0F.fromAboveRecordD0.eval (val (normFilter P G) ∘ ρ_γ₀) := by
      have hce : val (normFilter P G) ∘ ρ_γ₀ =
          envCons Ω (envCons (val (normFilter P G) (U n))
            (envCons (val (normFilter P G) (apply (X n) (apply u δ)))
              (envCons γ₀ (fun _ ↦ ZFSet.omega.{u})))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, ρ_γ₀, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN.one) hGn.one_mem _
      rw [hce]; exact (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hγ₀Ω).mpr hfa_γ₀
    obtain ⟨v, hvG, hvf⟩ := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM_γ₀ hρN_γ₀).mp hev_γ₀
    obtain ⟨s', hs'G, hs't, hs'v⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
    exact ⟨s', hGn.subset hs'G, hs't, hvf.mono hs'v⟩
  -- Step 3: reflect `∃ γ ∈ Ω, ...` into `N` via `elemSubmodel_witness` using `PureFormula`!
  obtain ⟨γ₀, hγ₀Ω, hγ₀⟩ := hbound_ex
  obtain ⟨φF, hφF⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.fromAboveRecordD0
  obtain ⟨φC, hφC⟩ := exists_formula_check_H (M := s.middle.carrier)
  have hQPH := hEl.1 hQPN
  have hQLH := hEl.1 hQLN
  have hPF_F : PureFormula (fun T ρ ↦ Realize T φF ρ) := ⟨φF, fun _ _ _ _ ↦ Iff.rfl⟩
  have hPF_C : PureFormula (fun T ρ ↦ Realize T φC ρ) := ⟨φC, fun _ _ _ _ ↦ Iff.rfl⟩
  have hPF_app : PureFormula (fun T ρ ↦ ∀ z ∈ T,
      z ∈ ρ 0 ↔ ∃ p ∈ ρ 1, ∃ w ∈ T, ZFSet.pair (ρ 2) w ∈ ρ 1 ∧ z ∈ w) :=
    (PureFormula.all (PureFormula.iff (PureDelta0.mem 0 1).toPureFormula
      (PureFormula.bex 2 (PureFormula.ex
        ((PureDelta0.pair_mem 5 0 4).toPureFormula.and
          (PureDelta0.mem 2 0).toPureFormula))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  -- Helper: `y = apply F x` as `PureFormula` on `(y, F, x)` inside `Hr`.
  have hPF_app_iff : ∀ {y F x : ZFSet.{u}}, y ∈ Hr → F ∈ Hr → x ∈ Hr →
      ((∀ z ∈ Hr, z ∈ y ↔ ∃ _ ∈ F, ∃ w ∈ Hr, ZFSet.pair x w ∈ F ∧ z ∈ w) ↔ y = apply F x) :=
    fun {y F x} hyH hFH hxH ↦ by
      have haH : apply F x ∈ Hr := by
        have hFM := ((mem_heredCardLtIn hθM hθReg.1).mp hFH).1
        have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1
        refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (apply_mem hFM hxM)
          (tc_mem_heredCardLtIn hθM hθReg.1 hFH) fun z hz ↦ ?_
        obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
        have hxw := (ZFSet.mem_sep.mp hw).2
        have hwtc : w ∈ tc F :=
          isTransitive_tc F _ (isTransitive_tc F _ (subset_tc F hxw)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
        exact isTransitive_tc F w hwtc hzw
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hzH : z ∈ Hr
        · rw [h z hzH, apply, ZFSet.mem_sUnion]
          exact ⟨fun ⟨_, _, w, _, hxw, hzw⟩ ↦
              ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxw⟩, hxw⟩, hzw⟩,
            fun ⟨w, hw, hzw⟩ ↦ by
              have hxw := (ZFSet.mem_sep.mp hw).2
              have hwH := snd_mem_heredCardLtIn_h hθM hθReg.1 (hHTrans _ hFH hxw)
              exact ⟨ZFSet.pair x w, hxw, w, hwH, hxw, hzw⟩⟩
        · exact ⟨fun hz ↦ (hzH (hHTrans _ hyH hz)).elim, fun hz ↦ (hzH (hHTrans _ haH hz)).elim⟩
      · intro he z hzH
        rw [he, apply, ZFSet.mem_sUnion]
        exact ⟨fun ⟨w, hw, hzw⟩ ↦ by
            have hxw := (ZFSet.mem_sep.mp hw).2
            have hwH := snd_mem_heredCardLtIn_h hθM hθReg.1 (hHTrans _ hFH hxw)
            exact ⟨ZFSet.pair x w, hxw, w, hwH, hxw, hzw⟩,
          fun ⟨_, _, w, _, hxw, hzw⟩ ↦
            ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxw⟩, hxw⟩, hzw⟩⟩
  -- Build the `PureFormula` for `∃ cγ ∈ Hr, cγ = check ∅ γ ∧ ∀ pr ∈ 𝒜, ...`
  -- Params: `0=γ, 1=Ω, 2=𝒜, 3=δ, 4=P.P, 5=P.le, 6=PN.P, 7=PN.le, 8=∅, 9=P.one,
  --         10=ckΩ, 11=U n, 12=X n, 13=ckω`
  let hPF_ne : PureFormula (fun T ρ ↦
      (ρ 2 = ρ 3 ∧ ρ 0 = ρ 1) ∨ (ρ 2 ≠ ρ 3 ∧ ∀ z ∈ T, z ∈ ρ 0 ↔ z = ρ 2)) :=
    ((PureDelta0.eq 2 3).toPureFormula.and (PureDelta0.eq 0 1).toPureFormula).or
      ((PureDelta0.not (PureDelta0.eq 2 3)).toPureFormula.and
        (PureFormula.all (PureFormula.iff (PureDelta0.mem 0 1).toPureFormula
          (PureDelta0.eq 0 3).toPureFormula)))
  have hne_iff : ∀ {x p : ZFSet.{u}}, x ∈ Hr → p ∈ Hr →
      (((p = P.one ∧ x = ∅) ∨ (p ≠ P.one ∧ ∀ z ∈ Hr, z ∈ x ↔ z = p)) ↔ x = normElem P.one p) :=
    fun {x p} hxH hpH ↦ by
      unfold normElem; split_ifs with h1
      · simp [h1]
      · simp only [h1, false_and, false_or, ne_eq, not_false_eq_true, true_and]
        exact ⟨fun h ↦ ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ Hr
            · rw [ZFSet.mem_singleton]; exact h z hz
            · exact ⟨fun h' ↦ (hz (hHTrans _ hxH h')).elim,
                fun h' ↦ (hz ((ZFSet.mem_singleton.mp h') ▸ hpH)).elim⟩,
          fun h z _ ↦ by rw [h, ZFSet.mem_singleton]⟩
  -- `∃ cγ ∈ T, φC(∅, γ, cγ) ∧ ∀ pr ∈ 𝒜, ∀ a ∈ T, ∀ u ∈ T, pr = (a, u) →`
  --   `(∃ y ∈ T, (δ, y) ∈ u) → ∃ e ∈ T, e = apply u δ ∧ ∃ R ∈ T, R = apply (X n) e ∧`
  --   `∀ q ∈ P.P, ∃ r ∈ P.P, (r, q) ∈ P.le ∧ ∃ nr ∈ T, nr = normElem P.one r ∧`
  --   `φF(PN.P, PN.le, nr, ckΩ, U n, R, cγ, ckω)`
  have hPF_step :=
    (PureDelta0.mem 0 1).toPureFormula.and (PureFormula.ex
      ((hPF_C.reindex fun | 0 => 9 | 1 => 1 | _ => 0).and
      (PureFormula.ball 3 (PureFormula.all (PureFormula.all
        ((PureDelta0.isPair 1 0 2).toPureFormula.imp
        ((PureFormula.ex (PureDelta0.pair_mem 8 0 1).toPureFormula).imp
        (PureFormula.ex ((hPF_app.reindex fun | 0 => 0 | 1 => 1 | _ => 8).and
        (PureFormula.ex ((hPF_app.reindex fun | 0 => 0 | 1 => 18 | _ => 1).and
        (PureFormula.ball 10 (PureFormula.bex 11
          ((PureDelta0.pair_mem 0 1 13).toPureFormula.and
          (PureFormula.ex ((hPF_ne.reindex fun | 0 => 0 | 1 => 17 | 2 => 1 | _ => 18).and
          (hPF_F.reindex fun
            | 0 => 15 | 1 => 16 | 2 => 0 | 3 => 19
            | 4 => 20 | 5 => 3 | 6 => 8 | _ => 22)))))))))))))))))
  obtain ⟨φ_all, hφ_all⟩ := hPF_step
  let ρ_base : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => Ω | 1 => 𝒜 | 2 => δ | 3 => P.P | 4 => P.le | 5 => PN.P | 6 => PN.le
    | 7 => ∅ | 8 => P.one | 9 => check ∅ Ω | 10 => U n | 11 => X n
    | _ => check ∅ ZFSet.omega.{u}
  have hρN : ∀ i, ρ_base i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hρH : ∀ i, ρ_base i ∈ Hr := fun i ↦ hEl.1 (hρN i)
  have hspec : ∀ γ ∈ Hr,
      Realize { z | z ∈ Hr } φ_all (envCons γ ρ_base) ↔
      γ ∈ Ω ∧ ∀ a u, ZFSet.pair a u ∈ 𝒜 → δ ∈ dom u →
        ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧
          D0F.fromAboveRecordD0.Forces PN (normElem P.one r)
            (envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) := by
    intro γ hγH
    rw [hφ_all { z | z ∈ Hr } hT (envCons γ ρ_base)
      (fun i ↦ by cases i with | zero => exact hγH | succ j => exact hρH j)]
    simp only [envCons_zero, envCons_succ, ρ_base]
    have hck_ex : ∃ cγ ∈ Hr, Realize { z | z ∈ Hr } φC (envCons ∅ (envCons γ (fun _ ↦ cγ))) := by
      have h0H := empty_mem_heredCardLtIn hθM hθReg.1 hωθ
      have hcH := check_mem_heredCardLtIn hθM hθReg hωθ h0H hγH
      exact ⟨check ∅ γ, hcH, (hφC hθM hθReg hωθ h0H hγH hcH
        (envCons ∅ (envCons γ (fun _ ↦ check ∅ γ))) rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ <;>
          first | exact h0H | exact hγH | exact hcH)).mpr rfl⟩
    refine and_congr_right fun hγΩ ↦ ?_
    constructor
    · rintro ⟨cγ, hcγH, hcγR, hall⟩ a u hpu hδu q hq
      have hce : cγ = check ∅ γ := by
        have hre : envCons cγ (envCons γ ρ_base) ∘ (fun | 0 => 9 | 1 => 1 | _ => 0) =
            envCons ∅ (envCons γ (fun _ ↦ cγ)) := by
          funext i; rcases i with _ | _ | _ <;> rfl
        rw [hre] at hcγR
        exact (hφC hθM hθReg hωθ (empty_mem_heredCardLtIn hθM hθReg.1 hωθ) hγH hcγH
          (envCons ∅ (envCons γ (fun _ ↦ cγ))) rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;>
            first | exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ | exact hγH | exact hcγH)).mp hcγR
      have hpuH := hHTrans _ (hEl.1 h𝒜N) hpu
      have haH := hHTrans _ (hHTrans _ hpuH (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have huH := snd_mem_heredCardLtIn_h hθM hθReg.1 hpuH
      obtain ⟨y, hy⟩ := mem_dom.mp hδu
      have hyH := snd_mem_heredCardLtIn_h hθM hθReg.1 (hHTrans _ huH hy)
      obtain ⟨e, heH, heApp, R, hRH, hRApp, hqall⟩ :=
        hall (ZFSet.pair a u) hpu a haH u huH rfl ⟨y, hyH, hy⟩
      have heeq : e = apply u δ := (hPF_app_iff heH huH (hEl.1 hδN)).mp heApp
      have hReq : R = apply (X n) (apply u δ) :=
        heeq ▸ (hPF_app_iff hRH (hEl.1 hXN) heH).mp hRApp
      obtain ⟨r, hrP, hrq, nr, hnrH, hnrE, hnrF⟩ := hqall q hq
      have hrH := hHTrans _ (hEl.1 hPN) hrP
      have hnreq : nr = normElem P.one r := (hne_iff hnrH hrH).mp hnrE
      have hreF : envCons nr (envCons r (envCons q (envCons R (envCons e (envCons u (envCons a
          (envCons (ZFSet.pair a u) (envCons cγ (envCons γ ρ_base))))))))) ∘
            (fun | 0 => 15 | 1 => 16 | 2 => 0 | 3 => 19 | 4 => 20 | 5 => 3 | 6 => 8 | _ => 22) =
          envCons PN.P (envCons PN.le (envCons nr (envCons (check ∅ Ω)
            (envCons (U n) (envCons R (envCons cγ (fun _ ↦ check ∅ ZFSet.omega.{u}))))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
      rw [hreF] at hnrF
      have hf := (hφF hθM hθReg hωθ PN hQPH hQLH
        (envCons PN.P (envCons PN.le (envCons nr (envCons (check ∅ Ω)
          (envCons (U n) (envCons R (envCons cγ (fun _ ↦ check ∅ ZFSet.omega.{u}))))))))
        rfl rfl (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;>
          first | exact hQPH | exact hQLH | exact hnrH | exact hEl.1 hckΩ_N
                | exact hEl.1 hUN | exact hRH | exact hcγH | exact hEl.1 hckω_N)).mp hnrF
      simp only [envCons_zero, envCons_succ] at hf
      rw [h1P_eq]; rw [hnreq, hReq, hce] at hf
      exact ⟨r, hrP, hrq, hf⟩
    · intro hall
      obtain ⟨cγ, hcγH, hcγR⟩ := hck_ex
      have hce : cγ = check ∅ γ :=
        (hφC hθM hθReg hωθ (empty_mem_heredCardLtIn hθM hθReg.1 hωθ) hγH hcγH
          (envCons ∅ (envCons γ (fun _ ↦ cγ))) rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ | _ <;>
            first | exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ | exact hγH | exact hcγH)).mp hcγR
      refine ⟨cγ, hcγH, ?_, fun pr hpr a haH u huH hpe ⟨y, _, hy⟩ ↦ ?_⟩
      · have hre : envCons cγ (envCons γ ρ_base) ∘ (fun | 0 => 9 | 1 => 1 | _ => 0) =
            envCons ∅ (envCons γ (fun _ ↦ cγ)) := by
          funext i; rcases i with _ | _ | _ <;> rfl
        rw [hre]; exact hcγR
      subst hpe
      have hδu : δ ∈ dom u := mem_dom.mpr ⟨y, hy⟩
      have heH : apply u δ ∈ Hr := by
        have h1 := ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
        have h2 := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
        refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (apply_mem h1 h2)
          (tc_mem_heredCardLtIn hθM hθReg.1 huH) fun z hz ↦ ?_
        obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
        have hxw := (ZFSet.mem_sep.mp hw).2
        have hwtc : w ∈ tc u :=
          isTransitive_tc u _ (isTransitive_tc u _ (subset_tc u hxw)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem δ (ZFSet.mem_singleton.mpr rfl))
        exact isTransitive_tc u w hwtc hzw
      have hRH : apply (X n) (apply u δ) ∈ Hr := by
        have h1 := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hXN)).1
        have h2 := ((mem_heredCardLtIn hθM hθReg.1).mp heH).1
        refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (apply_mem h1 h2)
          (tc_mem_heredCardLtIn hθM hθReg.1 (hEl.1 hXN)) fun z hz ↦ ?_
        obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
        have hxw := (ZFSet.mem_sep.mp hw).2
        have hwtc : w ∈ tc (X n) :=
          isTransitive_tc (X n) _ (isTransitive_tc (X n) _ (subset_tc (X n) hxw)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem (apply u δ) (ZFSet.mem_singleton.mpr rfl))
        exact isTransitive_tc (X n) w hwtc hzw
      refine ⟨apply u δ, heH, (hPF_app_iff heH huH (hEl.1 hδN)).mpr rfl,
        apply (X n) (apply u δ), hRH, (hPF_app_iff hRH (hEl.1 hXN) heH).mpr rfl,
        fun q hq ↦ ?_⟩
      obtain ⟨r, hrP, hrq, hf⟩ := hall a u hpr hδu q hq
      have hrH := hHTrans _ (hEl.1 hPN) hrP
      have hnrH : normElem P.one r ∈ Hr :=
        hHTrans _ hQPH (mem_normDom.mpr ⟨r, hrP, rfl⟩)
      refine ⟨r, hrP, hrq, normElem P.one r, hnrH, (hne_iff hnrH hrH).mpr rfl, ?_⟩
      rw [h1P_eq] at hf
      have hreF : envCons (normElem P.one r) (envCons r (envCons q
          (envCons (apply (X n) (apply u δ))
          (envCons (apply u δ) (envCons u (envCons a (envCons (ZFSet.pair a u)
          (envCons cγ (envCons γ ρ_base))))))))) ∘
            (fun | 0 => 15 | 1 => 16 | 2 => 0 | 3 => 19 | 4 => 20 | 5 => 3 | 6 => 8 | _ => 22) =
          envCons PN.P (envCons PN.le (envCons (normElem P.one r) (envCons (check ∅ Ω)
            (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons cγ (fun _ ↦ check ∅ ZFSet.omega.{u}))))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
      rw [hreF]
      refine (hφF hθM hθReg hωθ PN hQPH hQLH
        (envCons PN.P (envCons PN.le (envCons (normElem P.one r) (envCons (check ∅ Ω)
          (envCons (U n) (envCons (apply (X n) (apply u δ))
            (envCons cγ (fun _ ↦ check ∅ ZFSet.omega.{u}))))))))
        rfl rfl (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;>
          first | exact hQPH | exact hQLH | exact hnrH | exact hEl.1 hckΩ_N
                | exact hEl.1 hUN | exact hRH | exact hcγH | exact hEl.1 hckω_N)).mpr ?_
      simp only [envCons_zero, envCons_succ, hce]; exact hf
  have hγ₀H : γ₀ ∈ Hr := hHTrans _ (hEl.1 hΩN) hγ₀Ω
  obtain ⟨γ, hγN, hγR⟩ := elemSubmodel_witness hEl hρN
    ⟨γ₀, hγ₀H, (hspec γ₀ hγ₀H).mpr ⟨hγ₀Ω, hγ₀⟩⟩
  obtain ⟨hγΩ, hγ⟩ := (hspec γ (hEl.1 hγN)).mp hγR
  exact ⟨γ, hγΩ, hγN, hγ⟩

end TopologyByExample.Forcing.CaptureWideModels
