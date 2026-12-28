/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeDense
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Principles.SparseAgreement

/-!
# The existence of a Luzin tree with more than `ℵ₁` branches

The generic tree of countable approximations witnesses a sentence of set theory. It asserts the
continuum hypothesis and the existence of more than `ℵ₁` different subsets of `ω₁` with the
following properties. Every initial part of one of the sets is an initial part of one of `ℵ₁` fixed
sets among them. For each assignment of countable ordinals to the sets there is a countable `δ`
such that below `δ` each set agrees with a set of value less than `δ`. Finally every dense set of
initial parts is met by all but `ℵ₁` of the sets. Hence this sentence is consistent.

The generic tree is due to A. Dow, *Closures of discrete sets in compact spaces*, Studia Sci. Math.
Hungar. 42 (2005), 227–234.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing PureDelta0 SparseAgreementIn CichonSyntax TransitiveModel

/-- The matrix `E` with rows indexed by `K` and columns indexed by `ω` is a Luzin tree. -/
def IsLuzinTree (M : Set ZFSet.{u}) (ω K E : ZFSet.{u}) : Prop :=
  (∀ a ∈ K, ∀ b ∈ K, a ≠ b → ∃ ξ ∈ ω, ¬ (ZFSet.pair a ξ ∈ E ↔ ZFSet.pair b ξ ∈ E)) ∧
  (∀ b ∈ K, ∀ δ ∈ ω, ∃ a ∈ ω, Agr E δ a b) ∧
  (∀ d ∈ M, (∀ a ∈ K, ∃ ξ ∈ ω, ZFSet.pair a ξ ∈ d) →
    ∃ δ ∈ ω, ∀ b ∈ K, ∃ a ∈ K, ∃ ξ ∈ δ, ZFSet.pair a ξ ∈ d ∧ Agr E δ a b) ∧
  ∀ D ∈ M, (∀ a ∈ ω, ∀ δ ∈ ω, ∃ c ∈ ω, ∃ η ∈ ω, ZFSet.pair c η ∈ D ∧ δ ⊆ η ∧ Agr E δ a c) →
    ∃ C ∈ M, HasInjectionIn M C ω ∧ ∀ b ∈ K, b ∈ C ∨
      ∃ c ∈ ω, ∃ η ∈ ω, ZFSet.pair c η ∈ D ∧ Agr E η c b

/-- The continuum hypothesis holds and there is a Luzin tree with more than `ℵ₁` rows. -/
def TreeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  CHIn M ∧ ∃ K ∈ M, ¬ HasInjectionIn M K (aleph1In M) ∧ aleph1In M ⊆ K ∧
    ∃ E ∈ M, IsLuzinTree M (aleph1In M) K E

private def TreeStatement : Body := fun M w κ _ _ ↦
  (∃ P ∈ M, (∀ x ∈ M, x ∈ P ↔ x ⊆ w) ∧ HasInjectionIn M P κ) ∧
    ∃ K ∈ M, ¬ HasInjectionIn M K κ ∧ κ ⊆ K ∧ ∃ E ∈ M, IsLuzinTree M κ K E

private theorem agr_def (E δ a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Agr (ρ E) (ρ δ) (ρ a) (ρ b)) :=
  ball δ ((PureDelta0.pair_mem (a + 1) 0 (E + 1)).iff (PureDelta0.pair_mem (b + 1) 0 (E + 1)))

private theorem isLuzinTree_def :
    PureFormula fun M (ρ : ℕ → ZFSet.{0}) ↦ IsLuzinTree M (ρ 5) (ρ 1) (ρ 0) :=
  (ball 1 (ball 2 ((PureDelta0.eq 1 0).not.imp (bex 7 ((PureDelta0.pair_mem 2 0 3).iff
    (PureDelta0.pair_mem 1 0 3)).not)))).toPureFormula.and
  ((ball 1 (ball 6 (bex 7 (agr_def 3 1 0 2)))).toPureFormula.and
  ((PureFormula.all ((ball 2 (bex 7 (PureDelta0.pair_mem 1 0 2))).imp
    (bex 6 (ball 3 (bex 4 (bex 2 ((PureDelta0.pair_mem 1 0 4).and
      (agr_def 5 3 1 2))))))).toPureFormula).and
  (PureFormula.all ((ball 6 (ball 7 (bex 8 (bex 9 ((PureDelta0.pair_mem 1 0 4).and
    ((PureDelta0.subset 2 0).and (agr_def 5 2 3 1))))))).toPureFormula.imp
    (PureFormula.ex ((hasInjection_def 0 7).and (ball 3 ((PureDelta0.mem 0 1).or
      (bex 8 (bex 9 ((PureDelta0.pair_mem 1 0 4).and
        (agr_def 5 0 1 2)))))).toPureFormula))))))

private theorem treeStatement_def : Expressible TreeStatement :=
  (PureFormula.ex ((PureFormula.all ((PureDelta0.mem 0 1).iff
    (PureDelta0.subset 0 6)).toPureFormula).and (hasInjection_def 0 4))).and
  (PureFormula.ex ((hasInjection_def 0 4).not.and
    ((PureDelta0.subset 4 0).toPureFormula.and (PureFormula.ex isLuzinTree_def))))

/-- A sentence expressing the principle in every transitive model. -/
theorem exists_tree_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ TreeIn M) :=
  closed treeStatement_def TreeIn fun M _ ↦ by
    refine and_congr_left fun _ ↦ ?_
    have hw : ZFSet.omega.{0} ∈ M := omega_mem
    constructor
    · rintro ⟨P, hP, hm, hi⟩
      have he : P = powersetIn M ZFSet.omega := by
        ext x
        rw [mem_powersetIn hw]
        exact ⟨fun hx ↦ ⟨trans hP hx, (hm x (trans hP hx)).mp hx⟩, fun hx ↦ (hm x hx.1).mpr hx.2⟩
      exact show HasInjectionIn M (powersetIn M ZFSet.omega) (aleph1In M) from he ▸ hi
    · exact fun h ↦ ⟨_, powersetIn_mem hw, fun x hx ↦ by
        rw [mem_powersetIn hw]; exact and_iff_right hx, h⟩

/-- The generic tree over a model of the continuum hypothesis has the required properties. -/
theorem exists_tree_model : ∃ N : CTM.{u}, TreeIn N.carrier := by
  obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{u}
  have hκ : aleph2In N.carrier ∈ N.carrier := aleph2In_mem
  have h1 : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hκ1 : aleph1In N.carrier ⊆ aleph2In N.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  have h0 : ∅ ∈ aleph2In N.carrier := hκ1 (omega_subset_aleph1In ZFSet.omega_zero)
  let P := treePoset N.carrier (aleph2In N.carrier) hκ h0
  have hcl : IsCountablyClosedIn N.carrier P := isCountablyClosedIn_treePoset hκ h0
  have hcc : HasAleph2CC N.carrier P := hasAleph2CC_treePoset hCH hκ h0
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  have e1 := countablyClosed_aleph1In_eq N P hcl hG
  have hsub := subset_genericExtension P hG.one_mem
  have hgs : genericSet P G ∈ (N.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  obtain ⟨E, hEm, hE⟩ := exists_matrix hG hgs (hsub hκ) (hsub h1)
  refine ⟨N.extend P hG, countablyClosed_preserves_chIn N P hcl hG hCH, _, hsub hκ, ?_, ?_, E,
    hEm, ?_⟩
  · have e2 : aleph2In (N.extend P hG).carrier = aleph2In N.carrier := by
      change cardSuccIn _ (aleph1In _) = _
      rw [e1]
      exact aleph2CC_and_countablyClosed_preserves_cardSuccIn N P hcl hcc hG h1
        isCardinalIn_aleph1In fun _ h ↦ h
    rw [← e2]
    exact not_hasInjectionIn_aleph2In_aleph1In
  · rw [e1]
    exact hκ1
  rw [e1]
  refine ⟨fun a ha b hb hab ↦ gen_split hG hE ha hb hab,
    fun b hb δ hδ ↦ gen_rep hG hE hκ1 hb hδ, ?_, ?_⟩
  · rintro _ ⟨τ, hτ, hn, rfl⟩ ht
    have hX := prod_mem hκ h1
    obtain ⟨F, hF, -, he⟩ := ccc_nice_antichain_map N P hX hτ hn
    obtain ⟨hF, hff⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
    exact gen_guess hG hE hF hff (fun x hx ↦ he x hx G hG) ht
  · rintro _ ⟨τ, hτ, hn, rfl⟩ hd
    have hX := prod_mem h1 h1
    obtain ⟨F, hF, -, he⟩ := ccc_nice_antichain_map N P hX hτ hn
    obtain ⟨hF, hff⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
    obtain ⟨C, hC, ⟨g, hg, hgi⟩, h⟩ :=
      gen_dense hCH hG hE hκ1 hF hff (fun x hx ↦ he x hx G hG) hd
    exact ⟨C, hsub hC, ⟨g, hsub hg, hgi⟩, fun b hb ↦ or_iff_not_imp_left.mpr (h b hb)⟩

/-- The existence of a Luzin tree together with the continuum hypothesis is consistent. -/
def treeConsistent : ConsistentWithZFC (TreeIn (Set.univ : Set ZFSet.{0})) where
  sentence := exists_tree_sentence.choose
  isSentence := exists_tree_sentence.choose_spec.1
  faithful := exists_tree_sentence.choose_spec.2 _
  model := by
    obtain ⟨N, h⟩ := exists_tree_model.{0}
    exact ⟨N, (exists_tree_sentence.choose_spec.2 _).mpr h⟩

end TopologyByExample.OpenProblems.Resolved.LuzinTree
