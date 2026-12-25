/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DetCodeSub
public import TopologyByExample.Forcing.CaptureTheta.TupleZero
public import TopologyByExample.Forcing.CaptureTheta.TupleStep
public import TopologyByExample.Forcing.CaptureTheta.TupleTreeStep

/-!
# `ReadTupleTower`: `TupleTower` with deterministic condition-reading codes

We enrich `TupleTower M X` with the deterministic condition-reading invariant
needed at Laver-fan (`L`) steps and countable-cofinality limits:

> For every `0 < n`, every condition `p ∈ (order n).P`, and every
> `order 0`-generic `G₀`, there exists a deterministic Borel code
> `C ∈ M[G₀]` of arity `n` evaluating on Cantor space in `M[G₀]` such that
> for every `order n`-generic `G` projecting to `G₀`:
> `p ∈ G ↔ evalCodeOn M[G] n C (val G (z_name n))`.

Because `C` lives in `M[G₀]` (not `M`), every successor stage simply uses its
own new stage-0 parameter:
- `ReadTupleTower.zero'`: `rectCode M.carrier (binCode M) n p ∈ M`;
- `ReadTupleTower.tree_step`: `C(p)` if `u ∈ G_S`, else `emptyCode`;
- `ReadTupleTower.shift_borel`: `substFirstCode M[G_l] l n z_l (C(p))`
  (via `DetCodeSub.exists_substFirstCode`).

We also record the two trivial functoriality equations `forget_zero_id` and
`forget_comp_zero` (plus `forget_comp_add` for `shift_borel`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureBranch

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-- A `TupleTower M X` equipped with functorial projections to `order 0` and
deterministic Borel-code readings of conditions over any `order 0`-generic. -/
structure ReadTupleTower (M : CTM.{u}) (X : ZFSet.{u}) extends TupleTower M X where
  /-- `forget m 0` acts as the identity on `(order (m + 0)).P`. -/
  forget_add_zero : ∀ m q, q ∈ (order (m + 0)).P → apply (forget m 0) q = q
  /-- `forget` composes functorially across all arities. -/
  forget_comp : ∀ m n k q, q ∈ (order (m + (n + k))).P →
    apply (forget m (n + k)) q =
      apply (forget m n) (apply (forget (m + n) k) q)
  /-- Deterministic Borel-code reading of conditions over any `order 0`-generic. -/
  read_cond : ∀ n, 0 < n → ∀ p ∈ (order n).P,
    ∀ G₀, ∀ hG₀ : IsGeneric (order 0) G₀,
    ∃ C ∈ (M.extend (order 0) hG₀).carrier,
      C ⊆ codeBase (zfNat n) ∧
      (∃ A ∈ (M.extend (order 0) hG₀).carrier,
        HasEval (M.extend (order 0) hG₀).carrier
          (cantorRealsIn (M.extend (order 0) hG₀).carrier) (zfNat n) C A) ∧
      ∀ G, ∀ hG : IsGeneric (order n) G,
        projImage (order 0) (forget 0 n) G = G₀ →
        (p ∈ G ↔ evalCodeOn (M.extend (order n) hG).carrier n C (val G (z_name n)))

/-! ### Helper: `sacksSubtree` separates from any tree missing `s` -/

private theorem not_inTreeBody_of_cone {V : Set ZFSet.{u}} [TransitiveModel V]
    {T₁ T₂ s x : ZFSet.{u}} (hT₁ : IsSacksTree V T₁) (hs : s ∈ T₁) (hns : s ∉ T₂)
    (hcone : ∀ t ∈ T₁, t ⊆ s ∨ s ⊆ t)
    (hx : x ∈ cantorRealsIn V) (hbody : InTreeBody x T₁) :
    ¬ InTreeBody x T₂ := by
  intro hx₂
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp (hT₁.2.1 hs)
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hm
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hrf : ZFSet.IsFunc (zfNat r) (zfNat.{u} 2) (restrict x (zfNat r)) :=
    ⟨fun z hz ↦ by
        obtain ⟨hzm, a, ha, y, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hxf.1 hzm)).2⟩,
      fun a ha ↦ by
        obtain ⟨y, hy, hu⟩ := hxf.2 a (isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) ha)
        exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩, fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩
  have hmem_r : restrict x (zfNat r) ∈ T₁ :=
    hbody (restrict x (zfNat r)) (mem_finSeqs.mpr ⟨zfNat r, zfNat_mem_omega r, hrf⟩)
      (fun _ hz ↦ (mem_restrict.mp hz).1)
  have heq : restrict x (zfNat r) = s := by
    rcases hcone _ hmem_r with h1 | h2
    · refine ZFSet.ext fun w ↦ ⟨fun hw ↦ h1 hw, fun hw ↦ ?_⟩
      obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hw)
      obtain ⟨y', hy'⟩ := mem_dom.mp ((dom_eq_of_isFunc hrf).symm ▸ ha)
      have hye := (isFunction_of_isFunc hsf).2 a y' y (h1 hy') hw
      exact hye ▸ hy'
    · refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ h2 hw⟩
      obtain ⟨hws, a, ha, y, rfl⟩ := mem_restrict.mp hw
      obtain ⟨y', hy'⟩ := mem_dom.mp ((dom_eq_of_isFunc hsf).symm ▸ ha)
      have hye := (isFunction_of_isFunc hxf).2 a y y' hws (mem_restrict.mp (h2 hy')).1
      exact hye ▸ hy'
  exact hns (hx₂ s (mem_finSeqs.mpr ⟨zfNat r, zfNat_mem_omega r, hsf⟩)
    (heq ▸ fun _ hz ↦ (mem_restrict.mp hz).1))

/-- Local helper: evaluating `belowGraph` agrees with the underlying projection graph. -/
private theorem apply_belowG' {P Q : ForcingPoset M.carrier} {g q₀ x : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hq₀ : q₀ ∈ Q.P) (hx : x ∈ (belowPoset Q hq₀).P) :
    apply (belowGraph P Q g hq₀ hπ) x = apply g x := by
  let PB := belowPoset P (apply_mem_codomain hπ.func hq₀)
  let QB := belowPoset Q hq₀
  have hfunc : ZFSet.IsFunc QB.P PB.P (belowGraph P Q g hq₀ hπ) := by
    refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
    obtain ⟨hyQ, hyq⟩ := ZFSet.mem_sep.mp
      (by change y ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hy; exact hy)
    exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy,
      (show apply g y ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ q₀ hq₀ hyq⟩), rfl⟩,
      fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
  obtain ⟨hxQ, hxq⟩ := ZFSet.mem_sep.mp
    (by change x ∈ ZFSet.sep (fun p ↦ Q.Le p q₀) Q.P at hx; exact hx)
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hx,
      (show apply g x ∈ ZFSet.sep (fun p ↦ P.Le p (apply g q₀)) P.P from
        ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ q₀ hq₀ hxq⟩), rfl⟩)

/-! ### 1. Base constructor: `ReadTupleTower.zero'` -/

/-- Upgrade `TupleTower.zero' c` to `ReadTupleTower M c.X` using `rectCode`. -/
def ReadTupleTower.zero' (c : Construction M.carrier) : ReadTupleTower M c.X where
  toTupleTower := TupleTower.zero' c
  forget_add_zero := fun m q hq ↦ by
    have hqf := c.forest.mem_power.mp hq
    rw [show apply ((TupleTower.zero' c).forget m 0) q = dropLast m q from
      apply_forgetZero c hq]
    refine func_ext (dropLast_func hqf) hqf fun i hi ↦ apply_dropLast hqf hi
  forget_comp := fun m n k q hq ↦ by
    have hq_r : q ∈ (extraZero c ((m + n) + k)).P := Nat.add_assoc m n k ▸ hq
    have hqf := c.forest.mem_power.mp hq
    have hqf_r := c.forest.mem_power.mp hq_r
    have hL := c.forest.mem_power.mp
      (apply_mem_codomain ((TupleTower.zero' c).proj m (n + k)).func hq)
    have hM := c.forest.mem_power.mp
      (apply_mem_codomain ((TupleTower.zero' c).proj (m + n) k).func hq_r)
    have hR := c.forest.mem_power.mp
      (apply_mem_codomain ((TupleTower.zero' c).proj m n).func (c.forest.mem_power.mpr hM))
    refine func_ext hL hR fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    have h1 : apply (apply (forgetZero c m (n + k)) q) (zfNat j.val) = apply q (zfNat j.val) := by
      have := apply_forgetZero c hq; rw [this]
      exact apply_dropLast hqf (index_mem j)
    have h2 : apply (apply (forgetZero c m n) (apply (forgetZero c (m + n) k) q)) (zfNat j.val) =
        apply q (zfNat j.val) := by
      have hM_P : apply (forgetZero c (m + n) k) q ∈ (extraZero c (m + n)).P :=
        c.forest.mem_power.mpr hM
      rw [apply_forgetZero c hM_P]
      have hM' : ZFSet.IsFunc (zfNat (m + n)) c.J (apply (forgetZero c (m + n) k) q) := hM
      rw [apply_dropLast hM' (index_mem j),
        apply_forgetZero c hq_r,
        apply_dropLast hqf_r (index_mem ⟨j.val, by omega⟩)]
    exact h1.trans h2.symm
  read_cond := by
    intro n hn p hp G₀ hG₀
    let e := ProperIteration.binCode M
    have heM : e ∈ M.carrier := ProperIteration.binCode_mem M
    have he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e :=
      ProperIteration.isInjection_binCode M
    have hMG₀ : M.carrier ⊆ (M.extend (extraZero c 0) hG₀).carrier :=
      subset_genericExtension (extraZero c 0) hG₀.one_mem
    have hpM : p ∈ M.carrier := TransitiveModel.trans (extraZero c n).P_mem hp
    let C := rectCode M.carrier e n p
    have hCM : C ∈ M.carrier := (rectCode_mem_sub (V := M.carrier) hn heM he_inj hpM).1
    have hev₀ := hasEval_rectCode_of_sub (V := M.carrier)
      (W := (M.extend (extraZero c 0) hG₀).carrier) hMG₀ hn heM he_inj hpM
    have hA₀ : ZFSet.sep (fun z ↦ ∀ i ∈ zfNat n, InTreeBody (apply z i) (apply p i))
        (tuples (M.extend (extraZero c 0) hG₀).carrier
          (cantorRealsIn (M.extend (extraZero c 0) hG₀).carrier) (zfNat n)) ∈
        (M.extend (extraZero c 0) hG₀).carrier := by
      obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := hev₀
      rw [← hA]; exact apply_mem hEm (empty_mem _)
    refine ⟨C, hMG₀ hCM, hev₀.1, ⟨_, hA₀, hev₀⟩, fun G hG _ ↦ ?_⟩
    have hMG : M.carrier ⊆ (M.extend (extraZero c n) hG).carrier :=
      subset_genericExtension (extraZero c n) hG.one_mem
    have hzM := (TupleTower.zero' c).z_mem_tuples n G hG
    change p ∈ G ↔ evalCodeOn (M.extend (extraZero c n) hG).carrier n
      (rectCode M.carrier e n p) (val G ((TupleTower.zero' c).z_name n))
    rw [evalCodeOn_rectCode hMG hn heM he_inj hpM hzM]
    constructor
    · intro hpG i hi
      change InTreeBody (apply (val G (sacksTupleName c n)) i) (apply p i)
      rw [apply_val_sacksTupleName c hG hi]
      exact inTreeBody_of_generic c hG hi hpG
    · intro hall
      by_contra hnot
      let D := ZFSet.sep (fun r ↦ (extraZero c n).Le r p ∨
        ∃ i ∈ zfNat n, ∃ s ∈ apply r i, s ∉ apply p i ∧
          ∀ t ∈ apply r i, t ⊆ s ∨ s ⊆ t) (extraZero c n).P
      have hDm : D ∈ M.carrier := sep_mem_of_definable
        (by
          have hnm : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
          zfdef [CapturePatterns.le_def (extraZero c n), def_app (V := M.carrier),
            app_mem (V := M.carrier)]) (extraZero c n).P_mem
      have hDd : (extraZero c n).IsDense D := by
        intro q hq
        by_cases hsub : ∀ i ∈ zfNat n, apply q i ⊆ apply p i
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl (c.forest.le_iff.mpr
            ⟨c.forest.mem_power.mp hq, c.forest.mem_power.mp hp, hsub⟩)⟩,
            (extraZero c n).le_refl q hq⟩
        · push Not at hsub
          obtain ⟨i, hi, hns⟩ := hsub
          have hex : ∃ s ∈ apply q i, s ∉ apply p i := by
            by_contra h; push Not at h; exact hns h
          obtain ⟨s, hs, hsn⟩ := hex
          have hqf := c.forest.mem_power.mp hq
          have hTi := apply_mem_codomain hqf hi
          have hcone := c.forest.cone _ hTi s hs
          let r := insert (ZFSet.pair i (sacksSubtree (apply q i) s))
            (ZFSet.sep (fun w ↦ ∃ j ∈ zfNat n, j ≠ i ∧ w = ZFSet.pair j (apply q j)) q)
          have hrf : ZFSet.IsFunc (zfNat n) c.J r := by
            refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
            · rcases ZFSet.mem_insert_iff.mp hw with rfl | hw'
              · exact ZFSet.pair_mem_prod.mpr ⟨hi, hcone⟩
              · obtain ⟨_, j, hj, _, rfl⟩ := ZFSet.mem_sep.mp hw'
                exact ZFSet.pair_mem_prod.mpr ⟨hj, apply_mem_codomain hqf hj⟩
            · by_cases hai : a = i
              · subst hai
                refine ⟨sacksSubtree (apply q a) s, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                · exact (ZFSet.pair_inj.mp he).2
                · obtain ⟨_, j, _, hjne, he⟩ := ZFSet.mem_sep.mp hy'
                  exact (hjne (ZFSet.pair_inj.mp he).1.symm).elim
              · refine ⟨apply q a, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
                  ⟨pair_apply_mem (isFunction_of_isFunc hqf) ((dom_eq_of_isFunc hqf).symm ▸ ha),
                   a, ha, hai, rfl⟩), fun y hy ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                · exact (hai (ZFSet.pair_inj.mp he).1).elim
                · obtain ⟨_, j, _, _, he⟩ := ZFSet.mem_sep.mp hy'
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
          have hrP : r ∈ (extraZero c n).P := c.forest.mem_power.mpr hrf
          have hri : apply r i = sacksSubtree (apply q i) s :=
            apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert _ _)
          have hrj : ∀ j ∈ zfNat n, j ≠ i → apply r j = apply q j := fun j hj hne ↦
            apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert_of_mem _
              (ZFSet.mem_sep.mpr ⟨pair_apply_mem (isFunction_of_isFunc hqf)
                ((dom_eq_of_isFunc hqf).symm ▸ hj), j, hj, hne, rfl⟩))
          have hrq : (extraZero c n).Le r q := c.forest.le_iff.mpr ⟨hrf, hqf, fun j hj ↦ by
            by_cases hji : j = i
            · subst hji; rw [hri]; exact fun _ h ↦ (ZFSet.mem_sep.mp h).1
            · rw [hrj j hj hji]⟩
          have hsr : s ∈ apply r i := by
            rw [hri]; exact ZFSet.mem_sep.mpr ⟨hs, .inl fun _ h ↦ h⟩
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inr ⟨i, hi, s, hsr, hsn,
            fun t ht ↦ (ZFSet.mem_sep.mp (hri ▸ ht)).2⟩⟩, hrq⟩
      obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hrD).2 with hrp | ⟨i, hi, s, hsr, hsn, hcone⟩
      · exact hnot (hG.upward hrG hp hrp)
      · have hrf := c.forest.mem_power.mp (hG.subset hrG)
        have hTi_M : IsSacksTree M.carrier (apply r i) :=
          mem_sacksP.mp (c.forest.sub (apply_mem_codomain hrf hi))
        have hTi_G : IsSacksTree (M.extend (extraZero c n) hG).carrier (apply r i) :=
          ⟨hMG hTi_M.1, hTi_M.2⟩
        have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hzM
        have hbody : InTreeBody (apply (val G ((TupleTower.zero' c).z_name n)) i) (apply r i) := by
          change InTreeBody (apply (val G (sacksTupleName c n)) i) (apply r i)
          rw [apply_val_sacksTupleName c hG hi]
          exact inTreeBody_of_generic c hG hi hrG
        exact not_inTreeBody_of_cone hTi_G hsr hsn hcone
          (apply_mem_codomain hzf hi) hbody (hall i hi)

/-! ### 2. Case 1 `S` tree step: `ReadTupleTower.tree_step` -/

set_option linter.longDeclaration false in
/-- Lift `ReadTupleTower` across a Case 1 Souslin tree step (`S`). -/
@[nolint defsWithUnderscore]
def ReadTupleTower.tree_step (T : ReadTupleTower M X)
    (π_name : ZFSet.{u}) (hπn : Name (T.order 0) π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hTall : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      LevelData (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name) →
      Tall (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name)) :
    ReadTupleTower M X :=
  let hcomp : ∀ n k q, q ∈ (T.order (n + k)).P →
      apply (T.forget 0 n) (apply (T.forget n k) q) = apply (T.forget 0 (n + k)) q :=
    fun n k q hq ↦ by
      have h := (T.forget_comp 0 n k q (by simpa [Nat.zero_add] using hq)).symm
      simpa [Nat.zero_add] using h
  let Ts := TupleTower.tree_step T.toTupleTower hcomp hπn hlev hTall
  { toTupleTower := Ts
    forget_add_zero := fun m q hq ↦ by
      obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      have hL := hasProjection_treeProd_left (T.proj m 0)
        (proj0_cast T.toStrongThetaTower (m + 0)) (proj0_cast T.toStrongThetaTower m)
        (fun x hx ↦ hcomp m 0 x hx) hπn hlev
      have happ := apply_eq_of_mem (isFunction_of_isFunc hL.func)
        (Filling.pair_mem_pairSep.mpr
          ⟨hq, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj m 0).func hp, hu⟩,
           p, hp, u, hu, rfl, rfl⟩)
      change apply (treeProdLeftGraph _ _ _ _ _ _ _ _ _ _ _) (ZFSet.pair p u) = ZFSet.pair p u
      rw [happ, T.forget_add_zero m p hp]
    forget_comp := fun m n k q hq ↦ by
      obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      have hL1 := hasProjection_treeProd_left (T.proj m (n + k))
        (proj0_cast T.toStrongThetaTower (m + (n + k))) (proj0_cast T.toStrongThetaTower m)
        (fun x hx ↦ hcomp m (n + k) x hx) hπn hlev
      have hL2 := hasProjection_treeProd_left (T.proj (m + n) k)
        (proj0_cast T.toStrongThetaTower ((m + n) + k)) (proj0_cast T.toStrongThetaTower (m + n))
        (fun x hx ↦ hcomp (m + n) k x hx) hπn hlev
      have hL3 := hasProjection_treeProd_left (T.proj m n)
        (proj0_cast T.toStrongThetaTower (m + n)) (proj0_cast T.toStrongThetaTower m)
        (fun x hx ↦ hcomp m n x hx) hπn hlev
      have h1 := apply_eq_of_mem (isFunction_of_isFunc hL1.func)
        (Filling.pair_mem_pairSep.mpr
          ⟨hq, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj m (n + k)).func hp, hu⟩,
           p, hp, u, hu, rfl, rfl⟩)
      have hp_r : p ∈ (T.order ((m + n) + k)).P := Nat.add_assoc m n k ▸ hp
      have hq_r : ZFSet.pair p u ∈ (Ts.order ((m + n) + k)).P :=
        ZFSet.pair_mem_prod.mpr ⟨hp_r, hu⟩
      have h2 := apply_eq_of_mem (isFunction_of_isFunc hL2.func)
        (Filling.pair_mem_pairSep.mpr
          ⟨hq_r, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj (m + n) k).func hp_r, hu⟩,
           p, hp_r, u, hu, rfl, rfl⟩)
      have h3 := apply_eq_of_mem (isFunction_of_isFunc hL3.func)
        (Filling.pair_mem_pairSep.mpr
          ⟨mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj (m + n) k).func hp_r, hu⟩,
           mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj m n).func
             (apply_mem_codomain (T.proj (m + n) k).func hp_r), hu⟩,
           apply (T.forget (m + n) k) p, apply_mem_codomain (T.proj (m + n) k).func hp_r,
           u, hu, rfl, rfl⟩)
      change apply (treeProdLeftGraph _ _ _ _ _ _ _ _ _ _ _) (ZFSet.pair p u) =
        apply (treeProdLeftGraph _ _ _ _ _ _ _ _ _ _ _)
          (apply (treeProdLeftGraph _ _ _ _ _ _ _ _ _ _ _) (ZFSet.pair p u))
      rw [h1, h2, h3, T.forget_comp m n k p hp]
    read_cond := by
      intro n hn pr hpr H₀ hH₀
      obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpr
      have hG₀ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower 0)
        (hπn := hπn) (hlev := hlev) hH₀
      have hsub₀ : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (Ts.order 0) hH₀).carrier :=
        fun x hx ↦ projImage_ext_sub (hasProjection_treeProdFst
          (proj0_cast T.toStrongThetaTower 0) hπn hlev) hH₀ (by
          change x ∈ genericExtension _ _ _ at hx ⊢
          rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH₀])
      let W₀ := (M.extend (Ts.order 0) hH₀).carrier
      by_cases huH : ∃ q₀ ∈ (T.order 0).P, ZFSet.pair q₀ u ∈ H₀
      · obtain ⟨C, hCM₀, hCsub, ⟨A, hAM₀, hev⟩, hread⟩ :=
          T.read_cond n hn p hp (treeFst H₀) hG₀
        obtain ⟨A', hA'W₀, hev'⟩ := hasEval_cantor_lift hsub₀ hCM₀ hev
        refine ⟨C, hsub₀ hCM₀, hCsub, ⟨A', hA'W₀, hev'⟩, fun H hH hproj ↦ ?_⟩
        have hG := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
          (hπn := hπn) (hlev := hlev) hH
        have hW₀W : W₀ ⊆ (M.extend (Ts.order n) hH).carrier := fun x hx ↦ by
          have hHn : IsGeneric (Ts.order (0 + n)) H := by simpa [Nat.zero_add] using hH
          have h' := projImage_ext_sub (Ts.proj 0 n) hHn
            (show x ∈ (M.extend (Ts.order 0) (projImage_generic (Ts.proj 0 n) hHn)).carrier from by
              change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hproj])
          simpa [Nat.zero_add] using h'
        have hGW : (M.extend (T.order n) hG).carrier ⊆ (M.extend (Ts.order n) hH).carrier :=
          fun x hx ↦ projImage_ext_sub (hasProjection_treeProdFst
            (proj0_cast T.toStrongThetaTower n) hπn hlev) hH (by
            change x ∈ genericExtension _ _ _ at hx ⊢
            rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH])
        have hc_proj : projImage (T.order 0) (T.forget 0 n) (treeFst H) = treeFst H₀ := by
          have hHn : IsGeneric (Ts.order (0 + n)) H := by simpa [Nat.zero_add] using hH
          have h0c : ∀ x ∈ (T.order (0 + n)).P,
              apply (T.forget 0 0) (apply (T.forget 0 n) x) = apply (T.forget 0 (0 + n)) x := by
            intro x hx
            have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
            simpa [Nat.zero_add] using h.symm
          have := treeFst_projImage_left (T.proj 0 n)
            (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
            h0c hπn hlev hHn
          have hproj_c : projImage (Ts.order 0) (Ts.forget 0 n) H = H₀ := by
            simpa [Nat.zero_add] using hproj
          have heq_f : projImage (T.order 0) (T.forget 0 n) (treeFst H) = treeFst H₀ := by
            rw [← this]; exact congrArg treeFst hproj_c
          exact heq_f
        have hG₀G : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG).carrier :=
          fun x hx ↦ by
            have hGn : IsGeneric (T.order (0 + n)) (treeFst H) := by simpa [Nat.zero_add] using hG
            have h' := projImage_ext_sub (T.proj 0 n) hGn
              (show x ∈ (M.extend (T.order 0) (projImage_generic (T.proj 0 n) hGn)).carrier from by
                change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hc_proj])
            simpa [Nat.zero_add] using h'
        have hpu_iff : ZFSet.pair p u ∈ H ↔ p ∈ treeFst H := by
          constructor
          · intro hmem; exact ⟨u, hmem⟩
          · rintro ⟨v, hv⟩
            obtain ⟨q₀, hq₀, hq₀u⟩ := huH
            have hq₀u_img : ZFSet.pair q₀ u ∈ projImage (Ts.order 0) (Ts.forget 0 n) H :=
              hproj.symm ▸ hq₀u
            obtain ⟨-, pr', hpr'H, hpr'le⟩ := hq₀u_img
            obtain ⟨p', hp', u', hu', rfl⟩ := ZFSet.mem_prod.mp (hH.subset hpr'H)
            have h0c : ∀ x ∈ (T.order (0 + n)).P,
                apply (T.forget 0 0) (apply (T.forget 0 n) x) = apply (T.forget 0 (0 + n)) x := by
              intro x hx
              have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
              simpa [Nat.zero_add] using h.symm
            have hLn := hasProjection_treeProd_left (T.proj 0 n)
              (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
              h0c hπn hlev
            have hp'_0n : p' ∈ (T.order (0 + n)).P := by simpa [Nat.zero_add] using hp'
            have hpr'_0n : ZFSet.pair p' u' ∈
                (treeProdPoset (T.order (0 + n)) (T.order 0) (T.forget 0 (0 + n)) π_name
                  (proj0_cast T.toStrongThetaTower (0 + n)) hπn hlev).P :=
              mem_treeProd_iff.mpr ⟨hp'_0n, hu'⟩
            have happ := apply_eq_of_mem (isFunction_of_isFunc hLn.func)
              (Filling.pair_mem_pairSep.mpr
                ⟨hpr'_0n, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj 0 n).func hp'_0n, hu'⟩,
                 p', hp'_0n, u', hu', rfl, rfl⟩)
            have hpr'_le' : (Ts.order 0).Le (ZFSet.pair (apply (T.forget 0 n) p') u')
                (ZFSet.pair q₀ u) := by
              change (Ts.order 0).Le (apply (treeProdLeftGraph (T.order 0) (T.order (0 + n))
                (T.order 0) (T.forget 0 n) (T.forget 0 (0 + n)) (T.forget 0 0) π_name
                _ _ hπn hlev) (ZFSet.pair p' u')) (ZFSet.pair q₀ u) at hpr'le
              rwa [happ] at hpr'le
            obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed hv hpr'H
            obtain ⟨r, hr, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
            have hle1 := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
              (hπn := hπn) (hlev := hlev).mp hw1).2.2.2.2
            have hle2 := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
              (hπn := hπn) (hlev := hlev).mp hw2).2.2.2.2
            exact hH.upward hwH hpr
              (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
                (hπn := hπn) (hlev := hlev).mpr ⟨hr, hs, hp, hu, hle1.1,
                treeNodeLe_trans hπn hlev
                  (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hr)
                  ((T.order 0).le_refl _
                    (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hr))
                  ((proj0_cast T.toStrongThetaTower n).mono r hr p' hp' hle2.1)
                  hle2.2 (by
                    have h := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower 0)
                      (hπn := hπn) (hlev := hlev).mp hpr'_le').2.2.2.2.2
                    rwa [T.forget_add_zero 0 _
                      (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hp')] at h)⟩)
        have hz_eq : val H (Ts.z_name n) = val (treeFst H) (T.z_name n) := by
          have h := val_pullName
            (P := treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
              (proj0_cast T.toStrongThetaTower n) hπn hlev)
            (P₀ := T.order n)
            (g₀ := treeProdFstGraph (T.order n) (T.order 0) (T.forget 0 n) π_name
              (proj0_cast T.toStrongThetaTower n) hπn hlev) hH (T.z_isName n).isName
          rw [projImage_treeProdFst_eq_treeFst _ hπn hlev hH] at h
          exact h
        rw [hpu_iff, hread (treeFst H) hG hc_proj, hz_eq]
        obtain ⟨AG, hAG, hevG⟩ := hasEval_cantor_lift hG₀G hCM₀ hev
        obtain ⟨AH, hAH, hevH⟩ := hasEval_cantor_lift (hG₀G.trans hGW) hCM₀ hev
        exact evalCodeOn_abs hGW (T.z_mem_tuples n (treeFst H) hG) ⟨AG, hAG, hevG⟩ ⟨AH, hAH, hevH⟩
      · push Not at huH
        refine ⟨emptyCode W₀ n, emptyCode_mem n,
          (hasEval_emptyCode cantorRealsIn_mem hn).1,
          ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩,
          fun H hH hproj ↦ ?_⟩
        have hW₀W : W₀ ⊆ (M.extend (Ts.order n) hH).carrier := fun x hx ↦ by
          have hHn : IsGeneric (Ts.order (0 + n)) H := by simpa [Nat.zero_add] using hH
          have h' := projImage_ext_sub (Ts.proj 0 n) hHn
            (show x ∈ (M.extend (Ts.order 0) (projImage_generic (Ts.proj 0 n) hHn)).carrier from by
              change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hproj])
          simpa [Nat.zero_add] using h'
        rw [evalCodeOn_iff_of_hasEval (hasEval_emptyCode_of_sub hW₀W hn)]
        refine ⟨fun hmem ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
        have hLn := hasProjection_treeProd_left (T.proj 0 n)
          (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
          (fun x hx ↦ by
            have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
            simpa [Nat.zero_add] using h.symm)
          hπn hlev
        have hp_0n : p ∈ (T.order (0 + n)).P := by simpa [Nat.zero_add] using hp
        have hpr_0n : ZFSet.pair p u ∈ (treeProdPoset (T.order (0 + n)) (T.order 0)
            (T.forget 0 (0 + n)) π_name (proj0_cast T.toStrongThetaTower (0 + n)) hπn hlev).P :=
          mem_treeProd_iff.mpr ⟨hp_0n, hu⟩
        have happ := apply_eq_of_mem (isFunction_of_isFunc hLn.func)
          (Filling.pair_mem_pairSep.mpr
            ⟨hpr_0n, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj 0 n).func hp_0n, hu⟩,
             p, hp_0n, u, hu, rfl, rfl⟩)
        have hmem₀ : ZFSet.pair (apply (T.forget 0 n) p) u ∈ H₀ := by
          rw [← hproj]
          have hmemP : ZFSet.pair (apply (T.forget 0 n) p) u ∈ (Ts.order 0).P :=
            mem_treeProd_iff (hπ₀ := proj0_cast T.toStrongThetaTower 0)
              (hπn := hπn) (hlev := hlev).mpr
              ⟨apply_mem_codomain (T.proj 0 n).func hp_0n, hu⟩
          refine ⟨hmemP, ZFSet.pair p u, hmem, ?_⟩
          have hle : (Ts.order 0).Le (apply (treeProdLeftGraph (T.order 0) (T.order (0 + n))
              (T.order 0) (T.forget 0 n) (T.forget 0 (0 + n)) (T.forget 0 0) π_name
              (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
              hπn hlev) (ZFSet.pair p u)) (ZFSet.pair (apply (T.forget 0 n) p) u) := by
            rw [happ]; exact (Ts.order 0).le_refl _ hmemP
          exact hle
        exact (huH _ (apply_mem_codomain (T.proj 0 n).func hp_0n) hmem₀).elim }

/-! ### 3. Case 2 `C_l ↾ B` shift: `ReadTupleTower.shift_borel` -/

set_option linter.longDeclaration false in
/-- Shift a `ReadTupleTower M X` across a Case 2 `C_l ↾ B` step below any
condition `q₀ ∈ (T.order l).P`, using `DetCodeSub.exists_substFirstCode`. -/
@[nolint defsWithUnderscore]
def ReadTupleTower.shift_borel (T : ReadTupleTower M X) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : ReadTupleTower M X :=
  let Ts := TupleTower.shift_borel T.toTupleTower l hq₀
  { toTupleTower := Ts
    forget_add_zero := fun m q hq ↦ by
      have hqb : q ∈ (belowPoset (T.order ((l + m) + 0)) (T.embed_mem l (m + 0) q₀ hq₀)).P := hq
      have h1 := apply_belowG' (T.proj (l + m) 0) (T.embed_mem l (m + 0) q₀ hq₀) hqb
      have hq' : q ∈ (T.order ((l + m) + 0)).P :=
        (ZFSet.mem_sep.mp (by
          change q ∈ ZFSet.sep (fun p ↦ (T.order ((l + m) + 0)).Le p _) _ at hqb; exact hqb)).1
      change apply (belowGraph (T.order (l + m)) (T.order ((l + m) + 0)) (T.forget (l + m) 0)
        (T.embed_mem l (m + 0) q₀ hq₀) (T.proj (l + m) 0)) q = q
      rw [h1, T.forget_add_zero (l + m) q hq']
    forget_comp := fun m n k q hq ↦ by
      have hq_sep : q ∈ (T.order (l + (m + (n + k)))).P ∧
          (T.order (l + (m + (n + k)))).Le q (T.embed l (m + (n + k)) q₀) :=
        ZFSet.mem_sep.mp (by
          change q ∈ ZFSet.sep (fun p ↦ (T.order (l + (m + (n + k)))).Le p _) _ at hq; exact hq)
      have hq' : q ∈ (T.order (l + (m + (n + k)))).P := hq_sep.1
      have hq_l : q ∈ (T.order ((l + m) + (n + k))).P := by rwa [← Nat.add_assoc] at hq'
      have heq_a : (l + m) + (n + k) = ((l + m) + n) + k := (Nat.add_assoc (l + m) n k).symm
      have hq_le : (T.order (l + (m + (n + k)))).Le q (T.embed l (m + (n + k)) q₀) :=
        hq_sep.2
      have hq_le_l : (T.order ((l + m) + (n + k))).Le q (T.embed l (m + (n + k)) q₀) := by
        simpa [Nat.add_assoc] using hq_le
      have h1 := apply_belowG' (T.proj (l + m) (n + k))
        (by rw [Nat.add_assoc]; exact T.embed_mem l (m + (n + k)) q₀ hq₀)
        (show q ∈ ZFSet.sep (fun p ↦ (T.order ((l + m) + (n + k))).Le p _) _ from
          ZFSet.mem_sep.mpr ⟨hq_l, hq_le_l⟩)
      have h2 := apply_belowG' (T.proj ((l + m) + n) k)
        (by rw [Nat.add_assoc, Nat.add_assoc]; exact T.embed_mem l (m + (n + k)) q₀ hq₀)
        (show q ∈ ZFSet.sep (fun p ↦ (T.order (((l + m) + n) + k)).Le p _) _ from
          ZFSet.mem_sep.mpr ⟨heq_a ▸ hq_l, by simpa [Nat.add_assoc] using hq_le⟩)
      have hq_mn : apply (T.forget ((l + m) + n) k) q ∈ (T.order ((l + m) + n)).P :=
        apply_mem_codomain (T.proj ((l + m) + n) k).func (heq_a ▸ hq_l)
      have h3 := apply_belowG' (T.proj (l + m) n)
        (by rw [Nat.add_assoc]; exact T.embed_mem l (m + n) q₀ hq₀)
        (show apply (T.forget ((l + m) + n) k) q ∈
            ZFSet.sep (fun p ↦ (T.order ((l + m) + n)).Le p _) _ from
          ZFSet.mem_sep.mpr ⟨hq_mn, by
            have hemb_mn : T.embed l (m + n) q₀ ∈ (T.order ((l + m) + n)).P := by
              rw [Nat.add_assoc]; exact T.embed_mem l (m + n) q₀ hq₀
            have hadd := T.embed_add l (m + n) k q₀ hq₀
            have hle_emb : (T.order (((l + m) + n) + k)).Le q
                (T.embed ((l + m) + n) k (T.embed l (m + n) q₀)) := by
              have := hadd; rw [← Nat.add_assoc] at this
              rw [← this]; simpa [Nat.add_assoc] using hq_le
            have h := (T.proj ((l + m) + n) k).mono _ (heq_a ▸ hq_l) _
              (T.embed_mem ((l + m) + n) k _ hemb_mn) hle_emb
            rwa [T.forget_embed ((l + m) + n) k _ hemb_mn] at h⟩)
      have h1' : apply (Ts.forget m (n + k)) q = apply (T.forget (l + m) (n + k)) q := h1
      have h2' : apply (Ts.forget (m + n) k) q = apply (T.forget ((l + m) + n) k) q := by
        have hqb_k : T.embed l ((m + n) + k) q₀ ∈ (T.order ((l + (m + n)) + k)).P := by
          rw [Nat.add_assoc]; exact T.embed_mem l ((m + n) + k) q₀ hq₀
        have hq_k : q ∈ (belowPoset (T.order ((l + (m + n)) + k)) hqb_k).P :=
          show q ∈ ZFSet.sep (fun p ↦ (T.order ((l + (m + n)) + k)).Le p
            (T.embed l ((m + n) + k) q₀)) (T.order ((l + (m + n)) + k)).P from
          ZFSet.mem_sep.mpr ⟨by simpa [Nat.add_assoc] using hq',
            by simpa [Nat.add_assoc] using hq_le⟩
        have h2a := apply_belowG' (T.proj (l + (m + n)) k) hqb_k hq_k
        have heq_f : apply (T.forget (l + (m + n)) k) q = apply (T.forget ((l + m) + n) k) q := by
          have hc : ∀ {a b : ℕ} (h : a = b),
              apply (T.forget a k) q = apply (T.forget b k) q := by
            intro a b h; subst h; rfl
          exact hc (Nat.add_assoc l m n).symm
        exact h2a.trans heq_f
      have h3' : apply (Ts.forget m n) (apply (T.forget ((l + m) + n) k) q) =
          apply (T.forget (l + m) n) (apply (T.forget ((l + m) + n) k) q) := h3
      rw [h1', h2', h3']
      exact T.forget_comp (l + m) n k q hq_l
    read_cond := by
      intro n hn p hp G₀ hG₀
      obtain ⟨hG₀', hq₀G₀', hM₀⟩ := below_to_generic (P := T.order (l + 0))
        (hB := T.embed_mem l 0 q₀ hq₀) hG₀
      have hG₀_l : IsGeneric (T.order l) (projImage (T.order l) (T.forget l 0)
          (upwardBelow (T.order (l + 0)) G₀)) :=
        projImage_generic (T.proj l 0) hG₀'
      have hG₀_0 : IsGeneric (T.order 0) (projImage (T.order 0) (T.forget 0 (l + 0))
          (upwardBelow (T.order (l + 0)) G₀)) :=
        projImage_generic (T.proj 0 (l + 0)) (by simpa [Nat.zero_add] using hG₀')
      have hp_sep : p ∈ (T.order (l + n)).P ∧ (T.order (l + n)).Le p (T.embed l n q₀) :=
        ZFSet.mem_sep.mp (by
          change p ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hp; exact hp)
      have hp' : p ∈ (T.order (l + n)).P := hp_sep.1
      obtain ⟨C, hCM₀, hCsub, ⟨A, hAM₀, hev⟩, hread⟩ :=
        T.read_cond (l + n) (by omega) p hp' _ hG₀_0
      have hsub₀ : (M.extend (T.order 0) hG₀_0).carrier ⊆ (M.extend (Ts.order 0) hG₀).carrier := by
        intro x hx
        have hM₀' : (M.extend (Ts.order 0) hG₀).carrier =
            (M.extend (T.order (l + 0)) hG₀').carrier := hM₀
        rw [hM₀']
        have hG₀'c : IsGeneric (T.order (0 + (l + 0))) (upwardBelow (T.order (l + 0)) G₀) := by
          simpa [Nat.zero_add] using hG₀'
        have hx' := projImage_ext_sub (T.proj 0 (l + 0)) hG₀'c hx
        have hcast : ∀ {a b : ℕ} (h : a = b) (hb : IsGeneric (T.order a)
            (upwardBelow (T.order (l + 0)) G₀)),
            (M.extend (T.order a) hb).carrier = (M.extend (T.order b) (h ▸ hb)).carrier := by
          intro a b h hb; subst h; rfl
        exact hcast (Nat.zero_add (l + 0)) hG₀'c ▸ hx'
      let W₀ := (M.extend (Ts.order 0) hG₀).carrier
      let Gl := projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀)
      have hzl_M : val Gl (T.z_name l) ∈ tuples W₀ (cantorRealsIn W₀) (zfNat l) := by
        have h := T.z_mem_tuples l Gl hG₀_l
        have hsub_l : (M.extend (T.order l) hG₀_l).carrier ⊆ W₀ := fun x hx ↦ by
          change x ∈ (M.extend (Ts.order 0) hG₀).carrier
          have hM₀' : (M.extend (Ts.order 0) hG₀).carrier =
              (M.extend (T.order (l + 0)) hG₀').carrier := hM₀
          rw [hM₀']; exact projImage_ext_sub (T.proj l 0) hG₀' hx
        exact cantor_tuples_sub hsub_l l h
      obtain ⟨A', hA'W₀, hev'⟩ := hasEval_cantor_lift hsub₀ hCM₀ hev
      obtain ⟨C', hC'W₀, hC'sub, A'', hA''W₀, hev'', hiff⟩ :=
        exists_substFirstCode hn (hsub₀ hCM₀) hzl_M hev'
      refine ⟨C', hC'W₀, hC'sub, ⟨A'', hA''W₀, hev''⟩, fun G₁ hG₁ hproj ↦ ?_⟩
      obtain ⟨hG₁', -, hM₁⟩ := below_to_generic (P := T.order (l + n))
        (hB := T.embed_mem l n q₀ hq₀) hG₁
      have hW₀W₁ : W₀ ⊆ (M.extend (Ts.order n) hG₁).carrier := fun x hx ↦ by
        have hG₁n : IsGeneric (Ts.order (0 + n)) G₁ := by simpa [Nat.zero_add] using hG₁
        have h' := projImage_ext_sub (Ts.proj 0 n) hG₁n
          (show x ∈ (M.extend (Ts.order 0) (projImage_generic (Ts.proj 0 n) hG₁n)).carrier from by
            change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hproj])
        simpa [Nat.zero_add] using h'
      have hG₁_0n : IsGeneric (Ts.order (0 + n)) G₁ := by simpa [Nat.zero_add] using hG₁
      have hproj_l : projImage (T.order l) (T.forget l n) (upwardBelow (T.order (l + n)) G₁) =
          upwardBelow (T.order l) G₀ := by
        have h1 := shift_borel_projImage T.toTupleTower l 0 n hq₀ hG₁_0n
        change projImage (T.order (l + 0)) (T.forget (l + 0) n)
            (upwardBelow (T.order ((l + 0) + n)) G₁) =
          upwardBelow (T.order (l + 0)) (projImage (Ts.order 0) (Ts.forget 0 n) G₁) at h1
        exact h1.trans (congrArg (upwardBelow (T.order l)) hproj)
      have hGl_eq : projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀) =
          upwardBelow (T.order l) G₀ := by
        ext x; constructor
        · rintro ⟨hxP, q, hq, hqle⟩
          rw [T.forget_add_zero l q (hG₀'.subset hq)] at hqle
          exact hG₀'.upward hq hxP hqle
        · intro hx
          exact ⟨hG₀'.subset hx, x, hx, by
            rw [T.forget_add_zero l x (hG₀'.subset hx)]
            exact (T.order l).le_refl x (hG₀'.subset hx)⟩
      have hproj_0 : projImage (T.order 0) (T.forget 0 (l + n))
          (upwardBelow (T.order (l + n)) G₁) =
          projImage (T.order 0) (T.forget 0 (l + 0)) (upwardBelow (T.order (l + 0)) G₀) := by
        have h0_c : ∀ {m : ℕ} (H : Set ZFSet.{u}) (hH : IsGeneric (T.order (l + m)) H),
            projImage (T.order 0) (T.forget 0 (l + m)) H =
              projImage (T.order 0) (T.forget 0 l) (projImage (T.order l) (T.forget l m) H) := by
          intro m H hH
          ext x; constructor
          · rintro ⟨hxP, q, hqH, hqle⟩
            have hq_0 := T.forget_comp 0 l m q (by simpa [Nat.zero_add] using hH.subset hqH)
            have h0_l : HasProjection (T.order 0) (T.order l) (T.forget 0 l) :=
              by simpa [Nat.zero_add] using T.proj 0 l
            have hql : apply (T.forget l m) q ∈ (T.order l).P :=
              apply_mem_codomain (T.proj l m).func (hH.subset hqH)
            refine ⟨hxP, apply (T.forget l m) q,
              ⟨hql, q, hqH, (T.order l).le_refl _ hql⟩, ?_⟩
            rw [Nat.zero_add] at hq_0; rwa [← hq_0]
          · rintro ⟨hxP, q, ⟨hqP, q₁, hq₁H, hq₁le⟩, hqle⟩
            have hq_0 := T.forget_comp 0 l m q₁ (by simpa [Nat.zero_add] using hH.subset hq₁H)
            have h0_l : HasProjection (T.order 0) (T.order l) (T.forget 0 l) :=
              by simpa [Nat.zero_add] using T.proj 0 l
            have hq₁l : apply (T.forget l m) q₁ ∈ (T.order l).P :=
              apply_mem_codomain (T.proj l m).func (hH.subset hq₁H)
            rw [Nat.zero_add] at hq_0
            exact ⟨hxP, q₁, hq₁H, (hq_0.symm ▸ h0_l.mono _ hq₁l q hqP hq₁le).trans hqle⟩
        rw [h0_c _ hG₁', hproj_l]
        have h0_l0 := h0_c (upwardBelow (T.order (l + 0)) G₀) hG₀'
        rw [h0_l0, hGl_eq]
      have hmem_iff : p ∈ G₁ ↔ p ∈ upwardBelow (T.order (l + n)) G₁ := by
        constructor
        · intro h; exact ⟨hp', p, h, (T.order (l + n)).le_refl p hp'⟩
        · rintro ⟨_, c, hc, hcp⟩
          have hcP := hG₁.subset hc
          have hc_sep := ZFSet.mem_sep.mp (by
            change c ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hcP; exact hcP)
          exact hG₁.upward hc hp
            (belowPoset_le (hB := T.embed_mem l n q₀ hq₀).mpr ⟨hcp, hc_sep.2, hp_sep.2⟩)
      have hz_eq : val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n)) =
          concatTuple l n (val Gl (T.z_name l)) (val G₁ (Ts.z_name n)) := by
        have hdrop_l : dropLast l (val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n))) =
            val Gl (T.z_name l) := by
          rw [T.z_dropLast l n _ hG₁', hproj_l]
          change val (upwardBelow (T.order l) G₀) (T.z_name l) =
            val (projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀))
              (T.z_name l)
          rw [hGl_eq]
        have hdrop_r : dropFirst l n (val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n))) =
            val G₁ (Ts.z_name n) :=
          (val_dropFirstBelowName (T.order (l + n)) (T.embed_mem l n q₀ hq₀)
            hG₁ (T.z_isName (l + n)) hG₁' (T.z_mem_tuples (l + n) _ hG₁')).symm
        have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
          (T.z_mem_tuples (l + n) _ hG₁')
        have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
          (concatTuple_mem_cantor (cantor_tuples_sub hW₀W₁ l hzl_M) (Ts.z_mem_tuples n G₁ hG₁))
        refine func_ext htf hcf fun i hi ↦ ?_
        obtain ⟨j, rfl⟩ := index_cases hi
        by_cases hj : j.val < l
        · rw [apply_concatTuple_lt' hj, ← hdrop_l, apply_dropLast htf (zfNat_mem_iff.mpr hj)]
        · have heq_j : j.val = l + (j.val - l) := by omega
          rw [heq_j, apply_concatTuple_add' (by omega), ← hdrop_r,
            apply_dropFirst (l := l) (n := n) (i := ⟨j.val - l, by omega⟩)]
      rw [hmem_iff, hread _ hG₁' hproj_0]
      have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ∀ x, evalCodeOn V₁ (l + n) C x ↔ evalCodeOn V₂ (l + n) C x := by
        intro V₁ V₂ _ _ he x; subst he; exact Iff.rfl
      have hM₁' : (M.extend (Ts.order n) hG₁).carrier =
          (M.extend (T.order (l + n)) hG₁').carrier := hM₁
      rw [← htr _ _ hM₁', hz_eq, hiff _ hW₀W₁ _ (Ts.z_mem_tuples n G₁ hG₁)] }

end TopologyByExample.Forcing.CaptureTheta
