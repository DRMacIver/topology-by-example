/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Resolved.EntangledSet
public import TopologyByExample.OpenProblems.Resolved.SplitUniversal
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.Separation

/-!
# A perfectly normal product of nonmetrizable compact spaces

For the CH counterexample to TBE-OP-0580, split two intervals at disjoint parts of
a single entangled sequence. For a proposed right-separated sequence in their product,
thin to a common pair of basic intervals and a common choice of sides. Entanglement
finds a later point on both required sides of an earlier one. Thus the product is
hereditarily Lindelöf, which gives perfect normality.

We use Deklan Webster's construction of the entangled sequence and split intervals.
The result is due to Todorčević.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EntangledProduct

open SplitUniversal CompactaAndHomogeneity

private abbrev Code := ↥(countableBasis ℝ) × Bool × Bool

variable {e : OmegaOne → ℝ}

/-- Only the index of the split point lies outside the countable code. -/
private def Fits (x : Split e) (i : OmegaOne) (c : Code) :=
  pos x ∈ c.1.val ∧ (c.2.1 = true → e i = pos x ∧ side x i = c.2.2) ∧
    (∀ j, e j = pos x → c.2.1 = true)

private theorem local_code {U : Set (Split e)} (ho : IsOpen U) {x : Split e} (hx : x ∈ U) :
    ∃ (i : OmegaOne) (c : Code), Fits x i c ∧ ∀ y : Split e, pos y ∈ c.1.val →
      (∀ j, e j = pos x → side y j = side x j) → y ∈ U := by
  obtain ⟨ε, hε, h⟩ := exists_nhds ho hx
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (Metric.mem_ball_self (x := pos x) hε) Metric.isOpen_ball
  have key (y : Split e) (hy : pos y ∈ V) := h y (by
    rw [← Real.dist_eq]
    exact hsub hy)
  by_cases H : ∃ i, e i = pos x
  · obtain ⟨i, hi⟩ := H
    exact ⟨i, (⟨V, hv⟩, true, side x i), ⟨hxv, fun _ ↦ ⟨hi, rfl⟩, fun _ _ ↦ rfl⟩, key⟩
  · exact ⟨⊥, (⟨V, hv⟩, false, false),
      ⟨hxv, by simp, fun j hj ↦ (H ⟨j, hj⟩).elim⟩, key⟩

private theorem same_side (he : Function.Injective e) {x y : Split e} {i j : OmegaOne}
    {c : Code} (hx : Fits x i c) (hy : Fits y j c)
    (h : (c.2.2 = false → e j ≤ e i) ∧ (¬ c.2.2 = false → e i ≤ e j)) :
    ∀ k, e k = pos x → side y k = side x k := by
  intro k hk
  have ht := hx.2.2 k hk
  obtain ⟨hi, hxi⟩ := hx.2.1 ht
  obtain ⟨hj, hyj⟩ := hy.2.1 ht
  have hki := he (hk.trans hi.symm)
  subst k
  rw [hxi]
  rcases lt_trichotomy (e j) (e i) with hlt | heq | hgt
  · have hf : c.2.2 = false := Classical.byContradiction fun ht' ↦ hlt.not_ge (h.2 ht')
    exact (side_of_lt (hj.symm.trans_lt hlt)).trans hf.symm
  · exact he heq ▸ hyj
  · have ht' : c.2.2 = true := Bool.eq_true_of_not_eq_false fun hf ↦ hgt.not_ge (h.1 hf)
    exact (side_of_gt (hgt.trans_eq hj)).trans ht'.symm

private theorem two_parts : Nonempty ((Bool × OmegaOne) ↪ OmegaOne) := by
  apply (le_def _ _).mp
  simp only [mk_prod, lift_id]
  exact mul_le_of_le (aleph0_le_mk _) ((lt_aleph0_of_finite _).le.trans (aleph0_le_mk _))
    le_rfl

/-- Under CH, split two intervals at uncountably many points each while keeping
the product perfectly normal. -/
public theorem exists_split_pair (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ u : Bool → OmegaOne → ℝ, (∀ b i, u b i ∈ Ioo (0 : ℝ) 1) ∧
      (∀ b, Function.Injective (u b)) ∧
      PerfectlyNormalSpace (Split (u false) × Split (u true)) := by
  classical
  obtain ⟨s, hs, hu, ent⟩ := EntangledSet.exists_entangled h
  obtain ⟨p⟩ := two_parts
  let u (b : Bool) (i : OmegaOne) := s (p (b, i))
  have hi (b : Bool) : Function.Injective (u b) := fun _ _ he ↦
    (Prod.mk.inj (p.injective (hs he))).2
  refine ⟨u, fun b i ↦ hu (p (b, i)), hi, ?_⟩
  refine @perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace _ _ _ ?_
  refine Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    isTopologicalBasis_opens fun x W hW hx ↦ ?_
  choose U V ho hv hxU hxV sub using fun a ↦
    isOpen_prod_iff.mp (hW a) (x a).1 (x a).2 (hx a)
  choose i c hc hU using fun a ↦ local_code (ho a) (hxU a)
  choose j d hd hV using fun a ↦ local_code (hv a) (hxV a)
  obtain ⟨⟨r, w⟩, hA⟩ := SplitUniversal.exists_uncountable_fiber fun a ↦ (c a, d a)
  let A := {a | (c a, d a) = (r, w)}
  let g (a : OmegaOne) (b : Bool) := p (b, if b then j a else i a)
  let t (b : Bool) := (if b then w else r).2.2 = false
  have hg (a : OmegaOne) (_ : a ∈ A) : Function.Injective (g a) :=
    fun _ _ he ↦ (Prod.mk.inj (p.injective he)).1
  obtain ⟨a, ha, z, hz, haz, hcomp⟩ := ent Bool t A g hA hg
  obtain ⟨ha₁, ha₂⟩ := Prod.mk.inj ha
  obtain ⟨hz₁, hz₂⟩ := Prod.mk.inj hz
  have hc' := hc z
  have hd' := hd z
  rw [hz₁, ← ha₁] at hc'
  rw [hz₂, ← ha₂] at hd'
  have h₁ := hcomp false
  have h₂ := hcomp true
  simp only [t, Bool.false_eq_true, ↓reduceIte, ← ha₁, ← ha₂] at h₁ h₂
  exact ⟨a, z, haz, sub a ⟨hU a _ hc'.1 (same_side (hi false) (hc a) hc' h₁),
    hV a _ hd'.1 (same_side (hi true) (hd a) hd' h₂)⟩⟩

/-- The known negative consistency direction of TBE-OP-0580. -/
public theorem of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ PrzymusinskiPerfectCompactProductMetrizableFactor := by
  obtain ⟨u, hu, hi, hp⟩ := exists_split_pair h
  have hm (b : Bool) : ¬MetrizableSpace (Split (u b)) := not_metrizable (hu b) (hi b)
  intro H
  exact (H (Split (u false)) (Split (u true)) inferInstance inferInstance inferInstance
    inferInstance hp).elim (hm false) (hm true)

end TopologyByExample.OpenProblems.Resolved.EntangledProduct
