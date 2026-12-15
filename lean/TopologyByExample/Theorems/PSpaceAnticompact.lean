/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SmallClasses

/-!
# P-spaces without nontrivial convergent sequences are anticompact

We prove that every P-space without nontrivial convergent sequences is anticompact (every compact
subset is finite), and hence both coherent and well-filtered.

The argument requires no separation axiom: if `K` is an infinite compact set and `y : ℕ → K` is an
injective sequence, then each tail union `C n = ⋃ k ≥ n, closure {y k}` is closed because countable
unions of closed sets are closed in a P-space; any point `z ∈ ⋂ n, C n` lies in `closure {y (k j)}`
for a strictly increasing subsequence `k`, giving an injective sequence converging to `z`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every P-space without nontrivial convergent sequences is anticompact: every compact subset is
finite. -/
theorem anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence
    [PSpace X] (hno : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let y : ℕ ↪ K := Infinite.natEmbedding K
  have hy_inj : Function.Injective y := y.injective
  let C : ℕ → Set X := fun n ↦ ⋃ k : {k : ℕ // n ≤ k}, closure ({(y k.val).val} : Set X)
  have hC_closed : ∀ n, IsClosed (C n) := fun n ↦ by
    rw [← isOpen_compl_iff]
    have heq : (C n)ᶜ = ⋂ k : {k : ℕ // n ≤ k}, (closure ({(y k.val).val} : Set X))ᶜ := by
      ext z; simp [C]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hC_anti : ∀ {m n : ℕ}, m ≤ n → C n ⊆ C m := by
    intro m n hmn z hz
    obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨⟨k, hmn.trans hk⟩, hzk⟩
  have hInter_empty : (⋂ n : ℕ, C n) = ∅ := by
    ext z
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hz
    have hstep : ∀ n : ℕ, ∃ k : ℕ, n ≤ k ∧ z ∈ closure ({(y k).val} : Set X) := fun n ↦ by
      obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 (hz n)
      exact ⟨k, hk, hzk⟩
    let k : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
    have hk_strict : StrictMono k := strictMono_nat_of_lt_succ fun j ↦
      Nat.lt_of_succ_le (hstep (k j + 1)).choose_spec.1
    have hk_mem : ∀ j : ℕ, z ∈ closure ({(y (k j)).val} : Set X) := by
      intro j
      cases j with
      | zero => exact (hstep 0).choose_spec.2
      | succ j => exact (hstep (k j + 1)).choose_spec.2
    apply hno
    refine ⟨fun j ↦ (y (k j)).val, z, ?_, ?_⟩
    · intro i j hij
      exact hk_strict.injective (hy_inj (Subtype.ext hij))
    · rw [tendsto_nhds]
      intro U hUo hzU
      refine Eventually.of_forall fun j ↦ ?_
      obtain ⟨w, hwU, hw_eq⟩ := mem_closure_iff.1 (hk_mem j) U hUo hzU
      rwa [mem_singleton_iff.1 hw_eq] at hwU
  have hcov : K ⊆ ⋃ n : ℕ, (C n)ᶜ := by
    intro z _
    by_contra hnot
    have hz : z ∈ ⋂ n : ℕ, C n := mem_iInter.2 fun n ↦ by
      by_contra hnc
      exact hnot (mem_iUnion.2 ⟨n, hnc⟩)
    rw [hInter_empty] at hz
    exact hz
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ (C n)ᶜ)
    (fun n ↦ (hC_closed n).isOpen_compl) hcov
  let N : ℕ := t.sup id + 1
  have hyN_mem : (y N).val ∈ ⋃ n ∈ t, (C n)ᶜ := ht (y N).property
  obtain ⟨n, hnt, hyN_not⟩ := mem_iUnion₂.1 hyN_mem
  have hn_le : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  apply hyN_not
  exact hC_anti hn_le (mem_iUnion.2 ⟨⟨N, le_rfl⟩, subset_closure rfl⟩)

/-- Every anticompact space is coherent (the intersection of two finite sets is finite). -/
theorem coherentSpace_of_anticompactSpace [AnticompactSpace X] : CoherentSpace X where
  isCompact_inter K₁ K₂ hK₁ _ _ _ :=
    ((AnticompactSpace.finite_of_isCompact K₁ hK₁).inter_of_left K₂).isCompact

/-- Every anticompact space is well-filtered: a filtered family of finite sets has a minimum
element. -/
theorem wellFilteredSpace_of_anticompactSpace [AnticompactSpace X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦comp U _ hsub := by
    obtain ⟨K₀, hK₀⟩ := h𝒦ne
    have hK₀fin : K₀.Finite := AnticompactSpace.finite_of_isCompact K₀ (h𝒦comp K₀ hK₀).1
    have hrem : (K₀ \ U).Finite := hK₀fin.sdiff
    have hchoose : ∀ x : ↑(K₀ \ U), ∃ K ∈ 𝒦, x.val ∉ K := fun x ↦ by
      by_contra h
      push Not at h
      exact x.property.2 (hsub (mem_sInter.2 h))
    choose g hg𝒦 hgx using hchoose
    let : Fintype ↑(K₀ \ U) := hrem.fintype
    -- Find a lower bound `K ∈ 𝒦` below `K₀` and all `g x` for `x : K₀ \ U`.
    have hfin_bound : ∀ s : Finset ↑(K₀ \ U), ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ x ∈ s, K ⊆ g x := by
      intro s
      induction s using Finset.cons_induction with
      | empty => exact ⟨K₀, hK₀, Subset.rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
      | cons a s ha ih =>
        obtain ⟨K₁, hK₁𝒦, hK₁sub, hK₁s⟩ := ih
        obtain ⟨K₂, hK₂𝒦, hK₂K₁, hK₂ga⟩ := h𝒦dir K₁ hK₁𝒦 (g a) (hg𝒦 a)
        refine ⟨K₂, hK₂𝒦, hK₂K₁.trans hK₁sub, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.1 hx with rfl | hxs
        · exact hK₂ga
        · exact hK₂K₁.trans (hK₁s x hxs)
    obtain ⟨K, hK𝒦, hKK₀, hKg⟩ := hfin_bound Finset.univ
    refine ⟨K, hK𝒦, fun x hxK ↦ ?_⟩
    by_contra hxU
    have hxmem : x ∈ K₀ \ U := ⟨hKK₀ hxK, hxU⟩
    exact hgx ⟨x, hxmem⟩ (hKg ⟨x, hxmem⟩ (Finset.mem_univ _) hxK)

end TopologyByExample
