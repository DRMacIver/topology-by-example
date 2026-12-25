/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanUltraProps
public import TopologyByExample.Forcing.CaptureFormula.Logic

/-!
# Uniform first-order formulas for pointwise Borel-code evaluation and positivity

To form regular-open truth values inside `M.carrier` for generic Borel codes
over `fanProdPoset` (`FanStepBuild.lean`), we replace `HasEval` (which mentions
`cantorRealsIn` and `powersetIn`) with an equivalent parameter-free pointwise
Boolean evaluator `BoolEval` and well-foundedness predicate `WellFoundedCode`:

1. `IsSnoc s m s'`: `s' = snocSeq s m`, expressed purely via `∃ l ∈ ω` and
   pair membership (`uform`).
2. `BoolEval V C y`: there exist `D, α, r, v ∈ V` with `α.IsOrdinal`,
   `r : D → α`, `v : D → 2`, `∅ ∈ D`, `v(∅) = 1`, and every `s ∈ D` obeys the
   local cylinder, negation, or countable-union Boolean equation.
3. `boolEval_uniform`: `TreePoset.Uniform` proof for `BoolEval V (ρ 0) (ρ 1)`
   (zero extra parameters!).
4. `boolEval_iff_evalCodeOn`: whenever `∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B`
   and `y ∈ tuples V (cantorRealsIn V) (zfNat k)`,
   `BoolEval V C y ↔ evalCodeOn V k C y`.
5. `IsWFCode V C k`: deterministic code tree well-foundedness (`∃ D α r`),
   proved equivalent to `∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B`
   (for `C ⊆ codeBase (zfNat k)`), and `isWFCode_uniform`.
6. `PosCode V C X k`: `IsWFCode V C k` plus positivity of `{ y ∈ X^k | BoolEval V C y }`,
   with `posCode_uniform` and `posCode_iff`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep CaptureFormula TreePoset

/-! ### 1. Uniform terms for `0, 1, 2`, `apply`, `isOrdinal`, and `snocSeq` -/

/-- `zfNat 0 = ∅` is a uniform term. -/
private theorem term_zf0 : Term.{u} fun _ _ _ ↦ zfNat.{u} 0 :=
  Term.empty

/-- `zfNat 1 = insert 0 0` is a uniform term. -/
private theorem term_zf1 : Term.{u} fun _ _ _ ↦ zfNat.{u} 1 := by
  have heq : zfNat.{u} 1 = insert (zfNat.{u} 0) (zfNat.{u} 0) := by
    ext x; simp [zfNat]
  rw [heq]
  exact Term.insert term_zf0 term_zf0

/-- `zfNat 2 = insert 1 1` is a uniform term. -/
private theorem term_zf2 : Term.{u} fun _ _ _ ↦ zfNat.{u} 2 := by
  have heq : zfNat.{u} 2 = insert (zfNat.{u} 1) (zfNat.{u} 1) := by
    ext x; simp [zfNat]
  rw [heq]
  exact Term.insert term_zf1 term_zf1

/-- Helper: both coordinates of a Kuratowski pair in `V` lie in `V`. -/
private theorem pair_lr_be {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Uniformity of `ZFSet.IsOrdinal`. -/
private theorem uniform_isOrd : Uniform.{u} fun _ _ ρ ↦ (ρ 0).IsOrdinal :=
  .bounded (PureDelta0.isOrdinal 0)

/-- Uniformity of `x ∈ dom s`. -/
private theorem uniform_mem_dom : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ dom (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ b ∈ V, ZFSet.pair (ρ 0) b ∈ ρ 1 := by uform
  exact h.of_iff fun V _ ρ hρ ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
      fun ⟨b, hb⟩ ↦ ⟨b, (pair_lr_be (trans (hρ 1) hb)).2, hb⟩⟩

/-- Uniformity of `d = dom s`. -/
private theorem term_dom : Term.{u} fun _ _ ρ ↦ dom (ρ 0) :=
  ⟨fun _ _ _ h ↦ dom_mem (h 0), by
    have h : Uniform.{u} fun V _ ρ ↦ ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ dom (ρ 1) :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        (app₂ (R := fun _ _ a b ↦ a ∈ dom b) uniform_mem_dom (.var 0) (.var 2)))
    exact h.of_iff fun V _ ρ hρ ↦ by
      constructor
      · intro hall; exact ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ V
          · exact hall x hx
          · exact ⟨fun h1 ↦ (hx (trans (hρ 0) h1)).elim,
              fun h1 ↦ (hx (trans (dom_mem (hρ 1)) h1)).elim⟩
      · intro heq x _; simp [heq]⟩

/-- Uniform term combinator for `dom t`. -/
private theorem term_dom_of {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) :
    Term.{u} fun V _ ρ ↦ dom (t V ρ) :=
  ⟨fun V _ ρ h ↦ dom_mem (ht.mem V ρ h),
    app₂ (R := fun _ _ y x ↦ y = dom x) term_dom.graph (.var 0) ht.shift⟩

/-- Uniformity of `s' = snocSeq s m`. -/
private theorem uniform_snoc_rel : Uniform.{u} fun _ _ ρ ↦ ρ 0 = snocSeq (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ d ∈ V,
        (∀ x ∈ V, x ∈ d ↔ x ∈ dom (ρ 1)) ∧
        ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ ρ 1 ∨ z = ZFSet.pair d (ρ 2) :=
    ex (Uniform.and
      (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        (app₂ (R := fun _ _ a b ↦ a ∈ dom b) uniform_mem_dom (.var 0) (.var 3))))
      (all ((CaptureFormula.mem (.var 0) (.var 2)).iff
        ((CaptureFormula.mem (.var 0) (.var 3)).or
          (CaptureFormula.eq (.var 0) (Term.pair (.var 1) (.var 4)))))))
  exact h.of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨d, _, hd, hmem⟩
      have hdeq : d = dom (ρ 1) := ZFSet.ext fun x ↦ by
        by_cases hx : x ∈ V
        · exact hd x hx
        · exact ⟨fun h1 ↦ (hx (trans ‹d ∈ V› h1)).elim,
            fun h1 ↦ (hx (trans (dom_mem (hρ 1)) h1)).elim⟩
      subst hdeq
      refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ V
      · exact (hmem z hz).trans (by
          rw [snocSeq, ZFSet.mem_insert_iff, or_comm])
      · exact ⟨fun h1 ↦ (hz (trans (hρ 0) h1)).elim,
          fun h1 ↦ (hz (trans (CaptureBorelStep.snocSeq_mem (hρ 1) (hρ 2)) h1)).elim⟩
    · intro heq
      exact ⟨dom (ρ 1), dom_mem (hρ 1), fun _ _ ↦ Iff.rfl, fun z _ ↦ by
        rw [heq, snocSeq, ZFSet.mem_insert_iff, or_comm]⟩

/-- Uniform term combinator for `snocSeq t s`. -/
private theorem term_snoc_of {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) (hs : Term s) :
    Term.{u} fun V _ ρ ↦ snocSeq (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ CaptureBorelStep.snocSeq_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y a b ↦ y = snocSeq a b) uniform_snoc_rel (.var 0) ht.shift hs.shift⟩

/-- Uniformity of `b = apply f a` for a function `f` and `a ∈ dom f`. -/
private theorem uniform_pair_mem_apply {f : ZFSet.{u}} (hf : IsFunction f) {a b : ZFSet.{u}}
    (ha : a ∈ dom f) : ZFSet.pair a b ∈ f ↔ b = apply f a :=
  ⟨fun h ↦ (apply_eq_of_mem hf h).symm, fun h ↦ h ▸ pair_apply_mem hf ha⟩

/-! ### 2. Pointwise Boolean evaluator `BoolEval` -/

/-- Pointwise Boolean evaluation of a deterministic Borel code `C` at a tuple `y`:
there exist a node set `D`, an ordinal `α`, a rank function `r : D → α`, and a
Boolean value function `v : D → 2` rooted at `∅` with `apply v ∅ = zfNat 1`
respecting all cylinder, negation, and countable-union equations. -/
@[nolint unusedArguments]
def BoolEval (V : Set ZFSet.{u}) [TransitiveModel V] (C y : ZFSet.{u}) : Prop :=
  ∃ D ∈ V, ∃ α ∈ V, ∃ r ∈ V, ∃ v ∈ V,
    α.IsOrdinal ∧
    ZFSet.IsFunc D α r ∧
    ZFSet.IsFunc D (zfNat 2) v ∧
    ∅ ∈ D ∧
    ZFSet.pair ∅ (zfNat 1) ∈ v ∧
    ∀ s ∈ D,
      (∃ i ∈ V, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        (ZFSet.pair s (zfNat 1) ∈ v ↔
          ∃ yi ∈ V, ZFSet.pair i yi ∈ y ∧ ZFSet.pair j b ∈ yi)) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧
        ∃ s' ∈ D, s' = snocSeq s (zfNat 0) ∧
          (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair s' γ' ∈ r) ∧
          (ZFSet.pair s (zfNat 1) ∈ v ↔ ZFSet.pair s' (zfNat 0) ∈ v)) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ s' ∈ D, s' = snocSeq s m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair s' γ' ∈ r) ∧
        (ZFSet.pair s (zfNat 1) ∈ v ↔
          ∃ m ∈ ZFSet.omega.{u}, ∃ s' ∈ D, s' = snocSeq s m ∧
            ZFSet.pair s' (zfNat 1) ∈ v))

/-- `BoolEval V C y` is uniformly definable across all transitive models `V`
with zero extra parameters. -/
theorem boolEval_uniform : Uniform.{u} fun V _ ρ ↦ BoolEval V (ρ 0) (ρ 1) := by
  unfold BoolEval
  uform [term_zf0, term_zf1, term_zf2, uniform_isOrd, term_snoc_of (Term.var _) term_zf0,
    term_snoc_of (Term.var _) (Term.var _)]

/-- Helper: `zfNat 0 ≠ zfNat 1`. -/
private theorem zf0_ne_zf1_be : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by
  have := zfNat_injective h; omega

/-- Helper: membership in `zfNat 2`. -/
private theorem mem_zf2_iff {x : ZFSet.{u}} : x ∈ zfNat 2 ↔ x = zfNat 0 ∨ x = zfNat 1 := by
  constructor
  · intro hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
    have hm : m < 2 := zfNat_mem_iff.mp hx
    match m with
    | 0 => exact .inl rfl
    | 1 => exact .inr rfl
    | m + 2 => omega
  · rintro (rfl | rfl)
    · exact zfNat_mem_iff.mpr (by omega)
    · exact zfNat_mem_iff.mpr (by omega)

/-- For any deterministic code `C` with a well-founded evaluation `HasEval V (2^ω) k C B`
and any tuple `y ∈ tuples V (2^ω) k`, `BoolEval V C y ↔ evalCodeOn V k C y`. -/
theorem boolEval_iff_evalCodeOn {V : Set ZFSet.{u}} [TransitiveModel V] {k : ℕ}
    {C B y : ZFSet.{u}}
    (hCB : HasEval V (cantorRealsIn V) (zfNat k) C B)
    (hy : y ∈ tuples V (cantorRealsIn V) (zfNat k)) :
    BoolEval V C y ↔ evalCodeOn V k C y := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ V := TransitiveModel.trans (M := V) omega_mem hkw
  have hTx : tuples V (cantorRealsIn V) (zfNat k) ∈ V := tuples_mem _ hcr _ hkv
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hyf : ZFSet.IsFunc (zfNat k) (cantorRealsIn V) y := (mem_tuples hcr hkw).mp hy
  have hym : y ∈ V := TransitiveModel.trans hTx hy
  obtain ⟨_, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hB_eq⟩ := hCB
  rw [evalCodeOn_iff_of_hasEval ⟨‹_›, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hB_eq⟩]
  rw [← hB_eq]
  constructor
  · rintro ⟨D, _, α', _, r', _, v, _, _, hr'f, hvf, hd0', hv0, hnode⟩
    have htag01 : zfNat.{u} 0 ≠ zfNat 1 := zf0_ne_zf1_be
    have htag02 : ∀ {w : ZFSet.{u}}, zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
        h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
      simp [zfNat] at hm
    have htag12 : ∀ {w : ZFSet.{u}}, zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
        h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
      have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
      exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
    have hmain : ∀ β, ∀ s ∈ dom E, apply r s = β → s ∈ D →
        (ZFSet.pair s (zfNat 1) ∈ v ↔ y ∈ apply E s) := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s hs hβ hsD
        rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hCs, hEs⟩ |
            ⟨hCs, hsn, hr, hEs⟩ | ⟨hCs, hsn, hEs⟩
        · rcases hnode s hsD with ⟨i', _, j', _, b', _, hCs', hiff⟩ |
              ⟨hCs', _⟩ | ⟨hCs', _⟩
          · have hl := hdet s _ _ hCs hCs'
            obtain ⟨-, hp⟩ := ZFSet.pair_inj.mp hl
            obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rw [hiff, hEs]
            change _ ↔ y ∈ ZFSet.sep (fun t ↦ apply (apply t i) j = b) _
            rw [ZFSet.mem_sep, and_iff_right hy]
            have hyi_mem := apply_mem_codomain hyf hi
            have hyif := (mem_cantorRealsIn.mp hyi_mem).2
            constructor
            · rintro ⟨yi, -, hiyi, hjb⟩
              have hye := apply_eq_of_mem (isFunction_of_isFunc hyf) hiyi
              subst hye
              exact apply_eq_of_mem (isFunction_of_isFunc hyif) hjb
            · intro heq
              exact ⟨apply y i, TransitiveModel.trans hcr hyi_mem,
                pair_apply_mem (isFunction_of_isFunc hyf) ((dom_eq_of_isFunc hyf).symm ▸ hi),
                heq ▸ pair_apply_mem (isFunction_of_isFunc hyif)
                  ((dom_eq_of_isFunc hyif).symm ▸ hj)⟩
          · exact (htag02 (hdet s _ _ hCs' hCs)).elim
          · exact (htag12 (hdet s _ _ hCs' hCs)).elim
        · rcases hnode s hsD with ⟨_, _, _, _, _, _, hCs', _⟩ |
              ⟨_, s', hs'D, hs'eq, _, hiff⟩ | ⟨hCs', _⟩
          · exact (htag02 (hdet s _ _ hCs hCs')).elim
          · subst hs'eq
            rw [hiff, hEs, CaptureTraces.mem_neg, and_iff_right hy]
            have hv_ne : ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 0) ∈ v ↔
                ZFSet.pair (snocSeq s (zfNat 0)) (zfNat 1) ∉ v := by
              obtain ⟨b, hb, _⟩ := hvf.2 _ hs'D
              have hbf := isFunction_of_isFunc hvf
              have hd := (dom_eq_of_isFunc hvf).symm ▸ hs'D
              rcases mem_zf2_iff.mp (apply_mem_codomain hvf hs'D) with h0 | h1
              · rw [uniform_pair_mem_apply hbf hd, uniform_pair_mem_apply hbf hd, h0]
                exact ⟨fun _ h ↦ htag01 h.symm, fun _ ↦ rfl⟩
              · rw [uniform_pair_mem_apply hbf hd, uniform_pair_mem_apply hbf hd, h1]
                exact ⟨fun h ↦ (htag01 h).elim, fun h ↦ (h rfl).elim⟩
            rw [hv_ne]
            exact not_congr (ih _ (hβ ▸ hr) _ hsn rfl hs'D)
          · exact (htag01 (hdet s _ _ hCs hCs')).elim
        · rcases hnode s hsD with ⟨_, _, _, _, _, _, hCs', _⟩ |
              ⟨hCs', _⟩ | ⟨_, hsn', hiff⟩
          · exact (htag12 (hdet s _ _ hCs hCs')).elim
          · exact (htag01 (hdet s _ _ hCs' hCs)).elim
          · rw [hiff, hEs, ZFSet.mem_sep, and_iff_right hy]
            refine exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
            obtain ⟨s', hs'D, hs'eq, _⟩ := hsn' m hm
            subst hs'eq
            exact ⟨fun ⟨_, _, he, h1⟩ ↦ by
                have := (ih _ (hβ ▸ (hsn m hm).2) _ (hsn m hm).1 rfl hs'D)
                exact this.mp (he ▸ h1),
              fun h1 ↦ ⟨snocSeq s m, hs'D, rfl,
                (ih _ (hβ ▸ (hsn m hm).2) _ (hsn m hm).1 rfl hs'D).mpr h1⟩⟩
    exact (hmain _ ∅ hd0 rfl hd0').mp hv0
  · intro hyE
    have hdomE : dom E ∈ V := dom_mem hEm
    have hdef_v : Definable2 V fun s b ↦
        (y ∈ apply E s ∧ b = zfNat 1) ∨ (y ∉ apply E s ∧ b = zfNat 0) := by
      zfdef [def_app, app_mem]
    have hv_ex : ∀ s ∈ dom E, ∃ b ∈ zfNat 2,
        (y ∈ apply E s ∧ b = zfNat 1) ∨ (y ∉ apply E s ∧ b = zfNat 0) := fun s _ ↦ by
      by_cases h : y ∈ apply E s
      · exact ⟨zfNat 1, zfNat_mem_iff.mpr (by omega), .inl ⟨h, rfl⟩⟩
      · exact ⟨zfNat 0, zfNat_mem_iff.mpr (by omega), .inr ⟨h, rfl⟩⟩
    obtain ⟨v, hvm, hvf, hvr⟩ := exists_selector_of_definable hdomE h2m hdef_v hv_ex
    have hv1 : ∀ s ∈ dom E, ZFSet.pair s (zfNat 1) ∈ v ↔ y ∈ apply E s := fun s hs ↦ by
      rw [uniform_pair_mem_apply (isFunction_of_isFunc hvf) ((dom_eq_of_isFunc hvf).symm ▸ hs)]
      rcases hvr s hs with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨fun _ ↦ h1, fun _ ↦ h2.symm⟩
      · exact ⟨fun h ↦ (zf0_ne_zf1_be (h2.symm.trans h.symm)).elim, fun h ↦ (h1 h).elim⟩
    have hv0 : ∀ s ∈ dom E, ZFSet.pair s (zfNat 0) ∈ v ↔ y ∉ apply E s := fun s hs ↦ by
      rw [uniform_pair_mem_apply (isFunction_of_isFunc hvf) ((dom_eq_of_isFunc hvf).symm ▸ hs)]
      rcases hvr s hs with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨fun h ↦ (zf0_ne_zf1_be (h.trans h2)).elim, fun h ↦ (h h1).elim⟩
      · exact ⟨fun _ ↦ h1, fun _ ↦ h2.symm⟩
    have hrf : ZFSet.IsFunc (dom E) α r :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          have hb : b = apply r a := (apply_eq_of_mem hce.rFun hz).symm
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hb ▸ hce.rank_mem a ha⟩,
        fun a ha ↦ ⟨apply r a, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ha),
          fun b hb ↦ (apply_eq_of_mem hce.rFun hb).symm⟩⟩
    refine ⟨dom E, hdomE, α, hαm, r, hrm, v, hvm, hce.ord, hrf, hvf, hd0,
      (hv1 ∅ hd0).mpr hyE, fun s hs ↦ ?_⟩
    rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hCs, hEs⟩ |
        ⟨hCs, hsn, hr, hEs⟩ | ⟨hCs, hsn, hEs⟩
    · left
      refine ⟨i, TransitiveModel.trans hkv hi, j, hj, b, hb, hCs, ?_⟩
      rw [hv1 s hs, hEs]
      change y ∈ ZFSet.sep (fun t ↦ apply (apply t i) j = b) _ ↔ _
      rw [ZFSet.mem_sep, and_iff_right hy]
      have hyi_mem := apply_mem_codomain hyf hi
      have hyif := (mem_cantorRealsIn.mp hyi_mem).2
      constructor
      · intro heq
        exact ⟨apply y i, TransitiveModel.trans hcr hyi_mem,
          pair_apply_mem (isFunction_of_isFunc hyf) ((dom_eq_of_isFunc hyf).symm ▸ hi),
          heq ▸ pair_apply_mem (isFunction_of_isFunc hyif) ((dom_eq_of_isFunc hyif).symm ▸ hj)⟩
      · rintro ⟨yi, -, hiyi, hjb⟩
        have hye := apply_eq_of_mem (isFunction_of_isFunc hyf) hiyi
        subst hye
        exact apply_eq_of_mem (isFunction_of_isFunc hyif) hjb
    · right; left
      refine ⟨hCs, snocSeq s (zfNat 0), hsn, rfl,
        ⟨apply r s, hce.rank_mem s hs, apply r (snocSeq s (zfNat 0)), hr,
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩, ?_⟩
      rw [hv1 s hs, hv0 _ hsn, hEs, CaptureTraces.mem_neg, and_iff_right hy]
    · right; right
      refine ⟨hCs, fun m hm ↦ ⟨snocSeq s m, (hsn m hm).1, rfl,
        apply r s, hce.rank_mem s hs, apply r (snocSeq s m), (hsn m hm).2,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hsn m hm).1)⟩, ?_⟩
      rw [hv1 s hs, hEs, ZFSet.mem_sep, and_iff_right hy]
      exact exists_congr fun m ↦ and_congr_right fun hm ↦
        ⟨fun h ↦ ⟨snocSeq s m, (hsn m hm).1, rfl, (hv1 _ (hsn m hm).1).mpr h⟩,
         fun ⟨_, _, he, h⟩ ↦ (hv1 _ (hsn m hm).1).mp (he ▸ h)⟩

/-! ### 3. Well-foundedness and positivity of deterministic Borel codes -/

/-- Well-foundedness of a deterministic Borel code `C` of arity `k`:
`C` is deterministic, every node label lies in `codeLabel k`, and there is a
rank function `r : D → α` into an ordinal `α` rooted at `∅` witnessing
well-foundedness of the code tree. -/
@[nolint unusedArguments]
def IsWFCode (V : Set ZFSet.{u}) [TransitiveModel V] (C k : ZFSet.{u}) : Prop :=
  (∀ s ∈ V, ∀ y₁ ∈ V, ∀ y₂ ∈ V,
    ZFSet.pair s y₁ ∈ C → ZFSet.pair s y₂ ∈ C → y₁ = y₂) ∧
  (∀ w ∈ C, ∃ s ∈ V, ∃ y ∈ V, w = ZFSet.pair s y ∧
    ZFSet.IsFunc (dom s) ZFSet.omega.{u} s ∧ dom s ∈ ZFSet.omega.{u} ∧
    (y = zfNat 0 ∨ y = zfNat 1 ∨
      ∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∧
  ∃ D ∈ V, ∃ α ∈ V, ∃ r ∈ V,
    α.IsOrdinal ∧ ZFSet.IsFunc D α r ∧ ∅ ∈ D ∧
    ∀ s ∈ D,
      (∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧
        ∃ s' ∈ D, s' = snocSeq s (zfNat 0) ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair s' γ' ∈ r) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧
        ∀ m ∈ ZFSet.omega.{u}, ∃ s' ∈ D, s' = snocSeq s m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair s' γ' ∈ r)

/-- `IsWFCode V C k` is uniformly definable with zero extra parameters. -/
theorem isWFCode_uniform : Uniform.{u} fun V _ ρ ↦ IsWFCode V (ρ 0) (ρ 1) := by
  unfold IsWFCode
  uform [term_zf0, term_zf1, term_zf2, term_dom_of (Term.var _), uniform_isOrd,
    term_snoc_of (Term.var _) term_zf0, term_snoc_of (Term.var _) (Term.var _)]

set_option linter.longDeclaration false in
/-- Forward implication: `IsWFCode V C (zfNat k)` yields a full `HasEval`
evaluation on Cantor space inside `V`. -/
theorem exists_hasEval_of_isWFCode {V : Set ZFSet.{u}} [TransitiveModel V] {k : ℕ}
    {C : ZFSet.{u}} (hCm : C ∈ V) (hWF : IsWFCode V C (zfNat k)) :
    ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B := by
  obtain ⟨hdet_v, hsub_v, D, hDm, α, hαm, r, hrm, hα_ord, hrf, hd0, hnode⟩ := hWF
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ V := TransitiveModel.trans (M := V) omega_mem hkw
  have hTx : tuples V (cantorRealsIn V) (zfNat k) ∈ V := tuples_mem _ hcr _ hkv
  have hPT : powersetIn V (tuples V (cantorRealsIn V) (zfNat k)) ∈ V := powersetIn_mem hTx
  have hCsub : C ⊆ codeBase (zfNat k) := fun w hw ↦ by
    obtain ⟨s, _, y, _, rfl, hsf, hdom, hlbl⟩ := hsub_v w hw
    refine ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨dom s, hdom, hsf⟩, ?_⟩
    rcases hlbl with rfl | rfl | ⟨i, hi, j, hj, b, hb, rfl⟩
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
         i, hi, j, hj, b, hb, rfl⟩))
  have hdet : IsDetCode C := fun s y₁ y₂ h1 h2 ↦ by
    obtain ⟨s', hs'm, y₁', hy₁'m, he1, _⟩ := hsub_v _ h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨_, _, y₂', hy₂'m, he2, _⟩ := hsub_v _ h2
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he2
    exact hdet_v s hs'm y₁ hy₁'m y₂ hy₂'m h1 h2
  let lev (β : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D
  -- Build evaluation function `E` by transfinite recursion on `α`.
  have htot_space :
      powersetIn V (ZFSet.prod D (powersetIn V (tuples V (cantorRealsIn V) (zfNat k)))) ∈ V :=
    powersetIn_mem (prod_mem hDm hPT)
  have hb_emp : (∅ : ZFSet.{u}) ∈
      powersetIn V (ZFSet.prod D (powersetIn V (tuples V (cantorRealsIn V) (zfNat k)))) :=
    (mem_powersetIn (prod_mem hDm hPT)).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  have hsn_m : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
  obtain ⟨E_tab, hEtm, hEtf, hEtr⟩ := exists_recursion_of_definable hαm hα_ord htot_space hb_emp
    (R := fun β prev g ↦
      g ∈ powersetIn V (ZFSet.prod D (powersetIn V (tuples V (cantorRealsIn V) (zfNat k)))) ∧
      ZFSet.IsFunc (ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D)
        (powersetIn V (tuples V (cantorRealsIn V) (zfNat k))) g ∧
      ∀ s ∈ D, ZFSet.pair s β ∈ r →
        ((∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
              apply (apply t i) j = b) ∨
         (ZFSet.pair s (zfNat 0) ∈ C ∧
            ∃ γ ∈ β, ZFSet.pair (snocSeq s (zfNat 0)) γ ∈ r ∧
            ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
              t ∉ apply (apply prev γ) (snocSeq s (zfNat 0))) ∨
         (ZFSet.pair s (zfNat 1) ∈ C ∧
            ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
              ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ZFSet.pair (snocSeq s m) γ ∈ r ∧
                t ∈ apply (apply prev γ) (snocSeq s m))))
    (by
      have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
      have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
      have _ := omega_mem (M := V)
      have hdef_lfunc : Definable2 V fun β g ↦
          ZFSet.IsFunc (ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D)
            (powersetIn V (tuples V (cantorRealsIn V) (zfNat k))) g := by
        have h : Definable2 V fun β g ↦
            (∀ z ∈ g, ∃ s ∈ D, ZFSet.pair s β ∈ r ∧
              ∃ A ∈ powersetIn V (tuples V (cantorRealsIn V) (zfNat k)),
                z = ZFSet.pair s A) ∧
            (∀ s ∈ D, ZFSet.pair s β ∈ r →
              ∃ A ∈ powersetIn V (tuples V (cantorRealsIn V) (zfNat k)),
                ZFSet.pair s A ∈ g ∧
                ∀ A' ∈ powersetIn V (tuples V (cantorRealsIn V) (zfNat k)),
                  ZFSet.pair s A' ∈ g → A' = A) := by zfdef
        refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩,
          fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩⟩
        · obtain ⟨s, hs, hsr, A, hA, rfl⟩ := h1 z hz
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, hsr⟩, hA⟩
        · obtain ⟨hsD, hsr⟩ := ZFSet.mem_sep.mp hs
          obtain ⟨A, _, hsA, hu⟩ := h2 s hsD hsr
          exact ⟨A, hsA, fun A' hA' ↦ by
            obtain ⟨_, _, _, A'', hA'', he⟩ := h1 _ hA'
            exact hu A' ((ZFSet.pair_inj.mp he).2 ▸ hA'') hA'⟩
        · obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
          obtain ⟨hsD, hsr⟩ := ZFSet.mem_sep.mp hs
          exact ⟨s, hsD, hsr, A, hA, rfl⟩
        · intro hsr
          obtain ⟨A, hsA, hu⟩ := h2 s (ZFSet.mem_sep.mpr ⟨hs, hsr⟩)
          exact ⟨A, (ZFSet.pair_mem_prod.mp (h1 hsA)).2, hsA, fun A' _ hA' ↦ hu A' hA'⟩
      zfdef [hdef_lfunc, def_app, app_mem, CaptureBorelStep.def_snocSeq, hsn_m])
  have hrf_fn := isFunction_of_isFunc hrf
  have hrf_dom := dom_eq_of_isFunc hrf
  have hE_spec : ∀ β ∈ α,
      ZFSet.IsFunc (ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ r) D)
        (powersetIn V (tuples V (cantorRealsIn V) (zfNat k))) (apply E_tab β) ∧
      ∀ s ∈ D, ZFSet.pair s β ∈ r →
        ((∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            apply (apply E_tab β) s = cylSet V (cantorRealsIn V) (zfNat k) i j b) ∨
         (ZFSet.pair s (zfNat 0) ∈ C ∧
            ∃ γ ∈ β, ZFSet.pair (snocSeq s (zfNat 0)) γ ∈ r ∧
            apply (apply E_tab β) s = CaptureTraces.neg (tuples V (cantorRealsIn V) (zfNat k))
              (apply (apply E_tab γ) (snocSeq s (zfNat 0)))) ∨
         (ZFSet.pair s (zfNat 1) ∈ C ∧
            ∀ t, t ∈ apply (apply E_tab β) s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
              ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ZFSet.pair (snocSeq s m) γ ∈ r ∧
                t ∈ apply (apply E_tab γ) (snocSeq s m))) := by
    intro β hβ
    have hβm := TransitiveModel.trans (M := V) hαm hβ
    have hres_m : restrict E_tab β ∈ V := restrict_mem (M := V) hEtm hβm
    have hprev_eq : ∀ γ ∈ β, apply (restrict E_tab β) γ = apply E_tab γ := fun γ hγ ↦
      apply_restrict (isFunction_of_isFunc hEtf)
        ((dom_eq_of_isFunc hEtf).symm ▸ hα_ord.isTransitive β hβ hγ) hγ
    have hlev_m : lev β ∈ V := sep_mem_of_definable (by zfdef) hDm
    have hdef_s : Definable2 V fun s A ↦
        (∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          ∀ t ∈ V, t ∈ A ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
            apply (apply t i) j = b) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧
          ∃ γ ∈ β, ZFSet.pair (snocSeq s (zfNat 0)) γ ∈ r ∧
          ∀ t ∈ V, t ∈ A ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
            t ∉ apply (apply (restrict E_tab β) γ) (snocSeq s (zfNat 0))) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          ∀ t ∈ V, t ∈ A ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
            ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ZFSet.pair (snocSeq s m) γ ∈ r ∧
              t ∈ apply (apply (restrict E_tab β) γ) (snocSeq s m)) := by
      have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
      have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
      have _ := omega_mem (M := V)
      zfdef [def_app, app_mem, CaptureBorelStep.def_snocSeq, hsn_m]
    have hex_g :
        ∃ g ∈ powersetIn V
            (ZFSet.prod D (powersetIn V (tuples V (cantorRealsIn V) (zfNat k)))),
        ZFSet.IsFunc (lev β) (powersetIn V (tuples V (cantorRealsIn V) (zfNat k))) g ∧
        ∀ s ∈ D, ZFSet.pair s β ∈ r →
          ((∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
                apply (apply t i) j = b) ∨
           (ZFSet.pair s (zfNat 0) ∈ C ∧
              ∃ γ ∈ β, ZFSet.pair (snocSeq s (zfNat 0)) γ ∈ r ∧
              ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
                t ∉ apply (apply (restrict E_tab β) γ) (snocSeq s (zfNat 0))) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧
              ∀ t ∈ V, t ∈ apply g s ↔ t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧
                ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ZFSet.pair (snocSeq s m) γ ∈ r ∧
                  t ∈ apply (apply (restrict E_tab β) γ) (snocSeq s m))) := by
      obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hlev_m hPT hdef_s
        fun s hs ↦ by
          obtain ⟨hsD, hsr⟩ := ZFSet.mem_sep.mp hs
          rcases hnode s hsD with ⟨i, hi, j, hj, b, hb, hCs⟩ |
              ⟨hCs, s', _, hs'eq, γ₁, _, γ₂, hγ₂₁, hsr₁, hsr₂⟩ | ⟨hCs, hsn⟩
          · have hA_m : cylSet V (cantorRealsIn V) (zfNat k) i j b ∈ V :=
              sep_mem_of_definable (by
                have _ := TransitiveModel.trans hkv hi
                have _ := TransitiveModel.trans (M := V) omega_mem hj
                have _ := TransitiveModel.trans (M := V) omega_mem hb
                zfdef [def_app, app_mem]) hTx
            refine ⟨_, (mem_powersetIn hTx).mpr ⟨hA_m, ZFSet.sep_subset⟩,
              .inl ⟨i, hi, j, hj, b, hb, hCs, fun _ _ ↦ ZFSet.mem_sep⟩⟩
          · subst hs'eq
            have hγ₁e := apply_eq_of_mem hrf_fn hsr₁
            have hγe := apply_eq_of_mem hrf_fn hsr
            have hγ₂β : γ₂ ∈ β := hγ₁e.symm.trans hγe ▸ hγ₂₁
            have hA_m : CaptureTraces.neg (tuples V (cantorRealsIn V) (zfNat k))
                (apply (apply (restrict E_tab β) γ₂) (snocSeq s (zfNat 0))) ∈ V := by
              have _ := apply_mem hres_m (TransitiveModel.trans (M := V) hβm hγ₂β)
              have _ := CaptureBorelStep.snocSeq_mem (TransitiveModel.trans hDm hsD)
                (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0))
              exact sdiff_mem hTx (apply_mem ‹_› ‹_›)
            refine ⟨_, (mem_powersetIn hTx).mpr ⟨hA_m, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
              .inr (.inl ⟨hCs, γ₂, hγ₂β, hsr₂, fun _ _ ↦ CaptureTraces.mem_neg⟩)⟩
          · have hA_m : ZFSet.sep (fun t ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ γ ∈ β,
                ZFSet.pair (snocSeq s m) γ ∈ r ∧
                t ∈ apply (apply (restrict E_tab β) γ) (snocSeq s m))
                (tuples V (cantorRealsIn V) (zfNat k)) ∈ V :=
              sep_mem_of_definable (by
                have _ := omega_mem (M := V)
                have _ := TransitiveModel.trans hDm hsD
                zfdef [def_app, app_mem, CaptureBorelStep.def_snocSeq, hsn_m]) hTx
            exact ⟨_, (mem_powersetIn hTx).mpr ⟨hA_m, ZFSet.sep_subset⟩,
              .inr (.inr ⟨hCs, fun _ _ ↦ ZFSet.mem_sep⟩)⟩
      have hgsub : g ⊆ ZFSet.prod D (powersetIn V (tuples V (cantorRealsIn V) (zfNat k))) :=
        fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp ha).1, hb⟩
      exact ⟨g, (mem_powersetIn (prod_mem hDm hPT)).mpr ⟨hgm, hgsub⟩, hgf,
        fun s hsD hsr ↦ hgr s (ZFSet.mem_sep.mpr ⟨hsD, hsr⟩)⟩
    obtain ⟨-, hgf, hgr⟩ := hEtr β hβ (by
      obtain ⟨g, hgp, hg⟩ := hex_g; exact ⟨g, hgp, hgp, hg⟩)
    refine ⟨hgf, fun s hsD hsr ↦ ?_⟩
    have hAm : apply (apply E_tab β) s ∈ V :=
      TransitiveModel.trans hPT (apply_mem_codomain hgf (ZFSet.mem_sep.mpr ⟨hsD, hsr⟩))
    have hAsub : apply (apply E_tab β) s ⊆ tuples V (cantorRealsIn V) (zfNat k) :=
      ((mem_powersetIn hTx).mp (apply_mem_codomain hgf (ZFSet.mem_sep.mpr ⟨hsD, hsr⟩))).2
    rcases hgr s hsD hsr with ⟨i, hi, j, hj, b, hb, hCs, hiff⟩ |
        ⟨hCs, γ, hγ, hsr', hiff⟩ | ⟨hCs, hiff⟩
    · left
      refine ⟨i, hi, j, hj, b, hb, hCs, ZFSet.ext fun t ↦ ?_⟩
      by_cases ht : t ∈ V
      · exact (hiff t ht).trans (by
          change (t ∈ tuples V (cantorRealsIn V) (zfNat k) ∧ apply (apply t i) j = b) ↔
            t ∈ ZFSet.sep (fun t ↦ apply (apply t i) j = b)
              (tuples V (cantorRealsIn V) (zfNat k))
          exact (ZFSet.mem_sep (p := fun t ↦ apply (apply t i) j = b)).symm)
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hAm h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hTx (ZFSet.mem_sep.mp h1).1)).elim⟩
    · right; left
      rw [hprev_eq γ hγ] at hiff
      refine ⟨hCs, γ, hγ, hsr', ZFSet.ext fun t ↦ ?_⟩
      by_cases ht : t ∈ V
      · exact (hiff t ht).trans CaptureTraces.mem_neg.symm
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hAm h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hTx (CaptureTraces.mem_neg.mp h1).1)).elim⟩
    · right; right
      refine ⟨hCs, fun t ↦ ?_⟩
      by_cases ht : t ∈ V
      · refine (hiff t ht).trans (and_congr_right fun _ ↦
          exists_congr fun m ↦ and_congr_right fun _ ↦
            exists_congr fun γ ↦ and_congr_right fun hγ ↦ ?_)
        rw [hprev_eq γ hγ]
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hAm h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hTx h1.1)).elim⟩
  -- Flatten `E_tab` to `E : D → powersetIn V (tuples V (2^ω) k)`.
  have hdef_E : Definable2 V fun s A ↦
      ∃ β ∈ α, ZFSet.pair s β ∈ r ∧ A = apply (apply E_tab β) s := by
    zfdef [def_app, app_mem]
  obtain ⟨E, hEm, hEf, hEr⟩ := exists_selector_of_definable hDm hPT hdef_E fun s hs ↦ by
    have hβ := apply_mem_codomain hrf hs
    have hsr := pair_apply_mem hrf_fn (hrf_dom.symm ▸ hs)
    exact ⟨apply (apply E_tab (apply r s)) s,
      apply_mem_codomain (hE_spec _ hβ).1 (ZFSet.mem_sep.mpr ⟨hs, hsr⟩),
      apply r s, hβ, hsr, rfl⟩
  have hE_eq : ∀ s ∈ D, apply E s = apply (apply E_tab (apply r s)) s := fun s hs ↦ by
    obtain ⟨β, _, hsr, hA⟩ := hEr s hs
    have hβe : β = apply r s := (apply_eq_of_mem hrf_fn hsr).symm
    exact hβe ▸ hA
  have hdomE : dom E = D := dom_eq_of_isFunc hEf
  have hce : IsCodeEval V (cantorRealsIn V) (zfNat k) C E α r := by
    refine ⟨hα_ord, isFunction_of_isFunc hEf, hrf_fn, hrf_dom.trans hdomE.symm,
      fun s hs ↦ apply_mem_codomain hrf (hdomE ▸ hs), fun s hs ↦ ?_⟩
    have hsD : s ∈ D := hdomE ▸ hs
    have hβ : apply r s ∈ α := apply_mem_codomain hrf hsD
    have hsr : ZFSet.pair s (apply r s) ∈ r := pair_apply_mem hrf_fn (hrf_dom.symm ▸ hsD)
    rw [hE_eq s hsD]
    rcases (hE_spec _ hβ).2 s hsD hsr with ⟨i, hi, j, hj, b, hb, hCs, hEq⟩ |
        ⟨hCs, γ, _, hsr', hEq⟩ | ⟨hCs, hiff⟩
    · exact .inl ⟨i, hi, j, hj, b, hb, hCs, hEq⟩
    · have hs'D : snocSeq s (zfNat 0) ∈ D := (ZFSet.pair_mem_prod.mp (hrf.1 hsr')).1
      have hγe : γ = apply r (snocSeq s (zfNat 0)) := (apply_eq_of_mem hrf_fn hsr').symm
      have hlt : apply r (snocSeq s (zfNat 0)) ∈ apply r s := hγe ▸ ‹γ ∈ apply r s›
      refine .inr (.inl ⟨hCs, hdomE.symm ▸ hs'D, hlt, ?_⟩)
      rw [hE_eq _ hs'D, ← hγe]; exact hEq
    · have hsn_all : ∀ m ∈ ZFSet.omega.{u},
          snocSeq s m ∈ D ∧ apply r (snocSeq s m) ∈ apply r s := by
        intro m hm
        rcases hnode s hsD with ⟨_, _, _, _, _, _, hCs'⟩ | ⟨hCs', _⟩ | ⟨_, hsn⟩
        · exfalso
          have h1 := hdet s _ _ hCs hCs'
          have hm2 : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            h1 ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm2
          exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso
          have := zfNat_injective (hdet s _ _ hCs' hCs); omega
        · obtain ⟨s', hs'D, hs'eq, γ₁, _, γ₂, hγ₂₁, hsr₁, hsr₂⟩ := hsn m hm
          subst hs'eq
          have e1 := apply_eq_of_mem hrf_fn hsr₁
          have e2 := apply_eq_of_mem hrf_fn hsr₂
          exact ⟨hs'D, e1 ▸ e2 ▸ hγ₂₁⟩
      refine .inr (.inr ⟨hCs, fun m hm ↦ ⟨hdomE.symm ▸ (hsn_all m hm).1, (hsn_all m hm).2⟩, ?_⟩)
      ext t; rw [hiff t, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
      rw [hE_eq _ (hsn_all m hm).1]
      exact ⟨fun ⟨γ, _, hsr', ht⟩ ↦ (apply_eq_of_mem hrf_fn hsr') ▸ ht,
        fun ht ↦ ⟨apply r (snocSeq s m), (hsn_all m hm).2,
          pair_apply_mem hrf_fn (hrf_dom.symm ▸ (hsn_all m hm).1), ht⟩⟩
  exact ⟨apply E ∅, apply_mem hEm (empty_mem V),
    hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hdomE.symm ▸ hd0, rfl⟩

/-- `IsWFCode V C (zfNat k)` holds iff `∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B`
(for `C ∈ V`). -/
theorem isWFCode_iff_exists_hasEval {V : Set ZFSet.{u}} [TransitiveModel V] {k : ℕ}
    {C : ZFSet.{u}} (hCm : C ∈ V) :
    IsWFCode V C (zfNat k) ↔ ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B := by
  constructor
  · exact exists_hasEval_of_isWFCode hCm
  · rintro ⟨B, _, hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩
    have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
    refine ⟨fun s _ y₁ _ y₂ _ h1 h2 ↦ hdet s y₁ y₂ h1 h2, fun w hw ↦ ?_, ?_⟩
    · obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hCsub hw)
      obtain ⟨l, hlω, hsf⟩ := mem_finSeqs.mp hs
      have hdom : dom s = l := dom_eq_of_isFunc hsf
      refine ⟨s, (pair_lr_be (TransitiveModel.trans hCm hw)).1,
        y, (pair_lr_be (TransitiveModel.trans hCm hw)).2, rfl,
        hdom ▸ hsf, hdom ▸ hlω, ?_⟩
      rcases ZFSet.mem_union.mp hy with h01 | h2
      · rcases ZFSet.mem_insert_iff.mp h01 with rfl | h1
        · exact .inl rfl
        · exact .inr (.inl (ZFSet.mem_singleton.mp h1))
      · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h2
        exact .inr (.inr ⟨i, hi, j, hj, b, hb, rfl⟩)
    · have hrf : ZFSet.IsFunc (dom E) α r :=
        ⟨fun z hz ↦ by
            obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
            have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
            have hb : b = apply r a := (apply_eq_of_mem hce.rFun hz).symm
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb ▸ hce.rank_mem a ha⟩,
          fun a ha ↦ ⟨apply r a, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ha),
            fun b hb ↦ (apply_eq_of_mem hce.rFun hb).symm⟩⟩
      refine ⟨dom E, dom_mem hEm, α, hαm, r, hrm, hce.ord, hrf, hd0, fun s hs ↦ ?_⟩
      rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hCs, -⟩ |
          ⟨hCs, hsn, hr, -⟩ | ⟨hCs, hsn, -⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hCs⟩
      · exact .inr (.inl ⟨hCs, snocSeq s (zfNat 0), hsn, rfl,
          apply r s, hce.rank_mem s hs, apply r (snocSeq s (zfNat 0)), hr,
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩)
      · exact .inr (.inr ⟨hCs, fun m hm ↦
          ⟨snocSeq s m, (hsn m hm).1, rfl,
            apply r s, hce.rank_mem s hs, apply r (snocSeq s m), (hsn m hm).2,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hsn m hm).1)⟩⟩)

/-- `PosCode V C X k`: `C` is a well-founded deterministic code of arity `k`
whose evaluation on `tuples V X k` is positive in `V`. -/
def PosCode (V : Set ZFSet.{u}) [TransitiveModel V] (C X k : ZFSet.{u}) : Prop :=
  IsWFCode V C k ∧
  ∀ E ∈ V, E ⊆ X → IsCountableIn V E →
    ∃ t ∈ V, ZFSet.IsFunc k X t ∧
      (∀ i ∈ k, ∀ j ∈ k, i ≠ j → ∀ a ∈ V, ZFSet.pair i a ∈ t → ZFSet.pair j a ∉ t) ∧
      (∀ i ∈ k, ∀ a ∈ E, ZFSet.pair i a ∉ t) ∧
      BoolEval V C t

/-- `PosCode V C X k` is uniformly definable with zero extra parameters. -/
theorem posCode_uniform : Uniform.{u} fun V _ ρ ↦ PosCode V (ρ 0) (ρ 1) (ρ 2) := by
  unfold PosCode IsCountableIn
  uform [isWFCode_uniform, boolEval_uniform, CaptureFormula.has_injection]

/-- Equivalence of `PosCode V C X (zfNat k)` with `HasEval` + `Positive`. -/
theorem posCode_iff {V : Set ZFSet.{u}} [TransitiveModel V] {k : ℕ}
    {C X : ZFSet.{u}} (hCm : C ∈ V) (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) :
    PosCode V C X (zfNat k) ↔
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C B ∧
        Positive V X (zfNat k) (B ∩ tuples V X (zfNat k)) := by
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ V := TransitiveModel.trans (M := V) omega_mem hkw
  have hTx : tuples V X (zfNat k) ∈ V := tuples_mem _ hX _ hkv
  constructor
  · rintro ⟨hWF, hpos⟩
    obtain ⟨B, hBm, hCB⟩ := exists_hasEval_of_isWFCode hCm hWF
    refine ⟨B, hBm, hCB, fun E hEm hEX hEc ↦ ?_⟩
    obtain ⟨t, -, htf, hdist, hav, hbe⟩ := hpos E hEm hEX hEc
    have htT : t ∈ tuples V X (zfNat k) := (mem_tuples hX hkw).mpr htf
    have htC : t ∈ tuples V (cantorRealsIn V) (zfNat k) := tuples_sub_cantor hX hXsub _ hkw htT
    have htB : t ∈ B :=
      (evalCodeOn_iff_of_hasEval hCB).mp ((boolEval_iff_evalCodeOn hCB htC).mp hbe)
    refine ⟨t, htT, fun i hi j hj heq ↦ ?_, fun i hi hmem ↦ ?_,
      ZFSet.mem_inter.mpr ⟨htB, htT⟩⟩
    · by_contra hne
      exact hdist i hi j hj hne (apply t i) (apply_mem (TransitiveModel.trans hTx htT)
        (TransitiveModel.trans hkv hi))
        (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
        (heq ▸ pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hj))
    · exact hav i hi (apply t i) hmem
        (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
  · rintro ⟨B, _, hCB, hpos⟩
    refine ⟨(isWFCode_iff_exists_hasEval hCm).mpr ⟨B, ‹_›, hCB⟩, fun E hEm hEX hEc ↦ ?_⟩
    obtain ⟨t, htT, hdist, hav, htI⟩ := hpos E hEm hEX hEc
    have htf : ZFSet.IsFunc (zfNat k) X t := (mem_tuples hX hkw).mp htT
    have htC : t ∈ tuples V (cantorRealsIn V) (zfNat k) := tuples_sub_cantor hX hXsub _ hkw htT
    have htm : t ∈ V := TransitiveModel.trans hTx htT
    have hbe : BoolEval V C t :=
      (boolEval_iff_evalCodeOn hCB htC).mpr
        ((evalCodeOn_iff_of_hasEval hCB).mpr (ZFSet.mem_inter.mp htI).1)
    refine ⟨t, htm, htf, fun i hi j hj hne a _ hia hja ↦ ?_, fun i hi a ha hia ↦ ?_, hbe⟩
    · exact hne (hdist i hi j hj
        ((apply_eq_of_mem (isFunction_of_isFunc htf) hia).trans
          (apply_eq_of_mem (isFunction_of_isFunc htf) hja).symm))
    · exact hav i hi ((apply_eq_of_mem (isFunction_of_isFunc htf) hia).symm ▸ ha)

end TopologyByExample.Forcing.CaptureTheta
