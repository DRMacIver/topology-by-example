/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
public import Mathlib.Data.Nat.Pairing
public import Mathlib.NumberTheory.PrimeCounting
public import TopologyByExample.Spaces.BabelCube

/-!
# `TopologyByExample.Spaces.SparseTwin010`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BabelCubeHomotopy
section _Consolidated_001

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
    ∃ E : Finset ConnectedIndex,
      BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        imageSubgroup U x (mem_of_mem_nhds hU) :=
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
      BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        imageSubgroup U x (mem_of_mem_nhds hU) ∧
      Nonempty (BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≃*
        ∀ i : {i // i ∉ (E : Set ConnectedIndex)},
          FundamentalGroup (Factor i.val.val) (x i.val)) := by
  classical
  obtain ⟨E, hE⟩ := exists_trivialOnSubgroup_le_imageSubgroup hU
  exact ⟨E, hE,
    ⟨BabelCube.trivialOnSubgroupMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) x E⟩⟩

end ConnectedBabelCube

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BabelCubeSelfSimilar
section _Consolidated_002

/-!
# Self-similarity of the Babel cubes

The *normal form* of the Babel cube is the product `∏_{(i, n) : Index × ℕ} Factor i`, in which
every homeomorphism class of nonempty finite T₀ spaces occurs countably infinitely often.

* `BabelCube.nonempty_homeomorph_normalForm_of_infinite`: a countable product of nonempty finite
  T₀ spaces in which every class occurs infinitely often is homeomorphic to the normal form;
* `BabelCube.nonempty_homeomorph_tail`: the product of the factors outside a finite set of
  classes is homeomorphic to the normal form, and so is the Babel cube itself;
* `BabelCube.nonempty_homeomorph_prod`, `BabelCube.nonempty_homeomorph_pi_nat`: the Babel cube
  absorbs countable products of nonempty finite T₀ spaces, and is homeomorphic to its countable
  power;
* `BabelCube.exists_open_homeomorph`: the Babel cube has a basis of open sets homeomorphic to it;
* `BabelCube.nonempty_homeomorph_of_isCompact_isOpen`: every nonempty compact open subset of the
  Babel cube is homeomorphic to it.

The same holds for the connected Babel cube, with connected finite T₀ spaces throughout.

The key step for the tails is that, for each pair `p = (i, n)`, the class of
`Factor i × Chain (q - 1)` for a suitable prime `q = q p` lies outside the finite set, and
these classes are pairwise different: their cardinalities `|Factor i| * q` are, by primality,
when each `q p` exceeds the cardinality of `Factor i`. The chain `Chain (q - 1)` has `q` points
and is connected and T₀, so the padded spaces are again (connected) finite T₀ spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

universe u

namespace TopologyByExample

namespace BabelCube

/-! ### Homeomorphisms of products -/

section Homeomorphs

/-- A product of binary products is the binary product of the products. -/
def piProdHomeomorph {P : Type*} (A B : P → Type*) [∀ p, TopologicalSpace (A p)]
    [∀ p, TopologicalSpace (B p)] : (∀ p, A p × B p) ≃ₜ (∀ p, A p) × ∀ p, B p where
  toFun f := (fun p ↦ (f p).1, fun p ↦ (f p).2)
  invFun g p := (g.1 p, g.2 p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Currying of products: a product of products is a product over pairs of indices. -/
def piCurryHomeomorph {M P : Type*} (G : P → Type*) [∀ p, TopologicalSpace (G p)] :
    (M → ∀ p, G p) ≃ₜ ∀ q : M × P, G q.2 where
  toFun f q := f q.1 q.2
  invFun g m p := g (m, p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun q ↦ (continuous_apply q.2).comp (continuous_apply q.1)
  continuous_invFun := continuous_pi fun m ↦ continuous_pi fun p ↦ continuous_apply (m, p)

/-- The topologies on the factors of a family indexed by a sum, given by two families. -/
@[instance_reducible]
def sumElimTopology {S T : Type*} {A : S → Type u} {B : T → Type u} [∀ s, TopologicalSpace (A s)]
    [∀ t, TopologicalSpace (B t)] : ∀ x, TopologicalSpace (Sum.elim A B x)
  | .inl s => inferInstanceAs (TopologicalSpace (A s))
  | .inr t => inferInstanceAs (TopologicalSpace (B t))

attribute [local instance] sumElimTopology

end Homeomorphs

/-! ### Normal forms for an abstract family of classes -/

section Generic

attribute [local instance] sumElimTopology

variable {ι : Type} {F : ι → Type} [∀ i, TopologicalSpace (F i)]

/-- A product in which each factor is homeomorphic to `F (c k)` and every fibre of `c` is
infinite is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_of_fibre {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (c : K → ι) (hc : ∀ k, Nonempty (Y k ≃ₜ F (c k)))
    (hinf : ∀ i, {k | c k = i}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  have e1 : ∀ i, {k // c k = i} ≃ ℕ := fun i ↦
    have : Infinite {k // c k = i} := (hinf i).to_subtype
    (nonempty_denumerable {k // c k = i}).some.eqv
  let e : K ≃ ι × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd ι ℕ))
  exact ⟨Homeomorph.piCongr e fun k ↦ (hc k).some⟩

/-- A countable product in which every factor is homeomorphic to some `F i` and every class
occurs infinitely often is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type}
    [Countable K] (Y : K → Type) [∀ k, TopologicalSpace (Y k)]
    (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) (h : ∀ i, {k | Nonempty (Y k ≃ₜ F i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  choose c hc using hex
  exact nonempty_homeomorph_pi_prod_of_fibre Y c hc fun i ↦
    (h i).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

/-- `∏_{(i, n)} F i` absorbs a countable product of spaces each homeomorphic to some `F i`. -/
theorem nonempty_homeomorph_pi_prod_prod [Countable ι]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) :
    Nonempty (((∀ p : ι × ℕ, F p.1) × ∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod huniq (Sum.elim (fun p : ι × ℕ ↦ F p.1) Y)
    (by
      rintro (p | k)
      · exact ⟨p.1, ⟨.refl _⟩⟩
      · exact hex k)
    fun i ↦ Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ Sum.inl (i, n))
      (fun m n h ↦ by simpa using h) fun n ↦ ⟨Homeomorph.refl (F i)⟩
  exact ⟨(Homeomorph.sumPiEquivProdPi _ _ _).symm.trans f⟩

/-- For a finite set `E` of classes there is an injective assignment `p ↦ φ p` of classes outside
`E` such that `F (φ p)` is homeomorphic to `F p.1 × Chain (n p)`. -/
theorem exists_injective_prod_chain [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Chain n)) (E : Finset ι) :
    ∃ φ : ι × ℕ → ι, Injective φ ∧ (∀ p, φ p ∉ E) ∧
      ∃ n : ι × ℕ → ℕ, ∀ p, Nonempty (F (φ p) ≃ₜ F p.1 × Chain (n p)) := by
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (ι × ℕ)
  let s : ι × ℕ → ℕ := fun p ↦ Nat.card (F p.1)
  let M : ℕ := E.sup fun e ↦ Nat.card (F e)
  let q : ι × ℕ → ℕ := fun p ↦ Nat.nth Nat.Prime (Nat.pair (enc p) (s p) + M)
  have hq : ∀ p, (q p).Prime := fun p ↦ Nat.prime_nth_prime _
  have hqs : ∀ p, s p < q p ∧ M < q p := fun p ↦ by
    have := Nat.add_two_le_nth_prime (Nat.pair (enc p) (s p) + M)
    have := Nat.right_le_pair (enc p) (s p)
    simp only [q]
    constructor <;> omega
  have hqinj : Injective q := fun p p' h ↦ henc
    (Nat.pair_eq_pair.1 (Nat.add_right_cancel (Nat.nth_injective Nat.infinite_setOfPred_prime h))).1
  have hspos : ∀ p, 0 < s p := fun p ↦ Nat.card_pos
  choose φ hφ using fun p : ι × ℕ ↦ hmul p.1 (q p - 1)
  have hcard : ∀ p, Nat.card (F (φ p)) = s p * q p := fun p ↦ by
    rw [Nat.card_congr (hφ p).some.toEquiv, Nat.card_prod, card_chain]
    have := (hq p).two_le
    congr 1
    omega
  refine ⟨φ, fun p p' h ↦ ?_, fun p hp ↦ ?_, _, hφ⟩
  · by_contra hne
    have hqne : q p ≠ q p' := hqinj.ne hne
    have heq : s p * q p = s p' * q p' := by rw [← hcard, ← hcard, h]
    have h1 : q p ∣ s p' := ((hq p).dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p) (hq p')).1 hd)
    have h2 : q p' ∣ s p := ((hq p').dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p') (hq p)).1 hd).symm
    have := Nat.le_of_dvd (hspos p') h1
    have := Nat.le_of_dvd (hspos p) h2
    have := (hqs p).1
    have := (hqs p').1
    omega
  · have hle : Nat.card (F (φ p)) ≤ M := Finset.le_sup (f := fun e ↦ Nat.card (F e)) hp
    rw [hcard] at hle
    have := Nat.le_mul_of_pos_left (q p) (hspos p)
    have := (hqs p).2
    omega

/-- The product of the factors outside a finite set of classes is homeomorphic to
`∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_tail [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j)
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Chain n))
    (hind : ∀ n, ∃ i, Nonempty (Chain n ≃ₜ F i)) (E : Finset ι) :
    Nonempty ((∀ i : {i : ι // i ∉ E}, F i.val) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  classical
  obtain ⟨φ, hinj, hE, n, hφ⟩ := exists_injective_prod_chain hmul E
  let φ' : ι × ℕ → {i : ι // i ∉ E} := fun p ↦ ⟨φ p, hE p⟩
  have hinj' : Injective φ' := fun p p' h ↦ hinj (congrArg Subtype.val h)
  let R : Type := {j : {i : ι // i ∉ E} // j ∉ range φ'}
  let h1 := Homeomorph.piEquivPiSubtypeProd (fun j ↦ j ∈ range φ')
    (fun j : {i : ι // i ∉ E} ↦ F j.val)
  let h2 : (∀ j : {j : {i : ι // i ∉ E} // j ∈ range φ'}, F j.val.val) ≃ₜ ∀ p, F (φ p) :=
    (Homeomorph.piCongrLeft (Y := fun j : {j : {i : ι // i ∉ E} // j ∈ range φ'} ↦ F j.val.val)
      (Equiv.ofInjective φ' hinj')).symm
  let h3 : (∀ p, F (φ p)) ≃ₜ (∀ p : ι × ℕ, F p.1) × ∀ p, Chain (n p) :=
    (Homeomorph.piCongrRight fun p ↦ (hφ p).some).trans (piProdHomeomorph _ _)
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod_prod huniq
    (Sum.elim (fun p : ι × ℕ ↦ Chain (n p)) (fun j : R ↦ F j.val.val)) (by
      rintro (p | j)
      · exact hind (n p)
      · exact ⟨j.val.val, ⟨.refl _⟩⟩)
  exact ⟨h1.trans ((h2.trans h3).prodCongr (.refl _) |>.trans <| (Homeomorph.prodAssoc _ _ _).trans
    <| ((Homeomorph.refl _).prodCongr (Homeomorph.sumPiEquivProdPi _ _ _).symm).trans f)⟩

/-! ### Cylinders -/

/-- A set of points determined by their coordinates in a finite set `E` of indices is the
product of the set of their restrictions to `E` with the product of the other factors. -/
theorem nonempty_homeomorph_cylinder (E : Finset ι) (A : Set (∀ i : E, F i.val))
    (V : Set (∀ i, F i)) (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) :
    Nonempty (V ≃ₜ A × ∀ i : {i : ι // i ∉ E}, F i.val) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ E) F
  exact ⟨(e.subtype (p := (· ∈ V))
    (q := (· ∈ A ×ˢ (univ : Set (∀ i : {i : ι // i ∉ E}, F i.val)))) fun x ↦ by
      simp [e, hV]).trans
    ((Homeomorph.Set.prod _ _).trans ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ _)))⟩

/-- The points whose coordinates in `E` lie in the least neighbourhoods of those of `x`. -/
def cylinder (x : ∀ i, F i) (E : Finset ι) : Set (∀ i, F i) :=
  {y | ∀ i ∈ E, y i ∈ nhdsKer {x i}}

/-- A point lies in each of its cylinders. -/
theorem mem_cylinder (x : ∀ i, F i) (E : Finset ι) : x ∈ cylinder x E :=
  fun i _ ↦ subset_nhdsKer (mem_singleton (x i))

/-- Cylinders in a product of Alexandrov-discrete spaces are open. -/
theorem isOpen_cylinder [∀ i, AlexandrovDiscrete (F i)] (x : ∀ i, F i) (E : Finset ι) :
    IsOpen (cylinder x E) := by
  have : cylinder x E = ⋂ i ∈ E, (fun y : ∀ i, F i ↦ y i) ⁻¹' nhdsKer {x i} := by
    ext y
    simp [cylinder]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_nhdsKer.preimage (continuous_apply i)

/-- In a product of Alexandrov-discrete spaces the cylinders of a point form a basis of its
neighbourhoods. -/
theorem exists_cylinder_subset [∀ i, AlexandrovDiscrete (F i)] (x : ∀ i, F i) {U : Set (∀ i, F i)}
    (hU : U ∈ 𝓝 x) : ∃ E : Finset ι, cylinder x E ⊆ U := by
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, hI, t, ht, hsub⟩ := hU
  refine ⟨hI.toFinset, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  exact nhdsKer_singleton_subset_iff_mem_nhds.2 (ht i) (hy i (hI.mem_toFinset.2 hi))

/-- A point lies in a cylinder exactly when its restriction to `E` lies in the product of the
least neighbourhoods. -/
theorem mem_cylinder_iff (x : ∀ i, F i) (E : Finset ι) (y : ∀ i, F i) :
    y ∈ cylinder x E ↔
      (fun i : E ↦ y i.val) ∈ (univ : Set E).pi fun i : E ↦ nhdsKer {x i.val} := by
  simp [cylinder]

/-- A compact open set of a product of Alexandrov-discrete spaces depends only on finitely many
coordinates. -/
theorem exists_finset_of_isCompact_isOpen [∀ i, AlexandrovDiscrete (F i)] {K : Set (∀ i, F i)}
    (hK : IsCompact K) (ho : IsOpen K) :
    ∃ E : Finset ι, ∀ y ∈ K, ∀ z : ∀ i, F i, (∀ i ∈ E, z i = y i) → z ∈ K := by
  choose E hE using fun x : K ↦ exists_cylinder_subset x.val (ho.mem_nhds x.property)
  obtain ⟨S, hS⟩ := hK.elim_finite_subcover (fun x : K ↦ cylinder x.val (E x))
    (fun x ↦ isOpen_cylinder _ _) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, mem_cylinder _ _⟩
  classical
  refine ⟨S.biUnion E, fun y hy z hz ↦ ?_⟩
  obtain ⟨x, hxS, hyx⟩ := mem_iUnion₂.1 (hS hy)
  refine hE x fun i hi ↦ ?_
  rw [hz i (Finset.mem_biUnion.2 ⟨x, hxS, hi⟩)]
  exact hyx i hi

/-- Least neighbourhoods are path connected. -/
theorem isPathConnected_nhdsKer {X : Type*} [TopologicalSpace X] (a : X) :
    IsPathConnected (nhdsKer {a}) := by
  refine ⟨a, subset_nhdsKer (mem_singleton a), fun {y} hy ↦ ?_⟩
  exact (Specializes.joinedIn (mem_nhdsKer_singleton.1 hy) hy
    (subset_nhdsKer (mem_singleton a))).symm

end Generic

/-! ### The Babel cube -/

/-- Different classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : Index} (h : Nonempty (Factor i ≃ₜ Factor j)) : i = j := by
  rw [← Quotient.out_eq i, ← Quotient.out_eq j]
  exact Quotient.sound h

/-- The product of a factor with a chain is homeomorphic to a factor. -/
theorem exists_homeomorph_prod_chain (i : Index) (n : ℕ) :
    ∃ j, Nonempty (Factor j ≃ₜ Factor i × Chain n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i × Chain n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the Babel cube: every class occurs countably infinitely often. -/
def NormalForm : Type := ∀ p : Index × ℕ, Factor p.1

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty finite T₀ spaces in which every homeomorphism class occurs
infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)]
    (h : ∀ i : Index, {k | Nonempty (Y k ≃ₜ Factor i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the factors outside a finite set of classes is homeomorphic to the normal
form. -/
theorem nonempty_homeomorph_tail (E : Finset Index) :
    Nonempty ((∀ i : {i : Index // i ∉ E}, Factor i.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_chain
    (fun n ↦ exists_homeomorph (Chain n)) E

/-- The Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (BabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := Factor)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty finite T₀ spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The Babel cube absorbs a countable product of nonempty finite T₀ spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((BabelCube × ∀ k, Y k) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The Babel cube absorbs a nonempty finite T₀ space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [T0Space A] [Finite A]
    [Nonempty A] :
    Nonempty ((BabelCube × A) ≃ₜ BabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat : Nonempty ((ℕ → BabelCube) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (Index × ℕ) ↦ Factor q.2.1) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : Index × ℕ ↦ Factor p.1)).trans (f.trans e.symm))⟩

/-- A set determined by finitely many coordinates, through a nonempty set of restrictions, is
homeomorphic to the Babel cube. -/
theorem nonempty_homeomorph_of_cylinder (E : Finset Index) (A : Set (∀ i : E, Factor i.val))
    (hA : A.Nonempty) (V : Set BabelCube) (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) :
    Nonempty (V ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_cylinder (F := Factor) E A V hV
  obtain ⟨t⟩ := nonempty_homeomorph_tail E
  obtain ⟨g⟩ := nonempty_homeomorph_normalForm
  have : Nonempty A := hA.to_subtype
  obtain ⟨h⟩ := nonempty_homeomorph_prod_finite A
  exact ⟨e.trans (((Homeomorph.refl _).prodCongr (t.trans g.symm)).trans
    ((Homeomorph.prodComm _ _).trans h))⟩

/-- The Babel cube has a basis of open sets homeomorphic to it. -/
theorem exists_open_homeomorph (x : BabelCube) {U : Set BabelCube} (hU : U ∈ 𝓝 x) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Nonempty (V ≃ₜ BabelCube) := by
  obtain ⟨E, hE⟩ := exists_cylinder_subset (F := Factor) x hU
  refine ⟨cylinder (F := Factor) x E, hE, isOpen_cylinder (F := Factor) x E,
    mem_cylinder (F := Factor) x E, nonempty_homeomorph_of_cylinder E _ ?_ _
      (mem_cylinder_iff (F := Factor) x E)⟩
  exact ⟨fun i ↦ x i.val, (mem_cylinder_iff (F := Factor) x E x).1 (mem_cylinder _ _)⟩

/-- Every nonempty compact open subset of the Babel cube is homeomorphic to it. -/
theorem nonempty_homeomorph_of_isCompact_isOpen {K : Set BabelCube} (hK : IsCompact K)
    (ho : IsOpen K) (hne : K.Nonempty) : Nonempty (K ≃ₜ BabelCube) := by
  obtain ⟨E, hE⟩ := exists_finset_of_isCompact_isOpen (F := Factor) hK ho
  refine nonempty_homeomorph_of_cylinder E ((fun y (i : E) ↦ y i.val) '' K) (hne.image _) K
    fun z ↦ ⟨fun hz ↦ ⟨z, hz, rfl⟩, ?_⟩
  rintro ⟨y, hy, hyz⟩
  exact hE y hy z fun i hi ↦ (congrFun hyz ⟨i, hi⟩).symm

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Different connected classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : ConnectedIndex} (h : Nonempty (Factor i.val ≃ₜ Factor j.val)) :
    i = j :=
  Subtype.ext (BabelCube.eq_of_homeomorph h)

/-- Every nonempty connected finite T₀ space is homeomorphic to a connected factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [T0Space Y] [Finite Y]
    [ConnectedSpace Y] :
    ∃ i : ConnectedIndex, Nonempty (Y ≃ₜ Factor i.val) := by
  obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph Y
  exact ⟨⟨i, connectedSpace_of_homeomorph e⟩, ⟨e⟩⟩

/-- The product of a connected factor with a chain is homeomorphic to a connected factor. -/
theorem exists_homeomorph_prod_chain (i : ConnectedIndex) (n : ℕ) :
    ∃ j : ConnectedIndex, Nonempty (Factor j.val ≃ₜ Factor i.val × Chain n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i.val × Chain n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the connected Babel cube: every connected class occurs countably
infinitely often. -/
def NormalForm : Type := ∀ p : ConnectedIndex × ℕ, Factor p.1.val

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty connected finite T₀ spaces in which every connected class
occurs infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)]
    (h : ∀ i : ConnectedIndex, {k | Nonempty (Y k ≃ₜ Factor i.val)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the connected factors outside a finite set of classes is homeomorphic to the
normal form. -/
theorem nonempty_homeomorph_tail (E : Finset ConnectedIndex) :
    Nonempty ((∀ i : {i : ConnectedIndex // i ∉ E}, Factor i.val.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_chain
    (fun n ↦ exists_homeomorph (Chain n)) E

/-- The connected Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (ConnectedBabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := fun i : ConnectedIndex ↦ Factor i.val)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty connected finite T₀ spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The connected Babel cube absorbs a countable product of nonempty connected finite T₀
spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((ConnectedBabelCube × ∀ k, Y k) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The connected Babel cube absorbs a nonempty connected finite T₀ space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [T0Space A] [Finite A]
    [ConnectedSpace A] : Nonempty ((ConnectedBabelCube × A) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The connected Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat :
    Nonempty ((ℕ → ConnectedBabelCube) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (ConnectedIndex × ℕ) ↦ Factor q.2.1.val) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i.val)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : ConnectedIndex × ℕ ↦ Factor p.1.val)).trans (f.trans e.symm))⟩

/-- A set determined by finitely many coordinates, through a nonempty connected set of
restrictions, is homeomorphic to the connected Babel cube. -/
theorem nonempty_homeomorph_of_cylinder (E : Finset ConnectedIndex)
    (A : Set (∀ i : E, Factor i.val.val)) (hA : IsConnected A) (V : Set ConnectedBabelCube)
    (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) : Nonempty (V ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_cylinder (F := fun i : ConnectedIndex ↦ Factor i.val) E A V hV
  obtain ⟨t⟩ := nonempty_homeomorph_tail E
  obtain ⟨g⟩ := nonempty_homeomorph_normalForm
  have : ConnectedSpace A := isConnected_iff_connectedSpace.1 hA
  obtain ⟨h⟩ := nonempty_homeomorph_prod_finite A
  exact ⟨e.trans (((Homeomorph.refl _).prodCongr (t.trans g.symm)).trans
    ((Homeomorph.prodComm _ _).trans h))⟩

/-- The connected Babel cube has a basis of open sets homeomorphic to it. -/
theorem exists_open_homeomorph (x : ConnectedBabelCube) {U : Set ConnectedBabelCube}
    (hU : U ∈ 𝓝 x) : ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Nonempty (V ≃ₜ ConnectedBabelCube) := by
  let F := fun i : ConnectedIndex ↦ Factor i.val
  obtain ⟨E, hE⟩ := exists_cylinder_subset (F := F) x hU
  refine ⟨cylinder (F := F) x E, hE, isOpen_cylinder (F := F) x E, mem_cylinder (F := F) x E,
    nonempty_homeomorph_of_cylinder E _ ?_ _ (mem_cylinder_iff (F := F) x E)⟩
  refine ⟨⟨fun i ↦ x i.val, (mem_cylinder_iff (F := F) x E x).1 (mem_cylinder _ _)⟩,
    isPreconnected_univ_pi fun i ↦ (isPathConnected_nhdsKer _).isConnected.isPreconnected⟩

end ConnectedBabelCube

end TopologyByExample

end
end _Consolidated_002
