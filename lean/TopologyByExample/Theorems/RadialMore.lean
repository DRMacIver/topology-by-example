/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleJonesConnected
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.WheelDetachedSpokes
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality

/-!
# Local bases, transfinite convergence and countable closed partitions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint
namespace TopologyByExample.RadialMore

universe u v

/-- Decreasing sets at each point suffice to test openness. -/
class Weak (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable weak base. -/
  out : ∃ B : X → ℕ → Set X, (∀ x n, x ∈ B x n) ∧ (∀ x, Antitone (B x)) ∧
    ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U

/-- A filter with a base indexed by a well-order, decreasing along that order. -/
def Based {X : Type u} (l : Filter X) : Prop :=
  ∃ (I : Type u) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (B : I → Set X),
    l.HasAntitoneBasis B

/-- All neighbourhood filters have well-ordered decreasing bases. -/
class WellBased (X : Type*) [TopologicalSpace X] : Prop where
  /-- A well-ordered basis at each point. -/
  out : ∀ x : X, Based (𝓝 x)

/-- A set containing the limits of all its well-ordered nets. -/
def ChainClosed {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ (S : Set X) [Nonempty S] [LinearOrder S] [WellFoundedLT S], S ⊆ A →
    ∀ x, Tendsto (Subtype.val : S → X) atTop (𝓝 x) → x ∈ A

/-- Well-ordered nets detect closed sets. -/
class Pseudo (X : Type*) [TopologicalSpace X] : Prop where
  /-- Radially closed sets are closed. -/
  out : ∀ A : Set X, ChainClosed A → IsClosed A

/-- Countable partitions into closed sets are trivial. -/
class SigmaConnected (X : Type*) [TopologicalSpace X] : Prop where
  /-- An integer label with closed fibres is constant. -/
  out : ∀ f : X → ℕ, (∀ n, IsClosed {x | f x = n}) → ∀ x y, f x = f y

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem weak_map (e : X ≃ₜ Y) (h : Weak Y) : Weak X := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  refine ⟨fun x n ↦ e ⁻¹' B (e x) n, fun x n ↦ hr _ _, fun x _ _ h ↦ preimage_mono
    (ha _ h), fun U ↦ ?_⟩
  rw [← e.isOpen_image, ho]
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := hu _ (mem_image_of_mem e hx)
    exact ⟨n, fun _ hy ↦ e.injective.mem_set_image.mp (hn hy)⟩
  · rintro hu _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hu x hx
    refine ⟨n, fun y hy ↦ ?_⟩
    obtain ⟨z, rfl⟩ := e.surjective y
    exact mem_image_of_mem e (hn hy)

/-- Invariance of weak first countability. -/
theorem weak_iff (e : X ≃ₜ Y) : Weak X ↔ Weak Y := ⟨weak_map e.symm, weak_map e⟩

/-- Decreasing neighbourhood bases are weak bases. -/
theorem weak_first [FirstCountableTopology X] : Weak X := by
  choose B hb using fun x : X ↦ (𝓝 x).exists_antitone_basis
  refine ⟨B, fun x n ↦ mem_of_mem_nhds ((hb x).mem n), fun x ↦ (hb x).antitone, ?_⟩
  intro U
  simp only [isOpen_iff_mem_nhds, (hb _).mem_iff]

/-- Symmetric balls are weak bases. -/
theorem weak_symm [Develop.Symmetrizable X] : Weak X := by
  obtain ⟨B, hr, _, ha, _, ho⟩ := Develop.Symmetrizable.out (X := X)
  exact ⟨fun x n ↦ B n x, fun x n ↦ hr n x, ha, ho⟩

/-- A weakly first-countable space is sequential. -/
theorem sequential [Weak X] : SequentialSpace X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  constructor
  intro A hc
  rw [← isOpen_compl_iff, ho]
  intro x hx
  by_contra! h
  have he (n) : ∃ y ∈ B x n, y ∈ A := by
    by_contra! hn
    exact h n fun y hy ↦ hn y hy
  choose y hy hyA using he
  apply hx
  apply hc hyA
  apply tendsto_nhds.mpr
  intro U hu hU
  obtain ⟨n, hn⟩ := (ho U).mp hu x hU
  exact (eventually_ge_atTop n).mono fun k hk ↦ hn (ha x hk (hy k))

private structure Idx {Z : Type*} (S : Set (Set Z)) where
  val : S

/-- A well-ordered basis with any index type can be indexed by its range. -/
theorem based {Z I : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
    {l : Filter Z} {B : I → Set Z} (hb : l.HasAntitoneBasis B) : Based l := by
  let t : Idx (range B) → I := fun a ↦ a.val.property.choose
  have ht (a : Idx (range B)) : B (t a) = a.val.val := a.val.property.choose_spec
  have hi : Function.Injective t := by
    intro a b h
    have he : a.val = b.val := Subtype.ext ((ht a).symm.trans ((congrArg B h).trans (ht b)))
    cases a
    cases b
    exact congrArg Idx.mk he
  let : LinearOrder (Idx (range B)) := LinearOrder.lift' t hi
  have : WellFoundedLT (Idx (range B)) := InvImage.wf t wellFounded_lt
  have : Nonempty (Idx (range B)) := ⟨⟨⟨_, mem_range_self (Classical.arbitrary I)⟩⟩⟩
  refine ⟨Idx (range B), inferInstance, inferInstance, inferInstance, B ∘ t, ?_, ?_⟩
  · apply hasBasis_iff.mpr
    intro U
    rw [hb.mem_iff]
    constructor
    · rintro ⟨i, hi⟩
      let a : Idx (range B) := ⟨⟨B i, mem_range_self _⟩⟩
      exact ⟨a, trivial, (ht a).subset.trans hi⟩
    · exact fun ⟨a, _, hu⟩ ↦ ⟨t a, hu⟩
  · exact fun _ _ h ↦ hb.antitone h

/-- Countably generated filters are well based. -/
theorem based_countable {Z : Type*} (l : Filter Z) [l.IsCountablyGenerated] : Based l := by
  obtain ⟨_, hb⟩ := l.exists_antitone_basis
  exact based hb

/-- A map transports a well-ordered base to a base of the image filter. -/
theorem Based.map {Z W : Type*} {l : Filter Z} (h : Based l) (f : Z → W) :
    Based (Filter.map f l) := by
  obtain ⟨_, _, _, _, _, hb⟩ := h
  exact based (hb.map f)

/-- Well-ordered bases pull back along maps. -/
theorem Based.comap {Z W : Type*} {l : Filter Z} (h : Based l) (f : W → Z) :
    Based (Filter.comap f l) := by
  obtain ⟨_, _, _, _, _, hb⟩ := h
  exact based (hb.comap f)

/-- A subspace of a well-based space is well based. -/
theorem embedding [WellBased Y] {f : X → Y} (hf : IsEmbedding f) : WellBased X := by
  refine ⟨fun x ↦ ?_⟩
  rw [hf.isInducing.nhds_eq_comap]
  exact (WellBased.out _).comap _

/-- Invariance of well-basedness. -/
theorem well_iff (e : X ≃ₜ Y) : WellBased X ↔ WellBased Y :=
  ⟨fun _ ↦ embedding e.symm.isEmbedding, fun _ ↦ embedding e.isEmbedding⟩

/-- Every first-countable space is well based. -/
theorem first [FirstCountableTopology X] : WellBased X := ⟨fun x ↦ based_countable (𝓝 x)⟩

/-- At a well-based point every closure point is attained by a transfinite sequence. -/
theorem Based.radial {x : X} (h : Based (𝓝 x)) {A : Set X} (hx : x ∈ closure A) :
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ A ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) := by
  obtain ⟨S, _, _, _, B, hb⟩ := h
  choose f hf using fun i : S ↦ mem_closure_iff_nhds.mp hx (B i) (hb.mem i)
  apply exists_wellOrdered_subset_of_net (f := f) (fun i ↦ (hf i).2)
  exact hb.toHasBasis.tendsto_right_iff.mpr fun i _ ↦
    (eventually_ge_atTop i).mono fun j hj ↦ hb.antitone hj (hf j).1

/-- Well-based spaces are radial. -/
theorem radial [WellBased X] : RadialSpace X :=
  ⟨fun _ x hx ↦ (WellBased.out x).radial hx⟩

/-- A net from any well-order can be thinned to a convergent well-ordered subset. -/
theorem ChainClosed.mem {A : Set X} (h : ChainClosed A) {I : Type*}
    [Nonempty I] [LinearOrder I] [WellFoundedLT I] {f : I → X} {x : X}
    (hf : ∀ i, f i ∈ A) (ht : Tendsto f atTop (𝓝 x)) : x ∈ A := by
  obtain ⟨S, _, _, _, hs, hh⟩ := exists_wellOrdered_subset_of_net hf ht
  exact h S hs x hh

/-- Continuous preimages of radially closed sets are radially closed. -/
theorem ChainClosed.preimage {A : Set Y} (h : ChainClosed A) {f : X → Y}
    (hf : Continuous f) : ChainClosed (f ⁻¹' A) :=
  fun _ _ _ _ hs x ht ↦ h.mem (f := f ∘ Subtype.val) (fun i ↦ hs i.property)
    ((hf.tendsto x).comp ht)

private theorem pseudo_map (e : X ≃ₜ Y) (h : Pseudo Y) : Pseudo X := by
  refine ⟨fun A ha ↦ ?_⟩
  simpa using (h.out _ (ha.preimage e.symm.continuous)).preimage e.continuous

/-- Invariance of pseudoradiality. -/
theorem pseudo_iff (e : X ≃ₜ Y) : Pseudo X ↔ Pseudo Y := ⟨pseudo_map e.symm, pseudo_map e⟩

/-- Radial spaces are pseudoradial. -/
theorem pseudo_radial [RadialSpace X] : Pseudo X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out A x hx
  exact ha S hs x ht

/-- Sequential spaces are pseudoradial. -/
theorem pseudo_seq [SequentialSpace X] : Pseudo X :=
  ⟨fun _ ha ↦ IsSeqClosed.isClosed fun _ _ hf ht ↦ ha.mem hf ht⟩

/-- Sigma connectedness extends from dense continuous images. -/
theorem dense [SigmaConnected X] {g : X → Y} (hg : Continuous g) (hd : DenseRange g) :
    SigmaConnected Y := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have h : ∀ s t, f (g s) = f (g t) :=
    SigmaConnected.out (f ∘ g) (fun n ↦ (hf n).preimage hg)
  apply hd.induction_on (p := fun z ↦ f z = f y) x (hf _)
  intro s
  exact (hd.induction_on (p := fun z ↦ f z = f (g s)) y (hf _) (fun t ↦ h t s)).symm

/-- Invariance of sigma connectedness. -/
theorem sigma_iff (e : X ≃ₜ Y) : SigmaConnected X ↔ SigmaConnected Y :=
  ⟨fun _ ↦ dense e.continuous e.surjective.denseRange,
    fun _ ↦ dense e.symm.continuous e.symm.surjective.denseRange⟩

/-- A partition by nonempty disjoint closed sets contradicts sigma connectedness. -/
theorem partition {I : Type*} [Countable I] [Nontrivial I]
    (F : I → Set X) (hc : ∀ i, IsClosed (F i)) (hd : Pairwise (Function.onFun Disjoint F))
    (hu : ∀ x, ∃ i, x ∈ F i) (hn : ∀ i, (F i).Nonempty) : ¬SigmaConnected X := by
  intro h
  choose f hf using hu
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat I
  have he {x : X} {i} (hx : x ∈ F i) : f x = i := by
    by_contra hne
    exact disjoint_left.mp (hd hne) (hf _) hx
  have hcl (n) : IsClosed {x | (g ∘ f) x = n} := by
    by_cases h : n ∈ range g
    · obtain ⟨i, rfl⟩ := h
      have heq : {x | (g ∘ f) x = g i} = F i := by
        ext x
        exact ⟨fun h ↦ hg h ▸ hf x, fun hx ↦ congrArg g (he hx)⟩
      rw [heq]
      exact hc i
    · rw [show {x | (g ∘ f) x = n} = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦ h ⟨f x, hx⟩]
      exact isClosed_empty
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨x, hx⟩ := hn i
  obtain ⟨y, hy⟩ := hn j
  exact hij ((he hx).symm.trans ((hg (h.out _ hcl x y)).trans (he hy)))

/-- A clopen separation gives a partition into two closed sets. -/
theorem connected [SigmaConnected X] : PreconnectedSpace X := by
  apply preconnectedSpace_iff_clopen.mpr
  intro A ha
  by_contra! hn
  let F : Bool → Set X := fun b ↦ if b then A else Aᶜ
  apply partition F _ _ _ _ (inferInstance : SigmaConnected X)
  · rintro (_ | _)
    · exact ha.2.isClosed_compl
    · exact ha.1
  · rintro (_ | _) (_ | _) h <;> simp_all [F, Function.onFun, disjoint_left]
  · intro x
    by_cases hx : x ∈ A
    · exact ⟨true, hx⟩
    · exact ⟨false, hx⟩
  · rintro (_ | _)
    · exact ne_empty_iff_nonempty.mp (mt compl_empty_iff.mp hn.2)
    · exact hn.1

/-- Sierpiński's theorem for compact connected Hausdorff spaces. -/
theorem compact [CompactSpace X] [PreconnectedSpace X] [T2Space X] : SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have hd : Pairwise (Function.onFun Disjoint (fun n ↦ {x | f x = n})) :=
    fun _ _ h ↦ disjoint_left.mpr fun _ ha hb ↦ h (ha.symm.trans hb)
  have hu : ⋃ n, {x | f x = n} = univ :=
    iUnion_eq_univ_iff.mpr fun x ↦ ⟨f x, rfl⟩
  exact PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ hf hd hu
    ⟨x, rfl⟩ ⟨y, rfl⟩

/-- Closed fibres are constant along paths. -/
theorem along {f : X → ℕ} (hf : ∀ n, IsClosed {x | f x = n}) {x y : X} (h : Joined x y) :
    f x = f y := by
  obtain ⟨p⟩ := h
  have : SigmaConnected unitInterval := compact
  simpa using this.out (f ∘ p) (fun n ↦ (hf n).preimage p.continuous) 0 1

/-- Path connected spaces admit no nontrivial countable closed partition. -/
theorem path [PathPreconnectedSpace X] : SigmaConnected X :=
  ⟨fun _ hf x y ↦ along hf (PathPreconnectedSpace.joined x y)⟩

/-- A dense path connected part suffices. -/
theorem dense_part {A B : Set X} (h : A ⊆ B) (ha : IsPathConnected A) (hb : B ⊆ closure A) :
    SigmaConnected B := by
  have : PathConnectedSpace A := isPathConnected_iff_pathConnectedSpace.mp ha
  have : SigmaConnected A := path
  exact dense (continuous_inclusion h) ((denseRange_inclusion_iff h).mpr hb)

/-- A dense graph in the topologist's sine curve. -/
theorem sine : SigmaConnected TopologistsSineCurve := by
  apply dense_part (A := SineCurves.graph) (subset_insert _ _) SineCurves.isPathConnected_graph
  rw [SineCurves.closure_graph, ← SineCurves.closure_sineCurve]
  exact subset_closure

open Broom in
/-- The bristles have dense union. -/
theorem broom : SigmaConnected InfiniteBroom := by
  apply dense_part (A := bristles) subset_union_left isPathConnected_bristles
  rw [closure_bristles]
  exact infiniteBroom_subset

open NestedAngles in
/-- The angles have a common apex. -/
theorem nested : SigmaConnected NestedAngles := by
  apply dense_part (A := angles) subset_union_left _
    (union_subset subset_closure axis_subset_closure)
  refine ⟨(0, 1), mem_iUnion.mpr ⟨0, Or.inl (apex_mem_segment _)⟩, fun y hy ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  have h := (isPathConnected_segment m).union (isPathConnected_halfLine m) ⟨_, corner_mem m⟩
  exact (h.joinedIn _ (Or.inl (apex_mem_segment m)) y hm).mono (fun _ h ↦ mem_iUnion.mpr ⟨m, h⟩)

/-- The real line is dense after adding the cocountable point. -/
theorem reals : SigmaConnected RealsCocountablePoint := by
  have : SigmaConnected ℝ := path
  exact dense RealsCocountablePoint.continuous_ofReal RealsCocountablePoint.dense_range_ofReal

open InfiniteCage in
/-- The compact pieces are a nontrivial countable partition. -/
theorem cage : ¬SigmaConnected InfiniteCage := by
  apply partition (fun n ↦ Subtype.val ⁻¹' piece n) (fun n ↦
    (isClosed_piece n).preimage continuous_subtypeVal)
  · exact fun _ _ h ↦ (pairwise_disjoint_piece h).preimage _
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp x.property
    exact ⟨n, hn⟩
  · intro n
    obtain ⟨p, hp⟩ := (isPathConnected_piece n).nonempty
    exact ⟨⟨p, mem_iUnion.mpr ⟨n, hp⟩⟩, hp⟩

open WheelDetachedSpokes in
/-- The hub and the spokes are countably many disjoint compact pieces. -/
theorem wheel : ¬SigmaConnected WheelDetachedSpokes := by
  let F : Option ℕ → Set (ℝ × ℝ) := fun i ↦ Option.elim i {0} spoke
  have hd : Pairwise (Function.onFun Disjoint F) := by
    have h (i : ℕ) : Disjoint (F none) (F (some i)) := by
      apply disjoint_left.mpr
      rintro _ rfl hi
      have := sqNorm_pos_of_mem_spoke (n := i) hi
      norm_num [sqNorm] at this
    rintro (_ | i) (_ | j) hij
    · exact (hij rfl).elim
    · exact h j
    · exact (h i).symm
    · exact disjoint_spoke (fun he ↦ hij (congrArg some he))
  apply partition (fun i ↦ Subtype.val ⁻¹' F i)
  · rintro (_ | i)
    · exact isClosed_singleton.preimage continuous_subtypeVal
    · exact (isCompact_spoke i).isClosed.preimage continuous_subtypeVal
  · exact fun _ _ hij ↦ (hd hij).preimage _
  · rintro ⟨p, hp⟩
    rcases hp with hp | hp
    · exact ⟨none, hp⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    exact ⟨some i, hi⟩
  · rintro (_ | i)
    · exact ⟨hub, rfl⟩
    · exact ⟨ptW i 1 ⟨half_pow_le_one _, le_rfl⟩, pt_one_mem_spoke i⟩

/-- Finite unions of closed fibres are closed. -/
private theorem finite_labels [PreconnectedSpace X] (f : X → ℕ)
    (hf : ∀ n, IsClosed {x | f x = n}) (hr : (range f).Finite) (x y : X) : f x = f y := by
  have he : {z | f z = f x}ᶜ = ⋃ n ∈ range f \ {f x}, {z | f z = n} := by
    ext z
    exact ⟨fun h ↦ mem_iUnion₂.mpr ⟨f z, ⟨mem_range_self _, h⟩, rfl⟩,
      fun h he ↦ by
        obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp h
        exact hn.2 (hz.symm.trans he)⟩
  have hc : IsClopen {z | f z = f x} := by
    refine ⟨hf _, isClosed_compl_iff.mp ?_⟩
    rw [he]
    exact hr.sdiff.isClosed_biUnion fun n _ ↦ hf n
  have h := (isClopen_iff.mp hc).resolve_left (show {z | f z = f x}.Nonempty from ⟨x, rfl⟩).ne_empty
  exact (show f y = f x from Set.eq_univ_iff_forall.mp h y).symm

/-- A change of topology confined to the origin leaves only three possible
labels: those on the two open rays and that at zero. -/
theorem real_split [PreconnectedSpace X] (e : ℝ ≃ X)
    (h : ∀ {x : ℝ}, x ≠ 0 → ContinuousAt e x) : SigmaConnected X := by
  refine ⟨fun f hf ↦ finite_labels f hf ?_⟩
  have hh (A : Set ℝ) (ha : IsPathConnected A) (hn : (0 : ℝ) ∉ A)
      (x y : ℝ) (hx : x ∈ A) (hy : y ∈ A) : f (e x) = f (e y) := by
    have hc : ContinuousOn e A := fun z hz ↦
      (h (fun he ↦ hn (he ▸ hz))).continuousWithinAt
    have ht := ha.image' hc
    exact along hf (ht.joinedIn _ (mem_image_of_mem e hx) _ (mem_image_of_mem e hy)).joined
  apply (show ({f (e 0), f (e 1), f (e (-1))} : Set ℕ).Finite by simp).subset
  rintro _ ⟨z, rfl⟩
  obtain ⟨x, rfl⟩ := e.surjective z
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · exact Or.inr (Or.inr (hh (Iio 0) ((convex_Iio _).isPathConnected nonempty_Iio)
      (lt_irrefl _) x (-1) hx neg_one_lt_zero))
  · exact Or.inl rfl
  · exact Or.inr (Or.inl (hh (Ioi 0) ((convex_Ioi _).isPathConnected nonempty_Ioi)
      (lt_irrefl _) x 1 hx zero_lt_one))

/-- The K-topology leaves the two open rays unchanged. -/
theorem kTopology : SigmaConnected KTopology := by
  have := KTopology.preconnectedSpace
  exact real_split KTopology.toReal.symm KTopology.continuousAt_toReal_symm

/-- The deleted intervals change neighbourhoods only at zero. -/
theorem deletedIntervals : SigmaConnected DeletedSequenceOfIntervals := by
  have := DeletedSequenceOfIntervals.preconnectedSpace
  exact real_split DeletedSequenceOfIntervals.toReal.symm
    DeletedSequenceOfIntervals.continuousAt_toReal_symm

/-- Proper closed subsets of an uncountable cocountable space cannot cover it countably. -/
theorem cocountable {Z : Type*} [Uncountable Z] : SigmaConnected (CocountableTopology Z) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  by_cases h : ∃ n, {z | f z = n} = univ
  · obtain ⟨n, hn⟩ := h
    have he (a) : f a = n := eq_univ_iff_forall.mp hn a
    exact (he x).trans (he y).symm
  have hc (n) : {z | f z = n}.Countable :=
    (CocountableTopology.isClosed_iff.mp (hf n)).resolve_left fun he ↦ h ⟨n, he⟩
  have : Uncountable (CocountableTopology Z) := CocountableTopology.of.injective.uncountable
  exact (not_countable_univ ((countable_iUnion hc).mono
    (fun z _ ↦ mem_iUnion.mpr ⟨f z, rfl⟩))).elim

/-- Products preserve sigma connectedness. -/
theorem prod [SigmaConnected X] [SigmaConnected Y] : SigmaConnected (X × Y) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  exact (SigmaConnected.out (fun a ↦ f (a, x.2))
    (fun n ↦ (hf n).preimage (continuous_id.prodMk continuous_const)) x.1 y.1).trans
      (SigmaConnected.out (fun b ↦ f (y.1, b))
        (fun n ↦ (hf n).preimage (continuous_const.prodMk continuous_id)) x.2 y.2)

/-- A proper nonempty countable open subset of a T₁ space gives a closed partition. -/
theorem countable_open [T1Space X] {A : Set X} (ha : IsOpen A) (hc : A.Countable)
    (hn : A.Nonempty) (hne : Aᶜ.Nonempty) : ¬SigmaConnected X := by
  have : Countable A := hc.to_subtype
  have : Nonempty A := hn.to_subtype
  let F : Option A → Set X := fun i ↦ Option.elim i Aᶜ fun x ↦ {x.val}
  apply partition F
  · rintro (_ | i)
    · exact ha.isClosed_compl
    · exact isClosed_singleton
  · rintro (_ | i) (_ | j) h
    · exact (h rfl).elim
    · exact disjoint_left.mpr fun _ hx hy ↦ hx (hy.symm ▸ j.property)
    · exact disjoint_left.mpr fun _ hx hy ↦ hy (hx.symm ▸ i.property)
    · exact disjoint_left.mpr fun _ hx hy ↦ h (congrArg some (Subtype.ext (hx.symm.trans hy)))
  · intro x
    by_cases hx : x ∈ A
    · exact ⟨some ⟨x, hx⟩, rfl⟩
    · exact ⟨none, hx⟩
  · rintro (_ | i)
    · exact hne
    · exact singleton_nonempty _

private theorem rational_open [T1Space X] (e : X ≃ ℝ)
    (ho : IsOpen (e ⁻¹' range ((↑) : ℚ → ℝ))) : ¬SigmaConnected X := by
  have hc := (countable_range ((↑) : ℚ → ℝ)).preimage e.injective
  apply countable_open ho hc
  · exact ⟨e.symm 0, by simp⟩
  · by_contra h
    have hu : univ ⊆ e ⁻¹' range ((↑) : ℚ → ℝ) := fun x _ ↦ by_contra fun hx ↦ h ⟨x, hx⟩
    exact @not_countable_univ X (e.symm.injective.uncountable) (hc.mono hu)

/-- The rational points form a countable open set. -/
theorem indiscrete : ¬SigmaConnected IndiscreteRationalExtension :=
  rational_open IndiscreteExtension.toReal IndiscreteExtension.isOpen_preimage

/-- The rational points form a countable open set. -/
theorem pointed : ¬SigmaConnected PointedRationalExtension :=
  rational_open PointedExtension.toReal PointedExtension.isOpen_preimage

private theorem base {Z I : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
    {l : Filter Z} (B : I → Set Z) (hm : ∀ i, B i ∈ l)
    (hc : ∀ U ∈ l, ∃ i, B i ⊆ U) (ha : Antitone B) : Based l := by
  apply based (B := B)
  refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩, ha⟩
  · obtain ⟨i, hi⟩ := hc U hu
    exact ⟨i, trivial, hi⟩
  · exact fun ⟨i, _, hi⟩ ↦ mem_of_superset (hm i) hi

open LexicographicIntegerOmegaOne in
/-- Initial segments of the coordinates give decreasing bases. -/
theorem lex : WellBased LexicographicIntegerOmegaOne := by
  refine ⟨fun x ↦ based (B := cylinder x) ⟨nhds_basis x, ?_⟩⟩
  exact fun _ _ h _ hy i hi ↦ hy i (hi.trans_le h)

private theorem finite_point [FirstCountableTopology X] (x : X) :
    (𝓝 (x : OnePoint X)).IsCountablyGenerated := by
  rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq x]
  infer_instance

private theorem onePoint {Z : Type*} [LinearOrder Z] [TopologicalSpace Z] [OrderTopology Z]
    [OrderBot Z] [CompactIccSpace Z] [FirstCountableTopology Z]
    (f : OmegaOne → Z) (hm : Monotone f) (hc : ∀ x, ∃ a, x ≤ f a) :
    WellBased (OnePoint Z) := by
  refine ⟨fun x ↦ ?_⟩
  induction x using OnePoint.rec with
  | coe x =>
    have := finite_point x
    exact based_countable _
  | infty =>
    apply base (fun a ↦ (↑) '' (Iic (f a))ᶜ ∪ {∞})
    · intro a
      exact OnePoint.hasBasis_nhds_infty.mem_of_mem (i := Iic (f a))
        ⟨isClosed_Iic, by rw [← Icc_bot]; exact isCompact_Icc⟩
    · intro U hu
      obtain ⟨K, ⟨_, hk⟩, h⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
      obtain ⟨b, hb⟩ := hk.bddAbove
      obtain ⟨a, ha⟩ := hc b
      exact ⟨a, Subset.trans (union_subset_union (image_mono
        (compl_subset_compl.mpr fun z hz ↦ (hb hz).trans ha)) subset_rfl) h⟩
    · exact fun _ _ h ↦ union_subset_union (image_mono
        (compl_subset_compl.mpr (Iic_subset_Iic.mpr (hm h)))) subset_rfl

/-- Tails at the first uncountable ordinal. -/
theorem omega : WellBased (OnePoint OmegaOne) := onePoint id monotone_id fun x ↦ ⟨x, le_rfl⟩

/-- The ordinal points are cofinal in the long ray. -/
theorem closedLong : WellBased (OnePoint LongRay) :=
  onePoint LongRay.ofOmegaOne LongRay.strictMono_ofOmegaOne.monotone
    fun p ↦ ⟨Order.succ (ofLex p).1, (LongRay.lt_toLex_succ p).le⟩

/-- The two charts give well-ordered bases at both copies of the endpoint. -/
theorem doubled : WellBased (WithOrigins (OnePoint OmegaOne) ∞ Bool) := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk p
  rw [WithOrigins.nhds_mk]
  exact (omega.out x).map _

/-- Countable exceptional sets are bounded in the first uncountable ordinal. -/
theorem fort : WellBased (Fortissimo OmegaOne) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | coe a =>
    rw [Fortissimo.nhds_some]
    exact based_countable _
  | point =>
    apply base (fun a : OmegaOne ↦ (Fortissimo.some '' Iic a)ᶜ)
    · intro a
      refine Fortissimo.mem_nhds_point_iff.mpr ⟨?_, ?_⟩
      · rintro ⟨y, _, hy⟩
        cases hy
      · exact (OmegaOne.countable_Iic a).mono fun y hy ↦ by
          obtain ⟨z, hz, he⟩ := not_not.mp hy
          exact (Option.some.inj he) ▸ hz
    · intro U hu
      obtain ⟨hp, hc⟩ := Fortissimo.mem_nhds_point_iff.mp hu
      obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
      refine ⟨a, fun y hy ↦ ?_⟩
      cases y with
      | point => exact hp
      | coe y => exact by_contra fun h ↦ hy ⟨y, ha h, rfl⟩
    · exact fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Iic_subset_Iic.mpr h))

open FortissimoSierpinski in
/-- At the nonisolated point all neighbourhoods contain the second special point. -/
theorem fortS : WellBased FortissimoSierpinski := by
  refine ⟨fun x ↦ ?_⟩
  by_cases hx : x = p
  · subst x
    apply base (fun a : OmegaOne ↦ (pt '' Iic a)ᶜ)
    · intro a
      apply (isClosed_image_pt (OmegaOne.countable_Iic a)).isOpen_compl.mem_nhds
      rintro ⟨_, _, h⟩
      cases h
    · intro U hu
      obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨hq, hc⟩ := (FortissimoSierpinski.isOpen_iff.mp ho) hp
      obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
      refine ⟨a, fun y hy ↦ hv ?_⟩
      cases y with
      | p => exact hp
      | q => exact hq
      | pt y => exact by_contra fun h ↦ hy ⟨y, ha h, rfl⟩
    · exact fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Iic_subset_Iic.mpr h))
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_singleton_of_ne hx)]
    exact based_countable _

private theorem nat_first : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | coe n => exact finite_point n
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    infer_instance

private theorem deleted [WellBased X] (p : X)
    (h : ∀ x : X, x ≠ p → (𝓝 x).IsCountablyGenerated) :
    WellBased ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := by
  refine ⟨fun ⟨⟨x, y⟩, he⟩ ↦ ?_⟩
  rw [nhds_subtype, nhds_prod_eq]
  apply Based.comap
  by_cases hx : x = p
  · subst x
    induction y using OnePoint.rec with
    | infty => exact False.elim (he rfl)
    | coe n =>
      rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq n, nhds_discrete ℕ, map_pure, prod_pure]
      exact (WellBased.out p).map _
  · have := h x hx
    have := nat_first
    have : (𝓝 y).IsCountablyGenerated := inferInstance
    exact based_countable _

/-- Away from the deleted corner the two local characters are compatible. -/
theorem deletedT : WellBased DeletedTychonoffPlank := by
  have := omega
  apply deleted (∞ : OnePoint OmegaOne)
  intro x hx
  induction x using OnePoint.rec with
  | infty => exact False.elim (hx rfl)
  | coe x => exact finite_point x

/-- Away from the deleted corner at least one coordinate is isolated. -/
theorem deletedD : WellBased DeletedDieudonnePlank := by
  have := fort
  apply deleted (Fortissimo.point : Fortissimo OmegaOne)
  intro x hx
  cases x with
  | point => exact False.elim (hx rfl)
  | coe x =>
    rw [Fortissimo.nhds_some]
    infer_instance

private theorem inter {Z I : Type*} {l : Filter Z} (h : Based l)
    (hn : ¬l.IsCountablyGenerated) [Countable I] {U : I → Set Z} (hu : ∀ i, U i ∈ l) :
    (⋂ i, U i) ∈ l := by
  obtain ⟨J, _, _, _, B, hb⟩ := h
  choose k hk using fun i ↦ hb.mem_iff.mp (hu i)
  by_cases hc : ∀ j, ∃ i, j ≤ k i
  · exfalso
    apply hn
    have h' : l.HasBasis (fun _ : I ↦ True) (B ∘ k) := by
      refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
      · obtain ⟨j, hj⟩ := hb.mem_iff.mp hv
        obtain ⟨i, hi⟩ := hc j
        exact ⟨i, trivial, (hb.antitone hi).trans hj⟩
      · exact fun ⟨i, _, hi⟩ ↦ mem_of_superset (hb.mem _) hi
    exact h'.isCountablyGenerated
  push Not at hc
  obtain ⟨j, hj⟩ := hc
  exact mem_of_superset (hb.mem j) (subset_iInter fun i ↦ (hb.antitone (hj i).le).trans (hk i))

private theorem countable_point {x : X} (h : Based (𝓝 x))
    {A : Set X} (hc : A.Countable) (hx : x ∈ closure A)
    (he : ∀ y ∈ A, ∃ U ∈ 𝓝 x, y ∉ U) : (𝓝 x).IsCountablyGenerated := by
  by_contra hn
  choose U hu hy using fun y : A ↦ he y y.property
  have := hc.to_subtype
  obtain ⟨y, h1, h2⟩ := mem_closure_iff_nhds.mp hx _ (inter h hn hu)
  exact hy ⟨y, h2⟩ (mem_iInter.mp h1 _)

/-- With countable tightness every well-ordered base can be replaced by a countable one. -/
theorem tight [WellBased X] [CountablyTightSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  let A := {y : X | ∃ U ∈ 𝓝 x, y ∉ U}
  by_cases hx : x ∈ closure A
  · obtain ⟨C, hC, hc, he⟩ := CountablyTightSpace.out _ _ hx
    exact countable_point (WellBased.out x) hc he fun _ hy ↦ hC hy
  · have hb : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ Aᶜ) := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, fun y hy ↦ ?_⟩, ?_⟩
      · exact by_contra fun h ↦ hy ⟨U, hu, h⟩
      · exact fun ⟨_, _, h⟩ ↦ mem_of_superset
          (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hx)
          (compl_subset_compl.mpr subset_closure)) h
    exact hb.isCountablyGenerated

open OmegaOnePlusOnePlusReverseOmega in
/-- Countable approach from the right is incompatible with uncountable left character. -/
theorem reverse : ¬WellBased OmegaOnePlusOnePlusReverseOmega := by
  intro h
  apply not_isCountablyGenerated_nhds_top
  apply countable_point (h.out _) (countable_range ofNat)
    (mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall (fun _ ↦ mem_range_self _)))
  rintro _ ⟨n, rfl⟩
  exact ⟨_, isClosed_singleton.isOpen_compl.mem_nhds (ofTop_ne_ofNat), fun h ↦ h rfl⟩

open OpenLongRay in
/-- The short end yields a countable set accumulating at infinity. -/
theorem circle : ¬WellBased (OnePoint OpenLongRay) := by
  intro h
  apply LongCircle.not_sequentialSpace
  suffices FirstCountableTopology (OnePoint OpenLongRay) by infer_instance
  refine ⟨fun p ↦ ?_⟩
  induction p using OnePoint.rec with
  | coe x => exact finite_point x
  | infty =>
    apply countable_point (h.out _) ((countable_range r).image (↑))
    · apply LongCircle.infty_mem_closure
      intro a b
      obtain ⟨n, hn⟩ := exists_r_lt a
      exact ⟨_, mem_range_self n, fun h ↦ hn.not_ge h.1⟩
    · rintro _ ⟨x, _, rfl⟩
      exact ⟨_, isClosed_singleton.isOpen_compl.mem_nhds (OnePoint.infty_ne_coe x),
        fun h ↦ h rfl⟩

/-- A countable first-countable second factor preserves pseudoradiality of well-based spaces. -/
theorem plank [WellBased X] [Countable Y] [FirstCountableTopology Y] :
    Pseudo (X × Y) := by
  have : Pseudo X := by have := radial (X := X); exact pseudo_radial
  have : Pseudo Y := pseudo_seq
  refine ⟨fun A h ↦ isClosed_of_closure_subset fun ⟨x, y⟩ hx ↦ ?_⟩
  by_cases hc : (𝓝 x).IsCountablyGenerated
  · have hc' : (𝓝 (x, y)).IsCountablyGenerated := by rw [nhds_prod_eq]; infer_instance
    obtain ⟨S, _, _, _, hs, ht⟩ := (based_countable _).radial hx
    exact h S hs _ ht
  by_contra he
  let V := ((Prod.mk x) ⁻¹' A)ᶜ
  have hv : V ∈ 𝓝 y :=
    (Pseudo.out _ (h.preimage (continuous_const.prodMk continuous_id))).isOpen_compl.mem_nhds he
  let U : V → Set X := fun v ↦ ((fun z ↦ (z, v.val)) ⁻¹' A)ᶜ
  have hu (v : V) : U v ∈ 𝓝 x :=
    (Pseudo.out _ (h.preimage (continuous_id.prodMk continuous_const))).isOpen_compl.mem_nhds
      v.property
  obtain ⟨⟨z, v⟩, ⟨hz, hv'⟩, hzv⟩ :=
    mem_closure_iff_nhds.mp hx _ (prod_mem_nhds (inter (WellBased.out x) hc hu) hv)
  exact mem_iInter.mp hz ⟨v, hv'⟩ hzv

private theorem ordinal_product [WellBased X] :
    Pseudo (X × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have := nat_first
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact (pseudo_iff ((Homeomorph.refl X).prodCongr
    TychonoffPlank.natHomeomorphIio)).mp plank

/-- Pseudoradiality of the full Tychonoff plank. -/
theorem tych : Pseudo (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have := omega
  exact ordinal_product

/-- Pseudoradiality of the Dieudonné plank of cardinality aleph one. -/
theorem dieudonne : Pseudo DieudonnePlankCardinality.AlephOnePlank := by
  have := fort
  exact ordinal_product (X := Fortissimo OmegaOne)

open Cardinal

private theorem mkOmega : #OmegaOne = ℵ₁ := by
  unfold OmegaOne
  rw [mk_toType, Ordinal.card_omega]

private theorem inject_omega (Z : Type) [Uncountable Z] : Nonempty (OmegaOne ↪ Z) := by
  change #OmegaOne ≤ #Z
  rw [mkOmega, aleph_one_le_iff]
  exact aleph0_lt_mk

open RealsCocountablePoint in
/-- Uncountably many real points give a transfinite sequence converging to infinity. -/
theorem pseudo_reals : Pseudo RealsCocountablePoint := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (RealsCocountablePoint.isOpen_iff.mpr ⟨?_, ?_⟩)⟩
  · exact ((pseudo_seq (X := ℝ)).out _ (ha.preimage continuous_ofReal)).isOpen_compl
  · intro hi
    rw [preimage_compl, compl_compl]
    by_contra hc
    have : Uncountable ↥(ofReal ⁻¹' A) := not_countable_iff.mp hc
    obtain ⟨e⟩ := inject_omega ↥(ofReal ⁻¹' A)
    apply hi
    apply ha.mem (f := fun i ↦ ofReal (e i)) (fun i ↦ (e i).property)
    apply tendsto_nhds.mpr
    intro U hu hU
    have he := ((RealsCocountablePoint.isOpen_iff.mp hu).2 hU).preimage
      (Subtype.val_injective.comp e.injective)
    obtain ⟨a, h⟩ := OmegaOne.bddAbove_of_countable he
    exact (eventually_gt_atTop a).mono fun i hi ↦ by_contra fun hn ↦ hi.not_ge (h hn)

open FortissimoCardinalities in
/-- A chain of countable exceptional sets cannot cover aleph two points. -/
theorem fortTwo : ¬WellBased (Fortissimo AlephTwo) := by
  intro h
  have := alephTwo_uncountable
  obtain ⟨e⟩ := inject_omega AlephTwo
  obtain ⟨I, _, _, _, B, hb⟩ := h.out Fortissimo.point
  let C : I → Set AlephTwo := fun i ↦ (Fortissimo.some ⁻¹' B i)ᶜ
  have hc (i) : (C i).Countable := (Fortissimo.mem_nhds_point_iff.mp (hb.mem i)).2
  have hall (x : AlephTwo) : ∃ i, x ∈ C i := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
      (show Fortissimo.point ≠ Fortissimo.some x from fun h ↦ by cases h))
    exact ⟨i, fun hx ↦ hi hx rfl⟩
  choose k hk using fun a ↦ hall (e a)
  have hu : (⋃ a, C (k a)) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := hall x
    obtain ⟨a, ha⟩ : ∃ a, e a ∉ C i := by
      by_contra! hn
      have hc := (hc i).preimage e.injective
      rw [show e ⁻¹' C i = Set.univ from eq_univ_of_forall hn] at hc
      exact not_countable (countable_univ_iff.mp hc)
    refine mem_iUnion.mpr ⟨a, fun h ↦ hi (hb.antitone ?_ h)⟩
    exact le_of_not_ge fun h ↦ ha fun he ↦ hk a (hb.antitone h he)
  have hle : #AlephTwo ≤ ℵ₁ := by
    have hl := mk_iUnion_le fun a ↦ C (k a)
    rw [hu, mk_univ, mkOmega] at hl
    apply hl.trans
    apply le_trans (mul_le_mul_right (show (⨆ a, #(C (k a))) ≤ ℵ₁ from ?_) ℵ₁)
    · exact (mul_eq_self (aleph0_le_aleph _)).le
    · exact ciSup_le' fun a ↦ (mk_le_aleph0_iff.mpr (hc (k a))).trans (aleph0_le_aleph _)
  rw [AlephTwo, mk_toType, Ordinal.card_omega] at hle
  exact (aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 from one_lt_two)).not_ge hle


open DoubleJones in
/-- Copies of the same local base can be used simultaneously at all lifts of a point. -/
theorem screw [WellBased X] (d : DoubleJones.Data X) : WellBased (Space d) := by
  refine ⟨fun p ↦ ?_⟩
  cases p with
  | neg =>
    have h : (𝓝 (Space.neg : Space d)).HasBasis (fun _ : ℤ ↦ True) d.lowerTail := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
        obtain ⟨n, hn⟩ := (d.isOpen_iff.mp ho).2.1 hp
        refine ⟨n, trivial, insert_subset (hv hp) ?_⟩
        exact iUnion₂_subset fun m hm ↦ range_subset_iff.mpr fun x ↦ hv (hn m hm x)
      · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (d.lowerTail_mem_nhds n) hn
    have := h.isCountablyGenerated
    exact based_countable _
  | pos =>
    have h : (𝓝 (Space.pos : Space d)).HasBasis (fun _ : ℤ ↦ True) d.upperTail := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
        obtain ⟨n, hn⟩ := (d.isOpen_iff.mp ho).2.2 hp
        refine ⟨n, trivial, insert_subset (hv hp) ?_⟩
        exact iUnion₂_subset fun m hm ↦ range_subset_iff.mpr fun x ↦ hv (hn m hm x)
      · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (d.upperTail_mem_nhds n) hn
    have := h.isCountablyGenerated
    exact based_countable _
  | point k x =>
    obtain ⟨I, _, _, _, B, hb⟩ := WellBased.out x
    let F := {n | d.chart n x = Space.point k x}
    have hf : F.Finite := (d.finite_fibre (Space.point k x)).preimage
      (f := fun n ↦ Raw.layer n x) (fun _ _ _ _ h ↦ (Raw.layer.inj h).1)
    apply base (fun i ↦ ⋃ n ∈ F, d.chart n '' B i)
    · intro i
      let V := ⋃ n ∈ F, Raw.layer n '' interior (B i)
      have hv : IsOpen V := isOpen_biUnion fun n _ ↦
        Raw.isOpenMap_layer n _ isOpen_interior
      have hx : Space.point k x ∉ d.quotient '' Vᶜ := by
        rintro ⟨z, hz, he⟩
        cases z with
        | neg | pos => cases he
        | layer n y =>
          obtain ⟨_, rfl⟩ := Space.point.inj he
          exact hz (mem_iUnion₂.mpr ⟨n, he, _, mem_interior_iff_mem_nhds.mpr (hb.mem i), rfl⟩)
      refine mem_of_superset ((d.isClosedMap _ hv.isClosed_compl).isOpen_compl.mem_nhds hx) ?_
      intro p hp
      obtain ⟨z, rfl⟩ := d.surjective_quotient p
      have hz : z ∈ V := by_contra fun h ↦ hp ⟨z, h, rfl⟩
      obtain ⟨n, hn, y, hy, rfl⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨n, hn, y, interior_subset hy, rfl⟩
    · intro U hu
      have h : (⋂ n ∈ F, d.chart n ⁻¹' U) ∈ 𝓝 x := by
        apply (biInter_mem hf).mpr
        intro n hn
        apply (d.continuous_chart n).continuousAt.preimage_mem_nhds
        rwa [show d.chart n x = Space.point k x from hn]
      obtain ⟨i, hi⟩ := hb.mem_iff.mp h
      exact ⟨i, iUnion₂_subset fun n hn ↦ image_subset_iff.mpr
        fun y hy ↦ mem_iInter₂.mp (hi hy) n hn⟩
    · exact fun _ _ h ↦ iUnion₂_mono fun _ _ ↦ image_mono (hb.antitone h)

/-- The Tychonoff corkscrew inherits its bases from the deleted plank. -/
theorem corkscrew : WellBased TychonoffCorkscrew.Space := by
  have := deletedT
  exact screw _

/-- Restrict the well-ordered bases after deleting one end. -/
theorem deletedCork : WellBased DeletedTychonoffCorkscrew.Space := by
  have := corkscrew
  exact embedding IsEmbedding.subtypeVal

private theorem countable_closed {A : Set X} (hc : A.Countable) (ha : IsSeqClosed A) :
    ChainClosed A := by
  intro S hne ord hw hs y ht
  have := (hc.mono hs).to_subtype
  obtain ⟨s, hs'⟩ := exists_seq_tendsto (atTop : Filter S)
  exact ha (fun n ↦ hs (s n).property) (ht.comp hs')

open ArensFort in
/-- The power contains a countable nonclosed subset closed under transfinite limits. -/
theorem power : ¬Pseudo NaturalsContinuumPower := by
  classical
  intro h
  have he : Nonempty (Set ArensFort ↪ unitInterval) := by
    change #(Set ArensFort) ≤ #unitInterval
    rw [mk_set, mk_unitInterval, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := he
  let U := Function.invFun e
  have hu : Function.Surjective U := Function.invFun_surjective e.injective
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat ArensFort
  let f : ArensFort → NaturalsContinuumPower := fun x t ↦
    if U t ∈ 𝓝 basePoint ∧ x ∉ U t then c x + 1 else 0
  have hz (x t) (ht : U t ∈ 𝓝 basePoint) : f x t = 0 ↔ x ∈ U t := by
    simp [f, ht]
  have hf : ContinuousAt f basePoint := by
    apply continuousAt_pi.mpr
    intro t
    apply tendsto_const_nhds.congr'
    by_cases ht : U t ∈ 𝓝 basePoint
    · filter_upwards [ht] with x hx
      exact ((hz _ t ht).mpr (mem_of_mem_nhds ht)).trans ((hz _ t ht).mpr hx).symm
    · exact Eventually.of_forall fun x ↦ by simp [f, ht]
  let A := f '' {basePoint}ᶜ
  have ha : ChainClosed A := by
    apply countable_closed ((to_countable _).image f)
    intro s y hs ht
    choose x hx hfx using hs
    have hl : Tendsto (fun n ↦ f (x n)) atTop (𝓝 y) := by
      simp_rw [hfx]
      exact ht
    have hi (t) : ∀ᶠ n in atTop, f (x n) t = y t :=
      ((continuous_apply t).continuousAt.tendsto.comp hl)
        ((isOpen_discrete _).mem_nhds (mem_singleton (y t)))
    by_cases hy : ∀ t, y t = 0
    · exfalso
      apply not_tendsto_basePoint (x := x) hx
      apply tendsto_nhds.mpr
      intro V hv hp
      obtain ⟨t, rfl⟩ := hu V
      exact (hi t).mono fun n hn ↦ (hz _ t (hv.mem_nhds hp)).mp (hn.trans (hy t))
    push Not at hy
    obtain ⟨t, ht⟩ := hy
    have he (n) (hn : f (x n) t = y t) : c (x n) + 1 = y t := by
      unfold f at hn
      split at hn
      · exact hn
      · exact (ht hn.symm).elim
    obtain ⟨m, hm⟩ := (hi t).exists
    have hl' : y = f (x m) := tendsto_nhds_unique_of_eventuallyEq hl tendsto_const_nhds
      ((hi t).mono fun n hn ↦ congrArg f
        (hc (Nat.succ.inj ((he n hn).trans (he m hm).symm))))
    exact ⟨x m, hx m, hl'.symm⟩
  have hp := mem_closure_image hf basePoint_mem_closure_compl
  rw [(h.out A ha).closure_eq] at hp
  obtain ⟨x, hx, he⟩ := hp
  obtain ⟨t, ht⟩ := hu {x}ᶜ
  have hm : U t ∈ 𝓝 basePoint := ht.symm ▸ isClosed_singleton.isOpen_compl.mem_nhds
    (show basePoint ≠ x from Ne.symm hx)
  have hx' := (hz x t hm).mp ((congrFun he t).trans
    ((hz _ t hm).mpr (mem_of_mem_nhds hm)))
  rw [ht] at hx'
  exact hx' rfl

end TopologyByExample.RadialMore
