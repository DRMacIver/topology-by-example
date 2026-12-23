/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctionsProperties
public import TopologyByExample.Spaces.RoyLattice
public import Mathlib.Order.Filter.Ultrafilter.Defs
import TopologyByExample.Operators.Product
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Topology.Separation.Connected

/-!
# Bouquets of copies of a pointed space along a base

Let `b` be a point of `X`. To every point `β` of a space `B` attach a copy of `X` at `b` for every
`j : J`. A set is open if its traces on `B` and on all copies are open and if, whenever it contains
`β`, it contains the whole copy with index `j` over `β` for almost all `j` with respect to a filter
on `J`.

## Main definitions

* `TopologyByExample.CopyBouquet`: the space.
* `TopologyByExample.CopyBouquet.cop`: the inclusion of a copy of `X`.

## Main statements

* `TopologyByExample.CopyBouquet.t25Space`, `TopologyByExample.CopyBouquet.semiregularSpace`,
  `TopologyByExample.CopyBouquet.preconnectedSpace`,
  `TopologyByExample.CopyBouquet.locallyConnectedSpace`:
  properties inherited from `B` and `X`.
* `TopologyByExample.CopyBouquet.not_sequentialSpace`: the copies attached along a free ultrafilter.
* `TopologyByExample.CopyBouquet.frechetUrysohnSpace`,
  `TopologyByExample.CopyBouquet.not_firstCountableTopology`: the quotient topology over one point.
* `TopologyByExample.CopyBouquet.sequentialSpace`,
  `TopologyByExample.CopyBouquet.not_frechetUrysohnSpace`:
  the quotient topology over a space that is not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The space `B` with copies of `X`, indexed by `J`, attached at `b` to each of its points. The
filter `F` on `J` is part of the topology. -/
@[ext]
structure CopyBouquet (B J : Type*) {X : Type*} (b : X) (F : Filter J) where
  /-- The point of the base below a point. -/
  fst : B
  /-- The position in the copies, or `none` for a point of the base. -/
  snd : Option (J × {x : X // x ≠ b})

namespace CopyBouquet

variable {B J X : Type*} {b : X} {F : Filter J}

/-- The points of the base. -/
def base (β : B) : CopyBouquet B J b F := ⟨β, none⟩

open Classical in
/-- The inclusion of the copy of `X` with index `j` over `β`. -/
noncomputable def cop (β : B) (j : J) (x : X) : CopyBouquet B J b F :=
  if h : x = b then ⟨β, none⟩ else ⟨β, some (j, ⟨x, h⟩)⟩

@[simp] theorem cop_self (β : B) (j : J) : (cop β j b : CopyBouquet B J b F) = base β := by
  simp [cop, base]

theorem cop_of_ne (β : B) (j : J) {x : X} (h : x ≠ b) :
    (cop β j x : CopyBouquet B J b F) = ⟨β, some (j, ⟨x, h⟩)⟩ := by
  simp [cop, h]

theorem cases_cop (z : CopyBouquet B J b F) :
    (∃ β, z = base β) ∨ ∃ β j x, x ≠ b ∧ z = cop β j x := by
  obtain ⟨β, _ | ⟨j, x, hx⟩⟩ := z
  · exact .inl ⟨β, rfl⟩
  · exact .inr ⟨β, j, x, hx, (cop_of_ne β j hx).symm⟩

theorem cop_eq_base {β γ : B} {j : J} {x : X} :
    (cop β j x : CopyBouquet B J b F) = base γ ↔ β = γ ∧ x = b := by
  by_cases h : x = b
  · simp [h, base]
  · simp [cop_of_ne, h, base]

theorem cop_eq_cop {β γ : B} {i j : J} {x y : X} (hx : x ≠ b) :
    (cop β i x : CopyBouquet B J b F) = cop γ j y ↔ β = γ ∧ i = j ∧ x = y := by
  by_cases h : y = b
  · subst h
    simp [cop_of_ne, hx, base]
  · simp [cop_of_ne, hx, h]

theorem nontrivial [Nonempty B] [Nonempty J] [Nontrivial X] : Nontrivial (CopyBouquet B J b F) := by
  obtain ⟨β⟩ := ‹Nonempty B›
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨x, hx⟩ := exists_ne b
  exact ⟨cop β j x, base β, fun h ↦ hx (cop_eq_base.mp h).2⟩

/-- The set with trace `O` on the base and trace `V β j` on the copies over the points `β` of
`O`. -/
def box (O : Set B) (V : B → J → Set X) : Set (CopyBouquet B J b F) :=
  {z | z.fst ∈ O ∧ ∀ p ∈ z.snd, p.2.val ∈ V z.fst p.1}

@[simp] theorem base_mem_box {O : Set B} {V : B → J → Set X} {β : B} :
    (base β : CopyBouquet B J b F) ∈ box O V ↔ β ∈ O := by
  simp [box, base]

theorem cop_mem_box {O : Set B} {V : B → J → Set X} (hb : ∀ β j, b ∈ V β j) {β : B} {j : J}
    {x : X} : (cop β j x : CopyBouquet B J b F) ∈ box O V ↔ β ∈ O ∧ x ∈ V β j := by
  by_cases h : x = b
  · simp [h, hb]
  · simp [cop_of_ne, h, box]

theorem cop_mem_image {W : Set X} (hb : b ∉ W) {β γ : B} {i j : J} {x : X} :
    (cop γ i x : CopyBouquet B J b F) ∈ cop β j '' W ↔ γ = β ∧ i = j ∧ x ∈ W := by
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨rfl, rfl, rfl⟩ := (cop_eq_cop (by rintro rfl; exact hb hy)).mp h
    exact ⟨rfl, rfl, hy⟩
  · rintro ⟨rfl, rfl, h⟩
    exact ⟨x, h, rfl⟩

theorem base_notMem_image {W : Set X} (hb : b ∉ W) {β γ : B} {j : J} :
    (base γ : CopyBouquet B J b F) ∉ cop β j '' W := by
  rintro ⟨y, hy, h⟩
  exact hb ((cop_eq_base.mp h).2 ▸ hy)

open Classical in
/-- The retraction to one copy. -/
noncomputable def retr (β : B) (j : J) (z : CopyBouquet B J b F) : X :=
  if z.fst = β then z.snd.elim b fun p ↦ if p.1 = j then p.2 else b else b

open Classical in
theorem retr_cop (β γ : B) (i j : J) (x : X) :
    retr β j (cop γ i x : CopyBouquet B J b F) = if γ = β ∧ i = j then x else b := by
  by_cases h : x = b
  · simp [h, retr, base]
  · by_cases h1 : γ = β <;> by_cases h2 : i = j <;> simp [cop_of_ne, h, retr, h1, h2]

theorem retr_base (β γ : B) (j : J) : retr β j (base γ : CopyBouquet B J b F) = b := by
  rw [← cop_self γ j, retr_cop, ite_self]

variable [TopologicalSpace B] [TopologicalSpace X]

instance : TopologicalSpace (CopyBouquet B J b F) where
  IsOpen U := IsOpen {β | base β ∈ U} ∧ (∀ β j, IsOpen {x | cop β j x ∈ U}) ∧
    ∀ β, base β ∈ U → ∀ᶠ j in F, ∀ x, cop β j x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun β j ↦ (hU.2.1 β j).inter (hV.2.1 β j),
    fun β h ↦ ((hU.2.2 β h.1).and (hV.2.2 β h.2)).mono fun _ hj x ↦ ⟨hj.1 x, hj.2 x⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun β j ↦ ?_, ?_⟩
    · have : {β | base β ∈ ⋃₀ S} = ⋃ U ∈ S, {β | base β ∈ U} := by ext; simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · have : {x | cop β j x ∈ ⋃₀ S} = ⋃ U ∈ S, {x | cop β j x ∈ U} := by ext; simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1 β j
    · rintro β ⟨U, hU, h⟩
      exact ((hS U hU).2.2 β h).mono fun j hj x ↦ ⟨U, hU, hj x⟩

theorem isOpen_def {U : Set (CopyBouquet B J b F)} : IsOpen U ↔ IsOpen {β | base β ∈ U} ∧
    (∀ β j, IsOpen {x | cop β j x ∈ U}) ∧ ∀ β, base β ∈ U → ∀ᶠ j in F, ∀ x, cop β j x ∈ U :=
  Iff.rfl

theorem continuous_base : Continuous (base : B → CopyBouquet B J b F) :=
  continuous_def.mpr fun _ h ↦ h.1

theorem continuous_cop (β : B) (j : J) : Continuous (cop β j : X → CopyBouquet B J b F) :=
  continuous_def.mpr fun _ h ↦ h.2.1 β j

theorem isOpen_box {O : Set B} {V : B → J → Set X} (hO : IsOpen O) (hV : ∀ β j, IsOpen (V β j))
    (hb : ∀ β j, b ∈ V β j) (hF : ∀ β, ∀ᶠ j in F, V β j = univ) :
    IsOpen (box O V : Set (CopyBouquet B J b F)) := by
  refine isOpen_def.mpr ⟨by simpa using hO, fun β j ↦ ?_, fun β h ↦ ?_⟩
  · simp only [cop_mem_box hb, ofPred_and]
    exact isOpen_const.inter (hV β j)
  · exact (hF β).mono fun j hj x ↦ (cop_mem_box hb).mpr ⟨by simpa using h, hj ▸ mem_univ x⟩

theorem isOpen_image {W : Set X} (hW : IsOpen W) (hb : b ∉ W) (β : B) (j : J) :
    IsOpen (cop β j '' W : Set (CopyBouquet B J b F)) := by
  refine isOpen_def.mpr ⟨?_, fun γ i ↦ ?_, fun γ h ↦ (base_notMem_image hb h).elim⟩
  · simp [base_notMem_image hb]
  · simp only [cop_mem_image hb, ofPred_and]
    exact isOpen_const.inter (isOpen_const.inter hW)

/-- The projection to the base is continuous. -/
theorem continuous_fst : Continuous (fst : CopyBouquet B J b F → B) := by
  refine continuous_def.mpr fun O hO ↦ ?_
  have : (fst ⁻¹' O : Set (CopyBouquet B J b F)) = box O fun _ _ ↦ univ := by
    ext; simp [box]
  rw [this]
  exact isOpen_box hO (fun _ _ ↦ isOpen_univ) (by simp) (by simp)

theorem continuous_retr (hF : F ≤ cofinite) (β : B) (j : J) :
    Continuous (retr β j : CopyBouquet B J b F → X) := by
  classical
  refine continuous_def.mpr fun W hW ↦ isOpen_def.mpr ⟨?_, fun γ i ↦ ?_, fun γ h ↦ ?_⟩
  · simp [retr_base]
  · by_cases h : γ = β ∧ i = j <;> simp [retr_cop, h, hW]
  · rw [mem_preimage, retr_base] at h
    filter_upwards [hF (finite_singleton j).compl_mem_cofinite] with i hi x
    have : ¬(γ = β ∧ i = j) := fun e ↦ hi e.2
    simpa [retr_cop, this] using h

theorem t25Space (hF : F ≤ cofinite) [T25Space B] [T25Space X] :
    T25Space (CopyBouquet B J b F) := by
  refine T25Space.of_injective_continuous
    (f := fun z ↦ (z.fst, fun p : B × J ↦ retr p.1 p.2 z)) ?_
    (continuous_fst.prodMk (continuous_pi fun p ↦ continuous_retr hF p.1 p.2))
  intro z w h
  have h1 : z.fst = w.fst := congrArg Prod.fst h
  have h2 (β : B) (j : J) : retr β j z = retr β j w := congrFun (congrArg Prod.snd h) (β, j)
  obtain ⟨β, rfl⟩ | ⟨β, j, x, hx, rfl⟩ := cases_cop z
  · obtain ⟨γ, rfl⟩ | ⟨γ, i, y, hy, rfl⟩ := cases_cop w
    · exact congrArg _ h1
    · have := h2 γ i
      simp only [retr_base, retr_cop, and_self, ite_true] at this
      exact (hy this.symm).elim
  · obtain ⟨γ, rfl⟩ | ⟨γ, i, y, hy, rfl⟩ := cases_cop w
    · have := h2 β j
      simp only [retr_base, retr_cop, and_self, ite_true] at this
      exact (hx this).elim
    · have := h2 β j
      simp only [retr_cop, and_self, ite_true] at this
      split_ifs at this with h3
      · rw [h3.1, h3.2, this]
      · exact (hx this).elim

section connected

theorem isPreconnected_box {O : Set B} {V : B → J → Set X} (hO : IsPreconnected O)
    (hV : ∀ β j, IsPreconnected (V β j)) (hb : ∀ β j, b ∈ V β j) :
    IsPreconnected (box O V : Set (CopyBouquet B J b F)) := by
  rcases O.eq_empty_or_nonempty with rfl | ⟨β₀, h₀⟩
  · convert isPreconnected_empty
    simp [box]
  have hB : IsPreconnected (base '' O : Set (CopyBouquet B J b F)) :=
    hO.image _ continuous_base.continuousOn
  refine isPreconnected_of_forall (base β₀) fun z hz ↦ ?_
  obtain ⟨β, rfl⟩ | ⟨β, j, x, hx, rfl⟩ := cases_cop z
  · refine ⟨base '' O, ?_, mem_image_of_mem _ h₀, mem_image_of_mem _ (base_mem_box.mp hz), hB⟩
    rintro _ ⟨γ, hγ, rfl⟩
    exact base_mem_box.mpr hγ
  · have h := (cop_mem_box hb).mp hz
    refine ⟨base '' O ∪ cop β j '' V β j, ?_, .inl (mem_image_of_mem _ h₀),
      .inr (mem_image_of_mem _ h.2), hB.union (base β) (mem_image_of_mem _ h.1)
        ⟨b, hb β j, cop_self β j⟩ ((hV β j).image _ (continuous_cop β j).continuousOn)⟩
    rintro _ (⟨γ, hγ, rfl⟩ | ⟨y, hy, rfl⟩)
    · exact base_mem_box.mpr hγ
    · exact (cop_mem_box hb).mpr ⟨h.1, hy⟩

theorem preconnectedSpace [PreconnectedSpace B] [PreconnectedSpace X] :
    PreconnectedSpace (CopyBouquet B J b F) := by
  refine ⟨?_⟩
  convert isPreconnected_box (F := F) (J := J) (b := b) (O := (univ : Set B))
    (V := fun _ _ ↦ univ) isPreconnected_univ (fun _ _ ↦ isPreconnected_univ) (by simp)
  simp [box]

end connected

/-- Boxes with prescribed traces are neighbourhoods of the points of the base. -/
theorem exists_box {P : Set B → Prop} {Q : Set X → Prop} (hQ : Q univ)
    (hP : ∀ (β : B) (O : Set B), IsOpen O → β ∈ O → ∃ O' ⊆ O, IsOpen O' ∧ β ∈ O' ∧ P O')
    (hX : ∀ (x : X) (O : Set X), IsOpen O → x ∈ O → ∃ O' ⊆ O, IsOpen O' ∧ x ∈ O' ∧ Q O')
    {β : B} {U : Set (CopyBouquet B J b F)} (hU : IsOpen U) (hβ : base β ∈ U) :
    ∃ (O : Set B) (V : B → J → Set X), IsOpen O ∧ β ∈ O ∧ P O ∧ (∀ β j, IsOpen (V β j)) ∧
      (∀ β j, b ∈ V β j) ∧ (∀ β j, Q (V β j)) ∧ (∀ β, ∀ᶠ j in F, V β j = univ) ∧
      box O V ⊆ U := by
  classical
  obtain ⟨O, hOU, hO, hβO, hPO⟩ := hP β _ hU.1 hβ
  have key (γ : B) (j : J) : ∃ V : Set X, IsOpen V ∧ b ∈ V ∧ Q V ∧
      (base γ ∈ U → ∀ x ∈ V, cop γ j x ∈ U) ∧
      ((base γ ∈ U → ∀ x, cop γ j x ∈ U) → V = univ) := by
    by_cases h : base γ ∈ U → ∀ x, cop γ j x ∈ U
    · exact ⟨univ, isOpen_univ, mem_univ b, hQ, fun h' x _ ↦ h h' x, fun _ ↦ rfl⟩
    · have h' : base γ ∈ U := by_contra fun h' ↦ h fun e ↦ (h' e).elim
      obtain ⟨V, hVU, hV, hbV, hQV⟩ := hX b _ (hU.2.1 γ j) (by simpa using h')
      exact ⟨V, hV, hbV, hQV, fun _ x hx ↦ hVU hx, fun e ↦ (h e).elim⟩
  choose V hV hbV hQV hVU hfull using key
  refine ⟨O, V, hO, hβO, hPO, hV, hbV, hQV, fun γ ↦ ?_, fun z hz ↦ ?_⟩
  · by_cases h : base γ ∈ U
    · exact (hU.2.2 γ h).mono fun j hj ↦ hfull γ j fun _ ↦ hj
    · exact Eventually.of_forall fun j ↦ hfull γ j fun e ↦ (h e).elim
  · obtain ⟨γ, rfl⟩ | ⟨γ, j, x, hx, rfl⟩ := cases_cop z
    · exact hOU (base_mem_box.mp hz)
    · have := (cop_mem_box hbV).mp hz
      exact hVU γ j (hOU this.1) x this.2

/-- Every point of a copy has small neighbourhoods inside the copy. -/
theorem exists_image {Q : Set X → Prop} [T1Space X]
    (hX : ∀ (x : X) (O : Set X), IsOpen O → x ∈ O → ∃ O' ⊆ O, IsOpen O' ∧ x ∈ O' ∧ Q O')
    {β : B} {j : J} {x : X} (hx : x ≠ b) {U : Set (CopyBouquet B J b F)} (hU : IsOpen U)
    (h : cop β j x ∈ U) : ∃ W, IsOpen W ∧ b ∉ W ∧ x ∈ W ∧ Q W ∧ cop β j '' W ⊆ U := by
  obtain ⟨W, hWU, hW, hxW, hQ⟩ := hX x ({y | cop β j y ∈ U} ∩ {b}ᶜ)
    ((hU.2.1 β j).inter isOpen_compl_singleton) ⟨h, hx⟩
  exact ⟨W, hW, fun e ↦ (hWU e).2 rfl, hxW, hQ, image_subset_iff.mpr fun y hy ↦ (hWU hy).1⟩

private theorem small_connected {Y : Type*} [TopologicalSpace Y] [LocallyConnectedSpace Y]
    (y : Y) (O : Set Y)
    (hO : IsOpen O) (hy : y ∈ O) : ∃ O' ⊆ O, IsOpen O' ∧ y ∈ O' ∧ IsPreconnected O' := by
  obtain ⟨V, hV, h1, h2, h3⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    ‹_› y O (hO.mem_nhds hy)
  exact ⟨V, hV, h1, h2, h3.isPreconnected⟩

theorem locallyConnectedSpace [T1Space X] [LocallyConnectedSpace B] [LocallyConnectedSpace X]
    [PreconnectedSpace X] : LocallyConnectedSpace (CopyBouquet B J b F) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z U hU ↦ ?_
  obtain ⟨U', hU', ho, hz⟩ := mem_nhds_iff.mp hU
  obtain ⟨β, rfl⟩ | ⟨β, j, x, hx, rfl⟩ := cases_cop z
  · obtain ⟨O, V, hO, hβ, hPO, hV, hb, hQ, hF, h⟩ :=
      exists_box (Q := IsPreconnected) isPreconnected_univ small_connected
        small_connected ho hz
    exact ⟨box O V, h.trans hU', isOpen_box hO hV hb hF, base_mem_box.mpr hβ,
      ⟨_, base_mem_box.mpr hβ⟩, isPreconnected_box hPO hQ hb⟩
  · obtain ⟨W, hW, hb, hxW, hQ, h⟩ := exists_image small_connected hx ho hz
    exact ⟨cop β j '' W, h.trans hU', isOpen_image hW hb β j, mem_image_of_mem _ hxW,
      ⟨_, mem_image_of_mem _ hxW⟩, hQ.image _ (continuous_cop β j).continuousOn⟩

section semiregular

theorem mem_closure_of_cop {A : Set (CopyBouquet B J b F)} {β : B} {j : J} {x : X} (hx : x ≠ b)
    [T1Space X] (h : cop β j x ∈ closure A) : x ∈ closure {y | cop β j y ∈ A} := by
  refine mem_closure_iff.mpr fun O hO hxO ↦ ?_
  have hb : b ∉ O ∩ {b}ᶜ := fun e ↦ e.2 rfl
  obtain ⟨_, ⟨y, hy, rfl⟩, hA⟩ := mem_closure_iff.mp h _
    (isOpen_image (hO.inter isOpen_compl_singleton) hb β j) (mem_image_of_mem _ ⟨hxO, hx⟩)
  exact ⟨y, hy.1, hA⟩

private theorem small_regular {Y : Type*} [TopologicalSpace Y] [SemiregularSpace Y]
    (y : Y) (O : Set Y)
    (hO : IsOpen O) (hy : y ∈ O) :
    ∃ O' ⊆ O, IsOpen O' ∧ y ∈ O' ∧ interior (closure O') = O' := by
  obtain ⟨V, hV, h1, h2⟩ :=
    SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hy hO
  exact ⟨V, h2, SemiregularSpace.isTopologicalBasis.isOpen hV, h1, hV⟩

theorem semiregularSpace (hF : F ≤ cofinite) [T2Space X] [SemiregularSpace B] [SemiregularSpace X] :
    SemiregularSpace (CopyBouquet B J b F) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro z U hz ho
  obtain ⟨β, rfl⟩ | ⟨β, j, x, hx, rfl⟩ := cases_cop z
  · obtain ⟨O, V, hO, hβ, hPO, hV, hb, hQ, hF, h⟩ :=
      exists_box (Q := fun O ↦ interior (closure O) = O) (by simp)
        small_regular small_regular ho hz
    refine ⟨box O V, ?_, base_mem_box.mpr hβ, h⟩
    have hop := isOpen_box (F := F) hO hV hb hF
    refine (Subset.antisymm ?_ (hop.subset_interior_closure))
    set I := interior (closure (box O V : Set (CopyBouquet B J b F))) with hI
    have hIo : IsOpen I := isOpen_interior
    have hIc : I ⊆ closure (box O V) := interior_subset
    have hbase (γ : B) (hγ : base γ ∈ I) : γ ∈ O := by
      rw [← hPO]
      refine mem_interior.mpr ⟨_, fun δ hδ ↦ ?_, hIo.1, hγ⟩
      exact closure_mono
        (image_subset_iff.mpr fun (w : CopyBouquet B J b F) (hw : w ∈ box O V) ↦ hw.1)
        (image_closure_subset_closure_image continuous_fst (mem_image_of_mem _ (hIc hδ)))
    intro w hw
    obtain ⟨γ, rfl⟩ | ⟨γ, i, y, hy, rfl⟩ := cases_cop w
    · exact base_mem_box.mpr (hbase γ hw)
    · have h1 (u : X) (hu : u ≠ b) (hu' : cop γ i u ∈ I) : γ ∈ O ∧ u ∈ closure (V γ i) := by
        have := mem_closure_of_cop hu (hIc hu')
        simp only [cop_mem_box hb] at this
        by_cases e : γ ∈ O
        · exact ⟨e, by simpa [e] using this⟩
        · simp [e] at this
      have hγ := (h1 y hy hw).1
      refine (cop_mem_box hb).mpr ⟨hγ, ?_⟩
      rw [← hQ γ i]
      refine mem_interior.mpr ⟨_, fun u hu ↦ ?_, hIo.2.1 γ i, hw⟩
      by_cases e : u = b
      · exact e ▸ subset_closure (hb γ i)
      · exact (h1 u e hu).2
  · obtain ⟨O₁, O₂, h1, h2, hx1, hb2, hd⟩ := t2_separation hx
    have hb1 : b ∉ O₁ := fun e ↦ disjoint_left.mp hd e hb2
    obtain ⟨W, hW, hb, hxW, hQ, h⟩ := exists_image small_regular hx
      (ho.inter (isOpen_image h1 hb1 β j)) ⟨hz, mem_image_of_mem _ hx1⟩
    have hWO : W ⊆ O₁ := fun y hy ↦ ((cop_mem_image hb1).mp (h (mem_image_of_mem _ hy)).2).2.2
    have hbW : b ∉ closure W := fun e ↦ by
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp e O₂ h2 hb2
      exact disjoint_left.mp hd (hWO hy') hy
    refine ⟨cop β j '' W, ?_, mem_image_of_mem _ hxW, h.trans inter_subset_left⟩
    refine Subset.antisymm ?_ (isOpen_image hW hb β j).subset_interior_closure
    set I := interior (closure (cop β j '' W : Set (CopyBouquet B J b F))) with hI
    have hIo : IsOpen I := isOpen_interior
    have hIc : I ⊆ closure (cop β j '' W) := interior_subset
    have hr (w : CopyBouquet B J b F) (hw : w ∈ I) : retr β j w ∈ closure W := by
      refine closure_mono ?_ (image_closure_subset_closure_image (continuous_retr hF β j)
        (mem_image_of_mem _ (hIc hw)))
      rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      simpa [retr_cop] using hy
    intro w hw
    have hw' := hr w hw
    obtain ⟨γ, rfl⟩ | ⟨γ, i, y, hy, rfl⟩ := cases_cop w
    · exact (hbW (by simpa [retr_base] using hw')).elim
    · by_cases e : γ = β ∧ i = j
      · obtain ⟨rfl, rfl⟩ := e
        refine mem_image_of_mem _ ?_
        rw [← hQ]
        exact mem_interior.mpr
          ⟨_, fun v hv ↦ by simpa [retr_cop] using hr _ hv, hIo.2.1 γ i, hw⟩
      · exact (hbW (by simpa [retr_cop, e] using hw')).elim

end semiregular

instance [Countable B] [Countable J] [Countable X] : Countable (CopyBouquet B J b F) := by
  refine Function.Injective.countable (f := fun z ↦ (z.fst, z.snd)) fun z w h ↦ ?_
  exact CopyBouquet.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- An infinite set of indices has an infinite subset that is not large. -/
theorem exists_infinite_subset_notMem {J : Type*} (u : Ultrafilter J) {S : Set J}
    (hS : S.Infinite) : ∃ T ⊆ S, T.Infinite ∧ T ∉ u := by
  obtain ⟨T, T', rfl, hd, h⟩ := hS.exists_union_disjoint_cardinal_eq_of_infinite
  have hfin : T.Finite ↔ T'.Finite := by
    rw [← Cardinal.lt_aleph0_iff_set_finite, ← Cardinal.lt_aleph0_iff_set_finite, h]
  have hT : T.Infinite := fun e ↦ hS (e.union (hfin.mp e))
  by_cases hu : T ∈ u
  · refine ⟨T', subset_union_right, fun e ↦ hT (hfin.mpr e), fun hu' ↦ ?_⟩
    obtain ⟨j, hj, hj'⟩ := u.nonempty_of_mem (inter_mem hu hu')
    exact disjoint_left.mp hd hj hj'
  · exact ⟨T, subset_union_left, hT, hu⟩

theorem isClosed_def {A : Set (CopyBouquet B J b F)} : IsClosed A ↔ IsClosed {β | base β ∈ A} ∧
    (∀ β j, IsClosed {x | cop β j x ∈ A}) ∧ ∀ β, base β ∉ A → ∀ᶠ j in F, ∀ x, cop β j x ∉ A := by
  simp only [← isOpen_compl_iff, isOpen_def]
  rfl

/-- If the copies are attached along a free ultrafilter, then the space is not sequential. -/
theorem not_sequentialSpace {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ cofinite) [Nonempty B]
    [T2Space X] [Nontrivial X] : ¬SequentialSpace (CopyBouquet B ℕ b (u : Filter ℕ)) := by
  classical
  intro hs
  obtain ⟨β⟩ := ‹Nonempty B›
  obtain ⟨x, hx⟩ := exists_ne b
  set A : Set (CopyBouquet B ℕ b (u : Filter ℕ)) := range fun n : ℕ ↦ cop β n x with hA
  have hcop (n : ℕ) : cop β n x ∈ A := mem_range_self n
  have hbase (γ : B) : base γ ∉ A := by
    rintro ⟨n, hn⟩
    exact hx (cop_eq_base.mp hn).2
  -- A set of copies that is not large can be avoided.
  have havoid (S : Set ℕ) (hS : S ∉ u) :
      IsClosed ((fun n : ℕ ↦ cop β n x) '' S : Set (CopyBouquet B ℕ b (u : Filter ℕ))) := by
    refine isClosed_def.mpr ⟨?_, fun γ i ↦ ?_, fun γ _ ↦ ?_⟩
    · have : {γ | base γ ∈ ((fun n : ℕ ↦ cop β n x) '' S :
          Set (CopyBouquet B ℕ b (u : Filter ℕ)))} = ∅ :=
        eq_empty_of_forall_notMem fun γ h ↦ hbase γ (image_subset_range _ _ h)
      rw [this]
      exact isClosed_empty
    · refine (finite_singleton x).subset ?_ |>.isClosed
      rintro y ⟨n, -, hn⟩
      exact ((cop_eq_cop hx).mp hn).2.2.symm
    · filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hS] with i hi y
      rintro ⟨n, hn, e⟩
      exact hi (((cop_eq_cop hx).mp e).2.1 ▸ hn)
  have hcl : ¬IsClosed A := fun h ↦ by
    obtain ⟨n, hn⟩ := (h.isOpen_compl.2.2 β (hbase β)).exists
    exact hn x (hcop n)
  refine hcl (IsSeqClosed.isClosed fun a z ha hz ↦ ?_)
  choose n hn using ha
  by_contra hzA
  -- The sequence does not stay in a set of copies that can be avoided.
  have key (S : Set ℕ) (hS : S ∉ u) (hf : ∃ᶠ m in atTop, n m ∈ S) : False := by
    obtain ⟨k, -, hk⟩ := (havoid S hS).mem_of_frequently_of_tendsto
      (hf.mono fun m hm ↦ ⟨n m, hm, hn m⟩) hz
    exact hzA (hk ▸ hcop k)
  by_cases hfin : (range n).Finite
  · refine key (range n) (Ultrafilter.compl_mem_iff_notMem.mp (hu hfin.compl_mem_cofinite)) ?_
    exact (Eventually.of_forall fun m ↦ mem_range_self m).frequently
  · obtain ⟨T, hT, hTi, hTu⟩ := exists_infinite_subset_notMem u hfin
    refine key T hTu (Nat.frequently_atTop_iff_infinite.mpr ?_)
    exact Infinite.of_image n (by rwa [image_preimage_eq_of_subset hT] : (n '' (n ⁻¹' T)).Infinite)

section quotient

/-- With the quotient topology the space over sequential spaces is sequential. -/
theorem sequentialSpace [SequentialSpace B] [SequentialSpace X] :
    SequentialSpace (CopyBouquet B J b ⊥) where
  isClosed_of_seq A hA := isClosed_def.mpr
    ⟨(hA.preimage continuous_base.seqContinuous).isClosed,
      fun β j ↦ (hA.preimage (continuous_cop β j).seqContinuous).isClosed, by simp⟩

/-- With the quotient topology the space over one point is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace [Subsingleton B] [T1Space X] [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (CopyBouquet B J b ⊥) where
  closure_subset_seqClosure A z hz := by
    have key (β : B) (j : J) (x : X) (h : x ∈ closure {y | (cop β j y : CopyBouquet B J b ⊥) ∈ A}) :
        cop β j x ∈ seqClosure A := by
      obtain ⟨y, hy, hyx⟩ := mem_closure_iff_seq_limit.mp h
      exact ⟨_, hy, ((continuous_cop β j).tendsto x).comp hyx⟩
    obtain ⟨β, rfl⟩ | ⟨β, j, x, hx, rfl⟩ := cases_cop z
    · by_contra hA
      set V : B → J → Set X := fun γ j ↦ (closure {y | cop γ j y ∈ A})ᶜ
      have hb (γ : B) (j : J) : b ∈ V γ j := fun h ↦ hA <| by
        have := key γ j b h
        rwa [cop_self, Subsingleton.elim γ β] at this
      obtain ⟨w, hw, hwA⟩ := mem_closure_iff.mp hz (box univ V)
        (isOpen_box isOpen_univ (fun _ _ ↦ isClosed_closure.isOpen_compl) hb (by simp))
        (base_mem_box.mpr (mem_univ β))
      obtain ⟨γ, rfl⟩ | ⟨γ, j, x, hx, rfl⟩ := cases_cop w
      · exact hA (subset_seqClosure (Subsingleton.elim γ β ▸ hwA))
      · exact ((cop_mem_box hb).mp hw).2 (subset_closure hwA)
    · exact key β j x (mem_closure_of_cop hx hz)

/-- Infinitely many copies with the quotient topology destroy first countability. -/
theorem not_firstCountableTopology [T1Space X] [(𝓝[≠] b).NeBot] [Nonempty B] :
    ¬FirstCountableTopology (CopyBouquet B ℕ b ⊥) := by
  intro hf
  obtain ⟨β⟩ := ‹Nonempty B›
  obtain ⟨U, hU⟩ := (𝓝 (base β : CopyBouquet B ℕ b ⊥)).exists_antitone_basis
  have hx (n : ℕ) : ∃ x, x ≠ b ∧ (cop β n x : CopyBouquet B ℕ b ⊥) ∈ U n := by
    have : ∀ᶠ x in 𝓝 b, (cop β n x : CopyBouquet B ℕ b ⊥) ∈ U n := by
      refine (continuous_cop β n).tendsto b ?_
      rw [cop_self]
      exact hU.mem n
    obtain ⟨x, h1, h2⟩ := ((this.filter_mono nhdsWithin_le_nhds).and
      (self_mem_nhdsWithin : {b}ᶜ ∈ 𝓝[≠] b)).exists
    exact ⟨x, h2, h1⟩
  choose x hxb hxU using hx
  have hc : IsClosed (range fun n ↦ (cop β n (x n) : CopyBouquet B ℕ b ⊥)) := by
    refine isClosed_def.mpr ⟨?_, fun γ i ↦ ?_, by simp⟩
    · have : {γ | (base γ : CopyBouquet B ℕ b ⊥) ∈ range fun n ↦ cop β n (x n)} = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro γ ⟨n, hn⟩
        exact hxb n (cop_eq_base.mp hn).2
      rw [this]
      exact isClosed_empty
    · refine ((finite_singleton (x i)).subset ?_).isClosed
      rintro y ⟨n, hn⟩
      obtain ⟨-, rfl, h⟩ := (cop_eq_cop (hxb n)).mp hn
      exact h.symm
  have hβ : base β ∈ (range fun n ↦ (cop β n (x n) : CopyBouquet B ℕ b ⊥))ᶜ := by
    rintro ⟨n, hn⟩
    exact hxb n (cop_eq_base.mp hn).2
  obtain ⟨n, hn⟩ := hU.mem_iff.mp (hc.isOpen_compl.mem_nhds hβ)
  exact hn (hxU n) (mem_range_self n)

/-- With the quotient topology over a point that is not isolated the space is not
Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace [T1Space B] [T1Space X] [(𝓝[≠] b).NeBot] (β : B)
    [(𝓝[≠] β).NeBot] [Nonempty J] : ¬FrechetUrysohnSpace (CopyBouquet B J b ⊥) := by
  intro hf
  obtain ⟨j⟩ := ‹Nonempty J›
  set A : Set (CopyBouquet B J b ⊥) := {z | ∃ γ x, γ ≠ β ∧ x ≠ b ∧ z = cop γ j x}
  have hA : base β ∈ closure A := by
    refine mem_closure_iff.mpr fun U hU hβ ↦ ?_
    obtain ⟨γ, h1, h2⟩ := ((eventually_nhdsWithin_of_eventually_nhds (hU.1.eventually_mem hβ)).and
      (self_mem_nhdsWithin : {β}ᶜ ∈ 𝓝[≠] β)).exists
    have h3 : {x | cop γ j x ∈ U} ∈ 𝓝 b := (hU.2.1 γ j).mem_nhds (by simpa using h1)
    obtain ⟨x, h4, h5⟩ := ((eventually_nhdsWithin_of_eventually_nhds h3).and
      (self_mem_nhdsWithin : {b}ᶜ ∈ 𝓝[≠] b)).exists
    exact ⟨_, h4, γ, x, h2, h5, rfl⟩
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.mp hA
  choose γ x hγ hx ha using ha
  have hγβ : Tendsto γ atTop (𝓝 β) := by
    refine ((continuous_fst.tendsto _).comp hlim).congr fun n ↦ ?_
    simp [ha, cop_of_ne, hx]
  have hc : IsClosed (range a) := by
    refine isClosed_def.mpr ⟨?_, fun δ i ↦ ?_, by simp⟩
    · have : {δ | (base δ : CopyBouquet B J b ⊥) ∈ range a} = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro δ ⟨n, hn⟩
        exact hx n (cop_eq_base.mp ((ha n).symm.trans hn)).2
      rw [this]
      exact isClosed_empty
    · have hfin : {n | γ n = δ}.Finite := by
        by_cases h : δ = β
        · simp [h, hγ]
        · have := hγβ.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm h : β ∈ ({δ} : Set B)ᶜ))
          rw [← Nat.cofinite_eq_atTop] at this
          simpa [Filter.Eventually, mem_cofinite, compl_def] using this
      refine ((hfin.image x).subset ?_).isClosed
      rintro y ⟨n, hn⟩
      obtain ⟨h1, -, h2⟩ := (cop_eq_cop (hx n)).mp ((ha n).symm.trans hn)
      exact ⟨n, h1, h2⟩
  obtain ⟨n, hn⟩ := hc.mem_of_tendsto hlim (Eventually.of_forall mem_range_self)
  exact hx n (cop_eq_base.mp ((ha n).symm.trans hn)).2

end quotient

end CopyBouquet

/-! ### Copies of the dyadic step functions with values in Roy's lattice -/

/-- The dyadic step functions with values in Roy's lattice without its lowest line. -/
abbrev RoySteps : Type := DyadicSteps RoyLattice.Upper

namespace RoySteps

/-- The constant function with the ideal point as its value. -/
noncomputable def pole : RoySteps := DyadicSteps.const RoyLattice.upperInfinity

instance : PreconnectedSpace RoyLattice.Upper := RoyLattice.preconnectedSpace_upper
instance : SemiregularSpace RoyLattice.Upper := RoyLattice.semiregularSpace_upper
instance : PreconnectedSpace RoySteps := DyadicSteps.preconnectedSpace_iff.mpr inferInstance
instance : SemiregularSpace RoySteps := DyadicSteps.semiregularSpace
instance : T25Space RoySteps := DyadicSteps.t25Space_iff.mpr inferInstance
instance : Countable RoySteps := DyadicSteps.countable_iff.mpr inferInstance
instance : FirstCountableTopology RoySteps :=
  DyadicSteps.firstCountableTopology_iff.mpr inferInstance
instance : Nontrivial RoySteps := DyadicSteps.const_injective.nontrivial
instance : ConnectedSpace RoySteps := { toNonempty := inferInstance }
instance : LocallyConnectedSpace RoySteps := DyadicSteps.locallyConnectedSpace
instance (x : RoySteps) : (𝓝[≠] x).NeBot :=
  ConnectedSpace.neBot_nhdsWithin_compl_of_nontrivial_of_t1space x

end RoySteps

open CopyBouquet

/-- Countably many copies of `RoySteps`, joined at one point along a free ultrafilter. -/
abbrev RoyUltraBouquet : Type := CopyBouquet Unit ℕ RoySteps.pole (hyperfilter ℕ : Filter ℕ)

/-- Countably many copies of `RoySteps`, joined at one point with the quotient topology. -/
abbrev RoyBouquet : Type := CopyBouquet Unit ℕ RoySteps.pole ⊥

/-- The space `RoySteps` with a copy of `RoySteps` attached to each of its points. -/
abbrev RoyComb : Type := CopyBouquet RoySteps Unit RoySteps.pole ⊥

namespace RoyUltraBouquet

instance : T25Space RoyUltraBouquet := t25Space hyperfilter_le_cofinite
instance : SemiregularSpace RoyUltraBouquet := semiregularSpace hyperfilter_le_cofinite
instance : PreconnectedSpace RoyUltraBouquet := preconnectedSpace
instance : LocallyConnectedSpace RoyUltraBouquet := locallyConnectedSpace
instance : Nontrivial RoyUltraBouquet := nontrivial

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace RoyUltraBouquet :=
  CopyBouquet.not_sequentialSpace hyperfilter_le_cofinite

end RoyUltraBouquet

namespace RoyBouquet

instance : T25Space RoyBouquet := t25Space bot_le
instance : SemiregularSpace RoyBouquet := semiregularSpace bot_le
instance : PreconnectedSpace RoyBouquet := preconnectedSpace
instance : LocallyConnectedSpace RoyBouquet := locallyConnectedSpace
instance : Nontrivial RoyBouquet := nontrivial
instance : FrechetUrysohnSpace RoyBouquet := frechetUrysohnSpace

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology RoyBouquet :=
  CopyBouquet.not_firstCountableTopology

end RoyBouquet

namespace RoyComb

instance : T25Space RoyComb := t25Space bot_le
instance : SemiregularSpace RoyComb := semiregularSpace bot_le
instance : PreconnectedSpace RoyComb := preconnectedSpace
instance : LocallyConnectedSpace RoyComb := locallyConnectedSpace
instance : Nontrivial RoyComb := nontrivial
instance : SequentialSpace RoyComb := sequentialSpace

/-- The space is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace RoyComb :=
  CopyBouquet.not_frechetUrysohnSpace RoySteps.pole

end RoyComb

end TopologyByExample
