/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedExamples
public import TopologyByExample.Spaces.SheetQuotient
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Uniform tube dispersion extension over σ-compact bases

Given a base space `X`, define `UniformDispersion.Space X` on `Option (X × SheetQuotient.P)`
(where `SheetQuotient.P = Sheets \ {base}`) by keeping `X × P` open with the product topology
and giving the dispersion point `none` the uniform tube neighbourhoods
`{none} ∪ (X × (V ∩ P))` for open neighbourhoods `V` of `base` in `Sheets`.

Unlike the quotient `(X × Sheets) / (X × {base})`, the uniform tube topology remains
first-countable at `none` even when `X` is non-compact, while remaining Lindelöf whenever
`X` is σ-compact. Instantiating on `X = MarkedBranches.Binary × (DoubleArrow × DoubleArrow)`
yields a Lindelöf, ccc, non-separable, non-completely-normal, paracompact Hausdorff,
first-countable, meagre, non-σ-compact space with a dispersion point and cardinality `𝔠`
(witnessing Row 8278, and via wedge with `CompleteErdosDispersionSpace`, Row 8280).

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.KnasterKuratowskiSheets
open scoped Cardinal

namespace TopologyByExample.UniformDispersion

local notation "S" => KnasterKuratowskiSheets.Sheets
local notation "P" => SheetQuotient.P

/-- Uniform tube dispersion extension of `X` over `KnasterKuratowskiSheets.Sheets`. -/
@[ext]
structure Space (X : Type) where
  /-- `none` is the dispersion point; `some (x, y)` lies in `X × (Sheets \ {base})`. -/
  val : Option (X × P)

/-- The dispersion point. -/
def infty (X : Type) : Space X := ⟨none⟩

/-- Embedding of `X × P` as the complement of `infty`. -/
def embed (X : Type) (z : X × P) : Space X := ⟨some z⟩

/-- Uniform tube neighbourhood around `infty` determined by `V ⊆ Sheets`. -/
def tube (X : Type) (V : Set S) : Set (Space X) :=
  {p | match p.val with | none => True | some (_, y) => y.val ∈ V}

theorem range_embed (X : Type) : range (embed X) = {infty X}ᶜ := by
  ext ⟨o⟩
  cases o with
  | none => simp [embed, infty]
  | some z => simp [embed, infty]

variable {X : Type} [TopologicalSpace X]

instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (embed X ⁻¹' U) ∧
    (infty X ∈ U → ∃ V : Set S, IsOpen V ∧ base ∈ V ∧ tube X V ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun hmem ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hbV₁, hsub₁⟩ := h₁.2 hmem.1
    obtain ⟨V₂, hV₂o, hbV₂, hsub₂⟩ := h₂.2 hmem.2
    refine ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hbV₁, hbV₂⟩, fun p hp ↦ ?_⟩
    cases p with
    | mk o =>
      cases o with
      | none => exact hmem
      | some z => exact ⟨hsub₁ hp.1, hsub₂ hp.2⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1, fun hmem ↦ ?_⟩
    obtain ⟨U, hU𝒮, hinfU⟩ := mem_sUnion.mp hmem
    obtain ⟨V, hVo, hbV, hsub⟩ := (h𝒮 U hU𝒮).2 hinfU
    exact ⟨V, hVo, hbV, hsub.trans (subset_sUnion_of_mem hU𝒮)⟩

theorem isOpen_tube {V : Set S} (hV : IsOpen V) (hb : base ∈ V) : IsOpen (tube X V) := by
  refine ⟨?_, fun _ ↦ ⟨V, hV, hb, Subset.rfl⟩⟩
  have heq : embed X ⁻¹' tube X V = (univ : Set X) ×ˢ (Subtype.val ⁻¹' V) := by
    ext ⟨x, y⟩; simp [embed, tube]
  rw [heq]
  exact isOpen_univ.prod (hV.preimage continuous_subtypeVal)

theorem isOpenEmbedding_embed : IsOpenEmbedding (embed X) := by
  have hinj : Function.Injective (embed X) :=
    fun _ _ h ↦ Option.some_injective _ (congrArg Space.val h)
  have hcont : Continuous (embed X) := continuous_def.mpr fun _ hU ↦ hU.1
  have hopen : IsOpenMap (embed X) := fun U hU ↦ by
    refine ⟨?_, fun hmem ↦ ?_⟩
    · rwa [preimage_image_eq _ hinj]
    · rcases hmem with ⟨z, _, hz⟩
      exact absurd (congrArg Space.val hz) (Option.some_ne_none z)
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopen

theorem denseRange_embed [Nonempty X] : DenseRange (embed X) := by
  rw [DenseRange, range_embed, dense_iff_inter_open]
  rintro U hU ⟨⟨o⟩, hoU⟩
  cases o with
  | some z =>
    exact ⟨⟨some z⟩, hoU, fun h ↦ by have := congrArg Space.val h; cases this⟩
  | none =>
    obtain ⟨V, hVo, hbV, hsub⟩ := hU.2 hoU
    have hVne : ∃ s ∈ V, s ≠ base := by
      by_contra hall
      push Not at hall
      have hVeq : V = {base} :=
        Set.Subset.antisymm (fun s hs ↦ hall s hs) (singleton_subset_iff.mpr hbV)
      have hopen : IsOpen ({base} : Set S) := hVeq ▸ hVo
      have hcl : IsClopen ({base} : Set S) := ⟨isClosed_singleton, hopen⟩
      have huniv : ({base} : Set S) = univ := hcl.eq_univ (singleton_nonempty base)
      exact SheetQuotient.otherPt_ne_base (by
        have : SheetQuotient.otherPt ∈ ({base} : Set S) := huniv ▸ mem_univ _
        exact this)
    obtain ⟨s, hsV, hsne⟩ := hVne
    refine ⟨embed X (Classical.arbitrary X, ⟨s, hsne⟩), hsub hsV,
      fun h ↦ by have := congrArg Space.val h; cases this⟩

/-- Continuous projection onto `Sheets`. -/
def projSheet (X : Type) [TopologicalSpace X] : C(Space X, S) :=
  ⟨fun p ↦ match p.val with | none => base | some (_, y) => y.val, by
    refine continuous_def.mpr fun V hV ↦ ⟨?_, fun hmem ↦ ?_⟩
    · have heq : embed X ⁻¹' ((fun p : Space X ↦ match p.val with
          | none => base | some (_, y) => y.val) ⁻¹' V) =
          (univ : Set X) ×ˢ (Subtype.val ⁻¹' V) := by
        ext ⟨x, y⟩; simp [embed]
      rw [heq]
      exact isOpen_univ.prod (hV.preimage continuous_subtypeVal)
    · refine ⟨V, hV, hmem, fun ⟨o⟩ ho ↦ ?_⟩
      cases o with
      | none => exact hmem
      | some z => exact ho⟩

theorem projSheet_surjective [Nonempty X] : Function.Surjective (projSheet X) := fun s ↦ by
  by_cases hs : s = base
  · subst hs; exact ⟨infty X, rfl⟩
  · exact ⟨embed X (Classical.arbitrary X, ⟨s, hs⟩), rfl⟩

/-- Slice embedding of `Sheets` at a fixed `x : X`. -/
def slice (x : X) : C(S, Space X) :=
  ⟨fun s ↦ by
    classical
    exact if h : s = base then infty X else embed X (x, ⟨s, h⟩), by
    classical
    refine continuous_def.mpr fun U hU ↦ ?_
    rw [isOpen_iff_forall_mem_open]
    intro s hs
    by_cases hsb : s = base
    · subst hsb
      have hinf : infty X ∈ U := by simpa using hs
      obtain ⟨V, hVo, hbV, hsub⟩ := hU.2 hinf
      refine ⟨V, fun t ht ↦ hsub ?_, hVo, hbV⟩
      by_cases htb : t = base
      · simp [htb, tube, infty]
      · simp [htb, tube, embed, ht]
    · have hmem : embed X (x, ⟨s, hsb⟩) ∈ U := by simpa [hsb] using hs
      have hopen : IsOpen (embed X ⁻¹' U) := hU.1
      rw [isOpen_prod_iff] at hopen
      obtain ⟨W₁, W₂, _, hW₂, hxW₁, hsW₂, hWsub⟩ := hopen x ⟨s, hsb⟩ hmem
      obtain ⟨V, hVo, hVW₂⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hW₂
      refine ⟨V ∩ {base}ᶜ, fun t ⟨htV, htb⟩ ↦ ?_, hVo.inter isClosed_singleton.isOpen_compl,
        ⟨by rwa [← hVW₂] at hsW₂, hsb⟩⟩
      have htne : t ≠ base := htb
      change (if h : t = base then infty X else embed X (x, ⟨t, h⟩)) ∈ U
      split_ifs with h
      · exact (htne h).elim
      · exact hWsub ⟨hxW₁, by rw [← hVW₂]; exact htV⟩⟩

theorem t2Space [T2Space X] : T2Space (Space X) := by
  constructor
  rintro ⟨o₁⟩ ⟨o₂⟩ hne
  cases o₁ with
  | none =>
    cases o₂ with
    | none => exact (hne rfl).elim
    | some z₂ =>
      have hne' : base ≠ z₂.2.val := fun h ↦ z₂.2.property h.symm
      obtain ⟨V₁, V₂, hV₁, hV₂, hbV₁, hz₂V₂, hdisj⟩ := t2_separation hne'
      refine ⟨tube X V₁, embed X '' ((univ : Set X) ×ˢ (Subtype.val ⁻¹' V₂)), isOpen_tube hV₁ hbV₁,
        isOpenEmbedding_embed.isOpenMap _ (isOpen_univ.prod (hV₂.preimage continuous_subtypeVal)),
        trivial, ⟨z₂, ⟨trivial, hz₂V₂⟩, rfl⟩, disjoint_left.mpr fun p hp₁ hp₂ ↦ ?_⟩
      rcases hp₂ with ⟨z, ⟨_, hzV₂⟩, rfl⟩
      exact disjoint_left.mp hdisj hp₁ hzV₂
  | some z₁ =>
    cases o₂ with
    | none =>
      have hne' : z₁.2.val ≠ base := z₁.2.property
      obtain ⟨V₁, V₂, hV₁, hV₂, hz₁V₁, hbV₂, hdisj⟩ := t2_separation hne'
      refine ⟨embed X '' ((univ : Set X) ×ˢ (Subtype.val ⁻¹' V₁)), tube X V₂,
        isOpenEmbedding_embed.isOpenMap _ (isOpen_univ.prod (hV₁.preimage continuous_subtypeVal)),
        isOpen_tube hV₂ hbV₂, ⟨z₁, ⟨trivial, hz₁V₁⟩, rfl⟩, trivial,
        disjoint_left.mpr fun p hp₁ hp₂ ↦ ?_⟩
      rcases hp₁ with ⟨z, ⟨_, hzV₁⟩, rfl⟩
      exact disjoint_left.mp hdisj hzV₁ hp₂
    | some z₂ =>
      have hz : z₁ ≠ z₂ := fun h ↦ hne (by rw [h])
      obtain ⟨U₁, U₂, hU₁, hU₂, hz₁, hz₂, hdisj⟩ := t2_separation hz
      refine ⟨embed X '' U₁, embed X '' U₂, isOpenEmbedding_embed.isOpenMap _ hU₁,
        isOpenEmbedding_embed.isOpenMap _ hU₂, ⟨z₁, hz₁, rfl⟩, ⟨z₂, hz₂, rfl⟩,
        disjoint_image_of_injective isOpenEmbedding_embed.injective hdisj⟩

theorem regularSpace [RegularSpace X] : RegularSpace (Space X) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun p U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.mp hU
  cases p with
  | mk o =>
    cases o with
    | none =>
      obtain ⟨V, hVo, hbV, hsub⟩ := hWo.2 hpW
      obtain ⟨K, ⟨hKn, hKc⟩, hKsub⟩ := (closed_nhds_basis (base : S)).mem_iff.mp (hVo.mem_nhds hbV)
      obtain ⟨V₁, hV₁K, hV₁o, hbV₁⟩ := mem_nhds_iff.mp hKn
      have hclV₁ : closure V₁ ⊆ V := (closure_minimal hV₁K hKc).trans hKsub
      have hclosed : IsClosed (tube X (closure V₁)) := by
        rw [← isOpen_compl_iff]
        refine ⟨?_, fun hmem ↦ (hmem trivial).elim⟩
        have heq : embed X ⁻¹' (tube X (closure V₁))ᶜ =
            (univ : Set X) ×ˢ (Subtype.val ⁻¹' (closure V₁)ᶜ) := by
          ext ⟨x, y⟩; simp [embed, tube]
        rw [heq]
        exact isOpen_univ.prod (isClosed_closure.isOpen_compl.preimage continuous_subtypeVal)
      refine ⟨tube X (closure V₁), mem_of_superset ((isOpen_tube hV₁o hbV₁).mem_nhds trivial) ?_,
        hclosed, fun q hq ↦ hWU (hsub ?_)⟩
      · intro ⟨oq⟩ hoq
        cases oq with
        | none => trivial
        | some z => exact subset_closure hoq
      · cases q with
        | mk oq =>
          cases oq with
          | none => trivial
          | some z => exact hclV₁ hq
    | some z =>
      have hne' : z.2.val ≠ base := z.2.property
      obtain ⟨W₁, W₂, hW₁, hW₂, hzW₁, hbW₂, hWdisj⟩ := t2_separation hne'
      have hGopen : IsOpen ((embed X ⁻¹' W) ∩ ((univ : Set X) ×ˢ (Subtype.val ⁻¹' W₁))) :=
        hWo.1.inter (isOpen_univ.prod (hW₁.preimage continuous_subtypeVal))
      have hzG : z ∈ (embed X ⁻¹' W) ∩ ((univ : Set X) ×ˢ (Subtype.val ⁻¹' W₁)) :=
        ⟨hpW, trivial, hzW₁⟩
      obtain ⟨K, ⟨hKn, hKc⟩, hKsub⟩ := (closed_nhds_basis z).mem_iff.mp (hGopen.mem_nhds hzG)
      obtain ⟨G, hGK, hGo, hzG'⟩ := mem_nhds_iff.mp hKn
      have hclG : closure G ⊆ (embed X ⁻¹' W) ∩ ((univ : Set X) ×ˢ (Subtype.val ⁻¹' W₁)) :=
        (closure_minimal hGK hKc).trans hKsub
      have hclosed : IsClosed (embed X '' closure G) := by
        rw [← isOpen_compl_iff]
        refine ⟨?_, fun _ ↦ ⟨W₂, hW₂, hbW₂, fun q hq ↦ ?_⟩⟩
        · have heq : embed X ⁻¹' (embed X '' closure G)ᶜ = (closure G)ᶜ := by
            ext w; simp [isOpenEmbedding_embed.injective.eq_iff]
          rw [heq]
          exact isClosed_closure.isOpen_compl
        · rintro ⟨w, hwcl, hweq⟩
          cases q with
          | mk oq =>
            cases oq with
            | none => exact (Option.some_ne_none w (congrArg Space.val hweq)).elim
            | some z' =>
              have hwz : w = z' := Option.some_injective _ (congrArg Space.val hweq)
              subst hwz
              exact disjoint_left.mp hWdisj (hclG hwcl).2.2 hq
      refine ⟨embed X '' closure G,
        mem_of_superset ((isOpenEmbedding_embed.isOpenMap _ hGo).mem_nhds ⟨z, hzG', rfl⟩)
          (image_mono subset_closure), hclosed, ?_⟩
      rintro _ ⟨w, hwcl, rfl⟩
      exact hWU (hclG hwcl).1

theorem lindelofSpace [SigmaCompactSpace X] : LindelofSpace (Space X) := by
  have hXP : LindelofSpace (X × P) := by
    obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
    have huniv : (univ : Set (X × P)) = ⋃ n : ℕ, K n ×ˢ (univ : Set P) := by
      ext ⟨x, y⟩
      simp only [mem_univ, mem_iUnion, mem_prod, and_true, true_iff]
      exact mem_iUnion.mp (by rw [hKcov]; exact mem_univ x)
    refine isLindelof_univ_iff.mp ?_
    rw [huniv]
    refine isLindelof_iUnion fun n ↦ ?_
    have : CompactSpace (K n) := isCompact_iff_compactSpace.mp (hKc n)
    have : LindelofSpace (K n × P) := lindelofSpace_prod_of_compactSpace_left
    have heq : K n ×ˢ (univ : Set P) =
        (fun p : K n × P ↦ (p.1.val, p.2)) '' (univ : Set (K n × P)) := by
      ext ⟨x, y⟩
      constructor
      · rintro ⟨hx, _⟩; exact ⟨(⟨x, hx⟩, y), trivial, rfl⟩
      · rintro ⟨⟨⟨x', hx'⟩, y'⟩, _, h⟩; cases h; exact ⟨hx', trivial⟩
    rw [heq]
    exact isLindelof_univ.image ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  refine isLindelof_univ_iff.mp ?_
  have huniv : (univ : Set (Space X)) = {infty X} ∪ range (embed X) := by
    rw [range_embed]; simp
  rw [huniv]
  exact isLindelof_singleton.union
    (by simpa only [image_univ] using isLindelof_univ.image isOpenEmbedding_embed.continuous)

theorem firstCountableTopology [FirstCountableTopology X] :
    FirstCountableTopology (Space X) := by
  constructor
  rintro ⟨o⟩
  cases o with
  | some z =>
    change (𝓝 (embed X z)).IsCountablyGenerated
    rw [← isOpenEmbedding_embed.map_nhds_eq z]
    infer_instance
  | none =>
    obtain ⟨t, ht⟩ := (𝓝 (base : S)).exists_antitone_basis
    let V : ℕ → Set S := fun n ↦ interior (t n)
    have hV_open : ∀ n, IsOpen (V n) := fun _ ↦ isOpen_interior
    have hV_mem : ∀ n, base ∈ V n := fun n ↦ mem_interior_iff_mem_nhds.mpr (ht.mem n)
    have hV_basis : (𝓝 (base : S)).HasBasis (fun _ : ℕ ↦ True) V := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨n, hn⟩ := ht.mem_iff.mp hU
        exact ⟨n, trivial, interior_subset.trans hn⟩
      · exact mem_of_superset ((hV_open n).mem_nhds (hV_mem n)) hn
    refine Filter.HasCountableBasis.isCountablyGenerated (ι := ℕ)
      (p := fun _ ↦ True) (s := fun n ↦ tube X (V n)) ⟨⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩,
        Set.countable_univ⟩
    · obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.mp hU
      obtain ⟨O, hOo, hbO, hOsub⟩ := hWo.2 hinfW
      obtain ⟨n, _, hn⟩ := hV_basis.mem_iff.mp (hOo.mem_nhds hbO)
      refine ⟨n, trivial, fun p hp ↦ hWU (hOsub ?_)⟩
      cases p with
      | mk o =>
        cases o with
        | none => trivial
        | some z => exact hn hp
    · exact mem_of_superset ((isOpen_tube (hV_open n) (hV_mem n)).mem_nhds trivial) hn

theorem ccc [Nonempty X]
    (hX : ∀ T : Set (Set X), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) :
    ∀ T : Set (Set (Space X)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable := by
  have hXP : ∀ T : Set (Set (X × P)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable := ccc_prod_of_separable_right hX
  intro T hT hdisj
  have hpre_ne : ∀ U ∈ T, (embed X ⁻¹' U).Nonempty := fun U hU ↦ by
    obtain ⟨q, hqU, ⟨z, rfl⟩⟩ :=
      denseRange_embed.inter_open_nonempty U (hT U hU).1 (hT U hU).2
    exact ⟨z, hqU⟩
  have hinj : Set.InjOn (fun U : Set (Space X) ↦ embed X ⁻¹' U) T := by
    intro U₁ hU₁ U₂ hU₂ heq
    by_contra hne
    obtain ⟨z, hz⟩ := hpre_ne U₁ hU₁
    have hz₂ : embed X z ∈ U₂ := by
      change z ∈ embed X ⁻¹' U₂
      dsimp only at heq
      rw [← heq]
      exact hz
    exact Set.disjoint_left.mp (hdisj hU₁ hU₂ hne) hz hz₂
  have himg_cnt : ((fun U : Set (Space X) ↦ embed X ⁻¹' U) '' T).Countable := by
    refine hXP _ ?_ ?_
    · rintro _ ⟨U, hUT, rfl⟩
      exact ⟨(hT U hUT).1.preimage isOpenEmbedding_embed.continuous, hpre_ne U hUT⟩
    · rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
      have hUne : U₁ ≠ U₂ := fun h ↦ hne (by rw [h])
      exact (hdisj hU₁ hU₂ hUne).preimage (embed X)
  have : Countable ↑((fun U : Set (Space X) ↦ embed X ⁻¹' U) '' T) := himg_cnt.to_subtype
  have : Countable T :=
    Function.Injective.countable (f := fun U : T ↦
      (⟨embed X ⁻¹' U.val, mem_image_of_mem _ U.property⟩ :
        ↑((fun U : Set (Space X) ↦ embed X ⁻¹' U) '' T)))
      fun U₁ U₂ h ↦ Subtype.ext (hinj U₁.property U₂.property (congrArg Subtype.val h))
  exact Set.to_countable T

theorem not_separableSpace (hX : ¬ SeparableSpace X) :
    ¬ SeparableSpace (Space X) := by
  intro _
  have : SeparableSpace (X × P) := isOpenEmbedding_embed.separableSpace
  exact hX ((Prod.fst_surjective (α := X) (β := P)).denseRange.separableSpace continuous_fst)

theorem not_completelyNormalSpace (hX : ¬ CompletelyNormalSpace X) :
    ¬ CompletelyNormalSpace (Space X) := by
  intro _
  let f : X → Space X :=
    fun x ↦ embed X (x, ⟨SheetQuotient.otherPt, SheetQuotient.otherPt_ne_base⟩)
  have hf : IsEmbedding f :=
    isOpenEmbedding_embed.isEmbedding.comp
      (IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id)
  exact hX hf.completelyNormalSpace

private theorem totallyDisconnectedSpace_P : TotallyDisconnectedSpace P := by
  have htd : IsTotallyDisconnected
      ({SheetQuotient.apex (X := Unit)}ᶜ : Set (SheetQuotient.Space Unit)) :=
    (SheetQuotient.dispersion_point (X := Unit)).1
  let f : P → SheetQuotient.Space Unit := fun y ↦ Collapse.mk (SheetQuotient.fibre Unit) ((), y.val)
  have hf : IsEmbedding f :=
    (SheetQuotient.puncture (X := Unit)).isEmbedding.comp
      (IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id)
  have hsub : range f ⊆ ({SheetQuotient.apex (X := Unit)}ᶜ : Set (SheetQuotient.Space Unit)) := by
    rintro _ ⟨y, rfl⟩ heq
    have hmk : Collapse.mk (SheetQuotient.fibre Unit) ((), y.val) =
        Collapse.mk (SheetQuotient.fibre Unit) ((), base) := mem_singleton_iff.mp heq
    have hmem : ((), y.val) ∈ SheetQuotient.fibre Unit := Collapse.mem_of_mk_eq_mk_of_mem hmk rfl
    exact y.property hmem
  exact hf.isTotallyDisconnected_range.mp fun t ht htc ↦ htd t (ht.trans hsub) htc

theorem hasDispersionPoint [Nonempty X] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (Space X) := by
  have hpc : PreconnectedSpace (Space X) := by
    refine ⟨?_⟩
    have huniv : (univ : Set (Space X)) = ⋃ x : X, range (slice x) := by
      ext ⟨o⟩
      simp only [mem_univ, mem_iUnion, mem_range, true_iff]
      cases o with
      | none =>
        exact ⟨Classical.arbitrary X, base, by simp [slice, infty]⟩
      | some z =>
        refine ⟨z.1, z.2.val, ?_⟩
        change (if h : z.2.val = base then infty X else embed X (z.1, ⟨z.2.val, h⟩)) = ⟨some z⟩
        split_ifs with h
        · exact (z.2.property h).elim
        · rfl
    rw [huniv]
    refine isPreconnected_iUnion ⟨infty X, mem_iInter.mpr fun x ↦ ⟨base, by simp [slice, infty]⟩⟩
      fun x ↦ ?_
    rw [← image_univ]
    exact isPreconnected_univ.image (slice x) (slice x).continuous.continuousOn
  refine { toPreconnectedSpace := hpc, exists_point := ⟨infty X, ?_⟩ }
  rw [← range_embed]
  have : TotallyDisconnectedSpace P := totallyDisconnectedSpace_P
  exact isOpenEmbedding_embed.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

theorem isMeagre_univ [Nonempty X] : IsMeagre (Set.univ : Set (Space X)) := by
  have hPmeag : IsMeagre (univ : Set P) := by
    have h1 : IsMeagre (univ : Set S) := SheetWedge.firstCategory
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hXPmeag : IsMeagre (univ : Set (X × P)) := by
    simpa only [preimage_univ] using hPmeag.preimage_of_isOpenMap
      (continuous_snd (X := X)) isOpenMap_snd
  have hinf_nd : IsNowhereDense ({infty X} : Set (Space X)) := by
    have hcl : IsClosed ({infty X} : Set (Space X)) := by
      rw [← isOpen_compl_iff, ← range_embed]
      exact isOpenEmbedding_embed.isOpen_range
    change interior (closure {infty X}) = ∅
    rw [hcl.closure_eq, eq_empty_iff_forall_notMem]
    intro p hp
    obtain ⟨q, hqint, hqrange⟩ := denseRange_embed.inter_open_nonempty _ isOpen_interior ⟨p, hp⟩
    have hqeq : q = infty X := interior_subset hqint
    rcases hqrange with ⟨z, rfl⟩
    have hval := congrArg Space.val hqeq
    exact Option.some_ne_none z hval
  have huniv : (univ : Set (Space X)) = {infty X} ∪ range (embed X) := by
    rw [range_embed]; simp
  rw [huniv]
  refine hinf_nd.isMeagre.union ?_
  simpa only [image_univ] using isOpenEmbedding_embed.isEmbedding.isInducing.isMeagre_image hXPmeag

theorem not_sigmaCompactSpace [Nonempty X] : ¬ SigmaCompactSpace (Space X) := by
  intro _
  let projFan : S → KnasterKuratowskiFan := fun s ↦
    ⟨s.val.1, by
      obtain ⟨z, _, hz⟩ := exists_eq s
      rw [hz]; exact z.property⟩
  have hcont : Continuous projFan :=
    (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective projFan := fun z ↦
    ⟨⟨sheetPt z 0, ⟨(z, 0), rfl⟩⟩, Subtype.ext rfl⟩
  exact KnasterKuratowskiFan.not_sigmaCompactSpace
    (sigmaCompactSpace_of_surjective (hcont.comp (projSheet X).continuous)
      (hsurj.comp projSheet_surjective))

private theorem card_sheets : #S = 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans (by
      simp [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.continuum_mul_self])
  · have hinj : Function.Injective (fun z : KnasterKuratowskiFan ↦
        (⟨sheetPt z 0, ⟨(z, 0), rfl⟩⟩ : S)) := fun _ _ h ↦
      Subtype.ext (congrArg (fun u : S ↦ u.val.1) h)
    have hK : #KnasterKuratowskiFan = 𝔠 := by
      apply le_antisymm
      · exact (Cardinal.mk_subtype_le _).trans (by
          simp [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.continuum_mul_self])
      · rw [← FanCardinality.punctured]
        exact Cardinal.mk_le_of_injective (f := fun z : PuncturedKnasterKuratowskiFan ↦
          (⟨z.val, Or.inr z.property⟩ : KnasterKuratowskiFan))
          (fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ) h))
    rw [← hK]
    exact Cardinal.mk_le_of_injective hinj

theorem card_eq_continuum [Nonempty X] (hX : #X ≤ 𝔠) : #(Space X) = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hP : #P ≤ 𝔠 := (Cardinal.mk_subtype_le _).trans card_sheets.le
    have hopt : #(Space X) = #(Option (X × P)) :=
      Cardinal.mk_congr ⟨Space.val, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [hopt, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    calc #X * #P + 1 ≤ 𝔠 * 𝔠 + 1 := add_le_add (mul_le_mul' hX hP) le_rfl
      _ = 𝔠 + 1 := by rw [Cardinal.continuum_mul_self]
      _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  · have hinj : Function.Injective (slice (Classical.arbitrary X)) := by
      classical
      intro s₁ s₂ h
      by_cases h1 : s₁ = base <;> by_cases h2 : s₂ = base
      · exact h1.trans h2.symm
      · simp [slice, h1, h2, infty, embed] at h
      · simp [slice, h1, h2, infty, embed] at h
      · simp only [slice, ContinuousMap.coe_mk, dite_eq_right h1, dite_eq_right h2, embed] at h
        exact congrArg (fun p : X × P ↦ p.2.val) (Option.some_injective _ (congrArg Space.val h))
    exact card_sheets.symm.le.trans (Cardinal.mk_le_of_injective hinj)

/-! ### Concrete instance: `MarkedDoubleArrowSq` (Row 8278) -/

/-- Base space `MarkedBranches.Binary × (DoubleArrow × DoubleArrow)`. -/
abbrev Base : Type := MarkedBranches.Binary × (DoubleArrow × DoubleArrow)

/-- Lindelöf, ccc, non-separable, non-completely-normal, paracompact Hausdorff, first-countable,
meagre, non-σ-compact space with a dispersion point and cardinality `𝔠` (Row 8278). -/
abbrev MarkedDoubleArrowSq : Type := Space Base

namespace MarkedDoubleArrowSq

instance : Nonempty MarkedDoubleArrowSq := ⟨infty Base⟩

instance : Nontrivial MarkedDoubleArrowSq :=
  ⟨infty Base, embed Base (Classical.arbitrary Base, ⟨SheetQuotient.otherPt,
    SheetQuotient.otherPt_ne_base⟩), fun h ↦ by have := congrArg Space.val h; cases this⟩

instance : T2Space MarkedDoubleArrowSq := t2Space

instance : RegularSpace MarkedDoubleArrowSq := regularSpace

instance : LindelofSpace MarkedDoubleArrowSq := lindelofSpace

instance : ParacompactSpace MarkedDoubleArrowSq :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

instance : NormalSpace MarkedDoubleArrowSq :=
  normalSpace_of_paracompactSpace_of_t2Space

instance : FirstCountableTopology MarkedDoubleArrowSq := firstCountableTopology

theorem countableChainCondition :
    ∀ T : Set (Set MarkedDoubleArrowSq), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable := by
  have hbin : ∀ T : Set (Set MarkedBranches.Binary), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable := MarkedBranches.countableChainCondition false true
  have hbase : ∀ T : Set (Set Base), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable :=
    ccc_prod_of_separable_right hbin
  exact UniformDispersion.ccc hbase

theorem not_separableSpace : ¬ SeparableSpace MarkedDoubleArrowSq :=
  UniformDispersion.not_separableSpace fun _ ↦
    MarkedBranches.notSep Bool.false_ne_true
      ((Prod.fst_surjective (α := MarkedBranches.Binary)
        (β := DoubleArrow × DoubleArrow)).denseRange.separableSpace continuous_fst)

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace MarkedDoubleArrowSq :=
  UniformDispersion.not_completelyNormalSpace fun _ ↦ by
    let b₀ : MarkedBranches.Binary := Classical.arbitrary MarkedBranches.Binary
    have hemb : IsEmbedding (fun y : DoubleArrow × DoubleArrow ↦ (b₀, y)) :=
      IsEmbedding.of_comp (continuous_const.prodMk continuous_id)
        (continuous_snd (X := MarkedBranches.Binary) (Y := DoubleArrow × DoubleArrow))
        IsEmbedding.id
    exact OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace
      hemb.isInducing.completelyNormalSpace

theorem hasDispersionPoint : HasDispersionPoint MarkedDoubleArrowSq :=
  UniformDispersion.hasDispersionPoint

theorem isMeagre_univ : IsMeagre (Set.univ : Set MarkedDoubleArrowSq) :=
  UniformDispersion.isMeagre_univ

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set MarkedDoubleArrowSq) :=
  not_not_intro isMeagre_univ

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace MarkedDoubleArrowSq :=
  UniformDispersion.not_sigmaCompactSpace

private theorem doubleArrow_card_le : #DoubleArrow ≤ 𝔠 := by
  have hsub : #DoubleArrow ≤ #(unitInterval ×ₗ Bool) := Cardinal.mk_subtype_le _
  have heq : #(unitInterval ×ₗ Bool) = #(unitInterval × Bool) := Cardinal.mk_congr ofLex
  have hI : #(unitInterval) ≤ 𝔠 := (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le
  refine hsub.trans (heq.trans_le ?_)
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool]
  exact Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum hI
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_le_continuum)

theorem card : #MarkedDoubleArrowSq = 𝔠 := by
  refine card_eq_continuum ?_
  simp only [Cardinal.mk_prod, Cardinal.lift_id]
  have h1 : #MarkedBranches.Binary ≤ 𝔠 := (MarkedBranches.card Bool.false_ne_true).le
  have h2 : #DoubleArrow ≤ 𝔠 := doubleArrow_card_le
  calc #MarkedBranches.Binary * (#DoubleArrow * #DoubleArrow)
      ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' h1 (mul_le_mul' h2 h2)
    _ = 𝔠 := by rw [Cardinal.continuum_mul_self, Cardinal.continuum_mul_self]

end MarkedDoubleArrowSq

end TopologyByExample.UniformDispersion
