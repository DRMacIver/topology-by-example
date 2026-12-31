/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PuncturedGroup.Triangular
public import TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork

/-!
# The closure of a discrete family of real functions

The domain is dense in the cube, so a countable family of functions is
controlled by countably many coordinates. The initial projections of the
domain are countable. Evaluation at representatives of one such projection
induces the topology on the entire closure of the family.

The outline (small discrete families, dependence on a bounded set of columns, countably
many evaluations on the closure) follows Deklan Webster's counterexample to TBE-OP-0831.
The hereditary Lindelöf property is their `StrongSCpNetwork.cp_hl`, and the deduction of
separability from the first power is adapted from their `StrongGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PuncturedGroup

open TopologicalSpace

open FinallyDense

variable {X : Set Cube}

private theorem neighbourhood (f : CpSpace X) (x : X) (W : Set ℝ) (hw : IsOpen W)
    (hx : f.val x ∈ W) :
    ∃ s : Finset OmegaOne, ∀ y : X, y.val ∈ cyl s x.val → f.val y ∈ W := by
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (hw.preimage f.property)
  have hmem : x ∈ Subtype.val ⁻¹' V := he.symm ▸ hx
  obtain ⟨s, hs⟩ := exists_cyl (hv.mem_nhds hmem)
  exact ⟨s, fun y hy ↦ show y ∈ f.val ⁻¹' W from he ▸ (show y ∈ Subtype.val ⁻¹' V from hs hy)⟩

private theorem depends (h : Full X) [SeparableSpace X] (f : CpSpace X) :
    ∃ β, ∀ x y : X, (∀ ν < β, x.val ν = y.val ν) → f.val x = f.val y := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have : Countable D := hd.to_subtype
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  have small (p : D) (W : ↥(countableBasis ℝ)) : ∃ s : Finset OmegaOne, f.val p.val ∈ W.val →
      ∀ y : X, y.val ∈ cyl s p.val.val → f.val y ∈ W.val := by
    by_cases hp : f.val p.val ∈ W.val
    · obtain ⟨s, hs⟩ := neighbourhood f p.val W.val (isOpen_of_mem_countableBasis W.property) hp
      exact ⟨s, fun _ ↦ hs⟩
    exact ⟨∅, fun he ↦ (hp he).elim⟩
  choose s hs using small
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion fun p ↦
    countable_iUnion fun W ↦ (s p W).countable_toSet)
  obtain ⟨β, hβ⟩ := exists_gt α
  refine ⟨β, fun x y hxy ↦ ?_⟩
  by_contra hne
  obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation hne
  obtain ⟨W, hw, hx', hw'⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hu
  obtain ⟨a, ha⟩ := neighbourhood f x W (isOpen_of_mem_countableBasis hw) hx'
  obtain ⟨b, hb⟩ := neighbourhood f y V hv hy
  have hopen := (isClopen_cyl (a ∪ b) x.val).isOpen.preimage
    (continuous_subtypeVal (p := (· ∈ X)))
  obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _ hopen ⟨x, mem_cyl_self _ _⟩
  let w : ↥(countableBasis ℝ) := ⟨W, hw⟩
  let q : D := ⟨p, hpD⟩
  have hp' : p.val ∈ cyl (a ∪ b) x.val := hp
  have hq : f.val q.val ∈ w.val := ha p fun ν hν ↦ hp' ν (Finset.mem_union_left _ hν)
  let u : Cube := fun ν ↦ if ν ∈ b then y.val ν else p.val ν
  obtain ⟨z, hz⟩ := h (s q w ∪ b) u
  refine Set.disjoint_left.mp hdis (hw' (hs q w hq z ?_)) (hb z ?_)
  · intro ν hν
    rw [hz ν (Finset.mem_union_left _ hν)]
    by_cases hn : ν ∈ b
    · have ht : ν < β := (hα (mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨w, hν⟩⟩)).trans_lt hβ
      exact (ite_eq_left hn).trans
        ((hxy ν ht).symm.trans (hp' ν (Finset.mem_union_right _ hn)).symm)
    exact ite_eq_right hn
  exact fun ν hν ↦ (hz ν (Finset.mem_union_right _ hν)).trans (ite_eq_left hν)

private theorem closure_depends (h : Full X) [SeparableSpace X] {D : Set (CpSpace X)}
    (hd : D.Countable) :
    ∃ β, ∀ f ∈ closure D, ∀ x y : X, proj β x = proj β y → f.val x = f.val y := by
  have : Countable D := hd.to_subtype
  choose β hβ using fun f : D ↦ depends h f.val
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  refine ⟨γ, fun f hf x y hxy ↦ ?_⟩
  have hc (p : X) : Continuous fun g : CpSpace X ↦ g.val p :=
    (continuous_apply p).comp continuous_subtypeVal
  apply closure_minimal _ (isClosed_eq (hc x) (hc y)) hf
  intro g hg
  refine hβ ⟨g, hg⟩ x y fun ν hν ↦ ?_
  exact congrFun hxy ⟨ν, hν.trans_le (hγ (mem_range_self _))⟩

/-- Every discrete family of real functions has a first countable closure. -/
theorem first_countable (h : Properties X) (D : Set (CpSpace X)) (hd : IsDiscrete D) :
    FirstCountableTopology (closure D) := by
  have : HereditarilyLindelofSpace (CpSpace X) := StrongSCpNetwork.cp_hl h.powers
  have hD : D.Countable := (HereditarilyLindelofSpace.isLindelof D).countable_of_isDiscrete hd
  have : SeparableSpace X := by
    have := (h.powers 1).out univ
    have ho : Surjective fun z : (univ : Set (Fin 1 → X)) ↦ z.val 0 :=
      fun x ↦ ⟨⟨fun _ ↦ x, mem_univ _⟩, rfl⟩
    exact ho.denseRange.separableSpace ((continuous_apply 0).comp continuous_subtypeVal)
  obtain ⟨β, hb⟩ := closure_depends h.full hD
  let R := range (proj (X := X) β)
  have : Countable R := (h.small β).to_subtype
  choose rep hrep using fun r : R ↦ r.property
  let F (g : closure D) (r : R) := g.val.val (rep r)
  let G (u : R → ℝ) (x : X) := u ⟨proj β x, mem_range_self x⟩
  have hf : Continuous F := continuous_pi fun r ↦ (continuous_apply (rep r)).comp
    (continuous_subtypeVal.comp continuous_subtypeVal)
  have hg : Continuous G := continuous_pi fun x ↦ continuous_apply _
  have hgf : G ∘ F = (Subtype.val : CpSpace X → X → ℝ) ∘
      (Subtype.val : closure D → CpSpace X) :=
    funext fun g ↦ funext fun x ↦ hb _ g.property _ x (hrep ⟨_, mem_range_self x⟩)
  have hi : IsInducing F := by
    apply IsInducing.of_comp hf hg
    rw [hgf]
    have h₁ : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
    have h₂ : IsInducing (Subtype.val : closure D → CpSpace X) := IsInducing.subtypeVal
    exact h₁.comp h₂
  exact hi.firstCountableTopology

end TopologyByExample.OpenProblems.Resolved.PuncturedGroup
