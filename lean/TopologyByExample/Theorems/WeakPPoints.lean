/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.OKUltrafilters
public import TopologyByExample.Theorems.SpecialPoints

/-!
# `TopologyByExample.Theorems.WeakPPoints`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OKPoints
section _Consolidated_001

/-!
# OK points and weak P-points

An uncountable OK family of neighbourhoods rules out accumulation from a
countable set. This is the point-level implication used in the ZFC weak
P-point construction; existence of an OK point is a separate theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- The OK property with neighbourhoods indexed by a type `ι`: each sequence of
neighbourhoods has a family whose n-fold intersections refine its nth member. -/
def IsOKPoint (ι : Type*) (p : X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 p) → ∃ V : ι → Set X,
    (∀ i, V i ∈ 𝓝 p) ∧ ∀ s : Finset ι, s.Nonempty → (⋂ i ∈ s, V i) ⊆ U s.card

/-- Every P-point is an OK point for any index type. -/
theorem IsPPoint.isOKPoint {p : X} (hp : IsPPoint p) (ι : Type*) : IsOKPoint ι p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro U hU
  refine ⟨fun _ ↦ ⋂ n, U n, fun _ ↦ countable_iInter_mem.mpr hU, fun s hs x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs
  exact mem_iInter.mp (mem_iInter₂.mp hx i hi) s.card

/-- An OK point with an uncountable index set is a weak P-point in a T₁ space. -/
theorem IsOKPoint.isWeakPPoint [T1Space X] {ι : Type*} [Uncountable ι]
    {p : X} (hp : IsOKPoint ι p) : IsWeakPPoint p := by
  classical
  intro D hD hpD hpcl
  rcases D.eq_empty_or_nonempty with he | hne
  · simp only [he, closure_empty, mem_empty_iff_false] at hpcl
  let : Countable D := hD.to_subtype
  let : Nonempty D := hne.to_subtype
  let : Encodable D := Encodable.ofCountable D
  let e : ℕ → D := fun n ↦ (Encodable.decode (α := D) n).getD (Classical.arbitrary D)
  have he : Function.Surjective e := fun d ↦ ⟨Encodable.encode d, by simp [e]⟩
  let F (n : ℕ) : Set X := (fun k ↦ (e k).val) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  have hpF (n : ℕ) : p ∉ F n := by
    rintro ⟨k, _, hk⟩
    exact hpD (hk ▸ (e k).property)
  obtain ⟨V, hV, hVU⟩ := hp (fun n ↦ (F n)ᶜ)
    (fun n ↦ (hF n).isClosed.isOpen_compl.mem_nhds (hpF n))
  have hmeet (i : ι) : ∃ d : D, d.val ∈ V i := by
    obtain ⟨x, hxV, hxD⟩ := mem_closure_iff_nhds.mp hpcl _ (hV i)
    exact ⟨⟨x, hxD⟩, hxV⟩
  choose f hf using hmeet
  have hinf : ∃ d : D, (f ⁻¹' {d}).Infinite := by
    by_contra! h
    have : Countable ι := Set.Countable.of_preimage_singleton (fun d ↦ (h d).countable)
    exact Set.not_countable_univ (Set.countable_univ : (univ : Set ι).Countable)
  obtain ⟨d, hd⟩ := hinf
  obtain ⟨n, hn⟩ := he d
  obtain ⟨s, hsf, hscard⟩ := hd.exists_subset_card_eq (n + 1)
  have hsne : s.Nonempty := Finset.card_pos.mp (hscard ▸ Nat.succ_pos n)
  have hdV : d.val ∈ ⋂ i ∈ s, V i := by
    apply mem_iInter₂.mpr
    intro i hi
    have hfi : f i = d := hsf hi
    simpa only [hfi] using hf i
  have hdnot := hVU s hsne hdV
  apply hdnot
  rw [hscard]
  exact ⟨n, Nat.lt_succ_self n, congrArg Subtype.val hn⟩

end TopologyByExample.SpecialPoints

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeakPPoints
section _Consolidated_002

/-!
# A weak P-point which is not a P-point

The constructed OK ultrafilter is transported to the natural numbers and then
viewed as a point of their Stone–Čech remainder. Its OK property excludes
countable accumulation, while the preserved row-tail obstruction rules out
the P-point property. No additional set-theoretic hypothesis is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.LinkedFilters

/-- The combinatorial OK property is invariant under a bijection of the ground set. -/
theorem IsOKUltrafilter.map_equiv {ι α β : Type} {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (e : α ≃ β) : IsOKUltrafilter ι (u.map e) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := hu (fun n ↦ e ⁻¹' U n) hU
  refine ⟨fun x ↦ e '' V x, fun x ↦ ?_, fun E hE ↦ ?_⟩
  · change e ⁻¹' (e '' V x) ∈ u
    simpa using hV x
  · apply ((hVU E hE).image e).subset
    rintro z ⟨hzV, hzU⟩
    refine ⟨e.symm z, ⟨mem_iInter₂.mpr fun x hx ↦ ?_, ?_⟩, e.apply_symm_apply z⟩
    · obtain ⟨y, hy, hyz⟩ := mem_iInter₂.mp hzV x hx
      simpa only [← hyz, e.symm_apply_apply] using hy
    · simpa using hzU

/-- Combinatorial OK refinements give topological OK neighbourhoods in the remainder. -/
theorem IsOKUltrafilter.isOKPoint {ι : Type} {p : StoneCechRemainder}
    (hp : IsOKUltrafilter ι p.val) : SpecialPoints.IsOKPoint ι p := by
  classical
  intro U hU
  have hb (n : ℕ) : ∃ A : Set ℕ, A ∈ p.val ∧ StoneCechRemainder.basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp (hU n)
    exact ⟨A, hpA, hAU⟩
  choose A hA hAU using hb
  obtain ⟨V, hV, hVA⟩ := hp A hA
  refine ⟨fun x ↦ StoneCechRemainder.basicSet (V x), fun x ↦
    (StoneCechRemainder.isClopen_basicSet (V x)).isOpen.mem_nhds (hV x), ?_⟩
  intro E hE q hq
  apply hAU E.card
  apply (StoneCechRemainder.basic_subset_iff (finiteIntersection V E) (A E.card)).mpr
    (hVA E hE)
  change finiteIntersection V E ∈ q.val
  exact (biInter_mem E.finite_toSet).mpr fun x hx ↦ mem_iInter₂.mp hq x hx

end TopologyByExample.LinkedFilters

namespace TopologyByExample.SpecialPoints
open StoneCechRemainder LinkedFilters

/-- A topological P-point in the remainder has pseudointersections for all countable
families of members of its ultrafilter. -/
theorem IsPPoint.pseudointersection {p : StoneCechRemainder} (hp : IsPPoint p)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ p.val) :
    ∃ H ∈ p.val, ∀ n, (H \ A n).Finite := by
  let : CountableInterFilter (𝓝 p) := hp
  have hn : (⋂ n, basicSet (A n)) ∈ 𝓝 p := countable_iInter_mem.mpr fun n ↦
    (isClopen_basicSet (A n)).isOpen.mem_nhds (hA n)
  obtain ⟨_, ⟨H, rfl⟩, hpH, hH⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hn
  exact ⟨H, hpH, fun n ↦ (basic_subset_iff H (A n)).mp
    (fun _ hx ↦ mem_iInter.mp (hH hx) n)⟩

/-- There is a weak P-point of the Stone–Čech remainder which is not a P-point, in ZFC. -/
theorem exists_weakPPoint_not_pPoint :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ¬IsPPoint p := by
  classical
  obtain ⟨u, hu, hOK⟩ := LinkedMatrix.exists_row_ok_ultrafilter
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have hfree : (u.map e : Filter ℕ) ≤ cofinite := by
    intro s hs
    change e ⁻¹' s ∈ u
    apply hu
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hfree (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  let : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hpOK : IsOKPoint LinkedMatrix.Index p := (hOK.map_equiv e).isOKPoint
  refine ⟨p, hpOK.isWeakPPoint, fun hp ↦ ?_⟩
  let A (N : ℕ) : Set ℕ := e '' {z : LinkedMatrix.Ground | N ≤ z.1}
  have hA (N : ℕ) : A N ∈ p.val := by
    change e ⁻¹' A N ∈ u
    dsimp only [A]
    rw [e.preimage_image]
    exact hu (LinkedMatrix.row_tail_mem N)
  obtain ⟨H, hH, hHA⟩ := hp.pseudointersection A hA
  apply LinkedMatrix.no_row_pseudointersection hu
  refine ⟨e ⁻¹' H, hH, fun N ↦ ?_⟩
  have hf := (hHA N).preimage (f := e) e.injective.injOn
  simpa only [preimage_sdiff, A, e.preimage_image] using hf

/-- A fixed weak P-point which is not a P-point. -/
def weakNonPPoint : StoneCechRemainder := exists_weakPPoint_not_pPoint.choose

/-- The chosen point is a weak P-point. -/
theorem weakNonPPoint_isWeakPPoint : IsWeakPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.1

/-- The chosen point is not a P-point. -/
theorem weakNonPPoint_not_isPPoint : ¬IsPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.2

end TopologyByExample.SpecialPoints

end
end _Consolidated_002
