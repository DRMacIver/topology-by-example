/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialLayers
public import TopologyByExample.Spaces.UpperChain.Transfer
public import Mathlib.Topology.Order.WithTop
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A compactly generated pseudoradial extension

Use a separate ordinal interval for each family of tests. Its proper initial
segments approximate the family. The order topology makes the approximation
continuous even at intermediate limit ordinals. This allows compact Hausdorff
tests to detect openness while each layer remains zero-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalLayers

section Orders

variable {J : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace J] [OrderTopology J]

/-- A well-order with a last point is compact in the order topology. -/
theorem compact_order [OrderTop J] : CompactSpace J := by
  let := WellFoundedLT.toOrderBot J
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot J
  let : BoundedOrder J := { ‹OrderBot J›, ‹OrderTop J› with }
  exact ⟨by rw [← Icc_bot_top]; exact isCompact_Icc⟩

/-- Well-ordered nets detect closure on a well-order. -/
theorem radial_order : RadialMore.Pseudo J := by
  constructor
  intro A ha
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  let S := A ∩ Iic x
  have ho : IsOpen (Iic x) := (IsLowerSet.Iic x).isOpen
  obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hx _ ho (mem_Iic.mpr le_rfl)
  have : Nonempty S := ⟨⟨y, hya, hy⟩⟩
  apply hn
  refine ha.mem (I := S) (f := Subtype.val) (fun j ↦ j.property.1) ?_
  refine tendsto_nhds.mpr fun V hv hxv ↦ ?_
  have hlt : y < x := lt_of_le_of_ne hy (by rintro rfl; contradiction)
  obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hxv) ⟨y, hlt⟩
  obtain ⟨z, ⟨hz, hzx⟩, hza⟩ := mem_closure_iff.mp hx _ (isOpen_Ioi.inter ho) ⟨hl, le_rfl⟩
  filter_upwards [eventually_ge_atTop (⟨z, hza, hzx⟩ : S)] with j hj
  exact hs ⟨lt_of_lt_of_le hz hj, j.property.2⟩

/-- The order topology of a well-order has a clopen base. -/
theorem zero_order : ZeroDimensionalSpace J := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro x U hx ho
  have cl (y : J) : IsClopen (Iic y) := ⟨isClosed_Iic, (IsLowerSet.Iic y).isOpen⟩
  by_cases h : ∃ l, l < x
  · obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) h
    exact ⟨Iic x \ Iic l, (cl x).diff (cl l), ⟨le_rfl, not_le.mpr hl⟩,
      fun _ hy ↦ hs ⟨lt_of_not_ge hy.2, hy.1⟩⟩
  · exact ⟨Iic x, cl x, le_rfl, fun y hy ↦
      (eq_of_le_of_not_lt hy (fun t ↦ h ⟨y, t⟩)).symm ▸ hx⟩

end Orders

variable {X : Type}

/-- A test in a family, ordered by an enumeration of minimal ordinal length. -/
structure Test (F : Set (Set X)) where
  /-- The underlying test. -/
  test : F

instance (F : Set (Set X)) : LinearOrder (Test F) :=
  (exists_ord_eq_type_lt (Test F)).choose

instance (F : Set (Set X)) : WellFoundedLT (Test F) :=
  (exists_ord_eq_type_lt (Test F)).choose_spec.choose

instance (F : Set (Set X)) : TopologicalSpace (Test F) := Preorder.topology _

instance (F : Set (Set X)) : OrderTopology (Test F) := ⟨rfl⟩

private def equiv (F : Set (Set X)) : Test F ≃ F :=
  ⟨Test.test, Test.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

private theorem small {F : Set (Set X)} (h : F.Infinite) (j : Test F) :
    #(Iic j) < #F := by
  have : Infinite (Test F) := (equiv F).infinite_iff.mpr h.to_subtype
  rw [← mk_congr (equiv F)]
  exact mk_Iic_lt j (exists_ord_eq_type_lt (Test F)).choose_spec.choose_spec (aleph0_le_mk _)

/-- An infinite family in its initial ordinal has no last test. -/
theorem noLast {F : Set (Set X)} (h : F.Infinite) : NoMaxOrder (Test F) := by
  constructor
  intro j
  by_contra! hn
  have e : Iic j = Set.univ := eq_univ_of_forall hn
  have z := small h j
  rw [e, mk_univ, mk_congr (equiv F)] at z
  exact (lt_irrefl _ z)

/-- The disjoint union of ordinal intervals in one layer. -/
abbrev Layer (X : Type) := Σ F : Set (Set X), WithTop (Test F)

/-- The label of a point consists of all tests strictly before it. -/
def label (p : Layer X) : Set (Set X) :=
  {U | ∃ t : Test p.1, ↑t < p.2 ∧ t.test.val = U}

/-- The endpoint carries the whole family. -/
theorem label_top (F : Set (Set X)) : label ⟨F, ⊤⟩ = F := by
  ext U
  constructor
  · rintro ⟨t, _, rfl⟩
    exact t.test.property
  · exact fun h ↦ ⟨⟨⟨U, h⟩⟩, WithTop.coe_lt_top _, rfl⟩

/-- A proper initial segment of an infinite family has smaller cardinality. -/
theorem label_small {F : Set (Set X)} (h : F.Infinite) (j : Test F) :
    #(label ⟨F, ↑j⟩) < #F := by
  have sub : label ⟨F, ↑j⟩ ⊆ (fun t : Test F ↦ t.test.val) '' Iic j := by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨t, (WithTop.coe_lt_coe.mp ht).le, rfl⟩
  exact (mk_le_mk_of_subset sub).trans_lt (mk_image_le.trans_lt (small h j))

private theorem zero_layer : ZeroDimensionalSpace (Layer X) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro ⟨F, j⟩ U hx ho
  have : ZeroDimensionalSpace (WithTop (Test F)) := zero_order
  obtain ⟨V, hv, hj, hV⟩ := exists_isClopen_mem_of_isOpen
    (ho.preimage (continuous_sigmaMk (i := F))) (show j ∈ _ from hx)
  let f : WithTop (Test F) → Layer X := fun j ↦ ⟨F, j⟩
  have hc : IsClosedMap f :=
    isClosedMap_sigmaMk (σ := fun F : Set (Set X) ↦ WithTop (Test F)) (i := F)
  have h₁ : IsOpenMap f :=
    isOpenMap_sigmaMk (σ := fun F : Set (Set X) ↦ WithTop (Test F)) (i := F)
  exact ⟨f '' V, ⟨hc V hv.isClosed, h₁ V hv.isOpen⟩,
    mem_image_of_mem _ hj, image_subset_iff.mpr hV⟩

/-- The original space with countably many layers of ordinal intervals. -/
inductive Point (X : Type)
  /-- An original point. -/
  | base (x : X)
  /-- A point in a layer at a fixed copy and depth. -/
  | node (i d : ℕ) (p : Layer X)

open Point

variable [TopologicalSpace X]

/-- The sequence of full neighbourhood families converging to a given point. -/
def roots (x : X) : WithTop ℕ → Point X :=
  WithTop.recTopCoe (base x) fun i ↦ node i 0 ⟨RadialLayers.tests x, ⊤⟩

/-- An ordinal interval with its final point mapped to the parent node. -/
def children (i d : ℕ) (p : Layer X) : WithTop (Test (label p)) → Point X :=
  WithTop.recTopCoe (node i d p) fun j ↦ node i (d + 1) ⟨label p, ↑j⟩

/-- Openness tested along the intervals, the root sequences and finite intersections. -/
def Good (U : Set (Point X)) : Prop :=
  (∀ x, IsOpen (roots x ⁻¹' U)) ∧
  (∀ i d, IsOpen (node i d ⁻¹' U)) ∧
  (∀ i d p, (label p).Infinite → IsOpen (children i d p ⁻¹' U)) ∧
  ∀ i d p, node i d p ∈ U → (label p).Finite → ∀ x ∈ ⋂₀ label p, base x ∈ U

instance : TopologicalSpace (Point X) where
  IsOpen := Good
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ isOpen_univ,
    fun _ _ _ _ ↦ isOpen_univ, fun _ _ _ _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun x ↦ (hu.1 x).inter (hv.1 x), fun i d ↦ (hu.2.1 i d).inter (hv.2.1 i d),
      fun i d p h ↦ (hu.2.2.1 i d p h).inter (hv.2.2.1 i d p h),
      fun i d p hx h y hy ↦ ⟨hu.2.2.2 i d p hx.1 h y hy, hv.2.2.2 i d p hx.2 h y hy⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun x ↦ ?_, fun i d ↦ ?_, fun i d p h ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 x
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.1 i d
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.2.1 i d p h
    · rintro i d p ⟨U, hu, hx⟩ h y hy
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.2.2 i d p hx h y hy⟩

private theorem leaf {i d : ℕ} {p : Layer X} (hp : (label p).Finite)
    {x : X} (hx : x ∈ ⋂₀ label p) : base x ⤳ node i d p :=
  specializes_iff_forall_open.mpr fun _ hu h ↦ (show Good _ from hu).2.2.2 i d p h hp x hx

private theorem maps (i d : ℕ) (F : Set (Set X)) :
    Continuous (fun j : WithTop (Test F) ↦ node i d ⟨F, j⟩) :=
  (show Continuous (node i d : Layer X → Point X) from
    continuous_def.mpr fun _ hu ↦ (show Good _ from hu).2.1 i d).comp continuous_sigmaMk

/-- Well-ordered sequences detect closed sets. -/
theorem pseudo : RadialMore.Pseudo (Point X) := by
  constructor
  intro A ha
  have test {J : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace J]
      [OrderTopology J] {f : J → Point X} (hf : Continuous f) : IsOpen (f ⁻¹' Aᶜ) :=
    (radial_order.out _ (ha.preimage hf)).isOpen_compl
  apply isOpen_compl_iff.mp
  change Good _
  refine ⟨fun x ↦ test (continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1 x),
    fun i d ↦ isOpen_sigma_iff.mpr fun F ↦ test (maps i d F),
    fun i d p h ↦ test (continuous_def.mpr fun _ hu ↦ (show Good _ from hu).2.2.1 i d p h),
    fun i d p hp h x hx hxa ↦ hp ?_⟩
  exact ha.mem (I := ℕ) (fun _ ↦ hxa)
    (tendsto_const_nhds.mono_right (leaf h hx).nhds_le_nhds)

/-- Compact Hausdorff tests detect openness. -/
theorem generated : CompactlyGeneratedSpace (Point X) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  have test {J : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace J]
      [OrderTopology J] [OrderTop J] {f : J → Point X} (hf : Continuous f) :
      IsOpen (f ⁻¹' U) := by
    have : CompactSpace J := compact_order
    exact hu _ _ hf
  change Good _
  exact ⟨fun x ↦ test (continuous_def.mpr fun _ hv ↦ (show Good _ from hv).1 x),
    fun i d ↦ isOpen_sigma_iff.mpr fun F ↦ test (maps i d F),
    fun i d p h ↦ test (continuous_def.mpr fun _ hv ↦ (show Good _ from hv).2.2.1 i d p h),
    fun _ _ _ hp h _ hx ↦ generalization_of_compact_tests hu (leaf h hx) hp⟩

/-- Every neighbourhood of the added endpoint contains a point below it. -/
theorem proper {J : Type} [LinearOrder J] [NoMaxOrder J] [Nonempty J]
    [TopologicalSpace J] [OrderTopology J] {S : Set (WithTop J)}
    (ho : IsOpen S) (h : ⊤ ∈ S) : ∃ j : J, ↑j ∈ S := by
  obtain ⟨a⟩ := ‹Nonempty J›
  obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds h) ⟨↑a, WithTop.coe_lt_top _⟩
  obtain ⟨j, rfl⟩ := WithTop.ne_top_iff_exists.mp hl.ne
  obtain ⟨k, hk⟩ := exists_gt j
  exact ⟨k, hs ⟨WithTop.coe_lt_coe.mpr hk, le_top⟩⟩

private theorem finite_tests {U : Set (Point X)} (hu : Good U) (i d : ℕ) (p : Layer X)
    (hn : node i d p ∈ U) :
    ∃ G ⊆ label p, G.Finite ∧ ⋂₀ G ⊆ base ⁻¹' U := by
  suffices h : ∀ κ : Cardinal.{0}, ∀ d (p : Layer X), #(label p) = κ → node i d p ∈ U →
      ∃ G ⊆ label p, G.Finite ∧ ⋂₀ G ⊆ base ⁻¹' U from h _ d p rfl hn
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{0})).induction with
  | h κ ih =>
    intro d p he hp
    subst κ
    rcases (label p).finite_or_infinite with hf | hf
    · exact ⟨_, subset_rfl, hf, fun y hy ↦ hu.2.2.2 i d p hp hf y hy⟩
    have : Nonempty (Test (label p)) := ⟨⟨hf.nonempty.to_subtype.some⟩⟩
    have := noLast hf
    obtain ⟨j, hj⟩ := proper (hu.2.2.1 i d p hf) hp
    obtain ⟨G, hg, hgf, hgu⟩ := ih _ (label_small hf j) _ _ rfl hj
    refine ⟨G, hg.trans ?_, hgf, hgu⟩
    rintro _ ⟨t, _, rfl⟩
    exact t.test.property

omit [TopologicalSpace X] in
/-- A test belongs to the label on an open subset of each interval. -/
theorem label_open (W : Set X) : IsOpen {p : Layer X | W ∈ label p} := by
  refine isOpen_sigma_iff.mpr fun F ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro j ⟨t, ht, rfl⟩
  exact ⟨Ioi (↑t : WithTop (Test F)), fun k hk ↦ ⟨t, hk, rfl⟩, isOpen_Ioi, ht⟩

/-- The original space retains exactly its given topology. -/
theorem embedding : IsEmbedding (base : X → Point X) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩, fun _ _ h ↦ Point.base.inj h⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    let U : Set (Point X) := {p | match p with
      | base x => x ∈ s
      | node _ _ p => s ∈ label p}
    refine ⟨U, show Good U from ⟨fun x ↦ ?_, fun _ _ ↦ label_open s,
      fun i d p _ ↦ ?_, fun _ _ _ h _ _ hx ↦ mem_sInter.mp hx s h⟩, rfl⟩
    · have he : roots x ⁻¹' U = {j : WithTop ℕ | x ∈ s} := by
        ext j
        induction j using WithTop.recTopCoe with
        | top => rfl
        | coe i =>
          change s ∈ label ⟨RadialLayers.tests x, ⊤⟩ ↔ x ∈ s
          rw [label_top]
          exact ⟨And.right, fun h ↦ ⟨hs, h⟩⟩
      rw [he]
      by_cases hx : x ∈ s <;> simp [hx]
    · have he : children i d p ⁻¹' U =
          Sigma.mk (β := fun F : Set (Set X) ↦ WithTop (Test F)) (label p) ⁻¹'
            {q | s ∈ label q} := by
        ext j
        induction j using WithTop.recTopCoe with
        | top =>
          change s ∈ label p ↔ s ∈ label ⟨label p, ⊤⟩
          rw [label_top]
        | coe => rfl
      rw [he]
      exact (label_open s).preimage continuous_sigmaMk
  · rintro ⟨U, hu, rfl⟩
    change Good U at hu
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := proper (hu.1 x) hx
    obtain ⟨G, hg, hgf, hgu⟩ := finite_tests hu i 0 ⟨RadialLayers.tests x, ⊤⟩ hi
    rw [label_top] at hg
    exact mem_of_superset ((hgf.isOpen_sInter fun _ h ↦ (hg h).1).mem_nhds
      (mem_sInter.mpr fun _ h ↦ (hg h).2)) hgu

/-- Any subset omitting at most one point of a T₁ space is open. -/
theorem single_exception {J : Type} [TopologicalSpace J] [T1Space J]
    {S : Set J} (j : J) (h : ∀ k, k ≠ j → k ∈ S) : IsOpen S := by
  by_cases hj : j ∈ S
  · rw [eq_univ_of_forall (s := S) fun k ↦ (eq_or_ne k j).elim (fun he ↦ he.symm ▸ hj) (h k)]
    exact isOpen_univ
  · have he : S = {j}ᶜ := by
      ext k
      exact ⟨fun hk he ↦ hj ((mem_singleton_iff.mp he) ▸ hk), h k⟩
    rw [he]
    exact isOpen_compl_singleton

private theorem change_end {J : Type} [LinearOrder J] [TopologicalSpace J] [OrderTopology J]
    {S T : Set (WithTop J)} (ho : IsOpen S) (he : ∀ j : J, ↑j ∈ T ↔ ↑j ∈ S)
    (h : ⊤ ∈ T → ⊤ ∈ S) : IsOpen T := by
  by_cases ht : ⊤ ∈ T
  · have eq : T = S := by
      ext j
      induction j using WithTop.recTopCoe with
      | top => exact iff_of_true ht (h ht)
      | coe j => exact he j
    rwa [eq]
  · have eq : T = S \ {⊤} := by
      ext j
      induction j using WithTop.recTopCoe with
      | top => simp [ht]
      | coe j => simp [he j]
    rw [eq]
    exact ho.sdiff isClosed_singleton

/-- Each fixed copy and depth has the topology of the disjoint union of its intervals. -/
theorem layer (i d : ℕ) : IsEmbedding (node i d : Layer X → Point X) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩, fun _ _ h ↦ (Point.node.inj h).2.2⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    let U : Set (Point X) := {q | match q with
      | base _ => True
      | node j k p => j ≠ i ∨ d < k ∨ (k = d ∧ p ∈ s)}
    have ho (j k : ℕ) : IsOpen (node j k ⁻¹' U) := by
      change IsOpen {p : Layer X | j ≠ i ∨ d < k ∨ (k = d ∧ p ∈ s)}
      by_cases hj : j = i
      · subst j
        rcases lt_trichotomy k d with h | rfl | h
        · simp [h.ne, not_lt.mpr h.le]
        · simpa using hs
        · simp [h]
      · simp [hj]
    refine ⟨U, show Good U from ⟨fun x ↦ ?_, ho, fun j k p _ ↦ ?_,
      fun _ _ _ _ _ _ _ ↦ trivial⟩, ?_⟩
    · apply single_exception (↑i : WithTop ℕ)
      intro a ha
      induction a using WithTop.recTopCoe with
      | top => trivial
      | coe j => exact Or.inl (fun e ↦ ha (congrArg _ e))
    · refine change_end ((ho j (k + 1)).preimage (continuous_sigmaMk (i := label p)))
        (fun _ ↦ Iff.rfl) ?_
      rintro (h | h | ⟨rfl, _⟩)
      · exact Or.inl h
      · exact Or.inr (Or.inl (Nat.lt_succ_of_lt h))
      · exact Or.inr (Or.inl (Nat.lt_succ_self _))
    · ext p
      change (i ≠ i ∨ d < d ∨ (d = d ∧ p ∈ s)) ↔ p ∈ s
      simp
  · rintro ⟨U, hu, rfl⟩
    exact (show Good U from hu).2.1 i d

/-- Countably many zero-dimensional pieces cover the extension. -/
theorem dimension [ZeroDimensionalSpace X] : CountableDimensionalSpace (Point X) := by
  let L : Option (ℕ × ℕ) → Set (Point X)
    | none => range base
    | some (i, d) => range (node i d)
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option (ℕ × ℕ))
  refine ⟨fun n ↦ L (f n), eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · cases x with
    | base x =>
      obtain ⟨n, hn⟩ := hf none
      exact mem_iUnion.mpr ⟨n, by rw [hn]; exact mem_range_self x⟩
    | node i d p =>
      obtain ⟨n, hn⟩ := hf (some (i, d))
      exact mem_iUnion.mpr ⟨n, by rw [hn]; exact mem_range_self p⟩
  · change ZeroDimensionalSpace (L (f n))
    cases f n with
    | none =>
      exact (Homeomorph.zeroDimensionalSpace_iff
        (embedding (X := X)).toHomeomorph).mp inferInstance
    | some a =>
      obtain ⟨i, d⟩ := a
      exact (Homeomorph.zeroDimensionalSpace_iff
        (layer (X := X) i d).toHomeomorph).mp zero_layer

private theorem roots_coe (x : X) (i : ℕ) :
    roots x ↑i = node i 0 ⟨RadialLayers.tests x, ⊤⟩ := rfl

omit [TopologicalSpace X] in
private theorem preimage_node {J : Type} [TopologicalSpace J] [T1Space J]
    {f : J → Point X} (hf : Function.Injective f) (z : Point X) :
    IsOpen (f ⁻¹' {z}ᶜ) := by
  rw [preimage_compl]
  exact (show (f ⁻¹' {z}).Subsingleton from
    fun _ ha _ hb ↦ hf ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)
    ).finite.isClosed.isOpen_compl

/-- Each auxiliary point is closed. -/
theorem closed_node (i d : ℕ) (p : Layer X) : IsClosed ({node i d p} : Set (Point X)) := by
  apply isOpen_compl_iff.mp
  change Good _
  refine ⟨fun x ↦ preimage_node ?_ _, fun j k ↦ preimage_node (layer j k).injective _,
    fun j k q _ ↦ preimage_node ?_ _, fun _ _ _ _ _ _ _ ↦ by simp⟩
  · intro a b
    induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe <;>
      simp [roots_coe, show roots x ⊤ = base x from rfl]
  · intro a b
    induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe <;>
      simp [children]

/-- An embedding handles the original points, and all the others are closed. -/
theorem kolmogorov [T0Space X] : T0Space (Point X) := by
  refine (t0Space_iff_inseparable (Point X)).mpr fun x y h ↦ ?_
  cases x with
  | node i d p =>
    exact ((inseparable_iff_forall_isClosed.mp h _ (closed_node i d p)).mp rfl :
      y = node i d p).symm
  | base x =>
    cases y with
    | base y => exact congrArg base (embedding.isInducing.inseparable_iff.mp h).eq
    | node i d p => exact (inseparable_iff_forall_isClosed.mp h _ (closed_node i d p)).mpr rfl

/-- Finite terms of a convergent sequence are open in the domain. -/
theorem root_open (n : ℕ) : IsOpen ({↑n} : Set (WithTop ℕ)) := by
  have h : IsOpen (Iic (↑n : WithTop ℕ)) := (IsLowerSet.Iic _).isOpen
  cases n with
  | zero =>
    convert h using 1
    ext j
    induction j using WithTop.recTopCoe <;> simp
  | succ k =>
    convert h.inter (isOpen_Ioi (a := (↑k : WithTop ℕ))) using 1
    ext j
    induction j using WithTop.recTopCoe with
    | top =>
      exact iff_of_false (WithTop.coe_lt_top (k + 1)).ne'
        (fun h ↦ (WithTop.coe_lt_top (k + 1)).not_ge h.1)
    | coe j =>
      constructor
      · intro e
        rw [mem_singleton_iff.mp e]
        exact ⟨mem_Iic.mpr le_rfl, WithTop.coe_lt_coe.mpr (Nat.lt_succ_self k)⟩
      · intro e
        have h₁ : j ≤ k + 1 := WithTop.coe_le_coe.mp e.1
        have h₂ : k < j := WithTop.coe_lt_coe.mp e.2
        exact congrArg (fun m : ℕ ↦ (↑m : WithTop ℕ)) (le_antisymm h₁ h₂)

private theorem open_layer_trace {C U : Set (Point X)} (hc : IsClosed C) (hu : IsOpen U)
    {i d : ℕ} {F : Set (Set X)} {a : WithTop (Test F)}
    (ha : node i d ⟨F, a⟩ ∈ U)
    (hm : ∀ b < a, node i d ⟨F, b⟩ ∉ C ∩ U) (j k : ℕ) :
    IsOpen (node j k ⁻¹' (Cᶜ ∪ {node i d ⟨F, a⟩})) := by
  refine isOpen_sigma_iff.mpr fun G ↦ isOpen_iff_mem_nhds.mpr ?_
  rintro b (h | h)
  · exact mem_of_superset ((hc.isOpen_compl.preimage (maps j k G)).mem_nhds h)
      (fun _ hx ↦ Or.inl hx)
  obtain ⟨rfl, rfl, he⟩ := Point.node.inj (mem_singleton_iff.mp h)
  cases he
  filter_upwards [(hu.preimage (maps j k F)).mem_nhds ha,
    (IsLowerSet.Iic a).isOpen.mem_nhds (mem_Iic.mpr le_rfl)] with c hcu hcb
  rcases lt_or_eq_of_le (mem_Iic.mp hcb) with h | rfl
  · exact Or.inl fun hcc ↦ hm c h ⟨hcc, hcu⟩
  · exact Or.inr rfl

private theorem isolate {C U : Set (Point X)} (hc : IsClosed C) (hu : IsOpen U)
    (hmeets : (C ∩ U).Nonempty) (hmiss : ¬∃ x, base x ∈ C ∩ U) :
    ∃ p ∈ C, IsOpen (Cᶜ ∪ {p}) := by
  let K := {κ : Cardinal.{0} | ∃ (i d : ℕ) (q : Layer X),
    node i d q ∈ C ∩ U ∧ #(label q) = κ}
  have hK : K.Nonempty := by
    obtain ⟨x, hx⟩ := hmeets
    cases x with
    | base x => exact (hmiss ⟨x, hx⟩).elim
    | node i d q => exact ⟨_, i, d, q, hx, rfl⟩
  obtain ⟨_, ⟨i, d, ⟨F, a⟩, ha, rfl⟩, hmin⟩ := wellFounded_lt.has_min K hK
  let B := {b : WithTop (Test F) | node i d ⟨F, b⟩ ∈ C ∩ U}
  obtain ⟨b, ⟨hbC, hbU⟩, hb⟩ := wellFounded_lt.has_min B ⟨a, ha⟩
  let p : Layer X := ⟨F, b⟩
  have hba : b ≤ a := le_of_not_gt (hb a ha)
  have hsub : label p ⊆ label ⟨F, a⟩ := by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨t, lt_of_lt_of_le ht hba, rfl⟩
  let V := Cᶜ ∪ {node i d p}
  have hL := open_layer_trace hc hu hbU (fun j hj h ↦ hb j h hj)
  have ho : Good Cᶜ := hc.isOpen_compl
  have ht : Good U := hu
  refine ⟨node i d p, hbC, show Good V from ⟨fun x ↦ ?_, hL, fun j k q h ↦ ?_, ?_⟩⟩
  · apply isOpen_iff_mem_nhds.mpr
    rintro n (hn | hn)
    · exact mem_of_superset ((ho.1 x).mem_nhds hn) fun _ hm ↦ Or.inl hm
    induction n using WithTop.recTopCoe with
    | top => cases (show base x = node i d p from hn)
    | coe n =>
      exact mem_of_superset ((root_open n).mem_nhds rfl)
        (singleton_subset_iff.mpr (Or.inr hn))
  · by_cases he : node j k q = node i d p
    · obtain ⟨rfl, rfl, rfl⟩ := Point.node.inj he
      apply isOpen_iff_mem_nhds.mpr
      rintro n (hn | hn)
      · exact mem_of_superset ((ho.2.2.1 j k p h).mem_nhds hn) fun _ hm ↦ Or.inl hm
      have hn' : n = ⊤ := by
        induction n using WithTop.recTopCoe with
        | top => rfl
        | coe n => exact (Nat.succ_ne_self _ (Point.node.inj (mem_singleton_iff.mp hn)).2.1).elim
      subst n
      filter_upwards [(ht.2.2.1 j k p h).mem_nhds (show ⊤ ∈ _ from hbU)] with m hm
      induction m using WithTop.recTopCoe with
      | top => exact Or.inr rfl
      | coe m =>
        exact Or.inl fun hmc ↦ hmin _ ⟨j, k + 1, ⟨label p, ↑m⟩, ⟨hmc, hm⟩, rfl⟩
          ((label_small h m).trans_le (mk_le_mk_of_subset hsub))
    apply isOpen_iff_mem_nhds.mpr
    intro n hn
    induction n using WithTop.recTopCoe with
    | top =>
      exact mem_of_superset ((ho.2.2.1 j k q h).mem_nhds
        (show ⊤ ∈ _ from hn.resolve_right he)) fun _ hm ↦ Or.inl hm
    | coe n =>
      have hh := (hL j (k + 1)).preimage (continuous_sigmaMk (i := label q))
      filter_upwards [hh.mem_nhds (x := (↑n : WithTop (Test (label q)))) hn,
        isOpen_Iio.mem_nhds (WithTop.coe_lt_top n)] with m hm hm'
      obtain ⟨m, rfl⟩ := WithTop.ne_top_iff_exists.mp (ne_of_lt (mem_Iio.mp hm'))
      exact hm
  · rintro j k q (hn | hn) hf x hx
    · exact Or.inl (ho.2.2.2 j k q hn hf x hx)
    obtain ⟨rfl, rfl, rfl⟩ := Point.node.inj (mem_singleton_iff.mp hn)
    exact Or.inl fun hxc ↦ hmiss ⟨x, hxc, ht.2.2.2 _ _ _ hbU hf x hx⟩

/-- The least label size and then the first point of an interval isolate
an auxiliary point whenever the original subspace is not dense in a closed set. -/
theorem quasiSober [QuasiSober X] : QuasiSober (Point X) :=
  RadialLayers.quasiSober_of_isolate embedding isolate

/-- The extension of the ultrafilters on the naturals by ordinal intervals. -/
abbrev Space := Point (Ultrafilter ℕ)

instance : Nonempty Space := ⟨base (pure 0)⟩

/-- Well-ordered nets test closed sets in the extension. -/
theorem pseudoradial : RadialMore.Pseudo Space := pseudo

/-- The extension is compactly generated. -/
theorem k2 : CompactlyGeneratedSpace Space := generated

/-- The ultrafilters give a copy of the Stone–Čech compactification. -/
theorem contains : ContainsBetaNat Space := ⟨base, embedding⟩

/-- The extension is countable-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace Space := dimension

/-- The extension distinguishes points. -/
theorem t0 : T0Space Space := kolmogorov

/-- The extension of the ultrafilters is quasi-sober. -/
theorem sober : QuasiSober Space := quasiSober

end TopologyByExample.OrdinalLayers
