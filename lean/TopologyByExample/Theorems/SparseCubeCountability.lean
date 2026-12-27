/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Spaces.TightSigma.Sequences
public import TopologyByExample.Theorems.CountableSpread

/-!
# Chain condition, spread and sequence properties of sparse products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

section Pointed

variable [Zero Y] (M : Model X D Y)

include M in
/-- The whole product is ccc and the image is dense. -/
theorem ccc [SeparableSpace Y] :
    ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing ⟨M.embedding.isInducing, M.dense⟩
    (ccc_pi_of_separable (Y := fun _ : D ↦ Y))

include M in
/-- Points with a single nonzero coordinate form a large discrete subspace. -/
theorem not_spread [Uncountable D] [Nontrivial Y] [T1Space Y] : ¬CountableSpread X := by
  classical
  intro hs
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  let y (i : D) : D → Y := update 0 i v
  have hf (i : D) : (support (y i)).Finite := by
    refine (finite_singleton i).subset fun j hj ↦ ?_
    by_contra hn
    exact hj (update_of_ne hn _ _)
  choose x hx using fun i ↦ M.finite _ (hf i)
  apply not_countable (α := D)
  refine CountableSpread.countable_index x (fun i ↦ {z | M.f z i ≠ 0})
    (fun i ↦ isClosed_singleton.isOpen_compl.preimage (M.eval i)) ?_
  intro i j
  change M.f (x j) i ≠ 0 ↔ _
  rw [hx j]
  by_cases h : i = j
  · subst i
    exact iff_of_true ((update_self _ _ _).trans_ne hv) rfl
  exact iff_of_false (fun hh ↦ hh (update_of_ne h _ _)) h

include M in
/-- A sequence diagonal can be taken on countably many coordinates. -/
theorem alpha [FirstCountableTopology Y] : Alpha.Space .one X := by
  have : Alpha.Space .one (range M.f) :=
    TightSigma.alpha_of_support fun _ ⟨x, h⟩ ↦ h ▸ M.small x
  exact Alpha.of_embedding M.embedding.toHomeomorph.isEmbedding

/-- Countably many points and all their limits have support in a single countable set. -/
theorem common [T1Space Y] {A : Set X} (ha : A.Countable) :
    ∃ S : Set D, S.Countable ∧ ∀ x ∈ closure A, support (M.f x) ⊆ S := by
  refine ⟨_, ha.biUnion fun x _ ↦ M.small x, ?_⟩
  intro x hx d hd
  have ho : IsOpen {z | M.f z d ≠ 0} :=
    isClosed_singleton.isOpen_compl.preimage (M.eval d)
  obtain ⟨z, hz, hza⟩ := mem_closure_iff.mp hx _ ho hd
  exact mem_iUnion₂.mpr ⟨z, hza, hz⟩

include M in
/-- Every separable subspace has a countable base. -/
theorem second [SecondCountableTopology Y] [T1Space Y] (A : Set X) [SeparableSpace A] :
    SecondCountableTopology A := by
  classical
  obtain ⟨E, he, hd⟩ := exists_countable_dense A
  obtain ⟨S, hs, h⟩ := M.common (he.image Subtype.val)
  have := hs.to_subtype
  let f (x : A) (d : S) := M.f x.val d.val
  let g (z : S → Y) (d : D) := if hd : d ∈ S then z ⟨d, hd⟩ else 0
  have hg : Continuous g := by
    apply continuous_pi
    intro d
    by_cases h : d ∈ S
    · simp only [g, dite_eq_left h]
      exact continuous_apply _
    simp only [g, dite_eq_right h]
    exact continuous_const
  have eq : g ∘ f = M.f ∘ Subtype.val := by
    funext x d
    by_cases h' : d ∈ S
    · simp only [comp_apply, g, f, dite_eq_left h']
    simp only [comp_apply, g, dite_eq_right h']
    have hx := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd x))
    exact Eq.symm (not_ne_iff.mp fun hn ↦ h' (h _ hx hn))
  have hi : IsInducing f := IsInducing.of_comp
    (continuous_pi fun d ↦ (M.eval d.val).comp continuous_subtypeVal) hg
    (eq.symm ▸ M.embedding.isInducing.comp IsInducing.subtypeVal)
  exact hi.secondCountableTopology

end Pointed

variable [AddGroup Y] (M : Model X D Y)

include M in
/-- The Fréchet property is inherited from the countable-support product. -/
theorem frechet [SecondCountableTopology Y] : FrechetUrysohnSpace X := by
  have : FrechetUrysohnSpace (range M.f) :=
    TightSigma.frechet_of_support fun _ ⟨x, h⟩ ↦ h ▸ M.small x
  exact M.embedding.toHomeomorph.isInducing.frechetUrysohnSpace

end Model

end TopologyByExample.SparseCube
