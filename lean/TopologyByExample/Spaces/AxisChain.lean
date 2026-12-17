/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.BlockChain
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A nonseparable Noetherian topology from a chain of subgroups

Declare the blocks and the singletons closed. Also declare closed every left
coset of a subgroup in the chain that contains an entire block. Every countable
set lies in such a coset, so on an uncountable group no countable set is dense.

On each block the topology is cofinite. In a coset, the complement of a basic
neighbourhood is covered by finitely many blocks, points and cosets of strictly
lower levels. Induction gives compactness of every subset. The same descent
shows that the blocks are the minimal infinite irreducible closed subsets.
Thus the homeomorphisms are precisely the left translations.

This file adapts AxisCompact and David R. MacIver's IncidenceTopology. It was
written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.AxisChain

variable {G : Type} [Group G] {D : BlockData G} {α : Type} [LinearOrder α] [WellFoundedLT α]

/-- The underlying group with the chain topology. -/
def Point (_L : BlockChain D α) := G

variable (L : BlockChain D α)

/-- A point indexed by the given group element. -/
abbrev pt (x : G) : Point L := x

/-- Read the group element indexing a point. -/
abbrev val (x : Point L) : G := x

instance [Uncountable G] : Uncountable (Point L) := inferInstanceAs (Uncountable G)

/-- A block of the given system. -/
abbrev block (i : D.blocks) : Set (Point L) := i.val

/-- A left coset at level a. -/
def coset (a : α) (g : G) : Set (Point L) := {x | g⁻¹ * val L x ∈ L.H a}

/-- Closed subbasic sets. Only cosets containing a block are needed. -/
def Piece (P : Set (Point L)) : Prop :=
  P.Finite ∨ (∃ i, P = block L i) ∨
    ∃ a g, P = coset L a g ∧ ∃ i, block L i ⊆ P

/-- A neighbourhood of a point excludes at most finitely many subbasic sets
missing that point. -/
def LocalCover (U : Set (Point L)) : Prop :=
  ∀ x ∈ U, ∃ F : Set (Set (Point L)), F.Finite ∧
    (∀ P ∈ F, Piece L P ∧ x ∉ P) ∧ Uᶜ ⊆ ⋃₀ F

instance : TopologicalSpace (Point L) where
  IsOpen := LocalCover L
  isOpen_univ := by
    intro x _
    exact ⟨∅, finite_empty, by simp, by simp⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨hx, hy⟩
    obtain ⟨F, hf, hF, hs⟩ := hu x hx
    obtain ⟨K, hk, hK, ht⟩ := hv x hy
    refine ⟨F ∪ K, hf.union hk, fun P hp ↦ hp.elim (hF P) (hK P), ?_⟩
    rw [compl_inter, sUnion_union]
    exact union_subset_union hs ht
  isOpen_sUnion S hs := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨F, hf, hF, hsub⟩ := hs U hu x hx
    exact ⟨F, hf, hF, (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hsub⟩

private theorem open_iff {U : Set (Point L)} : IsOpen U ↔ LocalCover L U := Iff.rfl

private theorem closed_piece {P : Set (Point L)} (hp : Piece L P) : IsClosed P := by
  rw [← isOpen_compl_iff, open_iff]
  intro x hx
  refine ⟨{P}, finite_singleton _, ?_, by simp⟩
  rintro _ rfl
  exact ⟨hp, hx⟩

instance : T1Space (Point L) where
  t1 _ := closed_piece L (.inl (finite_singleton _))

private theorem piece_countable {P : Set (Point L)} (hp : Piece L P) : P.Countable := by
  rcases hp with h | ⟨i, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact h.countable
  · exact D.count _ i.property
  · exact (L.count a).preimage (f := fun x : Point L ↦ g⁻¹ * val L x)
      (fun x y he ↦ show val L x = val L y from mul_left_cancel he)

/-- Every proper closed set lies in a countable union of countable sets. -/
theorem closed_countable {A : Set (Point L)} (hc : IsClosed A) (hn : A ≠ univ) :
    A.Countable := by
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hn
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hc.isOpen_compl x hx
  rw [compl_compl] at hs
  exact (hf.countable.sUnion fun P hp ↦ piece_countable L (hF P hp).1).mono hs

private theorem block_inf (i : D.blocks) : (block L i).Infinite := D.inf _ i.property

private theorem block_inter {i j : D.blocks} (h : i ≠ j) :
    (block L i ∩ block L j).Finite :=
  D.inter _ i.property _ j.property fun he ↦ h (Subtype.ext he)

private theorem finite_on_block (i : D.blocks) {P : Set (Point L)} (hp : Piece L P)
    {x : Point L} (hx : x ∈ block L i) (hn : x ∉ P) : (block L i ∩ P).Finite := by
  rcases hp with h | ⟨j, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact h.subset inter_subset_right
  · exact block_inter L (fun he ↦ hn (he ▸ hx))
  · rcases L.trace a g _ i.property with hf | hs
    · exact hf.finite
    · exact (hn (hs hx)).elim

private theorem finite_remainder (i : D.blocks) {U : Set (Point L)} (hu : IsOpen U)
    {x : Point L} (hx : x ∈ block L i) (hxU : x ∈ U) : (block L i \ U).Finite := by
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu x hxU
  have hi : (⋃ P ∈ F, block L i ∩ P).Finite :=
    hf.biUnion fun P hp ↦ finite_on_block L i (hF P hp).1 hx (hF P hp).2
  apply hi.subset
  intro y hy
  obtain ⟨P, hp, hyp⟩ := hs hy.2
  exact mem_iUnion₂.mpr ⟨P, hp, hy.1, hyp⟩

private theorem nested {a b : α} {g k : G} (hab : a ≤ b)
    {z : Point L} (hz : z ∈ coset L a g) (hz' : z ∈ coset L b k) :
    coset L a g ⊆ coset L b k := by
  intro y hy
  have hm := (L.H b).mul_mem (show k⁻¹ * val L z ∈ L.H b from hz')
    (L.mono hab ((L.H a).mul_mem ((L.H a).inv_mem
      (show g⁻¹ * val L z ∈ L.H a from hz)) (show g⁻¹ * val L y ∈ L.H a from hy)))
  change k⁻¹ * val L y ∈ L.H b
  simpa [mul_assoc] using hm

private theorem compact_of_punctures (A : Set (Point L))
    (h : ∀ x ∈ A, ∀ U : Set (Point L), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_in_block {A : Set (Point L)} {i : D.blocks} (hs : A ⊆ block L i) :
    IsCompact A := by
  refine compact_of_punctures L A fun x hx U hu hxU ↦ ?_
  exact ((finite_remainder L i hu (hs hx) hxU).subset (sdiff_subset_sdiff_left hs)).isCompact

private theorem compact_by_pieces (A : Set (Point L))
    (h : ∀ x ∈ A, ∀ P, Piece L P → x ∉ P → ∀ B ⊆ A ∩ P, IsCompact B) :
    IsCompact A := by
  refine compact_of_punctures L A fun x hx U hu hxU ↦ ?_
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu x hxU
  have hsub : A \ U ⊆ ⋃ P ∈ F, P := by
    intro y hy
    obtain ⟨P, hp, hpy⟩ := hs hy.2
    exact mem_iUnion₂.mpr ⟨P, hp, hpy⟩
  rw [← inter_eq_self_of_subset_left hsub, inter_iUnion₂]
  exact hf.isCompact_biUnion fun P hp ↦ h x hx P (hF P hp).1 (hF P hp).2 _
    (inter_subset_inter_left _ sdiff_subset)

private theorem compact_in_coset (a : α) :
    ∀ g : G, ∀ A ⊆ coset L a g, IsCompact A := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro g A hs
    apply compact_by_pieces L
    intro x hx P hp hn B hb
    rcases hp with h | ⟨i, rfl⟩ | ⟨b, k, rfl, _⟩
    · exact (h.subset (hb.trans inter_subset_right)).isCompact
    · exact compact_in_block L (hb.trans inter_subset_right)
    · rcases B.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
      · exact isCompact_empty
      have hlt : b < a := lt_of_not_ge fun hle ↦
        hn (nested L hle (hs (hb hz).1) (hb hz).2 (hs hx))
      exact ih b hlt k B (hb.trans inter_subset_right)

instance : NoetherianSpace (Point L) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_by_pieces L A ?_
  intro x _ P hp _ B hb
  rcases hp with h | ⟨i, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact (h.subset (hb.trans inter_subset_right)).isCompact
  · exact compact_in_block L (hb.trans inter_subset_right)
  · exact compact_in_coset L a g B (hb.trans inter_subset_right)

/-- No infinite Noetherian space is Hausdorff. -/
theorem notT2Y : ¬ T2Space (Point L) := by
  intro ht
  obtain ⟨B, hB⟩ := D.nonempty
  have : Finite (Point L) := NoetherianSpace.finite
  exact block_inf L ⟨B, hB⟩ (Set.toFinite _)

private def mul (a : G) (x : Point L) := pt L (a * val L x)

private theorem piece_mul (a : G) {P : Set (Point L)} (hp : Piece L P) :
    Piece L (mul L a '' P) := by
  rcases hp with h | ⟨i, rfl⟩ | ⟨b, g, rfl, i, hi⟩
  · exact Or.inl (h.image _)
  · exact Or.inr (Or.inl ⟨⟨_, D.left a _ i.property⟩, rfl⟩)
  · refine Or.inr (Or.inr ⟨b, a * g, ?_, ⟨_, D.left a _ i.property⟩, image_mono hi⟩)
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change (a * g)⁻¹ * (a * val L x) ∈ L.H b
      simpa [mul_assoc] using (show g⁻¹ * val L x ∈ L.H b from hx)
    · intro hy
      refine ⟨mul L a⁻¹ y, ?_, mul_inv_cancel_left a (val L y)⟩
      change g⁻¹ * (a⁻¹ * val L y) ∈ L.H b
      simpa [mul_assoc] using (show (a * g)⁻¹ * val L y ∈ L.H b from hy)

/-- Left multiplication respects the closed subbasic sets. -/
theorem cont (a : G) : Continuous (fun x : Point L ↦ pt L (a * val L x)) := by
  change Continuous (mul L a)
  refine continuous_def.mpr fun U hu ↦ (open_iff L).mpr ?_
  intro x hx
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu (mul L a x) hx
  refine ⟨(mul L a⁻¹ '' ·) '' F, hf.image _, ?_, ?_⟩
  · rintro _ ⟨P, hp, rfl⟩
    refine ⟨piece_mul L _ (hF P hp).1, ?_⟩
    rintro ⟨y, hy, rfl⟩
    apply (hF P hp).2
    rwa [show mul L a (mul L a⁻¹ y) = y from mul_inv_cancel_left a (val L y)]
  · intro y hy
    obtain ⟨P, hp, hpy⟩ := hs (show mul L a y ∈ Uᶜ from hy)
    exact ⟨_, mem_image_of_mem _ hp, mul L a y, hpy, inv_mul_cancel_left a (val L y)⟩

/-- Left multiplication acts by homeomorphisms. -/
def leftY (a : G) : Point L ≃ₜ Point L where
  toFun x := pt L (a * val L x)
  invFun x := pt L (a⁻¹ * val L x)
  left_inv x := inv_mul_cancel_left a (val L x)
  right_inv x := mul_inv_cancel_left a (val L x)
  continuous_toFun := cont L _
  continuous_invFun := cont L _

private theorem block_closed (i : D.blocks) : IsClosed (block L i) :=
  closed_piece L (.inr (.inl ⟨i, rfl⟩))

private theorem block_irreducible (i : D.blocks) : IsIrreducible (block L i) := by
  refine ⟨(block_inf L i).nonempty, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  by_contra hn
  apply block_inf L i
  refine ((finite_remainder L i hu hx hx').union
    (finite_remainder L i hv hy hy')).subset ?_
  intro z hz
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ hn ⟨z, hz, h, h'⟩⟩
  exact Or.inl ⟨hz, h⟩

private theorem contains_block {A : Set (Point L)} (hc : IsClosed A) (hn : A ≠ univ)
    (hi : A.Infinite) (hr : IsIrreducible A) : ∃ i, block L i ⊆ A := by
  classical
  by_contra h
  have step (x : Point L) (hx : x ∉ A) :
      ∃ a g, A ⊆ coset L a g ∧ x ∉ coset L a g ∧ ∃ i, block L i ⊆ coset L a g := by
    obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hc.isOpen_compl x hx
    rw [compl_compl] at hs
    obtain ⟨P, hp, hsub⟩ := isIrreducible_iff_sUnion_isClosed.mp hr hf.toFinset
      (fun _ hp ↦ closed_piece L (hF _ (hf.mem_toFinset.mp hp)).1)
      (by rwa [hf.coe_toFinset])
    obtain ⟨hP, hxp⟩ := hF P (hf.mem_toFinset.mp hp)
    rcases hP with hfin | ⟨i, rfl⟩ | ⟨a, g, rfl, i, hi⟩
    · exact (hi (hfin.subset hsub)).elim
    · exfalso
      refine h ⟨i, fun y hy ↦ ?_⟩
      by_contra hy'
      have hf := finite_remainder L i hc.isOpen_compl hy hy'
      rw [sdiff_compl] at hf
      exact hi (hf.subset fun z hz ↦ ⟨hsub hz, hz⟩)
    · exact ⟨a, g, hsub, hxp, i, hi⟩
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hn
  obtain ⟨a, g, hs, _, hbloc⟩ := step x hx
  obtain ⟨b, ⟨k, hk, i, hi⟩, hmin⟩ := wellFounded_lt.has_min
    {b | ∃ k, A ⊆ coset L b k ∧ ∃ i, block L i ⊆ coset L b k} ⟨a, g, hs, hbloc⟩
  obtain ⟨z, hz⟩ := hr.1
  have eq : coset L b k ⊆ A := by
    intro y hy
    by_contra hy'
    obtain ⟨c, u, hu, hn, hc⟩ := step y hy'
    have hle : b ≤ c := le_of_not_gt (hmin c ⟨u, hu, hc⟩)
    exact hn (nested L hle (hk hz) (hu hz) hy)
  exact h ⟨i, hi.trans eq⟩

variable [Uncountable G]

instance : PreirreducibleSpace (Point L) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have hU := closed_countable L hu.isClosed_compl (fun h ↦
      (show x ∈ Uᶜ from h.symm ▸ mem_univ x) hx)
    have hV := closed_countable L hv.isClosed_compl (fun h ↦
      (show y ∈ Vᶜ from h.symm ▸ mem_univ y) hy)
    by_contra hn
    apply not_countable_univ (α := Point L)
    refine (hU.union hV).mono fun z _ ↦ ?_
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

/-- Every countable set together with one block fits inside a proper closed coset. -/
theorem notSeparable : ¬ SeparableSpace (Point L) := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨B, hb⟩ := D.nonempty
  obtain ⟨a, hsub⟩ := L.cover (A ∪ B) (ha.union (D.count B hb))
  have he (x : Point L) : x ∈ coset L a 1 ↔ val L x ∈ L.H a := by simp [coset]
  have hc : Piece L (coset L a 1) :=
    .inr (.inr ⟨a, 1, rfl, ⟨B, hb⟩, fun x hx ↦ (he x).mpr (hsub (Or.inr hx))⟩)
  have hs : A ⊆ coset L a 1 := fun x hx ↦ (he x).mpr (hsub (Or.inl hx))
  exact not_countable_univ (α := Point L) ((piece_countable L hc).mono
    fun x _ ↦ closure_minimal hs (closed_piece L hc) (hd x))

private theorem image_block (e : Point L ≃ₜ Point L) (B : Set G) (hB : B ∈ D.blocks) :
    (e.toEquiv : Equiv.Perm G) '' B ∈ D.blocks := by
  let i : D.blocks := ⟨B, hB⟩
  have hc : (e '' block L i).Countable :=
    (show (block L i).Countable from D.count _ hB).image e
  obtain ⟨j, hj⟩ := contains_block L (e.isClosedMap _ (block_closed L i))
    (fun he ↦ not_countable_univ (he ▸ hc)) ((block_inf L i).image e.injective.injOn)
    ((block_irreducible L i).image e e.continuous.continuousOn)
  have eq : e '' block L i = block L j := by
    refine Subset.antisymm ?_ hj
    rintro _ ⟨x, hx, rfl⟩
    by_contra hn
    have hf := finite_remainder L i ((block_closed L j).isOpen_compl.preimage e.continuous) hx hn
    apply block_inf L j
    apply (hf.image e).subset
    intro z hz
    obtain ⟨y, hy, rfl⟩ := hj hz
    exact ⟨y, ⟨hy, fun h ↦ h hz⟩, rfl⟩
  have he : (e.toEquiv : Equiv.Perm G) '' B = j.val := eq
  exact he.symm ▸ j.property

/-- Every homeomorphism preserves the block system, so is a left translation. -/
theorem shiftY (e : Point L ≃ₜ Point L) :
    ∃ a : G, ∀ x, e x = pt L (a * val L x) := by
  let f : Equiv.Perm G := e.toEquiv
  apply D.rigid f
  intro B
  refine ⟨image_block L e B, fun h ↦ ?_⟩
  have hh : f.symm '' (f '' B) ∈ D.blocks := image_block L e.symm _ h
  rwa [Equiv.symm_image_image] at hh

/-- There is a unique translation taking any given point to any other. -/
theorem sharpY : UniquelyHomogeneousSpace (Point L) where
  out x y := by
    let a := val L y * (val L x)⁻¹
    have ha : a * val L x = val L y := inv_mul_cancel_right _ _
    refine ⟨leftY L a, ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := shiftY L f
    have he : b * val L x = val L y := (hb x).symm.trans hf
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

end TopologyByExample.Spaces.Incidence.AxisChain
