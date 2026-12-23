/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderTree
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RetractGames
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationVariants
public import Mathlib.Topology.Compactness.SigmaCompact
import all TopologyByExample.Theorems.PointGames

/-!
# Extensions by uncountably many copies of a space

The co-countable extension of a space `X` by a space `N` adds to `X` uncountably many clopen copies
of `N` for each point of `X`, and uncountably many further ones. A neighbourhood of a point `x` of
`X` contains all but countably many of the further copies and of the copies that belong to the
points of some neighbourhood of `x`.

Every compact set meets only finitely many copies. So the compact subsets are unions of a compact
subset of `X` and compact subsets of finitely many copies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open LadderTree (I)

universe u v

/-- The points of `X` together with uncountably many copies of `N` for each point of `X` and
uncountably many further copies of `N`. -/
inductive CocountableExtension (X : Type u) (N : Type v) : Type (max u v)
  /-- A point of `X`. -/
  | base (x : X)
  /-- A point of a copy of `N`. -/
  | copy (j : Option X × I) (n : N)

namespace CocountableExtension

variable {X : Type u} {N : Type v}

/-- The indices of the copies of `N`. -/
abbrev Index (X : Type u) := Option X × I

/-- The further copies and the copies that belong to the points of a set. -/
def over (W : Set X) : Set (Index X) := {j | ∀ x, j.1 = some x → x ∈ W}

@[simp] theorem mem_over_none {W : Set X} {a : I} : ((none, a) : Index X) ∈ over W := by
  simp [over]

@[simp] theorem mem_over_some {W : Set X} {x : X} {a : I} :
    ((some x, a) : Index X) ∈ over W ↔ x ∈ W := by
  simp [over]

theorem over_mono {V W : Set X} (h : V ⊆ W) : over V ⊆ over W := fun _ hj x hx ↦ h (hj x hx)

theorem not_countable_univ : ¬(univ : Set I).Countable := fun h ↦ by
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable h
  exact lt_irrefl b (hb (mem_univ b))

/-- A countable set of indices contains only countably many indices of further copies. -/
theorem countable_slice {S : Set (Index X)} (h : S.Countable) (o : Option X) :
    {a | (o, a) ∈ S}.Countable :=
  h.preimage (f := fun a : I ↦ (o, a)) fun _ _ h ↦ congrArg Prod.snd h

/-- The indices of the copies not contained in a set. -/
def missed (U : Set (CocountableExtension X N)) : Set (Index X) := {j | ∃ n, copy j n ∉ U}

theorem missed_mono {U V : Set (CocountableExtension X N)} (h : U ⊆ V) : missed V ⊆ missed U :=
  fun _ ⟨n, hn⟩ ↦ ⟨n, fun hU ↦ hn (h hU)⟩

theorem missed_inter (U V : Set (CocountableExtension X N)) :
    missed (U ∩ V) = missed U ∪ missed V := by
  ext j
  simp only [missed, mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union, exists_or]

variable [TopologicalSpace X]

/-- A set of indices that may be omitted by a neighbourhood of a point of `X`. -/
def Thin (x : X) (J : Set (Index X)) : Prop :=
  ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (J ∩ over W).Countable

theorem Thin.mono {x : X} {J K : Set (Index X)} (h : Thin x K) (hJ : J ⊆ K) : Thin x J := by
  obtain ⟨W, hW, hx, hc⟩ := h
  exact ⟨W, hW, hx, hc.mono (inter_subset_inter_left _ hJ)⟩

theorem Thin.union {x : X} {J K : Set (Index X)} (h : Thin x J) (k : Thin x K) :
    Thin x (J ∪ K) := by
  obtain ⟨W, hW, hx, hc⟩ := h
  obtain ⟨V, hV, hx', hc'⟩ := k
  refine ⟨W ∩ V, hW.inter hV, ⟨hx, hx'⟩, (hc.union hc').mono ?_⟩
  rintro j ⟨h | h, ho⟩
  · exact Or.inl ⟨h, over_mono inter_subset_left ho⟩
  · exact Or.inr ⟨h, over_mono inter_subset_right ho⟩

theorem thin_of_countable (x : X) {J : Set (Index X)} (hJ : J.Countable) : Thin x J :=
  ⟨univ, isOpen_univ, trivial, hJ.mono inter_subset_left⟩

/-- A thin set of indices omits a copy that belongs to the point, and a further copy. -/
theorem Thin.exists_notMem {x : X} {J : Set (Index X)} (h : Thin x J) {o : Option X}
    (ho : ∀ y, o = some y → y = x) : ∃ a, (o, a) ∉ J := by
  obtain ⟨W, -, hx, hc⟩ := h
  by_contra! hJ
  refine not_countable_univ ((countable_slice hc o).mono fun a _ ↦ ?_)
  exact ⟨hJ a, fun y hy ↦ ho y hy ▸ hx⟩

variable [TopologicalSpace N]

instance : TopologicalSpace (CocountableExtension X N) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ j, IsOpen (copy j ⁻¹' U)) ∧
    ∀ x, base x ∈ U → Thin x (missed U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun x _ ↦
    (thin_of_countable x countable_empty).mono fun _ ⟨_, h⟩ ↦ (h trivial).elim⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun j ↦ (hU.2.1 j).inter (hV.2.1 j), fun x hx ↦ by
    rw [missed_inter]
    exact (hU.2.2 x hx.1).union (hV.2.2 x hx.2)⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨?_, fun j ↦ ?_, fun x ⟨U, hU, hx⟩ ↦
      ((h U hU).2.2 x hx).mono (missed_mono (subset_sUnion_of_mem hU))⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2.1 j

theorem continuous_base : Continuous (base : X → CocountableExtension X N) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem continuous_copy (j : Index X) : Continuous (copy j : N → CocountableExtension X N) :=
  continuous_def.mpr fun _ hU ↦ hU.2.1 j

/-- The copies with index in a given set. -/
def copies (J : Set (Index X)) : Set (CocountableExtension X N) := {p | ∃ j ∈ J, ∃ n, p = copy j n}

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem copy_mem_copies {J : Set (Index X)} {j : Index X} {n : N} :
    copy j n ∈ (copies J : Set (CocountableExtension X N)) ↔ j ∈ J :=
  ⟨fun ⟨_, hi, _, h⟩ ↦ by cases h; exact hi, fun h ↦ ⟨j, h, n, rfl⟩⟩

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem base_notMem_copies {J : Set (Index X)} {x : X} :
    base x ∉ (copies J : Set (CocountableExtension X N)) := by
  simp [copies]

theorem isOpen_of_subset_copies {U : Set (CocountableExtension X N)} (h : ∀ x, base x ∉ U)
    (hU : ∀ j, IsOpen (copy j ⁻¹' U)) : IsOpen U :=
  ⟨by convert isOpen_empty (X := X); ext x; simpa using h x, hU, fun x hx ↦ (h x hx).elim⟩

theorem isOpen_copies (J : Set (Index X)) :
    IsOpen (copies J : Set (CocountableExtension X N)) :=
  isOpen_of_subset_copies (fun _ ↦ base_notMem_copies) fun j ↦ by
    by_cases hj : j ∈ J <;> simp [preimage, hj]

/-- The union of countably many copies is closed. -/
theorem isClosed_copies {J : Set (Index X)} (hJ : J.Countable) :
    IsClosed (copies J : Set (CocountableExtension X N)) := by
  refine isOpen_compl_iff.mp ⟨?_, fun j ↦ ?_, fun x _ ↦ (thin_of_countable x hJ).mono ?_⟩
  · simp [preimage]
  · by_cases hj : j ∈ J <;> simp [preimage, hj]
  · rintro j ⟨n, hn⟩
    simpa using hn

theorem isClopen_copy (j : Index X) : IsClopen (copies {j} : Set (CocountableExtension X N)) :=
  ⟨isClosed_copies (countable_singleton j), isOpen_copies _⟩

theorem isOpenEmbedding_copy (j : Index X) :
    IsOpenEmbedding (copy j : N → CocountableExtension X N) := by
  refine .of_continuous_injective_isOpenMap (continuous_copy j) (fun _ _ h ↦ by cases h; rfl)
    fun O hO ↦ isOpen_of_subset_copies (by simp) fun i ↦ ?_
  by_cases h : i = j
  · subst h
    convert hO using 1
    ext n
    simp
  · convert isOpen_empty (X := N) using 1
    ext n
    simp [Ne.symm h]

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem range_copy (j : Index X) :
    range (copy j : N → CocountableExtension X N) = copies {j} := by
  ext p
  simp [copies, eq_comm]

theorem isClosedEmbedding_copy (j : Index X) :
    IsClosedEmbedding (copy j : N → CocountableExtension X N) :=
  ⟨(isOpenEmbedding_copy j).isEmbedding, range_copy j ▸ (isClopen_copy j).1⟩

/-- A set of points of `X` with a set of copies. -/
def join (W : Set X) (J : Set (Index X)) : Set (CocountableExtension X N) := base '' W ∪ copies J

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem base_mem_join {W : Set X} {J : Set (Index X)} {x : X} :
    base x ∈ (join W J : Set (CocountableExtension X N)) ↔ x ∈ W := by
  simp [join]

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem copy_mem_join {W : Set X} {J : Set (Index X)} {j : Index X} {n : N} :
    copy j n ∈ (join W J : Set (CocountableExtension X N)) ↔ j ∈ J := by
  simp [join]

theorem isOpen_join {W : Set X} (hW : IsOpen W) {J : Set (Index X)}
    (hJ : ∀ x ∈ W, Thin x Jᶜ) : IsOpen (join W J : Set (CocountableExtension X N)) := by
  refine ⟨by simpa [preimage] using hW, fun j ↦ ?_, fun x hx ↦ (hJ x (base_mem_join.mp hx)).mono ?_⟩
  · by_cases hj : j ∈ J <;> simp [preimage, hj]
  · rintro j ⟨n, hn⟩
    exact fun h ↦ hn (copy_mem_join.mpr h)

/-- An open set of `X` with its copies and the further copies is open. -/
theorem isOpen_lift {W : Set X} (hW : IsOpen W) :
    IsOpen (join W (over W) : Set (CocountableExtension X N)) :=
  isOpen_join hW fun _ hx ↦ ⟨W, hW, hx, by simp⟩

theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → CocountableExtension X N) := by
  refine ⟨⟨⟨le_antisymm continuous_base.le_induced fun W hW ↦ ?_⟩, fun _ _ h ↦ by cases h; rfl⟩, ?_⟩
  · exact isOpen_induced_iff.mpr ⟨_, isOpen_lift hW, by ext; simp⟩
  · convert (isOpen_copies (X := X) (N := N) univ).isClosed_compl
    ext (x | ⟨j, n⟩) <;> simp

/-- The retraction onto a copy of `N` that sends all other points to a given point. -/
def toCopy (j : Index X) (n₀ : N) : CocountableExtension X N → N
  | base _ => n₀
  | copy i n => open Classical in if i = j then n else n₀

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem toCopy_copy (j : Index X) (n₀ : N) :
    Function.LeftInverse (toCopy j n₀) (copy j : N → CocountableExtension X N) :=
  fun n ↦ by simp [toCopy]

theorem continuous_toCopy (j : Index X) (n₀ : N) :
    Continuous (toCopy j n₀ : CocountableExtension X N → N) := by
  refine continuous_def.mpr fun O hO ↦ ?_
  by_cases h : n₀ ∈ O
  · convert ((isClosedEmbedding_copy (X := X) j).isClosedMap _ hO.isClosed_compl).isOpen_compl
    ext (x | ⟨i, n⟩)
    · simp [toCopy, h]
    · by_cases hi : i = j
      · subst hi
        simp [toCopy]
      · simp [toCopy, hi, h, Ne.symm hi]
  · convert (isOpenEmbedding_copy (X := X) j).isOpenMap _ hO
    ext (x | ⟨i, n⟩)
    · simp [toCopy, h]
    · by_cases hi : i = j
      · subst hi
        simp [toCopy]
      · simp [toCopy, hi, h, Ne.symm hi]

instance [Nonempty X] : Nonempty (CocountableExtension X N) := ⟨base (Classical.arbitrary X)⟩

/-- An open set containing a point of `X` contains copies belonging to this point. -/
theorem exists_copy {U : Set (CocountableExtension X N)} (hU : IsOpen U) {x : X} (hx : base x ∈ U)
    {o : Option X} (ho : ∀ y, o = some y → y = x) : ∃ a, ∀ n, copy (o, a) n ∈ U := by
  obtain ⟨a, ha⟩ := (hU.2.2 x hx).exists_notMem ho
  exact ⟨a, fun n ↦ by_contra fun h ↦ ha ⟨n, h⟩⟩

/-! ### Compact sets -/

/-- The indices of the copies that meet a set. -/
def met (K : Set (CocountableExtension X N)) : Set (Index X) := {j | ∃ n, copy j n ∈ K}

/-- A compact set meets only finitely many copies. -/
theorem finite_met {K : Set (CocountableExtension X N)} (hK : IsCompact K) : (met K).Finite := by
  classical
  by_contra h
  let e : ℕ ↪ met K := Set.Infinite.natEmbedding _ h
  let J : Set (Index X) := range fun n ↦ (e n).val
  have hJ : J ⊆ met K := range_subset_iff.mpr fun n ↦ (e n).property
  have hJc : J.Countable := countable_range _
  have hJi : J.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover
    (fun j : Option J ↦ j.elim (copies J)ᶜ fun j ↦ copies {j.val})
    (by rintro (_ | j); exacts [(isClosed_copies hJc).isOpen_compl, isOpen_copies _]) fun p _ ↦ by
      by_cases h : p ∈ copies J
      · obtain ⟨j, hj, n, rfl⟩ := h
        exact mem_iUnion.mpr ⟨some ⟨j, hj⟩, by simp⟩
      · exact mem_iUnion.mpr ⟨none, h⟩
  refine hJi (((T.finite_toSet.preimage (Option.some_injective _).injOn).image
    Subtype.val).subset fun j hj ↦ ?_)
  obtain ⟨n, hn⟩ := hJ hj
  obtain ⟨i, hi, hin⟩ := mem_iUnion₂.mp (hT hn)
  cases i with
  | none => exact (hin (copy_mem_copies.mpr hj)).elim
  | some i =>
    have : j = i := copy_mem_copies.mp hin
    exact ⟨i, hi, this.symm⟩

/-- A set is compact if and only if it meets only finitely many copies and its traces on `X` and on
the copies are compact. -/
theorem isCompact_iff {K : Set (CocountableExtension X N)} : IsCompact K ↔
    IsCompact (base ⁻¹' K) ∧ (met K).Finite ∧ ∀ j, IsCompact (copy j ⁻¹' K) := by
  refine ⟨fun h ↦ ⟨isClosedEmbedding_base.isCompact_preimage h, finite_met h, fun j ↦
    (isClosedEmbedding_copy j).isCompact_preimage h⟩, fun ⟨h1, h2, h3⟩ ↦ ?_⟩
  convert (h1.image continuous_base).union (h2.isCompact_biUnion fun j _ ↦
    (h3 j).image (continuous_copy j)) using 1
  ext p
  cases p with
  | base x => simp
  | copy j n =>
    simp only [mem_union, mem_image, reduceCtorEq, and_false, exists_false, false_or, mem_iUnion,
      mem_preimage, exists_prop]
    exact ⟨fun h ↦ ⟨j, ⟨n, h⟩, n, h, rfl⟩, fun ⟨i, _, m, hm, h⟩ ↦ h ▸ hm⟩

/-- The extension of a nonempty space is not compactly coherent. -/
theorem not_compactlyCoherentSpace [Nonempty X] [Nonempty N] :
    ¬CompactlyCoherentSpace (CocountableExtension X N) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  have hA : IsClosed (copies univ : Set (CocountableExtension X N)) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
    convert (isClosed_copies (N := N) (finite_met hK).countable).preimage
      (continuous_subtypeVal (p := (· ∈ K))) using 1
    ext ⟨p, hp⟩
    cases p with
    | base y => simp
    | copy j m => simpa using ⟨m, hp⟩
  obtain ⟨a, ha⟩ := exists_copy hA.isOpen_compl (x := x) (by simp) (o := none) (by simp)
  exact ha n (by simp)

/-- The extension is not σ-compact. -/
theorem not_sigmaCompactSpace [Nonempty N] : ¬SigmaCompactSpace (CocountableExtension X N) := by
  intro _
  obtain ⟨n⟩ := ‹Nonempty N›
  refine not_countable_univ ((countable_iUnion fun m ↦
    countable_slice (finite_met (isCompact_compactCovering (CocountableExtension X N) m)).countable
      none).mono fun a _ ↦ ?_)
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((iUnion_compactCovering (CocountableExtension X N)).symm ▸
    mem_univ (copy (none, a) n))
  exact mem_iUnion.mpr ⟨m, n, hm⟩

/-- The extension of a nonempty space is not core-compact. -/
theorem not_coreCompactSpace [Nonempty X] [Nonempty N] :
    ¬CoreCompactSpace (CocountableExtension X N) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨V, hV, hx, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ (base x) trivial
  have hS : ¬{a : I | ((none, a) : Index X) ∉ missed V}.Countable := fun hc ↦ by
    obtain ⟨W, -, -, hW⟩ := hV.2.2 x hx
    refine not_countable_univ ((hc.union (countable_slice hW none)).mono fun a _ ↦ ?_)
    by_cases h : ((none, a) : Index X) ∈ missed V
    · exact Or.inr ⟨h, mem_over_none⟩
    · exact Or.inl h
  let S : Set I := {a : I | ((none, a) : Index X) ∉ missed V}
  have hSi : S.Infinite := by
    intro hf
    exact hS hf.countable
  let a : ℕ ↪ S := Set.Infinite.natEmbedding S hSi
  let J (m : ℕ) : Set (Index X) := (fun k : ℕ ↦ ((none, (a k).val) : Index X)) '' Ici m
  have hC (m : ℕ) : IsClosed (copies (J m) : Set (CocountableExtension X N)) :=
    isClosed_copies ((to_countable (Ici m)).image _)
  obtain ⟨ℱ, hs, hf, hcov⟩ := hw.2 (range fun m ↦ (copies (J m))ᶜ)
    (by rintro _ ⟨m, rfl⟩; exact (hC m).isOpen_compl) fun p _ ↦ by
      cases p with
      | base z => exact ⟨_, mem_range_self 0, base_notMem_copies⟩
      | copy j k =>
        by_cases hj : ∃ m, ((none, (a m).val) : Index X) = j
        · obtain ⟨m, rfl⟩ := hj
          refine ⟨_, mem_range_self (m + 1), fun hb ↦ ?_⟩
          obtain ⟨l, hl, he⟩ := copy_mem_copies.mp hb
          have : l = m := a.injective (Subtype.ext (congrArg Prod.snd he))
          exact absurd (mem_Ici.mp hl) (by omega)
        · refine ⟨_, mem_range_self 0, fun hb ↦ hj ?_⟩
          obtain ⟨l, -, he⟩ := copy_mem_copies.mp hb
          exact ⟨l, he⟩
  obtain ⟨T, rfl⟩ := hf.exists_finset_coe
  have hs' (u) (hu : u ∈ T) : ∃ m, (copies (J m) : Set (CocountableExtension X N))ᶜ = u := hs hu
  choose! g hg using hs'
  let M := T.sup g
  have hmem : copy (none, (a M).val) n ∈ V := by_contra fun h ↦ (a M).property ⟨n, h⟩
  obtain ⟨u, hu, hmu⟩ := hcov hmem
  rw [← hg u hu] at hmu
  exact hmu (copy_mem_copies.mpr ⟨M, mem_Ici.mpr (Finset.le_sup (f := g) hu), rfl⟩)

/-- If `X` has two points, then the extension is not Hausdorff. -/
theorem not_t2Space [Nontrivial X] [Nonempty N] : ¬T2Space (CocountableExtension X N) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation
    (show (base x : CocountableExtension X N) ≠ base y from fun h ↦ hxy (by cases h; rfl))
  obtain ⟨W, -, -, hW⟩ := (hU.2.2 x hx)
  obtain ⟨W', -, -, hW'⟩ := (hV.2.2 y hy)
  refine not_countable_univ ((countable_slice (hW.union hW') none).mono fun a _ ↦ ?_)
  by_contra h
  simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_over_none, and_true, not_or] at h
  exact disjoint_left.mp hd (not_not.mp fun hn ↦ h.1 ⟨n, hn⟩) (not_not.mp fun hn ↦ h.2 ⟨n, hn⟩)

/-- If the extension is Hausdorff, then `X` is compact: it has at most one point. -/
theorem compactSpace_of_t2Space [Nonempty N] (h : T2Space (CocountableExtension X N)) :
    CompactSpace X := by
  by_contra hc
  have : Nontrivial X := by
    rw [← not_subsingleton_iff_nontrivial]
    intro _
    exact hc inferInstance
  exact not_t2Space h

/-! ### Separation -/

theorem t1Space_iff : T1Space (CocountableExtension X N) ↔ T1Space X ∧ (T1Space N) := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine ⟨fun _ ↦ ⟨hb.isEmbedding.t1Space, hc.isEmbedding.t1Space⟩,
    fun ⟨_, _⟩ ↦ ⟨fun p ↦ ?_⟩⟩
  cases p with
  | base x => simpa using isClosedEmbedding_base.isClosedMap _ (isClosed_singleton (x := x))
  | copy j n =>
    simpa using (isClosedEmbedding_copy j).isClosedMap _ (isClosed_singleton (x := n))

theorem t0Space_iff : T0Space (CocountableExtension X N) ↔ T0Space X ∧ T0Space N := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine ⟨fun _ ↦ ⟨hb.isEmbedding.t0Space, hc.isEmbedding.t0Space⟩,
    fun ⟨_, _⟩ ↦ ⟨fun p q h ↦ ?_⟩⟩
  have hO {O : Set (CocountableExtension X N)} (hO : IsOpen O) : p ∈ O ↔ q ∈ O := h.mem_open_iff hO
  cases p with
  | base x =>
    cases q with
    | base y => exact congrArg base (isClosedEmbedding_base.isInducing.inseparable_iff.mp h).eq
    | copy j n => simpa using hO (isOpen_copies {j})
  | copy i m =>
    cases q with
    | base y => simpa using hO (isOpen_copies {i})
    | copy j n =>
      obtain rfl : i = j := by simpa [eq_comm] using hO (isOpen_copies {i})
      exact congrArg (copy i) ((isClosedEmbedding_copy i).isInducing.inseparable_iff.mp h).eq

private theorem kcSpace_of_embedding {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [KCSpace Z] {f : Y → Z} (hf : IsEmbedding f) : KCSpace Y where
  isClosed_of_isCompact K hK := by
    have := (KCSpace.isClosed_of_isCompact _ (hK.image hf.continuous)).preimage hf.continuous
    rwa [preimage_image_eq _ hf.injective] at this

theorem kcSpace_iff : KCSpace (CocountableExtension X N) ↔ KCSpace X ∧ KCSpace N := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine ⟨fun _ ↦ ⟨kcSpace_of_embedding hb.isEmbedding, kcSpace_of_embedding hc.isEmbedding⟩,
    fun ⟨_, _⟩ ↦ ⟨fun K hK ↦ ?_⟩⟩
  obtain ⟨h1, h2, h3⟩ := isCompact_iff.mp hK
  refine isOpen_compl_iff.mp ⟨(KCSpace.isClosed_of_isCompact _ h1).isOpen_compl,
    fun j ↦ (KCSpace.isClosed_of_isCompact _ (h3 j)).isOpen_compl,
    fun x _ ↦ thin_of_countable x (h2.countable.mono ?_)⟩
  rintro j ⟨n, hn⟩
  exact ⟨n, not_not.mp hn⟩

/-! ### Compact saturated sets -/

private theorem isSaturated_iff {Y : Type*} [TopologicalSpace Y] {S : Set Y} :
    IsSaturated S ↔ ∀ x ∈ S, ∀ y, (∀ U, IsOpen U → x ∈ U → y ∈ U) → y ∈ S := by
  simp only [isSaturated_iff_forall_specLE, specLE_iff_forall_isOpen]

private theorem isSaturated_preimage {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : Continuous f) {S : Set Z} (hS : IsSaturated S) : IsSaturated (f ⁻¹' S) :=
  isSaturated_iff.mpr fun _ hx _ hy ↦ isSaturated_iff.mp hS _ hx _ fun _ hU ↦
    hy _ (hU.preimage hf)

private theorem isSaturated_base {S : Set X} (hS : IsSaturated S) :
    IsSaturated (base '' S : Set (CocountableExtension X N)) := by
  refine isSaturated_iff.mpr ?_
  rintro _ ⟨x, hx, rfl⟩ q hq
  cases q with
  | base y =>
    exact mem_image_of_mem _ (isSaturated_iff.mp hS x hx y fun U hU h ↦
      base_mem_join.mp (hq _ (isOpen_lift hU) (base_mem_join.mpr h)))
  | copy j n => simpa using hq _ (isClopen_copy j).1.isOpen_compl (by simp)

private theorem isSaturated_copy (j : Index X) {S : Set N} (hS : IsSaturated S) :
    IsSaturated (copy j '' S : Set (CocountableExtension X N)) := by
  refine isSaturated_iff.mpr ?_
  rintro _ ⟨n, hn, rfl⟩ q hq
  obtain ⟨m, rfl⟩ : q ∈ range (copy j) :=
    hq _ (isOpenEmbedding_copy j).isOpen_range (mem_range_self n)
  exact mem_image_of_mem _ (isSaturated_iff.mp hS n hn m fun U hU h ↦
    (isOpenEmbedding_copy j).injective.mem_set_image.mp
      (hq _ ((isOpenEmbedding_copy j).isOpenMap _ hU) (mem_image_of_mem _ h)))

private theorem coherentSpace_of_saturated {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [CoherentSpace Z] {f : Y → Z} (hf : IsEmbedding f)
    (hs : ∀ S, IsSaturated S → IsSaturated (f '' S)) : CoherentSpace Y where
  isCompact_inter K L hK hsK hL hsL := by
    rw [hf.isCompact_iff, image_inter hf.injective]
    exact CoherentSpace.isCompact_inter _ _ (hK.image hf.continuous) (hs _ hsK)
      (hL.image hf.continuous) (hs _ hsL)

private theorem wellFilteredSpace_of_saturated {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] [WellFilteredSpace Z] {f : Y → Z} (hf : IsEmbedding f)
    (hs : ∀ S, IsSaturated S → IsSaturated (f '' S)) : WellFilteredSpace Y where
  exists_subset_of_sInter_subset 𝒦 hne hd hK U hU hsub := by
    obtain ⟨O, hO, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
    have hd' : DirectedOn (· ⊇ ·) (image f '' 𝒦) := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hM, h1, h2⟩ := hd K hK L hL
      exact ⟨_, mem_image_of_mem _ hM, image_mono h1, image_mono h2⟩
    have hz (z) (hz : z ∈ ⋂₀ (image f '' 𝒦)) : z ∈ O := by
      obtain ⟨K₀, hK₀⟩ := hne
      obtain ⟨y, -, rfl⟩ := hz _ (mem_image_of_mem _ hK₀)
      exact hsub fun K hK ↦ hf.injective.mem_set_image.mp (hz _ (mem_image_of_mem _ hK))
    obtain ⟨_, ⟨K, hK𝒦, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (image f '' 𝒦)
      (hne.image _) hd' (forall_mem_image.mpr fun K h ↦
        ⟨(hK K h).1.image hf.continuous, hs _ (hK K h).2⟩) O hO hz
    exact ⟨K, hK𝒦, image_subset_iff.mp h⟩

theorem coherentSpace_iff :
    CoherentSpace (CocountableExtension X N) ↔ CoherentSpace X ∧ CoherentSpace N := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine ⟨fun _ ↦ ⟨coherentSpace_of_saturated hb.isEmbedding fun _ ↦ isSaturated_base,
    coherentSpace_of_saturated hc.isEmbedding fun _ ↦ isSaturated_copy _⟩,
    fun ⟨_, _⟩ ↦ ⟨fun K L hK hsK hL hsL ↦ ?_⟩⟩
  obtain ⟨h1, h2, h3⟩ := isCompact_iff.mp hK
  obtain ⟨k1, -, k3⟩ := isCompact_iff.mp hL
  refine isCompact_iff.mpr ⟨?_, h2.subset fun j ⟨n, hn⟩ ↦ ⟨n, hn.1⟩, fun j ↦ ?_⟩
  · exact CoherentSpace.isCompact_inter _ _ h1 (isSaturated_preimage continuous_base hsK) k1
      (isSaturated_preimage continuous_base hsL)
  · exact CoherentSpace.isCompact_inter _ _ (h3 j) (isSaturated_preimage (continuous_copy j) hsK)
      (k3 j) (isSaturated_preimage (continuous_copy j) hsL)

private theorem exists_trace {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [WellFilteredSpace Y] {f : Y → Z} (hf : IsClosedEmbedding f) {𝒦 : Set (Set Z)}
    (hne : 𝒦.Nonempty) (hd : DirectedOn (· ⊇ ·) 𝒦) (hK : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K)
    {U : Set Z} (hU : IsOpen U) (hsub : ⋂₀ 𝒦 ⊆ U) : ∃ K ∈ 𝒦, f ⁻¹' K ⊆ f ⁻¹' U := by
  have hd' : DirectedOn (· ⊇ ·) (preimage f '' 𝒦) := by
    rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
    obtain ⟨M, hM, h1, h2⟩ := hd K hK L hL
    exact ⟨_, mem_image_of_mem _ hM, preimage_mono h1, preimage_mono h2⟩
  obtain ⟨_, ⟨K, hK𝒦, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    (preimage f '' 𝒦) (hne.image _) hd' (forall_mem_image.mpr fun K h ↦
      ⟨hf.isCompact_preimage (hK K h).1,
      isSaturated_preimage hf.continuous (hK K h).2⟩) _ (hU.preimage hf.continuous) fun y hy ↦
        hsub fun K hK ↦ hy _ (mem_image_of_mem _ hK)
  exact ⟨K, hK𝒦, h⟩

theorem wellFilteredSpace_iff :
    WellFilteredSpace (CocountableExtension X N) ↔ WellFilteredSpace X ∧ WellFilteredSpace N := by
  classical
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine ⟨fun _ ↦ ⟨wellFilteredSpace_of_saturated hb.isEmbedding fun _ ↦ isSaturated_base,
    wellFilteredSpace_of_saturated hc.isEmbedding fun _ ↦ isSaturated_copy _⟩,
    fun ⟨_, _⟩ ↦ ⟨fun 𝒦 hne hd hK U hU hsub ↦ ?_⟩⟩
  obtain ⟨K₁, hK₁, h₁⟩ := exists_trace isClosedEmbedding_base hne hd hK hU hsub
  have key (F : Finset (Index X)) : ∃ K ∈ 𝒦, K ⊆ K₁ ∧ ∀ j ∈ F, copy j ⁻¹' K ⊆ copy j ⁻¹' U := by
    induction F using Finset.induction with
    | empty => exact ⟨K₁, hK₁, Subset.rfl, by simp⟩
    | insert j F _ ih =>
      obtain ⟨K, hK', hs, hF⟩ := ih
      obtain ⟨L, hL, hj⟩ := exists_trace (isClosedEmbedding_copy j) hne hd hK hU hsub
      obtain ⟨M, hM, hMK, hML⟩ := hd K hK' L hL
      refine ⟨M, hM, hMK.trans hs, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact (preimage_mono hML).trans hj
      · exact (preimage_mono hMK).trans (hF i hi)
  have hfin := finite_met (hK K₁ hK₁).1
  obtain ⟨K, hK', hs, hF⟩ := key hfin.toFinset
  refine ⟨K, hK', fun p hp ↦ ?_⟩
  cases p with
  | base x => exact h₁ (hs hp)
  | copy j n => exact hF j (hfin.mem_toFinset.mpr ⟨n, hs hp⟩) hp

/-! ### Regular open sets, the Baire property and local compactness -/

/-- The extension is semiregular if and only if `N` is. -/
theorem semiregularSpace_iff [Nonempty N] :
    SemiregularSpace (CocountableExtension X N) ↔ SemiregularSpace N := by
  refine ⟨fun _ ↦ .of_isOpenEmbedding (isOpenEmbedding_copy (X := X)
    (none, Classical.arbitrary I)), fun _ ↦ ⟨isTopologicalBasis_of_isOpen_of_nhds
      (fun U (hU : interior (closure U) = U) ↦ hU ▸ isOpen_interior) fun p U hp hU ↦ ?_⟩⟩
  obtain ⟨n₀⟩ := ‹Nonempty N›
  cases p with
  | base x =>
    let W := base ⁻¹' U
    let J : Set (Index X) := (missed U)ᶜ ∩ over W
    have hM : IsOpen (join W J : Set (CocountableExtension X N)) :=
      isOpen_join hU.1 fun y hy ↦ by
        rw [compl_inter, compl_compl]
        exact (hU.2.2 y hy).union ⟨W, hU.1, hy, by simp⟩
    refine ⟨join W J, ?_, base_mem_join.mpr hp, fun q hq ↦ ?_⟩
    · refine (interior_maximal subset_closure hM).antisymm' fun q hq ↦ ?_
      have hcl : closure (join W J : Set (CocountableExtension X N)) ⊆ (copies Jᶜ)ᶜ := by
        refine closure_minimal (fun q hq ↦ ?_) (isOpen_copies _).isClosed_compl
        cases q with
        | base y => simp
        | copy j n => simpa using hq
      cases q with
      | base y =>
        obtain ⟨a, ha⟩ := exists_copy isOpen_interior hq (o := some y) (by simp)
        have : (some y, a) ∈ J := by simpa using hcl (interior_subset (ha n₀))
        exact base_mem_join.mpr (this.2 y rfl)
      | copy j n => simpa using hcl (interior_subset hq)
    · cases q with
      | base y => exact show y ∈ W from base_mem_join.mp hq
      | copy j n => exact not_not.mp fun h ↦ (copy_mem_join.mp hq).1 ⟨n, h⟩
  | copy j n =>
    obtain ⟨O, hO, hn, hOU⟩ :=
      (SemiregularSpace.isTopologicalBasis (X := N)) |>.exists_subset_of_mem_open
        (show n ∈ copy j ⁻¹' U from hp) (hU.preimage (continuous_copy j))
    refine ⟨copy j '' O, ?_, mem_image_of_mem _ hn, image_subset_iff.mpr hOU⟩
    have hO : interior (closure O) = O := hO
    change interior (closure _) = _
    have ho := isOpenEmbedding_copy (X := X) (N := N) j
    rw [(isClosedEmbedding_copy j).closure_image_eq]
    refine (interior_maximal (image_mono subset_closure)
      (ho.isOpenMap _ ?_)).antisymm' fun q hq ↦ ?_
    · exact hO ▸ isOpen_interior
    · obtain ⟨m, -, rfl⟩ := interior_subset hq
      have hm : m ∈ copy j ⁻¹' interior (copy j '' closure O) := hq
      rw [ho.isOpenMap.preimage_interior_eq_interior_preimage ho.continuous,
        preimage_image_eq _ ho.injective, hO] at hm
      exact mem_image_of_mem _ hm

theorem nowhereLocallyCompactSpace_iff [Nonempty N] :
    NowhereLocallyCompactSpace (CocountableExtension X N) ↔ NowhereLocallyCompactSpace N := by
  obtain ⟨n₀⟩ := ‹Nonempty N›
  refine ⟨fun h ↦ ⟨fun K hK ↦ ?_⟩, fun h ↦ ⟨fun K hK ↦ eq_empty_of_forall_notMem fun p hp ↦ ?_⟩⟩
  · have ho := isOpenEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
    have := h.out _ (hK.image ho.continuous)
    exact image_eq_empty.mp (subset_empty_iff.mp
      ((ho.isOpenMap.image_interior_subset K).trans this.subset))
  · cases p with
    | base x =>
      have hi : IsOpen (interior K) := isOpen_interior
      obtain ⟨W, -, -, hW⟩ := hi.2.2 x hp
      refine not_countable_univ ((countable_slice (hW.union (finite_met hK).countable) none).mono
        fun a _ ↦ ?_)
      by_cases ha : copy (none, a) n₀ ∈ interior K
      · exact Or.inr ⟨n₀, interior_subset ha⟩
      · exact Or.inl ⟨⟨n₀, ha⟩, mem_over_none⟩
    | copy j n =>
      have := h.out _ ((isClosedEmbedding_copy j).isCompact_preimage hK)
      have hn : n ∈ interior (copy j ⁻¹' K) :=
        preimage_interior_subset_interior_preimage (continuous_copy j) hp
      exact (this ▸ hn : n ∈ (∅ : Set N))

omit [TopologicalSpace X] [TopologicalSpace N] in
private def move (j : Index X) (n₀ : N)
    (q : CocountableExtension X N × Set (CocountableExtension X N)) : N × Set N :=
  (toCopy j n₀ q.1, copy j ⁻¹' q.2)

open Classical in
/-- The first round in which the marked point is in a copy, if there is one. -/
private def entry (p : ℕ → CocountableExtension X N × Set (CocountableExtension X N)) : ℕ :=
  if h : ∃ n, (p n).1 ∉ range base then Nat.find h else 0

/-- The extension is strongly Choquet if and only if `N` is. -/
theorem stronglyChoquetSpace_iff [Nonempty N] :
    StronglyChoquetSpace (CocountableExtension X N) ↔ StronglyChoquetSpace N := by
  classical
  obtain ⟨n₀⟩ := ‹Nonempty N›
  refine ⟨fun _ ↦ .of_retract (continuous_copy (X := X) (none, Classical.arbitrary I))
    (continuous_toCopy _ n₀) (toCopy_copy _ n₀), fun h ↦ ?_⟩
  obtain ⟨V, hv, hw⟩ := h.out
  let Move := CocountableExtension X N × Set (CocountableExtension X N)
  let ext (n : ℕ) (t : Fin n → Move) (q : Move) : ℕ → Move :=
    fun i ↦ if h : i < n then t ⟨i, h⟩ else q
  let e (n : ℕ) (t : Fin n → Move) (q : Move) : ℕ := entry (ext n t q)
  let R (n : ℕ) (t : Fin n → Move) (q : Move) (j : Index X) : Set N :=
    V (n - e n t q) (past (fun i ↦ move j n₀ (ext n t q (e n t q + i))) _) (move j n₀ q)
  have hmove (j : Index X) (m : N) (U) (hU : U ∈ 𝓝 (copy j m : CocountableExtension X N)) :
      (move j n₀ (copy j m, U)).2 ∈ 𝓝 (move j n₀ (copy j m, U)).1 := by
    change copy j ⁻¹' U ∈ 𝓝 (toCopy j n₀ (copy j m))
    rw [toCopy_copy j n₀ m]
    exact (continuous_copy j).continuousAt.preimage_mem_nhds hU
  let resp (n : ℕ) (t : Fin n → Move) (q : Move) : Set (CocountableExtension X N) :=
    match q.1 with
    | base _ => q.2
    | copy j _ => copy j '' R n t q j
  have hresp (n : ℕ) (t : Fin n → Move) (q : Move) (hq : q.2 ∈ 𝓝 q.1) :
      resp n t q ∈ 𝓝 q.1 ∧ resp n t q ⊆ q.2 := by
    obtain ⟨x | ⟨j, m⟩, U⟩ := q
    · exact ⟨hq, Subset.rfl⟩
    · obtain ⟨h1, h2⟩ := hv (n - e n t (copy j m, U)) (past (fun i ↦ move j n₀
        (ext n t (copy j m, U) (e n t (copy j m, U) + i))) _) _ (hmove j m U hq)
      refine ⟨?_, image_subset_iff.mpr h2⟩
      have := (isOpenEmbedding_copy (X := X) j).isOpenMap.image_mem_nhds h1
      rwa [show (move j n₀ (copy j m, U)).1 = m from toCopy_copy j n₀ m] at this
  refine ⟨resp, hresp, fun q hq hr ↦ ?_⟩
  by_cases hall : ∃ n, (q n).1 ∉ range base
  swap
  · push Not at hall
    have hc (n : ℕ) : {a | ((none, a) : Index X) ∈ missed (interior (q n).2)}.Countable := by
      obtain ⟨x, hx⟩ := hall n
      have hi : IsOpen (interior (q n).2) := isOpen_interior
      obtain ⟨W, -, -, hW⟩ := hi.2.2 x (hx ▸ mem_interior_iff_mem_nhds.mpr (hq n))
      refine (countable_slice hW none).mono fun a ha ↦ ?_
      exact ⟨ha, mem_over_none⟩
    obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, {a | ((none, a) : Index X) ∈ missed (interior (q n).2)} := by
      by_contra! h
      exact not_countable_univ ((countable_iUnion hc).mono fun a _ ↦ h a)
    refine ⟨copy (none, a) n₀, fun n ↦ interior_subset (not_not.mp fun h ↦ ha ?_)⟩
    exact mem_iUnion.mpr ⟨n, n₀, h⟩
  let E := Nat.find hall
  have hE : entry q = E := dite_eq_left hall
  obtain ⟨j, m, hm⟩ : ∃ j m, (q E).1 = copy j m := by
    have := Nat.find_spec hall
    change (q E).1 ∉ _ at this
    cases h : (q E).1 with
    | base x => exact (this ⟨x, h.symm⟩).elim
    | copy j m => exact ⟨j, m, rfl⟩
  have hext (n : ℕ) (hn : E ≤ n) : e n (past q n) (q n) = E := by
    have hs (i : ℕ) (hi : i ≤ n) : ext n (past q n) (q n) i = q i := by
      simp only [ext]
      split_ifs with h
      · rfl
      · rw [le_antisymm hi (not_lt.mp h)]
    have hex : ∃ i, (ext n (past q n) (q n) i).1 ∉ range base := ⟨E, by
      rw [hs E hn]
      exact Nat.find_spec hall⟩
    refine (dite_eq_left hex).trans ((Nat.find_eq_iff hex).mpr ⟨?_, fun i hi ↦ ?_⟩)
    · rw [hs E hn]
      exact Nat.find_spec hall
    · rw [hs i (hi.le.trans hn)]
      exact Nat.find_min hall hi
  have hrep (k : ℕ) (hk : ∃ m, (q (E + k)).1 = copy j m) : (q (E + k + 1)).2 ⊆
      copy j '' V k (past (fun i ↦ move j n₀ (q (E + i))) k) (move j n₀ (q (E + k))) := by
    obtain ⟨m, hk⟩ := hk
    have h := hr (E + k)
    simp only [resp, hk] at h
    refine h.trans (image_mono (Eq.subset ?_))
    have hs (i : ℕ) (hi : i < E + k) : ext (E + k) (past q (E + k)) (q (E + k)) i = q i :=
      dite_eq_left hi
    have key (s l : ℕ) (h1 : s = E) (h2 : l = k) :
        V l (past (fun i ↦ move j n₀ (ext (E + k) (past q (E + k)) (q (E + k)) (s + i))) l)
          (move j n₀ (q (E + k))) =
        V k (past (fun i ↦ move j n₀ (q (E + i))) k) (move j n₀ (q (E + k))) := by
      subst h1 h2
      congr 1
      funext i
      simp only [past]
      rw [hs _ (Nat.add_lt_add_left i.isLt _)]
    have hx := hext (E + k) (Nat.le_add_right _ _)
    exact key _ _ hx (by rw [hx]; omega)
  have hin (k : ℕ) : ∃ m, (q (E + k)).1 = copy j m := by
    induction k with
    | zero => exact ⟨m, hm⟩
    | succ k ih =>
      obtain ⟨m, -, h⟩ := hrep k ih (mem_of_mem_nhds (hq _))
      exact ⟨m, h.symm⟩
  obtain ⟨x, hx⟩ := hw (fun k ↦ move j n₀ (q (E + k))) (fun k ↦ by
    obtain ⟨m, h⟩ := hin k
    have := hmove j m (q (E + k)).2 (h ▸ hq _)
    rwa [← h] at this) fun k y hy ↦ by
      obtain ⟨z, hz, h⟩ := hrep k (hin k) hy
      exact (isOpenEmbedding_copy (X := X) j).injective h ▸ hz
  have hanti : Antitone fun i ↦ (q i).2 := antitone_nat_of_succ_le fun i ↦
    (hr i).trans (hresp i _ _ (hq i)).2
  exact ⟨copy j x, fun i ↦ hanti (Nat.le_add_left i E) (hx i)⟩

/-- If `N` is a nonempty Baire space, then so is the extension. -/
theorem baireSpace [Nonempty N] [BaireSpace N] : BaireSpace (CocountableExtension X N) := by
  refine ⟨fun f ho hd ↦ ?_⟩
  have hj (j : Index X) : Dense (copy j ⁻¹' ⋂ n, f n : Set N) := by
    rw [preimage_iInter]
    exact dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage (continuous_copy j)) fun n ↦
      (hd n).preimage (isOpenEmbedding_copy j).isOpenMap
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hp⟩ ↦ ?_
  obtain ⟨j, n, hn⟩ : ∃ j n, copy j n ∈ U := by
    cases p with
    | base x =>
      obtain ⟨a, ha⟩ := exists_copy hU hp (o := none) (by simp)
      exact ⟨_, _, ha (Classical.arbitrary N)⟩
    | copy j n => exact ⟨j, n, hp⟩
  obtain ⟨m, hm, hm'⟩ := (hj j).inter_open_nonempty _ (hU.preimage (continuous_copy j)) ⟨n, hn⟩
  exact ⟨_, hm, hm'⟩

/-- If the extension is a Baire space, then so is `N`. -/
theorem baireSpace_reflect [BaireSpace (CocountableExtension X N)] : BaireSpace N := by
  have ho := isOpenEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  exact ho.baireSpace

end CocountableExtension

end TopologyByExample
