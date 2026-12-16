/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.RealAndMetric.Bundle11
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle11
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.General.Bundle20`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SemimetrizableProperties
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.TightMorePowers
section _Consolidated_002

/-!
# Tightness of discrete powers and compact sets in the strong ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal Ordinal

private theorem omega_coords : Nonempty (OmegaOne ↪ unitInterval) := by
  apply (Cardinal.le_def _ _).mp
  change #(ω₁ : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, mk_unitInterval]
  exact aleph_one_le_continuum

private theorem excluded_power {I : Type} (e : OmegaOne ↪ I) :
    ¬ CountablyTightSpace (I → ℕ) ∧ ¬ RadialSpace (I → ℕ) := by
  obtain ⟨g,hg⟩ := e.injective.hasLeftInverse
  let f : (OmegaOne → Bool) → I → ℕ := fun u i ↦ (u (g i)).toNat
  let r : (I → ℕ) → OmegaOne → Bool := fun v j ↦ decide (v (e j) ≠ 0)
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.toNat)).comp (continuous_apply (g i))
  have hr : Continuous r := continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := fun n : ℕ ↦ decide (n ≠ 0))).comp (continuous_apply (e j))
  have hid : Function.LeftInverse r f := by
    intro u
    funext j
    simp only [r,f,hg j]
    cases u j <;> rfl
  constructor
  · intro h
    apply CompactHausdorff.not_countablyTight_cantorCube_omegaOne
    constructor
    intro A x hx
    obtain ⟨C, hs, hc, hm⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨r '' C, ?_, hc.image _, image_closure_subset_closure_image hr ⟨f x,hm,hid x⟩⟩
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨z,hz,rfl⟩ := hs hy
    rwa [hid z]
  · intro h
    apply CompactHausdorff.not_radial_cantorCube_omegaOne
    apply RadialSpace.of_net
    intro A x hx
    obtain ⟨S, hn, hl, hw, hs, ht⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨S,hn,hl,hw,r ∘ Subtype.val, ?_, ?_⟩
    · intro i
      obtain ⟨z,hz,he⟩ := hs i.property
      rwa [Function.comp_apply, ← he, hid z]
    · simpa only [hid x] using (hr.tendsto _).comp ht

/-- A continuum power contains the Cantor cube of weight ℵ₁ as a retract. -/
theorem NaturalsContinuumPower.not_tight : ¬ CountablyTightSpace NaturalsContinuumPower :=
  (excluded_power omega_coords.some).1

/-- The larger power also contains that retract. -/
theorem NaturalsSupercontinuumPower.not_tight :
    ¬ CountablyTightSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).1

/-- A retraction onto the Cantor cube of weight ℵ₁ rules out radiality. -/
theorem NaturalsSupercontinuumPower.not_radial : ¬ RadialSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).2

namespace StrongUltrafilter

private theorem thin_one {A : Set ℕ} (ha : A.Infinite) (F : Free) :
    ∃ B ⊆ A, B.Infinite ∧ B ∉ F.val := by
  have := ha.to_subtype
  let e := Infinite.natEmbedding A
  let f : ℕ → ℕ := fun n ↦ e n
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let g : ℕ → ℕ := fun n ↦ f (2*n)
  let k : ℕ → ℕ := fun n ↦ f (2*n+1)
  have hg : (range g).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  have hk : (range k).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  by_cases h : range g ∈ F.val
  · refine ⟨range k, range_subset_iff.mpr (fun n ↦ (e (2*n+1)).property), hk, ?_⟩
    intro h'
    obtain ⟨x,⟨n,rfl⟩,m,hm⟩ := Filter.nonempty_of_mem (inter_mem h h')
    have he : 2*m+1 = 2*n := hf hm
    omega
  exact ⟨range g, range_subset_iff.mpr (fun n ↦ (e (2*n)).property), hg, h⟩

private theorem thin {A : Set ℕ} (ha : A.Infinite) {s : Set Free} (hs : s.Finite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ F ∈ s, B ∉ F.val := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨A,Subset.rfl,ha,by simp⟩
  | @insert F s _ _ ih =>
    obtain ⟨B,hb,hb',hh⟩ := ih
    obtain ⟨C,hc,hc',hg⟩ := thin_one hb' F
    refine ⟨C,hc.trans hb,hc',?_⟩
    rintro G (rfl|hg')
    · exact hg
    · exact fun h ↦ hh G hg' (mem_of_superset h hc)

/-- A compact set contains only finitely many free ultrafilters. An infinite
natural part could be thinned to a closed discrete subset avoiding them all. -/
theorem anticompact : AnticompactSpace StrongUltrafilter := by
  constructor
  intro K hk
  have hc : IsClosed (range free) :=
    isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  have hs : (K ∩ range free).Finite := by
    apply (hk.inter_right hc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨hF, F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext x
    constructor
    · rintro ⟨h, -, G, rfl⟩
      rcases h with he | ⟨n, hn⟩
      · exact he
      · exact (nat_ne_free n G hn).elim
    · rintro rfl
      exact ⟨Or.inl rfl,hF,mem_range_self _⟩
  have hfin : (free ⁻¹' K).Finite :=
    (hs.preimage free_injective.injOn).subset fun F hF ↦ ⟨hF,mem_range_self F⟩
  have ht : (nat ⁻¹' K).Finite := by
    by_contra hin
    obtain ⟨B,hb,hi,ha⟩ := thin hin hfin
    have hd : (K ∩ clopenSet B).Finite := by
      apply (hk.inter_right (isClopen_clopenSet B).1).finite
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rw [forall_iff]
      constructor
      · intro n hn
        exact ⟨_, isOpen_singleton_nat n, by simp [hn]⟩
      · intro F hF
        exact (ha F hF.1 hF.2).elim
    exact hi ((hd.preimage nat_injective.injOn).subset fun n hn ↦ ⟨hb hn, hn⟩)
  apply ((ht.image nat).union hs).subset
  rw [Set.subset_def, forall_iff]
  exact ⟨fun n hn ↦ Or.inl ⟨n,hn,rfl⟩,fun F hF ↦ Or.inr ⟨hF,mem_range_self _⟩⟩

end StrongUltrafilter

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.TightnessNetworkBounds
section _Consolidated_003

/-!
# Anticompactness without separation, and σ-locally finite networks of locally countable spaces

A space with no nontrivial convergent sequence, all of whose compact subspaces are hereditarily
Lindelöf, is anticompact. The proof of the corresponding theorem for sequentially discrete spaces
uses sequential discreteness only through the *thinning property*: every point has an open
neighbourhood missing infinitely many points of any given infinite set. This holds in a space with
no nontrivial convergent sequence, and no separation axiom is needed. The hypothesis on compact
subspaces holds in hereditarily Lindelöf spaces, in spaces with a σ-locally finite network, and in
locally countable spaces.

A locally countable paracompact space has a σ-locally finite network consisting of singletons.
A locally countable space of countable spread has at most `ℵ₁` points, hence at most `𝔠`.

## Main results

* `TopologyByExample.SatN.anticompactSpace_of_hereditarilyLindelofSpace`
* `TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork`
* `TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace`
* `TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace`
* `TopologyByExample.SatN.mk_le_aleph_one_of_countableSpread`
* `TopologyByExample.SatN.mk_le_continuum_of_countableSpread`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SatN

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### The thinning property -/

/-- Every point has an open neighbourhood missing infinitely many points of any infinite set. -/
def Thinning (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Infinite → ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite

/-- A space with no nontrivial convergent sequence has the thinning property: otherwise an
injective enumeration of an infinite set converges to a point. -/
theorem thinning_of_not_hasNontrivialConvergentSequence
    (hn : ¬HasNontrivialConvergentSequence X) : Thinning X := by
  intro A hA x
  by_contra! h
  let a := hA.natEmbedding A
  have ht : Tendsto (fun n ↦ (a n : X)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    have hfin : {n | (a n : X) ∉ U}.Finite := by
      refine Set.Finite.of_finite_image (f := fun n ↦ (a n : X))
        ((h U hU hxU).subset ?_)
        (Subtype.val_injective.comp a.injective).injOn
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(a n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact mem_of_superset hfin.compl_mem_cofinite fun n hn ↦ not_not.1 hn
  exact hn ⟨fun n ↦ (a n : X), x, Subtype.val_injective.comp a.injective, ht⟩

/-- Every finite set has an open neighbourhood missing infinitely many points of an infinite
set, in a space with the thinning property. -/
theorem Thinning.exists_superset (hT : Thinning X) {A : Set X} (hA : A.Infinite) {E : Set X}
    (hE : E.Finite) : ∃ U : Set X, IsOpen U ∧ E ⊆ U ∧ (A \ U).Infinite := by
  induction E, hE using Set.Finite.induction_on with
  | empty => exact ⟨∅, isOpen_empty, subset_rfl, by simpa using hA⟩
  | @insert x E _ _ ih =>
    obtain ⟨U, hU, hEU, hAU⟩ := ih
    obtain ⟨V, hV, hxV, hAV⟩ := hT _ hAU x
    exact ⟨U ∪ V, hU.union hV,
      insert_subset (Or.inr hxV) (hEU.trans subset_union_left), by rwa [← sdiff_sdiff]⟩

/-- In a space with the thinning property, a decreasing sequence of infinite closed sets, the
first of them compact, has an infinite intersection. -/
theorem Thinning.infinite_iInter (hT : Thinning X) {F : ℕ → Set X} (hF : Antitone F)
    (hc : ∀ n, IsClosed (F n)) (h0 : IsCompact (F 0)) (hi : ∀ n, (F n).Infinite) :
    (⋂ n, F n).Infinite := by
  intro hfin
  choose k hk using fun n ↦ ((hi n).sdiff hfin).nonempty
  have hrange : (range k).Infinite := by
    intro hr
    have := hr.to_subtype
    obtain ⟨z, hz⟩ := Finite.exists_infinite_fiber (rangeFactorization k)
    have hz' : (rangeFactorization k ⁻¹' {z}).Infinite := Set.infinite_coe_iff.1 hz
    have hzmem : (z : X) ∈ ⋂ n, F n := by
      refine mem_iInter.2 fun n ↦ ?_
      obtain ⟨m, hm, hnm⟩ := hz'.exists_gt n
      have hkm : k m = z := congrArg Subtype.val hm
      exact hkm ▸ hF hnm.le (hk m).1
    obtain ⟨m, hm⟩ := hz'.nonempty
    have hkm : k m = z := congrArg Subtype.val hm
    exact (hk m).2 (hkm ▸ hzmem)
  obtain ⟨O, hO, hEO, hinf⟩ := hT.exists_superset hrange hfin
  obtain ⟨N, hN⟩ : ∃ N, F N ⊆ O := by
    by_contra! hne
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ F n \ O) (fun n ↦ sdiff_subset_sdiff_left (hF n.le_succ))
      (fun n ↦ not_subset.1 (hne n)) (h0.diff hO) (fun n ↦ (hc n).sdiff hO)
    rw [mem_iInter] at hy
    exact (hy 0).2 (hEO (mem_iInter.2 fun n ↦ (hy n).1))
  refine hinf (((finite_Iio N).image k).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hnO⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  exact hnO (hN (hF (not_lt.1 hn) (hk n).1))

/-- A compact hereditarily Lindelöf space with the thinning property is finite. -/
theorem Thinning.finite_of_compactSpace [CompactSpace X] [HereditarilyLindelofSpace X]
    (hT : Thinning X) : Finite X := by
  by_contra hX
  rw [not_finite_iff_infinite] at hX
  let 𝓕 : Set (Set X) := {F | IsClosed F ∧ F.Infinite}
  obtain ⟨M, hM⟩ : ∃ M, Minimal (· ∈ 𝓕) M := by
    refine zorn_superset 𝓕 fun c hc𝓕 hchain ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | ⟨F₀, hF₀⟩
    · exact ⟨univ, ⟨isClosed_univ, infinite_univ⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hc𝓕 hF).1, ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    obtain ⟨r, hrc, hr, hcover⟩ :=
      (HereditarilyLindelofSpace.isLindelof (⋂₀ c)ᶜ).elim_countable_subcover_image
        (b := c) (c := fun F ↦ Fᶜ) (fun F hF ↦ (hc𝓕 hF).1.isOpen_compl) (by
          intro x hx
          simp only [mem_compl_iff, mem_sInter, not_forall] at hx
          obtain ⟨F, hF, hxF⟩ := hx
          exact mem_biUnion hF hxF)
    obtain ⟨G, hG⟩ := (hr.insert F₀).exists_eq_range (insert_nonempty _ _)
    have hGc : ∀ n, G n ∈ c := fun n ↦
      insert_subset hF₀ hrc (hG ▸ mem_range_self n)
    have hleast : ∀ n, ∃ j, ∀ i ≤ n, G j ⊆ G i := by
      intro n
      induction n with
      | zero => exact ⟨0, fun i hi ↦ by rw [Nat.le_zero.1 hi]⟩
      | succ n ih =>
        obtain ⟨j, hj⟩ := ih
        rcases hchain.total (hGc j) (hGc (n + 1)) with h | h
        · exact ⟨j, fun i hi ↦ (Nat.le_succ_iff.1 hi).elim (hj i) fun he ↦ he ▸ h⟩
        · exact ⟨n + 1, fun i hi ↦
            (Nat.le_succ_iff.1 hi).elim (fun hi ↦ h.trans (hj i hi)) fun he ↦ he ▸ subset_rfl⟩
    let H : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, G i
    have hH : (⋂ n, H n).Infinite :=
      hT.infinite_iInter (fun m n hmn ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hmn))
        (fun n ↦ isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1)
        (isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1).isCompact
        (fun n ↦ by
          obtain ⟨j, hj⟩ := hleast n
          exact (hc𝓕 (hGc j)).2.mono (subset_iInter₂ hj))
    refine hH.mono fun x hx ↦ ?_
    have hxG : ∀ n, x ∈ G n := fun n ↦ mem_iInter₂.1 (mem_iInter.1 hx n) n (mem_Iic.2 le_rfl)
    by_contra hxc
    obtain ⟨F, hFr, hxF⟩ := mem_iUnion₂.1 (hcover hxc)
    obtain ⟨n, rfl⟩ : F ∈ range G := hG ▸ mem_insert_of_mem _ hFr
    exact hxF (hxG n)
  obtain ⟨x, hxM⟩ := hM.prop.2.nonempty
  obtain ⟨U, hU, hxU, hMU⟩ := hT _ hM.prop.2 x
  exact (hM.le_of_le ⟨hM.prop.1.sdiff hU, hMU⟩ sdiff_subset hxM).2 hxU

/-! ### Anticompactness -/

/-- A subspace of a space with no nontrivial convergent sequence has none. -/
theorem not_hasNontrivialConvergentSequence_subtype (hn : ¬HasNontrivialConvergentSequence X)
    (K : Set X) : ¬HasNontrivialConvergentSequence K := by
  rintro ⟨f, x, hf, ht⟩
  exact hn ⟨fun n ↦ (f n : X), x, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto x).comp ht⟩

/-- A space with no nontrivial convergent sequence, all of whose compact subspaces are
hereditarily Lindelöf, is anticompact. -/
theorem anticompactSpace_of_compact_hereditarilyLindelof
    (hn : ¬HasNontrivialConvergentSequence X)
    (hK : ∀ K : Set X, IsCompact K → HereditarilyLindelofSpace K) : AnticompactSpace X where
  finite_of_isCompact K hK' := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK'
    have := hK K hK'
    exact Set.finite_coe_iff.mp
      (thinning_of_not_hasNontrivialConvergentSequence
        (not_hasNontrivialConvergentSequence_subtype hn K)).finite_of_compactSpace

/-- A hereditarily Lindelöf space with no nontrivial convergent sequence is anticompact. -/
theorem anticompactSpace_of_hereditarilyLindelofSpace [HereditarilyLindelofSpace X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun _ _ ↦ inferInstance

/-- A space with a σ-locally finite network and no nontrivial convergent sequence is
anticompact: its compact subspaces have countable networks, hence are hereditarily Lindelöf. -/
theorem anticompactSpace_of_sigmaLocallyFiniteNetwork [SigmaLocallyFiniteNetwork X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun K hK ↦ by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : SigmaLocallyFiniteNetwork K := SigmaLocallyFiniteNetwork.of_isInducing
      (f := ((↑) : K → X)) IsInducing.subtypeVal
    have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
    exact CountableNetwork.hereditarilyLindelof

/-- A compact subset of a locally countable space is countable. -/
theorem LocallyCountableSpace.countable_of_isCompact [LocallyCountableSpace X] {K : Set X}
    (hK : IsCompact K) : K.Countable := by
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : X ↦ interior (s x))
    (fun _ ↦ isOpen_interior) fun x _ ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hs x)⟩
  exact (t.countable_toSet.biUnion fun x _ ↦ (hsc x)).mono
    (ht.trans (iUnion₂_mono fun x _ ↦ interior_subset))

/-- A locally countable space with no nontrivial convergent sequence is anticompact. -/
theorem anticompactSpace_of_locallyCountableSpace [LocallyCountableSpace X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun K hK ↦ by
    have := (LocallyCountableSpace.countable_of_isCompact hK).to_subtype
    exact ⟨fun s _ ↦ s.to_countable.isLindelof⟩

/-! ### Paracompact locally countable spaces -/

/-- A locally countable paracompact space has a σ-locally finite network of singletons. -/
theorem sigmaLocallyFiniteNetwork_of_paracompactSpace [LocallyCountableSpace X]
    [ParacompactSpace X] : SigmaLocallyFiniteNetwork X := by
  classical
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  obtain ⟨v, hvo, hvc, hvf, hvs⟩ := precise_refinement (fun x : X ↦ interior (s x))
    (fun _ ↦ isOpen_interior)
    (eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hs x)⟩)
  have hvcount : ∀ b, (v b).Countable := fun b ↦
    (hsc b).mono ((hvs b).trans interior_subset)
  -- an enumeration of each nonempty `v b`
  have hg : ∀ b : {b // (v b).Nonempty}, ∃ g : ℕ → X, v b = range g := fun b ↦
    (hvcount b).exists_eq_range b.property
  choose g hg using hg
  refine ⟨⟨fun n ↦ range fun b : {b // (v b).Nonempty} ↦ ({g b n} : Set X), ?_, fun n ↦ ?_⟩⟩
  · intro x U _ hx
    obtain ⟨b, hb⟩ := mem_iUnion.1 (hvc ▸ mem_univ x : x ∈ ⋃ b, v b)
    let b' : {b // (v b).Nonempty} := ⟨b, x, hb⟩
    obtain ⟨n, hn⟩ : x ∈ range (g b') := (hg b') ▸ hb
    refine ⟨{x}, mem_iUnion.2 ⟨n, b', by simp only [hn]⟩, rfl, ?_⟩
    simpa using hx
  · have : LocallyFinite fun b : {b // (v b).Nonempty} ↦ ({g b n} : Set X) :=
      (hvf.comp_injective Subtype.val_injective).subset fun b ↦ by
        rw [Function.comp_apply, singleton_subset_iff, hg b]
        exact mem_range_self n
    exact this.on_range

/-! ### Locally countable spaces of countable spread -/

omit [TopologicalSpace X] in
/-- A union of countably many countable sets, indexed by a type of size at most `ℵ₁`, has at most
`ℵ₁` points. -/
theorem mk_iUnion_le_aleph_one {ι : Type u} (f : ι → Set X) (hf : ∀ i, (f i).Countable)
    (hι : #ι ≤ aleph 1) : #(⋃ i, f i) ≤ aleph 1 :=
  (mk_iUnion_le f).trans <| mul_le_of_le (aleph0_le_aleph 1) hι
    (ciSup_le' fun i ↦ (mk_le_aleph0_iff.2 (hf i).to_subtype).trans (aleph0_le_aleph 1))

omit [TopologicalSpace X] in
/-- On a well-founded relation, choose colours from an uncountable set so that each point has a
colour different from those of the earlier points of a given countable set. -/
theorem exists_colouring {C : Type u} (hC : ¬Countable C) (r : X → X → Prop)
    (hwf : WellFounded r) (N : X → Set X) (hN : ∀ y, (N y).Countable) :
    ∃ c : X → C, ∀ x y, x ∈ N y → r x y → c x ≠ c y := by
  classical
  obtain ⟨c0⟩ : Nonempty C := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact hC inferInstance
  have hex : ∀ (y : X) (ih : ∀ x, r x y → C),
      ∃ col : C, ∀ x (hx : r x y), x ∈ N y → ih x hx ≠ col := by
    intro y ih
    by_contra! h
    refine hC (Set.countable_univ_iff.1 (((hN y).image
      (fun x ↦ if hx : r x y then ih x hx else c0)).mono fun col _ ↦ ?_))
    obtain ⟨x, hx, hxN, hxc⟩ := h col
    exact ⟨x, hxN, by simp [hx, hxc]⟩
  refine ⟨hwf.fix fun y ih ↦ Classical.choose (hex y ih), fun x y hxN hxy ↦ ?_⟩
  rw [hwf.fix_eq (fun y ih ↦ Classical.choose (hex y ih)) y]
  exact Classical.choose_spec (hex y fun x _ ↦ hwf.fix (fun y ih ↦ Classical.choose (hex y ih)) x)
    x hxy hxN

/-- A locally countable space of countable spread has at most `ℵ₁` points. -/
theorem mk_le_aleph_one_of_countableSpread [CountableSpread X] [LocallyCountableSpace X] :
    #X ≤ aleph 1 := by
  by_contra hlt
  rw [not_le] at hlt
  -- countable open neighbourhoods
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  let V : X → Set X := fun x ↦ interior (s x)
  have hVo : ∀ x, IsOpen (V x) := fun _ ↦ isOpen_interior
  have hxV : ∀ x, x ∈ V x := fun x ↦ mem_interior_iff_mem_nhds.2 (hs x)
  have hVc : ∀ x, (V x).Countable := fun x ↦ (hsc x).mono interior_subset
  -- a well-order, and the greedily chosen set `T`
  obtain ⟨r, hr⟩ : ∃ r : X → X → Prop, IsWellOrder X r := ⟨WellOrderingRel, inferInstance⟩
  have hwf : WellFounded r := hr.wf
  let F : (y : X) → (∀ x, r x y → Prop) → Prop :=
    fun y ih ↦ ∀ x (hx : r x y), ih x hx → y ∉ V x
  let f : X → Prop := hwf.fix F
  have hf : ∀ y, f y ↔ ∀ x, r x y → f x → y ∉ V x := fun y ↦ Iff.of_eq (hwf.fix_eq F y)
  let T : Set X := {y | f y}
  -- `T` has more than `ℵ₁` points
  have hTbig : aleph 1 < #T := by
    by_contra hT
    rw [not_lt] at hT
    have hU : #(⋃ x : T, V x) ≤ aleph 1 := mk_iUnion_le_aleph_one (fun x : T ↦ V x)
      (fun x ↦ hVc x) hT
    have hcover : (univ : Set X) ⊆ (⋃ x : T, V x) ∪ T := by
      intro y _
      by_cases hy : y ∈ T
      · exact Or.inr hy
      · refine Or.inl ?_
        have : ¬f y := hy
        rw [hf y] at this
        push Not at this
        obtain ⟨x, hxy, hfx, hyx⟩ := this
        exact mem_iUnion.2 ⟨⟨x, hfx⟩, hyx⟩
    have : #X ≤ aleph 1 := by
      calc #X = #(univ : Set X) := mk_univ.symm
        _ ≤ #((⋃ x : T, V x) ∪ T : Set X) := mk_le_mk_of_subset hcover
        _ ≤ #(⋃ x : T, V x) + #T := mk_union_le _ _
        _ ≤ aleph 1 := add_le_of_le (aleph0_le_aleph 1) hU hT
    exact absurd hlt (not_lt.2 this)
  -- colour `T` with `ℵ₁` colours
  let C : Type u := (aleph 1).out
  have hC : ¬Countable C := by
    rw [← mk_le_aleph0_iff, mk_out, not_le]
    exact aleph0_lt_aleph_one
  obtain ⟨c, hc⟩ := exists_colouring hC r hwf (fun y ↦ V y ∩ T)
    (fun y ↦ (hVc y).mono inter_subset_left)
  -- some colour class of `T` is uncountable
  obtain ⟨col, hcol⟩ : ∃ col : C, ¬ (T ∩ c ⁻¹' {col}).Countable := by
    by_contra! h
    have hle : #T ≤ aleph 1 := by
      have hsub : T ⊆ ⋃ col : C, T ∩ c ⁻¹' {col} := fun y hy ↦
        mem_iUnion.2 ⟨c y, hy, rfl⟩
      calc #T ≤ #(⋃ col : C, T ∩ c ⁻¹' {col}) := mk_le_mk_of_subset hsub
        _ ≤ aleph 1 := mk_iUnion_le_aleph_one _ h (by rw [mk_out])
    exact absurd hle (not_le.2 hTbig)
  -- that class is discrete
  have hcount : Countable (T ∩ c ⁻¹' {col} : Set X) :=
    CountableSpread.countable_index (X := X) (ι := (T ∩ c ⁻¹' {col} : Set X))
      (fun x ↦ x.val) (fun x ↦ V x.val) (fun x ↦ hVo x.val) (by
        rintro ⟨x, hxT, hxc⟩ ⟨y, hyT, hyc⟩
        refine ⟨fun hyx ↦ ?_, fun h ↦ ?_⟩
        · rcases trichotomous_of r x y with h | h | h
          · exact absurd hyx ((hf y).1 hyT x h hxT)
          · exact Subtype.ext h
          · exact absurd (hxc.trans hyc.symm) (hc y x ⟨hyx, hyT⟩ h).symm
        · have hxy : x = y := congrArg Subtype.val h
          subst hxy
          exact hxV x)
  exact hcol (Set.countable_coe_iff.1 hcount)

/-- A locally countable space of countable spread has at most `𝔠` points. -/
theorem mk_le_continuum_of_countableSpread [CountableSpread X] [LocallyCountableSpace X] :
    #X ≤ continuum :=
  mk_le_aleph_one_of_countableSpread.trans aleph_one_le_continuum

end TopologyByExample.SatN

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.TriageBatch9Theorems
section _Consolidated_004

/-!
# Triage batch 9 theorems

Formalizations resolving implication candidates from open-problem triage batch 9:

* `TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure`: the continuum power
  `ℝ^I` admits a topological group structure (coordinatewise addition), refuting that Hausdorff
  topological groups (or homogeneous/bihomogeneous/open-orbit/finitely-many-orbit Hausdorff spaces)
  are metrizable.
* `TopologyByExample.almostDiscrete_not_openOrbits`: an almost discrete space does not have open
  autohomeomorphism orbits (its unique non-isolated point is fixed by every autohomeomorphism).
* `TopologyByExample.almostDiscrete_hfpp`: an almost discrete space has the homeomorphism
  fixed-point property.
* `TopologyByExample.t0_bihomogeneous_t1`: every `T₀` bihomogeneous space is `T₁`.
* `TopologyByExample.sum_compactOpenHomeoGroup_reflects_left` and
  `TopologyByExample.sum_compactOpenHomeoGroup_reflects_right`: disjoint sum unconditionally
  reflects having a compact-open topological homeomorphism group to both summands.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-- The continuum power of the real line `ℝ^[0,1]` admits a topological group structure via
coordinatewise addition. -/
theorem realsContinuumPower_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure RealsContinuumPower := by
  let : Group RealsContinuumPower := inferInstanceAs (Group (Multiplicative RealsContinuumPower))
  have htop : IsTopologicalGroup RealsContinuumPower :=
    { continuous_mul := continuous_add (M := RealsContinuumPower)
      continuous_inv := continuous_neg (G := RealsContinuumPower) }
  exact ⟨⟨inferInstance, htop⟩⟩

/-- Every autohomeomorphism of an almost discrete space fixes its unique non-isolated point, so
that point's orbit is a non-open singleton; hence no almost discrete space has open orbits. -/
theorem almostDiscrete_not_openOrbits {X : Type u} [TopologicalSpace X] [AlmostDiscreteSpace X] :
    ¬ OpenOrbitsSpace X := by
  intro hopen
  obtain ⟨p, hp, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have horb : {y : X | ∃ h : X ≃ₜ X, h p = y} = {p} := by
    ext y
    simp only [mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨h, rfl⟩
      by_contra hne
      have hopen_hp : IsOpen ({h p} : Set X) := hiso (h p) hne
      have hpre : h ⁻¹' {h p} = {p} := by
        ext z
        simp [h.injective.eq_iff]
      exact hp (hpre ▸ hopen_hp.preimage h.continuous)
    · rintro rfl
      exact ⟨Homeomorph.refl X, rfl⟩
  exact hp (horb ▸ OpenOrbitsSpace.out p)

/-- Every autohomeomorphism of an almost discrete space fixes its unique non-isolated point, so
every almost discrete space has the homeomorphism fixed-point property. -/
theorem almostDiscrete_hfpp {X : Type u} [TopologicalSpace X] [AlmostDiscreteSpace X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine ⟨fun h ↦ ⟨p, ?_⟩⟩
  by_contra hne
  have hopen_hp : IsOpen ({h p} : Set X) := hiso (h p) hne
  have hpre : h ⁻¹' {h p} = {p} := by
    ext z
    simp [h.injective.eq_iff]
  exact hp (hpre ▸ hopen_hp.preimage h.continuous)

/-- Every `T₀` bihomogeneous space is `T₁`: if `x` lies in the closure of `{y}`, swapping `x` and
`y` by an autohomeomorphism puts `y` in the closure of `{x}`, whence `x = y` by `T₀`. -/
theorem t0_bihomogeneous_t1 {X : Type u} [TopologicalSpace X] [T0Space X] [BihomogeneousSpace X] :
    T1Space X := by
  rw [t1Space_iff_specializes_imp_eq]
  intro x y hxy
  obtain ⟨h, hxy_map, hyx_map⟩ := BihomogeneousSpace.out x y
  have hyx : y ⤳ x := by
    simpa [hxy_map, hyx_map] using hxy.map h.continuous
  exact (hxy.antisymm hyx).eq

private theorem sum_embedLeft_isInducing {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    let : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
    IsInducing (fun f : X ≃ₜ X ↦ f.sumCongr (Homeomorph.refl Y)) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcont : Continuous (fun f : X ≃ₜ X ↦ f.sumCongr (Homeomorph.refl Y)) := by
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ (f.sumCongr (Homeomorph.refl Y)).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have hK1 : IsCompact (Sum.inl ⁻¹' K) := IsClosedEmbedding.inl.isCompact_preimage hK
    have hU1 : IsOpen (Sum.inl ⁻¹' U) := hUo.preimage continuous_inl
    by_cases hY : MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · have heq : (fun f : X ≃ₜ X ↦ (f.sumCongr (Homeomorph.refl Y)).toContinuousMap) ⁻¹'
            {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k K U} =
          Homeomorph.toContinuousMap ⁻¹'
            {f : C(X, X) | MapsTo f (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} := by
        ext f
        simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
        constructor
        · intro hf x hx
          exact hf hx
        · intro hf z hz
          cases z with
          | inl x => exact hf hz
          | inr y => exact hY hz
      rw [heq]
      exact (ContinuousMap.isOpen_setOfPred_mapsTo hK1 hU1).preimage continuous_induced_dom
    · have heq : (fun f : X ≃ₜ X ↦ (f.sumCongr (Homeomorph.refl Y)).toContinuousMap) ⁻¹'
            {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k K U} = ∅ := by
        ext f
        simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        intro hf
        exact hY fun y hy ↦ hf hy
      rw [heq]
      exact isOpen_empty
  refine ⟨le_antisymm hcont.le_induced ?_⟩
  change TopologicalSpace.induced (fun f : X ≃ₜ X ↦ f.sumCongr (Homeomorph.refl Y))
      (compactOpenHomeoTopology (X ⊕ Y)) ≤
    TopologicalSpace.induced Homeomorph.toContinuousMap ContinuousMap.compactOpen
  rw [ContinuousMap.compactOpen_eq, induced_generateFrom_eq]
  refine le_generateFrom ?_
  rintro _ ⟨_, ⟨K, hK, U, hUo, rfl⟩, rfl⟩
  have hopen : IsOpen (Homeomorph.toContinuousMap ⁻¹'
      {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k (Sum.inl '' K) (Sum.inl '' U)} : Set ((X ⊕ Y) ≃ₜ (X ⊕ Y))) :=
    (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image continuous_inl)
      (IsOpenEmbedding.inl.isOpenMap U hUo)).preimage continuous_induced_dom
  refine ⟨_, hopen, ?_⟩
  ext f
  simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
  constructor
  · intro hf x hx
    obtain ⟨u, huU, huf⟩ := hf ⟨x, hx, rfl⟩
    exact (Sum.inl_injective huf) ▸ huU
  · rintro hf _ ⟨x, hx, rfl⟩
    exact ⟨f x, hf hx, rfl⟩

/-- Disjoint sum unconditionally reflects `CompactOpenHomeoGroup` to the left summand. -/
theorem sum_compactOpenHomeoGroup_reflects_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hind := sum_embedLeft_isInducing (X := X) (Y := Y)
  let emb : (X ≃ₜ X) → ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := fun f ↦ f.sumCongr (Homeomorph.refl Y)
  refine ⟨?_, ?_⟩
  · rw [hind.continuous_iff]
    have hcomp : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (emb p.1).trans (emb p.2)) :=
      CompactOpenHomeoGroup.continuous_comp.comp (hind.continuous.prodMap hind.continuous)
    convert hcomp using 1
    funext ⟨f, g⟩
    ext z
    cases z <;> rfl
  · rw [hind.continuous_iff]
    have hsymm : Continuous (fun f : X ≃ₜ X ↦ (emb f).symm) :=
      CompactOpenHomeoGroup.continuous_symm.comp hind.continuous
    convert hsymm using 1
    funext f
    ext z
    cases z <;> rfl

/-- Disjoint sum unconditionally reflects `CompactOpenHomeoGroup` to the right summand. -/
theorem sum_compactOpenHomeoGroup_reflects_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y ⊕ X) :=
    (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.sumComm X Y)).1
      inferInstance
  exact sum_compactOpenHomeoGroup_reflects_left (X := Y) (Y := X)

end TopologyByExample

end

end _Consolidated_004
