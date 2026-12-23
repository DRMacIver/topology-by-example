/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureHull.Formula
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Layer018

/-!
# Generic lifting of elementary models and external bridges

For an `ℵ₂`-chain-condition forcing `P` fitting inside `H(θ)` and a `CaptureHull.Pane`
containing `P.P`, `P.le`, and `P.one`, every `P`-generic meets every dense subset of `P`
in `K` inside `K` itself. Consequently `hullGen P K G` is a `Pane` in `V[G]`, and any
`CaptureHull.Bridge` `b₀ : V → W` carrying `P` to a forcing `Q` fitting inside `H(θ)^W`
lifts to a `Bridge` `V[G] → W[H]` whenever `G` and `H` agree along `b₀.map` on `P.P ∩ K`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull ZFFormula

variable {M N : CTM.{u}} {θ K : ZFSet.{u}}

/-- Helper: `IsElemSubmodel` follows from Tarski–Vaught. -/
private theorem isElemSubmodel_of_tarski {H K : ZFSet.{u}} (hsub : K ⊆ H)
    (htv : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ K) →
      (∃ x ∈ H, Realize { z | z ∈ H } φ (envCons x ρ)) →
      ∃ x ∈ K, Realize { z | z ∈ H } φ (envCons x ρ)) :
    IsElemSubmodel H K := by
  refine ⟨hsub, fun φ ρ hρ ↦ ?_⟩
  induction φ generalizing ρ with
  | eq i j => rfl
  | mem i j => rfl
  | and φ₁ φ₂ ih₁ ih₂ => exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | not φ ih => exact not_congr (ih ρ hρ)
  | ex φ ih =>
    constructor
    · rintro ⟨x, hxK, hxR⟩
      exact ⟨x, hsub hxK,
        (ih (envCons x ρ) (fun i ↦ by cases i <;> [exact hxK; exact hρ _])).mp hxR⟩
    · intro hex
      obtain ⟨x, hxK, hxR⟩ := htv φ ρ hρ hex
      exact ⟨x, hxK,
        (ih (envCons x ρ) (fun i ↦ by cases i <;> [exact hxK; exact hρ _])).mpr hxR⟩

/-- Helper: `args P r ρ` is a finite reindexing of `envCons r ps`. -/
private theorem args_eq_envCons_list {P : ForcingPoset M.carrier} {ρ : ℕ → ZFSet.{u}}
    {m : ℕ} {r : ZFSet.{u}} {χ : ZFFormula} (hχ : χ.freeBound ≤ m + 3) :
    Realize (space M.carrier θ) χ
      (envCons r (envOfList (P.P :: P.le :: (List.range m).map ρ)) ∘
        (fun | 0 => 1 | 1 => 2 | 2 => 0 | k + 3 => k + 3)) ↔
      Realize (space M.carrier θ) χ (args P r ρ) := by
  refine realize_congr (fun i hi ↦ ?_)
  rcases i with _ | _ | _ | k
  · simp [args]
  · simp [args]
  · simp [args]
  · simp only [Function.comp_apply, envCons_succ, args, envOfList, List.getD_cons_succ]
    have hk : k < m := by omega
    simp [List.getD, hk]

/-- Helper: list of parameters `P.P :: P.le :: (List.range m).map ρ` lies in `K`. -/
private theorem params_in_pane {P : ForcingPoset M.carrier} {ρ : ℕ → ZFSet.{u}} {m : ℕ}
    (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hρK : ∀ i, ρ i ∈ K) :
    ∀ z ∈ P.P :: P.le :: (List.range m).map ρ, z ∈ K := fun z hz ↦ by
  rcases List.mem_cons.mp hz with rfl | hz
  · exact hPP
  rcases List.mem_cons.mp hz with rfl | hz
  · exact hPL
  obtain ⟨i, -, rfl⟩ := List.mem_map.mp hz
  exact hρK i

/-- A generic for an `ℵ₂`-cc forcing meets every dense subset in `K` at a condition in `K`. -/
theorem meets_dense_in_pane {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hcc : HasAleph2CC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {D : ZFSet.{u}}
    (hDK : D ∈ K) (hDsub : D ⊆ P.P) (hDdense : P.IsDense D) :
    ∃ p ∈ G, p ∈ D ∧ p ∈ K := by
  have hanti_def : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ⊆ ρ 3 ∧
      (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w x ∈ ρ 2 ∧ ZFSet.pair w y ∈ ρ 2) ∧
      (∀ d ∈ ρ 3, ∃ q ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w d ∈ ρ 2 ∧ ZFSet.pair w q ∈ ρ 2) :=
    ((PureDelta0.subset 0 3).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and
          (PureDelta0.pair_mem 0 1 5))).not))).and
      (PureDelta0.ball 3 (PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 0 2 5).and (PureDelta0.pair_mem 0 1 5))))))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨A, hAant, hAD, hAmax⟩ :=
    exists_max_antichain_in_subset P (h₀.inside hDK) hDsub
  obtain ⟨hAm, hanti⟩ := (mem_antichainsIn P).mp hAant
  have hAH : A ∈ space M.carrier θ := h₀.subset hAm (h₀.member hDK) hAD
  obtain ⟨B, hBK, hBsub, hBanti, hBmax⟩ := h₀.find hanti_def [P.P, P.le, D]
    (by simp [hPP, hPL, hDK])
    (P := fun B ↦ B ⊆ D ∧
      (∀ x ∈ B, ∀ y ∈ B, x ≠ y → ¬ ∃ w ∈ P.P, P.Le w x ∧ P.Le w y) ∧
      (∀ d ∈ D, ∃ q ∈ B, ∃ w ∈ P.P, P.Le w d ∧ P.Le w q))
    (fun _ _ ↦ by simp [ForcingPoset.Le])
    ⟨A, hAH, hAD, fun x hx y hy hne hc ↦ hanti.2 x hx y hy hne hc, fun d hd ↦ hAmax d hd⟩
  have hBsz : HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hcc B (h₀.inside hBK) ⟨fun x hx ↦ hDsub (hBsub hx),
      fun x hx y hy hne hc ↦ hBanti x hx y hy hne hc⟩
  have hBKsub : B ⊆ K := h₀.small hBK hBsz
  let D' := ZFSet.sep (fun r ↦ ∃ q ∈ B, P.Le r q) P.P
  have hD'm : D' ∈ M.carrier := by
    have hD1 := (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := M.carrier)
      [B, P.le] (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact h₀.inside hBK
        · exact P.le_mem)
    exact sep_mem_of_definable (hD1.of_iff fun _ _ ↦ by
      simp [ForcingPoset.Le]) P.P_mem
  have hD'd : P.IsDense D' := fun r hr ↦ by
    obtain ⟨d, hdD, hdr⟩ := hDdense r hr
    obtain ⟨q, hqB, w, hwP, hwd, hwq⟩ := hBmax d hdD
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, q, hqB, hwq⟩, hwd.trans hdr⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'm hD'd
  obtain ⟨-, q, hqB, hrq⟩ := ZFSet.mem_sep.mp hrD'
  exact ⟨q, hG.upward hrG (hDsub (hBsub hqB)) hrq, hBsub hqB, hBKsub hqB⟩

/-- The generic hull `K[G] = {val G τ | τ ∈ K ∧ IsName P.P τ}`. -/
def hullGen (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun τ : ZFSet.sep (fun τ ↦ IsName P.P τ) K ↦ val G τ.val)

/-- Membership in `hullGen`. -/
theorem mem_hullGen {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {x : ZFSet.{u}} :
    x ∈ hullGen P K G ↔ ∃ τ ∈ K, IsName P.P τ ∧ val G τ = x := by
  rw [hullGen, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨τ, hτ⟩, rfl⟩
    exact ⟨τ, (ZFSet.mem_sep.mp hτ).1, (ZFSet.mem_sep.mp hτ).2, rfl⟩
  · rintro ⟨τ, hτK, hτN, rfl⟩
    exact ⟨⟨τ, ZFSet.mem_sep.mpr ⟨hτK, hτN⟩⟩, rfl⟩

/-- `hullGen P K G` belongs to `M.extend P hG`. -/
theorem hullGen_mem {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    hullGen P K G ∈ (M.extend P hG).carrier := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  obtain ⟨E, hEM, hEN, hEVal⟩ := exists_evalGraph_name P h₀.internal
  have hnames_m : ZFSet.sep (fun τ ↦ IsName P.P τ) K ∈ M.carrier :=
    sep_mem_of_definable (definable1_isName P.P_mem) h₀.internal
  have hEgW : val G E ∈ W := ⟨E, hEM, hEN, rfl⟩
  have hnamesW : ZFSet.sep (fun τ ↦ IsName P.P τ) K ∈ W := hsub hnames_m
  have hdef : Definable1 W (fun x ↦ ∃ τ ∈ ZFSet.sep (fun τ ↦ IsName P.P τ) K,
      ZFSet.pair τ x ∈ val G E) :=
    (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
      [ZFSet.sep (fun τ ↦ IsName P.P τ) K, val G E] (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      |>.of_iff fun _ _ ↦ by simp
  have heq : hullGen P K G =
      ZFSet.sep (fun x ↦ ∃ τ ∈ ZFSet.sep (fun τ ↦ IsName P.P τ) K, ZFSet.pair τ x ∈ val G E)
        (ran (val G E)) := by
    ext x
    rw [mem_hullGen, ZFSet.mem_sep]
    constructor
    · rintro ⟨τ, hτK, hτN, rfl⟩
      have hp : ZFSet.pair τ (val G τ) ∈ val G E :=
        (hEVal hG.one_mem _).mpr ⟨τ, hτK, hτN, rfl⟩
      exact ⟨mem_ran.mpr ⟨τ, hp⟩, τ, ZFSet.mem_sep.mpr ⟨hτK, hτN⟩, hp⟩
    · rintro ⟨-, τ, hτ, hp⟩
      obtain ⟨hτK, hτN⟩ := ZFSet.mem_sep.mp hτ
      obtain ⟨σ, -, hσN, he⟩ := (hEVal hG.one_mem _).mp hp
      obtain ⟨hτσ, hval⟩ := ZFSet.pair_inj.mp he
      exact ⟨σ, hτσ ▸ hτK, hσN, hval.symm⟩
  rw [heq]
  exact sep_mem_of_definable hdef (ran_mem hEgW)

/-- Truth lemma restricted to names inside `K`: any formula realized in `H(θ)^{M[G]}`
is forced by a condition in `G ∩ K`. -/
theorem truth_lemma_pane {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hcc : HasAleph2CC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρK : ∀ i, ρ i ∈ K) (hρN : ∀ i, IsName P.P (ρ i)) :
    Realize (space (M.extend P hG).carrier θ) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, p ∈ K ∧ ForcesInHTheta P θ φ p ρ := by
  have htr := truth_lemma_heredCardLtIn M P hP.mem hP.regular hP.omega hP.power hG φ
    (fun i ↦ h₀.member (hρK i)) hρN
  rw [htr]
  refine ⟨fun ⟨p₀, hp₀G, hp₀F⟩ ↦ ?_, fun ⟨p, hpG, _, hpF⟩ ↦ ⟨p, hpG, hpF⟩⟩
  obtain ⟨ψ₁, hψ₁⟩ := CaptureHull.formula φ
  obtain ⟨ψ₂, hψ₂⟩ := CaptureHull.formula (.not φ)
  let m := max ψ₁.freeBound ψ₂.freeBound
  let ps : List ZFSet.{u} := P.P :: P.le :: (List.range m).map ρ
  let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | k + 3 => k + 3
  let D := ZFSet.sep (fun r ↦ ForcesInHTheta P θ φ r ρ ∨ ForcesInHTheta P θ (.not φ) r ρ) P.P
  have hDH : D ∈ space M.carrier θ := h₀.subset
    (sep_mem_of_definable
      (((definable1_forcesInHTheta P hP.mem φ (fun i ↦ h₀.inside (hρK i))).or
        (definable1_forcesInHTheta P hP.mem (.not φ) (fun i ↦ h₀.inside (hρK i)))).of_iff
        fun _ _ ↦ Iff.rfl)
      P.P_mem)
    (h₀.member hPP) ZFSet.sep_subset
  have hDK : D ∈ K := by
    refine elemSubmodel_sep_mem h₀.elem (heredCardLtIn_isTransitive hP.mem hP.regular.1)
      (φ := (ψ₁.reindex sh).or (ψ₂.reindex sh))
      (h₀.listed (params_in_pane (m := m) hPP hPL hρK)) hPP hDH ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH : r ∈ space M.carrier θ := h₀.down (h₀.member hPP) hrP
    rw [ZFSet.mem_sep, and_iff_right hrP, realize_or, realize_reindex, realize_reindex,
      args_eq_envCons_list (θ := θ) (P := P) (ρ := ρ) (m := m) (r := r) (χ := ψ₁) (by omega),
      args_eq_envCons_list (θ := θ) (P := P) (ρ := ρ) (m := m) (r := r) (χ := ψ₂) (by omega),
      hψ₁ P hP hrH (fun i ↦ h₀.member (hρK i)),
      hψ₂ P hP hrH (fun i ↦ h₀.member (hρK i))]
  have hDdense : P.IsDense D := fun u huP ↦ by
    by_cases h : ∃ q ∈ P.P, P.Le q u ∧ ForcesInHTheta P θ φ q ρ
    · obtain ⟨q, hqP, hqu, hqF⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, .inl hqF⟩, hqu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr ⟨huP, h⟩⟩, P.le_refl u huP⟩
  obtain ⟨r, hrG, hrD, hrK⟩ :=
    meets_dense_in_pane h₀ hPP hPL hcc hG hDK ZFSet.sep_subset hDdense
  rcases (ZFSet.mem_sep.mp hrD).2 with hrF | hrNot
  · exact ⟨r, hrG, hrK, hrF⟩
  · exfalso
    obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
    exact (hrNot.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)).elim

/-- Relativizing any formula to a set parameter `H ∈ M` is definable over `M`. -/
private theorem definable_realize_set {H : ZFSet.{u}} (hH : H ∈ M.carrier) (φ : ZFFormula) :
    DefinablePred M.carrier (fun ρ ↦ Realize { z | z ∈ H } φ ρ) := by
  induction φ with
  | eq i j => exact (Delta0Pred.eq TransitiveModel.nonempty i j).toDefinable
  | mem i j => exact (Delta0Pred.mem TransitiveModel.nonempty i j).toDefinable
  | and φ₁ φ₂ ih₁ ih₂ => exact ih₁.and ih₂
  | not φ ih => exact ih.not
  | ex φ ih => exact DefinablePred.bex_const TransitiveModel.trans hH ih

/-- Unary definability of a relativized formula with a list of ground parameters. -/
private theorem definable1_realize_set {H : ZFSet.{u}} (hH : H ∈ M.carrier) (φ : ZFFormula)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    Definable1 M.carrier fun r ↦ Realize { z | z ∈ H } φ (envCons r (envOfList l)) := by
  obtain ⟨χ, σ, hσM, hχ⟩ := definable_realize_set hH φ
  have hpar (i : ℕ) : envOfList l i ∈ M.carrier := by
    unfold envOfList
    by_cases hi : i < l.length
    · simp only [List.getD, hi, getElem?_pos, Option.getD_some]; exact hl _ (List.getElem_mem hi)
    · simp only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hi), Option.getD_none]
      exact empty_mem _
  refine ⟨χ.reindex fun n ↦
      if n % 2 = 1 then 2 * (2 * (n / 2)) + 1
      else if n = 0 then 0
      else 2 * (2 * (n / 2 - 1) + 1) + 1,
    fun k ↦ if k % 2 = 0 then σ (k / 2) else envOfList l (k / 2),
    fun k ↦ by
      dsimp only
      split_ifs
      · exact hσM (k / 2)
      · exact hpar (k / 2),
    fun ρ hρ ↦ by
      rw [realize_reindex, hχ _ (fun i ↦ by cases i <;> [exact hρ 0; exact hpar _])]
      refine iff_of_eq (congrArg (Realize M.carrier χ) (funext fun n ↦ ?_))
      by_cases hodd : n % 2 = 1
      · have he : (2 * (2 * (n / 2)) + 1) % 2 = 1 := by omega
        have hd' : (2 * (2 * (n / 2)) + 1) / 2 = 2 * (n / 2) := by omega
        have hd2 : 2 * (n / 2) % 2 = 0 := by omega
        have hd3 : 2 * (n / 2) / 2 = n / 2 := by omega
        simp [hodd, interleave, he, hd', hd2, hd3]
      · by_cases h0 : n = 0
        · subst h0; simp [interleave]
        · cases n with
          | zero => exact (h0 rfl).elim
          | succ m =>
            have hm : (m + 1) % 2 = 0 := by omega
            have hidx : (m + 1) / 2 - 1 + 1 = (m + 1) / 2 := by omega
            cases hq : (m + 1) / 2 with
            | zero => omega
            | succ q =>
              have hdiv : (2 * (2 * q + 1) + 1) / 2 = 2 * q + 1 := by omega
              have hmod : (2 * q + 1) % 2 = 1 := by omega
              have hdiv2 : (2 * q + 1) / 2 = q := by omega
              simp [hm, interleave, hq, hdiv, hmod, hdiv2]⟩

/-- Lifting a `CaptureHull.Pane` through an `ℵ₂`-cc forcing that preserves `ℵ₁`. -/
theorem lift_pane {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Pane (M.extend P hG).carrier θ (hullGen P K G) := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hθRegW := isRegularCardinalIn_of_mem_heredCardLtIn M P hP.mem hP.regular hP.omega
    hP.points hG
  have hlargeW : aleph1In W ∈ θ := h1 ▸ hP.large
  have hallW : aleph1In W ⊆ hullGen P K G := fun α hα ↦ by
    rw [h1] at hα
    exact mem_hullGen.mpr ⟨check P.one α, h₀.check_mem hP1 (h₀.all hα),
      isName_check P.one_mem_P α, val_check hG.one_mem α⟩
  have hsub_H : hullGen P K G ⊆ heredCardLtIn W θ := fun x hx ↦ by
    obtain ⟨τ, hτK, hτN, rfl⟩ := mem_hullGen.mp hx
    exact val_mem_heredCardLtIn M P hP.mem hP.regular hP.omega hP.points hG (h₀.member hτK) hτN
  have htarski : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ hullGen P K G) →
      (∃ x ∈ heredCardLtIn W θ, Realize (space W θ) φ (envCons x ρ)) →
      ∃ x ∈ hullGen P K G, Realize (space W θ) φ (envCons x ρ) := by
    intro φ ρ hρ ⟨x, hxH, hxR⟩
    let τs : ℕ → ZFSet.{u} := fun i ↦ (mem_hullGen.mp (hρ i)).choose
    have hτsK : ∀ i, τs i ∈ K := fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.1
    have hτsN : ∀ i, IsName P.P (τs i) := fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.2.1
    have hτsV : val G ∘ τs = ρ := funext fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.2.2
    have hex : Realize (space W θ) (.ex φ) (val G ∘ τs) := by
      rw [hτsV]; exact ⟨x, hxH, hxR⟩
    obtain ⟨p₀, hp₀G, hp₀K, hp₀F⟩ :=
      (truth_lemma_pane h₀ hP hPP hPL hcc hG (.ex φ) hτsK hτsN).mp hex
    obtain ⟨ψ, hψ⟩ := CaptureHull.formula φ
    obtain ⟨χN, hχN⟩ := CaptureHull.name_test.{u}
    let m := ψ.freeBound
    let sh : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 0 | k + 4 => k + 5
    let shN : ℕ → ℕ := fun | 0 => 2 | _ => 0
    let χ : ZFFormula := (χN.reindex shN).and (ψ.reindex sh)
    let ps : List ZFSet.{u} := P.P :: P.le :: p₀ :: (List.range m).map τs
    have hps : ∀ z ∈ ps, z ∈ K := fun z hz ↦ by
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hPP
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hPL
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hp₀K
      obtain ⟨i, -, rfl⟩ := List.mem_map.mp hz
      exact hτsK i
    have hχ_iff {r σ : ZFSet.{u}} (hrH : r ∈ space M.carrier θ)
        (hσH : σ ∈ space M.carrier θ) :
        Realize (space M.carrier θ) χ (envCons σ (envCons r (envOfList ps))) ↔
          IsName P.P σ ∧ ForcesInHTheta P θ φ r (envCons σ τs) := by
      rw [realize_and, realize_reindex, realize_reindex]
      have h1' : (envCons σ (envCons r (envOfList ps)) ∘ shN) =
          (fun | 0 => P.P | _ => σ) := by
        funext i; cases i <;> simp [shN, ps]
      have h2' : Realize (space M.carrier θ) ψ (envCons σ (envCons r (envOfList ps)) ∘ sh) ↔
          Realize (space M.carrier θ) ψ (args P r (envCons σ τs)) := by
        refine realize_congr (fun i hi ↦ ?_)
        rcases i with _ | _ | _ | _ | k
        · simp [sh, ps, args]
        · simp [sh, ps, args]
        · simp [sh, ps, args]
        · simp [sh, ps, args]
        · have hk : k < m := by omega
          simp [sh, ps, args, envOfList, List.getD, hk]
      rw [h1', hχN _ (fun _ _ hx hy ↦ h₀.down hx hy) _
        (fun i ↦ by cases i <;> [exact h₀.member hPP; exact hσH])]
      change Named (space M.carrier θ) P.P σ ∧ _ ↔ _
      rw [named_iff h₀.toSize (h₀.member hPP) hσH, h2',
        hψ P hP hrH (fun i ↦ by cases i <;> [exact hσH; exact h₀.member (hτsK _)])]
    let D := ZFSet.sep (fun r ↦
      Realize (space M.carrier θ) (.ex χ) (envCons r (envOfList ps)) ∨
      ¬ ∃ w ∈ P.P, P.Le w r ∧ P.Le w p₀) P.P
    have hDH : D ∈ space M.carrier θ := h₀.subset
      (sep_mem_of_definable (by
        have hdef_ex : Definable1 M.carrier fun r ↦
            Realize (space M.carrier θ) (.ex χ) (envCons r (envOfList ps)) :=
          definable1_realize_set (heredCardLtIn_mem hP.mem) (.ex χ) ps
            (fun z hz ↦ h₀.inside (hps z hz))
        have hdef_nc : Definable1 M.carrier fun r ↦ ¬ ∃ w ∈ P.P, P.Le w r ∧ P.Le w p₀ :=
          (DefinablePred.bex_const TransitiveModel.trans P.P_mem
            (((P.delta0_le 0 1).toDefinable).and
              (((P.delta0_le 1 0).spec (h₀.inside hp₀K)).toDefinable))).not.of_iff
            fun _ _ ↦ by simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
        exact (hdef_ex.or hdef_nc).of_iff fun _ _ ↦ Iff.rfl) P.P_mem)
      (h₀.member hPP) ZFSet.sep_subset
    have hNC : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 3) ∈ ρ 2 :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3))).not
    obtain ⟨ψNC, hψNC⟩ := hNC.toPureFormula
    have hDK : D ∈ K := by
      refine elemSubmodel_sep_mem h₀.elem (heredCardLtIn_isTransitive hP.mem hP.regular.1)
        (φ := (ZFFormula.ex χ).or ψNC) (h₀.listed hps) hPP hDH ZFSet.sep_subset fun r hrP ↦ ?_
      have hrH : r ∈ space M.carrier θ := h₀.down (h₀.member hPP) hrP
      have hnc_iff : Realize (space M.carrier θ) ψNC (envCons r (envOfList ps)) ↔
          ¬ ∃ w ∈ P.P, P.Le w r ∧ P.Le w p₀ := by
        rw [hψNC _ (fun _ _ hx hy ↦ h₀.down hx hy) _ (fun i ↦ by
          cases i <;> [exact hrH; exact h₀.member (h₀.listed hps _)])]
        simp [ps, ForcingPoset.Le]
      rw [ZFSet.mem_sep, and_iff_right hrP, realize_or, hnc_iff]
    have hDdense : P.IsDense D := fun u huP ↦ by
      by_cases hc : ∃ w ∈ P.P, P.Le w u ∧ P.Le w p₀
      · obtain ⟨w, hwP, hwu, hwp₀⟩ := hc
        obtain ⟨r, hrP, hrw, σ, hσH, hσN, hrF⟩ := hp₀F.2 w hwP hwp₀
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inl
          ⟨σ, hσH, (hχ_iff (h₀.down (h₀.member hPP) hrP) hσH).mpr ⟨hσN, hrF⟩⟩⟩, hrw.trans hwu⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr hc⟩, P.le_refl u huP⟩
    obtain ⟨r, hrG, hrD, hrK⟩ :=
      meets_dense_in_pane h₀ hPP hPL hcc hG hDK ZFSet.sep_subset hDdense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨σ, hσH, hrχ⟩ | hnc
    · obtain ⟨σ', hσ'K, hσ'R⟩ := elemSubmodel_witness h₀.elem (φ := χ)
        (fun i ↦ by cases i <;> [exact hrK; exact h₀.listed hps _]) ⟨σ, hσH, hrχ⟩
      obtain ⟨hσ'N, hr'F⟩ := (hχ_iff (h₀.member hrK) (h₀.member hσ'K)).mp hσ'R
      refine ⟨val G σ', mem_hullGen.mpr ⟨σ', hσ'K, hσ'N, rfl⟩, ?_⟩
      have he := (truth_lemma_heredCardLtIn M P hP.mem hP.regular hP.omega hP.power hG φ
        (fun i ↦ by cases i <;> [exact h₀.member hσ'K; exact h₀.member (hτsK _)])
        (fun i ↦ by cases i <;> [exact hσ'N; exact hτsN _])).mpr ⟨r, hrG, hr'F⟩
      have hcomp : val G ∘ envCons σ' τs = envCons (val G σ') ρ := by
        funext i; cases i <;> [rfl; exact congrFun hτsV _]
      rwa [hcomp] at he
    · exfalso
      obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact hnc ⟨w, hG.subset hwG, hwr, hwp₀⟩
  exact ⟨⟨hsub hP.mem, hθRegW, hlargeW⟩, hullGen_mem h₀ hG,
    isElemSubmodel_of_tarski hsub_H htarski, hallW⟩

/-- Lifting an external `CaptureHull.Bridge` across a pair of `ℵ₂`-cc forcings whose
generics agree along `b₀.map` on `P.P ∩ K`. -/
theorem lift_bridge {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (b₀ : Bridge M.carrier N.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hPcc : HasAleph2CC M.carrier P)
    (hQ : Fits Q θ) (hQP : b₀.map P.P = Q.P) (hQL : b₀.map P.le = Q.le) (hQ1 : b₀.map P.one = Q.one)
    {G H : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (hagree : ∀ p ∈ P.P, p ∈ K → (p ∈ G ↔ b₀.map p ∈ H))
    (h1P : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h1Q : aleph1In (N.extend Q hH).carrier = aleph1In N.carrier) :
    ∃ b : Bridge (M.extend P hG).carrier (N.extend Q hH).carrier θ (hullGen P K G),
      (∀ τ ∈ K, IsName P.P τ → b.map (val G τ) = val H (b₀.map τ)) ∧
      (∀ x ∈ K, b.map x = b₀.map x) := by
  have hsource := lift_pane b₀.source hP hPP hPL hP1 hPcc hG h1P
  have hθRegW := isRegularCardinalIn_of_mem_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega
    hQ.points hH
  have htarget : Size (N.extend Q hH).carrier θ :=
    ⟨subset_genericExtension Q hH.one_mem hQ.mem, hθRegW, h1Q ▸ hQ.large⟩
  have hmap_name {τ : ZFSet.{u}} (hτK : τ ∈ K) (hτN : IsName P.P τ) :
      IsName Q.P (b₀.map τ) := hQP ▸ b₀.name hPP hτK hτN
  have htransfer_raw (φ : ZFFormula) (τs : ℕ → ZFSet.{u})
      (hτK : ∀ i, τs i ∈ K) (hτN : ∀ i, IsName P.P (τs i)) :
      Realize (space (M.extend P hG).carrier θ) φ (val G ∘ τs) ↔
        Realize (space (N.extend Q hH).carrier θ) φ (fun i ↦ val H (b₀.map (τs i))) := by
    have hdir (ψ : ZFFormula) :
        Realize (space (M.extend P hG).carrier θ) ψ (val G ∘ τs) →
          Realize (space (N.extend Q hH).carrier θ) ψ (fun i ↦ val H (b₀.map (τs i))) := by
      intro hreal
      obtain ⟨p, hpG, hpK, hpF⟩ :=
        (truth_lemma_pane b₀.source hP hPP hPL hPcc hG ψ hτK hτN).mp hreal
      obtain ⟨χ, hχ⟩ := CaptureHull.formula ψ
      have hrP : Realize (space M.carrier θ) χ (args P p τs) :=
        (hχ P hP (b₀.source.member hpK) (fun i ↦ b₀.source.member (hτK i))).mpr hpF
      have hrQ : Realize (space N.carrier θ) χ (b₀.map ∘ args P p τs) :=
        (b₀.transfer χ (args P p τs) (fun i ↦ by
          rcases i with _ | _ | _ | k
          exacts [hPP, hPL, hpK, hτK k])).mp hrP
      have hcomp : b₀.map ∘ args P p τs = args Q (b₀.map p) (b₀.map ∘ τs) := by
        funext i; rcases i with _ | _ | _ | k <;> simp [args, hQP, hQL]
      rw [hcomp] at hrQ
      have hqF : ForcesInHTheta Q θ ψ (b₀.map p) (b₀.map ∘ τs) :=
        (hχ Q hQ (b₀.image hpK) (fun i ↦ b₀.image (hτK i))).mp hrQ
      have hqH : b₀.map p ∈ H := (hagree p (hG.subset hpG) hpK).mp hpG
      exact (truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power hH ψ
        (fun i ↦ b₀.image (hτK i)) (fun i ↦ hmap_name (hτK i) (hτN i))).mpr
        ⟨b₀.map p, hqH, hqF⟩
    refine ⟨hdir φ, fun hr ↦ ?_⟩
    by_contra hnot
    exact (hdir (.not φ) hnot) hr
  classical
  let map' (x : ZFSet.{u}) : ZFSet.{u} :=
    if hx : ∃ τ ∈ K, IsName P.P τ ∧ val G τ = x then val H (b₀.map hx.choose) else ∅
  have hmap_val {τ : ZFSet.{u}} (hτK : τ ∈ K) (hτN : IsName P.P τ) :
      map' (val G τ) = val H (b₀.map τ) := by
    have hx : ∃ σ ∈ K, IsName P.P σ ∧ val G σ = val G τ := ⟨τ, hτK, hτN, rfl⟩
    change (if h : ∃ σ ∈ K, IsName P.P σ ∧ val G σ = val G τ then val H (b₀.map h.choose) else ∅) =
      val H (b₀.map τ)
    rw [dite_eq_left hx]
    have hσK := hx.choose_spec.1
    have hσN := hx.choose_spec.2.1
    have hσV := hx.choose_spec.2.2
    have heq := (htransfer_raw (.eq 0 1) (fun | 0 => hx.choose | _ => τ)
      (fun i ↦ by cases i <;> [exact hσK; exact hτK])
      (fun i ↦ by cases i <;> [exact hσN; exact hτN])).mp hσV
    exact heq
  have hmap_base {x : ZFSet.{u}} (hxK : x ∈ K) : map' x = b₀.map x := by
    have hc := hmap_val (b₀.source.check_mem hP1 hxK) (isName_check P.one_mem_P x)
    rw [val_check hG.one_mem x, b₀.check_eq hP1 hxK, hQ1, val_check hH.one_mem] at hc
    exact hc
  refine ⟨⟨hsource, htarget, map', ?_, ?_, ?_, ?_, ?_⟩, @hmap_val, @hmap_base⟩
  · intro x hx
    obtain ⟨τ, hτK, hτN, rfl⟩ := mem_hullGen.mp hx
    rw [hmap_val hτK hτN]
    exact val_mem_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.points hH
      (b₀.image hτK) (hmap_name hτK hτN)
  · intro φ ρ hρ
    let τs : ℕ → ZFSet.{u} := fun i ↦ (mem_hullGen.mp (hρ i)).choose
    have hτsK : ∀ i, τs i ∈ K := fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.1
    have hτsN : ∀ i, IsName P.P (τs i) := fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.2.1
    have hτsV : val G ∘ τs = ρ := funext fun i ↦ (mem_hullGen.mp (hρ i)).choose_spec.2.2
    have hmapV : map' ∘ val G ∘ τs = fun i ↦ val H (b₀.map (τs i)) := funext fun i ↦ by
      simp only [Function.comp_apply, hmap_val (hτsK i) (hτsN i)]
    rw [← hτsV, hmapV]
    exact htransfer_raw φ τs hτsK hτsN
  · rw [h1P, h1Q, b₀.first]
  · rw [h1P, hmap_base b₀.source.first, b₀.first_fix]
  · intro x hx
    rw [h1P] at hx
    rw [hmap_base (b₀.source.all hx), b₀.fixed hx]

end TopologyByExample.Forcing.CaptureFinal
