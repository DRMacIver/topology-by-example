/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SparseTwin010

/-!
# Compact subsets and quasicomponents of door spaces

Compact subsets of door spaces contain only finitely many nonisolated points,
and pairwise intersections of compact subsets are compact even without saturation.
A free ultrafilter with two limits gives a door space with disconnected quasicomponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem finite_isolated {K : Set X} (hk : IsCompact K)
    (ho : ∀ x ∈ K, IsOpen ({x} : Set X)) : K.Finite :=
  hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩)

/-- A space is well-filtered if each compact set contains only finitely many
nonisolated points. -/
theorem wellFiltered_of_finite_nonisolated_compacts
    (h : ∀ K : Set X, IsCompact K → (K ∩ {x | ¬IsOpen ({x} : Set X)}).Finite) :
    WellFilteredSpace X := by
  constructor
  rintro 𝒦 ⟨K, hK⟩ hd hk U hu hU
  have avoid (F : Set X) (hf : F.Finite) (A : Set X) (ha : A ∈ 𝒦) :
      ∃ B ∈ 𝒦, B ⊆ A ∧ B ∩ F ⊆ U := by
    induction F, hf using Set.Finite.induction_on with
    | empty => exact ⟨A, ha, subset_rfl, by simp⟩
    | @insert x F _ _ ih =>
      obtain ⟨B, hb, hab, hs⟩ := ih
      by_cases hx : x ∈ U
      · exact ⟨B, hb, hab, fun y hy ↦ hy.2.elim (fun e ↦ e.symm ▸ hx)
          (fun h ↦ hs ⟨hy.1, h⟩)⟩
      obtain ⟨C, hc, hn⟩ : ∃ C ∈ 𝒦, x ∉ C := by
        by_contra! hh
        exact hx (hU (mem_sInter.mpr hh))
      obtain ⟨D, hd', h1, h2⟩ := hd _ hb _ hc
      refine ⟨D, hd', h1.trans hab, fun y hy ↦ ?_⟩
      rcases hy.2 with e | h
      · exact (hn (e ▸ h2 hy.1)).elim
      exact hs ⟨h1 hy.1, h⟩
  obtain ⟨B, hb, hs, hav⟩ := avoid _ (h K (hk K hK).1) K hK
  have hf : (B ∩ Uᶜ).Finite := finite_isolated ((hk B hb).1.inter_right hu.isClosed_compl)
    fun _ hx ↦ by_contra fun hn ↦ hx.2 (hav ⟨hx.1, hs hx.1, hn⟩)
  obtain ⟨C, hc, hs', hav'⟩ := avoid _ hf B hb
  exact ⟨C, hc, fun _ hx ↦ by_contra fun hn ↦ hn (hav' ⟨hx, hs' hx, hn⟩)⟩

namespace DoorSpace

variable [DoorSpace X]

/-- Every singleton of a door space is locally closed. -/
theorem td : TDSpace X :=
  ⟨fun x ↦ (out {x}).elim IsOpen.isLocallyClosed IsClosed.isLocallyClosed⟩

private theorem finite_away {K A : Set X} (hk : IsCompact K) (ha : A ⊆ K)
    (hd : ∀ x ∈ A, ¬IsOpen ({x} : Set X))
    {V : Set X} (hv : IsOpen V) {y : X} (hy : y ∈ V) (hn : ¬IsOpen ({y} : Set X))
    (hdis : Disjoint A V) : A.Finite := by
  have hclosed (S : Set X) (hs : S ⊆ A) : IsClosed S := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isClosed_empty
    exact (out S).resolve_left fun ho ↦
      not_separated (hd x (hs hx)) hn ho hv hx hy (hdis.mono_left hs)
  have hc : IsCompact A := by
    have := hk.inter_right (hclosed A subset_rfl)
    rwa [inter_eq_self_of_subset_right ha] at this
  exact hc.finite (isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
    ⟨S, hclosed S hs, inter_eq_self_of_subset_left hs⟩)

/-- A compact subset of a door space contains at most finitely many nonisolated points. -/
theorem finite_nonisolated (K : Set X) (hk : IsCompact K) :
    (K ∩ {x | ¬IsOpen ({x} : Set X)}).Finite := by
  by_contra hn
  obtain ⟨A, ha, hi, hj⟩ := exists_infinite_subset_infinite_sdiff hn
  rcases out A with ho | hc
  · obtain ⟨y, hy⟩ := hi.nonempty
    exact hj (finite_away hk (sdiff_subset.trans inter_subset_left)
      (fun _ hx ↦ hx.1.2) ho hy (ha hy).2 disjoint_sdiff_left)
  obtain ⟨y, hy⟩ := hj.nonempty
  exact hi (finite_away hk (ha.trans inter_subset_left) (fun _ hx ↦ (ha hx).2)
    hc.isOpen_compl hy.2 hy.1.2 disjoint_compl_right)

/-- The finiteness of the nonisolated part of each compact set gives well-filteredness. -/
theorem wellFiltered : WellFilteredSpace X :=
  wellFiltered_of_finite_nonisolated_compacts finite_nonisolated

private theorem finite_overlap {K L : Set X} (hk : IsCompact K) (hl : IsCompact L)
    (ho : ∀ x ∈ K ∩ L, IsOpen ({x} : Set X)) : (K ∩ L).Finite := by
  by_contra hn
  obtain ⟨A, ha, hi, hj⟩ := exists_infinite_subset_infinite_sdiff hn
  let S := A ∪ (K ∩ {x | ¬IsOpen ({x} : Set X)})
  rcases out S with hop | hcl
  · have hf : (K ∩ Sᶜ).Finite := finite_isolated (hk.inter_right hop.isClosed_compl)
      fun _ hx ↦ by_contra fun hn ↦ hx.2 (.inr ⟨hx.1, hn⟩)
    apply hj
    refine hf.subset fun x hx ↦ ⟨hx.1.1, ?_⟩
    rintro (h | h)
    · exact hx.2 h
    exact h.2 (ho _ hx.1)
  have hf : (L ∩ S).Finite := finite_isolated (hl.inter_right hcl) fun x hx ↦ by
    rcases hx.2 with h | h
    · exact ho _ (ha h)
    exact ho _ ⟨h.1, hx.1⟩
  exact hi (hf.subset fun _ hx ↦ ⟨(ha hx).2, .inl hx⟩)

/-- In a door space the intersection of any two compact subsets is compact. -/
theorem compact_inter {K L : Set X} (hk : IsCompact K) (hl : IsCompact L) :
    IsCompact (K ∩ L) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hcover
  let F := (K ∩ L) ∩ {x | ¬IsOpen ({x} : Set X)}
  have hf : F.Finite := (finite_nonisolated _ hk).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (inter_subset_left.trans hcover)
  let V := ⋃ i ∈ s, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have hr := finite_overlap (hk.inter_right hv.isClosed_compl) (hl.inter_right hv.isClosed_compl)
    (fun _ hx ↦ by_contra fun hn ↦ hx.1.2 (hs ⟨⟨hx.1.1, hx.2.1⟩, hn⟩))
  obtain ⟨t, ht⟩ := hr.isCompact.elim_finite_subcover U ho fun _ hx ↦ hcover ⟨hx.1.1, hx.2.1⟩
  refine ⟨s ∪ t, fun x hx ↦ ?_⟩
  by_cases h : x ∈ V
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hm⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (ht ⟨⟨hx.1, h⟩, hx.2, h⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hm⟩

/-- In particular, the saturated compact subsets are closed under binary intersection. -/
theorem coherent : CoherentSpace X := ⟨fun _ _ hk _ hl _ ↦ compact_inter hk hl⟩

end DoorSpace

/-- An ultrafilter decides between every set and its complement. -/
theorem UniformUltrafilterOmegaOne.door : DoorSpace UniformUltrafilterOmegaOne := by
  constructor
  intro A
  rcases ultra.mem_or_compl_mem A with h | h
  · exact .inl (isOpen_iff.mpr (.inl h))
  exact .inr (isOpen_compl_iff.mp (isOpen_iff.mpr (.inl h)))

/-- In an ultranormal space disjoint components give a clopen separator. -/
theorem UltranormalSpace.connectedQuasicomponents [UltranormalSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : connectedComponent x ≠ connectedComponent y := fun he ↦
    hy (he.symm ▸ mem_connectedComponent)
  obtain ⟨U, hu, h1, h2⟩ := UltranormalSpace.out _ _ isClosed_connectedComponent
    isClosed_connectedComponent (connectedComponent_disjoint hn)
  exact ⟨U, hu, h1 mem_connectedComponent, h2 mem_connectedComponent⟩

namespace TwinUltrafilterLimits

/-- Two limit points added to a discrete sequence. -/
def Space := ℕ ⊕ Bool

/-- The isolated points. -/
def point (n : ℕ) : Space := Sum.inl n

/-- Both limits have the same trace filter on the isolated points. -/
def limit (b : Bool) : Space := Sum.inr b

instance : TopologicalSpace Space where
  IsOpen U := ∀ b, limit b ∈ U → point ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hu hv := fun b h ↦ inter_mem (hu b h.1) (hv b h.2)
  isOpen_sUnion U hu := by
    rintro b ⟨V, hv, hx⟩
    exact mem_of_superset (hu _ hv b hx) (preimage_mono (subset_sUnion_of_mem hv))

instance : Nontrivial Space := ⟨limit false, limit true, fun h ↦ Bool.false_ne_true (Sum.inr.inj h)⟩

private theorem apart (n : ℕ) (b : Bool) : limit b ≠ point n := by
  intro he
  cases he

private theorem isolated (n : ℕ) : IsClopen ({point n} : Set Space) := by
  refine ⟨?_, fun b hb ↦ (apart n b hb).elim⟩
  apply isOpen_compl_iff.mp
  intro _ _
  apply hyperfilter_le_cofinite
  exact (eventually_cofinite_ne n).mono fun _ h e ↦ h (Sum.inl.inj e)

instance : T1Space Space := by
  constructor
  rintro (n | b)
  · exact (isolated n).1
  apply isOpen_compl_iff.mp
  intro _ _
  exact mem_of_superset univ_mem fun n _ h ↦ apart n b (Eq.symm h)

/-- Either a set or its complement has large trace on the isolated points. -/
theorem door : DoorSpace Space := by
  constructor
  intro A
  rcases (hyperfilter ℕ).mem_or_compl_mem (point ⁻¹' A) with h | h
  · exact .inl (fun _ _ ↦ h)
  exact .inr (isOpen_compl_iff.mp (fun _ _ ↦ h))

/-- The two limits lie in distinct components but admit no clopen separator. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  have hn : limit true ∉ connectedComponent (limit false) := by
    intro he
    have hd : limit false ≠ limit true := fun e ↦ Bool.false_ne_true (Sum.inr.inj e)
    obtain ⟨z, hz, hp, hq⟩ := isPreconnected_connectedComponent _
      _ (isClosed_singleton (x := limit true)).isOpen_compl
        (isClosed_singleton (x := limit false)).isOpen_compl
      (fun x _ ↦ (em (x = limit false)).elim
        (fun e ↦ Or.inl (fun ex ↦ hd (e.symm.trans ex))) Or.inr)
      ⟨_, mem_connectedComponent, hd⟩ ⟨_, he, Ne.symm hd⟩
    rcases z with n | (_ | _)
    · exact (isolated n).compl.connectedComponent_subset (apart n false) hz rfl
    · exact hq rfl
    exact hp rfl
  obtain ⟨U, hu, hx, hy⟩ := ConnectedQuasicomponents.out hn
  exact Ultrafilter.compl_mem_iff_notMem.mp
    (show (point ⁻¹' U)ᶜ ∈ hyperfilter ℕ from hu.1.isOpen_compl true hy) (hu.2 false hx)

end TwinUltrafilterLimits

end TopologyByExample
