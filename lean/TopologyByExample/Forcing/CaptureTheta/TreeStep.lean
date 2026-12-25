/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerStep
public import TopologyByExample.Forcing.CaptureTheta.PullName
public import TopologyByExample.Forcing.CaptureBranch.Fixed
public import TopologyByExample.Forcing.CaptureBranch.High
public import TopologyByExample.Forcing.CaptureIteration.Formula
public import TopologyByExample.Forcing.CaptureBorelStep.BuildTable

/-!
# Case 1 Souslin tree step on `StrongThetaTower`

Unlike `StrongThetaTower.prod_fixed` (which multiplies every level by a ground
poset `R`), in a wide iteration the Souslin tree `S` at cut `i` lives in the
extension `M[G₀]` by the base order `P₀ = T.order 0` (given as a `P₀`-name
`π_name` for a functional `CaptureGuides.Levels` map on `Ω = aleph1In M.carrier`).

Because the cones `cone Ω π α k` are indexed by **ground** pairs
`(α, k) ∈ Ω × ω`, we define the combined forcing directly on ground pairs
`(p, s) ∈ (T.order n).P × insert ∅ (nodes Ω)`:

1. `LevelData`: bundles `CaptureGuides.Levels` with `IsFunction π` and domain
   coverage on `{ (β, α) ∈ Ω × Ω | α ⊆ β }`.
2. `downRelReq` and `coneBelowReq`: uniform first-order requirements for
   `down π β α l = k` and `∃ R ∈ D, cone Ω π α k ⊆ R`.
3. `treeProdPoset`: forcing order on `(T.order n).P × insert ∅ (nodes Ω)`
   ordered by `q ≤ p` and `apply (T.forget 0 n) q` forcing `s ≤ t` in the tree.
4. `treeProd_ccc`: `HasCCC` via `CaptureWide.possible` and `CaptureBranch.Tall.ccc`.
5. `treeProd_fst_generic`, `treeProd_snd_generic`, `treeProd_extension`:
   two-step decomposition into `T.order n` followed by `CaptureBranch.order L`.
6. `hasProjection_treeProd_left`: projecting `treeProdPoset` along `T.forget n k`.
7. `StrongThetaTower.tree_step`: constructs a complete `StrongThetaTower M X`
   for `Θ_{i+1, n} = treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureGuides CaptureBranch CaptureIteration

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X π_name : ZFSet.{u}}

/-- A `Levels` map packaged with its function-graph properties so that
`down π β α l = k` matches the uniform relation `downRelReq`. -/
structure LevelData (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π : ZFSet.{u}) : Prop
    extends Levels V Ω π where
  /-- `π` is a function graph. -/
  fn : IsFunction π
  /-- Every ordered pair `(β, α)` with `α ⊆ β` belongs to `dom π`. -/
  domain : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → ZFSet.pair β α ∈ dom π

/-- Explicit `LevelData` lift to a larger transitive model preserving `L.height`. -/
theorem LevelData.lift_of_height {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {Ω π : ZFSet.{u}} (hsub : V ⊆ W) (hΩ : Ω = aleph1In W ∨ Ω = {∅})
    (L : LevelData V Ω π) : LevelData W Ω π where
  height := hΩ
  mem := hsub L.mem
  func := L.func
  onto := L.onto
  refl := L.refl
  comp := L.comp
  fn := L.fn
  domain := L.domain

/-- The ground domain `insert ∅ (nodes Ω)` of tree cones plus a formal top `∅`. -/
def treeDom (Ω : ZFSet.{u}) : ZFSet.{u} :=
  insert ∅ (nodes Ω)

/-- `treeDom Ω` belongs to `V` when `Ω ∈ V`. -/
theorem treeDom_mem {V : Set ZFSet.{u}} [TransitiveModel V] {Ω : ZFSet.{u}} (hΩ : Ω ∈ V) :
    treeDom Ω ∈ V :=
  insert_mem (empty_mem V) (nodes_mem hΩ)

/-- Helper: `ZFSet.pair α k ≠ ∅`. -/
theorem pair_ne_empty (α k : ZFSet.{u}) : ZFSet.pair α k ≠ ∅ := by
  intro h
  have hm : ({α} : ZFSet.{u}) ∈ ZFSet.pair α k := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [h] at hm
  exact ZFSet.notMem_empty _ hm

/-- Every cone is strictly contained in `nodes Ω` (needs zero extra hypotheses). -/
theorem not_nodes_sub_cone {V : Set ZFSet.{u}} [TransitiveModel V] {Ω π α k : ZFSet.{u}}
    (L : Levels V Ω π) : ¬ (nodes Ω ⊆ cone Ω π α k) := by
  intro hsub
  obtain ⟨-, -, hα0, h0⟩ := mem_cone.mp (hsub (node_iff.mpr ⟨L.zero, zfNat_mem_omega 0⟩))
  obtain ⟨-, -, -, h1⟩ := mem_cone.mp (hsub (node_iff.mpr ⟨L.zero, zfNat_mem_omega 1⟩))
  have hα : α = ∅ := ZFSet.ext fun x ↦ ⟨fun hx ↦ (ZFSet.notMem_empty _ (hα0 hx)).elim,
    fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  subst hα
  rw [L.refl ∅ L.zero _ (zfNat_mem_omega 0)] at h0
  rw [L.refl ∅ L.zero _ (zfNat_mem_omega 1)] at h1
  exact (by intro h; have := zfNat_injective h; omega : zfNat.{u} 0 ≠ zfNat 1)
    (h0.trans h1.symm)

/-- Uniform first-order requirement expressing that `π` contains a pair
`((β, α), f)` with `lk ∈ f` (for `LevelData`, this is `down π β α l = k`). -/
def downRelReq : Requirement.{u} where
  test := fun V _ π β α lk ↦
    ∃ f ∈ V, ZFSet.pair (ZFSet.pair β α) f ∈ π ∧ lk ∈ f
  uniform := by uform

/-- For a valid `LevelData V Ω π`, `downRelReq.test` matches `down π β α l = k`. -/
theorem downRelReq_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {Ω π β α l k : ZFSet.{u}} (L : LevelData V Ω π)
    (hβ : β ∈ Ω) (hα : α ∈ Ω) (hαβ : α ⊆ β) (hl : l ∈ ZFSet.omega.{u}) :
    downRelReq.test V π β α (ZFSet.pair l k) ↔ down π β α l = k := by
  have hf := L.func β hβ α hα hαβ
  have hmem_f : ZFSet.pair (ZFSet.pair β α) (apply π (ZFSet.pair β α)) ∈ π :=
    pair_apply_mem L.fn (L.domain β hβ α hα hαβ)
  have hfm : apply π (ZFSet.pair β α) ∈ V :=
    TransitiveModel.trans (ran_mem L.mem) (mem_ran.mpr ⟨_, hmem_f⟩)
  constructor
  · rintro ⟨f, -, hpf, hlk⟩
    have heq : f = apply π (ZFSet.pair β α) :=
      L.fn.2 (ZFSet.pair β α) f (apply π (ZFSet.pair β α)) hpf hmem_f
    rw [heq] at hlk
    exact apply_eq_of_mem (isFunction_of_isFunc hf) hlk
  · intro heq
    refine ⟨apply π (ZFSet.pair β α), hfm, hmem_f, ?_⟩
    rw [← heq]
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hl)

/-- Uniform requirement: `D` contains a valid region `R ∈ regions V Ω π`
containing `cone Ω π α k` (with `ΩD = ZFSet.pair Ω D`). -/
def coneBelowReq : Requirement.{u} where
  test := fun V _ π ΩD α k ↦
    ∃ Ω ∈ V, ∃ D ∈ V, ΩD = ZFSet.pair Ω D ∧
    ∃ R ∈ D, (∀ w ∈ R, ∃ β' ∈ Ω, ∃ l' ∈ ZFSet.omega.{u}, w = ZFSet.pair β' l') ∧
      (∃ α₀ ∈ Ω, (∃ k₀ ∈ ZFSet.omega.{u}, ZFSet.pair α₀ k₀ ∈ R) ∧
        ∀ β ∈ Ω, ∀ l ∈ ZFSet.omega.{u},
          ZFSet.pair β l ∈ R ↔ α₀ ⊆ β ∧
            ∃ f ∈ V, ZFSet.pair (ZFSet.pair β α₀) f ∈ π ∧
              ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair l m ∈ f ∧ ZFSet.pair α₀ m ∈ R) ∧
      ∀ β ∈ Ω, ∀ l ∈ ZFSet.omega.{u}, α ⊆ β →
        (∃ f ∈ V, ZFSet.pair (ZFSet.pair β α) f ∈ π ∧ ZFSet.pair l k ∈ f) →
        ZFSet.pair β l ∈ R
  uniform := by uform

/-- For a valid `LevelData V Ω π`, `coneBelowReq.test` holds iff some
`R ∈ D ∩ (CaptureBranch.order L.toLevels).P` contains `cone Ω π α k`. -/
theorem coneBelowReq_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {Ω π D α k : ZFSet.{u}} (L : LevelData V Ω π)
    (hD : D ∈ V) (hα : α ∈ Ω) :
    coneBelowReq.test V π (ZFSet.pair Ω D) α k ↔
      ∃ R ∈ D, R ∈ (CaptureBranch.order L.toLevels).P ∧ cone Ω π α k ⊆ R := by
  constructor
  · rintro ⟨Ω', -, D', -, hpair, R, hRD, hsubN, ⟨α₀, hα₀, hne, hfrom⟩, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hsubN' : R ⊆ ZFSet.prod Ω ZFSet.omega.{u} := fun w hw ↦ by
      obtain ⟨β', hβ', l', hl', rfl⟩ := hsubN w hw
      exact ZFSet.pair_mem_prod.mpr ⟨hβ', hl'⟩
    refine ⟨R, hRD, (mem_order L.toLevels).mpr
      ⟨TransitiveModel.trans hD hRD, hsubN', α₀, hα₀, hne, fun β hβ l hl ↦ ?_⟩, fun z hz ↦ ?_⟩
    · refine (hfrom β hβ l hl).trans (and_congr_right fun hα₀β ↦ ?_)
      constructor
      · rintro ⟨f, hfm, hpf, m, -, hlm, hmR⟩
        have heq : m = down π β α₀ l :=
          ((downRelReq_iff L hβ hα₀ hα₀β hl).mp ⟨f, hfm, hpf, hlm⟩).symm
        exact heq ▸ hmR
      · intro hdownR
        obtain ⟨f, hfm, hpf, hlm⟩ :=
          (downRelReq_iff L hβ hα₀ hα₀β hl).mpr (rfl : down π β α₀ l = down π β α₀ l)
        exact ⟨f, hfm, hpf, down π β α₀ l, (L.toLevels.letter hβ hα₀ hα₀β hl), hlm, hdownR⟩
    · obtain ⟨β, hβ, l, hl, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨-, -, hαβ, hdown⟩ := mem_cone.mp hz
      exact hsub β hβ l hl hαβ ((downRelReq_iff L hβ hα hαβ hl).mpr hdown)
  · rintro ⟨R, hRD, hRP, hsub⟩
    obtain ⟨-, hsubN, α₀, hα₀, hne, hfrom⟩ := (mem_order L.toLevels).mp hRP
    have hsubN' : ∀ w ∈ R, ∃ β' ∈ Ω, ∃ l' ∈ ZFSet.omega.{u}, w = ZFSet.pair β' l' :=
      fun w hw ↦ ZFSet.mem_prod.mp (hsubN hw)
    refine ⟨Ω, L.indices, D, hD, rfl, R, hRD, hsubN', ⟨α₀, hα₀, hne, fun β hβ l hl ↦ ?_⟩,
      fun β hβ l hl hαβ hrel ↦ ?_⟩
    · refine (hfrom β hβ l hl).trans (and_congr_right fun hα₀β ↦ ?_)
      constructor
      · intro hdownR
        obtain ⟨f, hfm, hpf, hlm⟩ :=
          (downRelReq_iff L hβ hα₀ hα₀β hl).mpr (rfl : down π β α₀ l = down π β α₀ l)
        exact ⟨f, hfm, hpf, down π β α₀ l, L.toLevels.letter hβ hα₀ hα₀β hl, hlm, hdownR⟩
      · rintro ⟨f, hfm, hpf, m, -, hlm, hmR⟩
        have heq : m = down π β α₀ l :=
          ((downRelReq_iff L hβ hα₀ hα₀β hl).mp ⟨f, hfm, hpf, hlm⟩).symm
        exact heq ▸ hmR
    · exact hsub (mem_cone.mpr ⟨hβ, hl, hαβ, (downRelReq_iff L hβ hα hαβ hl).mp hrel⟩)

/-- Canonical check name using `P.one` as condition. -/
theorem checkName_one {P : ForcingPoset M.carrier} {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    Name P (check P.one a) :=
  ⟨check_mem P.one_mem ha, isName_check P.one_mem_P a⟩

/-- Helper: `DefTerm` for `x ↦ check one x`. -/
private theorem checkOne_term {V : Set ZFSet.{u}} [TransitiveModel V]
    {one : ZFSet.{u}} (ho : one ∈ V)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V (fun ρ ↦ check one (t ρ)) :=
  ⟨fun ρ hρ ↦ check_mem ho (ht.mem ρ hρ),
    (DefinablePred.ex'
     (P := fun x σ ↦ x = t (fun n ↦ σ (n + 1)) ∧ σ 0 = check one x)
     (ht.shift.graph.and
       (((definable2_check (M := V) ho).reindex (fun n ↦ Nat.casesOn n 0 (fun _ ↦ 1))).of_iff
         fun _ _ ↦ Iff.rfl))).of_iff fun ρ hρ ↦
     ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
       fun h ↦ ⟨t (fun n ↦ ρ (n + 1)), ht.mem _ (fun i ↦ hρ (i + 1)), rfl, h⟩⟩⟩

/-- Ordering on `treeDom (aleph1In M.carrier)` induced by a `P₀`-condition `p₀`
forcing `downRelReq`. -/
def treeNodeLe (M : CTM.{u}) (P₀ : ForcingPoset M.carrier) (π_name : ZFSet.{u})
    (p₀ s t : ZFSet.{u}) : Prop :=
  t = ∅ ∨
  ∃ β ∈ aleph1In M.carrier, ∃ l ∈ ZFSet.omega.{u},
  ∃ α ∈ aleph1In M.carrier, ∃ k ∈ ZFSet.omega.{u},
    s = ZFSet.pair β l ∧ t = ZFSet.pair α k ∧ α ⊆ β ∧
    downRelReq.Forced M.carrier P₀.P P₀.le p₀ π_name
      (check P₀.one β) (check P₀.one α) (check P₀.one (ZFSet.pair l k))

/-- Definability of `treeNodeLe` in `M.carrier`. -/
theorem def_treeNodeLe (P₀ : ForcingPoset M.carrier) (hπm : π_name ∈ M.carrier) :
    Definable3 M.carrier (treeNodeLe M P₀ π_name) := by
  have hΩ := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have h0m := empty_mem M.carrier
  have hPm := P₀.P_mem
  have hlem := P₀.le_mem
  have hf : DefinablePred M.carrier fun ρ ↦
      downRelReq.Forced M.carrier P₀.P P₀.le (ρ 0) π_name
        (check P₀.one (ρ 1)) (check P₀.one (ρ 2)) (check P₀.one (ρ 3)) :=
    downRelReq.forced_term (V := M.carrier)
      (.const hPm) (.const hlem) (.var 0) (.const hπm)
      (checkOne_term P₀.one_mem (.var 1)) (checkOne_term P₀.one_mem (.var 2))
      (checkOne_term P₀.one_mem (.var 3))
  have htop : Definable3 M.carrier fun _ _ t ↦ t = ∅ := by zfdef
  have hne : Definable3 M.carrier fun p₀ s t ↦
      ∃ β ∈ aleph1In M.carrier, ∃ l ∈ ZFSet.omega.{u},
      ∃ α ∈ aleph1In M.carrier, ∃ k ∈ ZFSet.omega.{u},
      ∃ lk ∈ M.carrier, lk = ZFSet.pair l k ∧
        s = ZFSet.pair β l ∧ t = ZFSet.pair α k ∧ α ⊆ β ∧
        downRelReq.Forced M.carrier P₀.P P₀.le p₀ π_name
          (check P₀.one β) (check P₀.one α) (check P₀.one lk) := by
    have hf' : DefinablePred M.carrier fun ρ ↦
        downRelReq.Forced M.carrier P₀.P P₀.le (ρ 5) π_name
          (check P₀.one (ρ 4)) (check P₀.one (ρ 2)) (check P₀.one (ρ 0)) :=
      hf.reindex (fun | 0 => 5 | 1 => 4 | 2 => 2 | _ => 0)
    zfdef [hf']
  exact (htop.or hne).of_iff fun ρ _ ↦ by
    refine or_congr_right ?_
    constructor
    · rintro ⟨β, hβ, l, hl, α, hα, k, hk, _, -, rfl, hs, ht, hsub, hf'⟩
      exact ⟨β, hβ, l, hl, α, hα, k, hk, hs, ht, hsub, hf'⟩
    · rintro ⟨β, hβ, l, hl, α, hα, k, hk, hs, ht, hsub, hf'⟩
      exact ⟨β, hβ, l, hl, α, hα, k, hk, ZFSet.pair l k,
        pair_mem (TransitiveModel.trans hω hl) (TransitiveModel.trans hω hk),
        rfl, hs, ht, hsub, hf'⟩

/-- `treeNodeLe` is monotone in the forcing condition `p₀`. -/
theorem treeNodeLe_mono {P₀ : ForcingPoset M.carrier} {p₀ q₀ s t : ZFSet.{u}}
    (hπn : Name P₀ π_name) (hq₀ : q₀ ∈ P₀.P) (hle : P₀.Le q₀ p₀)
    (h : treeNodeLe M P₀ π_name p₀ s t) :
    treeNodeLe M P₀ π_name q₀ s t := by
  rcases h with rfl | ⟨β, hβ, l, hl, α, hα, k, hk, hs, ht, hsub, hf⟩
  · exact .inl rfl
  · have hΩm := aleph1In_mem (M := M.carrier)
    have hωm := omega_mem (M := M.carrier)
    have hβN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hβ)
    have hαN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hα)
    have hlkN := checkName_one (P := P₀)
      (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
    refine .inr ⟨β, hβ, l, hl, α, hα, k, hk, hs, ht, hsub, ?_⟩
    rw [downRelReq.forced_iff hπn hβN hαN hlkN hq₀]
    intro G₀ hG₀ hqG₀
    exact (downRelReq.forced_iff hπn hβN hαN hlkN hle.mem_right).mp hf G₀ hG₀
      (hG₀.upward hqG₀ hle.mem_right hle)

/-- `treeNodeLe` is reflexive for any `p₀ ∈ P₀.P` and `s ∈ treeDom Ω`. -/
theorem treeNodeLe_refl {P₀ : ForcingPoset M.carrier} {p₀ s : ZFSet.{u}}
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hp₀ : p₀ ∈ P₀.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
    treeNodeLe M P₀ π_name p₀ s s := by
  rcases ZFSet.mem_insert_iff.mp hs with rfl | hn
  · exact .inl rfl
  · obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hn
    have hΩm := aleph1In_mem (M := M.carrier)
    have hωm := omega_mem (M := M.carrier)
    have hαN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hα)
    have hkkN := checkName_one (P := P₀)
      (pair_mem (TransitiveModel.trans hωm hk) (TransitiveModel.trans hωm hk))
    refine .inr ⟨α, hα, k, hk, α, hα, k, hk, rfl, rfl, fun _ h ↦ h, ?_⟩
    rw [downRelReq.forced_iff hπn hαN hαN hkkN hp₀]
    intro G₀ hG₀ _
    rw [show val G₀ (check P₀.one α) = α from val_check hG₀.one_mem α,
        show val G₀ (check P₀.one (ZFSet.pair k k)) = ZFSet.pair k k from
          val_check hG₀.one_mem (ZFSet.pair k k)]
    have hL := hlev G₀ hG₀
    exact (downRelReq_iff hL hα hα (fun _ h ↦ h) hk).mpr (hL.refl α hα k hk)

/-- `treeNodeLe` is transitive under `LevelData` composition. -/
theorem treeNodeLe_trans {P₀ : ForcingPoset M.carrier} {r₀ q₀ p₀ s t u : ZFSet.{u}}
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hr₀ : r₀ ∈ P₀.P) (h_rq : P₀.Le r₀ q₀) (h_rp : P₀.Le r₀ p₀)
    (h1 : treeNodeLe M P₀ π_name q₀ s t) (h2 : treeNodeLe M P₀ π_name p₀ t u) :
    treeNodeLe M P₀ π_name r₀ s u := by
  rcases h2 with rfl | ⟨α, hα, k, hk, γ, hγ, m, hm, ht, hu, hγα, hf2⟩
  · exact .inl rfl
  · rcases h1 with ht0 | ⟨β, hβ, l, hl, α', hα', k', hk', hs, ht', hα'β, hf1⟩
    · exact (pair_ne_empty α k (ht.symm.trans ht0)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ht.symm.trans ht')
      have hΩm := aleph1In_mem (M := M.carrier)
      have hωm := omega_mem (M := M.carrier)
      have hβN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hβ)
      have hαN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hα)
      have hγN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hγ)
      have hlkN := checkName_one (P := P₀)
        (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
      have hkmN := checkName_one (P := P₀)
        (pair_mem (TransitiveModel.trans hωm hk) (TransitiveModel.trans hωm hm))
      have hlmN := checkName_one (P := P₀)
        (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hm))
      refine .inr ⟨β, hβ, l, hl, γ, hγ, m, hm, hs, hu, fun _ hx ↦ hα'β (hγα hx), ?_⟩
      rw [downRelReq.forced_iff hπn hβN hγN hlmN hr₀]
      intro G₀ hG₀ hrG₀
      have hL := hlev G₀ hG₀
      have hd1 : down (val G₀ π_name) β α l = k := by
        have h := (downRelReq.forced_iff hπn hβN hαN hlkN h_rq.mem_right).mp hf1 G₀ hG₀
          (hG₀.upward hrG₀ h_rq.mem_right h_rq)
        change downRelReq.test _ _ (val G₀ (check P₀.one β)) (val G₀ (check P₀.one α))
          (val G₀ (check P₀.one (ZFSet.pair l k))) at h
        rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem] at h
        exact (downRelReq_iff hL hβ hα hα'β hl).mp h
      have hd2 : down (val G₀ π_name) α γ k = m := by
        have h := (downRelReq.forced_iff hπn hαN hγN hkmN h_rp.mem_right).mp hf2 G₀ hG₀
          (hG₀.upward hrG₀ h_rp.mem_right h_rp)
        change downRelReq.test _ _ (val G₀ (check P₀.one α)) (val G₀ (check P₀.one γ))
          (val G₀ (check P₀.one (ZFSet.pair k m))) at h
        rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem] at h
        exact (downRelReq_iff hL hα hγ hγα hk).mp h
      change downRelReq.test _ _ (val G₀ (check P₀.one β)) (val G₀ (check P₀.one γ))
        (val G₀ (check P₀.one (ZFSet.pair l m)))
      rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem]
      refine (downRelReq_iff hL hβ hγ (fun _ hx ↦ hα'β (hγα hx)) hl).mpr ?_
      rw [← hL.comp β hβ α hα γ hγ hγα hα'β l hl, hd1, hd2]

/-- Combined forcing poset `P * S` on `P.P × treeDom (aleph1In M.carrier)`. -/
def treeProdPoset (P P₀ : ForcingPoset M.carrier) (g₀ π_name : ZFSet.{u})
    (hπ₀ : HasProjection P₀ P g₀)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) :
    ForcingPoset M.carrier where
  P := ZFSet.prod P.P (treeDom (aleph1In M.carrier))
  le := ZFSet.sep (fun pair_cond ↦
    ∃ q ∈ P.P, ∃ s ∈ treeDom (aleph1In M.carrier),
    ∃ p ∈ P.P, ∃ t ∈ treeDom (aleph1In M.carrier),
      pair_cond = ZFSet.pair (ZFSet.pair q s) (ZFSet.pair p t) ∧
      P.Le q p ∧ treeNodeLe M P₀ π_name (apply g₀ q) s t)
    (ZFSet.prod (ZFSet.prod P.P (treeDom (aleph1In M.carrier)))
      (ZFSet.prod P.P (treeDom (aleph1In M.carrier))))
  one := ZFSet.pair P.one ∅
  P_mem := prod_mem P.P_mem (treeDom_mem aleph1In_mem)
  le_mem := by
    have hPm := P.P_mem
    have hTD := treeDom_mem (aleph1In_mem (M := M.carrier))
    have hgm := hπ₀.mem
    have htn := def_treeNodeLe P₀ hπn.mem
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, htn, def_app, app_mem])
      (prod_mem (prod_mem hPm hTD) (prod_mem hPm hTD))
  one_mem := pair_mem P.one_mem (empty_mem M.carrier)
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, ZFSet.mem_insert ∅ _⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun pr hpr ↦ by
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hpr⟩,
      p, hp, s, hs, p, hp, s, hs, rfl, P.le_refl p hp,
      treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₀.func hp) hs⟩
  le_trans := fun x y z h1 h2 ↦ by
    obtain ⟨-, r, hr, s, hs, q, hq, t, ht, hx1, h_rq, h_st⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨-, q', -, t', -, p, hp, u, hu, hx2, h_qp, h_tu⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx1
    obtain ⟨heq, rfl⟩ := ZFSet.pair_inj.mp hx2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hgr := apply_mem_codomain hπ₀.func hr
    have h_grq := hπ₀.mono r hr q hq h_rq
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hs⟩, ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩⟩,
      r, hr, s, hs, p, hp, u, hu, rfl, h_rq.trans h_qp,
      treeNodeLe_trans hπn hlev hgr (P₀.le_refl _ hgr) h_grq h_st h_tu⟩
  le_one := fun pr hpr ↦ by
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hpr, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, ZFSet.mem_insert ∅ _⟩⟩,
      p, hp, s, hs, P.one, P.one_mem_P, ∅, ZFSet.mem_insert ∅ _,
      rfl, P.le_one p hp, .inl rfl⟩

/-- Unfold membership in `(treeProdPoset ...).P`. -/
theorem mem_treeProd_iff {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    {p s : ZFSet.{u}} :
    ZFSet.pair p s ∈ (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev).P ↔
      p ∈ P.P ∧ s ∈ treeDom (aleph1In M.carrier) :=
  ZFSet.pair_mem_prod

/-- Unfold the ordering of `treeProdPoset`. -/
theorem treeProd_le_iff {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    {q s p t : ZFSet.{u}} :
    (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev).Le (ZFSet.pair q s) (ZFSet.pair p t) ↔
      q ∈ P.P ∧ s ∈ treeDom (aleph1In M.carrier) ∧
      p ∈ P.P ∧ t ∈ treeDom (aleph1In M.carrier) ∧
      P.Le q p ∧ treeNodeLe M P₀ π_name (apply g₀ q) s t := by
  change ZFSet.pair (ZFSet.pair q s) (ZFSet.pair p t) ∈
    (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev).le ↔ _
  rw [treeProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, q', hq', s', hs', p', hp', t', ht', heq, hle, htn⟩
    obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    exact ⟨hq', hs', hp', ht', hle, htn⟩
  · rintro ⟨hq, hs, hp, ht, hle, htn⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩⟩,
      q, hq, s, hs, p, hp, t, ht, rfl, hle, htn⟩

/-- Interpret a `treeDom Ω` element as a condition in `CaptureBranch.order L`. -/
def interpNode (Ω π s : ZFSet.{u}) : ZFSet.{u} :=
  let _ := Classical.propDecidable (∃ α k : ZFSet.{u}, s = ZFSet.pair α k)
  if h : ∃ α k : ZFSet.{u}, s = ZFSet.pair α k then
    cone Ω π (Classical.choose h) (Classical.choose (Classical.choose_spec h))
  else nodes Ω

theorem interpNode_empty (Ω π : ZFSet.{u}) : interpNode Ω π ∅ = nodes Ω := by
  unfold interpNode
  have hno : ¬ ∃ α k : ZFSet.{u}, (∅ : ZFSet.{u}) = ZFSet.pair α k :=
    fun ⟨α, k, he⟩ ↦ pair_ne_empty α k he.symm
  dsimp only
  rw [dite_eq_right hno]

theorem interpNode_pair (Ω π α k : ZFSet.{u}) :
    interpNode Ω π (ZFSet.pair α k) = cone Ω π α k := by
  have hex : ∃ a b : ZFSet.{u}, ZFSet.pair α k = ZFSet.pair a b := ⟨α, k, rfl⟩
  unfold interpNode
  dsimp only
  rw [dite_eq_left hex]
  obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp (Classical.choose_spec (Classical.choose_spec hex))
  exact congrArg₂ (cone Ω π) he1.symm he2.symm

/-- `interpNode` maps every `s ∈ treeDom Ω` into `(CaptureBranch.order L).P`. -/
theorem interpNode_mem {V : Set ZFSet.{u}} [TransitiveModel V] {Ω π s : ZFSet.{u}}
    (L : Levels V Ω π) (hs : s ∈ treeDom Ω) :
    interpNode Ω π s ∈ (CaptureBranch.order L).P := by
  rcases ZFSet.mem_insert_iff.mp hs with rfl | hnode
  · rw [interpNode_empty]; exact top_mem L
  · obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnode
    rw [interpNode_pair]; exact mem_cones L hα hk

/-- `treeNodeLe` at a condition in `G₀` implies cone inclusion in `order L`. -/
theorem interpNode_le_of_treeNodeLe {P₀ : ForcingPoset M.carrier}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {hπn : Name P₀ π_name}
    (hlev : LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    {p₀ s t : ZFSet.{u}} (hp₀ : p₀ ∈ G₀)
    (hs : s ∈ treeDom (aleph1In M.carrier)) (ht : t ∈ treeDom (aleph1In M.carrier))
    (hle : treeNodeLe M P₀ π_name p₀ s t) :
    interpNode (aleph1In M.carrier) (val G₀ π_name) s ⊆
      interpNode (aleph1In M.carrier) (val G₀ π_name) t := by
  rcases hle with rfl | ⟨β, hβ, l, hl, α, hα, k, hk, rfl, rfl, hsub, hf⟩
  · rw [interpNode_empty]
    exact ((mem_order hlev.toLevels).mp (interpNode_mem hlev.toLevels hs)).2.1
  · rw [interpNode_pair, interpNode_pair]
    have hΩm := aleph1In_mem (M := M.carrier)
    have hωm := omega_mem (M := M.carrier)
    have hβN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hβ)
    have hαN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hα)
    have hlkN := checkName_one (P := P₀)
      (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
    have hd := (downRelReq.forced_iff hπn hβN hαN hlkN (hG₀.subset hp₀)).mp hf G₀ hG₀ hp₀
    rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem] at hd
    have hdown := (downRelReq_iff hlev hβ hα hsub hl).mp hd
    exact cone_sub hlev.toLevels (mem_cones hlev.toLevels hα hk)
      (mem_cone.mpr ⟨hβ, hl, hsub, hdown⟩)

/-- Cone inclusion yields a condition in `G₀` witnessing `treeNodeLe`. -/
theorem treeNodeLe_of_cone_le {P₀ : ForcingPoset M.carrier}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {hπn : Name P₀ π_name}
    (hlev : LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    {β l α k : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier) (hl : l ∈ ZFSet.omega.{u})
    (hα : α ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega.{u})
    (hsub : cone (aleph1In M.carrier) (val G₀ π_name) β l ⊆
      cone (aleph1In M.carrier) (val G₀ π_name) α k) :
    ∃ p₀ ∈ G₀, treeNodeLe M P₀ π_name p₀ (ZFSet.pair β l) (ZFSet.pair α k) := by
  have hmem : ZFSet.pair β l ∈ cone (aleph1In M.carrier) (val G₀ π_name) α k :=
    hsub (mem_cone.mpr ⟨hβ, hl, fun _ h ↦ h, hlev.refl β hβ l hl⟩)
  obtain ⟨-, -, hαβ, hdown⟩ := mem_cone.mp hmem
  have htest := (downRelReq_iff hlev hβ hα hαβ hl).mpr hdown
  have hΩm := aleph1In_mem (M := M.carrier)
  have hωm := omega_mem (M := M.carrier)
  have hβN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hβ)
  have hαN := checkName_one (P := P₀) (TransitiveModel.trans hΩm hα)
  have hlkN := checkName_one (P := P₀)
    (pair_mem (TransitiveModel.trans hωm hl) (TransitiveModel.trans hωm hk))
  obtain ⟨p₀, hp₀G, hf⟩ := (downRelReq.truth hπn hβN hαN hlkN hG₀).mp (by
    rw [val_check hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem]
    exact htest)
  exact ⟨p₀, hp₀G, .inr ⟨β, hβ, l, hl, α, hα, k, hk, rfl, rfl, hαβ, hf⟩⟩

/-- `treeProdPoset` is ccc whenever `P` is ccc and `order L` stays ccc in every
`P`-generic extension. -/
theorem treeProd_ccc {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    (hP : HasCCC M.carrier P)
    (hS : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      ∀ (L : LevelData (M.extend P hG).carrier (aleph1In M.carrier)
        (val (projImage P₀ g₀ G) π_name)),
      HasCCC (M.extend P hG).carrier (CaptureBranch.order L.toLevels)) :
    HasCCC M.carrier (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) := by
  let Ω := aleph1In M.carrier
  let TD := treeDom Ω
  let PS := treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev
  intro A hAm hanti
  let Rel (u pr : ZFSet.{u}) : Prop :=
    ∃ p ∈ P.P, ∃ s ∈ TD, pr = ZFSet.pair p s ∧ P.Le u p
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hNM := TransitiveModel.nonempty (M := M.carrier)
  have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
  have hRel : Definable2 M.carrier Rel :=
    (DefinablePred.bex_const hTM P.P_mem (DefinablePred.bex_const hTM hTDm
      ((Delta0Pred.isPair hTM hNM 1 0 3).toDefinable.and
        ((CapturePatterns.le_def P).reindex (fun | 0 => 2 | _ => 1))))).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨S, hSm, -, hSc, hh⟩ := CaptureWide.possible hP hAm hRel
    (fun _ _ hle _ ⟨p, hp, s, hs, heq, hup⟩ ↦ ⟨p, hp, s, hs, heq, hle.trans hup⟩)
    (by
      intro G hG
      let W := (M.extend P hG).carrier
      have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
      let hG₀ := projImage_generic hπ₀ hG
      have hsub₀W := projImage_ext_sub hπ₀ hG
      have hL₀ := hlev (projImage P₀ g₀ G) hG₀
      let π := val (projImage P₀ g₀ G) π_name
      have hLW : LevelData W Ω π := hL₀.lift_of_height hsub₀W
        (.inl (ccc_aleph1In_eq M P hP hG).symm)
      have hπmW : π ∈ W := hLW.mem
      have hΩmW : Ω ∈ W := hLW.indices
      let B := ZFSet.sep (fun pr ↦ ∃ p ∈ genericSet P G, ∃ s ∈ TD, pr = ZFSet.pair p s) A
      have hTW := TransitiveModel.trans (M := W)
      have hNW := TransitiveModel.nonempty (M := W)
      have hGm := genericSet_mem_genericExtension P hG.toIsFilter
      have hBmem : B ∈ W := sep_mem_of_definable (M := W)
        ((DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsubMW hTDm)
          (Delta0Pred.isPair hTW hNW 1 0 2).toDefinable)).of_iff fun _ _ ↦ Iff.rfl)
        (hsubMW hAm)
      have hcompat_pair : ∀ {p₁ s₁ p₂ s₂}, ZFSet.pair p₁ s₁ ∈ B → ZFSet.pair p₂ s₂ ∈ B →
          (CaptureBranch.order hLW.toLevels).Compat (interpNode Ω π s₁) (interpNode Ω π s₂) →
          ZFSet.pair p₁ s₁ = ZFSet.pair p₂ s₂ := by
        intro p₁ s₁ p₂ s₂ hB₁ hB₂ ⟨R, hR, hR₁, hR₂⟩
        by_contra hne
        obtain ⟨hA₁, p₁', hp₁', s₁', hs₁', he₁⟩ := ZFSet.mem_sep.mp hB₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨hA₂, p₂', hp₂', s₂', hs₂', he₂⟩ := ZFSet.mem_sep.mp hB₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        obtain ⟨β, hβ, l, hl, hcone⟩ := exists_cone hLW.toLevels hR
        have hsub1 : cone Ω π β l ⊆ interpNode Ω π s₁ :=
          ((le_order hLW.toLevels).mp hcone).2.2.trans ((le_order hLW.toLevels).mp hR₁).2.2
        have hsub2 : cone Ω π β l ⊆ interpNode Ω π s₂ :=
          ((le_order hLW.toLevels).mp hcone).2.2.trans ((le_order hLW.toLevels).mp hR₂).2.2
        have hmk : ∀ {s}, s ∈ TD → cone Ω π β l ⊆ interpNode Ω π s →
            ∃ q₀ ∈ projImage P₀ g₀ G, treeNodeLe M P₀ π_name q₀ (ZFSet.pair β l) s := by
          intro s hs hcs
          rcases ZFSet.mem_insert_iff.mp hs with rfl | hnode
          · exact ⟨P₀.one, hG₀.one_mem, .inl rfl⟩
          · obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnode
            rw [interpNode_pair] at hcs
            exact treeNodeLe_of_cone_le (hπn := hπn) hG₀ hL₀ hβ hl hα hk hcs
        obtain ⟨q₁, hq₁G, htn₁⟩ := hmk hs₁' hsub1
        obtain ⟨q₂, hq₂G, htn₂⟩ := hmk hs₂' hsub2
        have hp₁G := (mem_genericSet hG.subset).mp hp₁'
        have hp₂G := (mem_genericSet hG.subset).mp hp₂'
        obtain ⟨-, u₁, hu₁G, hu₁q⟩ := hq₁G
        obtain ⟨-, u₂, hu₂G, hu₂q⟩ := hq₂G
        obtain ⟨v₁, hv₁G, hv₁1, hv₁2⟩ := hG.directed hp₁G hp₂G
        obtain ⟨v₂, hv₂G, hv₂1, hv₂2⟩ := hG.directed hu₁G hu₂G
        obtain ⟨v, hvG, hv1, hv2⟩ := hG.directed hv₁G hv₂G
        have hvP := hG.subset hvG
        have hv_q1 : P₀.Le (apply g₀ v) q₁ :=
          (hπ₀.mono v hvP u₁ (hG.subset hu₁G) (hv2.trans hv₂1)).trans hu₁q
        have hv_q2 : P₀.Le (apply g₀ v) q₂ :=
          (hπ₀.mono v hvP u₂ (hG.subset hu₂G) (hv2.trans hv₂2)).trans hu₂q
        have hnode_mem : ZFSet.pair β l ∈ TD :=
          ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hβ, hl⟩)
        exact hanti.2 _ hA₁ _ hA₂ hne
          ⟨ZFSet.pair v (ZFSet.pair β l), mem_treeProd_iff.mpr ⟨hvP, hnode_mem⟩,
            treeProd_le_iff.mpr ⟨hvP, hnode_mem, hG.subset hp₁G, hs₁',
              hv1.trans hv₁1, treeNodeLe_mono hπn (apply_mem_codomain hπ₀.func hvP) hv_q1 htn₁⟩,
            treeProd_le_iff.mpr ⟨hvP, hnode_mem, hG.subset hp₂G, hs₂',
              hv1.trans hv₁2, treeNodeLe_mono hπn (apply_mem_codomain hπ₀.func hvP) hv_q2 htn₂⟩⟩
      have hint_def : Definable2 W fun s R ↦ s ∈ TD ∧ R = interpNode Ω π s := by
        have hnm := nodes_mem hΩmW
        have h0m := empty_mem W
        have hωm := omega_mem (M := W)
        have h1 : Definable2 W fun s R ↦ s = ∅ ∧ R = nodes Ω := by zfdef
        have h2 : Definable2 W fun s R ↦
            ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, s = ZFSet.pair α k ∧ R = cone Ω π α k := by
          zfdef [def_cone hΩmW hπmW]
        exact (h1.or h2).of_iff fun ρ _ ↦ by
          constructor
          · rintro (⟨he, hR⟩ | ⟨α, hα, k, hk, he, hR⟩)
            · rw [he, hR]; exact ⟨ZFSet.mem_insert ∅ _, (interpNode_empty Ω π).symm⟩
            · rw [he, hR]; exact ⟨ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩),
                (interpNode_pair Ω π α k).symm⟩
          · rintro ⟨hs, hR⟩
            rcases ZFSet.mem_insert_iff.mp hs with he | hn
            · exact .inl ⟨he, by rw [hR, he, interpNode_empty]⟩
            · obtain ⟨α, hα, k, hk, he⟩ := ZFSet.mem_prod.mp hn
              exact .inr ⟨α, hα, k, hk, he, by rw [hR, he, interpNode_pair]⟩
      let T := ZFSet.sep (fun R ↦ ∃ p ∈ genericSet P G, ∃ s ∈ TD,
          ZFSet.pair p s ∈ B ∧ (s ∈ TD ∧ R = interpNode Ω π s)) (CaptureBranch.order hLW.toLevels).P
      have hTmem : T ∈ W := by
        have hdefT : Definable1 W fun R ↦ ∃ p ∈ genericSet P G, ∃ s ∈ TD,
            ZFSet.pair p s ∈ B ∧ (s ∈ TD ∧ R = interpNode Ω π s) :=
          (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsubMW hTDm)
            ((Delta0Pred.pair_mem_const hTW hNW hBmem 1 0).toDefinable.and
              (hint_def.reindex (fun | 0 => 0 | _ => 2))))).of_iff fun _ _ ↦ Iff.rfl
        exact sep_mem_of_definable (M := W) hdefT (CaptureBranch.order hLW.toLevels).P_mem
      have hT_anti : (CaptureBranch.order hLW.toLevels).IsAntichain T := by
        refine ⟨fun _ hR ↦ (ZFSet.mem_sep.mp hR).1, ?_⟩
        intro R₁ hR₁ R₂ hR₂ hne hc
        obtain ⟨-, p₁, -, s₁, -, hB₁, -, rfl⟩ := ZFSet.mem_sep.mp hR₁
        obtain ⟨-, p₂, -, s₂, -, hB₂, -, rfl⟩ := ZFSet.mem_sep.mp hR₂
        have heq := hcompat_pair hB₁ hB₂ hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact hne rfl
      have hTc : IsCountableIn W T := hS G hG hLW T hTmem hT_anti
      have hB_count : IsCountableIn W B := by
        have hRelB : Definable2 W fun pr R ↦ ∃ p ∈ genericSet P G, ∃ s ∈ TD,
            pr = ZFSet.pair p s ∧ (s ∈ TD ∧ R = interpNode Ω π s) :=
          (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsubMW hTDm)
            ((Delta0Pred.isPair hTW hNW 1 0 2).toDefinable.and
              (hint_def.reindex (fun | 0 => 0 | _ => 3))))).of_iff fun _ _ ↦ Iff.rfl
        refine SouslinPair.countable_of_relation hBmem hTmem hTc hRelB ?_ ?_
        · intro pr hpr
          obtain ⟨-, p, hp, s, hs, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact ⟨interpNode Ω π s, ZFSet.mem_sep.mpr
            ⟨interpNode_mem hLW.toLevels hs, p, hp, s, hs, hpr, hs, rfl⟩,
            p, hp, s, hs, rfl, hs, rfl⟩
        · rintro pr₁ hpr₁ pr₂ hpr₂ R hR ⟨p₁, -, s₁, -, rfl, -, rfl⟩ ⟨p₂, -, s₂, -, rfl, -, heq⟩
          have hRP := (ZFSet.mem_sep.mp hR).1
          exact hcompat_pair hpr₁ hpr₂
            ⟨interpNode Ω π s₁, hRP, (CaptureBranch.order hLW.toLevels).le_refl _ hRP,
              heq ▸ (CaptureBranch.order hLW.toLevels).le_refl _ hRP⟩
      exact ⟨B, hBmem, ZFSet.sep_subset, hB_count, fun u hu pr hpr ⟨p, hp, s, hs, heq, hup⟩ ↦
        ZFSet.mem_sep.mpr ⟨hpr, p, (mem_genericSet hG.subset).mpr (hG.upward hu hp hup),
          s, hs, heq⟩⟩)
  refine isCountableIn_of_subset hAm hSm ?_ hSc
  intro pr hpr
  obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hpr)
  exact hh p hp (ZFSet.pair p s) hpr ⟨p, hp, s, hs, rfl, P.le_refl p hp⟩

/-- Graph of the left-factor projection `treeProdPoset Q → treeProdPoset P`. -/
def treeProdLeftGraph (P Q P₀ : ForcingPoset M.carrier) (g g₀Q g₀P π_name : ZFSet.{u})
    (hπQ : HasProjection P₀ Q g₀Q) (hπP : HasProjection P₀ P g₀P)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ q ∈ Q.P, ∃ s ∈ treeDom (aleph1In M.carrier),
    x = ZFSet.pair q s ∧ y = ZFSet.pair (apply g q) s)
    (treeProdPoset Q P₀ g₀Q π_name hπQ hπn hlev).P
    (treeProdPoset P P₀ g₀P π_name hπP hπn hlev).P

/-- Pairing a forcing projection `Q → P` (commuting with `g₀`) with the Souslin
tree `π_name` gives a forcing projection `treeProdPoset Q → treeProdPoset P`. -/
theorem hasProjection_treeProd_left {P Q P₀ : ForcingPoset M.carrier}
    {g g₀Q g₀P : ZFSet.{u}}
    (hπ : HasProjection P Q g)
    (hπQ : HasProjection P₀ Q g₀Q) (hπP : HasProjection P₀ P g₀P)
    (hcomm : ∀ q ∈ Q.P, apply g₀P (apply g q) = apply g₀Q q)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) :
    HasProjection
      (treeProdPoset P P₀ g₀P π_name hπP hπn hlev)
      (treeProdPoset Q P₀ g₀Q π_name hπQ hπn hlev)
      (treeProdLeftGraph P Q P₀ g g₀Q g₀P π_name hπQ hπP hπn hlev) := by
  let PQ := treeProdPoset Q P₀ g₀Q π_name hπQ hπn hlev
  let PP := treeProdPoset P P₀ g₀P π_name hπP hπn hlev
  let graphL := treeProdLeftGraph P Q P₀ g g₀Q g₀P π_name hπQ hπP hπn hlev
  have hQm := Q.P_mem
  have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
  have hgm := hπ.mem
  have hmem : graphL ∈ M.carrier :=
    pairSep_mem (by zfdef [def_app, app_mem]) PQ.P_mem PP.P_mem
  have hfunc : ZFSet.IsFunc PQ.P PP.P graphL := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply g q) s, Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hs⟩,
        q, hq, s, hs, rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, -, q', -, s', -, heq, hy'⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hy'
  have happ {q s : ZFSet.{u}} (hq : q ∈ Q.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
      apply graphL (ZFSet.pair q s) = ZFSet.pair (apply g q) s :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩,
        ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hs⟩,
        q, hq, s, hs, rfl, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · change apply graphL (ZFSet.pair Q.one ∅) = ZFSet.pair P.one ∅
    rw [happ Q.one_mem_P (ZFSet.mem_insert ∅ _), hπ.map_one]
  · intro x hx y hy hle
    obtain ⟨q₁, hq₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q₂, hq₂, s₂, hs₂, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [happ hq₁ hs₁, happ hq₂ hs₂]
    obtain ⟨-, -, -, -, hlq, htn⟩ := treeProd_le_iff.mp hle
    refine treeProd_le_iff.mpr ⟨apply_mem_codomain hπ.func hq₁, hs₁,
      apply_mem_codomain hπ.func hq₂, hs₂, hπ.mono q₁ hq₁ q₂ hq₂ hlq, ?_⟩
    rwa [hcomm q₁ hq₁]
  · intro pr hpr
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨q, hq, hqp⟩ := hπ.onto p hp
    exact ⟨ZFSet.pair q s, ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩, by rw [happ hq hs, hqp]⟩
  · intro x hx pr hpr hle
    obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [happ hq hs] at hle
    obtain ⟨-, -, -, -, hpg, htn⟩ := treeProd_le_iff.mp hle
    obtain ⟨q', hq', hq'q, hq'p⟩ := hπ.lift q hq p hp hpg
    have hq'_p0 : P₀.Le (apply g₀Q q') (apply g₀P p) := by
      rw [← hcomm q' hq']
      exact hπP.mono _ (apply_mem_codomain hπ.func hq') p hp hq'p
    have htn' := treeNodeLe_mono hπn (apply_mem_codomain hπQ.func hq') hq'_p0 htn
    refine ⟨ZFSet.pair q' t, ZFSet.pair_mem_prod.mpr ⟨hq', ht⟩,
      treeProd_le_iff.mpr ⟨hq', ht, hq, hs, hq'q, htn'⟩, ?_⟩
    rw [happ hq' ht]
    exact treeProd_le_iff.mpr ⟨apply_mem_codomain hπ.func hq', ht, hp, ht, hq'p,
      treeNodeLe_refl hπn hlev (apply_mem_codomain hπP.func (apply_mem_codomain hπ.func hq')) ht⟩

/-! ### Two-step decomposition and `StrongThetaTower.tree_step` -/

/-- Left-factor projection of a generic filter on `treeProdPoset`. -/
def treeFst (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | ∃ s, ZFSet.pair p s ∈ H }

/-- Induced cone filter on `CaptureBranch.order L` from a `treeProdPoset` generic. -/
def treeConeFilter {V : Set ZFSet.{u}} [TransitiveModel V] {Ω π : ZFSet.{u}}
    (L : Levels V Ω π) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { R ∈ (CaptureBranch.order L).P | ∃ p s, ZFSet.pair p s ∈ H ∧ interpNode Ω π s ⊆ R }

/-- `treeFst H` is generic for `P` over `M`. -/
theorem treeProd_fst_generic {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    (hH : IsGeneric (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) H) :
    IsGeneric P (treeFst H) := by
  let PS := treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev
  have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
  have hfilt : IsFilter P (treeFst H) := by
    refine ⟨fun _ ⟨_, hps⟩ ↦ (mem_treeProd_iff.mp (hH.subset hps)).1, ⟨∅, hH.one_mem⟩, ?_, ?_⟩
    · rintro p q ⟨s, hps⟩ hqP hpq
      obtain ⟨hpP, hsTD⟩ := mem_treeProd_iff.mp (hH.subset hps)
      exact ⟨s, hH.upward hps (mem_treeProd_iff.mpr ⟨hqP, hsTD⟩)
        (treeProd_le_iff.mpr ⟨hpP, hsTD, hqP, hsTD, hpq,
          treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₀.func hpP) hsTD⟩)⟩
    · rintro p₁ p₂ ⟨s₁, h₁⟩ ⟨s₂, h₂⟩
      obtain ⟨pr, hprH, hl1, hl2⟩ := hH.directed h₁ h₂
      obtain ⟨p, hpP, s, -, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
      exact ⟨p, ⟨s, hprH⟩, (treeProd_le_iff.mp hl1).2.2.2.2.1,
        (treeProd_le_iff.mp hl2).2.2.2.2.1⟩
  refine ⟨hfilt, fun D hDM hDD ↦ ?_⟩
  let D' := ZFSet.prod D (treeDom (aleph1In M.carrier))
  have hD'M : D' ∈ M.carrier := prod_mem hDM hTDm
  have hD'd : PS.IsDense D' := by
    intro pr hpr
    obtain ⟨p, hpP, s, hsTD, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨d, hdD, hdp⟩ := hDD p hpP
    exact ⟨ZFSet.pair d s, ZFSet.pair_mem_prod.mpr ⟨hdD, hsTD⟩,
      treeProd_le_iff.mpr ⟨hdp.mem_left, hsTD, hpP, hsTD, hdp,
        treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₀.func hdp.mem_left) hsTD⟩⟩
  obtain ⟨pr, hprH, hprD'⟩ := hH.meets_dense D' hD'M hD'd
  obtain ⟨p, hpD, s, -, rfl⟩ := ZFSet.mem_prod.mp hprD'
  exact ⟨p, ⟨s, hprH⟩, hpD⟩

/-- `treeConeFilter` is generic for `CaptureBranch.order L` over `M[treeFst H]`. -/
theorem treeProd_snd_generic {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    (hPccc : HasCCC M.carrier P)
    (hH : IsGeneric (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) H) :
    let hG := treeProd_fst_generic hH
    let hG₀ := projImage_generic hπ₀ hG
    let L := (hlev _ hG₀).lift_of_height (projImage_ext_sub hπ₀ hG)
      (.inl (ccc_aleph1In_eq M P hPccc hG).symm)
    IsGeneric (CaptureBranch.order L.toLevels) (treeConeFilter L.toLevels H) := by
  let PS := treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev
  let Ω := aleph1In M.carrier
  let TD := treeDom Ω
  let hG := treeProd_fst_generic hH
  let hG₀ := projImage_generic hπ₀ hG
  let L₀ := hlev (projImage P₀ g₀ (treeFst H)) hG₀
  let L := L₀.lift_of_height (projImage_ext_sub hπ₀ hG)
    (.inl (ccc_aleph1In_eq M P hPccc hG).symm)
  let π := val (projImage P₀ g₀ (treeFst H)) π_name
  have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
  have hfilt : IsFilter (CaptureBranch.order L.toLevels) (treeConeFilter L.toLevels H) := by
    refine ⟨fun _ h ↦ h.1, ⟨top_mem L.toLevels, P.one, ∅, hH.one_mem,
      by rw [interpNode_empty]; exact fun _ h ↦ h⟩, ?_, ?_⟩
    · rintro R₁ R₂ ⟨-, p, s, hps, hsub⟩ hR₂ hle
      exact ⟨hR₂, p, s, hps, hsub.trans ((le_order L.toLevels).mp hle).2.2⟩
    · rintro R₁ R₂ ⟨hR₁, p₁, s₁, h₁, hs₁⟩ ⟨hR₂, p₂, s₂, h₂, hs₂⟩
      obtain ⟨pr, hprH, hl1, hl2⟩ := hH.directed h₁ h₂
      obtain ⟨p, hpP, s, hsTD, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
      obtain ⟨-, -, -, -, -, htn1⟩ := treeProd_le_iff.mp hl1
      obtain ⟨-, -, -, -, -, htn2⟩ := treeProd_le_iff.mp hl2
      have hgp : apply g₀ p ∈ projImage P₀ g₀ (treeFst H) :=
        apply_mem_projImage hπ₀ hG ⟨s, hprH⟩
      have hle1 := interpNode_le_of_treeNodeLe (hπn := hπn) hG₀ L₀ hgp hsTD
        (mem_treeProd_iff.mp (hH.subset h₁)).2 htn1
      have hle2 := interpNode_le_of_treeNodeLe (hπn := hπn) hG₀ L₀ hgp hsTD
        (mem_treeProd_iff.mp (hH.subset h₂)).2 htn2
      exact ⟨interpNode Ω π s,
        ⟨interpNode_mem L.toLevels hsTD, p, s, hprH, fun _ h ↦ h⟩,
        (le_order L.toLevels).mpr ⟨interpNode_mem L.toLevels hsTD, hR₁, hle1.trans hs₁⟩,
        (le_order L.toLevels).mpr ⟨interpNode_mem L.toLevels hsTD, hR₂, hle2.trans hs₂⟩⟩
  refine ⟨hfilt, fun D hDW hDD ↦ ?_⟩
  obtain ⟨τ, hτM, hτN, rfl⟩ := hDW
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hΩm := aleph1In_mem (M := M.carrier)
  have hωm := omega_mem (M := M.carrier)
  have hPm := P.P_mem; have hPlem := P.le_mem
  let πP := pullName P P₀ g₀ π_name
  have hπPm : πP ∈ M.carrier := pullName_mem hπ₀ hπn.mem
  have hπPN : Name P πP := ⟨hπPm, isName_pullName P P₀ g₀ hπn.isName⟩
  let Ωτ := CaptureBorelStep.opairName P.one (check P.one Ω) τ
  have hΩτN : Name P Ωτ :=
    ⟨CaptureBorelStep.opairName_mem P.one_mem (check_mem P.one_mem hΩm) hτM,
     CaptureBorelStep.opairName_isName P.one_mem_P (isName_check P.one_mem_P Ω) hτN⟩
  have hΩτ_val : ∀ G', ∀ hG' : IsGeneric P G', val G' Ωτ = ZFSet.pair Ω (val G' τ) :=
    fun G' hG' ↦ by
      rw [CaptureBorelStep.val_opairName hG'.one_mem, val_check hG'.one_mem]
  have h_cmf : DefinablePred M.carrier fun ρ ↦
      coneBelowReq.Forced M.carrier P.P P.le (ρ 0) πP Ωτ
        (check P.one (ρ 1)) (check P.one (ρ 2)) :=
    coneBelowReq.forced_term (V := M.carrier)
      (.const hPm) (.const hPlem) (.var 0) (.const hπPm) (.const hΩτN.mem)
      (checkOne_term P.one_mem (.var 1)) (checkOne_term P.one_mem (.var 2))
  let Φ (p s : ZFSet.{u}) : Prop :=
    ∃ q ∈ P.P, ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u},
      P.Le q p ∧ treeNodeLe M P₀ π_name (apply g₀ q) (ZFSet.pair α k) s ∧
      coneBelowReq.Forced M.carrier P.P P.le q πP Ωτ (check P.one α) (check P.one k)
  have hgm := hπ₀.mem
  have htn := def_treeNodeLe P₀ hπn.mem
  have hΦ : Definable2 M.carrier Φ := by
    have hcm' : DefinablePred M.carrier fun ρ ↦
        coneBelowReq.Forced M.carrier P.P P.le (ρ 2) πP Ωτ
          (check P.one (ρ 1)) (check P.one (ρ 0)) :=
      h_cmf.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)
    unfold Φ
    zfdef [CapturePatterns.le_def P, htn, def_app, app_mem, hcm']
  let D' := ZFSet.sep (fun pr ↦ ∃ p ∈ P.P, ∃ s ∈ TD, pr = ZFSet.pair p s ∧
    ((∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, s = ZFSet.pair α k ∧
      coneBelowReq.Forced M.carrier P.P P.le p πP Ωτ (check P.one α) (check P.one k)) ∨
     ¬ Φ p s)) PS.P
  have hD'M : D' ∈ M.carrier := by
    have hcm' : DefinablePred M.carrier fun ρ ↦
        coneBelowReq.Forced M.carrier P.P P.le (ρ 3) πP Ωτ
          (check P.one (ρ 1)) (check P.one (ρ 0)) :=
      h_cmf.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)
    exact sep_mem_of_definable (by zfdef [hcm', hΦ]) PS.P_mem
  have hD'd : PS.IsDense D' := by
    intro pr hpr
    obtain ⟨p, hpP, s, hsTD, rfl⟩ := ZFSet.mem_prod.mp hpr
    by_cases h : Φ p s
    · obtain ⟨q, hqP, α, hα, k, hk, hqp, htn', hfc⟩ := h
      have hαk : ZFSet.pair α k ∈ TD :=
        ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩)
      exact ⟨ZFSet.pair q (ZFSet.pair α k),
        ZFSet.mem_sep.mpr ⟨mem_treeProd_iff.mpr ⟨hqP, hαk⟩, q, hqP, ZFSet.pair α k, hαk,
          rfl, .inl ⟨α, hα, k, hk, rfl, hfc⟩⟩,
        treeProd_le_iff.mpr ⟨hqP, hαk, hpP, hsTD, hqp, htn'⟩⟩
    · exact ⟨ZFSet.pair p s, ZFSet.mem_sep.mpr ⟨hpr, p, hpP, s, hsTD, rfl, .inr h⟩,
        PS.le_refl _ hpr⟩
  obtain ⟨pr, hprH, hprD'⟩ := hH.meets_dense D' hD'M hD'd
  obtain ⟨-, p, hpP, s, hsTD, rfl, hcase⟩ := ZFSet.mem_sep.mp hprD'
  rcases hcase with ⟨α, hα, k, hk, rfl, hfc⟩ | hno
  · have hpG : p ∈ treeFst H := ⟨ZFSet.pair α k, hprH⟩
    have ht := (coneBelowReq.forced_iff hπPN hΩτN
      (checkName_one (hTM hΩm hα)) (checkName_one (hTM hωm hk)) hpP).mp
      hfc (treeFst H) hG hpG
    change coneBelowReq.test _ (val (treeFst H) πP) (val (treeFst H) Ωτ)
      (val (treeFst H) (check P.one α)) (val (treeFst H) (check P.one k)) at ht
    rw [val_pullName hG hπn.isName, hΩτ_val _ hG,
      val_check hG.one_mem, val_check hG.one_mem] at ht
    obtain ⟨R, hRD, hRP, hsub⟩ := (coneBelowReq_iff L ⟨τ, hτM, hτN, rfl⟩ hα).mp ht
    exact ⟨R, ⟨hRP, p, ZFSet.pair α k, hprH, by rw [interpNode_pair]; exact hsub⟩, hRD⟩
  · exfalso
    obtain ⟨R, hRD, hRle⟩ := hDD (interpNode Ω π s) (interpNode_mem L.toLevels hsTD)
    have hRP := ((le_order L.toLevels).mp hRle).1
    obtain ⟨α, hα, k, hk, hcone⟩ := exists_cone L.toLevels hRP
    have hsub : cone Ω π α k ⊆ interpNode Ω π s :=
      ((le_order L.toLevels).mp hcone).2.2.trans ((le_order L.toLevels).mp hRle).2.2
    have hq₀ : ∃ q₀ ∈ projImage P₀ g₀ (treeFst H),
        treeNodeLe M P₀ π_name q₀ (ZFSet.pair α k) s := by
      rcases ZFSet.mem_insert_iff.mp hsTD with rfl | hn
      · exact ⟨P₀.one, hG₀.one_mem, .inl rfl⟩
      · obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp hn
        rw [interpNode_pair] at hsub
        exact treeNodeLe_of_cone_le (hπn := hπn) hG₀ L₀ hα hk hβ hl hsub
    obtain ⟨q₀, ⟨-, u₀, hu₀G, hu₀q⟩, htn₀⟩ := hq₀
    obtain ⟨q₁, hq₁G, hfc₁⟩ := (coneBelowReq.truth hπPN hΩτN
      (checkName_one (hTM hΩm hα)) (checkName_one (hTM hωm hk)) hG).mp (by
        rw [val_pullName hG hπn.isName, hΩτ_val _ hG,
          val_check hG.one_mem, val_check hG.one_mem]
        exact (coneBelowReq_iff L ⟨τ, hτM, hτN, rfl⟩ hα).mpr
          ⟨R, hRD, hRP, ((le_order L.toLevels).mp hcone).2.2⟩)
    obtain ⟨v₁, hv₁G, hv₁p, hv₁u⟩ := hG.directed (⟨s, hprH⟩ : p ∈ treeFst H) hu₀G
    obtain ⟨v, hvG, hv1, hvq⟩ := hG.directed hv₁G hq₁G
    have hvP := hG.subset hvG
    have hvq₀ : P₀.Le (apply g₀ v) q₀ :=
      (hπ₀.mono v hvP u₀ (hG.subset hu₀G) (hv1.trans hv₁u)).trans hu₀q
    have hfc_v : coneBelowReq.Forced M.carrier P.P P.le v πP Ωτ
        (check P.one α) (check P.one k) :=
      (coneBelowReq.forced_iff hπPN hΩτN
        (checkName_one (hTM hΩm hα)) (checkName_one (hTM hωm hk)) hvP).mpr fun G' hG' hvG' ↦
        (coneBelowReq.forced_iff hπPN hΩτN
          (checkName_one (hTM hΩm hα)) (checkName_one (hTM hωm hk)) (hG.subset hq₁G)).mp
          hfc₁ G' hG' (hG'.upward hvG' (hG.subset hq₁G) hvq)
    exact hno ⟨v, hvP, α, hα, k, hk, hv1.trans hv₁p,
      treeNodeLe_mono hπn (apply_mem_codomain hπ₀.func hvP) hvq₀ htn₀, hfc_v⟩

/-- Two-step extension equality for `treeProdPoset`. -/
theorem treeProd_extension {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {hπ₀ : HasProjection P₀ P g₀} {hπn : Name P₀ π_name}
    {hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)}
    (hPccc : HasCCC M.carrier P)
    (hH : IsGeneric (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) H) :
    let hG := treeProd_fst_generic hH
    let hG₀ := projImage_generic hπ₀ hG
    let L := (hlev _ hG₀).lift_of_height (projImage_ext_sub hπ₀ hG)
      (.inl (ccc_aleph1In_eq M P hPccc hG).symm)
    (M.extend (treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev) hH).carrier =
      ((M.extend P hG).extend (CaptureBranch.order L.toLevels)
        (treeProd_snd_generic hPccc hH)).carrier := by
  let PS := treeProdPoset P P₀ g₀ π_name hπ₀ hπn hlev
  let Ω := aleph1In M.carrier
  let TD := treeDom Ω
  let hG := treeProd_fst_generic hH
  let hG₀ := projImage_generic hπ₀ hG
  let L₀ := hlev (projImage P₀ g₀ (treeFst H)) hG₀
  let L := L₀.lift_of_height (projImage_ext_sub hπ₀ hG)
    (.inl (ccc_aleph1In_eq M P hPccc hG).symm)
  let hK := treeProd_snd_generic hPccc hH
  let V := (M.extend PS hH).carrier
  let W := (M.extend P hG).carrier
  let WK := ((M.extend P hG).extend (CaptureBranch.order L.toLevels) hK).carrier
  have hsubMV : M.carrier ⊆ V := subset_genericExtension PS hH.one_mem
  have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hsubWK : W ⊆ WK := subset_genericExtension _ hK.one_mem
  let π := val (projImage P₀ g₀ (treeFst H)) π_name
  have h1 : V ⊆ WK := by
    refine genericExtension_subset_of_mem _ hH.subset (fun _ hm ↦ hsubWK (hsubMW hm)) ?_
    have heq : genericSet PS H = ZFSet.sep (fun pr ↦
        ∃ p ∈ genericSet P (treeFst H), ∃ s ∈ TD, pr = ZFSet.pair p s ∧
          ∃ R ∈ genericSet (CaptureBranch.order L.toLevels)
            (treeConeFilter L.toLevels H), (s ∈ TD ∧ R = interpNode Ω π s)) PS.P := by
      ext pr
      rw [mem_genericSet hH.subset, ZFSet.mem_sep]
      constructor
      · intro hprH
        obtain ⟨p, hpP, s, hsTD, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hprH)
        exact ⟨hH.subset hprH, p, (mem_genericSet hG.subset).mpr ⟨s, hprH⟩, s, hsTD, rfl,
          interpNode Ω π s, (mem_genericSet hK.subset).mpr
            ⟨interpNode_mem L.toLevels hsTD, p, s, hprH, fun _ h ↦ h⟩, hsTD, rfl⟩
      · rintro ⟨-, p, hpG, s, hsTD, rfl, R, hRK, -, rfl⟩
        obtain ⟨-, p₀, s₀, hps₀, hsub₀⟩ := (mem_genericSet hK.subset).mp hRK
        have hpG' := (mem_genericSet hG.subset).mp hpG
        obtain ⟨p₁, hp₁G, hp₁p, hp₁p₀⟩ := hG.directed hpG' ⟨s₀, hps₀⟩
        have htn : ∃ q₀ ∈ projImage P₀ g₀ (treeFst H), treeNodeLe M P₀ π_name q₀ s₀ s := by
          rcases ZFSet.mem_insert_iff.mp hsTD with rfl | hn
          · exact ⟨P₀.one, hG₀.one_mem, .inl rfl⟩
          · obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hn
            rcases ZFSet.mem_insert_iff.mp (mem_treeProd_iff.mp (hH.subset hps₀)).2 with rfl | hn₀
            · rw [interpNode_empty, interpNode_pair] at hsub₀
              exact (not_nodes_sub_cone L.toLevels hsub₀).elim
            · obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp hn₀
              rw [interpNode_pair, interpNode_pair] at hsub₀
              exact treeNodeLe_of_cone_le (hπn := hπn) hG₀ L₀ hβ hl hα hk hsub₀
        obtain ⟨q₀, ⟨-, u₀, hu₀G, hu₀q⟩, htn₀⟩ := htn
        obtain ⟨p', hp'G, hp'1, hp'u⟩ := hG.directed hp₁G hu₀G
        obtain ⟨s', hps'⟩ := hp'G
        obtain ⟨r, hrH, h₁, h₂⟩ := hH.directed hps' hps₀
        obtain ⟨rp, hrpP, rs, hrsTD, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hrH)
        have h_rp_p' := (treeProd_le_iff.mp h₁).2.2.2.2.1
        have h_rp_p : P.Le rp p := h_rp_p'.trans (hp'1.trans hp₁p)
        have h_rp_q₀ : P₀.Le (apply g₀ rp) q₀ :=
          (hπ₀.mono rp hrpP u₀ (hG.subset hu₀G) (h_rp_p'.trans hp'u)).trans hu₀q
        have h_rs_s : treeNodeLe M P₀ π_name (apply g₀ rp) rs s :=
          treeNodeLe_trans hπn hlev (apply_mem_codomain hπ₀.func hrpP)
            (P₀.le_refl _ (apply_mem_codomain hπ₀.func hrpP))
            (P₀.le_refl _ (apply_mem_codomain hπ₀.func hrpP))
            (treeProd_le_iff.mp h₂).2.2.2.2.2
            (treeNodeLe_mono hπn (apply_mem_codomain hπ₀.func hrpP) h_rp_q₀ htn₀)
        exact hH.upward hrH (mem_treeProd_iff.mpr ⟨hG.subset hpG', hsTD⟩)
          (treeProd_le_iff.mpr ⟨hrpP, hrsTD, hG.subset hpG', hsTD, h_rp_p, h_rs_s⟩)
    rw [heq]
    have hGm := hsubWK (genericSet_mem_genericExtension P hG.toIsFilter)
    have hKm := genericSet_mem_genericExtension _ hK.toIsFilter
    have hTDm := hsubWK (hsubMW (treeDom_mem (aleph1In_mem (M := M.carrier))))
    have hΩm := hsubWK (hsubMW (aleph1In_mem (M := M.carrier)))
    have hπm := hsubWK L.mem
    have hωm := omega_mem (M := WK)
    have hint_def : Definable2 WK fun s R ↦ s ∈ TD ∧ R = interpNode Ω π s := by
      have hnm := nodes_mem hΩm
      have h0m := empty_mem WK
      have h1' : Definable2 WK fun s R ↦ s = ∅ ∧ R = nodes Ω := by zfdef
      have h2' : Definable2 WK fun s R ↦
          ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, s = ZFSet.pair α k ∧ R = cone Ω π α k := by
        zfdef [def_cone hΩm hπm]
      exact (h1'.or h2').of_iff fun ρ _ ↦ by
        constructor
        · rintro (⟨he, hR⟩ | ⟨α, hα, k, hk, he, hR⟩)
          · rw [he, hR]; exact ⟨ZFSet.mem_insert ∅ _, (interpNode_empty Ω π).symm⟩
          · rw [he, hR]; exact ⟨ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩),
              (interpNode_pair Ω π α k).symm⟩
        · rintro ⟨hs, hR⟩
          rcases ZFSet.mem_insert_iff.mp hs with he | hn
          · exact .inl ⟨he, by rw [hR, he, interpNode_empty]⟩
          · obtain ⟨α, hα, k, hk, he⟩ := ZFSet.mem_prod.mp hn
            exact .inr ⟨α, hα, k, hk, he, by rw [hR, he, interpNode_pair]⟩
    have hdef1 : Definable1 WK fun pr ↦
        ∃ p ∈ genericSet P (treeFst H), ∃ s ∈ TD, pr = ZFSet.pair p s ∧
          ∃ R ∈ genericSet (CaptureBranch.order L.toLevels)
            (treeConeFilter L.toLevels H), (s ∈ TD ∧ R = interpNode Ω π s) :=
      let hT := TransitiveModel.trans (M := WK)
      let hN := TransitiveModel.nonempty (M := WK)
      (DefinablePred.bex_const hT hGm (DefinablePred.bex_const hT hTDm
        ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT hKm
            (hint_def.reindex (fun | 0 => 1 | _ => 0)))))).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := WK) hdef1 (hsubWK (hsubMW PS.P_mem))
  have h2 : W ⊆ V := by
    refine genericExtension_subset_of_mem _ hG.subset hsubMV ?_
    have heq : genericSet P (treeFst H) =
        ZFSet.sep (fun p ↦ ∃ s ∈ TD, ZFSet.pair p s ∈ genericSet PS H) P.P := by
      ext p
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨s, hps⟩
        exact ⟨(mem_treeProd_iff.mp (hH.subset hps)).1,
          s, (mem_treeProd_iff.mp (hH.subset hps)).2, (mem_genericSet hH.subset).mpr hps⟩
      · rintro ⟨-, s, -, hps⟩
        exact ⟨s, (mem_genericSet hH.subset).mp hps⟩
    rw [heq]
    have hGm := genericSet_mem_genericExtension PS hH.toIsFilter
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    have hdef : Definable1 V fun p ↦ ∃ s ∈ TD, ZFSet.pair p s ∈ genericSet PS H :=
      (DefinablePred.bex_const hTV (hsubMV (treeDom_mem (aleph1In_mem (M := M.carrier))))
        (Delta0Pred.pair_mem_const hTV hNV hGm 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := V) hdef (hsubMV P.P_mem)
  have h3 : WK ⊆ V := by
    refine genericExtension_subset_of_mem _ hK.subset h2 ?_
    have heq : genericSet (CaptureBranch.order L.toLevels) (treeConeFilter L.toLevels H) =
        ZFSet.sep (fun R ↦ ∃ p ∈ P.P, ∃ s ∈ TD,
          ZFSet.pair p s ∈ genericSet PS H ∧
          ∃ R' ∈ (CaptureBranch.order L.toLevels).P,
            (s ∈ TD ∧ R' = interpNode Ω π s) ∧ R' ⊆ R)
          (CaptureBranch.order L.toLevels).P := by
      ext R
      rw [mem_genericSet hK.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨hRP, p, s, hps, hsub⟩
        have hsTD := (mem_treeProd_iff.mp (hH.subset hps)).2
        exact ⟨hRP, p, (mem_treeProd_iff.mp (hH.subset hps)).1,
          s, hsTD, (mem_genericSet hH.subset).mpr hps,
          interpNode Ω π s, interpNode_mem L.toLevels hsTD, ⟨hsTD, rfl⟩, hsub⟩
      · rintro ⟨hRP, p, -, s, -, hps, R', -, ⟨-, rfl⟩, hsub⟩
        exact ⟨hRP, p, s, (mem_genericSet hH.subset).mp hps, hsub⟩
    rw [heq]
    have hHm := genericSet_mem_genericExtension PS hH.toIsFilter
    have hPm := hsubMV P.P_mem
    have hTDm := hsubMV (treeDom_mem (aleph1In_mem (M := M.carrier)))
    have hΩm := h2 L.indices
    have hπm := h2 L.mem
    have hωm := omega_mem (M := V)
    have hLPm := h2 (CaptureBranch.order L.toLevels).P_mem
    have hint_def : Definable2 V fun s R' ↦ s ∈ TD ∧ R' = interpNode Ω π s := by
      have hnm := nodes_mem hΩm
      have h0m := empty_mem V
      have h1' : Definable2 V fun s R' ↦ s = ∅ ∧ R' = nodes Ω := by zfdef
      have h2' : Definable2 V fun s R' ↦
          ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, s = ZFSet.pair α k ∧ R' = cone Ω π α k := by
        zfdef [def_cone hΩm hπm]
      exact (h1'.or h2').of_iff fun ρ _ ↦ by
        constructor
        · rintro (⟨he, hR⟩ | ⟨α, hα, k, hk, he, hR⟩)
          · rw [he, hR]; exact ⟨ZFSet.mem_insert ∅ _, (interpNode_empty Ω π).symm⟩
          · rw [he, hR]; exact ⟨ZFSet.mem_insert_of_mem ∅ (ZFSet.pair_mem_prod.mpr ⟨hα, hk⟩),
              (interpNode_pair Ω π α k).symm⟩
        · rintro ⟨hs, hR⟩
          rcases ZFSet.mem_insert_iff.mp hs with he | hn
          · exact .inl ⟨he, by rw [hR, he, interpNode_empty]⟩
          · obtain ⟨α, hα, k, hk, he⟩ := ZFSet.mem_prod.mp hn
            exact .inr ⟨α, hα, k, hk, he, by rw [hR, he, interpNode_pair]⟩
    have hdef3 : Definable1 V fun R ↦ ∃ p ∈ P.P, ∃ s ∈ TD,
        ZFSet.pair p s ∈ genericSet PS H ∧
        ∃ R' ∈ (CaptureBranch.order L.toLevels).P,
          (s ∈ TD ∧ R' = interpNode Ω π s) ∧ R' ⊆ R :=
      let hT := TransitiveModel.trans (M := V)
      let hN := TransitiveModel.nonempty (M := V)
      (DefinablePred.bex_const hT hPm (DefinablePred.bex_const hT hTDm
        ((Delta0Pred.pair_mem_const hT hN hHm 1 0).toDefinable.and
          (DefinablePred.bex_const hT hLPm
            ((hint_def.reindex (fun | 0 => 1 | _ => 0)).and
              (Delta0Pred.subset hT hN 0 3).toDefinable))))).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := V) hdef3 hLPm
  exact Set.Subset.antisymm h1 h3

/-- Helper: cast `HasProjection` along `0 + n = n`. -/
theorem proj0_cast (T : StrongThetaTower M X) (n : ℕ) :
    HasProjection (T.order 0) (T.order n) (T.forget 0 n) := by
  have h := T.proj 0 n
  have heq : T.order (0 + n) = T.order n := congrArg T.order (Nat.zero_add n)
  exact heq ▸ h

/-- Complete `StrongThetaTower.tree_step` for a Case 1 Souslin tree `π_name`
over `T.order 0` (staying `Tall` in every `T.order n`-generic extension). -/
@[nolint defsWithUnderscore]
def StrongThetaTower.tree_step (T : StrongThetaTower M X) (hX : X ∈ M.carrier)
    (hcomp : ∀ n k p, p ∈ (T.order (n + k)).P →
      apply (T.forget 0 n) (apply (T.forget n k) p) = apply (T.forget 0 (n + k)) p)
    (hπn : Name (T.order 0) π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hTall : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      LevelData (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name) →
      Tall (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name)) :
    StrongThetaTower M X where
  order n := treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
    (proj0_cast T n) hπn hlev
  forget n k := treeProdLeftGraph (T.order n) (T.order (n + k)) (T.order 0)
    (T.forget n k) (T.forget 0 (n + k)) (T.forget 0 n) π_name
    (proj0_cast T (n + k)) (proj0_cast T n) hπn hlev
  ccc n := treeProd_ccc (T.ccc n) fun G hG L ↦ (hTall n G hG L).ccc
  proj n k := hasProjection_treeProd_left (T.proj n k) (proj0_cast T (n + k)) (proj0_cast T n)
    (fun q hq ↦ hcomp n k q hq) hπn hlev
  quotient n H hH k := by
    let P := T.order n
    let Q := T.order (n + k)
    let g := T.forget n k
    let hπ := T.proj n k
    let PS := treeProdPoset P (T.order 0) (T.forget 0 n) π_name (proj0_cast T n) hπn hlev
    let QS := treeProdPoset Q (T.order 0) (T.forget 0 (n + k)) π_name
      (proj0_cast T (n + k)) hπn hlev
    let gS := treeProdLeftGraph P Q (T.order 0) g (T.forget 0 (n + k)) (T.forget 0 n)
      π_name (proj0_cast T (n + k)) (proj0_cast T n) hπn hlev
    let hπS := hasProjection_treeProd_left hπ (proj0_cast T (n + k)) (proj0_cast T n)
      (fun q hq ↦ hcomp n k q hq) hπn hlev
    let hG := treeProd_fst_generic hH
    let hK := treeProd_snd_generic (T.ccc n) hH
    let hG₀ := projImage_generic (proj0_cast T n) hG
    let L := (hlev _ hG₀).lift_of_height (projImage_ext_sub (proj0_cast T n) hG)
      (.inl (ccc_aleph1In_eq M P (T.ccc n) hG).symm)
    let W := (M.extend P hG).carrier
    let V := (M.extend PS hH).carrier
    have hVeq : V = ((M.extend P hG).extend (CaptureBranch.order L.toLevels) hK).carrier :=
      treeProd_extension (T.ccc n) hH
    have hfix : FixedCounts W V := by
      have hf := (hTall n (treeFst H) hG L).fixed hK
      exact ⟨hVeq.symm ▸ hf.sub,
        fun A hA Y hY hYA hYc ↦ hf.old A hA Y (hVeq ▸ hY) hYA (hVeq ▸ hYc)⟩
    have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
    have hsubMV : M.carrier ⊆ V := subset_genericExtension PS hH.one_mem
    have hk := zfNat_mem_omega.{u} k
    have hPos_eq : positives V X (zfNat k) = positives W X (zfNat k) := by
      ext A
      rw [mem_positives, mem_positives, hfix.borel_eq (hsubMW hX) hk,
        hfix.positive_iff (hsubMW hX) hk]
    obtain ⟨e₀, he₀m, he₀f, hcomp₀⟩ := T.quotient n (treeFst H) hG k
    have happ_gS {q s : ZFSet.{u}} (hq : q ∈ Q.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
        apply gS (ZFSet.pair q s) = ZFSet.pair (apply g q) s :=
      apply_eq_of_mem (isFunction_of_isFunc hπS.func)
        (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩,
          ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hs⟩,
          q, hq, s, hs, rfl, rfl⟩)
    let Pos := positives V X (zfNat k)
    let QC := quotientCarrier PS QS gS H
    have hPos_m : Pos ∈ V :=
      positives_mem (hsubMV hX) (hsubMV (TransitiveModel.trans omega_mem hk))
    have hQC_m : QC ∈ V := (quotientPoset PS QS gS hπS hH).P_mem
    have he₀mV : e₀ ∈ V := hfix.sub he₀m
    have h0mV : (∅ : ZFSet.{u}) ∈ V := empty_mem V
    let e := ZFSet.pairSep (fun A pr ↦ pr = ZFSet.pair (apply e₀ A) ∅) Pos QC
    have he_m : e ∈ V := pairSep_mem (by zfdef [def_app, app_mem]) hPos_m hQC_m
    have he_mem_QC : ∀ A ∈ Pos, ZFSet.pair (apply e₀ A) ∅ ∈ QC := by
      intro A hA
      have hA' : A ∈ positives W X (zfNat k) := hPos_eq ▸ hA
      obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hG).mp (apply_mem_codomain he₀f hA')
      refine (mem_quotientCarrier (hπ := hπS) hH).mpr
        ⟨mem_treeProd_iff.mpr ⟨hqQ, ZFSet.mem_insert ∅ _⟩, ?_⟩
      rw [happ_gS hqQ (ZFSet.mem_insert ∅ _)]
      obtain ⟨s₀, hqs₀⟩ := hqg
      have hs₀TD := (mem_treeProd_iff.mp (hH.subset hqs₀)).2
      exact hH.upward hqs₀
        (mem_treeProd_iff.mpr ⟨apply_mem_codomain hπ.func hqQ, ZFSet.mem_insert ∅ _⟩)
        (treeProd_le_iff.mpr ⟨apply_mem_codomain hπ.func hqQ, hs₀TD,
          apply_mem_codomain hπ.func hqQ, ZFSet.mem_insert ∅ _,
          P.le_refl _ (apply_mem_codomain hπ.func hqQ), .inl rfl⟩)
    have he_f : ZFSet.IsFunc Pos QC e := by
      refine ⟨Filling.pairSep_subset, fun A hA ↦ ?_⟩
      exact ⟨ZFSet.pair (apply e₀ A) ∅,
        Filling.pair_mem_pairSep.mpr ⟨hA, he_mem_QC A hA, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
    have he_app {A : ZFSet.{u}} (hA : A ∈ Pos) : apply e A = ZFSet.pair (apply e₀ A) ∅ :=
      apply_eq_of_mem (isFunction_of_isFunc he_f)
        (Filling.pair_mem_pairSep.mpr ⟨hA, he_mem_QC A hA, rfl⟩)
    refine ⟨e, he_m, he_f, fun A hA B hB hcompat ↦ ?_⟩
    have hA' : A ∈ positives W X (zfNat k) := hPos_eq ▸ hA
    have hB' : B ∈ positives W X (zfNat k) := hPos_eq ▸ hB
    obtain ⟨pr, hprQC, hleA, hleB⟩ := hcompat
    obtain ⟨hprQS, hprg⟩ := (mem_quotientCarrier (hπ := hπS) hH).mp hprQC
    obtain ⟨q, hqQ, s, hsTD, rfl⟩ := ZFSet.mem_prod.mp hprQS
    rw [happ_gS hqQ hsTD] at hprg
    have hq_QC : q ∈ quotientCarrier P Q g (treeFst H) :=
      (mem_quotientCarrier (hπ := hπ) hG).mpr ⟨hqQ, ⟨s, hprg⟩⟩
    have hle1 := (treeProd_le_iff.mp
      ((he_app hA) ▸ ((quotientPoset_le (hπ := hπS) hH).mp hleA).1)).2.2.2.2.1
    have hle2 := (treeProd_le_iff.mp
      ((he_app hB) ▸ ((quotientPoset_le (hπ := hπS) hH).mp hleB).1)).2.2.2.2.1
    have hposW := hcomp₀ A hA' B hB' ⟨q, hq_QC,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hle1, hq_QC, apply_mem_codomain he₀f hA'⟩,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hle2, hq_QC, apply_mem_codomain he₀f hB'⟩⟩
    exact (hfix.positive_iff (hsubMW hX) hk).mpr hposW
  embed n k := prodEmbed (T.embed n k)
  embed_mem n k pr hpr := by
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair]
    exact mem_treeProd_iff.mpr ⟨T.embed_mem n k p hp, hs⟩
  embed_mono n k pr₁ pr₂ hle := by
    obtain ⟨pr₁', h1', pr₂', h2', he⟩ := ZFSet.mem_prod.mp
      ((treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
        (proj0_cast T n) hπn hlev).le_subset hle)
    obtain ⟨p₁, hp₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp h1'
    obtain ⟨p₂, hp₂, s₂, hs₂, rfl⟩ := ZFSet.mem_prod.mp h2'
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    rw [he₁, he₂]
    rw [he₁, he₂] at hle
    obtain ⟨-, -, -, -, h1, h2⟩ := treeProd_le_iff.mp hle
    rw [prodEmbed_pair, prodEmbed_pair]
    refine treeProd_le_iff.mpr ⟨T.embed_mem n k p₁ hp₁, hs₁,
      T.embed_mem n k p₂ hp₂, hs₂, T.embed_mono n k p₁ p₂ h1, ?_⟩
    have heq := hcomp n k (T.embed n k p₁) (T.embed_mem n k p₁ hp₁)
    rw [T.forget_embed n k p₁ hp₁] at heq
    rwa [← heq]
  embed_def n k := by
    have hPm := (T.order n).P_mem
    have hTDm := treeDom_mem (aleph1In_mem (M := M.carrier))
    have hd := T.embed_def n k
    have hTM := TransitiveModel.trans (M := M.carrier)
    have h : Definable2 M.carrier fun pr₁ pr₂ ↦
        ∃ p ∈ (T.order n).P, ∃ s ∈ treeDom (aleph1In M.carrier), ∃ q ∈ M.carrier,
          pr₁ = ZFSet.pair p s ∧ (p ∈ (T.order n).P ∧ q = T.embed n k p) ∧
          pr₂ = ZFSet.pair q s := by zfdef [hd]
    refine h.of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨p, hp, s, hs, q, -, h1, ⟨-, rfl⟩, h2⟩
      exact ⟨h1 ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, by rw [h1, h2, prodEmbed_pair]⟩
    · rintro ⟨hmem, heq⟩
      obtain ⟨p, hp, s, hs, h1⟩ := ZFSet.mem_prod.mp hmem
      exact ⟨p, hp, s, hs, T.embed n k p, hTM (T.order (n + k)).P_mem (T.embed_mem n k p hp),
        h1, ⟨hp, rfl⟩, by rw [heq, h1, prodEmbed_pair]⟩
  embed_add n k r pr hpr := by
    obtain ⟨p, hp, s, -, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair, prodEmbed_pair, prodEmbed_pair, T.embed_add n k r p hp]
  forget_embed n k pr hpr := by
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    rw [prodEmbed_pair]
    have hf := (hasProjection_treeProd_left (T.proj n k) (proj0_cast T (n + k)) (proj0_cast T n)
      (fun q hq ↦ hcomp n k q hq) hπn hlev).func
    have happ := apply_eq_of_mem (isFunction_of_isFunc hf)
      (Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨T.embed_mem n k p hp, hs⟩,
          ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain (T.proj n k).func (T.embed_mem n k p hp), hs⟩,
          T.embed n k p, T.embed_mem n k p hp, s, hs, rfl, rfl⟩)
    rw [happ, T.forget_embed n k p hp]
  pull_cone n k b pr hb hpr hle := by
    obtain ⟨bq, hbq, bs, hbs, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hf := (hasProjection_treeProd_left (T.proj n k) (proj0_cast T (n + k)) (proj0_cast T n)
      (fun q hq ↦ hcomp n k q hq) hπn hlev).func
    have happ := apply_eq_of_mem (isFunction_of_isFunc hf)
      (Filling.pair_mem_pairSep.mpr ⟨hb,
        ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain (T.proj n k).func hbq, hbs⟩,
        bq, hbq, bs, hbs, rfl, rfl⟩)
    rw [happ] at hle
    obtain ⟨-, -, -, -, hl1, hl2⟩ := treeProd_le_iff.mp hle
    rw [prodEmbed_pair]
    refine treeProd_le_iff.mpr ⟨hbq, hbs, T.embed_mem n k p hp, hs,
      T.pull_cone n k bq p hbq hp hl1, ?_⟩
    rwa [← hcomp n k bq hbq]

end TopologyByExample.Forcing.CaptureTheta
