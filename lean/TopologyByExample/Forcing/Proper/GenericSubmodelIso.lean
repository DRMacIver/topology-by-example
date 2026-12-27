/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Extensions of isomorphic submodels

Let `h` be an isomorphism of two countable elementary submodels of `H(θ)` which fixes the poset, and
let the filter contain a condition generic for both submodels. If `h` respects membership of
conditions in the filter, then it preserves equality and membership of the values of names.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericHTheta

/-- An `∈`-isomorphism between two sets `N₁, N₂`. -/
def IsMemIso (N₁ N₂ h : ZFSet.{u}) : Prop :=
  IsBijection N₁ N₂ h ∧
  ∀ x ∈ N₁, ∀ y ∈ N₁, x ∈ y ↔ apply h x ∈ apply h y

/-- An `∈`-isomorphism preserves `Realize` of any `ZFFormula`. -/
theorem IsMemIso.realize_iff {N₁ N₂ h : ZFSet.{u}} (hIso : IsMemIso N₁ N₂ h)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ N₁) :
    Realize { z | z ∈ N₁ } φ ρ ↔ Realize { z | z ∈ N₂ } φ (fun i => apply h (ρ i)) := by
  have hFn := isFunction_of_isFunc hIso.1.1.1
  have hDom := dom_eq_of_isFunc hIso.1.1.1
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hInj : ∀ x ∈ N₁, ∀ y ∈ N₁, apply h x = apply h y → x = y := fun x hx y hy heq =>
    hIso.1.1.2 x hx y hy (apply h y) (hAppMem y hy)
      (heq ▸ pair_apply_mem hFn (hDom.symm ▸ hx)) (pair_apply_mem hFn (hDom.symm ▸ hy))
  induction φ generalizing ρ with
  | eq i j =>
    simp only [realize_eq]
    exact ⟨fun heq => by rw [heq], fun heq => hInj _ (hρ i) _ (hρ j) heq⟩
  | mem i j =>
    simp only [realize_mem]
    exact hIso.2 _ (hρ i) _ (hρ j)
  | not φ ih =>
    simp only [realize_not, ih ρ hρ]
  | and φ₁ φ₂ ih₁ ih₂ =>
    simp only [realize_and, ih₁ ρ hρ, ih₂ ρ hρ]
  | ex φ ih =>
    simp only [realize_ex, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, hxN₁, hxReal⟩
      refine ⟨apply h x, hAppMem x hxN₁, ?_⟩
      have hComp : envCons (apply h x) (fun i => apply h (ρ i)) =
          fun i => apply h (envCons x ρ i) := by funext i; cases i <;> rfl
      rw [hComp]
      exact (ih (envCons x ρ) fun i => by cases i <;> [exact hxN₁; exact hρ _]).mp hxReal
    · rintro ⟨y, hyN₂, hyReal⟩
      obtain ⟨x, hxN₁, hxy⟩ := hIso.1.2.2 y hyN₂
      have hyEq : y = apply h x := (apply_eq_of_mem hFn hxy).symm
      subst hyEq
      refine ⟨x, hxN₁, (ih (envCons x ρ) fun i => by cases i <;> [exact hxN₁; exact hρ _]).mpr ?_⟩
      have hComp : (fun i => apply h (envCons x ρ i)) =
          envCons (apply h x) (fun i => apply h (ρ i)) := by funext i; cases i <;> rfl
      rwa [hComp]

/-- Let `h : N₁ ≅ N₂` fix `poset.P` and `poset.le`, and let `q ∈ G` be both `(N₁, poset)`- and
`(N₂, poset)`-generic. If `u ∈ G ↔ h(u) ∈ G` for all `u ∈ poset.P ∩ N₁`, then `h` maps `poset`-names
in `N₁` to `poset`-names, and `val G τ ↦ val G (h τ)` preserves `=` and `∈` on their values. -/
theorem genericSubmodel_iso_eq_and_mem (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ N₁ N₂ h q : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h)
    (hPN₁ : poset.P ∈ N₁) (hLeN₁ : poset.le ∈ N₁)
    (hhP : apply h poset.P = poset.P) (hhLe : apply h poset.le = poset.le)
    (hqGen₁ : IsNGenericIn M.carrier poset N₁ q) (hqGen₂ : IsNGenericIn M.carrier poset N₂ q)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hqG : q ∈ G)
    (hAgree : ∀ u ∈ poset.P, u ∈ N₁ → (u ∈ G ↔ apply h u ∈ G)) :
    (∀ τ ∈ N₁, IsName poset.P τ → IsName poset.P (apply h τ)) ∧
    (∀ τ₁ ∈ N₁, ∀ τ₂ ∈ N₁, IsName poset.P τ₁ → IsName poset.P τ₂ →
      (val G τ₁ = val G τ₂ ↔ val G (apply h τ₁) = val G (apply h τ₂)) ∧
      (val G τ₁ ∈ val G τ₂ ↔ val G (apply h τ₁) ∈ val G (apply h τ₂))) := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ := hEl₁.2.2.1 hPN₁
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ := hEl₁.2.2.1 hLeN₁
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hPN₂ : poset.P ∈ N₂ := hhP ▸ hAppMem poset.P hPN₁
  have hLeN₂ : poset.le ∈ N₂ := hhLe ▸ hAppMem poset.le hLeN₁
  -- Step 1: `h` preserves `IsName poset.P`!
  obtain ⟨φName, hφName⟩ := exists_formula_isName_heredCardLtIn (M := M.carrier)
  have hPresName : ∀ τ ∈ N₁, IsName poset.P τ → IsName poset.P (apply h τ) := by
    intro τ hτN₁ hτN
    let ρ : ℕ → ZFSet.{u} := fun | 0 => poset.P | _ => τ
    have hρN₁ : ∀ i, ρ i ∈ N₁ := fun i => by cases i <;> [exact hPN₁; exact hτN₁]
    have hR1 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φName ρ :=
      (hφName hθM hθReg hWθ hPH (hEl₁.2.2.1 hτN₁) ρ rfl rfl fun i => hEl₁.2.2.1 (hρN₁ i)).mpr hτN
    have hR2 : Realize { z | z ∈ N₂ } φName (fun i => apply h (ρ i)) :=
      (hIso.realize_iff φName ρ hρN₁).mp ((hEl₁.2.2.2 φName ρ hρN₁).mpr hR1)
    have hR2H : Realize { z | z ∈ heredCardLtIn M.carrier θ } φName (fun i => apply h (ρ i)) :=
      (hEl₂.2.2.2 φName (fun i => apply h (ρ i)) fun i => hAppMem _ (hρN₁ i)).mp hR2
    exact (hφName hθM hθReg hWθ hPH (hEl₂.2.2.1 (hAppMem τ hτN₁)) _ hhP rfl
      fun i => hEl₂.2.2.1 (hAppMem _ (hρN₁ i))).mp hR2H
  -- Helper: `val G τ₁ = val G τ₂ ↔ ∃ u ∈ G ∩ N, ForcesEq poset u τ₁ τ₂` for `(N, poset)`-generic!
  have hTruthInN : ∀ (N : ZFSet.{u}),
      IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
      poset.P ∈ N → poset.le ∈ N → IsNGenericIn M.carrier poset N q →
      ∀ (φ : ZFFormula), (φ = .eq 0 1 ∨ φ = .mem 0 1) →
      ∀ τ₁ ∈ N, ∀ τ₂ ∈ N, IsName poset.P τ₁ → IsName poset.P τ₂ →
      (Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G τ₁ | _ => val G τ₂) ↔
        ∃ u ∈ poset.P, u ∈ G ∧ u ∈ N ∧
          ForcesInHTheta poset θ φ u (fun | 0 => τ₁ | _ => τ₂)) := by
    intro N hEl hPN hLeN hqGen φ _ τ₁ hτ₁N τ₂ hτ₂N hτ₁Name hτ₂Name
    let ρ : ℕ → ZFSet.{u} := fun | 0 => τ₁ | _ => τ₂
    have hρN : ∀ i, ρ i ∈ N := fun i => by cases i <;> [exact hτ₁N; exact hτ₂N]
    have hρH : ∀ i, ρ i ∈ heredCardLtIn M.carrier θ := fun i => hEl.2.2.1 (hρN i)
    have hρName : ∀ i, IsName poset.P (ρ i) := fun i => by
      cases i <;> [exact hτ₁Name; exact hτ₂Name]
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i => ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
    have hComp : (fun | 0 => val G τ₁ | _ => val G τ₂) = val G ∘ ρ := by
      funext i; cases i <;> rfl
    rw [hComp, truth_lemma_heredCardLtIn M poset hθM hθReg hWθ hPowH hG φ hρH hρName]
    constructor
    · rintro ⟨p₀, hp₀G, hp₀F⟩
      let D := ZFSet.sep (fun r => ForcesInHTheta poset θ φ r ρ ∨
          ForcesInHTheta poset θ (.not φ) r ρ) poset.P
      have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        (((definable1_forcesInHTheta poset hθM φ hρM).or
          (definable1_forcesInHTheta poset hθM (.not φ) hρM)).of_iff fun _ _ => Iff.rfl) poset.P_mem
      have hDH : D ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM hPH ZFSet.sep_subset
      obtain ⟨ψ1, hψ1⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
      obtain ⟨ψ2, hψ2⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not φ)
      let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
      let params : ℕ → ZFSet.{u} := envCons poset.P (envCons poset.le ρ)
      have hParamsN : ∀ i, params i ∈ N := fun i => by
        rcases i with _ | _ | i <;> [exact hPN; exact hLeN; exact hρN i]
      have hDN : D ∈ N := by
        refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := (ψ1.reindex sh).or (ψ2.reindex sh))
          hParamsN hPN hDH ZFSet.sep_subset fun r hrP => ?_
        have hrH := hHTrans _ hPH hrP
        have hC : envCons r params ∘ sh = envCons poset.P (envCons poset.le (envCons r ρ)) := by
          funext k; rcases k with _ | _ | _ | k <;> rfl
        rw [ZFSet.mem_sep, and_iff_right hrP, realize_or, realize_reindex, realize_reindex, hC,
          hψ1 hθM hθReg hWθ poset hPowH hLeH hrH hρH,
          hψ2 hθM hθReg hWθ poset hPowH hLeH hrH hρH]
      have hDDense : poset.IsDense D := fun u huP => by
        by_cases h : ∃ v ∈ poset.P, poset.Le v u ∧ ForcesInHTheta poset θ φ v ρ
        · obtain ⟨v, hvP, hvu, hvF⟩ := h
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl hvF⟩, hvu⟩
        · push Not at h
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨huP, h⟩⟩, poset.le_refl u huP⟩
      obtain ⟨r, hrG, hrDN⟩ := generic_meets_dense_inter_submodel poset hEl.1 hDM hDN
        ZFSet.sep_subset hDDense hqGen hG hqG
      obtain ⟨hrD, hrN⟩ := ZFSet.mem_inter.mp hrDN
      have hrP : r ∈ poset.P := ZFSet.sep_subset hrD
      rcases (ZFSet.mem_sep.mp hrD).2 with hrF | hrNot
      · exact ⟨r, hrP, hrG, hrN, hrF⟩
      · exfalso
        obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
        exact hrNot.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)
    · rintro ⟨u, _, huG, _, huF⟩; exact ⟨u, huG, huF⟩
  refine ⟨hPresName, fun τ₁ hτ₁N₁ τ₂ hτ₂N₁ hτ₁Name hτ₂Name => ?_⟩
  have hOne : ∀ φ : ZFFormula, (φ = .eq 0 1 ∨ φ = .mem 0 1) →
      (Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G τ₁ | _ => val G τ₂) ↔
       Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G (apply h τ₁) | _ => val G (apply h τ₂))) := by
    intro φ hφForm
    rw [hTruthInN N₁ hEl₁ hPN₁ hLeN₁ hqGen₁ φ hφForm τ₁ hτ₁N₁ τ₂ hτ₂N₁ hτ₁Name hτ₂Name,
      hTruthInN N₂ hEl₂ hPN₂ hLeN₂ hqGen₂ φ hφForm (apply h τ₁) (hAppMem τ₁ hτ₁N₁)
        (apply h τ₂) (hAppMem τ₂ hτ₂N₁) (hPresName τ₁ hτ₁N₁ hτ₁Name)
        (hPresName τ₂ hτ₂N₁ hτ₂Name)]
    obtain ⟨ψ, hψ⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
    have hPresF : ∀ u ∈ N₁, u ∈ poset.P →
        (ForcesInHTheta poset θ φ u (fun | 0 => τ₁ | _ => τ₂) ↔
         ForcesInHTheta poset θ φ (apply h u)
           (fun | 0 => apply h τ₁ | _ => apply h τ₂)) := by
      intro u huN₁ _
      let ρ₁ : ℕ → ZFSet.{u} :=
        envCons poset.P (envCons poset.le (envCons u (fun | 0 => τ₁ | _ => τ₂)))
      have hρ₁N : ∀ i, ρ₁ i ∈ N₁ := fun i => by
        rcases i with _ | _ | _ | _ | _ <;> assumption
      have hComp : (fun i => apply h (ρ₁ i)) =
          envCons poset.P (envCons poset.le (envCons (apply h u)
            (fun | 0 => apply h τ₁ | _ => apply h τ₂))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [ρ₁, hhP, hhLe]
      rw [← hψ hθM hθReg hWθ poset hPowH hLeH (hEl₁.2.2.1 huN₁)
            (fun i => by cases i <;> [exact hEl₁.2.2.1 hτ₁N₁; exact hEl₁.2.2.1 hτ₂N₁]),
        ← hEl₁.2.2.2 ψ ρ₁ hρ₁N, hIso.realize_iff ψ ρ₁ hρ₁N, hComp,
        hEl₂.2.2.2 ψ _ (fun i => by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hPN₂ | exact hLeN₂ | exact hAppMem _ huN₁ |
            exact hAppMem _ hτ₁N₁ | exact hAppMem _ hτ₂N₁),
        hψ hθM hθReg hWθ poset hPowH hLeH (hEl₂.2.2.1 (hAppMem u huN₁))
            (fun i => by cases i <;> [exact hEl₂.2.2.1 (hAppMem _ hτ₁N₁);
              exact hEl₂.2.2.1 (hAppMem _ hτ₂N₁)])]
    constructor
    · rintro ⟨u, huP, huG, huN₁, huF⟩
      have hhuP : apply h u ∈ poset.P := hhP ▸ (hIso.2 u huN₁ poset.P hPN₁).mp huP
      exact ⟨apply h u, hhuP, (hAgree u huP huN₁).mp huG, hAppMem u huN₁,
        (hPresF u huN₁ huP).mp huF⟩
    · rintro ⟨v, hvP, hvG, hvN₂, hvF⟩
      obtain ⟨u, huN₁, huv⟩ := hIso.1.2.2 v hvN₂
      have hvEq : v = apply h u := (apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) huv).symm
      subst hvEq
      have huP : u ∈ poset.P := (hIso.2 u huN₁ poset.P hPN₁).mpr (hhP.symm ▸ hvP)
      exact ⟨u, huP, (hAgree u huP huN₁).mpr hvG, huN₁, (hPresF u huN₁ huP).mpr hvF⟩
  exact ⟨by simpa only [realize_eq] using hOne (.eq 0 1) (Or.inl rfl),
    by simpa only [realize_mem] using hOne (.mem 0 1) (Or.inr rfl)⟩

end GenericHTheta

end TopologyByExample.Forcing
