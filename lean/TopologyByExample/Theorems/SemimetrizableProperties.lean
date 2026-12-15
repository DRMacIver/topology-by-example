/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.BiconnectedBridgeParacompact
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SeparationMore

/-!
# Semimetrizable spaces, symmetrizable Fréchet spaces and well-based spaces

* In a semimetrizable space every closed set is a countable intersection of open sets, hence
  semimetrizable normal spaces are perfectly normal.
* A Hausdorff symmetrizable Fréchet–Urysohn space is semimetrizable.
* A well-based space with `Gδ` points is first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.SatD

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Semimetrizable spaces -/

/-- Expand the layers of one level to a locally finite family of open sets inside the cover. -/
theorem exists_locallyFinite_expansion [CollectionwiseNormalSpace X] {ι : Type*}
    (A : ι → Set X) (F : ι → Set X) (hA : ∀ i, IsOpen (A i)) (hF : ∀ i, IsClosed (F i))
    (hFA : ∀ i, F i ⊆ A i) (hd : IsDiscreteFamily F) :
    ∃ G : ι → Set X, (∀ i, IsOpen (G i)) ∧ (∀ i, G i ⊆ A i) ∧ (∀ i, F i ⊆ G i) ∧
      LocallyFinite G := by
  obtain ⟨V, hVo, hFV, hVV⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hF hd
  have hCc : IsClosed (⋃ i, F i) := hd.locallyFinite.isClosed_iUnion hF
  obtain ⟨W, hWo, hCW, hWV⟩ := normal_exists_closure_subset hCc (isOpen_iUnion hVo)
    (iUnion_mono hFV)
  refine ⟨fun i ↦ V i ∩ W ∩ A i, fun i ↦ ((hVo i).inter hWo).inter (hA i),
    fun i ↦ inter_subset_right, fun i x hx ↦
      ⟨⟨hFV i hx, hCW (mem_iUnion.mpr ⟨i, hx⟩)⟩, hFA i hx⟩, ?_⟩
  intro x
  by_cases hx : x ∈ closure W
  · obtain ⟨β, hβ⟩ := mem_iUnion.mp (hWV hx)
    refine ⟨V β, (hVo β).mem_nhds hβ, (finite_singleton β).subset ?_⟩
    rintro α ⟨z, ⟨⟨hzV, -⟩, -⟩, hzβ⟩
    by_contra hne
    exact disjoint_left.mp (hVV (Ne.symm (by simpa using hne))) hzβ hzV
  · refine ⟨(closure W)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx, ?_⟩
    refine finite_empty.subset ?_
    rintro α ⟨z, ⟨⟨-, hzW⟩, -⟩, hzc⟩
    exact (hzc (subset_closure hzW)).elim

section Semi

variable [Develop.Semi X]

/-- The symmetric neighbourhood base of a semimetrizable space, chosen once and for all. -/
noncomputable def ball (n : ℕ) (x : X) : Set X :=
  Classical.choose (Develop.Semi.out (X := X)).2 n x

theorem ball_symm {n : ℕ} {x y : X} (h : y ∈ ball n x) : x ∈ ball n y :=
  (Classical.choose_spec (Develop.Semi.out (X := X)).2).1 n x y h

theorem ball_basis (x : X) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ ball n x) :=
  (Classical.choose_spec (Develop.Semi.out (X := X)).2).2 x

theorem ball_mem_nhds (n : ℕ) (x : X) : ball n x ∈ 𝓝 x :=
  (ball_basis x).mem_of_mem trivial

theorem mem_ball_self (n : ℕ) (x : X) : x ∈ ball n x :=
  mem_of_mem_nhds (ball_mem_nhds n x)

/-- The closed approximation of a set `W` from inside: the points whose `n`-th ball does not
come near the complement. -/
noncomputable def inner (W : Set X) (n : ℕ) : Set X :=
  (interior (⋃ c ∈ Wᶜ, ball n c))ᶜ

theorem isClosed_inner (W : Set X) (n : ℕ) : IsClosed (inner W n) :=
  isOpen_interior.isClosed_compl

theorem inner_subset (W : Set X) (n : ℕ) : inner W n ⊆ W := by
  intro x hx
  by_contra hxW
  refine hx (mem_interior_iff_mem_nhds.mpr (mem_of_superset (ball_mem_nhds n x) ?_))
  exact fun y hy ↦ mem_iUnion₂.mpr ⟨x, hxW, hy⟩

theorem inner_mono {W W' : Set X} (h : W ⊆ W') (n : ℕ) : inner W n ⊆ inner W' n := by
  refine compl_subset_compl.mpr (interior_mono ?_)
  exact iUnion₂_mono' fun c hc ↦ ⟨c, fun hcW ↦ hc (h hcW), subset_rfl⟩

theorem exists_mem_inner {W : Set X} (hW : IsOpen W) {x : X} (hx : x ∈ W) :
    ∃ n, x ∈ inner W n := by
  obtain ⟨n, -, hn⟩ := (ball_basis x).mem_iff.mp (hW.mem_nhds hx)
  refine ⟨n, fun h ↦ ?_⟩
  obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.mp (interior_subset h)
  exact hc (hn (ball_symm hxc))

/-- In a semimetrizable space every closed set is a countable intersection of open sets. -/
theorem isGδ_of_isClosed {C : Set X} (hC : IsClosed C) : IsGδ C := by
  have : C = ⋂ n, interior (⋃ c ∈ C, ball n c) := by
    refine Subset.antisymm (subset_iInter fun n c hc ↦ ?_) fun x hx ↦ ?_
    · exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (ball_mem_nhds n c)
        fun y hy ↦ mem_iUnion₂.mpr ⟨c, hc, hy⟩)
    · rw [← hC.closure_eq, mem_closure_iff_nhds_basis (ball_basis x)]
      intro n _
      obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.mp (interior_subset (mem_iInter.mp hx n))
      exact ⟨c, hc, ball_symm hxc⟩
  rw [this]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_interior

/-- Closed sets are `Gδ` in a semimetrizable space. -/
theorem semi_gdeltaSpace : GDeltaSpace X := ⟨fun _ h ↦ isGδ_of_isClosed h⟩

/-- **Semimetrizable normal spaces are perfectly normal.** -/
theorem semi_normal_perfectlyNormal [NormalSpace X] : PerfectlyNormalSpace X :=
  haveI := semi_gdeltaSpace (X := X)
  GDeltaSpace.perfectlyNormal

section Layers

variable {ι : Type*} (r : ι → ι → Prop) (A : ι → Set X)

/-- The union of the members of a family strictly below a given index. -/
def below (α : ι) : Set X := ⋃ β, ⋃ (_ : r β α), A β

/-- The `n`-th layer of the member `α`: the part of the closed approximation of `A α` not
covered by earlier members. -/
noncomputable def layer (n : ℕ) (α : ι) : Set X := inner (A α) n \ below r A α

omit [Develop.Semi X] in
theorem isOpen_below (hA : ∀ i, IsOpen (A i)) (α : ι) : IsOpen (below r A α) :=
  isOpen_iUnion fun β ↦ isOpen_iUnion fun _ ↦ hA β

theorem isClosed_layer (hA : ∀ i, IsOpen (A i)) (n : ℕ) (α : ι) : IsClosed (layer r A n α) :=
  (isClosed_inner _ n).sdiff (isOpen_below r A hA α)

variable [IsWellOrder ι r]

omit [TopologicalSpace X] [Develop.Semi X] in
/-- Every point lies in a member of a cover which is least for the well-order. -/
theorem exists_least (hcov : ∀ x : X, ∃ i, x ∈ A i) (x : X) :
    ∃ α, x ∈ A α ∧ x ∉ below r A α := by
  obtain ⟨i, hi⟩ := hcov x
  have hne : {α | x ∈ A α}.Nonempty := ⟨i, hi⟩
  have hwf : WellFounded r := IsWellOrder.wf
  refine ⟨hwf.min _ hne, hwf.min_mem _ hne, fun hx ↦ ?_⟩
  obtain ⟨β, hβ, hxβ⟩ := mem_iUnion₂.mp hx
  exact hwf.not_lt_min {α | x ∈ A α} hxβ hβ

theorem exists_mem_layer (hA : ∀ i, IsOpen (A i)) (hcov : ∀ x : X, ∃ i, x ∈ A i) (x : X) :
    ∃ n α, x ∈ layer r A n α := by
  obtain ⟨α, hxα, hxb⟩ := exists_least r A hcov x
  obtain ⟨n, hn⟩ := exists_mem_inner (hA α) hxα
  exact ⟨n, α, hn, hxb⟩

omit [IsWellOrder ι r] in
theorem layer_subset (n : ℕ) (α : ι) : layer r A n α ⊆ A α :=
  sdiff_subset.trans (inner_subset _ n)

/-- Each layer is a discrete family. -/
theorem isDiscreteFamily_layer (hA : ∀ i, IsOpen (A i)) (hcov : ∀ x : X, ∃ i, x ∈ A i)
    (n : ℕ) : IsDiscreteFamily (layer r A n) := by
  intro x
  obtain ⟨α, hxα, hxb⟩ := exists_least r A hcov x
  refine ⟨A α \ inner (below r A α) n, (hA α).sdiff (isClosed_inner _ n),
    ⟨hxα, fun h ↦ hxb (inner_subset _ n h)⟩, ?_⟩
  have key : ∀ i, ((A α \ inner (below r A α) n) ∩ layer r A n i).Nonempty → i = α := by
    rintro i ⟨z, ⟨hzα, hzin⟩, hzi, hzb⟩
    rcases trichotomous_of r i α with h | h | h
    · have hsub : A i ⊆ below r A α := fun y hy ↦ mem_iUnion₂.mpr ⟨i, h, hy⟩
      exact absurd (inner_mono hsub n hzi) hzin
    · exact h
    · exact absurd (mem_iUnion₂.mpr ⟨α, h, hzα⟩) hzb
  exact fun i j hi hj ↦ (key i hi).trans (key j hj).symm

end Layers

/-- **Collectionwise normal semimetrizable spaces are paracompact.** -/
theorem semi_collectionwiseNormal_paracompact [CollectionwiseNormalSpace X] :
    ParacompactSpace X := by
  classical
  have : T1Space X := (Develop.Semi.out (X := X)).1
  have : T4Space X := ⟨⟩
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hU ↦ ?_
  obtain ⟨r, hwo⟩ : ∃ r : U → U → Prop, IsWellOrder U r := ⟨_, WellOrderingRel.isWellOrder⟩
  let A : U → Set X := Subtype.val
  have hA : ∀ i, IsOpen (A i) := fun i ↦ hUo _ i.property
  have hcov : ∀ x : X, ∃ i, x ∈ A i := fun x ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hxu⟩
  have hn := fun n ↦ exists_locallyFinite_expansion A (layer r A n) hA (isClosed_layer r A hA n)
    (layer_subset r A n) (isDiscreteFamily_layer r A hA hcov n)
  choose G hGo hGU hFG hGlf using hn
  refine ⟨fun n ↦ range (G n), fun n v ⟨α, hα⟩ ↦ hα ▸ hGo n α, ?_, fun n ↦ (hGlf n).on_range, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, α, hx⟩ := exists_mem_layer r A hA hcov x
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨G n α, mem_range_self α, hFG n α hx⟩⟩
  · rintro n v ⟨α, rfl⟩
    exact ⟨α, α.property, hGU n α⟩

end Semi

/-! ### Symmetrizable Fréchet–Urysohn spaces -/

section Symmetrizable

variable [T2Space X]

/-- In a Hausdorff symmetrizable space, a convergent sequence eventually enters every ball about
its limit. -/
theorem eventually_mem_of_tendsto {B : ℕ → X → Set X} (hr : ∀ n x, x ∈ B n x)
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B n x ⊆ U) {y : ℕ → X} {x : X}
    (hy : Tendsto y atTop (𝓝 x)) (m : ℕ) : ∀ᶠ k in atTop, y k ∈ B m x := by
  by_contra hne
  obtain ⟨φ, hφ, hφm⟩ := Filter.extraction_of_frequently_atTop (not_eventually.mp hne)
  have hz : Tendsto (y ∘ φ) atTop (𝓝 x) := hy.comp hφ.tendsto_atTop
  have hK : IsClosed (insert x (range (y ∘ φ))) := hz.isCompact_insert_range.isClosed
  have hxA : x ∉ range (y ∘ φ) := by
    rintro ⟨k, hk⟩
    exact hφm k (hk ▸ hr m x)
  have hA : IsClosed (range (y ∘ φ)) := by
    rw [← isOpen_compl_iff, ho]
    intro w hw
    by_cases hwx : w = x
    · subst hwx
      refine ⟨m, ?_⟩
      rintro v hv ⟨k, rfl⟩
      exact hφm k hv
    · have hwK : w ∈ (insert x (range (y ∘ φ)))ᶜ := by
        rintro (rfl | h)
        · exact hwx rfl
        · exact hw h
      obtain ⟨n, hn⟩ := (ho _).mp hK.isOpen_compl w hwK
      exact ⟨n, fun v hv ↦ fun hvA ↦ hn hv (Or.inr hvA)⟩
  exact hxA (hA.mem_of_tendsto hz (Eventually.of_forall fun k ↦ mem_range_self k))

/-- **Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable.** -/
theorem frechet_t2_symmetrizable_semi [FrechetUrysohnSpace X] [Develop.Symmetrizable X] :
    Develop.Semi X := by
  obtain ⟨B, hr, hs, -, -, ho⟩ := Develop.Symmetrizable.out (X := X)
  have hmem : ∀ n x, B n x ∈ 𝓝 x := by
    intro n x
    by_contra hn
    have hx : x ∈ closure (B n x)ᶜ := by
      rw [closure_compl]
      exact fun h ↦ hn (mem_interior_iff_mem_nhds.mp h)
    obtain ⟨y, hyB, hy⟩ := mem_closure_iff_seq_limit.mp hx
    obtain ⟨k, hk⟩ := (eventually_mem_of_tendsto hr ho hy n).exists
    exact hyB k hk
  refine ⟨inferInstance, B, hs, fun x ↦ ?_⟩
  rw [hasBasis_iff]
  intro t
  refine ⟨fun ht ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hmem n x) hn⟩
  obtain ⟨n, hn⟩ := (ho _).mp isOpen_interior x (mem_interior_iff_mem_nhds.mpr ht)
  exact ⟨n, trivial, hn.trans interior_subset⟩

end Symmetrizable

/-! ### Well-based spaces -/

/-- **A well-based space with `Gδ` points is first countable.** -/
theorem wellBased_gdeltaPoints_firstCountable [RadialMore.WellBased X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨I, -, _, _, B, hB⟩ := RadialMore.WellBased.out x
  obtain ⟨f, hfo, hf⟩ := (h x).eq_iInter_nat
  have hxf (n : ℕ) : x ∈ f n := by
    have : x ∈ ⋂ n, f n := hf ▸ mem_singleton x
    exact mem_iInter.mp this n
  have hex (n : ℕ) : ∃ i, B i ⊆ f n := by
    obtain ⟨i, hi⟩ := hB.mem_iff.mp ((hfo n).mem_nhds (hxf n))
    exact ⟨i, hi⟩
  choose i hi using hex
  by_cases hb : ∃ k, ∀ n, i n ≤ k
  · obtain ⟨k, hk⟩ := hb
    have hsub : B k ⊆ {x} := by
      rw [hf]
      exact subset_iInter fun n ↦ (hB.antitone (hk n)).trans (hi n)
    have hnhds : ({x} : Set X) ∈ 𝓝 x := mem_of_superset (hB.mem k) hsub
    have : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun _ ↦ {x}) := by
      rw [hasBasis_iff]
      exact fun t ↦ ⟨fun ht ↦ ⟨0, trivial, singleton_subset_iff.mpr (mem_of_mem_nhds ht)⟩,
        fun ⟨_, _, ht⟩ ↦ mem_of_superset hnhds ht⟩
    exact this.isCountablyGenerated
  · simp only [not_exists, not_forall, not_le] at hb
    have : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B (i n)) := by
      rw [hasBasis_iff]
      refine fun t ↦ ⟨fun ht ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hB.mem (i n)) hn⟩
      obtain ⟨j, hj⟩ := hB.mem_iff.mp ht
      obtain ⟨n, hn⟩ := hb j
      exact ⟨n, trivial, (hB.antitone hn.le).trans hj⟩
    exact this.isCountablyGenerated

end TopologyByExample.SatD
