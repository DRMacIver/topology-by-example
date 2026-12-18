/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreCuts
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.ProjectionMeagreWeak
import all TopologyByExample.Theorems.ProjectionMeagreCuts
import all TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Spaces.RigidDendrite
import all TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Theorems.ProjectionMeagreRigid

/-!
# Sequences in the weak trees

Every convergent sequence is bounded in a stage. In particular every sequence
tending to the root is eventually on the spine, although the complement of
the spine is dense. At any point there is a single stage that eventually
contains every convergent sequence with that limit. This gives the first
α-property, even in a product with a first-countable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction

/-- The root witnesses failure of the Fréchet–Urysohn property. -/
theorem not_frechet (b : Bool) : ¬ FrechetUrysohnSpace (Tree b) := by
  intro _
  have h0 : root b ∈ closure {y : Tree b | y.val ∉ initial 0} :=
    mem_closure_iff.mpr fun U hu hx ↦ escape 0 hu ⟨_, hx⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h0
  obtain ⟨n, hn⟩ := bounded ht.isCompact_insert_range
  obtain ⟨r, hr, h⟩ := root_bound b n
  have hf := (continuous_coord 0).comp (continuous_val (b := b))
  have hh : ∀ᶠ m in atTop, coord (u m).val 0 < r :=
    ((hf.tendsto _).comp ht).eventually (gt_mem_nhds (show coord (root b).val 0 < r from hr))
  obtain ⟨m, hm⟩ := hh.exists
  exact hu m (h _ (hn (mem_insert_of_mem _ (mem_range_self m))) hm)

private theorem branch_injective : Function.Injective branchPoint := by
  intro k l h
  have he : MeagreTree.branch k = MeagreTree.branch l := Subtype.ext h
  have hk := MeagreTree.separates_branch k
  have hl := MeagreTree.separates_branch l
  rw [he] at hk
  rw [← he] at hl
  obtain ⟨U, -, -, -, hu, -, hu'⟩ := branchPoint_complement_partition l
  obtain ⟨V, -, -, -, hv, -, hv'⟩ := branchPoint_complement_partition k
  have hkl := hk.le U hu hu'
  have hlk := hl.le V hv hv'
  omega

private theorem branches_bounded (x : RigidDendrite) :
    ∃ n, ∀ e, n < e → branchPoint (branchOf e) ≠ x := by
  by_cases h : x ∈ range branchPoint
  · obtain ⟨k, rfl⟩ := h
    refine ⟨1 + tri k + k, fun e he heq ↦ ?_⟩
    have hl := childIdx_lt e
    have hh : 1 + tri (branchOf e) + childIdx e = e := childEdge_decode (by omega)
    rw [branch_injective heq] at hl hh
    omega
  exact ⟨0, fun e _ he ↦ h ⟨_, he⟩⟩

private theorem local_stage {b : Bool} (x : Tree b) :
    ∃ n, x ∈ piece b n ∧ ∀ m, ∃ U ∈ 𝓝 x, U ∩ piece b m ⊆ piece b n := by
  cases b
  · obtain ⟨k, hk⟩ := branches_bounded x.val
    obtain ⟨l, hl⟩ := x.mem
    let n := max k l
    have hx : x.val ∈ initial n := initial_mono (le_max_right k l) hl
    refine ⟨n, hx, fun m ↦ ?_⟩
    let V := (branchPoint ∘ branchOf) '' Ioc n m
    have hv : IsClosed V := ((finite_Ioc n m).image _).isClosed
    have hn : trunc (n + 1) x.val ∈ Vᶜ := by
      rw [trunc_eq hx]
      rintro ⟨e, he, he'⟩
      exact hk e ((le_max_left k l).trans_lt he.1) he'
    refine ⟨_, (hv.isOpen_compl.preimage
      ((continuous_trunc (n + 1)).comp continuous_val)).mem_nhds hn, ?_⟩
    rintro y ⟨hy, hym⟩
    by_contra hs
    obtain ⟨e, he, hp, heq⟩ := omitted (show y.val ∉ initial n from hs)
    have hem : e ≤ m := le_of_not_gt fun h ↦ hp.ne' (hym e h)
    exact hy ⟨e, ⟨he, hem⟩, (heq.trans (zero_is_branch (by omega))).symm⟩
  have hf := (continuous_coord 0).comp (continuous_val (b := true))
  by_cases he : x = root true
  · subst x
    refine ⟨0, spine_sub true 0 (initial_root _), fun m ↦ ?_⟩
    obtain ⟨r, hr, h⟩ := root_bound true m
    exact ⟨_, (isOpen_lt hf (continuous_const (y := r))).mem_nhds hr,
      fun y hy ↦ spine_sub true 0 (h y.val hy.2 hy.1)⟩
  obtain ⟨n, hn⟩ := cutoff_small (coord_zero_pos_of_ne_root
    (x := x.val) (fun h ↦ he (Tree.ext h)))
  exact ⟨n, Or.inr hn.le, fun _ ↦
    ⟨_, (isOpen_lt (continuous_const (y := cutoff n)) hf).mem_nhds hn,
      fun _ hy ↦ Or.inr (le_of_lt hy.1)⟩⟩

private theorem compact_converges {X : Type} [TopologicalSpace X] {x : X} {s : Set X}
    (h : Alpha.Converges x s) : IsCompact (insert x s) := by
  have ht : Tendsto (Subtype.val : s → X) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((h U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using ht.isCompact_insert_range_of_cofinite

/-- Convergent sets can be amalgamated by cutting each in a common stage. -/
theorem alpha (b : Bool) (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] :
    Alpha.Space .one (Y × Tree b) := by
  constructor
  intro x s hs _
  obtain ⟨n, hn, h⟩ := local_stage x.2
  let K := (univ : Set Y) ×ˢ piece b n
  have hx : x ∈ K := ⟨trivial, hn⟩
  have := RigidDendrite.secondCountableTopology
  have := (pieceEmbedding b n).isEmbedding.secondCountableTopology
  have : FirstCountableTopology K := (Homeomorph.Set.prod _ _).isEmbedding.firstCountableTopology
  have : (𝓝[K] x).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal hx]
    infer_instance
  have hfin (j : ℕ) : (s j \ K).Finite := by
    obtain ⟨m, hm⟩ := bounded ((compact_converges (hs j).2.2).image continuous_snd)
    obtain ⟨U, hu, hu'⟩ := h m
    refine ((hs j).2.2 _ (continuous_snd.continuousAt.preimage_mem_nhds hu)).subset ?_
    exact fun y hy ↦ ⟨hy.1, fun hy' ↦ hy.2 ⟨trivial, hu' ⟨hy',
      hm ⟨y, mem_insert_of_mem _ hy.1, rfl⟩⟩⟩⟩
  obtain ⟨U, hu⟩ := (𝓝[K] x).exists_antitone_basis
  let A := ⋃ j, s j ∩ U j
  have ha : A ⊆ ⋃ j, s j := iUnion_mono fun _ ↦ inter_subset_left
  have hcap (j : ℕ) : (s j \ A).Finite := by
    obtain ⟨V, hv, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hu.mem j)
    refine (((hs j).2.2 V hv).union (hfin j)).subset fun z hz ↦ ?_
    by_cases hz' : z ∈ K
    · exact Or.inl ⟨hz.1, fun h' ↦ hz.2 (mem_iUnion.mpr ⟨j, hz.1, hsub ⟨h', hz'⟩⟩)⟩
    exact Or.inr ⟨hz.1, hz'⟩
  refine ⟨A, ha, (countable_iUnion fun j ↦ (hs j).1).mono ha,
    ((hs 0).2.1.sdiff (hcap 0)).mono (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩),
    ?_, hcap⟩
  intro V hv
  obtain ⟨N, hN⟩ := hu.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hv)
  refine ((finite_Iio N).biUnion (t := fun j ↦ s j \ V) fun j _ ↦
    (hs j).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨j, hzj, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge (fun h ↦ hzv (hN (hu.antitone h hzu))), hzj, hzv⟩

end TopologyByExample.IndependentProjection.WeakTree
