/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.Unpredictable.GoodModel

/-!
# Isomorphisms of generic submodels from equal traces

Let `G` and `G'` be two generic filters for the same poset with the same generic extension, and
let `K` be a countable elementary submodel of the ground model such that `G` contains a
`K`-generic condition. If `G` and `G'` contain the same conditions of `K`, then
`val G τ ↦ val G' τ` is an isomorphism between the submodels `K[G]` and `K[G']`, and it belongs
to the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {θ K q : ZFSet.{u}} {G G' : Set ZFSet.{u}}

/-- A generic filter which contains a generic condition for a submodel meets each dense set of
the submodel inside it. -/
theorem meets_of_condition (H : Model M.carrier θ K) (hG : IsGeneric P G)
    (hq : q ∈ G) (hg : IsNGenericIn M.carrier P K q) {D : ZFSet.{u}} (hD : D ∈ K) (hs : D ⊆ P.P)
    (hd : P.IsDense D) : ∃ d ∈ D, d ∈ K ∧ d ∈ G := by
  have := M.model
  obtain ⟨d, hdG, hd'⟩ := generic_meets_dense_inter_submodel P H.elem.1 (H.trans hD) hD hs hd hg
    hG hq
  exact ⟨d, (ZFSet.mem_inter.mp hd').1, (ZFSet.mem_inter.mp hd').2, hdG⟩

/-- A statement about values of names in a submodel is forced by a condition of the filter in the
submodel. -/
theorem truth_in_model (H : Model M.carrier θ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : P.P ∈ K) (hL : P.le ∈ K)
    (hG : IsGeneric P G) (hq : q ∈ G) (hg : IsNGenericIn M.carrier P K q) (φ : ZFFormula)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K) (hn : ∀ i, IsName P.P (ρ i)) :
    Realize {z | z ∈ heredCardLtIn (M.extend P hG).carrier θ} φ (val G ∘ ρ) ↔
      ∃ u ∈ K, u ∈ P.P ∧ u ∈ G ∧ ForcesInHTheta P θ φ u ρ := by
  have := M.model
  have hEl := H.elem
  have hHTrans := heredCardLtIn_isTransitive H.mem H.regular.1
  have hPH := hEl.2.2.1 hP
  have hLH := hEl.2.2.1 hL
  have hρH (i) := hEl.2.2.1 (hρ i)
  have hρM (i) : ρ i ∈ M.carrier := H.trans (hρ i)
  rw [truth_lemma_heredCardLtIn M P H.mem H.regular H.omega hpow hG φ hρH hn]
  constructor
  · rintro ⟨p, hp, hpF⟩
    let D := ZFSet.sep (fun r ↦ ForcesInHTheta P θ φ r ρ ∨ ForcesInHTheta P θ (.not φ) r ρ) P.P
    have hDM : D ∈ M.carrier := sep_mem_of_definable
      (((definable1_forcesInHTheta P H.mem φ hρM).or
        (definable1_forcesInHTheta P H.mem (.not φ) hρM)).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    have hDH := subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 hDM hPH ZFSet.sep_subset
    obtain ⟨ψ₁, h₁⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
    obtain ⟨ψ₂, h₂⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not φ)
    let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
    let ps : ℕ → ZFSet.{u} := envCons P.P (envCons P.le ρ)
    have hps (i) : ps i ∈ K := by
      rcases i with _ | _ | i
      exacts [hP, hL, hρ i]
    have hDK : D ∈ K := by
      refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := (ψ₁.reindex sh).or (ψ₂.reindex sh))
        hps hP hDH ZFSet.sep_subset fun r hr ↦ ?_
      have hrH := hHTrans _ hPH hr
      have hC : envCons r ps ∘ sh = envCons P.P (envCons P.le (envCons r ρ)) := by
        funext k; rcases k with _ | _ | _ | k <;> rfl
      rw [ZFSet.mem_sep, and_iff_right hr, realize_or, realize_reindex, realize_reindex, hC,
        h₁ H.mem H.regular H.omega P hpow hLH hrH hρH,
        h₂ H.mem H.regular H.omega P hpow hLH hrH hρH]
    have hd : P.IsDense D := fun u hu ↦ by
      by_cases h : ∃ v ∈ P.P, P.Le v u ∧ ForcesInHTheta P θ φ v ρ
      · obtain ⟨v, hv, hvu, hvF⟩ := h
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hvF⟩, hvu⟩
      · push Not at h
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr ⟨hu, h⟩⟩, P.le_refl u hu⟩
    obtain ⟨r, hrD, hrK, hrG⟩ := meets_of_condition H hG hq hg hDK ZFSet.sep_subset hd
    rcases (ZFSet.mem_sep.mp hrD).2 with hrF | hrF
    · exact ⟨r, hrK, hG.subset hrG, hrG, hrF⟩
    · obtain ⟨w, hw, hwr, hwp⟩ := hG.directed hrG hp
      exact (hrF.2 w (hG.subset hw) hwr (hpF.mono hwp)).elim
  · rintro ⟨u, -, -, hu, h⟩
    exact ⟨u, hu, h⟩

/-- A submodel of a model is a submodel of the same model given in a different way. -/
private theorem elem_congr {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V = W) {A : ZFSet.{u}} (hA : IsCountableElemSubmodel V A (heredCardLtIn V θ)) :
    IsCountableElemSubmodel W A (heredCardLtIn W θ) := by
  subst h
  exact hA

/-- **Equal traces give an isomorphism.** -/
theorem exists_isoPair (H : Model M.carrier θ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : P.P ∈ K) (hL : P.le ∈ K)
    (hG : IsGeneric P G) (hG' : IsGeneric P G')
    (hc : (M.extend P hG').carrier = (M.extend P hG).carrier)
    (ht : ∀ p ∈ K, p ∈ P.P → (p ∈ G ↔ p ∈ G')) (hq : q ∈ G) (hg : IsNGenericIn M.carrier P K q)
    (h1 : aleph1In (M.extend P hG).carrier ∈ θ) :
    ∃ g, IsoPair (M.extend P hG).carrier θ (genericSubmodel P K G) (genericSubmodel P K G') g ∧
      ∀ τ ∈ K, IsName P.P τ → apply g (val G τ) = val G' τ := by
  have := M.model
  let N := (M.extend P hG).carrier
  have : TransitiveModel N := (M.extend P hG).model
  have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  obtain ⟨q', hq', hg'⟩ := exists_condition_of_meets H.elem.1 hG' fun D hD hs hd ↦ by
    obtain ⟨d, hdD, hdK, hdG⟩ := meets_of_condition H hG hq hg hD hs hd
    exact ⟨d, hdD, hdK, (ht d hdK (hs hdD)).mp hdG⟩
  have hval (τ₁) (h₁ : τ₁ ∈ K) (τ₂) (h₂ : τ₂ ∈ K) (n₁ : IsName P.P τ₁) (n₂ : IsName P.P τ₂) :
      (val G τ₁ = val G τ₂ ↔ val G' τ₁ = val G' τ₂) ∧
        (val G τ₁ ∈ val G τ₂ ↔ val G' τ₁ ∈ val G' τ₂) := by
    let ρ : ℕ → ZFSet.{u} := fun | 0 => τ₁ | _ => τ₂
    have hρ (i) : ρ i ∈ K := by cases i <;> assumption
    have hn (i) : IsName P.P (ρ i) := by cases i <;> assumption
    have h (φ) := truth_in_model H hpow hP hL hG hq hg φ hρ hn
    have h' (φ) := truth_in_model H hpow hP hL hG' hq' hg' φ hρ hn
    have hh (φ) : Realize {z | z ∈ heredCardLtIn (M.extend P hG).carrier θ} φ (val G ∘ ρ) ↔
        Realize {z | z ∈ heredCardLtIn (M.extend P hG').carrier θ} φ (val G' ∘ ρ) := by
      rw [h, h']
      refine exists_congr fun u ↦ and_congr_right fun hu ↦
        and_congr_right fun hP ↦ and_congr_left fun _ ↦ ht u hu hP
    have h₁ := hh (.eq 0 1)
    have h₂ := hh (.mem 0 1)
    rw [realize_eq, realize_eq] at h₁
    rw [realize_mem, realize_mem] at h₂
    exact ⟨h₁, h₂⟩
  have he₁ := elemSubmodel_generic_extension M P H.mem H.regular H.omega hpow H.elem hP hL hg hG hq
  have he₂ := elem_congr hc
    (elemSubmodel_generic_extension M P H.mem H.regular H.omega hpow H.elem hP hL hg' hG' hq')
  have hKN : K ∈ N := hMN H.elem.1
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := N)
    (genericSet_mem_genericExtension P hG.toIsFilter) (fun p ↦ mem_genericSet hG.subset) hKN
  obtain ⟨E', hE', hEv'⟩ := CSIter.valuation_graph (M := N)
    (Set.ext_iff.mp hc _ |>.mp (genericSet_mem_genericExtension P hG'.toIsFilter))
    (fun p ↦ mem_genericSet hG'.subset) hKN
  let C := ZFSet.sep (fun τ ↦ IsName P.P τ) K
  have hC : C ∈ N := hMN (sep_mem_of_definable (definable1_isName P.P_mem) H.elem.1)
  have hCm {τ} : τ ∈ C ↔ τ ∈ K ∧ IsName P.P τ := ZFSet.mem_sep
  let A₁ := genericSubmodel P K G
  let A₂ := genericSubmodel P K G'
  let g := ZFSet.sep (fun z ↦ ∃ τ ∈ C, ∃ x ∈ A₁, ∃ y ∈ A₂, ZFSet.pair τ x ∈ E ∧
    ZFSet.pair τ y ∈ E' ∧ z = ZFSet.pair x y) (ZFSet.prod A₁ A₂)
  have hA₁ : A₁ ∈ N := he₁.1
  have hA₂ : A₂ ∈ N := he₂.1
  have hgm : g ∈ N := sep_mem_of_definable (by
    refine (((((PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.pair_mem 2 1 7).and ((PureDelta0.pair_mem 2 0 8).and
        (PureDelta0.isPair 1 0 3))))) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ τ ∈ ρ 1,
          ∃ x ∈ ρ 2, ∃ y ∈ ρ 3, ZFSet.pair τ x ∈ ρ 4 ∧ ZFSet.pair τ y ∈ ρ 5 ∧
            ρ 0 = ZFSet.pair x y)).toDefinable1 (M := N) [C, A₁, A₂, E, E'] ?_)).of_iff
              fun _ _ ↦ Iff.rfl)
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl) <;> assumption) (prod_mem hA₁ hA₂)
  have hmem {x} : x ∈ A₁ ↔ ∃ τ ∈ K, IsName P.P τ ∧ val G τ = x :=
    mem_genericSubmodel_iff P hG.one_mem
  have hmem₂ {x} : x ∈ A₂ ↔ ∃ τ ∈ K, IsName P.P τ ∧ val G' τ = x :=
    mem_genericSubmodel_iff P hG'.one_mem
  have hpair {x y} : ZFSet.pair x y ∈ g ↔
      ∃ τ ∈ K, IsName P.P τ ∧ x = val G τ ∧ y = val G' τ := by
    constructor
    · intro hxy
      obtain ⟨-, τ, hτ, x', -, y', -, hx', hy', he⟩ := ZFSet.mem_sep.mp hxy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hτ, hn⟩ := hCm.mp hτ
      exact ⟨τ, hτ, hn, (hEv τ hτ _).mp hx', (hEv' τ hτ _).mp hy'⟩
    · rintro ⟨τ, hτ, hn, rfl, rfl⟩
      have hx := hmem.mpr ⟨τ, hτ, hn, rfl⟩
      have hy := hmem₂.mpr ⟨τ, hτ, hn, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, τ, hCm.mpr ⟨hτ, hn⟩, _, hx, _, hy,
        (hEv τ hτ _).mpr rfl, (hEv' τ hτ _).mpr rfl, rfl⟩
  have hf : ZFSet.IsFunc A₁ A₂ g := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨τ, hτ, hn, rfl⟩ := hmem.mp hx
    refine ⟨_, hpair.mpr ⟨τ, hτ, hn, rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨σ, hσ, hn', he, rfl⟩ := hpair.mp hy
    exact ((hval τ hτ σ hσ hn hn').1.mp he).symm
  have hga (τ) (hτ : τ ∈ K) (hn : IsName P.P τ) : apply g (val G τ) = val G' τ :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (hpair.mpr ⟨τ, hτ, hn, rfl, rfl⟩)
  refine ⟨g, ⟨hMN H.mem, isRegularCardinalIn_of_mem_heredCardLtIn M P H.mem H.regular H.omega
    (H.elem.2.2.1 hP) hG, h1, he₁, he₂, hgm, ⟨⟨hf, ?_⟩, hf, ?_⟩, ?_⟩, hga⟩
  · intro x _ x' _ y _ hx hx'
    obtain ⟨τ, hτ, hn, rfl, rfl⟩ := hpair.mp hx
    obtain ⟨σ, hσ, hn', rfl, he⟩ := hpair.mp hx'
    exact (hval τ hτ σ hσ hn hn').1.mpr he
  · intro y hy
    obtain ⟨σ, hσ, hn, rfl⟩ := hmem₂.mp hy
    exact ⟨_, hmem.mpr ⟨σ, hσ, hn, rfl⟩, hpair.mpr ⟨σ, hσ, hn, rfl, rfl⟩⟩
  · intro x hx y hy
    obtain ⟨τ, hτ, hn, rfl⟩ := hmem.mp hx
    obtain ⟨σ, hσ, hn', rfl⟩ := hmem.mp hy
    rw [hga τ hτ hn, hga σ hσ hn']
    exact (hval τ hτ σ hσ hn hn').2

end TopologyByExample.Forcing.Unpredictable
