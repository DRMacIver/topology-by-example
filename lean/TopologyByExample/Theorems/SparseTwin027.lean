/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.SparseTwin028

/-!
# `TopologyByExample.Theorems.SparseTwin027`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BiconnectedNonT0
section _Consolidated_001

/-!
# A biconnected space that is not `T₀` is extremally disconnected

A biconnected space that is not `T₀` has at most three points
(`TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0`), two of which, `a ≠ b`, are
inseparable. Suppose two nonempty open sets `U` and `V` were disjoint. They cannot cover the space,
which is preconnected, so there are points `x ∈ U`, `y ∈ V` and `d ∉ U ∪ V`; any two of them are
separated by `U` or `V`. Adding `a`, or `b` if `a` is one of `x, y, d`, gives four distinct points,
which is impossible. So any two nonempty open sets meet, the closure of every nonempty open set is
the whole space, and the space is extremally disconnected.

The declarations are in the namespace `TopologyByExample.BiconnectedNonT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedNonT0

variable {X : Type*} [TopologicalSpace X]

/-- Four pairwise distinct points cannot all lie among three given points. -/
theorem not_four_of_three_cover {Y : Type*} {u v w : Y} (hcov : ∀ e : Y, e = u ∨ e = v ∨ e = w)
    {p₁ p₂ p₃ p₄ : Y} (h12 : p₁ ≠ p₂) (h13 : p₁ ≠ p₃) (h14 : p₁ ≠ p₄) (h23 : p₂ ≠ p₃)
    (h24 : p₂ ≠ p₄) (h34 : p₃ ≠ p₄) : False := by
  rcases hcov p₁ with rfl | rfl | rfl <;> rcases hcov p₂ with rfl | rfl | rfl <;>
    rcases hcov p₃ with rfl | rfl | rfl <;> rcases hcov p₄ with rfl | rfl | rfl <;>
    simp_all

/-- In a biconnected space that is not `T₀`, any two nonempty open sets meet. -/
theorem inter_nonempty [BiconnectedSpace X] (h : ¬T0Space X) {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty) : (U ∩ V).Nonempty := by
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  obtain ⟨u, v, w, hcov⟩ := BiconnectedSpace.exists_three_cover_of_not_t0 h
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  obtain ⟨x, hx⟩ := hUn
  obtain ⟨y, hy⟩ := hVn
  have hyU : y ∉ U := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) y ⟨h, hy⟩
  have hxV : x ∉ V := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) x ⟨hx, h⟩
  obtain ⟨d, hd⟩ : ∃ d, d ∉ U ∪ V := by
    by_contra! hall
    obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV (fun z _ ↦ hall z) ⟨x, trivial, hx⟩
      ⟨y, trivial, hy⟩
    exact (eq_empty_iff_forall_notMem.1 hUV) z hz
  have hdU : d ∉ U := fun h ↦ hd (Or.inl h)
  have hdV : d ∉ V := fun h ↦ hd (Or.inr h)
  have hxy : x ≠ y := by rintro rfl; exact hyU hx
  have hxd : x ≠ d := by rintro rfl; exact hdU hx
  have hyd : y ≠ d := by rintro rfl; exact hdV hy
  have key : ∀ p q : X, Inseparable p q → p ∈ ({x, y, d} : Set X) →
      q ∈ ({x, y, d} : Set X) → p = q := by
    intro p q hpq hp hq
    have h1 := hpq.mem_open_iff hU
    have h2 := hpq.mem_open_iff hV
    rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;> tauto
  by_cases ha : a ∈ ({x, y, d} : Set X)
  · have hb : b ∉ ({x, y, d} : Set X) := fun hb ↦ hne (key a b hab ha hb)
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hb
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm hb.1) hyd (Ne.symm hb.2.1)
      (Ne.symm hb.2.2)
  · simp only [mem_insert_iff, mem_singleton_iff, not_or] at ha
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm ha.1) hyd (Ne.symm ha.2.1)
      (Ne.symm ha.2.2)

/-- A biconnected space that is not `T₀` is extremally disconnected. -/
theorem extremallyDisconnected [BiconnectedSpace X] (h : ¬T0Space X) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUn
  · simp
  convert isOpen_univ
  refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun V hV hz ↦ ?_
  rw [inter_comm]
  exact inter_nonempty h hU hV hUn ⟨z, hz⟩

end TopologyByExample.BiconnectedNonT0

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedSmallNormal
section _Consolidated_002

/-!
# Complete normality of non-T₀ biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- A space with at most two topological indistinguishability classes is completely normal. -/
theorem completelyNormalSpace_of_two_inseparable_classes (a b : X)
    (h : ∀ x, Inseparable a x ∨ Inseparable b x) : CompletelyNormalSpace X := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact separatedNhds_iff_disjoint.mp
      ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, subset_rfl, disjoint_empty _⟩
  have memcl {A : Set X} {u v : X} (hu : u ∈ A) (huv : Inseparable u v) : v ∈ closure A :=
    closure_mono (singleton_subset_iff.mpr hu) (specializes_iff_mem_closure.mp huv.specializes)
  have hxy : ¬Inseparable x y := fun hxy ↦ Set.disjoint_left.mp hst (memcl hx hxy) hy
  have hcover (z : X) : z ∈ closure s ∨ z ∈ closure t := by
    rcases h x with hax | hbx <;> rcases h y with hay | hby
    · exact (hxy (hax.symm.trans hay)).elim
    · exact (h z).elim (fun haz ↦ Or.inl (memcl hx (hax.symm.trans haz)))
        (fun hbz ↦ Or.inr (memcl hy (hby.symm.trans hbz)))
    · exact (h z).elim (fun haz ↦ Or.inr (memcl hy (hay.symm.trans haz)))
        (fun hbz ↦ Or.inl (memcl hx (hbx.symm.trans hbz)))
    · exact (hxy (hbx.symm.trans hby)).elim
  apply separatedNhds_iff_disjoint.mp
  refine ⟨(closure t)ᶜ, (closure s)ᶜ, isClosed_closure.isOpen_compl,
    isClosed_closure.isOpen_compl, ?_, ?_, ?_⟩
  · exact fun x hx ht ↦ Set.disjoint_left.mp hts hx ht
  · exact fun y hy hs ↦ Set.disjoint_left.mp hst hs hy
  · exact Set.disjoint_left.mpr fun z hz ht ↦ (hcover z).elim ht hz

/-- A biconnected space which is not T₀ is completely normal. -/
theorem completelyNormalSpace_of_biconnected_not_t0 [BiconnectedSpace X]
    (h : ¬T0Space X) : CompletelyNormalSpace X := by
  classical
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  obtain ⟨u, v, w, hcov⟩ := BiconnectedSpace.exists_three_cover_of_not_t0 h
  have hsmall : ({a,b}ᶜ : Set X).Subsingleton := by
    intro c hc d hd
    have ha := hcov a
    have hb := hcov b
    have hcc := hcov c
    have hdd := hcov d
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hc hd
    grind
  by_cases hex : ∃ c : X, c ≠ a ∧ c ≠ b
  · obtain ⟨c, hca, hcb⟩ := hex
    apply completelyNormalSpace_of_two_inseparable_classes a c
    intro z
    by_cases hza : z = a
    · exact Or.inl (hza ▸ Inseparable.refl a)
    by_cases hzb : z = b
    · exact Or.inl (hzb ▸ hab)
    have hzc : z = c := hsmall (by simp [hza, hzb]) (by simp [hca, hcb])
    exact Or.inr (hzc ▸ Inseparable.refl c)
  · apply completelyNormalSpace_of_two_inseparable_classes a a
    intro z
    by_cases hza : z = a
    · exact Or.inl (hza ▸ Inseparable.refl a)
    have hzb : z = b := by by_contra hzb; exact hex ⟨z, hza, hzb⟩
    exact Or.inl (hzb ▸ hab)
end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DispersionT0
section _Consolidated_003

/-!
# Separation at a dispersion point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- If a dispersion point is inseparable from another point, the whole space is indiscrete. -/
theorem indiscreteTopology_of_dispersion_inseparable [PreconnectedSpace X] {p q : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hpq : Inseparable p q) (hne : p ≠ q) :
    IndiscreteTopology X := by
  have hc : IsPreconnected ({p}ᶜ : Set X) := by
    rw [compl_eq_univ_sdiff]
    exact IsPreconnected.diff_singleton_of_inseparable isPreconnected_univ hpq hne (mem_univ q)
  have hs := hp _ subset_rfl hc
  have h (x : X) : Inseparable p x := by
    by_cases hx : x = p
    · subst x
      exact Inseparable.refl p
    · have hxq : x = q := hs hx hne.symm
      simpa only [hxq] using hpq
  exact .of_forall_inseparable fun x y ↦ (h x).symm.trans (h y)

/-- A space with a dispersion point that is not T₀ is indiscrete. -/
theorem indiscreteTopology_of_hasDispersionPoint_not_t0 [HasDispersionPoint X]
    (h : ¬T0Space X) : IndiscreteTopology X := by
  classical
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  by_cases ha : a = p
  · subst a
    exact indiscreteTopology_of_dispersion_inseparable hp hab hne
  by_cases hb : b = p
  · subst b
    exact indiscreteTopology_of_dispersion_inseparable hp hab.symm hne.symm
  have hc : IsPreconnected ({a, b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hs := hp _ (by simpa only [insert_subset_iff, singleton_subset_iff, mem_compl_iff,
    mem_singleton_iff] using And.intro ha hb) hc
  exact (hne (hs (by simp) (by simp))).elim

end TopologyByExample

end
end _Consolidated_003
