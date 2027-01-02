/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Odometer

/-!
# The intermediate analytic carrier

The mixing condition guarantees connectedness after deleting any finite collection
of marked points. It therefore suffices to assume the two conditions on the
intermediate set, with no use of the later family of test embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL Cardinal CardinalCharacteristics

/-- Analyticity is intrinsic to a subspace. -/
theorem analytic_subspace_iff {Y : Type*} [TopologicalSpace Y] {S : Set Y} :
    AnalyticSet (univ : Set S) ↔ AnalyticSet S := by
  constructor
  · intro h
    simpa only [image_univ, Subtype.range_val] using h.image_of_continuous continuous_subtypeVal
  intro h
  obtain ⟨P, _, _, f, hf, he⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  let g : P → S := fun p ↦ ⟨f p, he.subset (mem_range_self p)⟩
  have hg : Continuous g := hf.subtype_mk _
  have he' : range g = Set.univ := by
    apply eq_univ_of_forall
    intro s
    obtain ⟨p, hp⟩ := he.symm.subset s.property
    exact ⟨p, Subtype.ext hp⟩
  rw [← he']
  exact analyticSet_range_of_polishSpace hg

/-- The mixing clause of the construction, imposed on an arbitrary subset. -/
def Mixes (M : Set K) : Prop :=
  ∀ (F : Finset ℕ) (c : Colouring),
    (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
    ∃ k ∈ M, (∀ n ∈ F, k ≠ markedPt n) ∧
      k ∈ closure {u | ∃ n ∉ F, c n = false ∧ u = markedPt n} ∧
      k ∈ closure {u | ∃ n ∉ F, c n = true ∧ u = markedPt n}

/-- The graph clause of the construction. -/
def HasPairs (M : Set K) : Prop :=
  ∀ c : Colouring, ∃ J : AdmissiblePair,
    J.carrier ∩ M = J.carrier ∩ D ∧
    ∃ b : Bool, ∀ n : ℕ, markedPt n ∈ J.carrier → c n = b

variable {M : Set K}

/-- Mixing prevents a separation after any finite deletion of marks. -/
theorem Mixes.connected_off_marks (hm : Mixes M) {d : ℕ → M}
    (hd : ∀ n, (d n).val = markedPt n)
    (F : Set M) (hf : F.Finite) (hs : F ⊆ range d) : IsPreconnected Fᶜ := by
  classical
  have hi : Function.Injective d := fun i j he ↦ markedPt_injective
    ((hd i).symm.trans ((congrArg Subtype.val he).trans (hd j)))
  let E := (hf.preimage hi.injOn).toFinset
  have hE (n) : n ∈ E ↔ d n ∈ F := Finite.mem_toFinset _
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  let S := Subtype.val '' Fᶜ
  have hmem {n} (hn : n ∉ E) : markedPt n ∈ S :=
    ⟨d n, fun h ↦ hn ((hE n).mpr h), hd n⟩
  intro U V hu hv hcov h₁ h₂
  by_contra hem
  have hdense := dense_D_sdiff_finite (hf.image Subtype.val)
  obtain ⟨u, huu, ⟨i, rfl⟩, hi'⟩ := dense_iff_inter_open.mp hdense U hu
    (h₁.mono inter_subset_right)
  obtain ⟨v, hvv, ⟨j, rfl⟩, hj'⟩ := dense_iff_inter_open.mp hdense V hv
    (h₂.mono inter_subset_right)
  have hei : i ∉ E := fun e ↦ hi' ⟨d i, (hE i).mp e, hd i⟩
  have hej : j ∉ E := fun e ↦ hj' ⟨d j, (hE j).mp e, hd j⟩
  have hnv : markedPt j ∉ U := fun h ↦ hem ⟨_, hmem hej, h, hvv⟩
  let c := fun n ↦ decide (markedPt n ∉ U)
  obtain ⟨k, hk, hkf, h₀, h₁⟩ := hm E c ⟨i, hei, by simp [c, huu]⟩ ⟨j, hej, by simp [c, hnv]⟩
  have hkS : k ∈ S := by
    refine ⟨⟨k, hk⟩, ?_, rfl⟩
    intro h
    obtain ⟨n, e⟩ := hs h
    exact hkf n ((hE n).mpr (e.symm ▸ h)) ((congrArg Subtype.val e).symm.trans (hd n))
  rcases hcov hkS with h | h
  · obtain ⟨x, hx, _, _, hc, rfl⟩ := mem_closure_iff.mp h₁ U hu h
    exact (of_decide_eq_true hc) hx
  · obtain ⟨x, hx, n, hn, hc, rfl⟩ := mem_closure_iff.mp h₀ V hv h
    exact hem ⟨_, hmem hn, not_not.mp (of_decide_eq_false hc), hx⟩

/-- The covering number bound already holds at the level of the intermediate
set of Proposition 4. Only the marked points themselves are required to lie in it. -/
theorem cov_eq_of_mixing_pairs (ha : AnalyticSet M) (hd : D ⊆ M)
    (hm : Mixes M) (hp : HasPairs M) : meagreCoveringNumber = ℵ₁ := by
  let d : ℕ → M := fun n ↦ ⟨markedPt n, hd (mem_range_self n)⟩
  have hc : AdmitsPairs (Subtype.val : M → K) d := by
    intro c
    obtain ⟨J, he, b, hb⟩ := hp c
    refine ⟨J, b, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := (he.subset ⟨hx, x.property⟩).2
    exact ⟨n, Subtype.ext hn.symm, hb n (hn ▸ hx)⟩
  exact hc.cov_eq continuous_subtypeVal (fun _ ↦ rfl)
    (hm.connected_off_marks (fun _ ↦ rfl)) (analytic_subspace_iff.mpr ha)

end TopologyByExample.LiphamComplexity
