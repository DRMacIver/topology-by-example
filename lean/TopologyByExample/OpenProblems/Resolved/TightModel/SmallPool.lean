/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Internal.NamePools
public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.OpenProblems.Resolved.TightModel.LabelGraph

/-!
# An ambient pool of at most ℵ₂ names

Only the size of the iterand matters. A condition can have arbitrary
hereditary size and can involve parameters of high rank. Select one
representative of each possible small diagram of decisions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


/-- Fullness for all locally forced members of a name. -/
def Covers (P : ForcingPoset M.carrier) (A B : ZFSet.{u}) :=
  ∀ r ∈ P.P, ∀ σ ∈ M.carrier, IsName P.P σ → ForcesMem P r σ A →
    ∃ τ ∈ B, ForcesEq P r τ σ

/-- The ordinary full pool contains the empty name. -/
theorem empty_in_pool (ha : A ∈ M.carrier) (P : ForcingPoset M.carrier) :
    ∅ ∈ niceNamePool M.carrier P.P A :=
  (mem_niceNamePool P.P_mem ha).mpr ⟨empty_mem _, ZFSet.empty_subset _, isName_empty _⟩

/-- A subpool of the nice name pool with at most ℵ₂ members suffices. -/
theorem small_pool (hgc : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hp : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    (ha : A ∈ M.carrier) (hn : IsName P.P A)
    (h : ∀ G, ∀ hg : IsGeneric P G,
      HasInjectionIn (M.extend _ hg).carrier (val G A) (aleph2In M.carrier)) :
    ∃ B ∈ M.carrier, B ⊆ niceNamePool M.carrier P.P A ∧ ∅ ∈ B ∧ Covers P A B ∧
      HasInjectionIn M.carrier B (aleph2In M.carrier) := by
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  obtain ⟨D⟩ := numbering ha hn hk h
  let U := pieces M.carrier (ZFSet.prod P.P κ)
  let Z := niceNamePool M.carrier P.P A
  have hz : Z ∈ M.carrier := niceNamePool_mem P.P_mem ha
  have he : ∅ ∈ Z := empty_in_pool ha P
  have hu : U ∈ M.carrier := pieces_mem (prod_mem P.P_mem hk)
  have hs : HasInjectionIn M.carrier U κ := pieces_size hgc (prod_mem P.P_mem hk)
    (hasInjectionIn_prod_of_bounds hk isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
      P.P_mem hk hp (hasInjectionIn_refl hk))
  let R (f τ : ZFSet.{u}) := (f = ∅ → τ = ∅) ∧
    (f ≠ ∅ → (∃ σ ∈ Z, D.Reads f σ) → D.Reads f τ)
  have hd : Definable2 M.carrier R := by
    unfold R
    zfdef [D.reads_def]
  obtain ⟨g, hg, hF, hv⟩ := exists_selector_of_definable hu hz hd fun f _ ↦ by
    by_cases hf : f = ∅
    · exact ⟨∅, he, fun _ ↦ rfl, fun h' ↦ (h' hf).elim⟩
    by_cases hh : ∃ σ ∈ Z, D.Reads f σ
    · obtain ⟨σ, hσ, hr⟩ := hh
      exact ⟨σ, hσ, fun h' ↦ (hf h').elim, fun _ _ ↦ hr⟩
    exact ⟨∅, he, fun h' ↦ (hf h').elim, fun _ h' ↦ (hh h').elim⟩
  have hm {f} (hf : f ∈ U) : apply g f ∈ ran g :=
    mem_ran.mpr ⟨f, pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hf)⟩
  refine ⟨ran g, ran_mem hg, ?_, ?_, ?_, hasInjectionIn_trans (ran_mem hg) hu hk
    (hasInjectionIn_ran_of_func hu hg hF) hs⟩
  · intro τ ht
    obtain ⟨f, hf⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hF.1 hf)).2
  · have h₀ : ∅ ∈ U := ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem P.P_mem hk)).mpr
      ⟨empty_mem _, ZFSet.empty_subset _⟩, hasInjectionIn_of_subset (empty_mem _)
        (ZFSet.empty_subset _)⟩
    exact (hv ∅ h₀).1 rfl ▸ hm h₀
  intro r hr τ ht htn hf
  obtain ⟨σ, hzσ, hστ⟩ := niceNamePool_full M P ha hn r hr τ ht htn hf
  obtain ⟨hσ, _, hnσ⟩ := (mem_niceNamePool P.P_mem ha).mp hzσ
  have hfσ : ForcesMem P r σ A := by
    refine (forcesMem_iff_forall_generic M P hr hσ ha hnσ hn).mpr fun G hG hrg ↦ ?_
    rw [(truth_eq hG hσ ht hnσ htn).mpr ⟨r, hrg, hστ⟩]
    exact (truth_mem hG ht ha htn hn).mpr ⟨r, hrg, hf⟩
  obtain ⟨f, hfu, hf₀, hread, hhit⟩ := D.diagram hcc hr hσ hnσ hfσ
  obtain ⟨hy, _, hny⟩ := (mem_niceNamePool P.P_mem ha).mp (apply_mem_codomain hF hfu)
  refine ⟨_, hm hfu, (forcesEq_iff_forall_generic M P hr hy ht hny htn).mpr
    fun G hG hrg ↦ ?_⟩
  obtain ⟨p, hpg, i, hi, hpi⟩ := hhit G hG hrg
  exact (D.same hG hσ hnσ hy hny hread ((hv f hfu).2 hf₀ ⟨_, hzσ, hread⟩) hpg hi hpi).trans
    ((truth_eq hG hσ ht hnσ htn).mpr ⟨r, hrg, hστ⟩)

end TopologyByExample.Forcing.TightIteration
