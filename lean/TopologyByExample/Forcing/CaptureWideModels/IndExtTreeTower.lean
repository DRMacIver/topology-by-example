/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeWrap
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeD0

/-!
# Regular-open tower transport and `IndExtState.step_tree` for Case 1 `S` steps

Completes the Case 1 Souslin-tree (`S`) successor step on `IndExtState`:

1. `exists_entry_of_cone`: for any `CaptureBranch.Table (normPoset P) U X`,
   condition `r ∈ P.P`, and node `(α, k) ∈ nodes (aleph1In M.carrier)`,
   there exist `r' ≤ r` and `e ∈ entries M.carrier true` such that every
   `P`-generic containing `r'` satisfies
   `val (normFilter P G) (apply X e) = cone Ω π_G α k`.
2. `D0F.coneSubD0`: bounded formula expressing `cone Ω π α k ⊆ R` for any
   `Region Ω π R`, monotone in `R₁ ⊆ R₂`.
3. `treeProd_roMap_of_table`: builds the dense, monotone,
   compatibility-reflecting map
   `f n : (S'.iters n).poset.P → (roPoset Q_n).P` into
   `Q_n = treeProdPoset (roPoset (S.iters n).poset) ...`.
4. `towerRO_case1_tree_step`: transports `TowerRO S` to `TowerRO S'` via
   `IndExtTreeIso.towerRO_of_dense_roMap_tower`.
5. `IndExtState.step_tree`: full Case 1 Souslin-tree successor step on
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

/-! ### 1. `D0F.coneSubD0`: bounded formula for `cone Ω π α k ⊆ R` -/

/-- `D0F` formula expressing
`∃ α' ∈ Ω, (α' = α ∨ α' ∈ α) ∧ ∃ k' ∈ ω, down π α α' k = k' ∧ (α', k') ∈ R ∧ From Ω π R α'`
(free: `0 = Ω, 1 = π, 2 = R, 3 = α, 4 = k, 5 = ω`). -/
def D0F.coneSubD0 : D0F :=
  -- `bex 0` (`α'`): 0=α', 1=Ω, 2=π, 3=R, 4=α, 5=k, 6=ω
  -- `bex 6` (`k'`): 0=k', 1=α', 2=Ω, 3=π, 4=R, 5=α, 6=k, 7=ω
  D0F.bex 0 ((D0F.or (.eq 0 4) (.mem 0 4)).and
    (D0F.bex 6
      ((D0F.downRel.reindex fun | 0 => 3 | 1 => 5 | 2 => 1 | 3 => 6 | _ => 0).and
        ((D0F.pairMem 4 1 0).and
          (D0F.fromD0.reindex fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 7)))))

/-- For any `R ∈ regions W Ω π`, `D0F.coneSubD0` is equivalent to `cone Ω π α k ⊆ R`. -/
theorem D0F.eval_coneSubD0 {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π R α k : ZFSet.{u}} (hL : CaptureGuides.Levels W Ω π) (hΩ : Ω ∈ W)
    (hR : R ∈ regions W Ω π) (hα : α ∈ Ω) (hk : k ∈ ZFSet.omega.{u}) :
    D0F.coneSubD0.eval
      (envCons Ω (envCons π (envCons R (envCons α (envCons k (fun _ ↦ ZFSet.omega.{u})))))) ↔
      cone Ω π α k ⊆ R := by
  simp only [D0F.coneSubD0, D0F.eval, D0F.eval_or, D0F.eval_reindex,
    D0F.eval_pairMem, envCons_zero, envCons_succ]
  have hren1 : ∀ α' k',
      (envCons k' (envCons α' (envCons Ω (envCons π (envCons R (envCons α
        (envCons k (fun _ ↦ ZFSet.omega.{u})))))))) ∘
        (fun | 0 => 3 | 1 => 5 | 2 => 1 | 3 => 6 | _ => 0) =
      envCons π (envCons α (envCons α' (envCons k (fun _ ↦ k')))) := fun _ _ ↦ by
    funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
  have hren2 : ∀ α' k',
      (envCons k' (envCons α' (envCons Ω (envCons π (envCons R (envCons α
        (envCons k (fun _ ↦ ZFSet.omega.{u})))))))) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 7) =
      envCons Ω (envCons π (envCons R (envCons α' (fun _ ↦ ZFSet.omega.{u})))) := fun _ _ ↦ by
    funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
  have hdown_mem : ∀ α' k',
      (∃ g, ZFSet.pair (ZFSet.pair α α') g ∈ π ∧ ZFSet.pair k k' ∈ g) ↔
        ZFSet.pair k k' ∈ apply π (ZFSet.pair α α') := fun _ _ ↦ by
    rw [apply, ZFSet.mem_sUnion]
    exact ⟨fun ⟨g, hp, hlk⟩ ↦ ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hlk⟩,
      fun ⟨g, hg, hlk⟩ ↦ ⟨g, (ZFSet.mem_sep.mp hg).2, hlk⟩⟩
  have hord : ∀ {x}, x ∈ Ω → x.IsOrdinal := fun hx ↦ hL.ord hx
  constructor
  · rintro ⟨α', hα', hle, k', hk', hrel, hk'R, hfrom⟩
    rw [hren1, D0F.eval_downRel] at hrel; rw [hren2] at hfrom
    have hα'sub : α' ⊆ α := by
      rcases hle with rfl | hmem
      · exact fun _ h ↦ h
      · exact fun _ h ↦ (hord hα).isTransitive α' hmem h
    have hf := hL.func α hα α' hα' hα'sub
    have hkeq : CaptureGuides.down π α α' k = k' :=
      apply_eq_of_mem (isFunction_of_isFunc hf) ((hdown_mem _ _).mp hrel)
    have hfr := (D0F.eval_fromD0 hL hα').mp hfrom
    intro z hz
    obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨_, _, hαβ, hd⟩ := mem_cone.mp hz
    refine (hfr β hβ l hl).mpr ⟨hα'sub.trans hαβ, ?_⟩
    rw [← hL.comp β hβ α hα α' hα' hα'sub hαβ l hl, hd, hkeq]
    exact hk'R
  · intro hsub
    obtain ⟨_, _, α', hα', ⟨k₀, hk₀, hα'0⟩, hfrom⟩ := (mem_regions hΩ).mp hR
    have hαk_R : ZFSet.pair α k ∈ R := hsub (mem_cone.mpr ⟨hα, hk, fun _ h ↦ h, hL.refl α hα k hk⟩)
    have hα'sub : α' ⊆ α := ((hfrom α hα k hk).mp hαk_R).1
    have hα'_le : α' = α ∨ α' ∈ α := by
      rcases (hord hα').mem_or_subset (hord hα) with h | h
      · exact .inr h
      · exact .inl (ZFSet.ext fun x ↦ ⟨fun hx ↦ hα'sub hx, fun hx ↦ h hx⟩)
    let k' := CaptureGuides.down π α α' k
    have hf := hL.func α hα α' hα' hα'sub
    have hk'ω : k' ∈ ZFSet.omega.{u} := apply_mem_codomain hf hk
    have hk'R : ZFSet.pair α' k' ∈ R := ((hfrom α hα k hk).mp hαk_R).2
    refine ⟨α', hα', hα'_le, k', hk'ω, ?_, hk'R, ?_⟩
    · rw [hren1, D0F.eval_downRel]
      exact (hdown_mem α' k').mpr (pair_apply_mem (isFunction_of_isFunc hf)
        ((dom_eq_of_isFunc hf).symm ▸ hk))
    · rw [hren2]; exact (D0F.eval_fromD0 hL hα').mpr hfrom

/-! ### 2. Realizing any cone as a table entry below any condition -/

set_option linter.longDeclaration false in
/-- Below any condition `r ∈ P.P`, any tree node `(α, k)` yields an extension
`r' ≤ r` and an entry `e ∈ entries M.carrier true` such that `apply X e`
evaluates to `cone Ω π α k` in every `P`-generic containing `r'`. -/
theorem exists_entry_of_cone {M : CTM.{u}} {P : ForcingPoset M.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r α k : ZFSet.{u}} (hr : r ∈ P.P)
    (hα : α ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ r' ∈ P.P, P.Le r' r ∧ ∃ e ∈ entries M.carrier true,
      ∀ G, ∀ _hG : IsGeneric P G, r' ∈ G →
        val (normFilter P G) (apply X e) =
          cone (aleph1In M.carrier) (apply (val (normFilter P G) U) (aleph1In M.carrier)) α k := by
  classical
  let Q := normPoset P
  let Ω := aleph1In M.carrier
  -- Pick a `P`-generic containing `r` to find a guide index `η ∈ Ω` covering `(α, k)`.
  obtain ⟨G₀, hG₀, hrG₀⟩ := exists_generic M P hr
  have hG₀n := normFilter_generic hG₀
  obtain ⟨_, _, hPanel⟩ := (H.tree.data _ hG₀n).guides
  obtain ⟨η, hη, hsing_in⟩ := hPanel.covers α hα k hk
  -- Express `({k} : ZFSet) ∈ apply (guideAt Ω U η) α` as a `D0F` formula `ψ`.
  let ψ : D0F :=
    D0F.bex 1 (D0F.bex 0 (D0F.bex 0 (
      (D0F.isPair 2 3 0).and
      (D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (
        (D0F.isPair 2 8 0).and (D0F.mem 9 0))))))))
  let env_ψ : ℕ → ZFSet.{u} :=
    envCons (check Q.one η) (envCons U (envCons (check Q.one α) (fun _ ↦ check Q.one {k})))
  have hψ_mem : ∀ i, env_ψ i ∈ M.carrier := fun i ↦ by
    cases i with
    | zero => exact check_mem Q.one_mem (TransitiveModel.trans aleph1In_mem hη)
    | succ i => cases i with
      | zero => exact H.tree.mem
      | succ i => cases i with
        | zero => exact check_mem Q.one_mem (TransitiveModel.trans aleph1In_mem hα)
        | succ _ => exact check_mem Q.one_mem (singleton_mem (TransitiveModel.trans omega_mem hk))
  have hψ_name : ∀ i, IsName Q.P (env_ψ i) := fun i ↦ by
    cases i with
    | zero => exact isName_check Q.one_mem_P _
    | succ i => cases i with
      | zero => exact H.tree.isName
      | succ i => cases i with
        | zero => exact isName_check Q.one_mem_P _
        | succ _ => exact isName_check Q.one_mem_P _
  have hψ_eval : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G),
      ψ.eval (fun i ↦ val G (env_ψ i)) ↔
        ({k} : ZFSet.{u}) ∈ apply (guideAt Ω (val G U) η) α := by
    intro G hG
    have happ_res : apply (guideAt Ω (val G U) η) α = apply (apply (val G U) η) α := by
      unfold guideAt apply
      congr 1; ext s; simp only [ZFSet.mem_sep, mem_ran]
      constructor
      · rintro ⟨_, hp⟩; have h1 := (mem_restrict.mp hp).1; exact ⟨⟨α, h1⟩, h1⟩
      · rintro ⟨_, hp⟩
        have h1 := pair_mem_restrict.mpr ⟨hp, hα⟩
        exact ⟨⟨α, h1⟩, h1⟩
    rw [happ_res]
    simp only [ψ, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ, env_ψ,
      val_check hG.one_mem]
    constructor
    · rintro ⟨p1, hp1, u1, _, g, _, h1, p2, hp2, u2, _, s, _, h2, h3⟩
      have h1' : ZFSet.pair η g ∈ val G U := h1 ▸ hp1
      have h2' : ZFSet.pair α s ∈ g := h2 ▸ hp2
      exact (ZFSet.mem_sUnion.mpr ⟨s, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨α, h2'⟩, h2'⟩, h3⟩ :
        ({k} : ZFSet.{u}) ∈ apply g α) |> fun hm ↦ by
          have hg_in : g ∈ ZFSet.sep (fun y ↦ ZFSet.pair η y ∈ val G U) (ran (val G U)) :=
            ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨η, h1'⟩, h1'⟩
          rw [apply, ZFSet.mem_sUnion]
          exact ⟨s, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨α,
            ZFSet.mem_sUnion.mpr ⟨g, hg_in, h2'⟩⟩,
            ZFSet.mem_sUnion.mpr ⟨g, hg_in, h2'⟩⟩, h3⟩
    · intro hmem
      unfold apply at hmem
      obtain ⟨s, hs, hks⟩ := ZFSet.mem_sUnion.mp hmem
      obtain ⟨g, hg, hαsg⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_sep.mp hs).2
      have hηg : ZFSet.pair η g ∈ val G U := (ZFSet.mem_sep.mp hg).2
      let p1 := ZFSet.pair η g
      let u1 := ({η, g} : ZFSet.{u})
      let p2 := ZFSet.pair α s
      let u2 := ({α, s} : ZFSet.{u})
      exact ⟨p1, hηg, u1, by simp [p1, u1, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
        g, by simp [u1, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl,
        p2, hαsg, u2, by simp [p2, u2, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
        s, by simp [u2, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl, hks⟩
  obtain ⟨x₁, hx₁G₀, hfor₁⟩ := (D0F.truth_lemma hG₀n ψ hψ_mem hψ_name).mp
    ((hψ_eval hG₀n).mpr hsing_in)
  obtain ⟨x₂, hx₂G₀, hx₂r, hx₂1⟩ := hG₀n.directed ⟨r, hrG₀, rfl⟩ hx₁G₀
  obtain ⟨r', hr'G₀, rfl⟩ := hx₂G₀
  have hr'P := hG₀.subset hr'G₀
  have hr'r : P.Le r' r := (normPoset_le hr'P hr).mp hx₂r
  -- Build a `Q`-name `a_name` evaluating to `cone Ω π α k` when `normElem P.one r' ∈ G`,
  -- and to `nodes Ω` otherwise.
  have hQ_ex : ∀ G, ∀ hG : IsGeneric Q G,
      normElem P.one r' ∈ G →
        ({k} : ZFSet.{u}) ∈ apply (guideAt Ω (val G U) η) α := fun G hG hmem ↦
    (hψ_eval hG).mp ((D0F.truth_lemma hG ψ hψ_mem hψ_name).mpr ⟨normElem P.one r', hmem,
      hfor₁.mono hx₂1⟩)
  -- Express `cone` membership as a `D0F` formula `φ_nd`
  -- (free: `0 = Ω, 1 = U, 2 = (β, α), 3 = (l, k)`).
  let φ_nd : D0F :=
    D0F.bex 1 (D0F.bex 0 (D0F.bex 0 (
      (D0F.isPair 2 3 0).and
      (D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (
        (D0F.isPair 2 8 0).and (D0F.mem 9 0))))))))
  let env_nd (β l : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    envCons (check Q.one Ω) (envCons U (envCons (check Q.one (ZFSet.pair β α))
      (fun _ ↦ check Q.one (ZFSet.pair l k))))
  have hnd_eval : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {β l : ZFSet.{u}},
      β ∈ Ω → α ⊆ β → l ∈ ZFSet.omega.{u} →
      (φ_nd.eval (fun i ↦ val G (env_nd β l i)) ↔
        ZFSet.pair β l ∈ cone Ω (apply (val G U) Ω) α k) := by
    intro G hG β l hβ hαβ hl
    have hL := (H.tree.system hG).levels
    rw [mem_cone]
    simp only [φ_nd, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ, env_nd,
      val_check hG.one_mem, hβ, hl, hαβ, true_and]
    constructor
    · rintro ⟨p1, hp1, u1, _, π, _, h1, p2, hp2, u2, _, f, _, h2, h3⟩
      have hm : ZFSet.pair l k ∈ apply (apply (val G U) Ω) (ZFSet.pair β α) := by
        have h1' : ZFSet.pair Ω π ∈ val G U := h1 ▸ hp1
        have h2' : ZFSet.pair (ZFSet.pair β α) f ∈ π := h2 ▸ hp2
        have hπ_in : π ∈ ZFSet.sep (fun y ↦ ZFSet.pair Ω y ∈ val G U) (ran (val G U)) :=
          ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨Ω, h1'⟩, h1'⟩
        rw [apply, ZFSet.mem_sUnion]
        exact ⟨f, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨π, hπ_in, h2'⟩⟩,
          ZFSet.mem_sUnion.mpr ⟨π, hπ_in, h2'⟩⟩, h3⟩
      exact apply_eq_of_mem (isFunction_of_isFunc (hL.func β hβ α hα hαβ)) hm
    · intro hd
      have hm : ZFSet.pair l k ∈ apply (apply (val G U) Ω) (ZFSet.pair β α) := by
        have hf := hL.func β hβ α hα hαβ
        rw [← hd]
        exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hl)
      unfold apply at hm
      obtain ⟨f, hf, hlk⟩ := ZFSet.mem_sUnion.mp hm
      obtain ⟨π, hπ, hbf⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_sep.mp hf).2
      have hΩπ : ZFSet.pair Ω π ∈ val G U := (ZFSet.mem_sep.mp hπ).2
      let p1 := ZFSet.pair Ω π; let u1 := ({Ω, π} : ZFSet.{u})
      let p2 := ZFSet.pair (ZFSet.pair β α) f; let u2 := ({ZFSet.pair β α, f} : ZFSet.{u})
      exact ⟨p1, hΩπ, u1, by simp [p1, u1, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
        π, by simp [u1, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl,
        p2, hbf, u2, by simp [p2, u2, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
        f, by simp [u2, ZFSet.mem_insert_iff, ZFSet.mem_singleton], rfl, hlk⟩
  have h1eq : Q.one = ∅ := normPoset_one P
  have hck_def : Definable2 M.carrier fun y x ↦ y = check Q.one x := by
    rw [h1eq]; exact PartitionPromise.definable_check
  have hfd_raw := D0F.definable_forces Q Q.P_mem Q.le_mem Q.one_mem φ_nd
  have hfd : Definable3 M.carrier fun ba lk x ↦
      φ_nd.Forces Q x (envCons (check Q.one Ω)
        (envCons U (envCons (check Q.one ba) (fun _ ↦ check Q.one lk)))) := by
    have h1m := Q.one_mem; have hΩm : Ω ∈ M.carrier := aleph1In_mem
    have hcΩm : check Q.one Ω ∈ M.carrier := check_mem h1m hΩm
    have hUm := H.tree.mem
    have hre : DefinablePred M.carrier fun ρ ↦
        φ_nd.Forces Q (ρ (2 + 1 + 1 + 1 + 1))
          (envCons (ρ (0 + 1 + 1 + 1))
            (envCons (ρ (0 + 1 + 1)) (envCons (ρ (0 + 1)) (fun _ ↦ ρ 0)))) :=
      hfd_raw.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)
    exact (by zfdef [hck_def, hre] : DefinablePred M.carrier fun ρ ↦
      ∃ cΩ ∈ M.carrier, cΩ = check Q.one Ω ∧ ∃ u ∈ M.carrier, u = U ∧
      ∃ cba ∈ M.carrier, cba = check Q.one (ρ 0) ∧ ∃ clk ∈ M.carrier, clk = check Q.one (ρ 1) ∧
      φ_nd.Forces Q (ρ 2) (envCons cΩ (envCons u (envCons cba (fun _ ↦ clk))))).of_iff
      fun ρ hρ ↦ ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, hf⟩ ↦ by
          dsimp only; rw [← h1, ← h2, ← h3, ← h4]; exact hf,
        fun hf ↦ ⟨_, hcΩm, rfl, _, hUm, rfl, _, check_mem h1m (hρ 0), rfl,
          _, check_mem h1m (hρ 1), rfl, hf⟩⟩
  let C_nd := dom (check Q.one (nodes Ω))
  have hΩm : Ω ∈ M.carrier := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hCnd_m : C_nd ∈ M.carrier := dom_mem (check_mem Q.one_mem (nodes_mem hΩm))
  have hmem_Cnd : ∀ c, c ∈ C_nd ↔
      ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, c = check Q.one (ZFSet.pair β l) := by
    intro c; rw [mem_dom]; constructor
    · rintro ⟨x, hx⟩
      obtain ⟨bl, hbl, he⟩ := mem_check.mp hx
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp hbl
      exact ⟨β, hβ, l, hl, rfl⟩
    · rintro ⟨β, hβ, l, hl, rfl⟩
      exact ⟨Q.one, mem_check.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hβ, hl⟩, rfl⟩⟩
  let a_name := ZFSet.pairSep (fun c x ↦
    ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, c = check Q.one (ZFSet.pair β l) ∧
      ((Q.Le x (normElem P.one r') ∧ α ⊆ β ∧ φ_nd.Forces Q x (env_nd β l)) ∨
        ¬ Q.Compat x (normElem P.one r'))) C_nd Q.P
  have ha_mem : a_name ∈ M.carrier := by
    have _ : normElem P.one r' ∈ M.carrier :=
      TransitiveModel.trans Q.P_mem (mem_normDom.mpr ⟨r', hr'P, rfl⟩)
    have _ : α ∈ M.carrier := TransitiveModel.trans hΩm hα
    have _ : k ∈ M.carrier := TransitiveModel.trans hωm hk
    have hle := CapturePatterns.le_def Q
    have hcp := compat_def Q
    exact pairSep_mem (by zfdef [hck_def, hfd, hle, hcp]) hCnd_m Q.P_mem
  have ha_name : IsName Q.P a_name := isName_iff.mpr fun z hz ↦ by
    obtain ⟨c, hc, x, hx, he⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨β, _, l, _, rfl⟩ := (hmem_Cnd c).mp hc
    exact ⟨_, x, he, hx, isName_check Q.one_mem_P _⟩
  have ha_val : ∀ G, ∀ hG : IsGeneric Q G,
      val G a_name =
        if normElem P.one r' ∈ G then cone Ω (apply (val G U) Ω) α k else nodes Ω := by
    intro G hG
    by_cases hmem : normElem P.one r' ∈ G
    · rw [ite_eq_left hmem]; ext z; rw [Forcing.mem_val]; constructor
      · rintro ⟨c, x, hcx, hxG, rfl⟩
        obtain ⟨_, _, β, hβ, l, hl, rfl, ⟨_, hαβ, hfor⟩ | hnc⟩ := Filling.pair_mem_pairSep.mp hcx
        · rw [val_check hG.one_mem]
          have hmem_e : ∀ i, env_nd β l i ∈ M.carrier := fun i ↦ by
            rcases i with _ | _ | _ | _
            · exact check_mem Q.one_mem hΩm
            · exact H.tree.mem
            · exact check_mem Q.one_mem
                (pair_mem (TransitiveModel.trans hΩm hβ) (TransitiveModel.trans hΩm hα))
            · exact check_mem Q.one_mem
                (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
          have hn_e : ∀ i, IsName Q.P (env_nd β l i) := fun i ↦ by
            rcases i with _ | _ | _ | _
            · exact isName_check Q.one_mem_P _
            · exact H.tree.isName
            · exact isName_check Q.one_mem_P _
            · exact isName_check Q.one_mem_P _
          exact (hnd_eval hG hβ hαβ hl).mp
            ((D0F.truth_lemma hG φ_nd hmem_e hn_e).mpr ⟨x, hxG, hfor⟩)
        · obtain ⟨w, hwG, hwx, hwr⟩ := hG.directed hxG hmem
          exact (hnc ⟨w, hG.subset hwG, hwx, hwr⟩).elim
      · intro hz
        obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
        obtain ⟨_, _, hαβ, _⟩ := mem_cone.mp hz
        have hmem_e : ∀ i, env_nd β l i ∈ M.carrier := fun i ↦ by
          rcases i with _ | _ | _ | _
          · exact check_mem Q.one_mem hΩm
          · exact H.tree.mem
          · exact check_mem Q.one_mem
              (pair_mem (TransitiveModel.trans hΩm hβ) (TransitiveModel.trans hΩm hα))
          · exact check_mem Q.one_mem
              (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
        have hn_e : ∀ i, IsName Q.P (env_nd β l i) := fun i ↦ by
          rcases i with _ | _ | _ | _
          · exact isName_check Q.one_mem_P _
          · exact H.tree.isName
          · exact isName_check Q.one_mem_P _
          · exact isName_check Q.one_mem_P _
        obtain ⟨x, hxG, hfor⟩ := (D0F.truth_lemma hG φ_nd hmem_e hn_e).mp
          ((hnd_eval hG hβ hαβ hl).mpr hz)
        obtain ⟨w, hwG, hwx, hwr⟩ := hG.directed hxG hmem
        exact ⟨check Q.one (ZFSet.pair β l), w,
          Filling.pair_mem_pairSep.mpr ⟨(hmem_Cnd _).mpr ⟨β, hβ, l, hl, rfl⟩,
            hG.subset hwG, β, hβ, l, hl, rfl, .inl ⟨hwr, hαβ, hfor.mono hwx⟩⟩,
          hwG, val_check hG.one_mem _⟩
    · rw [ite_eq_right hmem]; ext z; rw [Forcing.mem_val]; constructor
      · rintro ⟨c, x, hcx, hxG, rfl⟩
        obtain ⟨_, _, β, hβ, l, hl, rfl, _⟩ := Filling.pair_mem_pairSep.mp hcx
        rw [val_check hG.one_mem]; exact node_iff.mpr ⟨hβ, hl⟩
      · intro hz
        obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp hz
        let D := ZFSet.sep
          (fun x ↦ Q.Le x (normElem P.one r') ∨ ¬ Q.Compat x (normElem P.one r')) Q.P
        have hDm : D ∈ M.carrier := by
          have _ : normElem P.one r' ∈ M.carrier :=
            TransitiveModel.trans Q.P_mem (mem_normDom.mpr ⟨r', hr'P, rfl⟩)
          exact sep_mem_of_definable
            (by zfdef [CapturePatterns.le_def Q, compat_def Q]) Q.P_mem
        obtain ⟨x, hxG, hxD⟩ := hG.meets_dense D hDm fun q hq ↦ by
          by_cases hc : Q.Compat q (normElem P.one r')
          · obtain ⟨w, hw, hwq, hwr⟩ := hc
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwr⟩, hwq⟩
          · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, Q.le_refl q hq⟩
        rcases (ZFSet.mem_sep.mp hxD).2 with hle | hnc
        · exact (hmem (hG.upward hxG (mem_normDom.mpr ⟨r', hr'P, rfl⟩) hle)).elim
        · exact ⟨check Q.one (ZFSet.pair β l), x,
            Filling.pair_mem_pairSep.mpr ⟨(hmem_Cnd _).mpr ⟨β, hβ, l, hl, rfl⟩,
              hG.subset hxG, β, hβ, l, hl, rfl, .inr hnc⟩,
            hxG, val_check hG.one_mem _⟩
  have hglobal := H.global hη ⟨ha_mem, ha_name⟩ fun G hG ↦ by
    rw [ha_val G hG]
    by_cases hmem : normElem P.one r' ∈ G
    · rw [ite_eq_left hmem]
      have hL := (H.tree.system hG).levels
      have hΩ_g : Ω ∈ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem hΩm
      have hπ_g : apply (val G U) Ω ∈ (M.extend Q hG).carrier := hL.mem
      refine ⟨(mem_regions hΩ_g).mpr ⟨cone_mem hΩ_g hπ_g (TransitiveModel.trans hΩ_g hα)
          (TransitiveModel.trans (subset_genericExtension Q hG.one_mem hωm) hk),
        fun z hz ↦ by
          obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          exact node_iff.mpr ⟨hβ, hl⟩,
        α, hα, ⟨k, hk, mem_cone.mpr ⟨hα, hk, fun _ h ↦ h, hL.refl α hα k hk⟩⟩,
        fun β hβ l hl ↦ by
          rw [mem_cone, mem_cone]
          constructor
          · rintro ⟨-, -, hαβ, hd⟩
            exact ⟨hαβ, hα, hL.letter hβ hα hαβ hl, fun _ h ↦ h,
              by rw [hL.refl α hα _ (hL.letter hβ hα hαβ hl)]; exact hd⟩
          · rintro ⟨hαβ, -, -, -, hd⟩
            rw [hL.refl α hα _ (hL.letter hβ hα hαβ hl)] at hd
            exact ⟨hβ, hl, hαβ, hd⟩⟩,
        marks_cone hL hα hk (hQ_ex G hG hmem)⟩
    · rw [ite_eq_right hmem]; exact (H.tree.data _ hG).top hη
  obtain ⟨ξ, hξ, heq_g⟩ := hglobal
  refine ⟨r', hr'P, hr'r, ZFSet.pair η ξ, mem_entries.mpr ⟨hη, hξ⟩, fun G hG hr'G ↦ ?_⟩
  have h := heq_g _ (normFilter_generic hG)
  rw [ha_val _ (normFilter_generic hG), ite_eq_left ⟨r', hr'G, rfl⟩] at h
  exact h

end TopologyByExample.Forcing.CaptureWideModels
