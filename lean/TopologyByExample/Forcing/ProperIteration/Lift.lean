/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Lifting isomorphisms of submodels to generic extensions

If `h : K₁ ≅ K₂` fixes a poset, and a generic filter contains a `K₁`-generic condition which
moves the filter along `h`, then `val G τ ↦ val G (h τ)` is an isomorphism of the submodels
`K₁[G]` and `K₂[G]` belonging to the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {θ K₁ K₂ h q : ZFSet.{u}}

/-- A generic filter containing a generic condition which moves the filter is preserved by the
isomorphism in both directions. -/
theorem agree_of_moves {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (H : IsoPair V θ K₁ K₂ h) (hP : Q.P ∈ K₁) (hL : Q.le ∈ K₁) (hhL : apply h Q.le = Q.le)
    (hg : IsNGenericIn V Q K₁ q) (hm : Moves Q K₁ h q) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) (hq : q ∈ G) (a : ZFSet.{u}) (haP : a ∈ Q.P) (ha : a ∈ K₁) :
    a ∈ G ↔ apply h a ∈ G := by
  have fwd (b) (hb : b ∈ K₁) (hbG : b ∈ G) : apply h b ∈ G := by
    obtain ⟨v, hv, hvq, hvb⟩ := hG.directed hq hbG
    have hle := hm b hb (hG.subset hbG) v hvq hvb
    exact hG.upward hv hle.mem_right hle
  refine ⟨fwd a ha, fun hhG ↦ ?_⟩
  let D := ZFSet.sep (fun b ↦ ZFSet.pair b a ∈ Q.le ∨
    ∀ c ∈ Q.P, ZFSet.pair c b ∈ Q.le → ZFSet.pair c a ∉ Q.le) Q.P
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ c ∈ ρ 2, ZFSet.pair c (ρ 3) ∈ ρ 1 →
      ZFSet.pair c (ρ 0) ∉ ρ 1) :=
    PureDelta0.ball 2 ((PureDelta0.pair_mem 0 4 2).imp (PureDelta0.pair_mem 0 1 2).not)
  have hD : D ∈ K₁ := by
    refine elemSubmodel_sep_mem_of_pureDelta0 H.mem H.regular H.omega H.left hP
      ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
        (PureDelta0.pair_mem 0 2 3).not))) [a, Q.le, Q.P] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl) <;> assumption
  have hd : Q.IsDense D := by
    intro b hb
    by_cases he : ∃ c ∈ Q.P, Q.Le c b ∧ Q.Le c a
    · obtain ⟨c, hc, hcb, hca⟩ := he
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, .inl hca⟩, hcb⟩
    · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr fun c hc h₁ h₂ ↦ he ⟨c, hc, h₁, h₂⟩⟩, .refl hb⟩
  obtain ⟨b, hbG, hb⟩ := generic_meets_dense_inter_submodel Q H.left.1
    ((mem_heredCardLtIn H.mem H.regular.1).mp (H.left.2.2.1 hD)).1 hD ZFSet.sep_subset hd hg hG hq
  obtain ⟨hbD, hbK⟩ := ZFSet.mem_inter.mp hb
  obtain ⟨hbP, hba | hba⟩ := ZFSet.mem_sep.mp hbD
  · exact hG.upward hbG haP hba
  · exfalso
    let ρ : ℕ → ZFSet.{u} := fun | 0 => a | 1 => Q.le | 2 => Q.P | _ => b
    have ht := (H.transfer hR (ρ := ρ) (by rintro (_ | _ | _ | _) <;> assumption)).mp hba
    obtain ⟨c, hc, hcb, hca⟩ := hG.directed (fwd b hbK hbG) hhG
    have hPP : c ∈ apply h Q.P := by
      -- the image of the order relates only elements of the image of the poset
      have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
          ∀ z ∈ ρ 1, ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) :=
        PureDelta0.ball 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5))
      have hs := (H.transfer hS (ρ := ρ) (by rintro (_ | _ | _ | _) <;> assumption)).mp
        fun z hz ↦ by
          obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
          exact ⟨x, y, rfl, hx⟩
      obtain ⟨x, y, he, hx⟩ := hs (ZFSet.pair c (apply h b)) (by
        change _ ∈ apply h Q.le
        rw [hhL]
        exact hcb)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      exact hx
    exact ht c hPP (by change _ ∈ apply h Q.le; rw [hhL]; exact hcb)
      (by change _ ∈ apply h Q.le; rw [hhL]; exact hca)

/-- A condition which is generic for the first submodel and moves the filter is generic for the
second submodel. -/
theorem generic_right {V : CTM.{u}} {Q : ForcingPoset V.carrier}
    (H : IsoPair V.carrier θ K₁ K₂ h) (hP : Q.P ∈ K₁) (hL : Q.le ∈ K₁)
    (hhP : apply h Q.P = Q.P) (hhL : apply h Q.le = Q.le)
    (hg : IsNGenericIn V.carrier Q K₁ q) (hm : Moves Q K₁ h q) :
    IsNGenericIn V.carrier Q K₂ q := by
  have := V.model
  refine ⟨hg.1, fun D hD hs hd w hw ↦ ?_⟩
  obtain ⟨E, hE, rfl⟩ := H.preimage hD
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ x ∈ ρ 0, x ∈ ρ 1) ∧
      ∀ x ∈ ρ 1, ∃ y ∈ ρ 0, ZFSet.pair y x ∈ ρ 2) :=
    (PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
      (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => E | 1 => Q.P | _ => Q.le
  have ht := (H.transfer hR (ρ := ρ) (by rintro (_ | _ | _) <;> assumption)).mpr (by
    simp only [ρ, hhP, hhL]
    exact ⟨hs, hd⟩)
  obtain ⟨a, ha, v, hv, hvw, hva⟩ := hg.2 E hE ht.1 ht.2 w hw
  obtain ⟨haE, haK⟩ := ZFSet.mem_inter.mp ha
  have hle := hm a haK (ht.1 a haE) v (hvw.trans hw) hva
  exact ⟨apply h a, ZFSet.mem_inter.mpr ⟨(H.iso.2 a haK E hE).mp haE, H.image haK⟩,
    v, hv, hvw, hle⟩

/-- The image of a name under an isomorphism fixing the poset is a name, and conversely. -/
theorem IsoPair.isName_iff {V : Set ZFSet.{u}} [TransitiveModel V] {P τ : ZFSet.{u}}
    (H : IsoPair V θ K₁ K₂ h) (hP : P ∈ K₁) (hhP : apply h P = P) (hτ : τ ∈ K₁) :
    IsName P τ ↔ IsName P (apply h τ) := by
  obtain ⟨φ, hφ⟩ := exists_formula_isName_heredCardLtIn (M := V)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => P | _ => τ
  have hρ (i) : ρ i ∈ K₁ := by cases i <;> assumption
  rw [← hφ H.mem H.regular H.omega (H.left.2.2.1 hP) (H.left.2.2.1 hτ) ρ rfl rfl
      (fun i ↦ H.left.2.2.1 (hρ i)), ← H.left.2.2.2 φ ρ hρ, H.iso.realize_iff φ ρ hρ,
    H.right.2.2.2 φ _ fun i ↦ H.image (hρ i)]
  exact hφ H.mem H.regular H.omega (H.left.2.2.1 hP) (H.right.2.2.1 (H.image hτ)) _ hhP rfl
    fun i ↦ H.right.2.2.1 (H.image (hρ i))

/-- The isomorphism `val G τ ↦ val G (h τ)` between the generic extensions of the submodels. -/
theorem IsoPair.lift (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (H : IsoPair M.carrier θ K₁ K₂ h)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ K₁) (hL : P.le ∈ K₁) (hhP : apply h P.P = P.P) (hhL : apply h P.le = P.le)
    (hg : IsNGenericIn M.carrier P K₁ q) (hm : Moves P K₁ h q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hq : q ∈ G)
    (h1 : aleph1In (M.extend P hG).carrier ∈ θ) :
    ∃ g, IsoPair (M.extend P hG).carrier θ (genericSubmodel P K₁ G) (genericSubmodel P K₂ G) g ∧
      ∀ τ ∈ K₁, IsName P.P τ → apply g (val G τ) = val G (apply h τ) := by
  have := M.model
  let N := (M.extend P hG).carrier
  have : TransitiveModel N := (M.extend P hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hP₂ : P.P ∈ K₂ := hhP ▸ H.image hP
  have hL₂ : P.le ∈ K₂ := hhL ▸ H.image hL
  have hg₂ := generic_right H hP hL hhP hhL hg hm
  obtain ⟨hnm, hval⟩ := genericSubmodel_iso_eq_and_mem M P H.mem H.regular H.omega hpow H.left
    H.right H.iso hP hL hhP hhL hg hg₂ hG hq (agree_of_moves H hP hL hhL hg hm hG hq)
  have he₁ := elemSubmodel_generic_extension M P H.mem H.regular H.omega hpow H.left hP hL hg hG hq
  have he₂ := elemSubmodel_generic_extension M P H.mem H.regular H.omega hpow H.right hP₂ hL₂ hg₂
    hG hq
  let B := K₁ ∪ K₂
  have hB : B ∈ N := hMN (union_mem H.left.1 H.right.1)
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := N)
    (genericSet_mem_genericExtension P hG.toIsFilter)
    (fun p ↦ mem_genericSet hG.subset) hB
  let C := ZFSet.sep (fun τ ↦ IsName P.P τ) K₁
  have hC : C ∈ N := hMN (sep_mem_of_definable (definable1_isName P.P_mem) H.left.1)
  let A₁ := genericSubmodel P K₁ G
  let A₂ := genericSubmodel P K₂ G
  let R (z : ZFSet.{u}) := ∃ τ σ, ZFSet.pair τ σ ∈ h ∧ ∃ τ' x, ZFSet.pair τ' x ∈ E ∧
    ∃ σ' y, ZFSet.pair σ' y ∈ E ∧ τ' = τ ∧ σ' = σ ∧ τ ∈ C ∧ z = ZFSet.pair x y
  let g := ZFSet.sep R (ZFSet.prod A₁ A₂)
  have hRd : Definable1 N R := by
    have hp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ τ σ, ZFSet.pair τ σ ∈ ρ 1 ∧
        ∃ τ' x, ZFSet.pair τ' x ∈ ρ 2 ∧ ∃ σ' y, ZFSet.pair σ' y ∈ ρ 2 ∧ τ' = τ ∧ σ' = σ ∧
          τ ∈ ρ 3 ∧ ρ 0 = ZFSet.pair x y) :=
      PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair_mem 4 (PureDelta0.bex_pair_mem 6
        ((PureDelta0.eq 3 5).and ((PureDelta0.eq 1 4).and ((PureDelta0.mem 5 9).and
          (PureDelta0.isPair 2 0 6))))))
    refine (hp.toDefinable1 (M := N) [h, E, C] ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl)
    exacts [hMN H.map_mem, hE, hC]
  have hgm : g ∈ N := sep_mem_of_definable hRd (prod_mem he₁.1 he₂.1)
  have hmem {x} : x ∈ A₁ ↔ ∃ τ ∈ K₁, IsName P.P τ ∧ val G τ = x :=
    mem_genericSubmodel_iff P hG.one_mem
  have hmem₂ {x} : x ∈ A₂ ↔ ∃ τ ∈ K₂, IsName P.P τ ∧ val G τ = x :=
    mem_genericSubmodel_iff P hG.one_mem
  have hhf := isFunction_of_isFunc H.iso.1.1.1
  have hpair {x y} : ZFSet.pair x y ∈ g ↔
      ∃ τ ∈ K₁, IsName P.P τ ∧ x = val G τ ∧ y = val G (apply h τ) := by
    constructor
    · intro hxy
      obtain ⟨-, τ, σ, hτσ, _, x', hx', _, y', hy', rfl, rfl, hτ, he⟩ := ZFSet.mem_sep.mp hxy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hτ, hn⟩ := ZFSet.mem_sep.mp hτ
      have hσ := apply_eq_of_mem hhf hτσ
      refine ⟨_, hτ, hn, (hEv _ (ZFSet.mem_union.mpr (.inl hτ)) _).mp hx', ?_⟩
      rw [hσ]
      exact (hEv _ (ZFSet.mem_union.mpr (.inr (hσ ▸ H.image hτ))) _).mp hy'
    · rintro ⟨τ, hτ, hn, rfl, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmem.mpr ⟨τ, hτ, hn, rfl⟩,
        hmem₂.mpr ⟨_, H.image hτ, hnm τ hτ hn, rfl⟩⟩, τ, _,
        pair_apply_mem hhf ((dom_eq_of_isFunc H.iso.1.1.1).symm ▸ hτ), τ, _,
        (hEv _ (ZFSet.mem_union.mpr (.inl hτ)) _).mpr rfl, _, _,
        (hEv _ (ZFSet.mem_union.mpr (.inr (H.image hτ))) _).mpr rfl, rfl, rfl,
        ZFSet.mem_sep.mpr ⟨hτ, hn⟩, rfl⟩
  have hf : ZFSet.IsFunc A₁ A₂ g := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨τ, hτ, hn, rfl⟩ := hmem.mp hx
    refine ⟨_, hpair.mpr ⟨τ, hτ, hn, rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨σ, hσ, hn', he, rfl⟩ := hpair.mp hy
    exact ((hval τ hτ σ hσ hn hn').1.mp he).symm
  have hga (τ) (hτ : τ ∈ K₁) (hn : IsName P.P τ) :
      apply g (val G τ) = val G (apply h τ) :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (hpair.mpr ⟨τ, hτ, hn, rfl, rfl⟩)
  refine ⟨g, ⟨hMN H.mem, isRegularCardinalIn_of_mem_heredCardLtIn M P H.mem H.regular H.omega
    (H.left.2.2.1 hP) hG, h1, he₁, he₂, hgm, ⟨⟨hf, ?_⟩, hf, ?_⟩, ?_⟩, hga⟩
  · intro x _ x' _ y _ hx hx'
    obtain ⟨τ, hτ, hn, rfl, rfl⟩ := hpair.mp hx
    obtain ⟨σ, hσ, hn', rfl, he⟩ := hpair.mp hx'
    exact (hval τ hτ σ hσ hn hn').1.mpr he
  · intro y hy
    obtain ⟨σ, hσ, hn, rfl⟩ := hmem₂.mp hy
    obtain ⟨τ, hτ, rfl⟩ := H.preimage hσ
    have hn' := (H.isName_iff hP hhP hτ).mpr hn
    exact ⟨_, hmem.mpr ⟨τ, hτ, hn', rfl⟩, hpair.mpr ⟨τ, hτ, hn', rfl, rfl⟩⟩
  · intro x hx y hy
    obtain ⟨τ, hτ, hn, rfl⟩ := hmem.mp hx
    obtain ⟨σ, hσ, hn', rfl⟩ := hmem.mp hy
    rw [hga τ hτ hn, hga σ hσ hn']
    exact (hval τ hτ σ hσ hn hn').2

end TopologyByExample.Forcing.ProperIteration
