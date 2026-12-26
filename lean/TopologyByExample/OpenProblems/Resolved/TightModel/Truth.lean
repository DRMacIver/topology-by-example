/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Labels

/-!
# Checking a branch assertion on all generics over a larger model

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace SouslinPair

namespace Through

variable {v s w : ZFSet.{u}} {K : Set ZFSet.{u}}

open TreePoset

variable {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- A true uniform assertion about two names holds on a cone. -/
theorem cone (hf : Uniform fun V _ ρ ↦ F V (ρ 0) (ρ 1))
    (ha : σ ∈ M.carrier) (hb : τ ∈ M.carrier) (hn : IsName P.P σ) (hn' : IsName P.P τ)
    (hh : IsGeneric P H) (h : F (M.extend _ hh).carrier (val H σ) (val H τ)) :
    ∃ v ∈ H, ∀ K, ∀ hk : IsGeneric P K, v ∈ K →
      F (M.extend _ hk).carrier (val K σ) (val K τ) := by
  obtain ⟨φ, hφ⟩ := hf
  have he (i : ℕ) : inputs σ τ i ∈ M.carrier := by cases i <;> assumption
  have hn₀ (i : ℕ) : IsName P.P (inputs σ τ i) := by cases i <;> assumption
  have hu {K} (hk : IsGeneric P K) :
      Realize (M.extend _ hk).carrier φ (val K ∘ inputs σ τ) ↔
        F (M.extend _ hk).carrier (val K σ) (val K τ) :=
    hφ _ _ fun i ↦ ⟨_, he i, hn₀ i, rfl⟩
  obtain ⟨v, hv, hu'⟩ := (truth_lemma hh φ he hn₀).mp ((hu hh).mpr h)
  exact ⟨_, hv, fun K hk hv' ↦ (hu hk).mp
    ((forces_iff_forall_generic M P φ (hh.subset hv) he hn₀).mp hu' _ hk hv')⟩

/-- For a uniform assertion in the small extension it suffices to
check the branches which are generic even over a larger model. -/
theorem all_branches {N : CTM.{u}} (l : M.carrier ⊆ N.carrier)
    (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T)
    (hs' : IsBinarySouslinTreeIn N.carrier T)
    (hf : Uniform fun V _ ρ ↦ F V (ρ 0) (ρ 1))
    (ha : σ ∈ M.carrier) (hb : τ ∈ M.carrier) (hn : IsName T σ) (hn' : IsName T τ)
    (h : ∀ K, ∀ hk : IsGeneric (b3SouslinTreePoset T (l ht) hs') K,
      F (M.extend _ (restrict_generic l ht hs hk)).carrier (val K σ) (val K τ))
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H) :
    F (M.extend _ hh).carrier (val H σ) (val H τ) := by
  by_contra hc
  obtain ⟨v, hv, hneg⟩ := cone (F := fun V _ a b ↦ ¬ F V a b) hf.not ha hb hn hn' hh hc
  obtain ⟨K, hk, hvk⟩ := exists_generic N (b3SouslinTreePoset T (l ht) hs') (hh.subset hv)
  exact hneg K (restrict_generic l ht hs hk) hvk (h K hk)

end Through

end TopologyByExample.Forcing.TightIteration
