/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.OkunevTamanoPartition
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ObstructionRays

/-!
# Reznichenko's ray spaces with Lindelöf finite powers

Let `M` be a set of reals meeting every fat closed set (`MeetsFat`), and let `S ⊇ M`. This file
transfers the Okunev–Tamano theorem (`IsolatedOutside.lindelofSpace_pi`) to the spaces Reznichenko
builds on `S`:

* `S` as a subspace of `IsolatedOutside M` (Reznichenko's `S[M]`: the points of `S \ M` are
  isolated) is a closed subspace, so its finite powers are Lindelöf
  (`IsolatedOutside.lindelofSpace_pi_subtype`);
* every continuous image of it has Lindelöf finite powers
  (`IsolatedOutside.lindelofSpace_pi_of_surjective`); in particular, for `T` disjoint from `M`,
  `LeftRays S T` and `RightRays S T` (Reznichenko's `S(M]` and `S[M)` for `T = S \ M`) are such
  images, a ray at a point outside `M` being the union of a Euclidean open ray and an isolated point
  (`lindelofSpace_pi_leftRays`, `lindelofSpace_pi_rightRays`).

Combined with `exists_okunevTamano_partition`, this gives the spaces of Reznichenko's Theorem 5
(`exists_reznichenko_rays`): disjoint `A`, `B` with `C = (A ∪ B)ᶜ` dense and uncountable, such that
for `L = A ∪ C` and `R = B ∪ C` all finite powers of `LeftRays L (L \ A)` and of
`RightRays R (R \ B)` are Lindelöf.

## References

* E. Reznichenko, *The product of Lindelöf groups and `ℝ`-factorizability*, arXiv:2303.06369
  (Section 3, Statement 1 and Proposition 1).
* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FreeBoolean

namespace IsolatedOutside

variable {M S : Set ℝ}

/-- If `M` meets every fat closed set and `M ⊆ S`, every finite power of `S`, as a subspace of
`IsolatedOutside M`, is Lindelöf. -/
theorem lindelofSpace_pi_subtype (hM : MeetsFat M) (hS : M ⊆ S) (ι : Type*) [Finite ι] :
    LindelofSpace (ι → {x : IsolatedOutside M // toReal x ∈ S}) := by
  have := lindelofSpace_pi hM ι
  have hcl : IsClosedEmbedding (Subtype.val : {x : IsolatedOutside M // toReal x ∈ S} → _) :=
    (isClosed_of_subset hS).isClosedEmbedding_subtypeVal
  exact (IsClosedEmbedding.piMap fun _ : ι => hcl).LindelofSpace

/-- If `M` meets every fat closed set and `M ⊆ S`, every finite power of a continuous image of
`S`, as a subspace of `IsolatedOutside M`, is Lindelöf. -/
theorem lindelofSpace_pi_of_surjective (hM : MeetsFat M) (hS : M ⊆ S) {Z : Type*}
    [TopologicalSpace Z] {g : {x : IsolatedOutside M // toReal x ∈ S} → Z} (hg : Continuous g)
    (hsurj : Function.Surjective g) (ι : Type*) [Finite ι] : LindelofSpace (ι → Z) := by
  have := lindelofSpace_pi_subtype hM hS ι
  refine ⟨?_⟩
  have h := isLindelof_range (continuous_pi fun i => hg.comp (continuous_apply i) :
    Continuous fun (p : ι → {x : IsolatedOutside M // toReal x ∈ S}) i => g (p i))
  convert h
  refine (eq_univ_of_forall fun z => ?_).symm
  choose g' hg' using hsurj
  exact ⟨fun i => g' (z i), funext fun i => hg' (z i)⟩

/-- At a point of `S` outside `M`, every point near it in the subspace `S` of
`IsolatedOutside M` is equal to it. -/
theorem eventually_eq_of_notMem {x : {x : IsolatedOutside M // toReal x ∈ S}}
    (hx : toReal x.val ∉ M) : ∀ᶠ y in 𝓝 x, y = x := by
  have hopen : IsOpen (Subtype.val ⁻¹' {x.val} : Set {x : IsolatedOutside M // toReal x ∈ S}) :=
    (isOpen_singleton hx).preimage continuous_subtypeVal
  filter_upwards [hopen.mem_nhds (mem_preimage.2 rfl)] with y hy
  exact Subtype.ext hy

end IsolatedOutside

/-- A map into a ray space is continuous if its composition with the inclusion is continuous and
it is locally constant at the points mapped into `T`. -/
theorem continuous_toRaySpace {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]
    {S T : Set α} {X : Type*} [TopologicalSpace X] {g : X → RaySpace S T}
    (hg : Continuous fun x => (g x).val)
    (hT : ∀ x, (g x).val ∈ T → ∀ᶠ y in 𝓝 x, (g y).val = (g x).val) : Continuous g := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  rw [ContinuousAt, RaySpace.nhds_eq]
  refine tendsto_inf.2 ⟨tendsto_comap_iff.2 (hg.tendsto x),
    tendsto_iInf.2 fun t => tendsto_iInf.2 fun ht => tendsto_principal.2 ?_⟩
  rcases lt_trichotomy (g x).val t with hlt | heq | hgt
  · filter_upwards [hg.tendsto x (Iio_mem_nhds hlt)] with y hy
    exact iff_of_true (le_of_lt hy) hlt.le
  · filter_upwards [hT x (heq ▸ ht)] with y hy
    simp only [hy]
  · filter_upwards [hg.tendsto x (Ioi_mem_nhds hgt)] with y hy
    exact iff_of_false (not_le.2 hy) (not_le.2 hgt)

variable {M S T : Set ℝ}

/-- If `M` meets every fat closed set, `M ⊆ S` and `T` is disjoint from `M`, every finite power
of `LeftRays S T` is Lindelöf. -/
theorem lindelofSpace_pi_leftRays (hM : MeetsFat M) (hS : M ⊆ S) (hT : Disjoint T M)
    (ι : Type*) [Finite ι] : LindelofSpace (ι → LeftRays S T) := by
  let g : {x : IsolatedOutside M // IsolatedOutside.toReal x ∈ S} → LeftRays S T :=
    fun x => RaySpace.mk (IsolatedOutside.toReal x.val) x.property
  refine IsolatedOutside.lindelofSpace_pi_of_surjective hM hS (g := g) ?_ ?_ ι
  · refine continuous_toRaySpace ?_ fun x hx => ?_
    · exact IsolatedOutside.continuous_toReal.comp continuous_subtypeVal
    · filter_upwards [IsolatedOutside.eventually_eq_of_notMem (Set.disjoint_left.1 hT hx)]
        with y hy
      rw [hy]
  · intro y
    exact ⟨⟨IsolatedOutside.toReal.symm y.val, y.val_mem⟩, rfl⟩

/-- If `M` meets every fat closed set, `M ⊆ S` and `T` is disjoint from `M`, every finite power
of `RightRays S T` is Lindelöf. -/
theorem lindelofSpace_pi_rightRays (hM : MeetsFat M) (hS : M ⊆ S) (hT : Disjoint T M)
    (ι : Type*) [Finite ι] : LindelofSpace (ι → RightRays S T) := by
  let g : {x : IsolatedOutside M // IsolatedOutside.toReal x ∈ S} → RightRays S T :=
    fun x => RightRays.mk (IsolatedOutside.toReal x.val) x.property
  refine IsolatedOutside.lindelofSpace_pi_of_surjective hM hS (g := g) ?_ ?_ ι
  · refine continuous_toRaySpace ?_ fun x hx => ?_
    · exact continuous_toDual.comp
        (IsolatedOutside.continuous_toReal.comp continuous_subtypeVal)
    · filter_upwards [IsolatedOutside.eventually_eq_of_notMem (Set.disjoint_left.1 hT hx)]
        with y hy
      rw [hy]
  · intro y
    exact ⟨⟨IsolatedOutside.toReal.symm y.toReal, y.toReal_mem⟩, rfl⟩

/-- **The spaces of Reznichenko's Theorem 5.** There are disjoint sets `A` and `B` of reals whose
complement `C = (A ∪ B)ᶜ` is dense and uncountable, such that, for `L = A ∪ C` and `R = B ∪ C`,
every finite power of `LeftRays L (L \ A)` (Reznichenko's `L(A]`) and of `RightRays R (R \ B)`
(Reznichenko's `R[B)`) is Lindelöf. -/
theorem exists_reznichenko_rays :
    ∃ A B : Set ℝ, Disjoint A B ∧ Dense (A ∪ B)ᶜ ∧ ¬ ((A ∪ B)ᶜ).Countable ∧
      ∀ (ι : Type*) [Finite ι],
        LindelofSpace (ι → LeftRays (A ∪ (A ∪ B)ᶜ) ((A ∪ (A ∪ B)ᶜ) \ A)) ∧
        LindelofSpace (ι → RightRays (B ∪ (A ∪ B)ᶜ) ((B ∪ (A ∪ B)ᶜ) \ B)) := by
  obtain ⟨A, B, hAB, hA, hB, hdense, hunc⟩ := exists_okunevTamano_partition
  refine ⟨A, B, hAB, hdense, hunc, fun ι _ => ⟨?_, ?_⟩⟩
  · exact lindelofSpace_pi_leftRays hA subset_union_left disjoint_sdiff_left ι
  · exact lindelofSpace_pi_rightRays hB subset_union_left disjoint_sdiff_left ι

/-- In Reznichenko's setting, `L = A ∪ C` and `R = B ∪ C`, with `C = (A ∪ B)ᶜ`, meet exactly in
`C`. -/
theorem reznichenko_inter {A B : Set ℝ} (hAB : Disjoint A B) :
    (A ∪ (A ∪ B)ᶜ) ∩ (B ∪ (A ∪ B)ᶜ) = (A ∪ B)ᶜ := by
  ext x
  have h : x ∈ A → x ∉ B := fun hx => Set.disjoint_left.1 hAB hx
  simp only [mem_inter_iff, mem_union, mem_compl_iff, not_or]
  tauto

/-- In Reznichenko's setting, the points of `L = A ∪ C` outside `A` are those of `C = (A ∪ B)ᶜ`. -/
theorem reznichenko_sdiff_left (A B : Set ℝ) : (A ∪ (A ∪ B)ᶜ) \ A = (A ∪ B)ᶜ := by
  ext x
  simp only [Set.mem_sdiff, mem_union, mem_compl_iff, not_or]
  tauto

/-- In Reznichenko's setting, the points of `R = B ∪ C` outside `B` are those of `C = (A ∪ B)ᶜ`. -/
theorem reznichenko_sdiff_right (A B : Set ℝ) : (B ∪ (A ∪ B)ᶜ) \ B = (A ∪ B)ᶜ := by
  ext x
  simp only [Set.mem_sdiff, mem_union, mem_compl_iff, not_or]
  tauto

end TopologyByExample.FreeBoolean
