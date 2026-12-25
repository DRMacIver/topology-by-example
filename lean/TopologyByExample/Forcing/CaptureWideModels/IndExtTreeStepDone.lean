/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeTower

/-!
# Case 1 Souslin-tree (`S`) `TowerRO` transport and `IndExtState.step_tree`

Finishes the Case 1 Souslin-tree (`S`) successor step on `IndExtState`:

1. `ForcesConeSub`: `M.carrier`-definable forcing predicate asserting that
   `q ∈ P.P` forces `cone Ω (apply (val G U) Ω) α k ⊆ val G (apply X e)`
   (using `D0F.Forces` + `ForcesMem`, zero `IsRoEmbedApprox`!).
2. `treeProd_roMap_of_table`: builds the dense, monotone,
   compatibility-reflecting map
   `f n : (S'.iters n).poset.P → (roPoset Q_n).P` into
   `Q_n = treeProdPoset (roPoset (S.iters n).poset) ...`.
3. `towerRO_case1_tree_step`: transports `TowerRO S` to `TowerRO S'` via
   `IndExtTreeIso.towerRO_of_dense_roMap_tower` and
   `TowerStepAdapters.readTableTower_case1_tree_step`.
4. `IndExtState.step_tree`: full Case 1 Souslin-tree successor step on
   `IndExtState`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition

/-! ### 1. `ForcesConeSub`: `M.carrier`-definable cone inclusion forcing -/

/-- `D0F` formula asserting `∃ π f, (Ω, π) ∈ U ∧ ((β, α), f) ∈ π ∧ (l, k) ∈ f`
(free: `0 = Ω, 1 = U, 2 = (β, α), 3 = (l, k)`). -/
def coneNodeD0 : D0F :=
  D0F.bex 1 (D0F.bex 0 (D0F.bex 0 (
    (D0F.isPair 2 3 0).and
    (D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (
      (D0F.isPair 2 8 0).and (D0F.mem 9 0))))))))

private theorem eval_coneNodeD0 {M : CTM.{u}} {P : ForcingPoset M.carrier} {U : ZFSet.{u}}
    (H : CaptureBranch.TreeName (normPoset P) U)
    {G : Set ZFSet.{u}} (hG : IsGeneric (normPoset P) G)
    {β α l k : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier) (hα : α ∈ aleph1In M.carrier)
    (hαβ : α ⊆ β) (hl : l ∈ ZFSet.omega.{u}) :
    coneNodeD0.eval (fun i ↦ val G (envCons (check (normPoset P).one (aleph1In M.carrier))
        (envCons U (envCons (check (normPoset P).one (ZFSet.pair β α))
          (fun _ ↦ check (normPoset P).one (ZFSet.pair l k)))) i)) ↔
      ZFSet.pair β l ∈ cone (aleph1In M.carrier)
        (apply (val G U) (aleph1In M.carrier)) α k := by
  have hL := (H.system hG).levels
  rw [mem_cone]
  simp only [coneNodeD0, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ,
    val_check hG.one_mem, hβ, hl, hαβ, true_and]
  constructor
  · rintro ⟨p1, hp1, u1, _, π, _, h1, p2, hp2, u2, _, f, _, h2, h3⟩
    have hm : ZFSet.pair l k ∈ apply (apply (val G U) (aleph1In M.carrier)) (ZFSet.pair β α) := by
      have h1' : ZFSet.pair (aleph1In M.carrier) π ∈ val G U := h1 ▸ hp1
      have h2' : ZFSet.pair (ZFSet.pair β α) f ∈ π := h2 ▸ hp2
      have hπ_in : π ∈ ZFSet.sep (fun y ↦ ZFSet.pair (aleph1In M.carrier) y ∈ val G U)
          (ran (val G U)) :=
        ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨aleph1In M.carrier, h1'⟩, h1'⟩
      rw [apply, ZFSet.mem_sUnion]
      exact ⟨f, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨π, hπ_in, h2'⟩⟩,
        ZFSet.mem_sUnion.mpr ⟨π, hπ_in, h2'⟩⟩, h3⟩
    exact apply_eq_of_mem (isFunction_of_isFunc (hL.func β hβ α hα hαβ)) hm
  · intro hd
    have hm : ZFSet.pair l k ∈ apply (apply (val G U) (aleph1In M.carrier)) (ZFSet.pair β α) := by
      have hf := hL.func β hβ α hα hαβ
      rw [← hd]
      exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hl)
    unfold apply at hm
    obtain ⟨f, hf, hlk⟩ := ZFSet.mem_sUnion.mp hm
    obtain ⟨π, hπ, hbf⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_sep.mp hf).2
    have hΩπ : ZFSet.pair (aleph1In M.carrier) π ∈ val G U := (ZFSet.mem_sep.mp hπ).2
    let p1 := ZFSet.pair (aleph1In M.carrier) π; let u1 := ({aleph1In M.carrier, π} : ZFSet.{u})
    let p2 := ZFSet.pair (ZFSet.pair β α) f; let u2 := ({ZFSet.pair β α, f} : ZFSet.{u})
    exact ⟨p1, hΩπ, u1, by simp [p1, u1, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
      π, by simp [u1, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl,
      p2, hbf, u2, by simp [p2, u2, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
      f, by simp [u2, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl, hlk⟩

/-- `M.carrier`-definable forcing predicate asserting that `q ∈ P.P` forces
`cone Ω (apply (val (normFilter P G) U) Ω) α k ⊆ val (normFilter P G) (apply X e)`. -/
def ForcesConeSub {M : CTM.{u}} (P : ForcingPoset M.carrier) (U X q α k e : ZFSet.{u}) : Prop :=
  q ∈ P.P ∧
  ∀ β ∈ aleph1In M.carrier, α ⊆ β → ∀ l ∈ ZFSet.omega.{u},
    ∀ q' ∈ P.P, P.Le q' q →
      coneNodeD0.Forces (normPoset P) (normElem P.one q')
        (envCons (check (normPoset P).one (aleph1In M.carrier))
          (envCons U (envCons (check (normPoset P).one (ZFSet.pair β α))
            (fun _ ↦ check (normPoset P).one (ZFSet.pair l k))))) →
      (D0F.mem 0 1).Forces (normPoset P) (normElem P.one q')
        (envCons (check (normPoset P).one (ZFSet.pair β l)) (fun _ ↦ apply X e))

/-- Exact generic-extension semantics of `ForcesConeSub`. -/
theorem forcesConeSub_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {q α k e : ZFSet.{u}} (hq : q ∈ P.P)
    (hα : α ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega.{u})
    (he : e ∈ entries M.carrier true) :
    ForcesConeSub P U X q α k e ↔
      ∀ G, ∀ _hG : IsGeneric P G, q ∈ G →
        cone (aleph1In M.carrier) (apply (val (normFilter P G) U) (aleph1In M.carrier)) α k ⊆
          val (normFilter P G) (apply X e) := by
  let Q := normPoset P
  have hΩm : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hαm : α ∈ M.carrier := TransitiveModel.trans hΩm hα
  have hkm : k ∈ M.carrier := TransitiveModel.trans hωm hk
  have hnm := H.name he
  have hmem_e : ∀ β ∈ aleph1In M.carrier, ∀ l ∈ ZFSet.omega.{u},
      ∀ i, envCons (check Q.one (aleph1In M.carrier))
        (envCons U (envCons (check Q.one (ZFSet.pair β α))
          (fun _ ↦ check Q.one (ZFSet.pair l k)))) i ∈ M.carrier := fun β hβ l hl i ↦ by
    rcases i with _ | _ | _ | _
    · exact check_mem Q.one_mem hΩm
    · exact H.tree.mem
    · exact check_mem Q.one_mem (pair_mem (TransitiveModel.trans hΩm hβ) hαm)
    · exact check_mem Q.one_mem (pair_mem (TransitiveModel.trans hωm hl) hkm)
  have hn_e : ∀ β l, ∀ i, IsName Q.P (envCons (check Q.one (aleph1In M.carrier))
      (envCons U (envCons (check Q.one (ZFSet.pair β α))
        (fun _ ↦ check Q.one (ZFSet.pair l k)))) i) := fun _ _ i ↦ by
    rcases i with _ | _ | _ | _
    · exact isName_check Q.one_mem_P _
    · exact H.tree.isName
    · exact isName_check Q.one_mem_P _
    · exact isName_check Q.one_mem_P _
  have hmem_r : ∀ β ∈ aleph1In M.carrier, ∀ l ∈ ZFSet.omega.{u},
      ∀ i, envCons (check Q.one (ZFSet.pair β l)) (fun _ ↦ apply X e) i ∈ M.carrier :=
    fun β hβ l hl i ↦ by
      cases i
      · exact check_mem Q.one_mem
          (pair_mem (TransitiveModel.trans hΩm hβ) (TransitiveModel.trans hωm hl))
      · exact hnm.mem
  have hn_r : ∀ β l, ∀ i,
      IsName Q.P (envCons (check Q.one (ZFSet.pair β l)) (fun _ ↦ apply X e) i) :=
    fun _ _ i ↦ by
      cases i
      · exact isName_check Q.one_mem_P _
      · exact hnm.isName
  constructor
  · rintro ⟨_, hall⟩ G hG hqG z hz
    have hGn := normFilter_generic hG
    obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨_, _, hαβ, _⟩ := mem_cone.mp hz
    obtain ⟨x, hxG, hfor⟩ :=
      (D0F.truth_lemma hGn coneNodeD0 (hmem_e β hβ l hl) (hn_e β l)).mp
        ((eval_coneNodeD0 H.tree hGn hβ hα hαβ hl).mpr hz)
    obtain ⟨w, hwG, hwx, hwq⟩ := hGn.directed hxG ⟨q, hqG, rfl⟩
    obtain ⟨q', hq'G, rfl⟩ := hwG
    have hq'P := hG.subset hq'G
    have hfm := hall β hβ hαβ l hl q' hq'P ((normPoset_le hq'P hq).mp hwq) (hfor.mono hwx)
    have htr := (D0F.truth_lemma hGn (D0F.mem 0 1) (hmem_r β hβ l hl) (hn_r β l)).mpr
      ⟨normElem P.one q', ⟨q', hq'G, rfl⟩, hfm⟩
    simpa only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ,
      val_check (one := Q.one) hGn.one_mem] using htr
  · intro hsub
    refine ⟨hq, fun β hβ hαβ l hl q' hq'P hq'q hfor ↦ ?_⟩
    refine D0F.Forces.of_dense (mem_normDom.mpr ⟨q', hq'P, rfl⟩) fun x hx hxq' ↦ ?_
    obtain ⟨r, hrP, rfl⟩ := mem_normDom.mp hx
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hGn := normFilter_generic hG
    have hq'G : normElem P.one q' ∈ normFilter P G :=
      hGn.upward ⟨r, hrG, rfl⟩ (mem_normDom.mpr ⟨q', hq'P, rfl⟩) hxq'
    have hqG : q ∈ G := hG.upward (by
        obtain ⟨r', hr'G, he⟩ := hq'G
        exact (normElem_inj he) ▸ hr'G) hq hq'q
    have hcn : ZFSet.pair β l ∈ cone (aleph1In M.carrier)
        (apply (val (normFilter P G) U) (aleph1In M.carrier)) α k :=
      (eval_coneNodeD0 H.tree hGn hβ hα hαβ hl).mp
        ((D0F.truth_lemma hGn coneNodeD0 (hmem_e β hβ l hl) (hn_e β l)).mpr ⟨_, hq'G, hfor⟩)
    obtain ⟨w, hwG, hfm⟩ := (D0F.truth_lemma hGn (D0F.mem 0 1)
      (hmem_r β hβ l hl) (hn_r β l)).mp (by
        simpa only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ,
          val_check (one := Q.one) hGn.one_mem] using hsub G hG hqG hcn)
    obtain ⟨v, hvG, hvr, hvw⟩ := hGn.directed ⟨r, hrG, rfl⟩ hwG
    exact ⟨v, hGn.subset hvG, hvr, hfm.mono hvw⟩

/-- `ForcesConeSub` is `M.carrier`-definable as a 4-ary relation `(q, α, k, e)`. -/
theorem definable_forcesConeSub {M : CTM.{u}} (P : ForcingPoset M.carrier) {U X : ZFSet.{u}}
    (hUm : U ∈ M.carrier) (hXm : X ∈ M.carrier) :
    DefinablePred M.carrier fun ρ ↦ ForcesConeSub P U X (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  let Q := normPoset P
  have h1eq : Q.one = ∅ := normPoset_one P
  have hck : Definable2 M.carrier fun y x ↦ y = check Q.one x := by
    rw [h1eq]; exact PartitionPromise.definable_check
  have hne : Definable2 M.carrier fun x p ↦ x = normElem P.one p :=
    def_normElem_eq_rf P.one P.one_mem
  have hΩm : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hcΩm : check Q.one (aleph1In M.carrier) ∈ M.carrier := check_mem Q.one_mem hΩm
  have hfd_raw := D0F.definable_forces Q Q.P_mem Q.le_mem Q.one_mem coneNodeD0
  have hfd : Definable3 M.carrier fun ba lk x ↦
      coneNodeD0.Forces Q x (envCons (check Q.one (aleph1In M.carrier))
        (envCons U (envCons (check Q.one ba) (fun _ ↦ check Q.one lk)))) := by
    have hre : DefinablePred M.carrier fun ρ ↦
        coneNodeD0.Forces Q (ρ (2 + 1 + 1 + 1 + 1))
          (envCons (ρ (0 + 1 + 1 + 1))
            (envCons (ρ (0 + 1 + 1)) (envCons (ρ (0 + 1)) (fun _ ↦ ρ 0)))) :=
      hfd_raw.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)
    have h1m := Q.one_mem
    exact (by zfdef [hck, hre] : DefinablePred M.carrier fun ρ ↦
      ∃ cΩ ∈ M.carrier, cΩ = check Q.one (aleph1In M.carrier) ∧ ∃ u ∈ M.carrier, u = U ∧
      ∃ cba ∈ M.carrier, cba = check Q.one (ρ 0) ∧ ∃ clk ∈ M.carrier, clk = check Q.one (ρ 1) ∧
      coneNodeD0.Forces Q (ρ 2) (envCons cΩ (envCons u (envCons cba (fun _ ↦ clk))))).of_iff
      fun ρ hρ ↦ ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, hf⟩ ↦ by
          dsimp only; rw [← h1, ← h2, ← h3, ← h4]; exact hf,
        fun hf ↦ ⟨_, hcΩm, rfl, _, hUm, rfl, _, check_mem h1m (hρ 0), rfl,
          _, check_mem h1m (hρ 1), rfl, hf⟩⟩
  have hfm_raw := D0F.definable_forces Q Q.P_mem Q.le_mem Q.one_mem (D0F.mem 0 1)
  have hfm : Definable3 M.carrier fun x bl y ↦
      (D0F.mem 0 1).Forces Q x (envCons (check Q.one bl) (fun _ ↦ y)) := by
    have hre : Definable3 M.carrier fun c x y ↦
        (D0F.mem 0 1).Forces Q x (envCons c (fun _ ↦ y)) :=
      (hfm_raw.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).of_iff fun ρ _ ↦
        iff_of_eq (congrArg (fun env ↦ (D0F.mem 0 1).Forces Q (ρ 1) env)
          (funext fun i ↦ by cases i <;> rfl))
    have hd : Definable3 M.carrier fun x bl y ↦
        ∃ c ∈ M.carrier, c = check Q.one bl ∧
          (D0F.mem 0 1).Forces Q x (envCons c (fun _ ↦ y)) := by zfdef [hck, hre]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, hf⟩ ↦ by dsimp only; rwa [← h1],
       fun hf ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, hf⟩⟩
  have hleP := CapturePatterns.le_def P
  have _ := P.P_mem; have _ := Q.P_mem; have _ := hXm; have _ := hΩm; have _ := hωm
  have hd : DefinablePred M.carrier fun ρ ↦
      ρ 0 ∈ P.P ∧
      ∀ β ∈ aleph1In M.carrier, ρ 1 ⊆ β → ∀ l ∈ ZFSet.omega.{u},
        ∀ q' ∈ P.P, P.Le q' (ρ 0) →
          ∀ x ∈ Q.P, x = normElem P.one q' →
          ∀ ba ∈ M.carrier, ba = ZFSet.pair β (ρ 1) →
          ∀ lk ∈ M.carrier, lk = ZFSet.pair l (ρ 2) →
          ∀ bl ∈ M.carrier, bl = ZFSet.pair β l →
          ∀ y ∈ M.carrier, y = apply X (ρ 3) →
            coneNodeD0.Forces Q x (envCons (check Q.one (aleph1In M.carrier))
              (envCons U (envCons (check Q.one ba) (fun _ ↦ check Q.one lk)))) →
            (D0F.mem 0 1).Forces Q x (envCons (check Q.one bl) (fun _ ↦ y)) := by
    zfdef [hleP, hne, hfd, hfm, def_app, app_mem]
  exact hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
    forall₂_congr fun β hβ ↦ imp_congr_right fun _ ↦
    forall₂_congr fun l hl ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦ by
      have hβm := TransitiveModel.trans hΩm hβ
      have hlm := TransitiveModel.trans hωm hl
      exact ⟨fun hall hfor ↦ hall _ (mem_normDom.mpr ⟨q', hq', rfl⟩) rfl
          _ (pair_mem hβm (hρ 1)) rfl _ (pair_mem hlm (hρ 2)) rfl
          _ (pair_mem hβm hlm) rfl _ (apply_mem hXm (hρ 3)) rfl hfor,
        fun hall _ _ hx _ _ hba _ _ hlk _ _ hbl _ _ hy hfor ↦ by
          rw [hx, hbl, hy]; exact hall (by rwa [← hx, ← hba, ← hlk])⟩

/-! ### 2. `roElem`-based dense map `S'.iters n → RO(treeProdPoset ...)` -/

/-- Exact compatibility helper: `treeProdPoset` compatibility of `(B₁, s₁)` and `(B₂, s₂)`
in `Q_n` yields a common extension `w ∈ P_n.P` and a common node `(α, k)` whenever
either `s₁ ≠ ∅` or `s₂ ≠ ∅`. -/
private theorem cone_inter_of_treeNodeLe {M : CTM.{u}} {P P₀ : ForcingPoset M.carrier}
    {g₀ π_name : ZFSet.{u}} (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    {q s t : ZFSet.{u}} (hq : q ∈ P.P) (hαβ : treeNodeLe M P₀ π_name (apply g₀ q) t s)
    {β l : ZFSet.{u}} (hs : s = ZFSet.pair β l) :
    ∃ α ∈ aleph1In M.carrier, ∃ k ∈ ZFSet.omega.{u}, t = ZFSet.pair α k ∧
      ∀ G, ∀ _hG : IsGeneric P G, q ∈ G →
        cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) α k ⊆
          cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) β l := by
  subst hs
  rcases hαβ with he | ⟨α, hα, k, hk, β', hβ', l', hl', rfl, he2, hsub, hf⟩
  · exact (pair_ne_empty β l he).elim
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    refine ⟨α, hα, k, hk, rfl, fun G hG hqG z hz ↦ ?_⟩
    have hG₀ := projImage_generic hπ₀ hG
    have hL := (hlev _ hG₀).toLevels
    have hgq : apply g₀ q ∈ projImage P₀ g₀ G :=
      ⟨apply_mem_codomain hπ₀.func hq, q, hqG, P₀.le_refl _ (apply_mem_codomain hπ₀.func hq)⟩
    have hαm := TransitiveModel.trans (aleph1In_mem (M := M.carrier)) hα
    have hβm := TransitiveModel.trans (aleph1In_mem (M := M.carrier)) hβ'
    have hlm := TransitiveModel.trans (omega_mem (M := M.carrier)) hl'
    have hkm := TransitiveModel.trans (omega_mem (M := M.carrier)) hk
    have htr := (downRelReq.forced_iff hπn
      (checkName_one hαm) (checkName_one hβm) (checkName_one (pair_mem hkm hlm))
      (apply_mem_codomain hπ₀.func hq)).mp hf _ hG₀ hgq
    rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem] at htr
    have hd := (downRelReq_iff (hlev _ hG₀) hα hβ' hsub hk).mp htr
    obtain ⟨γ, hγ, m, hm, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨_, _, hαγ, hdm⟩ := mem_cone.mp hz
    exact mem_cone.mpr ⟨hγ, hm, hsub.trans hαγ,
      by rw [← hL.comp γ hγ α hα β hβ' hsub hαγ m hm, hdm, hd]⟩

/-- Helper: `treeProdPoset` compatibility produces a common cone extension. -/
theorem cone_of_exists_ext {M : CTM.{u}} {P P₀ : ForcingPoset M.carrier}
    {g₀ π_name : ZFSet.{u}} (hπ₀ : HasProjection P₀ P g₀) (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    {s₁ s₂ : ZFSet.{u}} (hs₁ : s₁ ∈ treeDom (aleph1In M.carrier))
    (hs₂ : s₂ ∈ treeDom (aleph1In M.carrier))
    {w : ZFSet.{u}} (hw : w ∈ P.P)
    {t : ZFSet.{u}} (_ht : t ∈ treeDom (aleph1In M.carrier))
    (h1 : treeNodeLe M P₀ π_name (apply g₀ w) t s₁)
    (h2 : treeNodeLe M P₀ π_name (apply g₀ w) t s₂)
    (hne : s₁ ≠ ∅ ∨ s₂ ≠ ∅) :
    ∃ α ∈ aleph1In M.carrier, ∃ k ∈ ZFSet.omega.{u}, t = ZFSet.pair α k ∧
      ∀ G, ∀ _hG : IsGeneric P G, w ∈ G →
        (∀ β l, s₁ = ZFSet.pair β l →
          cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) α k ⊆
            cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) β l) ∧
        (∀ β l, s₂ = ZFSet.pair β l →
          cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) α k ⊆
            cone (aleph1In M.carrier) (val (projImage P₀ g₀ G) π_name) β l) := by
  rcases hne with hne₁ | hne₂
  · have hm : s₁ ∈ nodes (aleph1In M.carrier) :=
      (ZFSet.mem_insert_iff.mp hs₁).resolve_left hne₁
    obtain ⟨β₁, _, l₁, _, rfl⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨α, hα, k, hk, rfl, hsub₁⟩ := cone_inter_of_treeNodeLe hπ₀ hπn hlev hw h1 rfl
    refine ⟨α, hα, k, hk, rfl, fun G hG hwG ↦ ⟨fun β l he ↦ ?_, fun β l he ↦ ?_⟩⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hsub₁ G hG hwG
    · obtain ⟨_, _, _, _, he', hsub₂⟩ := cone_inter_of_treeNodeLe hπ₀ hπn hlev hw h2 he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'; exact hsub₂ G hG hwG
  · have hm : s₂ ∈ nodes (aleph1In M.carrier) :=
      (ZFSet.mem_insert_iff.mp hs₂).resolve_left hne₂
    obtain ⟨β₂, _, l₂, _, rfl⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨α, hα, k, hk, rfl, hsub₂⟩ := cone_inter_of_treeNodeLe hπ₀ hπn hlev hw h2 rfl
    refine ⟨α, hα, k, hk, rfl, fun G hG hwG ↦ ⟨fun β l he ↦ ?_, fun β l he ↦ ?_⟩⟩
    · obtain ⟨_, _, _, _, he', hsub₁⟩ := cone_inter_of_treeNodeLe hπ₀ hπn hlev hw h1 he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'; exact hsub₁ G hG hwG
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hsub₂ G hG hwG

/-! ### 3. `treeProd_roMap_of_table` -/

/-- If `G` is a `P`-generic containing `q ∈ roCone P r`, then `r ∈ G`. -/
theorem mem_generic_of_mem_roCone {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {q r : ZFSet.{u}}
    (hr : r ∈ P.P) (hqG : q ∈ G) (hqr : q ∈ roCone P r) : r ∈ G := by
  let D := ZFSet.sep (fun w ↦ P.Le w r ∨ ¬ P.Compat w r) P.P
  have hDm : D ∈ M.carrier := by
    have _ : r ∈ M.carrier := TransitiveModel.trans P.P_mem hr
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
  obtain ⟨w, hwG, hwD⟩ := hG.meets_dense D hDm fun p hp ↦ by
    by_cases hc : P.Compat p r
    · obtain ⟨v, hv, hvp, hvr⟩ := hc
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hvr⟩, hvp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, P.le_refl p hp⟩
  rcases (ZFSet.mem_sep.mp hwD).2 with hwr | hnc
  · exact hG.upward hwG hr hwr
  · obtain ⟨v, hvG, hvq, hvw⟩ := hG.directed hqG hwG
    have hvr := (mem_roElem.mp hqr).2 v (hG.subset hvG) hvq
    obtain ⟨u, hu, huv, hur⟩ := hvr
    exact (hnc ⟨u, hu, huv.trans hvw, hur⟩).elim

/-- Helper: `B ∈ (roPoset P).P` with `B ⊆ roCone P r` forces `r ∈ G` for every
`P`-generic meeting `B`. -/
theorem mem_generic_of_roSub {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B r q : ZFSet.{u}}
    (hr : r ∈ P.P) (hsub : B ⊆ roCone P r) (hqG : q ∈ G) (hqB : q ∈ B) : r ∈ G :=
  mem_generic_of_mem_roCone hG hr hqG (hsub hqB)

/-- Helper: `q ∈ roCone P r` implies `roCone P q ⊆ roCone P r`. -/
theorem roCone_sub_of_mem_rc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {q r : ZFSet.{u}} (hr : r ∈ P.P) (hq : q ∈ roCone P r) :
    roCone P q ⊆ roCone P r :=
  roCone_sub_of_mem (roCone_mem_ro hr) hq

/-- Helper: `P.Le q r` implies `roCone P q ⊆ roCone P r`. -/
theorem roCone_sub_of_le_rc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {q r : ZFSet.{u}} (hq : q ∈ P.P) (hr : r ∈ P.P) (hle : P.Le q r) :
    roCone P q ⊆ roCone P r :=
  roCone_sub_of_mem_rc hr (mem_roElem.mpr ⟨hq, fun q' hq' hq'q ↦
    ⟨q', hq', P.le_refl q' hq', hq'q.trans hle⟩⟩)

/-- Helper: `PairTest` at `δ` gives `val (normFilter P G) (apply X e) ⊆ val ... (apply X e')`. -/
theorem tree_sub_of_pt {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    {n : ℕ} {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G)
    {a u e e' : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true)
    (hmem : ZFSet.pair a u ∈ G) (hpt : PairTest (S'.books n) δ a u e e') :
    val (normFilter (S.iters n).poset G) (apply (X n) e) ⊆
      val (normFilter (S.iters n).poset G) (apply (X n) e') := by
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  exact ((H n).row_iff hnp he he').mp ((htest_iff n a ha u hu e he e' he').mp hpt)
    _ (normFilter_generic hG) ⟨ZFSet.pair a u, hmem, rfl⟩

/-- Raw (pre-closure) image of `p = (a, u) ∈ (S'.iters n).poset.P` inside
`Q_n = treeProdPoset (roPoset (S.iters n).poset) ...`. -/
def rawTreeMap {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (U X : ℕ → ZFSet.{u})
    (Q : ℕ → ForcingPoset s.middle.carrier)
    (n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun bs ↦
    ∃ B ∈ (roPoset (S.iters n).poset).P, ∃ t ∈ treeDom (aleph1In s.middle.carrier),
      bs = ZFSet.pair B t ∧
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        p = ZFSet.pair a u ∧
        B ⊆ roCone (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u → ∃ α ∈ aleph1In s.middle.carrier, ∃ k ∈ ZFSet.omega.{u},
          t = ZFSet.pair α k ∧
          ∀ q ∈ B, ForcesConeSub (S.iters n).poset (U n) (X n) q α k (apply u δ))) (Q n).P

/-- Membership helper for `rawTreeMap`. -/
theorem mem_rawTreeMap {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {U X : ℕ → ZFSet.{u}} {Q : ℕ → ForcingPoset s.middle.carrier}
    {n : ℕ} {a u B t : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool (insert δ δ))
    (hB : B ∈ (roPoset (S.iters n).poset).P) (ht : t ∈ treeDom (aleph1In s.middle.carrier))
    (hQ : ZFSet.pair B t ∈ (Q n).P) :
    ZFSet.pair B t ∈ rawTreeMap S U X Q n (ZFSet.pair a u) ↔
      B ⊆ roCone (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∧
      (δ ∈ dom u → ∃ α ∈ aleph1In s.middle.carrier, ∃ k ∈ ZFSet.omega.{u},
        t = ZFSet.pair α k ∧
        ∀ q ∈ B, ForcesConeSub (S.iters n).poset (U n) (X n) q α k (apply u δ)) := by
  rw [rawTreeMap, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, B', -, t', -, he1, a', -, u', -, he2, hsub, hδc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    exact ⟨hsub, hδc⟩
  · rintro ⟨hsub, hδc⟩
    exact ⟨hQ, B, hB, t, ht, rfl, a, ha, u, hu, rfl, hsub, hδc⟩

/-- Left inverse law: `roProjGraph emb (roCompleteEmbed emb A) = A`. -/
theorem roProjGraph_apply_roCompleteEmbed {M : CTM.{u}}
    {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {A : ZFSet.{u}} (hA : A ∈ (roPoset P).P) :
    apply (roProjGraph emb) (apply (roCompleteEmbed emb).fn A) = A := by
  have h1 := (roCompleteEmbed emb).apply_mem_P hA
  have hle1 : (roPoset P).Le (apply (roProjGraph emb) (apply (roCompleteEmbed emb).fn A)) A :=
    (roProjGraph_compat emb hA h1).mpr ((roPoset Q).le_refl _ h1)
  have hle2 : (roPoset P).Le A (apply (roProjGraph emb) (apply (roCompleteEmbed emb).fn A)) := by
    refine roPoset_le.mpr ⟨hA, apply_mem_codomain (hasProjection_roProj emb).func h1, fun p hp ↦ ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
      (Filling.pair_mem_pairSep.mpr ⟨h1, roProjFn_mem_ro emb h1, rfl⟩)]
    have hpP := (mem_roCarrier.mp hA).2.1 hp
    refine (mem_roProjFn emb).mpr ⟨hpP, fun p' hp' hle ↦ ?_⟩
    have hp'A := ro_down hA hp hle
    have he_in : apply emb.fn p' ∈ apply (roCompleteEmbed emb).fn A := by
      rw [apply_roCompleteEmbed emb hA]
      exact (mem_roEmbedRaw_of_ro emb hA).mpr ⟨emb.apply_mem_P hp', fun q' hq' hq'p ↦
        ⟨p', hp'A, q', hq', Q.le_refl q' hq', hq'p⟩⟩
    exact ⟨apply emb.fn p', he_in, apply emb.fn p', emb.apply_mem_P hp',
      Q.le_refl _ (emb.apply_mem_P hp'), Q.le_refl _ (emb.apply_mem_P hp')⟩
  exact ZFSet.ext fun z ↦
    ⟨fun hz ↦ (roPoset_le.mp hle1).2.2 hz, fun hz ↦ (roPoset_le.mp hle2).2.2 hz⟩

/-- Congruence of `cone` under pointwise agreement of level maps on `α ⊆ β`. -/
theorem cone_congr_app {Ω π₁ π₂ α k : ZFSet.{u}}
    (h : ∀ β ∈ Ω, ∀ α' ∈ Ω, α' ⊆ β → apply π₁ (ZFSet.pair β α') = apply π₂ (ZFSet.pair β α'))
    (hα : α ∈ Ω) :
    cone Ω π₁ α k = cone Ω π₂ α k := by
  refine ZFSet.ext fun z ↦ ?_
  by_cases hz : z ∈ ZFSet.prod Ω ZFSet.omega.{u}
  · obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [mem_cone, mem_cone]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun hαβ ↦ ?_
    change apply (apply π₁ (ZFSet.pair β α)) l = k ↔ apply (apply π₂ (ZFSet.pair β α)) l = k
    rw [h β hβ α hα hαβ]
  · exact ⟨fun h' ↦ (hz (Filling.pairSep_subset h')).elim,
      fun h' ↦ (hz (Filling.pairSep_subset h')).elim⟩

/-- Congruence of `CaptureBranch.order` under pointwise agreement of level maps on `α ⊆ β`. -/
theorem order_congr_app {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π₁ π₂ : ZFSet.{u}} (L₁ : CaptureGuides.Levels W Ω π₁) (L₂ : CaptureGuides.Levels W Ω π₂)
    (h : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → apply π₁ (ZFSet.pair β α) = apply π₂ (ZFSet.pair β α)) :
    CaptureBranch.order L₁ = CaptureBranch.order L₂ := by
  have hfr : ∀ R α, α ∈ Ω → (CaptureBranch.From Ω π₁ R α ↔ CaptureBranch.From Ω π₂ R α) :=
    fun R α hα ↦ forall₂_congr fun β hβ ↦ forall₂_congr fun l _ ↦
      iff_congr Iff.rfl (and_congr_right fun hαβ ↦ by
        unfold CaptureGuides.down; rw [h β hβ α hα hαβ])
  have hP : (CaptureBranch.order L₁).P = (CaptureBranch.order L₂).P := by
    refine ZFSet.ext fun R ↦ ?_
    rw [mem_order, mem_order]
    exact and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun α ↦ and_congr_right fun hα ↦
        and_congr_right fun _ ↦ hfr R α hα
  have hle : (CaptureBranch.order L₁).le = (CaptureBranch.order L₂).le := by
    refine ZFSet.ext fun z ↦ ?_
    change z ∈ inclusion (CaptureBranch.order L₁).P ↔ z ∈ inclusion (CaptureBranch.order L₂).P
    rw [hP]
  have h1 : (CaptureBranch.order L₁).one = (CaptureBranch.order L₂).one := rfl
  exact forcingPoset_ext_ies hP hle h1

/-- Congruence of `Tall` under pointwise agreement of level maps on `α ⊆ β`. -/
theorem tall_congr_app {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π₁ π₂ : ZFSet.{u}} (_L₁ : CaptureGuides.Levels W Ω π₁) (L₂ : CaptureGuides.Levels W Ω π₂)
    (h : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → apply π₁ (ZFSet.pair β α) = apply π₂ (ZFSet.pair β α))
    (ht : Tall W Ω π₁) : Tall W Ω π₂ where
  levels := L₂
  height := ht.height
  ccc := by
    have heq := order_congr_app ht.levels L₂ h
    rw [← heq]; exact ht.ccc

/-- Helper: `HasCCC` transport across `ForcingPoset` equality. -/
theorem hasCCC_of_poset_eq {W : Set ZFSet.{u}} [TransitiveModel W]
    {P₁ P₂ : ForcingPoset W} (h : P₁ = P₂) (hc : HasCCC W P₁) : HasCCC W P₂ := by
  subst h; exact hc

/-- Helper: definability of `C = roCone P p` in `M.carrier`. -/
theorem def_roCone_eq_ts {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun p C ↦ C = roCone P p := by
  have hle := CapturePatterns.le_def P
  have hcp := compat_def P
  have _ := P.P_mem
  have hd : Definable2 M.carrier fun p C ↦
      ∀ x ∈ M.carrier, x ∈ C ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p := by
    zfdef [hle, hcp]
  exact hd.of_iff fun ρ hρ ↦ by
    have hm : roCone P (ρ 0) ∈ M.carrier := by
      have _ := hρ 0
      have heq : roCone P (ρ 0) =
          ZFSet.sep (fun x ↦ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' (ρ 0)) P.P :=
        ZFSet.ext fun x ↦ by
          change x ∈ roElem P (ρ 0) ↔ _; rw [mem_roElem, ZFSet.mem_sep]
      rw [heq]; exact sep_mem_of_definable (by zfdef [hle, hcp]) P.P_mem
    constructor
    · intro hall; refine ZFSet.ext fun x ↦ ?_
      by_cases hx : x ∈ M.carrier
      · exact (hall x hx).trans mem_roElem.symm
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hx (TransitiveModel.trans hm h)).elim⟩
    · intro he x _; rw [he]; exact mem_roElem

/-- Helper: definability of `r = restrict u δ` in `M.carrier`. -/
theorem def_restrict_eq_ts {M : CTM.{u}} {δ : ZFSet.{u}} (hδ : δ ∈ M.carrier) :
    Definable2 M.carrier fun u r ↦ r = restrict u δ := by
  have hd : Definable2 M.carrier fun u r ↦
      ∀ z ∈ M.carrier, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ v ∈ M.carrier, z = ZFSet.pair l v := by
    zfdef
  exact hd.of_iff fun ρ hρ ↦ by
    have hm : restrict (ρ 0) δ ∈ M.carrier := restrict_mem (hρ 0) hδ
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        rw [mem_restrict]
        constructor
        · rintro ⟨hzu, l, hl, v, _, he⟩; exact ⟨hzu, l, hl, v, he⟩
        · rintro ⟨hzu, l, hl, v, he⟩
          have hvm : v ∈ M.carrier := by
            have hp : ZFSet.pair l v ∈ M.carrier := he ▸ hz
            exact TransitiveModel.trans
              (TransitiveModel.trans hp (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_pair.mpr (.inr rfl))
          exact ⟨hzu, l, hl, v, hvm, he⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hz (TransitiveModel.trans hm h)).elim⟩
    · intro he z hz; rw [he, mem_restrict]
      constructor
      · rintro ⟨hzu, l, hl, v, he'⟩
        have hvm : v ∈ M.carrier := by
          have hp : ZFSet.pair l v ∈ M.carrier := he' ▸ hz
          exact TransitiveModel.trans
            (TransitiveModel.trans hp (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_pair.mpr (.inr rfl))
        exact ⟨hzu, l, hl, v, hvm, he'⟩
      · rintro ⟨hzu, l, hl, v, _, he'⟩; exact ⟨hzu, l, hl, v, he'⟩

/-- Helper: `∃ r ≤ q₀` forcing `cone Ω π_G α k ⊆ val G (apply X e)` whenever
`cone Ω π_G α k ⊆ val G (apply X e)` holds in a generic `G ∋ q₀`. -/
theorem exists_forcesConeSub_of_sub {M : CTM.{u}}
    {P : ForcingPoset M.carrier} {U X π_ro : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    (hπn : Name (roPoset P) π_ro)
    (hπlev : ∀ G, ∀ hG : IsGeneric P G,
      LevelData (M.extend (roPoset P) (ro_generic_of hG).1).carrier
        (aleph1In M.carrier) (val (roFilter P G) π_ro))
    (hπapp : ∀ G, ∀ _hG : IsGeneric P G,
      ∀ β ∈ aleph1In M.carrier, ∀ α ∈ aleph1In M.carrier, α ⊆ β →
        apply (val (roFilter P G) π_ro) (ZFSet.pair β α) =
          apply (apply (val (normFilter P G) U) (aleph1In M.carrier)) (ZFSet.pair β α))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {q₀ α k e : ZFSet.{u}} (hq₀G : q₀ ∈ G)
    (hα : α ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega.{u})
    (he : e ∈ entries M.carrier true)
    (hsub : cone (aleph1In M.carrier) (apply (val (normFilter P G) U) (aleph1In M.carrier)) α k ⊆
      val (normFilter P G) (apply X e)) :
    ∃ r ∈ G, P.Le r q₀ ∧ ForcesConeSub P U X r α k e := by
  let RP := roPoset P
  let Ω := aleph1In M.carrier
  have hΩm : Ω ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hαm : α ∈ M.carrier := TransitiveModel.trans hΩm hα
  have hkm : k ∈ M.carrier := TransitiveModel.trans hωm hk
  have hHR : IsGeneric RP (roFilter P G) := (ro_generic_of hG).1
  let τ := normToRoName P (apply X e)
  have hτm : τ ∈ M.carrier := normToRoName_mem P (H.name he).mem
  have hτn : IsName RP.P τ := normToRoName_isName P (H.name he).isName
  have hτval : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P G'),
      val (roFilter P G') τ = val (normFilter P G') (apply X e) :=
    fun hG' ↦ val_normToRoName P hG' (H.name he).isName
  let env : ℕ → ZFSet.{u} :=
    envCons (check RP.one Ω) (envCons π_ro (envCons τ
      (envCons (check RP.one α) (envCons (check RP.one k) (fun _ ↦ check RP.one ZFSet.omega.{u})))))
  have henvM : ∀ i, env i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact check_mem RP.one_mem hΩm
    · exact hπn.mem
    · exact hτm
    · exact check_mem RP.one_mem hαm
    · exact check_mem RP.one_mem hkm
    · exact check_mem RP.one_mem hωm
  have henvN : ∀ i, IsName RP.P (env i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact isName_check RP.one_mem_P Ω
    · exact hπn.isName
    · exact hτn
    · exact isName_check RP.one_mem_P α
    · exact isName_check RP.one_mem_P k
    · exact isName_check RP.one_mem_P ZFSet.omega.{u}
  have hR_mem : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P G'),
      val (roFilter P G') τ ∈
        regions (M.extend RP (ro_generic_of hG').1).carrier Ω (val (roFilter P G') π_ro) := by
    intro G' hG'
    obtain ⟨η, hη, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    have hreg := (H.valid (normFilter_generic hG') hη hξ).1
    have hΩg : Ω ∈ (M.extend RP (ro_generic_of hG').1).carrier :=
      subset_genericExtension RP (ro_generic_of hG').1.one_mem hΩm
    have hEq' : (M.extend (normPoset P) (normFilter_generic hG')).carrier =
        (M.extend RP (ro_generic_of hG').1).carrier :=
      (genericExtension_normFilter_eq hG').trans (ro_generic_of hG').2.symm
    have hfr : ∀ R α', α' ∈ Ω →
        (CaptureBranch.From Ω (apply (val (normFilter P G') U) Ω) R α' ↔
          CaptureBranch.From Ω (val (roFilter P G') π_ro) R α') :=
      fun R α' hα' ↦ forall₂_congr fun β hβ ↦ forall₂_congr fun l _ ↦
        iff_congr Iff.rfl (and_congr_right fun hα'β ↦ by
          unfold CaptureGuides.down; rw [← hπapp G' hG' β hβ α' hα' hα'β])
    have hreg' : val (roFilter P G') τ ∈
        regions (M.extend (normPoset P) (normFilter_generic hG')).carrier Ω
          (apply (val (normFilter P G') U) Ω) := by
      rw [hτval hG']; exact hreg
    obtain ⟨hm, hsubN, α₀, hα₀, hne, hfrom⟩ := (mem_regions (hEq' ▸ hΩg)).mp hreg'
    exact (mem_regions hΩg).mpr
      ⟨hEq' ▸ hm, hsubN, α₀, hα₀, hne, (hfr _ α₀ hα₀).mp hfrom⟩
  have henv_val : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P G'),
      (val (roFilter P G') ∘ env) =
        envCons Ω (envCons (val (roFilter P G') π_ro) (envCons (val (roFilter P G') τ)
          (envCons α (envCons k (fun _ ↦ ZFSet.omega.{u}))))) := fun {G'} hG' ↦
    funext fun i ↦ by
      have h1 := (ro_generic_of hG').1.one_mem
      rcases i with _ | _ | _ | _ | _ | _
      · exact val_check h1 Ω
      · rfl
      · rfl
      · exact val_check h1 α
      · exact val_check h1 k
      · exact val_check h1 ZFSet.omega.{u}
  have hev : D0F.coneSubD0.eval (fun i ↦ val (roFilter P G) (env i)) := by
    change D0F.coneSubD0.eval (val (roFilter P G) ∘ env)
    rw [henv_val hG]
    have h1 := D0F.eval_coneSubD0 (hπlev G hG).toLevels
      (subset_genericExtension RP hHR.one_mem hΩm) (hR_mem hG) hα hk
    have h2 : cone Ω (val (roFilter P G) π_ro) α k ⊆ val (roFilter P G) τ := by
      rw [cone_congr_app (hπapp G hG) hα, hτval hG]; exact hsub
    exact h1.mpr h2
  obtain ⟨A, hAHR, hfor⟩ := (D0F.truth_lemma hHR D0F.coneSubD0 henvM henvN).mp hev
  obtain ⟨hA_ro, r₀, hr₀G, hr₀A⟩ := hAHR
  obtain ⟨r, hrG, hrr₀, hrq₀⟩ := hG.directed hr₀G hq₀G
  have hrA := ro_down hA_ro hr₀A hrr₀
  refine ⟨r, hrG, hrq₀, (forcesConeSub_iff H (hG.subset hrG) hα hk he).mpr fun G' hG' hrG' ↦ ?_⟩
  have hHR' := (ro_generic_of hG').1
  have hAHR' : A ∈ roFilter P G' := ⟨hA_ro, r, hrG', hrA⟩
  have hev' := (D0F.truth_lemma hHR' D0F.coneSubD0 henvM henvN).mpr ⟨A, hAHR', hfor⟩
  rw [henv_val hG'] at hev'
  have h1 := D0F.eval_coneSubD0 (hπlev G' hG').toLevels
    (subset_genericExtension RP hHR'.one_mem hΩm) (hR_mem hG') hα hk
  have hsub' := h1.mp hev'
  rwa [cone_congr_app (hπapp G' hG') hα, hτval hG'] at hsub'

/-- Helper: compatibility helper for `hcompat` in `towerRO_case1_tree_step`. -/
theorem exists_mem_of_roEmbed_mem {M : CTM.{u}}
    {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {B C w : ZFSet.{u}} (hB : B ∈ (roPoset P).P) (_hC : C ∈ (roPoset Q).P)
    (hsub : C ⊆ apply (roCompleteEmbed emb).fn B)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hwG : w ∈ G) (hwC : w ∈ C) :
    ∃ q₁ ∈ B, q₁ ∈ emb.preimage G := by
  have hpreG : IsGeneric P (emb.preimage G) := emb.preimage_isGeneric hG
  have _ : B ∈ M.carrier := (mem_roCarrier.mp hB).1
  have _ := P.P_mem; have _ := P.le_mem
  let D := ZFSet.sep (fun p ↦ p ∈ B ∨ ∀ b ∈ B, ¬ P.Compat p b) P.P
  have hDm : D ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [compat_def P]) P.P_mem
  obtain ⟨q₁, hq₁G, hq₁D⟩ := hpreG.meets_dense D hDm fun p hp ↦ by
    by_cases hc : ∃ b ∈ B, P.Compat p b
    · obtain ⟨b, hbB, v, hv, hvp, hvb⟩ := hc
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl (ro_down hB hbB hvb)⟩, hvp⟩
    · push Not at hc
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, P.le_refl p hp⟩
  rcases (ZFSet.mem_sep.mp hq₁D).2 with hq₁B | hno
  · exact ⟨q₁, hq₁B, hq₁G⟩
  · exfalso
    have hwE : w ∈ roEmbedRaw emb B := by
      rw [← apply_roCompleteEmbed emb hB]; exact hsub hwC
    obtain ⟨r, hrG, hrw, hrq⟩ := hG.directed hwG hq₁G.2
    obtain ⟨b, hbB, v, hv, hvr, hvb⟩ := (mem_roEmbedRaw_of_ro emb hB).mp hwE |>.2
      r (hG.subset hrG) hrw
    have hbP := (mem_roCarrier.mp hB).2.1 hbB
    exact hno b hbB (by
      by_contra hnc
      exact emb.incompat q₁ hq₁G.1 b hbP hnc ⟨v, hv, hvr.trans hrq, hvb⟩)

/-- Helper: `HasProjection` equality under `a = b` for `T.order` and `T.forget`. -/
theorem hasProj_cast_eq {M : CTM.{u}} {P₁ P₂ Q₁ Q₂ : ForcingPoset M.carrier}
    {g₁ g₂ : ZFSet.{u}} (hP : P₁ = P₂) (hQ : Q₁ = Q₂) (hg : g₁ = g₂)
    (h : HasProjection P₁ Q₁ g₁) : HasProjection P₂ Q₂ g₂ := by
  subst hP; subst hQ; subst hg; exact h

/-- Helper: `projImage (roPoset (S.iters 0)) ... (roFilter (S.iters n) G)`
equals `roFilter (S.iters 0) ((S.emb 0 n).preimage G)`. -/
theorem projImage_roFilter_eq {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (n : ℕ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G) :
    projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
      (roFilter (S.iters n).poset G) =
      roFilter (S.iters 0).poset ((S.emb 0 n).preimage G) := by
  have hG' : IsGeneric (S.iters (0 + n)).poset G := (Nat.zero_add n).symm ▸ hG
  have hH' : IsGeneric (roPoset (S.iters (0 + n)).poset) (roFilter (S.iters (0 + n)).poset G) :=
    (ro_generic_of hG').1
  have hcast : ∀ {a b : ℕ} (hab : a = b) (hb : IsGeneric (S.iters b).poset G)
      (ha : IsGeneric (S.iters a).poset G),
      (roPoset (S.iters b).poset = roPoset (S.iters a).poset) ∧
      (roFilter (S.iters b).poset G = roFilter (S.iters a).poset G) := by
    rintro _ _ rfl _ _; exact ⟨rfl, rfl⟩
  have hpre := roCompleteEmbed_preimage_eq (S.emb 0 n) hH'
  rw [← (hcast (Nat.zero_add n) hG hG').2] at hpre
  rw [← hpre]
  ext A; constructor
  · rintro ⟨hA, _, q, hqG, hqA⟩
    obtain ⟨w, hwA, hwpre⟩ := exists_mem_of_roEmbed_mem (S.emb 0 n) hA
      ((roCompleteEmbed (S.emb 0 n)).apply_mem_P hA) (fun _ h ↦ h) hG' hqG hqA
    exact ⟨hA, w, hwpre, hwA⟩
  · intro hmem
    obtain ⟨hA, p, hpG0, hpA⟩ := hmem
    exact ⟨hA,
      (by
        have h1 : roCarrier (S.iters (0 + n)).poset = roCarrier (S.iters n).poset :=
          congrArg (fun m ↦ roCarrier (S.iters m).poset) (Nat.zero_add n)
        exact h1 ▸ (roCompleteEmbed (S.emb 0 n)).apply_mem_P hA),
      apply (S.emb 0 n).fn p, hpG0.2,
      by
        rw [apply_roCompleteEmbed (S.emb 0 n) hA]
        exact (mem_roEmbedRaw_of_ro (S.emb 0 n) hA).mpr
          ⟨(S.emb 0 n).apply_mem_P hpG0.1, fun q' hq' hq'p ↦
            ⟨p, hpA, q', hq', (S.iters (0 + n)).poset.le_refl q' hq', hq'p⟩⟩⟩

/-- Helper: `roCone Q (apply emb.fn p) ⊆ apply (roCompleteEmbed emb).fn (roCone P p)`. -/
theorem roProj_roCone_sub {M : CTM.{u}}
    {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {p : ZFSet.{u}} (hp : p ∈ P.P) :
    roCone Q (apply emb.fn p) ⊆ apply (roCompleteEmbed emb).fn (roCone P p) := by
  change roElem Q (apply emb.fn p) ⊆ apply (roCompleteEmbed emb).fn (roElem P p)
  rw [← apply_roCompleteEmbed_roElem emb hp]

set_option maxHeartbeats 800000 in
-- Elaborating the dependent regular-open tower isomorphism and compatibility
-- equivalence exceeds the default 200k heartbeat limit during whnf checks.
set_option linter.longDeclaration false in
/-- Complete regular-open tower transport for Case 1 Souslin-tree (`S`) steps:
builds `T_tree` via `readTableTower_case1_tree_step`, lifts `S.emb n k` to
`T_tree.order` via `treeProd_emb` + `roCompleteEmbed`, constructs the dense
monotone compatibility-reflecting map `f n : (S'.iters n).poset → RO(T_tree.order n)`
using `ForcesConeSub` and `exists_entry_of_cone`, and returns `TowerRO S'`. -/
@[nolint defsWithUnderscore]
def towerRO_case1_tree_step
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (T : ReadTableTower s.middle c.X)
    (hord : ∀ n, T.order n = roPoset (S.iters n).poset)
    (hfor : ∀ n k, T.forget n k = roProjGraph (S.emb n k))
    (hz : ∀ n, T.z_name n = iterZName S n)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hunc : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      ¬ IsCountableIn (s.middle.extend (T.order 0) hG₀).carrier c.X)
    (htall₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      Tall (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG₀)).carrier
        (aleph1In s.middle.carrier)
        (apply (val (normFilter (S.iters 0).poset G₀) (U 0)) (aleph1In s.middle.carrier)))
    (hcase1 : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      ∀ k : ℕ, (hk : Positive (s.middle.extend (normPoset (S.iters 0).poset)
        (normFilter_generic hG₀)).carrier c.X (zfNat k)
        (tuples (s.middle.extend (normPoset (S.iters 0).poset)
          (normFilter_generic hG₀)).carrier c.X (zfNat k))) →
      HasCCC (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG₀)).carrier
        (b3ProdPoset ((H 0).tree.system (normFilter_generic hG₀)).poset
          (positiveOrder (subset_genericExtension _ (normFilter_generic hG₀).one_mem
              (s.ground_sub c.mem_X))
            (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk))) :
    TowerRO S' := by
  classical
  let Ω := aleph1In s.middle.carrier
  let M := s.middle
  have hΩm : Ω ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hδord : δ.IsOrdinal := (S.iters 0).ord
  have hδM : δ ∈ M.carrier := M.model.trans s.base.sys.coords hδ
  have hlt_eq : ∀ n, ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun n l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have htree_fix : ∀ (m : ℕ) (e : ZFSet.{u}), remapEntryAt P_tag S'.kinds m δ e = e := fun m e ↦
    remapEntryAt_tree P_tag S'.kinds m (by
      rw [hkinds']
      have hfn' : IsFunction (insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ)) := by
        refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨_, _, h⟩)
            (fun h ↦ hkind_fn.1 z (mem_restrict.mp h).1),
          fun a b₁ b₂ h1 h2 ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
        · obtain ⟨_, j, hj, _, he⟩ := mem_restrict.mp h2
          have h1eq : δ = j := (ZFSet.pair_inj.mp h1).1.symm.trans (ZFSet.pair_inj.mp he).1
          exact (ZFSet.mem_irrefl δ (h1eq ▸ hj)).elim
        · obtain ⟨_, j, hj, _, he⟩ := mem_restrict.mp h1
          have h1eq : δ = j := (ZFSet.pair_inj.mp h2).1.symm.trans (ZFSet.pair_inj.mp he).1
          exact (ZFSet.mem_irrefl δ (h1eq ▸ hj)).elim
        · exact hkind_fn.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1
      exact apply_eq_of_mem hfn' (ZFSet.mem_insert _ _)) e
  -- 1. Build `π_ro` on `roPoset (S.iters 0).poset` and transport to `T.order 0`.
  let hπ_ex := exists_tree_pi_name (H 0).tree
  let π_ro := hπ_ex.choose
  have hπro_spec := hπ_ex.choose_spec
  have hπro_n : Name (roPoset (S.iters 0).poset) π_ro := hπro_spec.2.1
  have hπro_lev := hπro_spec.2.2.1
  have hπro_app := hπro_spec.2.2.2
  have hπn_T : Name (T.order 0) π_ro := (hord 0).symm ▸ hπro_n
  have hlev_T : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier Ω (val G₀ π_ro) := fun G₀ hG₀ ↦ by
    have hH₀ : IsGeneric (roPoset (S.iters 0).poset) G₀ := (hord 0) ▸ hG₀
    obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH₀
    have aux_l : ∀ {P₁ P₂ : ForcingPoset M.carrier} {H₁ H₂ : Set ZFSet.{u}}
        (_hP : P₁ = P₂) (_hH : H₁ = H₂) (h1 : IsGeneric P₁ H₁) (h2 : IsGeneric P₂ H₂),
        LevelData (M.extend P₁ h1).carrier Ω (val H₁ π_ro) →
        LevelData (M.extend P₂ h2).carrier Ω (val H₂ π_ro) := by
      rintro _ _ _ _ rfl rfl _ _ h; exact h
    exact aux_l (hord 0).symm hHF (ro_generic_of hG).1 hG₀ (hπro_lev _ hG)
  have hπ_app_eq : ∀ {n : ℕ} {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G),
      ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
        apply (val (projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
            (roFilter (S.iters n).poset G)) π_ro) (ZFSet.pair β α) =
          apply (apply (val (normFilter (S.iters n).poset G) (U n)) Ω) (ZFSet.pair β α) := by
    intro n G hG β hβ α hα hαβ
    have hG' : IsGeneric (S.iters (0 + n)).poset G := (Nat.zero_add n).symm ▸ hG
    have hG0 : IsGeneric (S.iters 0).poset ((S.emb 0 n).preimage G) :=
      (S.emb 0 n).preimage_isGeneric hG'
    rw [projImage_roFilter_eq S n hG, hπro_app _ hG0 β hβ α hα hαβ]
    cases n with
    | zero =>
      have hpre0 : (S.emb 0 0).preimage G = G := by
        ext p; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        exact ⟨fun ⟨hp, hm⟩ ↦ by rwa [S.apply_emb_zero 0 hp] at hm,
          fun hp ↦ ⟨hG.subset hp, by rwa [S.apply_emb_zero 0 (hG.subset hp)]⟩⟩
      rw [hpre0]
    | succ k =>
      have aux_u : ∀ {a b : ℕ} (he : a = b) (ha : IsGeneric (S.iters a).poset G)
          (hb : IsGeneric (S.iters b).poset G),
          val (normFilter (S.iters a).poset G) (U a) =
            val (normFilter (S.iters b).poset G) (U b) := by
        rintro _ _ rfl _ _; rfl
      have h_u := horder_eq 0 k G (by simpa [Nat.zero_add] using hG)
      rw [aux_u (Nat.zero_add (k + 1)) (by simpa [Nat.zero_add] using hG) hG] at h_u
      exact congrArg (fun u ↦ apply (apply u Ω) (ZFSet.pair β α)) h_u.symm
  have hcone_eq : ∀ {n : ℕ} {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G),
      ∀ α ∈ Ω, ∀ k : ZFSet.{u},
        cone Ω (val (projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
            (roFilter (S.iters n).poset G)) π_ro) α k =
          cone Ω (apply (val (normFilter (S.iters n).poset G) (U n)) Ω) α k :=
    fun hG α hα k ↦ cone_congr_app (hπ_app_eq hG) hα
  have hproj0_eq_ro : ∀ {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀),
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 0))
        (roFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) = G₀ := by
    intro G₀ hG₀
    have hH₀ : IsGeneric (roPoset (S.iters 0).poset) G₀ := (hord 0) ▸ hG₀
    obtain ⟨_, hHF, -⟩ := roPreFilter_generic hH₀
    rw [hHF]
    ext A; constructor
    · rintro ⟨hA, B, hBG, hle⟩
      rw [S.apply_roProj_zero 0 (hH₀.subset hBG)] at hle; exact hH₀.upward hBG hA hle
    · intro hA
      exact ⟨hH₀.subset hA, A, hA, by
        rw [S.apply_roProj_zero 0 (hH₀.subset hA)]
        exact (roPoset (S.iters 0).poset).le_refl _ (hH₀.subset hA)⟩
  let htall_T : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Tall (M.extend (T.order 0) hG₀).carrier Ω (val G₀ π_ro) := by
    intro G₀ hG₀
    have hH₀ : IsGeneric (roPoset (S.iters 0).poset) G₀ := (hord 0) ▸ hG₀
    obtain ⟨hG, -, hExt⟩ := roPreFilter_generic hH₀
    have hEq1 : (M.extend (T.order 0) hG₀).carrier =
        (M.extend (roPoset (S.iters 0).poset) hH₀).carrier := by
      have aux : ∀ {P₁ P₂ : ForcingPoset M.carrier} (he : P₁ = P₂)
          (h1 : IsGeneric P₁ G₀) (h2 : IsGeneric P₂ G₀),
          (M.extend P₁ h1).carrier = (M.extend P₂ h2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux (hord 0) hG₀ hH₀
    have hEq : (M.extend (T.order 0) hG₀).carrier =
        (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier :=
      hEq1.trans (hExt.symm.trans (genericExtension_normFilter_eq hG).symm)
    have hTall_eq : Tall (M.extend (T.order 0) hG₀).carrier Ω
        (apply (val (normFilter (S.iters 0).poset
          (roPreFilter (S.iters 0).poset G₀)) (U 0)) Ω) := by
      have auxT : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
          (π : ZFSet.{u}), W₁ = W₂ → Tall W₁ Ω π → Tall W₂ Ω π := by
        rintro _ _ _ _ _ rfl h; exact h
      exact auxT _ hEq.symm (htall₀ _ hG)
    exact tall_congr_app hTall_eq.levels (hlev_T G₀ hG₀).toLevels
      (fun β hβ α hα hαβ ↦ by
        have h := hπ_app_eq (n := 0) hG β hβ α hα hαβ
        rw [hproj0_eq_ro hG₀] at h; exact h.symm)
      hTall_eq
  let hcase1_T : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      ∀ ht : Tall (M.extend (T.order 0) hG₀).carrier Ω (val G₀ π_ro),
      ∀ k : ℕ, (hk : Positive (M.extend (T.order 0) hG₀).carrier c.X (zfNat k)
        (tuples (M.extend (T.order 0) hG₀).carrier c.X (zfNat k))) →
      HasCCC (M.extend (T.order 0) hG₀).carrier
        (b3ProdPoset ht.poset
          (positiveOrder (subset_genericExtension _ hG₀.one_mem T.X_mem)
            (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk)) := by
    intro G₀ hG₀ ht k hk
    have hH₀ : IsGeneric (roPoset (S.iters 0).poset) G₀ := (hord 0) ▸ hG₀
    obtain ⟨hG, -, hExt⟩ := roPreFilter_generic hH₀
    have hEq1 : (M.extend (T.order 0) hG₀).carrier =
        (M.extend (roPoset (S.iters 0).poset) hH₀).carrier := by
      have aux : ∀ {P₁ P₂ : ForcingPoset M.carrier} (he : P₁ = P₂)
          (h1 : IsGeneric P₁ G₀) (h2 : IsGeneric P₂ G₀),
          (M.extend P₁ h1).carrier = (M.extend P₂ h2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux (hord 0) hG₀ hH₀
    have hEq : (M.extend (T.order 0) hG₀).carrier =
        (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier :=
      hEq1.trans (hExt.symm.trans (genericExtension_normFilter_eq hG).symm)
    have hX_n := subset_genericExtension _ (normFilter_generic hG).one_mem (s.ground_sub c.mem_X)
    have hk_n : Positive (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
        c.X (zfNat k)
        (tuples (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
          c.X (zfNat k)) := by
      have auxP : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → Positive W₁ c.X (zfNat k) (tuples W₁ c.X (zfNat k)) →
          Positive W₂ c.X (zfNat k) (tuples W₂ c.X (zfNat k)) := by
        rintro _ _ _ _ rfl h; exact h
      exact auxP hEq hk
    have auxC : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        (he : W₁ = W₂) (hX₁ : c.X ∈ W₁) (hX₂ : c.X ∈ W₂)
        (ht₁ : Tall W₁ Ω
          (apply (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) (U 0)) Ω))
        (ht₂ : Tall W₂ Ω (val G₀ π_ro))
        (hk₁ : Positive W₁ c.X (zfNat k) (tuples W₁ c.X (zfNat k)))
        (hk₂ : Positive W₂ c.X (zfNat k) (tuples W₂ c.X (zfNat k))),
        (∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
          apply (apply (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀))
            (U 0)) Ω) (ZFSet.pair β α) = apply (val G₀ π_ro) (ZFSet.pair β α)) →
        HasCCC W₁ (b3ProdPoset ht₁.poset
          (positiveOrder hX₁ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk₁)) →
        HasCCC W₂ (b3ProdPoset ht₂.poset
          (positiveOrder hX₂ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk₂)) := by
      intro W₁ W₂ _ _ he hX₁ hX₂ ht₁ ht₂ hk₁ hk₂ happ h
      subst he
      have hpe : ht₁.poset = ht₂.poset := order_congr_app _ _ happ
      exact hasCCC_of_poset_eq (by rw [hpe]) h
    exact auxC hEq.symm hX_n (subset_genericExtension _ hG₀.one_mem T.X_mem)
      ((H 0).tree.system (normFilter_generic hG)) ht hk_n hk
      (fun β hβ α hα hαβ ↦ by
        have h := hπ_app_eq (n := 0) hG β hβ α hα hαβ
        rw [hproj0_eq_ro hG₀] at h; exact h.symm)
      (hcase1 _ hG k hk_n)
  -- 2. Invoke `readTableTower_case1_tree_step` and align `order n = Q n`.
  let T_tree := readTableTower_case1_tree_step T π_ro hπn_T hunc hlev_T hcase1_T htall_T
  let hπ_ro_n : ∀ n, HasProjection (T.order 0) (roPoset (S.iters n).poset) (T.forget 0 n) :=
    fun n ↦ hasProj_cast_eq rfl (hord n) rfl (proj0_cast T.toStrongThetaTower n)
  let Q : ℕ → ForcingPoset M.carrier := fun n ↦
    treeProdPoset (roPoset (S.iters n).poset) (T.order 0) (T.forget 0 n) π_ro
      (hπ_ro_n n) hπn_T hlev_T
  have hQ_eq : ∀ n, T_tree.order n = Q n := fun n ↦ by
    have h := hord n
    have aux_q : ∀ {P₁ P₂ : ForcingPoset M.carrier} (hP : P₁ = P₂)
        (hp₁ : HasProjection (T.order 0) P₁ (T.forget 0 n))
        (hp₂ : HasProjection (T.order 0) P₂ (T.forget 0 n)),
        treeProdPoset P₁ (T.order 0) (T.forget 0 n) π_ro hp₁ hπn_T hlev_T =
        treeProdPoset P₂ (T.order 0) (T.forget 0 n) π_ro hp₂ hπn_T hlev_T := by
      rintro _ _ rfl _ _; rfl
    exact aux_q h (proj0_cast T.toStrongThetaTower n) (hπ_ro_n n)
  have hcomp_T : ∀ n k q, q ∈ (roPoset (S.iters (n + k)).poset).P →
      apply (T.forget 0 n) (apply (roProjGraph (S.emb n k)) q) = apply (T.forget 0 (n + k)) q :=
    fun n k q hq ↦ by
      rw [hfor 0 n, hfor 0 (n + k)]
      have h0 : ∀ {a b : ℕ} (hab : a = b) (q' : ZFSet.{u})
          (hq' : q' ∈ (roPoset (S.iters (b + k)).poset).P),
          apply (roProjGraph (S.emb 0 (a + k))) q' =
            apply (roProjGraph (S.emb 0 a)) (apply (roProjGraph (S.emb a k)) q') →
          apply (roProjGraph (S.emb 0 (b + k))) q' =
            apply (roProjGraph (S.emb 0 b)) (apply (roProjGraph (S.emb b k)) q') := by
        rintro _ _ rfl _ _ h; exact h
      have h1 := S.apply_roProj_comp 0 n k (by simpa [Nat.zero_add] using hq)
      have h2 : apply (roProjGraph (S.emb 0 (n + k))) q =
          apply (roProjGraph (S.emb 0 n)) (apply (roProjGraph (S.emb (0 + n) k)) q) := by
        simpa [Nat.zero_add] using h1
      have h3 : ∀ (m : ℕ), 0 + m = m →
          apply (roProjGraph (S.emb (0 + m) k)) q = apply (roProjGraph (S.emb m k)) q := by
        intro m hm
        have aux : ∀ {a b : ℕ} (he : a = b) (q' : ZFSet.{u}),
            apply (roProjGraph (S.emb a k)) q' = apply (roProjGraph (S.emb b k)) q' := by
          rintro _ _ rfl _; rfl
        exact aux hm q
      rw [h3 n (Nat.zero_add n)] at h2
      exact h2.symm
  have hcomm_T : ∀ n k p, p ∈ (roPoset (S.iters n).poset).P →
      apply (T.forget 0 (n + k)) (apply (roCompleteEmbed (S.emb n k)).fn p) =
        apply (T.forget 0 n) p :=
    fun n k p hp ↦ by
      rw [← hcomp_T n k _ ((roCompleteEmbed (S.emb n k)).apply_mem_P hp),
        roProjGraph_apply_roCompleteEmbed (S.emb n k) hp]
  let embQ : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)) := fun n k ↦
    treeProd_emb (hasProjection_roProj (S.emb n k)) (hπ_ro_n n) (hπ_ro_n (n + k))
      (roCompleteEmbed (S.emb n k))
      (fun A B hA hB ↦ roProjGraph_compat (S.emb n k) hA hB)
      (hcomp_T n k) (hcomm_T n k) hπn_T hlev_T
  have hπ_all := fun n ↦ exists_tree_pi_name (H n).tree
  -- 3. Define `f n : (S'.iters n).poset.P → (roPoset (Q n)).P`.
  let f : ℕ → ZFSet.{u} := fun n ↦
    ZFSet.pairSep (fun p R ↦ R = roClose (Q n) (rawTreeMap S U X Q n p))
      (S'.iters n).poset.P (roPoset (Q n)).P
  have hfc_app : ∀ n, DefinablePred M.carrier fun ρ ↦
      ForcesConeSub (S.iters n).poset (U n) (X n) (ρ 0) (ρ 1) (ρ 2) (apply (ρ 3) δ) := fun n ↦ by
    have hfc : DefinablePred M.carrier fun ρ ↦
        ForcesConeSub (S.iters n).poset (U n) (X n) (ρ 1) (ρ 2) (ρ 3) (ρ 0) :=
      (definable_forcesConeSub (S.iters n).poset (H n).tree.mem (H n).mem).reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)
    have _ : δ ∈ M.carrier := hδM
    have hd : DefinablePred M.carrier fun ρ ↦
        ∃ e ∈ M.carrier, e = apply (ρ 3) δ ∧
          ForcesConeSub (S.iters n).poset (U n) (X n) (ρ 0) (ρ 1) (ρ 2) e := by
      zfdef [hfc, def_app]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, apply_mem (hρ 3) hδM, rfl, h⟩⟩
  have hfc_raw : ∀ n, DefinablePred M.carrier fun ρ ↦
      ForcesConeSub (S.iters n).poset (U n) (X n) (ρ 0)
        ((fun k ↦ ρ (k + 1)) (0 + 1)) ((fun k ↦ ρ (k + 1)) 0)
        (apply ((fun k ↦ ρ (k + 1)) (0 + 1 + 1)) δ) := fun n ↦
    (hfc_app n).reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 3)
  have hsub_rc : ∀ n, DefinablePred M.carrier fun ρ ↦
      ρ 2 ⊆ roCone (S.iters n).poset (ZFSet.pair (ρ 1) (restrict (ρ 0) δ)) := fun n ↦ by
    have hrc := def_roCone_eq_ts (S.iters n).poset
    have hres_d := def_restrict_eq_ts hδM
    have hd : DefinablePred M.carrier fun ρ ↦
        ∃ r ∈ M.carrier, ∃ p ∈ M.carrier, ∃ C ∈ M.carrier,
          r = restrict (ρ 0) δ ∧ p = ZFSet.pair (ρ 1) r ∧
          C = roCone (S.iters n).poset p ∧ ρ 2 ⊆ C := by
      zfdef [hrc, hres_d]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, _, _, _, _, hr, hp, hC, hs⟩ ↦ by subst hr; subst hp; subst hC; exact hs,
       fun hs ↦ ⟨_, restrict_mem (hρ 0) hδM, _, pair_mem (hρ 1) (restrict_mem (hρ 0) hδM),
         _, roClose_mem (singleton_mem (pair_mem (hρ 1) (restrict_mem (hρ 0) hδM))),
         rfl, rfl, rfl, hs⟩⟩
  have hsub_rc_raw : ∀ n, DefinablePred M.carrier fun ρ ↦
      ρ 3 ⊆ roCone (S.iters n).poset (ZFSet.pair (ρ 1) (restrict (ρ 0) δ)) := fun n ↦
    (hsub_rc n).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)
  have hraw_mem : ∀ n, ∀ p ∈ (S'.iters n).poset.P,
      rawTreeMap S U X Q n p ∈ M.carrier := fun n p hp ↦ by
    have _ := (roPoset (S.iters n).poset).P_mem
    have _ := treeDom_mem hΩm
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem (S'.iters n).mem
    have hfc := hfc_raw n
    have hsr := hsub_rc_raw n
    have _ : p ∈ M.carrier := TransitiveModel.trans (S'.iters n).poset.P_mem hp
    unfold rawTreeMap
    exact sep_mem_of_definable (by zfdef [hfc, hsr]) (Q n).P_mem
  have hraw_ne : ∀ n, ∀ p ∈ (S'.iters n).poset.P,
      ∃ bs ∈ (Q n).P, bs ∈ rawTreeMap S U X Q n p := fun n p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have hru : restrict u δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hqP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, hru⟩
    by_cases hδu : δ ∈ dom u
    · obtain ⟨πn, _, hπn_n, hπn_lev, hπn_app⟩ := hπ_all n
      obtain ⟨G, hG, hqG⟩ := exists_generic M (S.iters n).poset hqP
      have hGn := normFilter_generic hG
      have he_in : apply u δ ∈ entries M.carrier true :=
        (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      obtain ⟨η, hη, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp he_in
      have hreg := ((H n).valid hGn hη hξ).1
      have hΩ_g : Ω ∈ (M.extend (normPoset (S.iters n).poset) hGn).carrier :=
        subset_genericExtension _ hGn.one_mem hΩm
      obtain ⟨_, _, α, hα, ⟨k, hk, hαk⟩, hfrom⟩ := (mem_regions hΩ_g).mp (he_eq ▸ hreg)
      have hsub_c : cone Ω (apply (val (normFilter (S.iters n).poset G) (U n)) Ω) α k ⊆
          val (normFilter (S.iters n).poset G) (apply (X n) (apply u δ)) :=
        fun z hz ↦ by
          obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          obtain ⟨-, -, hαβ, hd⟩ := mem_cone.mp hz
          exact (hfrom β hβ l hl).mpr ⟨hαβ, hd ▸ hαk⟩
      obtain ⟨r, hrG, hrq, hfc⟩ :=
        exists_forcesConeSub_of_sub (H n) hπn_n hπn_lev hπn_app hG hqG hα hk he_in hsub_c
      have hrP := hG.subset hrG
      have hB := roCone_mem_ro hrP
      have ht := ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩)
      have hQ : ZFSet.pair (roCone (S.iters n).poset r) (ZFSet.pair α k) ∈ (Q n).P :=
        ZFSet.pair_mem_prod.mpr ⟨hB, ht⟩
      refine ⟨ZFSet.pair (roCone (S.iters n).poset r) (ZFSet.pair α k), hQ,
        (mem_rawTreeMap ha hu hB ht hQ).mpr
          ⟨roCone_sub_of_le_rc hrP hqP hrq, fun _ ↦ ⟨α, hα, k, hk, rfl, fun q hq ↦ ?_⟩⟩⟩
      have hqP' := (mem_roCarrier.mp hB).2.1 hq
      refine (forcesConeSub_iff (H n) hqP' hα hk he_in).mpr fun G' hG' hqG' ↦ ?_
      exact (forcesConeSub_iff (H n) hrP hα hk he_in).mp hfc G' hG'
        (mem_generic_of_mem_roCone hG' hrP hqG' hq)
    · have hB := roCone_mem_ro hqP
      have ht : (∅ : ZFSet.{u}) ∈ treeDom Ω := ZFSet.mem_insert ∅ _
      have hQ : ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair a (restrict u δ))) ∅ ∈ (Q n).P :=
        ZFSet.pair_mem_prod.mpr ⟨hB, ht⟩
      exact ⟨ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair a (restrict u δ))) ∅, hQ,
        (mem_rawTreeMap ha hu hB ht hQ).mpr ⟨fun _ h ↦ h, fun h ↦ (hδu h).elim⟩⟩
  have hf_m : ∀ n, f n ∈ M.carrier := fun n ↦ by
    have hdef : Definable2 M.carrier fun p R ↦
        R = roClose (Q n) (rawTreeMap S U X Q n p) := by
      have _ := (roPoset (S.iters n).poset).P_mem
      have _ := treeDom_mem hΩm
      have _ := (extraZeroLift s c n).P_mem
      have _ := s.base.pool_mem (S'.iters n).mem
      have hfc := hfc_raw n
      have hsr := hsub_rc_raw n
      have hleQ := CapturePatterns.le_def (Q n)
      have hcpQ := compat_def (Q n)
      have _ := (Q n).P_mem
      have hmem_raw : Definable2 M.carrier fun p bs ↦ bs ∈ rawTreeMap S U X Q n p := by
        have hd_raw : Definable2 M.carrier fun p bs ↦
            bs ∈ (Q n).P ∧ ∃ B ∈ (roPoset (S.iters n).poset).P, ∃ t ∈ treeDom Ω,
              bs = ZFSet.pair B t ∧
              ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
                p = ZFSet.pair a u ∧
                B ⊆ roCone (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∧
                (δ ∈ dom u → ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u},
                  t = ZFSet.pair α k ∧
                  ∀ q ∈ B, ForcesConeSub (S.iters n).poset (U n) (X n) q α k (apply u δ)) := by
          zfdef [hfc, hsr]
        exact hd_raw.of_iff fun ρ _ ↦ by
          change _ ↔ ρ 1 ∈ rawTreeMap S U X Q n (ρ 0)
          unfold rawTreeMap; rw [ZFSet.mem_sep]
      have hd : Definable2 M.carrier fun p R ↦
          ∀ x ∈ M.carrier, x ∈ R ↔ x ∈ (Q n).P ∧
            ∀ x' ∈ (Q n).P, (Q n).Le x' x →
              ∃ y ∈ (Q n).P, y ∈ rawTreeMap S U X Q n p ∧ (Q n).Compat x' y := by
        zfdef [hleQ, hcpQ, hmem_raw]
      exact hd.of_iff fun ρ hρ ↦ by
        have hrm : rawTreeMap S U X Q n (ρ 0) ∈ M.carrier := by
          have _ := hρ 0
          unfold rawTreeMap
          exact sep_mem_of_definable (by zfdef [hfc, hsr]) (Q n).P_mem
        have hcm : roClose (Q n) (rawTreeMap S U X Q n (ρ 0)) ∈ M.carrier := roClose_mem hrm
        constructor
        · intro hall; refine ZFSet.ext fun x ↦ ?_
          by_cases hx : x ∈ M.carrier
          · rw [hall x hx, mem_roClose]
            exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
              ⟨fun ⟨y, _, hy, hc⟩ ↦ ⟨y, hy, hc⟩,
                fun ⟨y, hy, hc⟩ ↦ ⟨y, ZFSet.sep_subset hy, hy, hc⟩⟩
          · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hx (TransitiveModel.trans hcm h)).elim⟩
        · intro he x _; rw [he, mem_roClose]
          exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
            ⟨fun ⟨y, hy, hc⟩ ↦ ⟨y, ZFSet.sep_subset hy, hy, hc⟩,
              fun ⟨y, _, hy, hc⟩ ↦ ⟨y, hy, hc⟩⟩
    exact pairSep_mem hdef (S'.iters n).poset.P_mem (roPoset (Q n)).P_mem
  have hf_f : ∀ n, ZFSet.IsFunc (S'.iters n).poset.P (roPoset (Q n)).P (f n) := fun n ↦
    ⟨Filling.pairSep_subset, fun p hp ↦
      ⟨roClose (Q n) (rawTreeMap S U X Q n p),
        Filling.pair_mem_pairSep.mpr ⟨hp, roClose_mem_ro (hraw_mem n p hp) (hraw_ne n p hp), rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hf_app : ∀ n, ∀ {p}, p ∈ (S'.iters n).poset.P →
      apply (f n) p = roClose (Q n) (rawTreeMap S U X Q n p) := fun n {p} hp ↦
    apply_eq_of_mem (isFunction_of_isFunc (hf_f n))
      (Filling.pair_mem_pairSep.mpr ⟨hp, roClose_mem_ro (hraw_mem n p hp) (hraw_ne n p hp), rfl⟩)
  -- `hmono`
  have hmono : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (S'.iters n).poset.Le p p' →
      (roPoset (Q n)).Le (apply (f n) p) (apply (f n) p') := fun n p hp p' hp' hle ↦ by
    rw [hf_app n hp, hf_app n hp']
    refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem n p hp) (hraw_ne n p hp),
      roClose_mem_ro (hraw_mem n p' hp') (hraw_ne n p' hp'), fun x hx ↦ ?_⟩
    obtain ⟨hxQ, hden⟩ := mem_roClose.mp hx
    refine mem_roClose.mpr ⟨hxQ, fun x' hx' hx'x ↦ ?_⟩
    obtain ⟨y, hy, hc⟩ := hden x' hx' hx'x
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
    obtain ⟨B, hB, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hy)
    have hru : restrict u δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hru' : restrict u' δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp hu').cut (S.iters n).mem)
    have hle1 := (S'.iters n).le_iff.mp hle
    have hle_res : (S.iters n).poset.Le (ZFSet.pair a (restrict u δ))
        (ZFSet.pair a' (restrict u' δ)) := by
      refine (S.iters n).le_iff.mpr ⟨ha, hru, ha', hru', hle1.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · obtain ⟨v, hv⟩ := mem_dom.mp hl
        obtain ⟨hvu, j, hj, _, he⟩ := mem_restrict.mp hv
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        obtain ⟨v', hv'⟩ := mem_dom.mp (hle1.2.2.2.2.2.1 (mem_dom.mpr ⟨v, hvu⟩))
        exact mem_dom.mpr ⟨v', pair_mem_restrict.mpr ⟨hv', hld⟩⟩
      · obtain ⟨v, hv⟩ := mem_dom.mp hl
        obtain ⟨hvu, j, hj, _, he⟩ := mem_restrict.mp hv
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hpt := hle1.2.2.2.2.2.2 l (mem_dom.mpr ⟨v, hvu⟩)
        have hrl : restrict (restrict u δ) l = restrict u l := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
              obtain ⟨hz1, m, hm, w, he'⟩ := mem_restrict.mp hz
              exact mem_restrict.mpr ⟨(mem_restrict.mp hz1).1, m, hm, w, he'⟩,
            fun hz ↦ by
              obtain ⟨hz1, m, hm, w, he'⟩ := mem_restrict.mp hz
              exact mem_restrict.mpr ⟨mem_restrict.mpr ⟨hz1, m,
                hδord.isTransitive l hld hm, w, he'⟩, m, hm, w, he'⟩⟩
        have hau : apply (restrict u δ) l = apply u l :=
          apply_eq_of_mem (mem_pool.mp hru).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn
              (hle1.2.2.2.2.2.1 (mem_dom.mpr ⟨v, hvu⟩)), hld⟩)
        have hau' : apply (restrict u' δ) l = apply u' l :=
          apply_eq_of_mem (mem_pool.mp hru').fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu').fn
              (mem_dom.mpr ⟨v, hvu⟩), hld⟩)
        unfold PairTest; rw [← hlt_eq n l hld, hrl, hau, hau']
        exact hpt
    obtain ⟨hBsub, hδc⟩ := (mem_rawTreeMap ha hu hB ht (ZFSet.sep_subset hy)).mp hy
    refine ⟨ZFSet.pair B t, (mem_rawTreeMap ha' hu' hB ht (ZFSet.sep_subset hy)).mpr
      ⟨hBsub.trans (roCone_sub_of_le_rc (ZFSet.pair_mem_prod.mpr ⟨ha, hru⟩)
          (ZFSet.pair_mem_prod.mpr ⟨ha', hru'⟩) hle_res), fun hδu' ↦ ?_⟩, hc⟩
    have hδu := hle1.2.2.2.2.2.1 hδu'
    obtain ⟨α, hα, k, hk, rfl, hfc⟩ := hδc hδu
    have he_u : apply u δ ∈ entries M.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have he_u' : apply u' δ ∈ entries M.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub (pair_apply_mem (mem_pool.mp hu').fn hδu'))).2
    have hpt := hle1.2.2.2.2.2.2 δ hδu'
    refine ⟨α, hα, k, hk, rfl, fun q hq ↦ ?_⟩
    have hqP := (mem_roCarrier.mp hB).2.1 hq
    refine (forcesConeSub_iff (H n) hqP hα hk he_u').mpr fun G hG hqG ↦ ?_
    have hmem_au := mem_generic_of_roSub hG (ZFSet.pair_mem_prod.mpr ⟨ha, hru⟩) hBsub hqG hq
    have h1 := (forcesConeSub_iff (H n) hqP hα hk he_u).mp (hfc q hq) G hG hqG
    exact h1.trans (tree_sub_of_pt H htest_iff hG ha hru he_u he_u' hmem_au hpt)
  -- `hcompat`
  -- Helper: `S'.kinds` agrees with `S.kinds` on `l ∈ δ`, so `remapCondAt` agrees on `restrict u δ`.
  have hkinds'_lt : ∀ l ∈ δ, apply S'.kinds l = apply S.kinds l := fun l hl ↦ by
    have hfn' : IsFunction S'.kinds := by
      rw [hkinds']
      refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨_, _, h⟩)
          (fun h ↦ hkind_fn.1 z (mem_restrict.mp h).1),
        fun a b₁ b₂ h1 h2 ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
      · obtain ⟨_, j, hj, _, he⟩ := mem_restrict.mp h2
        have h1eq : δ = j := (ZFSet.pair_inj.mp h1).1.symm.trans (ZFSet.pair_inj.mp he).1
        exact (ZFSet.mem_irrefl δ (h1eq ▸ hj)).elim
      · obtain ⟨_, j, hj, _, he⟩ := mem_restrict.mp h1
        have h1eq : δ = j := (ZFSet.pair_inj.mp h2).1.symm.trans (ZFSet.pair_inj.mp he).1
        exact (ZFSet.mem_irrefl δ (h1eq ▸ hj)).elim
      · exact hkind_fn.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1
    exact apply_eq_of_mem hfn' (by
      rw [hkinds']
      exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr
        ⟨pair_apply_mem hkind_fn (hkind_dom hl), hl⟩))
  have hrc_res : ∀ (m : ℕ) {u : ZFSet.{u}}, u ∈ s.base.pool (insert δ δ) →
      remapCondAt P_tag S.kinds m (restrict u δ) =
        restrict (remapCondAt P_tag S'.kinds m u) δ := fun m {u} hu ↦ by
    have huf := (mem_pool.mp hu).fn
    have hruf : IsFunction (restrict u δ) :=
      ⟨fun z hz ↦ huf.1 z (mem_restrict.mp hz).1,
       fun a b₁ b₂ h1 h2 ↦ huf.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    rw [restrict_remapCondAt P_tag S'.kinds m huf]
    refine (remapCondAt_congr P_tag m hruf fun l hl ↦ ?_).symm
    obtain ⟨v, hv⟩ := mem_dom.mp hl
    obtain ⟨_, j, hj, _, he⟩ := mem_restrict.mp hv
    exact hkinds'_lt l ((ZFSet.pair_inj.mp he).1 ▸ hj)
  -- Helper: `PairTest` reflexivity on `S'.books m` at `δ`.
  have hpt_refl : ∀ m {a u e : ZFSet.{u}}, a ∈ (extraZeroLift s c m).P → u ∈ s.base.pool δ →
      e ∈ entries M.carrier true → PairTest (S'.books m) δ a u e e :=
    fun m a u e ha hu he ↦ (htest_iff m a ha u hu e he e he).mpr
      (((H m).row_iff (mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩)
        he he).mpr fun _ _ _ _ h ↦ h)
  -- Helper: restricting `(S'.iters m).poset.Le` to `< δ` gives `(S.iters m).poset.Le`.
  have hle_res_of_le' : ∀ m {c₀ v₀ a u : ZFSet.{u}},
      (S'.iters m).poset.Le (ZFSet.pair c₀ v₀) (ZFSet.pair a u) →
      (S.iters m).poset.Le (ZFSet.pair c₀ (restrict v₀ δ)) (ZFSet.pair a (restrict u δ)) := by
    intro m c₀ v₀ a u hle
    have h1 := (S'.iters m).le_iff.mp hle
    have hrv := mem_pool.mpr ((mem_pool.mp h1.2.1).cut (S.iters m).mem)
    have hru := mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).cut (S.iters m).mem)
    refine (S.iters m).le_iff.mpr ⟨h1.1, hrv, h1.2.2.1, hru, h1.2.2.2.2.1,
      fun l hl ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, _, he⟩ := mem_restrict.mp hy
        obtain ⟨y', hy'⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyu⟩))
        exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', (ZFSet.pair_inj.mp he).1 ▸ hj⟩⟩,
      fun l hl ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, _, he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hpt := h1.2.2.2.2.2.2 l (mem_dom.mpr ⟨y, hyu⟩)
        have hrl : restrict (restrict v₀ δ) l = restrict v₀ l := ZFSet.ext fun z ↦
          ⟨fun hz ↦ mem_restrict.mpr ⟨(mem_restrict.mp (mem_restrict.mp hz).1).1,
              (mem_restrict.mp hz).2⟩,
            fun hz ↦ by
              obtain ⟨hz1, j', hj', w', he'⟩ := mem_restrict.mp hz
              exact mem_restrict.mpr ⟨mem_restrict.mpr ⟨hz1, j',
                hδord.isTransitive l hld hj', w', he'⟩, j', hj', w', he'⟩⟩
        have hva : apply (restrict v₀ δ) l = apply v₀ l :=
          apply_eq_of_mem (mem_pool.mp hrv).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.1).fn
              (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyu⟩)), hld⟩)
        have hua : apply (restrict u δ) l = apply u l :=
          apply_eq_of_mem (mem_pool.mp hru).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn
              (mem_dom.mpr ⟨y, hyu⟩), hld⟩)
        unfold PairTest; rw [← hlt_eq m l hld, hrl, hva, hua]; exact hpt⟩
  -- Helper: `(S.iters m).poset.Le (b₀, v₀) (a', restrict u' δ)` lifts when `δ ∉ dom u'`.
  have hlift_no_delta : ∀ m {b₀ v₀ a' u' : ZFSet.{u}},
      b₀ ∈ (extraZeroLift s c m).P → v₀ ∈ s.base.pool δ →
      a' ∈ (extraZeroLift s c m).P → u' ∈ s.base.pool (insert δ δ) → δ ∉ dom u' →
      (S.iters m).poset.Le (ZFSet.pair b₀ v₀) (ZFSet.pair a' (restrict u' δ)) →
      (S'.iters m).poset.Le (ZFSet.pair b₀ v₀) (ZFSet.pair a' u') := by
    intro m b₀ v₀ a' u' hb₀ hv₀ ha' hu' hnu' hle0
    have h0 := (S.iters m).le_iff.mp hle0
    have hru' : restrict u' δ = u' := ZFSet.ext fun z ↦
      ⟨fun hz' ↦ (mem_restrict.mp hz').1, fun hz' ↦ by
        obtain ⟨l, w', rfl⟩ := (mem_pool.mp hu').fn.1 z hz'
        rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu').bound (mem_dom.mpr ⟨w', hz'⟩)) with
          rfl | hlt
        · exact (hnu' (mem_dom.mpr ⟨w', hz'⟩)).elim
        · exact mem_restrict.mpr ⟨hz', l, hlt, w', rfl⟩⟩
    refine (S'.iters m).le_iff.mpr ⟨hb₀,
      mem_pool.mpr ((mem_pool.mp hv₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)),
      ha', hu', h0.2.2.2.2.1, fun l hl ↦ h0.2.2.2.2.2.1 (by rwa [hru']), fun l hl ↦ ?_⟩
    have hld : l ∈ δ := by
      rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu').bound hl) with rfl | hlt
      · exact (hnu' hl).elim
      · exact hlt
    have hpt0 := h0.2.2.2.2.2.2 l (by rwa [hru'])
    simpa only [PairTest, hlt_eq m l hld, hru'] using hpt0
  -- Helper: evaluate `S'.emb n k` and `S.emb n k` simultaneously on `p = (a₁, u₁)`.
  have hemb_pair_eq : ∀ n k {a₁ u₁ : ZFSet.{u}}, a₁ ∈ (extraZeroLift s c n).P →
      u₁ ∈ s.base.pool (insert δ δ) →
      ∃ b₁ ∈ (extraZeroLift s c (n + k)).P, ∃ v₁ ∈ s.base.pool (insert δ δ),
        apply (S'.emb n k).fn (ZFSet.pair a₁ u₁) = ZFSet.pair b₁ v₁ ∧
        apply (S.emb n k).fn (ZFSet.pair a₁ (restrict u₁ δ)) =
          ZFSet.pair b₁ (restrict v₁ δ) ∧
        (δ ∈ dom v₁ ↔ δ ∈ dom u₁) ∧
        (∀ hδ₁ : δ ∈ dom u₁, apply v₁ δ = apply u₁ δ) := by
    intro n k a₁ u₁ ha₁ hu₁
    have hru₁ := mem_pool.mpr ((mem_pool.mp hu₁).cut (S.iters n).mem)
    cases k with
    | zero =>
      refine ⟨a₁, ha₁, u₁, hu₁,
        S'.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha₁, hu₁⟩),
        S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩), Iff.rfl, fun _ ↦ rfl⟩
    | succ k' =>
      let eP := padRightEmbedLift s c n (k' + 1)
      let v₁ := remapCondAt P_tag S'.kinds (n + 1) u₁
      have hv₁ : v₁ ∈ s.base.pool (insert δ δ) :=
        mem_pool.mpr (valid_remapCondAt P_tag S'.kinds_mem (n + 1) (mem_pool.mp hu₁)
          (S'.iters n).mem)
      refine ⟨apply eP.fn a₁, eP.apply_mem_P ha₁, v₁, hv₁, ?_, ?_, ?_, ?_⟩
      · rw [S'.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr ⟨ha₁, hu₁⟩)]
        exact apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (k' + 1)))
          eP ha₁ hu₁
      · rw [S.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩),
          apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k' + 1)))
            eP ha₁ hru₁,
          hrc_res (n + 1) hu₁]
      · rw [dom_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu₁).fn]
      · intro hδ₁
        rw [apply_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu₁).fn hδ₁, htree_fix]
  -- Helper: `val_eq` and `U_eq` unified across `k = 0` and `k = k' + 1`.
  have hval_all : ∀ n k {G : Set ZFSet.{u}} (_hG : IsGeneric (S.iters (n + k)).poset G)
      {e : ZFSet.{u}} (_he : e ∈ entries M.carrier true),
      val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e) =
      val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e) := by
    intro n k G hG e he
    cases k with
    | zero =>
      have hp0 : (S.emb n 0).preimage G = G := by
        ext p'; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        exact ⟨fun ⟨hp', hm'⟩ ↦ by rwa [S.apply_emb_zero n hp'] at hm',
          fun hp' ↦ ⟨hG.subset hp', by rwa [S.apply_emb_zero n (hG.subset hp')]⟩⟩
      exact by
        change val (normFilter (S.iters n).poset G) (apply (X n) e) = _
        rw [hp0]
    | succ k' => exact hval n k' G hG e he
  have hU_all : ∀ n k {G : Set ZFSet.{u}} (_hG : IsGeneric (S.iters (n + k)).poset G),
      val (normFilter (S.iters (n + k)).poset G) (U (n + k)) =
      val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (U n) := by
    intro n k G hG
    cases k with
    | zero =>
      have hp0 : (S.emb n 0).preimage G = G := by
        ext p'; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        exact ⟨fun ⟨hp', hm'⟩ ↦ by rwa [S.apply_emb_zero n hp'] at hm',
          fun hp' ↦ ⟨hG.subset hp', by rwa [S.apply_emb_zero n (hG.subset hp')]⟩⟩
      change val (normFilter (S.iters n).poset G) (U n) = _
      rw [hp0]
    | succ k' => exact horder_eq n k' G hG
  -- `hcompat`
  have hcompat : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
      (∃ x ∈ apply (f n) p, ∃ y ∈ apply (f (n + k)) q,
        (Q (n + k)).Compat (apply (embQ n k).fn x) y) ↔
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q := by
    intro n k p hp q hq
    rw [hf_app n hp, hf_app (n + k) hq]
    obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a₂, ha₂, u₂, hu₂, rfl⟩ := ZFSet.mem_prod.mp hq
    have hru₁ := mem_pool.mpr ((mem_pool.mp hu₁).cut (S.iters n).mem)
    have hru₂ := mem_pool.mpr ((mem_pool.mp hu₂).cut (S.iters (n + k)).mem)
    obtain ⟨b₁, hb₁, v₁, hv₁, hemb_p, hemb_res, hdom_v₁, happ_v₁⟩ := hemb_pair_eq n k ha₁ hu₁
    constructor
    · rintro ⟨x, hx, y, hy, z, hz, hzx, hzy⟩
      obtain ⟨hxQ, hden_x⟩ := mem_roClose.mp hx
      obtain ⟨_, hden_y⟩ := mem_roClose.mp hy
      obtain ⟨z_red, hz_red, hred⟩ := (embQ n k).reduction z hz
      have hzx_comp : (Q n).Compat z_red x := by
        by_contra hnc
        obtain ⟨v, hv, hv1, hv2⟩ := hred z_red hz_red ((Q n).le_refl z_red hz_red)
        exact (embQ n k).incompat z_red hz_red x hxQ hnc ⟨v, hv, hv1, hv2.trans hzx⟩
      obtain ⟨x', hx', hx'r, hx'x⟩ := hzx_comp
      obtain ⟨x₀, hx₀, w₁, hw₁, hw₁x', hw₁x₀⟩ := hden_x x' hx' hx'x
      obtain ⟨v₁_c, hv₁_c, hv₁w, hv₁z⟩ := hred w₁ hw₁ (hw₁x'.trans hx'r)
      obtain ⟨y₀, hy₀, v₂, hv₂, hv₂v₁, hv₂y₀⟩ := hden_y v₁_c hv₁_c (hv₁z.trans hzy)
      have hv₂x₀ : (Q (n + k)).Le v₂ (apply (embQ n k).fn x₀) :=
        hv₂v₁.trans (hv₁w.trans ((embQ n k).mono w₁ hw₁ x₀ (ZFSet.sep_subset hx₀) hw₁x₀))
      obtain ⟨B₁, hB₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx₀)
      obtain ⟨B₂, hB₂, s₂, hs₂, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hy₀)
      obtain ⟨C, hC, t, ht, rfl⟩ := ZFSet.mem_prod.mp hv₂
      rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB₁ hs₁] at hv₂x₀
      obtain ⟨-, -, -, -, hCB₁, hts₁⟩ := treeProd_le_iff.mp hv₂x₀
      obtain ⟨-, -, -, -, hCB₂, hts₂⟩ := treeProd_le_iff.mp hv₂y₀
      obtain ⟨hB₁sub, hδ₁⟩ := (mem_rawTreeMap ha₁ hu₁ hB₁ hs₁ (ZFSet.sep_subset hx₀)).mp hx₀
      obtain ⟨hB₂sub, hδ₂⟩ := (mem_rawTreeMap ha₂ hu₂ hB₂ hs₂ (ZFSet.sep_subset hy₀)).mp hy₀
      obtain ⟨w, hwC⟩ := ro_nonempty hC
      have hwP := (mem_roCarrier.mp hC).2.1 hwC
      obtain ⟨G, hG, hwG⟩ := exists_generic M (S.iters (n + k)).poset hwP
      have hG_pre : IsGeneric (S.iters n).poset ((S.emb n k).preimage G) :=
        (S.emb n k).preimage_isGeneric hG
      obtain ⟨q₁, hq₁B₁, hq₁G⟩ := exists_mem_of_roEmbed_mem (S.emb n k) hB₁ hC
        (roPoset_le.mp hCB₁).2.2 hG hwG hwC
      have hq₂B₂ : w ∈ B₂ := (roPoset_le.mp hCB₂).2.2 hwC
      have hemb_in : apply (S.emb n k).fn (ZFSet.pair a₁ (restrict u₁ δ)) ∈ G :=
        (mem_generic_of_roSub hG_pre (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩)
          hB₁sub hq₁G hq₁B₁).2
      have h2_in : ZFSet.pair a₂ (restrict u₂ δ) ∈ G :=
        mem_generic_of_roSub hG (ZFSet.pair_mem_prod.mpr ⟨ha₂, hru₂⟩) hB₂sub hwG hq₂B₂
      obtain ⟨w_a, hwaG, hwa_e, hwa_2⟩ := hG.directed hemb_in h2_in
      obtain ⟨w_b, hwbG, hwb_w, hwb_wa⟩ := hG.directed hwG hwaG
      obtain ⟨w_c, hwcG, hwc_wb, hwc_q₁⟩ := hG.directed hwbG hq₁G.2
      obtain ⟨b₀, hb₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hwcG)
      have hwcP := hG.subset hwcG
      have hwc_w : (S.iters (n + k)).poset.Le (ZFSet.pair b₀ v₀) w := hwc_wb.trans hwb_w
      have hle_e_res : (S.iters (n + k)).poset.Le (ZFSet.pair b₀ v₀)
          (ZFSet.pair b₁ (restrict v₁ δ)) :=
        hemb_res ▸ (hwc_wb.trans (hwb_wa.trans hwa_e))
      have hle_2_res : (S.iters (n + k)).poset.Le (ZFSet.pair b₀ v₀)
          (ZFSet.pair a₂ (restrict u₂ δ)) := hwc_wb.trans (hwb_wa.trans hwa_2)
      by_cases hboth : δ ∈ dom v₁ ∧ δ ∈ dom u₂
      · have hδu₁ : δ ∈ dom u₁ := hdom_v₁.mp hboth.1
        obtain ⟨α₁, hα₁, k₁, hk₁, rfl, hfc₁⟩ := hδ₁ hδu₁
        obtain ⟨α₂, hα₂, k₂, hk₂, rfl, hfc₂⟩ := hδ₂ hboth.2
        have hwcC : ZFSet.pair b₀ v₀ ∈ C := ro_down hC hwC hwc_w
        obtain ⟨α, hα, m, hm, rfl, hsub_both⟩ :=
          cone_of_exists_ext (hπ_ro_n (n + k)) hπn_T hlev_T hs₁ hs₂
            (roCone_mem_ro hwcP) ht
            (treeNodeLe_mono hπn_T (apply_mem_codomain (hπ_ro_n (n + k)).func (roCone_mem_ro hwcP))
              ((hπ_ro_n (n + k)).mono _ (roCone_mem_ro hwcP) C hC
                ((roElem_le_iff_mem hwcP hC).mpr hwcC)) hts₁)
            (treeNodeLe_mono hπn_T (apply_mem_codomain (hπ_ro_n (n + k)).func (roCone_mem_ro hwcP))
              ((hπ_ro_n (n + k)).mono _ (roCone_mem_ro hwcP) C hC
                ((roElem_le_iff_mem hwcP hC).mpr hwcC)) hts₂)
            (.inl (pair_ne_empty α₁ k₁))
        obtain ⟨r', hr'P, hr'wc, e₀, he₀, he₀_eq⟩ := exists_entry_of_cone (H (n + k)) hwcP hα hm
        obtain ⟨c₀, hc₀, y₀_p, hy₀_p, rfl⟩ := ZFSet.mem_prod.mp hr'P
        have he_1m : apply u₁ δ ∈ entries M.carrier true :=
          (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
            (pair_apply_mem (mem_pool.mp hu₁).fn hδu₁))).2
        have he_2m : apply u₂ δ ∈ entries M.carrier true :=
          (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
            (pair_apply_mem (mem_pool.mp hu₂).fn hboth.2))).2
        have hnp_r : normElem (S.iters (n + k)).poset.one (ZFSet.pair c₀ y₀_p) ∈
            (normPoset (S.iters (n + k)).poset).P := mem_normDom.mpr ⟨_, hr'P, rfl⟩
        have hnorm_surj : ∀ {P : ForcingPoset M.carrier} {G₁ : Set ZFSet.{u}},
            IsGeneric (normPoset P) G₁ →
            ∃ Gp : Set ZFSet.{u}, IsGeneric P Gp ∧ normFilter P Gp = G₁ := fun {P G₁} hG₁ ↦ by
          let Gp : Set ZFSet.{u} := { p | p ∈ P.P ∧ normElem P.one p ∈ G₁ }
          have hGp : IsGeneric P Gp :=
            { subset := fun _ hp ↦ hp.1
              one_mem := by
                have h1 : normElem P.one P.one = (normPoset P).one := by
                  simp [normElem, normPoset_one]
                exact ⟨P.one_mem_P, h1 ▸ hG₁.one_mem⟩
              upward := fun {_ _} hp hq hle ↦
                ⟨hq, hG₁.upward hp.2 (mem_normDom.mpr ⟨_, hq, rfl⟩)
                  ((normPoset_le hp.1 hq).mpr hle)⟩
              directed := fun {_ _} hp hq ↦ by
                obtain ⟨z, hz, hzp, hzq⟩ := hG₁.directed hp.2 hq.2
                obtain ⟨r, hr, rfl⟩ := mem_normDom.mp (hG₁.subset hz)
                exact ⟨r, ⟨hr, hz⟩, (normPoset_le hr hp.1).mp hzp,
                  (normPoset_le hr hq.1).mp hzq⟩
              meets_dense := fun D hDm hDd ↦ by
                let Dn := ZFSet.sep (fun z ↦ ∃ p ∈ D, p ∈ P.P ∧ z = normElem P.one p)
                  (normPoset P).P
                have hDnm : Dn ∈ M.carrier := by
                  have hne := def_normElem_eq_rf (M := M) P.one P.one_mem
                  have _ := hDm; have _ := P.P_mem
                  exact sep_mem_of_definable (by zfdef [hne]) (normPoset P).P_mem
                have hDnd : (normPoset P).IsDense Dn := fun z hz ↦ by
                  obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hz
                  obtain ⟨r, hrD, hrp⟩ := hDd p hp
                  exact ⟨normElem P.one r, ZFSet.mem_sep.mpr
                    ⟨mem_normDom.mpr ⟨r, hrp.mem_left, rfl⟩, r, hrD, hrp.mem_left, rfl⟩,
                    (normPoset_le hrp.mem_left hp).mpr hrp⟩
                obtain ⟨z, hzG, hzD⟩ := hG₁.meets_dense Dn hDnm hDnd
                obtain ⟨p, hpD, hpP, rfl⟩ := (ZFSet.mem_sep.mp hzD).2
                exact ⟨p, ⟨hpP, hzG⟩, hpD⟩ }
          exact ⟨Gp, hGp, Set.ext fun z ↦
            ⟨fun ⟨p, hp, hz⟩ ↦ hz ▸ hp.2, fun hz ↦ by
              obtain ⟨p, hp, rfl⟩ := mem_normDom.mp (hG₁.subset hz)
              exact ⟨p, ⟨hp, hz⟩, rfl⟩⟩⟩
        have hpt₁ : PairTest (S'.books (n + k)) δ c₀ y₀_p e₀ (apply v₁ δ) := by
          rw [happ_v₁ hδu₁]
          refine (htest_iff (n + k) c₀ hc₀ y₀_p hy₀_p e₀ he₀ _ he_1m).mpr
            (((H (n + k)).row_iff hnp_r he₀ he_1m).mpr fun G₁_n hG₁_n hm' ↦ ?_)
          obtain ⟨G₁, hG₁, hG₁eq⟩ := hnorm_surj hG₁_n
          rw [← hG₁eq] at hm' ⊢
          obtain ⟨p', hp', he'⟩ := hm'
          have hrG₁ : ZFSet.pair c₀ y₀_p ∈ G₁ := (normElem_inj he') ▸ hp'
          have hwcG₁ := hG₁.upward hrG₁ hwcP hr'wc
          have hwG₁ := hG₁.upward hwcG₁ hwP hwc_w
          have hq₁G₁ : q₁ ∈ (S.emb n k).preimage G₁ :=
            ⟨hq₁G.1, hG₁.upward hwcG₁ ((S.emb n k).apply_mem_P hq₁G.1) hwc_q₁⟩
          have h1 := (forcesConeSub_iff (H n) hq₁G.1 hα₁ hk₁ he_1m).mp (hfc₁ q₁ hq₁B₁)
            _ ((S.emb n k).preimage_isGeneric hG₁) hq₁G₁
          have hsc := (hsub_both (roFilter (S.iters (n + k)).poset G₁)
            (ro_generic_of hG₁).1 ⟨roCone_mem_ro hwcP, _, hwcG₁, mem_roCone_self hwcP⟩).1 α₁ k₁ rfl
          rw [hord 0, hfor 0 (n + k), hcone_eq hG₁ α hα m, hcone_eq hG₁ α₁ hα₁ k₁] at hsc
          rw [he₀_eq G₁ hG₁ hrG₁, hval_all n k hG₁ he_1m]
          exact hsc.trans (by rw [hU_all n k hG₁]; exact h1)
        have hpt₂ : PairTest (S'.books (n + k)) δ c₀ y₀_p e₀ (apply u₂ δ) := by
          refine (htest_iff (n + k) c₀ hc₀ y₀_p hy₀_p e₀ he₀ _ he_2m).mpr
            (((H (n + k)).row_iff hnp_r he₀ he_2m).mpr fun G₁_n hG₁_n hm' ↦ ?_)
          obtain ⟨G₁, hG₁, hG₁eq⟩ := hnorm_surj hG₁_n
          rw [← hG₁eq] at hm' ⊢
          obtain ⟨p', hp', he'⟩ := hm'
          have hrG₁ : ZFSet.pair c₀ y₀_p ∈ G₁ := (normElem_inj he') ▸ hp'
          have hwcG₁ := hG₁.upward hrG₁ hwcP hr'wc
          have hwG₁ := hG₁.upward hwcG₁ hwP hwc_w
          have h2 := (forcesConeSub_iff (H (n + k)) hwP hα₂ hk₂ he_2m).mp (hfc₂ w hq₂B₂)
            G₁ hG₁ hwG₁
          have hsc := (hsub_both (roFilter (S.iters (n + k)).poset G₁)
            (ro_generic_of hG₁).1 ⟨roCone_mem_ro hwcP, _, hwcG₁, mem_roCone_self hwcP⟩).2 α₂ k₂ rfl
          rw [hord 0, hfor 0 (n + k), hcone_eq hG₁ α hα m, hcone_eq hG₁ α₂ hα₂ k₂] at hsc
          rw [he₀_eq G₁ hG₁ hrG₁]
          exact hsc.trans h2
        have hle1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
          hδ (hlt_eq (n + k)) hc₀ hy₀_p hb₁ hv₁ he₀ (hr'wc.trans hle_e_res) (fun _ ↦ hpt₁)
        have hle2 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
          hδ (hlt_eq (n + k)) hc₀ hy₀_p ha₂ hu₂ he₀ (hr'wc.trans hle_2_res) (fun _ ↦ hpt₂)
        exact ⟨ZFSet.pair c₀ (insert (ZFSet.pair δ e₀) y₀_p), hle1.mem_left,
          hemb_p ▸ hle1, hle2⟩
      · by_cases h1 : δ ∈ dom v₁
        · have h2 : δ ∉ dom u₂ := fun h ↦ hboth ⟨h1, h⟩
          have he₀ : apply v₁ δ ∈ entries M.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv₁).sub
              (pair_apply_mem (mem_pool.mp hv₁).fn h1))).2
          have hle1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
            hδ (hlt_eq (n + k)) hb₀ hv₀ hb₁ hv₁ he₀ hle_e_res
            (fun _ ↦ hpt_refl (n + k) hb₀ hv₀ he₀)
          have hle2 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
            hδ (hlt_eq (n + k)) hb₀ hv₀ ha₂ hu₂ he₀ hle_2_res (fun h ↦ (h2 h).elim)
          exact ⟨ZFSet.pair b₀ (insert (ZFSet.pair δ (apply v₁ δ)) v₀), hle1.mem_left,
            hemb_p ▸ hle1, hle2⟩
        · by_cases h2 : δ ∈ dom u₂
          · have he₀ : apply u₂ δ ∈ entries M.carrier true :=
              (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
                (pair_apply_mem (mem_pool.mp hu₂).fn h2))).2
            have hle1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
              hδ (hlt_eq (n + k)) hb₀ hv₀ hb₁ hv₁ he₀ hle_e_res (fun h ↦ (h1 h).elim)
            have hle2 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k))
              hδ (hlt_eq (n + k)) hb₀ hv₀ ha₂ hu₂ he₀ hle_2_res
              (fun _ ↦ hpt_refl (n + k) hb₀ hv₀ he₀)
            exact ⟨ZFSet.pair b₀ (insert (ZFSet.pair δ (apply u₂ δ)) v₀), hle1.mem_left,
              hemb_p ▸ hle1, hle2⟩
          · exact ⟨ZFSet.pair b₀ v₀,
              ZFSet.pair_mem_prod.mpr ⟨hb₀,
                mem_pool.mpr ((mem_pool.mp hv₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩,
              hemb_p ▸ hlift_no_delta (n + k) hb₀ hv₀ hb₁ hv₁ h1 hle_e_res,
              hlift_no_delta (n + k) hb₀ hv₀ ha₂ hu₂ h2 hle_2_res⟩
    · rintro ⟨w, hw, hw1, hw2⟩
      obtain ⟨c₀, hc₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp hw
      have hru₀ := mem_pool.mpr ((mem_pool.mp hv₀).cut (S.iters (n + k)).mem)
      have hres_wP : ZFSet.pair c₀ (restrict v₀ δ) ∈ (S.iters (n + k)).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hc₀, hru₀⟩
      have hle_w_e : (S.iters (n + k)).poset.Le (ZFSet.pair c₀ (restrict v₀ δ))
          (apply (S.emb n k).fn (ZFSet.pair a₁ (restrict u₁ δ))) := by
        rw [hemb_res]; exact hle_res_of_le' (n + k) (hemb_p ▸ hw1)
      have hle_w_q : (S.iters (n + k)).poset.Le (ZFSet.pair c₀ (restrict v₀ δ))
          (ZFSet.pair a₂ (restrict u₂ δ)) := hle_res_of_le' (n + k) hw2
      have hemb_resP : apply (S.emb n k).fn (ZFSet.pair a₁ (restrict u₁ δ)) ∈
          (S.iters (n + k)).poset.P :=
        (S.emb n k).apply_mem_P (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩)
      obtain ⟨G, hG, hresG⟩ := exists_generic M (S.iters (n + k)).poset hres_wP
      by_cases hδv₀ : δ ∈ dom v₀
      · obtain ⟨πnk, _, hπnk_n, hπnk_lev, hπnk_app⟩ := hπ_all (n + k)
        have he₀ : apply v₀ δ ∈ entries M.carrier true :=
          (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv₀).sub
            (pair_apply_mem (mem_pool.mp hv₀).fn hδv₀))).2
        obtain ⟨η, hη, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp he₀
        have hreg := ((H (n + k)).valid (normFilter_generic hG) hη hξ).1
        have hΩ_g : Ω ∈ (M.extend (normPoset (S.iters (n + k)).poset)
            (normFilter_generic hG)).carrier :=
          subset_genericExtension _ (normFilter_generic hG).one_mem hΩm
        obtain ⟨_, _, α, hα, ⟨m, hm, hαm⟩, hfrom⟩ := (mem_regions hΩ_g).mp (he_eq ▸ hreg)
        have hsub_c : cone Ω (apply (val (normFilter (S.iters (n + k)).poset G) (U (n + k))) Ω)
            α m ⊆ val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply v₀ δ)) :=
          fun z hz ↦ by
            obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
            obtain ⟨-, -, hαβ, hd⟩ := mem_cone.mp hz
            exact (hfrom β hβ l hl).mpr ⟨hαβ, hd ▸ hαm⟩
        obtain ⟨r, hrG, hrr, hfc⟩ := exists_forcesConeSub_of_sub (H (n + k)) hπnk_n hπnk_lev
          hπnk_app hG hresG hα hm he₀ hsub_c
        have hrP := hG.subset hrG
        have hB := roCone_mem_ro hrP
        have ht := ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hm⟩)
        have hQ_r : ZFSet.pair (roCone (S.iters (n + k)).poset r)
            (ZFSet.pair α m) ∈ (Q (n + k)).P :=
          ZFSet.pair_mem_prod.mpr ⟨hB, ht⟩
        have hy_in : ZFSet.pair (roCone (S.iters (n + k)).poset r) (ZFSet.pair α m) ∈
            rawTreeMap S U X Q (n + k) (ZFSet.pair a₂ u₂) := by
          refine (mem_rawTreeMap ha₂ hu₂ hB ht hQ_r).mpr
            ⟨roCone_sub_of_le_rc hrP (ZFSet.pair_mem_prod.mpr ⟨ha₂, hru₂⟩) (hrr.trans hle_w_q),
              fun hδu₂ ↦ ⟨α, hα, m, hm, rfl, fun q' hq' ↦ ?_⟩⟩
          have hq'P := (mem_roCarrier.mp hB).2.1 hq'
          have he₂ : apply u₂ δ ∈ entries M.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
              (pair_apply_mem (mem_pool.mp hu₂).fn hδu₂))).2
          have hpt₂ := ((S'.iters (n + k)).le_iff.mp hw2).2.2.2.2.2.2 δ hδu₂
          refine (forcesConeSub_iff (H (n + k)) hq'P hα hm he₂).mpr fun G₁ hG₁ hq'G₁ ↦ ?_
          have hrG₁ := mem_generic_of_mem_roCone hG₁ hrP hq'G₁ hq'
          have hresG₁ := hG₁.upward hrG₁ hres_wP hrr
          exact ((forcesConeSub_iff (H (n + k)) hrP hα hm he₀).mp hfc G₁ hG₁ hrG₁).trans
            (tree_sub_of_pt H htest_iff hG₁ hc₀ hru₀ he₀ he₂ hresG₁ hpt₂)
        have hG_n : IsGeneric (S.iters n).poset ((S.emb n k).preimage G) :=
          (S.emb n k).preimage_isGeneric hG
        have he_n_in : ZFSet.pair a₁ (restrict u₁ δ) ∈ (S.emb n k).preimage G :=
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩, hG.upward hresG hemb_resP hle_w_e⟩
        have hB₁_ex : ∃ B₁ ∈ (roPoset (S.iters n).poset).P,
            ZFSet.pair B₁ (ZFSet.pair α m) ∈ rawTreeMap S U X Q n (ZFSet.pair a₁ u₁) ∧
            (roPoset (S.iters (n + k)).poset).Compat
              (apply (roCompleteEmbed (S.emb n k)).fn B₁) (roCone (S.iters (n + k)).poset r) := by
          by_cases hδu₁ : δ ∈ dom u₁
          · obtain ⟨πn, _, hπn_n, hπn_lev, hπn_app⟩ := hπ_all n
            have he₁ : apply u₁ δ ∈ entries M.carrier true :=
              (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
                (pair_apply_mem (mem_pool.mp hu₁).fn hδu₁))).2
            have hpt₁ := ((S'.iters (n + k)).le_iff.mp (hemb_p ▸ hw1)).2.2.2.2.2.2 δ
              (hdom_v₁.mpr hδu₁)
            rw [happ_v₁ hδu₁] at hpt₁
            have hsub_n : cone Ω
                (apply (val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (U n)) Ω)
                α m ⊆
                val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
                  (apply (X n) (apply u₁ δ)) := by
              rw [← hU_all n k hG, ← hval_all n k hG he₁]
              exact hsub_c.trans (tree_sub_of_pt H htest_iff hG hc₀ hru₀ he₀ he₁ hresG hpt₁)
            obtain ⟨r₁, hr₁G, hr₁e, hfc₁⟩ := exists_forcesConeSub_of_sub (H n) hπn_n hπn_lev
              hπn_app hG_n he_n_in hα hm he₁ hsub_n
            have hr₁P := hG_n.subset hr₁G
            have hB₁ := roCone_mem_ro hr₁P
            have hQ₁ : ZFSet.pair (roCone (S.iters n).poset r₁) (ZFSet.pair α m) ∈ (Q n).P :=
              ZFSet.pair_mem_prod.mpr ⟨hB₁, ht⟩
            obtain ⟨z₀, hz₀G, hz₀r, hz₀e⟩ := hG.directed hrG hr₁G.2
            refine ⟨roCone (S.iters n).poset r₁, hB₁,
              (mem_rawTreeMap ha₁ hu₁ hB₁ ht hQ₁).mpr
                ⟨roCone_sub_of_le_rc hr₁P (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩) hr₁e,
                  fun _ ↦ ⟨α, hα, m, hm, rfl, fun q' hq' ↦ by
                    have hq'P := (mem_roCarrier.mp hB₁).2.1 hq'
                    refine (forcesConeSub_iff (H n) hq'P hα hm he₁).mpr fun G₁ hG₁ hq'G₁ ↦ ?_
                    exact (forcesConeSub_iff (H n) hr₁P hα hm he₁).mp hfc₁ G₁ hG₁
                      (mem_generic_of_mem_roCone hG₁ hr₁P hq'G₁ hq')⟩⟩,
              roCone (S.iters (n + k)).poset z₀, roCone_mem_ro (hG.subset hz₀G),
              roPoset_le.mpr ⟨roCone_mem_ro (hG.subset hz₀G),
                (roCompleteEmbed (S.emb n k)).apply_mem_P hB₁,
                (roCone_sub_of_le_rc (hG.subset hz₀G) ((S.emb n k).apply_mem_P hr₁P) hz₀e).trans
                  (roProj_roCone_sub (S.emb n k) hr₁P)⟩,
              roPoset_le.mpr ⟨roCone_mem_ro (hG.subset hz₀G), hB,
                roCone_sub_of_le_rc (hG.subset hz₀G) hrP hz₀r⟩⟩
          · have hB₁ := roCone_mem_ro (P := (S.iters n).poset)
              (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩)
            have hQ₁ : ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair a₁ (restrict u₁ δ)))
                (ZFSet.pair α m) ∈ (Q n).P := ZFSet.pair_mem_prod.mpr ⟨hB₁, ht⟩
            obtain ⟨z₀, hz₀G, hz₀r, hz₀e⟩ := hG.directed hrG he_n_in.2
            refine ⟨roCone (S.iters n).poset (ZFSet.pair a₁ (restrict u₁ δ)), hB₁,
              (mem_rawTreeMap ha₁ hu₁ hB₁ ht hQ₁).mpr ⟨fun _ h ↦ h, fun h ↦ (hδu₁ h).elim⟩,
              roCone (S.iters (n + k)).poset z₀, roCone_mem_ro (hG.subset hz₀G),
              roPoset_le.mpr ⟨roCone_mem_ro (hG.subset hz₀G),
                (roCompleteEmbed (S.emb n k)).apply_mem_P hB₁,
                (roCone_sub_of_le_rc (hG.subset hz₀G) hemb_resP hz₀e).trans
                  (roProj_roCone_sub (S.emb n k) (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩))⟩,
              roPoset_le.mpr ⟨roCone_mem_ro (hG.subset hz₀G), hB,
                roCone_sub_of_le_rc (hG.subset hz₀G) hrP hz₀r⟩⟩
        obtain ⟨B₁, hB₁, hx_in, C, hC, hCB₁, hCr⟩ := hB₁_ex
        refine ⟨ZFSet.pair B₁ (ZFSet.pair α m),
          mem_roClose_of_mem (ZFSet.sep_subset hx_in) hx_in,
          ZFSet.pair (roCone (S.iters (n + k)).poset r) (ZFSet.pair α m),
          mem_roClose_of_mem hQ_r hy_in,
          ZFSet.pair C (ZFSet.pair α m), ZFSet.pair_mem_prod.mpr ⟨hC, ht⟩, ?_, ?_⟩
        · rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB₁ ht]
          exact treeProd_le_iff.mpr ⟨hC, ht, (roCompleteEmbed (S.emb n k)).apply_mem_P hB₁, ht,
            hCB₁, treeNodeLe_refl hπn_T hlev_T (apply_mem_codomain (hπ_ro_n (n + k)).func hC) ht⟩
        · exact treeProd_le_iff.mpr ⟨hC, ht, hB, ht, hCr,
            treeNodeLe_refl hπn_T hlev_T (apply_mem_codomain (hπ_ro_n (n + k)).func hC) ht⟩
      · have h1 : δ ∉ dom u₁ := fun h ↦ hδv₀
          (((S'.iters (n + k)).le_iff.mp (hemb_p ▸ hw1)).2.2.2.2.2.1 (hdom_v₁.mpr h))
        have h2 : δ ∉ dom u₂ := fun h ↦ hδv₀ (((S'.iters (n + k)).le_iff.mp hw2).2.2.2.2.2.1 h)
        have hB₁ := roCone_mem_ro (P := (S.iters n).poset)
          (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩)
        have hB₂ := roCone_mem_ro (P := (S.iters (n + k)).poset)
          (ZFSet.pair_mem_prod.mpr ⟨ha₂, hru₂⟩)
        have hB₀ := roCone_mem_ro hres_wP
        have h0t : (∅ : ZFSet.{u}) ∈ treeDom Ω := ZFSet.mem_insert ∅ _
        have hx_in : ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair a₁ (restrict u₁ δ))) ∅ ∈
            rawTreeMap S U X Q n (ZFSet.pair a₁ u₁) :=
          (mem_rawTreeMap ha₁ hu₁ hB₁ h0t (ZFSet.pair_mem_prod.mpr ⟨hB₁, h0t⟩)).mpr
            ⟨fun _ h ↦ h, fun h ↦ (h1 h).elim⟩
        have hy_in : ZFSet.pair (roCone (S.iters (n + k)).poset (ZFSet.pair a₂ (restrict u₂ δ))) ∅ ∈
            rawTreeMap S U X Q (n + k) (ZFSet.pair a₂ u₂) :=
          (mem_rawTreeMap ha₂ hu₂ hB₂ h0t (ZFSet.pair_mem_prod.mpr ⟨hB₂, h0t⟩)).mpr
            ⟨fun _ h ↦ h, fun h ↦ (h2 h).elim⟩
        refine ⟨ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair a₁ (restrict u₁ δ))) ∅,
          mem_roClose_of_mem (ZFSet.sep_subset hx_in) hx_in,
          ZFSet.pair (roCone (S.iters (n + k)).poset (ZFSet.pair a₂ (restrict u₂ δ))) ∅,
          mem_roClose_of_mem (ZFSet.sep_subset hy_in) hy_in,
          ZFSet.pair (roCone (S.iters (n + k)).poset (ZFSet.pair c₀ (restrict v₀ δ))) ∅,
          ZFSet.pair_mem_prod.mpr ⟨hB₀, h0t⟩, ?_, ?_⟩
        · rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB₁ h0t]
          exact treeProd_le_iff.mpr ⟨hB₀, h0t, (roCompleteEmbed (S.emb n k)).apply_mem_P hB₁, h0t,
            roPoset_le.mpr ⟨hB₀, (roCompleteEmbed (S.emb n k)).apply_mem_P hB₁,
              (roCone_sub_of_le_rc hres_wP hemb_resP hle_w_e).trans
                (roProj_roCone_sub (S.emb n k) (ZFSet.pair_mem_prod.mpr ⟨ha₁, hru₁⟩))⟩,
            .inl rfl⟩
        · exact treeProd_le_iff.mpr ⟨hB₀, h0t, hB₂, h0t,
            roPoset_le.mpr ⟨hB₀, hB₂,
              roCone_sub_of_le_rc hres_wP (ZFSet.pair_mem_prod.mpr ⟨ha₂, hru₂⟩) hle_w_q⟩,
            .inl rfl⟩
  -- `hinc` is the `k = 0` special case of `hcompat`.
  have hinc : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (roPoset (Q n)).Compat (apply (f n) p) (apply (f n) p') →
      (S'.iters n).poset.Compat p p' := fun n p hp p' hp' ⟨R, hR, hRp, hRp'⟩ ↦ by
    obtain ⟨x, hxR⟩ := ro_nonempty hR
    have hx := (roPoset_le.mp hRp).2.2 hxR
    have hy := (roPoset_le.mp hRp').2.2 hxR
    have hxQ := (mem_roCarrier.mp hR).2.1 hxR
    have hcomp_0 : (S'.iters (n + 0)).poset.Compat (apply (S'.emb n 0).fn p) p' :=
      (hcompat n 0 p hp p' hp').mp ⟨x, hx, x, hy, x, hxQ, by
          obtain ⟨B, hB, t, ht, rfl⟩ := ZFSet.mem_prod.mp hxQ
          rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB ht,
            roCompleteEmbed_zero (S.emb n 0) (fun _ h ↦ S.apply_emb_zero n h) hB]
          exact (Q n).le_refl _ hxQ,
        (Q n).le_refl _ hxQ⟩
    rwa [S'.apply_emb_zero n hp] at hcomp_0
  -- `hden`
  have hden : ∀ n, ∀ R ∈ (roPoset (Q n)).P,
      ∃ p ∈ (S'.iters n).poset.P, (roPoset (Q n)).Le (apply (f n) p) R := fun n R hR ↦ by
    obtain ⟨x₀, hx₀R⟩ := ro_nonempty hR
    obtain ⟨B₀, hB₀, t₀, ht₀, rfl⟩ := ZFSet.mem_prod.mp ((mem_roCarrier.mp hR).2.1 hx₀R)
    obtain ⟨r₀, hr₀B₀⟩ := ro_nonempty hB₀
    have hr₀P := (mem_roCarrier.mp hB₀).2.1 hr₀B₀
    rcases ZFSet.mem_insert_iff.mp ht₀ with rfl | hnode
    · obtain ⟨a₀, ha₀, u₀, hu₀, rfl⟩ := ZFSet.mem_prod.mp hr₀P
      have hp : ZFSet.pair a₀ u₀ ∈ (S'.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha₀,
          mem_pool.mpr ((mem_pool.mp hu₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩
      have hru₀ : restrict u₀ δ = u₀ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
          obtain ⟨l, w', rfl⟩ := (mem_pool.mp hu₀).fn.1 z hz
          exact mem_restrict.mpr ⟨hz, l, (mem_pool.mp hu₀).bound (mem_dom.mpr ⟨w', hz⟩), w', rfl⟩⟩
      refine ⟨ZFSet.pair a₀ u₀, hp, ?_⟩
      rw [hf_app n hp]
      refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem n _ hp) (hraw_ne n _ hp), hR, fun y hy ↦ ?_⟩
      refine (mem_roCarrier.mp hR).2.2.2 y (mem_roClose.mp hy).1 fun y' hy' hy'y ↦ ?_
      obtain ⟨z, hz, v, hv, hvy', hvz⟩ := (mem_roClose.mp hy).2 y' hy' hy'y
      obtain ⟨C, hC, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      have hCsub := ((mem_rawTreeMap ha₀
        (mem_pool.mpr ((mem_pool.mp hu₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)))
        hC ht (ZFSet.sep_subset hz)).mp hz).1
      rw [hru₀] at hCsub
      have hCB₀ : C ⊆ B₀ := hCsub.trans (roCone_sub_of_mem hB₀ hr₀B₀)
      obtain ⟨Cv, hCv, tv, htv, rfl⟩ := ZFSet.mem_prod.mp hv
      exact ⟨ZFSet.pair Cv tv, ro_down hR hx₀R (treeProd_le_iff.mpr ⟨hCv, htv, hB₀,
          ZFSet.mem_insert ∅ _,
          (treeProd_le_iff.mp hvz).2.2.2.2.1.trans (roPoset_le.mpr ⟨hC, hB₀, hCB₀⟩), .inl rfl⟩),
        ZFSet.pair Cv tv, hv, hvy', (Q n).le_refl _ hv⟩
    · obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnode
      obtain ⟨r', hr'P, hr'r₀, e₀, he₀, he₀_eq⟩ := exists_entry_of_cone (H n) hr₀P hα hk
      obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hr'P
      obtain ⟨hp, -⟩ := le_insert_entry_iet (S'.iters n) hδ ha' hu' he₀
      refine ⟨ZFSet.pair a' (insert (ZFSet.pair δ e₀) u'), hp, ?_⟩
      rw [hf_app n hp]
      refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem n _ hp) (hraw_ne n _ hp), hR, fun y hy ↦ ?_⟩
      refine (mem_roCarrier.mp hR).2.2.2 y (mem_roClose.mp hy).1 fun y' hy' hy'y ↦ ?_
      obtain ⟨z, hz, v, hv, hvy', hvz⟩ := (mem_roClose.mp hy).2 y' hy' hy'y
      obtain ⟨C, hC, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      have hu'_i : insert (ZFSet.pair δ e₀) u' ∈ s.base.pool (insert δ δ) :=
        (ZFSet.pair_mem_prod.mp hp).2
      obtain ⟨hCsub, hδc⟩ := (mem_rawTreeMap ha' hu'_i hC ht (ZFSet.sep_subset hz)).mp hz
      rw [restrict_insert_self_iet hu'] at hCsub
      obtain ⟨α', hα', k', hk', rfl, hfc⟩ := hδc (mem_dom.mpr ⟨e₀, ZFSet.mem_insert _ _⟩)
      rw [apply_insert_self_iet hu'] at hfc
      obtain ⟨C', hC', t', ht', rfl⟩ := ZFSet.mem_prod.mp hv
      obtain ⟨-, -, -, -, hC'C, ht't⟩ := treeProd_le_iff.mp hvz
      obtain ⟨w, hwC'⟩ := ro_nonempty hC'
      have hwP := (mem_roCarrier.mp hC').2.1 hwC'
      obtain ⟨G, hG, hwG⟩ := exists_generic M (S.iters n).poset hwP
      have hwC : w ∈ C := (roPoset_le.mp hC'C).2.2 hwC'
      have hr'G := mem_generic_of_roSub hG hr'P hCsub hwG hwC
      have hsub_cone : cone Ω
          (val (projImage (T.order 0) (T.forget 0 n) (roFilter (S.iters n).poset G)) π_ro) α' k' ⊆
          cone Ω
          (val (projImage (T.order 0) (T.forget 0 n) (roFilter (S.iters n).poset G)) π_ro) α k := by
        have h_eq1 := hcone_eq hG α' hα' k'
        have h_eq2 := hcone_eq hG α hα k
        have h_eq_p : projImage (T.order 0) (T.forget 0 n) (roFilter (S.iters n).poset G) =
            projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
              (roFilter (S.iters n).poset G) := by
          rw [hord 0, hfor 0 n]
        rw [h_eq_p, h_eq1, h_eq2, ← he₀_eq G hG hr'G]
        exact (forcesConeSub_iff (H n) hwP hα' hk' he₀).mp (hfc w hwC) G hG hwG
      obtain ⟨q₀, hq₀G, htn₀⟩ := treeNodeLe_of_cone_le (hπn := hπn_T)
        (projImage_generic (hπ_ro_n n) (ro_generic_of hG).1)
        (hlev_T _ (projImage_generic (hπ_ro_n n) (ro_generic_of hG).1))
        hα' hk' hα hk hsub_cone
      obtain ⟨_, B_g, hB_g, hB_g_le⟩ := hq₀G
      have hBg_ro : B_g ∈ roCarrier (S.iters n).poset := hB_g.1
      obtain ⟨_, w₁, hw₁G, hw₁B⟩ := hB_g
      obtain ⟨w₂, hw₂G, hw₂w, hw₂w1⟩ := hG.directed hwG hw₁G
      have hw₂P := hG.subset hw₂G
      have hw₂C' : w₂ ∈ C' := ro_down hC' hwC' hw₂w
      have hw₂B₀ : w₂ ∈ B₀ := (roCone_sub_of_le_rc hr'P hr₀P hr'r₀).trans
        (roCone_sub_of_mem hB₀ hr₀B₀) (hCsub ((roPoset_le.mp hC'C).2.2 hw₂C'))
      have htn_w₂ : treeNodeLe M (T.order 0) π_ro
          (apply (T.forget 0 n) (roCone (S.iters n).poset w₂))
          (ZFSet.pair α' k') (ZFSet.pair α k) :=
        treeNodeLe_mono hπn_T (apply_mem_codomain (hπ_ro_n n).func (roCone_mem_ro hw₂P))
          (((hπ_ro_n n).mono _ (roCone_mem_ro hw₂P) B_g hBg_ro
            ((roElem_le_iff_mem hw₂P hBg_ro).mpr (ro_down hBg_ro hw₁B hw₂w1))).trans hB_g_le) htn₀
      have htn_t' : treeNodeLe M (T.order 0) π_ro
          (apply (T.forget 0 n) (roCone (S.iters n).poset w₂)) t' (ZFSet.pair α k) :=
        treeNodeLe_trans hπn_T hlev_T
          (apply_mem_codomain (hπ_ro_n n).func (roCone_mem_ro hw₂P))
          ((hπ_ro_n n).mono _ (roCone_mem_ro hw₂P) C' hC'
            ((roElem_le_iff_mem hw₂P hC').mpr hw₂C'))
          ((T.order 0).le_refl _ (apply_mem_codomain (hπ_ro_n n).func (roCone_mem_ro hw₂P)))
          ht't htn_w₂
      have hw₂Q : ZFSet.pair (roCone (S.iters n).poset w₂) t' ∈ (Q n).P :=
        ZFSet.pair_mem_prod.mpr ⟨roCone_mem_ro hw₂P, ht'⟩
      refine ⟨ZFSet.pair (roCone (S.iters n).poset w₂) t',
        ro_down hR hx₀R (treeProd_le_iff.mpr ⟨roCone_mem_ro hw₂P, ht',
          hB₀, ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩),
          roPoset_le.mpr ⟨roCone_mem_ro hw₂P, hB₀, roCone_sub_of_mem hB₀ hw₂B₀⟩, htn_t'⟩),
        ZFSet.pair (roCone (S.iters n).poset w₂) t', hw₂Q,
        (treeProd_le_iff.mpr ⟨roCone_mem_ro hw₂P, ht', hC', ht',
          roPoset_le.mpr ⟨roCone_mem_ro hw₂P, hC', roCone_sub_of_mem hC' hw₂C'⟩,
          treeNodeLe_refl hπn_T hlev_T
            (apply_mem_codomain (hπ_ro_n n).func (roCone_mem_ro hw₂P)) ht'⟩).trans hvy',
        (Q n).le_refl _ hw₂Q⟩
  -- 4. Apply `towerRO_of_dense_roMap_tower` to `T_tree`.
  have hproj_Q_compat : ∀ n k a b, a ∈ (Q n).P → b ∈ (Q (n + k)).P →
      ((Q n).Le (apply (T_tree.forget n k) b) a ↔ (Q (n + k)).Le b (apply (embQ n k).fn a)) := by
    intro n k a b ha hb
    obtain ⟨A, hA, s, hs, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨B, hB, t, ht, rfl⟩ := ZFSet.mem_prod.mp hb
    have hfg : apply (T_tree.forget n k) (ZFSet.pair B t) =
        ZFSet.pair (apply (roProjGraph (S.emb n k)) B) t := by
      have hBT : B ∈ (T.order (n + k)).P := (hord (n + k)).symm ▸ hB
      have h_app : ∀ {P₁ P₂ : ForcingPoset M.carrier}
          (hp₁ : HasProjection P₁ P₂ (T.forget n k))
          (hq₂ : HasProjection (T.order 0) P₂ (T.forget 0 (n + k)))
          (hq₁ : HasProjection (T.order 0) P₁ (T.forget 0 n))
          (hc : ∀ q ∈ P₂.P, apply (T.forget 0 n) (apply (T.forget n k) q) =
            apply (T.forget 0 (n + k)) q),
          B ∈ P₂.P →
          apply (treeProdLeftGraph P₁ P₂ (T.order 0) (T.forget n k) (T.forget 0 (n + k))
            (T.forget 0 n) π_ro hq₂ hq₁ hπn_T hlev_T) (ZFSet.pair B t) =
            ZFSet.pair (apply (T.forget n k) B) t := fun hp₁ hq₂ hq₁ hc hBm ↦
        apply_eq_of_mem
          (isFunction_of_isFunc (hasProjection_treeProd_left hp₁ hq₂ hq₁ hc hπn_T hlev_T).func)
          (Filling.pair_mem_pairSep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hBm, ht⟩,
             ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hp₁.func hBm, ht⟩,
             B, hBm, t, ht, rfl, rfl⟩)
      exact (h_app (T.proj n k) (proj0_cast T.toStrongThetaTower (n + k))
        (proj0_cast T.toStrongThetaTower n)
        (fun q hq ↦ by rw [hfor n k]; exact hcomp_T n k q (hord (n + k) ▸ hq)) hBT).trans
        (congrArg (fun g ↦ ZFSet.pair (apply g B) t) (hfor n k))
    rw [hfg, apply_treeProd_emb _ _ _ _ _ _ _ _ _ hA hs]
    change (treeProdPoset _ _ _ _ _ _ _).Le _ _ ↔ (treeProdPoset _ _ _ _ _ _ _).Le _ _
    rw [treeProd_le_iff, treeProd_le_iff]
    exact ⟨fun ⟨_, _, _, _, h1, h2⟩ ↦
        ⟨hB, ht, (roCompleteEmbed (S.emb n k)).apply_mem_P hA, hs,
          (roProjGraph_compat (S.emb n k) hA hB).mp h1,
          by rw [← hcomp_T n k B hB]; exact h2⟩,
      fun ⟨_, _, _, _, h1, h2⟩ ↦
        ⟨apply_mem_codomain (hasProjection_roProj (S.emb n k)).func hB, ht, hA, hs,
          (roProjGraph_compat (S.emb n k) hA hB).mpr h1,
          by rw [hcomp_T n k B hB]; exact h2⟩⟩
  let castCE : ∀ {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier}, P₀ = Q₀ → P₁ = Q₁ →
      CompleteEmbedding Q₀ Q₁ → CompleteEmbedding P₀ P₁ := by
    rintro _ _ _ _ rfl rfl e; exact e
  let embT : ∀ n k, CompleteEmbedding (T_tree.order n) (T_tree.order (n + k)) :=
    fun n k ↦ castCE (hQ_eq n) (hQ_eq (n + k)) (embQ n k)
  have hprojT_compat : ∀ n k p q, p ∈ (T_tree.order n).P → q ∈ (T_tree.order (n + k)).P →
      ((T_tree.order n).Le (apply (T_tree.forget n k) q) p ↔
        (T_tree.order (n + k)).Le q (apply (embT n k).fn p)) := by
    intro n k p q hp hq
    have aux : ∀ {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier} (h0 : P₀ = Q₀) (h1 : P₁ = Q₁)
        {g : ZFSet.{u}} (e : CompleteEmbedding Q₀ Q₁),
        (∀ a b, a ∈ Q₀.P → b ∈ Q₁.P → (Q₀.Le (apply g b) a ↔ Q₁.Le b (apply e.fn a))) →
        ∀ a b, a ∈ P₀.P → b ∈ P₁.P →
          (P₀.Le (apply g b) a ↔ P₁.Le b (apply (castCE h0 h1 e).fn a)) := by
      rintro _ _ _ _ rfl rfl _ _ hc; exact hc
    exact aux (hQ_eq n) (hQ_eq (n + k)) (embQ n k) (hproj_Q_compat n k) p q hp hq
  exact towerRO_of_dense_roMap_tower S' T_tree embT
    (fun n p hp ↦ by
      have aux : ∀ {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier} (h0 : P₀ = Q₀) (h1 : P₁ = Q₁)
          (e : CompleteEmbedding Q₀ Q₁),
          (∀ r ∈ Q₀.P, apply e.fn r = r) →
          ∀ q ∈ P₀.P, apply (castCE h0 h1 e).fn q = q := by
        rintro _ _ _ _ rfl rfl _ h; exact h
      exact aux (hQ_eq n) (hQ_eq (n + 0)) (embQ n 0) (fun r hr ↦ by
        obtain ⟨B', hB', t', ht', rfl⟩ := ZFSet.mem_prod.mp hr
        rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB' ht',
          roCompleteEmbed_zero (S.emb n 0) (fun _ h ↦ S.apply_emb_zero n h) hB']) p hp)
    (fun m n k p hp ↦ by
      have castCE_fn : ∀ {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier}
          (h0 : P₀ = Q₀) (h1 : P₁ = Q₁) (e : CompleteEmbedding Q₀ Q₁),
          (castCE h0 h1 e).fn = e.fn := by
        rintro _ _ _ _ rfl rfl _; rfl
      have h0_eq : (embT m (n + k)).fn = (embQ m (n + k)).fn := castCE_fn _ _ _
      have h1_eq : (embT m n).fn = (embQ m n).fn := castCE_fn _ _ _
      have h2_eq : (embT (m + n) k).fn = (embQ (m + n) k).fn := castCE_fn _ _ _
      rw [h0_eq, h1_eq, h2_eq]
      have hp' : p ∈ (Q m).P := (hQ_eq m) ▸ hp
      obtain ⟨B', hB', t', ht', rfl⟩ := ZFSet.mem_prod.mp hp'
      have aux_rc : ∀ {a b : ℕ} (hab : a = b)
          (e₁ : CompleteEmbedding (S.iters m).poset (S.iters (m + n)).poset)
          (e₂ : CompleteEmbedding (S.iters (m + n)).poset (S.iters a).poset)
          (e₁₂ : CompleteEmbedding (S.iters m).poset (S.iters b).poset),
          (∀ q ∈ (S.iters m).poset.P,
            apply e₁₂.fn q = apply e₂.fn (apply e₁.fn q)) →
          ∀ B ∈ (roPoset (S.iters m).poset).P,
            apply (roCompleteEmbed e₁₂).fn B =
              apply (roCompleteEmbed e₂).fn (apply (roCompleteEmbed e₁).fn B) := by
        rintro _ _ rfl e₁ e₂ e₁₂ hc B hB
        exact roCompleteEmbed_comp e₁ e₂ e₁₂ hc hB
      rw [apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB' ht',
        apply_treeProd_emb _ _ _ _ _ _ _ _ _ hB' ht',
        apply_treeProd_emb _ _ _ _ _ _ _ _ _
          ((roCompleteEmbed (S.emb m n)).apply_mem_P hB') ht',
        aux_rc (Nat.add_assoc m n k) (S.emb m n) (S.emb (m + n) k) (S.emb m (n + k))
          (fun _ h ↦ S.emb_comm m n k h) B' hB'])
    (fun n k G hG ↦ by
      ext p; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq, projImage]
      constructor
      · rintro ⟨hp, hmem⟩
        exact ⟨hp, apply (embT n k).fn p, hmem,
          (hprojT_compat n k p _ hp ((embT n k).apply_mem_P hp)).mpr
            ((T_tree.order (n + k)).le_refl _ ((embT n k).apply_mem_P hp))⟩
      · rintro ⟨hp, q, hqG, hle⟩
        exact ⟨hp, hG.upward hqG ((embT n k).apply_mem_P hp)
          ((hprojT_compat n k p q hp (hG.subset hqG)).mp hle)⟩)
    hprojT_compat f hf_m
    (fun n ↦ (hQ_eq n).symm ▸ hf_f n)
    (fun n ↦ by
      have aux : ∀ {P₁ P₂ : ForcingPoset M.carrier} (h : P₁ = P₂),
          (∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (S'.iters n).poset.Le p p' → (roPoset P₂).Le (apply (f n) p) (apply (f n) p')) →
          ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (S'.iters n).poset.Le p p' → (roPoset P₁).Le (apply (f n) p) (apply (f n) p') := by
        rintro _ _ rfl h; exact h
      exact aux (hQ_eq n) (hmono n))
    (fun n ↦ by
      have aux : ∀ {P₁ P₂ : ForcingPoset M.carrier} (h : P₁ = P₂),
          (∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (roPoset P₂).Compat (apply (f n) p) (apply (f n) p') →
            (S'.iters n).poset.Compat p p') →
          ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (roPoset P₁).Compat (apply (f n) p) (apply (f n) p') →
            (S'.iters n).poset.Compat p p' := by
        rintro _ _ rfl h; exact h
      exact aux (hQ_eq n) (hinc n))
    (fun n ↦ by
      have aux : ∀ {P₁ P₂ : ForcingPoset M.carrier} (h : P₁ = P₂),
          (∀ B ∈ (roPoset P₂).P, ∃ p ∈ (S'.iters n).poset.P, (roPoset P₂).Le (apply (f n) p) B) →
          ∀ B ∈ (roPoset P₁).P, ∃ p ∈ (S'.iters n).poset.P, (roPoset P₁).Le (apply (f n) p) B := by
        rintro _ _ rfl h; exact h
      exact aux (hQ_eq n) (hden n))
    (fun n k ↦ by
      have aux : ∀ {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier} (h0 : P₀ = Q₀) (h1 : P₁ = Q₁)
          (e : CompleteEmbedding Q₀ Q₁),
          (∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
            (∃ a ∈ apply (f n) p, ∃ b ∈ apply (f (n + k)) q, Q₁.Compat (apply e.fn a) b) ↔
            (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q) →
          ∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
            (∃ a ∈ apply (f n) p, ∃ b ∈ apply (f (n + k)) q,
              P₁.Compat (apply (castCE h0 h1 e).fn a) b) ↔
            (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q := by
        rintro _ _ _ _ rfl rfl _ h; exact h
      exact aux (hQ_eq n) (hQ_eq (n + k)) (embQ n k) (hcompat n k))
    (fun n H_ro hH_ro ↦ by
      let e := (roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)).symm
      let K_ro := e.toEmb.preimage H_ro
      have hK_ro : IsGeneric (roPoset (Q n)) K_ro := e.toEmb.preimage_isGeneric hH_ro
      obtain ⟨hK, hKF, -⟩ := roPreFilter_generic hK_ro
      let K := roPreFilter (Q n) K_ro
      let G_H := roPreFilter (S'.iters n).poset H_ro
      obtain ⟨hG_H, hGHF, -⟩ := roPreFilter_generic hH_ro
      obtain ⟨hG_res, -⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG_H
      have hmem_inv_app : ∀ {B_r : ZFSet.{u}}, B_r ∈ (roPoset (Q n)).P →
          apply e.toEmb.fn B_r =
            ZFSet.sep (fun r ↦ (roPoset (Q n)).Le (apply (f n) r) B_r)
              (S'.iters n).poset.P := by
        intro B_r hBr
        have hmem_s : ZFSet.sep (fun r ↦ (roPoset (Q n)).Le (apply (f n) r) B_r)
            (S'.iters n).poset.P ∈ (roPoset (S'.iters n).poset).P := by
          obtain ⟨p₀, hp₀, hfp₀⟩ := hden n B_r hBr
          have _ := TransitiveModel.trans (roPoset (Q n)).P_mem hBr
          have _ := (S'.iters n).poset.P_mem
          have _ := (roPoset (Q n)).P_mem
          have _ := (roPoset (Q n)).le_mem
          have _ := hf_m n
          exact mem_roCarrier.mpr ⟨sep_mem_of_definable
            (by zfdef [CapturePatterns.le_def (roPoset (Q n)), def_app, app_mem])
            (S'.iters n).poset.P_mem, ZFSet.sep_subset,
            fun he ↦ ZFSet.notMem_empty p₀ (he ▸ ZFSet.mem_sep.mpr ⟨hp₀, hfp₀⟩),
            fun x hx hdense ↦ ZFSet.mem_sep.mpr ⟨hx, by
              by_contra hnx
              obtain ⟨w, hw, hwx, hdisj⟩ : ∃ w ∈ (Q n).P, w ∈ apply (f n) x ∧
                  ∀ y ∈ B_r, ¬ (Q n).Compat w y := by
                by_contra hno'; push Not at hno'
                have hfx := apply_mem_codomain (hf_f n) hx
                exact hnx (roPoset_le.mpr ⟨hfx, hBr, fun w hw ↦
                  (mem_roCarrier.mp hBr).2.2.2 w ((mem_roCarrier.mp hfx).2.1 hw)
                    fun w' hw' hw'w ↦ hno' w' hw' (ro_down hfx hw hw'w)⟩)
              have hro_w := roCone_mem_ro hw
              obtain ⟨r, hrP, hfr_le⟩ := hden n (roCone (Q n) w) hro_w
              obtain ⟨q, hq_fr⟩ := ro_nonempty (apply_mem_codomain (hf_f n) hrP)
              have hq_rc := (roPoset_le.mp hfr_le).2.2 hq_fr
              obtain ⟨v, hv, hvq, hvw⟩ := (mem_roElem.mp hq_rc).2 q
                ((mem_roCarrier.mp hro_w).2.1 hq_rc) ((Q n).le_refl q
                  ((mem_roCarrier.mp hro_w).2.1 hq_rc))
              have hc_fx : (roPoset (Q n)).Compat (apply (f n) x) (apply (f n) r) :=
                ⟨roCone (Q n) v, roCone_mem_ro hv,
                  roPoset_le.mpr ⟨roCone_mem_ro hv, apply_mem_codomain (hf_f n) hx,
                    (roCone_sub_of_le_rc hv hw hvw).trans
                      (roCone_sub_of_mem (apply_mem_codomain (hf_f n) hx) hwx)⟩,
                  roPoset_le.mpr ⟨roCone_mem_ro hv, apply_mem_codomain (hf_f n) hrP,
                    (roCone_sub_of_le_rc hv ((mem_roCarrier.mp hro_w).2.1 hq_rc) hvq).trans
                      (roCone_sub_of_mem (apply_mem_codomain (hf_f n) hrP) hq_fr)⟩⟩
              obtain ⟨x', hx', hx'x, hx'r⟩ := hinc n x hx r hrP hc_fx
              obtain ⟨x'', hx'', w', hw', hw'x', hw'x''⟩ := hdense x' hx' hx'x
              have hfr' := (hmono n w' hw' x'' (ZFSet.sep_subset hx'') hw'x'').trans
                (ZFSet.mem_sep.mp hx'').2
              obtain ⟨z, hz⟩ := ro_nonempty (apply_mem_codomain (hf_f n) hw')
              have hz_rc := (roPoset_le.mp hfr').2.2 hz
              have hz_fr := (roPoset_le.mp
                (hmono n w' hw' r hrP (hw'x'.trans hx'r))).2.2 hz
              have hz_w := (roPoset_le.mp hfr_le).2.2 hz_fr
              obtain ⟨u', hu', hu'z, hu'w⟩ := (mem_roElem.mp hz_w).2 z
                ((mem_roCarrier.mp (apply_mem_codomain (hf_f n) hw')).2.1 hz)
                ((Q n).le_refl z
                  ((mem_roCarrier.mp (apply_mem_codomain (hf_f n) hw')).2.1 hz))
              exact hdisj u' (ro_down hBr hz_rc hu'z) ⟨u', hu', hu'w, (Q n).le_refl u' hu'⟩⟩⟩
        exact apply_eq_of_mem (isFunction_of_isFunc e.toEmb.isFunc)
          (Filling.pair_mem_pairSep.mpr ⟨hBr, hmem_s, rfl⟩)
      have hF_eq : treeFst K = roFilter (S.iters n).poset
          { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H } := by
        ext A; constructor
        · rintro ⟨t, htK⟩
          have hA : A ∈ (roPoset (S.iters n).poset).P := (ZFSet.pair_mem_prod.mp (hK.subset htK)).1
          have hC : roCone (Q n) (ZFSet.pair A t) ∈ K_ro :=
            hKF ▸ ⟨roCone_mem_ro (hK.subset htK), _, htK, mem_roCone_self (hK.subset htK)⟩
          obtain ⟨_, p, hpG, hp_in⟩ := (hGHF ▸ hC.2 : _ ∈ roFilter (S'.iters n).poset G_H)
          have happ_inv := hmem_inv_app hC.1
          have hp_in' : p ∈ ZFSet.sep (fun r ↦ (roPoset (Q n)).Le (apply (f n) r)
              (roCone (Q n) (ZFSet.pair A t))) (S'.iters n).poset.P := by
            rwa [← happ_inv]
          have hfp_le : (roPoset (Q n)).Le (apply (f n) p) (roCone (Q n) (ZFSet.pair A t)) :=
            (ZFSet.mem_sep.mp hp_in').2
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG_H.subset hpG)
          have hres_p : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
          have hres_G : ZFSet.pair a (restrict u δ) ∈ G_H :=
            hG_H.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha,
              mem_pool.mpr (((mem_pool.mp hu).cut (S.iters n).mem).mono
                (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩)
              ((S'.iters n).le_iff.mpr ⟨ha, hu, ha,
                mem_pool.mpr (((mem_pool.mp hu).cut (S.iters n).mem).mono
                  (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)),
                (extraZeroLift s c n).le_refl a ha,
                fun l hl ↦ by
                  obtain ⟨y, hy⟩ := mem_dom.mp hl
                  exact mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩,
                fun l hl ↦ by
                  obtain ⟨y, hy⟩ := mem_dom.mp hl
                  obtain ⟨hyu, j, hj, _, he⟩ := mem_restrict.mp hy
                  have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
                  have ha_r : apply (restrict u δ) l = apply u l :=
                    apply_eq_of_mem ((mem_pool.mp hu).cut (S.iters n).mem).fn
                      (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn
                        (mem_dom.mpr ⟨y, hyu⟩), hld⟩)
                  rw [PairTest, ha_r]
                  have hld' : l ∈ insert δ δ := ZFSet.mem_insert_of_mem _ hld
                  have hl_ord : l ∈ M.carrier := M.model.trans hδM hld
                  have hval_l := (mem_pool.mp hu).cut hl_ord
                  have he_l : apply u l ∈ entries M.carrier true :=
                    (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
                      (pair_apply_mem (mem_pool.mp hu).fn (mem_dom.mpr ⟨y, hyu⟩)))).2
                  exact ((S'.iters n).laws l hld').refl ha hval_l he_l⟩)
          let D := ZFSet.sep (fun p' ↦ p' ∈ A ∨ ∀ b ∈ A, ¬ (S.iters n).poset.Compat p' b)
            (S.iters n).poset.P
          have hDm : D ∈ M.carrier := by
            have _ : A ∈ M.carrier := (mem_roCarrier.mp hA).1
            exact sep_mem_of_definable (by zfdef [compat_def (S.iters n).poset])
              (S.iters n).poset.P_mem
          obtain ⟨r, hrG, hrD⟩ := hG_res.meets_dense D hDm fun p' hp' ↦ by
            by_cases hc : ∃ b ∈ A, (S.iters n).poset.Compat p' b
            · obtain ⟨b, hbA, v, hv, hvp, hvb⟩ := hc
              exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl (ro_down hA hbA hvb)⟩, hvp⟩
            · push Not at hc
              exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inr hc⟩, (S.iters n).poset.le_refl p' hp'⟩
          rcases (ZFSet.mem_sep.mp hrD).2 with hrA | hno
          · exact ⟨hA, r, hrG, hrA⟩
          · exfalso
            obtain ⟨r', hr'G, hr'r, hr'res⟩ := hG_res.directed hrG ⟨hres_p, hres_G⟩
            obtain ⟨r_p, hrpG, hrp_r, hrp_p⟩ := hG_H.directed hr'G.2 hpG
            obtain ⟨br, hbr, vr, hvr, rfl⟩ := ZFSet.mem_prod.mp (hG_H.subset hrpG)
            have hrpP' := hG_H.subset hrpG
            have hfp_r := (hmono n (ZFSet.pair br vr) hrpP' (ZFSet.pair a u) (hG_H.subset hpG)
              hrp_p).trans hfp_le
            obtain ⟨bs, hbsQ, hbs_raw⟩ := hraw_ne n (ZFSet.pair br vr) hrpP'
            have hbs_f : bs ∈ apply (f n) (ZFSet.pair br vr) := by
              rw [hf_app n hrpP']; exact mem_roClose_of_mem hbsQ hbs_raw
            have hmem_rc : bs ∈ roCone (Q n) (ZFSet.pair A t) :=
              (roPoset_le.mp hfp_r).2.2 hbs_f
            obtain ⟨w_q, hwqQ, hwq_bs, hwq_At⟩ :=
              (mem_roElem.mp hmem_rc).2 bs hbsQ ((Q n).le_refl bs hbsQ)
            obtain ⟨Bw, hBw, tw, htw, rfl⟩ := ZFSet.mem_prod.mp hbsQ
            obtain ⟨Cv, hCv, tv, htv, rfl⟩ := ZFSet.mem_prod.mp hwqQ
            have hsub_br := ((mem_rawTreeMap hbr hvr hBw htw hbsQ).mp hbs_raw).1
            have hCv_Bw := (roPoset_le.mp (treeProd_le_iff.mp hwq_bs).2.2.2.2.1).2.2
            have hCv_A := (roPoset_le.mp (treeProd_le_iff.mp hwq_At).2.2.2.2.1).2.2
            obtain ⟨q₀, hq₀C⟩ := ro_nonempty hCv
            have hq₀P := (mem_roCarrier.mp hCv).2.1 hq₀C
            have hq₀A := hCv_A hq₀C
            have hq₀_res : q₀ ∈ roCone (S.iters n).poset (ZFSet.pair br (restrict vr δ)) :=
              hsub_br (hCv_Bw hq₀C)
            obtain ⟨ar', har', ur', hur', rfl⟩ := ZFSet.mem_prod.mp (hG_res.subset hr'G)
            have hru' : restrict ur' δ = ur' := ZFSet.ext fun z ↦
              ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
                obtain ⟨l, w', rfl⟩ := (mem_pool.mp hur').fn.1 z hz
                exact mem_restrict.mpr ⟨hz, l,
                  (mem_pool.mp hur').bound (mem_dom.mpr ⟨w', hz⟩), w', rfl⟩⟩
            have hres_rp : (S.iters n).poset.Le (ZFSet.pair br (restrict vr δ))
                (ZFSet.pair ar' ur') := by
              have h := hle_res_of_le' n hrp_r; rwa [hru'] at h
            obtain ⟨v, hv, hvq₀, hvr'⟩ := (mem_roElem.mp hq₀_res).2 q₀ hq₀P
              ((S.iters n).poset.le_refl q₀ hq₀P)
            exact hno q₀ hq₀A ⟨v, hv, (hvr'.trans hres_rp).trans hr'r, hvq₀⟩
        · intro hmem
          obtain ⟨hA, p, hpG, hpA⟩ := hmem
          have hpP := (mem_roCarrier.mp hA).2.1 hpA
          obtain ⟨ap, hap, up, hup, rfl⟩ := ZFSet.mem_prod.mp hpP
          have hpp : ZFSet.pair ap up ∈ (S'.iters n).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨hap,
              mem_pool.mpr ((mem_pool.mp hup).mono (fun _ h' ↦ ZFSet.mem_insert_of_mem _ h'))⟩
          have hle_p : (roPoset (Q n)).Le (apply (f n) (ZFSet.pair ap up))
              (roCone (Q n) (ZFSet.pair A ∅)) := by
            rw [hf_app n hpp]
            refine roPoset_le.mpr ⟨roClose_mem_ro (hraw_mem n _ hpp) (hraw_ne n _ hpp),
              roCone_mem_ro (ZFSet.pair_mem_prod.mpr ⟨hA, ZFSet.mem_insert ∅ _⟩), fun y hy ↦ ?_⟩
            refine (mem_roCarrier.mp (roCone_mem_ro
              (ZFSet.pair_mem_prod.mpr ⟨hA, ZFSet.mem_insert ∅ _⟩))).2.2.2 y
              (mem_roClose.mp hy).1 fun y' hy' hy'y ↦ ?_
            obtain ⟨z, hz, v, hv, hvy', hvz⟩ := (mem_roClose.mp hy).2 y' hy' hy'y
            obtain ⟨C, hC, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
            have hru : restrict up δ = up := ZFSet.ext fun z' ↦
              ⟨fun hz' ↦ (mem_restrict.mp hz').1, fun hz' ↦ by
                obtain ⟨l, w', rfl⟩ := (mem_pool.mp hup).fn.1 z' hz'
                exact mem_restrict.mpr ⟨hz', l,
                  (mem_pool.mp hup).bound (mem_dom.mpr ⟨w', hz'⟩), w', rfl⟩⟩
            have hCsub := ((mem_rawTreeMap hap
              (mem_pool.mpr ((mem_pool.mp hup).mono (fun _ h' ↦ ZFSet.mem_insert_of_mem _ h')))
              hC ht (ZFSet.sep_subset hz)).mp hz).1
            rw [hru] at hCsub
            exact ⟨v, mem_roElem.mpr ⟨hv, fun v' hv' hv'v ↦
                ⟨v', hv', (Q n).le_refl _ hv', hv'v.trans (hvz.trans (treeProd_le_iff.mpr
                  ⟨hC, ht, hA, ZFSet.mem_insert ∅ _,
                    roPoset_le.mpr ⟨hC, hA, hCsub.trans (roCone_sub_of_mem hA hpA)⟩, .inl rfl⟩))⟩⟩,
              v, hv, hvy', (Q n).le_refl v hv⟩
          have hA_rc : ZFSet.pair A ∅ ∈ (Q n).P :=
            ZFSet.pair_mem_prod.mpr ⟨hA, ZFSet.mem_insert ∅ _⟩
          have happ_inv := hmem_inv_app (roCone_mem_ro hA_rc)
          have hmem1 : apply e.toEmb.fn (roCone (Q n) (ZFSet.pair A ∅)) ∈ H_ro := by
            rw [show H_ro = roFilter (S'.iters n).poset G_H from hGHF.symm]
            have hm_sep : ZFSet.pair ap up ∈ apply e.toEmb.fn (roCone (Q n) (ZFSet.pair A ∅)) := by
              rw [happ_inv]; exact ZFSet.mem_sep.mpr ⟨hpp, hle_p⟩
            exact ⟨e.toEmb.apply_mem_P (roCone_mem_ro hA_rc), ZFSet.pair ap up, hpG.2, hm_sep⟩
          exact ⟨∅, ⟨hA_rc, ⟨roCone_mem_ro hA_rc, hmem1⟩⟩⟩
      have hv_lhs : val K_ro (ForcingOrderIso.roEmbedName (Q n)
          (pullName (Q n) (roPoset (S.iters n).poset)
            (treeProdFstGraph (roPoset (S.iters n).poset) (T.order 0) (T.forget 0 n) π_ro
              (hπ_ro_n n) hπn_T hlev_T) (iterZName S n))) =
          val ((baseEmbedIter S n).preimage { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H })
            ((baseTowerLift s c).z_name n) := by
        rw [show K_ro = roFilter (Q n) K from hKF.symm,
          ForcingOrderIso.val_roEmbedName (Q n) hK
            (isName_pullName _ _ _ (iterZName_isName S n).isName),
          val_pullName hK (iterZName_isName S n).isName,
          projImage_treeProdFst_eq_treeFst (hπ_ro_n n) hπn_T hlev_T hK,
          hF_eq, val_iterZName S n hG_res]
      have hv_rhs : val H_ro (iterZName S' n) =
          val ((baseEmbedIter S' n).preimage G_H) ((baseTowerLift s c).z_name n) := by
        rw [show H_ro = roFilter (S'.iters n).poset G_H from hGHF.symm]
        exact val_iterZName S' n hG_H
      have hbase_eq : (baseEmbedIter S n).preimage { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H } =
          (baseEmbedIter S' n).preimage G_H := by
        ext a; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨ha, _, hmem⟩
          rw [apply_baseEmbedIter S n ha] at hmem
          exact ⟨ha, by rw [apply_baseEmbedIter S' n ha]; exact hmem⟩
        · rintro ⟨ha, hmem⟩
          rw [apply_baseEmbedIter S' n ha] at hmem
          exact ⟨ha, by rw [apply_baseEmbedIter S n ha]; exact
              ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩,
            by rw [apply_baseEmbedIter S n ha]; exact hmem⟩
      rw [hbase_eq, ← hv_rhs] at hv_lhs
      have h_eq_t : ForcingOrderIso.roEmbedName (T_tree.order n) (T_tree.z_name n) =
          ForcingOrderIso.roEmbedName (Q n)
            (pullName (Q n) (roPoset (S.iters n).poset)
              (treeProdFstGraph (roPoset (S.iters n).poset) (T.order 0) (T.forget 0 n) π_ro
                (hπ_ro_n n) hπn_T hlev_T) (iterZName S n)) := by
        have aux_z : ∀ {P₁ P₂ R₁ R₂ : ForcingPoset M.carrier}
            (hP : P₁ = P₂) (hR : R₁ = R₂)
            (hp₁ : HasProjection (T.order 0) P₁ (T.forget 0 n))
            (hp₂ : HasProjection (T.order 0) P₂ (T.forget 0 n))
            {z₁ z₂ : ZFSet.{u}} (hz' : z₁ = z₂),
            ForcingOrderIso.roEmbedName
              (treeProdPoset P₁ (T.order 0) (T.forget 0 n) π_ro hp₁ hπn_T hlev_T)
              (pullName (treeProdPoset P₁ (T.order 0) (T.forget 0 n) π_ro hp₁ hπn_T hlev_T) P₁
                (treeProdFstGraph P₁ (T.order 0) (T.forget 0 n) π_ro hp₁ hπn_T hlev_T) z₁) =
            ForcingOrderIso.roEmbedName
              (treeProdPoset P₂ (T.order 0) (T.forget 0 n) π_ro hp₂ hπn_T hlev_T)
              (pullName (treeProdPoset P₂ (T.order 0) (T.forget 0 n) π_ro hp₂ hπn_T hlev_T) P₂
                (treeProdFstGraph P₂ (T.order 0) (T.forget 0 n) π_ro hp₂ hπn_T hlev_T) z₂) := by
          intro P₁ P₂ R₁ R₂ hP hR hp₁ hp₂ z₁ z₂ hz'
          subst hP; subst hR; subst hz'; rfl
        exact aux_z (hord n) (hord n) (proj0_cast T.toStrongThetaTower n) (hπ_ro_n n) (hz n)
      have h_res := h_eq_t ▸ hv_lhs
      have aux_pre : ∀ {P₁ P₂ : ForcingPoset M.carrier} (hP : P₁ = P₂)
          (hf₁ : ZFSet.IsFunc (S'.iters n).poset.P (roPoset P₁).P (f n))
          (hf₂ : ZFSet.IsFunc (S'.iters n).poset.P (roPoset P₂).P (f n))
          (hm₁ : ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (S'.iters n).poset.Le p p' → (roPoset P₁).Le (apply (f n) p) (apply (f n) p'))
          (hm₂ : ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (S'.iters n).poset.Le p p' → (roPoset P₂).Le (apply (f n) p) (apply (f n) p'))
          (hi₁ : ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (roPoset P₁).Compat (apply (f n) p) (apply (f n) p') → (S'.iters n).poset.Compat p p')
          (hi₂ : ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
            (roPoset P₂).Compat (apply (f n) p) (apply (f n) p') → (S'.iters n).poset.Compat p p')
          (hd₁ : ∀ R ∈ (roPoset P₁).P,
            ∃ p ∈ (S'.iters n).poset.P, (roPoset P₁).Le (apply (f n) p) R)
          (hd₂ : ∀ R ∈ (roPoset P₂).P,
            ∃ p ∈ (S'.iters n).poset.P, (roPoset P₂).Le (apply (f n) p) R)
          (τ : ZFSet.{u}),
          val ((roIso_of_dense_roMap (hf_m n) hf₂ hm₂ hi₂ hd₂).symm.toEmb.preimage H_ro) τ =
            val ((roIso_of_dense_roMap (hf_m n) hf₁ hm₁ hi₁ hd₁).symm.toEmb.preimage H_ro) τ := by
        intro P₁ P₂ hP _ _ _ _ _ _ _ _ _; subst hP; rfl
      exact (aux_pre (hQ_eq n).symm _ _ _ _ _ _ _ _ _).trans h_res)

/-! ### 4. Full Case 1 Souslin-tree (`S`) successor step on `IndExtState` -/

set_option linter.longDeclaration false in
/-- Complete Case 1 Souslin-tree (`S`) successor step on `IndExtState`,
preserving `TowerRO`, `HasPosExt`, `Sections`, `LocalizesIn`, and `HasIndExt`
with the same countable forbidden set `V₀' = V₀`. -/
@[nolint defsWithUnderscore]
def IndExtState.step_tree {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) (hparams' : params' ∈ s.middle.carrier)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction st.stage.kinds) (hkind_dom : δ ⊆ dom st.stage.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict st.stage.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (st.stage.books n) δ)
    (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (st.stage.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (st.stage.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (st.stage.iters n).poset ((st.stage.emb n (k + 1)).preimage G))
          (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + (k + 1))).poset G,
      val (normFilter (st.stage.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (st.stage.iters n).poset ((st.stage.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (st.stage.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (st.stage.iters n).poset).P
            (normPoset (st.stage.iters n).poset).le (X n) true)
    (hunc : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters 0).poset) G₀,
      ¬ IsCountableIn (s.middle.extend (roPoset (st.stage.iters 0).poset) hG₀).carrier c.X)
    (htall₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      Tall (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG₀)).carrier
        (aleph1In s.middle.carrier)
        (apply (val (normFilter (st.stage.iters 0).poset G₀) (U 0)) (aleph1In s.middle.carrier)))
    (hcase1 : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      ∀ k : ℕ, (hk : Positive (s.middle.extend (normPoset (st.stage.iters 0).poset)
        (normFilter_generic hG₀)).carrier c.X (zfNat k)
        (tuples (s.middle.extend (normPoset (st.stage.iters 0).poset)
          (normFilter_generic hG₀)).carrier c.X (zfNat k))) →
      HasCCC (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG₀)).carrier
        (b3ProdPoset ((H 0).tree.system (normFilter_generic hG₀)).poset
          (positiveOrder (subset_genericExtension _ (normFilter_generic hG₀).one_mem
              (s.ground_sub c.mem_X))
            (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk)))
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      ModelParams st.stage st.params gm ∧
      (∀ m, U m ∈ gm.middleSubmodel) ∧ (∀ m, X m ∈ gm.middleSubmodel) ∧
      (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    IndExtState s c P_tag (insert δ δ) θ where
  stage := S'
  params := params'
  params_mem := hparams'
  towerRO := towerRO_case1_tree_step st.stage S' st.towerRO.toReadTableTower
    (fun _ ↦ rfl) (fun _ _ ↦ rfl) (fun _ ↦ rfl) hδ hkind_fn hkind_dom hkinds' hres U X H
    hval horder_eq htest_iff hunc htall₀ hcase1
  hasPosExt := hasPosExt_tree_step hδ hres H htest_iff st.hasPosExt
  sections := sections_tree_step hδ hres H htest_iff st.sections
  localizes := localizes_tree_step hδ hres H htest_iff st.localizes
  ind_ext := hasIndExt_tree_step hδ hkind_fn hkind_dom hkinds' hres H hval horder_eq htest_iff
    st.stage.cccs S'.cccs hmp_prev st.ind_ext

end TopologyByExample.Forcing.CaptureWideModels
