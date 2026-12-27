/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Leaves
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Spaces.CubeBeta.Layers.Pieces

/-!
# Ordinal tests and countable domains

The two compact Hausdorff test spaces used here are the one-point
compactifications of the first two infinite initial ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Two ordinal tests for closedness

Maps on the convergent sequence and on the compact ordinal ω₁ + 1
test closedness both for radial closure and for compact generation.
Sufficiency of these two tests passes to extensions by private leaves.
-/

section

open Set Filter Topology Function

open RadialMore

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

/-- Closure under ordinary sequences and continuous ω₁-sequences. -/
structure Tested (A : Set Y) : Prop where
  /-- Closure under ordinary sequences. -/
  seq : ∀ {u : ℕ → Y} {x : Y}, (∀ n, u n ∈ A) → Tendsto u atTop (𝓝 x) → x ∈ A
  /-- The limit of a continuous ω₁-sequence lies in the set. -/
  long : ∀ {u : OmegaOne → Y} {x : Y}, (∀ i, u i ∈ A) → Continuous u →
    Tendsto u atTop (𝓝 x) → x ∈ A

/-- The two tests suffice to detect closedness. -/
def OrdinalTests (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ A : Set Y, Tested A → IsClosed A

variable {A : Set Y}

theorem Tested.specializes (h : Tested A) {x y : Y} (hx : x ∈ A) (hs : x ⤳ y) : y ∈ A :=
  h.seq (u := fun _ ↦ x) (fun _ ↦ hx) (tendsto_const_nhds.mono_right hs)

theorem Tested.preimage (h : Tested A) {f : Z → Y} (hf : Continuous f) : Tested (f ⁻¹' A) where
  seq := fun hu ht ↦ h.seq hu ((hf.tendsto _).comp ht)
  long := fun hu hc ht ↦ h.long hu (hf.comp hc) ((hf.tendsto _).comp ht)

theorem OrdinalTests.pseudo (h : OrdinalTests Y) : Pseudo Y :=
  ⟨fun A ha ↦ h A ⟨fun hu ht ↦ ha.mem hu ht, fun hu _ ht ↦ ha.mem hu ht⟩⟩

private theorem test_compact
    (hc : ∀ (K : Type) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ f : K → Y, Continuous f → IsClosed (f ⁻¹' A))
    {I : Type} [TopologicalSpace I] [LinearOrder I] [OrderBot I] [NoMaxOrder I]
    [OrderTopology I] [CompactIccSpace I] [WeaklyLocallyCompactSpace I]
    {u : I → Y} {x : Y} (hu : ∀ i, u i ∈ A)
    (ho : Continuous u) (ht : Tendsto u atTop (𝓝 x)) : x ∈ A := by
  have he : coclosedCompact I = atTop := coclosedCompact_eq_cocompact.trans cocompact_eq_atTop
  have : (coclosedCompact I).NeBot := he.symm ▸ (inferInstance : (atTop : Filter I).NeBot)
  let f := OnePoint.continuousMapMk (⟨u, ho⟩ : C(I, Y)) x (by rw [he]; exact ht)
  have hh := hc (OnePoint I) f f.continuous
  exact hh.mem_of_tendsto OnePoint.tendsto_coe_infty (Eventually.of_forall hu)

theorem OrdinalTests.generated (h : OrdinalTests Y) : CompactlyGeneratedSpace Y := by
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ h A ⟨?_, ?_⟩
  · exact fun hu ht ↦ test_compact ha hu continuous_of_discreteTopology ht
  exact fun hu ho ht ↦ test_compact ha hu ho ht

theorem Leaves.ordinal_tests {R : Set Y} (h : OrdinalTests Y) : OrdinalTests (Leaves R) := by
  intro A ha
  refine isOpen_compl_iff.mp ⟨(h _ (ha.preimage old_embedding.continuous)).isOpen_compl,
    fun _ hx he ↦ hx (ha.specializes he (hub_old _)), ?_⟩
  exact fun r hr i hl ↦ hr (ha.specializes hl (leaf_old r i))

end

/-! ## A continuous chain exhausting the coordinates

For a family of countable domains, index a covering chain by ω₁ and
at each stage take the union of all earlier stages and an initial
domain. Every finite test present at a given stage persists throughout
a neighbourhood in the ordinal topology.
-/

section

open Filter Set Topology Function Cardinal

namespace Domains

variable {B : Type}

private theorem covering_sequence (d : Domains B) (e : OmegaOne ≃ B) :
    ∃ a : OmegaOne → Set B, (∀ i, a i ∈ d.family) ∧ Monotone a ∧ ∀ i, e i ∈ a i := by
  have step (i : OmegaOne) (f : ∀ j : OmegaOne, j < i → d.family) :
      ∃ A : d.family, e i ∈ A.val ∧ ∀ j (h : j < i), (f j h).val ⊆ A.val := by
    let F (j : Iio i) := (f j.val j.property).val
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    have hc : (⋃ j, F j).Countable :=
      countable_iUnion fun j ↦ d.small _ (f _ j.property).property
    obtain ⟨D, hd, hs⟩ := d.extend _ (hc.insert (e i))
    exact ⟨⟨D, hd⟩, hs (mem_insert ..),
      fun j h x hx ↦ hs (mem_insert_of_mem _ (mem_iUnion.mpr ⟨⟨j, h⟩, hx⟩))⟩
  let u : OmegaOne → d.family := wellFounded_lt.fix fun i f ↦ (step i f).choose
  have hu (i : OmegaOne) : e i ∈ (u i).val ∧ ∀ j < i, (u j).val ⊆ (u i).val := by
    have h := (step i fun j _ ↦ u j).choose_spec
    have he : u i = (step i fun j _ ↦ u j).choose := WellFounded.fix_eq _ _ _
    rwa [← he] at h
  refine ⟨fun i ↦ (u i).val, fun i ↦ (u i).property, ?_, fun i ↦ (hu i).1⟩
  intro i j hij
  rcases hij.eq_or_lt with rfl | h
  · exact le_rfl
  exact (hu j).2 _ h

/-- Exhaust the coordinates by a continuous increasing ω₁-sequence in the
family. The last two conditions express continuity in the horizontal
cone topology, including at the endpoint of the enlarged chain. -/
theorem chain (d : Domains B) (h : #B = aleph 1) :
    ∃ D : OmegaOne → d.family,
      (∀ (i : OmegaOne) (F : Finset B), (F : Set B) ⊆ (D i).val →
        ∀ᶠ j in 𝓝 i, (F : Set B) ⊆ (D j).val ∧ (D j).val ⊆ (D i).val) ∧
      ∀ F : Finset B, ∀ᶠ j in atTop, (F : Set B) ⊆ (D j).val := by
  have hc : #OmegaOne = #B := by
    rw [h]
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  obtain ⟨a, ha, hm, he⟩ := d.covering_sequence e
  let A (i : OmegaOne) := a '' insert ⊥ (Iio i)
  have hd (i : OmegaOne) : ⋃₀ A i ∈ d.family := by
    refine d.union_mem _ (((OmegaOne.countable_Iio i).insert _).image _)
      ⟨_, mem_image_of_mem a (mem_insert ..)⟩ ?_ ?_
    · rintro _ ⟨j, hj, rfl⟩ _ ⟨k, hk, rfl⟩
      rcases le_total j k with h' | h'
      · exact ⟨_, mem_image_of_mem _ hk, hm h', Subset.rfl⟩
      exact ⟨_, mem_image_of_mem _ hj, Subset.rfl, hm h'⟩
    rintro _ ⟨j, _, rfl⟩
    exact ha j
  let D (i : OmegaOne) : d.family := ⟨_, hd i⟩
  have hd' (i : OmegaOne) (b : B) :
      b ∈ (D i).val ↔ ∃ j, (j = ⊥ ∨ j < i) ∧ b ∈ a j := by
    change b ∈ ⋃₀ A i ↔ _
    simp [A]
  refine ⟨D, fun i F hF ↦ ?_, fun F ↦ ?_⟩
  · have hi : ∀ᶠ j in 𝓝 i, (D j).val ⊆ (D i).val := by
      filter_upwards [(OmegaOne.isOpen_Iic i).mem_nhds self_mem_Iic] with j hj
      rintro b hb
      obtain ⟨k, hk, hbk⟩ := (hd' _ _).mp hb
      exact (hd' _ _).mpr ⟨k, hk.imp_right (fun h ↦ lt_of_lt_of_le h hj), hbk⟩
    refine Eventually.and ?_ hi
    change ∀ᶠ j in 𝓝 i, ∀ b ∈ F, b ∈ (D j).val
    refine (eventually_all_finset _).mpr fun b hb ↦ ?_
    obtain ⟨k, hk, hbk⟩ := (hd' _ _).mp (hF hb)
    rcases hk with rfl | h'
    · exact Eventually.of_forall fun j ↦ (hd' j b).mpr ⟨_, .inl rfl, hbk⟩
    filter_upwards [lt_mem_nhds h'] with j hj
    exact (hd' j b).mpr ⟨_, .inr hj, hbk⟩
  change ∀ᶠ j in atTop, ∀ b ∈ F, b ∈ (D j).val
  refine (eventually_all_finset _).mpr fun b _ ↦ ?_
  obtain ⟨i, rfl⟩ := e.surjective b
  filter_upwards [eventually_gt_atTop i] with j hj
  exact (hd' _ _).mpr ⟨i, .inr hj, he i⟩

end Domains

end

end TopologyByExample.CubeBeta.Layers
