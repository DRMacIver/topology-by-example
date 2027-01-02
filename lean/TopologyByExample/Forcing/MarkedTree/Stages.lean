/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Master
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Definability.Uniform

/-!
# Preservation of cardinals by paired masters

Assume enough frames have reflecting first submodel. The ordinary
paired-master conclusions give the chain condition and the continuum
hypothesis at earlier stages. For preservation of the first uncountable
ordinal, first use masters for initial segments and then bound the support of
a putative injection into the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PPointLimit.Setup RandomGuess ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {θ N N' h i j δ A q q' k l β w B p v s γ : ZFSet.{u}}
  {hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

variable {T : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Arbitrary parameters can be included in reflecting frames. -/
def HasSpecials (S : CSIterSpec M (aleph2In M.carrier)) (T : ZFSet.{u}) : Prop :=
  ∀ x ∈ M.carrier, ∃ θ N N' h i j, Special S T θ N N' h i j ∧
    x ∈ N ∧ x ∈ N' ∧ ∀ γ ∈ N, γ ∈ aleph2In M.carrier → γ ∈ j

theorem HasSpecials.hasMasters (hf : HasSpecials S T) (hS : AllStable S T) : HasMasters S := by
  intro x hx
  obtain ⟨θ, N, N', h, i, j, C, hx⟩ := hf x hx
  refine ⟨θ, N, N', h, i, j, C.toFrame, ?_, hx⟩
  intro α p hαi hαN hα hp hpN
  have hs : α ⊆ i := (ZFSet.mem_insert_iff.mp hαi).elim Eq.subset (C.ord_i.isTransitive _)
  obtain ⟨r, hr, hg, hm⟩ := C.exists_paired (hβ := ZFSet.mem_insert_of_mem _ hα) hS hs hαN hp hpN
  exact ⟨r, hr, hg, hm.2⟩

private theorem eq_aleph1 {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hs : V ⊆ W) (h : ¬ IsCountableIn W (aleph1In V)) :
    aleph1In W = aleph1In V := by
  rcases (isOrdinal_aleph1In (M := W)).mem_trichotomous
    (isOrdinal_aleph1In (M := V)) with h' | h' | h'
  · exact (ZFSet.mem_irrefl _ (aleph1In_subset_of_subset hs h')).elim
  · exact h'
  · exact (h (isCountableIn_of_mem_aleph1In h')).elim

/-- A stage below the full length preserves the first uncountable ordinal. -/
theorem HasSpecials.preserves_stage (hf : HasSpecials S T) (hS : AllStable S T)
    (hγ : γ ∈ aleph2In M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := by
  have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  let P₀ := P S hγ'
  have h₁ := aleph1In_mem (M := M.carrier)
  apply eq_aleph1 (W := (M.extend _ hG).carrier) (subset_genericExtension P₀ hG.one_mem)
  intro hc
  obtain ⟨φ, hφ⟩ := TreePoset.uniform_countable.{u} (Δ := ChoiceIn)
  let ν := fun _ : ℕ ↦ check P₀.one (aleph1In M.carrier)
  have hu {K} (hK : IsGeneric P₀ K) :
      IsCountableIn (M.extend P₀ hK).carrier (aleph1In M.carrier) ↔
        ∃ p ∈ K, Forces P₀ φ p ν := by
    have hm (i) : ν i ∈ M.carrier := check_mem P₀.one_mem h₁
    have hn (i) : IsName P₀.P (ν i) := isName_check P₀.one_mem_P _
    rw [← truth_lemma hK φ hm hn]
    change _ ↔ Realize (M.extend P₀ hK).carrier φ (val K ∘ ν)
    rw [hφ (M.extend P₀ hK).carrier (val K ∘ ν) (fun i ↦ ⟨_, hm i, hn i, rfl⟩)]
    simp only [Function.comp_apply, ν, val_check hK.one_mem]
  obtain ⟨p, hp, hpf⟩ := (hu hG).mp hc
  obtain ⟨θ, N, N', h, i, j, C, h₁, h₂, hs⟩ :=
    hf _ (pair_mem (trans aleph2In_mem hγ) (trans P₀.P_mem (hG.subset hp)))
  obtain ⟨hγN, hpN⟩ := elemSubmodel_pair_proj_mem C.iso.mem C.iso.regular C.iso.left.2.2 h₁
  obtain ⟨hγN', -⟩ := elemSubmodel_pair_proj_mem C.iso.mem C.iso.regular C.iso.right.2.2 h₂
  have hγi := ((C.init γ).mpr ⟨hγN', hs γ hγN hγ⟩).2
  obtain ⟨q, hqp, hg, -⟩ := C.exists_paired hS (C.ord_i.isTransitive _ hγi) hγN (hG.subset hp) hpN
  obtain ⟨K, hK, hqK⟩ := exists_generic M P₀ hqp.mem_left
  have hk := (hu hK).mpr ⟨p, hK.upward hqK hqp.mem_right hqp, hpf⟩
  obtain ⟨hP, hL, hpow⟩ := C.stage₁ hγ' hγN
  have he := master_preserves C.model hpow ⟨hP, hL⟩ C.card hg hK hqK
  exact not_isCountableIn_aleph1In (he.symm ▸ hk)

/-- The two preservation facts needed to pass between stages, together with
the chain condition and CH below the full length. -/
structure Bounds (S : CSIterSpec M (aleph2In M.carrier)) : Prop where
  cc : HasAleph2CC M.carrier (P S (ZFSet.mem_insert _ _))
  stage : ∀ {γ} (hγ : γ ∈ aleph2In M.carrier) {G}
    (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) G),
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier
  ch : ∀ {γ} (hγ : γ ∈ aleph2In M.carrier) {G}
    (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) G), CHIn (M.extend _ hG).carrier

theorem HasSpecials.bounds (hf : HasSpecials S T) (hS : AllStable S T) : Bounds S :=
  ⟨(hasKappaCC_aleph2In_iff _).mp (hf.hasMasters hS).hasAleph2CC,
    fun {_} hγ {_} hG ↦ hf.preserves_stage hS hγ hG,
    fun {_} hγ {_} hG ↦ (hf.hasMasters hS).ch hγ hG (hf.preserves_stage hS hγ hG)⟩

/-- The full iteration also preserves the first uncountable ordinal. -/
theorem Bounds.preserves (b : Bounds S) (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := by
  apply eq_aleph1 (W := (M.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem)
  rintro ⟨f, hf, hi⟩
  have h1 := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hsize := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In
    h1 hw (hasInjectionIn_refl h1) (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  obtain ⟨α, hα, ha⟩ := exists_stage_of_subset b.cc hG (prod_mem h1 hw) hsize hf hi.1.1
  have h := b.stage hα (generic_upTo hG hα)
  exact not_isCountableIn_aleph1In (M := (M.extend _ (generic_upTo hG hα)).carrier)
    ⟨f, ha α hα (fun _ h ↦ h), by rw [h]; exact hi⟩

end TopologyByExample.Forcing.MarkedTree
