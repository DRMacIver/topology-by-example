/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Operators.LevelCone
public import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.SeparationVariants

/-!
# The wedge of copies of a space over an index space

Let `X` be a space with a base point `x₀`, and let `L` be a space of indices. In the product `X × L`
we identify all points with the first coordinate `x₀`. The neighbourhoods of the resulting vertex
contain all points whose first coordinate is in a neighbourhood of `x₀`, uniformly in the second
coordinate. Away from the vertex the topology is that of the product.

The base point is a dispersion point of `X` if there is one, and arbitrary otherwise.

## Main statements

* `TopologyByExample.Copies.isOpenEmbedding_of`, `isClosedEmbedding_slice`,
  `isClosedEmbedding_fibre`, `nhds_vertex`.
* `TopologyByExample.Copies.t2Space`, `t25Space`, `regularSpace`, `semiregularSpace`,
  `functionallyHausdorffSpace`, `stronglyConnectedSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- Two points are identified if they are equal or both have the first coordinate in `B`. -/
def Copies.setoid {X : Type*} (B : Set X) (L : Type*) : Setoid (X × L) where
  r p q := p = q ∨ p.1 ∈ B ∧ q.1 ∈ B
  iseqv :=
    { refl := fun _ ↦ .inl rfl
      symm := by rintro p q (rfl | h); exacts [.inl rfl, .inr h.symm]
      trans := by
        rintro p q r (rfl | h) (rfl | h')
        exacts [.inl rfl, .inr h', .inr h, .inr ⟨h.1, h'.2⟩] }

/-- The product `X × L` with all points over `B` identified. We use it for a set `B` with one
point. -/
def Copies {X : Type*} (B : Set X) (L : Type*) := Quotient (Copies.setoid B L)

namespace Copies

variable {X L : Type*}

/-- The quotient map from the product. -/
def mk (B : Set X) (p : X × L) : Copies B L := Quotient.mk (setoid B L) p

theorem mk_surjective (B : Set X) : Function.Surjective (mk B : X × L → Copies B L) :=
  Quotient.mk_surjective

theorem mk_eq_mk {B : Set X} {p q : X × L} : mk B p = mk B q ↔ p = q ∨ p.1 ∈ B ∧ q.1 ∈ B :=
  Quotient.eq

variable [TopologicalSpace X] [TopologicalSpace L]

instance (B : Set X) : TopologicalSpace (Copies B L) where
  IsOpen U := IsOpen (mk B ⁻¹' U) ∧
    ∀ p : X × L, p.1 ∈ B → mk B p ∈ U → ∃ V ∈ 𝓝 p.1, ∀ q : X × L, q.1 ∈ V → mk B q ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨univ, univ_mem, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U U' h h' := ⟨h.1.inter h'.1, fun p hp hpU ↦ by
    obtain ⟨V, hV, hVU⟩ := h.2 p hp hpU.1
    obtain ⟨V', hV', hVU'⟩ := h'.2 p hp hpU.2
    exact ⟨V ∩ V', inter_mem hV hV', fun q hq ↦ ⟨hVU q hq.1, hVU' q hq.2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun p hp ⟨U, hU, hpU⟩ ↦ ?_⟩
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨V, hV, hVU⟩ := (hS U hU).2 p hp hpU
      exact ⟨V, hV, fun q hq ↦ ⟨U, hU, hVU q hq⟩⟩

theorem isOpen_iff {B : Set X} {U : Set (Copies B L)} : IsOpen U ↔ IsOpen (mk B ⁻¹' U) ∧
    ∀ p : X × L, p.1 ∈ B → mk B p ∈ U → ∃ V ∈ 𝓝 p.1, ∀ q : X × L, q.1 ∈ V → mk B q ∈ U :=
  Iff.rfl

theorem continuous_mk (B : Set X) : Continuous (mk B : X × L → Copies B L) :=
  ⟨fun _ hU ↦ hU.1⟩

/-! ### The projection to the space that is copied -/

variable {x₀ : X}

omit [TopologicalSpace X] [TopologicalSpace L] in
theorem mk_eq_iff {p q : X × L} :
    mk {x₀} p = mk {x₀} q ↔ p = q ∨ p.1 = x₀ ∧ q.1 = x₀ := mk_eq_mk

/-- The projection to the space that is copied. -/
def proj (x₀ : X) : Copies {x₀} L → X := Quotient.lift Prod.fst (by
  rintro p q (rfl | ⟨h, h'⟩)
  · rfl
  · exact h.trans h'.symm)

omit [TopologicalSpace X] [TopologicalSpace L] in
@[simp] theorem proj_mk (p : X × L) : proj x₀ (mk {x₀} p) = p.1 := rfl

theorem continuous_proj : Continuous (proj x₀ : Copies {x₀} L → X) :=
  ⟨fun _ hU ↦ ⟨hU.preimage continuous_fst, fun _ _ hpU ↦
    ⟨_, hU.mem_nhds hpU, fun _ hq ↦ hq⟩⟩⟩

omit [TopologicalSpace X] [TopologicalSpace L] in
theorem proj_surjective [Nonempty L] : Function.Surjective (proj x₀ : Copies {x₀} L → X) :=
  fun x ↦ ⟨mk _ (x, Classical.arbitrary L), rfl⟩

omit [TopologicalSpace X] [TopologicalSpace L] in
theorem eq_of_proj {z w : Copies {x₀} L} (hz : proj x₀ z = x₀) (hw : proj x₀ w = x₀) : z = w := by
  obtain ⟨p, rfl⟩ := mk_surjective _ z
  obtain ⟨q, rfl⟩ := mk_surjective _ w
  exact mk_eq_iff.2 (.inr ⟨hz, hw⟩)

/-- The neighbourhoods of the vertex are uniform. -/
theorem nhds_vertex {z : Copies {x₀} L} (hz : proj x₀ z = x₀) :
    𝓝 z = comap (proj x₀) (𝓝 x₀) := by
  refine le_antisymm (hz ▸ continuous_proj.tendsto z).le_comap fun A hA ↦ ?_
  obtain ⟨U, hUA, hU, hzU⟩ := mem_nhds_iff.1 hA
  obtain ⟨p, rfl⟩ := mk_surjective _ z
  obtain ⟨V, hV, h⟩ := hU.2 p hz hzU
  refine ⟨V, hz ▸ hV, fun w hw ↦ hUA ?_⟩
  obtain ⟨q, rfl⟩ := mk_surjective _ w
  exact h q hw

theorem mem_nhds_vertex {z : Copies {x₀} L} (hz : proj x₀ z = x₀) {A : Set (Copies {x₀} L)} :
    A ∈ 𝓝 z ↔ ∃ V ∈ 𝓝 x₀, proj x₀ ⁻¹' V ⊆ A := by rw [nhds_vertex hz]; rfl

/-- The points of the product away from the base point. -/
abbrev Off (x₀ : X) (L : Type*) := {p : X × L // p.1 ≠ x₀}

/-- The inclusion of the points away from the vertex. -/
def of (p : Off x₀ L) : Copies {x₀} L := mk _ p.val

omit [TopologicalSpace X] [TopologicalSpace L] in
@[simp] theorem proj_of (p : Off x₀ L) : proj x₀ (of p) = p.val.1 := rfl

omit [TopologicalSpace X] [TopologicalSpace L] in
theorem of_injective : Function.Injective (of : Off x₀ L → Copies {x₀} L) := fun p q h ↦ by
  rcases mk_eq_iff.1 h with h | h
  · exact Subtype.ext h
  · exact absurd h.1 p.property

omit [TopologicalSpace X] [TopologicalSpace L] in
theorem range_of : range (of : Off x₀ L → Copies {x₀} L) = proj x₀ ⁻¹' {x₀}ᶜ := by
  ext z
  obtain ⟨p, rfl⟩ := mk_surjective _ z
  constructor
  · rintro ⟨q, hq⟩
    rw [← hq]
    exact q.property
  · exact fun h ↦ ⟨⟨p, h⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace L] in
/-- Every point is the vertex or a point of the product away from the base point. -/
theorem vertex_or (z : Copies {x₀} L) : proj x₀ z = x₀ ∨ ∃ p : Off x₀ L, of p = z := by
  by_cases h : proj x₀ z = x₀
  · exact .inl h
  · exact .inr ((range_of (L := L)).ge h)

variable [T1Space X]

theorem isOpenEmbedding_of : IsOpenEmbedding (of : Off x₀ L → Copies {x₀} L) := by
  refine .of_continuous_injective_isOpenMap ((continuous_mk _).comp continuous_subtypeVal)
    of_injective fun U hU ↦ ⟨?_, ?_⟩
  · have ho : IsOpen {p : X × L | p.1 ≠ x₀} := isOpen_ne.preimage continuous_fst
    convert ho.isOpenMap_subtypeVal U hU using 1
    ext p
    constructor
    · rintro ⟨q, hq, h⟩
      rcases mk_eq_iff.1 h with h | h
      · exact ⟨q, hq, h⟩
      · exact absurd h.1 q.property
    · rintro ⟨q, hq, rfl⟩
      exact ⟨q, hq, rfl⟩
  · rintro p hp ⟨q, -, h⟩
    have h' := congrArg (proj x₀) h
    exact absurd (h'.trans hp) q.property

theorem isOpen_off : IsOpen {p : X × L | p.1 ≠ x₀} := isOpen_ne.preimage continuous_fst

/-- The product is open at the points away from the base point. -/
theorem image_mem_nhds {p : X × L} (hp : p.1 ≠ x₀) {A : Set (X × L)} (hA : A ∈ 𝓝 p) :
    mk {x₀} '' A ∈ 𝓝 (mk {x₀} p) := by
  have hA' : (Subtype.val ⁻¹' A : Set (Off x₀ L)) ∈ 𝓝 ⟨p, hp⟩ :=
    continuous_subtypeVal.continuousAt hA
  refine mem_of_superset (isOpenEmbedding_of.image_mem_nhds.2 hA') ?_
  rintro _ ⟨q, hq, rfl⟩
  exact ⟨q, hq, rfl⟩

/-- The copy of `X` at an index. -/
def slice (x₀ : X) (l : L) (x : X) : Copies {x₀} L := mk _ (x, l)

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
@[simp] theorem proj_slice (l : L) (x : X) : proj x₀ (slice x₀ l x) = x := rfl

omit [T1Space X] in
theorem continuous_slice (l : L) : Continuous (slice x₀ l) :=
  (continuous_mk _).comp (by fun_prop)

omit [T1Space X] in
theorem isEmbedding_slice (l : L) : IsEmbedding (slice x₀ l) :=
  .of_leftInverse (f := proj x₀) (fun _ ↦ rfl) continuous_proj (continuous_slice l)

theorem isClosedEmbedding_slice [T1Space L] (l : L) : IsClosedEmbedding (slice x₀ l) := by
  refine ⟨isEmbedding_slice l, ⟨?_⟩⟩
  have : (range (slice x₀ l))ᶜ = of '' {p : Off x₀ L | p.val.2 ≠ l} := by
    ext z
    rcases vertex_or z with h | ⟨p, rfl⟩
    · refine iff_of_false (fun hz ↦ hz ⟨x₀, eq_of_proj rfl h⟩) ?_
      rintro ⟨q, -, rfl⟩
      exact q.property h
    · rw [of_injective.mem_set_image, mem_compl_iff, not_iff_comm]
      constructor
      · intro hp
        exact ⟨p.val.1, congrArg (mk _) (Prod.ext rfl (not_not.1 hp).symm)⟩
      · rintro ⟨x, hx⟩ hp
        rcases mk_eq_iff.1 hx with h | h
        · exact hp (congrArg Prod.snd h).symm
        · exact p.property h.2
  rw [this]
  exact isOpenEmbedding_of.isOpenMap _ (isOpen_ne.preimage
    (continuous_snd.comp continuous_subtypeVal))

/-- The copy of `L` over a point. -/
def fibre (x₀ x : X) (l : L) : Copies {x₀} L := mk _ (x, l)

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
@[simp] theorem proj_fibre (x : X) (l : L) : proj x₀ (fibre x₀ x l) = x := rfl

omit [T1Space X] in
theorem continuous_fibre (x : X) : Continuous (fibre x₀ x : L → _) :=
  (continuous_mk _).comp (by fun_prop)

theorem isClosedEmbedding_fibre {x : X} (hx : x ≠ x₀) :
    IsClosedEmbedding (fibre x₀ x : L → _) := by
  have he : IsEmbedding fun l : L ↦ (⟨(x, l), hx⟩ : Off x₀ L) :=
    (isEmbedding_prodMkRight x).codRestrict {p : X × L | p.1 ≠ x₀} fun _ ↦ hx
  refine ⟨isOpenEmbedding_of.isEmbedding.comp he, ?_⟩
  · have : range (fibre x₀ x : L → _) = proj x₀ ⁻¹' {x} := by
      ext z
      constructor
      · rintro ⟨l, rfl⟩
        rfl
      · rintro hz
        obtain ⟨⟨a, l⟩, rfl⟩ := mk_surjective _ z
        obtain rfl : a = x := hz
        exact ⟨l, rfl⟩
    rw [this]
    exact isClosed_singleton.preimage continuous_proj

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
theorem exists_ne_base [Nontrivial X] (x₀ : X) : ∃ x : X, x ≠ x₀ := exists_ne x₀

/-! ### Separation -/

instance t1Space [T1Space L] : T1Space (Copies {x₀} L) := by
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨p, rfl⟩ := mk_surjective _ z
  simpa [slice] using (isClosedEmbedding_slice (x₀ := x₀) p.2).isClosedMap {p.1} isClosed_singleton

omit [T1Space X] in
/-- Points with different projections are separated as their projections are. -/
theorem separated_of_proj [T2Space X] {z w : Copies {x₀} L} (h : proj x₀ z ≠ proj x₀ w) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ w ∈ V ∧ Disjoint U V := by
  obtain ⟨U, V, hU, hV, hz, hw, hd⟩ := t2_separation h
  exact ⟨_, _, hU.preimage continuous_proj, hV.preimage continuous_proj, hz, hw, hd.preimage _⟩

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
/-- Two different points have different projections, or lie over the same point away from the
base point. -/
theorem cases_ne {z w : Copies {x₀} L} (h : z ≠ w) : proj x₀ z ≠ proj x₀ w ∨
    ∃ (x : X) (l l' : L), x ≠ x₀ ∧ l ≠ l' ∧ mk {x₀} (x, l) = z ∧ mk {x₀} (x, l') = w := by
  by_cases hp : proj x₀ z = proj x₀ w
  · refine .inr ?_
    rcases vertex_or z with hz | ⟨⟨⟨x, l⟩, hx⟩, rfl⟩
    · exact absurd (eq_of_proj hz (hp ▸ hz)) h
    · obtain ⟨⟨y, l'⟩, rfl⟩ := mk_surjective _ w
      obtain rfl : x = y := hp
      exact ⟨x, l, l', hx, fun hl ↦ h (hl ▸ rfl), rfl, rfl⟩
  · exact .inl hp

theorem t2Space [T2Space X] [T2Space L] : T2Space (Copies {x₀} L) := by
  refine ⟨fun z w h ↦ ?_⟩
  rcases cases_ne h with h | ⟨x, l, l', hx, hl, rfl, rfl⟩
  · exact separated_of_proj h
  · obtain ⟨U, V, hU, hV, hlU, hlV, hd⟩ := t2_separation hl
    have hf : ∀ {W : Set L}, IsOpen W → IsOpen (of '' {p : Off x₀ L | p.val.2 ∈ W}) := fun hW ↦
      isOpenEmbedding_of.isOpenMap _ (hW.preimage (continuous_snd.comp continuous_subtypeVal))
    refine ⟨_, _, hf hU, hf hV, ⟨⟨(x, l), hx⟩, hlU, rfl⟩, ⟨⟨(x, l'), hx⟩, hlV, rfl⟩,
      (disjoint_image_iff of_injective).2 ?_⟩
    exact Set.disjoint_left.2 fun p hp hp' ↦ Set.disjoint_left.1 hd hp hp'

/-- The closure of a set of indices, over a closed set of points away from the base point. -/
theorem isClosed_box {K : Set X} (hK : IsClosed K) (h : x₀ ∉ K) {C : Set L} (hC : IsClosed C) :
    IsClosed (mk {x₀} '' K ×ˢ C) := by
  have : (mk {x₀} '' K ×ˢ C)ᶜ =
      proj x₀ ⁻¹' Kᶜ ∪ of '' {p : Off x₀ L | p.val.2 ∈ Cᶜ} := by
    ext z
    obtain ⟨p, rfl⟩ := mk_surjective _ z
    have key : mk {x₀} p ∈ mk {x₀} '' K ×ˢ C ↔ p ∈ K ×ˢ C := by
      refine ⟨?_, mem_image_of_mem _⟩
      rintro ⟨q, hq, hqp⟩
      rcases mk_eq_iff.1 hqp with rfl | hq'
      · exact hq
      · exact absurd (hq'.1 ▸ hq.1) h
    rw [mem_compl_iff, key]
    constructor
    · intro hp
      by_cases h1 : p.1 ∈ K
      · exact .inr ⟨⟨p, fun h' ↦ h (h' ▸ h1)⟩, fun h2 ↦ hp ⟨h1, h2⟩, rfl⟩
      · exact .inl h1
    · rintro (h1 | ⟨q, hq, hqp⟩) hp
      · exact h1 hp.1
      · rcases mk_eq_iff.1 hqp with rfl | hq'
        · exact hq hp.2
        · exact q.property hq'.1
  rw [← isOpen_compl_iff, this]
  exact (hK.isOpen_compl.preimage continuous_proj).union (isOpenEmbedding_of.isOpenMap _
    (hC.isOpen_compl.preimage (continuous_snd.comp continuous_subtypeVal)))

omit [T1Space X] in
theorem t25Space_of_nhds {Y : Type*} [TopologicalSpace Y] (H : ∀ z w : Y, z ≠ w → ∃ U ∈ 𝓝 z,
    IsClosed U ∧ ∃ V ∈ 𝓝 w, IsClosed V ∧ Disjoint U V) : T25Space Y := by
  refine ⟨fun z w h ↦ ?_⟩
  obtain ⟨U, hU, hcU, V, hV, hcV, hd⟩ := H z w h
  refine (((𝓝 z).basis_sets.lift' (monotone_closure _)).disjoint_iff
    ((𝓝 w).basis_sets.lift' (monotone_closure _))).2 ⟨U, hU, V, hV, ?_⟩
  simpa [hcU.closure_eq, hcV.closure_eq] using hd

omit [T1Space X] in
theorem t25Space [T25Space X] [T25Space L] : T25Space (Copies {x₀} L) := by
  refine t25Space_of_nhds fun z w h ↦ ?_
  rcases cases_ne h with h | ⟨x, l, l', hx, hl, rfl, rfl⟩
  · obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure h
    exact ⟨_, mem_of_superset ((hUo.preimage continuous_proj).mem_nhds hU)
      (preimage_mono subset_closure), isClosed_closure.preimage continuous_proj,
      _, mem_of_superset ((hVo.preimage continuous_proj).mem_nhds hV)
      (preimage_mono subset_closure), isClosed_closure.preimage continuous_proj, hd.preimage _⟩
  · obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure hl
    obtain ⟨A, hA, hAo, B, hB, hBo, hd'⟩ := exists_open_nhds_disjoint_closure hx
    have hAx : x₀ ∉ closure A := fun h ↦ Set.disjoint_left.1 hd' h (subset_closure hB)
    have hn : ∀ {l : L} {W : Set L}, l ∈ W → IsOpen W →
        mk {x₀} '' closure A ×ˢ closure W ∈ 𝓝 (mk {x₀} (x, l)) := fun hl hW ↦
      image_mem_nhds hx (prod_mem_nhds (mem_of_superset (hAo.mem_nhds hA) subset_closure)
        (mem_of_superset (hW.mem_nhds hl) subset_closure))
    refine ⟨_, hn hU hUo, isClosed_box isClosed_closure hAx isClosed_closure, _, hn hV hVo,
      isClosed_box isClosed_closure hAx isClosed_closure, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, hqp⟩
    rcases mk_eq_iff.1 hqp with rfl | h
    · exact Set.disjoint_left.1 hd hp.2 hq.2
    · exact hAx (h.1 ▸ hq.1)

theorem regularSpace [RegularSpace X] [RegularSpace L] : RegularSpace (Copies {x₀} L) := by
  refine .of_exists_mem_nhds_isClosed_subset fun z A hA ↦ ?_
  rcases vertex_or z with hz | ⟨⟨⟨x, l⟩, hx⟩, rfl⟩
  · obtain ⟨V, hV, hVA⟩ := (mem_nhds_vertex hz).1 hA
    obtain ⟨K, hK, hKc, hKV⟩ := exists_mem_nhds_isClosed_subset hV
    exact ⟨_, (mem_nhds_vertex hz).2 ⟨K, hK, Subset.rfl⟩, hKc.preimage continuous_proj,
      (preimage_mono hKV).trans hVA⟩
  · obtain ⟨U, hU, V, hV, h⟩ := mem_nhds_prod_iff.1
      ((continuous_mk {x₀}).continuousAt (x := (x, l)) hA)
    obtain ⟨K, hK, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hU (isOpen_ne.mem_nhds hx))
    obtain ⟨C, hC, hCc, hCV⟩ := exists_mem_nhds_isClosed_subset hV
    exact ⟨_, image_mem_nhds hx (prod_mem_nhds hK hC), isClosed_box hKc (fun h ↦ (hKU h).2 rfl) hCc,
      image_subset_iff.2 ((prod_mono (hKU.trans inter_subset_left) hCV).trans h)⟩

omit [T1Space X] in
theorem semiregularSpace [T2Space X] [SemiregularSpace X] [SemiregularSpace L] :
    SemiregularSpace (Copies {x₀} L) := by
  refine .of_nhds fun z A hA ↦ ?_
  rcases vertex_or z with hz | ⟨⟨⟨x, l⟩, hx⟩, rfl⟩
  · obtain ⟨V, hV, hVA⟩ := (mem_nhds_vertex hz).1 hA
    obtain ⟨W, hW, hxW, hWV⟩ := (SemiregularSpace.isTopologicalBasis (X := X)).mem_nhds_iff.1 hV
    have hWo : IsOpen W := hW ▸ isOpen_interior
    refine ⟨_, (mem_nhds_vertex hz).2 ⟨W, hWo.mem_nhds hxW, Subset.rfl⟩, fun w hw ↦ hVA (hWV ?_)⟩
    obtain ⟨⟨y, m⟩, rfl⟩ := mk_surjective _ w
    rw [← hW]
    refine interior_maximal ?_ (isOpen_interior.preimage (continuous_slice (x₀ := x₀) m)) hw
    intro v hv
    have := closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_proj) (interior_subset hv)
    exact this
  · obtain ⟨A₁, B₁, hA₁, hB₁, hxA, hxB, hAB⟩ := t2_separation hx
    have hN : of ⁻¹' A ∩ {p : Off x₀ L | p.val.1 ∈ A₁} ∈ 𝓝 (⟨(x, l), hx⟩ : Off x₀ L) :=
      inter_mem (isOpenEmbedding_of.continuous.continuousAt hA) ((hA₁.preimage
        (continuous_fst.comp continuous_subtypeVal)).mem_nhds hxA)
    have : SemiregularSpace (X × L) := inferInstance
    have : SemiregularSpace (Off x₀ L) :=
      .of_isOpenEmbedding (isOpen_off (x₀ := x₀) (L := L)).isOpenEmbedding_subtypeVal
    obtain ⟨V, hV, hpV, hVN⟩ :=
      (SemiregularSpace.isTopologicalBasis (X := Off x₀ L)).mem_nhds_iff.1 hN
    refine ⟨of '' V, isOpenEmbedding_of.image_mem_nhds.2
      ((hV ▸ isOpen_interior : IsOpen V).mem_nhds hpV), fun z hz ↦ ?_⟩
    have hcl : closure (of '' V) ⊆ proj x₀ ⁻¹' B₁ᶜ := by
      refine closure_minimal ?_ (hB₁.isClosed_compl.preimage continuous_proj)
      rintro _ ⟨q, hq, rfl⟩ h
      exact Set.disjoint_left.1 hAB (hVN hq).2 h
    obtain ⟨q, rfl⟩ : z ∈ range of := by
      rw [range_of]
      intro h
      exact hcl (interior_subset hz) (h.symm ▸ hxB)
    have hq : q ∈ interior (closure V) := by
      have h1 := isOpenEmbedding_of.isOpenMap.preimage_interior_eq_interior_preimage
        isOpenEmbedding_of.continuous (closure (of '' V))
      have h2 := isOpenEmbedding_of.isInducing.closure_eq_preimage_closure_image V
      rw [h2, ← h1]
      exact hz
    exact (hVN (hV ▸ hq)).1

/-- A function on the product that vanishes at the base point, uniformly in the index, gives a
function on the wedge. -/
theorem continuous_mul {f : X → ℝ} {g : L → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hf₀ : f x₀ = 0) (hb : ∀ l, |g l| ≤ 1) :
    ∃ F : Copies {x₀} L → ℝ, Continuous F ∧ ∀ p : X × L, F (mk _ p) = f p.1 * g p.2 := by
  let F : Copies {x₀} L → ℝ := Quotient.lift (fun p : X × L ↦ f p.1 * g p.2) (by
    rintro p q (rfl | ⟨h, h'⟩)
    · rfl
    · have h1 : p.1 = x₀ := h
      have h2 : q.1 = x₀ := h'
      simp [h1, h2, hf₀])
  refine ⟨F, continuous_iff_continuousAt.2 fun z ↦ ?_, fun _ ↦ rfl⟩
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · have hFz : F z = 0 := by
      obtain ⟨p, rfl⟩ := mk_surjective _ z
      have h1 : p.1 = x₀ := hz
      change f p.1 * g p.2 = 0
      simp [h1, hf₀]
    have ht : Tendsto (fun w ↦ |f (proj x₀ w)|) (𝓝 z) (𝓝 0) := by
      have := ((hf.comp (continuous_proj (L := L) (x₀ := x₀))).abs.tendsto z)
      simpa [hz, hf₀] using this
    rw [ContinuousAt, hFz]
    refine squeeze_zero_norm (fun w ↦ ?_) ht
    obtain ⟨p, rfl⟩ := mk_surjective _ w
    change ‖f p.1 * g p.2‖ ≤ |f p.1|
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
    exact mul_le_of_le_one_right (abs_nonneg _) (hb _)
  · refine isOpenEmbedding_of.continuousAt_iff.1 ?_
    have : Continuous fun q : Off x₀ L ↦ f q.val.1 * g q.val.2 := by fun_prop
    exact this.continuousAt

theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace X] [FunctionallyHausdorffSpace L] :
    FunctionallyHausdorffSpace (Copies {x₀} L) := by
  refine functionallyHausdorffSpace_iff_real.2 fun z w h ↦ ?_
  rcases cases_ne h with h | ⟨x, l, l', hx, hl, rfl, rfl⟩
  · obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.1 ‹_› _ _ h
    exact ⟨f.comp ⟨_, continuous_proj⟩, hf⟩
  · obtain ⟨f, hf₀, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap x₀ x hx.symm
    obtain ⟨g, hg, hg'⟩ := FunctionallyHausdorffSpace.exists_continuousMap l l' hl
    obtain ⟨F, hF, h⟩ := continuous_mul (x₀ := x₀) (f := fun y ↦ (f y : ℝ)) (g := fun m ↦ (g m : ℝ))
      (by fun_prop) (by fun_prop) (by simp [hf₀]) fun m ↦ by
        rw [abs_of_nonneg (g m).property.1]
        exact (g m).property.2
    exact ⟨⟨F, hF⟩, by simp [h, hf, hg, hg']⟩

/-! ### Connectedness -/

omit [T1Space X]

/-- A function on the wedge that is constant on each copy is constant. -/
theorem stronglyConnectedSpace [StronglyConnectedSpace X] :
    StronglyConnectedSpace (Copies {x₀} L) := by
  refine ⟨fun f z w ↦ ?_⟩
  obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ z
  obtain ⟨⟨y, m⟩, rfl⟩ := mk_surjective _ w
  have h (l : L) (x : X) : f (mk _ (x, l)) = f (mk _ (x₀, l)) :=
    StronglyConnectedSpace.apply_eq_apply (X := X) ⟨_, f.continuous.comp (continuous_slice l)⟩ x x₀
  rw [h, h m, mk_eq_iff.2 (.inr ⟨rfl, rfl⟩ : (x₀, l) = (x₀, m) ∨ _)]

end Copies

/-! ### The operator -/

namespace WedgeOfCopies

open Classical in
/-- A point whose complement is totally disconnected if there is one, and any point otherwise. -/
noncomputable def basePoint (X : Type*) [TopologicalSpace X] [Nonempty X] : X :=
  if h : ∃ x : X, IsTotallyDisconnected ({x}ᶜ : Set X) then h.choose else Classical.arbitrary X

theorem isTotallyDisconnected_basePoint {X : Type*} [TopologicalSpace X] [Nonempty X]
    (h : ∃ x : X, IsTotallyDisconnected ({x}ᶜ : Set X)) :
    IsTotallyDisconnected ({basePoint X}ᶜ : Set X) := by
  rw [basePoint, dite_eq_left h]
  exact h.choose_spec

/-- The set that contains the base point of a nonempty space. -/
def base (X : Type*) [TopologicalSpace X] : Set X := {x | ∃ _ : Nonempty X, x = basePoint X}

theorem base_eq (X : Type*) [TopologicalSpace X] [h : Nonempty X] : base X = {basePoint X} := by
  ext x
  exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨h, hx⟩⟩

end WedgeOfCopies

/-- The wedge of copies of `X` over `L`: the product `X × L` with all points over the base point of
`X` identified. -/
abbrev WedgeOfCopies (X L : Type*) [TopologicalSpace X] :=
  Copies (WedgeOfCopies.base X) L

end TopologyByExample
