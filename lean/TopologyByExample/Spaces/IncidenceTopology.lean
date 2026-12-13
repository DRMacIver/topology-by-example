/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceLabels
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A Noetherian topology from a family of translates

The blocks are left translates of a set in a group. A nonempty open set contains
everything outside finitely many blocks and finitely many points. On each block
the open set is either empty or cofinite. Every subset is compact. When distinct
blocks meet finitely and each is infinite, a homeomorphism carries each block
onto a block. Thus the number of blocks through a pair of distinct points,
and the spectrum of all such numbers, are topological invariants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] {S : Set G}

/-- A group point in the incidence topology of a set of labels. -/
@[ext] structure Point (S : Set G) where
  /-- Underlying group element. -/
  val : G

instance [Countable G] : Countable (Point S) :=
  Function.Injective.countable (f := Point.val) fun _ _ ↦ Point.ext

instance [Infinite G] : Infinite (Point S) :=
  Infinite.of_injective (fun g : G ↦ (⟨g⟩ : Point S)) fun _ _ ↦ congrArg Point.val

/-- A block is a left translate of the label set. -/
def block (S : Set G) (g : G) := {x : Point S | g⁻¹ * x.val ∈ S}

/-- Covered by finitely many blocks and finitely many points. -/
def Small (A : Set (Point S)) : Prop :=
  ∃ I : Set G, I.Finite ∧ (A \ ⋃ i ∈ I, block S i).Finite

private theorem small_finite {A : Set (Point S)} (ha : A.Finite) : Small A :=
  ⟨∅, finite_empty, ha.subset sdiff_subset⟩

private theorem Small.subset {A B : Set (Point S)} (ha : Small A) (h : B ⊆ A) : Small B := by
  obtain ⟨I, hI, hf⟩ := ha
  exact ⟨I, hI, hf.subset fun _ hx ↦ ⟨h hx.1, hx.2⟩⟩

private theorem Small.union {A B : Set (Point S)} (ha : Small A) (hb : Small B) :
    Small (A ∪ B) := by
  obtain ⟨I, hI, hf⟩ := ha
  obtain ⟨J, hJ, hg⟩ := hb
  refine ⟨I ∪ J, hI.union hJ, (hf.union hg).subset ?_⟩
  intro x hx
  rcases hx.1 with h | h
  · exact Or.inl ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) he)⟩
  · exact Or.inr ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl) he)⟩

instance : TopologicalSpace (Point S) where
  IsOpen U := (U.Nonempty → Small Uᶜ) ∧
    ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite
  isOpen_univ := by simp [small_finite]
  isOpen_inter A B ha hb := by
    constructor
    · rintro ⟨x, hx, hy⟩
      rw [compl_inter]
      exact (ha.1 ⟨x, hx⟩).union (hb.1 ⟨x, hy⟩)
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (ha.2 i x hx h).union (hb.2 i x hy h)
  isOpen_sUnion s hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset
        (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Opens have small complement unless empty, and leave finite remainders in blocks they meet. -/
theorem isOpen_iff {U : Set (Point S)} :
    IsOpen U ↔ (U.Nonempty → Small Uᶜ) ∧
      ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite := Iff.rfl

instance : T1Space (Point S) where
  t1 x := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff, compl_compl]
    exact ⟨fun _ ↦ small_finite (finite_singleton _), fun _ _ _ _ ↦ by
      rw [sdiff_compl]; exact (finite_singleton _).subset inter_subset_right⟩

private theorem compact_of_punctures (A : Set (Point S))
    (h : ∀ x ∈ A, ∀ U : Set (Point S), IsOpen U → x ∈ U → IsCompact (A \ U)) :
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

private theorem compact_small {A : Set (Point S)} (h : Small A) : IsCompact A := by
  obtain ⟨I, hI, hf⟩ := h
  have hu : IsCompact (⋃ i ∈ I, A ∩ block S i) := by
    refine hI.isCompact_biUnion fun i _ ↦ compact_of_punctures _ ?_
    rintro x ⟨-, hx⟩ U ho hu
    apply Set.Finite.isCompact
    exact ((isOpen_iff.mp ho).2 i x hu hx).subset (fun _ h ↦ ⟨h.1.2, h.2⟩)
  convert hf.isCompact.union hu using 1
  rw [← inter_iUnion₂]
  exact (sdiff_union_inter _ _).symm

/-- Every subset of an incidence space is compact. -/
theorem noetherian : NoetherianSpace (Point S) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures A ?_
  intro x hx U ho hu
  exact compact_small (((isOpen_iff.mp ho).1 ⟨x, hu⟩).subset (fun _ h ↦ h.2))

private theorem Small.finite_of_inter {A B : Set (Point S)} (ha : Small A)
    (h : ∀ i, (B ∩ block S i).Finite) : (B ∩ A).Finite := by
  obtain ⟨I, hI, hf⟩ := ha
  refine (hf.union (hI.biUnion (fun i _ ↦ h i))).subset ?_
  rintro x ⟨hx, hx'⟩
  by_cases h : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨hx', h⟩

/-- Every conjugacy class in the group is finite. -/
def FC (G : Type*) [Group G] : Prop := ∀ g : G, (range fun x : G ↦ x⁻¹ * g * x).Finite

/-- In a commutative group all conjugacy classes are singletons. -/
theorem fc_comm (G : Type*) [CommGroup G] : FC G := by
  intro g
  refine (finite_singleton g).subset ?_
  rintro _ ⟨x, rfl⟩
  simp [mul_comm _ g, mul_assoc]

private theorem block_inf (h : Labels S) (i : G) : (block S i).Infinite := by
  intro hf
  apply h.infinite
  exact (hf.image (fun x ↦ i⁻¹ * x.val)).subset fun x hx ↦
    ⟨⟨i * x⟩, by simpa [block] using hx, by simp⟩

private theorem block_inter (h : Labels S) (hc : FC G) {i j : G} (hne : i ≠ j) :
    (block S i ∩ block S j).Finite := by
  let d := j⁻¹ * i
  have hd : d ≠ 1 := by simp [d, inv_mul_eq_one, Ne.symm hne]
  have hf : (⋃ e ∈ range (fun x : G ↦ x⁻¹ * d * x), pairs S e).Finite := by
    apply (hc d).biUnion
    rintro _ ⟨x, rfl⟩
    apply h.finite
    intro he
    apply hd
    have := congrArg (fun t ↦ x * t * x⁻¹) he
    simpa [mul_assoc] using this
  apply (hf.image (fun x ↦ (⟨i * x⟩ : Point S))).subset
  rintro x ⟨hi, hj⟩
  let u := i⁻¹ * x.val
  refine ⟨u, mem_iUnion₂.mpr ⟨u⁻¹ * d * u, mem_range_self u, hi, ?_⟩, ?_⟩
  · change j⁻¹ * x.val ∈ S at hj
    rw [← mul_assoc, mul_inv_cancel_left]
    simpa [u, d, mul_assoc] using hj
  · simp [u]

variable [Infinite G]

private theorem not_small (h : Labels S) (hc : FC G) : ¬ Small (univ : Set (Point S)) := by
  rintro ⟨I, hI, hf⟩
  obtain ⟨g, hg⟩ := hI.exists_notMem
  apply block_inf h g
  have hi : (⋃ i ∈ I, block S g ∩ block S i).Finite :=
    hI.biUnion fun i hi ↦ block_inter h hc (fun he ↦ hg (he.symm ▸ hi))
  apply (hf.union hi).subset
  intro x hx
  by_cases hm : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp hm
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨trivial, hm⟩

/-- Nonempty opens intersect because the whole group cannot be covered by
finitely many blocks and points. -/
theorem hyperconnected (h : Labels S) (hc : FC G) : PreirreducibleSpace (Point S) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    by_contra hn
    apply not_small h hc
    refine (((isOpen_iff.mp hu).1 ⟨x, hx⟩).union ((isOpen_iff.mp hv).1 ⟨y, hy⟩)).subset ?_
    intro z _
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

omit [Infinite G] in
private theorem block_small (i : G) : Small (block S i) := by
  refine ⟨{i}, finite_singleton _, ?_⟩
  simp

omit [Infinite G] in
private theorem block_closed (h : Labels S) (hc : FC G) (i : G) :
    IsClosed (block S i) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_compl]
  refine ⟨fun _ ↦ block_small _, fun j x hx hx' ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter h hc (by rintro rfl; exact hx hx')

omit [Infinite G] in
private theorem whole {A : Set (Point S)} (ha : IsClosed A) {i : G}
    (hi : (A ∩ block S i).Infinite) : block S i ⊆ A := by
  intro x hx
  by_contra he
  apply hi
  have ht := (isOpen_iff.mp ha.isOpen_compl).2 i x he hx
  rwa [sdiff_compl, inter_comm] at ht

variable {T : Set G}

/-- A homeomorphism between incidence spaces carries each block onto a block. -/
theorem map_block_between (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (i : G) : ∃ j : G, f '' block S i = block T j := by
  let A := f '' block S i
  have ha : IsClosed A := f.isClosedMap _ (block_closed h hc i)
  have hi : A.Infinite := (block_inf h i).image f.injective.injOn
  have hn : Aᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    have hs : block S i = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨y, hy, hy'⟩ := (show f x ∈ A from he.symm ▸ trivial)
      exact f.injective hy' ▸ hy
    exact not_small h hc (hs ▸ block_small i)
  have hs : Small A := by simpa using (isOpen_iff.mp ha.isOpen_compl).1 hn
  have hex : ∃ j, (A ∩ block T j).Infinite := by
    by_contra! hh
    exact hi (by simpa using hs.finite_of_inter (B := A) hh)
  obtain ⟨j, hj⟩ := hex
  have hsub := whole ha hj
  refine ⟨j, Subset.antisymm ?_ hsub⟩
  apply image_subset_iff.mpr
  apply whole ((block_closed ht hc j).preimage f.continuous)
  intro hfin
  apply hj
  refine (hfin.image f).subset ?_
  rintro y ⟨⟨z, hz, rfl⟩, hy⟩
  exact ⟨z, ⟨hy, hz⟩, rfl⟩

/-- Homeomorphisms permute the blocks. -/
theorem map_block (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (i : G) :
    ∃ j : G, f '' block S i = block S j :=
  map_block_between h h hc f i

omit [Infinite G] in
/-- Different blocks are indexed by different elements. -/
theorem block_injective (h : Labels S) (hc : FC G) : Function.Injective (block S) := by
  intro i j he
  by_contra hn
  apply block_inf h i
  simpa [← he] using block_inter h hc hn

omit [Infinite G] in
/-- Left multiplication preserves incidence opens. -/
theorem continuous_left (a : G) :
    Continuous (fun x : Point S ↦ (⟨a * x.val⟩ : Point S)) := by
  let f := fun x : Point S ↦ (⟨a * x.val⟩ : Point S)
  have hf : Function.Injective f := fun _ _ he ↦ Point.ext (mul_left_cancel (congrArg Point.val he))
  have he (x : Point S) (i : G) : f x ∈ block S (a * i) ↔ x ∈ block S i := by
    simp [f, block, mul_assoc]
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro ⟨x, hx⟩
    obtain ⟨I, hI, hfin⟩ := (isOpen_iff.mp hu).1 ⟨f x, hx⟩
    refine ⟨(fun i ↦ a⁻¹ * i) '' I, hI.image _, (hfin.preimage hf.injOn).subset ?_⟩
    rintro y ⟨hy, hy'⟩
    refine ⟨hy, fun h ↦ hy' ?_⟩
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, (he _ _).mp (by simpa using h)⟩
  · intro i x hx hi
    have hfin := (isOpen_iff.mp hu).2 (a * i) (f x) hx ((he x i).mpr hi)
    exact (hfin.preimage hf.injOn).subset fun y hy ↦ ⟨(he y i).mpr hy.1, hy.2⟩

/-- Left multiplication by any group element is a homeomorphism. -/
def left (S : Set G) (a : G) : Point S ≃ₜ Point S where
  toFun x := ⟨a * x.val⟩
  invFun x := ⟨a⁻¹ * x.val⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_left _
  continuous_invFun := continuous_left _

omit [Infinite G] in
/-- Left translations act transitively. -/
theorem homogeneous : HomogeneousSpace (Point S) where
  out x y := ⟨left S (y.val * x.val⁻¹), Point.ext (by simp [left, mul_assoc])⟩

private def shared (x y : Point S) := {i | x ∈ block S i ∧ y ∈ block S i}

omit [Infinite G] in
private theorem shared_count (x y : Point S) :
    (shared x y).ncard = (pairs S (x.val⁻¹ * y.val)).ncard := by
  refine ncard_congr (fun i _ ↦ i⁻¹ * x.val) (fun i hi ↦ ⟨hi.1, ?_⟩) ?_ ?_
  · simpa [mul_assoc] using (show i⁻¹ * y.val ∈ S from hi.2)
  · intro i j _ _ h
    exact inv_injective (mul_right_cancel h)
  · intro u hu
    refine ⟨x.val * u⁻¹, ⟨?_, ?_⟩, ?_⟩
    · simpa [block, mul_assoc] using hu.1
    · simpa [block, mul_assoc] using hu.2
    · simp [mul_assoc]

/-- The multiplicity of a difference counts the blocks through the corresponding pair
of points. It is preserved even when the two label sets differ. -/
theorem pair_count_eq (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (x y : Point S) :
    (pairs S (x.val⁻¹ * y.val)).ncard = (pairs T ((f x).val⁻¹ * (f y).val)).ncard := by
  rw [← shared_count, ← shared_count]
  choose p hp using map_block_between h ht hc f
  have mem (i) (x) : f x ∈ block T (p i) ↔ x ∈ block S i := by
    rw [← hp]; simp
  refine ncard_congr (fun i _ ↦ p i) (fun i hi ↦
    ⟨(mem i x).mpr hi.1, (mem i y).mpr hi.2⟩) ?_ ?_
  · intro i j _ _ he
    apply block_injective h hc
    exact f.injective.image_injective (by rw [hp, hp, he])
  · intro j hj
    obtain ⟨i, hi⟩ := map_block_between ht h hc f.symm j
    have he : p i = j := by
      apply block_injective ht hc
      rw [← hp, ← hi, image_image]
      simp
    subst j
    exact ⟨i, ⟨(mem i x).mp hj.1, (mem i y).mp hj.2⟩, rfl⟩

private theorem spectrum_subset (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} ⊆
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} := by
  rintro k ⟨d, hd, rfl⟩
  refine ⟨(e ⟨1⟩).val⁻¹ * (e ⟨d⟩).val, ?_, ?_⟩
  · intro he
    exact hd (congrArg Point.val (e.injective (Point.ext (inv_mul_eq_one.mp he))).symm)
  · simpa using (pair_count_eq hs ht hc e ⟨1⟩ ⟨d⟩).symm

/-- The spectrum of label multiplicities of nonidentity differences is a topological
invariant of the incidence space. -/
theorem spectrum_eq (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} =
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} :=
  Subset.antisymm (spectrum_subset hs ht hc e) (spectrum_subset ht hs hc e.symm)

/-- A homeomorphism preserves right differences up to inversion. -/
theorem preserves (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (x y : Point S) :
    (f x).val⁻¹ * (f y).val = x.val⁻¹ * y.val ∨
      (f x).val⁻¹ * (f y).val = (x.val⁻¹ * y.val)⁻¹ := by
  by_cases he : x = y
  · simp [he]
  have hn : (f x).val ≠ (f y).val := fun h ↦ he (f.injective (Point.ext h))
  have hn' : x.val ≠ y.val := fun h ↦ he (Point.ext h)
  apply h.distinguish _ (by simp [inv_mul_eq_one, hn]) _ (by simp [inv_mul_eq_one, hn'])
  exact (pair_count_eq h h hc f x y).symm

end TopologyByExample.Spaces.Incidence
