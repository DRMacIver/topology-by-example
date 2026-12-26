/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimGridSpace
public import TopologyByExample.OpenProblems.Resolved.Brouwer
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.StackSmall
import Mathlib.Tactic

/-!
# A compact space of covering dimension one and Dimensionsgrad two

Glue blocks to the unit interval over all pairs of sequences converging to a point from both sides.
The space is the union of two closed sets of large inductive dimension at most one. Each closed cut
between the ends of the interval contains a nondegenerate continuum: let `d` be the least upper
bound of the points of the interval which can be joined to `0` by a continuum missing the cut. There
are sequences converging to `d` from both sides which miss the cut, and a block whose parallel arcs
miss the cut. If the cut does not contain the limit arc of this block, then it misses a bridge.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Grid

open Attach ClosedUnions Glued Brouwer

/-- The interval is one-dimensional. -/
theorem cut_interval : Cut 2 (univ : Set I) :=
  Splits.cut_two_of_small
    (Decomposition.coveringDimLe_iff_small.1 CircleExtensor.coveringDimLe_interval)

theorem cut_tee (t : I) : Cut 2 (univ : Set (Tee t)) := by
  refine Splits.cut_preimage (isClosed_tee t).isClosedEmbedding_subtypeVal ?_
  have h1 (s : I) : IsClosedEmbedding fun x : I ↦ (s, x) :=
    Continuous.isClosedEmbedding (by fun_prop) fun x y h ↦ (Prod.ext_iff.1 h).2
  have h2 : IsClosedEmbedding fun x : I ↦ (x, t) :=
    Continuous.isClosedEmbedding (by fun_prop) fun x y h ↦ (Prod.ext_iff.1 h).1
  refine (GeneralPosition.cut_union (h1 0).isClosed_range ((h1 1).isClosed_range.union
    h2.isClosed_range) (k := 1) ?_ (GeneralPosition.cut_union (h1 1).isClosed_range
      h2.isClosed_range ?_ ?_)).mono ?_
  · simpa only [image_univ] using Splits.cut_image (h1 0) cut_interval
  · simpa only [image_univ] using Splits.cut_image (h1 1) cut_interval
  · simpa only [image_univ] using Splits.cut_image h2 cut_interval
  · rintro _ ⟨⟨⟨x, y⟩, hp⟩, -, rfl⟩
    rcases hp with h | h | h
    · exact .inl ⟨y, Prod.ext h.symm rfl⟩
    · exact .inr (.inl ⟨y, Prod.ext h.symm rfl⟩)
    · exact .inr (.inr ⟨x, Prod.ext rfl h.symm⟩)

theorem cut_blk (t : ℕ → I) : Cut 2 (univ : Set (Blk t)) := by
  classical
  have hs := continuous_side t
  let M : ∀ j, Set (Tee (t j)) := fun _ ↦ ∅
  have hM (j) : IsClosed (M j) := isClosed_empty
  have := Glued.compactSpace (M := M) hs
  have := Glued.t2Space hs hM
  have h1 : IsClosedEmbedding (mk (side t) M) := continuous_mk.isClosedEmbedding fun x y h ↦ by
    rcases mk_eq.1 h with h | ⟨⟨h1, h2⟩, h3⟩
    · exact h
    · rcases Attach.cases _ x with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · rcases Attach.cases _ y with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
        · exact congrArg _ h3
        · exact (h2 i p rfl).elim
      · exact (h1 i p rfl).elim
  refine Splits.cut_preimage h1 ((cut_two hs hM (fun _ ↦ countable_empty) (H := fun _ ↦ univ)
    (fun _ ↦ isClosed_univ) (fun j ↦ cut_tee _) fun K K' hK hK' hKK D hD ↦ ?_).mono ?_)
  · obtain ⟨R, R', hR, hR', hRR, h2, h3, h4, h5⟩ := exists_grid hK hK' hKK
      (hD.union (countable_range t))
    refine ⟨R, R', hR, hR', hRR, h2, h3, cut_one_of_countable h4.countable (hR.inter hR'),
      h5.mono_right subset_union_left, fun j ↦ ⟨side t j ⁻¹' R, side t j ⁻¹' R',
        hR.preimage (hs j), hR'.preimage (hs j), subset_rfl, subset_rfl, fun x _ ↦ ?_,
        fun x hx ↦ hx.1.elim, fun x hx ↦ hx.1.elim, ?_⟩⟩
    · exact hRR.ge (mem_univ (side t j x))
    · refine cut_one_of_countable (Finite.countable ?_)
        (isClosed_univ.inter ((hR.preimage (hs j)).inter (hR'.preimage (hs j))))
      refine Finite.of_finite_image (f := Subtype.val)
        (((toFinite ({0, 1} : Set I)).prod h4).subset ?_) Subtype.val_injective.injOn
      rintro _ ⟨⟨⟨x, y⟩, hp⟩, ⟨-, hy⟩, rfl⟩
      refine ⟨?_, hy⟩
      rcases hp with h | h | h
      · exact .inl h
      · exact .inr h
      · exact (h5.le_bot ⟨hy, .inr ⟨j, h.symm⟩⟩).elim
  · rintro _ ⟨x, -, rfl⟩
    rcases Attach.cases _ x with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
    · exact .inl ⟨b, rfl⟩
    · exact .inr (mem_iUnion.2 ⟨i, p, mem_univ _, rfl⟩)

variable {t : ℕ → I}

/-- The maps of the blocks to the interval. -/
noncomputable def down (t : ℕ → I) (i : Data × ℝ) : Blk t → I := lay t i.1

theorem continuous_down (i : Data × ℝ) : Continuous (down t i) := continuous_lay _

/-- The interval with the glued blocks. -/
abbrev Deg (t : ℕ → I) : Type := Glue (down t) fun _ ↦ ends t

instance : CompactSpace (Deg t) := Glued.compactSpace continuous_down

instance : T2Space (Deg t) := Glued.t2Space continuous_down fun _ ↦ isClosed_ends

/-- The two halves of the space. -/
noncomputable def wing (t : ℕ → I) (s : Bool) : Set (Deg t) :=
  range (pt (down t) _) ∪ ⋃ i, blk (down t) _ i '' half t i.1 s

theorem isClosed_wing (s : Bool) : IsClosed (wing t s) := by
  rw [wing, ← image_univ]
  exact isClosed_union continuous_down (fun _ ↦ isClosed_ends) isClosed_univ
    (fun i ↦ isClosed_half i.1 s) ∅ fun _ _ _ _ ↦ mem_univ _

theorem wing_union : wing t true ∪ wing t false = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  rcases Glued.cases x with ⟨b, rfl⟩ | ⟨i, p, -, rfl⟩
  · exact .inl (.inl ⟨b, rfl⟩)
  · exact ((half_union (t := t) i.1).ge (mem_univ p)).imp
      (fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)) fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)

theorem cut_wing (s : Bool) : Cut 2 (wing t s) := by
  refine cut_two continuous_down (fun _ ↦ isClosed_ends) (fun _ ↦ countable_ends)
    (fun i ↦ isClosed_half i.1 s) (fun i ↦ (cut_blk t).mono (subset_univ _))
    fun K K' hK hK' hKK D hD ↦ ?_
  obtain ⟨R, R', hR, hR', hRR, h2, h3, h4, h5⟩ := exists_grid hK hK' hKK hD
  exact ⟨R, R', hR, hR', hRR, h2, h3, cut_one_of_countable h4.countable (hR.inter hR'), h5,
    fun i ↦ exists_half_extension i.1 s hR hR' hRR h4⟩

theorem isPreconnected_tee (t : I) : IsPreconnected (univ : Set (Tee t)) := by
  have h1 (s : I) : IsPreconnected (range fun x : I ↦ (s, x)) :=
    isPreconnected_range (by fun_prop)
  have h2 : IsPreconnected (range fun x : I ↦ (x, t)) := isPreconnected_range (by fun_prop)
  have h3 : Tee t = range (fun x : I ↦ ((0 : I), x)) ∪
      (range (fun x : I ↦ ((1 : I), x)) ∪ range fun x : I ↦ (x, t)) := by
    ext ⟨x, y⟩
    simp only [Tee, mem_ofPred_eq, mem_union, mem_range, Prod.mk.injEq]
    grind
  have h4 : IsPreconnected (Tee t) := by
    rw [h3]
    exact (h1 0).union (0, t) ⟨t, rfl⟩ (.inr ⟨0, rfl⟩) ((h1 1).union (1, t) ⟨t, rfl⟩ ⟨1, rfl⟩ h2)
  have := isPreconnected_iff_preconnectedSpace.1 h4
  exact isPreconnected_univ

/-- The Dimensionsgrad of the space is greater than one. -/
theorem not_dg_two (ht : ∀ O : Set I, IsOpen O → O.Nonempty → ∀ E : Finset ℕ, ∃ j ∉ E, t j ∈ O) :
    ¬Dg 2 (univ : Set (Deg t)) := by
  intro h
  let f : I → Deg t := pt (down t) _
  have hf : Continuous f := continuous_pt
  have hfi : Function.Injective f := Glued.pt_injective
  obtain ⟨C, hC, h0, h1, hcut, hd⟩ := h {f 0} {f 1} isClosed_singleton isClosed_singleton
    (disjoint_singleton.2 (hfi.ne zero_ne_one))
  rw [univ_inter] at hd
  replace h0 : f 0 ∉ C := disjoint_singleton_right.1 h0
  replace h1 : f 1 ∉ C := disjoint_singleton_right.1 h1
  let W : Set I := {p | ∃ K, IsCompact K ∧ IsPreconnected K ∧ Disjoint K C ∧ f 0 ∈ K ∧ f p ∈ K}
  have hW0 : 0 ∈ W := ⟨{f 0}, isCompact_singleton, isPreconnected_singleton,
    disjoint_singleton_left.2 h0, rfl, rfl⟩
  have hW1 : 1 ∉ W := by
    rintro ⟨K, hK, hKp, hKC, h2, h3⟩
    obtain ⟨x, hx, hxC⟩ := hcut K (subset_univ _) hK ⟨⟨_, h2⟩, hKp⟩ ⟨_, h2, rfl⟩ ⟨_, h3, rfl⟩
    exact hKC.le_bot ⟨hx, hxC⟩
  have hWC {p} (hp : p ∈ W) : f p ∉ C := by
    obtain ⟨K, -, -, hKC, -, h3⟩ := hp
    exact fun h ↦ hKC.le_bot ⟨h3, h⟩
  have step {p p' : I} (hp : p ∈ W) {S : Set (Deg t)} (hS : IsCompact S) (hSp : IsPreconnected S)
      (hSC : Disjoint S C) (h2 : f p ∈ S) (h3 : f p' ∈ S) : p' ∈ W := by
    obtain ⟨K, hK, hKp, hKC, h4, h5⟩ := hp
    exact ⟨K ∪ S, hK.union hS, hKp.union _ h5 h2 hSp, hKC.union_left hSC, .inl h4, .inr h3⟩
  let d := sSup W
  have hdW : d ∈ closure W := csSup_mem_closure ⟨0, hW0⟩ (OrderTop.bddAbove W)
  have hle {p} (hp : p ∈ W) : p ≤ d := le_sSup hp
  have hd1 : d ≠ 1 ∨ f d ∈ C := by
    by_contra! hc
    have h2 : f ⁻¹' Cᶜ ∈ 𝓝 (1 : I) := (hC.isOpen_compl.preimage hf).mem_nhds h1
    obtain ⟨l, u, h3, h4, h5⟩ := exists_Icc_mem_subset_of_mem_nhds h2
    rw [hc.1] at hdW
    obtain ⟨w, hw, hwW⟩ := mem_closure_iff_nhds.1 hdW _ h4
    refine hW1 (step hwW (isCompact_Icc.image hf) (isPreconnected_Icc.image f hf.continuousOn)
      ?_ ⟨w, hw, rfl⟩ ⟨1, h3, rfl⟩)
    refine disjoint_left.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    exact h5 hx
  have hdC : f d ∈ C := by
    by_contra hdC
    have hd2 := hd1.resolve_right hdC
    obtain ⟨l, u, h3, h4, h5⟩ := exists_Icc_mem_subset_of_mem_nhds
      ((hC.isOpen_compl.preimage hf).mem_nhds hdC)
    obtain ⟨w, hw, hwW⟩ := mem_closure_iff_nhds.1 hdW _ h4
    have h6 : (𝓝[>] d).NeBot := nhdsGT_neBot_of_exists_gt ⟨1, lt_of_le_of_ne le_one' hd2⟩
    obtain ⟨x, hx, hxd⟩ := Filter.nonempty_of_mem (Filter.inter_mem
      (nhdsWithin_le_nhds (s := Ioi d) h4) self_mem_nhdsWithin)
    refine (hle (step hwW (isCompact_Icc.image hf) (isPreconnected_Icc.image f hf.continuousOn)
      ?_ ⟨w, hw, rfl⟩ ⟨x, hx, rfl⟩)).not_gt hxd
    refine disjoint_left.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    exact h5 hx
  have hdlt : d < 1 := lt_of_le_of_ne le_one' fun h2 ↦ h1 (h2 ▸ hdC)
  have ha (j : ℕ) : ∃ a ∈ W, a < d ∧ dist a d < 1 / ((j : ℝ) + 1) := by
    obtain ⟨a, haW, h2⟩ := Metric.mem_closure_iff.1 hdW _ (Nat.one_div_pos_of_nat (n := j))
    refine ⟨a, haW, lt_of_le_of_ne (hle haW) ?_, by rwa [dist_comm]⟩
    rintro rfl
    exact hWC haW hdC
  have hb (j : ℕ) : ∃ b, f b ∉ C ∧ d < b ∧ dist b d < 1 / ((j : ℝ) + 1) := by
    have h6 : (𝓝[>] d).NeBot := nhdsGT_neBot_of_exists_gt ⟨1, hdlt⟩
    obtain ⟨x, -, h3, h4⟩ := exists_Icc_mem_subset_of_mem_nhdsGE (mem_nhdsWithin_of_mem_nhds
      (Metric.ball_mem_nhds d (Nat.one_div_pos_of_nat (n := j))))
    obtain ⟨y, hy, hyd⟩ := Filter.nonempty_of_mem (Filter.inter_mem
      (nhdsWithin_mono d Ioi_subset_Ici_self h3) self_mem_nhdsWithin)
    by_contra! hc
    have h5 : f '' Icc d y ⊆ C := by
      rintro _ ⟨z, hz, rfl⟩
      rcases hz.1.eq_or_lt with rfl | h7
      · exact hdC
      · by_contra hzC
        exact (hc z hzC h7).not_gt (h4 ⟨hz.1, hz.2.trans hy.2⟩)
    have h6 : d = y := hfi (eq_of_dg_one hd h5 (isCompact_Icc.image hf)
      (isPreconnected_Icc.image f hf.continuousOn) ⟨d, left_mem_Icc.2 hyd.le, rfl⟩
        ⟨y, right_mem_Icc.2 hyd.le, rfl⟩)
    exact lt_irrefl d (h6.symm ▸ hyd : d < d)
  choose a haW had ha using ha
  choose b hbC hbd hb using hb
  have hlim {c : ℕ → I} (hc : ∀ j, dist (c j) d < 1 / ((j : ℝ) + 1)) :
      Filter.Tendsto c Filter.atTop (𝓝 d) := tendsto_iff_dist_tendsto_zero.2
    (squeeze_zero (fun _ ↦ dist_nonneg) (fun j ↦ (hc j).le) tendsto_one_div_add_atTop_nhds_zero_nat)
  let τ : Data := ⟨d, a, b, had, hbd, hlim ha, hlim hb⟩
  have hE {p : I} (hp : f p ∉ C) : ∃ E : Finset (Data × ℝ), ∀ i ∉ E, ∀ x, down t i x = p →
      blk (down t) (fun _ ↦ ends t) i x ∉ C := by
    obtain ⟨O, E, -, hpO, -, h3⟩ := Attach.exists_nhds
      (hC.isOpen_compl.preimage (continuous_mk (g := down t) (M := fun _ ↦ ends t)))
      (show base _ p ∈ _ from hp)
    exact ⟨E, fun i hi x hx ↦ h3 i hi x (hx ▸ hpO)⟩
  choose Ea hEa using fun j ↦ hE (hWC (haW j))
  choose Eb hEb using fun j ↦ hE (hbC j)
  obtain ⟨ξ, hξ⟩ : ∃ ξ : ℝ, (τ, ξ) ∉ ⋃ j, ((Ea j : Set (Data × ℝ)) ∪ Eb j) := by
    by_contra! hc
    have h2 : (⋃ j, ((Ea j : Set (Data × ℝ)) ∪ Eb j)).Countable := countable_iUnion fun j ↦
      ((Ea j).countable_toSet).union (Eb j).countable_toSet
    have h3 := h2.preimage (Prod.mk_right_injective τ)
    rw [eq_univ_of_forall (s := Prod.mk τ ⁻¹' _) hc] at h3
    exact Cardinal.not_countable_real h3
  let i : Data × ℝ := (τ, ξ)
  have hia (j) : i ∉ Ea j := fun h2 ↦ hξ (mem_iUnion.2 ⟨j, .inl h2⟩)
  have hib (j) : i ∉ Eb j := fun h2 ↦ hξ (mem_iUnion.2 ⟨j, .inr h2⟩)
  let e : Blk t → Deg t := blk (down t) _ i
  have he : Continuous e := continuous_blk continuous_down i
  obtain ⟨s, hs⟩ : ∃ s, e (base _ s) ∉ C := by
    by_contra! hc
    have h2 : Continuous fun s ↦ e (base _ s) := he.comp (continuous_base _)
    have h3 := eq_of_dg_one hd (range_subset_iff.2 hc) (isCompact_range h2)
      (isPreconnected_range h2) ⟨0, rfl⟩ ⟨1, rfl⟩
    have h4 : base (side t) 0 ∈ ends t := ⟨rfl, fun j p h ↦ (block_ne_base _ _ _ _ h.symm).elim⟩
    have h5 : base (side t) 1 ∉ ends t := fun h ↦ one_ne_zero h.1
    exact blk_ne_pt (g := down t) (M := fun _ ↦ ends t) (i := i) h5 _
      (h3.symm.trans (blk_seam (g := down t) (M := fun _ ↦ ends t) h4))
  obtain ⟨O, E, hO, hsO, -, hOE⟩ := Attach.exists_nhds (hC.isOpen_compl.preimage he)
    (show base _ s ∈ _ from hs)
  obtain ⟨j, hj, hjO⟩ := ht O hO ⟨s, hsO⟩ E
  let k : Tee (t j) → Deg t := fun p ↦ e (block _ j p)
  have hk : Continuous k := he.comp (continuous_block (continuous_side t) j)
  have hkC (p) : k p ∉ C := by
    rcases p.property with h2 | h2 | h2
    · refine hEa j i (hia j) _ ?_
      exact (lay_block τ j p).trans (by rw [h2, mix_zero])
    · refine hEb j i (hib j) _ ?_
      exact (lay_block τ j p).trans (by rw [h2, mix_one])
    · refine hOE j hj p ?_
      rwa [show side t j p = t j from h2]
  have hend {p : Tee (t j)} (h2 : p.val.1 = 0 ∨ p.val.1 = 1) (h3 : p.val.2 = 0) :
      k p = f (mix (a j) (b j) p.val.1) := by
    have h4 : block (side t) j p ∈ ends t := ⟨h3, fun j' p' hp ↦ by
      obtain rfl := block_index _ hp
      rwa [← block_injective _ _ hp]⟩
    exact (blk_seam (g := down t) (M := fun _ ↦ ends t) (i := i) h4).trans
      (congrArg f (lay_block τ j p))
  have hbW : b j ∈ W := by
    refine step (haW j) (isCompact_range hk) ?_ ?_ (p := a j) ?_ ?_
    · rw [← image_univ]
      exact (isPreconnected_tee _).image k hk.continuousOn
    · refine disjoint_left.2 ?_
      rintro _ ⟨p, rfl⟩
      exact hkC p
    · exact ⟨⟨(0, 0), .inl rfl⟩, (hend (.inl rfl) rfl).trans (congrArg f (mix_zero _ _))⟩
    · exact ⟨⟨(1, 0), .inr (.inl rfl)⟩, (hend (.inr rfl) rfl).trans (congrArg f (mix_one _ _))⟩
  exact (hle hbW).not_gt (hbd j)

/-- There is a sequence which visits each open set infinitely often. -/
theorem exists_dense : ∃ t : ℕ → I, ∀ O : Set I, IsOpen O → O.Nonempty →
    ∀ E : Finset ℕ, ∃ j ∉ E, t j ∈ O := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq I
  refine ⟨fun j ↦ u j.unpair.1, fun O hO hne E ↦ ?_⟩
  obtain ⟨_, hk, k, rfl⟩ := hu.inter_open_nonempty O hO hne
  obtain ⟨j, ⟨m, rfl⟩, hj⟩ := (infinite_range_of_injective (f := fun m ↦ Nat.pair k m)
    fun m m' h ↦ (Nat.pair_eq_pair.1 h).2).exists_notMem_finset E
  exact ⟨_, hj, by simpa using hk⟩

end TopologyByExample.OpenProblems.Resolved.Grid
