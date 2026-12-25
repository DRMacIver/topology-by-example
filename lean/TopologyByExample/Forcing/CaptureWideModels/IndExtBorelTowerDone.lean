/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelRoDone

/-!
# `roForceSet`, Borel code-name maps, and `towerRO_case2_borel_step`

Completes `TowerRO S'` for a Case 2 Borel-cone (`C_l ↾ B`) successor step
`S' : RemapStageData s c P_tag (insert δ δ)` over `S : RemapStageData s c P_tag δ`:

1. `roForceSet`: turns any `ZFFormula` on `Q`-names into a regular-open subset
   of `Q` via `Layer011.Forces` and `Layer011.definable_forces`.
2. `exists_borel_code_name` and `exists_borel_code_map`: mixes Cantor codes
   across a maximal antichain in `Rₙ := roPoset (S.iters n).poset` (using
   `hasEval_of_codeTree`, `exists_cantor_code_of_borel`, and
   `ccc_aleph1In_eq`) to obtain a single `Rₙ`-nice-name `σ_C` per entry
   `e ∈ entries s.middle.carrier true`.
3. `code_imp_of_sub` and `pos_inter_of_both_eval`: immediate corollaries of
   `nonpos_fiber_false_of_padLeft`.
4. `towerRO_case2_borel_step`: constructs dense, monotone,
   compatibility-reflecting maps `f n : (S'.iters n).poset → roPoset (T_shift.order n)`
   via `roForceSet` and applies `towerRO_of_dense_roMap_tower`.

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

/-! ### 1. Regular-open forcing sets `roForceSet` -/

/-- The regular-open set of conditions in `Q` that never extend to force `¬ φ`. -/
def roForceSet {M : CTM.{u}} (Q : ForcingPoset M.carrier) (φ : ZFFormula)
    (ρ : ℕ → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun r ↦ ∀ q ∈ Q.P, Q.Le q r → ¬ Forces Q φ.not q ρ) Q.P

/-- Membership in `roForceSet`. -/
theorem mem_roForceSet {M : CTM.{u}} {Q : ForcingPoset M.carrier} {φ : ZFFormula}
    {ρ : ℕ → ZFSet.{u}} {r : ZFSet.{u}} :
    r ∈ roForceSet Q φ ρ ↔ r ∈ Q.P ∧ ∀ q ∈ Q.P, Q.Le q r → ¬ Forces Q φ.not q ρ :=
  ZFSet.mem_sep

/-- Helper: fix the tail `k ↦ envOfList l k` of a `DefinablePred` on `ρ`. -/
private theorem definable1_forces_env {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) (φ : ZFFormula) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M) :
    Definable1 M fun r ↦ Forces Q φ r (envOfList l) := by
  obtain ⟨ψ, σf, hσf, hψ⟩ := definable_forces Q φ
  let σ_tot : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then envOfList l (i / 2) else σf (i / 2)
  have hσt : ∀ i, σ_tot i ∈ M := fun i ↦ by
    dsimp only [σ_tot]; split_ifs
    · exact envOfList_forall (empty_mem M) hl (i / 2)
    · exact hσf (i / 2)
  let idx : ℕ → ℕ := fun i ↦
    if i = 0 then 0
    else if i % 2 = 1 then 2 * i + 1
    else 2 * (i - 2) + 1
  refine ⟨ψ.reindex idx, σ_tot, hσt, fun ρ hρ ↦ ?_⟩
  rw [Forcing.realize_reindex]
  let τ : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => ρ 0 | k + 1 => envOfList l k
  have hτm : ∀ i, τ i ∈ M := fun i ↦ by
    cases i with | zero => exact hρ 0 | succ k => exact envOfList_forall (empty_mem M) hl k
  have heq : interleave ρ σ_tot ∘ idx = interleave τ σf := by
    funext i
    change interleave ρ σ_tot (idx i) = interleave τ σf i
    by_cases h0 : i = 0
    · subst h0; simp [idx, interleave, τ]
    · by_cases hm : i % 2 = 1
      · have hne : i % 2 ≠ 0 := by omega
        have hi : idx i = 2 * i + 1 := by simp [idx, h0, hm]
        rw [hi]; simp only [interleave, ite_false,
          show (2 * i + 1) % 2 ≠ 0 by omega,
          show (2 * i + 1) / 2 = i by omega, σ_tot, hne]
      · have h0m : i % 2 = 0 := by omega
        have hge2 : 2 ≤ i := by omega
        have hi : idx i = 2 * (i - 2) + 1 := by simp [idx, h0, hm]
        rw [hi]; simp only [interleave, h0m, ite_true,
          show (2 * (i - 2) + 1) % 2 ≠ 0 by omega, ite_false,
          show (2 * (i - 2) + 1) / 2 = i - 2 by omega, σ_tot,
          show (i - 2) % 2 = 0 by omega, ite_true]
        cases i with
        | zero => omega
        | succ k =>
          cases k with
          | zero => omega
          | succ k' =>
            rw [show (k' + 1 + 1) / 2 = k' / 2 + 1 by omega,
                show (k' + 1 + 1 - 2) / 2 = k' / 2 by omega]
  rw [heq]; exact hψ τ hτm

/-- `roForceSet Q φ (envOfList l) ∈ M.carrier` for any list `l` in `M.carrier`. -/
theorem roForceSet_mem {M : CTM.{u}} (Q : ForcingPoset M.carrier) (φ : ZFFormula)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    roForceSet Q φ (envOfList l) ∈ M.carrier := by
  have hf := definable1_forces_env Q φ.not l hl
  have _ := Q.P_mem; have _ := Q.le_mem
  have hle := CapturePatterns.le_def Q
  exact sep_mem_of_definable (by zfdef [hf, hle]) Q.P_mem

/-- Helper: `Forces Q φ r ρ` puts `r ∈ roForceSet Q φ ρ`. -/
theorem mem_roForceSet_of_forces {M : CTM.{u}} {Q : ForcingPoset M.carrier} {φ : ZFFormula}
    {ρ : ℕ → ZFSet.{u}} {r : ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName Q.P (ρ i))
    (hrP : r ∈ Q.P) (hf : Forces Q φ r ρ) : r ∈ roForceSet Q φ ρ :=
  mem_roForceSet.mpr ⟨hrP, fun q hq hqr hfn ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic M Q hq
    have h1 := (truth_lemma hG φ hρM hρN).mpr ⟨r, hG.upward hqG hrP hqr, hf⟩
    have h2 := (truth_lemma hG φ.not hρM hρN).mpr ⟨q, hqG, hfn⟩
    exact h2 h1⟩

/-- `roForceSet Q φ ρ` belongs to `(roPoset Q).P` whenever some generic satisfies `φ`. -/
theorem roForceSet_mem_ro {M : CTM.{u}} {Q : ForcingPoset M.carrier} {φ : ZFFormula}
    {ρ : ℕ → ZFSet.{u}}
    (hm : roForceSet Q φ ρ ∈ M.carrier)
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName Q.P (ρ i))
    (hex : ∃ G, ∃ hG : IsGeneric Q G, Realize (M.extend Q hG).carrier φ (val G ∘ ρ)) :
    roForceSet Q φ ρ ∈ (roPoset Q).P := by
  obtain ⟨G, hG, hreal⟩ := hex
  obtain ⟨r₀, hr₀G, hr₀f⟩ := (truth_lemma hG φ hρM hρN).mp hreal
  have hr₀_in := mem_roForceSet_of_forces hρM hρN (hG.subset hr₀G) hr₀f
  refine mem_roCarrier.mpr ⟨hm, ZFSet.sep_subset,
    fun he ↦ ZFSet.notMem_empty r₀ (he ▸ hr₀_in),
    fun p hp hden ↦ mem_roForceSet.mpr ⟨hp, fun q hq hqp hfq ↦ ?_⟩⟩
  obtain ⟨u, hu, huc⟩ := hden q hq hqp
  obtain ⟨w, hw, hwq, hwu⟩ := huc
  exact (mem_roForceSet.mp hu).2 w hw hwu (hfq.mono hwq)

/-- In every generic `G` of `Q`, `roForceSet Q φ ρ ∈ roFilter Q G ↔ Realize φ`. -/
theorem roForceSet_mem_roFilter_iff {M : CTM.{u}} {Q : ForcingPoset M.carrier} {φ : ZFFormula}
    {ρ : ℕ → ZFSet.{u}}
    (hm : roForceSet Q φ ρ ∈ M.carrier)
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName Q.P (ρ i))
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    roForceSet Q φ ρ ∈ roFilter Q G ↔ Realize (M.extend Q hG).carrier φ (val G ∘ ρ) := by
  constructor
  · rintro ⟨_, r, hrG, hr_in⟩
    by_contra hnot
    obtain ⟨q, hqG, hfq⟩ := (truth_lemma hG φ.not hρM hρN).mp hnot
    obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
    exact (mem_roForceSet.mp hr_in).2 w (hG.subset hwG) hwr (hfq.mono hwq)
  · intro hreal
    obtain ⟨r, hrG, hrf⟩ := (truth_lemma hG φ hρM hρN).mp hreal
    exact ⟨roForceSet_mem_ro hm hρM hρN ⟨G, hG, hreal⟩, r, hrG,
      mem_roForceSet_of_forces hρM hρN (hG.subset hrG) hrf⟩

/-- Pointwise implication in all generics yields inclusion of `roForceSet`s. -/
theorem roForceSet_subset_of_imp {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    {φ₁ φ₂ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (himp : ∀ G, ∀ hG : IsGeneric Q G,
      Realize (M.extend Q hG).carrier φ₁ (val G ∘ ρ₁) →
      Realize (M.extend Q hG).carrier φ₂ (val G ∘ ρ₂))
    (hρ₁M : ∀ i, ρ₁ i ∈ M.carrier) (hρ₁N : ∀ i, IsName Q.P (ρ₁ i))
    (hρ₂M : ∀ i, ρ₂ i ∈ M.carrier) (hρ₂N : ∀ i, IsName Q.P (ρ₂ i)) :
    roForceSet Q φ₁ ρ₁ ⊆ roForceSet Q φ₂ ρ₂ := fun r hr ↦ by
  obtain ⟨hrP, hrn⟩ := mem_roForceSet.mp hr
  refine mem_roForceSet.mpr ⟨hrP, fun q hq hqr hf₂ ↦ ?_⟩
  obtain ⟨G, hG, hqG⟩ := exists_generic M Q hq
  have hn₂ : ¬ Realize (M.extend Q hG).carrier φ₂ (val G ∘ ρ₂) :=
    (truth_lemma hG φ₂.not hρ₂M hρ₂N).mpr ⟨q, hqG, hf₂⟩
  have hn₁ : ¬ Realize (M.extend Q hG).carrier φ₁ (val G ∘ ρ₁) := fun h₁ ↦ hn₂ (himp G hG h₁)
  obtain ⟨u, huG, hfu⟩ := (truth_lemma hG φ₁.not hρ₁M hρ₁N).mp hn₁
  obtain ⟨w, hwG, hwu, hwq⟩ := hG.directed huG hqG
  exact hrn w (hG.subset hwG) (hwq.trans hqr) (hfu.mono hwu)

/-- Compatibility of `roForceSet`s in `roPoset Q` iff some generic satisfies both. -/
theorem roForceSet_compat_iff {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    {φ₁ φ₂ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (hm₁ : roForceSet Q φ₁ ρ₁ ∈ M.carrier) (hm₂ : roForceSet Q φ₂ ρ₂ ∈ M.carrier)
    (hρ₁M : ∀ i, ρ₁ i ∈ M.carrier) (hρ₁N : ∀ i, IsName Q.P (ρ₁ i))
    (hρ₂M : ∀ i, ρ₂ i ∈ M.carrier) (hρ₂N : ∀ i, IsName Q.P (ρ₂ i)) :
    (roPoset Q).Compat (roForceSet Q φ₁ ρ₁) (roForceSet Q φ₂ ρ₂) ↔
      ∃ G, ∃ hG : IsGeneric Q G,
        Realize (M.extend Q hG).carrier φ₁ (val G ∘ ρ₁) ∧
        Realize (M.extend Q hG).carrier φ₂ (val G ∘ ρ₂) := by
  constructor
  · rintro ⟨W, hW, hW1, hW2⟩
    obtain ⟨w, hwW⟩ := ro_nonempty hW
    obtain ⟨G, hG, hwG⟩ := exists_generic M Q ((mem_roCarrier.mp hW).2.1 hwW)
    have h1 : w ∈ roForceSet Q φ₁ ρ₁ := (roPoset_le.mp hW1).2.2 hwW
    have h2 : w ∈ roForceSet Q φ₂ ρ₂ := (roPoset_le.mp hW2).2.2 hwW
    exact ⟨G, hG,
      (roForceSet_mem_roFilter_iff hm₁ hρ₁M hρ₁N hG).mp
        ⟨(roPoset_le.mp hW1).2.1, w, hwG, h1⟩,
      (roForceSet_mem_roFilter_iff hm₂ hρ₂M hρ₂N hG).mp
        ⟨(roPoset_le.mp hW2).2.1, w, hwG, h2⟩⟩
  · rintro ⟨G, hG, h1, h2⟩
    have h1m := roForceSet_mem_ro hm₁ hρ₁M hρ₁N ⟨G, hG, h1⟩
    have h2m := roForceSet_mem_ro hm₂ hρ₂M hρ₂N ⟨G, hG, h2⟩
    obtain ⟨r₁, hr₁G, hf₁⟩ := (truth_lemma hG φ₁ hρ₁M hρ₁N).mp h1
    obtain ⟨r₂, hr₂G, hf₂⟩ := (truth_lemma hG φ₂ hρ₂M hρ₂N).mp h2
    obtain ⟨w, hwG, hw1, hw2⟩ := hG.directed hr₁G hr₂G
    have hwP := hG.subset hwG
    have hle_of : ∀ {φ ρ} (_ : roForceSet Q φ ρ ∈ M.carrier)
        (hP : roForceSet Q φ ρ ∈ (roPoset Q).P)
        (hρM' : ∀ i, ρ i ∈ M.carrier) (hρN' : ∀ i, IsName Q.P (ρ i))
        {r} (hrP : r ∈ Q.P) (hwr : Q.Le w r) (hfr : Forces Q φ r ρ),
        (roPoset Q).Le (roElem Q w) (roForceSet Q φ ρ) :=
      fun {φ ρ} _ hP hρM' hρN' {r} hrP hwr hfr ↦
        roPoset_le.mpr ⟨roElem_mem_ro Q hwP, hP, fun u hu ↦
          mem_roForceSet.mpr ⟨(mem_roElem.mp hu).1, fun q hq hqu hfq ↦ by
            obtain ⟨v, hv, hvq, hvw⟩ := (mem_roElem.mp hu).2 q hq hqu
            have hvP := (mem_roForceSet_of_forces hρM' hρN' hrP hfr)
            exact (mem_roForceSet.mp hvP).2 v hv (hvw.trans hwr) (hfq.mono hvq)⟩⟩
    exact ⟨roElem Q w, roElem_mem_ro Q hwP,
      hle_of hm₁ h1m hρ₁M hρ₁N (hG.subset hr₁G) hw1 hf₁,
      hle_of hm₂ h2m hρ₂M hρ₂N (hG.subset hr₂G) hw2 hf₂⟩

/-! ### 2. `uniform_isCodeTree_eq`, `exists_borel_code_name`, and `exists_borel_code_map` -/

private theorem uniform_isSnocSeq_td (t' t m : ℕ) :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ t' = snocSeq (ρ t) (ρ m) := by
  have hpd_dom : Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ dom (ρ (t + 2)) :=
    (Forcing.PureDelta0.bex (t + 2) (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
      (Forcing.PureDelta0.isPair 3 0 2)))).of_iff fun ρ ↦ by
      constructor
      · rintro ⟨p, hpt, _, _, y, _, hp⟩; exact mem_dom.mpr ⟨y, hp ▸ hpt⟩
      · intro h
        obtain ⟨y, hy⟩ := mem_dom.mp h
        refine ⟨ZFSet.pair (ρ 0) y, hy, {ρ 0, y}, ?_, y, ?_, rfl⟩
        · unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
  have hdom : TreePoset.Uniform fun _ _ ρ ↦ ρ 0 = dom (ρ (t + 1)) :=
    TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball 0 hpd_dom).and
        (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 1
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
          dsimp only [envCons_zero, envCons_succ]
          exact he ▸ mem_dom.mpr ⟨y, (hp : p = ZFSet.pair a y) ▸ hpt⟩)
  have hbody : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = dom (ρ (t + 1)) ∧ ρ (t' + 1) = insert (ZFSet.pair (ρ 0) (ρ (m + 1))) (ρ (t + 1)) :=
    hdom.and (TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball (t' + 1)
          ((Forcing.PureDelta0.mem 0 (t + 2)).or (Forcing.PureDelta0.isPair 1 (m + 2) 0))).and
        ((Forcing.PureDelta0.bex (t' + 1) (Forcing.PureDelta0.isPair 1 (m + 2) 0)).and
          (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.mem 0 (t' + 2))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, ⟨_, hq, hqp⟩, h2⟩
          change _ = ZFSet.pair (ρ 0) (ρ (m + 1)) at hqp
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (h1 z hz).elim
              (fun h ↦ ZFSet.mem_insert_of_mem _ h)
              (fun hp ↦ by
                change z = ZFSet.pair (ρ 0) (ρ (m + 1)) at hp
                rw [hp]; exact ZFSet.mem_insert _ _),
            fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
              (fun he ↦ by rw [he, ← hqp]; exact hq) (h2 z)⟩
        · rintro he
          refine ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp (he ▸ hz)).symm,
            ⟨_, he ▸ ZFSet.mem_insert _ _, rfl⟩, fun z hz ↦ ?_⟩
          change z ∈ ρ (t + 1) at hz
          change z ∈ ρ (t' + 1)
          rw [he]; exact ZFSet.mem_insert_of_mem _ hz))
  exact hbody.ex.of_iff fun _ _ ρ hρ ↦
    ⟨fun ⟨x, _, hd, he⟩ ↦ by
        change x = dom (ρ t) at hd
        change ρ t' = insert (ZFSet.pair x (ρ m)) (ρ t) at he
        rw [he, hd]; rfl,
     fun he ↦ ⟨dom (ρ t), dom_mem (hρ t), rfl, by
        change ρ t' = insert (ZFSet.pair (dom (ρ t)) (ρ m)) (ρ t)
        exact he⟩⟩

private theorem uniform_isCodeTree_eq :
    TreePoset.Uniform.{u} fun W _ ρ ↦
      -- 0=C, 1=l, 2=κ, 3=CB, 4=FS, 5=ω, 6=n0, 7=n1, 8=n2, 9=T_X, 10=A
      (∃ D ∈ W, ∃ α ∈ W, ∃ r ∈ W,
        ρ 0 ⊆ ρ 3 ∧ IsDetCode (ρ 0) ∧ α.IsOrdinal ∧ α ∈ ρ 2 ∧
        ZFSet.IsFunc D α r ∧ ρ 6 ∈ D ∧ D ⊆ ρ 4 ∧
        ∀ s ∈ D,
          (∃ i ∈ ρ 1, ∃ j ∈ ρ 5, ∃ b ∈ ρ 5,
            ZFSet.pair s (ZFSet.pair (ρ 8) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
          (ZFSet.pair s (ρ 6) ∈ ρ 0 ∧ snocSeq s (ρ 6) ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s (ρ 6)) γ' ∈ r) ∨
          (ZFSet.pair s (ρ 7) ∈ ρ 0 ∧ ∀ k ∈ ρ 5, snocSeq s k ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s k) γ' ∈ r)) ∧
      ∀ u ∈ ρ 9,
        IsPointwiseEvalRel W (ρ 0) (ρ 1) u (ρ 7) ↔ u ∈ ρ 10 := by
  have hu_tree_body : TreePoset.Uniform.{u} fun _ _ ρ ↦
      -- 0=r, 1=α, 2=D, 3=C, 4=l, 5=κ, 6=CB, 7=FS, 8=ω, 9=n0, 10=n1, 11=n2
      ρ 3 ⊆ ρ 6 ∧ IsDetCode (ρ 3) ∧ (ρ 1).IsOrdinal ∧ ρ 1 ∈ ρ 5 ∧
      ZFSet.IsFunc (ρ 2) (ρ 1) (ρ 0) ∧ ρ 9 ∈ ρ 2 ∧ ρ 2 ⊆ ρ 7 ∧
      ∀ s ∈ ρ 2,
        (∃ i ∈ ρ 4, ∃ j ∈ ρ 8, ∃ b ∈ ρ 8,
          ZFSet.pair s (ZFSet.pair (ρ 11) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 3) ∨
        (ZFSet.pair s (ρ 9) ∈ ρ 3 ∧
          ∃ s' ∈ ρ 2, s' = snocSeq s (ρ 9) ∧
          ∃ γ ∈ ρ 1, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 0 ∧ ZFSet.pair s' γ' ∈ ρ 0) ∨
        (ZFSet.pair s (ρ 10) ∈ ρ 3 ∧
          ∀ k ∈ ρ 8, ∃ s' ∈ ρ 2, s' = snocSeq s k ∧
          ∃ γ ∈ ρ 1, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 0 ∧ ZFSet.pair s' γ' ∈ ρ 0) := by
    have hu_sub : ∀ a b, TreePoset.Uniform fun _ _ ρ ↦ ρ a ⊆ ρ b := fun a b ↦
      TreePoset.Uniform.bounded (Forcing.PureDelta0.ball a (Forcing.PureDelta0.mem 0 (b + 1)))
    have hu_det : TreePoset.Uniform fun _ _ ρ ↦ IsDetCode (ρ 3) :=
      (TreePoset.Uniform.bounded
        (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 4
          (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 1
            (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 2
              (Forcing.PureDelta0.ball 2
                (Forcing.PureDelta0.imp
                  ((Forcing.PureDelta0.isPair 2 1 6).and (Forcing.PureDelta0.isPair 2 0 5))
                  (Forcing.PureDelta0.eq 1 0)))))))))).of_iff fun _ _ ρ _ ↦ by
        constructor
        · intro h s v₁ v₂ h1 h2
          have hp1 : {s, v₁} ∈ ZFSet.pair s v₁ := by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hp2 : {s, v₂} ∈ ZFSet.pair s v₂ := by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          exact h _ h1 _ h2 _ hp1 _ hp2 s (ZFSet.mem_insert _ _) v₁
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            v₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) ⟨rfl, rfl⟩
        · rintro h p₁ hp₁ p₂ hp₂ _ _ _ _ s _ v₁ _ v₂ _ ⟨he1, he2⟩
          change p₁ = ZFSet.pair s v₁ at he1
          change p₂ = ZFSet.pair s v₂ at he2
          exact h s v₁ v₂ (he1 ▸ hp₁) (he2 ▸ hp₂)
    have hu_isFunc : TreePoset.Uniform fun _ _ ρ ↦ ZFSet.IsFunc (ρ 2) (ρ 1) (ρ 0) := by
      have h1 : TreePoset.Uniform fun _ _ ρ ↦
          ∀ p ∈ ρ 0, ∃ a ∈ ρ 2, ∃ b ∈ ρ 1, p = ZFSet.pair a b :=
        TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.bex 3 (Forcing.PureDelta0.bex 3
            (Forcing.PureDelta0.isPair 1 0 2))))
      have h2 : TreePoset.Uniform fun _ _ ρ ↦
          ∀ a ∈ ρ 2, ∃ b ∈ ρ 1, ZFSet.pair a b ∈ ρ 0 ∧
            ∀ b' ∈ ρ 1, ZFSet.pair a b' ∈ ρ 0 → b' = b :=
        TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 2
          (Forcing.PureDelta0.bex 2
            ((pd0_pair_mem_bt 1 0 2).and
              (Forcing.PureDelta0.ball 3
                (Forcing.PureDelta0.imp (pd0_pair_mem_bt 2 0 3)
                  (Forcing.PureDelta0.eq 0 1))))))
      exact (h1.and h2).of_iff fun _ _ ρ _ ↦ by
        constructor
        · rintro ⟨hsub, htot⟩
          refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
          · obtain ⟨a, ha, b, hb, he⟩ := hsub p hp
            change p = ZFSet.pair a b at he; rw [he]; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
          · obtain ⟨b, hb, hpair, hu⟩ := htot a ha
            exact ⟨b, hpair, fun b' hpair' ↦ by
              obtain ⟨a', _, b'', hb'', he⟩ := hsub _ hpair'
              change ZFSet.pair a b' = ZFSet.pair a' b'' at he
              exact hu b' ((ZFSet.pair_inj.mp he).2 ▸ hb'') hpair'⟩
        · intro hf
          refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
          · obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hf.1 hp)
            exact ⟨a, ha, b, hb, he⟩
          · obtain ⟨b, hpair, hu⟩ := hf.2 a ha
            exact ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hpair)).2, hpair, fun b' _ hp' ↦ hu b' hp'⟩
    have hu_cyl_pair : TreePoset.Uniform fun _ _ ρ ↦
        -- 0=b, 1=j, 2=i, 3=s, 4=r, 5=α, 6=D, 7=C, ..., 15=n2
        ZFSet.pair (ρ 3) (ZFSet.pair (ρ 15) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)))) ∈ ρ 7 :=
      (TreePoset.Uniform.bounded (Forcing.PureDelta0.bex 7
        (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
          (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
            ((Forcing.PureDelta0.isPair 10 4 6).and
             ((Forcing.PureDelta0.isPair 22 2 4).and
              ((Forcing.PureDelta0.isPair 9 0 2).and
               (Forcing.PureDelta0.isPair 8 7 0)))))))))))).of_iff fun _ _ ρ _ ↦ by
        constructor
        · rintro ⟨_, hp, _, _, p1, _, _, _, p2, _, _, _, p3, _, h0, h1, h2, h3⟩
          dsimp only [envCons_zero, envCons_succ] at h0 h1 h2 h3 hp
          rw [h1, h2, h3] at h0; exact h0 ▸ hp
        · intro hp
          let p3 := ZFSet.pair (ρ 1) (ρ 0)
          let p2 := ZFSet.pair (ρ 2) p3
          let p1 := ZFSet.pair (ρ 15) p2
          let p0 := ZFSet.pair (ρ 3) p1
          have hm1 : {ρ 3, p1} ∈ p0 := by
            unfold p0 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hmp1 : p1 ∈ {ρ 3, p1} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hm2 : {ρ 15, p2} ∈ p1 := by
            unfold p1 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hmp2 : p2 ∈ {ρ 15, p2} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hm3 : {ρ 2, p3} ∈ p2 := by
            unfold p2 ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hmp3 : p3 ∈ {ρ 2, p3} := ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          exact ⟨p0, hp, {ρ 3, p1}, hm1, p1, hmp1, {ρ 15, p2}, hm2, p2, hmp2,
            {ρ 2, p3}, hm3, p3, hmp3, rfl, rfl, rfl, rfl⟩
    have hu_node : TreePoset.Uniform fun _ _ ρ ↦
        ∀ s ∈ ρ 2,
          (∃ i ∈ ρ 4, ∃ j ∈ ρ 8, ∃ b ∈ ρ 8,
            ZFSet.pair s (ZFSet.pair (ρ 11) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 3) ∨
          (ZFSet.pair s (ρ 9) ∈ ρ 3 ∧
            ∃ s' ∈ ρ 2, s' = snocSeq s (ρ 9) ∧
            ∃ γ ∈ ρ 1, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 0 ∧ ZFSet.pair s' γ' ∈ ρ 0) ∨
          (ZFSet.pair s (ρ 10) ∈ ρ 3 ∧
            ∀ k ∈ ρ 8, ∃ s' ∈ ρ 2, s' = snocSeq s k ∧
            ∃ γ ∈ ρ 1, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 0 ∧ ZFSet.pair s' γ' ∈ ρ 0) := by
      have hb0 := u_bex_bt 5 (u_bex_bt 10 (u_bex_bt 11 hu_cyl_pair))
      have hb1 : TreePoset.Uniform fun _ _ ρ ↦
          ZFSet.pair (ρ 0) (ρ 10) ∈ ρ 4 ∧
          ∃ s' ∈ ρ 3, s' = snocSeq (ρ 0) (ρ 10) ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair s' γ' ∈ ρ 1 :=
        (TreePoset.Uniform.bounded (pd0_pair_mem_bt 0 10 4)).and
          (u_bex_bt 3 ((uniform_isSnocSeq_td 0 1 11).and
            (u_bex_bt 3 (u_bex_bt 0 (TreePoset.Uniform.bounded
              ((pd0_pair_mem_bt 3 1 4).and (pd0_pair_mem_bt 2 0 4)))))))
      have hb2 : TreePoset.Uniform fun _ _ ρ ↦
          ZFSet.pair (ρ 0) (ρ 11) ∈ ρ 4 ∧
          ∀ k ∈ ρ 9, ∃ s' ∈ ρ 3, s' = snocSeq (ρ 0) k ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair s' γ' ∈ ρ 1 :=
        (TreePoset.Uniform.bounded (pd0_pair_mem_bt 0 11 4)).and
          (u_ball_bt 9 (u_bex_bt 4 ((uniform_isSnocSeq_td 0 2 1).and
            (u_bex_bt 4 (u_bex_bt 0 (TreePoset.Uniform.bounded
              ((pd0_pair_mem_bt 4 1 5).and (pd0_pair_mem_bt 2 0 5))))))))
      exact u_ball_bt 2 (hb0.or (hb1.or hb2))
    exact (hu_sub 3 6).and (hu_det.and ((TreePoset.Uniform.bounded (.isOrdinal 1)).and
      ((TreePoset.Uniform.bounded (.mem 1 5)).and (hu_isFunc.and
        ((TreePoset.Uniform.bounded (.mem 9 2)).and ((hu_sub 2 7).and hu_node))))))
  have hu_tree : TreePoset.Uniform.{u} fun W _ ρ ↦
      ∃ D ∈ W, ∃ α ∈ W, ∃ r ∈ W,
        ρ 0 ⊆ ρ 3 ∧ IsDetCode (ρ 0) ∧ α.IsOrdinal ∧ α ∈ ρ 2 ∧
        ZFSet.IsFunc D α r ∧ ρ 6 ∈ D ∧ D ⊆ ρ 4 ∧
        ∀ s ∈ D,
          (∃ i ∈ ρ 1, ∃ j ∈ ρ 5, ∃ b ∈ ρ 5,
            ZFSet.pair s (ZFSet.pair (ρ 8) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
          (ZFSet.pair s (ρ 6) ∈ ρ 0 ∧ snocSeq s (ρ 6) ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s (ρ 6)) γ' ∈ r) ∨
          (ZFSet.pair s (ρ 7) ∈ ρ 0 ∧ ∀ k ∈ ρ 5, snocSeq s k ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s k) γ' ∈ r) :=
    hu_tree_body.ex.ex.ex.of_iff fun W _ ρ _ ↦ by
      constructor
      · rintro ⟨D, hD, α, hα, r, hr, h1, h2, h3, h4, h5, h6, h7, h8⟩
        exact ⟨D, hD, α, hα, r, hr, h1, h2, h3, h4, h5, h6, h7, fun s hs ↦ by
          rcases h8 s hs with h | ⟨ha, s', hs', he, hg⟩ | ⟨ha, hall⟩
          · exact .inl h
          · exact .inr (.inl ⟨ha, he ▸ hs', he ▸ hg⟩)
          · exact .inr (.inr ⟨ha, fun k hk ↦
              let ⟨s', hs', he, hg⟩ := hall k hk; ⟨he ▸ hs', he ▸ hg⟩⟩)⟩
      · rintro ⟨D, hD, α, hα, r, hr, h1, h2, h3, h4, h5, h6, h7, h8⟩
        exact ⟨D, hD, α, hα, r, hr, h1, h2, h3, h4, h5, h6, h7, fun s hs ↦ by
          rcases h8 s hs with h | ⟨ha, hs', hg⟩ | ⟨ha, hall⟩
          · exact .inl h
          · exact .inr (.inl ⟨ha, snocSeq s (ρ 6), hs', rfl, hg⟩)
          · exact .inr (.inr ⟨ha, fun k hk ↦
              ⟨snocSeq s k, (hall k hk).1, rfl, (hall k hk).2⟩⟩)⟩
  have hu_pe : TreePoset.Uniform.{u} fun W _ ρ ↦
      IsPointwiseEvalRel W (ρ 1) (ρ 2) (ρ 0) (ρ 8) := by
    obtain ⟨φ, hφ⟩ := uniform_isPointwiseEvalRel.{u}
    let idx : ℕ → ℕ := fun i ↦
      match i with | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 8 | _ => 1
    refine ⟨φ.reindex idx, fun W _ ρ hρ ↦ ?_⟩
    rw [Forcing.realize_reindex]
    exact hφ W (ρ ∘ idx) fun i ↦ hρ (idx i)
  have hu_mem : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 11 :=
    TreePoset.Uniform.bounded (Forcing.PureDelta0.mem 0 11)
  have hu_iff : TreePoset.Uniform.{u} fun W _ ρ ↦
      ∀ u ∈ ρ 9, IsPointwiseEvalRel W (ρ 0) (ρ 1) u (ρ 7) ↔ u ∈ ρ 10 :=
    u_ball_bt 9 (Ψ := fun W _ ρ ↦
        IsPointwiseEvalRel W (ρ 1) (ρ 2) (ρ 0) (ρ 8) ↔ ρ 0 ∈ ρ 11)
      (((hu_pe.and hu_mem).or (hu_pe.not.and hu_mem.not)).of_iff fun _ _ _ _ ↦ by tauto)
  exact hu_tree.and hu_iff

/-- Check that `tuples W c.X (zfNat l) = tuples M.carrier c.X (zfNat l)` for any
transitive extension `W ⊇ M.carrier`. -/
private theorem tuples_ground_eq {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (hMW : M ⊆ W) {X : ZFSet.{u}} (hX : X ∈ M) (l : ℕ) :
    tuples W X (zfNat l) = tuples M X (zfNat l) :=
  (tuples_eq (hMW hX) (zfNat_mem_omega l)).trans (tuples_eq hX (zfNat_mem_omega l)).symm

set_option linter.longDeclaration false in
/-- Given `R` ccc on `M.carrier`, `l > 0`, and a family `τ_map` of `R`-names for
sets in `borel W c.X (zfNat l)`, build a single `M.carrier`-function `C_map`
assigning to each `e ∈ E` a nice `R`-name for a Cantor code evaluating to
`val G (apply τ_map e)` on `c.X^l` in every `R`-generic `G`. -/
theorem exists_borel_code_map {M : CTM.{u}} {R : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier R) {X E τ_map : ZFSet.{u}} {l : ℕ} (hl : 0 < l)
    (hXm : X ∈ M.carrier) (hXsub : X ⊆ cantorRealsIn M.carrier)
    (hEm : E ∈ M.carrier) (hτm : τ_map ∈ M.carrier)
    (hτ_name : ∀ e ∈ E, IsName R.P (apply τ_map e))
    (hτ_borel : ∀ e ∈ E, ∀ G, ∀ hG : IsGeneric R G,
      val G (apply τ_map e) ∈ borel (M.extend R hG).carrier X (zfNat l)) :
    let CB := codeBase.{u} (zfNat l)
    let nicePool := powersetIn M.carrier (ZFSet.prod (dom (check R.one CB)) R.P)
    ∃ C_map ∈ M.carrier, ZFSet.IsFunc E nicePool C_map ∧
      ∀ e ∈ E, ∀ G, ∀ hG : IsGeneric R G,
        let W := (M.extend R hG).carrier
        val G (apply C_map e) ⊆ CB ∧
        ∃ B ∈ W, HasEval W (cantorRealsIn W) (zfNat l) (val G (apply C_map e)) B ∧
          B ∩ tuples W X (zfNat l) = val G (apply τ_map e) := by
  intro CB nicePool
  have hCBm : CB ∈ M.carrier := codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  have hdomM : dom (check R.one CB) ∈ M.carrier := dom_mem (check_mem R.one_mem hCBm)
  have hprodM : ZFSet.prod (dom (check R.one CB)) R.P ∈ M.carrier := prod_mem hdomM R.P_mem
  have hniceM : nicePool ∈ M.carrier := powersetIn_mem hprodM
  have hFS_m : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hTX_m : tuples M.carrier X (zfNat l) ∈ M.carrier :=
    tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  let φ := uniform_isCodeTree_eq.{u}.choose
  have hφ := uniform_isCodeTree_eq.{u}.choose_spec
  let mkEnv : ZFSet.{u} → ZFSet.{u} → ℕ → ZFSet.{u} := fun σ τ ↦
    envOfList [σ, check R.one (zfNat l), check R.one (aleph1In M.carrier),
      check R.one CB, check R.one (finSeqs ZFSet.omega.{u}), check R.one ZFSet.omega.{u},
      check R.one (zfNat 0), check R.one (zfNat 1), check R.one (zfNat 2),
      check R.one (tuples M.carrier X (zfNat l)), τ]
  have hmkM : ∀ σ ∈ M.carrier, ∀ τ ∈ M.carrier, ∀ i, mkEnv σ τ i ∈ M.carrier :=
    fun σ hσ τ hτ ↦ envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hσ
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      · exact check_mem R.one_mem aleph1In_mem
      · exact check_mem R.one_mem hCBm
      · exact check_mem R.one_mem hFS_m
      · exact check_mem R.one_mem omega_mem
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      · exact check_mem R.one_mem hTX_m
      · exact hτ
  have hmkN : ∀ σ τ, IsName R.P σ → IsName R.P τ → ∀ i, IsName R.P (mkEnv σ τ i) :=
    fun σ τ hσ hτ ↦ envOfList_forall (isName_empty R.P) fun w hw ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hσ
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact isName_check R.one_mem_P _
      · exact hτ
  have hreal_iff : ∀ σ ∈ M.carrier, ∀ τ ∈ M.carrier, IsName R.P σ → IsName R.P τ →
      ∀ G, ∀ hG : IsGeneric R G,
        Realize (M.extend R hG).carrier φ (val G ∘ mkEnv σ τ) ↔
          let W := (M.extend R hG).carrier
          (∃ D ∈ W, ∃ α ∈ W, ∃ r ∈ W,
            IsCodeTree (aleph1In M.carrier) (zfNat l) (val G σ) D α r) ∧
          ∀ u ∈ tuples W X (zfNat l),
            IsPointwiseEvalRel W (val G σ) (zfNat l) u (zfNat 1) ↔ u ∈ val G τ := by
    intro σ hσ τ hτ hσn hτn G hG
    let _ : TransitiveModel (genericExtension M.carrier R.P G) := (M.extend R hG).model
    have hMW := subset_genericExtension R hG.one_mem
    have hspec := hφ (M.extend R hG).carrier (val G ∘ mkEnv σ τ)
      fun i ↦ (Name.mk (hmkM σ hσ τ hτ i) (hmkN σ τ hσn hτn i)).value hG
    have hck : ∀ x, val G (check R.one x) = x := fun x ↦ val_check hG.one_mem x
    have hT_eq := tuples_ground_eq hMW hXm l
    refine hspec.trans ?_
    change ((∃ D ∈ _, ∃ α ∈ _, ∃ r ∈ _,
        val G σ ⊆ val G (check R.one CB) ∧ IsDetCode (val G σ) ∧ α.IsOrdinal ∧
        α ∈ val G (check R.one (aleph1In M.carrier)) ∧ ZFSet.IsFunc D α r ∧
        val G (check R.one (zfNat 0)) ∈ D ∧ D ⊆ val G (check R.one (finSeqs ZFSet.omega.{u})) ∧
        ∀ s ∈ D,
          (∃ i ∈ val G (check R.one (zfNat l)), ∃ j ∈ val G (check R.one ZFSet.omega.{u}),
            ∃ b ∈ val G (check R.one ZFSet.omega.{u}),
            ZFSet.pair s (ZFSet.pair (val G (check R.one (zfNat 2)))
              (ZFSet.pair i (ZFSet.pair j b))) ∈ val G σ) ∨
          (ZFSet.pair s (val G (check R.one (zfNat 0))) ∈ val G σ ∧
            snocSeq s (val G (check R.one (zfNat 0))) ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧
              ZFSet.pair (snocSeq s (val G (check R.one (zfNat 0)))) γ' ∈ r) ∨
          (ZFSet.pair s (val G (check R.one (zfNat 1))) ∈ val G σ ∧
            ∀ k ∈ val G (check R.one ZFSet.omega.{u}), snocSeq s k ∈ D ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r ∧ ZFSet.pair (snocSeq s k) γ' ∈ r)) ∧
      ∀ u ∈ val G (check R.one (tuples M.carrier X (zfNat l))),
        IsPointwiseEvalRel (M.extend R hG).carrier (val G σ) (val G (check R.one (zfNat l)))
          u (val G (check R.one (zfNat 1))) ↔ u ∈ val G τ) ↔ _
    simp only [hck]
    exact and_congr_right fun _ ↦ by
      rw [← hT_eq]
      exact forall₂_congr fun u _ ↦ Iff.rfl
  have hdef_forces_code : Definable3 M.carrier fun q τ σ ↦ Forces R φ q (mkEnv σ τ) := by
    obtain ⟨ψ, σf, hσf, hψ⟩ := definable_forces R φ
    let cList : List ZFSet.{u} :=
      [check R.one (zfNat l), check R.one (aleph1In M.carrier),
       check R.one CB, check R.one (finSeqs ZFSet.omega.{u}), check R.one ZFSet.omega.{u},
       check R.one (zfNat 0), check R.one (zfNat 1), check R.one (zfNat 2),
       check R.one (tuples M.carrier X (zfNat l))]
    have hcM : ∀ w ∈ cList, w ∈ M.carrier := fun w hw ↦ by
      simp only [cList, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      · exact check_mem R.one_mem aleph1In_mem
      · exact check_mem R.one_mem hCBm
      · exact check_mem R.one_mem hFS_m
      · exact check_mem R.one_mem omega_mem
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      · exact check_mem R.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      · exact check_mem R.one_mem hTX_m
    let σc : ℕ → ZFSet.{u} := fun i ↦
      if i % 2 = 0 then envOfList cList (i / 2) else σf (i / 2)
    have hσc : ∀ i, σc i ∈ M.carrier := fun i ↦ by
      dsimp only [σc]; split_ifs
      · exact envOfList_forall (empty_mem M.carrier) hcM (i / 2)
      · exact hσf (i / 2)
    let idx : ℕ → ℕ := fun i ↦
      if i = 0 then 0
      else if i % 2 = 1 then 2 * i + 1
      else if i = 2 then 4
      else if i = 22 then 2
      else if i ≤ 20 then 2 * (i - 4) + 1
      else 37
    refine ⟨ψ.reindex idx, σc, hσc, fun ρ hρ ↦ ?_⟩
    rw [Forcing.realize_reindex]
    let τ : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => ρ 0 | k + 1 => mkEnv (ρ 2) (ρ 1) k
    have hτm : ∀ i, τ i ∈ M.carrier := fun i ↦ by
      cases i with | zero => exact hρ 0 | succ k => exact hmkM (ρ 2) (hρ 2) (ρ 1) (hρ 1) k
    have heq : interleave ρ σc ∘ idx = interleave τ σf := by
      funext i
      change interleave ρ σc (idx i) = interleave τ σf i
      by_cases h0 : i = 0
      · subst h0; simp [idx, interleave, τ]
      · by_cases hm : i % 2 = 1
        · have hne : i % 2 ≠ 0 := by omega
          have hi : idx i = 2 * i + 1 := by simp [idx, h0, hm]
          rw [hi]; simp only [interleave, ite_false,
            show (2 * i + 1) % 2 ≠ 0 by omega,
            show (2 * i + 1) / 2 = i by omega, σc, hne]
        · by_cases h2 : i = 2
          · subst h2; simp [idx, interleave, τ, mkEnv]
          · by_cases h22 : i = 22
            · subst h22; simp [idx, interleave, τ, mkEnv]
            · by_cases h20 : i ≤ 20
              · have hi : idx i = 2 * (i - 4) + 1 := by simp [idx, h0, hm, h2, h22, h20]
                have hm0 : i % 2 = 0 := by omega
                rw [hi]; simp only [interleave, hm0, ite_true,
                  show (2 * (i - 4) + 1) % 2 ≠ 0 by omega, ite_false,
                  show (2 * (i - 4) + 1) / 2 = i - 4 by omega, σc,
                  show (i - 4) % 2 = 0 by omega, ite_true]
                have hcases : i = 4 ∨ i = 6 ∨ i = 8 ∨ i = 10 ∨ i = 12 ∨ i = 14 ∨
                    i = 16 ∨ i = 18 ∨ i = 20 := by omega
                rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
                  simp [τ, mkEnv, cList, envOfList]
              · have hi : idx i = 37 := by simp [idx, h0, hm, h2, h22, h20]
                have hm0 : i % 2 = 0 := by omega
                have hge : 11 ≤ i / 2 - 1 := by omega
                rw [hi]; simp only [interleave, hm0, ite_true,
                  show (37 : ℕ) % 2 ≠ 0 by omega, ite_false,
                  show (37 : ℕ) / 2 = 18 by omega, σc,
                  show (18 : ℕ) % 2 = 0 by omega, ite_true,
                  show (18 : ℕ) / 2 = 9 by omega]
                have heof_ge : ∀ (xs : List ZFSet.{u}) (j : ℕ), xs.length ≤ j →
                    envOfList xs j = ∅ := by
                  intro xs; induction xs with
                  | nil => intro _ _; rfl
                  | cons _ _ ih => intro j hj; cases j with
                    | zero => simp at hj
                    | succ j => exact ih j (by simpa using hj)
                rw [heof_ge cList 9 (by simp [cList])]
                cases i with
                | zero => omega
                | succ k =>
                  rw [show (k + 1) / 2 = (k - 1) / 2 + 1 by omega]
                  change ∅ = mkEnv (ρ 2) (ρ 1) ((k - 1) / 2)
                  exact (heof_ge _ _ (by simp; omega)).symm
    rw [heq]; exact hψ τ hτm
  have hdef_sel : Definable2 M.carrier fun e σ ↦
      ∀ q ∈ R.P, ∃ q' ∈ R.P, R.Le q' q ∧ Forces R φ q' (mkEnv σ (apply τ_map e)) := by
    have _ := R.P_mem; have _ := R.le_mem; have _ := hτm
    have hle := CapturePatterns.le_def R
    have hfc := hdef_forces_code
    zfdef [hle, hfc, def_app, app_mem]
  have hname_nice : ∀ σ ∈ nicePool, IsName R.P σ := fun σ hσ ↦ isName_iff.mpr fun z hz ↦ by
    obtain ⟨c', hc', q, hq, rfl⟩ := ZFSet.mem_prod.mp (((mem_powersetIn hprodM).mp hσ).2 hz)
    obtain ⟨x, hx⟩ := mem_dom.mp hc'
    obtain ⟨y, _, he⟩ := mem_check.mp hx
    exact ⟨_, _, rfl, hq, (ZFSet.pair_inj.mp he).1 ▸ isName_check R.one_mem_P y⟩
  have hval_nice_sub : ∀ σ ∈ nicePool, ∀ G, ∀ _hG : IsGeneric R G, val G σ ⊆ CB :=
    fun σ hσ G hG w hw ↦ by
      obtain ⟨c', q, hcq, _, rfl⟩ := Forcing.mem_val.mp hw
      obtain ⟨c0, hc0, _, _, heq⟩ := ZFSet.mem_prod.mp (((mem_powersetIn hprodM).mp hσ).2 hcq)
      have hc' : c' ∈ dom (check R.one CB) := (ZFSet.pair_inj.mp heq).1 ▸ hc0
      obtain ⟨x, hx⟩ := mem_dom.mp hc'
      obtain ⟨y, hyCB, he⟩ := mem_check.mp hx
      have hcw : c' = check R.one y := (ZFSet.pair_inj.mp he).1
      rwa [hcw, val_check hG.one_mem]
  obtain ⟨C_map, hCm, hCf, hCr⟩ := exists_selector_of_definable hEm hniceM hdef_sel fun e he ↦ by
    let τ := apply τ_map e
    have hτ_m : τ ∈ M.carrier := apply_mem hτm (TransitiveModel.trans hEm he)
    have hτ_n : IsName R.P τ := hτ_name e he
    let D := ZFSet.sep (fun q ↦ ∃ σ ∈ nicePool, Forces R φ q (mkEnv σ τ)) R.P
    have hDm : D ∈ M.carrier := by
      have _ := R.P_mem; have _ := hniceM; have _ := hτ_m
      exact sep_mem_of_definable (by zfdef [hdef_forces_code]) R.P_mem
    have hD_den : ∀ q ∈ R.P, ∃ d ∈ D, R.Le d q := fun q hq ↦ by
      obtain ⟨G, hG, hqG⟩ := exists_generic M R hq
      let _ : TransitiveModel (genericExtension M.carrier R.P G) := (M.extend R hG).model
      let W := (M.extend R hG).carrier
      have hMW := subset_genericExtension R hG.one_mem
      have hXsubW : X ⊆ cantorRealsIn W := hXsub.trans (cantorRealsIn_sub_of_subset hMW)
      obtain ⟨C, hCW, A, _, hEv, hAX⟩ :=
        exists_cantor_code_of_borel (hMW hXm) hXsubW hl (hτ_borel e he G hG)
      obtain ⟨E_ev, hEm_ev, α, hαa1, r, hrW, hce, hd0, hAE⟩ := hasEval_countable_rank hEv
      have hαW : α ∈ W := TransitiveModel.trans aleph1In_mem hαa1
      have hα_m : α ∈ aleph1In M.carrier := ccc_aleph1In_eq M R hccc hG ▸ hαa1
      have hD_fs : dom E_ev ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
        rcases hce.node t ht with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hEv.1 h)).1
      have hrf_E : ZFSet.IsFunc (dom E_ev) α r :=
        ⟨fun z hz ↦ by
            obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
            have ha : a ∈ dom E_ev := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
            exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
         fun a ha ↦ by
            obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
            exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
      have hCT : IsCodeTree (aleph1In M.carrier) (zfNat l) C (dom E_ev) α r :=
        ⟨hEv.1, hEv.2.1, hce.ord, hα_m, hrf_E, hd0, hD_fs, fun t ht ↦ by
          rcases hce.node t ht with ⟨i, hi, j, hj, b, hb, hC', _⟩ |
            ⟨hC', hsn, hlt, _⟩ | ⟨hC', hall⟩
          · exact .inl ⟨i, hi, j, hj, b, hb, hC'⟩
          · exact .inr (.inl ⟨hC', hsn, apply r t, hce.rank_mem t ht,
              apply r (snocSeq t (zfNat 0)), hlt,
              pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
              pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩)
          · exact .inr (.inr ⟨hC', fun k hk ↦ ⟨(hall.1 k hk).1,
              apply r t, hce.rank_mem t ht,
              apply r (snocSeq t k), (hall.1 k hk).2,
              pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
              pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hall.1 k hk).1)⟩⟩)⟩
      -- Get a nice `R`-name `σ ∈ nicePool` with `val G σ = C`.
      obtain ⟨σ₀, hσ₀M, hσ₀N, hσ₀v⟩ := hCW
      let σ := ZFSet.sep (fun z ↦ ∃ w ∈ CB, ∃ r' ∈ R.P,
        ForcesMem R r' (check R.one w) σ₀ ∧ z = ZFSet.pair (check R.one w) r')
        (ZFSet.prod (dom (check R.one CB)) R.P)
      have hσ_sub : σ ⊆ ZFSet.prod (dom (check R.one CB)) R.P := ZFSet.sep_subset
      have hσ_m : σ ∈ M.carrier := by
        have _ := hCBm; have _ := R.P_mem; have _ := hσ₀M
        have hfm := definable3_forcesMem R
        have hck := definable2_check (M := M.carrier) R.one_mem
        have hd : Definable1 M.carrier fun z ↦ ∃ w ∈ CB, ∃ r' ∈ R.P,
            ∃ cw ∈ M.carrier, cw = check R.one w ∧ ForcesMem R r' cw σ₀ ∧
            z = ZFSet.pair cw r' := by zfdef [hfm, hck]
        exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
          exists_congr fun w ↦ and_congr_right fun hw ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
           fun h ↦ ⟨_, check_mem R.one_mem (TransitiveModel.trans hCBm hw), rfl, h⟩⟩) hprodM
      have hσ_nice : σ ∈ nicePool := (mem_powersetIn hprodM).mpr ⟨hσ_m, hσ_sub⟩
      have hσ_n : IsName R.P σ := hname_nice σ hσ_nice
      have hσ_val : val G σ = C := ZFSet.ext fun w ↦ by
        constructor
        · intro hw
          obtain ⟨c', r', hcr', hr'G, rfl⟩ := Forcing.mem_val.mp hw
          obtain ⟨_, w', hwCB, r'', _, hfm, he⟩ := ZFSet.mem_sep.mp hcr'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          have hmem := (truth_mem hG (check_mem R.one_mem (TransitiveModel.trans hCBm hwCB))
            hσ₀M (isName_check R.one_mem_P _) hσ₀N).mpr ⟨r', hr'G, hfm⟩
          rw [val_check hG.one_mem, hσ₀v] at hmem
          rw [val_check hG.one_mem]; exact hmem
        · intro hwC
          have hwCB := hEv.1 hwC
          have hmem : val G (check R.one w) ∈ val G σ₀ := by
            rwa [val_check hG.one_mem, hσ₀v]
          obtain ⟨r', hr'G, hfm⟩ := (truth_mem hG
            (check_mem R.one_mem (TransitiveModel.trans hCBm hwCB))
            hσ₀M (isName_check R.one_mem_P _) hσ₀N).mp hmem
          have hcp : ZFSet.pair (check R.one w) r' ∈ ZFSet.prod (dom (check R.one CB)) R.P :=
            ZFSet.pair_mem_prod.mpr
              ⟨mem_dom.mpr ⟨R.one, mem_check.mpr ⟨w, hwCB, rfl⟩⟩, hG.subset hr'G⟩
          exact Forcing.mem_val.mpr ⟨check R.one w, r',
            ZFSet.mem_sep.mpr ⟨hcp, w, hwCB, r', hG.subset hr'G, hfm, rfl⟩,
            hr'G, val_check hG.one_mem w⟩
      have hreal : Realize W φ (val G ∘ mkEnv σ τ) :=
        (hreal_iff σ hσ_m τ hτ_m hσ_n hτ_n G hG).mpr
          ⟨⟨dom E_ev, dom_mem hEm_ev, α, hαW, r, hrW, hσ_val.symm ▸ hCT⟩, fun u hu ↦ by
            have hu_cr := tuples_sub_cantor (hMW hXm) hXsubW _ (zfNat_mem_omega l) hu
            rw [hσ_val]
            exact (isPointwiseEvalRel_iff hu_cr).trans
              ((evalCodeOn_iff_pointwiseEvalRk hEv hu_cr).symm.trans
                ((evalCodeOn_iff_of_hasEval hEv).trans
                  ⟨fun h ↦ by
                    change u ∈ val G (apply τ_map e)
                    rw [← hAX]; exact ZFSet.mem_inter.mpr ⟨h, hu⟩,
                   fun h ↦ by
                     have h' : u ∈ A ∩ tuples (genericExtension M.carrier R.P G) X (zfNat l) :=
                       hAX.symm ▸ h
                     exact (ZFSet.mem_inter.mp h').1⟩))⟩
      obtain ⟨r₁, hr₁G, hr₁f⟩ := (truth_lemma hG φ (hmkM σ hσ_m τ hτ_m)
        (hmkN σ τ hσ_n hτ_n)).mp hreal
      obtain ⟨q', hq'G, hq'q, hq'r₁⟩ := hG.directed hqG hr₁G
      exact ⟨q', ZFSet.mem_sep.mpr ⟨hG.subset hq'G, σ, hσ_nice, hr₁f.mono hq'r₁⟩, hq'q⟩
    obtain ⟨A, hA_anti, hAD, hA_max⟩ := exists_max_antichain_in_subset R hDm ZFSet.sep_subset
    have hAm : A ∈ M.carrier := ((mem_antichainsIn R).mp hA_anti).1
    have hAP : A ⊆ R.P := ((mem_antichainsIn R).mp hA_anti).2.1
    have hA_inc : ∀ q₁ ∈ A, ∀ q₂ ∈ A, q₁ ≠ q₂ → ¬ R.Compat q₁ q₂ :=
      ((mem_antichainsIn R).mp hA_anti).2.2
    obtain ⟨f_σ, hfm, hff, hfr⟩ := exists_selector_of_definable hAm hniceM
      (by have _ := hτ_m; zfdef [hdef_forces_code] : Definable2 M.carrier fun q σ ↦
        Forces R φ q (mkEnv σ τ))
      fun q hq ↦ by
        obtain ⟨_, σ, hσ, hfq⟩ := ZFSet.mem_sep.mp (hAD hq)
        exact ⟨σ, hσ, hfq⟩
    let σ_mix := ZFSet.sep (fun z ↦ ∃ q ∈ A, ∃ c' ∈ dom (check R.one CB),
      ∃ r ∈ R.P, ∃ r' ∈ R.P, R.Le r' q ∧ R.Le r' r ∧
      ZFSet.pair c' r ∈ apply f_σ q ∧ z = ZFSet.pair c' r')
      (ZFSet.prod (dom (check R.one CB)) R.P)
    have hmix_sub : σ_mix ⊆ ZFSet.prod (dom (check R.one CB)) R.P := ZFSet.sep_subset
    have hmix_m : σ_mix ∈ M.carrier := by
      have _ := hAm; have _ := hdomM; have _ := R.P_mem; have _ := R.le_mem; have _ := hfm
      have hle := CapturePatterns.le_def R
      exact sep_mem_of_definable (by zfdef [hle, def_app, app_mem]) hprodM
    have hmix_nice : σ_mix ∈ nicePool := (mem_powersetIn hprodM).mpr ⟨hmix_m, hmix_sub⟩
    have hmix_n : IsName R.P σ_mix := hname_nice σ_mix hmix_nice
    refine ⟨σ_mix, hmix_nice, fun q hq ↦ ?_⟩
    obtain ⟨G, hG, hqG⟩ := exists_generic M R hq
    have hD_A : ∀ p ∈ R.P, ∃ d ∈ ZFSet.sep (fun p ↦ ∃ a ∈ A, R.Le p a) R.P, R.Le d p :=
      fun p hp ↦ by
      obtain ⟨d, hdD, hdp⟩ := hD_den p hp
      obtain ⟨a, haA, w, hw, hwd, hwa⟩ := hA_max d hdD
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, haA, hwa⟩, hwd.trans hdp⟩
    have hDA_m : ZFSet.sep (fun p ↦ ∃ a ∈ A, R.Le p a) R.P ∈ M.carrier := by
      have _ := hAm; have _ := R.P_mem; have _ := R.le_mem
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def R]) R.P_mem
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense _ hDA_m hD_A
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAP haA) hpa
    let σ_a := apply f_σ a
    have hσa_nice : σ_a ∈ nicePool := apply_mem_codomain hff haA
    have hσa_m : σ_a ∈ M.carrier := TransitiveModel.trans hniceM hσa_nice
    have hσa_n : IsName R.P σ_a := hname_nice σ_a hσa_nice
    have hval_eq : ∀ G₁, ∀ hG₁ : IsGeneric R G₁, a ∈ G₁ → val G₁ σ_mix = val G₁ σ_a :=
      fun G₁ hG₁ ha₁ ↦ ZFSet.ext fun w ↦ by
        constructor
        · intro hw
          obtain ⟨c', r', hcr', hr'G, rfl⟩ := Forcing.mem_val.mp hw
          obtain ⟨_, a', ha'A, _, _, r, _, _, _, hr'a', hr'r, hmem_a', he⟩ :=
            ZFSet.mem_sep.mp hcr'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          have ha'_eq : a' = a := by
            by_contra hne
            exact hA_inc a' ha'A a haA hne
              ⟨r', hG₁.subset hr'G, hr'a', by
                obtain ⟨v, hv, hv1, hv2⟩ := hG₁.directed hr'G ha₁
                exact (hA_inc a' ha'A a haA hne
                  ⟨v, hG₁.subset hv, hv1.trans hr'a', hv2⟩).elim⟩
          subst ha'_eq
          exact Forcing.mem_val.mpr ⟨c', r, hmem_a', hG₁.upward hr'G
            (by obtain ⟨_, _, _, r_p, heq'⟩ := ZFSet.mem_prod.mp
                  (((mem_powersetIn hprodM).mp hσa_nice).2 hmem_a')
                exact (ZFSet.pair_inj.mp heq').2 ▸ r_p) hr'r, rfl⟩
        · intro hw
          obtain ⟨c', r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hw
          obtain ⟨c0, hc0, r0, hr0, heq'⟩ := ZFSet.mem_prod.mp
            (((mem_powersetIn hprodM).mp hσa_nice).2 hcr)
          have ⟨he_c, he_r⟩ := ZFSet.pair_inj.mp heq'
          have hc' : c' ∈ dom (check R.one CB) := he_c ▸ hc0
          have hrP : r ∈ R.P := he_r ▸ hr0
          obtain ⟨r', hr'G, hr'a, hr'r⟩ := hG₁.directed ha₁ hrG
          exact Forcing.mem_val.mpr ⟨c', r',
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc', hG₁.subset hr'G⟩,
              a, haA, c', hc', r, hrP, r', hG₁.subset hr'G, hr'a, hr'r, hcr, rfl⟩,
            hr'G, rfl⟩
    have hreal_a : Realize (M.extend R hG).carrier φ (val G ∘ mkEnv σ_mix τ) := by
      have heq_e : val G ∘ mkEnv σ_mix τ = val G ∘ mkEnv σ_a τ := by
        funext i; cases i with | zero => exact hval_eq G hG haG | succ _ => rfl
      rw [heq_e]
      exact (truth_lemma hG φ (hmkM σ_a hσa_m τ hτ_m) (hmkN σ_a τ hσa_n hτ_n)).mpr
        ⟨a, haG, hfr a haA⟩
    obtain ⟨r₁, hr₁G, hr₁f⟩ := (truth_lemma hG φ (hmkM σ_mix hmix_m τ hτ_m)
      (hmkN σ_mix τ hmix_n hτ_n)).mp hreal_a
    obtain ⟨q', hq'G, hq'q, hq'r₁⟩ := hG.directed hqG hr₁G
    exact ⟨q', hG.subset hq'G, hq'q, hr₁f.mono hq'r₁⟩
  refine ⟨C_map, hCm, hCf, fun e he G hG ↦ ?_⟩
  let _ : TransitiveModel (genericExtension M.carrier R.P G) := (M.extend R hG).model
  let σ := apply C_map e
  have hσ_nice : σ ∈ nicePool := apply_mem_codomain hCf he
  have hσ_m : σ ∈ M.carrier := TransitiveModel.trans hniceM hσ_nice
  have hσ_n : IsName R.P σ := hname_nice σ hσ_nice
  have hτ_m : apply τ_map e ∈ M.carrier := apply_mem hτm (TransitiveModel.trans hEm he)
  have hτ_n : IsName R.P (apply τ_map e) := hτ_name e he
  let D := ZFSet.sep (fun q' ↦ Forces R φ q' (mkEnv σ (apply τ_map e))) R.P
  have hDm : D ∈ M.carrier := by
    have _ := R.P_mem; have _ := hσ_m; have _ := hτ_m
    exact sep_mem_of_definable (by zfdef [hdef_forces_code]) R.P_mem
  obtain ⟨q', hq'G, hq'D⟩ := hG.meets_dense D hDm fun q hq ↦
    let ⟨q', hq'P, hq'q, hf⟩ := hCr e he q hq
    ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, hf⟩, hq'q⟩
  have hreal := (truth_lemma hG φ (hmkM σ hσ_m (apply τ_map e) hτ_m)
    (hmkN σ (apply τ_map e) hσ_n hτ_n)).mpr ⟨q', hq'G, (ZFSet.mem_sep.mp hq'D).2⟩
  obtain ⟨⟨D_t, hDm_t, α, hαm_t, r, hrm_t, hCT⟩, hiff⟩ :=
    (hreal_iff σ hσ_m (apply τ_map e) hτ_m hσ_n hτ_n G hG).mp hreal
  have hσ_vM : val G σ ∈ (M.extend R hG).carrier := (Name.mk hσ_m hσ_n).value hG
  obtain ⟨_, _, _, _, _, hEv⟩ := hasEval_of_codeTree hσ_vM hDm_t hαm_t hrm_t hCT
  have hMW := subset_genericExtension R hG.one_mem
  have hXsubW : X ⊆ cantorRealsIn (M.extend R hG).carrier :=
    hXsub.trans (cantorRealsIn_sub_of_subset hMW)
  refine ⟨hval_nice_sub σ hσ_nice G hG, _, hasEval_mem_val hEv, hEv, ZFSet.ext fun u ↦ ?_⟩
  constructor
  · intro hu
    obtain ⟨huA, huT⟩ := ZFSet.mem_inter.mp hu
    have hu_cr := tuples_sub_cantor (hMW hXm) hXsubW _ (zfNat_mem_omega l) huT
    exact (hiff u huT).mp ((isPointwiseEvalRel_iff hu_cr).mpr
      ((evalCodeOn_iff_pointwiseEvalRk hEv hu_cr).mp ((evalCodeOn_iff_of_hasEval hEv).mpr huA)))
  · intro hu
    have huT : u ∈ tuples (M.extend R hG).carrier X (zfNat l) :=
      borel_sub (hMW hXm) (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        (hτ_borel e he G hG) hu
    have hu_cr := tuples_sub_cantor (hMW hXm) hXsubW _ (zfNat_mem_omega l) huT
    exact ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hEv).mp
      ((evalCodeOn_iff_pointwiseEvalRk hEv hu_cr).mpr
        ((isPointwiseEvalRel_iff hu_cr).mp ((hiff u huT).mpr hu))), huT⟩

/-! ### 3. Corollaries of `nonpos_fiber_false_of_padLeft` -/

/-- If `C₁, C₂ ∈ Wₙ` have traces `A₁ ⊆ A₂` on `c.X^l`, then `eval(C₁)` implies
`eval(C₂)` at `takeFirst l n z_{l+n}`. -/
theorem code_imp_of_sub_padLeft {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l n : ℕ} (hl : 0 < l)
    {G₀ G_ln : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀)
    (hpe : HasPosExt (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X)
    {f_read : ZFSet.{u}}
    (hf_m : f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hf_f : ZFSet.IsFunc (roPoset (S.iters n).poset).P
      (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ (roPoset (S.iters n).poset).P,
      ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_read q) B)
    (hf_read_all : ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters n).poset) G₁,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G₁ = G₀ →
      ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G₁ ↔
        evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG₁).carrier n
          (apply f_read q) (val G₁ (iterZName S n)))
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    (hpr_n : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G_n = G₀)
    (hz_n_eq : val G_n (iterZName S n) = dropFirst l n (val G_ln (iterZName S (l + n))))
    (hf_read_ln : ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G_n ↔
      evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
        (apply f_read q) (dropFirst l n (val G_ln (iterZName S (l + n)))))
    {C₁ A₁ C₂ A₂ : ZFSet.{u}}
    (hC₁m : C₁ ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hC₂m : C₂ ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hE₁ : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier) (zfNat l) C₁ A₁)
    (hE₂ : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier) (zfNat l) C₂ A₂)
    (hsub_tr : A₁ ∩ tuples (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) ⊆
      A₂ ∩ tuples (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l))
    (hWₙ_ln : (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
      (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier)
    (h1 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l C₁
      (takeFirst l n (val G_ln (iterZName S (l + n))))) :
    evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l C₂
      (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
  let Wₙ := (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
  let W_ln := (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
  by_contra h2
  let C_diff := pairInterCode Wₙ l C₁ (negCode C₂)
  have hCd_m : C_diff ∈ Wₙ := pairInterCode_mem_bcl hC₁m (negCode_mem hC₂m)
  have hCd_ev := hasEval_pairInterCode cantorRealsIn_mem hC₁m (negCode_mem hC₂m) hE₁
    (hasEval_negCode cantorRealsIn_mem hE₂)
  have hnp : ¬ Positive Wₙ c.X (zfNat l)
      ((A₁ ∩ (tuples Wₙ (cantorRealsIn Wₙ) (zfNat l) \ A₂)) ∩ tuples Wₙ c.X (zfNat l)) := by
    intro hpos
    obtain ⟨t, htt, _, _, ht⟩ := hpos ∅ (empty_mem Wₙ) (ZFSet.empty_subset _) isCountableIn_empty
    have ht1 : t ∈ A₁ ∩ tuples Wₙ c.X (zfNat l) :=
      ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp ht).1).1, htt⟩
    exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp ht).1).2).2
      (ZFSet.mem_inter.mp (hsub_tr ht1)).1
  have hfalse := nonpos_fiber_false_of_padLeft R hl hG₀ hG_ln hproj₀ hpe hf_m hf_f hf_ev
    hf_read_all hGn hpr_n hz_n_eq hf_read_ln hCd_m hCd_ev hnp
  apply hfalse
  have hz_ln := iterZName_mem_tuples S (l + n) hG_ln
  have htf : takeFirst l n (val G_ln (iterZName S (l + n))) ∈
      tuples W_ln (cantorRealsIn W_ln) (zfNat l) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
      apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz_ln)
        (index_mem ⟨i.val, by omega⟩))
  obtain ⟨_, _, hE₂_ln⟩ := hasEval_cantor_lift hWₙ_ln hC₂m hE₂
  exact (evalCodeOn_pairInterCode_sub hWₙ_ln l hC₁m (negCode_mem hC₂m) hE₁
    (hasEval_negCode cantorRealsIn_mem hE₂)).mpr
    ⟨h1, (evalCodeOn_negCode hE₂_ln htf).mpr h2⟩

/-- If both `C₁` and `C₂` hold at `takeFirst l n z_{l+n}`, then the intersection
of their traces on `c.X^l` is positive in `Wₙ`. -/
theorem pos_inter_of_both_eval_padLeft {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l n : ℕ} (hl : 0 < l)
    {G₀ G_ln : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G₀)
    (hpe : HasPosExt (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X)
    {f_read : ZFSet.{u}}
    (hf_m : f_read ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hf_f : ZFSet.IsFunc (roPoset (S.iters n).poset).P
      (powersetIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ (roPoset (S.iters n).poset).P,
      ∃ B ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier,
        HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
          (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
          (zfNat n) (apply f_read q) B)
    (hf_read_all : ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters n).poset) G₁,
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G₁ = G₀ →
      ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G₁ ↔
        evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hG₁).carrier n
          (apply f_read q) (val G₁ (iterZName S n)))
    {G_n : Set ZFSet.{u}} (hGn : IsGeneric (roPoset (S.iters n).poset) G_n)
    (hpr_n : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G_n = G₀)
    (hz_n_eq : val G_n (iterZName S n) = dropFirst l n (val G_ln (iterZName S (l + n))))
    (hf_read_ln : ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ G_n ↔
      evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
        (apply f_read q) (dropFirst l n (val G_ln (iterZName S (l + n)))))
    {C₁ A₁ C₂ A₂ : ZFSet.{u}}
    (hC₁m : C₁ ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hC₂m : C₂ ∈ (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier)
    (hE₁ : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier) (zfNat l) C₁ A₁)
    (hE₂ : HasEval (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier) (zfNat l) C₂ A₂)
    (hWₙ_ln : (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
      (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier)
    (h1 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l C₁
      (takeFirst l n (val G_ln (iterZName S (l + n)))))
    (h2 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l C₂
      (takeFirst l n (val G_ln (iterZName S (l + n))))) :
    Positive (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)
      ((A₁ ∩ tuples (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)) ∩
       (A₂ ∩ tuples (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l))) := by
  let Wₙ := (s.middle.extend (roPoset (S.iters n).poset) hGn).carrier
  by_contra hnp
  let C_i := pairInterCode Wₙ l C₁ C₂
  have hCi_m : C_i ∈ Wₙ := pairInterCode_mem_bcl hC₁m hC₂m
  have hCi_ev := hasEval_pairInterCode cantorRealsIn_mem hC₁m hC₂m hE₁ hE₂
  have hnp' : ¬ Positive Wₙ c.X (zfNat l) ((A₁ ∩ A₂) ∩ tuples Wₙ c.X (zfNat l)) := fun hp ↦
    hnp (positive_mono hp fun _ hz ↦
      ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1,
        (ZFSet.mem_inter.mp hz).2⟩,
       ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).2,
        (ZFSet.mem_inter.mp hz).2⟩⟩)
  exact nonpos_fiber_false_of_padLeft R hl hG₀ hG_ln hproj₀ hpe hf_m hf_f hf_ev
    hf_read_all hGn hpr_n hz_n_eq hf_read_ln hCi_m hCi_ev hnp'
    ((evalCodeOn_pairInterCode_sub hWₙ_ln l hC₁m hC₂m hE₁ hE₂).mpr ⟨h1, h2⟩)

end TopologyByExample.Forcing.CaptureWideModels
