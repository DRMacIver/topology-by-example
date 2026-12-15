/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCubeHomotopy
public import Mathlib.Topology.Homotopy.HomotopyGroup

/-!
# Homotopy groups of products

For a family of spaces `Z i` and a point `x : ∀ i, Z i`, the homotopy group of the product is
the product of the homotopy groups:

* `homotopyGroupMap`, `homotopyGroupMapHom`: the map induced on `HomotopyGroup N X x` by a
  continuous map, a homomorphism when `N` is nonempty;
* `homotopyGroupPiEquiv`, `homotopyGroupPiMulEquiv`: `π_n(∏ Z i, x) ≃ ∏ π_n(Z i, x i)`, a
  group isomorphism in degree `n + 1`;
* `homotopyImage U x hx`: the image of `π_{n+1}(U, x)` in `π_{n+1}(X, x)` for a subset `U ∋ x`;
* `homotopyGroup_eq_one_of_forall_mem_nhdsKer`: a generalized loop that stays in the least
  neighbourhood of its base point is nullhomotopic;
* `iInf_homotopyImage_eq_bot`: in a product of Alexandrov-discrete spaces the images of the
  homotopy groups of the open neighbourhoods of `x` meet in the trivial group;
* `trivialOnSubgroup`, `trivialOnSubgroupMulEquiv`, `exists_trivialOnSubgroup_le_homotopyImage`:
  for every neighbourhood `U` of `x` some finite set `E` of coordinates has the subgroup trivial
  on `E` inside the image of `π_{n+1}(U, x)`, and that subgroup is the product of the homotopy
  groups of the remaining factors.

These are specialised to `TopologyByExample.ConnectedBabelCube` in every degree `n + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample

section Map

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous
map `f`: a generalized loop at `f x`. -/
def genLoopMap (f : C(X, Y)) (x : X) (p : GenLoop N X x) : GenLoop N Y (f x) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

@[simp]
theorem genLoopMap_apply (f : C(X, Y)) (x : X) (p : GenLoop N X x) (t : N → I) :
    genLoopMap f x p t = f (p t) :=
  rfl

/-- Composing with a continuous map preserves homotopy of generalized loops. -/
theorem genLoopMap_homotopic (f : C(X, Y)) {x : X} {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) :=
  ContinuousMap.HomotopicRel.comp_continuousMap h f

/-- The map `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`. -/
def homotopyGroupMap (f : C(X, Y)) (x : X) : HomotopyGroup N X x → HomotopyGroup N Y (f x) :=
  Quotient.map' (genLoopMap f x) fun _ _ h ↦ genLoopMap_homotopic f h

/-- The map induced by `f` sends the class of a generalized loop to the class of its image. -/
theorem homotopyGroupMap_mk (f : C(X, Y)) (x : X) (p : GenLoop N X x) :
    homotopyGroupMap f x (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopMap f x p⟧ :=
  rfl

theorem genLoopMap_const (f : C(X, Y)) (x : X) :
    genLoopMap f x (GenLoop.const : GenLoop N X x) = GenLoop.const :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopMap_transAt [DecidableEq N] (f : C(X, Y)) (x : X) (i : N)
    (p q : GenLoop N X x) :
    genLoopMap f x (GenLoop.transAt i p q) =
      GenLoop.transAt i (genLoopMap f x p) (genLoopMap f x q) := by
  ext t
  simp only [genLoopMap, GenLoop.transAt, GenLoop.coe_copy, GenLoop.coe_coe, GenLoop.mk_apply,
    ContinuousMap.comp_apply]
  split_ifs <;> rfl

/-- The homomorphism `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`, for `N`
nonempty (in particular in degree `n + 1`). -/
def homotopyGroupMapHom [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X) :
    HomotopyGroup N X x →* HomotopyGroup N Y (f x) where
  toFun := homotopyGroupMap f x
  map_one' := congrArg _ (genLoopMap_const f x)
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupMap f x
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (homotopyGroupMap f x (Quotient.mk' p))
        (homotopyGroupMap f x (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopMap f x (GenLoop.transAt i q p)) : HomotopyGroup N Y (f x)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (Quotient.mk' (genLoopMap f x p))
        (Quotient.mk' (genLoopMap f x q))
    erw [HomotopyGroup.mul_spec (i := i), genLoopMap_transAt]
    rfl

@[simp]
theorem homotopyGroupMapHom_apply [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X)
    (a : HomotopyGroup N X x) : homotopyGroupMapHom f x a = homotopyGroupMap f x a :=
  rfl

end Map

section Pi

variable {N : Type*} {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- A family of generalized loops, one in each factor, is a generalized loop in the product. -/
def genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) : GenLoop N (∀ i, Z i) x :=
  ⟨ContinuousMap.pi fun i ↦ (p i).val, fun t ht ↦ funext fun i ↦ (p i).property t ht⟩

@[simp]
theorem genLoopPi_apply {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (t : N → I) (i : ι) :
    genLoopPi p t i = p i t :=
  rfl

/-- The coordinates of a generalized loop in a product are its images under the projections. -/
theorem genLoopMap_eval_genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (i : ι) :
    genLoopMap (ContinuousMap.eval i) x (genLoopPi p) = p i :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopPi_genLoopMap_eval {x : ∀ i, Z i} (p : GenLoop N (∀ i, Z i) x) :
    genLoopPi (fun i ↦ genLoopMap (ContinuousMap.eval i) x p) = p :=
  GenLoop.ext _ _ fun _ ↦ rfl

/-- A product of homotopies of generalized loops is a homotopy of the product loops. -/
theorem genLoopPi_homotopic {x : ∀ i, Z i} {p q : ∀ i, GenLoop N (Z i) (x i)}
    (h : ∀ i, GenLoop.Homotopic (p i) (q i)) :
    GenLoop.Homotopic (genLoopPi p) (genLoopPi q) :=
  ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (h i).some⟩

/-- The homotopy group of a product is the product of the homotopy groups of the factors: a
class is sent to its images under the projections. -/
def homotopyGroupPiEquivOfIndex (N : Type*) (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃ ∀ i, HomotopyGroup N (Z i) (x i) :=
  Equiv.ofBijective (fun g i ↦ homotopyGroupMap (ContinuousMap.eval i) x g) ⟨by
    intro a b hab
    induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    refine Quotient.sound ?_
    rw [← genLoopPi_genLoopMap_eval p, ← genLoopPi_genLoopMap_eval q]
    exact genLoopPi_homotopic fun i ↦ Quotient.exact (congrFun hab i), by
    intro g
    refine ⟨⟦genLoopPi fun i ↦ (g i).out⟧, funext fun i ↦ ?_⟩
    change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi fun i ↦ (g i).out)⟧ :
      HomotopyGroup N (Z i) (x i)) = g i
    rw [genLoopMap_eval_genLoopPi]
    exact Quotient.out_eq (g i)⟩

/-- The `i`th coordinate of the class of a generalized loop in a product is the class of the
`i`th coordinate loop. -/
theorem homotopyGroupPiEquivOfIndex_mk (x : ∀ i, Z i) (p : GenLoop N (∀ i, Z i) x) (i : ι) :
    homotopyGroupPiEquivOfIndex N x (⟦p⟧ : HomotopyGroup N (∀ i, Z i) x) i =
      ⟦genLoopMap (ContinuousMap.eval i) x p⟧ :=
  rfl

/-- The `i`th coordinate of an element is its image under the map induced by the projection. -/
theorem homotopyGroupPiEquivOfIndex_apply (x : ∀ i, Z i) (g : HomotopyGroup N (∀ i, Z i) x)
    (i : ι) :
    homotopyGroupPiEquivOfIndex N x g i = homotopyGroupMap (ContinuousMap.eval i) x g :=
  rfl

/-- The homotopy group `π_n(∏ Z i, x)` is the product of the homotopy groups `π_n(Z i, x i)`. -/
def homotopyGroupPiEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi n (∀ i, Z i) x ≃ ∀ i, HomotopyGroup.Pi n (Z i) (x i) :=
  homotopyGroupPiEquivOfIndex (Fin n) x

/-- The product isomorphism of homotopy groups, for an index type `N` that is nonempty. -/
def homotopyGroupPiMulEquivOfIndex (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃* ∀ i, HomotopyGroup N (Z i) (x i) where
  toEquiv := homotopyGroupPiEquivOfIndex N x
  map_mul' a b := funext fun i ↦ map_mul (homotopyGroupMapHom (ContinuousMap.eval i) x) a b

/-- In degree `n + 1` the homotopy group of a product is, as a group, the product of the
homotopy groups of the factors. -/
def homotopyGroupPiMulEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi (n + 1) (∀ i, Z i) x ≃* ∀ i, HomotopyGroup.Pi (n + 1) (Z i) (x i) :=
  homotopyGroupPiMulEquivOfIndex (Fin (n + 1)) x

end Pi

section Contraction

variable {N Y : Type*} [TopologicalSpace Y]

/-- A generalized loop all of whose points lie in the least neighbourhood of its base point is
homotopic, relative to the boundary, to the constant loop: the homotopy is the base point at
time `0` and the loop afterwards. -/
theorem genLoop_homotopic_const_of_mem_nhdsKer {y : Y} (p : GenLoop N Y y)
    (h : ∀ t, p t ∈ nhdsKer {y}) : GenLoop.Homotopic GenLoop.const p := by
  classical
  refine ⟨{ toFun := fun q ↦ if q.1 = 0 then y else p q.2
            continuous_toFun := ?_
            map_zero_left := fun s ↦ by simp
            map_one_left := fun s ↦ by simp
            prop' := ?_ }⟩
  · rw [continuous_def]
    intro W hW
    by_cases hy : y ∈ W
    · convert isOpen_univ
      ext q
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact hy
      · exact mem_nhdsKer.1 (h q.2) W hW (singleton_subset_iff.2 hy)
    · have : (fun q : I × (N → I) ↦ if q.1 = 0 then y else p q.2) ⁻¹' W =
          {q | q.1 ≠ 0} ∩ Prod.snd ⁻¹' (p.val ⁻¹' W) := by
        ext q
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq]
        split_ifs with h0 <;> simp [h0, hy]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).inter
        ((hW.preimage p.val.continuous).preimage continuous_snd)
  · intro t s hs
    change (if t = 0 then y else p s) = y
    split_ifs
    · rfl
    · exact p.property s hs

/-- A class of generalized loops that stay in the least neighbourhood of the base point is
trivial. This is the contraction of a generalized loop into the least neighbourhood of its base
point. -/
theorem homotopyGroup_one_eq_mk_of_mem_nhdsKer [DecidableEq N] [Nonempty N] {y : Y}
    (p : GenLoop N Y y) (h : ∀ t, p t ∈ nhdsKer {y}) : (1 : HomotopyGroup N Y y) = ⟦p⟧ := by
  rw [HomotopyGroup.one_def]
  exact Quotient.sound (genLoop_homotopic_const_of_mem_nhdsKer p h)

end Contraction

section Image

variable (N : Type*) [DecidableEq N] [Nonempty N] {X : Type*} [TopologicalSpace X]

/-- The image in `π_N(X, x)` of the homotopy group of a subset `U` containing `x`, under the map
induced by the inclusion. -/
def homotopyImage (U : Set X) (x : X) (hx : x ∈ U) : Subgroup (HomotopyGroup N X x) :=
  (homotopyGroupMapHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) (⟨x, hx⟩ : U)).range

variable {N}

/-- The coordinates of a loop in `U` that stays in the least neighbourhood of the base point in
coordinate `j` give the trivial element: if every coordinate `j` of the points of `U` lies in the
least neighbourhood of `x j`, the image of `π_N(U, x)` in `π_N(Z j, x j)` is trivial. -/
theorem homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage {ι : Type*}
    {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] {U : Set (∀ i, Z i)}
    {x : ∀ i, Z i} {hx : x ∈ U} {j : ι} (hU : ∀ w ∈ U, w j ∈ nhdsKer {x j})
    {g : HomotopyGroup N (∀ i, Z i) x} (hg : g ∈ homotopyImage N U x hx) :
    homotopyGroupPiMulEquivOfIndex N x g j = 1 := by
  obtain ⟨a, rfl⟩ := hg
  induction a using Quotient.inductionOn with | h q => ?_
  exact (homotopyGroup_one_eq_mk_of_mem_nhdsKer (N := N)
    (genLoopMap (ContinuousMap.eval j) x
      (genLoopMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, ∀ i, Z i)) ⟨x, hx⟩ q))
    fun t ↦ hU _ (q t).property).symm

/-- In a product of Alexandrov-discrete spaces (for instance, finite spaces), the images of the
homotopy groups of the open neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_eq_bot {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : IsOpen U ∧ x ∈ U), homotopyImage N U x hU.2 = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  refine (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun j ↦ ?_)
  rw [map_one]
  let U : Set (∀ i, Z i) := (fun w ↦ w j) ⁻¹' nhdsKer {x j}
  have hU : IsOpen U ∧ x ∈ U :=
    ⟨isOpen_nhdsKer.preimage (continuous_apply j), subset_nhdsKer (mem_singleton (x j))⟩
  have hgU : g ∈ homotopyImage N U x hU.2 := Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) hU
  exact homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage (fun w hw ↦ hw) hgU

/-- In a product of Alexandrov-discrete spaces, the images of the homotopy groups of the
neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_nhds_eq_bot {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : U ∈ 𝓝 x),
      homotopyImage N U x (mem_of_mem_nhds hU) = ⊥ := by
  refine eq_bot_iff.2 fun g hg ↦ ?_
  have h := iInf_homotopyImage_eq_bot (N := N) x
  refine h ▸ Subgroup.mem_iInf.2 fun U ↦ Subgroup.mem_iInf.2 fun hU ↦ ?_
  exact Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) (hU.1.mem_nhds hU.2)

end Image

section Trivial

variable (N : Type*) [DecidableEq N] [Nonempty N] {ι : Type*} {Z : ι → Type*}
  [∀ i, TopologicalSpace (Z i)]

/-- The elements of `π_N(∏ Z i, x)` whose coordinates indexed by `E` are trivial. -/
def trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) : Subgroup (HomotopyGroup N (∀ i, Z i) x) :=
  (Subgroup.pi E fun _ ↦ ⊥).comap (homotopyGroupPiMulEquivOfIndex N x).toMonoidHom

variable {N}

/-- An element lies in `trivialOnSubgroup N x E` when its coordinates indexed by `E` are
trivial. -/
theorem mem_trivialOnSubgroup {x : ∀ i, Z i} {E : Set ι} {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ ∀ i ∈ E, homotopyGroupPiMulEquivOfIndex N x g i = 1 :=
  Iff.rfl

/-- For each neighbourhood `U` of `x` there is a finite set `E` of indices such that every
element of `π_N(∏ Z i, x)` that is trivial on the coordinates in `E` comes from `π_N(U, x)`. -/
theorem exists_trivialOnSubgroup_le_homotopyImage {U : Set (∀ i, Z i)} {x : ∀ i, Z i}
    (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ι, trivialOnSubgroup N x E ≤ homotopyImage N U x (mem_of_mem_nhds hU) := by
  classical
  have hx : x ∈ U := mem_of_mem_nhds hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨E, t, ht, hEU⟩ := hU
  refine ⟨E, fun g hg ↦ ?_⟩
  rw [mem_trivialOnSubgroup] at hg
  let γ : ∀ i, GenLoop N (Z i) (x i) := fun i ↦
    if i ∈ E then GenLoop.const else (homotopyGroupPiEquivOfIndex N x g i).out
  have hγ : ∀ s, genLoopPi γ s ∈ U := fun s ↦ hEU fun i hi ↦ by
    have : γ i = GenLoop.const := ite_eq_left (Finset.mem_coe.1 hi)
    simp only [genLoopPi_apply, this, GenLoop.const_apply]
    exact mem_of_mem_nhds (ht i)
  let δ : GenLoop N U ⟨x, hx⟩ :=
    ⟨⟨fun s ↦ ⟨genLoopPi γ s, hγ s⟩, (genLoopPi γ).val.continuous.subtype_mk _⟩,
      fun s hs ↦ Subtype.ext ((genLoopPi γ).property s hs)⟩
  refine ⟨⟦δ⟧, (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun i ↦ ?_)⟩
  change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi γ)⟧ :
    HomotopyGroup N (Z i) (x i)) = _
  rw [genLoopMap_eval_genLoopPi]
  by_cases hi : i ∈ E
  · rw [hg i hi]
    rw [show γ i = GenLoop.const from ite_eq_left hi, HomotopyGroup.one_def]
  · rw [show γ i = _ from ite_eq_right hi]
    exact Quotient.out_eq _

/-- The splitting of `π_N(∏ Z i, x)` into the product of the homotopy groups of the factors
indexed by `E` and of those indexed by the complement of `E`. -/
def homotopyGroupPiSubtypeProdMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    HomotopyGroup N (∀ i, Z i) x ≃*
      (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val)) ×
        ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) :=
  (homotopyGroupPiMulEquivOfIndex N x).trans
    { Equiv.piEquivPiSubtypeProd (· ∈ E) fun i ↦ HomotopyGroup N (Z i) (x i) with
      map_mul' _ _ := rfl }

/-- The two components of the splitting are the restrictions of the coordinates. -/
@[simp]
theorem homotopyGroupPiSubtypeProdMulEquiv_apply (x : ∀ i, Z i) (E : Set ι)
    [DecidablePred (· ∈ E)] (g : HomotopyGroup N (∀ i, Z i) x) :
    homotopyGroupPiSubtypeProdMulEquiv N x E g =
      (fun i : {i // i ∈ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val,
        fun i : {i // i ∉ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val) :=
  rfl

/-- Under the splitting `homotopyGroupPiSubtypeProdMulEquiv`, the elements trivial on `E` are
those whose first component is trivial: `trivialOnSubgroup N x E` is the second direct factor. -/
theorem mem_trivialOnSubgroup_iff_fst_eq_one {x : ∀ i, Z i} {E : Set ι}
    [DecidablePred (· ∈ E)] {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = 1 := by
  rw [mem_trivialOnSubgroup, homotopyGroupPiSubtypeProdMulEquiv_apply, funext_iff]
  exact ⟨fun h i ↦ h i.val i.property, fun h i hi ↦ h ⟨i, hi⟩⟩

/-- The image of `trivialOnSubgroup N x E` under the splitting is the second factor. -/
theorem map_trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    (trivialOnSubgroup N x E).map (homotopyGroupPiSubtypeProdMulEquiv N x E).toMonoidHom =
      (⊥ : Subgroup (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val))).prod ⊤ := by
  ext ⟨a, b⟩
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, Subgroup.mem_prod, Subgroup.mem_bot,
    Subgroup.mem_top, and_true]
  constructor
  · rintro ⟨g, hg, h⟩
    rw [← show (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = a from congrArg Prod.fst h]
    exact mem_trivialOnSubgroup_iff_fst_eq_one.1 hg
  · rintro rfl
    refine ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), ?_, by simp⟩
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]

/-- The elements trivial on `E` form a group isomorphic to the product of the homotopy groups of
the factors indexed by the complement of `E`. -/
def trivialOnSubgroupMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    trivialOnSubgroup N x E ≃* ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) where
  toFun g := (homotopyGroupPiSubtypeProdMulEquiv N x E g.val).2
  invFun b := ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), by
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]⟩
  left_inv g := by
    ext1
    refine (homotopyGroupPiSubtypeProdMulEquiv N x E).symm_apply_eq.2 ?_
    exact Prod.ext (mem_trivialOnSubgroup_iff_fst_eq_one.1 g.property).symm rfl
  right_inv b := by simp
  map_mul' g h := by
    simp only [Subgroup.coe_mul, map_mul]
    rfl

end Trivial

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Instance search does not find the product group structure on the homotopy groups of the
factors by itself. -/
local instance (n : ℕ) (x : ConnectedBabelCube) :
    Group (∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i)) :=
  @Pi.group _ _ fun _ ↦ HomotopyGroup.group (Fin (n + 1))

/-- In degree `n + 1`, the homotopy group of the connected Babel cube is the product of the
homotopy groups of the factors. -/
def homotopyGroupMulEquiv (n : ℕ) (x : ConnectedBabelCube) :
    HomotopyGroup.Pi (n + 1) ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) :=
  homotopyGroupPiMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) n x

/-- In degree `n + 1`, the homotopy group of the connected Babel cube at any point is isomorphic
to the product of the homotopy groups of the factors. -/
theorem nonempty_homotopyGroup_mulEquiv (n : ℕ) (x : ConnectedBabelCube) :
    Nonempty (HomotopyGroup.Pi (n + 1) ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i)) :=
  ⟨homotopyGroupMulEquiv n x⟩

/-- In the connected Babel cube, the images of the homotopy groups of the open neighbourhoods
of a point have trivial intersection, in every degree `n + 1`. -/
theorem iInf_homotopyImage_eq_bot (n : ℕ) (x : ConnectedBabelCube) :
    ⨅ (U : Set ConnectedBabelCube) (hU : IsOpen U ∧ x ∈ U),
      homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x hU.2 = ⊥ :=
  TopologyByExample.iInf_homotopyImage_eq_bot (N := Fin (n + 1))
    (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the image of the homotopy group of any neighbourhood `U` of a
point contains the elements trivial on some finite set of coordinates, in every degree
`n + 1`. -/
theorem exists_trivialOnSubgroup_le_homotopyImage (n : ℕ) {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x (mem_of_mem_nhds hU) :=
  TopologyByExample.exists_trivialOnSubgroup_le_homotopyImage
    (N := Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) hU

/-- In the connected Babel cube, the image of the homotopy group `π_{n+1}` of any neighbourhood
`U` of a point contains the subgroup of elements trivial on some finite set `E` of coordinates,
and that subgroup is isomorphic to the product of the homotopy groups of the factors outside
`E`. -/
theorem exists_directFactor_le_homotopyImage (n : ℕ) {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x (mem_of_mem_nhds hU) ∧
      Nonempty (trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val)
          x E ≃*
        ∀ i : {i // i ∉ (E : Set ConnectedIndex)},
          HomotopyGroup.Pi (n + 1) (Factor i.val.val) (x i.val)) := by
  classical
  obtain ⟨E, hE⟩ := exists_trivialOnSubgroup_le_homotopyImage n hU
  exact ⟨E, hE, ⟨trivialOnSubgroupMulEquiv (Fin (n + 1))
    (Z := fun i : ConnectedIndex ↦ Factor i.val) x E⟩⟩

end ConnectedBabelCube

end TopologyByExample
