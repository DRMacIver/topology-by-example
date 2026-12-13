/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
public import TopologyByExample.Spaces.IntegerBroom
import all TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
import all TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

/-!
# Noetherian spaces and subspaces

Real images and convergent sequences give two general tests for Noetherianity.
We also test right order spaces and several examples with few open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NoetherianValues

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real image of a preconnected Noetherian space is a singleton or empty. -/
theorem stronglyConnected [NoetherianSpace X] [PreconnectedSpace X] :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y => ?_⟩
  have := NoetherianSpace.range f f.continuous
  have := NoetherianSpace.discrete (α := range f)
  exact (isPreconnected_range f.continuous).isDiscrete_iff_subsingleton.mp
    ⟨inferInstance⟩ (mem_range_self x) (mem_range_self y)

private theorem minimal_preimage [NoetherianSpace X] {Y : Type*} [Infinite Y] (u : Y → X) :
    ∃ s : Set X, (u ⁻¹' s).Infinite ∧
      ∀ U, IsOpen U → (s ∩ U).Nonempty → (u ⁻¹' (s ∩ Uᶜ)).Finite := by
  obtain ⟨C, hC, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Closeds X))
    {C : Closeds X | (u ⁻¹' (C : Set X)).Infinite} ⟨⊤, infinite_univ⟩
  refine ⟨C, hC, ?_⟩
  rintro U hU ⟨x, hxc, hx⟩
  by_contra h'
  apply hmin (C ⊓ ⟨Uᶜ, hU.isClosed_compl⟩) h'
  exact lt_of_le_not_ge inf_le_left (fun H => (H hxc).2 hx)

private theorem minimal [NoetherianSpace X] [Infinite X] :
    ∃ s : Set X, s.Infinite ∧ ∀ U, IsOpen U → (s ∩ U).Nonempty → (s ∩ Uᶜ).Finite :=
  minimal_preimage (id : X → X)

/-- A sequence visits a minimal closed set infinitely often, yielding a convergent subsequence. -/
theorem sequentiallyCompact [NoetherianSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ => ?_⟩
  obtain ⟨C, hC, hmin⟩ := minimal_preimage u
  obtain ⟨n, hn⟩ := hC.nonempty
  exact ⟨u n, mem_univ _, exists_strictMono_tendsto_of_finite hC
    fun U hU hx => hmin U hU ⟨u n, hn, hx⟩⟩

/-- In a minimal infinite closed set, every injective sequence tends to every point. -/
theorem finite [NoetherianSpace X] [UniqueSequentialLimitsSpace X] : Finite X := by
  by_contra! h
  obtain ⟨C, hC, hmin⟩ := minimal (X := X)
  let u := hC.natEmbedding
  have ht (x : C) : Tendsto (fun n => (u n : X)) atTop (𝓝 (x : X)) := by
    refine tendsto_def.mpr fun U hU => ?_
    obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hU
    have hf := (hmin V hv ⟨x, x.property, hx⟩).preimage
      (Subtype.val_injective.comp u.injective).injOn
    filter_upwards [hf.eventually_cofinite_notMem.filter_mono Nat.cofinite_eq_atTop.ge] with n hn
    exact hvu (by by_contra hu; exact hn ⟨(u n).property, hu⟩)
  exact Nat.zero_ne_one (u.injective (Subtype.ext
    (UniqueSequentialLimitsSpace.eq_of_tendsto (ht (u 0)) (ht (u 1)))))

/-- A minimal infinite closed set has no isolated points. -/
theorem finite_of_scattered [NoetherianSpace X] [h : ScatteredSpace X] : Finite X := by
  by_contra! hi
  obtain ⟨C, hC, hmin⟩ := minimal (X := X)
  obtain ⟨x, hx, U, hu, hu'⟩ := scatteredSpace_iff_exists_isolated.mp h C hC.nonempty
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  apply hC
  refine ((hmin V hv ⟨x, hx, hxv⟩).union (finite_singleton x)).subset fun y hy => ?_
  by_cases h : y ∈ V
  · exact Or.inr (hu' ⟨hvu h, hy⟩)
  · exact Or.inl ⟨hy, h⟩

/-- Upper topology on a well-order. -/
theorem upper (α : Type*) [LinearOrder α] [WellFoundedLT α] : NoetherianSpace (WithUpper α) := by
  refine noetherianSpace_iff_isCompact.mpr fun s => ?_
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact isCompact_empty
  obtain ⟨x, hx, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := α)) s hs
  refine isCompact_of_finite_subcover fun U hU hcover => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hx)
  refine ⟨{i}, fun y hy => mem_iUnion₂.mpr ⟨i, by simp, ?_⟩⟩
  exact IsUpper.isUpperSet_of_isOpen (hU i) (le_of_not_gt (hmin y hy)) hi

open RightOrderSourceRepresentatives in
/-- The right-hand summand has an infinite strictly descending chain. -/
theorem joined : ¬NoetherianSpace (WithUpper JoinedOrder) := by
  intro h
  let f : ℕ → WithUpper JoinedOrder := fun n =>
    WithUpper.toUpper (toLex (Sum.inr (OrderDual.toDual n)))
  have ha : StrictAnti f := fun _ _ h => Sum.Lex.inr_lt_inr_iff.mpr h
  obtain ⟨i, hi⟩ := (NoetherianSpace.isCompact (range f)).elim_directed_cover
    (fun n => Ioi (f n)) (fun _ => isOpen_Ioi)
    (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n + 1, ha n.lt_succ_self⟩)
    (Monotone.directed_le (fun _ _ h => Ioi_subset_Ioi (ha.antitone h)))
  exact lt_irrefl (f i) (hi (mem_range_self i))

/-- The cofinite modification of right rays on the extended countable ordinals. -/
theorem cofiniteRightRay : NoetherianSpace CofiniteRightRayOmegaOnePlusOne :=
  noetherianSpace_iff_isCompact.mpr CofiniteRightRayOmegaOnePlusOne.isCompact_any

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- A column of isolated grid points. -/
theorem grid : ¬NoetherianSpace Point := by
  intro h
  let f := fun n : ℕ => Point.cell n 0
  have hi : Function.Injective f := by intro i j h; exact (Point.cell.inj h).1
  apply infinite_range_of_injective hi
  apply isolated_compact_finite (NoetherianSpace.isCompact _)
  · rintro ⟨n, hn⟩; cases hn
  · rintro ⟨n, hn⟩; cases hn

open Spaces.TorsionHomeoNonCompactOpenSpace in
/-- An infinite set of isolated leaves. -/
theorem leaves : ¬NoetherianSpace Point := by
  intro h
  let f := fun n : ℕ => Point.leaf n 0
  have hi : Function.Injective f := by intro i j h; exact (Point.leaf.inj h).1
  apply infinite_range_of_injective hi
  apply finite_of_isolated (NoetherianSpace.isCompact _)
  · rintro ⟨n, hn⟩; cases hn
  · rintro m ⟨n, hn⟩; cases hn

/-- The spoke space has an infinite Hausdorff quotient. -/
theorem broom : ¬NoetherianSpace IntegerBroom := by
  intro h
  have : NoetherianSpace IntegerBroom.Spokes :=
    OpenExtension.isEmbedding_some.isInducing.noetherianSpace
  have : NoetherianSpace CombSpace.teeth :=
    noetherianSpace_of_surjective (Prod.snd : IntegerBroom.Spokes → CombSpace.teeth)
      continuous_snd (fun y => ⟨(WithUpper.toUpper 0, y), rfl⟩)
  have := NoetherianSpace.finite (α := CombSpace.teeth)
  let f : ℕ → CombSpace.teeth := fun n => ⟨_, CombSpace.one_div_succ_mem_teeth n⟩
  have hi : Function.Injective f := by
    intro i j he
    simpa [f, one_div] using congrArg Subtype.val he
  have := Finite.of_injective f hi
  exact not_finite ℕ

private theorem ultrafilter_test {f : ℕ → X} (hf : Function.Injective f)
    (ho : ∀ s : Set ℕ, s ∈ hyperfilter ℕ → IsOpen (f '' s)) : ¬NoetherianSpace X := by
  intro h
  obtain ⟨u, hu, hc⟩ : ∃ u : ℕ → ℕ, Function.Injective u ∧ (range u)ᶜ ∈ hyperfilter ℕ := by
    rcases (hyperfilter ℕ).mem_or_compl_mem (range fun n : ℕ => 2 * n) with h | h
    · refine ⟨fun n => 2 * n + 1, fun i j hij => by dsimp at hij; omega, ?_⟩
      apply mem_of_superset h
      rintro _ ⟨n, rfl⟩ ⟨m, he⟩
      change 2 * m + 1 = 2 * n at he
      omega
    · exact ⟨fun n => 2 * n, fun i j hij => by dsimp at hij; omega, h⟩
  apply infinite_range_of_injective (hf.comp hu)
  apply (NoetherianSpace.isCompact _).finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, ho (insert (u n) (range u)ᶜ) (mem_of_superset hc (subset_insert ..)), ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨⟨i, hi, he⟩, m, rfl⟩
    obtain rfl := hf he
    exact congrArg f (hi.resolve_right (fun h => h (mem_range_self m)))
  · exact singleton_subset_iff.mpr ⟨⟨u n, mem_insert .., rfl⟩, mem_range_self n⟩

open CompactUltrafilterTopology in
/-- One parity class is an infinite discrete subspace. -/
theorem ultrafilter : ¬NoetherianSpace CompactUltrafilterTopology := by
  refine ultrafilter_test nat_injective fun s hs => isOpen_iff.mpr (Or.inr ⟨?_, ?_⟩)
  · exact mem_of_superset hs fun n hn => mem_image_of_mem _ hn
  · rintro ⟨n, _, hn⟩
    exact (nat_ne_infty n hn).elim

open CompactUltrafilterDoubledCantor in
/-- The same subspace persists among the natural points of the doubled space. -/
theorem doubled : ¬NoetherianSpace CompactUltrafilterDoubledCantor := by
  refine ultrafilter_test (f := nat) (fun _ _ h => nat.inj h) fun s hs =>
    isOpen_iff.mpr ⟨fun _ => mem_of_superset hs fun n hn => mem_image_of_mem _ hn, ?_, ?_, ?_⟩
  · rintro ⟨n, _, hn⟩; cases hn
  · have he : base ⁻¹' (nat '' s) = ∅ := by ext; simp
    rw [he]
    exact isOpen_empty
  · rintro c ⟨n, _, hn⟩; cases hn

open OpenProblems.Solutions.TbeOp4927

private theorem compact_inter_cover (S : Set Space) (F A B : Finset ℤ) :
    IsCompact (S ∩ sp (cover F A B)) := by
  change IsCompact (S ∩ (sp (F : Set ℤ) ∪ (⋃ k ∈ A, sp (a k)) ∪ ⋃ k ∈ B, sp (g k)))
  simp only [inter_union_distrib_left, inter_iUnion]
  refine IsCompact.union (IsCompact.union ?_ (A.finite_toSet.isCompact_biUnion ?_))
    (B.finite_toSet.isCompact_biUnion ?_)
  · exact ((show (sp (F : Set ℤ)).Finite from F.finite_toSet).subset inter_subset_right).isCompact
  · intro k _
    refine isCompact_of_forall fun C hC h => ?_
    rcases isClosed_iff.mp hC with rfl | hc
    · exact subset_univ _
    exact inter_subset_right.trans
      (hc.2.1 k (h.mono (inter_subset_inter_right _ inter_subset_right)))
  · intro k _
    refine isCompact_of_forall fun C hC h => ?_
    rcases isClosed_iff.mp hC with rfl | hc
    · exact subset_univ _
    exact inter_subset_right.trans ((g_subset_G k).trans
      (hc.2.2 k (h.mono (inter_subset_inter_right _ inter_subset_right))))

/-- Every subset of the homogeneous integer space is compact. -/
theorem integers : NoetherianSpace Space := by
  classical
  refine noetherianSpace_iff_isCompact.mpr fun S => ?_
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hC : IsCl (U i)ᶜ := isClosed_iff.mp (hU i).isClosed_compl
  have hn : ((U i)ᶜ : Set ℤ) ≠ univ := fun he => (he ▸ mem_univ (val x) : x ∈ (U i)ᶜ) hi
  obtain ⟨F, A, B, hsub⟩ := (hC.resolve_left hn).1
  obtain ⟨t, ht⟩ := (compact_inter_cover S F A B).elim_finite_subcover U hU
    (inter_subset_left.trans hcov)
  refine ⟨insert i t, fun y hy => ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., h⟩
  obtain ⟨j, hj, hjy⟩ := mem_iUnion₂.mp (ht ⟨hy, hsub h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjy⟩

end TopologyByExample.NoetherianValues
