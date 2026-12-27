/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth
import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Genericity relative to an elementary submodel

Defines `IsElemGeneric P K G` for any elementary submodel `K ≺ H(θ)^V` (countable or
uncountable `Pane`), proves the ccc maximal-antichain criterion, `check_mem_model`,
`genericSubmodel_elem` (for arbitrary `ElemModel` via `IsNGenericIn`),
`genericSubmodel_inter_ground : K[G] ∩ V = K`, and generic lifting of `ElemBridge`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- Genericity of a filter `G` for `P` relative to an elementary submodel `K`. -/
structure IsElemGeneric {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (K : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop where
  /-- Every condition in `G` belongs to `P.P ∩ K`. -/
  subset : ∀ p ∈ G, p ∈ P.P ∧ p ∈ K
  /-- The top condition belongs to `G`. -/
  one_mem : P.one ∈ G
  /-- Upward closure inside `P.P ∩ K`. -/
  upward : ∀ {p q}, p ∈ G → q ∈ P.P → q ∈ K → P.Le p q → q ∈ G
  /-- Downward directedness inside `G`. -/
  directed : ∀ {p q}, p ∈ G → q ∈ G → ∃ r ∈ G, P.Le r p ∧ P.Le r q
  /-- Meets every dense subset of `P` belonging to `K`. -/
  meets_dense : ∀ E ∈ K, P.IsDense E → ∃ p ∈ G, p ∈ E

namespace IsElemGeneric

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {K : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem subset_P (hG : IsElemGeneric P K G) {p : ZFSet.{u}} (hp : p ∈ G) : p ∈ P.P :=
  (hG.subset p hp).1

theorem subset_K (hG : IsElemGeneric P K G) {p : ZFSet.{u}} (hp : p ∈ G) : p ∈ K :=
  (hG.subset p hp).2

theorem compat (hG : IsElemGeneric P K G) {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ G) :
    P.Compat p q :=
  let ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  ⟨r, hG.subset_P hr, hrp, hrq⟩

end IsElemGeneric

/-- Under `HasCCC V P`, every dense `E ∈ K` contains a countable maximal antichain `A ∈ K`
with `A ⊆ K` (works for any `ElemModel V θ K`, countable or `Pane`). -/
theorem exists_elem_maxAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} (hccc : HasCCC V P) {θ K E : ZFSet.{u}}
    (hK : ElemModel V θ K) (hPN : P.P ∈ K) (hLN : P.le ∈ K) (hEN : E ∈ K)
    (hEP : E ⊆ P.P) (hED : P.IsDense E) :
    ∃ A ∈ K, A ⊆ E ∧ A ⊆ K ∧ IsCountableIn V A ∧ P.IsMaxAntichain A := by
  obtain ⟨A, hAK, hAMax, hAE⟩ :=
    elemSubmodel_exists_maxAntichain_in hK.mem hK.regular hK.elem P hPN hLN hEN hEP hED
  have hAcnt : IsCountableIn V A := hccc A (hK.inside hAK) hAMax.1
  exact ⟨A, hAK, hAE, hK.countable_sub hAK hAcnt, hAcnt, hAMax⟩

/-- Under `HasCCC V P`, meeting every countable maximal antichain in `K` implies
`IsElemGeneric P K G`. -/
theorem isElemGeneric_of_meets_maxAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} (hccc : HasCCC V P) {θ K : ZFSet.{u}}
    (hK : ElemModel V θ K) (hPN : P.P ∈ K) (hLN : P.le ∈ K)
    {G : Set ZFSet.{u}}
    (hsub : ∀ p ∈ G, p ∈ P.P ∧ p ∈ K) (hone : P.one ∈ G)
    (hup : ∀ {p q}, p ∈ G → q ∈ P.P → q ∈ K → P.Le p q → q ∈ G)
    (hdir : ∀ {p q}, p ∈ G → q ∈ G → ∃ r ∈ G, P.Le r p ∧ P.Le r q)
    (hmeet : ∀ A ∈ K, A ⊆ K → IsCountableIn V A → P.IsMaxAntichain A → ∃ a ∈ G, a ∈ A) :
    IsElemGeneric P K G :=
  ⟨hsub, hone, hup, hdir, fun D hDK hDD ↦ by
    have hIK : ZFSet.sep (· ∈ D) P.P ∈ K :=
      hK.sep (PureDelta0.mem 0 1) [D] (by simp [hDK]) hPN (fun _ _ ↦ Iff.rfl)
    have hID : P.IsDense (ZFSet.sep (· ∈ D) P.P) := fun r hr ↦
      let ⟨d, hd, hdr⟩ := hDD r hr; ⟨d, ZFSet.mem_sep.mpr ⟨hdr.mem_left, hd⟩, hdr⟩
    obtain ⟨A, hAK, hAI, hAsubK, hAcnt, hAMax⟩ :=
      exists_elem_maxAntichain hccc hK hPN hLN hIK ZFSet.sep_subset hID
    obtain ⟨a, haG, haA⟩ := hmeet A hAK hAsubK hAcnt hAMax
    exact ⟨a, haG, (ZFSet.mem_sep.mp (hAI haA)).2⟩⟩

private theorem decide_pair_dense_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {θ K p q : ZFSet.{u}} (hK : ElemModel V θ K)
    (hPN : P.P ∈ K) (hLN : P.le ∈ K) (hpK : p ∈ K) (hqK : q ∈ K) :
    let E := ZFSet.sep (fun r ↦ (P.Le r p ∧ P.Le r q) ∨ ¬ P.Compat r p ∨ ¬ P.Compat r q) P.P
    E ∈ K ∧ P.IsDense E := by
  refine ⟨?_, fun r hr ↦ ?_⟩
  · unfold ForcingPoset.Compat ForcingPoset.Le
    elem_sep_mem
  by_cases h1 : P.Compat r p
  · obtain ⟨u, huP, hur, hup⟩ := h1
    by_cases h2 : P.Compat u q
    · obtain ⟨v, hvP, hvu, hvq⟩ := h2
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl ⟨hvu.trans hup, hvq⟩⟩, hvu.trans hur⟩
    · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr (.inr h2)⟩, hur⟩
  · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, P.le_refl r hr⟩

/-- An upward closed family in the submodel which meets its dense sets and consists of
pairwise compatible conditions is already generic. Applying density to the set deciding
two conditions produces a lower bound in the family itself. -/
theorem IsElemGeneric.of_compatible {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {θ K : ZFSet.{u}} {G : Set ZFSet.{u}} (hK : ElemModel V θ K)
    (hP : P.P ∈ K) (hl : P.le ∈ K) (hsub : ∀ p ∈ G, p ∈ P.P ∧ p ∈ K) (hone : P.one ∈ G)
    (hup : ∀ {p q}, p ∈ G → q ∈ P.P → q ∈ K → P.Le p q → q ∈ G)
    (hcompat : ∀ {p q}, p ∈ G → q ∈ G → P.Compat p q)
    (hhit : ∀ D ∈ K, P.IsDense D → ∃ p ∈ G, p ∈ D) : IsElemGeneric P K G := by
  refine ⟨hsub, hone, hup, fun {p q} hp hq ↦ ?_, hhit⟩
  obtain ⟨hk, hd⟩ := decide_pair_dense_mem hK hP hl (hsub p hp).2 (hsub q hq).2
  obtain ⟨a, ha, haD⟩ := hhit _ hk hd
  rcases (ZFSet.mem_sep.mp haD).2 with ⟨hap, haq⟩ | hno | hno
  · exact ⟨a, ha, hap, haq⟩
  · exact (hno (hcompat ha hp)).elim
  · exact (hno (hcompat ha hq)).elim

/-- Common directedness helper when `G` meets `E ∩ K` for every dense `E ∈ K`. -/
private theorem isElemGeneric_of_meets_inter {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {θ K : ZFSet.{u}} (hK : ElemModel V θ K)
    (hPN : P.P ∈ K) (hLN : P.le ∈ K) (h1K : P.one ∈ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hhit : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ a ∈ G, a ∈ D ∧ a ∈ K) :
    IsElemGeneric P K { p | p ∈ G ∧ p ∈ K } := by
  refine IsElemGeneric.of_compatible hK hPN hLN (fun _ hp ↦ ⟨hG.subset hp.1, hp.2⟩)
    ⟨hG.one_mem, h1K⟩ (fun hp hqP hqK hle ↦ ⟨hG.upward hp.1 hqP hle, hqK⟩) ?_ ?_
  · intro p q hp hq
    obtain ⟨a, ha, hap, haq⟩ := hG.directed hp.1 hq.1
    exact ⟨a, hG.subset ha, hap, haq⟩
  · intro D hDK hDD
    have hIK : ZFSet.sep (· ∈ D) P.P ∈ K :=
      hK.sep (PureDelta0.mem 0 1) [D] (by simp [hDK]) hPN (fun _ _ ↦ Iff.rfl)
    have hID : P.IsDense (ZFSet.sep (· ∈ D) P.P) := fun r hr ↦
      let ⟨d, hd, hdr⟩ := hDD r hr; ⟨d, ZFSet.mem_sep.mpr ⟨hdr.mem_left, hd⟩, hdr⟩
    obtain ⟨a, haG, haI, haK⟩ := hhit _ hIK ZFSet.sep_subset hID
    exact ⟨a, ⟨haG, haK⟩, (ZFSet.mem_sep.mp haI).2⟩

/-- Intersecting a `V`-generic filter on a ccc poset with `K ≺ H(θ)^V` is `K`-generic. -/
theorem isElemGeneric_inter_of_ccc {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} (hccc : HasCCC V P) {θ K : ZFSet.{u}}
    (hK : ElemModel V θ K) (hPN : P.P ∈ K) (hLN : P.le ∈ K) (h1K : P.one ∈ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsElemGeneric P K { p | p ∈ G ∧ p ∈ K } := by
  refine isElemGeneric_of_meets_inter hK hPN hLN h1K hG fun D hDK hDP hDD ↦ ?_
  obtain ⟨A, hAK, hAD, hAsubK, _, hAMax⟩ := exists_elem_maxAntichain hccc hK hPN hLN hDK hDP hDD
  let F := ZFSet.sep (fun r ↦ ∃ a ∈ A, P.Le r a) P.P
  have hFM : F ∈ V := sep_mem_of_definable
    ((Delta0Pred.bex_const trans (hK.inside hAK) (P.delta0_le 1 0)).toDefinable.of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) P.P_mem
  have hFD : P.IsDense F := fun r hr ↦
    let ⟨a, ha, u, huP, hur, hua⟩ := hAMax.2 r hr; ⟨u, ZFSet.mem_sep.mpr ⟨huP, a, ha, hua⟩, hur⟩
  obtain ⟨r₀, hr₀G, hr₀F⟩ := hG.meets_dense F hFM hFD
  obtain ⟨a, haA, hra⟩ := (ZFSet.mem_sep.mp hr₀F).2
  exact ⟨a, hG.upward hr₀G (hDP (hAD haA)) hra, hAD haA, hAsubK haA⟩

/-- If `q ∈ G` is `(K, P)`-generic, then `G ∩ K` is `K`-generic for `P`. -/
theorem isElemGeneric_of_isNGenericIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} {θ K q : ZFSet.{u}} (hK : ElemModel V θ K)
    (hPN : P.P ∈ K) (hLN : P.le ∈ K) (h1K : P.one ∈ K)
    (hqGen : IsNGenericIn V P K q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G) :
    IsElemGeneric P K { p | p ∈ G ∧ p ∈ K } :=
  isElemGeneric_of_meets_inter hK hPN hLN h1K hG fun D hDK hDP hDD ↦ by
    obtain ⟨a, haG, haDK⟩ :=
      generic_meets_dense_inter_submodel P hK.internal (hK.inside hDK) hDK hDP hDD hqGen hG hqG
    exact ⟨a, haG, (ZFSet.mem_inter.mp haDK).1, (ZFSet.mem_inter.mp haDK).2⟩

/-- Canonical check names of elements of `K` belong to `K` (when `P.one ∈ K`). -/
theorem check_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    {θ K y : ZFSet.{u}} (hK : ElemModel V θ K) (h1K : P.one ∈ K) (hyK : y ∈ K) :
    check P.one y ∈ K := by
  have hcH := check_mem_heredCardLtIn hK.mem hK.regular hK.omega (hK.member h1K) (hK.member hyK)
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck
  refine elemSubmodel_mem_of_unique_def hK.elem (φ := φ.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
    (ρ := fun | 0 => P.one | _ => y) (fun i ↦ by cases i <;> assumption) hcH fun z hzH ↦ ?_
  rw [realize_reindex]
  have hρH : ∀ i, (envCons z (fun | 0 => P.one | _ => y) ∘ fun | 0 => 1 | 1 => 2 | _ => 0) i ∈
      HThetaSpace V θ :=
    fun i ↦ by rcases i with _ | _ | _ <;> [exact hK.member h1K; exact hK.member hyK; exact hzH]
  rw [hφ (HThetaSpace V θ) (fun _ _ hu hv ↦ hK.down hu hv) _ hρH]
  change (∃ f ∈ HThetaSpace V θ, IsCheckApprox P.one f ∧ y ∈ dom f ∧ ZFSet.pair y z ∈ f) ↔ _
  constructor
  · rintro ⟨f, _, hf, hyD, hyz⟩
    exact (apply_eq_of_mem hf.1 hyz).symm.trans (hf.apply_eq hyD)
  · rintro rfl
    exact exists_checkApprox_mem_heredCardLtIn hK.mem hK.regular hK.omega
      (hK.member h1K) (hK.member hyK)

/-- `K[G]` preserves elementarity over `H(θ)^{M[G]}` for ANY `ElemModel` `K` (countable or `Pane`)
when `q ∈ G` is `(K, P)`-generic, `𝒫^M(P.P) ∈ H(θ)^M`, and `HThetaSize M[G] θ` holds. -/
theorem genericSubmodel_elem (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ K q : ZFSet.{u}} (hK : ElemModel M.carrier θ K)
    (hPowH : TransitiveModel.powersetIn M.carrier P.P ∈ HThetaSpace M.carrier θ)
    (hPN : P.P ∈ K) (hLN : P.le ∈ K)
    (hqGen : IsNGenericIn M.carrier P K q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (hSize' : HThetaSize (M.extend P hG).carrier θ) :
    ElemModel (M.extend P hG).carrier θ (genericSubmodel P K G) := by
  let MG := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend P hG).model
  have hHTrans := heredCardLtIn_isTransitive hK.mem hK.regular.1
  have hPH := hK.member hPN
  have hLH := hK.member hLN
  have hSub : genericSubmodel P K G ⊆ heredCardLtIn MG θ := fun x hx ↦ by
    obtain ⟨τ, hτK, hτName, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hx
    exact val_mem_heredCardLtIn M P hK.mem hK.regular hK.omega hPH hG (hK.member hτK) hτName
  have hTV : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ genericSubmodel P K G) →
      (Realize { z | z ∈ genericSubmodel P K G } φ ρ ↔
        Realize (HThetaSpace MG θ) φ ρ) := by
    intro φ; induction φ with
    | eq _ _ => intro _ _; exact Iff.rfl
    | mem _ _ => intro _ _; exact Iff.rfl
    | not φ ih => intro ρ hρ; simp only [realize_not, ih ρ hρ]
    | and φ₁ φ₂ ih₁ ih₂ => intro ρ hρ; simp only [realize_and, ih₁ ρ hρ, ih₂ ρ hρ]
    | ex φ ih =>
      intro ρ hρ; simp only [realize_ex, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨x, hxKG, hxR⟩
        exact ⟨x, hSub hxKG, (ih (envCons x ρ) fun i ↦ by
          cases i <;> [exact hxKG; exact hρ _]).mp hxR⟩
      · rintro ⟨x, hxH, hxR⟩
        have hPick (i) : ∃ τ ∈ K, IsName P.P τ ∧ val G τ = ρ i :=
          (mem_genericSubmodel_iff P hG.one_mem).mp (hρ i)
        let τs i := (hPick i).choose
        have hτsK i := (hPick i).choose_spec.1
        have hτsN i := (hPick i).choose_spec.2.1
        have hτsV : val G ∘ τs = ρ := funext fun i ↦ (hPick i).choose_spec.2.2
        have hτsH i := hK.member (hτsK i)
        have hτsM i := hK.inside (hτsK i)
        obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma_heredCardLtIn M P hK.mem hK.regular hK.omega
          hPowH hG (.ex φ) hτsH hτsN).mp ⟨x, hxH, hτsV.symm ▸ hxR⟩
        obtain ⟨ψNot, hψNot⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not (.ex φ))
        obtain ⟨ψPhi, hψPhi⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
        obtain ⟨φName, hφName⟩ := exists_formula_isName_heredCardLtIn (M := M.carrier)
        let shNot : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
        let shNm : ℕ → ℕ := fun | 0 => 2 | _ => 0
        let shPhi : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 0 | n + 4 => n + 4
        let params : ℕ → ZFSet.{u} := envCons P.P (envCons P.le τs)
        have hParK i : params i ∈ K := by
          rcases i with _ | _ | i <;> [exact hPN; exact hLN; exact hτsK i]
        let χ : ZFFormula := (ψNot.reindex shNot).or
          (.ex ((φName.reindex shNm).and (ψPhi.reindex shPhi)))
        let D := ZFSet.sep (fun r ↦ ForcesInHTheta P θ (.not (.ex φ)) r τs ∨
          ∃ σ ∈ HThetaSpace M.carrier θ, IsName P.P σ ∧
            ForcesInHTheta P θ φ r (envCons σ τs)) P.P
        have hχ_iff (r) (hrH : r ∈ HThetaSpace M.carrier θ) :
            (ForcesInHTheta P θ (.not (.ex φ)) r τs ∨
              ∃ σ ∈ HThetaSpace M.carrier θ, IsName P.P σ ∧
                ForcesInHTheta P θ φ r (envCons σ τs)) ↔
            Realize (HThetaSpace M.carrier θ) χ (envCons r params) := by
          simp only [χ, realize_or, realize_ex, realize_and, realize_reindex, Set.mem_ofPred_eq]
          have c1 : envCons r params ∘ shNot = envCons P.P (envCons P.le (envCons r τs)) := by
            funext k; rcases k with _ | _ | _ | k <;> rfl
          rw [c1, hψNot hK.mem hK.regular hK.omega P hPowH hLH hrH hτsH]
          refine or_congr_right (exists_congr fun σ ↦ and_congr_right fun hσH ↦ ?_)
          have c2 : envCons σ (envCons r params) ∘ shPhi =
              envCons P.P (envCons P.le (envCons r (envCons σ τs))) := by
            funext k; rcases k with _ | _ | _ | _ | k <;> rfl
          rw [c2, hψPhi hK.mem hK.regular hK.omega P hPowH hLH hrH
            (fun i ↦ by cases i <;> [exact hσH; exact hτsH _])]
          exact and_congr_left fun _ ↦ (hφName hK.mem hK.regular hK.omega hPH hσH _ rfl rfl
            fun k ↦ by rcases k with _ | _ <;> [exact hPH; exact hσH]).symm
        have hDM : D ∈ M.carrier := by
          obtain ⟨ψ, ηs, hηs, hψ⟩ := definable_forcesInHTheta P hK.mem φ
          have hF2 : Definable2 M.carrier (fun r σ ↦ ForcesInHTheta P θ φ r (envCons σ τs)) :=
            ⟨ψ.reindex (fun n ↦
              if n = 0 then 0 else if n = 2 then 2
              else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
              else 2 * (2 * (n / 2) + 1) + 1),
              interleave τs ηs, interleave_mem hτsM hηs, fun η hη ↦ by
                rw [realize_reindex]
                have hcomp : interleave η (interleave τs ηs) ∘ (fun n ↦
                    if n = 0 then 0 else if n = 2 then 2
                    else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
                    else 2 * (2 * (n / 2) + 1) + 1) =
                    interleave (envCons (η 0) (envCons (η 1) τs)) ηs := by
                  funext n; rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
                  · rcases k with _ | _ | m
                    · simp [interleave]
                    · simp [interleave]
                    · have h1 : 2 * (m + 2) ≠ 0 := by omega
                      have h2 : 2 * (m + 2) ≠ 2 := by omega
                      have h3 : (2 * (m + 2)) % 2 = 0 := by omega
                      simp [h1, h2, h3, interleave_odd, interleave_even]
                  · have h2 : 2 * k + 1 ≠ 2 := by omega
                    have h4 : (2 * k + 1) / 2 = k := by omega
                    simp [h2, h4, interleave_odd]
                rw [hcomp]
                exact hψ (envCons (η 0) (envCons (η 1) τs))
                  (fun i ↦ by rcases i with _ | _ | i <;> [exact hη 0; exact hη 1; exact hτsM i])⟩
          exact sep_mem_of_definable
            (((definable1_forcesInHTheta P hK.mem (.not (.ex φ)) hτsM).or
              ((DefinablePred.bex_const trans hK.space_mem
                ((definable1_isName P.P_mem).and
                  (hF2.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ by
                simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl)).of_iff
              fun _ _ ↦ Iff.rfl) P.P_mem
        have hDK : D ∈ K := elemSubmodel_sep_mem hK.elem hHTrans hParK hPN
          (hK.subset hDM hPH ZFSet.sep_subset) ZFSet.sep_subset fun r hrP ↦ by
            rw [ZFSet.mem_sep, and_iff_right hrP, hχ_iff r (hHTrans _ hPH hrP)]
        have hDD : P.IsDense D := fun u huP ↦ by
          by_cases h : ∃ v ∈ P.P, P.Le v u ∧ ForcesInHTheta P θ (.ex φ) v τs
          · obtain ⟨v, hvP, hvu, hvF⟩ := h
            obtain ⟨r, hrP, hrv, σ, hσH, hσN, hrF⟩ := hvF.2 v hvP (P.le_refl v hvP)
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inr ⟨σ, hσH, hσN, hrF⟩⟩, hrv.trans hvu⟩
          · push Not at h
            exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inl ⟨huP, h⟩⟩, P.le_refl u huP⟩
        obtain ⟨r, hrG, hrDK⟩ := generic_meets_dense_inter_submodel P hK.internal hDM hDK
          ZFSet.sep_subset hDD hqGen hG hqG
        obtain ⟨hrD, hrK⟩ := ZFSet.mem_inter.mp hrDK
        rcases (ZFSet.mem_sep.mp hrD).2 with hrNot | ⟨σ₀, hσ₀H, hσ₀N, hrF₀⟩
        · obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
          exact (hrNot.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)).elim
        · have hrH := hK.member hrK
          have c2 (s) : envCons s (envCons r params) ∘ shPhi =
              envCons P.P (envCons P.le (envCons r (envCons s τs))) := by
            funext k; rcases k with _ | _ | _ | _ | k <;> rfl
          obtain ⟨σ, hσK, hσR⟩ := elemSubmodel_witness hK.elem
            (φ := (φName.reindex shNm).and (ψPhi.reindex shPhi)) (ρ := envCons r params)
            (fun i ↦ by cases i <;> [exact hrK; exact hParK _])
            ⟨σ₀, hσ₀H, by
              rw [realize_and, realize_reindex, realize_reindex, c2]
              exact ⟨(hφName hK.mem hK.regular hK.omega hPH hσ₀H _ rfl rfl fun k ↦ by
                  rcases k with _ | _ <;> [exact hPH; exact hσ₀H]).mpr hσ₀N,
                (hψPhi hK.mem hK.regular hK.omega P hPowH hLH hrH
                  (fun i ↦ by cases i <;> [exact hσ₀H; exact hτsH _])).mpr hrF₀⟩⟩
          rw [realize_and, realize_reindex, realize_reindex, c2]
            at hσR
          have hσN : IsName P.P σ := (hφName hK.mem hK.regular hK.omega hPH (hK.member hσK)
            _ rfl rfl fun k ↦ by rcases k with _ | _ <;> [exact hPH; exact hK.member hσK]).mp hσR.1
          have hrF := (hψPhi hK.mem hK.regular hK.omega P hPowH hLH hrH
            (fun i ↦ by cases i <;> [exact hK.member hσK; exact hτsH _])).mp hσR.2
          have hvalR := (truth_lemma_heredCardLtIn M P hK.mem hK.regular hK.omega
            hPowH hG φ (fun i ↦ by cases i <;> [exact hK.member hσK; exact hτsH _])
            (fun i ↦ by cases i <;> [exact hσN; exact hτsN _])).mpr ⟨r, hrG, hrF⟩
          have he : val G ∘ envCons σ τs = envCons (val G σ) ρ := by
            funext i; cases i <;> [rfl; exact congrFun hτsV _]
          rw [he] at hvalR
          have hyKG : val G σ ∈ genericSubmodel P K G :=
            (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσK, hσN, rfl⟩
          exact ⟨val G σ, hyKG, (ih (envCons (val G σ) ρ) fun i ↦ by
            cases i <;> [exact hyKG; exact hρ _]).mpr hvalR⟩
  exact ⟨hSize', genericSubmodel_mem P hK.internal hG, ⟨hSub, hTV⟩,
    ⟨∅, (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨∅, hK.empty, isName_empty P.P, val_empty G⟩⟩⟩

end TopologyByExample.Forcing.Elementary
