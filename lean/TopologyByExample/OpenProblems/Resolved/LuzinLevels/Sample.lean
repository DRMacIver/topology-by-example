/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinLevels.Coloring
import TopologyByExample.Spaces.OmegaOne

/-!
# A super Luzin set of colorings

Under CH, each open cylinder receives uncountably many colorings, while any
nowhere dense set receives at most countably many. Require also that every
selected coloring recover the color of a parent from the colors of its children.
The subspace seen on the leaves then has a coarser metrizable topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels

open Set Topology TopologicalSpace Filter Cardinal

variable {ι : Type} [LinearOrder ι] [Countable ι]

/-- The selected proper colorings and their category properties. -/
structure Sample (a : ι) where
  /-- The selected points. -/
  points : Set (proper a)
  /-- No color except the color of the parent is missing at the children. -/
  full : ∀ x ∈ points, Full x
  /-- Every nonempty open set has uncountable trace. -/
  hits : ∀ V, IsOpen V → V.Nonempty → ¬ (points ∩ V).Countable
  /-- Every closed nowhere dense set has countable trace. -/
  thin : ∀ V, IsOpen V → Dense V → (points \ V).Countable

private theorem enumerate {Q : Type} [TopologicalSpace Q] [SecondCountableTopology Q]
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Nonempty ({U : Set Q // IsOpen U ∧ Dense U} ↪ OmegaOne) := by
  let f (U : {U : Set Q // IsOpen U ∧ Dense U}) :=
    {B : countableBasis Q | B.val ⊆ U.val}
  have sub (U V) (h : f U = f V) : U.val ⊆ V.val := by
    intro x hx
    obtain ⟨B, hb, hxb, hbU⟩ :=
      (isBasis_countableBasis Q).exists_subset_of_mem_open hx U.property.1
    exact (show B ⊆ V.val from
      (Set.ext_iff.mp h ⟨B, hb⟩).mp hbU) hxb
  have hf : Function.Injective f :=
    fun U V h ↦ Subtype.ext (Subset.antisymm (sub U V h) (sub V U h.symm))
  change #{U : Set Q // IsOpen U ∧ Dense U} ≤ #OmegaOne
  apply (mk_le_of_injective hf).trans
  rw [mk_set, show #OmegaOne = ℵ₁ from (mk_toType _).trans (Ordinal.card_omega 1),
    ← hch, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

lemma sample_exists (a : ι) (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Nonempty (Sample a) := by
  classical
  let Q := proper a
  obtain ⟨e⟩ := enumerate (Q := Q) hch
  have aux (B : countableBasis Q) (i : OmegaOne) :
      ∃ x ∈ B.val, Full x ∧ ∀ U, e U ≤ i → x ∈ U.val := by
    have hc := (OmegaOne.countable_Iic i).preimage e.injective
    have h : ∀ᶠ x in residual Q, Full x ∧ ∀ U, e U ≤ i → x ∈ U.val :=
      (full_residual a).and ((eventually_countable_ball hc).mpr fun U _ ↦
        residual_of_dense_open U.property.1 U.property.2)
    exact (dense_of_mem_residual h).inter_open_nonempty _
      (isOpen_of_mem_countableBasis B.property) (nonempty_of_mem_countableBasis B.property)
  choose p hp hf he using aux
  let S := ⋃ B, range (p B)
  refine ⟨S, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨B, i, rfl⟩ := mem_iUnion.mp hx
    exact hf B i
  · rintro V hv ⟨x, hx⟩ hc
    obtain ⟨B, hb, -, sub⟩ :=
      (isBasis_countableBasis Q).exists_subset_of_mem_open hx hv
    let b : countableBasis Q := ⟨B, hb⟩
    have hu (y : Q) : IsOpen ({y}ᶜ : Set Q) ∧ Dense ({y}ᶜ : Set Q) :=
      ⟨isOpen_compl_singleton, dense_compl_singleton_iff_not_open.mpr (no_isolated y)⟩
    let idx (y : Q) := e ⟨{y}ᶜ, hu y⟩
    apply not_countable_univ (α := OmegaOne)
    refine (hc.biUnion fun y _ ↦ OmegaOne.countable_Iio (idx y)).mono fun i _ ↦ ?_
    refine mem_iUnion₂.mpr ⟨p b i, ⟨mem_iUnion.mpr ⟨b, i, rfl⟩, sub (hp b i)⟩, ?_⟩
    exact show i < idx (p b i) from lt_of_not_ge fun h ↦
      he b i ⟨_, hu (p b i)⟩ h rfl
  · intro V ho hd
    let u := e ⟨V, ho, hd⟩
    refine (countable_iUnion fun B ↦ (OmegaOne.countable_Iio u).image (p B)).mono ?_
    rintro x ⟨hx, hn⟩
    obtain ⟨B, i, rfl⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨B, i, show i < u from lt_of_not_ge fun h ↦
      hn (he B i ⟨V, ho, hd⟩ h), rfl⟩

namespace Sample

variable {a : ι} (S : Sample a)

/-- The selected points with only the leaf colors as coordinates. -/
def Space := ↥S.points

/-- The underlying proper coloring of a point. -/
def coloring (x : S.Space) : proper a := (show S.points from x).val

lemma coloring_mem (x : S.Space) : S.coloring x ∈ S.points :=
  (show S.points from x).property

lemma coloring_injective : Function.Injective S.coloring :=
  fun _ _ h ↦ Subtype.ext h

lemma range_coloring : range S.coloring = S.points :=
  Subtype.range_val

/-- The observable coordinates are the colors at the leaves. -/
def read (x : S.Space) (s : {s : Node ι // rank a s = ⊥}) := (S.coloring x).val s.val

instance : TopologicalSpace S.Space := .induced S.read inferInstance

variable [WellFoundedLT ι]

lemma embedding : IsEmbedding S.read := by
  apply IsEmbedding.induced
  intro x y h
  apply S.coloring_injective
  apply Subtype.ext
  funext t
  induction t using WellFounded.induction (wellFounded_lt.onFun (f := rank a)) with
  | h s ih =>
    by_cases hs : rank a s = ⊥
    · exact congrFun h ⟨s, hs⟩
    by_contra ne
    obtain ⟨n, hn⟩ := S.full _ (S.coloring_mem x) s hs _ ne
    rw [ih _ (child_rank a hs n)] at hn
    exact (S.coloring y).property s _ ⟨hs, n, rfl⟩ hn.symm

instance : SecondCountableTopology S.Space := S.embedding.secondCountableTopology
instance : MetrizableSpace S.Space := S.embedding.metrizableSpace

/-- Leaf cylinders refine every open neighborhood. -/
lemma leaf_basis {U : Set S.Space} (hu : IsOpen U) {x : S.Space} (hx : x ∈ U) :
    ∃ D : Set (Node ι), D.Finite ∧ (∀ s ∈ D, rank a s = ⊥) ∧
      S.coloring ⁻¹' cyl (S.coloring x) D ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := S.embedding.isInducing.isOpen_iff.mp hu
  obtain ⟨D, f, hf, hsub⟩ := isOpen_pi_iff.mp hv (S.read x) hx
  refine ⟨Subtype.val '' (D : Set {s // rank a s = ⊥}), D.finite_toSet.image _,
    ?_, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  · rintro _ ⟨s, -, rfl⟩
    exact s.property
  · have eq : S.read y i = S.read x i := hy _ (mem_image_of_mem _ hi)
    exact eq ▸ (hf i hi).2

omit [WellFoundedLT ι] in
lemma many {V : Set (proper a)} (ho : IsOpen V) (hv : V.Nonempty) :
    ¬ (S.coloring ⁻¹' V).Countable := by
  intro hc
  apply S.hits _ ho hv
  simpa only [image_preimage_eq_inter_range, range_coloring, inter_comm] using hc.image S.coloring

omit [WellFoundedLT ι] in
lemma few {F : Set (proper a)} (hc : IsClosed F) (hi : interior F = ∅) :
    (S.coloring ⁻¹' F).Countable := by
  have hd : Dense Fᶜ := by rw [dense_iff_closure_eq, closure_compl, hi, compl_empty]
  apply countable_of_injective_of_countable_image S.coloring_injective.injOn
  refine (S.thin Fᶜ hc.isOpen_compl hd).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨S.coloring_mem x, fun hn ↦ hn hx⟩

end Sample

end TopologyByExample.OpenProblems.Resolved.LuzinLevels
