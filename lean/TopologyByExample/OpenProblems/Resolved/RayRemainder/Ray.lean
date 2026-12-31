/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.RayRemainder.Loops
import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.UniversalSpaces

/-!
# Continua as images of the remainder of the half-line

For the weight bound ℵ₁, concatenate the approximating loops on the intervals
between consecutive natural numbers. After extending to the Čech-Stone
compactification, the image of the remainder is the intersection of the closures
of the images of the tails. The finite projection estimates identify that
intersection with the given continuum. Under CH the weight bound holds for
every continuous Hausdorff image of ℕ⁎.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.RayRemainder

local notation "H" => Subtype (fun x : ℝ ↦ 0 ≤ x)

variable {ι X : Type}

private def block (n : ℕ) : Set H :=
  Subtype.val ⁻¹' Icc (n : ℝ) (n + 1)

private def tailSet (n : ℕ) : Set H :=
  Subtype.val ⁻¹' Ici (n : ℝ)

private theorem floor_mem (x : H) : x ∈ block ⌊x.val⌋₊ :=
  ⟨Nat.floor_le x.property, (Nat.lt_floor_add_one _).le⟩

private theorem finite_blocks : LocallyFinite block := by
  intro x
  obtain ⟨m, hm⟩ := exists_nat_gt x.val
  refine ⟨Subtype.val ⁻¹' Iio (m : ℝ), (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hm,
    (finite_Iio m).subset ?_⟩
  rintro n ⟨y, hyn, hym⟩
  exact_mod_cast (show (n : ℝ) < m from hyn.1.trans_lt hym)

private def glue (v : ℕ → ι → Loop) (x : H) (i : ι) : I :=
  (v ⌊x.val⌋₊ i).extend (x.val - ⌊x.val⌋₊)

private theorem glue_on (v : ℕ → ι → Loop) {x : H} {n : ℕ} (hx : x ∈ block n)
    (i : ι) : glue v x i = (v n i).extend (x.val - n) := by
  unfold glue
  rcases hx.2.eq_or_lt with he | hl
  · rw [he, Nat.floor_add_one (Nat.cast_nonneg _), Nat.floor_natCast, Nat.cast_add,
      Nat.cast_one, sub_self, add_sub_cancel_left, Path.extend_zero, Path.extend_one]
  · rw [(Nat.floor_eq_iff x.property).mpr ⟨hx.1, hl⟩]

private theorem glue_continuous (v : ℕ → ι → Loop) : Continuous (glue v) := by
  have hc : ⋃ n, block n = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, floor_mem x⟩
  apply continuous_pi
  intro i
  refine finite_blocks.continuous hc (fun _ ↦ isClosed_Icc.preimage continuous_subtypeVal)
    fun n ↦ ?_
  have ht : Continuous fun x : H ↦ (v n i).extend (x.val - n) :=
    (v n i).continuous_extend.comp (continuous_subtypeVal.sub continuous_const)
  exact ht.continuousOn.congr fun _ hx ↦ glue_on v hx i

private theorem glue_at (v : ℕ → ι → Loop) (n : ℕ) (t : I) :
    ∃ x ∈ tailSet n, glue v x = sample (v n) t := by
  let x : H := ⟨n + (t : ℝ), add_nonneg (Nat.cast_nonneg n) t.property.1⟩
  have hx : x ∈ block n :=
    ⟨le_add_of_nonneg_right t.property.1, add_le_add_right t.property.2 _⟩
  refine ⟨x, hx.1, funext fun i ↦ ?_⟩
  rw [glue_on v hx i, show x.val - n = t by dsimp [x]; ring]
  exact Path.extend_extends' _ t

private theorem glue_floor (v : ℕ → ι → Loop) (x : H) :
    ∃ t, glue v x = sample (v ⌊x.val⌋₊) t := by
  let t : I := ⟨x.val - ⌊x.val⌋₊, sub_nonneg.mpr (Nat.floor_le x.property),
    sub_le_iff_le_add'.mpr (Nat.lt_floor_add_one _).le⟩
  exact ⟨t, funext fun i ↦ Path.extend_extends' (v ⌊x.val⌋₊ i) t⟩

private theorem tail_mono : Antitone tailSet := by
  intro n m h x hx
  exact (Nat.cast_le.mpr h).trans (show (m : ℝ) ≤ x.val from hx)

private theorem at_infinity (p : PearlTopologyProceedings2.StoneCechRemainder H) (n : ℕ) :
    p.val ∈ closure (stoneCechUnit '' tailSet n) := by
  let U : Set H := Subtype.val ⁻¹' Icc (0 : ℝ) (n : ℝ)
  have hc : IsCompact U :=
    (show IsInducing (Subtype.val : H → ℝ) from ⟨rfl⟩).isCompact_preimage'
      (K := Icc (0 : ℝ) n) isCompact_Icc
      (fun x hx ↦ ⟨⟨x, hx.1⟩, rfl⟩)
  have he : range (stoneCechUnit : H → StoneCech H) ⊆
      stoneCechUnit '' U ∪ stoneCechUnit '' tailSet n := by
    rintro _ ⟨x, rfl⟩
    rcases le_total x.val (n : ℝ) with h | h
    · exact .inl ⟨x, ⟨x.property, h⟩, rfl⟩
    · exact .inr ⟨x, h, rfl⟩
  have hp := closure_mono he (denseRange_stoneCechUnit p.val)
  rw [closure_union, (hc.image continuous_stoneCechUnit).isClosed.closure_eq] at hp
  exact hp.resolve_left fun h ↦ p.property (image_subset_range _ _ h)

private theorem in_remainder {p : StoneCech H}
    (h : ∀ n : ℕ, p ∈ closure (stoneCechUnit '' tailSet n)) :
    p ∉ range (stoneCechUnit : H → StoneCech H) := by
  rintro ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := exists_nat_gt x.val
  have hx : x ∈ closure (tailSet n) := by
    rw [isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image]
    exact h n
  exact hn.not_ge ((isClosed_Ici.preimage continuous_subtypeVal).closure_subset hx)

private theorem closure_of_near {x : ι → I} {S : Set (ι → I)}
    (h : ∀ F : Finset ι, ∀ ε : ℝ, 0 < ε → ∃ y ∈ S, Near F ε x y) :
    x ∈ closure S := by
  refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
  have hn := hu.mem_nhds hxu
  rw [nhds_pi, Filter.mem_pi'] at hn
  obtain ⟨F, T, ht, htu⟩ := hn
  choose δ hd hb using fun i ↦ Metric.mem_nhds_iff.mp (ht i)
  have hh : ∀ᶠ n in atTop, ∀ i ∈ F, mesh n < δ i :=
    (eventually_all_finset F).mpr fun i _ ↦ mesh_zero.eventually (gt_mem_nhds (hd i))
  obtain ⟨n, hm⟩ := hh.exists
  obtain ⟨y, hy, hn⟩ := h F _ (mesh_pos n)
  refine ⟨y, htu fun i hi ↦ hb i ?_, hy⟩
  rw [Metric.mem_ball, dist_comm]
  exact (hn i hi).trans (hm i hi)

variable [TopologicalSpace X] [CompactSpace X]

private theorem image_loops {e : X → ι → I} (he : Continuous e) {v : ℕ → ι → Loop}
    (hv : Approximates e univ v) :
    ∃ g : PearlTopologyProceedings2.StoneCechRemainder H → (ι → I),
      Continuous g ∧ range g = range e := by
  let f := stoneCechExtend (glue_continuous v)
  have hf : Continuous f := continuous_stoneCechExtend _
  have hfu (x : H) : f (stoneCechUnit x) = glue v x :=
    stoneCechExtend_stoneCechUnit _ _
  refine ⟨fun p ↦ f p.val, hf.comp continuous_subtypeVal, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨p, rfl⟩
    apply (isCompact_range he).isClosed.closure_subset
    refine closure_of_near fun F ε hε ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hv F (subset_univ _) _ (half_pos hε))
    let U : Set (ι → I) := (F : Set ι).pi (fun i ↦ Metric.ball (f p.val i) (ε / 2))
    have hu : U ∈ 𝓝 (f p.val) :=
      set_pi_mem_nhds F.finite_toSet fun i _ ↦ Metric.ball_mem_nhds _ (half_pos hε)
    obtain ⟨_, hy, t, ht, rfl⟩ := mem_closure_iff_nhds.mp (at_infinity p n) _
      (hf.continuousAt.preimage_mem_nhds hu)
    change f (stoneCechUnit t) ∈ U at hy
    obtain ⟨s, hs⟩ := glue_floor v t
    rw [hfu, hs] at hy
    obtain ⟨x, hx⟩ := (hn _ (Nat.le_floor ht)).2 s
    refine ⟨e x, mem_range_self x, fun i hi ↦ ?_⟩
    have hyt := Metric.mem_ball.mp (hy i hi)
    rw [dist_comm] at hyt
    exact (dist_triangle _ _ _).trans_lt ((add_lt_add hyt
      (show dist _ _ < ε / 2 by rw [dist_comm]; exact hx i hi)).trans_eq (add_halves _))
  · rintro _ ⟨x, rfl⟩
    let T (n : ℕ) := closure (stoneCechUnit '' tailSet n) ∩ f ⁻¹' {e x}
    have hm : Antitone T := fun _ _ h ↦
      inter_subset_inter_left _ (closure_mono (image_mono (tail_mono h)))
    have hc (n : ℕ) : IsClosed (T n) :=
      isClosed_closure.inter (isClosed_singleton.preimage hf)
    have ht (n : ℕ) : (T n).Nonempty := by
      have hcl : e x ∈ closure (glue v '' tailSet n) := by
        refine closure_of_near fun F ε hε ↦ ?_
        obtain ⟨m, hm, hn⟩ :=
          ((eventually_ge_atTop n).and (hv F (subset_univ _) ε hε)).exists
        obtain ⟨t, htx⟩ := hn.1 x
        obtain ⟨y, hy, he⟩ := glue_at v m t
        exact ⟨_, ⟨y, tail_mono hm hy, he⟩, htx⟩
      have hsub : glue v '' tailSet n ⊆ f '' closure (stoneCechUnit '' tailSet n) := by
        rintro _ ⟨t, ht, rfl⟩
        exact ⟨stoneCechUnit t, subset_closure (mem_image_of_mem _ ht), hfu t⟩
      obtain ⟨p, hp, hpe⟩ := closure_minimal hsub
        (isClosed_closure.isCompact.image hf).isClosed hcl
      exact ⟨p, hp, hpe⟩
    obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      T hm.directed_ge ht (fun n ↦ (hc n).isCompact) hc
    exact ⟨⟨p, in_remainder fun n ↦ (mem_iInter.mp hp n).1⟩, (mem_iInter.mp hp 0).2⟩

private theorem centred_embedding [ConnectedSpace X] [T2Space X]
    (hw : Cardinals.weight X ≤ #OmegaOne) :
    ∃ (e : X → OmegaOne → I) (p : X), IsEmbedding e ∧ ∀ i, e p i = centre := by
  obtain ⟨f, hf⟩ := UniversalSpaces.exists_isEmbedding_tychonoffCube hw
  obtain ⟨p⟩ := ‹ConnectedSpace X›.toNonempty
  let e (x : X) (i : OmegaOne) : I :=
    ⟨((f x i : ℝ) - f p i + 1) / 2, by
      constructor <;> linarith [(f x i).property.1, (f x i).property.2,
        (f p i).property.1, (f p i).property.2]⟩
  have he : Continuous e := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    exact (((continuous_subtypeVal.comp ((continuous_apply i).comp hf.continuous)).sub
      continuous_const).add continuous_const).div_const _
  have hi : Function.Injective e := by
    intro x y hxy
    apply hf.injective
    funext i
    apply Subtype.ext
    have h := congrArg Subtype.val (congrFun hxy i)
    dsimp only [e] at h
    linarith
  exact ⟨e, p, (he.isClosedEmbedding hi).isEmbedding, fun i ↦ by ext; simp [e, centre]⟩

/-- A continuum of weight at most ℵ₁ is a continuous image of the remainder
of the half-line. -/
theorem image_of_weight [ConnectedSpace X] [T2Space X] (hw : Cardinals.weight X ≤ ℵ₁) :
    ∃ f : PearlTopologyProceedings2.StoneCechRemainder H → X,
      Continuous f ∧ Function.Surjective f := by
  obtain ⟨e, p, he, hp⟩ := centred_embedding (hw.trans_eq OrdinalCardinalities.omegaOne.symm)
  obtain ⟨v, hv⟩ := exists_loops he.continuous p hp
  obtain ⟨g, hg, heq⟩ := image_loops he.continuous hv
  choose f hf using fun p ↦ (heq.subset (mem_range_self (f := g) p) :
    g p ∈ range e)
  refine ⟨f, he.continuous_iff.mpr ?_, fun x ↦ ?_⟩
  · rwa [show e ∘ f = g from funext hf]
  · obtain ⟨p, hpx⟩ := heq.symm.subset (mem_range_self (f := e) x)
    exact ⟨p, he.injective ((hf p).trans hpx)⟩

open PearlTopologyProceedings2 in
omit [TopologicalSpace X] [CompactSpace X] in
/-- TBE-OP-1308. Under CH every continuum image of ℕ⁎ is also an image of ℍ⁎. -/
theorem image_under_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Chattanooga8ContinuumImageBetaNatRemainderIsImageHalfLineRemainder := by
  rintro X t ⟨_, hc, hcon, ht⟩ ⟨f, hf, hs⟩
  have hw : Cardinals.weight BetaNatRemainder ≤ 𝔠 :=
    (Cardinals.weight_le_iff aleph0_le_continuum).mpr
      (ClopenPatterns.WeightAtMost.of_homeomorph Solutions.TbeOp2653.remainderHomeomorph
        StoneCechRemainder.weightAtMost_continuum)
  exact image_of_weight ((Cardinals.Standard.weight_le_networkWeight_of_compact X).trans
    ((Cardinals.networkWeight_le_of_surjective hf hs).trans
      ((Cardinals.networkWeight_le_weight _).trans (hw.trans_eq hch))))

end TopologyByExample.OpenProblems.Resolved.RayRemainder
