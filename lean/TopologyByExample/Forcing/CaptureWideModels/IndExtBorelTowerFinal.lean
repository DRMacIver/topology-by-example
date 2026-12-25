/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerDone

/-!
# `towerRO_case2_borel_step`: `TowerRO` transport for Case 2 (`C_l ↾ B`) steps

Finishes `TowerRO S'` for a Case 2 Borel-cone (`C_l ↾ B`) successor step
`S' : RemapStageData s c P_tag (insert δ δ)` over `S : RemapStageData s c P_tag δ`:

1. `borelShiftEmb` laws (`borelShiftEmb_zero`, `borelShiftEmb_comp`,
   `borelShiftEmb_preimage_eq`, `borelShiftEmb_proj_compat`).
2. `readSliceName` and `niceReadName`: explicit `R₀`-nice-names for
   `readSlice (val G₀ σ) q m` and `val G₀ σ`.
3. `uniform_mapCond_zero` and `uniform_mapCond_pos`: `TreePoset.Uniform`
   formulas expressing the `f n p` condition in `W_ln` using precomputed
   ground check-map tables and `uniform_isPointwiseEvalRel`.
4. `towerRO_case2_borel_step`: constructs `f n` via `roForceSet` and proves
   `hmono`, `hinc`, `hden`, `hcompat`, and `hz_eq`, applying
   `towerRO_of_dense_roMap_tower`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. `borelShiftEmb` laws for `ReadTableTower.shift_borel` -/

private theorem roLe_cast (S : RemapStageData s c P_tag δ) {a b : ℕ} (h : a = b)
    (x y : ZFSet.{u}) :
    (roPoset (S.iters a).poset).Le x y ↔ (roPoset (S.iters b).poset).Le x y := by
  subst h; exact Iff.rfl

private theorem roMem_cast (S : RemapStageData s c P_tag δ) {a b : ℕ} (h : a = b)
    (x : ZFSet.{u}) :
    x ∈ (roPoset (S.iters a).poset).P ↔ x ∈ (roPoset (S.iters b).poset).P := by
  subst h; exact Iff.rfl

private theorem mem_shift_borel_P {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (m : ℕ) {X : ZFSet.{u}} :
    X ∈ ((R.toReadTableTower.shift_borel l hq₀).order m).P ↔
      X ∈ (roPoset (S.iters (l + m)).poset).P ∧
      (roPoset (S.iters (l + m)).poset).Le X (R.toReadTableTower.embed l m q₀) := by
  change X ∈ ZFSet.sep (fun r ↦
    (roPoset (S.iters (l + m)).poset).Le r (R.toReadTableTower.embed l m q₀))
    (roPoset (S.iters (l + m)).poset).P ↔ _
  exact ZFSet.mem_sep

private theorem roEmbed_eq_embed {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ) :
    apply (roCompleteEmbed (S.emb (l + n) k)).fn (R.toReadTableTower.embed l n q₀) =
      R.toReadTableTower.embed l (n + k) q₀ := by
  let RT := R.toReadTableTower
  have hqb_n : RT.embed l n q₀ ∈ (roPoset (S.iters (l + n)).poset).P := RT.embed_mem l n q₀ hq₀
  rw [apply_roCompleteEmbed_bc (S.emb (l + n) k) hqb_n]
  have h2 : roEmbedRaw (S.emb (l + n) k) (RT.embed l n q₀) =
      roEmbedFn (S.emb (l + n) k) (RT.embed l n q₀) := by
    ext q
    rw [mem_roEmbedRaw_of_ro (S.emb (l + n) k) hqb_n]
    dsimp only [roEmbedFn]
    rw [mem_roClose]
    refine and_congr_right fun _ ↦ forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨p, hp, hc⟩
      have hpP := (mem_roCarrier.mp hqb_n).2.1 hp
      exact ⟨apply (S.emb (l + n) k).fn p, ZFSet.mem_sep.mpr
        ⟨(S.emb (l + n) k).apply_mem_P hpP, p, hp,
         pair_apply_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc)
           ((dom_eq_of_isFunc (S.emb (l + n) k).isFunc).symm ▸ hpP)⟩, hc⟩
    · rintro ⟨y, hy, hc⟩
      obtain ⟨_, p, hp, hpe⟩ := ZFSet.mem_sep.mp hy
      exact ⟨p, hp, (apply_eq_of_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc) hpe) ▸ hc⟩
  exact h2.trans (RT.embed_add l n k q₀ hq₀).symm

/-- `apply (borelShiftEmb R l hq₀ n k).fn A = apply (roCompleteEmbed (S.emb (l+n) k)).fn A`. -/
theorem apply_borelShiftEmb {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ)
    {A : ZFSet.{u}} (hA : A ∈ ((R.toReadTableTower.shift_borel l hq₀).order n).P) :
    apply (borelShiftEmb R l hq₀ n k).fn A = apply (roCompleteEmbed (S.emb (l + n) k)).fn A := by
  let Ts := R.toReadTableTower.shift_borel l hq₀
  let emb_raw := roCompleteEmbed (S.emb (l + n) k)
  obtain ⟨hAP, hAle⟩ := (mem_shift_borel_P R l hq₀ n).mp hA
  have hqb_n := R.toReadTableTower.embed_mem l n q₀ hq₀
  have hsub : apply emb_raw.fn A ∈ (Ts.order (n + k)).P :=
    (mem_shift_borel_P R l hq₀ (n + k)).mpr
      ⟨(roMem_cast S (Nat.add_assoc l n k) _).mp (emb_raw.apply_mem_P hAP),
       (roEmbed_eq_embed R l hq₀ n k) ▸
         (roLe_cast S (Nat.add_assoc l n k) _ _).mp (emb_raw.mono _ hAP _ hqb_n hAle)⟩
  exact apply_eq_of_mem (isFunction_of_isFunc (borelShiftEmb R l hq₀ n k).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hA, hsub, hA, rfl⟩)

/-- Identity law for `borelShiftEmb`. -/
theorem borelShiftEmb_zero {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n : ℕ)
    {A : ZFSet.{u}} (hA : A ∈ ((R.toReadTableTower.shift_borel l hq₀).order n).P) :
    apply (borelShiftEmb R l hq₀ n 0).fn A = A := by
  rw [apply_borelShiftEmb R l hq₀ n 0 hA]
  exact roCompleteEmbed_zero (S.emb (l + n) 0) (fun _ h ↦ S.apply_emb_zero (l + n) h)
    ((mem_shift_borel_P R l hq₀ n).mp hA).1

/-- Composition law for `borelShiftEmb`. -/
theorem borelShiftEmb_comp {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (m n k : ℕ)
    {A : ZFSet.{u}} (hA : A ∈ ((R.toReadTableTower.shift_borel l hq₀).order m).P) :
    apply (borelShiftEmb R l hq₀ m (n + k)).fn A =
      apply (borelShiftEmb R l hq₀ (m + n) k).fn (apply (borelShiftEmb R l hq₀ m n).fn A) := by
  rw [apply_borelShiftEmb R l hq₀ m (n + k) hA,
    apply_borelShiftEmb R l hq₀ (m + n) k ((borelShiftEmb R l hq₀ m n).apply_mem_P hA),
    apply_borelShiftEmb R l hq₀ m n hA]
  have aux : ∀ {a b : ℕ} (hab : a = b)
      (e₁ : CompleteEmbedding (S.iters (l + m)).poset (S.iters ((l + m) + n)).poset)
      (e₂ : CompleteEmbedding (S.iters ((l + m) + n)).poset (S.iters a).poset)
      (e₁₂ : CompleteEmbedding (S.iters (l + m)).poset (S.iters b).poset),
      (∀ q ∈ (S.iters (l + m)).poset.P, apply e₁₂.fn q = apply e₂.fn (apply e₁.fn q)) →
      ∀ B ∈ (roPoset (S.iters (l + m)).poset).P,
        apply (roCompleteEmbed e₁₂).fn B =
          apply (roCompleteEmbed e₂).fn (apply (roCompleteEmbed e₁).fn B) := by
    rintro _ _ rfl e₁ e₂ e₁₂ hc B hB
    exact roCompleteEmbed_comp e₁ e₂ e₁₂ hc hB
  have h1 := aux (Nat.add_assoc (l + m) n k)
    (S.emb (l + m) n) (S.emb ((l + m) + n) k) (S.emb (l + m) (n + k))
    (fun _ h ↦ S.emb_comm (l + m) n k h) A ((mem_shift_borel_P R l hq₀ m).mp hA).1
  rw [h1]
  have aux2 : ∀ {a b : ℕ} (hab : a = b) (X : ZFSet.{u}),
      apply (roCompleteEmbed (S.emb a k)).fn X = apply (roCompleteEmbed (S.emb b k)).fn X := by
    rintro _ _ rfl _; rfl
  exact aux2 (Nat.add_assoc l m n) _

/-- Local helper: evaluating `belowGraph` agrees with the underlying projection graph. -/
private theorem apply_belowG_f {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P) (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) :=
    ⟨Filling.pairSep_subset, fun y hy ↦ by
      obtain ⟨hyQ, hyq⟩ := ZFSet.mem_sep.mp
        (by change y ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hy; exact hy)
      exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy,
        (show apply g y ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
          ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩), rfl⟩,
        fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩⟩
  obtain ⟨hxQ, hxq⟩ := ZFSet.mem_sep.mp
    (by change x ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hx; exact hx)
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx,
      (show apply g x ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩), rfl⟩)

/-- Generic `belowPoset` projection-compatibility helper (avoids unfolding `shift_borel`). -/
private theorem belowPoset_roProj_compat {S : RemapStageData s c P_tag δ}
    (l n k : ℕ) {bn bnk p q : ZFSet.{u}}
    (hbn : bn ∈ (roPoset (S.iters (l + n)).poset).P)
    (hbnk : bnk ∈ (roPoset (S.iters (l + (n + k))).poset).P)
    (hp : p ∈ (belowPoset (roPoset (S.iters (l + n)).poset) hbn).P)
    (hq : q ∈ (belowPoset (roPoset (S.iters (l + (n + k))).poset) hbnk).P)
    (hfn : apply (roProjGraph (S.emb (l + n) k)) q ∈
      (belowPoset (roPoset (S.iters (l + n)).poset) hbn).P)
    (heq_b : apply (roCompleteEmbed (S.emb (l + n) k)).fn bn = bnk) :
    (belowPoset (roPoset (S.iters (l + n)).poset) hbn).Le
      (apply (roProjGraph (S.emb (l + n) k)) q) p ↔
    (belowPoset (roPoset (S.iters (l + (n + k))).poset) hbnk).Le
      q (apply (roCompleteEmbed (S.emb (l + n) k)).fn p) := by
  have hmb : ∀ {m : ℕ} {b x : ZFSet.{u}} (hb : b ∈ (roPoset (S.iters m).poset).P),
      x ∈ (belowPoset (roPoset (S.iters m).poset) hb).P →
      x ∈ (roPoset (S.iters m).poset).P ∧ (roPoset (S.iters m).poset).Le x b := by
    intro m b x hb hx
    change x ∈ ZFSet.sep (fun r ↦ (roPoset (S.iters m).poset).Le r b)
      (roPoset (S.iters m).poset).P at hx
    exact ZFSet.mem_sep.mp hx
  obtain ⟨hpP, hple⟩ := hmb hbn hp
  obtain ⟨hqP, hqle⟩ := hmb hbnk hq
  obtain ⟨_, hfle⟩ := hmb hbn hfn
  have hqP' : q ∈ (roPoset (S.iters ((l + n) + k)).poset).P :=
    (roMem_cast S (Nat.add_assoc l n k) _).mpr hqP
  have he_le : (roPoset (S.iters (l + (n + k))).poset).Le
      (apply (roCompleteEmbed (S.emb (l + n) k)).fn p) bnk :=
    heq_b ▸ (roLe_cast S (Nat.add_assoc l n k) _ _).mp
      ((roCompleteEmbed (S.emb (l + n) k)).mono _ hpP _ hbn hple)
  rw [belowPoset_le (hB := hbn), belowPoset_le (hB := hbnk)]
  have hiff := roProjGraph_compat (S.emb (l + n) k) hpP hqP'
  exact ⟨fun ⟨hl, _, _⟩ ↦ ⟨(roLe_cast S (Nat.add_assoc l n k) _ _).mp (hiff.mp hl),
      hqle, he_le⟩,
    fun ⟨hr, _, _⟩ ↦ ⟨hiff.mpr ((roLe_cast S (Nat.add_assoc l n k) _ _).mpr hr),
      hfle, hple⟩⟩

/-- Helper: `forget` on `FullThetaTower.shift_borel` agrees with the underlying `forget`. -/
private theorem apply_full_shift_borel_forget {M : CTM.{u}} {X : ZFSet.{u}}
    (T : FullThetaTower M X) (hX : X ∈ M.carrier) (l : ℕ) (qb : ℕ → ZFSet.{u})
    (hqb : ∀ n, qb n ∈ (T.order (l + n)).P)
    (hproj_q : ∀ n k, apply (T.forget (l + n) k) (qb (n + k)) = qb n)
    (honto : ∀ n k, ∀ p ∈ (T.order (l + n)).P, (T.order (l + n)).Le p (qb n) →
      ∃ r ∈ (T.order ((l + n) + k)).P, (T.order ((l + n) + k)).Le r (qb (n + k)) ∧
        apply (T.forget (l + n) k) r = p)
    (hpull : ∀ n k, ∀ b ∈ (T.order ((l + n) + k)).P,
      (T.order (l + n)).Le (apply (T.forget (l + n) k) b) (qb n) →
      (T.order ((l + n) + k)).Le b (qb (n + k)))
    (n k : ℕ) {q : ZFSet.{u}}
    (hq : q ∈ ((T.shift_borel hX l qb hqb hproj_q honto hpull).order (n + k)).P) :
    apply ((T.shift_borel hX l qb hqb hproj_q honto hpull).forget n k) q =
      apply (T.forget (l + n) k) q := by
  have hqb_nk' : qb (n + k) ∈ (T.order ((l + n) + k)).P := by
    rw [Nat.add_assoc]; exact hqb (n + k)
  obtain ⟨hqP, hqle⟩ := ZFSet.mem_sep.mp
    (by change q ∈ ZFSet.sep (fun r ↦ (T.order (l + (n + k))).Le r (qb (n + k)))
          (T.order (l + (n + k))).P at hq; exact hq)
  have hcast : ∀ {a b : ℕ} (hab : a = b) {x y : ZFSet.{u}},
      x ∈ (T.order a).P → (T.order a).Le x y → x ∈ (T.order b).P ∧ (T.order b).Le x y := by
    rintro _ _ rfl _ _ h1 h2; exact ⟨h1, h2⟩
  have hq_b : q ∈ (belowPoset (T.order ((l + n) + k)) hqb_nk').P := by
    change q ∈ ZFSet.sep (fun r ↦ (T.order ((l + n) + k)).Le r (qb (n + k)))
      (T.order ((l + n) + k)).P
    exact ZFSet.mem_sep.mpr (hcast (Nat.add_assoc l n k).symm hqP hqle)
  exact apply_belowG_f (T.proj (l + n) k) hqb_nk' hq_b

/-- Helper: `forget` on `shift_borel` agrees with `roProjGraph`. -/
theorem apply_shift_borel_forget {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ)
    {q : ZFSet.{u}} (hq : q ∈ ((R.toReadTableTower.shift_borel l hq₀).order (n + k)).P) :
    apply ((R.toReadTableTower.shift_borel l hq₀).forget n k) q =
      apply (roProjGraph (S.emb (l + n) k)) q := by
  let RT := R.toReadTableTower
  exact apply_full_shift_borel_forget RT.toFullThetaTower RT.X_mem l
    (fun m ↦ RT.embed l m q₀) (fun m ↦ RT.embed_mem l m q₀ hq₀)
    (fun n' k' ↦ by
      rw [RT.embed_add l n' k' q₀ hq₀]
      exact RT.forget_embed (l + n') k' _ (RT.embed_mem l n' q₀ hq₀))
    (fun n' k' p hp hle ↦
      ⟨RT.embed (l + n') k' p, RT.embed_mem (l + n') k' p hp,
       by rw [RT.embed_add l n' k' q₀ hq₀]
          exact RT.embed_mono (l + n') k' p _ hle,
       RT.forget_embed (l + n') k' p hp⟩)
    (fun n' k' b hb hle ↦ by
      rw [RT.embed_add l n' k' q₀ hq₀]
      exact RT.pull_cone (l + n') k' b _ hb (RT.embed_mem l n' q₀ hq₀) hle)
    n k hq

/-- Projection compatibility for `borelShiftEmb` (stated via `belowPoset` to avoid
re-unfolding `ReadTableTower.shift_borel`). -/
theorem borelShiftEmb_proj_compat {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ)
    {p q : ZFSet.{u}}
    (hp : p ∈ (belowPoset (roPoset (S.iters (l + n)).poset)
      (R.toReadTableTower.embed_mem l n q₀ hq₀)).P)
    (hq : q ∈ (belowPoset (roPoset (S.iters (l + (n + k))).poset)
      (R.toReadTableTower.embed_mem l (n + k) q₀ hq₀)).P)
    (hfn : apply (roProjGraph (S.emb (l + n) k)) q ∈
      (belowPoset (roPoset (S.iters (l + n)).poset)
        (R.toReadTableTower.embed_mem l n q₀ hq₀)).P) :
    (belowPoset (roPoset (S.iters (l + n)).poset)
      (R.toReadTableTower.embed_mem l n q₀ hq₀)).Le
      (apply (roProjGraph (S.emb (l + n) k)) q) p ↔
    (belowPoset (roPoset (S.iters (l + (n + k))).poset)
      (R.toReadTableTower.embed_mem l (n + k) q₀ hq₀)).Le
      q (apply (roCompleteEmbed (S.emb (l + n) k)).fn p) :=
  belowPoset_roProj_compat l n k
    (R.toReadTableTower.embed_mem l n q₀ hq₀)
    (R.toReadTableTower.embed_mem l (n + k) q₀ hq₀)
    hp hq hfn (roEmbed_eq_embed R l hq₀ n k)

/-- `preimage` along `borelShiftEmb` equals `projImage` along `T_shift.forget`. -/
theorem borelShiftEmb_preimage_eq {S : RemapStageData s c P_tag δ} (R : TowerRO S) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (roPoset (S.iters l).poset).P) (n k : ℕ)
    {G : Set ZFSet.{u}} (hG : IsGeneric ((R.toReadTableTower.shift_borel l hq₀).order (n + k)) G) :
    (borelShiftEmb R l hq₀ n k).preimage G =
      projImage ((R.toReadTableTower.shift_borel l hq₀).order n)
        ((R.toReadTableTower.shift_borel l hq₀).forget n k) G := by
  let Ts := R.toReadTableTower.shift_borel l hq₀
  ext A; constructor
  · rintro ⟨hA, hmem⟩
    have hAe := (borelShiftEmb R l hq₀ n k).apply_mem_P hA
    have hreq := apply_borelShiftEmb R l hq₀ n k hA
    have hfe := apply_shift_borel_forget R l hq₀ n k hAe
    have hfn : apply (roProjGraph (S.emb (l + n) k)) (apply (borelShiftEmb R l hq₀ n k).fn A) ∈
        (Ts.order n).P := by rw [← hfe]; exact apply_mem_codomain (Ts.proj n k).func hAe
    refine ⟨hA, apply (borelShiftEmb R l hq₀ n k).fn A, hmem, ?_⟩
    rw [hfe]
    exact (borelShiftEmb_proj_compat R l hq₀ n k hA hAe hfn).mpr
      (hreq ▸ (Ts.order (n + k)).le_refl _ hAe)
  · rintro ⟨hA, B, hBG, hle⟩
    have hB := hG.subset hBG
    have hreq := apply_borelShiftEmb R l hq₀ n k hA
    have hfe := apply_shift_borel_forget R l hq₀ n k hB
    have hfn : apply (roProjGraph (S.emb (l + n) k)) B ∈ (Ts.order n).P := by
      rw [← hfe]; exact apply_mem_codomain (Ts.proj n k).func hB
    rw [hfe] at hle
    exact ⟨hA, hG.upward hBG ((borelShiftEmb R l hq₀ n k).apply_mem_P hA)
      (hreq.symm ▸ (borelShiftEmb_proj_compat R l hq₀ n k hA hB hfn).mp hle)⟩

/-! ### 2. `readSliceName` and `niceReadName` -/

/-- Build an `R₀`-nice-name for `readSlice (val G₀ σ) q m ⊆ codeBase (zfNat m)`. -/
def readSliceName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier) (σ q : ZFSet.{u}) (m : ℕ) :
    ZFSet.{u} :=
  let CB := codeBase.{u} (zfNat m)
  ZFSet.sep (fun z ↦ ∃ w ∈ CB, ∃ r ∈ R₀.P,
    ForcesMem R₀ r (check R₀.one (ZFSet.pair q w)) σ ∧ z = ZFSet.pair (check R₀.one w) r)
    (ZFSet.prod (dom (check R₀.one CB)) R₀.P)

/-- `readSliceName` lies in `M.carrier`. -/
theorem readSliceName_mem {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    {σ q : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hq : q ∈ M.carrier) (m : ℕ) :
    readSliceName R₀ σ q m ∈ M.carrier := by
  let CB := codeBase.{u} (zfNat m)
  have hCBm : CB ∈ M.carrier := codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
  have _ := hσ; have _ := hq; have _ := R₀.P_mem; have _ := R₀.one_mem
  have hfm := definable3_forcesMem R₀
  have hck := definable2_check (M := M.carrier) R₀.one_mem
  have hd : Definable1 M.carrier fun z ↦ ∃ w ∈ CB, ∃ r ∈ R₀.P,
      ∃ cqw ∈ M.carrier, cqw = check R₀.one (ZFSet.pair q w) ∧ ForcesMem R₀ r cqw σ ∧
      ∃ cw ∈ M.carrier, cw = check R₀.one w ∧ z = ZFSet.pair cw r := by zfdef [hfm, hck]
  have hiff : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M.carrier) →
      ((∃ w ∈ CB, ∃ r ∈ R₀.P,
        ∃ cqw ∈ M.carrier, cqw = check R₀.one (ZFSet.pair q w) ∧ ForcesMem R₀ r cqw σ ∧
        ∃ cw ∈ M.carrier, cw = check R₀.one w ∧ ρ 0 = ZFSet.pair cw r) ↔
      (∃ w ∈ CB, ∃ r ∈ R₀.P,
        ForcesMem R₀ r (check R₀.one (ZFSet.pair q w)) σ ∧ ρ 0 = ZFSet.pair (check R₀.one w) r)) :=
    fun _ _ ↦ exists_congr fun w ↦ and_congr_right fun hw ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he1, hf, _, _, he2, hz⟩ ↦ ⟨he1 ▸ hf, he2 ▸ hz⟩,
       fun ⟨hf, hz⟩ ↦ ⟨_, check_mem R₀.one_mem (pair_mem hq (TransitiveModel.trans hCBm hw)), rfl,
         hf, _, check_mem R₀.one_mem (TransitiveModel.trans hCBm hw), rfl, hz⟩⟩
  have hd' : Definable1 M.carrier fun z ↦ ∃ w ∈ CB, ∃ r ∈ R₀.P,
      ForcesMem R₀ r (check R₀.one (ZFSet.pair q w)) σ ∧ z = ZFSet.pair (check R₀.one w) r :=
    hd.of_iff hiff
  unfold readSliceName
  exact sep_mem_of_definable hd'
    (prod_mem (dom_mem (check_mem R₀.one_mem hCBm)) R₀.P_mem)

/-- `readSliceName` is an `R₀.P`-name. -/
theorem readSliceName_isName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    (σ q : ZFSet.{u}) (m : ℕ) : IsName R₀.P (readSliceName R₀ σ q m) :=
  isName_iff.mpr fun z hz ↦ by
    unfold readSliceName at hz
    obtain ⟨hm, _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨x, hx⟩ := mem_dom.mp hc'
    obtain ⟨y, _, he⟩ := mem_check.mp hx
    exact ⟨_, _, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸ isName_check R₀.one_mem_P y⟩

/-- Evaluation of `readSliceName` in every `R₀`-generic `G₀`. -/
theorem val_readSliceName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    {σ q : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName R₀.P σ)
    (hq : q ∈ M.carrier) (m : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric R₀ G₀) :
    val G₀ (readSliceName R₀ σ q m) = readSlice (val G₀ σ) q m := by
  let CB := codeBase.{u} (zfNat m)
  have hCBm : CB ∈ M.carrier := codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
  refine ZFSet.ext fun w ↦ ?_
  rw [mem_readSlice]; constructor
  · intro hw
    obtain ⟨c', r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hw
    unfold readSliceName at hcr
    obtain ⟨_, w', hwCB, r', _, hfm, he⟩ := ZFSet.mem_sep.mp hcr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hG₀.one_mem]
    have hmem := (truth_mem hG₀ (check_mem R₀.one_mem (pair_mem hq
      (TransitiveModel.trans hCBm hwCB))) hσ (isName_check R₀.one_mem_P _) hσn).mpr
      ⟨r, hrG, hfm⟩
    rw [val_check hG₀.one_mem] at hmem
    exact ⟨hwCB, hmem⟩
  · rintro ⟨hwCB, hpair⟩
    have hmem : val G₀ (check R₀.one (ZFSet.pair q w)) ∈ val G₀ σ := by
      rwa [val_check hG₀.one_mem]
    obtain ⟨r, hrG, hfm⟩ := (truth_mem hG₀ (check_mem R₀.one_mem (pair_mem hq
      (TransitiveModel.trans hCBm hwCB))) hσ (isName_check R₀.one_mem_P _) hσn).mp hmem
    refine Forcing.mem_val.mpr ⟨check R₀.one w, r, ?_, hrG, val_check hG₀.one_mem w⟩
    unfold readSliceName
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_dom.mpr ⟨R₀.one, mem_check.mpr ⟨w, hwCB, rfl⟩⟩, hG₀.subset hrG⟩,
      w, hwCB, r, hG₀.subset hrG, hfm, rfl⟩

/-- Build an `R₀`-nice-name for `val G₀ σ ∩ (D × CB_m)`. -/
def niceReadName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier) (D σ : ZFSet.{u}) (m : ℕ) :
    ZFSet.{u} :=
  let P := ZFSet.prod D (codeBase.{u} (zfNat m))
  ZFSet.sep (fun z ↦ ∃ x ∈ P, ∃ r ∈ R₀.P,
    ForcesMem R₀ r (check R₀.one x) σ ∧ z = ZFSet.pair (check R₀.one x) r)
    (ZFSet.prod (dom (check R₀.one P)) R₀.P)

/-- `niceReadName` lies in `M.carrier`. -/
theorem niceReadName_mem {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    {D σ : ZFSet.{u}} (hD : D ∈ M.carrier) (hσ : σ ∈ M.carrier) (m : ℕ) :
    niceReadName R₀ D σ m ∈ M.carrier := by
  let P := ZFSet.prod D (codeBase.{u} (zfNat m))
  have hPm : P ∈ M.carrier :=
    prod_mem hD (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
  have _ := hσ; have _ := R₀.P_mem; have _ := R₀.one_mem
  have hfm := definable3_forcesMem R₀
  have hck := definable2_check (M := M.carrier) R₀.one_mem
  have hd : Definable1 M.carrier fun z ↦ ∃ x ∈ P, ∃ r ∈ R₀.P,
      ∃ cx ∈ M.carrier, cx = check R₀.one x ∧ ForcesMem R₀ r cx σ ∧ z = ZFSet.pair cx r := by
    zfdef [hfm, hck]
  have hiff : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M.carrier) →
      ((∃ x ∈ P, ∃ r ∈ R₀.P,
        ∃ cx ∈ M.carrier, cx = check R₀.one x ∧ ForcesMem R₀ r cx σ ∧ ρ 0 = ZFSet.pair cx r) ↔
      (∃ x ∈ P, ∃ r ∈ R₀.P,
        ForcesMem R₀ r (check R₀.one x) σ ∧ ρ 0 = ZFSet.pair (check R₀.one x) r)) :=
    fun _ _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, hf, hz⟩ ↦ ⟨he ▸ hf, he ▸ hz⟩,
       fun ⟨hf, hz⟩ ↦ ⟨_, check_mem R₀.one_mem (TransitiveModel.trans hPm hx), rfl, hf, hz⟩⟩
  have hd' : Definable1 M.carrier fun z ↦ ∃ x ∈ P, ∃ r ∈ R₀.P,
      ForcesMem R₀ r (check R₀.one x) σ ∧ z = ZFSet.pair (check R₀.one x) r :=
    hd.of_iff hiff
  unfold niceReadName
  exact sep_mem_of_definable hd'
    (prod_mem (dom_mem (check_mem R₀.one_mem hPm)) R₀.P_mem)

/-- `niceReadName` is an `R₀.P`-name. -/
theorem niceReadName_isName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    (D σ : ZFSet.{u}) (m : ℕ) : IsName R₀.P (niceReadName R₀ D σ m) :=
  isName_iff.mpr fun z hz ↦ by
    unfold niceReadName at hz
    obtain ⟨hm, _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨x, hx⟩ := mem_dom.mp hc'
    obtain ⟨y, _, he⟩ := mem_check.mp hx
    exact ⟨_, _, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸ isName_check R₀.one_mem_P y⟩

/-- Membership characterization of `readSlice (val G₀ (niceReadName ...)) q m`. -/
theorem mem_readSlice_niceReadName {M : CTM.{u}} (R₀ : ForcingPoset M.carrier)
    {D σ q : ZFSet.{u}} (hD : D ∈ M.carrier) (hq : q ∈ D) (hσ : σ ∈ M.carrier)
    (hσn : IsName R₀.P σ) (m : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric R₀ G₀) {w : ZFSet.{u}} :
    w ∈ readSlice (val G₀ σ) q m ↔
      w ∈ codeBase.{u} (zfNat m) ∧
      ∃ r ∈ R₀.P, r ∈ G₀ ∧
        ZFSet.pair (check R₀.one (ZFSet.pair q w)) r ∈ niceReadName R₀ D σ m := by
  have hPm : ZFSet.prod D (codeBase.{u} (zfNat m)) ∈ M.carrier :=
    prod_mem hD (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
  rw [mem_readSlice]
  refine and_congr_right fun hw ↦ ?_
  have hqw : ZFSet.pair q w ∈ ZFSet.prod D (codeBase.{u} (zfNat m)) :=
    ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩
  constructor
  · intro hp
    have hmem : val G₀ (check R₀.one (ZFSet.pair q w)) ∈ val G₀ σ := by
      rwa [val_check hG₀.one_mem]
    obtain ⟨r, hrG, hf⟩ := (truth_mem hG₀
      (check_mem R₀.one_mem (TransitiveModel.trans hPm hqw))
      hσ (isName_check R₀.one_mem_P _) hσn).mp hmem
    refine ⟨r, hG₀.subset hrG, hrG, ?_⟩
    unfold niceReadName
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_dom.mpr ⟨R₀.one, mem_check.mpr ⟨_, hqw, rfl⟩⟩, hG₀.subset hrG⟩,
      _, hqw, r, hG₀.subset hrG, hf, rfl⟩
  · rintro ⟨r, _, hrG, hmem⟩
    unfold niceReadName at hmem
    obtain ⟨_, x, hx, r', _, hf, he⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨hc, hr'⟩ := ZFSet.pair_inj.mp he
    have hx_eq : x = ZFSet.pair q w := by
      have h1 := congrArg (val G₀) hc
      rw [val_check hG₀.one_mem, val_check hG₀.one_mem] at h1
      exact h1.symm
    subst hx_eq; subst hr'
    have := (truth_mem hG₀ (check_mem R₀.one_mem (TransitiveModel.trans hPm hqw))
      hσ (isName_check R₀.one_mem_P _) hσn).mpr ⟨r, hrG, hf⟩
    rwa [val_check hG₀.one_mem] at this

/-! ### 3. `TreePoset.Uniform` formulas for `f n p` using precomputed check maps -/

/-- `pair (ρ a) (ρ b) ∈ ρ f` is `PureDelta0`. -/
private theorem pd0_pair_mem (a b f : ℕ) :
    Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ f :=
  (Forcing.PureDelta0.bex f (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff fun ρ ↦
    ⟨fun ⟨_, hp, he⟩ ↦ by
      simp only [envCons] at he; exact he ▸ hp,
     fun hp ↦ ⟨ZFSet.pair (ρ a) (ρ b), hp, by simp only [envCons]⟩⟩

/-- `ρ a = ∅` is `PureDelta0`. -/
private theorem pd0_eq_empty (a : ℕ) :
    Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦ ρ a = ∅ :=
  (Forcing.PureDelta0.ball a (Forcing.PureDelta0.not (Forcing.PureDelta0.mem 0 (a + 1)))).of_iff
    fun ρ ↦
    ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x hx (by simp only [envCons]; exact hx)).elim,
      fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩,
     fun h x hx ↦ (ZFSet.notMem_empty x (h ▸ hx)).elim⟩

/-- `∃ cw, pair (ρ x) cw ∈ ρ f ∧ pair cw (ρ r) ∈ ρ σ` is `PureDelta0`. -/
private theorem pd0_chk1_mem (x f r σ : ℕ) :
    Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦
      ∃ cw, ZFSet.pair (ρ x) cw ∈ ρ f ∧ ZFSet.pair cw (ρ r) ∈ ρ σ :=
  (Forcing.PureDelta0.bex f (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
    (Forcing.PureDelta0.and (Forcing.PureDelta0.isPair (x + 3) 0 2)
      (pd0_pair_mem 0 (r + 3) (σ + 3)))))).of_iff fun ρ ↦
    ⟨fun ⟨_, hp, _, _, cw, _, h1, h2⟩ ↦ by
      simp only [envCons] at h1 h2; exact ⟨cw, h1 ▸ hp, h2⟩,
     fun ⟨cw, h1, h2⟩ ↦ ⟨ZFSet.pair (ρ x) cw, h1, {ρ x, cw},
       by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
       cw, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
       by simp only [envCons], by simp only [envCons]; exact h2⟩⟩

/-- `∃ cw, pair (pair (ρ a) (ρ b)) cw ∈ ρ f ∧ pair cw (ρ r) ∈ ρ σ` is `PureDelta0`. -/
private theorem pd0_chk2_mem (a b f r σ : ℕ) :
    Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦
      ∃ cw, ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) cw ∈ ρ f ∧ ZFSet.pair cw (ρ r) ∈ ρ σ :=
  (Forcing.PureDelta0.bex f (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
    (Forcing.PureDelta0.and
      (Forcing.PureDelta0.bex 2 (Forcing.PureDelta0.bex 0
        (Forcing.PureDelta0.and
          (Forcing.PureDelta0.isPair (a + 5) (b + 5) 0)
          (Forcing.PureDelta0.isPair 0 2 4))))
      (pd0_pair_mem 0 (r + 3) (σ + 3)))))).of_iff fun ρ ↦
    ⟨fun ⟨_, hp, _, _, cw, _, ⟨_, _, _, _, h1, h2⟩, h3⟩ ↦ by
      simp only [envCons] at h1 h2 h3; exact ⟨cw, h1 ▸ h2 ▸ hp, h3⟩,
     fun ⟨cw, h1, h2⟩ ↦ ⟨ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) cw, h1,
       {ZFSet.pair (ρ a) (ρ b), cw},
       by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
       cw, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
       ⟨{ZFSet.pair (ρ a) (ρ b)},
         by unfold ZFSet.pair; exact ZFSet.mem_insert _ _,
         ZFSet.pair (ρ a) (ρ b),
         by change ZFSet.pair (ρ a) (ρ b) ∈ {ZFSet.pair (ρ a) (ρ b)}
            exact ZFSet.mem_singleton.mpr rfl,
         by simp only [envCons], by simp only [envCons]⟩,
       by simp only [envCons]; exact h2⟩⟩

/-- Build a ground check-map function `f : D → checks` mapping `x ↦ check one x`. -/
theorem exists_check_map {M : CTM.{u}} {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    {one : ZFSet.{u}} (hone : one ∈ M.carrier) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc D (dom (check one D)) f ∧
      ∀ x ∈ D, apply f x = check one x := by
  have hck := definable2_check (M := M.carrier) hone
  have hcd := dom_mem (check_mem hone hD)
  let f := ZFSet.pairSep (fun x y ↦ x ∈ D ∧ y = check one x) D (dom (check one D))
  have hf_m : f ∈ M.carrier := pairSep_mem (by zfdef [hck]) hD hcd
  have hmem_d : ∀ x ∈ D, check one x ∈ dom (check one D) := fun x hx ↦
    mem_dom.mpr ⟨one, mem_check.mpr ⟨x, hx, rfl⟩⟩
  have hf_f : ZFSet.IsFunc D (dom (check one D)) f :=
    ⟨Filling.pairSep_subset, fun x hx ↦
      ⟨check one x, Filling.pair_mem_pairSep.mpr ⟨hx, hmem_d x hx, hx, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  exact ⟨f, hf_m, hf_f, fun x hx ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hx, hmem_d x hx, hx, rfl⟩)⟩

/-- Bounded universal quantifier combinator for `TreePoset.Uniform`. -/
private theorem uniform_ball {P : (V : Set ZFSet.{u}) → [TransitiveModel V] →
    (ℕ → ZFSet.{u}) → Prop} (i : ℕ) (h : TreePoset.Uniform.{u} P) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ ∀ x ∈ ρ i, P V (envCons x ρ) :=
  (((TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 (i + 1))).and h.not).ex.not).of_iff
    fun V _ ρ hρ ↦ by
      simp only [envCons, not_exists, not_and, not_not]
      exact ⟨fun h' x hx ↦ h' x (TransitiveModel.trans (hρ i) hx) hx,
        fun h' x _ hx ↦ h' x hx⟩

/-- `TreePoset.Uniform` helper for `C_e` existence clause (common to `n = 0` and `n > 0`).
Indices: `0=σ_C, 1=R₀.P, 2=CB_l, 3=l, 4=z_l, 5=n1, 6=G_l, 7=chkN, 8=emb0`. -/
private theorem uniform_ce_zero :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      ∃ C_e ∈ W, C_e ⊆ ρ 2 ∧
        (∀ w ∈ ρ 2, w ∈ C_e ↔
          ∃ q ∈ ρ 1, (∃ er ∈ ρ 6, ZFSet.pair q er ∈ ρ 8) ∧
            ∃ cw, ZFSet.pair w cw ∈ ρ 7 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
        IsPointwiseEvalRel W C_e (ρ 3) (ρ 4) (ρ 5) := by
  have hsub : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ ρ 3 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.mem 0 4))
  have hiff : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ w ∈ ρ 3, w ∈ ρ 0 ↔
        ∃ q ∈ ρ 2, (∃ er ∈ ρ 7, ZFSet.pair q er ∈ ρ 9) ∧
          ∃ cw, ZFSet.pair w cw ∈ ρ 8 ∧ ZFSet.pair cw q ∈ ρ 1 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.iff
      (Forcing.PureDelta0.mem 0 1)
      (Forcing.PureDelta0.bex 3 (Forcing.PureDelta0.and
        (Forcing.PureDelta0.bex 9 (pd0_pair_mem 1 0 12))
        (pd0_chk1_mem 1 10 0 3)))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons]
  have hev : TreePoset.Uniform.{u} fun W _ ρ ↦
      IsPointwiseEvalRel W (ρ 0) (ρ 4) (ρ 5) (ρ 6) :=
    uniform_isPointwiseEvalRel.reindex fun | 0 => 0 | 1 => 4 | 2 => 5 | _ => 6
  exact (hsub.and (hiff.and hev)).ex.of_iff fun _ _ _ _ ↦ by
    simp only [envCons]

/-- `TreePoset.Uniform` helper for the `n > 0` body.
Indices: `0=σ_C, 1=σ_read, 2=Rₙ.P, 3=R₀.P, 4=CB_l, 5=CB_n, 6=n, 7=l, 8=z_n, 9=z_l,
10=n1, 11=G_ln, 12=p₀, 13=chk0, 14=chkN, 15=emb0, 16=hasD`. -/
private theorem uniform_mapCond_pos :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      ∃ g ∈ W,
        (∀ q ∈ ρ 2, q ∈ g ↔
          ∃ C ∈ W, C ⊆ ρ 5 ∧
            (∀ w ∈ ρ 5, w ∈ C ↔
              ∃ r ∈ ρ 3, (∃ er ∈ ρ 11, ZFSet.pair r er ∈ ρ 15) ∧
                ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ ρ 13 ∧ ZFSet.pair cw r ∈ ρ 1) ∧
            IsPointwiseEvalRel W C (ρ 6) (ρ 8) (ρ 10)) ∧
        ρ 12 ∈ g ∧
        (ρ 16 = ∅ ∨
          ∃ C_e ∈ W, C_e ⊆ ρ 4 ∧
            (∀ w ∈ ρ 4, w ∈ C_e ↔
              ∃ q ∈ g, ∃ cw, ZFSet.pair w cw ∈ ρ 14 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
            IsPointwiseEvalRel W C_e (ρ 7) (ρ 9) (ρ 10)) := by
  have hC_sub : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ ρ 8 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.mem 0 9))
  have hC_iff : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ w ∈ ρ 8, w ∈ ρ 0 ↔
        ∃ r ∈ ρ 6, (∃ er ∈ ρ 14, ZFSet.pair r er ∈ ρ 18) ∧
          ∃ cw, ZFSet.pair (ZFSet.pair (ρ 1) w) cw ∈ ρ 16 ∧ ZFSet.pair cw r ∈ ρ 4 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 8 (Forcing.PureDelta0.iff
      (Forcing.PureDelta0.mem 0 1)
      (Forcing.PureDelta0.bex 7 (Forcing.PureDelta0.and
        (Forcing.PureDelta0.bex 16 (pd0_pair_mem 1 0 21))
        (pd0_chk2_mem 3 1 18 0 6)))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons]
  have hC_ev : TreePoset.Uniform.{u} fun W _ ρ ↦
      IsPointwiseEvalRel W (ρ 0) (ρ 9) (ρ 11) (ρ 13) :=
    uniform_isPointwiseEvalRel.reindex fun | 0 => 0 | 1 => 9 | 2 => 11 | _ => 13
  have hC_ex := (hC_sub.and (hC_iff.and hC_ev)).ex
  have hq_body := (TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 1)).iff hC_ex
  have hq_iff := uniform_ball 3 hq_body
  have hCe_sub : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ ρ 6 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.mem 0 7))
  have hCe_iff : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ w ∈ ρ 6, w ∈ ρ 0 ↔
        ∃ q ∈ ρ 1, ∃ cw, ZFSet.pair w cw ∈ ρ 16 ∧ ZFSet.pair cw q ∈ ρ 2 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 6 (Forcing.PureDelta0.iff
      (Forcing.PureDelta0.mem 0 1)
      (Forcing.PureDelta0.bex 2 (pd0_chk1_mem 1 18 0 4))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons]
  have hCe_ev : TreePoset.Uniform.{u} fun W _ ρ ↦
      IsPointwiseEvalRel W (ρ 0) (ρ 9) (ρ 11) (ρ 12) :=
    uniform_isPointwiseEvalRel.reindex fun | 0 => 0 | 1 => 9 | 2 => 11 | _ => 12
  have hCe_ex := (hCe_sub.and (hCe_iff.and hCe_ev)).ex
  have hp0_in : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 13 ∈ ρ 0 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 13 0)
  have hdisj := (TreePoset.Uniform.bounded (pd0_eq_empty 17)).or hCe_ex
  exact (hq_iff.and (hp0_in.and hdisj)).ex.of_iff fun _ _ _ _ ↦ by
    simp only [envCons]

/-! ### 4. Ground shift-map and `PureDelta0` sub-tuple relation -/

/-- Ground finite bijection `i ↦ zfNat (off + i)` on `zfNat len`. -/
def shiftIdxMap (off len : ℕ) : ZFSet.{u} :=
  zfFinSeq len fun i : Fin len ↦ zfNat (off + i.val)

theorem shiftIdxMap_mem {M : CTM.{u}} (off len : ℕ) :
    shiftIdxMap.{u} off len ∈ M.carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have haux : ∀ k : ℕ, zfFinSeq k (fun i : Fin k ↦ zfNat (off + i.val)) ∈ M.carrier := by
    intro k; induction k with
    | zero =>
      have : zfFinSeq 0 (fun i : Fin 0 ↦ zfNat (off + i.val)) = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ let ⟨i, _⟩ := mem_zfFinSeq_iff.mp hz; i.elim0,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact this ▸ empty_mem M.carrier
    | succ k ih =>
      have heq : zfFinSeq (k + 1) (fun i : Fin (k + 1) ↦ zfNat (off + i.val)) =
          insert (ZFSet.pair (zfNat k) (zfNat (off + k)))
            (zfFinSeq k (fun i : Fin k ↦ zfNat (off + i.val))) :=
        ZFSet.ext fun z ↦ by
          rw [mem_zfFinSeq_iff, ZFSet.mem_insert_iff, mem_zfFinSeq_iff]
          constructor
          · rintro ⟨i, rfl⟩
            by_cases h : i.val = k
            · left; simp [h]
            · right; exact ⟨⟨i.val, by omega⟩, rfl⟩
          · rintro (rfl | ⟨i, rfl⟩)
            · exact ⟨⟨k, Nat.lt_succ_self k⟩, rfl⟩
            · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
      rw [heq]
      exact insert_mem (pair_mem (TransitiveModel.trans hω (zfNat_mem_omega k))
        (TransitiveModel.trans hω (zfNat_mem_omega (off + k)))) ih
  exact haux len

theorem mem_shiftIdxMap {off len : ℕ} {i j : ZFSet.{u}} :
    ZFSet.pair i j ∈ shiftIdxMap.{u} off len ↔
      ∃ k : Fin len, i = zfNat k.val ∧ j = zfNat (off + k.val) := by
  unfold shiftIdxMap
  rw [mem_zfFinSeq_iff]
  exact exists_congr fun _ ↦ ZFSet.pair_inj

/-- `s` equals the sub-tuple of `z` indexed by `m` (`i ↦ off + i`). -/
def IsSliceRel (s z m : ZFSet.{u}) : Prop :=
  (∀ p ∈ s, ∃ q ∈ m, ∃ r ∈ z, ∃ i j y,
    q = ZFSet.pair i j ∧ r = ZFSet.pair j y ∧ p = ZFSet.pair i y) ∧
  (∀ q ∈ m, ∀ r ∈ z, ∀ i j y,
    q = ZFSet.pair i j → r = ZFSet.pair j y → ZFSet.pair i y ∈ s)

theorem isSliceRel_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {off len l n : ℕ} (hle : off + len ≤ l + n)
    {s z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + n))) :
    IsSliceRel s z (shiftIdxMap.{u} off len) ↔
      s = zfFinSeq len (fun i : Fin len ↦ apply z (zfNat (off + i.val))) := by
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz
  constructor
  · rintro ⟨h1, h2⟩
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨q, hqm, r, hrz, i, j, y, rfl, rfl, rfl⟩ := h1 p hp
      obtain ⟨k, rfl, rfl⟩ := mem_shiftIdxMap.mp hqm
      have hy : y = apply z (zfNat (off + k.val)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hzf) hrz).symm
      subst hy
      exact mem_zfFinSeq_iff.mpr ⟨k, rfl⟩
    · obtain ⟨k, rfl⟩ := mem_zfFinSeq_iff.mp hp
      exact h2 _ (mem_shiftIdxMap.mpr ⟨k, rfl, rfl⟩) _
        (pair_apply_mem (isFunction_of_isFunc hzf)
          ((dom_eq_of_isFunc hzf).symm ▸ (index_mem ⟨off + k.val, Nat.lt_of_lt_of_le
            (Nat.add_lt_add_left k.isLt off) hle⟩)))
        _ _ _ rfl rfl
  · rintro rfl
    refine ⟨fun p hp ↦ ?_, fun q hqm r hrz i j y hq hr ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := mem_zfFinSeq_iff.mp hp
      exact ⟨_, mem_shiftIdxMap.mpr ⟨k, rfl, rfl⟩,
        _, pair_apply_mem (isFunction_of_isFunc hzf)
          ((dom_eq_of_isFunc hzf).symm ▸ (index_mem ⟨off + k.val, Nat.lt_of_lt_of_le
            (Nat.add_lt_add_left k.isLt off) hle⟩)),
        _, _, _, rfl, rfl, rfl⟩
    · subst hq; subst hr
      obtain ⟨k, rfl, rfl⟩ := mem_shiftIdxMap.mp hqm
      have hy : y = apply z (zfNat (off + k.val)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hzf) hrz).symm
      subst hy
      exact mem_zfFinSeq_iff.mpr ⟨k, rfl⟩

private theorem uniform_isSliceRel (s z m : ℕ) :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ IsSliceRel (ρ s) (ρ z) (ρ m) := by
  have h1 : Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ s, ∃ q ∈ ρ m, ∃ r ∈ ρ z, ∃ i j y,
        q = ZFSet.pair i j ∧ r = ZFSet.pair j y ∧ p = ZFSet.pair i y :=
    (Forcing.PureDelta0.ball s (Forcing.PureDelta0.bex (m + 1) (Forcing.PureDelta0.bex (z + 2)
      (Forcing.PureDelta0.bex 1 (Forcing.PureDelta0.bex 0
        (Forcing.PureDelta0.bex 2 (Forcing.PureDelta0.bex 0
          (Forcing.PureDelta0.bex 4 (Forcing.PureDelta0.bex 0
            (Forcing.PureDelta0.and (Forcing.PureDelta0.isPair 4 2 7)
              (Forcing.PureDelta0.and (Forcing.PureDelta0.isPair 2 0 6)
                (Forcing.PureDelta0.isPair 4 0 8)))))))))))).of_iff fun ρ ↦ by
      constructor
      · intro h p hp
        obtain ⟨q, hqm, r, hrz, _, _, i, _, _, _, j, _, _, _, y, _, h1, h2, h3⟩ := h p hp
        simp only [envCons] at h1 h2 h3
        exact ⟨q, hqm, r, hrz, i, j, y, h1, h2, h3⟩
      · intro h p hp
        obtain ⟨q, hqm, r, hrz, i, j, y, rfl, rfl, rfl⟩ := h p hp
        refine ⟨_, hqm, _, hrz,
          {i, j}, by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
          i, ZFSet.mem_insert _ _,
          {j, y}, by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
          j, ZFSet.mem_insert _ _,
          {j, y}, by change {j, y} ∈ ZFSet.pair j y; unfold ZFSet.pair
                     exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
          y, ⟨by simp only [envCons]; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
              by simp only [envCons], by simp only [envCons], by simp only [envCons]⟩⟩
  have h2 : Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦
      ∀ q ∈ ρ m, ∀ r ∈ ρ z, ∀ i j y,
        q = ZFSet.pair i j → r = ZFSet.pair j y → ZFSet.pair i y ∈ ρ s :=
    (Forcing.PureDelta0.ball m (Forcing.PureDelta0.ball (z + 1)
      (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 0
        (Forcing.PureDelta0.ball 2 (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 4 (Forcing.PureDelta0.ball 0
            (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 2 7)
              (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 2 0 6)
                (pd0_pair_mem 4 0 (s + 8)))))))))))).of_iff fun ρ ↦ by
      constructor
      · intro h q hqm r hrz i j y hq hr
        have hp1 : {i, j} ∈ q := hq ▸ (by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        have hp2 : {j, y} ∈ r := hr ▸ (by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        have := h q hqm r hrz {i, j} hp1 i (ZFSet.mem_insert _ _)
          {j, y} hp2 j (ZFSet.mem_insert _ _)
          {j, y} hp2 y (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          (by simp only [envCons]; exact hq) (by simp only [envCons]; exact hr)
        simpa only [envCons] using this
      · intro h q hqm r hrz _ _ i _ _ _ j _ _ _ y _ hq hr
        simp only [envCons] at hq hr ⊢
        exact h q hqm r hrz i j y hq hr
  exact TreePoset.Uniform.bounded (h1.and h2)

/-- Combined `TreePoset.Uniform` predicate for `f 0 p` using `z_full` and `m_tf`.
Indices: `0=σ_C, 1=R₀.P, 2=CB_l, 3=l, 4=z_full, 5=n1, 6=G_ln, 7=p₀, 8=chkN, 9=emb0,
10=hasD, 11=m_tf`. -/
theorem uniform_mapCond_zero_s :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      (∃ er ∈ ρ 6, ZFSet.pair (ρ 7) er ∈ ρ 9) ∧
      (ρ 10 = ∅ ∨
        ∃ z_l ∈ W, IsSliceRel z_l (ρ 4) (ρ 11) ∧
        ∃ C_e ∈ W, C_e ⊆ ρ 2 ∧
          (∀ w ∈ ρ 2, w ∈ C_e ↔
            ∃ q ∈ ρ 1, (∃ er ∈ ρ 6, ZFSet.pair q er ∈ ρ 9) ∧
              ∃ cw, ZFSet.pair w cw ∈ ρ 8 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
          IsPointwiseEvalRel W C_e (ρ 3) z_l (ρ 5)) := by
  have h1 : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∃ er ∈ ρ 6, ZFSet.pair (ρ 7) er ∈ ρ 9 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.bex 6 (pd0_pair_mem 8 0 10))
  have hce := uniform_ce_zero.reindex fun
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | 5 => 6 | 6 => 7 | 7 => 9 | _ => 10
  have hzl := ((uniform_isSliceRel 0 5 12).and hce).ex
  exact (h1.and ((TreePoset.Uniform.bounded (pd0_eq_empty 10)).or hzl)).of_iff fun _ _ _ _ ↦ by
    simp only [envCons, Function.comp_apply]

/-- Combined `TreePoset.Uniform` predicate for `f n p` (`n > 0`) using `z_full` directly.
Indices: `0=σ_C, 1=σ_read, 2=Rₙ.P, 3=R₀.P, 4=CB_l, 5=CB_n, 6=n, 7=l, 8=z_full, 9=n1,
10=G_ln, 11=p₀, 12=chk0, 13=chkN, 14=emb0, 15=hasD, 16=m_df, 17=m_tf`. -/
theorem uniform_mapCond_pos_s :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      ∃ z_n ∈ W, IsSliceRel z_n (ρ 8) (ρ 16) ∧
      ∃ z_l ∈ W, IsSliceRel z_l (ρ 8) (ρ 17) ∧
      ∃ g ∈ W,
        (∀ q ∈ ρ 2, q ∈ g ↔
          ∃ C ∈ W, C ⊆ ρ 5 ∧
            (∀ w ∈ ρ 5, w ∈ C ↔
              ∃ r ∈ ρ 3, (∃ er ∈ ρ 10, ZFSet.pair r er ∈ ρ 14) ∧
                ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ ρ 12 ∧ ZFSet.pair cw r ∈ ρ 1) ∧
            IsPointwiseEvalRel W C (ρ 6) z_n (ρ 9)) ∧
        ρ 11 ∈ g ∧
        (ρ 15 = ∅ ∨
          ∃ C_e ∈ W, C_e ⊆ ρ 4 ∧
            (∀ w ∈ ρ 4, w ∈ C_e ↔
              ∃ q ∈ g, ∃ cw, ZFSet.pair w cw ∈ ρ 13 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
            IsPointwiseEvalRel W C_e (ρ 7) z_l (ρ 9)) := by
  have hbody := uniform_mapCond_pos.reindex fun
    | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
    | 8 => 1 | 9 => 0 | 10 => 11 | 11 => 12 | 12 => 13 | 13 => 14 | 14 => 15
    | 15 => 16 | 16 => 17 | k => k + 2
  exact ((uniform_isSliceRel 0 9 17).and ((uniform_isSliceRel 0 10 19).and hbody).ex).ex.of_iff
    fun _ _ _ _ ↦ by simp only [envCons, Function.comp_apply]

end TopologyByExample.Forcing.CaptureWideModels
