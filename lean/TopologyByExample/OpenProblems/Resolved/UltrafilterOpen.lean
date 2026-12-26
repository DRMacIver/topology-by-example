/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.Consolidated.GeneralLayer019

/-!
# Spaces whose nonempty open sets form an ultrafilter

Let the nonempty open sets of an infinite set be the members of a nonprincipal ultrafilter. Sets
outside the ultrafilter are discrete, so the space is biconnected; transpositions of two points
are homeomorphisms, so it is homogeneous. It can have any infinite cardinality.

If every member of the ultrafilter has the cardinality `𝔠` of the whole set, then the weight is
greater than `𝔠`: given `𝔠` nonempty open sets, a recursion of length `𝔠` splits the set into two
parts that both meet each of the given open sets, and one part is open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterOpenSets

open FrontierMined

universe u

variable {S : Type u}

/-- The set `S`, to be topologised by an ultrafilter. -/
def UltraSpace (_p : Ultrafilter S) : Type u := S

/-- The nonempty open sets are the members of the ultrafilter. -/
instance (p : Ultrafilter S) : TopologicalSpace (UltraSpace p) where
  IsOpen U := U.Nonempty → (U : Set S) ∈ p
  isOpen_univ _ := Filter.univ_mem
  isOpen_inter U V hU hV h := Filter.inter_mem (hU h.left) (hV h.right)
  isOpen_sUnion C hC h := by
    obtain ⟨x, U, hUC, hx⟩ := h
    exact Filter.mem_of_superset (hC U hUC ⟨x, hx⟩) (subset_sUnion_of_mem hUC)

variable {p : Ultrafilter S}

theorem isOpen_iff {U : Set (UltraSpace p)} : IsOpen U ↔ (U.Nonempty → (U : Set S) ∈ p) := Iff.rfl

/-- A set outside the ultrafilter has only trivial connected structure. -/
private theorem subsingleton_of_notMem {A : Set (UltraSpace p)} (hA : (A : Set S) ∉ p)
    (hc : IsPreconnected A) : A.Subsingleton := by
  have hcompl : (Aᶜ : Set S) ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hA
  intro x hx y hy
  by_contra hne
  obtain ⟨z, hzA, hz⟩ := hc (Aᶜ ∪ {x}) (Aᶜ ∪ (A \ {x}))
    (fun _ ↦ Filter.mem_of_superset hcompl subset_union_left)
    (fun _ ↦ Filter.mem_of_superset hcompl subset_union_left)
    (fun a ha ↦ by
      by_cases hax : a = x
      · exact Or.inl (Or.inr hax)
      · exact Or.inr (Or.inr ⟨ha, hax⟩))
    ⟨x, hx, Or.inr rfl⟩ ⟨y, hy, Or.inr ⟨hy, fun h ↦ hne h.symm⟩⟩
  rcases hz with ⟨h1 | h1, h2 | h2⟩
  · exact h1 hzA
  · exact h1 hzA
  · exact h2 hzA
  · exact h2.2 h1

instance biconnected : BiconnectedSpace (UltraSpace p) where
  isPreconnected_univ U V hU hV _ hUn hVn := by
    rw [univ_inter] at hUn hVn ⊢
    exact p.nonempty_of_mem (Filter.inter_mem (hU hUn) (hV hVn))
  partition_subsingleton A B hA hB hAB _ := by
    by_cases h : (A : Set S) ∈ p
    · refine Or.inr (subsingleton_of_notMem (fun h' ↦ ?_) hB)
      obtain ⟨x, hx⟩ := p.nonempty_of_mem (Filter.inter_mem h h')
      exact hAB.le_bot hx
    · exact Or.inl (subsingleton_of_notMem h hA)

/-- The space of a nonprincipal ultrafilter is homogeneous. -/
theorem homogeneous (hp : (p : Filter S) ≤ cofinite) : HomogeneousSpace (UltraSpace p) := by
  classical
  have key (x y : UltraSpace p) : Continuous (Equiv.swap x y : UltraSpace p → UltraSpace p) := by
    refine continuous_def.mpr fun U hU hne ↦ ?_
    obtain ⟨z, hz⟩ := hne
    have hUp : (U : Set S) ∈ p := hU ⟨_, hz⟩
    have hfin : (({x, y} : Set S)ᶜ) ∈ (p : Filter S) :=
      hp (((finite_singleton y).insert x).compl_mem_cofinite)
    refine Filter.mem_of_superset (Filter.inter_mem hUp hfin) fun a ha ↦ ?_
    have h1 : a ≠ x := fun h ↦ ha.2 (Or.inl h)
    have h2 : a ≠ y := fun h ↦ ha.2 (Or.inr h)
    change Equiv.swap x y a ∈ U
    have h3 : Equiv.swap x y (a : UltraSpace p) = a := Equiv.swap_apply_of_ne_of_ne h1 h2
    exact Set.mem_of_eq_of_mem h3 ha.1
  exact ⟨fun x y ↦ ⟨⟨Equiv.swap x y, key x y, by
    rw [Equiv.invFun_as_coe, Equiv.symm_swap]; exact key x y⟩, Equiv.swap_apply_left x y⟩⟩

/-- If a family of at most `𝔠` sets of size `𝔠` is given, some set meets each of them and contains
none of them. -/
theorem exists_split {ι : Type} (hι : #ι ≤ 𝔠) (B : ι → Set ℝ) (hB : ∀ i, 𝔠 ≤ #(B i)) :
    ∃ A : Set ℝ, ∀ i, (B i ∩ A).Nonempty ∧ (B i ∩ Aᶜ).Nonempty := by
  obtain ⟨Z, hZ⟩ := BrandenburgMysior.exists_partition (X := ℝ) (aleph0_le_mk ℝ) B
    (hι.trans mk_real.ge)
  have key (i : ι) (l : ℤ) : ∃ x ∈ B i, Z x = l := by
    have h1 := hZ i (le_antisymm (mk_set_le _) (mk_real.le.trans (hB i))) l
    have h2 : Nonempty ↥(B i ∩ Z ⁻¹' {l}) := by
      rw [← mk_ne_zero_iff, h1]
      exact mk_ne_zero ℝ
    obtain ⟨x, hx, hxl⟩ := h2
    exact ⟨x, hx, hxl⟩
  refine ⟨Z ⁻¹' {0}, fun i ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨x, hx, h⟩ := key i 0
    exact ⟨x, hx, h⟩
  · obtain ⟨x, hx, h⟩ := key i 1
    exact ⟨x, hx, fun h' ↦ one_ne_zero (h.symm.trans h')⟩

/-- A uniform ultrafilter on the real line gives a space of weight greater than `𝔠`. -/
theorem not_weight {p : Ultrafilter ℝ} (hp : ∀ s ∈ p, 𝔠 ≤ #s) :
    ¬ WeightAtMostContinuum (UltraSpace p) := by
  rintro ⟨B, hB, hcard⟩
  obtain ⟨A, hA⟩ := exists_split (ι := {b : B // b.val.Nonempty})
    ((Cardinal.mk_subtype_le _).trans hcard) (fun b ↦ b.val.val)
    (fun b ↦ hp _ (hB.isOpen b.val.property b.property))
  have key (C : Set (UltraSpace p)) (hC : (C : Set ℝ) ∈ p)
      (h : ∀ b : {b : B // b.val.Nonempty}, (b.val.val ∩ Cᶜ).Nonempty) : False := by
    obtain ⟨x, hx⟩ := p.nonempty_of_mem hC
    obtain ⟨b, hbB, hxb, hbC⟩ := hB.exists_subset_of_mem_open (a := x) hx (fun _ ↦ hC)
    obtain ⟨y, hy, hyC⟩ := h ⟨⟨b, hbB⟩, ⟨x, hxb⟩⟩
    exact hyC (hbC hy)
  by_cases h : A ∈ p
  · exact key A h fun b ↦ (hA b).2
  · refine key Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr h) fun b ↦ ?_
    obtain ⟨x, hx, hxA⟩ := (hA b).1
    exact ⟨x, hx, fun h' ↦ h' hxA⟩

theorem exists_uniform : ∃ p : Ultrafilter ℝ, ∀ s ∈ p, 𝔠 ≤ #s := by
  let F : Filter ℝ :=
    { sets := {s | #(sᶜ : Set ℝ) < 𝔠}
      univ_sets := by
        change #((univ : Set ℝ)ᶜ : Set ℝ) < 𝔠
        rw [compl_univ, mk_eq_zero]
        exact continuum_pos
      sets_of_superset := fun {s t} hs hst ↦
        (mk_le_mk_of_subset (compl_subset_compl.mpr hst)).trans_lt hs
      inter_sets := fun {s t} hs ht ↦ by
        change #((s ∩ t)ᶜ : Set ℝ) < 𝔠
        rw [compl_inter]
        exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hs ht) }
  have hF : F.NeBot := ⟨fun h ↦ by
    have h1 : (∅ : Set ℝ) ∈ F := h ▸ Filter.mem_bot
    have h2 : #((∅ : Set ℝ)ᶜ : Set ℝ) < 𝔠 := h1
    rw [compl_empty, mk_univ, mk_real] at h2
    exact lt_irrefl _ h2⟩
  refine ⟨Ultrafilter.of F, fun s hs ↦ ?_⟩
  by_contra h
  have h1 : sᶜ ∈ F := by
    change #((sᶜ)ᶜ : Set ℝ) < 𝔠
    rw [compl_compl]
    exact not_le.mp h
  exact Ultrafilter.compl_mem_iff_notMem.mp (Ultrafilter.of_le F h1) hs

/-- There is a biconnected homogeneous space of weight greater than `𝔠`. -/
theorem op10291 : Curated100Frontier10291 := by
  obtain ⟨p, hp⟩ := exists_uniform
  refine ⟨UltraSpace p, inferInstance, biconnected, homogeneous ?_, not_weight hp⟩
  intro s hs
  by_contra h
  have h1 := hp _ (Ultrafilter.compl_mem_iff_notMem.mpr h)
  have h2 : #(sᶜ : Set ℝ) < ℵ₀ := Cardinal.lt_aleph0_iff_set_finite.mpr hs
  exact absurd (h1.trans h2.le) (not_le.mpr Cardinal.aleph0_lt_continuum)

/-- There is a biconnected homogeneous space with more than `2 ^ 𝔠` points. -/
theorem op10293 : Curated100Frontier10293 := by
  refine ⟨UltraSpace (Filter.hyperfilter (Set (Set ℝ))), inferInstance, biconnected,
    homogeneous Filter.hyperfilter_le_cofinite, ?_⟩
  change ¬ #(Set (Set ℝ)) ≤ _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact not_le.mpr (Cardinal.cantor _)

end TopologyByExample.OpenProblems.Resolved.UltrafilterOpenSets
