/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Theorems.AbelianOrbitCore
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.BrownMonotoneUnion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.LeafBundle015`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AbelianSummands
section _Consolidated_001

/-!
# Distinguishing summands by commutativity

A connected summand with nonabelian homeomorphism group cannot be moved
into a summand with abelian homeomorphism group, since commutativity
passes to clopen subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected nonabelian summand is invariant next to an abelian summand. -/
theorem sum_preserves_inl_of_nonabelian_abelian [PreconnectedSpace X]
    [AbelianHomeomorphismGroup Y] (hn : ¬AbelianHomeomorphismGroup X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl := by
  have step (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : f '' range Sum.inl ⊆ range Sum.inl := by
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    cases hx : f (Sum.inl x) with
    | inl z => exact mem_range_self z
    | inr y =>
      exfalso
      have hpre : IsPreconnected (f '' range Sum.inl) :=
        (isPreconnected_range continuous_inl).image f f.continuous.continuousOn
      have hs : f '' range Sum.inl ⊆ range Sum.inr := hpre.subset_isClopen isClopen_range_inr
        ⟨Sum.inr y, ⟨_, mem_range_self x, hx⟩, mem_range_self y⟩
      have hg (z : X) : ∃ w : Y, Sum.inr w = f (Sum.inl z) := hs ⟨_, mem_range_self z, rfl⟩
      choose g hg using hg
      have he : (Sum.inr : Y → X ⊕ Y) ∘ g = f ∘ Sum.inl := funext hg
      have hi : IsEmbedding g := (IsEmbedding.inr (X := X)).of_comp_iff.mp
        (he.symm ▸ f.isEmbedding.comp IsEmbedding.inl)
      have hc : IsClopen (f '' range Sum.inl) :=
        ⟨f.isClosedMap _ isClopen_range_inl.1, f.isOpenMap _ isClopen_range_inl.2⟩
      have he' : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' (f '' range Sum.inl) := by
        rw [← range_comp, ← he, range_comp, preimage_image_eq _ Sum.inr_injective]
      have hcg : IsClopen (range g) := he'.symm ▸ hc.preimage continuous_inr
      exact hn ((Homeomorph.abelianHomeomorphismGroup_iff hi.toHomeomorph).mpr
        (abelianHomeomorphismGroup_of_isClopen hcg))
  refine Subset.antisymm (step h) fun z hz => ?_
  exact ⟨_, step h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.AlphaPairs
section _Consolidated_002

/-!
# Sequence selection on ordered spaces and extensions

Traces of convex neighbourhoods on a countable subset have countable bases.
A P-space has a least neighbourhood on each such trace. Both conditions
suffice for the strongest diagonal selection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem small_go [h : GeneralizedOrderedSpace X] (x : X)
    (s : Set X) (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  classical
  obtain ⟨o, ho⟩ := h.out
  let S := insert x s
  have : Countable S := hs.insert x
  let interval := fun a : S × S ↦ Icc a.1.val a.2.val ∩ s
  have hb : (𝓝[s] x).HasBasis (fun a ↦ interval a ∈ 𝓝[s] x) interval := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨a, ha, h⟩ ↦ mem_of_superset ha h⟩
    intro hV
    obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hV
    obtain ⟨U, hu, hc, hwu⟩ := ho x W hw
    have lower : ∃ a : S, a.val ∈ U ∧ Ici a.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ y < x
      · obtain ⟨y, hys, hyu, hyx⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hyx.ne')
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hzy ↦
          hya (hca.out hz (mem_of_mem_nhds ha) ⟨hzy.le, hyx.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hzx ↦ hy ⟨z, hz.1, hz.2, hzx⟩⟩
    have upper : ∃ b : S, b.val ∈ U ∧ Iic b.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ x < y
      · obtain ⟨y, hys, hyu, hxy⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxy.ne)
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hyz ↦
          hya (hca.out (mem_of_mem_nhds ha) hz ⟨hxy.le, hyz.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hxz ↦ hy ⟨z, hz.1, hz.2, hxz⟩⟩
    obtain ⟨a, ha, hl⟩ := lower
    obtain ⟨b, hb, hr⟩ := upper
    exact ⟨(a, b), inter_mem (inter_mem hl hr) self_mem_nhdsWithin,
      fun _ hz ↦ hsub ⟨hwu (hc.out ha hb hz.1), hz.2⟩⟩
  exact hb.isCountablyGenerated

/-- Generalized ordered spaces have the strongest diagonal selection property. -/
theorem of_go [GeneralizedOrderedSpace X] : Space .one X :=
  of_countably_generated small_go

/-- On an orderable neighbourhood, take a countable basis on the trace. -/
theorem of_local_order [h : LocallyOrderableSpace X] : Space .one X := by
  apply of_countably_generated
  intro x s hs
  obtain ⟨U, hu, o, ho⟩ := h.out x
  have := generalizedOrdered_of_orderable (X := U) ⟨o, ho⟩
  let a : U := ⟨x, mem_of_mem_nhds hu⟩
  let t : Set U := Subtype.val ⁻¹' s
  have ht : t.Countable := hs.preimage Subtype.val_injective
  have : (𝓝[t] a).IsCountablyGenerated := small_go a t ht
  have he : map Subtype.val (𝓝[t] a) = 𝓝[s] x := by
    rw [nhdsWithin_subtype, map_comap_of_mem]
    · rw [image_preimage_eq_inter_range, Subtype.range_val]
      exact nhdsWithin_inter_of_mem' (mem_nhdsWithin_of_mem_nhds hu)
    · exact mem_of_superset self_mem_nhdsWithin (image_subset_range _ _)
  rw [← he]
  infer_instance

/-- Countable intersections give a least neighbourhood on a countable trace. -/
theorem of_p_space [PSpace X] : Space .one X := by
  classical
  apply of_countably_generated
  intro x s hs
  have chooseU (y : s) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ V ∈ 𝓝 x, y.val ∈ U → y.val ∈ V := by
    by_cases hy : ∀ V ∈ 𝓝 x, y.val ∈ V
    · exact ⟨univ, isOpen_univ, trivial, fun V hv _ ↦ hy V hv⟩
    push Not at hy
    obtain ⟨V, hv, hy⟩ := hy
    obtain ⟨W, hwv, hw, hx⟩ := mem_nhds_iff.mp hv
    exact ⟨W, hw, hx, fun _ _ h ↦ (hy (hwv h)).elim⟩
  choose U ho hx hu using chooseU
  have : Countable s := hs
  have hi := (PSpace.isOpen_iInter U ho).mem_nhds (mem_iInter.mpr hx)
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ ⋂ y, U y) := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨_, _, h⟩ ↦ mem_of_superset (inter_mem_nhdsWithin s hi) h⟩
    intro hv
    obtain ⟨W, hw, h⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
    exact ⟨(), trivial, fun y hy ↦ h ⟨hu ⟨y, hy.1⟩ W hw (mem_iInter.mp hy.2 _), hy.1⟩⟩
  exact hb.isCountablyGenerated

/-- The original space embeds in its closed extension. -/
theorem closed_ext [Space .four (ClosedExtension X)] : Space .four X :=
  of_embedding ClosedExtension.isEmbedding_some

/-- The original space embeds in its open extension. -/
theorem open_ext [Space .four (OpenExtension X)] : Space .four X :=
  of_embedding OpenExtension.isEmbedding_some

/-- Both summands inherit the selection property. -/
theorem summands [Space .four (X ⊕ Y)] : Space .four X ∧ Space .four Y :=
  ⟨of_embedding (Y := X ⊕ Y) IsEmbedding.inl, of_embedding (Y := X ⊕ Y) IsEmbedding.inr⟩

/-- The zero section embeds in the space with attached lines. -/
theorem lines [Space .four (AttachedLines X)] : Space .four X :=
  of_embedding AttachedLines.closedEmbedding.isEmbedding

end TopologyByExample.Alpha

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The image of a cozero set in the real line is compact and omits zero. -/
theorem basicallyDisconnected_noetherian [NoetherianSpace X] : BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  have hop := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  have hh (x : X) : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
  have hu' : IsClosed U := by
    have h : U = f ⁻¹' (f '' U) := by
      refine Subset.antisymm (subset_preimage_image _ _) ?_
      rintro x ⟨y, hy, hyx⟩
      by_contra hx
      exact (hh y).mp (hyx.trans ((hh x).mpr hx)) hy
    rw [h]
    exact ((NoetherianSpace.isCompact U).image hf).isClosed.preimage hf
  rwa [hu'.closure_eq]

/-- The closure of the region where the first function is smaller separates the zero sets. -/
theorem stronglyZeroDimensional_of_basicallyDisconnected [BasicallyDisconnectedSpace X] :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro A B ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let U := {x | |f x| < |g x|}
  have hu : IsCozero U := by
    refine ⟨fun x ↦ max (|g x| - |f x|) 0, (hg.abs.sub hf.abs).max continuous_const, ?_⟩
    ext x
    change max (|g x| - |f x|) 0 = 0 ↔ ¬ |f x| < |g x|
    rw [not_lt, ← sub_nonpos]
    exact ⟨fun h ↦ (le_max_left _ _).trans h.le, max_eq_right⟩
  refine ⟨closure U, hu.isClopen_closure, ?_, ?_⟩
  · intro x hx
    apply subset_closure
    change f x = 0 at hx
    change |f x| < |g x|
    rw [hx, abs_zero]
    exact abs_pos.mpr (fun h ↦ disjoint_left.mp hd hx h)
  · intro x hx h
    have hm : |f x| ≤ |g x| := closure_minimal
      (show U ⊆ {y | |f y| ≤ |g y|} from
        fun y hy ↦ (show |f y| < |g y| from hy).le)
      (isClosed_le hf.abs hg.abs) h
    change g x = 0 at hx
    rw [hx, abs_zero] at hm
    exact disjoint_left.mp hd (abs_nonpos_iff.mp hm) hx

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.BrownMonotoneCoherentUnion
section _Consolidated_003

/-!
# Countable cofinal unions of coherent open cells

Brown's theorem applies to the assembled topology of a coherent family of open
stages whenever a countable cofinal sequence of those stages consists of open
cells. This includes the countable limit stages in a transfinite construction
by planar attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {ι : Type*} {E : Type*} [LinearOrder ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- A coherent union with a countable cofinal sequence of open cells is itself an open cell. -/
theorem nonempty_homeomorph_coherent_union_of_cofinal
    (D : CoherentOpenUnion.Data X ι) (c : ℕ → ι) (hc : Monotone c)
    (hcofinal : ∀ i, ∃ n, i ≤ c n) (e : ∀ n, D.Stage (c n) ≃ₜ E) :
    Nonempty (D.Space ≃ₜ E) := by
  let U : ℕ → Set D.Space := fun n ↦ range (D.inclusion (c n))
  have hU : ∀ n, IsOpen (U n) := fun n ↦ (D.isOpenEmbedding_inclusion (c n)).isOpen_range
  have hmono : Monotone U := by
    intro n m hnm x hx
    obtain ⟨y, rfl⟩ := hx
    exact ⟨D.transition (hc hnm) y, rfl⟩
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, y, rfl⟩ := D.exists_stage x
    obtain ⟨n, hn⟩ := hcofinal i
    exact mem_iUnion.2 ⟨n, D.transition hn y, rfl⟩
  let charts : ∀ n, U n ≃ₜ E := fun n ↦
    (D.isOpenEmbedding_inclusion (c n)).isEmbedding.toHomeomorph.symm.trans (e n)
  exact nonempty_homeomorph_of_open_exhaustion hU hmono hcover charts

/-- A coherent increasing sequence of open cells has union homeomorphic to the same cell. -/
theorem nonempty_homeomorph_coherent_union (D : CoherentOpenUnion.Data X ℕ)
    (e : ∀ n, D.Stage n ≃ₜ E) : Nonempty (D.Space ≃ₜ E) :=
  nonempty_homeomorph_coherent_union_of_cofinal D id monotone_id (fun n ↦ ⟨n, le_rfl⟩) e

end TopologyByExample.BrownMonotone

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ButterflySemimetrizable
section _Consolidated_004

/-!
# The butterfly space is semimetrizable and monotonically normal

The balls `sball n p` form symmetric neighbourhood bases.  At a point `(x, 0)` of the axis the
ball of index `n` is the bow-tie of size `1 / (n + 1)`; at a point `q` off the axis it is the
set of points off the axis at distance below `1 / (n + 1)`, together with the axis points whose
bow-tie of that size contains `q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Butterfly

/-- The symmetric ball of index `n` about a point of the butterfly space. -/
def sball (n : ℕ) (p : Butterfly) : Set Butterfly :=
  {p' | (p.toPlane.2 = 0 ∧ p' ∈ wings p.toPlane.1 (1 / ((n : ℝ) + 1))) ∨
    (p'.toPlane.2 = 0 ∧ p ∈ wings p'.toPlane.1 (1 / ((n : ℝ) + 1))) ∨ p = p' ∨
    (0 < p.toPlane.2 ∧ 0 < p'.toPlane.2 ∧ dist p.toPlane p'.toPlane < 1 / ((n : ℝ) + 1))}

theorem sball_symm {n : ℕ} {p p' : Butterfly} (h : p' ∈ sball n p) : p ∈ sball n p' := by
  rcases h with h | h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl h.symm))
  · exact Or.inr (Or.inr (Or.inr ⟨h.2.1, h.1, by rw [dist_comm]; exact h.2.2⟩))

theorem mem_sball_self (n : ℕ) (p : Butterfly) : p ∈ sball n p :=
  Or.inr (Or.inr (Or.inl rfl))

theorem inv_succ_pos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity

theorem inv_succ_le_one (n : ℕ) : 1 / ((n : ℝ) + 1) ≤ 1 := by
  rw [div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The ball at a point of the axis is the bow-tie. -/
theorem sball_axisPt (n : ℕ) (x : ℝ) :
    sball n (axisPt x) = insert (axisPt x) (wings x (1 / ((n : ℝ) + 1))) := by
  set ε := 1 / ((n : ℝ) + 1) with hε
  ext p
  simp only [sball, mem_ofPred_eq, mem_insert_iff, toPlane_axisPt]
  constructor
  · rintro (⟨-, h⟩ | ⟨h0, h⟩ | h | ⟨h, -⟩)
    · exact Or.inr h
    · by_cases hp : p = axisPt x
      · exact Or.inl hp
      · refine Or.inr ?_
        obtain ⟨h1, h2⟩ := h
        have ha : p = axisPt p.toPlane.1 := eq_axisPt h0
        have : 0 < |p.toPlane.1 - x| := by
          rcases (abs_nonneg (p.toPlane.1 - x)).eq_or_lt with h' | h'
          · exfalso
            apply hp
            have : p.toPlane.1 = x := sub_eq_zero.1 (abs_eq_zero.1 h'.symm)
            rw [ha, this]
          · exact h'
        simp only [toPlane_axisPt] at h1 h2
        refine ⟨by rwa [abs_sub_comm], ?_⟩
        rw [h0, ← abs_sub_comm]
        exact mul_pos (inv_succ_pos n) (by rwa [abs_sub_comm])
    · exact Or.inl h.symm
    · exact absurd h (lt_irrefl _)
  · rintro (rfl | h)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inl ⟨by simp, h⟩

theorem sball_mem_nhds (n : ℕ) (p : Butterfly) : sball n p ∈ 𝓝 p := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    rw [sball_axisPt]
    exact (isOpen_insert_wings x (inv_succ_pos n)).mem_nhds (mem_insert _ _)
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    let V : Set (ℝ × ℝ) := {z | 0 < z.2 ∧ dist p.toPlane z < 1 / ((n : ℝ) + 1)}
    have hVo : IsOpen V := (isOpen_lt continuous_const continuous_snd).inter
      (isOpen_lt (continuous_const.dist continuous_id) continuous_const)
    have hVpos : ∀ q ∈ V, 0 < q.2 := fun q hq ↦ hq.1
    have hpV : p.toPlane ∈ V := ⟨hp, by simpa using inv_succ_pos n⟩
    refine mem_of_superset ((isOpen_preimage_toPlane hVo hVpos).mem_nhds hpV) fun p' hp' ↦ ?_
    exact Or.inr (Or.inr (Or.inr ⟨hp, hp'.1, hp'.2⟩))

theorem exists_sball_subset {p : Butterfly} {U : Set Butterfly} (hU : U ∈ 𝓝 p) :
    ∃ n, sball n p ⊆ U := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp hU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, ?_⟩
    rw [sball_axisPt]
    exact (insert_subset_insert (wings_mono (by exact_mod_cast hn.le))).trans hsub
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    rw [nhds_of_pos hp] at hU
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine ⟨n, fun p' hp' ↦ hVU (hball ?_)⟩
    rcases hp' with ⟨h0, -⟩ | ⟨h0, h2⟩ | rfl | ⟨-, -, hd⟩
    · exact absurd h0 h
    · -- an axis point whose bow-tie contains `p`
      rw [Metric.mem_ball, dist_comm, Prod.dist_eq]
      have hε1 := inv_succ_le_one n
      refine lt_of_lt_of_le (max_lt ?_ ?_) hn.le
      · simpa [Real.dist_eq] using h2.1
      · have h0' : p'.toPlane.2 = 0 := h0
        have hy : p.toPlane.2 < 1 / ((n : ℝ) + 1) * |p.toPlane.1 - p'.toPlane.1| := h2.2
        have hx : |p.toPlane.1 - p'.toPlane.1| < 1 / ((n : ℝ) + 1) := h2.1
        rw [Real.dist_eq, h0', sub_zero, abs_of_nonneg p.snd_nonneg]
        nlinarith [inv_succ_pos n, abs_nonneg (p.toPlane.1 - p'.toPlane.1)]
    · exact Metric.mem_ball_self hr
    · exact Metric.mem_ball.mpr (lt_of_lt_of_le (by rwa [dist_comm]) hn.le)

/-- **The butterfly space is semimetrizable.** -/
theorem semi_butterfly : Develop.Semi Butterfly :=
  ⟨inferInstance, sball, fun _ _ _ h ↦ sball_symm h, fun p ↦
    ⟨fun U ↦ ⟨fun hU ↦ by simpa using exists_sball_subset hU,
      fun ⟨n, _, hn⟩ ↦ mem_of_superset (sball_mem_nhds n p) hn⟩⟩⟩

/-! ### Monotone normality -/

theorem exists_scale {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 ε) ⊆ U) ∧
      (0 < p.toPlane.2 →
        ε ≤ p.toPlane.2 ∧ ∀ z : Butterfly, dist z.toPlane p.toPlane < ε → z ∈ U) := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    refine ⟨min ε 1, lt_min hε one_pos, min_le_right _ _, fun _ ↦ ?_, fun h' ↦ ?_⟩
    · simp only [toPlane_axisPt]
      exact (insert_subset_insert (wings_mono (min_le_left _ _))).trans hsub
    · simp [toPlane_axisPt] at h'
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    have hU' := hU.mem_nhds hp
    rw [nhds_of_pos hpos] at hU'
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU'
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    refine ⟨min (min r p.toPlane.2) 1, lt_min (lt_min hr hpos) one_pos, min_le_right _ _,
      fun h' ↦ absurd h' h, fun _ ↦ ⟨(min_le_left _ _).trans (min_le_right _ _), fun z hz ↦ ?_⟩⟩
    exact hVU (hball (Metric.mem_ball.mpr (lt_of_lt_of_le hz
      ((min_le_left _ _).trans (min_le_left _ _)))))

open Classical in
/-- A chosen scale for a point of an open set. -/
noncomputable def sc (p : Butterfly) (U : Set Butterfly) : ℝ :=
  if h : IsOpen U ∧ p ∈ U then (exists_scale h.1 h.2).choose else 1

theorem sc_spec {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    0 < sc p U ∧ sc p U ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U)) ⊆ U) ∧
      (0 < p.toPlane.2 → sc p U ≤ p.toPlane.2 ∧
        ∀ z : Butterfly, dist z.toPlane p.toPlane < sc p U → z ∈ U) := by
  have := (exists_scale hU hp).choose_spec
  simpa only [sc, hU, hp, and_self, dite_true] using this

/-- The monotone normality operator of the butterfly space. -/
noncomputable def mu (p : Butterfly) (U : Set Butterfly) : Set Butterfly :=
  if p.toPlane.2 = 0 then insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U / 4))
  else {z | dist z.toPlane p.toPlane < sc p U / 2}

theorem mu_open {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    IsOpen (mu p U) ∧ p ∈ mu p U := by
  obtain ⟨h0, h1, h2, h3⟩ := sc_spec hU hp
  unfold mu
  split_ifs with h
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    exact ⟨isOpen_insert_wings _ (by positivity), mem_insert _ _⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    obtain ⟨h4, -⟩ := h3 hpos
    refine ⟨?_, by simpa using half_pos h0⟩
    have : {z : Butterfly | dist z.toPlane p.toPlane < sc p U / 2} =
        toPlane ⁻¹' Metric.ball p.toPlane (sc p U / 2) := rfl
    rw [this]
    refine isOpen_preimage_toPlane Metric.isOpen_ball fun q hq ↦ ?_
    have : |q.2 - p.toPlane.2| < sc p U / 2 := by
      have := (Prod.dist_eq (x := q) (y := p.toPlane)) ▸ Metric.mem_ball.mp hq
      exact lt_of_le_of_lt (le_max_right _ _) (by simpa [Real.dist_eq] using this)
    have := (abs_lt.mp this).1
    linarith

theorem mu_cross_axis_H {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {q : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hq : q ∈ V)
    (hq0 : q.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu q V).Nonempty) : q ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hq
  have hepos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq0)
  obtain ⟨g4, -⟩ := g3 hepos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hq0, ↓reduceIte] at hz1 hz2
  set ε := sc x U
  set r := sc q V
  obtain ⟨y, rfl⟩ : ∃ y, x = axisPt y := ⟨_, eq_axisPt hx0⟩
  simp only [toPlane_axisPt] at h2 hz1
  have hdist : dist z.toPlane q.toPlane < r / 2 := hz2
  rw [Prod.dist_eq, max_lt_iff] at hdist
  obtain ⟨hd1, hd2⟩ := hdist
  rw [Real.dist_eq] at hd1 hd2
  have hd2' := abs_lt.mp hd2
  have hz2pos : q.toPlane.2 / 2 < z.toPlane.2 := by linarith
  rcases hz1 with hz | hz
  · have := congrArg (fun p : Butterfly ↦ p.toPlane.2) hz
    simp only [toPlane_axisPt] at this
    linarith
  · obtain ⟨hw1, hw2⟩ := hz
    set τ := |z.toPlane.1 - y|
    set δ := ε / 4
    have hδ : δ ≤ 1 / 4 := by simp only [δ]; linarith
    have hδpos : 0 < δ := by positivity
    have hτpos : 0 < τ := by
      by_contra hτ
      have : τ = 0 := le_antisymm (not_lt.mp hτ) (abs_nonneg _)
      rw [this, mul_zero] at hw2
      linarith
    set e := q.toPlane.2
    have hρ : r / 2 ≤ e / 2 := by linarith
    have hc1 : |q.toPlane.1 - z.toPlane.1| < δ * τ := by
      rw [abs_sub_comm]; linarith
    have hc1' := abs_lt.mp hc1
    have hτ' := abs_lt.mp hw1
    have hup : |q.toPlane.1 - y| < ε := by
      have htri := abs_sub_le q.toPlane.1 z.toPlane.1 y
      have h5 : δ * τ < δ * δ := mul_lt_mul_of_pos_left hw1 hδpos
      have h6 : δ * δ ≤ δ * (1 / 4) := mul_le_mul_of_nonneg_left hδ hδpos.le
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      linarith
    have hlow : τ / 2 ≤ |q.toPlane.1 - y| := by
      have := abs_sub_abs_le_abs_sub (z.toPlane.1 - y) (z.toPlane.1 - q.toPlane.1)
      have e1 : z.toPlane.1 - y - (z.toPlane.1 - q.toPlane.1) = q.toPlane.1 - y := by ring
      rw [e1, abs_sub_comm z.toPlane.1 q.toPlane.1] at this
      nlinarith [hc1]
    have hmem : q ∈ wings y ε := by
      refine ⟨hup, ?_⟩
      have : e < 2 * δ * τ := by
        have : z.toPlane.2 < δ * τ := hw2
        linarith
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      nlinarith
    exact h2 trivial (Or.inr hmem)

theorem mu_cross_HH {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 ≠ 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, -, h3⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hy
  have hxpos : 0 < x.toPlane.2 := lt_of_le_of_ne x.snd_nonneg (Ne.symm hx0)
  have hypos : 0 < y.toPlane.2 := lt_of_le_of_ne y.snd_nonneg (Ne.symm hy0)
  obtain ⟨-, h5⟩ := h3 hxpos
  obtain ⟨-, g5⟩ := g3 hypos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  have hxy : dist y.toPlane x.toPlane < sc x U / 2 + sc y V / 2 := by
    calc dist y.toPlane x.toPlane ≤ dist y.toPlane z.toPlane + dist z.toPlane x.toPlane :=
          dist_triangle _ _ _
      _ < _ := by
        rw [dist_comm y.toPlane z.toPlane]
        have h1' : dist z.toPlane x.toPlane < sc x U / 2 := hz1
        have h2' : dist z.toPlane y.toPlane < sc y V / 2 := hz2
        linarith
  rcases le_total (sc y V) (sc x U) with h | h
  · exact Or.inr (h5 y (by linarith))
  · refine Or.inl (g5 x ?_)
    rw [dist_comm]
    linarith

theorem mu_cross_axis {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 = 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, g2, -⟩ := sc_spec hV hy
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  obtain ⟨a, rfl⟩ : ∃ a, x = axisPt a := ⟨_, eq_axisPt hx0⟩
  obtain ⟨b, rfl⟩ : ∃ b, y = axisPt b := ⟨_, eq_axisPt hy0⟩
  simp only [toPlane_axisPt] at h2 g2 hz1 hz2
  set ε := sc (axisPt a) U
  set η := sc (axisPt b) V
  have hza : |z.toPlane.1 - a| < ε / 4 := by
    rcases hz1 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < ε / 4)
    · exact hz.1
  have hzb : |z.toPlane.1 - b| < η / 4 := by
    rcases hz2 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < η / 4)
    · exact hz.1
  have hab : |b - a| < ε / 4 + η / 4 := by
    calc |b - a| ≤ |b - z.toPlane.1| + |z.toPlane.1 - a| := abs_sub_le _ _ _
      _ = |z.toPlane.1 - b| + |z.toPlane.1 - a| := by rw [abs_sub_comm b]
      _ < _ := by linarith
  rcases le_total η ε with h | h
  · refine Or.inr (h2 trivial ?_)
    by_cases hba : b = a
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · linarith
      · have : 0 < |b - a| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity
  · refine Or.inl (g2 trivial ?_)
    by_cases hba : a = b
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · rw [abs_sub_comm]; linarith
      · have : 0 < |a - b| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity

/-- **The butterfly space is monotonically normal.** -/
theorem monotonicallyNormal_butterfly : MonotonicallyNormalSpace Butterfly where
  operator := ⟨mu, fun _ _ hU hx ↦ mu_open hU hx, fun x U hU hx y V hV hy hne ↦ by
    by_cases hx0 : x.toPlane.2 = 0 <;> by_cases hy0 : y.toPlane.2 = 0
    · exact mu_cross_axis hU hx hx0 hV hy hy0 hne
    · exact Or.inr (mu_cross_axis_H hU hx hx0 hV hy hy0 hne)
    · rw [Set.inter_comm] at hne
      exact Or.inl (mu_cross_axis_H hV hy hy0 hU hx hx0 hne)
    · exact mu_cross_HH hU hx hx0 hV hy hy0 hne⟩

end TopologyByExample.SatV2

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CoverBounds
section _Consolidated_005

/-!
# Bounds for open covers

A finite-dimensional hyperconnected space cannot contain an infinite
closed discrete subset. On the other hand, the descending chain condition
on open sets gives a uniform bound for finite subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite-dimensional hyperconnected space has countable extent. -/
theorem countableExtent_of_preirreducible_finiteDimensional [PreirreducibleSpace X]
    [FiniteDimensionalSpace X] :
    ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  classical
  apply countableExtent_iff.2
  intro D hcD hdD
  suffices D.Finite from this.countable
  by_contra h
  let : Infinite D := infinite_coe_iff.mpr h
  have hcl {s : Set X} (hs : s ⊆ D) : IsClosed s := by
    refine (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr fun x hx ↦ ?_).1
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hcD, hdD⟩ x
      (hx.mono (principal_mono.mpr hs))
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e : Fin (n + 2) ↪ X :=
    (Fin.valEmbedding.trans (Infinite.natEmbedding D)).trans (Function.Embedding.subtype _)
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := (hcl (by
    rintro _ ⟨j, _, rfl⟩
    exact (Infinite.natEmbedding D j.val).property)).isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using (show (univ : Set X).Nonempty from ⟨e 0, trivial⟩)
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

private theorem ArtinianSpace.subcover_bound [h : ArtinianSpace X] (A : Opens X) :
    ∃ n : ℕ, ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) →
      (∀ x ∈ A, ∃ i, x ∈ U i) → ∃ I : Finset (Fin m), I.card ≤ n ∧
        ∀ x ∈ A, ∃ i ∈ I, x ∈ U i := by
  classical
  induction A using h.induction with
  | ind A ih =>
    by_cases hs : ∃ B C : Opens X, B < A ∧ C < A ∧ A ≤ B ⊔ C
    · obtain ⟨B, C, hb, hc, he⟩ := hs
      obtain ⟨b, hb'⟩ := ih B hb
      obtain ⟨c, hc'⟩ := ih C hc
      refine ⟨b + c, fun m U ho hv ↦ ?_⟩
      obtain ⟨I, hi, hi'⟩ := hb' m U ho fun x hx ↦ hv x (hb.le hx)
      obtain ⟨J, hj, hj'⟩ := hc' m U ho fun x hx ↦ hv x (hc.le hx)
      refine ⟨I ∪ J, (Finset.card_union_le _ _).trans (Nat.add_le_add hi hj), fun x hx ↦ ?_⟩
      rcases show x ∈ B ∨ x ∈ C from he hx with hB | hC
      · obtain ⟨i, hI, hu⟩ := hi' x hB
        exact ⟨i, Finset.mem_union_left _ hI, hu⟩
      obtain ⟨j, hJ, hu⟩ := hj' x hC
      exact ⟨j, Finset.mem_union_right _ hJ, hu⟩
    refine ⟨1, fun m U ho hv ↦ ?_⟩
    suffices ∀ J : Finset (Fin m), (∀ x ∈ A, ∃ i ∈ J, x ∈ U i) →
        ∃ I : Finset (Fin m), I.card ≤ 1 ∧ ∀ x ∈ A, ∃ i ∈ I, x ∈ U i by
      exact this Finset.univ fun x hx ↦ (hv x hx).imp fun i hi ↦ ⟨Finset.mem_univ _, hi⟩
    intro J
    induction J using Finset.induction_on with
    | empty => exact fun he ↦ ⟨∅, by simp, he⟩
    | @insert i J _ ihJ =>
      intro he
      by_cases hi : ∀ x ∈ A, x ∈ U i
      · exact ⟨{i}, by simp, fun x hx ↦ ⟨i, by simp, hi x hx⟩⟩
      apply ihJ
      by_contra hJ
      let B : Opens X := ⟨U i, ho i⟩
      let C : Opens X := ⟨⋃ j ∈ J, U j, isOpen_biUnion fun j _ ↦ ho j⟩
      refine hs ⟨A ⊓ B, A ⊓ C, lt_of_le_not_ge inf_le_left ?_,
        lt_of_le_not_ge inf_le_left ?_, fun x hx ↦ ?_⟩
      · exact fun h ↦ hi fun x hx ↦ (h hx).2
      · intro h
        apply hJ
        intro x hx
        obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (h hx).2
        exact ⟨i, hi, hu⟩
      obtain ⟨j, hj, hu⟩ := he x hx
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact Or.inl ⟨hx, hu⟩
      exact Or.inr ⟨hx, mem_iUnion₂.mpr ⟨j, hj, hu⟩⟩

/-- The descending chain condition bounds the covering dimension. -/
theorem ArtinianSpace.finiteDimensional [ArtinianSpace X] : FiniteDimensionalSpace X := by
  classical
  obtain ⟨n, h⟩ := subcover_bound (⊤ : Opens X)
  refine ⟨n, fun m U ho he ↦ ?_⟩
  obtain ⟨I, hi, hv⟩ := h m U ho fun x _ ↦ mem_iUnion.mp (he.symm ▸ mem_univ x)
  let V := fun i ↦ if i ∈ I then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases h : i ∈ I <;> simp [V, h, ho i]
  · by_cases h : i ∈ I <;> simp [V, h]
  · obtain ⟨i, hI, hx⟩ := hv x trivial
    exact mem_iUnion.mpr ⟨i, by simpa [V, hI]⟩
  have hsub : {i | x ∈ V i} ⊆ (I : Set (Fin m)) := by
    intro i hx
    by_contra hi
    simp [V, show i ∉ I from hi] at hx
  exact (ncard_le_ncard hsub).trans (by simpa using hi.trans (Nat.le_succ n))

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.NetworkRadial
section _Consolidated_006

/-!
# Networks in the radial interval topology

Work in the presentation as a wedge of uncountably many lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialInterval

open Collapse

/-- The common point of the lines in the wedge. -/
def vertex : Wedge := mk zeroSet (0, Slope.vertical)

/-- The line of direction d in the wedge. -/
def branch (d : Slope) (t : ℝ) : Wedge := mk zeroSet (t, d)

/-- Each branch parametrization is continuous. -/
theorem continuous_branch (d : Slope) : Continuous (branch d) :=
  continuous_mk.comp (continuous_id.prodMk continuous_const)

/-- All zero coordinates give the same point. -/
theorem branch_zero (d : Slope) : branch d 0 = vertex := mk_eq_mk_of_mem rfl rfl

/-- For a fixed real basic set bounded away from zero the copies on all lines are locally finite. -/
theorem locallyFinite_branches {B : Set ℝ} (hb : 0 ∉ closure B) :
    LocallyFinite (fun d ↦ branch d '' B) := by
  intro q
  obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
  by_cases ht : t = 0
  · subst t
    let E : Set (ℝ × Slope) := closure B ×ˢ univ
    have hc : IsClosed (mk zeroSet '' E) :=
      isClosedMap_mk isClosed_zeroSet _ (isClosed_closure.prod isClosed_univ)
    have hn : mk zeroSet (0, d) ∉ mk zeroSet '' E := by
      rintro ⟨p, hp, he⟩
      exact hb ((show p.1 = 0 from mem_of_mk_eq_mk_of_mem he rfl) ▸ hp.1)
    refine ⟨_, hc.isOpen_compl.mem_nhds hn, (finite_empty).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, h⟩
    exact (h ⟨(x, e), ⟨subset_closure hx, trivial⟩, rfl⟩).elim
  · let V : Set (ℝ × Slope) := {0}ᶜ ×ˢ {d}
    have ho : IsOpen (mk zeroSet '' V) := isOpen_image_mk
      (isOpen_compl_singleton.prod (isOpen_discrete _)) fun _ hv ha ↦ (hv.1 ha).elim
    refine ⟨_, ho.mem_nhds (mem_image_of_mem _ (show (t, d) ∈ V from ⟨ht, rfl⟩)),
      (finite_singleton d).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, p, hp, he⟩
    have he' : p = (x, e) := eq_of_mk_eq_mk_of_notMem he hp.1
    subst p
    exact hp.2

/-- The noncentral basic sets and the central singleton form a σ-locally finite network. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork RadialInterval := by
  classical
  apply (SigmaLocallyFiniteNetwork.invariant homeomorphWedge).mpr
  obtain ⟨b, hb⟩ := exists_seq_basis ℝ
  let L := fun n ↦ if 0 ∈ closure (b n) then ∅ else range fun d ↦ branch d '' b n
  let C := fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set Wedge)) n {({vertex} : Set Wedge)} L
  refine ⟨⟨C, ?_, ?_⟩⟩
  · intro q U ho hx
    obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
    change branch d t ∈ U at hx
    change ∃ V ∈ ⋃ n, C n, branch d t ∈ V ∧ V ⊆ U
    by_cases ht : t = 0
    · rw [ht, branch_zero] at hx ⊢
      exact ⟨{vertex}, mem_iUnion.mpr ⟨0, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
    have hn : branch d ⁻¹' U ∩ {0}ᶜ ∈ 𝓝 t :=
      inter_mem ((ho.preimage (continuous_branch d)).mem_nhds hx)
        (isOpen_compl_singleton.mem_nhds ht)
    obtain ⟨_, ⟨n, rfl⟩, htn, hs⟩ := hb.exists_closure_subset hn
    have hz : 0 ∉ closure (b n) := fun h ↦ (hs h).2 rfl
    refine ⟨_, mem_iUnion.mpr ⟨n + 1, ?_⟩, mem_image_of_mem (branch d) htn,
      image_subset_iff.mpr fun _ h ↦ (hs (subset_closure h)).1⟩
    change branch d '' b n ∈ L n
    rw [show L n = _ from ite_eq_right hz]
    exact mem_range_self d
  · rintro (_ | n)
    · change LocallyFinite (fun b : ({({vertex} : Set Wedge)} : Set (Set Wedge)) ↦ b.val)
      exact locallyFinite_of_finite _
    · change LocallyFinite (fun b : L n ↦ b.val)
      by_cases hz : 0 ∈ closure (b n)
      · rw [show L n = ∅ from ite_eq_left hz]
        exact locallyFinite_of_finite _
      · rw [show L n = _ from ite_eq_right hz]
        exact (locallyFinite_branches hz).on_range

/-- The directions met away from the vertex. -/
def directions (A : Set Wedge) : Set Slope := {d | ∃ t ≠ 0, branch d t ∈ A}

/-- Choose distinct directions from an infinite set at each step. -/
private noncomputable def select (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) :
    ℕ → Slope
  | n => ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose

private theorem select_spec (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) (n : ℕ) :
    select D h n ∈ D n ∧ ∀ m < n, select D h m ≠ select D h n := by
  have hs :=
    ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose_spec
  rw [select]
  exact ⟨hs.1, fun m hm he ↦ hs.2 ⟨⟨m, hm⟩, he⟩⟩

/-- A countable family of sets meeting infinitely many directions can be pierced by a closed
set missing the vertex. -/
theorem closed_transversal {N : Set (Set Wedge)} (hc : N.Countable)
    (hn : ∀ A ∈ N, (directions A).Infinite) :
    ∃ F : Set Wedge, IsClosed F ∧ vertex ∉ F ∧ ∀ A ∈ N, (A ∩ F).Nonempty := by
  rcases N.eq_empty_or_nonempty with rfl | hh
  · exact ⟨∅, isClosed_empty, notMem_empty _, by simp⟩
  obtain ⟨A, ha⟩ := hc.exists_surjective hh
  let D := fun n ↦ directions (A n).val
  have hd (n : ℕ) : (D n).Infinite := hn _ (A n).property
  let d := select D hd
  have hi : Function.Injective d := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((select_spec D hd j).2 i h he).elim
    · exact h
    · exact ((select_spec D hd i).2 j h he.symm).elim
  choose t ht htA using fun n ↦ (show ∃ t ≠ 0, branch (d n) t ∈ (A n).val from
    (select_spec D hd n).1)
  let S := range fun n ↦ (t n, d n)
  have hs : IsClosed S := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
    rintro ⟨r, u⟩ hr
    let T := {x : ℝ | (x, u) ∈ S}
    have hT : T.Subsingleton := by
      rintro x ⟨i, he⟩ y ⟨j, he'⟩
      obtain ⟨rfl, hu⟩ := Prod.mk.inj he
      obtain ⟨rfl, hu'⟩ := Prod.mk.inj he'
      rw [hi (hu.trans hu'.symm)]
    refine mem_of_superset ((hT.isClosed.isOpen_compl.prod (isOpen_discrete {u})).mem_nhds
      (show (r, u) ∈ Tᶜ ×ˢ {u} from ⟨hr, rfl⟩)) ?_
    rintro ⟨x, v⟩ ⟨h, hv⟩
    exact (show v = u from hv).symm ▸ h
  refine ⟨_, isClosedMap_mk isClosed_zeroSet S hs, ?_, ?_⟩
  · rintro ⟨_, ⟨n, rfl⟩, he⟩
    exact ht n (mem_of_mk_eq_mk_of_mem he rfl)
  · intro B hb
    obtain ⟨n, he⟩ := ha ⟨B, hb⟩
    have hm : branch (d n) (t n) ∈ B := by
      have h := htA n
      rwa [he] at h
    exact ⟨_, hm, _, mem_range_self n, rfl⟩

/-- A k-network must provide a member accumulating at the vertex along a prescribed branch. -/
theorem exists_member_on_branch {N : Set (Set Wedge)} (hn : IsKNetwork N)
    (d : Slope) {U : Set Wedge} (ho : IsOpen U) (hv : vertex ∈ U) :
    ∃ A ∈ N, vertex ∈ closure A ∧ A ⊆ U ∧ d ∈ directions A := by
  have hx : branch d ⁻¹' U ∈ 𝓝 0 :=
    (ho.preimage (continuous_branch d)).mem_nhds (show branch d 0 ∈ U by rwa [branch_zero])
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hx
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hs : branch d '' Icc 0 r ⊆ U := by
    refine image_subset_iff.mpr fun t ht ↦ he ?_
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg ht.1]
    exact ht.2.trans_lt (half_lt_self hε)
  obtain ⟨F, hf, hfin, hc, hu⟩ := hn _ (isCompact_Icc.image (continuous_branch d)) U ho hs
  let G := {A ∈ F | d ∈ directions A}
  have hsub : branch d '' Ioc 0 r ⊆ ⋃₀ G := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc (mem_image_of_mem _ (Ioc_subset_Icc_self ht)))
    exact mem_sUnion.mpr ⟨A, ⟨ha, t, ht.1.ne', hm⟩, hm⟩
  have hmem : vertex ∈ closure (⋃₀ G) :=
    closure_mono hsub (image_closure_subset_closure_image (continuous_branch d)
      ⟨0, by rw [closure_Ioc hr.ne]; exact ⟨le_rfl, hr.le⟩, branch_zero d⟩)
  have hg : G.Finite := hfin.subset fun _ h ↦ h.1
  rw [hg.closure_sUnion] at hmem
  obtain ⟨A, ha, hcl⟩ := mem_iUnion₂.mp hmem
  exact ⟨A, hf ha.1, hcl, (subset_sUnion_of_mem ha.1).trans hu, ha.2⟩

/-- No σ-locally finite k-network exists on the radial interval space. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork RadialInterval := by
  intro h
  obtain ⟨B, hn, hb⟩ := (SigmaLocallyFiniteKNetwork.invariant homeomorphWedge).mp h
  let N := {A ∈ ⋃ n, B n | vertex ∈ closure A}
  have hc : N.Countable := by
    have hf (n : ℕ) := ((hb n).closure.point_finite vertex).countable.image Subtype.val
    refine (countable_iUnion hf).mono ?_
    rintro A ⟨ha, hv⟩
    obtain ⟨n, hA⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, ⟨A, hA⟩, hv, rfl⟩
  let M := {A ∈ N | (directions A).Infinite}
  obtain ⟨F, hF, hv, hp⟩ := closed_transversal (N := M) (hc.mono fun _ h ↦ h.1)
    (fun _ h ↦ h.2)
  have hfin (A : Set Wedge) (ha : A ∈ N \ M) : (directions A).Countable :=
    Set.Finite.countable (by_contra fun hh ↦ ha.2 ⟨ha.1, hh⟩)
  have hd := (hc.mono (sdiff_subset (t := M))).biUnion hfin
  have hall : (univ : Set Slope).Countable := by
    refine hd.mono fun d _ ↦ ?_
    obtain ⟨A, ha, hv', hu, hda⟩ := exists_member_on_branch hn d hF.isOpen_compl hv
    refine mem_iUnion₂.mpr ⟨A, ⟨⟨ha, hv'⟩, fun hm ↦ ?_⟩, hda⟩
    obtain ⟨x, hx, hxf⟩ := hp A hm
    exact hu hx hxf
  have := countable_univ_iff.mp hall
  exact Cardinal.not_countable_real (countable_univ_iff.mpr injective_slope.countable)

end TopologyByExample.RadialInterval

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.NetworkSquare
section _Consolidated_007

/-!
# A countable k-network for the square of the one-point compactification of the rationals

Encode points in a bounded real interval. Sequences with the same limit of their
codes have the same cluster points, whenever they have cluster points. This separates
the closures of the codes of disjoint compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped OnePoint Real

namespace TopologyByExample.OpcRationalsSquare

/-- The arctangent coordinate, with a separate endpoint at infinity. -/
noncomputable def code (x : OnePoint ℚ) : ℝ := x.elim (π / 2) (fun q ↦ Real.arctan q)

/-- The coordinate is continuous at each rational. -/
theorem continuousAt_code (q : ℚ) : ContinuousAt code (q : OnePoint ℚ) := by
  rw [ContinuousAt, OnePoint.nhds_coe_eq, tendsto_map'_iff]
  exact (Real.continuous_arctan.comp Rat.continuous_coe_real).continuousAt

/-- A rational cluster point determines the limit of the codes. -/
theorem code_eq {x : ℕ → OnePoint ℚ} {r : ℝ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 r)) (hx : MapClusterPt (q : OnePoint ℚ) atTop x) :
    code q = r := by
  obtain ⟨φ, hφ, ht⟩ := (hx.continuousAt_comp (continuousAt_code q)).tendsto_subseq
  exact tendsto_nhds_unique ht (h.comp hφ.tendsto_atTop)

/-- If the codes converge to the code of a rational, infinity cannot be a cluster point. -/
theorem not_cluster_infty {x : ℕ → OnePoint ℚ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 (code q))) : ¬MapClusterPt ∞ atTop x := by
  let u := fun n ↦ (x n).elim (0 : ℚ) id
  have he : ∀ᶠ n in atTop, x n = (u n : OnePoint ℚ) := by
    filter_upwards [h.eventually (gt_mem_nhds (Real.arctan_lt_pi_div_two q))] with n hn
    have hne : x n ≠ ∞ := by
      intro he
      change code (x n) < π / 2 at hn
      rw [he] at hn
      exact lt_irrefl _ hn
    obtain ⟨t, ht⟩ := OnePoint.ne_infty_iff_exists.mp hne
    simp [u, ← ht]
  have hu : Tendsto u atTop (𝓝 q) := by
    apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
    have ht := (Real.continuousAt_tan.mpr (Real.cos_arctan_pos q).ne').tendsto.comp h
    rw [Real.tan_arctan] at ht
    apply ht.congr'
    filter_upwards [he] with n hn
    change Real.tan (code (x n)) = (u n : ℝ)
    rw [hn]
    exact Real.tan_arctan _
  have hc := hu.isCompact_insert_range
  have ho := (OnePoint.isClosed_image_coe.mpr ⟨hc.isClosed, hc⟩).isOpen_compl
  intro hcl
  obtain ⟨n, hn, hn'⟩ := ((hcl.frequently
    (ho.mem_nhds OnePoint.infty_notMem_image_coe)).and_eventually he).exists
  exact hn ⟨u n, Or.inr (mem_range_self n), hn'.symm⟩

/-- Equal limits of codes force equality of any two corresponding cluster points. -/
theorem cluster_unique {x y : ℕ → OnePoint ℚ} {a b : OnePoint ℚ} {r : ℝ}
    (hx : MapClusterPt a atTop x) (hy : MapClusterPt b atTop y)
    (ht : Tendsto (code ∘ x) atTop (𝓝 r)) (hu : Tendsto (code ∘ y) atTop (𝓝 r)) :
    a = b := by
  induction a using OnePoint.rec <;> induction b using OnePoint.rec
  · rfl
  · exact (not_cluster_infty ((code_eq hu hy).symm ▸ ht) hx).elim
  · exact (not_cluster_infty ((code_eq ht hx).symm ▸ hu) hy).elim
  · have he := (code_eq ht hx).trans (code_eq hu hy).symm
    exact congrArg _ (Rat.cast_injective (Real.arctan_injective he))

/-- Encode both coordinates independently. -/
noncomputable def pairCode := Prod.map code code

/-- Points of the closure of the codes of a compact set lift to cluster points within it. -/
theorem cluster_lift {K : Set (OnePoint ℚ × OnePoint ℚ)} (hk : IsCompact K) {z : ℝ × ℝ}
    (hz : z ∈ closure (pairCode '' K)) :
    ∃ x : ℕ → OnePoint ℚ × OnePoint ℚ, ∃ a ∈ K, MapClusterPt a atTop x ∧
      Tendsto (pairCode ∘ x) atTop (𝓝 z) := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
  choose x hx he using hu
  obtain ⟨a, ha, hc⟩ := hk.isCountablyCompact.seq_clusterPt x (Eventually.of_forall hx)
  exact ⟨x, a, ha, hc, (show pairCode ∘ x = u from funext he).symm ▸ ht⟩

/-- The closures in the plane of codes of disjoint compact sets are disjoint. -/
theorem disjoint_closures {K L : Set (OnePoint ℚ × OnePoint ℚ)}
    (hk : IsCompact K) (hl : IsCompact L) (hd : Disjoint K L) :
    Disjoint (closure (pairCode '' K)) (closure (pairCode '' L)) := by
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨x, a, ha, hx, ht⟩ := cluster_lift hk hz
  obtain ⟨y, b, hb, hy, hu⟩ := cluster_lift hl hw
  have he : a = b := Prod.ext
    (cluster_unique (hx.continuousAt_comp continuous_fst.continuousAt)
      (hy.continuousAt_comp continuous_fst.continuousAt) ht.fst_nhds hu.fst_nhds)
    (cluster_unique (hx.continuousAt_comp continuous_snd.continuousAt)
      (hy.continuousAt_comp continuous_snd.continuousAt) ht.snd_nhds hu.snd_nhds)
  exact disjoint_left.mp hd ha (he.symm ▸ hb)

/-- Inverse images of a countable planar basis form a k-network. -/
theorem countableKNetwork : CountableKNetwork (OnePoint ℚ × OnePoint ℚ) := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.of_secondCountable (X := ℝ × ℝ)
  refine ⟨⟨_, hc.image (Set.preimage pairCode), fun K hk U ho hs ↦ ?_⟩⟩
  have hbound (x : OnePoint ℚ) : code x ∈ Icc (-(π / 2)) (π / 2) := by
    induction x using OnePoint.rec with
    | infty => exact ⟨neg_le_self (by positivity), le_rfl⟩
    | coe q => exact Ioo_subset_Icc_self (Real.arctan_mem_Ioo q)
  have hb : IsCompact (closure (pairCode '' K)) :=
    (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_closure
      (closure_minimal (image_subset_iff.mpr fun x _ ↦ ⟨hbound x.1, hbound x.2⟩)
        (isClosed_Icc.prod isClosed_Icc))
  have hd := disjoint_closures hk ho.isClosed_compl.isCompact
    (disjoint_compl_right.mono_left hs)
  obtain ⟨F, hf, hfin, hcov, hu⟩ :=
    hn _ hb _ isClosed_closure.isOpen_compl (disjoint_left.mp hd)
  refine ⟨_, image_mono hf, hfin.image (Set.preimage pairCode), ?_⟩
  rw [sUnion_image, ← preimage_sUnion]
  exact ⟨image_subset_iff.mp (subset_closure.trans hcov), fun x hx ↦
    by_contra fun h ↦ hu hx (subset_closure (mem_image_of_mem _ h))⟩

end TopologyByExample.OpcRationalsSquare

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.OpenExtensionNetworkTransfers
section _Consolidated_008

/-!
# Open extensions: countable `π`-weight and countable `k`-networks

* The open extension of `X` has a countable `π`-base exactly when `X` does.
* If `X` has a countable `k`-network, so does its open extension.
* The free ultrafilter topology has no countable `π`-base: a countable family of members of a free
  ultrafilter cannot be a base of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenExtension

namespace TopologyByExample.SatX3

section OpenExtension

local notation "σ" => TopologyByExample.OpenExtension.some

variable {X : Type*} [TopologicalSpace X]

/-- A countable `π`-base of `X` gives one of its open extension: add the whole space. -/
theorem countablePiWeight_openExtension [h : CountablePiWeight X] :
    CountablePiWeight (OpenExtension X) := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨insert univ ((fun b ↦ σ '' b) '' B), ⟨?_, ?_⟩, (hBc.image _).insert _⟩⟩
  · rintro b (rfl | ⟨b, hb, rfl⟩)
    · exact ⟨isOpen_univ, univ_nonempty⟩
    · exact ⟨isOpen_image_some (hBo b hb).1, ((hBo b hb).2).image _⟩
  · intro V hV hne
    by_cases hp : (point : OpenExtension X) ∈ V
    · exact ⟨univ, mem_insert _ _, by rw [eq_univ_of_isOpen_of_point_mem hV hp]⟩
    · have hsub : V ⊆ range σ := by
        rw [range_some]
        intro z hz hzp
        exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
      obtain ⟨z, hz⟩ := hne
      obtain ⟨x, rfl⟩ := hsub hz
      obtain ⟨b, hb, hbV⟩ := hBπ (σ ⁻¹' V) hV.1 ⟨x, hz⟩
      refine ⟨σ '' b, mem_insert_of_mem _ ⟨b, hb, rfl⟩, ?_⟩
      calc σ '' b ⊆ σ '' (σ ⁻¹' V) := image_mono hbV
        _ ⊆ V := image_preimage_subset _ _

/-- A countable `π`-base of the open extension of `X` gives one of `X`. -/
theorem countablePiWeight_of_openExtension [h : CountablePiWeight (OpenExtension X)] :
    CountablePiWeight X := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨(fun b ↦ σ ⁻¹' b) '' {b ∈ B | (point : OpenExtension X) ∉ b}, ⟨?_, ?_⟩,
    (hBc.mono (sep_subset _ _)).image _⟩⟩
  · rintro _ ⟨b, ⟨hb, hpb⟩, rfl⟩
    refine ⟨(hBo b hb).1.1, ?_⟩
    obtain ⟨z, hz⟩ := (hBo b hb).2
    have hsub : z ∈ range σ := by
      rw [range_some]
      rintro (hzp : z = point)
      exact hpb (hzp ▸ hz)
    obtain ⟨x, rfl⟩ := hsub
    exact ⟨x, hz⟩
  · intro U hU hne
    obtain ⟨b, hb, hbU⟩ := hBπ (σ '' U) (isOpen_image_some hU) (hne.image _)
    have hpb : (point : OpenExtension X) ∉ b := fun hpb ↦ by
      obtain ⟨x, -, hx⟩ := hbU hpb
      exact point_ne_some x hx.symm
    refine ⟨σ ⁻¹' b, ⟨b, ⟨hb, hpb⟩, rfl⟩, ?_⟩
    intro x hx
    obtain ⟨y, hy, hyx⟩ := hbU hx
    exact some_injective hyx ▸ hy

/-- The open extension has a countable `π`-base exactly when the space does. -/
theorem countablePiWeight_openExtension_iff :
    CountablePiWeight (OpenExtension X) ↔ CountablePiWeight X :=
  ⟨fun _ ↦ countablePiWeight_of_openExtension, fun _ ↦ countablePiWeight_openExtension⟩

/-- A countable `k`-network of `X` gives one of its open extension: add the whole space. -/
theorem countableKNetwork_openExtension [h : CountableKNetwork X] :
    CountableKNetwork (OpenExtension X) := by
  obtain ⟨N, hNc, hN⟩ := h.out
  refine ⟨⟨insert univ ((fun n ↦ σ '' n) '' N), (hNc.image _).insert _, ?_⟩⟩
  intro K hK U hU hKU
  by_cases hp : (point : OpenExtension X) ∈ U
  · have hU' := eq_univ_of_isOpen_of_point_mem hU hp
    refine ⟨{univ}, by simp, finite_singleton _, ?_, ?_⟩
    · simp only [sUnion_singleton, subset_univ]
    · simp [hU']
  · have hsub : U ⊆ range σ := by
      rw [range_some]
      intro z hz hzp
      exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
    have hK' : IsCompact (σ ⁻¹' K) := by
      rw [isOpenEmbedding_some.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset (hKU.trans hsub)]
      exact hK
    obtain ⟨F, hFN, hFfin, hKF, hFU⟩ := hN _ hK' (σ ⁻¹' U) hU.1 (preimage_mono hKU)
    refine ⟨(fun n ↦ σ '' n) '' F, ?_, hFfin.image _, ?_, ?_⟩
    · rintro _ ⟨n, hn, rfl⟩
      exact mem_insert_of_mem _ ⟨n, hFN hn, rfl⟩
    · intro z hz
      obtain ⟨x, rfl⟩ := (hKU.trans hsub) hz
      obtain ⟨n, hn, hxn⟩ := mem_sUnion.mp (hKF (show x ∈ σ ⁻¹' K from hz))
      exact mem_sUnion.mpr ⟨σ '' n, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
    · rintro z ⟨_, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
      exact hFU (mem_sUnion.mpr ⟨n, hn, hxn⟩)

end OpenExtension

section Ultrafilter

open TopologyByExample.UltrafilterTopology

/-- The free ultrafilter topology has no countable `π`-base. -/
theorem not_countablePiWeight_ultrafilterTopology {F : Ultrafilter ℕ}
    (hF : (F : Filter ℕ) ≤ cofinite) : ¬CountablePiWeight (UltrafilterTopology F) := by
  rintro ⟨⟨B, ⟨hBo, hBπ⟩, hBc⟩⟩
  obtain ⟨b0, hb0, -⟩ := hBπ univ isOpen_univ ⟨(0 : ℕ), mem_univ _⟩
  obtain ⟨e, rfl⟩ := hBc.exists_eq_range ⟨b0, hb0⟩
  have hmem : ∀ n, e n ∈ filter F := fun n ↦
    mem_filter_of_isOpen (hBo _ ⟨n, rfl⟩).1 (hBo _ ⟨n, rfl⟩).2
  have hd : ∀ n, (⋂ k ∈ Iic n, e k) ∈ filter F := fun n ↦
    (Filter.biInter_mem (finite_Iic n)).mpr fun k _ ↦ hmem k
  have hinf : ∀ n, {x : ℕ | (x : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k}.Infinite :=
    fun n h ↦ notMem_filter_of_finite hF h (hd n)
  obtain ⟨φ, hφ, hφd⟩ := Filter.extraction_forall_of_frequently
    (P := fun n m ↦ (m : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k)
    fun n ↦ Nat.frequently_atTop_iff_infinite.mpr (hinf n)
  have hφe : ∀ n k, k ≤ n → (φ n : UltrafilterTopology F) ∈ e k := fun n k hk ↦ by
    exact mem_iInter₂.mp (hφd n) k (mem_Iic.mpr hk)
  let S : Set (UltrafilterTopology F) := range fun k : ℕ ↦ φ (2 * k)
  by_cases hS : S ∈ filter F
  · obtain ⟨b, hb, hbS⟩ := hBπ S (isOpen_iff.mpr (Or.inl hS)) ⟨_, ⟨0, rfl⟩⟩
    obtain ⟨n, rfl⟩ := hb
    obtain ⟨k, hk⟩ := hbS (hφe (2 * n + 1) n (by omega))
    have := hφ.injective hk
    omega
  · have hSc : Sᶜ ∈ filter F := (filter F).compl_mem_iff_notMem.mpr hS
    obtain ⟨b, hb, hbS⟩ := hBπ Sᶜ (isOpen_iff.mpr (Or.inl hSc)) (Filter.nonempty_of_mem hSc)
    obtain ⟨n, rfl⟩ := hb
    exact hbS (hφe (2 * n) n (by omega)) ⟨n, rfl⟩

/-- The free ultrafilter topology (at the hyperfilter) has no countable `π`-base. -/
theorem not_countablePiWeight_hyperfilter :
    ¬CountablePiWeight (UltrafilterTopology (hyperfilter ℕ)) :=
  not_countablePiWeight_ultrafilterTopology hyperfilter_le_cofinite

end Ultrafilter

end TopologyByExample.SatX3

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PowerLowerBound
section _Consolidated_009

/-!
# Lower bound on countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

/-- A countable power has size less than the continuum exactly for subsingletons. -/
theorem cardinalityLessThanContinuum_pi_nat_iff {X : Type*} :
    #(ℕ → X) < 𝔠 ↔ Subsingleton X := by
  constructor
  · intro h
    contrapose! h
    rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero, ← two_power_aleph0]
    exact power_le_power_right (two_le_iff.mpr
      (nontrivial_iff.mp h))
  · intro h
    exact mk_le_aleph0.trans_lt aleph0_lt_continuum

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.SumDevelopable
section _Consolidated_010

/-!
# Developable spaces and Moore spaces under disjoint sums

A disjoint sum `X ⊕ Y` is developable (respectively a Moore space) if and only if both `X` and `Y`
are. A development of the sum is assembled from developments of the summands: the neighbourhood
chosen at a point of a summand is the image of the neighbourhood chosen in that summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum of developable spaces is developable. -/
theorem developable_sum [Develop.Developable X] [Develop.Developable Y] :
    Develop.Developable (X ⊕ Y) := by
  obtain ⟨V, hV, hVb⟩ := Develop.Developable.out (X := X)
  obtain ⟨W, hW, hWb⟩ := Develop.Developable.out (X := Y)
  refine ⟨fun n z ↦ Sum.rec (fun a ↦ Sum.inl '' V n a) (fun b ↦ Sum.inr '' W n b) z, ?_, ?_⟩
  · intro n z
    rcases z with a | b
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ (hV n a).1, ⟨a, (hV n a).2, rfl⟩⟩
    · exact ⟨IsOpenEmbedding.inr.isOpenMap _ (hW n b).1, ⟨b, (hW n b).2, rfl⟩⟩
  · intro z U hU
    rcases z with a | b
    · obtain ⟨n, hn⟩ := hVb a (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
      refine ⟨n, ?_⟩
      rintro (c | c) hc
      · obtain ⟨a', ha', h⟩ := hc
        have := Sum.inl_injective h
        subst this
        rintro _ ⟨u, hu, rfl⟩
        exact hn c ha' hu
      · obtain ⟨_, _, h⟩ := hc
        exact absurd h Sum.inr_ne_inl
    · obtain ⟨n, hn⟩ := hWb b (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
      refine ⟨n, ?_⟩
      rintro (c | c) hc
      · obtain ⟨_, _, h⟩ := hc
        exact absurd h Sum.inl_ne_inr
      · obtain ⟨b', hb', h⟩ := hc
        have := Sum.inr_injective h
        subst this
        rintro _ ⟨u, hu, rfl⟩
        exact hn c hb' hu

/-- A summand of a developable sum is developable. -/
theorem developable_left_of_sum [Develop.Developable (X ⊕ Y)] : Develop.Developable X :=
  Develop.embedding (Y := X ⊕ Y) (IsEmbedding.inl (X := X) (Y := Y))

/-- A summand of a developable sum is developable. -/
theorem developable_right_of_sum [Develop.Developable (X ⊕ Y)] : Develop.Developable Y :=
  Develop.embedding (Y := X ⊕ Y) (IsEmbedding.inr (X := X) (Y := Y))

/-- A disjoint sum is developable iff both summands are. -/
theorem developable_sum_iff :
    Develop.Developable (X ⊕ Y) ↔ Develop.Developable X ∧ Develop.Developable Y :=
  ⟨fun _ ↦ ⟨developable_left_of_sum (X := X) (Y := Y), developable_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ developable_sum⟩

/-- A disjoint sum is a Moore space iff both summands are. -/
theorem moore_sum_iff : Develop.Moore (X ⊕ Y) ↔ Develop.Moore X ∧ Develop.Moore Y := by
  constructor
  · rintro ⟨⟨hr, ht⟩, hd⟩
    obtain ⟨hrX, hrY⟩ := regularSpace_sum_iff.mp hr
    obtain ⟨htX, htY⟩ := t2Space_sum_iff.mp ht
    obtain ⟨hdX, hdY⟩ := developable_sum_iff.mp hd
    exact ⟨⟨⟨hrX, htX⟩, hdX⟩, ⟨⟨hrY, htY⟩, hdY⟩⟩
  · rintro ⟨⟨⟨hrX, htX⟩, hdX⟩, ⟨⟨hrY, htY⟩, hdY⟩⟩
    exact ⟨⟨regularSpace_sum_iff.mpr ⟨hrX, hrY⟩, t2Space_sum_iff.mpr ⟨htX, htY⟩⟩,
      developable_sum_iff.mpr ⟨hdX, hdY⟩⟩

end TopologyByExample.SatX2

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.SumWeakSeparationTransfers
section _Consolidated_011

/-!
# Transfer theorems for disjoint sums

For the disjoint sum `X ⊕ Y`:

* `X ⊕ Y` is `k₂`-Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is weak Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is developable (a Moore space) iff `X` and `Y` are;
* `X ⊕ Y` has open path components (every point has a path connected neighbourhood) iff `X` and
  `Y` do.

Also, a totally path disconnected space with a path connected neighbourhood of each point is
discrete.

The `k₂`-Hausdorff and weak Hausdorff statements are about maps from compact Hausdorff spaces
`K`; a map `K → X ⊕ Y` is split along the clopen sets of points sent to each summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Splitting maps into a sum -/

/-- A continuous map into a sum, restricted to a set sent into the left summand, corestricts to
that summand. -/
theorem exists_lift_left {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ x, f k = Sum.inl x) :
    ∃ fX : S → X, Continuous fX ∧ ∀ k : S, f k = Sum.inl (fX k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inl (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inl ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- A continuous map into a sum, restricted to a set sent into the right summand, corestricts to
that summand. -/
theorem exists_lift_right {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ y, f k = Sum.inr y) :
    ∃ fY : S → Y, Continuous fY ∧ ∀ k : S, f k = Sum.inr (fY k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inr (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inr ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- The set of points sent into the left summand is closed. -/
theorem isClosed_preimage_range_inl {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inl : X → X ⊕ Y)) :=
  isClopen_range_inl.isClosed.preimage hf

/-- The set of points sent into the right summand is closed. -/
theorem isClosed_preimage_range_inr {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inr : Y → X ⊕ Y)) :=
  isClopen_range_inr.isClosed.preimage hf

/-! ### `k₂`-Hausdorff -/

section SameUniverse

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

open CompactTests in
/-- The coincidence set of two maps that both land in the left summand on a closed set `S` is
closed in `S`, when the left summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_left [KTwoHausdorff X] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ x, f k = Sum.inl x)
    (hgS : ∀ k ∈ S, ∃ x, g k = Sum.inl x) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left hf S hfS
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := X) S fX gX hfX hgX
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fX k = gX k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inl_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inl hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- The coincidence set of two maps that both land in the right summand on a closed set `S` is
closed in `S`, when the right summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_right [KTwoHausdorff Y] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ y, f k = Sum.inr y)
    (hgS : ∀ k ∈ S, ∃ y, g k = Sum.inr y) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fY, hfY, hfe⟩ := exists_lift_right hf S hfS
  obtain ⟨gY, hgY, hge⟩ := exists_lift_right hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := Y) S fY gY hfY hgY
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fY k = gY k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inr_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inr hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- A disjoint sum of `k₂`-Hausdorff spaces is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_sum [KTwoHausdorff X] [KTwoHausdorff Y] : KTwoHausdorff (X ⊕ Y) := by
  constructor
  intro K _ _ _ f g hf hg
  have hc₁ : IsClosed (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl) :=
    (isClosed_preimage_range_inl hf).inter (isClosed_preimage_range_inl hg)
  have hc₂ : IsClosed (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr) :=
    (isClosed_preimage_range_inr hf).inter (isClosed_preimage_range_inr hg)
  have hZ : {x | f x = g x} =
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl)) ∪
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr)) := by
    ext k
    constructor
    · intro hk
      rcases hf' : f k with a | b
      · exact Or.inl ⟨hk, ⟨a, hf'.symm⟩, ⟨a, by rw [← hk, hf']⟩⟩
      · exact Or.inr ⟨hk, ⟨b, hf'.symm⟩, ⟨b, by rw [← hk, hf']⟩⟩
    · rintro (h | h) <;> exact h.1
  rw [hZ]
  refine IsClosed.union (isClosed_coincidence_left hf hg hc₁ ?_ ?_)
    (isClosed_coincidence_right hf hg hc₂ ?_ ?_)
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_left_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inl ∘ f) (Sum.inl ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hf) ((continuous_inl (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inl_injective.eq_iff]

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_right_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff Y := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inr ∘ f) (Sum.inr ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hf) ((continuous_inr (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inr_injective.eq_iff]

open CompactTests in
/-- A disjoint sum is `k₂`-Hausdorff iff both summands are. -/
theorem kTwoHausdorff_sum_iff :
    KTwoHausdorff (X ⊕ Y) ↔ KTwoHausdorff X ∧ KTwoHausdorff Y :=
  ⟨fun _ ↦ ⟨kTwoHausdorff_left_of_sum (X := X) (Y := Y),
      kTwoHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ kTwoHausdorff_sum⟩

/-! ### Weak Hausdorff -/

/-- A disjoint sum of weak Hausdorff spaces is weak Hausdorff. -/
theorem weakHausdorff_sum [WeakHausdorffSpace X] [WeakHausdorffSpace Y] :
    WeakHausdorffSpace (X ⊕ Y) := by
  constructor
  intro K _ _ _ g hg
  have hc₁ : IsClosed (g ⁻¹' range Sum.inl) := isClosed_preimage_range_inl hg
  have hc₂ : IsClosed (g ⁻¹' range Sum.inr) := isClosed_preimage_range_inr hg
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg (g ⁻¹' range Sum.inl) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  obtain ⟨gY, hgY, hge'⟩ := exists_lift_right hg (g ⁻¹' range Sum.inr) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  have : CompactSpace (g ⁻¹' range Sum.inl : Set K) :=
    isCompact_iff_compactSpace.mp hc₁.isCompact
  have : CompactSpace (g ⁻¹' range Sum.inr : Set K) :=
    isCompact_iff_compactSpace.mp hc₂.isCompact
  have h₁ := WeakHausdorffSpace.out _ gX hgX
  have h₂ := WeakHausdorffSpace.out _ gY hgY
  have hr : range g = Sum.inl '' range gX ∪ Sum.inr '' range gY := by
    ext z
    constructor
    · rintro ⟨k, rfl⟩
      rcases hk : g k with a | b
      · left
        have h1 : g k ∈ range (Sum.inl : X → X ⊕ Y) := ⟨a, hk.symm⟩
        refine ⟨gX ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge ⟨k, h1⟩]
        exact hk.symm ▸ rfl
      · right
        have h1 : g k ∈ range (Sum.inr : Y → X ⊕ Y) := ⟨b, hk.symm⟩
        refine ⟨gY ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge' ⟨k, h1⟩]
        exact hk.symm ▸ rfl
    · rintro (⟨a, ⟨k, rfl⟩, rfl⟩ | ⟨b, ⟨k, rfl⟩, rfl⟩)
      · exact ⟨k, hge k⟩
      · exact ⟨k, hge' k⟩
  rw [hr]
  exact (IsClosedEmbedding.inl.isClosedMap _ h₁).union (IsClosedEmbedding.inr.isClosedMap _ h₂)

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_left_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace X := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inl : X → X ⊕ Y) ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inl : X → X ⊕ Y) ⁻¹' range ((Sum.inl : X → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inl_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inl (X := X) (Y := Y))

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_right_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inr : Y → X ⊕ Y) ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' range ((Sum.inr : Y → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inr_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inr (X := X) (Y := Y))

/-- A disjoint sum is weak Hausdorff iff both summands are. -/
theorem weakHausdorff_sum_iff :
    WeakHausdorffSpace (X ⊕ Y) ↔ WeakHausdorffSpace X ∧ WeakHausdorffSpace Y :=
  ⟨fun _ ↦ ⟨weakHausdorff_left_of_sum (X := X) (Y := Y),
    weakHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ weakHausdorff_sum⟩

end SameUniverse

end TopologyByExample.SatX2

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SumKSpaceReflections
section _Consolidated_012

/-!
# Properties reflected to the summands of a disjoint sum

A summand of a disjoint sum is clopen. Several properties pass to a clopen summand:

* being a `k₁`-space (`CompactlyCoherentSpace`), and being a `k_{ω,1}`-space;
* having a σ-locally finite `k`-network;
* being locally orderable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Compact coherence -/

/-- If the trace of `A` on the preimage of a set `K'` of the sum is closed, then the trace of the
image of `A` on `K'` is closed. -/
theorem isClosed_trace_inl {K' : Set (X ⊕ Y)} {A : Set X}
    (hA : IsClosed ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) :
    IsClosed ((Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A)) := by
  set C : Set K' := (Subtype.val : K' → X ⊕ Y) ⁻¹' range Sum.inl with hC
  have hCc : IsClosed C := isClosed_preimage_range_inl continuous_subtypeVal
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left (X := X) (Y := Y)
    (continuous_subtypeVal : Continuous (Subtype.val : K' → X ⊕ Y)) C
    (fun k hk ↦ by obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  let θ : C → (Sum.inl ⁻¹' K' : Set X) := fun c ↦ ⟨fX c, by
    change Sum.inl (fX c) ∈ K'
    rw [← hfe c]; exact c.val.property⟩
  have hθ : Continuous θ := hfX.subtype_mk _
  have : (Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A) =
      Subtype.val '' (θ ⁻¹' ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) := by
    ext z
    constructor
    · rintro ⟨a, ha, haz⟩
      have hzC : z ∈ C := ⟨a, haz⟩
      refine ⟨⟨z, hzC⟩, ?_, rfl⟩
      have h1 := hfe ⟨z, hzC⟩
      have h2 : fX ⟨z, hzC⟩ = a := Sum.inl_injective (h1.symm.trans haz.symm)
      change fX ⟨z, hzC⟩ ∈ A
      rw [h2]; exact ha
    · rintro ⟨c, hc, rfl⟩
      refine ⟨fX c, hc, ?_⟩
      exact (hfe c).symm
  rw [this]
  exact hCc.isClosedEmbedding_subtypeVal.isClosedMap _ (hA.preimage hθ)

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_left_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K' hK'
    exact isClosed_trace_inl
      (hA _ ((IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage hK'))
  have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
  rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_left_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false X := by
  obtain ⟨K, hmono, hcomp, -, hcover, hcoh⟩ := CompactTests.KOmega.out (haus := false) (X := X ⊕ Y)
  refine ⟨fun n ↦ Sum.inl ⁻¹' K n, fun m n hmn ↦ preimage_mono (hmono hmn),
    fun n ↦ (IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage (hcomp n),
    fun h ↦ by simp at h, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    have : (Sum.inl x : X ⊕ Y) ∈ ⋃ n, K n := by rw [hcover]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp this
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro A hA
    have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) :=
      hcoh _ fun n ↦ isClosed_trace_inl (hA n)
    have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
    rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_right_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace Y := by
  have : CompactlyCoherentSpace (Y ⊕ X) :=
    (CompactTests.coherent_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact compactlyCoherent_left_of_sum (X := Y) (Y := X)

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_right_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false Y := by
  have : CompactTests.KOmega false (Y ⊕ X) :=
    (CompactTests.omega_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact kOmega_left_of_sum (X := Y) (Y := X)

/-! ### Local orderability -/

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_left_of_sum [h : LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, o, ho⟩ := h.out (Sum.inl x)
  let : LinearOrder U := o
  have : OrderTopology U := ho
  let p : U := ⟨Sum.inl x, mem_of_mem_nhds hU⟩
  let W : Set U := Subtype.val ⁻¹' range Sum.inl
  have hW : IsOpen W := isOpen_range_inl.preimage continuous_subtypeVal
  have hpW : p ∈ W := ⟨x, rfl⟩
  let C : Set U := ordConnectedComponent W p
  have hCp : C ∈ 𝓝 p := ordConnectedComponent_mem_nhds.2 (hW.mem_nhds hpW)
  have hCW : C ⊆ W := ordConnectedComponent_subset
  let S : Set (X ⊕ Y) := Subtype.val '' C
  have hS : S ∈ 𝓝 (Sum.inl x) := by
    obtain ⟨u, hu, huC⟩ := (mem_nhds_subtype _ p C).mp hCp
    refine mem_of_superset (inter_mem hu hU) ?_
    rintro z ⟨hz1, hz2⟩
    exact ⟨⟨z, hz2⟩, huC hz1, rfl⟩
  have hSr : S ⊆ range Sum.inl := by
    rintro _ ⟨c, hc, rfl⟩
    exact hCW hc
  refine ⟨Sum.inl ⁻¹' S, continuous_inl.continuousAt.preimage_mem_nhds hS, ?_⟩
  have himg : Sum.inl '' (Sum.inl ⁻¹' S) = S := image_preimage_eq_of_subset hSr
  let e : ↥(Sum.inl ⁻¹' S : Set X) ≃ₜ ↥C :=
    (((IsEmbedding.inl (X := X) (Y := Y)).homeomorphImage _).trans
      (Homeomorph.setCongr himg)).trans
      ((IsEmbedding.subtypeVal (p := fun u : (X ⊕ Y) ↦ u ∈ U)).homeomorphImage C).symm
  exact (Homeomorph.linearlyOrderable_iff e).mpr ⟨inferInstance, inferInstance⟩

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_right_of_sum [LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace Y := by
  have : LocallyOrderableSpace (Y ⊕ X) :=
    (Homeomorph.locallyOrderableSpace_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact locallyOrderable_left_of_sum (X := Y) (Y := X)

/-! ### σ-locally finite `k`-networks -/

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_left_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork X :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_right_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork Y :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing

end TopologyByExample.SatX2

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.TriageBatch11Theorems
section _Consolidated_013

/-!
# Triage batch 11 theorems

Formalizations resolving binary operator transfer candidates from open-problem triage batch 11:

* `TopologyByExample.sum_pSpace_reflects_left` and
  `TopologyByExample.sum_pSpace_reflects_right`: disjoint sum unconditionally reflects being a
  P-space to both summands.
* `TopologyByExample.wedge_baireSpace`: the closed-point wedge sum preserves being a Baire space.
* `TopologyByExample.wedge_countableExtent`: the closed-point wedge sum preserves countable extent.
* `TopologyByExample.wedge_closedDiscreteContinuum_reflects`: the closed-point wedge sum reflects
  having a closed discrete subset of cardinality at least `𝔠` to at least one summand.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

/-! ### Disjoint sum `P`-space reflection -/

/-- Disjoint sum unconditionally reflects being a P-space to the left summand. -/
theorem sum_pSpace_reflects_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (h : PSpace (X ⊕ Y)) : PSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨S, hSo, hSc, rfl⟩ := hs
  have hG : IsGδ (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) := by
    have heq : (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) =
        (range (Sum.inl : X → X ⊕ Y)) ∩ ⋂ U ∈ S, (Sum.inl '' U) := by
      ext z
      cases z with
      | inl x => simp [Sum.inl_injective.mem_set_image]
      | inr y => simp
    rw [heq]
    refine IsOpenEmbedding.inl.isOpen_range.isGδ.inter ?_
    exact IsGδ.biInter hSc fun U hUS ↦ (IsOpenEmbedding.inl.isOpenMap U (hSo U hUS)).isGδ
  have hopen : IsOpen (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) := h.isOpen_of_isGδ _ hG
  have hpre : Sum.inl ⁻¹' (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) = ⋂₀ S :=
    Sum.inl_injective.preimage_image _
  exact hpre ▸ hopen.preimage continuous_inl

/-- Disjoint sum unconditionally reflects being a P-space to the right summand. -/
theorem sum_pSpace_reflects_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (h : PSpace (X ⊕ Y)) : PSpace Y := by
  have h' : PSpace (Y ⊕ X) :=
    (TopologyByExample.Homeomorph.pSpace_iff (Homeomorph.sumComm X Y)).1 h
  exact sum_pSpace_reflects_left (X := Y) (Y := X) h'

/-! ### Closed-point wedge transfers -/

private theorem wedgeAt_baireSpace {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y))
    [BaireSpace X] [BaireSpace Y] : BaireSpace (WedgeAt X Y x₀ y₀) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo hVne
  let L : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inl '' ({x₀}ᶜ : Set X)
  let R : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inr '' ({y₀}ᶜ : Set Y)
  have hL_open_map : ∀ W : Set X, IsOpen W → x₀ ∉ W → IsOpen (WedgeAt.inl '' W :
      Set (WedgeAt X Y x₀ y₀)) := by
    intro W hWo hxW
    rw [WedgeAt.isOpen_iff]
    refine ⟨by simpa [WedgeAt.inl_injective.preimage_image] using hWo, ?_⟩
    simp [WedgeAt.inr_preimage_image_inl, hxW]
  have hR_open_map : ∀ W : Set Y, IsOpen W → y₀ ∉ W → IsOpen (WedgeAt.inr '' W :
      Set (WedgeAt X Y x₀ y₀)) := by
    intro W hWo hyW
    rw [WedgeAt.isOpen_iff]
    refine ⟨?_, by simpa [WedgeAt.inr_injective.preimage_image] using hWo⟩
    have hpre : WedgeAt.inl ⁻¹' (WedgeAt.inr '' W : Set (WedgeAt X Y x₀ y₀)) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y hyW' hxy
      have ⟨_, hy0⟩ := WedgeAt.inl_eq_inr_iff.1 hxy.symm
      exact hyW (hy0 ▸ hyW')
    rw [hpre]
    exact isOpen_empty
  by_cases hVL : (V ∩ L).Nonempty
  · have hopen_n : ∀ n, IsOpen ((WedgeAt.inl ⁻¹' U n) ∩ ({x₀}ᶜ : Set X)) := fun n ↦
      ((hUo n).preimage WedgeAt.continuous_inl).inter hx₀.isOpen_compl
    have hdense_n : ∀ n, Dense ((WedgeAt.inl ⁻¹' U n) ∩ ({x₀}ᶜ : Set X) ∪ {x₀}) := by
      intro n
      rw [dense_iff_inter_open]
      intro W hWo hWne
      by_cases hxW : x₀ ∈ W
      · exact ⟨x₀, hxW, Or.inr rfl⟩
      · have hW' : IsOpen (WedgeAt.inl '' W : Set (WedgeAt X Y x₀ y₀)) := hL_open_map W hWo hxW
        obtain ⟨z, ⟨x, hxW', rfl⟩, hzU⟩ :=
          (dense_iff_inter_open.1 (hUd n)) _ hW' (hWne.image _)
        exact ⟨x, hxW', Or.inl ⟨hzU, fun h ↦ hxW (h ▸ hxW')⟩⟩
    have hopen_n' : ∀ n, IsOpen (WedgeAt.inl ⁻¹' U n ∪ {x₀}) ∨ True := fun _ ↦ Or.inr trivial
    -- Apply Baire property directly on the open subspace `{x₀}ᶜ ⊆ X`
    have : BaireSpace ({x₀}ᶜ : Set X) := hx₀.isOpen_compl.baireSpace
    let fL : ({x₀}ᶜ : Set X) → WedgeAt X Y x₀ y₀ := fun x ↦ WedgeAt.inl x.val
    have hfL_cont : Continuous fL := WedgeAt.continuous_inl.comp continuous_subtypeVal
    have hfL_open : ∀ W : Set ({x₀}ᶜ : Set X), IsOpen W → IsOpen (fL '' W) := by
      intro W hWo
      obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.1 hWo
      have hsub_eq : fL '' (Subtype.val ⁻¹' W₀) = WedgeAt.inl '' (W₀ ∩ {x₀}ᶜ) := by
        ext z
        simp only [mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
          Subtype.exists, fL]
        tauto
      rw [hsub_eq]
      exact hL_open_map (W₀ ∩ {x₀}ᶜ) (hW₀o.inter hx₀.isOpen_compl) (fun h ↦ h.2 rfl)
    have hpre_open : ∀ n, IsOpen (fL ⁻¹' U n) := fun n ↦ (hUo n).preimage hfL_cont
    have hpre_dense : ∀ n, Dense (fL ⁻¹' U n) := by
      intro n
      rw [dense_iff_inter_open]
      intro W hWo hWne
      obtain ⟨z, ⟨x, hxW, rfl⟩, hzU⟩ :=
        (dense_iff_inter_open.1 (hUd n)) _ (hfL_open W hWo) (hWne.image _)
      exact ⟨x, hxW, hzU⟩
    have hd := dense_iInter_of_isOpen hpre_open hpre_dense
    have hVpre_ne : (fL ⁻¹' V).Nonempty := by
      obtain ⟨_, hv, x, hx0, rfl⟩ := hVL
      exact ⟨⟨x, hx0⟩, hv⟩
    obtain ⟨x, hxV, hxU⟩ := (dense_iff_inter_open.1 hd) _ (hVo.preimage hfL_cont) hVpre_ne
    exact ⟨fL x, hxV, by simpa using hxU⟩
  · by_cases hVR : (V ∩ R).Nonempty
    · have : BaireSpace ({y₀}ᶜ : Set Y) := hy₀.isOpen_compl.baireSpace
      let fR : ({y₀}ᶜ : Set Y) → WedgeAt X Y x₀ y₀ := fun y ↦ WedgeAt.inr y.val
      have hfR_cont : Continuous fR := WedgeAt.continuous_inr.comp continuous_subtypeVal
      have hfR_open : ∀ W : Set ({y₀}ᶜ : Set Y), IsOpen W → IsOpen (fR '' W) := by
        intro W hWo
        obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.1 hWo
        have hsub_eq : fR '' (Subtype.val ⁻¹' W₀) = WedgeAt.inr '' (W₀ ∩ {y₀}ᶜ) := by
          ext z
          simp only [mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
            Subtype.exists, fR]
          tauto
        rw [hsub_eq]
        exact hR_open_map (W₀ ∩ {y₀}ᶜ) (hW₀o.inter hy₀.isOpen_compl) (fun h ↦ h.2 rfl)
      have hpre_open : ∀ n, IsOpen (fR ⁻¹' U n) := fun n ↦ (hUo n).preimage hfR_cont
      have hpre_dense : ∀ n, Dense (fR ⁻¹' U n) := by
        intro n
        rw [dense_iff_inter_open]
        intro W hWo hWne
        obtain ⟨z, ⟨y, hyW, rfl⟩, hzU⟩ :=
          (dense_iff_inter_open.1 (hUd n)) _ (hfR_open W hWo) (hWne.image _)
        exact ⟨y, hyW, hzU⟩
      have hd := dense_iInter_of_isOpen hpre_open hpre_dense
      have hVpre_ne : (fR ⁻¹' V).Nonempty := by
        obtain ⟨_, hv, y, hy0, rfl⟩ := hVR
        exact ⟨⟨y, hy0⟩, hv⟩
      obtain ⟨y, hyV, hyU⟩ := (dense_iff_inter_open.1 hd) _ (hVo.preimage hfR_cont) hVpre_ne
      exact ⟨fR y, hyV, by simpa using hyU⟩
    · have hVeq : V = {WedgeAt.glue} := by
        ext z
        cases z with
        | glue =>
          simp only [mem_singleton_iff, iff_true]
          obtain ⟨w, hw⟩ := hVne
          cases w with
          | glue => exact hw
          | left x =>
            exact (hVL ⟨WedgeAt.left x, hw, x.val, x.property, WedgeAt.inl_of_ne x.property⟩).elim
          | right y =>
            exact (hVR ⟨WedgeAt.right y, hw, y.val, y.property, WedgeAt.inr_of_ne y.property⟩).elim
        | left x =>
          simp only [mem_singleton_iff, reduceCtorEq, iff_false]
          intro hx
          exact hVL ⟨WedgeAt.left x, hx, x.val, x.property, WedgeAt.inl_of_ne x.property⟩
        | right y =>
          simp only [mem_singleton_iff, reduceCtorEq, iff_false]
          intro hy
          exact hVR ⟨WedgeAt.right y, hy, y.val, y.property, WedgeAt.inr_of_ne y.property⟩
      have hglue : ∀ n, (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈ U n := by
        intro n
        obtain ⟨z, hzV, hzU⟩ := (dense_iff_inter_open.1 (hUd n)) V hVo hVne
        rw [hVeq, mem_singleton_iff] at hzV
        exact hzV ▸ hzU
      exact ⟨WedgeAt.glue, hVeq ▸ rfl, mem_iInter.2 hglue⟩

/-- The closed-point wedge sum unconditionally preserves being a Baire space. -/
theorem wedge_baireSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : BaireSpace X) (hY : BaireSpace Y) : BaireSpace (ClosedPointWedge X Y) := by
  let _ := hX
  let _ := hY
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    have hb : BaireSpace (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) :=
      wedgeAt_baireSpace (ClosedPointWedge.isClosed_canonicalBasepoint h.1)
        (ClosedPointWedge.isClosed_canonicalBasepoint h.2)
    exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.baireSpace
  · refine ⟨fun U hUo hUd ↦ ?_⟩
    rw [dense_iff_inter_open]
    intro V hVo ⟨w, hwV⟩
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    have hwU : ∀ n, w ∈ U n := fun n ↦ by
      obtain ⟨z, _, hzU⟩ := (dense_iff_inter_open.1 (hUd n)) V hVo ⟨w, hwV⟩
      exact Subsingleton.elim z w ▸ hzU
    exact ⟨w, hwV, mem_iInter.2 hwU⟩

/-- The closed-point wedge sum unconditionally preserves countable extent. -/
theorem wedge_countableExtent {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hY : ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set (ClosedPointWedge X Y), ¬ s.Countable → ∃ z, AccPt z (𝓟 s) := by
  intro s hs
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
    let s' : Set (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) := e '' s
    have hs' : ¬ s'.Countable := fun hc ↦ hs (hc.preimage e.injective |> fun h1 ↦
      h1.mono (subset_preimage_image e s))
    have hcov : s' ⊆ WedgeAt.inl '' (WedgeAt.inl ⁻¹' s') ∪
        WedgeAt.inr '' (WedgeAt.inr ⁻¹' s') := by
      intro z hz
      have h1 : z ∈ Set.univ := trivial
      rw [← WedgeAt.range_inl_union_range_inr] at h1
      rcases h1 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact Or.inl ⟨x, hz, rfl⟩
      · exact Or.inr ⟨y, hz, rfl⟩
    have hor : ¬ (WedgeAt.inl ⁻¹' s').Countable ∨ ¬ (WedgeAt.inr ⁻¹' s').Countable := by
      by_contra hboth
      push Not at hboth
      exact hs' (((hboth.1.image _).union (hboth.2.image _)).mono hcov)
    rcases hor with hL | hR
    · obtain ⟨x, hx⟩ := hX _ hL
      refine ⟨e.symm (WedgeAt.inl x), ?_⟩
      rw [accPt_iff_nhds] at hx ⊢
      intro U hU
      have hU' : (e.symm ∘ WedgeAt.inl) ⁻¹' U ∈ 𝓝 x :=
        (e.symm.continuous.comp WedgeAt.continuous_inl).continuousAt.preimage_mem_nhds hU
      obtain ⟨x', ⟨hx'U, hx's⟩, hx'ne⟩ := hx _ hU'
      have hmem : e.symm (WedgeAt.inl x') ∈ s := by
        obtain ⟨z, hzs, hz⟩ := hx's
        simpa [← hz] using hzs
      refine ⟨e.symm (WedgeAt.inl x'), ⟨hx'U, hmem⟩, fun heq ↦ ?_⟩
      exact hx'ne (WedgeAt.inl_injective (e.symm.injective heq))
    · obtain ⟨y, hy⟩ := hY _ hR
      refine ⟨e.symm (WedgeAt.inr y), ?_⟩
      rw [accPt_iff_nhds] at hy ⊢
      intro U hU
      have hU' : (e.symm ∘ WedgeAt.inr) ⁻¹' U ∈ 𝓝 y :=
        (e.symm.continuous.comp WedgeAt.continuous_inr).continuousAt.preimage_mem_nhds hU
      obtain ⟨y', ⟨hy'U, hy's⟩, hy'ne⟩ := hy _ hU'
      have hmem : e.symm (WedgeAt.inr y') ∈ s := by
        obtain ⟨z, hzs, hz⟩ := hy's
        simpa [← hz] using hzs
      refine ⟨e.symm (WedgeAt.inr y'), ⟨hy'U, hmem⟩, fun heq ↦ ?_⟩
      exact hy'ne (WedgeAt.inr_injective (e.symm.injective heq))
  · exfalso
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    exact hs (Set.to_countable s)

/-- The closed-point wedge sum unconditionally reflects having a closed discrete subset of
cardinality at least `𝔠` to at least one summand. -/
theorem wedge_closedDiscreteContinuum_reflects {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hW : ∃ s : Set (ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ∨
      (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) := by
  obtain ⟨s, hscl, hsdisc, hscard⟩ := hW
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
    let s' : Set (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) := e '' s
    have hs'cl : IsClosed s' := e.isClosedMap s hscl
    have hs'disc : IsDiscrete s' := by
      rw [isDiscrete_iff_discreteTopology] at hsdisc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro z
      let f : ↥s' → ↥s := fun w ↦ ⟨e.symm w.val, by
        obtain ⟨a, ha, hwa⟩ := w.property
        simpa [← hwa] using ha⟩
      have hfc : Continuous f := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f z} : Set s) := isOpen_discrete _
      have hpre : f ⁻¹' {f z} = {z} := by
        ext w
        simp [f, Subtype.ext_iff]
      exact hpre ▸ hopen.preimage hfc
    have hs'card : (Cardinal.continuum : Cardinal.{max u v}) ≤ #s' := by
      rwa [Cardinal.mk_image_eq e.injective]
    let sL : Set X := WedgeAt.inl ⁻¹' s'
    let sR : Set Y := WedgeAt.inr ⁻¹' s'
    have hcov : s' ⊆ WedgeAt.inl '' sL ∪ WedgeAt.inr '' sR := by
      intro z hz
      have h1 : z ∈ Set.univ := trivial
      rw [← WedgeAt.range_inl_union_range_inr] at h1
      rcases h1 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact Or.inl ⟨x, hz, rfl⟩
      · exact Or.inr ⟨y, hz, rfl⟩
    have hcard_or : (Cardinal.continuum : Cardinal.{u}) ≤ #sL ∨
        (Cardinal.continuum : Cardinal.{v}) ≤ #sR := by
      by_contra hlt
      push Not at hlt
      have hL_lift : Cardinal.lift.{v, u} #sL < (Cardinal.continuum : Cardinal.{max u v}) := by
        simpa [Cardinal.lift_continuum] using (Cardinal.lift_lt.{u, v} (a := #sL) (b := 𝔠)).2 hlt.1
      have hR_lift : Cardinal.lift.{u, v} #sR < (Cardinal.continuum : Cardinal.{max u v}) := by
        simpa [Cardinal.lift_continuum] using (Cardinal.lift_lt.{v, u} (a := #sR) (b := 𝔠)).2 hlt.2
      have hle : #s' ≤ Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR := by
        let W := WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
          (ClosedPointWedge.canonicalBasepoint h.2)
        have hL_eq : #(WedgeAt.inl '' sL : Set W) = Cardinal.lift.{v, u} #sL := by
          rw [← Cardinal.mk_uLift]
          exact Cardinal.mk_congr
            ((Equiv.Set.image _ sL WedgeAt.inl_injective).symm.trans Equiv.ulift.symm)
        have hR_eq : #(WedgeAt.inr '' sR : Set W) = Cardinal.lift.{u, v} #sR := by
          rw [← Cardinal.mk_uLift]
          exact Cardinal.mk_congr
            ((Equiv.Set.image _ sR WedgeAt.inr_injective).symm.trans Equiv.ulift.symm)
        calc #s' ≤ #(WedgeAt.inl '' sL ∪ WedgeAt.inr '' sR : Set W) :=
              Cardinal.mk_le_mk_of_subset hcov
          _ ≤ #(WedgeAt.inl '' sL : Set W) + #(WedgeAt.inr '' sR : Set W) :=
              Cardinal.mk_union_le _ _
          _ = Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR := by rw [hL_eq, hR_eq]
      have hsum : Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR <
          (Cardinal.continuum : Cardinal.{max u v}) :=
        Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hL_lift hR_lift
      exact not_lt_of_ge (hs'card.trans hle) hsum
    rcases hcard_or with hL | hR
    · refine Or.inl ⟨sL, hs'cl.preimage WedgeAt.continuous_inl, ?_, hL⟩
      rw [isDiscrete_iff_discreteTopology] at hs'disc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro x
      let f : ↥sL → ↥s' := fun w ↦ ⟨WedgeAt.inl w.val, w.property⟩
      have hfc : Continuous f := (WedgeAt.continuous_inl.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f x} : Set s') := isOpen_discrete _
      have hpre : f ⁻¹' {f x} = {x} := by
        ext w
        simp [f, Subtype.ext_iff, WedgeAt.inl_injective.eq_iff]
      exact hpre ▸ hopen.preimage hfc
    · refine Or.inr ⟨sR, hs'cl.preimage WedgeAt.continuous_inr, ?_, hR⟩
      rw [isDiscrete_iff_discreteTopology] at hs'disc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro y
      let f : ↥sR → ↥s' := fun w ↦ ⟨WedgeAt.inr w.val, w.property⟩
      have hfc : Continuous f := (WedgeAt.continuous_inr.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f y} : Set s') := isOpen_discrete _
      have hpre : f ⁻¹' {f y} = {y} := by
        ext w
        simp [f, Subtype.ext_iff, WedgeAt.inr_injective.eq_iff]
      exact hpre ▸ hopen.preimage hfc
  · exfalso
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    have hle : #s ≤ 1 :=
      Cardinal.mk_le_one_iff_set_subsingleton.2 Set.subsingleton_of_subsingleton
    have h1lt : (1 : Cardinal.{max u v}) < Cardinal.continuum.{max u v} :=
      lt_of_lt_of_le (by simp [Cardinal.one_lt_aleph0]) Cardinal.aleph0_le_continuum
    exact not_lt_of_ge (hscard.trans hle) h1lt

end TopologyByExample

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.WeakConvergenceSum
section _Consolidated_014

/-!
# Sequential separation properties of disjoint sums

A sequence tending to a point in either summand is eventually in that summand.
This suffices to test sequential discreteness and uniqueness of limits separately
in the two summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_sequence {f : X → Y} (hf : IsOpenEmbedding f)
    {u : ℕ → Y} {x : X} (h : Tendsto u atTop (𝓝 (f x))) :
    ∃ v : ℕ → X, Tendsto v atTop (𝓝 x) ∧ (f ∘ v) =ᶠ[atTop] u := by
  have : Nonempty X := ⟨x⟩
  have heq : (f ∘ (invFun f ∘ u)) =ᶠ[atTop] u :=
    (h.eventually (hf.isOpen_range.eventually_mem (mem_range_self x))).mono
      fun _ hn ↦ invFun_eq hn
  exact ⟨_, hf.toIsEmbedding.tendsto_nhds_iff.2 (h.congr' heq.symm), heq⟩

private theorem eq_of_clopen_limit [UniqueSequentialLimitsSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (hc : IsClosed (range f))
    {u : ℕ → Y} {x : X} {y : Y} (hx : Tendsto u atTop (𝓝 (f x)))
    (hy : Tendsto u atTop (𝓝 y)) : f x = y := by
  obtain ⟨v, hv, heq⟩ := lift_sequence hf hx
  have ht := hy.congr' heq.symm
  obtain ⟨z, rfl⟩ := hc.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self (v n))
  exact congrArg f (UniqueSequentialLimitsSpace.eq_of_tendsto hv
    (hf.toIsEmbedding.tendsto_nhds_iff.2 ht))

private theorem unique_of_injection [UniqueSequentialLimitsSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {_ x y} hx hy := hi (UniqueSequentialLimitsSpace.eq_of_tendsto
    ((hf.tendsto x).comp hx) ((hf.tendsto y).comp hy))

/-- A disjoint sum has unique sequential limits exactly when both summands do. -/
theorem uniqueSequentialLimitsSpace_sum_iff :
    UniqueSequentialLimitsSpace (X ⊕ Y) ↔
      UniqueSequentialLimitsSpace X ∧ UniqueSequentialLimitsSpace Y := by
  constructor
  · intro h
    exact ⟨unique_of_injection (continuous_inl (Y := Y)) Sum.inl_injective,
      unique_of_injection (continuous_inr (X := X)) Sum.inr_injective⟩
  · rintro ⟨_, _⟩
    refine ⟨fun {u x y} hx hy ↦ ?_⟩
    cases x with
    | inl x => exact eq_of_clopen_limit .inl isClosed_range_inl hx hy
    | inr x => exact eq_of_clopen_limit .inr isClosed_range_inr hx hy

private theorem eventually_eq_of_open_limit [SequentiallyDiscreteSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) {u : ℕ → Y} {x : X}
    (hx : Tendsto u atTop (𝓝 (f x))) : ∀ᶠ n in atTop, u n = f x := by
  obtain ⟨v, hv, heq⟩ := lift_sequence hf hx
  filter_upwards [heq, SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x hv] with n hn hx
  exact hn.symm.trans (congrArg f hx)

private theorem sequentiallyDiscrete_of_injection [SequentiallyDiscreteSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hx :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ u) (f x)
      ((hf.tendsto x).comp hx)).mono fun _ hn ↦ hi hn

/-- A disjoint sum is sequentially discrete exactly when both summands are. -/
theorem sequentiallyDiscreteSpace_sum_iff :
    SequentiallyDiscreteSpace (X ⊕ Y) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace Y := by
  constructor
  · intro h
    exact ⟨sequentiallyDiscrete_of_injection (continuous_inl (Y := Y)) Sum.inl_injective,
      sequentiallyDiscrete_of_injection (continuous_inr (X := X)) Sum.inr_injective⟩
  · rintro ⟨_, _⟩
    refine ⟨fun u x hx ↦ ?_⟩
    cases x with
    | inl x => exact eventually_eq_of_open_limit .inl hx
    | inr x => exact eventually_eq_of_open_limit .inr hx

end TopologyByExample

end
end _Consolidated_014
