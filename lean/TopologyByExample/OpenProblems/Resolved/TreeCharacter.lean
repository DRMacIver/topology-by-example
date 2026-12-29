/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanLargeCofinality

/-!
# A first-countable space over the countable ordinals

Use a family of branches indexed by subsets of the first uncountable ordinal.
The fibre over an ordinal consists of all Boolean functions on the family
constant on branches that agree at that level. On every bounded initial
segment only countably many coordinates are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeCharacter

variable (G : Set OmegaOne → OmegaOne → ℕ)

/-- The cube above a level is constant on classes of branches with the same node. -/
abbrev Space :=
  {p : OmegaOne × (Set OmegaOne → Bool) //
    ∀ D E, G D p.1 = G E p.1 → p.2 D = p.2 E}

/-- The zero section. -/
def base (a : OmegaOne) : Space G :=
  ⟨(a, fun _ ↦ false), fun _ _ _ ↦ rfl⟩

theorem base_embedding : IsEmbedding (base G) :=
  IsEmbedding.of_comp ((continuous_id.prodMk continuous_const).subtype_mk _)
    (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id

/-- A point marking one node at a level. -/
def node (a : OmegaOne) (D : Set OmegaOne) : Space G :=
  ⟨(a, fun E ↦ decide (G D a = G E a)), fun E F h ↦ by
    change decide (G D a = G E a) = decide (G D a = G F a)
    change G E a = G F a at h
    simp only [h]⟩

theorem first_countable
    (hG : ∀ D E μ, G D μ = G E μ → ∀ a ≤ μ, G D a = G E a) :
    FirstCountableTopology (Space G) := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let a := x.val.1
  let S := {y : Space G | y.val.1 ≤ a}
  have hS : IsOpen S :=
    (OmegaOne.isOpen_Iic a).preimage (continuous_fst.comp continuous_subtypeVal)
  let q (D : Set OmegaOne) := G D a
  let r : ℕ → Set OmegaOne := invFun q
  let f (y : S) : OmegaOne × (ℕ → Bool) := (y.val.val.1, fun n ↦ y.val.val.2 (r n))
  let g (p : OmegaOne × (ℕ → Bool)) : OmegaOne × (Set OmegaOne → Bool) :=
    (p.1, fun D ↦ p.2 (q D))
  have hf : Continuous f := by unfold f; fun_prop
  have hg : Continuous g := by unfold g; fun_prop
  have he : g ∘ f = fun y : S ↦ y.val.val := by
    funext y
    refine Prod.ext rfl (funext fun D ↦ ?_)
    have hr : q (r (q D)) = q D := invFun_eq (f := q) ⟨D, rfl⟩
    exact y.val.property _ _ (hG _ _ a hr _ y.property)
  have hi : IsInducing f := by
    refine IsInducing.of_comp hf hg ?_
    rw [he]
    exact (show IsInducing (fun y : Space G ↦ y.val) from ⟨rfl⟩).comp
      (show IsInducing (fun y : S ↦ y.val) from ⟨rfl⟩)
  let := hi.firstCountableTopology
  let z : S := ⟨x, show a ≤ a from le_rfl⟩
  rw [← show (𝓝 z).map Subtype.val = 𝓝 x from hS.isOpenEmbedding_subtypeVal.map_nhds_eq z]
  infer_instance

/-- The open set in which the branch indexed by a fixed set is unmarked. -/
def omitBranch (D : Set OmegaOne) : Set (Space G) := {x | x.val.2 D = false}

theorem open_omitBranch (D : Set OmegaOne) : IsOpen (omitBranch G D) :=
  (isOpen_discrete {false}).preimage
    (show Continuous (fun x : Space G ↦ x.val.2 D) by fun_prop)

theorem node_notMem (a : OmegaOne) (D : Set OmegaOne) :
    node G a D ∉ omitBranch G D := by
  simp [omitBranch, node]

theorem node_tendsto {a : OmegaOne} (D : ℕ → Set OmegaOne)
    (hi : Injective fun i ↦ G (D i) a) :
    Tendsto (fun i ↦ node G a (D i)) atTop (𝓝 (base G a)) := by
  apply tendsto_subtype_rng.mpr
  refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun E ↦ ?_)
  apply tendsto_const_nhds.congr'
  by_cases h : ∃ n, G (D n) a = G E a
  · obtain ⟨n, hn⟩ := h
    filter_upwards [eventually_gt_atTop n] with m hm
    have hne : G (D m) a ≠ G E a := fun he ↦ hm.ne' (hi (he.trans hn.symm))
    simp only [hne, decide_false]
  · push Not at h
    exact Eventually.of_forall fun n ↦ by simp only [h n, decide_false]

end TopologyByExample.OpenProblems.Resolved.TreeCharacter
