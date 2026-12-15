/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.T0.BabelCube
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product

/-!
# The fundamental group of the connected Babel cube

For a product `∏ i, Z i` of spaces and a point `x`:

* `BabelCube.fundamentalGroupPiMulEquiv`: `π₁(∏ i, Z i, x) ≃* ∏ i, π₁(Z i, x i)`;
* `BabelCube.imageSubgroup U x hx`: the image of `π₁(U, x)` in `π₁(∏ i, Z i, x)` under the
  inclusion of a subset `U` containing `x`;
* `BabelCube.trivialOnSubgroup x E`: the elements trivial on the coordinates in `E`, a direct
  factor (`BabelCube.map_trivialOnSubgroup`) isomorphic to the product of the fundamental groups
  of the remaining factors (`BabelCube.trivialOnSubgroupMulEquiv`);
* `BabelCube.exists_trivialOnSubgroup_le_imageSubgroup`: for every neighbourhood `U` of `x` there
  is a finite set `E` with `trivialOnSubgroup x E ≤ imageSubgroup U x _`;
* `BabelCube.iInf_imageSubgroup_eq_bot`: when every factor is Alexandrov discrete (for instance
  finite), the images of the fundamental groups of the open neighbourhoods of `x` meet in the
  trivial group. The key fact is `BabelCube.homotopic_refl_of_mem_nhdsKer`: a loop that stays in
  the least neighbourhood of its base point is nullhomotopic, by the homotopy that is the base point
  at time `0` and the loop afterwards.

These are specialised to `TopologyByExample.ConnectedBabelCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

variable {Y : Type*} [TopologicalSpace Y]

/-- A loop all of whose points specialise to the base point is nullhomotopic. -/
theorem homotopic_refl_of_mem_nhdsKer {y : Y} (γ : Path y y) (h : ∀ s, γ s ∈ nhdsKer {y}) :
    (Path.refl y).Homotopic γ := by
  classical
  refine ⟨{ toFun := fun p ↦ if p.1 = 0 then y else γ p.2
            continuous_toFun := ?_
            map_zero_left := fun s ↦ by simp
            map_one_left := fun s ↦ by simp
            prop' := ?_ }⟩
  · rw [continuous_def]
    intro W hW
    by_cases hy : y ∈ W
    · convert isOpen_univ
      ext p
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact hy
      · exact mem_nhdsKer.1 (h p.2) W hW (singleton_subset_iff.2 hy)
    · have : (fun p : unitInterval × unitInterval ↦ if p.1 = 0 then y else γ p.2) ⁻¹' W =
          {p | p.1 ≠ 0} ∩ Prod.snd ⁻¹' (γ ⁻¹' W) := by
        ext p
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq]
        split_ifs with h0 <;> simp [h0, hy]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).inter
        ((hW.preimage γ.continuous).preimage continuous_snd)
  · intro t s hs
    rcases hs with rfl | rfl <;> simp


section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- The fundamental group of a product is the product of the fundamental groups of the
factors: the isomorphism sends a loop to its coordinate loops. -/
def fundamentalGroupPiMulEquiv (x : ∀ i, Z i) :
    FundamentalGroup (∀ i, Z i) x ≃* ∀ i, FundamentalGroup (Z i) (x i) where
  toFun g i := FundamentalGroup.map (ContinuousMap.eval i) x g
  invFun g := .of (Path.Homotopic.pi fun i ↦ (g i).toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.pi_proj g.toPath
  right_inv g := by
    funext i
    ext1
    exact Path.Homotopic.proj_pi i _
  map_mul' g h := by
    funext i
    exact map_mul (FundamentalGroup.map (ContinuousMap.eval i) x) g h

/-- The coordinates of an element of `π₁(∏ Z i, x)` are its images under the projections. -/
@[simp]
theorem fundamentalGroupPiMulEquiv_apply (x : ∀ i, Z i) (g : FundamentalGroup (∀ i, Z i) x)
    (i : ι) :
    fundamentalGroupPiMulEquiv x g i = FundamentalGroup.map (ContinuousMap.eval i) x g :=
  rfl

/-- The image in `π₁(∏ Z i, x)` of the fundamental group of a subset `U` containing `x`, under
the map induced by the inclusion. -/
def imageSubgroup (U : Set (∀ i, Z i)) (x : ∀ i, Z i) (hx : x ∈ U) :
    Subgroup (FundamentalGroup (∀ i, Z i) x) :=
  (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ (⟨x, hx⟩ : U)).range

/-- If every coordinate of the points of `U` lies in the least neighbourhood of the corresponding
coordinate of `x`, the image of `π₁(U, x)` in `Z j` is trivial. -/
theorem fundamentalGroupPiMulEquiv_eq_one_of_mem_imageSubgroup {U : Set (∀ i, Z i)}
    {x : ∀ i, Z i} {hx : x ∈ U} {j : ι} (hU : ∀ w ∈ U, w j ∈ nhdsKer {x j})
    {g : FundamentalGroup (∀ i, Z i) x} (hg : g ∈ imageSubgroup U x hx) :
    fundamentalGroupPiMulEquiv x g j = 1 := by
  obtain ⟨⟨q⟩, rfl⟩ := hg
  induction q using Quotient.inductionOn with | h γ => ?_
  symm
  ext1
  refine Quotient.sound (homotopic_refl_of_mem_nhdsKer _ fun s ↦ ?_)
  exact hU _ (γ s).property

/-- In a product of Alexandrov-discrete spaces (for instance, finite spaces), the images of the
fundamental groups of the open neighbourhoods of `x` have trivial intersection. -/
theorem iInf_imageSubgroup_eq_bot [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : IsOpen U ∧ x ∈ U), imageSubgroup U x hU.2 = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  refine (fundamentalGroupPiMulEquiv x).injective (funext fun j ↦ ?_)
  rw [map_one]
  let U : Set (∀ i, Z i) := (fun w ↦ w j) ⁻¹' nhdsKer {x j}
  have hU : IsOpen U ∧ x ∈ U :=
    ⟨isOpen_nhdsKer.preimage (continuous_apply j), subset_nhdsKer (mem_singleton (x j))⟩
  have hgU : g ∈ imageSubgroup U x hU.2 := Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) hU
  exact fundamentalGroupPiMulEquiv_eq_one_of_mem_imageSubgroup (fun w hw ↦ hw) hgU

/-- The elements of `π₁(∏ Z i, x)` whose coordinates indexed by `E` are trivial. -/
def trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) : Subgroup (FundamentalGroup (∀ i, Z i) x) :=
  (Subgroup.pi E fun _ ↦ ⊥).comap (fundamentalGroupPiMulEquiv x).toMonoidHom

/-- An element lies in `trivialOnSubgroup x E` when its coordinates indexed by `E` are trivial. -/
theorem mem_trivialOnSubgroup {x : ∀ i, Z i} {E : Set ι} {g : FundamentalGroup (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup x E ↔ ∀ i ∈ E, fundamentalGroupPiMulEquiv x g i = 1 :=
  Iff.rfl

/-- For each neighbourhood `U` of `x` there is a finite set `E` of indices such that every
element of `π₁(∏ Z i, x)` that is trivial on the coordinates in `E` comes from `π₁(U, x)`.
-/
theorem exists_trivialOnSubgroup_le_imageSubgroup {U : Set (∀ i, Z i)} {x : ∀ i, Z i}
    (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ι, trivialOnSubgroup x E ≤ imageSubgroup U x (mem_of_mem_nhds hU) := by
  classical
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨E, t, ht, hEU⟩ := hU
  refine ⟨E, fun g hg ↦ ?_⟩
  rw [mem_trivialOnSubgroup] at hg
  let γ : ∀ i, Path (x i) (x i) := fun i ↦
    if i ∈ E then Path.refl (x i) else (fundamentalGroupPiMulEquiv x g i).toPath.out
  have hγ : ∀ s, Path.pi γ s ∈ U := fun s ↦ hEU fun i hi ↦ by
    have : γ i = Path.refl (x i) := ite_eq_left (Finset.mem_coe.1 hi)
    simp only [Path.pi_coe, this, Path.refl_apply]
    exact mem_of_mem_nhds (ht i)
  let δ : Path (⟨x, mem_of_mem_nhds hU⟩ : U) ⟨x, mem_of_mem_nhds hU⟩ :=
    { toFun s := ⟨Path.pi γ s, hγ s⟩
      continuous_toFun := (Path.pi γ).continuous.subtype_mk _
      source' := by ext1; simp
      target' := by ext1; simp }
  refine ⟨.of ⟦δ⟧, (fundamentalGroupPiMulEquiv x).injective (funext fun i ↦ ?_)⟩
  ext1
  change (⟦γ i⟧ : Path.Homotopic.Quotient _ _) = _
  by_cases hi : i ∈ E
  · rw [hg i hi]
    change (⟦γ i⟧ : Path.Homotopic.Quotient _ _) = ⟦Path.refl (x i)⟧
    rw [show γ i = Path.refl (x i) from ite_eq_left hi]
  · rw [show γ i = _ from ite_eq_right hi]
    exact Quotient.out_eq _

/-- The splitting of `π₁(∏ Z i, x)` into the product of the fundamental groups of the factors
indexed by `E` and of those indexed by the complement of `E`. -/
def fundamentalGroupPiSubtypeProdMulEquiv (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    FundamentalGroup (∀ i, Z i) x ≃*
      (∀ i : {i // i ∈ E}, FundamentalGroup (Z i.val) (x i.val)) ×
        ∀ i : {i // i ∉ E}, FundamentalGroup (Z i.val) (x i.val) :=
  (fundamentalGroupPiMulEquiv x).trans
    { Equiv.piEquivPiSubtypeProd (· ∈ E) fun i ↦ FundamentalGroup (Z i) (x i) with
      map_mul' _ _ := rfl }

/-- The two components of the splitting are the restrictions of the coordinates. -/
@[simp]
theorem fundamentalGroupPiSubtypeProdMulEquiv_apply (x : ∀ i, Z i) (E : Set ι)
    [DecidablePred (· ∈ E)] (g : FundamentalGroup (∀ i, Z i) x) :
    fundamentalGroupPiSubtypeProdMulEquiv x E g =
      (fun i : {i // i ∈ E} ↦ fundamentalGroupPiMulEquiv x g i.val,
        fun i : {i // i ∉ E} ↦ fundamentalGroupPiMulEquiv x g i.val) :=
  rfl

/-- Under the splitting `fundamentalGroupPiSubtypeProdMulEquiv`, the elements trivial on `E` are
those whose first component is trivial: `trivialOnSubgroup x E` is the second direct factor. -/
theorem mem_trivialOnSubgroup_iff_fst_eq_one {x : ∀ i, Z i} {E : Set ι}
    [DecidablePred (· ∈ E)]
    {g : FundamentalGroup (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup x E ↔ (fundamentalGroupPiSubtypeProdMulEquiv x E g).1 = 1 := by
  rw [mem_trivialOnSubgroup, fundamentalGroupPiSubtypeProdMulEquiv_apply, funext_iff]
  exact ⟨fun h i ↦ h i.val i.property, fun h i hi ↦ h ⟨i, hi⟩⟩

/-- The image of `trivialOnSubgroup x E` under the splitting is the second factor. -/
theorem map_trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    (trivialOnSubgroup x E).map (fundamentalGroupPiSubtypeProdMulEquiv x E).toMonoidHom =
      (⊥ : Subgroup (∀ i : {i // i ∈ E}, FundamentalGroup (Z i.val) (x i.val))).prod ⊤ := by
  ext ⟨a, b⟩
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, Subgroup.mem_prod, Subgroup.mem_bot,
    Subgroup.mem_top, and_true]
  constructor
  · rintro ⟨g, hg, h⟩
    rw [← show (fundamentalGroupPiSubtypeProdMulEquiv x E g).1 = a from congrArg Prod.fst h]
    exact mem_trivialOnSubgroup_iff_fst_eq_one.1 hg
  · rintro rfl
    refine ⟨(fundamentalGroupPiSubtypeProdMulEquiv x E).symm (1, b), ?_, by simp⟩
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]

/-- The elements trivial on `E` form a group isomorphic to the product of the fundamental groups
of the factors indexed by the complement of `E`. -/
def trivialOnSubgroupMulEquiv (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    trivialOnSubgroup x E ≃* ∀ i : {i // i ∉ E}, FundamentalGroup (Z i.val) (x i.val) where
  toFun g := (fundamentalGroupPiSubtypeProdMulEquiv x E g.val).2
  invFun b := ⟨(fundamentalGroupPiSubtypeProdMulEquiv x E).symm (1, b), by
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]⟩
  left_inv g := by
    ext1
    refine (fundamentalGroupPiSubtypeProdMulEquiv x E).symm_apply_eq.2 ?_
    exact Prod.ext (mem_trivialOnSubgroup_iff_fst_eq_one.1 g.property).symm rfl
  right_inv b := by simp
  map_mul' g h := by
    simp only [Subgroup.coe_mul, map_mul]
    rfl

/-- In a product of Alexandrov-discrete spaces, the images of the fundamental groups of the
neighbourhoods of `x` have trivial intersection. -/
theorem iInf_imageSubgroup_nhds_eq_bot [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : U ∈ 𝓝 x),
      imageSubgroup U x (mem_of_mem_nhds hU) = ⊥ := by
  refine eq_bot_iff.2 fun g hg ↦ ?_
  have h := iInf_imageSubgroup_eq_bot x
  refine h ▸ Subgroup.mem_iInf.2 fun U ↦ Subgroup.mem_iInf.2 fun hU ↦ ?_
  exact Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) (hU.1.mem_nhds hU.2)

end Pi

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The fundamental group of the connected Babel cube is the product of the fundamental groups of
the factors. -/
def fundamentalGroupMulEquiv (x : ConnectedBabelCube) :
    FundamentalGroup ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, FundamentalGroup (Factor i.val) (x i) :=
  fundamentalGroupPiMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the images of the fundamental groups of the open neighbourhoods
of a point have trivial intersection. -/
theorem iInf_imageSubgroup_eq_bot (x : ConnectedBabelCube) :
    ⨅ (U : Set ConnectedBabelCube) (hU : IsOpen U ∧ x ∈ U),
      imageSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) U x hU.2 = ⊥ :=
  BabelCube.iInf_imageSubgroup_eq_bot (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the image of the fundamental group of any neighbourhood `U` of a
point contains the elements trivial on some finite set of coordinates. -/
theorem exists_trivialOnSubgroup_le_imageSubgroup {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex, trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val)
      x E ≤ imageSubgroup U x (mem_of_mem_nhds hU) :=
  BabelCube.exists_trivialOnSubgroup_le_imageSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val)
    hU

/-- The fundamental group of the connected Babel cube at any point is isomorphic to the product
of the fundamental groups of the factors. -/
theorem nonempty_fundamentalGroup_mulEquiv (x : ConnectedBabelCube) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, FundamentalGroup (Factor i.val) (x i)) :=
  ⟨fundamentalGroupMulEquiv x⟩

/-- In the connected Babel cube, the image of the fundamental group of any neighbourhood `U` of a
point contains the subgroup of elements trivial on some finite set `E` of coordinates, and that
subgroup is isomorphic to the product of the fundamental groups of the factors outside `E`. -/
theorem exists_directFactor_le_imageSubgroup {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        imageSubgroup U x (mem_of_mem_nhds hU) ∧
      Nonempty (trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≃*
        ∀ i : {i // i ∉ (E : Set ConnectedIndex)},
          FundamentalGroup (Factor i.val.val) (x i.val)) := by
  classical
  obtain ⟨E, hE⟩ := exists_trivialOnSubgroup_le_imageSubgroup hU
  exact ⟨E, hE, ⟨trivialOnSubgroupMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) x E⟩⟩

end ConnectedBabelCube

end TopologyByExample
