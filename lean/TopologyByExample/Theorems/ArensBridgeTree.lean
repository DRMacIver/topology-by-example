/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArensBridge
public import TopologyByExample.Theorems.ConeBlowUpCovering
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SmallClasses

/-!
# Trees of Arens bridges

Let `Z` be the ultrafilter form of the Arens square, with its corners `left` and `right`, and let
`𝒰` be a free ultrafilter on a set `I`. The tree over a space `B` starts with the points of `B` and
one apex for each `i : I`. At every vertex `w` we attach a copy of `Z` for each `i : I`. Its right
corner is the apex with index `i`, and the other points are new vertices. The points that come from
the left corners converge to `w` along `𝒰`. In the version with bare points some of the new vertices
are not limits of the copies attached to them.

Every such tree is strongly connected, and it is biconnected if `B` is totally disconnected.

## Main definitions

* `TopologyByExample.ArensTree.Space`: the tree.

## Main results

* `TopologyByExample.ArensTree.stronglyConnectedSpace`, `biconnectedSpace`,
  `not_hasDispersionPoint`, `hasCountableDispersionSet`, `not_hasCountableDispersionSet`:
  connectedness.
* `t2Space`, `t25Space`, `semiregularSpace`, `not_semiregularSpace`, `not_regularSpace`:
  separation.
* `exists_refinement`: point-finite refinements of open covers.
* `exists_closed_discrete`: infinite closed discrete sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ArensTree

open ArensBridge.Space (left right lim iso mid)

/-- The bridge. -/
abbrev Z : Type := ArensBridge.Space

theorem left_ne_right : (left : Z) ≠ right := fun h ↦ by cases h

/-- The vertices of the trees over `B`. -/
inductive Vertex (I : Type) (B : Type*)
  | apex (i : I)
  | base (b : B)
  | child (w : Vertex I B) (i : I) (z : {z : Z // z ≠ right})

variable {I : Type}

/-- The tree over `B` for an ultrafilter `𝒰`, with or without bare points. -/
def Space (_ : Ultrafilter I) (_ : Bool) (B : Type*) : Type _ := Vertex I B

namespace Space

variable (𝒰 : Ultrafilter I) (bare : Bool) (B : Type*)

/-- The apex with a given index. -/
def apex (i : I) : Space 𝒰 bare B := Vertex.apex i

/-- The inclusion of the base. -/
def base (b : B) : Space 𝒰 bare B := Vertex.base b

/-- The new vertices of the copies attached at a vertex. -/
def child (w : Space 𝒰 bare B) (i : I) (z : {z : Z // z ≠ right}) : Space 𝒰 bare B :=
  Vertex.child w i z

/-- Induction on the vertices of the tree. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
noncomputable def vertexRec {𝒰 : Ultrafilter I} {bare : Bool} {B : Type*}
    {motive : Space 𝒰 bare B → Sort*}
    (apex : ∀ i, motive (apex 𝒰 bare B i)) (base : ∀ b, motive (base 𝒰 bare B b))
    (child : ∀ w i z, motive w → motive (child 𝒰 bare B w i z)) (x : Space 𝒰 bare B) : motive x :=
  Vertex.rec (motive := motive) apex base child x

theorem apex_injective : Function.Injective (apex 𝒰 bare B) := fun _ _ h ↦ Vertex.apex.inj h

theorem base_injective : Function.Injective (base 𝒰 bare B) := fun _ _ h ↦ Vertex.base.inj h

theorem child_inj {v w : Space 𝒰 bare B} {i j : I} {y z : {z : Z // z ≠ right}}
    (h : child 𝒰 bare B v i y = child 𝒰 bare B w j z) : v = w ∧ i = j ∧ y = z := Vertex.child.inj h

theorem apex_ne_base (i : I) (b : B) : apex 𝒰 bare B i ≠ base 𝒰 bare B b := fun h ↦ by cases h

theorem apex_ne_child (i : I) (w : Space 𝒰 bare B) (j : I) (z : {z : Z // z ≠ right}) :
    apex 𝒰 bare B i ≠ child 𝒰 bare B w j z := fun h ↦ by cases h

theorem base_ne_child (b : B) (w : Space 𝒰 bare B) (j : I) (z : {z : Z // z ≠ right}) :
    base 𝒰 bare B b ≠ child 𝒰 bare B w j z := fun h ↦ by cases h

/-- The copy of the bridge with index `i` that is attached at a vertex. -/
def row (w : Space 𝒰 bare B) (i : I) (z : Z) : Space 𝒰 bare B :=
  if h : z = right then apex 𝒰 bare B i else child 𝒰 bare B w i ⟨z, h⟩

@[simp] theorem row_right (w : Space 𝒰 bare B) (i : I) :
    row 𝒰 bare B w i right = apex 𝒰 bare B i := dite_eq_left rfl

theorem row_ne (w : Space 𝒰 bare B) (i : I) {z : Z} (h : z ≠ right) :
    row 𝒰 bare B w i z = child 𝒰 bare B w i ⟨z, h⟩ := dite_eq_right h

/-- A bare point is not a limit of the copies attached to it. -/
def Bare (w : Space 𝒰 bare B) : Prop :=
  bare = true ∧ ∃ v i n k, w = row 𝒰 bare B v i (lim 2 n k)

variable [TopologicalSpace B]

instance : TopologicalSpace (Space 𝒰 bare B) where
  IsOpen U := IsOpen (base 𝒰 bare B ⁻¹' U) ∧ (∀ w i, IsOpen (row 𝒰 bare B w i ⁻¹' U)) ∧
    ∀ w ∈ U, ¬Bare 𝒰 bare B w → {i | row 𝒰 bare B w i left ∈ U} ∈ 𝒰
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ isOpen_univ, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter _ _ h h' := ⟨h.1.inter h'.1, fun w i ↦ (h.2.1 w i).inter (h'.2.1 w i),
    fun w hw hb ↦ 𝒰.inter_mem (h.2.2 w hw.1 hb) (h'.2.2 w hw.2 hb)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun w i ↦ ?_, fun w hw hb ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).2.1 w i
    · obtain ⟨s, hs, hws⟩ := mem_sUnion.mp hw
      exact mem_of_superset ((h s hs).2.2 w hws hb) fun _ hi ↦ mem_sUnion.mpr ⟨s, hs, hi⟩

variable {𝒰 bare B}

theorem isOpen_iff {U : Set (Space 𝒰 bare B)} :
    IsOpen U ↔ IsOpen (base 𝒰 bare B ⁻¹' U) ∧ (∀ w i, IsOpen (row 𝒰 bare B w i ⁻¹' U)) ∧
      ∀ w ∈ U, ¬Bare 𝒰 bare B w → {i | row 𝒰 bare B w i left ∈ U} ∈ 𝒰 := Iff.rfl

theorem isClosed_iff {F : Set (Space 𝒰 bare B)} :
    IsClosed F ↔ IsClosed (base 𝒰 bare B ⁻¹' F) ∧ (∀ w i, IsClosed (row 𝒰 bare B w i ⁻¹' F)) ∧
      ∀ w ∉ F, ¬Bare 𝒰 bare B w → {i | row 𝒰 bare B w i left ∉ F} ∈ 𝒰 := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff, mem_compl_iff]

theorem continuous_base : Continuous (base 𝒰 bare B) := continuous_def.mpr fun _ h ↦ h.1

theorem continuous_row (w : Space 𝒰 bare B) (i : I) : Continuous (row 𝒰 bare B w i) :=
  continuous_def.mpr fun _ h ↦ h.2.1 w i

omit [TopologicalSpace B] in
theorem row_match {v w : Space 𝒰 bare B} {j i : I} {y z : Z} (hy : y ≠ right)
    (he : row 𝒰 bare B v j y = row 𝒰 bare B w i z) : v = w ∧ j = i ∧ y = z := by
  rw [row_ne _ _ _ _ _ hy] at he
  by_cases hz : z = right
  · subst hz
    rw [row_right] at he
    exact (apex_ne_child _ _ _ _ _ _ _ he.symm).elim
  · rw [row_ne _ _ _ _ _ hz] at he
    obtain ⟨hv, hj, h⟩ := child_inj _ _ _ he
    exact ⟨hv, hj, congrArg Subtype.val h⟩

omit [TopologicalSpace B] in
theorem row_injective (w : Space 𝒰 bare B) (i : I) :
    Function.Injective (row 𝒰 bare B w i) := by
  intro x y e
  by_cases hx : x = right
  · by_cases hy : y = right
    · exact hx.trans hy.symm
    · exact (row_match hy e.symm).2.2.symm
  · exact (row_match hx e).2.2

omit [TopologicalSpace B] in
theorem row_ne_base (w : Space 𝒰 bare B) (i : I) (z : Z) (b : B) :
    row 𝒰 bare B w i z ≠ base 𝒰 bare B b := by
  by_cases h : z = right
  · subst h
    rw [row_right]
    exact apex_ne_base _ _ _ _ _
  · rw [row_ne _ _ _ _ _ h]
    exact (base_ne_child _ _ _ _ _ _ _).symm

omit [TopologicalSpace B] in
theorem cases_vertex (x : Space 𝒰 bare B) : (∃ i, x = apex 𝒰 bare B i) ∨
    (∃ b, x = base 𝒰 bare B b) ∨ ∃ w i z, z ≠ right ∧ x = row 𝒰 bare B w i z := by
  cases x with
  | apex i => exact Or.inl ⟨i, rfl⟩
  | base b => exact Or.inr (Or.inl ⟨b, rfl⟩)
  | child w i z => exact Or.inr (Or.inr ⟨w, i, z.val, z.property, (row_ne _ _ _ _ _ _).symm⟩)

/-! ### Closed sets -/

/-- A set that meets every copy in a set with closed subsets, and contains only few left corners of
the copies attached at a vertex, has closed subsets. -/
theorem isClosed_of_rows {F : Set (Space 𝒰 bare B)} (hb : ∀ b, base 𝒰 bare B b ∉ F)
    (hr : ∀ w i, IsClosed (row 𝒰 bare B w i ⁻¹' F))
    (hl : ∀ w, {i | row 𝒰 bare B w i left ∈ F} ∉ 𝒰) : IsClosed F := by
  refine isClosed_iff.mpr ⟨?_, hr, fun w _ _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hl w)⟩
  rw [show base 𝒰 bare B ⁻¹' F = ∅ from eq_empty_of_forall_notMem hb]
  exact isClosed_empty

theorem isClosedEmbedding_base : IsClosedEmbedding (base 𝒰 bare B) := by
  refine .of_continuous_injective_isClosedMap continuous_base (base_injective _ _ _) fun F hF ↦ ?_
  have he (w : Space 𝒰 bare B) (i : I) (z : Z) : row 𝒰 bare B w i z ∉ base 𝒰 bare B '' F :=
    fun ⟨b, _, h⟩ ↦ row_ne_base w i z b h.symm
  refine isClosed_iff.mpr ⟨?_, fun w i ↦ ?_, fun w _ _ ↦ univ_mem' fun i ↦ he w i left⟩
  · rwa [preimage_image_eq _ (base_injective _ _ _)]
  · rw [show row 𝒰 bare B w i ⁻¹' (base 𝒰 bare B '' F) = ∅ from eq_empty_of_forall_notMem (he w i)]
    exact isClosed_empty

theorem isClosedEmbedding_row (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) (w : Space 𝒰 bare B) (i : I) :
    IsClosedEmbedding (row 𝒰 bare B w i) := by
  refine .of_continuous_injective_isClosedMap (continuous_row w i) (row_injective w i)
    fun F hF ↦ ?_
  refine isClosed_of_rows (fun b ⟨z, _, h⟩ ↦ row_ne_base w i z b h) (fun v j ↦ ?_) fun v hv ↦ ?_
  · by_cases h : v = w ∧ j = i
    · obtain ⟨rfl, rfl⟩ := h
      rwa [preimage_image_eq _ (row_injective v j)]
    · refine ((Set.finite_singleton right).subset ?_).isClosed
      rintro z ⟨y, _, hy⟩
      by_contra hz
      obtain ⟨h₁, h₂, -⟩ := row_match hz hy.symm
      exact h ⟨h₁, h₂⟩
  · refine 𝒰.empty_notMem (mem_of_superset (𝒰.inter_mem hv (h𝒰 i)) ?_)
    rintro j ⟨⟨y, _, hy⟩, hj⟩
    exact hj (row_match left_ne_right hy.symm).2.1

theorem isClosed_apex (D : Set I) : IsClosed (apex 𝒰 bare B '' D) := by
  refine isClosed_of_rows (fun b ⟨i, _, h⟩ ↦ apex_ne_base _ _ _ i b h) (fun w i ↦ ?_) fun w ↦ ?_
  · refine ((Set.finite_singleton right).subset ?_).isClosed
    rintro z ⟨j, _, h⟩
    by_contra hz
    rw [row_ne _ _ _ _ _ hz] at h
    exact apex_ne_child _ _ _ _ _ _ _ h
  · convert 𝒰.empty_notMem using 2
    refine eq_empty_of_forall_notMem ?_
    rintro i ⟨j, _, h⟩
    rw [row_ne _ _ _ _ _ left_ne_right] at h
    exact apex_ne_child _ _ _ _ _ _ _ h

/-! ### Continuous functions -/

section Lift

variable {K : Type*} (φ : B → K) (α : I → K) (g : Space 𝒰 bare B → I → K → Z → K)

/-- The function on the tree defined by its values on the base and at the apexes and by the rule
`g w i v` for the copy with index `i` at a vertex `w` with the value `v`. -/
noncomputable def lift (x : Space 𝒰 bare B) : K :=
  vertexRec (motive := fun _ ↦ K) α φ (fun w i z v ↦ g w i v z.val) x

omit [TopologicalSpace B] in
@[simp] theorem lift_base (b : B) : lift φ α g (base 𝒰 bare B b) = φ b := rfl

omit [TopologicalSpace B] in
@[simp] theorem lift_apex (i : I) : lift φ α g (apex 𝒰 bare B i) = α i := rfl

omit [TopologicalSpace B] in
theorem lift_child (w : Space 𝒰 bare B) (i : I) (z : {z : Z // z ≠ right}) :
    lift φ α g (child 𝒰 bare B w i z) = g w i (lift φ α g w) z.val := rfl

omit [TopologicalSpace B] in
theorem lift_row (hr : ∀ w i v, g w i v right = α i) (w : Space 𝒰 bare B) (i : I) (z : Z) :
    lift φ α g (row 𝒰 bare B w i z) = g w i (lift φ α g w) z := by
  by_cases h : z = right
  · subst h
    rw [row_right, lift_apex, hr]
  · rw [row_ne _ _ _ _ _ h, lift_child]

variable [TopologicalSpace K]

variable {φ α g} in
theorem continuous_lift_of_value (hφ : Continuous φ) (hg : ∀ w i v, Continuous (g w i v))
    (hr : ∀ w i v, g w i v right = α i)
    (hl : ∀ w, ∀ O : Set K, IsOpen O → lift φ α g w ∈ O →
      {i | g w i (lift φ α g w) left ∈ O} ∈ 𝒰) : Continuous (lift φ α g) := by
  refine continuous_def.mpr fun O hO ↦ isOpen_iff.mpr ⟨hO.preimage hφ, fun w i ↦ ?_,
    fun w hw _ ↦ mem_of_superset (hl w O hO hw) fun i hi ↦ ?_⟩
  · convert hO.preimage (hg w i (lift φ α g w)) using 1
    ext z
    rw [mem_preimage, mem_preimage, lift_row φ α g hr, mem_preimage]
  · change lift φ α g (row 𝒰 bare B w i left) ∈ O
    rw [lift_row φ α g hr]
    exact hi

variable {φ α g} in
theorem continuous_lift (hφ : Continuous φ) (hg : ∀ w i v, Continuous (g w i v))
    (hr : ∀ w i v, g w i v right = α i)
    (hl : ∀ w v, ∀ O : Set K, IsOpen O → v ∈ O → {i | g w i v left ∈ O} ∈ 𝒰) :
    Continuous (lift φ α g) :=
  continuous_lift_of_value hφ hg hr fun w O hO h ↦ hl w _ O hO h

end Lift

/-- The number of steps from a vertex to the base or to an apex. -/
noncomputable def depth (x : Space 𝒰 bare B) : ℕ :=
  vertexRec (motive := fun _ ↦ ℕ) (fun _ ↦ 0) (fun _ ↦ 0) (fun _ _ _ n ↦ n + 1) x

omit [TopologicalSpace B] in
theorem depth_child (w : Space 𝒰 bare B) (i : I) (z : {z : Z // z ≠ right}) :
    depth (child 𝒰 bare B w i z) = depth w + 1 := rfl

omit [TopologicalSpace B] in
theorem depth_row (w : Space 𝒰 bare B) (i : I) {z : Z} (h : z ≠ right) :
    depth (row 𝒰 bare B w i z) = depth w + 1 := by
  rw [row_ne _ _ _ _ _ h, depth_child]

/-! ### Separation -/

/-- Two different vertices are separated by a continuous map to the fence. -/
theorem exists_fence (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) {q : Fence5} {ρ : Fence5 → Fence5} (hρ : Continuous ρ)
    (h₀ : ρ (.pt 0) = .pt 0) (h₄ : ρ (.pt 4) = q)
    (hB : ∀ a b : B, a ≠ b → ∃ f : B → Fence5, Continuous f ∧ f a = .pt 0 ∧ f b = q)
    {x y : Space 𝒰 bare B} (hxy : x ≠ y) :
    ∃ f : Space 𝒰 bare B → Fence5, Continuous f ∧
      (f x = .pt 0 ∧ f y = q ∨ f y = .pt 0 ∧ f x = q) := by
  classical
  have hZ {u v : Z} (h : u ≠ v) :
      ∃ f : Z → Fence5, Continuous f ∧ f u = .pt 0 ∧ f v = .pt 4 := ArensBridge.Space.exists_fence h
  have hcorner (a b : Fence5) : ∃ f : Z → Fence5, Continuous f ∧ f left = a ∧ f right = b :=
    ArensBridge.Space.exists_fence_corners a b
  choose c hc hcl hcr using hcorner
  have hcst (b : Fence5) : ∃ f : Z → Fence5, Continuous f ∧ f right = b ∧ ∀ z, f z = b :=
    ⟨fun _ ↦ b, continuous_const, rfl, fun _ ↦ rfl⟩
  -- a point of a copy is separated from all vertices of smaller or equal depth
  have step (v : Space 𝒰 bare B) (j : I) (u : Z) (hu : u ≠ right) (y : Space 𝒰 bare B)
      (hy : depth y ≤ depth v + 1) (hne : row 𝒰 bare B v j u ≠ y) :
      ∃ f : Space 𝒰 bare B → Fence5, Continuous f ∧ f (row 𝒰 bare B v j u) = .pt 0 ∧ f y = q := by
    obtain ⟨s, hs, hsu, hsr, hsy⟩ : ∃ s : Z → Fence5, Continuous s ∧ s u = .pt 0 ∧
        s right = .pt 4 ∧ ∀ z, y = row 𝒰 bare B v j z → s z = .pt 4 := by
      obtain ⟨s, hs, h₁, h₂⟩ := hZ hu
      by_cases h : ∃ z, y = row 𝒰 bare B v j z
      · obtain ⟨z, rfl⟩ := h
        obtain ⟨t, ht, h₃, h₄⟩ := hZ (u := u) (v := z) fun e ↦ hne (e ▸ rfl)
        refine ⟨_, hs.fence_sup ht, ?_, ?_, fun z' hz' ↦ ?_⟩
        · rw [h₁, h₃]
          rfl
        · rw [h₂]
          exact (by decide : ∀ k, Fence5.sup (.pt 4) k = .pt 4) _
        · rw [← row_injective v j hz', h₄]
          exact (by decide : ∀ k, Fence5.sup k (.pt 4) = .pt 4) _
      · exact ⟨s, hs, h₁, h₂, fun z hz ↦ (h ⟨z, hz⟩).elim⟩
    let g (w : Space 𝒰 bare B) (i : I) (k : Fence5) : Z → Fence5 :=
      if w = v ∧ i = j then ρ ∘ s else if k = q then fun _ ↦ q else c k q
    have hgr (w i k) : g w i k right = q := by
      by_cases h : w = v ∧ i = j
      · simp only [g, ite_eq_left h, Function.comp_apply, hsr, h₄]
      · by_cases hk : k = q
        · simp only [g, ite_eq_right h, ite_eq_left hk]
        · simp only [g, ite_eq_right h, ite_eq_right hk, hcr]
    let f := lift (𝒰 := 𝒰) (bare := bare) (fun _ : B ↦ q) (fun _ ↦ q) g
    have hfr (w i z) : f (row 𝒰 bare B w i z) = g w i (f w) z := lift_row _ _ _ hgr w i z
    have hsmall (w : Space 𝒰 bare B) (hw : depth w ≤ depth v) : f w = q := by
      induction w with
      | apex i => rfl
      | base b => rfl
      | child w i z ih =>
        rw [depth_child] at hw
        rw [← row_ne _ _ _ _ _ z.property, hfr, ih (by omega)]
        have hne : ¬(w = v ∧ i = j) := fun h ↦ by rw [h.1] at hw; omega
        simp only [g, ite_eq_right hne, ite_true]
    refine ⟨f, continuous_lift continuous_const (fun w i k ↦ ?_) hgr fun w k O hO hk ↦ ?_, ?_, ?_⟩
    · by_cases h : w = v ∧ i = j
      · simp only [g, ite_eq_left h]
        exact hρ.comp hs
      · by_cases hk : k = q
        · simp only [g, ite_eq_right h, ite_eq_left hk]
          exact continuous_const
        · simp only [g, ite_eq_right h, ite_eq_right hk]
          exact hc _ _
    · refine mem_of_superset (h𝒰 j) fun i hi ↦ ?_
      have h : ¬(w = v ∧ i = j) := fun h ↦ hi h.2
      change g w i k left ∈ O
      by_cases hkq : k = q
      · simp only [g, ite_eq_right h, ite_eq_left hkq]
        exact hkq ▸ hk
      · simp only [g, ite_eq_right h, ite_eq_right hkq, hcl]
        exact hk
    · rw [hfr]
      simp only [g, and_self, ite_true, Function.comp_apply, hsu, h₀]
    · rcases cases_vertex y with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, hz, rfl⟩
      · rfl
      · rfl
      · rw [depth_row _ _ hz] at hy
        rw [hfr, hsmall w (by omega)]
        by_cases h : w = v ∧ i = j
        · obtain ⟨rfl, rfl⟩ := h
          simp only [g, and_self, ite_true, Function.comp_apply, hsy z rfl, h₄]
        · simp only [g, ite_eq_right h, ite_true]
  -- vertices of depth zero
  have zero (φ : B → Fence5) (hφ : Continuous φ) (α : I → Fence5) :
      ∃ f : Space 𝒰 bare B → Fence5, Continuous f ∧ (∀ b, f (base 𝒰 bare B b) = φ b) ∧
        ∀ i, f (apex 𝒰 bare B i) = α i := by
    refine ⟨lift φ α fun _ i k ↦ c k (α i), continuous_lift hφ (fun _ _ _ ↦ hc _ _)
      (fun _ _ _ ↦ hcr _ _) fun w k O _ hk ↦ univ_mem' fun i ↦ ?_, fun _ ↦ rfl, fun _ ↦ rfl⟩
    change c k (α i) left ∈ O
    rwa [hcl]
  rcases cases_vertex x with ⟨i, rfl⟩ | ⟨a, rfl⟩ | ⟨v, i, u, hu, rfl⟩ <;>
    rcases cases_vertex y with ⟨j, rfl⟩ | ⟨b, rfl⟩ | ⟨w, j, z, hz, rfl⟩
  · obtain ⟨f, hf, -, h⟩ := zero (fun _ ↦ q) continuous_const fun k ↦ if k = i then .pt 0 else q
    refine ⟨f, hf, Or.inl ⟨by rw [h, ite_eq_left rfl], ?_⟩⟩
    rw [h, ite_eq_right fun e ↦ hxy (congrArg _ e.symm)]
  · obtain ⟨f, hf, h, h'⟩ := zero (fun _ ↦ q) continuous_const fun _ ↦ .pt 0
    exact ⟨f, hf, Or.inl ⟨h' _, h _⟩⟩
  · obtain ⟨f, hf, h, h'⟩ := step w j z hz _ (Nat.zero_le _) hxy.symm
    exact ⟨f, hf, Or.inr ⟨h, h'⟩⟩
  · obtain ⟨f, hf, h, h'⟩ := zero (fun _ ↦ q) continuous_const fun _ ↦ .pt 0
    exact ⟨f, hf, Or.inr ⟨h' _, h _⟩⟩
  · obtain ⟨φ, hφ, h, h'⟩ := hB a b fun e ↦ hxy (e ▸ rfl)
    obtain ⟨f, hf, h₁, -⟩ := zero φ hφ fun _ ↦ q
    exact ⟨f, hf, Or.inl ⟨by rw [h₁, h], by rw [h₁, h']⟩⟩
  · obtain ⟨f, hf, h, h'⟩ := step w j z hz _ (Nat.zero_le _) hxy.symm
    exact ⟨f, hf, Or.inr ⟨h, h'⟩⟩
  · obtain ⟨f, hf, h, h'⟩ := step v i u hu _ (Nat.zero_le _) hxy
    exact ⟨f, hf, Or.inl ⟨h, h'⟩⟩
  · obtain ⟨f, hf, h, h'⟩ := step v i u hu _ (Nat.zero_le _) hxy
    exact ⟨f, hf, Or.inl ⟨h, h'⟩⟩
  · rcases le_total (depth v) (depth w) with hd | hd
    · obtain ⟨f, hf, h, h'⟩ := step w j z hz _ (by rw [depth_row _ _ hu]; omega) hxy.symm
      exact ⟨f, hf, Or.inr ⟨h, h'⟩⟩
    · obtain ⟨f, hf, h, h'⟩ := step v i u hu _ (by rw [depth_row _ _ hz]; omega) hxy
      exact ⟨f, hf, Or.inl ⟨h, h'⟩⟩

/-- The tree over a Urysohn space is a Urysohn space. -/
theorem t25Space (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) [T25Space B] : T25Space (Space 𝒰 bare B) := by
  have hB (a b : B) (h : a ≠ b) :
      ∃ f : B → Fence5, Continuous f ∧ f a = .pt 0 ∧ f b = .pt 4 := by
    obtain ⟨s, hs, t, ht, hd⟩ := exists_nhds_disjoint_closure h
    obtain ⟨u, hu, huo, ha⟩ := mem_nhds_iff.mp hs
    obtain ⟨v, hv, hvo, hb⟩ := mem_nhds_iff.mp ht
    exact Fence5.exists_of_disjoint_closure huo hvo
      (hd.mono (closure_mono hu) (closure_mono hv)) ha hb
  let turn (k : Fence5) : Fence5 := .pt (![4, 3, 2, 1, 0] k)
  have hturn : Continuous turn := by
    rw [Fence5.continuous_iff]
    intro k l hl m hm
    revert k l m
    decide
  refine t25Space_of_exists_fence fun x y hxy ↦ ?_
  obtain ⟨f, hf, ⟨h, h'⟩ | ⟨h, h'⟩⟩ := exists_fence h𝒰 continuous_id rfl rfl hB hxy
  · exact ⟨f, hf, h, h'⟩
  · exact ⟨turn ∘ f, hturn.comp hf, by rw [Function.comp_apply, h']; rfl,
      by rw [Function.comp_apply, h]; rfl⟩

/-- The tree over a Hausdorff space is Hausdorff. -/
theorem t2Space (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) [T2Space B] : T2Space (Space 𝒰 bare B) := by
  have h₀ : IsOpen {Fence5.pt 0} := by
    intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  have h₂ : IsOpen {Fence5.pt 2} := by
    intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  have hB (a b : B) (h : a ≠ b) :
      ∃ f : B → Fence5, Continuous f ∧ f a = .pt 0 ∧ f b = .pt 2 := by
    obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := t2_separation h
    exact ⟨Fence5.ind U, Fence5.continuous_ind hU, Fence5.ind_eq_zero.mpr ha, Fence5.ind_eq_two
      fun h ↦ disjoint_left.mp (hd.closure_left hV) h hb⟩
  have hd : Disjoint ({Fence5.pt 0} : Set Fence5) {Fence5.pt 2} :=
    disjoint_singleton.mpr (by decide)
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨f, hf, ⟨h, h'⟩ | ⟨h, h'⟩⟩ := exists_fence h𝒰 Fence5.continuous_shift rfl rfl hB hxy
  · exact ⟨_, _, h₀.preimage hf, h₂.preimage hf, h, h', hd.preimage f⟩
  · exact ⟨_, _, h₂.preimage hf, h₀.preimage hf, h', h, hd.symm.preimage f⟩

/-- The tree without bare points is semiregular over every space. -/
theorem semiregularSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) : SemiregularSpace (Space 𝒰 false B) := by
  classical
  refine semiregularSpace_of_interior_closure fun x W hW hx ↦ ?_
  -- open sets of the bridge whose closure misses the right corner
  have shrink (u : Z) (hu : u ≠ right) (G : Set Z) (hG : IsOpen G) : ∃ H ⊆ G, IsOpen H ∧
      (u ∈ G → u ∈ H) ∧ right ∉ closure H := by
    obtain ⟨V, V', hV, hV', hu, hr, hd⟩ := t2_separation hu
    exact ⟨G ∩ V, inter_subset_left, hG.inter hV, fun h ↦ ⟨h, hu⟩, fun h ↦
      disjoint_left.mp (hd.closure_left hV') (closure_mono inter_subset_right h) hr⟩
  choose N hNG hNo hN hNr using shrink
  let α (i : I) : Fence5 := if x = apex 𝒰 false B i then .pt 0 else .pt 2
  let R (w : Space 𝒰 false B) (i : I) : Set Z := row 𝒰 false B w i ⁻¹' W
  have hR (w i) : IsOpen (R w i) := hW.preimage (continuous_row w i)
  -- the part of a copy where the function is zero
  let H (w : Space 𝒰 false B) (i : I) (k : Fence5) : Set Z :=
    (⋃ (u : Z) (hu : u ≠ right) (_ : x = row 𝒰 false B w i u), N u hu (R w i) (hR w i)) ∪
    ((if k = .pt 0 then N left left_ne_right (R w i) (hR w i) else ∅) ∪
      if x = apex 𝒰 false B i then R w i else ∅)
  have hHo (w i k) : IsOpen (H w i k) := by
    refine .union (isOpen_iUnion fun u ↦ isOpen_iUnion fun hu ↦ isOpen_iUnion fun _ ↦
      hNo _ _ _ _) (.union ?_ ?_)
    · split
      exacts [hNo _ _ _ _, isOpen_empty]
    · split
      exacts [hR _ _, isOpen_empty]
  have hHR (w i k) : H w i k ⊆ R w i := by
    refine union_subset (iUnion_subset fun u ↦ iUnion_subset fun hu ↦ iUnion_subset fun _ ↦
      hNG _ _ _ _) (union_subset ?_ ?_)
    · split
      exacts [hNG _ _ _ _, empty_subset _]
    · split
      exacts [Subset.rfl, empty_subset _]
  have hspecial (w : Space 𝒰 false B) (i : I) (h : ∀ u, u ≠ right → x ≠ row 𝒰 false B w i u) :
      (⋃ (u : Z) (hu : u ≠ right) (_ : x = row 𝒰 false B w i u), N u hu (R w i) (hR w i)) = ∅ :=
    eq_empty_of_forall_notMem fun z hz ↦ by
      simp only [mem_iUnion] at hz
      obtain ⟨u, hu, e, -⟩ := hz
      exact h u hu e
  have hcl (w i k) (hi : x ≠ apex 𝒰 false B i) : right ∉ closure (H w i k) := by
    simp only [H, ite_eq_right hi, union_empty, closure_union]
    rintro (h | h)
    · by_cases he : ∃ u, u ≠ right ∧ x = row 𝒰 false B w i u
      · obtain ⟨u, hu, e⟩ := he
        refine hNr u hu (R w i) (hR w i) (closure_mono ?_ h)
        refine iUnion_subset fun v ↦ iUnion_subset fun hv ↦ iUnion_subset fun e' ↦ ?_
        obtain rfl : u = v := row_injective w i (e.symm.trans e')
        exact Subset.rfl
      · rw [hspecial w i fun u hu e ↦ he ⟨u, hu, e⟩, closure_empty] at h
        exact h
    · split at h
      · exact hNr _ _ _ _ h
      · rw [closure_empty] at h
        exact h
  let g (w : Space 𝒰 false B) (i : I) (k : Fence5) : Z → Fence5 := Fence5.ind (H w i k)
  have hgr (w i k) : g w i k right = α i := by
    by_cases hi : x = apex 𝒰 false B i
    · have hr : right ∈ H w i k := Or.inr (Or.inr (by
        rw [ite_eq_left hi]
        change row 𝒰 false B w i right ∈ W
        rwa [row_right, ← hi]))
      simp only [g, α, ite_eq_left hi]
      exact Fence5.ind_eq_zero.mpr hr
    · simp only [g, α, ite_eq_right hi]
      exact Fence5.ind_eq_two (hcl w i k hi)
  let φ : B → Fence5 := if ∃ b, x = base 𝒰 false B b then Fence5.ind (base 𝒰 false B ⁻¹' W)
    else fun _ ↦ .pt 2
  have hφ : Continuous φ := by
    by_cases h : ∃ b, x = base 𝒰 false B b
    · simp only [φ, ite_eq_left h]
      exact Fence5.continuous_ind (hW.preimage continuous_base)
    · simp only [φ, ite_eq_right h]
      exact continuous_const
  let f := lift (𝒰 := 𝒰) (bare := false) φ α g
  have hfr (w i z) : f (row 𝒰 false B w i z) = g w i (f w) z := lift_row _ _ _ hgr w i z
  -- off one index the special parts are empty
  have hfew (w : Space 𝒰 false B) : ∃ j, ∀ i, i ≠ j → x ≠ apex 𝒰 false B i ∧
      ∀ u, u ≠ right → x ≠ row 𝒰 false B w i u := by
    rcases cases_vertex x with ⟨j, rfl⟩ | ⟨b, rfl⟩ | ⟨v, j, u, hu, rfl⟩
    · refine ⟨j, fun i hi ↦ ⟨fun h ↦ hi (apex_injective _ _ _ h).symm, fun u hu h ↦ ?_⟩⟩
      rw [row_ne _ _ _ _ _ hu] at h
      exact apex_ne_child _ _ _ _ _ _ _ h
    · obtain ⟨j⟩ : Nonempty I := 𝒰.neBot.nonempty
      exact ⟨j, fun i _ ↦ ⟨(apex_ne_base _ _ _ _ _).symm, fun u _ ↦ (row_ne_base _ _ _ _).symm⟩⟩
    · refine ⟨j, fun i hi ↦ ⟨fun h ↦ ?_, fun u' _ h ↦ hi (row_match hu h).2.1.symm⟩⟩
      rw [row_ne _ _ _ _ _ hu] at h
      exact apex_ne_child _ _ _ _ _ _ _ h.symm
  have htwo (w : Space 𝒰 false B) {k : Fence5} (hk : k ≠ .pt 0) :
      {i | g w i k left = .pt 2} ∈ 𝒰 := by
    obtain ⟨j, hj⟩ := hfew w
    refine mem_of_superset (h𝒰 j) fun i hi ↦ Fence5.ind_eq_two ?_
    have : H w i k = ∅ := by
      simp only [H, ite_eq_right hk, ite_eq_right (hj i hi).1, hspecial w i (hj i hi).2,
        union_empty]
    rw [this, closure_empty]
    exact notMem_empty _
  have hfW {y : Space 𝒰 false B} (hy : f y = .pt 0) : y ∈ W := by
    rcases cases_vertex y with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · by_cases hi : x = apex 𝒰 false B i
      · exact hi ▸ hx
      · change α i = _ at hy
        simp only [α, ite_eq_right hi] at hy
        exact absurd hy (by decide)
    · change φ b = _ at hy
      by_cases h : ∃ b, x = base 𝒰 false B b
      · simp only [φ, ite_eq_left h] at hy
        exact (Fence5.ind_eq_zero (U := base 𝒰 false B ⁻¹' W)).mp hy
      · simp only [φ, ite_eq_right h] at hy
        exact absurd hy (by decide)
    · rw [hfr] at hy
      exact hHR _ _ _ (Fence5.ind_eq_zero.mp hy)
  have hrange (y : Space 𝒰 false B) : f y = .pt 0 ∨ f y = .pt 1 ∨ f y = .pt 2 := by
    rcases cases_vertex y with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · change α i = _ ∨ α i = _ ∨ α i = _
      by_cases hi : x = apex 𝒰 false B i <;> simp [α, hi]
    · change φ b = _ ∨ φ b = _ ∨ φ b = _
      by_cases h : ∃ b, x = base 𝒰 false B b
      · simp only [φ, ite_eq_left h]
        exact Fence5.ind_mem _ _
      · right; right
        simp only [φ, ite_eq_right h]
    · rw [hfr]
      exact Fence5.ind_mem _ _
  have hO₀ : IsOpen {Fence5.pt 0} := by
    intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  have hO₂ : IsOpen {Fence5.pt 2} := by
    intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  have hf : Continuous f := by
    refine continuous_lift_of_value hφ (fun w i k ↦ Fence5.continuous_ind (hHo w i k)) hgr
      fun w O hO hk ↦ ?_
    change f w ∈ O at hk
    change {i | g w i (f w) left ∈ O} ∈ 𝒰
    by_cases h₀ : f w = .pt 0
    · refine mem_of_superset ((isOpen_iff.mp hW).2.2 w (hfW h₀) fun h ↦ by cases h.1)
        fun i hi ↦ ?_
      have hleft : left ∈ H w i (f w) := Or.inr (Or.inl (by
        rw [ite_eq_left h₀]
        exact hN _ _ _ _ hi))
      change g w i (f w) left ∈ O
      rw [show g w i (f w) left = f w from (Fence5.ind_eq_zero.mpr hleft).trans h₀.symm]
      exact hk
    · refine mem_of_superset (htwo w h₀) fun i hi ↦ ?_
      change g w i (f w) left ∈ O
      rw [show g w i (f w) left = .pt 2 from hi]
      rcases hrange w with h | h | h
      · exact (h₀ h).elim
      · exact hO _ hk _ (h ▸ (by decide))
      · exact h ▸ hk
  refine ⟨f ⁻¹' {.pt 0}, hO₀.preimage hf, ?_, fun w hw ↦ hfW ?_⟩
  · change f x = .pt 0
    rcases cases_vertex x with ⟨i, rfl⟩ | ⟨b, rfl⟩ | ⟨w, i, z, hz, rfl⟩
    · exact ite_eq_left rfl
    · change φ b = _
      simp only [φ, ite_eq_left (⟨b, rfl⟩ : ∃ c, base 𝒰 false B b = base 𝒰 false B c)]
      exact Fence5.ind_eq_zero.mpr hx
    · rw [hfr]
      refine Fence5.ind_eq_zero.mpr (Or.inl ?_)
      simp only [mem_iUnion]
      exact ⟨z, hz, rfl, hN _ _ _ _ hx⟩
  · by_contra hne
    let O := interior (closure (f ⁻¹' {.pt 0}))
    have hempty : ∀ y ∈ O, f y ≠ .pt 2 := fun y hy h ↦ by
      obtain ⟨z, h₂, h₀⟩ := mem_closure_iff.mp (interior_subset hy) _ (hO₂.preimage hf) h
      exact absurd ((show f z = _ from h₀).symm.trans h₂) (by decide)
    have hlarge := (isOpen_iff.mp (isOpen_interior : IsOpen O)).2.2 w hw fun h ↦ by cases h.1
    obtain ⟨i, hi, hi'⟩ := 𝒰.nonempty_of_mem (𝒰.inter_mem hlarge (htwo w hne))
    exact hempty _ hi ((hfr w i left).trans hi')

/-- The tree with bare points is not semiregular. -/
theorem not_semiregularSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) : ¬SemiregularSpace (Space 𝒰 true B) := by
  intro h
  obtain ⟨i₀⟩ : Nonempty I := 𝒰.neBot.nonempty
  let w := apex 𝒰 true B i₀
  let r := row 𝒰 true B w i₀
  have hr : IsClosedEmbedding r := isClosedEmbedding_row h𝒰 w i₀
  let F := r '' range (lim 2 0)
  have hF : IsClosed F := hr.isClosedMap _ (ArensBridge.Space.isClosed_range_lim 0)
  have hx : r (mid 0) ∈ Fᶜ := by
    rintro ⟨_, ⟨k, rfl⟩, e⟩
    cases hr.injective e
  obtain ⟨R, hR, hxR, hRF⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hx hF.isOpen_compl
  have hRo : IsOpen R := (show interior (closure R) = R from hR) ▸ isOpen_interior
  obtain ⟨k, hk⟩ := Eventually.exists
    (ArensBridge.Space.isOpen_iff.mp (hRo.preimage hr.continuous) _ hxR)
  let y := r (lim 2 0 k)
  have hyR : y ∈ R := by
    rw [← show interior (closure R) = R from hR, mem_interior]
    refine ⟨insert y R, insert_subset ?_ subset_closure, ?_, mem_insert _ _⟩
    · rw [mem_closure_iff]
      intro O hO hy
      obtain ⟨j, hj, hj'⟩ := (hk.and
        (ArensBridge.Space.isOpen_iff.mp (hO.preimage hr.continuous) _ hy)).exists
      exact ⟨r (iso 4 0 k j), hj' 4 (by decide), hj.2.2⟩
    · obtain ⟨h₁, h₂, h₃⟩ := isOpen_iff.mp hRo
      refine isOpen_iff.mpr ⟨?_, fun v i ↦ ?_, fun v hv hb ↦ ?_⟩
      · convert h₁ using 1
        ext b
        exact or_iff_right (row_ne_base _ _ _ _).symm
      · intro z hz
        rcases hz with hz | hz
        · obtain ⟨rfl, rfl, rfl⟩ := row_match (fun h ↦ by cases h) hz.symm
          refine Eventually.mono hk fun j hj t ht ↦ ?_
          obtain rfl : t = 4 := by
            have : ∀ t, ArensBridge.Space.Meets 2 t → t = 4 := by decide
            exact this t ht
          exact Or.inr hj.2.2
        · exact (h₂ v i z hz).mono fun _ h ↦ Or.inr h
      · rcases hv with rfl | hv
        · exact (hb ⟨rfl, _, _, _, _, rfl⟩).elim
        · exact mem_of_superset (h₃ v hv hb) fun _ h ↦ Or.inr h
  exact hRF hyR ⟨_, ⟨k, rfl⟩, rfl⟩

theorem not_regularSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) : ¬RegularSpace (Space 𝒰 bare B) := fun _ ↦ by
  obtain ⟨i⟩ : Nonempty I := 𝒰.neBot.nonempty
  exact ArensBridge.Space.not_regularSpace
    (isClosedEmbedding_row h𝒰 (apex 𝒰 bare B i) i).isEmbedding.isInducing.regularSpace

theorem not_countablyParacompactSpace (h𝒰 : ∀ i, {i}ᶜ ∈ 𝒰) :
    ¬CountablyParacompactSpace (Space 𝒰 bare B) := fun _ ↦ by
  obtain ⟨i⟩ : Nonempty I := 𝒰.neBot.nonempty
  exact ArensBridge.Space.not_countablyParacompactSpace
    (isClosedEmbedding_row h𝒰 (apex 𝒰 bare B i) i).countablyParacompactSpace

end Space

end TopologyByExample.ArensTree
