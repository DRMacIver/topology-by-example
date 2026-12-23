/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableExtensionGames
public import TopologyByExample.Theorems.SectionGames
import TopologyByExample.Theorems.GroupableClosedSubspaces
import all TopologyByExample.Theorems.PointGames

/-!
# Extensions by uncountably many private copies of a space

The private co-countable extension of a space `X` by a space `N` adds to `X` uncountably many
clopen copies of `N` for each point of `X`. A neighbourhood of a point `x` of `X` contains all but
countably many of the copies that belong to the points of some neighbourhood of `x`. This is the
closed subspace of the co-countable extension obtained by leaving out the copies that do not belong
to a point of `X`. In contrast to the larger space it retracts onto `X`.

If all retracts of `N` are closed and `X` is Hausdorff, or `X` is a countable `T₁` space all of
whose retracts are closed, then all retracts of the extension are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open LadderTree (I)

universe u v

/-- The points of `X` together with uncountably many copies of `N` for each point of `X`. -/
inductive PrivateCocountableExtension (X : Type u) (N : Type v) : Type (max u v)
  /-- A point of `X`. -/
  | base (x : X)
  /-- A point of a copy of `N`. -/
  | copy (j : X × I) (n : N)

namespace PrivateCocountableExtension

variable {X : Type u} {N : Type v}

/-- The inclusion in the co-countable extension. -/
def incl : PrivateCocountableExtension X N → CocountableExtension X N
  | base x => .base x
  | copy j n => .copy (some j.1, j.2) n

/-- The point of `X` to which a point belongs. -/
def proj : PrivateCocountableExtension X N → X
  | base x => x
  | copy j _ => j.1

/-- The copies with index in a given set. -/
def copies (J : Set (X × I)) : Set (PrivateCocountableExtension X N) :=
  {p | ∃ j ∈ J, ∃ n, p = copy j n}

@[simp] theorem copy_mem_copies {J : Set (X × I)} {j : X × I} {n : N} :
    copy j n ∈ (copies J : Set (PrivateCocountableExtension X N)) ↔ j ∈ J :=
  ⟨fun ⟨_, hi, _, h⟩ ↦ by cases h; exact hi, fun h ↦ ⟨j, h, n, rfl⟩⟩

@[simp] theorem base_notMem_copies {J : Set (X × I)} {x : X} :
    base x ∉ (copies J : Set (PrivateCocountableExtension X N)) := by
  simp [copies]

theorem range_copy (j : X × I) :
    range (copy j : N → PrivateCocountableExtension X N) = copies {j} := by
  ext p
  simp [copies, eq_comm]

theorem incl_injective :
    Function.Injective (incl : PrivateCocountableExtension X N → CocountableExtension X N) := by
  rintro (x | ⟨⟨x, a⟩, n⟩) (y | ⟨⟨y, b⟩, m⟩) h <;> simp_all [incl]

private theorem index_injective : Function.Injective (fun j : X × I ↦ (some j.1, j.2)) := by
  rintro ⟨x, a⟩ ⟨y, b⟩ h
  simpa using h

private theorem incl_preimage_copies (J : Set (X × I)) :
    incl ⁻¹' CocountableExtension.copies ((fun j : X × I ↦ (some j.1, j.2)) '' J) =
      (copies J : Set (PrivateCocountableExtension X N)) := by
  ext (x | ⟨j, n⟩)
  · simp [incl]
  · simp only [incl, mem_preimage, CocountableExtension.copy_mem_copies, copy_mem_copies]
    exact index_injective.mem_set_image

variable [TopologicalSpace X] [TopologicalSpace N]

instance : TopologicalSpace (PrivateCocountableExtension X N) := .induced incl inferInstance

theorem isInducing_incl :
    IsInducing (incl : PrivateCocountableExtension X N → CocountableExtension X N) := ⟨rfl⟩

/-- The extension is a closed subspace of the co-countable extension. -/
theorem isClosedEmbedding_incl :
    IsClosedEmbedding (incl : PrivateCocountableExtension X N → CocountableExtension X N) := by
  refine ⟨⟨isInducing_incl, incl_injective⟩, ?_⟩
  convert (CocountableExtension.isOpen_copies (X := X) (N := N) {j | j.1 = none}).isClosed_compl
  ext (x | ⟨⟨_ | x, a⟩, n⟩)
  · simpa using ⟨base x, rfl⟩
  · simp only [mem_range, mem_compl_iff, CocountableExtension.copy_mem_copies, mem_ofPred_eq,
      not_true, iff_false, not_exists]
    rintro (y | ⟨j, m⟩) h <;> simp [incl] at h
  · simpa using ⟨copy (x, a) n, rfl⟩

/-- A set is open if its traces are open and each point of `X` in it has a neighbourhood such that
all but countably many of the copies that belong to points of this neighbourhood are contained in
the set. -/
theorem isOpen_iff {U : Set (PrivateCocountableExtension X N)} : IsOpen U ↔
    IsOpen (base ⁻¹' U) ∧ (∀ j, IsOpen (copy j ⁻¹' U)) ∧ ∀ x, base x ∈ U →
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {j : X × I | j.1 ∈ W ∧ ∃ n, copy j n ∉ U}.Countable := by
  constructor
  · rintro ⟨O, ⟨h1, h2, h3⟩, rfl⟩
    refine ⟨h1, fun j ↦ h2 _, fun x hx ↦ ?_⟩
    obtain ⟨W, hW, hxW, hc⟩ := h3 x hx
    refine ⟨W, hW, hxW, (hc.preimage index_injective).mono ?_⟩
    rintro j ⟨hj, n, hn⟩
    exact ⟨⟨n, hn⟩, CocountableExtension.mem_over_some.mpr hj⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨incl '' U ∪ CocountableExtension.copies {j | j.1 = none}, ⟨?_, ?_, fun x hx ↦ ?_⟩, ?_⟩
    · convert h1 using 1
      ext x
      simp only [mem_preimage, mem_union, CocountableExtension.base_notMem_copies, or_false]
      exact incl_injective.mem_set_image (a := base x)
    · rintro ⟨_ | x, a⟩
      · convert isOpen_univ (X := N) using 1
        ext n
        simp
      · convert h2 (x, a) using 1
        ext n
        simp only [mem_preimage, mem_union, CocountableExtension.copy_mem_copies, mem_ofPred_eq,
          reduceCtorEq, or_false]
        exact incl_injective.mem_set_image (a := copy (x, a) n)
    · have hx : base x ∈ U := by
        simpa using (hx.resolve_right CocountableExtension.base_notMem_copies :
          incl (base x) ∈ incl '' U) |> incl_injective.mem_set_image.mp
      obtain ⟨W, hW, hxW, hc⟩ := h3 x hx
      refine ⟨W, hW, hxW, (hc.image fun j : X × I ↦ (some j.1, j.2)).mono ?_⟩
      rintro ⟨_ | y, a⟩ ⟨⟨n, hn⟩, ho⟩
      · exact (hn (Or.inr (by simp))).elim
      · exact ⟨(y, a), ⟨CocountableExtension.mem_over_some.mp ho, n, fun h ↦
          hn (Or.inl ⟨_, h, rfl⟩)⟩, rfl⟩
    · ext (x | ⟨j, n⟩)
      · simp only [mem_preimage, mem_union, incl, CocountableExtension.base_notMem_copies, or_false]
        exact incl_injective.mem_set_image (a := base x)
      · simp only [mem_preimage, mem_union, incl, CocountableExtension.copy_mem_copies,
          mem_ofPred_eq, reduceCtorEq, or_false]
        exact incl_injective.mem_set_image (a := copy j n)

theorem isOpen_copies (J : Set (X × I)) :
    IsOpen (copies J : Set (PrivateCocountableExtension X N)) :=
  incl_preimage_copies (N := N) J ▸
    (CocountableExtension.isOpen_copies _).preimage isInducing_incl.continuous

/-- The union of countably many copies is closed. -/
theorem isClosed_copies {J : Set (X × I)} (hJ : J.Countable) :
    IsClosed (copies J : Set (PrivateCocountableExtension X N)) :=
  incl_preimage_copies (N := N) J ▸
    (CocountableExtension.isClosed_copies (hJ.image _)).preimage isInducing_incl.continuous

theorem isClosedEmbedding_base :
    IsClosedEmbedding (base : X → PrivateCocountableExtension X N) := by
  have hb := CocountableExtension.isClosedEmbedding_base (X := X) (N := N)
  have hc : Continuous (base : X → PrivateCocountableExtension X N) :=
    isInducing_incl.continuous_iff.mpr hb.continuous
  refine ⟨.of_comp hc isInducing_incl.continuous hb.isEmbedding, ?_⟩
  convert (isOpen_copies (X := X) (N := N) univ).isClosed_compl
  ext (x | ⟨j, n⟩) <;> simp

theorem continuous_base : Continuous (base : X → PrivateCocountableExtension X N) :=
  isClosedEmbedding_base.continuous

theorem isOpenEmbedding_copy (j : X × I) :
    IsOpenEmbedding (copy j : N → PrivateCocountableExtension X N) := by
  have hb := CocountableExtension.isClosedEmbedding_copy (X := X) (N := N) (some j.1, j.2)
  have hc : Continuous (copy j : N → PrivateCocountableExtension X N) :=
    isInducing_incl.continuous_iff.mpr hb.continuous
  exact ⟨.of_comp hc isInducing_incl.continuous hb.isEmbedding, range_copy j ▸ isOpen_copies _⟩

theorem continuous_copy (j : X × I) :
    Continuous (copy j : N → PrivateCocountableExtension X N) :=
  (isOpenEmbedding_copy j).continuous

theorem isClosedEmbedding_copy (j : X × I) :
    IsClosedEmbedding (copy j : N → PrivateCocountableExtension X N) :=
  ⟨(isOpenEmbedding_copy j).isEmbedding, range_copy j ▸ isClosed_copies (countable_singleton j)⟩

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem proj_base : Function.LeftInverse (proj : PrivateCocountableExtension X N → X) base :=
  fun _ ↦ rfl

/-- The space `X` is a retract of the extension. -/
theorem continuous_proj : Continuous (proj : PrivateCocountableExtension X N → X) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff.mpr ⟨hW, fun j ↦ ?_, fun x hx ↦
    ⟨W, hW, hx, countable_empty.mono ?_⟩⟩
  · by_cases hj : j.1 ∈ W <;> simp [preimage, proj, hj]
  · rintro j ⟨hj, n, hn⟩
    exact hn hj

/-- The retraction onto a copy of `N` that sends all other points to a given point. -/
def toCopy (j : X × I) (n₀ : N) (p : PrivateCocountableExtension X N) : N :=
  CocountableExtension.toCopy (some j.1, j.2) n₀ (incl p)

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem toCopy_copy (j : X × I) (n₀ : N) :
    Function.LeftInverse (toCopy j n₀) (copy j : N → PrivateCocountableExtension X N) :=
  fun n ↦ CocountableExtension.toCopy_copy (some j.1, j.2) n₀ n

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem toCopy_of_notMem {j : X × I} {n₀ : N} {p : PrivateCocountableExtension X N}
    (h : p ∉ copies {j}) : toCopy j n₀ p = n₀ := by
  cases p with
  | base x => rfl
  | copy i n =>
    have h : i ≠ j := by simpa using h
    exact ite_eq_right fun he ↦ h (index_injective he)

theorem continuous_toCopy (j : X × I) (n₀ : N) :
    Continuous (toCopy j n₀ : PrivateCocountableExtension X N → N) :=
  (CocountableExtension.continuous_toCopy _ n₀).comp isInducing_incl.continuous

instance [Nonempty X] : Nonempty (PrivateCocountableExtension X N) :=
  ⟨base (Classical.arbitrary X)⟩

/-- An open set containing a point `x` of `X` contains copies belonging to `x`. The copies belonging
to `x` that it does not contain are countably many. -/
theorem countable_missed {U : Set (PrivateCocountableExtension X N)} (hU : IsOpen U) {x : X}
    (hx : base x ∈ U) : {a : I | ∃ n, copy (x, a) n ∉ U}.Countable := by
  obtain ⟨W, -, hxW, hc⟩ := (isOpen_iff.mp hU).2.2 x hx
  refine (hc.preimage (f := fun a : I ↦ (x, a)) fun _ _ h ↦ congrArg Prod.snd h).mono fun a ha ↦ ?_
  exact ⟨hxW, ha⟩

theorem exists_copy {U : Set (PrivateCocountableExtension X N)} (hU : IsOpen U) {x : X}
    (hx : base x ∈ U) : ∃ a, ∀ n, copy (x, a) n ∈ U := by
  by_contra! h
  exact CocountableExtension.not_countable_univ ((countable_missed hU hx).mono fun a _ ↦ h a)

/-- The indices of the copies that meet a set. -/
def met (K : Set (PrivateCocountableExtension X N)) : Set (X × I) := {j | ∃ n, copy j n ∈ K}

/-- A compact set meets only finitely many copies. -/
theorem finite_met {K : Set (PrivateCocountableExtension X N)} (hK : IsCompact K) :
    (met K).Finite := by
  refine ((CocountableExtension.finite_met (hK.image isInducing_incl.continuous)).preimage
    index_injective.injOn).subset ?_
  rintro j ⟨n, hn⟩
  exact ⟨n, mem_image_of_mem _ hn⟩

/-! ### Failure of compactness properties -/

/-- The extension of a nonempty space is not compactly coherent. -/
theorem not_compactlyCoherentSpace [Nonempty X] [Nonempty N] :
    ¬CompactlyCoherentSpace (PrivateCocountableExtension X N) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  have hA : IsClosed (copies univ : Set (PrivateCocountableExtension X N)) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
    convert (isClosed_copies (N := N) (finite_met hK).countable).preimage
      (continuous_subtypeVal (p := (· ∈ K))) using 1
    ext ⟨p, hp⟩
    cases p with
    | base y => simp
    | copy j m => simpa using ⟨m, hp⟩
  obtain ⟨a, ha⟩ := exists_copy hA.isOpen_compl (x := x) (by simp)
  exact ha n (by simp)

/-- The extension of a nonempty space is not σ-compact. -/
theorem not_sigmaCompactSpace [Nonempty X] [Nonempty N] :
    ¬SigmaCompactSpace (PrivateCocountableExtension X N) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  refine CocountableExtension.not_countable_univ (((countable_iUnion fun m ↦
    (finite_met (isCompact_compactCovering (PrivateCocountableExtension X N) m)).countable).preimage
      (f := fun a : I ↦ (x, a)) fun _ _ h ↦ congrArg Prod.snd h).mono fun a _ ↦ ?_)
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((iUnion_compactCovering (PrivateCocountableExtension X N)).symm ▸
    mem_univ (copy (x, a) n))
  exact mem_iUnion.mpr ⟨m, n, hm⟩

/-- The extension of a nonempty space is not core-compact. -/
theorem not_coreCompactSpace [Nonempty X] [Nonempty N] :
    ¬CoreCompactSpace (PrivateCocountableExtension X N) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨V, hV, hx, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ (base x) trivial
  let S : Set I := {a : I | ∀ n, copy (x, a) n ∈ V}
  have hSi : S.Infinite := by
    intro hf
    refine CocountableExtension.not_countable_univ
      ((hf.countable.union (countable_missed hV hx)).mono fun a _ ↦ ?_)
    by_cases h : ∀ n, copy (x, a) n ∈ V
    · exact Or.inl h
    · push Not at h
      exact Or.inr h
  let a : ℕ ↪ S := Set.Infinite.natEmbedding S hSi
  let J (m : ℕ) : Set (X × I) := (fun k : ℕ ↦ (x, (a k).val)) '' Ici m
  have hC (m : ℕ) : IsClosed (copies (J m) : Set (PrivateCocountableExtension X N)) :=
    isClosed_copies ((to_countable (Ici m)).image _)
  obtain ⟨ℱ, hs, hf, hcov⟩ := hw.2 (range fun m ↦ (copies (J m))ᶜ)
    (by rintro _ ⟨m, rfl⟩; exact (hC m).isOpen_compl) fun p _ ↦ by
      cases p with
      | base z => exact ⟨_, mem_range_self 0, base_notMem_copies⟩
      | copy j k =>
        by_cases hj : ∃ m, (x, (a m).val) = j
        · obtain ⟨m, rfl⟩ := hj
          refine ⟨_, mem_range_self (m + 1), fun hb ↦ ?_⟩
          obtain ⟨l, hl, he⟩ := copy_mem_copies.mp hb
          have : l = m := a.injective (Subtype.ext (congrArg Prod.snd he))
          exact absurd (mem_Ici.mp hl) (by omega)
        · refine ⟨_, mem_range_self 0, fun hb ↦ hj ?_⟩
          obtain ⟨l, -, he⟩ := copy_mem_copies.mp hb
          exact ⟨l, he⟩
  obtain ⟨T, rfl⟩ := hf.exists_finset_coe
  have hs' (u) (hu : u ∈ T) :
      ∃ m, (copies (J m) : Set (PrivateCocountableExtension X N))ᶜ = u := hs hu
  choose! g hg using hs'
  let M := T.sup g
  obtain ⟨u, hu, hmu⟩ := hcov ((a M).property n)
  rw [← hg u hu] at hmu
  exact hmu (copy_mem_copies.mpr ⟨M, mem_Ici.mpr (Finset.le_sup (f := g) hu), rfl⟩)

/-! ### Separation -/

/-- A fixed index of a copy. -/
private abbrev I₀ : I := Classical.arbitrary I

theorem t1Space_iff [Nonempty X] :
    T1Space (PrivateCocountableExtension X N) ↔ T1Space X ∧ T1Space N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (X := X) (N := N)).isEmbedding.t1Space,
    hc.isEmbedding.t1Space⟩, fun h ↦ ?_⟩
  have := CocountableExtension.t1Space_iff.mpr h
  exact isClosedEmbedding_incl.isEmbedding.t1Space

theorem t0Space_iff [Nonempty X] :
    T0Space (PrivateCocountableExtension X N) ↔ T0Space X ∧ T0Space N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (X := X) (N := N)).isEmbedding.t0Space,
    hc.isEmbedding.t0Space⟩, fun h ↦ ?_⟩
  have := CocountableExtension.t0Space_iff.mpr h
  exact isClosedEmbedding_incl.isEmbedding.t0Space

theorem t2Space_iff [Nonempty X] :
    T2Space (PrivateCocountableExtension X N) ↔ T2Space X ∧ T2Space N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (X := X) (N := N)).isEmbedding.t2Space,
    hc.isEmbedding.t2Space⟩, fun ⟨_, _⟩ ↦ ⟨fun p q hpq ↦ ?_⟩⟩
  by_cases h : proj p = proj q
  swap
  · obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := t2_separation h
    exact ⟨_, _, hU.preimage continuous_proj, hV.preimage continuous_proj, hp, hq,
      hd.preimage proj⟩
  have key (j : X × I) (n : N) (q : PrivateCocountableExtension X N) (hq : copy j n ≠ q) :
      SeparatedNhds {copy j n} {q} := by
    by_cases hj : q ∈ copies {j}
    · obtain ⟨i, hi, m, rfl⟩ := hj
      obtain rfl : i = j := hi
      obtain ⟨U, V, hU, hV, hn, hm, hd⟩ := t2_separation (show n ≠ m from fun h ↦ hq (h ▸ rfl))
      exact ⟨_, _, (isOpenEmbedding_copy i).isOpenMap _ hU, (isOpenEmbedding_copy i).isOpenMap _ hV,
        singleton_subset_iff.mpr (mem_image_of_mem _ hn),
        singleton_subset_iff.mpr (mem_image_of_mem _ hm),
        disjoint_image_of_injective (isOpenEmbedding_copy i).injective hd⟩
    · exact ⟨_, _, isOpen_copies {j}, (isClosed_copies (countable_singleton j)).isOpen_compl,
        by simp, singleton_subset_iff.mpr hj, disjoint_compl_right⟩
  cases p with
  | copy j n =>
    obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := key j n q hpq
    exact ⟨U, V, hU, hV, singleton_subset_iff.mp h1, singleton_subset_iff.mp h2, hd⟩
  | base x =>
    cases q with
    | base y => exact (hpq (congrArg base h)).elim
    | copy j n =>
      obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := key j n (base x) (by simp)
      exact ⟨V, U, hV, hU, singleton_subset_iff.mp h2, singleton_subset_iff.mp h1, hd.symm⟩

private theorem kcSpace_of_embedding {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [KCSpace Z] {f : Y → Z} (hf : IsEmbedding f) : KCSpace Y where
  isClosed_of_isCompact K hK := by
    have := (KCSpace.isClosed_of_isCompact _ (hK.image hf.continuous)).preimage hf.continuous
    rwa [preimage_image_eq _ hf.injective] at this

theorem kcSpace_iff [Nonempty X] :
    KCSpace (PrivateCocountableExtension X N) ↔ KCSpace X ∧ KCSpace N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨kcSpace_of_embedding (isClosedEmbedding_base (X := X) (N := N)).isEmbedding,
    kcSpace_of_embedding hc.isEmbedding⟩, fun h ↦ ?_⟩
  have := CocountableExtension.kcSpace_iff.mpr h
  exact kcSpace_of_embedding isClosedEmbedding_incl.isEmbedding

/-! ### Compact saturated sets -/

/-- Saturated subsets of a subspace are saturated in the whole space if each point outside the
subspace is missed by a neighbourhood of each point inside. -/
private theorem isSaturated_image {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f)
    (h : ∀ y z, (∀ U, IsOpen U → f y ∈ U → z ∈ U) → z ∈ range f) {S : Set Y}
    (hS : IsSaturated S) : IsSaturated (f '' S) := by
  rw [isSaturated_iff_forall_specLE] at hS ⊢
  rintro _ ⟨y, hy, rfl⟩ z hz
  rw [specLE_iff_forall_isOpen] at hz
  obtain ⟨w, rfl⟩ := h y z hz
  refine mem_image_of_mem f (hS y hy w (specLE_iff_forall_isOpen.mpr fun U hU hyU ↦ ?_))
  obtain ⟨O, hO, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
  exact hz O hO hyU

private theorem coherentSpace_of_embedding {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [CoherentSpace Z] {f : Y → Z} (hf : IsEmbedding f)
    (h : ∀ y z, (∀ U, IsOpen U → f y ∈ U → z ∈ U) → z ∈ range f) : CoherentSpace Y where
  isCompact_inter K L hK hsK hL hsL := by
    rw [hf.isCompact_iff, image_inter hf.injective]
    exact CoherentSpace.isCompact_inter _ _ (hK.image hf.continuous) (isSaturated_image hf h hsK)
      (hL.image hf.continuous) (isSaturated_image hf h hsL)

private theorem wellFilteredSpace_of_embedding {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] [WellFilteredSpace Z] {f : Y → Z} (hf : IsEmbedding f)
    (h : ∀ y z, (∀ U, IsOpen U → f y ∈ U → z ∈ U) → z ∈ range f) : WellFilteredSpace Y where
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
    obtain ⟨_, ⟨K, hK𝒦, rfl⟩, hs⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (image f '' 𝒦) (hne.image _) hd' (forall_mem_image.mpr fun K hK' ↦
        ⟨(hK K hK').1.image hf.continuous, isSaturated_image hf h (hK K hK').2⟩) O hO hz
    exact ⟨K, hK𝒦, image_subset_iff.mp hs⟩

private theorem range_of_specializes_incl (y : PrivateCocountableExtension X N)
    (z : CocountableExtension X N) (h : ∀ U, IsOpen U → incl y ∈ U → z ∈ U) : z ∈ range incl := by
  obtain x | ⟨⟨_ | x, a⟩, n⟩ := z
  · exact ⟨base x, rfl⟩
  · refine (h _ (CocountableExtension.isClopen_copy (none, a)).1.isOpen_compl ?_ (by simp)).elim
    cases y <;> simp [incl]
  · exact ⟨copy (x, a) n, rfl⟩

private theorem range_of_specializes_base (x : X) (z : PrivateCocountableExtension X N)
    (h : ∀ U, IsOpen U → base x ∈ U → z ∈ U) :
    z ∈ range (base : X → PrivateCocountableExtension X N) := by
  cases z with
  | base y => exact ⟨y, rfl⟩
  | copy j n =>
    exact (h _ (isClosed_copies (countable_singleton j)).isOpen_compl (by simp) (by simp)).elim

private theorem range_of_specializes_copy (j : X × I) (n : N) (z : PrivateCocountableExtension X N)
    (h : ∀ U, IsOpen U → copy j n ∈ U → z ∈ U) :
    z ∈ range (copy j : N → PrivateCocountableExtension X N) :=
  h _ (isOpenEmbedding_copy j).isOpen_range (mem_range_self n)

theorem coherentSpace_iff [Nonempty X] :
    CoherentSpace (PrivateCocountableExtension X N) ↔ CoherentSpace X ∧ CoherentSpace N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨coherentSpace_of_embedding
    (isClosedEmbedding_base (X := X) (N := N)).isEmbedding range_of_specializes_base,
    coherentSpace_of_embedding hc.isEmbedding (range_of_specializes_copy _)⟩, fun h ↦ ?_⟩
  have := CocountableExtension.coherentSpace_iff.mpr h
  exact coherentSpace_of_embedding isClosedEmbedding_incl.isEmbedding range_of_specializes_incl

theorem wellFilteredSpace_iff [Nonempty X] : WellFilteredSpace (PrivateCocountableExtension X N) ↔
    WellFilteredSpace X ∧ WellFilteredSpace N := by
  have hc := isClosedEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
  refine ⟨fun _ ↦ ⟨wellFilteredSpace_of_embedding
    (isClosedEmbedding_base (X := X) (N := N)).isEmbedding range_of_specializes_base,
    wellFilteredSpace_of_embedding hc.isEmbedding (range_of_specializes_copy _)⟩, fun h ↦ ?_⟩
  have := CocountableExtension.wellFilteredSpace_iff.mpr h
  exact wellFilteredSpace_of_embedding isClosedEmbedding_incl.isEmbedding range_of_specializes_incl

/-! ### Regular open sets, the Baire property and local compactness -/

/-- The extension is semiregular if and only if `N` is. -/
theorem semiregularSpace_iff [Nonempty X] [Nonempty N] :
    SemiregularSpace (PrivateCocountableExtension X N) ↔ SemiregularSpace N := by
  refine ⟨fun _ ↦ .of_isOpenEmbedding (isOpenEmbedding_copy (Classical.arbitrary X, I₀)),
    fun _ ↦ ⟨isTopologicalBasis_of_isOpen_of_nhds
      (fun U (hU : interior (closure U) = U) ↦ hU ▸ isOpen_interior) fun p U hp hU ↦ ?_⟩⟩
  obtain ⟨n₀⟩ := ‹Nonempty N›
  cases p with
  | base x =>
    let J : Set (X × I) := {j | base j.1 ∈ U ∧ ∀ n, copy j n ∈ U}
    let M : Set (PrivateCocountableExtension X N) := base '' (base ⁻¹' U) ∪ copies J
    have hMb (y : X) : base y ∈ M ↔ base y ∈ U := by simp [M]
    have hMc (j : X × I) (n : N) : copy j n ∈ M ↔ j ∈ J := by simp [M]
    have hM : IsOpen M := by
      obtain ⟨h1, -, h3⟩ := isOpen_iff.mp hU
      refine isOpen_iff.mpr ⟨by simpa only [preimage, hMb] using h1, fun j ↦ ?_, fun y hy ↦ ?_⟩
      · by_cases hj : j ∈ J <;> simp [preimage, hMc, hj]
      · obtain ⟨W, hW, hyW, hc⟩ := h3 y ((hMb y).mp hy)
        refine ⟨W ∩ base ⁻¹' U, hW.inter h1, ⟨hyW, (hMb y).mp hy⟩, hc.mono ?_⟩
        rintro j ⟨hj, n, hn⟩
        refine ⟨hj.1, ?_⟩
        by_contra! h
        exact hn ((hMc j n).mpr ⟨hj.2, h⟩)
    have hcl : closure M ⊆ (copies Jᶜ)ᶜ := by
      refine closure_minimal (fun q hq ↦ ?_) (isOpen_copies _).isClosed_compl
      cases q with
      | base y => simp
      | copy j n => simpa using (hMc j n).mp hq
    refine ⟨M, ?_, (hMb x).mpr hp, fun q hq ↦ ?_⟩
    · refine (interior_maximal subset_closure hM).antisymm' fun q hq ↦ ?_
      cases q with
      | base y =>
        obtain ⟨a, ha⟩ := exists_copy isOpen_interior hq
        have : (y, a) ∈ J := by simpa using hcl (interior_subset (ha n₀))
        exact (hMb y).mpr this.1
      | copy j n => exact (hMc j n).mpr (by simpa using hcl (interior_subset hq))
    · cases q with
      | base y => exact (hMb y).mp hq
      | copy j n => exact ((hMc j n).mp hq).2 n
  | copy j n =>
    obtain ⟨O, hO, hn, hOU⟩ := (SemiregularSpace.isTopologicalBasis (X := N))
      |>.exists_subset_of_mem_open (show n ∈ copy j ⁻¹' U from hp) (hU.preimage (continuous_copy j))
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

theorem nowhereLocallyCompactSpace_iff [Nonempty X] [Nonempty N] :
    NowhereLocallyCompactSpace (PrivateCocountableExtension X N) ↔
      NowhereLocallyCompactSpace N := by
  obtain ⟨n₀⟩ := ‹Nonempty N›
  refine ⟨fun h ↦ ⟨fun K hK ↦ ?_⟩, fun h ↦ ⟨fun K hK ↦ eq_empty_of_forall_notMem fun p hp ↦ ?_⟩⟩
  · have ho := isOpenEmbedding_copy (N := N) (Classical.arbitrary X, I₀)
    have := h.out _ (hK.image ho.continuous)
    exact image_eq_empty.mp (subset_empty_iff.mp
      ((ho.isOpenMap.image_interior_subset K).trans this.subset))
  · cases p with
    | base x =>
      refine CocountableExtension.not_countable_univ (((countable_missed isOpen_interior hp).union
        ((finite_met hK).countable.preimage (f := fun a : I ↦ (x, a))
          fun _ _ h ↦ congrArg Prod.snd h)).mono fun a _ ↦ ?_)
      by_cases ha : copy (x, a) n₀ ∈ interior K
      · exact Or.inr ⟨n₀, interior_subset ha⟩
      · exact Or.inl ⟨n₀, ha⟩
    | copy j n =>
      have := h.out _ ((isClosedEmbedding_copy j).isCompact_preimage hK)
      have hn : n ∈ interior (copy j ⁻¹' K) :=
        preimage_interior_subset_interior_preimage (continuous_copy j) hp
      exact (this ▸ hn : n ∈ (∅ : Set N))

/-- The extension is a Baire space if and only if `N` is. -/
theorem baireSpace_iff [Nonempty X] [Nonempty N] :
    BaireSpace (PrivateCocountableExtension X N) ↔ BaireSpace N := by
  refine ⟨fun _ ↦ (isOpenEmbedding_copy (N := N) (Classical.arbitrary X, I₀)).baireSpace,
    fun _ ↦ ⟨fun f ho hd ↦ ?_⟩⟩
  have hj (j : X × I) : Dense (copy j ⁻¹' ⋂ n, f n : Set N) := by
    rw [preimage_iInter]
    exact dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage (continuous_copy j)) fun n ↦
      (hd n).preimage (isOpenEmbedding_copy j).isOpenMap
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hp⟩ ↦ ?_
  obtain ⟨j, n, hn⟩ : ∃ j n, copy j n ∈ U := by
    cases p with
    | base x =>
      obtain ⟨a, ha⟩ := exists_copy hU hp
      exact ⟨_, _, ha (Classical.arbitrary N)⟩
    | copy j n => exact ⟨j, n, hp⟩
  obtain ⟨m, hm, hm'⟩ := (hj j).inter_open_nonempty _ (hU.preimage (continuous_copy j)) ⟨n, hn⟩
  exact ⟨_, hm, hm'⟩

omit [TopologicalSpace X] [TopologicalSpace N] in
private def move (j : X × I) (n₀ : N)
    (q : PrivateCocountableExtension X N × Set (PrivateCocountableExtension X N)) : N × Set N :=
  (toCopy j n₀ q.1, copy j ⁻¹' q.2)

open Classical in
/-- The first round in which the marked point is in a copy, if there is one. -/
private def entry
    (p : ℕ → PrivateCocountableExtension X N × Set (PrivateCocountableExtension X N)) : ℕ :=
  if h : ∃ n, (p n).1 ∉ range base then Nat.find h else 0

/-- The extension is strongly Choquet if and only if `X` and `N` are. -/
theorem stronglyChoquetSpace_iff [Nonempty X] [Nonempty N] :
    StronglyChoquetSpace (PrivateCocountableExtension X N) ↔
      StronglyChoquetSpace X ∧ StronglyChoquetSpace N := by
  classical
  obtain ⟨n₀⟩ := ‹Nonempty N›
  refine ⟨fun _ ↦ ⟨.of_retract continuous_base continuous_proj (proj_base (N := N)),
    .of_retract (continuous_copy (Classical.arbitrary X, I₀)) (continuous_toCopy _ n₀)
      (toCopy_copy _ n₀)⟩, fun ⟨hX, h⟩ ↦ ?_⟩
  obtain ⟨V, hv, hw⟩ := h.out
  obtain ⟨V', hv', hw'⟩ := hX.out
  let Move := PrivateCocountableExtension X N × Set (PrivateCocountableExtension X N)
  let tr (q : Move) : X × Set X := (proj q.1, base ⁻¹' q.2)
  have htr (q : Move) (hq : q.2 ∈ 𝓝 q.1) (hb : q.1 ∈ range base) :
      (tr q).2 ∈ 𝓝 (tr q).1 := by
    obtain ⟨x, hx⟩ := hb
    have : (tr q).1 = x := congrArg proj hx.symm
    rw [this]
    exact continuous_base.continuousAt.preimage_mem_nhds (hx ▸ hq)
  let ext (n : ℕ) (t : Fin n → Move) (q : Move) : ℕ → Move :=
    fun i ↦ if h : i < n then t ⟨i, h⟩ else q
  let e (n : ℕ) (t : Fin n → Move) (q : Move) : ℕ := entry (ext n t q)
  let R (n : ℕ) (t : Fin n → Move) (q : Move) (j : X × I) : Set N :=
    V (n - e n t q) (past (fun i ↦ move j n₀ (ext n t q (e n t q + i))) _) (move j n₀ q)
  have hmove (j : X × I) (m : N) (U) (hU : U ∈ 𝓝 (copy j m : PrivateCocountableExtension X N)) :
      (move j n₀ (copy j m, U)).2 ∈ 𝓝 (move j n₀ (copy j m, U)).1 := by
    change copy j ⁻¹' U ∈ 𝓝 (toCopy j n₀ (copy j m))
    rw [toCopy_copy j n₀ m]
    exact (continuous_copy j).continuousAt.preimage_mem_nhds hU
  let resp (n : ℕ) (t : Fin n → Move) (q : Move) : Set (PrivateCocountableExtension X N) :=
    match q.1 with
    | base _ => q.2 ∩ proj ⁻¹' V' n (tr ∘ t) (tr q)
    | copy j _ => copy j '' R n t q j
  have hresp (n : ℕ) (t : Fin n → Move) (q : Move) (hq : q.2 ∈ 𝓝 q.1) :
      resp n t q ∈ 𝓝 q.1 ∧ resp n t q ⊆ q.2 := by
    obtain ⟨x | ⟨j, m⟩, U⟩ := q
    · exact ⟨inter_mem hq (continuous_proj.continuousAt.preimage_mem_nhds
        (hv' n (tr ∘ t) _ (htr _ hq ⟨x, rfl⟩)).1), inter_subset_left⟩
    · obtain ⟨h1, h2⟩ := hv (n - e n t (copy j m, U)) (past (fun i ↦ move j n₀
        (ext n t (copy j m, U) (e n t (copy j m, U) + i))) _) _ (hmove j m U hq)
      refine ⟨?_, image_subset_iff.mpr h2⟩
      have := (isOpenEmbedding_copy (X := X) j).isOpenMap.image_mem_nhds h1
      rwa [show (move j n₀ (copy j m, U)).1 = m from toCopy_copy j n₀ m] at this
  refine ⟨resp, hresp, fun q hq hr ↦ ?_⟩
  by_cases hall : ∃ n, (q n).1 ∉ range base
  swap
  · push Not at hall
    obtain ⟨x, hx⟩ := hw' (tr ∘ q) (fun n ↦ htr _ (hq n) (hall n)) fun n x hx ↦ by
      have h := hr n hx
      obtain ⟨y, hy⟩ := hall n
      have h' : base x ∈ (q n).2 ∩ proj ⁻¹' V' n (tr ∘ past q n) (tr (q n)) := by
        simpa only [resp, ← hy] using h
      exact h'.2
    exact ⟨base x, hx⟩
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

/-! ### Closed retracts -/

/-- If all retracts of the extension are closed, then so are all retracts of `X`. -/
theorem closedRetracts_left (h : ClosedRetracts (PrivateCocountableExtension X N)) :
    ClosedRetracts X :=
  h.of_retract continuous_base continuous_proj proj_base

/-- If all retracts of the extension are closed, then so are all retracts of `N`. -/
theorem closedRetracts_right [Nonempty X] (h : ClosedRetracts (PrivateCocountableExtension X N)) :
    ClosedRetracts N := by
  obtain _ | ⟨⟨n₀⟩⟩ := isEmpty_or_nonempty N
  · exact ⟨fun A _ _ _ _ ↦ by rw [eq_empty_of_isEmpty A]; exact isClosed_empty⟩
  · exact h.of_retract (continuous_copy (Classical.arbitrary X, I₀)) (continuous_toCopy _ n₀)
      (toCopy_copy _ n₀)

section Retraction

variable {A : Set (PrivateCocountableExtension X N)}
  {f : PrivateCocountableExtension X N → PrivateCocountableExtension X N}

/-- If all retracts of `N` are closed, a retraction maps a point of the closure of its range outside
the range from `X` to `X`. -/
private theorem exists_base [ClosedRetracts N] (hf : Continuous f) (hfA : ∀ p, f p ∈ A)
    (he : EqOn f id A) {p : PrivateCocountableExtension X N} (hp : p ∈ closure A) (hpA : p ∉ A) :
    ∃ x y, p = base x ∧ f p = base y := by
  have key (j : X × I) : p ∈ copies {j} ↔ f p ∈ copies {j} := by
    have ho := isOpen_copies (X := X) (N := N) {j}
    have ho' := (isClosed_copies (X := X) (N := N) (countable_singleton j)).isOpen_compl
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩ <;> by_contra h'
    · obtain ⟨z, ⟨hz, hz'⟩, hzA⟩ :=
        mem_closure_iff.mp hp _ (ho.inter (ho'.preimage hf)) ⟨h, h'⟩
      exact hz' (by rwa [he hzA])
    · obtain ⟨z, ⟨hz, hz'⟩, hzA⟩ :=
        mem_closure_iff.mp hp _ (ho'.inter (ho.preimage hf)) ⟨h', h⟩
      rw [mem_preimage, he hzA] at hz'
      exact hz hz'
  cases p with
  | base x =>
    cases hy : f (base x) with
    | base y => exact ⟨x, y, rfl, rfl⟩
    | copy j n => simpa using (key j).mpr (hy ▸ by simp)
  | copy j n =>
    obtain ⟨i, hi, m, hm⟩ := (key j).mp (by simp)
    obtain rfl : i = j := hi
    have hmA : copy i m ∈ A := hm ▸ hfA _
    have hB : IsClosed (copy i ⁻¹' A : Set N) := by
      refine ClosedRetracts.out _ (fun k ↦ toCopy i m (f (copy i k)))
        ((continuous_toCopy i m).comp (hf.comp (continuous_copy i))) (fun k ↦ ?_) fun k hk ↦ ?_
      · by_cases h : f (copy i k) ∈ copies {i}
        · obtain ⟨l, hl, a, ha⟩ := h
          obtain rfl : l = i := hl
          change copy l (toCopy l m (f (copy l k))) ∈ A
          rw [ha, toCopy_copy l m a, ← ha]
          exact hfA _
        · change copy i (toCopy i m (f (copy i k))) ∈ A
          rwa [toCopy_of_notMem h]
      · change toCopy i m (f (copy i k)) = k
        rw [he hk]
        exact toCopy_copy i m k
    refine (hpA ?_).elim
    have : n ∈ closure (copy i ⁻¹' A : Set N) := by
      rwa [← (isOpenEmbedding_copy i).isOpenMap.preimage_closure_eq_closure_preimage
        (continuous_copy i)]
    exact hB.closure_subset this

/-- A retraction maps a σ-compact space `X` into the union of `X` and countably many copies. If all
retracts of `X` are closed, then the trace on `X` of a retract of the extension is closed. -/
private theorem isClosed_trace [ClosedRetracts X] [SigmaCompactSpace X] (hf : Continuous f)
    (hfA : ∀ p, f p ∈ A) (he : EqOn f id A) : IsClosed (base ⁻¹' A : Set X) := by
  classical
  obtain hA | ⟨a, ha⟩ := (base ⁻¹' A : Set X).eq_empty_or_nonempty
  · exact hA ▸ isClosed_empty
  have hc : Continuous (f ∘ base) := hf.comp continuous_base
  let S : Set (X × I) := ⋃ m, met (f ∘ base '' compactCovering X m)
  have hS : S.Countable :=
    countable_iUnion fun m ↦ (finite_met ((isCompact_compactCovering X m).image hc)).countable
  have hK : IsClopen (f ∘ base ⁻¹' (copies S) : Set X) :=
    ⟨(isClosed_copies hS).preimage hc, (isOpen_copies S).preimage hc⟩
  refine ClosedRetracts.out _ (fun x ↦ if f (base x) ∈ copies S then a else proj (f (base x)))
    (continuous_const.if (fun x hx ↦ ?_) (continuous_proj.comp hc)) (fun x ↦ ?_) fun x hx ↦ ?_
  · have hx : x ∈ frontier (f ∘ base ⁻¹' (copies S) : Set X) := hx
    simp [hK.frontier_eq] at hx
  · split_ifs with h
    · exact ha
    · have h' := hfA (base x)
      cases hy : f (base x) with
      | base y => exact (hy ▸ h' : base y ∈ A)
      | copy j n =>
        refine (h (hy ▸ copy_mem_copies.mpr ?_)).elim
        obtain ⟨m, hm⟩ := mem_iUnion.mp ((iUnion_compactCovering X).symm ▸ mem_univ x)
        exact mem_iUnion.mpr ⟨m, n, x, hm, hy⟩
  · have : f (base x) = base x := he hx
    simp [this, proj]

/-- Only countably many of the copies belonging to a point of `X` outside a retract meet the
retract. -/
private theorem countable_met [T1Space X] (hf : Continuous f) (hfA : ∀ p, f p ∈ A)
    (he : EqOn f id A) {x : X} (hx : base x ∉ A) : {a : I | (x, a) ∈ met A}.Countable := by
  have key {G : Set (PrivateCocountableExtension X N)} (hG : IsOpen G) (hxG : f (base x) ∈ G) :
      {a : I | ∃ n, copy (x, a) n ∈ A ∧ copy (x, a) n ∉ G}.Countable :=
    by
    refine (countable_missed (hG.preimage hf) hxG).mono ?_
    rintro a ⟨n, hn, hn'⟩
    exact ⟨n, fun h ↦ hn' (by rwa [mem_preimage, he hn] at h)⟩
  cases hy : f (base x) with
  | base y =>
    have hxy : y ≠ x := by
      rintro rfl
      exact hx (hy ▸ hfA _)
    have hxy : proj (f (base x)) ≠ x := hy ▸ hxy
    refine (key (isOpen_compl_singleton.preimage continuous_proj) hxy).mono ?_
    rintro a ⟨n, hn⟩
    exact ⟨n, hn, fun h ↦ h rfl⟩
  | copy j m =>
    refine ((key (isOpen_copies {j}) (hy ▸ by simp)).union (countable_singleton j.2)).mono ?_
    rintro a ⟨n, hn⟩
    by_cases ha : (x, a) = j
    · exact Or.inr (congrArg Prod.snd ha)
    · exact Or.inl ⟨n, hn, by simpa using ha⟩

end Retraction

/-- If `X` is Hausdorff and all retracts of `N` are closed, then all retracts of the extension are
closed. -/
theorem closedRetracts_of_t2Space [T2Space X] [ClosedRetracts N] :
    ClosedRetracts (PrivateCocountableExtension X N) := by
  refine ⟨fun A f hf hfA he ↦ isClosed_of_closure_subset fun p hp ↦ by_contra fun hpA ↦ ?_⟩
  obtain ⟨x, y, rfl, hy⟩ := exists_base hf hfA he hp hpA
  have hxy : x ≠ y := by
    rintro rfl
    exact hpA (hy ▸ hfA _)
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hxy
  obtain ⟨z, ⟨hz, hz'⟩, hzA⟩ := mem_closure_iff.mp hp _ ((hU.preimage continuous_proj).inter
    ((hV.preimage continuous_proj).preimage hf)) ⟨hxU, by simpa [hy, proj] using hyV⟩
  exact disjoint_left.mp hd hz (by rwa [mem_preimage, he hzA] at hz')

/-- Let `X` be a σ-compact space such that all retracts of `X` and of `N` are closed. If distinct
points of `X` have open neighbourhoods with countable intersection, then all retracts of the
extension are closed. -/
theorem closedRetracts_of_countable_inter [SigmaCompactSpace X] [ClosedRetracts X]
    [ClosedRetracts N] (hX : ∀ x y : X, x ≠ y → ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧
      y ∈ V ∧ (U ∩ V).Countable) : ClosedRetracts (PrivateCocountableExtension X N) := by
  have : T1Space X := ⟨fun x ↦ ClosedRetracts.out {x} (fun _ ↦ x) continuous_const
    (fun _ ↦ rfl) fun _ h ↦ h.symm⟩
  refine ⟨fun A f hf hfA he ↦ isClosed_of_closure_subset fun p hp ↦ by_contra fun hpA ↦ ?_⟩
  obtain ⟨x, y, rfl, hy⟩ := exists_base hf hfA he hp hpA
  have hxy : x ≠ y := by
    rintro rfl
    exact hpA (hy ▸ hfA _)
  obtain ⟨U, V, hU, hV, hxU, hyV, hc⟩ := hX x y hxy
  have hW : IsOpen (U ∩ (base ⁻¹' A)ᶜ) := hU.inter (isClosed_trace hf hfA he).isOpen_compl
  let J : Set (X × I) := {j | j.1 ∈ U ∩ V ∧ base j.1 ∉ A ∧ j ∈ met A}
  have hJ : J.Countable := by
    have h (z) (_ : z ∈ U ∩ V) :
        (Prod.mk z '' {a : I | base z ∉ A ∧ (z, a) ∈ met A}).Countable := by
      by_cases hz : base z ∈ A
      · simp [hz]
      · simpa only [hz, not_false_eq_true, true_and] using
          (countable_met hf hfA he hz).image (Prod.mk z)
    refine (hc.biUnion h).mono ?_
    rintro ⟨z, a⟩ ⟨hz, ha⟩
    exact mem_biUnion hz ⟨a, ha, rfl⟩
  obtain ⟨z, ⟨⟨hz, hzJ⟩, hz'⟩, hzA⟩ := mem_closure_iff.mp hp _
    (((hW.preimage continuous_proj).inter (isClosed_copies hJ).isOpen_compl).inter
      ((hV.preimage continuous_proj).preimage hf))
    ⟨⟨⟨hxU, hpA⟩, base_notMem_copies⟩, by simpa [hy, proj] using hyV⟩
  rw [mem_preimage, he hzA] at hz'
  cases z with
  | base z => exact hz.2 hzA
  | copy j n => exact hzJ (copy_mem_copies.mpr ⟨⟨hz.1, hz'⟩, hz.2, n, hzA⟩)

/-- If `X` is countable and all retracts of `X` and of `N` are closed, then all retracts of the
extension are closed. -/
theorem closedRetracts_of_countable [Countable X] [ClosedRetracts X] [ClosedRetracts N] :
    ClosedRetracts (PrivateCocountableExtension X N) :=
  have : SigmaCompactSpace X := sigmaCompactSpace_of_countable
  closedRetracts_of_countable_inter fun _ _ _ ↦
    ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, to_countable _⟩

/-! ### Cover games -/

open CoverGames SelectionPrinciples

variable {k : Kind} {r : Size}

/-- The disjoint sum of `X` and `N` is a closed subspace of the extension. -/
theorem isClosedEmbedding_sum [Nonempty X] :
    IsClosedEmbedding (Sum.elim base (copy (Classical.arbitrary X, Classical.arbitrary I)) :
      X ⊕ N → PrivateCocountableExtension X N) := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (Classical.arbitrary X, Classical.arbitrary I)
  refine .of_continuous_injective_isClosedMap (hb.continuous.sumElim hc.continuous) ?_ ?_
  · rintro (x | n) (y | l) h <;> simp_all
  · exact isClosedMap_sum.mpr ⟨hb.isClosedMap, hc.isClosedMap⟩

/-- The selection principles agree for the extension and the disjoint sum. -/
theorem wins_sequence_iff [Nonempty X] :
    Wins k r .sequence (PrivateCocountableExtension X N) ↔ Wins k r .sequence (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, fun h ↦
    (CocountableExtension.wins_sequence_iff.mpr h).of_isClosedEmbedding isClosedEmbedding_incl⟩

/-- The cover games with full memory agree for the extension and the disjoint sum. -/
theorem wins_history_iff [Nonempty X] :
    Wins k r .history (PrivateCocountableExtension X N) ↔ Wins k r .history (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, fun h ↦
    (CocountableExtension.wins_history_iff.mpr h).of_isClosedEmbedding isClosedEmbedding_incl⟩

/-- The countable subcover properties agree for the extension and the disjoint sum. -/
theorem countableSubcover_iff [Nonempty X] :
    CountableSubcover k (PrivateCocountableExtension X N) ↔ CountableSubcover k (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, fun h ↦
    (CocountableExtension.countableSubcover_iff.mpr h).of_isClosedEmbedding isClosedEmbedding_incl⟩

theorem lindelofSpace_iff [Nonempty X] :
    LindelofSpace (PrivateCocountableExtension X N) ↔ LindelofSpace (X ⊕ N) := by
  have hs := isClosedEmbedding_sum (X := X) (N := N)
  refine ⟨fun _ ↦ hs.LindelofSpace, fun h ↦ ?_⟩
  have := (CocountableExtension.lindelofSpace_iff (X := X) (N := N)).mpr h
  exact isClosedEmbedding_incl.LindelofSpace

/-- If the disjoint sum has the selection principle for ω-covers and groupable ω-subcovers, then so
does the extension. -/
theorem omegaChooseGroupable_lift [Nonempty X] (hM : Wins .omega .fin .sequence (X ⊕ N))
    (hG : OmegaChooseGroupable (X ⊕ N)) : OmegaChooseGroupable (PrivateCocountableExtension X N) :=
  (CocountableExtension.omegaChooseGroupable_lift hM hG).of_isClosedEmbedding isClosedEmbedding_incl

end PrivateCocountableExtension

end TopologyByExample
