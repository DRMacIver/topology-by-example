/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Countable

/-!
# Rigidity survives sums of disjoint dense pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin
open Cardinal hiding univ

variable {I J : Type*} {S : I → Set Branch} {T : J → Set Branch}
    {Y : Type*} [TopologicalSpace Y]

/-- Near each point an open embedding into a sum is an open
embedding into one fixed summand. -/
theorem local_lift {X : I → Type*} [∀ i, TopologicalSpace (X i)]
    {e : Y → Σ i, X i} {i : I} {U : Set Y} (he : IsOpenEmbedding e) (ho : IsOpen U)
    (h : U ⊆ e ⁻¹' range (Sigma.mk i)) :
    ∃ f : U → X i, IsOpenEmbedding f ∧ ∀ z : U, Sigma.mk i (f z) = e z.val := by
  choose f hf using fun z : U ↦ (show e z ∈ range (Sigma.mk i) from h z.property)
  refine ⟨f, IsOpenEmbedding.of_comp f IsOpenEmbedding.sigmaMk ?_, hf⟩
  rw [show Sigma.mk i ∘ f = e ∘ Subtype.val from funext hf]
  exact he.comp ho.isOpenEmbedding_subtypeVal

/-- Every point of the source must have the same branch coordinate
in the two target sums, even for unrelated dense families. -/
theorem sum_agree (hs : ∀ i, Dense (S i)) (ht : ∀ j, Dense (T j))
    {e : Y → Σ i, Lift (S i)} {g : Y → Σ j, Lift (T j)}
    (he : IsOpenEmbedding e) (hg : IsOpenEmbedding g) (y : Y) :
    project (e y).2 = project (g y).2 := by
  let i := (e y).1
  let j := (g y).1
  let U := (e ⁻¹' range (Sigma.mk i)) ∩ (g ⁻¹' range (Sigma.mk j))
  have ho : IsOpen U :=
    (IsOpenEmbedding.sigmaMk.isOpen_range.preimage he.continuous).inter
      (IsOpenEmbedding.sigmaMk.isOpen_range.preimage hg.continuous)
  let z : U := ⟨y, ⟨(e y).2, rfl⟩, ⟨(g y).2, rfl⟩⟩
  obtain ⟨a, ha, heq⟩ := local_lift he ho (i := i) inter_subset_left
  obtain ⟨b, hb, hge⟩ := local_lift hg ho (i := j) inter_subset_right
  have hi : Injective (@Sigma.mk I (fun i ↦ Lift (S i)) i) := sigma_mk_injective
  have h1 : a z = (e y).2 := hi (heq z)
  have hj : Injective (@Sigma.mk J (fun j ↦ Lift (T j)) j) := sigma_mk_injective
  have h2 : b z = (g y).2 := hj (hge z)
  have hr := agree (hs i) (ht j) ha hb z
  rwa [h1, h2] at hr

/-- The sum on any pairwise disjoint family of dense subsets is rigid. -/
theorem rigid_sum (hs : ∀ i, Dense (S i)) (hp : Pairwise (Disjoint on S)) :
    RigidSpace (Σ i, Lift (S i)) := by
  let p (z : Σ i, Lift (S i)) := project z.2
  have hi : Injective p := by
    rintro ⟨i, x⟩ ⟨j, y⟩ h
    change project x = project y at h
    have hij : i = j := by
      by_contra hn
      exact disjoint_left.mp (hp hn) x.val.property (show project x ∈ S j by
        rw [h]; exact y.val.property)
    subst j
    exact congrArg (Sigma.mk i) (project_injective h)
  refine ⟨fun f ↦ ?_⟩
  ext1 x
  exact hi (sum_agree hs hs f.isOpenEmbedding .id x)

/-- The topological sum of the individual eventual equality classes. -/
abbrev Total := Σ i, Piece i

/-- The sum maps continuously and bijectively to the full refinement. -/
def forgetClass (x : Total) : Lift univ := includeTrace x.2

theorem forget_bijective : Continuous forgetClass ∧ Bijective forgetClass := by
  refine ⟨continuous_sigma_iff.mpr (fun i ↦ (embedding direction (fibre i)).continuous),
    ?_, fun z ↦ ⟨⟨label (project z), ⟨⟨project z, rfl⟩⟩⟩, project_injective rfl⟩⟩
  rintro ⟨i, x⟩ ⟨j, y⟩ h
  have he : project x = project y := congrArg (project (q := direction) (S := univ)) h
  have hij : i = j := (show label (project x) = i from x.val.property).symm.trans
    ((congrArg label he).trans y.val.property)
  subst j
  exact congrArg (Sigma.mk i) (project_injective he)

theorem total_rigid : RigidSpace Total :=
  rigid_sum dense_fibre fun i _ h ↦ disjoint_left.mpr fun x hi hj ↦
    h ((show label x = i from hi).symm.trans hj)

end TopologyByExample.RigidTraces
