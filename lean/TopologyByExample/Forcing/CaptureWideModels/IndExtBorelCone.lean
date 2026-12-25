/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCode
public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.Forcing.Layer013

/-!
# Regular-open cone condition `coneCond` for Case 2 (`C_l ↾ B`) steps

Constructs the exact regular-open cone condition
`coneCond S l C_B ∈ (roPoset (S.iters l).poset).P` forcing `evalCodeOn W_l l C_B z_l`:

1. `roCompleteEmbed_preimage_roFilter_bc`: `roCompleteEmbed emb` pulls back
   `roFilter P1 G1` strictly to `roFilter P0 (emb.preimage G1)`.
2. `uniform_isPointwiseEvalRk`: parameter-free `ZFFormula` defining
   `IsPointwiseEvalRk W C k y b` uniformly in every transitive model `W`.
3. `IsConeCodeName`, `coneCondRaw`, `coneCond`: exact `Forces`-based raw set
   and its regular-open closure, with:
   - `val_lifted_coneCode`
   - `coneCondRaw_mem`
   - `coneCond_mem_roFilter_iff`
   - `coneCond_mem_ro`
   - `coneCond_mem_roFilter_iff_any_code`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

/-! ### 1. Regular-open preimage helper -/

private theorem cbMem_bcn (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))

/-- Helper: `apply (roCompleteEmbed emb).fn A = roEmbedRaw emb A`. -/
theorem apply_roCompleteEmbed_bc {M : CTM.{u}} {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {A : ZFSet.{u}} (hA : A ∈ (roPoset P0).P) :
    apply (roCompleteEmbed emb).fn A = roEmbedRaw emb A :=
  apply_eq_of_mem (isFunction_of_isFunc (roCompleteEmbed emb).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hA, roEmbedRaw_mem_ro emb hA, rfl⟩)

/-- `roCompleteEmbed emb` pulls back `roFilter P1 G1` strictly to
`roFilter P0 (emb.preimage G1)`. -/
theorem roCompleteEmbed_preimage_roFilter_bc {M : CTM.{u}} {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {G1 : Set ZFSet.{u}} (hG1 : IsGeneric P1 G1) :
    (roCompleteEmbed emb).preimage (roFilter P1 G1) = roFilter P0 (emb.preimage G1) := by
  have hG0 := emb.preimage_isGeneric hG1
  ext A; constructor
  · rintro ⟨hA, _, r, hrG, hrA⟩
    rw [apply_roCompleteEmbed_bc emb hA] at hrA
    let D := ZFSet.sep (fun p' ↦ p' ∈ A ∨ ∀ y ∈ A, ¬ P0.Compat p' y) P0.P
    have hDm : D ∈ M.carrier := by
      have _ : A ∈ M.carrier := (mem_roCarrier.mp hA).1
      exact sep_mem_of_definable (by zfdef [compat_def P0]) P0.P_mem
    obtain ⟨d, hdG, hdD⟩ := hG0.meets_dense D hDm fun p' hp' ↦ by
      by_cases hc : ∃ y ∈ A, P0.Compat p' y
      · obtain ⟨y, hyA, v, hv, hvp, hvy⟩ := hc
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl (ro_down hA hyA hvy)⟩, hvp⟩
      · push Not at hc
        exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inr hc⟩, P0.le_refl p' hp'⟩
    rcases (ZFSet.mem_sep.mp hdD).2 with hdA | hno
    · exact ⟨hA, d, hdG, hdA⟩
    · exfalso
      obtain ⟨r', hr'G, hr'r, hr'd⟩ := hG1.directed hrG hdG.2
      obtain ⟨p, hpA, w, hw, hwr', hwp⟩ :=
        ((mem_roEmbedRaw_of_ro emb hA).mp hrA).2 r' (hG1.subset hr'G) hr'r
      obtain ⟨d0, hd0, hred0⟩ := emb.reduction w hw
      have hcdy : P0.Compat d0 p := by
        by_contra hinc
        obtain ⟨v, hv, hvd0, hvw⟩ := hred0 d0 hd0 (P0.le_refl d0 hd0)
        exact emb.incompat d0 hd0 p ((mem_roCarrier.mp hA).2.1 hpA) hinc
          ⟨v, hv, hvd0, hvw.trans hwp⟩
      obtain ⟨d1, hd1, hd10, hd1p⟩ := hcdy
      obtain ⟨v, hv, hvd1, hvw⟩ := hred0 d1 hd1 hd10
      have hcd : P0.Compat d1 d := by
        by_contra hinc
        exact emb.incompat d1 hd1 d hdG.1 hinc ⟨v, hv, hvd1, (hvw.trans hwr').trans hr'd⟩
      obtain ⟨z, hz, hzd1, hzd⟩ := hcd
      exact hno z (ro_down hA hpA (hzd1.trans hd1p)) ⟨z, hz, hzd, P0.le_refl z hz⟩
  · rintro ⟨hA, p, hpG, hpA⟩
    refine ⟨hA, (apply_roCompleteEmbed_bc emb hA).symm ▸ roEmbedRaw_mem_ro emb hA,
      apply emb.fn p, hpG.2, ?_⟩
    rw [apply_roCompleteEmbed_bc emb hA]
    have hpP := (mem_roCarrier.mp hA).2.1 hpA
    exact (mem_roEmbedRaw_of_ro emb hA).mpr ⟨emb.apply_mem_P hpP, fun q' hq' hq'p ↦
      ⟨p, hpA, q', hq', P1.le_refl q' hq', hq'p⟩⟩

/-! ### 2. Uniform parameter-free `ZFFormula` for `IsPointwiseEvalRk` -/

/-- Bounded existential quantifier combinator for `TreePoset.Uniform`. -/
private theorem u_bex {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (a : ℕ) (hP : TreePoset.Uniform P) :
    TreePoset.Uniform fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  ((TreePoset.Uniform.bounded (.mem 0 (a + 1))).and hP).ex.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hxa, hp⟩ ↦ ⟨x, hxa, hp⟩,
     fun ⟨x, hxa, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hxa, hxa, hp⟩⟩

/-- Bounded universal quantifier combinator for `TreePoset.Uniform`. -/
private theorem u_ball {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (a : ℕ) (hP : TreePoset.Uniform P) :
    TreePoset.Uniform fun V _ ρ ↦ ∀ x ∈ ρ a, P V (envCons x ρ) :=
  (u_bex a hP.not).not.of_iff fun _ _ _ _ ↦ by
    push Not; exact Iff.rfl

/-- `PureDelta0` predicate for `ρ a = ∅`. -/
private theorem pd0_eq_empty (a : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a = ∅ :=
  (Forcing.PureDelta0.ball a (.not (.eq 0 0))).of_iff fun ρ ↦ by
    constructor
    · intro h; refine ZFSet.ext fun z ↦
        ⟨fun hz ↦ (h z hz rfl).elim, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    · rintro he z hz; exact (ZFSet.notMem_empty z (he ▸ hz)).elim

/-- `PureDelta0` predicate for `ρ x = insert (ρ y) (ρ y)`. -/
private theorem pd0_eq_succ (x y : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ x = insert (ρ y) (ρ y) :=
  ((Forcing.PureDelta0.ball x ((Forcing.PureDelta0.eq 0 (y + 1)).or
      (Forcing.PureDelta0.mem 0 (y + 1)))).and
    ((Forcing.PureDelta0.mem y x).and
      (Forcing.PureDelta0.ball y (Forcing.PureDelta0.mem 0 (x + 1))))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨h1, hyx, h2⟩
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_insert_iff.mpr (h1 z hz),
        fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hyx) (h2 z)⟩
    · rintro he
      refine ⟨fun z hz ↦ ZFSet.mem_insert_iff.mp (he ▸ hz), he ▸ ZFSet.mem_insert _ _,
        fun z hz ↦ ?_⟩
      dsimp only [envCons_zero, envCons_succ]
      exact he ▸ ZFSet.mem_insert_of_mem _ hz

/-- `PureDelta0` predicate for `ρ a = zfNat m`. -/
private theorem pd0_eq_zfNat (a : ℕ) :
    ∀ m : ℕ, Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a = zfNat.{u} m
  | 0 => pd0_eq_empty a
  | m + 1 => (Forcing.PureDelta0.bex a
      ((pd0_eq_zfNat 0 m).and (pd0_eq_succ (a + 1) 0))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨z, _, hz, hs⟩
      change z = zfNat m at hz
      change ρ a = insert z z at hs
      rw [hz] at hs; exact hs
    · rintro he
      refine ⟨zfNat m, he ▸ ZFSet.mem_insert _ _, rfl, he⟩

/-- `PureDelta0` predicate for `ρ a = ZFSet.omega`. -/
private theorem pd0_eq_omega (a : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a = ZFSet.omega.{u} :=
  ((Forcing.PureDelta0.isOrdinal a).and
    ((Forcing.PureDelta0.bex a (pd0_eq_empty 0)).and
      ((Forcing.PureDelta0.ball a (Forcing.PureDelta0.bex (a + 1) (pd0_eq_succ 0 1))).and
        (Forcing.PureDelta0.ball a ((pd0_eq_empty 0).or
          (Forcing.PureDelta0.bex 0 (pd0_eq_succ 1 0))))))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨hord, ⟨e, hea, he0⟩, hsucc, hlim⟩
      have he0' : e = ∅ := he0
      have hsub : ∀ n : ℕ, zfNat.{u} n ∈ ρ a := fun n ↦ by
        induction n with
        | zero => rwa [he0'] at hea
        | succ n ih =>
          obtain ⟨y, hya, hy⟩ := hsucc (zfNat n) ih
          have hy' : y = insert (zfNat n) (zfNat n) := hy
          rwa [hy'] at hya
      have hin : ∀ x ∈ ρ a, x ∈ ZFSet.omega.{u} := fun x ↦ by
        induction x using ZFSet.inductionOn with
        | h x ih =>
          intro hxa
          rcases hlim x hxa with hx0 | ⟨y, hyx, hy⟩
          · have hx0' : x = ∅ := hx0
            rw [hx0']; exact zfNat_mem_omega 0
          · have hy' : x = insert y y := hy
            rw [hy']; exact ZFSet.omega_succ (ih y hyx (hord.isTransitive _ hxa hyx))
      exact ZFSet.ext fun x ↦ ⟨hin x, fun hx ↦ let ⟨n, hn⟩ := mem_omega_iff.mp hx; hn ▸ hsub n⟩
    · rintro he
      refine ⟨he ▸ isOrdinal_omega, ⟨∅, he ▸ zfNat_mem_omega 0, rfl⟩,
        fun x hx ↦ ⟨insert x x, by
          dsimp only [envCons_zero, envCons_succ]; rw [he]; exact ZFSet.omega_succ (he ▸ hx), rfl⟩,
        fun x hx ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (he ▸ hx)
      cases n with
      | zero => exact .inl rfl
      | succ n => exact .inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩

/-- `PureDelta0` predicate for `ρ x ∈ dom (ρ t)`. -/
private theorem pd0_mem_dom (x t : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ x ∈ dom (ρ t) :=
  (Forcing.PureDelta0.bex t (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
    (Forcing.PureDelta0.isPair (x + 3) 0 2)))).of_iff fun ρ ↦ by
    constructor
    · rintro ⟨p, hpt, _, _, y, _, hp⟩; exact mem_dom.mpr ⟨y, hp ▸ hpt⟩
    · intro h
      obtain ⟨y, hy⟩ := mem_dom.mp h
      refine ⟨ZFSet.pair (ρ x) y, hy, {ρ x, y}, ?_, y, ?_, rfl⟩
      · unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)

/-- `PureDelta0` predicate for `ZFSet.pair (ρ a) (ρ b) ∈ ρ C`. -/
private theorem pd0_pair_mem (a b C : ℕ) :
    Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ C :=
  (Forcing.PureDelta0.bex C (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff fun _ ↦
    ⟨fun ⟨_, h1, h2⟩ ↦ h2 ▸ h1, fun h ↦ ⟨_, h, rfl⟩⟩

/-- `TreePoset.Uniform` predicate for `ρ t' = snocSeq (ρ t) (ρ m)`. -/
private theorem uniform_isSnocSeq (t' t m : ℕ) :
    TreePoset.Uniform fun _ _ ρ ↦ ρ t' = snocSeq (ρ t) (ρ m) := by
  have hdom : TreePoset.Uniform fun _ _ ρ ↦ ρ 0 = dom (ρ (t + 1)) :=
    TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball 0 (pd0_mem_dom 0 (t + 2))).and
        (Forcing.PureDelta0.ball (t + 1)
          (Forcing.PureDelta0.ball 0
            (Forcing.PureDelta0.ball 0
              (Forcing.PureDelta0.ball 1
                (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 1 0 3)
                  (Forcing.PureDelta0.mem 1 4))))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, h2⟩
          refine ZFSet.ext fun x ↦ ⟨h1 x, fun hx ↦ ?_⟩
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          have hpair : {x, y} ∈ ZFSet.pair x y := by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          exact h2 _ hy _ hpair x (ZFSet.mem_insert _ _) y
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) rfl
        · rintro he
          refine ⟨fun _ hx ↦ he ▸ hx, fun p hpt _ _ a _ y _ hp ↦ ?_⟩
          have hp' : p = ZFSet.pair a y := hp
          dsimp only [envCons_zero, envCons_succ]
          exact he ▸ mem_dom.mpr ⟨y, hp' ▸ hpt⟩)
  have hbody : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = dom (ρ (t + 1)) ∧ ρ (t' + 1) = insert (ZFSet.pair (ρ 0) (ρ (m + 1))) (ρ (t + 1)) :=
    hdom.and (TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball (t' + 1)
          ((Forcing.PureDelta0.mem 0 (t + 2)).or (Forcing.PureDelta0.isPair 1 (m + 2) 0))).and
        ((Forcing.PureDelta0.bex (t' + 1) (Forcing.PureDelta0.isPair 1 (m + 2) 0)).and
          (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.mem 0 (t' + 2))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, ⟨_, hq, hqp⟩, h2⟩
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (h1 z hz).elim
              (fun h ↦ ZFSet.mem_insert_of_mem _ h)
              (fun hp ↦ by
                change z = ZFSet.pair (ρ 0) (ρ (m + 1)) at hp
                rw [hp]; exact ZFSet.mem_insert _ _),
            fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦ by
                have hqp' : _ = ZFSet.pair (ρ 0) (ρ (m + 1)) := hqp
                rw [he, ← hqp']; exact hq)
              (h2 z)⟩
        · rintro he
          refine ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp (he ▸ hz)).symm,
            ⟨_, he ▸ ZFSet.mem_insert _ _, rfl⟩,
            fun _ hz ↦ ?_⟩
          dsimp only [envCons_zero, envCons_succ]
          exact he ▸ ZFSet.mem_insert_of_mem _ hz))
  exact hbody.ex.of_iff fun _ _ ρ hρ ↦
    ⟨fun ⟨_, _, hd, he⟩ ↦ by
        dsimp only [envCons_zero, envCons_succ] at hd he
        rw [he, hd]; rfl,
     fun he ↦ ⟨dom (ρ t), dom_mem (hρ t), rfl, he⟩⟩

/-- `TreePoset.Uniform` predicate for `ZFSet.pair (snocSeq (ρ t) (ρ m)) (ρ b) ∈ ρ f`. -/
private theorem uniform_pair_snoc_mem (t m b f : ℕ) :
    TreePoset.Uniform fun _ _ ρ ↦ ZFSet.pair (snocSeq (ρ t) (ρ m)) (ρ b) ∈ ρ f :=
  ((uniform_isSnocSeq 0 (t + 1) (m + 1)).and
    (TreePoset.Uniform.bounded (pd0_pair_mem 0 (b + 1) (f + 1)))).ex.of_iff fun _ _ ρ hρ ↦
    ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
     fun hm ↦ ⟨snocSeq (ρ t) (ρ m), CaptureBorelStep.snocSeq_mem (hρ t) (hρ m), rfl, hm⟩⟩

/-- `TreePoset.Uniform` predicate for `∃ fx, pair (ρ i) fx ∈ ρ y ∧ pair (ρ j) (ρ v) ∈ fx`. -/
private theorem uniform_double_apply_mem (y i j v : ℕ) :
    TreePoset.Uniform fun _ _ ρ ↦
      ∃ fx, ZFSet.pair (ρ i) fx ∈ ρ y ∧ ZFSet.pair (ρ j) (ρ v) ∈ fx :=
  (TreePoset.Uniform.bounded
    ((pd0_pair_mem (i + 1) 0 (y + 1)).and (pd0_pair_mem (j + 1) (v + 1) 0))).ex.of_iff
    fun _ _ ρ hρ ↦ ⟨fun ⟨fx, _, h⟩ ↦ ⟨fx, h⟩, fun ⟨fx, h1, h2⟩ ↦
      ⟨fx, TransitiveModel.trans (ran_mem (hρ y)) (mem_ran.mpr ⟨ρ i, h1⟩), h1, h2⟩⟩

/-- Helper: for any `y ∈ tuples W (cantorRealsIn W) k`, `apply (apply y i) j = v` iff
`∃ fx, pair i fx ∈ y ∧ pair j v ∈ fx`. -/
private theorem double_apply_eq_iff_pair {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {y i j v : ZFSet.{u}} (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hi : i ∈ zfNat n) (hj : j ∈ ZFSet.omega.{u}) :
    apply (apply y i) j = v ↔ ∃ fx, ZFSet.pair i fx ∈ y ∧ ZFSet.pair j v ∈ fx := by
  have hyf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hy
  have hfi := apply_mem_codomain hyf hi
  have hff := (mem_cantorRealsIn.mp hfi).2
  have hf_fn : IsFunction (apply y i) := isFunction_of_isFunc hff
  constructor
  · rintro rfl
    exact ⟨apply y i, pair_apply_mem (isFunction_of_isFunc hyf)
      ((dom_eq_of_isFunc hyf).symm ▸ hi),
      pair_apply_mem hf_fn ((dom_eq_of_isFunc hff).symm ▸ hj)⟩
  · rintro ⟨fx, h1, h2⟩
    have he := apply_eq_of_mem (isFunction_of_isFunc hyf) h1
    rw [he]
    exact apply_eq_of_mem (he ▸ hf_fn) h2

/-- Helper: `ZFSet.pair (ρ t) (ZFSet.pair (ρ n2) (ZFSet.pair (ρ i)
(ZFSet.pair (ρ j) (ρ v)))) ∈ ρ C`. -/
private theorem u_leaf_mem (t n2 i j v C : ℕ) :
    TreePoset.Uniform fun _ _ ρ ↦
      ZFSet.pair (ρ t) (ZFSet.pair (ρ n2) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ v)))) ∈ ρ C := by
  have h0 : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = ZFSet.pair (ρ (j + 1)) (ρ (v + 1)) :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.isPair (j + 1) (v + 1) 0)
  have h1 : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = ZFSet.pair (ρ (i + 2)) (ρ 1) ∧ ρ 1 = ZFSet.pair (ρ (j + 2)) (ρ (v + 2)) :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.isPair (i + 2) 1 0)).and
      (h0.reindex fun | 0 => 1 | k + 1 => k + 2)
  have h2 : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = ZFSet.pair (ρ (n2 + 3)) (ρ 1) ∧
      ρ 1 = ZFSet.pair (ρ (i + 3)) (ρ 2) ∧
      ρ 2 = ZFSet.pair (ρ (j + 3)) (ρ (v + 3)) :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.isPair (n2 + 3) 1 0)).and
      (h1.reindex fun | 0 => 1 | 1 => 2 | k + 2 => k + 3)
  have h3 := (h2.and (TreePoset.Uniform.bounded (pd0_pair_mem (t + 3) 0 (C + 3)))).ex.ex.ex
  exact h3.of_iff fun _ _ ρ hρ ↦ by
    constructor
    · rintro ⟨p1, _, p2, _, p3, _, ⟨hp3, hp2, hp1⟩, hm⟩
      dsimp only [envCons_zero, envCons_succ] at hp3 hp2 hp1 hm
      rwa [hp3, hp2, hp1] at hm
    · intro hm
      refine ⟨ZFSet.pair (ρ j) (ρ v), pair_mem (hρ j) (hρ v),
        ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ v)), pair_mem (hρ i) (pair_mem (hρ j) (hρ v)),
        ZFSet.pair (ρ n2) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ v))),
        pair_mem (hρ n2) (pair_mem (hρ i) (pair_mem (hρ j) (hρ v))), ?_, hm⟩
      simp only [envCons_zero, envCons_succ, true_and]

/-- Parameter-free `ZFFormula` defining the relational variant of `IsPointwiseEvalRk`
(using `∃ fx, pair i fx ∈ y ∧ pair j v ∈ fx` instead of `apply`, agreeing on all tuples). -/
def IsPointwiseEvalRel (H : Set ZFSet.{u}) (C k y b : ZFSet.{u}) : Prop :=
  ∃ D ∈ H, ∃ α ∈ H, ∃ f ∈ H, ∃ rk ∈ H,
    α.IsOrdinal ∧ ZFSet.IsFunc D (zfNat 2) f ∧ ZFSet.IsFunc D α rk ∧
    ∅ ∈ D ∧ ZFSet.pair ∅ b ∈ f ∧
    ∀ t ∈ D,
      (∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j v))) ∈ C ∧
        (((∃ fx, ZFSet.pair i fx ∈ y ∧ ZFSet.pair j v ∈ fx) ∧ ZFSet.pair t (zfNat 1) ∈ f) ∨
         ((¬ ∃ fx, ZFSet.pair i fx ∈ y ∧ ZFSet.pair j v ∈ fx) ∧ ZFSet.pair t (zfNat 0) ∈ f))) ∨
      (ZFSet.pair t (zfNat 0) ∈ C ∧
        ∃ t' ∈ D, t' = snocSeq t (zfNat 0) ∧
          (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
          ((ZFSet.pair t (zfNat 1) ∈ f ∧ ZFSet.pair t' (zfNat 0) ∈ f) ∨
           (ZFSet.pair t (zfNat 0) ∈ f ∧ ZFSet.pair t' (zfNat 1) ∈ f))) ∨
      (ZFSet.pair t (zfNat 1) ∈ C ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
        ((ZFSet.pair t (zfNat 1) ∈ f ∧
            ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 1) ∈ f) ∨
         (ZFSet.pair t (zfNat 0) ∈ f ∧
            ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 0) ∈ f)))

/-- `IsPointwiseEvalRel` agrees with `IsPointwiseEvalRk` on Cantor tuples. -/
theorem isPointwiseEvalRel_iff {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {C y b : ZFSet.{u}} (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    IsPointwiseEvalRel W C (zfNat n) y b ↔ IsPointwiseEvalRk W C (zfNat n) y b := by
  unfold IsPointwiseEvalRel IsPointwiseEvalRk
  refine exists_congr fun D ↦ and_congr_right fun _ ↦
    exists_congr fun α ↦ and_congr_right fun _ ↦
    exists_congr fun f ↦ and_congr_right fun _ ↦
    exists_congr fun rk ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun t _ ↦ or_congr_left
      (exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
          exists_congr fun v ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            rw [← double_apply_eq_iff_pair hy hi hj])

/-- Uniform parameter-free `ZFFormula` defining `IsPointwiseEvalRel W (ρ 0) (ρ 1) (ρ 2) (ρ 3)`. -/
theorem uniform_isPointwiseEvalRel :
    TreePoset.Uniform fun W _ ρ ↦ IsPointwiseEvalRel W (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  -- Inside `∃ ω ∃ n0 ∃ n1 ∃ n2 ∃ D ∃ α ∃ f ∃ rk`:
  -- 0=rk, 1=f, 2=α, 3=D, 4=n2, 5=n1, 6=n0, 7=ω, 8=C, 9=k, 10=y, 11=b.
  let hleaf : TreePoset.Uniform fun _ _ ρ ↦
      ∃ i ∈ ρ 10, ∃ j ∈ ρ 8, ∃ v ∈ ρ 8,
        ZFSet.pair (ρ 0) (ZFSet.pair (ρ 5) (ZFSet.pair i (ZFSet.pair j v))) ∈ ρ 9 ∧
        (((∃ fx, ZFSet.pair i fx ∈ ρ 11 ∧ ZFSet.pair j v ∈ fx) ∧
            ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 2) ∨
         ((¬ ∃ fx, ZFSet.pair i fx ∈ ρ 11 ∧ ZFSet.pair j v ∈ fx) ∧
            ZFSet.pair (ρ 0) (ρ 7) ∈ ρ 2)) :=
    -- `0=v, 1=j, 2=i, 3=t, 4=rk, 5=f, 6=α, 7=D, 8=n2, 9=n1, 10=n0, 11=ω, 12=C, 13=k, 14=y, 15=b`
    u_bex 10 (u_bex 9 (u_bex 10
      ((u_leaf_mem 3 8 2 1 0 12).and
        (((uniform_double_apply_mem 14 2 1 0).and
            (TreePoset.Uniform.bounded (pd0_pair_mem 3 9 5))).or
         ((uniform_double_apply_mem 14 2 1 0).not.and
            (TreePoset.Uniform.bounded (pd0_pair_mem 3 10 5)))))))
  -- Under `∀ t ∈ D`: `0=t, 1=rk, 2=f, 3=α, 4=D, 5=n2, 6=n1, 7=n0, 8=ω, 9=C, 10=k, 11=y, 12=b`.
  let hdec : ∀ (tt tt' tα trk : ℕ),
      TreePoset.Uniform fun _ _ ρ ↦
        ∃ γ ∈ ρ tα, ∃ γ' ∈ γ, ZFSet.pair (ρ tt) γ ∈ ρ trk ∧ ZFSet.pair (ρ tt') γ' ∈ ρ trk :=
    fun tt tt' tα trk ↦ TreePoset.Uniform.bounded
      (Forcing.PureDelta0.bex tα (Forcing.PureDelta0.bex 0
        ((pd0_pair_mem (tt + 2) 1 (trk + 2)).and (pd0_pair_mem (tt' + 2) 0 (trk + 2)))))
  let hneg : TreePoset.Uniform fun _ _ ρ ↦
      ZFSet.pair (ρ 0) (ρ 7) ∈ ρ 9 ∧
      ∃ t' ∈ ρ 4, t' = snocSeq (ρ 0) (ρ 7) ∧
        (∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair t' γ' ∈ ρ 1) ∧
        ((ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 2 ∧ ZFSet.pair t' (ρ 7) ∈ ρ 2) ∨
         (ZFSet.pair (ρ 0) (ρ 7) ∈ ρ 2 ∧ ZFSet.pair t' (ρ 6) ∈ ρ 2)) :=
    (TreePoset.Uniform.bounded (pd0_pair_mem 0 7 9)).and
      (u_bex 4 ((uniform_isSnocSeq 0 1 8).and
        ((hdec 1 0 4 2).and
          (((TreePoset.Uniform.bounded (pd0_pair_mem 1 7 3)).and
              (TreePoset.Uniform.bounded (pd0_pair_mem 0 8 3))).or
           ((TreePoset.Uniform.bounded (pd0_pair_mem 1 8 3)).and
              (TreePoset.Uniform.bounded (pd0_pair_mem 0 7 3)))))))
  let hunion : TreePoset.Uniform fun _ _ ρ ↦
      ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 9 ∧
      (∀ m ∈ ρ 8, ∃ t' ∈ ρ 4, t' = snocSeq (ρ 0) m ∧
        ∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair t' γ' ∈ ρ 1) ∧
      ((ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 2 ∧
          ∃ m ∈ ρ 8, ZFSet.pair (snocSeq (ρ 0) m) (ρ 6) ∈ ρ 2) ∨
       (ZFSet.pair (ρ 0) (ρ 7) ∈ ρ 2 ∧
          ∀ m ∈ ρ 8, ZFSet.pair (snocSeq (ρ 0) m) (ρ 7) ∈ ρ 2)) :=
    (TreePoset.Uniform.bounded (pd0_pair_mem 0 6 9)).and
      ((u_ball 8 (u_bex 5 ((uniform_isSnocSeq 0 2 1).and (hdec 2 0 5 3)))).and
        (((TreePoset.Uniform.bounded (pd0_pair_mem 0 6 2)).and
            (u_bex 8 (uniform_pair_snoc_mem 1 0 7 3))).or
         ((TreePoset.Uniform.bounded (pd0_pair_mem 0 7 2)).and
            (u_ball 8 (uniform_pair_snoc_mem 1 0 8 3)))))
  let hbody := (TreePoset.Uniform.bounded (pd0_eq_omega 7)).and
    ((TreePoset.Uniform.bounded (pd0_eq_zfNat 6 0)).and
    ((TreePoset.Uniform.bounded (pd0_eq_zfNat 5 1)).and
    ((TreePoset.Uniform.bounded (pd0_eq_zfNat 4 2)).and
    ((TreePoset.Uniform.bounded (Forcing.PureDelta0.isOrdinal 2)).and
    ((TreePoset.Uniform.bounded (Forcing.PureDelta0.isFunc 3 4 1)).and
    ((TreePoset.Uniform.bounded (Forcing.PureDelta0.isFunc 3 2 0)).and
    ((TreePoset.Uniform.bounded (.mem 6 3)).and
    ((TreePoset.Uniform.bounded (pd0_pair_mem 6 11 1)).and
      (u_ball 3 (hleaf.or (hneg.or hunion)))))))))))
  exact hbody.ex.ex.ex.ex.ex.ex.ex.ex.of_iff fun W _ ρ _ ↦ by
    constructor
    · rintro ⟨ω, _, n0, _, n1, _, n2, _, D, hD, α, hα, f, hf, rk, hrk,
        hω, hn0, hn1, hn2, hord, hff, hrkf, h0D, hf0b, hall⟩
      simp only [envCons_zero, envCons_succ] at hω hn0 hn1 hn2 hord hff hrkf h0D hf0b hall
      subst hω; subst hn0; subst hn1; subst hn2
      exact ⟨D, hD, α, hα, f, hf, rk, hrk, hord, hff, hrkf, h0D, hf0b, hall⟩
    · rintro ⟨D, hD, α, hα, f, hf, rk, hrk, hord, hff, hrkf, h0D, hf0b, hall⟩
      refine ⟨ZFSet.omega, omega_mem, zfNat 0, empty_mem W,
        zfNat 1, TransitiveModel.trans omega_mem (zfNat_mem_omega 1),
        zfNat 2, TransitiveModel.trans omega_mem (zfNat_mem_omega 2),
        D, hD, α, hα, f, hf, rk, hrk, ?_⟩
      simp only [envCons_zero, envCons_succ]
      exact ⟨trivial, trivial, trivial, trivial, hord, hff, hrkf, h0D, hf0b, hall⟩

/-- Parameter-free `ZFFormula` defining `IsPointwiseEvalRel W C k y b`. -/
def pointwiseEvalFormula : ZFFormula :=
  (uniform_isPointwiseEvalRel.{0}).choose

/-- Spec of `pointwiseEvalFormula` in any transitive model `W`. -/
theorem realize_pointwiseEvalFormula {W : Set ZFSet.{u}} [TransitiveModel W]
    {C k y b : ZFSet.{u}} (hC : C ∈ W) (hk : k ∈ W) (hy : y ∈ W) (hb : b ∈ W) :
    Realize W (uniform_isPointwiseEvalRel.{u}.choose) (envOfList [C, k, y, b]) ↔
      IsPointwiseEvalRel W C k y b :=
  uniform_isPointwiseEvalRel.{u}.choose_spec W (envOfList [C, k, y, b]) fun i ↦ by
    cases i with
    | zero => exact hC
    | succ i => cases i with
      | zero => exact hk
      | succ i => cases i with
        | zero => exact hy
        | succ i => cases i with
          | zero => exact hb
          | succ _ => exact empty_mem W

/-! ### 3. Exact regular-open cone condition `coneCond` -/

/-- A `normPoset (S.iters 0).poset`-name `C_B` for a deterministic Cantor Borel code
representing `B₀` in every stage-0 extension. -/
def IsConeCodeName {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (l : ℕ) (B₀ C_B : ZFSet.{u}) : Prop :=
  Name (normPoset (S.iters 0).poset) C_B ∧
  ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
    let W₀ := (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG₀)).carrier
    let C := val (normFilter (S.iters 0).poset G₀) C_B
    let B := val (normFilter (S.iters 0).poset G₀) B₀
    C ∈ W₀ ∧
    HasEval W₀ c.X (zfNat l) C B ∧
    ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) C A ∧ A ∩ tuples W₀ c.X (zfNat l) = B

/-- The raw set of conditions in `(S.iters l).poset.P` forcing `evalCodeOn W_l l C_B z_l`. -/
def coneCondRaw {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (l : ℕ) (C_B : ZFSet.{u}) : ZFSet.{u} :=
  let Pl := (S.iters l).poset
  let σ_C := unroName Pl ((roCompleteEmbed (S.emb 0 l)).mapName
    (normToRoName (S.iters 0).poset C_B))
  let τ_z := unroName Pl (iterZName S l)
  ZFSet.sep (fun p ↦
    Forces Pl uniform_isPointwiseEvalRel.{u}.choose p
      (envOfList [σ_C, check Pl.one (zfNat l), τ_z, check Pl.one (zfNat 1)]))
    Pl.P

/-- The regular-open cone condition `q₀ ∈ (roPoset (S.iters l).poset).P` forcing
`evalCodeOn W_l l C_B z_l`. -/
def coneCond {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (l : ℕ) (C_B : ZFSet.{u}) : ZFSet.{u} :=
  roClose (S.iters l).poset (coneCondRaw S l C_B)

/-- Helper: value of the lifted code name `σ_C` inside `Pl.extend G_l`. -/
theorem val_lifted_coneCode {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (l : ℕ) {C_B : ZFSet.{u}}
    (hC_B : Name (normPoset (S.iters 0).poset) C_B)
    {G_l : Set ZFSet.{u}} (hGl : IsGeneric (S.iters l).poset G_l) :
    let Pl := (S.iters l).poset
    let σ_C := unroName Pl ((roCompleteEmbed (S.emb 0 l)).mapName
      (normToRoName (S.iters 0).poset C_B))
    σ_C ∈ s.middle.carrier ∧ IsName Pl.P σ_C ∧
    val G_l σ_C = val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) C_B := by
  intro Pl σ_C
  let C_ro := normToRoName (S.iters 0).poset C_B
  have hC_ro_m : C_ro ∈ s.middle.carrier := normToRoName_mem (S.iters 0).poset hC_B.mem
  have hC_ro_n : IsName (roPoset (S.iters 0).poset).P C_ro :=
    normToRoName_isName (S.iters 0).poset hC_B.isName
  let C_l := (roCompleteEmbed (S.emb 0 l)).mapName C_ro
  have hC_l_m : C_l ∈ s.middle.carrier := (roCompleteEmbed (S.emb 0 l)).mapName_mem hC_ro_m
  have hC_l_n : IsName (roPoset (S.iters (0 + l)).poset).P C_l :=
    (roCompleteEmbed (S.emb 0 l)).isName_mapName hC_ro_n
  have hC_l_n' : IsName (roPoset Pl).P C_l :=
    (congrArg (fun j ↦ IsName (roPoset (S.iters j).poset).P C_l) (Nat.zero_add l)).mp hC_l_n
  refine ⟨unroName_mem Pl hC_l_m, unroName_isName Pl hC_l_n', ?_⟩
  rw [show σ_C = unroName Pl C_l from rfl, val_unroName Pl hGl hC_l_n']
  have hGl_0l : IsGeneric (S.iters (0 + l)).poset G_l := by simpa [Nat.zero_add] using hGl
  have hcast : ∀ {a : ℕ} (he : a = l) (hGa : IsGeneric (S.iters (0 + l)).poset G_l)
      (hGb : IsGeneric (S.iters a).poset G_l),
      val (roFilter (S.iters a).poset G_l) C_l =
      val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) C_B := by
    intro a he hGa hGb
    have h0l : a = 0 + l := he.trans (Nat.zero_add l).symm
    have hstep : val (roFilter (S.iters a).poset G_l) C_l =
        val (roFilter (S.iters (0 + l)).poset G_l) C_l := by
      have aux : ∀ {x y : ℕ} (hxy : x = y) (h1 : IsGeneric (S.iters x).poset G_l)
          (h2 : IsGeneric (S.iters y).poset G_l),
          val (roFilter (S.iters x).poset G_l) C_l =
          val (roFilter (S.iters y).poset G_l) C_l := by rintro _ _ rfl _ _; rfl
      exact aux h0l hGb hGa
    rw [hstep, show C_l = (roCompleteEmbed (S.emb 0 l)).mapName C_ro from rfl,
      (roCompleteEmbed (S.emb 0 l)).val_mapName hC_ro_n,
      roCompleteEmbed_preimage_roFilter_bc (S.emb 0 l) hGa]
    exact val_normToRoName (S.iters 0).poset ((S.emb 0 l).preimage_isGeneric hGa) hC_B.isName
  exact hcast rfl hGl_0l hGl

/-- `coneCondRaw S l C_B` belongs to `s.middle.carrier`. -/
theorem coneCondRaw_mem {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (l : ℕ) {C_B : ZFSet.{u}}
    (hC_B : Name (normPoset (S.iters 0).poset) C_B) :
    coneCondRaw S l C_B ∈ s.middle.carrier := by
  let Pl := (S.iters l).poset
  obtain ⟨G_l, hGl, _⟩ := exists_generic s.middle Pl Pl.one_mem_P
  have hσ := (val_lifted_coneCode S l hC_B hGl).1
  have hτ := unroName_mem Pl (iterZName_isName S l).mem
  have hρM : ∀ i, envOfList
      [unroName Pl ((roCompleteEmbed (S.emb 0 l)).mapName
          (normToRoName (S.iters 0).poset C_B)),
       check Pl.one (zfNat l), unroName Pl (iterZName S l), check Pl.one (zfNat 1)] i ∈
      s.middle.carrier := fun i ↦ by
    cases i with
    | zero => exact hσ
    | succ i => cases i with
      | zero => exact check_mem Pl.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      | succ i => cases i with
        | zero => exact hτ
        | succ i => cases i with
          | zero => exact check_mem Pl.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
          | succ _ => exact empty_mem _
  exact sep_mem_of_definable (definable1_forces Pl uniform_isPointwiseEvalRel.{u}.choose hρM)
    Pl.P_mem

/-- `coneCond S l C_B ∈ roFilter (S.iters l).poset G_l ↔ evalCodeOn W_l l C_B z_l`. -/
theorem coneCond_mem_roFilter_iff {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) {l : ℕ} {B₀ C_B : ZFSet.{u}}
    (hCB : IsConeCodeName S l B₀ C_B)
    {G_l : Set ZFSet.{u}} (hGl : IsGeneric (S.iters l).poset G_l) :
    coneCond S l C_B ∈ roFilter (S.iters l).poset G_l ↔
      evalCodeOn (s.middle.extend (roPoset (S.iters l).poset) (Tools.ro_generic_of hGl).1).carrier
        l (val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) C_B)
        (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
  let Pl := (S.iters l).poset
  let σ_C := unroName Pl ((roCompleteEmbed (S.emb 0 l)).mapName
    (normToRoName (S.iters 0).poset C_B))
  let τ_z := unroName Pl (iterZName S l)
  let ρ := envOfList [σ_C, check Pl.one (zfNat l), τ_z, check Pl.one (zfNat 1)]
  have ⟨hσm, hσn, _⟩ := val_lifted_coneCode S l hCB.1 hGl
  have hρM : ∀ i, ρ i ∈ s.middle.carrier := fun i ↦ by
    cases i with
    | zero => exact hσm
    | succ i => cases i with
      | zero => exact check_mem Pl.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      | succ i => cases i with
        | zero => exact unroName_mem Pl (iterZName_isName S l).mem
        | succ i => cases i with
          | zero => exact check_mem Pl.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
          | succ _ => exact empty_mem _
  have hρN : ∀ i, IsName Pl.P (ρ i) := fun i ↦ by
    cases i with
    | zero => exact hσn
    | succ i => cases i with
      | zero => exact isName_check Pl.one_mem_P _
      | succ i => cases i with
        | zero => exact unroName_isName Pl (iterZName_isName S l).isName
        | succ i => cases i with
          | zero => exact isName_check Pl.one_mem_P _
          | succ _ => exact isName_empty Pl.P
  have hreal_iff : ∀ G', ∀ hG' : IsGeneric Pl G',
      Realize (genericExtension s.middle.carrier Pl.P G')
        uniform_isPointwiseEvalRel.{u}.choose (val G' ∘ ρ) ↔
        evalCodeOn (s.middle.extend (roPoset Pl) (Tools.ro_generic_of hG').1).carrier l
          (val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G')) C_B)
          (val (Tools.roFilter Pl G') (iterZName S l)) := by
    intro G' hG'
    have hG'0 := (S.emb 0 l).preimage_isGeneric (by simpa [Nat.zero_add] using hG')
    have hEqW : (s.middle.extend (roPoset Pl) (Tools.ro_generic_of hG').1).carrier =
        (s.middle.extend Pl hG').carrier := (Tools.ro_generic_of hG').2
    have hEn0 := genericExtension_normFilter_eq hG'0
    have hsub0l : (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG'0)).carrier
        ⊆ (s.middle.extend (roPoset Pl) (Tools.ro_generic_of hG').1).carrier := by
      rw [hEn0, hEqW]
      have hG'0l : IsGeneric (S.iters (0 + l)).poset G' := by simpa [Nat.zero_add] using hG'
      have hsub := CompleteEmbedding.genericExtension_subset (S.emb 0 l) G'
      have hcast_eq : (s.middle.extend (S.iters (0 + l)).poset hG'0l).carrier =
          (s.middle.extend Pl hG').carrier := by
        have aux : ∀ {a b : ℕ} (he : a = b) (h1 : IsGeneric (S.iters a).poset G')
            (h2 : IsGeneric (S.iters b).poset G'),
            (s.middle.extend (S.iters a).poset h1).carrier =
            (s.middle.extend (S.iters b).poset h2).carrier := by rintro _ _ rfl _ _; rfl
        exact aux (Nat.zero_add l) hG'0l hG'
      exact hsub.trans hcast_eq.subset
    obtain ⟨hCm, _, A, _, hCA, _⟩ := hCB.2 _ hG'0
    obtain ⟨Al, _, hCAl⟩ := hasEval_cantor_lift hsub0l hCm hCA
    have hzl_m := iterZName_mem_tuples S l (Tools.ro_generic_of hG').1
    have h1_val : val G' ∘ ρ = envOfList
        [val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G')) C_B,
         zfNat l, val (Tools.roFilter Pl G') (iterZName S l), zfNat 1] := by
      funext i; cases i with
      | zero => exact (val_lifted_coneCode S l hCB.1 hG').2.2
      | succ i => cases i with
        | zero => exact val_check hG'.one_mem _
        | succ i => cases i with
          | zero => exact val_unroName Pl hG' (iterZName_isName S l).isName
          | succ i => cases i with
            | zero => exact val_check hG'.one_mem _
            | succ _ => exact val_empty G'
    rw [h1_val]
    have : TransitiveModel (genericExtension s.middle.carrier Pl.P G') :=
      (s.middle.extend Pl hG').model
    have hpw := realize_pointwiseEvalFormula (W := genericExtension s.middle.carrier Pl.P G')
      (hEqW ▸ hsub0l hCm)
      (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      (hEqW ▸ TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) hzl_m)
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
    rw [hpw]
    have haux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ →
        (IsPointwiseEvalRel V₁ (val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G')) C_B)
          (zfNat l) (val (Tools.roFilter Pl G') (iterZName S l)) (zfNat 1) ↔
         IsPointwiseEvalRel V₂ (val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G')) C_B)
          (zfNat l) (val (Tools.roFilter Pl G') (iterZName S l)) (zfNat 1)) := by
      rintro _ _ _ _ rfl; exact Iff.rfl
    exact (haux hEqW.symm).trans
      ((isPointwiseEvalRel_iff hzl_m).trans (evalCodeOn_iff_pointwiseEvalRk hCAl hzl_m).symm)
  have hiff_eq := hreal_iff G_l hGl
  rw [show (roFilter (S.iters l).poset G_l) = Tools.roFilter Pl G_l from rfl]
  rw [← hiff_eq, truth_lemma hGl uniform_isPointwiseEvalRel.{u}.choose hρM hρN]
  have hraw_m := coneCondRaw_mem S l hCB.1
  have hmem_raw : ∀ q, q ∈ coneCondRaw S l C_B ↔
      q ∈ Pl.P ∧ Forces Pl uniform_isPointwiseEvalRel.{u}.choose q ρ := fun q ↦ by
    unfold coneCondRaw
    rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, p, hpG, hpQ⟩
    let D := ZFSet.sep (fun r ↦ r ∈ coneCondRaw S l C_B ∨
      ∀ y ∈ coneCondRaw S l C_B, ¬ Pl.Compat r y) Pl.P
    have hDm : D ∈ s.middle.carrier :=
      sep_mem_of_definable (by zfdef [compat_def Pl]) Pl.P_mem
    obtain ⟨r, hrG, hrD⟩ := hGl.meets_dense D hDm fun q hq ↦ by
      by_cases hc : ∃ y ∈ coneCondRaw S l C_B, Pl.Compat q y
      · obtain ⟨y, hy, w, hw, hwq, hwy⟩ := hc
        have hf : Forces Pl uniform_isPointwiseEvalRel.{u}.choose y ρ :=
          ((hmem_raw y).mp hy).2
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl ((hmem_raw w).mpr ⟨hw, hf.mono hwy⟩)⟩, hwq⟩
      · push Not at hc
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, Pl.le_refl q hq⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with hrR | hno
    · exact ⟨r, hrG, ((hmem_raw r).mp hrR).2⟩
    · exfalso
      obtain ⟨w, hwG, hwp, hwr⟩ := hGl.directed hpG hrG
      obtain ⟨y, hyR, z, hz, hzw, hzy⟩ := (mem_roClose.mp hpQ).2 w (hGl.subset hwG) hwp
      exact hno y hyR ⟨z, hz, hzw.trans hwr, hzy⟩
  · rintro ⟨p, hpG, hfp⟩
    have hpR : p ∈ coneCondRaw S l C_B := (hmem_raw p).mpr ⟨hGl.subset hpG, hfp⟩
    exact ⟨roClose_mem_ro hraw_m ⟨p, hGl.subset hpG, hpR⟩, p, hpG,
      mem_roClose.mpr ⟨hGl.subset hpG, fun q' hq' hq'p ↦
        ⟨p, hpR, q', hq', Pl.le_refl q' hq', hq'p⟩⟩⟩

/-- `coneCond S l C_B` belongs to `(roPoset (S.iters l).poset).P`. -/
theorem coneCond_mem_ro {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (R : TowerRO S) {l : ℕ} {B₀ C_B : ZFSet.{u}}
    (cone₀ : BorelConeName (normPoset (S.iters 0).poset) c.X (zfNat l) B₀)
    (hCB : IsConeCodeName S l B₀ C_B) :
    coneCond S l C_B ∈ (roPoset (S.iters l).poset).P := by
  obtain ⟨G₀, hG₀, _⟩ := exists_generic s.middle (S.iters 0).poset (S.iters 0).poset.one_mem_P
  obtain ⟨hG₀r, hW₀r⟩ := Tools.ro_generic_of hG₀
  have hEn := genericExtension_normFilter_eq hG₀
  obtain ⟨hCm, hEvB, _⟩ := hCB.2 G₀ hG₀
  have hBpos := cone₀.pos (normFilter (S.iters 0).poset G₀) (normFilter_generic hG₀)
  have hW_eq : (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG₀)).carrier =
      (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier := hEn.trans hW₀r.symm
  have hEvB' : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier c.X (zfNat l)
      (val (normFilter (S.iters 0).poset G₀) C_B) (val (normFilter (S.iters 0).poset G₀) B₀) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ →
        HasEval V₁ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B)
          (val (normFilter (S.iters 0).poset G₀) B₀) →
        HasEval V₂ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B)
          (val (normFilter (S.iters 0).poset G₀) B₀) := by
      rintro _ _ _ _ rfl; exact id
    exact aux hW_eq hEvB
  have hpos' : Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier c.X (zfNat l)
      (val (normFilter (S.iters 0).poset G₀) B₀) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → Positive V₁ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) B₀) →
        Positive V₂ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) B₀) := by
      rintro _ _ _ _ rfl; exact id
    exact aux hW_eq (mem_positives.mp hBpos).2
  obtain ⟨rq, hrq, hhit⟩ := R.code_pos_mem_quotient 0 l _ hG₀r _ _ (hW_eq ▸ hCm) hEvB' hpos'
  obtain ⟨Gl_ro, hGl_ro, hrqGl, hproj⟩ :=
    exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 l) hG₀r hrq
  let G_l := roPreFilter (S.iters (0 + l)).poset Gl_ro
  obtain ⟨hGl0, hGl_f, _⟩ := roPreFilter_generic hGl_ro
  have hGl : IsGeneric (S.iters l).poset G_l := by
    have aux : ∀ {a b : ℕ} (he : a = b), IsGeneric (S.iters a).poset G_l →
        IsGeneric (S.iters b).poset G_l := by rintro _ _ rfl; exact id
    exact aux (Nat.zero_add l) hGl0
  have hproj0 : (S.emb 0 l).preimage G_l = G₀ := by
    have hp : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 l)) Gl_ro =
        roFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l) := by
      have hp' := roProjImage_eq_roFilter_preimage (S.emb 0 l) (Tools.ro_generic_of hGl0).1
      rw [show Tools.roFilter (S.iters (0 + l)).poset G_l =
        roFilter (S.iters (0 + l)).poset G_l from rfl, hGl_f] at hp'
      exact hp'
    change projImage (R.toReadTableTower.order 0) (R.toReadTableTower.forget 0 l) Gl_ro =
      roFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l) at hp
    rw [hproj] at hp
    have hpre := congrArg (roPreFilter (S.iters 0).poset) hp
    change roPreFilter (S.iters 0).poset (roFilter (S.iters 0).poset G₀) =
      roPreFilter (S.iters 0).poset (roFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) at hpre
    rw [roPreFilter_roFilter_eq hG₀,
      roPreFilter_roFilter_eq ((S.emb 0 l).preimage_isGeneric hGl0)] at hpre
    exact hpre.symm
  have hev := hhit Gl_ro hGl_ro hrqGl hproj
  have hz_eq_drop : dropFirst 0 l (val Gl_ro (iterZName S (0 + l))) =
      val Gl_ro (iterZName S (0 + l)) := by
    have hz_m := iterZName_mem_tuples S (0 + l) hGl_ro
    have hvf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + l))).mp hz_m
    have hdf : ZFSet.IsFunc (zfNat l)
        (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + l)).poset) hGl_ro).carrier)
        (dropFirst 0 l (val Gl_ro (iterZName S (0 + l)))) :=
      tuple_func fun i ↦ apply_mem_codomain hvf (index_mem ⟨0 + i.val, by omega⟩)
    refine func_ext hdf (by simpa only [Nat.zero_add] using hvf) fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [show apply (dropFirst 0 l (val Gl_ro (iterZName S (0 + l)))) (zfNat j.val) =
        apply (val Gl_ro (iterZName S (0 + l))) (zfNat (0 + j.val)) from by
      unfold dropFirst; exact tuple_apply (f := fun s : Fin l ↦
        apply (val Gl_ro (iterZName S (0 + l))) (zfNat (0 + s.val))) j]
    simp only [Nat.zero_add]
  rw [hz_eq_drop] at hev
  have hev' : evalCodeOn
      (s.middle.extend (roPoset (S.iters l).poset) (Tools.ro_generic_of hGl).1).carrier
      l (val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) C_B)
      (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
    rw [hproj0]
    have aux : ∀ {a b : ℕ} (he : a = b) (H₁ : Set ZFSet.{u})
        (h1 : IsGeneric (roPoset (S.iters a).poset) H₁)
        (H₂ : Set ZFSet.{u}) (h2 : IsGeneric (roPoset (S.iters b).poset) H₂),
        H₂ = H₁ →
        evalCodeOn (s.middle.extend (roPoset (S.iters a).poset) h1).carrier l
          (val (normFilter (S.iters 0).poset G₀) C_B) (val H₁ (iterZName S a)) →
        evalCodeOn (s.middle.extend (roPoset (S.iters b).poset) h2).carrier l
          (val (normFilter (S.iters 0).poset G₀) C_B) (val H₂ (iterZName S b)) := by
      rintro _ _ rfl H₁ h1 _ h2 rfl h; exact h
    exact aux (Nat.zero_add l) Gl_ro hGl_ro (roFilter (S.iters l).poset G_l)
      (Tools.ro_generic_of hGl).1
      (by
        have a2 : ∀ {a b : ℕ} (he : a = b), roFilter (S.iters a).poset G_l = Gl_ro →
            roFilter (S.iters b).poset G_l = Gl_ro := by rintro _ _ rfl; exact id
        exact a2 (Nat.zero_add l) hGl_f) hev
  exact ((coneCond_mem_roFilter_iff S hCB hGl).mpr hev').1

/-- For any alternative Cantor code `C ∈ W₀` evaluating to `val G₀ B₀`,
`coneCond S l C_B ∈ roFilter G_l ↔ evalCodeOn W_l l C z_l`. -/
theorem coneCond_mem_roFilter_iff_any_code {s : WideSource.{u}}
    {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) (R : TowerRO S) {l : ℕ} {B₀ C_B : ZFSet.{u}}
    (hCB : IsConeCodeName S l B₀ C_B)
    {G_l : Set ZFSet.{u}} (hGl : IsGeneric (S.iters l).poset G_l)
    (hG₀ : IsGeneric (S.iters 0).poset ((S.emb 0 l).preimage G_l))
    {C A : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (normPoset (S.iters 0).poset)
      (normFilter_generic hG₀)).carrier)
    (hCA : HasEval (s.middle.extend (normPoset (S.iters 0).poset)
      (normFilter_generic hG₀)).carrier
      (cantorRealsIn (s.middle.extend (normPoset (S.iters 0).poset)
        (normFilter_generic hG₀)).carrier) (zfNat l) C A)
    (hAX : A ∩ tuples (s.middle.extend (normPoset (S.iters 0).poset)
      (normFilter_generic hG₀)).carrier c.X (zfNat l) =
      val (normFilter (S.iters 0).poset ((S.emb 0 l).preimage G_l)) B₀) :
    coneCond S l C_B ∈ roFilter (S.iters l).poset G_l ↔
      evalCodeOn (s.middle.extend (roPoset (S.iters l).poset) (Tools.ro_generic_of hGl).1).carrier
        l C (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
  rw [coneCond_mem_roFilter_iff S hCB hGl]
  let G₀ := (S.emb 0 l).preimage G_l
  obtain ⟨hG₀r, hW₀r⟩ := Tools.ro_generic_of hG₀
  have hW_eq : (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG₀)).carrier =
      (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier :=
    (genericExtension_normFilter_eq hG₀).trans hW₀r.symm
  let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier
  let W_l := (s.middle.extend (roPoset (S.iters l).poset) (Tools.ro_generic_of hGl).1).carrier
  have hXW0 : c.X ∈ W₀ := subset_genericExtension _ hG₀r.one_mem (s.ground_sub c.mem_X)
  have hXsubW0 : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦ by
    obtain ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    exact mem_cantorRealsIn.mpr ⟨subset_genericExtension _ hG₀r.one_mem hvm, hvf⟩
  obtain ⟨hC1m, hEv1, A1, _, hCA1, _⟩ := hCB.2 G₀ hG₀
  have hC1W : val (normFilter (S.iters 0).poset G₀) C_B ∈ W₀ := hW_eq.subset hC1m
  have hCW : C ∈ W₀ := hW_eq.subset hCm
  have hEv1W : HasEval W₀ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B)
      (val (normFilter (S.iters 0).poset G₀) B₀) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ →
        HasEval V₁ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B)
          (val (normFilter (S.iters 0).poset G₀) B₀) →
        HasEval V₂ c.X (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B)
          (val (normFilter (S.iters 0).poset G₀) B₀) := by
      rintro _ _ _ _ rfl; exact id
    exact aux hW_eq hEv1
  have hCA1W : HasEval W₀ (cantorRealsIn W₀) (zfNat l)
      (val (normFilter (S.iters 0).poset G₀) C_B) A1 := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ →
        HasEval V₁ (cantorRealsIn V₁) (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B) A1 →
        HasEval V₂ (cantorRealsIn V₂) (zfNat l) (val (normFilter (S.iters 0).poset G₀) C_B) A1 := by
      rintro _ _ _ _ rfl; exact id
    exact aux hW_eq hCA1
  have hCAW : HasEval W₀ (cantorRealsIn W₀) (zfNat l) C A := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ →
        HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A →
        HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A := by rintro _ _ _ _ rfl; exact id
    exact aux hW_eq hCA
  have hEvW : HasEval W₀ c.X (zfNat l) C (val (normFilter (S.iters 0).poset G₀) B₀) := by
    have htr := hasEval_trace hXW0 hXsubW0 hCAW
    have hAXW : A ∩ tuples W₀ c.X (zfNat l) = val (normFilter (S.iters 0).poset G₀) B₀ := by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → A ∩ tuples V₁ c.X (zfNat l) = val (normFilter (S.iters 0).poset G₀) B₀ →
          A ∩ tuples V₂ c.X (zfNat l) = val (normFilter (S.iters 0).poset G₀) B₀ := by
        rintro _ _ _ _ rfl; exact id
      exact aux hW_eq hAX
    rwa [hAXW] at htr
  have hdiff_np : ∀ {D₁ D₂ : ZFSet.{u}}, D₁ ∈ W₀ → D₂ ∈ W₀ →
      HasEval W₀ c.X (zfNat l) D₁ (val (normFilter (S.iters 0).poset G₀) B₀) →
      HasEval W₀ c.X (zfNat l) D₂ (val (normFilter (S.iters 0).poset G₀) B₀) →
      (∃ A1', HasEval W₀ (cantorRealsIn W₀) (zfNat l) D₁ A1') →
      (∃ A2', HasEval W₀ (cantorRealsIn W₀) (zfNat l) D₂ A2') →
      evalCodeOn W_l l D₁ (val (roFilter (S.iters l).poset G_l) (iterZName S l)) →
      evalCodeOn W_l l D₂ (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
    intro D₁ D₂ h1m h2m hE1 hE2 ⟨_, hC1'⟩ ⟨_, hC2'⟩ h1
    let Cd := pairInterCode W₀ l D₁ (negCode D₂)
    have hEd := hasEval_pairInterCode hXW0 h1m (negCode_mem h2m) hE1 (hasEval_negCode hXW0 hE2)
    have hnp : ¬ Positive W₀ c.X (zfNat l)
        (val (normFilter (S.iters 0).poset G₀) B₀ ∩
          (tuples W₀ c.X (zfNat l) \ val (normFilter (S.iters 0).poset G₀) B₀)) := by
      intro hp
      obtain ⟨y, _, _, _, hy⟩ := hp ∅ (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hy).2).2 (ZFSet.mem_inter.mp hy).1
    have hG_0l : IsGeneric (S.iters (0 + l)).poset G_l := by simpa only [Nat.zero_add] using hGl
    have hGl_r := (Tools.ro_generic_of hG_0l).1
    have hproj : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 l))
        (roFilter (S.iters (0 + l)).poset G_l) = roFilter (S.iters 0).poset G₀ := by
      have hp' := roProjImage_eq_roFilter_preimage (S.emb 0 l) hGl_r
      rw [show Tools.roFilter (S.iters (0 + l)).poset G_l =
        roFilter (S.iters (0 + l)).poset G_l from rfl,
        roPreFilter_roFilter_eq hG_0l] at hp'
      exact hp'
    have hfalse := R.code_nonpos_false 0 l _ hG₀r Cd _
      (pairInterCode_mem_cs l h1m (negCode_mem h2m)) hEd hnp _ hGl_r hproj
    by_contra h2
    have hW0_sub : W₀ ⊆ W_l := by
      have hWl_eq : W_l = (s.middle.extend (S.iters l).poset hGl).carrier :=
        (Tools.ro_generic_of hGl).2
      have hW0_eq : W₀ = (s.middle.extend (S.iters 0).poset hG₀).carrier := hW₀r
      rw [hWl_eq, hW0_eq]
      have hsub := CompleteEmbedding.genericExtension_subset (S.emb 0 l) G_l
      have hcast_eq : (s.middle.extend (S.iters (0 + l)).poset hG_0l).carrier =
          (s.middle.extend (S.iters l).poset hGl).carrier := by
        have aux : ∀ {a b : ℕ} (he : a = b) (h1' : IsGeneric (S.iters a).poset G_l)
            (h2' : IsGeneric (S.iters b).poset G_l),
            (s.middle.extend (S.iters a).poset h1').carrier =
            (s.middle.extend (S.iters b).poset h2').carrier := by rintro _ _ rfl _ _; rfl
        exact aux (Nat.zero_add l) hG_0l hGl
      exact hsub.trans hcast_eq.subset
    have hcd_eq : Cd = pairInterCode W_l l D₁ (negCode D₂) := by
      change pairInterCode W₀ l D₁ (negCode D₂) = pairInterCode W_l l D₁ (negCode D₂)
      unfold pairInterCode pairUnionCode
      refine congrArg negCode (congrArg (unionCode l) (ZFSet.ext fun z ↦ ?_))
      simp only [ZFSet.mem_pairSep]; constructor
      · rintro ⟨a, ha, b, hb, rfl, hd⟩
        obtain ⟨hbm, hbs⟩ := (mem_powersetIn (cbMem_bcn W₀ l)).mp hb
        exact ⟨a, ha, b, (mem_powersetIn (cbMem_bcn W_l l)).mpr ⟨hW0_sub hbm, hbs⟩, rfl, hd⟩
      · rintro ⟨a, ha, b, hb, rfl, hd⟩
        have hbs := ((mem_powersetIn (cbMem_bcn W_l l)).mp hb).2
        refine ⟨a, ha, b, (mem_powersetIn (cbMem_bcn W₀ l)).mpr ⟨?_, hbs⟩, rfl, hd⟩
        rcases hd with ⟨_, rfl⟩ | ⟨_, rfl⟩
        · exact negCode_mem h1m
        · exact negCode_mem (negCode_mem h2m)
    obtain ⟨_, _, h1_wl⟩ := hasEval_cantor_lift hW0_sub h1m hC1'
    obtain ⟨_, _, h2_wl⟩ := hasEval_cantor_lift hW0_sub h2m hC2'
    have hz_m := iterZName_mem_tuples S l (Tools.ro_generic_of hGl).1
    have hneg2 : evalCodeOn W_l l (negCode D₂)
        (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
      rw [evalCodeOn_iff_of_hasEval (hasEval_negCode cantorRealsIn_mem h2_wl), ZFSet.mem_sdiff]
      exact ⟨hz_m, fun h ↦ h2 ((evalCodeOn_iff_of_hasEval h2_wl).mpr h)⟩
    have hd_wl : evalCodeOn W_l l (pairInterCode W_l l D₁ (negCode D₂))
        (val (roFilter (S.iters l).poset G_l) (iterZName S l)) :=
      (evalCodeOn_pairInterCode (hW0_sub h1m) (hW0_sub (negCode_mem h2m))
        h1_wl (hasEval_negCode cantorRealsIn_mem h2_wl)).mpr ⟨h1, hneg2⟩
    rw [← hcd_eq] at hd_wl
    apply hfalse
    have hz_drop : dropFirst 0 l (val (Tools.roFilter (S.iters (0 + l)).poset G_l)
        (iterZName S (0 + l))) = val (roFilter (S.iters l).poset G_l) (iterZName S l) := by
      have aux : ∀ {a b : ℕ} (he : a = b),
          val (Tools.roFilter (S.iters a).poset G_l) (iterZName S a) =
          val (roFilter (S.iters b).poset G_l) (iterZName S b) := by rintro _ _ rfl; rfl
      have hvf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + l))).mp
        (iterZName_mem_tuples S (0 + l) hGl_r)
      have hdf : ZFSet.IsFunc (zfNat l)
          (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + l)).poset) hGl_r).carrier)
          (dropFirst 0 l (val (Tools.roFilter (S.iters (0 + l)).poset G_l)
            (iterZName S (0 + l)))) :=
        tuple_func fun i ↦ apply_mem_codomain hvf (index_mem ⟨0 + i.val, by omega⟩)
      have hvf' : ZFSet.IsFunc (zfNat l)
          (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + l)).poset) hGl_r).carrier)
          (val (Tools.roFilter (S.iters (0 + l)).poset G_l) (iterZName S (0 + l))) := by
        simpa only [Nat.zero_add] using hvf
      refine (func_ext hdf hvf' fun i hi ↦ ?_).trans (aux (Nat.zero_add l))
      obtain ⟨j, rfl⟩ := index_cases hi
      rw [show apply (dropFirst 0 l _) (zfNat j.val) = apply _ (zfNat (0 + j.val)) from by
        unfold dropFirst; exact tuple_apply _ j]
      simp only [Nat.zero_add]
    rw [hz_drop]
    have aux_w : ∀ {a b : ℕ} (he : a = b)
        (h1' : IsGeneric (roPoset (S.iters a).poset) (Tools.roFilter (S.iters a).poset G_l))
        (h2' : IsGeneric (roPoset (S.iters b).poset) (Tools.roFilter (S.iters b).poset G_l)),
        evalCodeOn (s.middle.extend (roPoset (S.iters b).poset) h2').carrier l Cd
          (val (roFilter (S.iters l).poset G_l) (iterZName S l)) →
        evalCodeOn (s.middle.extend (roPoset (S.iters a).poset) h1').carrier l Cd
          (val (roFilter (S.iters l).poset G_l) (iterZName S l)) := by
      rintro _ _ rfl _ _; exact id
    exact aux_w (Nat.zero_add l) hGl_r (Tools.ro_generic_of hGl).1 hd_wl
  exact ⟨hdiff_np hC1W hCW hEv1W hEvW ⟨_, hCA1W⟩ ⟨_, hCAW⟩,
         hdiff_np hCW hC1W hEvW hEv1W ⟨_, hCAW⟩ ⟨_, hCA1W⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
