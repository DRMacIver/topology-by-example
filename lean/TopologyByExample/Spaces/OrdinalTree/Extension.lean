/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTree.Base
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# The extension by countably many forests

The roots converge to the original points. Finite labels force inclusion
of all original points passing their tests. Together with the intervals
in each forest these rules detect openness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTree

open OrdinalLayers Vertex

/-- Original points and countably many copies of the forest. -/
inductive Space (X : Type) [TopologicalSpace X]
  /-- An original point. -/
  | old (x : X)
  /-- A vertex in the indicated copy. -/
  | tree (i : ℕ) (v : Vertex X)

variable {X : Type} [TopologicalSpace X]

open Space

/-- The sequence of roots converging to an original point. -/
def roots (x : X) : WithTop ℕ → Space X :=
  WithTop.recTopCoe (old x) fun i ↦ tree i (root x)

/-- The three openness conditions. -/
def Good (U : Set (Space X)) : Prop :=
  (∀ x, IsOpen (roots x ⁻¹' U)) ∧ (∀ i, IsOpen (tree i ⁻¹' U)) ∧
  ∀ i v, tree i v ∈ U → (tests v).Finite → ∀ x ∈ ⋂₀ tests v, old x ∈ U

instance : TopologicalSpace (Space X) where
  IsOpen := Good
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨fun x ↦ (hu.1 x).inter (hv.1 x),
    fun i ↦ (hu.2.1 i).inter (hv.2.1 i),
    fun i v h hf x hx ↦ ⟨hu.2.2 i v h.1 hf x hx, hv.2.2 i v h.2 hf x hx⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun x ↦ ?_, fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 x
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.1 i
    · rintro i v ⟨U, hu, h⟩ hf x hx
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.2 i v h hf x hx⟩

private theorem leaf {i : ℕ} {v : Vertex X} (h : (tests v).Finite)
    {x : X} (hx : x ∈ ⋂₀ tests v) : old x ⤳ tree i v :=
  specializes_iff_forall_open.mpr fun _ hu hv ↦ (show Good _ from hu).2.2 i v hv h x hx

private theorem interval (i : ℕ) (v : Vertex X) : Continuous (tree i ∘ branch v) :=
  continuous_def.mpr fun _ hu ↦ open_iff.mp ((show Good _ from hu).2.1 i) v

/-- Well-ordered nets detect closure in the extension. -/
theorem pseudo : RadialMore.Pseudo (Space X) := by
  constructor
  intro A ha
  have test {J : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace J]
      [OrderTopology J] {f : J → Space X} (hf : Continuous f) : IsOpen (f ⁻¹' Aᶜ) :=
    (radial_order.out _ (ha.preimage hf)).isOpen_compl
  apply isOpen_compl_iff.mp
  change Good _
  refine ⟨fun x ↦ test (continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1 x),
    fun i ↦ open_iff.mpr fun v ↦ test (interval i v), fun _ _ hp h _ hx hxa ↦ hp ?_⟩
  exact ha.mem (I := ℕ) (fun _ ↦ hxa)
    (tendsto_const_nhds.mono_right (leaf h hx).nhds_le_nhds)

/-- Compact Hausdorff tests suffice for openness. -/
theorem generated : CompactlyGeneratedSpace (Space X) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  have test {J : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace J]
      [OrderTopology J] [OrderTop J] {f : J → Space X} (hf : Continuous f) :
      IsOpen (f ⁻¹' U) := by
    have : CompactSpace J := compact_order
    exact hu _ _ hf
  change Good _
  exact ⟨fun x ↦ test (continuous_def.mpr fun _ hv ↦ (show Good _ from hv).1 x),
    fun i ↦ open_iff.mpr fun v ↦ test (interval i v),
    fun _ _ hp h _ hx ↦ generalization_of_compact_tests hu (leaf h hx) hp⟩

/-- An open neighbourhood of a vertex contains the original points satisfying
some finite selection of the available tests. -/
theorem finite_tests {U : Set (Space X)} (hu : Good U) (i : ℕ) (v : Vertex X)
    (hn : tree i v ∈ U) : ∃ G ⊆ tests v, G.Finite ∧ ⋂₀ G ⊆ old ⁻¹' U := by
  suffices h : ∀ κ : Cardinal.{0}, ∀ p : Vertex X, #(tests p) = κ → tree i p ∈ U →
      ∃ G ⊆ tests p, G.Finite ∧ ⋂₀ G ⊆ old ⁻¹' U from h _ v rfl hn
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{0})).induction with
  | h κ ih =>
    intro p he hp
    subst κ
    rcases (tests p).finite_or_infinite with hf | hf
    · exact ⟨_, subset_rfl, hf, fun y hy ↦ hu.2.2 i p hp hf y hy⟩
    have : Nonempty (Test (tests p)) := ⟨⟨hf.nonempty.to_subtype.some⟩⟩
    have := noLast hf
    obtain ⟨j, hj⟩ := proper (open_iff.mp (hu.2.1 i) p) hp
    have lt : #(tests (branch p ↑j)) < #(tests p) := by
      rw [tests_branch]
      exact label_small hf j
    obtain ⟨G, hg, hgf, hgu⟩ := ih _ lt _ rfl hj
    refine ⟨G, hg.trans ?_, hgf, hgu⟩
    rw [tests_branch]
    rintro _ ⟨t, _, rfl⟩
    exact t.test.property

/-- Each root specializes from its original point. -/
theorem root_spec (i : ℕ) (x : X) : old x ⤳ tree i (root x) := by
  refine specializes_iff_forall_open.mpr fun U hu h ↦ ?_
  obtain ⟨G, hg, _, hgu⟩ := finite_tests hu i (root x) h
  exact hgu (mem_sInter.mpr fun _ hs ↦ (hg hs).2)

/-- Lift a clopen set by membership in the labels. -/
def liftOpen (W : Set X) : Set (Space X) := {z | match z with
  | old x => x ∈ W
  | tree _ v => W ∈ tests v}

/-- Each clopen lifts to an open with exactly the given trace. -/
theorem open_lift {W : Set X} (h : IsClopen W) : IsOpen (liftOpen W) := by
  change Good _
  refine ⟨fun x ↦ ?_, fun i ↦ open_iff.mpr fun v ↦ ?_,
    fun _ _ hw _ _ hx ↦ mem_sInter.mp hx W hw⟩
  · have he : roots x ⁻¹' liftOpen W = {_j | x ∈ W} := by
      ext j
      induction j using WithTop.recTopCoe with
      | top => rfl
      | coe => exact ⟨And.right, fun hx ↦ ⟨h, hx⟩⟩
    rw [he]
    by_cases hx : x ∈ W <;> simp [hx]
  · have he : branch v ⁻¹' (tree i ⁻¹' liftOpen W) =
        Sigma.mk (β := fun F : Set (Set X) ↦ WithTop (Test F)) (tests v) ⁻¹'
        {q | W ∈ label q} := by
      ext j
      change W ∈ tests (branch v j) ↔ W ∈ label ⟨tests v, j⟩
      rw [tests_branch]
    rw [he]
    exact (label_open W).preimage continuous_sigmaMk

/-- Each forest is a closed subspace. -/
theorem closed_tree (i : ℕ) : IsClosedEmbedding (tree i : Vertex X → Space X) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_def.mpr fun _ hu ↦ (show Good _ from hu).2.1 i,
      fun _ _ h ↦ (Space.tree.inj h).2, fun S hs ↦ ?_⟩
  apply isOpen_compl_iff.mp
  change Good _
  refine ⟨fun x ↦ single_exception (↑i : WithTop ℕ) ?_, fun j ↦ ?_, ?_⟩
  · intro k hk
    induction k using WithTop.recTopCoe with
    | top => simp [roots]
    | coe n =>
      rintro ⟨v, _, he⟩
      exact hk (congrArg _ (Space.tree.inj he).1.symm)
  · by_cases hj : i = j
    · subst j
      rw [preimage_compl, preimage_image_eq _ (show Function.Injective
        (tree i : Vertex X → Space X) from fun _ _ h ↦ (Space.tree.inj h).2)]
      exact hs.isOpen_compl
    · have he : tree j ⁻¹' (tree i '' S)ᶜ = Set.univ := by
        refine eq_univ_of_forall fun _ ↦ ?_
        rintro ⟨v, _, h⟩
        exact hj (Space.tree.inj h).1
      rw [he]
      exact isOpen_univ
  · simp

variable [ZeroDimensionalSpace X]

/-- The extension preserves the topology of a zero-dimensional space. -/
theorem embedding : IsEmbedding (old : X → Space X) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩, fun _ _ h ↦ Space.old.inj h⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    let L := {W : Set X // IsClopen W ∧ W ⊆ s}
    refine ⟨⋃ W : L, liftOpen W.val, isOpen_iUnion fun W ↦ open_lift W.property.1, ?_⟩
    ext x
    simp only [mem_preimage, mem_iUnion]
    constructor
    · rintro ⟨W, hw⟩
      exact W.property.2 hw
    · intro hx
      obtain ⟨W, hw, hxw, hsub⟩ := exists_isClopen_mem_of_isOpen hs hx
      exact ⟨⟨W, hw, hsub⟩, hxw⟩
  · rintro ⟨U, hu, rfl⟩
    change Good U at hu
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := proper (hu.1 x) hx
    obtain ⟨G, hg, hgf, hgu⟩ := finite_tests hu i (root x) hi
    exact Filter.mem_of_superset ((hgf.isOpen_sInter fun _ h ↦ (hg h).1.isOpen).mem_nhds
      (mem_sInter.mpr fun _ h ↦ (hg h).2)) hgu

/-- The original points and the separate levels of all copies give a countable cover. -/
theorem dimension : CountableDimensionalSpace (Space X) := by
  let A : Option (ℕ × ℕ) → Set (Space X)
    | none => range old
    | some (i, n) => tree i '' {p | depth p = n}
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option (ℕ × ℕ))
  refine ⟨A ∘ f, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · cases x with
    | old x =>
      obtain ⟨n, hn⟩ := hf none
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact mem_range_self x⟩
    | tree i v =>
      obtain ⟨n, hn⟩ := hf (some (i, depth v))
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact ⟨v, rfl, rfl⟩⟩
  · change ZeroDimensionalSpace (A (f n))
    cases f n with
    | none => exact (Homeomorph.zeroDimensionalSpace_iff
        (embedding (X := X)).toHomeomorph).mp inferInstance
    | some a =>
      exact PolishSpaces.zeroDimensionalSpace_image (closed_tree a.1).isInducing (zero_level a.2)

omit [ZeroDimensionalSpace X] in
/-- Each vertex is closed in the extension. -/
theorem closed_vertex (i : ℕ) (v : Vertex X) : IsClosed ({tree i v} : Set (Space X)) := by
  simpa using (closed_tree i).isClosedMap _ (isClosed_singleton (x := v))

/-- No new indistinguishable pairs arise. -/
theorem t0 [T0Space X] : T0Space (Space X) := by
  refine (t0Space_iff_inseparable (Space X)).mpr fun x y h ↦ ?_
  cases x with
  | tree i v =>
    exact ((inseparable_iff_forall_isClosed.mp h _ (closed_vertex i v)).mp rfl :
      y = tree i v).symm
  | old x =>
    cases y with
    | old y => exact congrArg old (embedding.isInducing.inseparable_iff.mp h).eq
    | tree i v => exact (inseparable_iff_forall_isClosed.mp h _ (closed_vertex i v)).mpr rfl

omit [ZeroDimensionalSpace X] in
private theorem local_open {C U : Set (Space X)} (hc : IsClosed C) (hu : IsOpen U)
    (hmiss : ¬∃ x, old x ∈ C ∩ U) (i : ℕ) {V : Set (Vertex X)} (hv : IsOpen V) :
    IsOpen (Cᶜ ∪ U ∩ (tree i '' V)) := by
  have h : Good Cᶜ := hc.isOpen_compl
  change Good U at hu
  change Good _
  refine ⟨fun x ↦ isOpen_iff_forall_mem_open.mpr ?_, fun j ↦ ?_, ?_⟩
  · intro n hn
    induction n using WithTop.recTopCoe with
    | coe n => exact ⟨_, singleton_subset_iff.mpr hn, OrdinalLayers.root_open n, rfl⟩
    | top =>
      have hx : old x ∈ Cᶜ := by
        rcases hn with hn | ⟨_, v, _, he⟩
        · exact hn
        · cases he
      exact ⟨_, preimage_mono subset_union_left, h.1 x, hx⟩
  · rw [preimage_union, preimage_inter]
    refine (h.2.1 j).union ((hu.2.1 j).inter ?_)
    by_cases hij : i = j
    · subst j
      rwa [preimage_image_eq _ (closed_tree i).injective]
    have he : tree j ⁻¹' (tree i '' V) = ∅ := by
      refine eq_empty_of_forall_notMem fun _ ↦ ?_
      rintro ⟨v, _, he⟩
      exact hij (Space.tree.inj he).1
    rw [he]
    exact isOpen_empty
  · rintro j v (hj | ⟨hj, _⟩) hf x hx
    · exact Or.inl (h.2.2 j v hj hf x hx)
    · exact Or.inl fun hxc ↦ hmiss ⟨x, hxc, hu.2.2 j v hj hf x hx⟩

/-- An irreducible closed set either meets the original space densely or
has a relatively open singleton in one of the Hausdorff copies. -/
theorem sober [QuasiSober X] : QuasiSober (Space X) := by
  refine RadialLayers.quasiSober_of_irreducible embedding ?_
  rintro C U hir hc hu ⟨x, hx, hxu⟩ hm
  cases x with
  | old x => exact (hm ⟨x, hx, hxu⟩).elim
  | tree i v =>
    refine ⟨tree i v, hx, ?_⟩
    have op := @local_open X _ C U hc hu hm i
    have eq : Cᶜ ∪ U ∩ tree i '' Set.univ = Cᶜ ∪ {tree i v} := by
      ext z
      constructor
      · rintro (h | ⟨hz, w, _, rfl⟩)
        · exact Or.inl h
        by_cases hw : tree i w ∈ C
        · right
          by_cases he : w = v
          · rw [he]; rfl
          obtain ⟨S, T, hs, ht, hws, hvt, hd⟩ := t2_separation he
          obtain ⟨a, ha, has, hat⟩ := hir.2 _ _ (op hs) (op ht)
            ⟨_, hw, Or.inr ⟨hz, w, hws, rfl⟩⟩ ⟨_, hx, Or.inr ⟨hxu, v, hvt, rfl⟩⟩
          obtain ⟨b, hb, rfl⟩ := (has.resolve_left (not_not.mpr ha)).2
          obtain ⟨c, hc', hcb⟩ := (hat.resolve_left (not_not.mpr ha)).2
          exact (disjoint_left.mp hd hb ((closed_tree i).injective hcb ▸ hc')).elim
        · exact Or.inl hw
      · rintro (h | h)
        · exact Or.inl h
        rw [mem_singleton_iff.mp h]
        exact Or.inr ⟨hxu, v, trivial, rfl⟩
    rw [← eq]
    exact op isOpen_univ

end TopologyByExample.OrdinalTree
