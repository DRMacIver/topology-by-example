/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PinchSmall
public import TopologyByExample.OpenProblems.Resolved.Brouwer
import TopologyByExample.OpenProblems.Resolved.SquareDegree
import Mathlib.Tactic

/-!
# The product with glued bridges has Dimensionsgrad at least three

If the space `S` does not have Dimensionsgrad at most one, then the product of the pinched interval
and the interval with the glued bridges does not have Dimensionsgrad at most two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology unitInterval Filter

namespace TopologyByExample.OpenProblems.Resolved.Pinch

open Bridge Attach Glued Brouwer

variable {ι : Type} {A : Pinch ι}

/-- A closed set without a copy of the square misses almost all points of some segment. -/
theorem exists_level {D : Set (A.J × I)} (hD : IsClosed D)
    (hsq : ∀ f : I × I → A.J × I, IsClosedEmbedding f → ¬range f ⊆ D) :
    ∃ t : I, Dense {s : I | s ∉ A.Z ∧ (A.q s, t) ∉ D} := by
  have hq := A.continuous_q
  have hpt (t : I) : Continuous fun s ↦ (A.q s, t) := hq.prodMk continuous_const
  let B := TopologicalSpace.countableBasis I
  let V (G : Set I) : Set I := ⋃ s ∈ G, {t | (A.q s, t) ∉ D}
  have hV (G : Set I) : IsOpen (V G) := isOpen_biUnion fun s _ ↦
    hD.isOpen_compl.preimage (Continuous.prodMk continuous_const continuous_id)
  have hVd (G) (hG : G ∈ B) : Dense (V G) := by
    rw [dense_iff_inter_open]
    rintro U hU ⟨u, hu⟩
    by_contra hne
    have h1 : ∀ s ∈ G, ∀ t ∈ U, (A.q s, t) ∈ D := fun s hs t ht ↦ by
      by_contra h
      exact hne ⟨t, ht, mem_iUnion₂.2 ⟨s, hs, h⟩⟩
    have hex {O : Set I} (hO : IsOpen O) {o : I} (ho : o ∈ O) :
        ∃ a b : I, a < b ∧ Icc a b ⊆ O := by
      obtain ⟨a, b, h2, h3, h4⟩ := exists_Icc_mem_subset_of_mem_nhds (hO.mem_nhds ho)
      refine ⟨a, b, (h2.1.trans h2.2).lt_of_ne ?_, h4⟩
      rintro rfl
      rw [Icc_self] at h3
      exact not_isOpen_singleton o (by
        obtain rfl : o = a := h2.1.antisymm h2.2 |>.symm ▸ rfl
        exact isOpen_singleton_iff_nhds_eq_pure _ |>.2 (le_antisymm (le_pure_iff.2 h3)
          (pure_le_nhds _)))
    obtain ⟨s, hs, hsZ⟩ := A.dense_Z G (TopologicalSpace.isOpen_of_mem_countableBasis hG)
      (TopologicalSpace.nonempty_of_mem_countableBasis hG)
    obtain ⟨a, b, hab, h2⟩ := hex ((TopologicalSpace.isOpen_of_mem_countableBasis hG).sdiff
      A.isClosed_Z) ⟨hs, hsZ⟩
    obtain ⟨c, d, hcd, h3⟩ := hex hU hu
    refine hsq (fun p ↦ (A.q (Grid.mix a b p.1), Grid.mix c d p.2))
      (Continuous.isClosedEmbedding ?_ fun p p' h ↦ ?_) ?_
    · exact (hq.comp ((Grid.continuous_mix a b).comp continuous_fst)).prodMk
        ((Grid.continuous_mix c d).comp continuous_snd)
    · obtain ⟨h4, h5⟩ := Prod.ext_iff.1 h
      refine Prod.ext (Grid.mix_injective hab ?_) (Grid.mix_injective hcd h5)
      exact A.injOn_q _ (h2 (Grid.mix_mem hab.le p'.1)).2 _ h4
    · rintro _ ⟨p, rfl⟩
      exact h1 _ (h2 (Grid.mix_mem hab.le p.1)).1 _ (h3 (Grid.mix_mem hcd.le p.2))
  obtain ⟨t, ht⟩ := (dense_biInter_of_isOpen (fun G _ ↦ hV G)
    (TopologicalSpace.countable_countableBasis I) hVd).nonempty
  refine ⟨t, ?_⟩
  have h1 : Dense (A.Zᶜ : Set I) := dense_iff_inter_open.2 fun U hU hne ↦ A.dense_Z U hU hne
  have h2 : Dense {s : I | (A.q s, t) ∉ D} := by
    refine (TopologicalSpace.isBasis_countableBasis I).dense_iff.2 fun G hG hne ↦ ?_
    obtain ⟨s, hs, hst⟩ := mem_iUnion₂.1 (mem_iInter₂.1 ht G hG)
    exact ⟨s, hs, hst⟩
  exact h1.inter_of_isOpen_left h2 A.isClosed_Z.isOpen_compl

/-- Sequences of reachable points and of points which are not reachable. -/
theorem exists_thread {t : I} {H W : Set I} (hH : Dense H) (hHZ : ∀ s ∈ H, s ∉ A.Z)
    (hWA : ∀ z, A.q z ∈ A.IA → ∃ O ∈ 𝓝 z, O ∩ H ⊆ W)
    (hWB : ∀ z, A.q z ∈ A.IB → ∃ O ∈ 𝓝 z, Disjoint (O ∩ H) W) :
    ∃ d : Thread A, d.t = t ∧ (∀ j o, d.s j o ∈ H) ∧
      ∀ j c, ¬(d.s j none ∈ W ↔ d.s j (some c) ∈ W) := by
  have hcl {X : Set I} {O : Set I} {z : I} (hO : O ∈ 𝓝 z) (h : O ∩ H ⊆ X) :
      z ∈ closure (H ∩ X) := by
    refine mem_closure_iff_nhds.2 fun O' hO' ↦ ?_
    obtain ⟨x, hx, hxH⟩ := mem_closure_iff_nhds.1 (hH z) _ (inter_mem hO' hO)
    exact ⟨x, hx.1, hxH, h ⟨hx.2, hxH⟩⟩
  have hseq {X : Set I} {z : I} (h : z ∈ closure (H ∩ X)) :
      ∃ s : ℕ → I, (∀ j, s j ∈ H ∩ X) ∧ Tendsto s atTop (𝓝 z) := by
    simpa using mem_closure_iff_seq_limit.1 h
  have key (x : Option ι → I) (hxZ : ∀ o, x o ∈ A.Z) (hxq : ∀ o, A.q (x o) = A.q (x none))
      (htype : (∀ o, x o = x none) ∨ ∃ e, A.q (x none) ∈ A.om e ∧ ∀ o, x o ∈ A.sec e o)
      (Y : Option ι → Set I) (hY : ∀ o, x o ∈ closure (H ∩ Y o))
      (hYW : ∀ c, ∀ s ∈ Y none, ∀ s' ∈ Y (some c), ¬(s ∈ W ↔ s' ∈ W)) :
      ∃ d : Thread A, d.t = t ∧ (∀ j o, d.s j o ∈ H) ∧
        ∀ j c, ¬(d.s j none ∈ W ↔ d.s j (some c) ∈ W) := by
    choose s hs hsx using fun o ↦ hseq (hY o)
    exact ⟨⟨t, x, fun j o ↦ s o j, hxZ, fun j o ↦ hHZ _ (hs o j).1, hxq, hsx, htype⟩, rfl,
      fun j o ↦ (hs o j).1, fun j c ↦ hYW c _ (hs none j).2 _ (hs (some c) j).2⟩
  by_cases hz : ∃ z ∈ A.Z, z ∈ closure (H ∩ W) ∧ z ∈ closure (H ∩ Wᶜ)
  · obtain ⟨z, hzZ, h1, h2⟩ := hz
    refine key (fun _ ↦ z) (fun _ ↦ hzZ) (fun _ ↦ rfl) (.inl fun _ ↦ rfl)
      (fun o ↦ o.elim W fun _ ↦ Wᶜ) (fun o ↦ ?_) fun c s hs s' hs' h ↦ hs' (h.1 hs)
    cases o with
    | none => exact h1
    | some c => exact h2
  push Not at hz
  have hun : H ∩ W ∪ H ∩ Wᶜ = H := by rw [← inter_union_distrib_left, union_compl_self, inter_univ]
  obtain ⟨e, p, hp, h⟩ := A.force (closure (H ∩ W)) (closure (H ∩ Wᶜ)) isClosed_closure
    isClosed_closure (by rw [← closure_union, hun, hH.closure_eq]; exact subset_univ _)
    (disjoint_left.2 fun z hz1 hz2 ↦ hz z hz1.1 hz1.2 hz2)
    (fun z _ hz ↦ (hWA z hz).elim fun O hO ↦ hcl hO.1 hO.2)
    (fun z _ hz ↦ (hWB z hz).elim fun O hO ↦ hcl hO.1 (disjoint_left.1 hO.2))
  choose x hxZ hxs hxp using A.exists_sec e p hp
  have hxq (o) : A.q (x o) = A.q (x none) := (hxp o).trans (hxp none).symm
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · refine key x hxZ hxq (.inr ⟨e, (hxp none).symm ▸ hp, hxs⟩)
      (fun o ↦ o.elim W fun _ ↦ Wᶜ) (fun o ↦ ?_) fun c s hs s' hs' h ↦ hs' (h.1 hs)
    cases o with
    | none => exact h1 _ (hxZ _) (hxs _) (hxp _)
    | some c => exact h2 c _ (hxZ _) (hxs _) (hxp _)
  · refine key x hxZ hxq (.inr ⟨e, (hxp none).symm ▸ hp, hxs⟩)
      (fun o ↦ o.elim Wᶜ fun _ ↦ W) (fun o ↦ ?_) fun c s hs s' hs' h ↦ hs (h.2 hs')
    cases o with
    | none => exact h1 _ (hxZ _) (hxs _) (hxp _)
    | some c => exact h2 c _ (hxZ _) (hxs _) (hxp _)

variable {S : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S} {q₀ : S}
  [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

/-- If the ends of the bridges avoid a closed set, then some bridge joins them outside of the
closed set, or the set contains the limit. -/
theorem exists_joining (hC : ∀ c, IsClosed (C c)) (hCu : ⋃ c, C c = univ) (hq : ∀ c, q₀ ∈ C c)
    (hCp : ∀ c, IsPreconnected (C c)) (hS : IsPreconnected (univ : Set S)) {D : Set (Bk C)}
    (hD : IsClosed D) (hDe : ∀ j o, ∀ b ∈ eo o, block (sgs C) j b ∉ D) {y : S}
    (hy : base (sgs C) y ∉ D) : ∃ (K : Set (Bk C)) (j : ℕ) (c : ι), IsCompact K ∧
      IsPreconnected K ∧ Disjoint K D ∧ ∀ o, o = none ∨ o = some c →
        ∃ b ∈ eo o, sg b = q₀ ∧ block (sgs C) j b ∈ K := by
  obtain ⟨c, hc⟩ := mem_iUnion.1 (hCu.ge (mem_univ y))
  obtain ⟨O, E, -, hyO, -, hE⟩ := Attach.exists_nhds hD.isOpen_compl hy
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset E
  have hb := continuous_block (continuous_sgs (C := C)) j
  have hp : Continuous fun τ ↦ Bridge.mk (pp (C := C) c y hc τ) :=
    Bridge.continuous_mk.comp (continuous_pp c y hc)
  have h0 : IsPreconnected (eo (C := C) none) := Splits.isPreconnected_of_injOn continuous_sg
    (isClosed_eo _) (injOn_sg _) (by rwa [image_eo_none hCu])
  have h1 : IsPreconnected (eo (C := C) (some c)) := Splits.isPreconnected_of_injOn continuous_sg
    (isClosed_eo _) (injOn_sg _) (by rw [image_eo_some hC]; exact hCp c)
  have h2 : Bridge.mk (pp (C := C) c y hc 0) ∈ eo (C := C) none := mem_eo_none.2 rfl
  have h3 : Bridge.mk (pp (C := C) c y hc 1) ∈ eo (C := C) (some c) := mk_mem_eo_some.2 ⟨rfl, rfl⟩
  let K₀ : Set (Br C) := eo none ∪ range (fun τ ↦ Bridge.mk (pp (C := C) c y hc τ)) ∪ eo (some c)
  have hK : IsPreconnected K₀ :=
    (h0.union _ h2 (mem_range_self 0) (isPreconnected_range hp)).union _
    (.inr (mem_range_self 1)) h3 h1
  have hKc : IsCompact K₀ := ((isClosed_eo _).isCompact.union (isCompact_range hp)).union
    (isClosed_eo _).isCompact
  refine ⟨block (sgs C) j '' K₀, j, c, hKc.image hb, hK.image _ hb.continuousOn, ?_, ?_⟩
  · rw [disjoint_left]
    rintro _ ⟨b, (hb | ⟨τ, rfl⟩) | hb, rfl⟩
    · exact hDe j _ b hb
    · refine hE j hj _ ?_
      change rho (pp (C := C) c y hc τ) ∈ O
      rwa [rho_pp]
    · exact hDe j _ b hb
  · rintro o (rfl | rfl)
    · obtain ⟨b, hb, hbq⟩ := (image_eo_none (C := C) hCu).ge (mem_univ q₀)
      exact ⟨b, hb, hbq, b, .inl (.inl hb), rfl⟩
    · obtain ⟨b, hb, hbq⟩ := (image_eo_some (C := C) hC c).ge (hq c)
      exact ⟨b, hb, hbq, b, .inr hb, rfl⟩

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
/-- The value of the map of a thread at the ends. -/
theorem gl_eo (d : Thread A) (j : ℕ) {o : Option ι} {b : Br C} (hb : b ∈ eo o) :
    d.gl j b = (A.q (d.s j o), d.t) := by
  obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
  refine Prod.ext ?_ rfl
  change d.path j (arm w) (tau w) = _
  cases o with
  | none => rw [show tau w = 0 from mem_eo_none.1 hb, Thread.path_zero]
  | some c =>
    obtain ⟨h1, h2⟩ := mk_mem_eo_some.1 hb
    rw [h2, Thread.path_one, h1]

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
theorem mem_seam_of_eo {j : ℕ} {o : Option ι} {b : Br C} (hb : b ∈ eo o) (hq : sg b = q₀) :
    block (sgs C) j b ∈ Bridge.seam C q₀ :=
  block_mem_pieces.2 ⟨isEnd_iff.2 ⟨o, hb⟩, hq⟩

/-- A closed set which contains no copy of the square and no copy of `S` does not separate the two
sets over the exceptional sets of the pinched interval. -/
theorem not_dg_three (hC : ∀ c, IsClosed (C c)) (hCu : ⋃ c, C c = univ) (hq : ∀ c, q₀ ∈ C c)
    (hCp : ∀ c, IsPreconnected (C c)) (hS : IsPreconnected (univ : Set S))
    (hSd : ¬Dg 2 (univ : Set S)) : ¬Dg 3 (univ : Set (Total A C q₀)) := by
  intro h
  have hg := continuous_maps A C
  let f : A.J × I → Total A C q₀ := pt (maps A C) _
  have hf : Continuous f := continuous_pt
  have hfe : IsClosedEmbedding f := hf.isClosedEmbedding Glued.pt_injective
  obtain ⟨V, hV, hAV, hVB⟩ := normal_exists_closure_subset A.isClosed_IA
    A.isClosed_IB.isOpen_compl (disjoint_left.1 A.disjoint_I)
  obtain ⟨V', hV', hBV, hVV⟩ := normal_exists_closure_subset A.isClosed_IB
    isClosed_closure.isOpen_compl fun x hx hx' ↦ hVB hx' hx
  let a : Set (Total A C q₀) := f '' (closure V ×ˢ univ)
  let b : Set (Total A C q₀) := f '' (closure V' ×ˢ univ)
  obtain ⟨D, hD, hDa, hDb, hcut, hd⟩ := h a b
    (hfe.isClosedMap _ (isClosed_closure.prod isClosed_univ))
    (hfe.isClosedMap _ (isClosed_closure.prod isClosed_univ))
    ((disjoint_image_iff hfe.injective).2 (disjoint_left.2 fun x hx hx' ↦ hVV hx'.1 hx.1))
  rw [univ_inter] at hd
  obtain ⟨t, ht⟩ := A.exists_level (hD.preimage hf) fun k hk hkD ↦ not_dg_two_square
    (dg_preimage (hfe.comp hk) (hd.mono (by
      rintro _ ⟨x, -, rfl⟩
      exact hkD ⟨x, rfl⟩)))
  let Rch (x : Total A C q₀) : Prop :=
    ∃ K, IsCompact K ∧ IsPreconnected K ∧ Disjoint K D ∧ (K ∩ a).Nonempty ∧ x ∈ K
  have step {x y : Total A C q₀} {K : Set (Total A C q₀)} (hx : Rch x) (hK : IsCompact K)
      (hKp : IsPreconnected K) (hKD : Disjoint K D) (hxK : x ∈ K) (hyK : y ∈ K) : Rch y := by
    obtain ⟨L, h1, h2, h3, h4, h5⟩ := hx
    exact ⟨L ∪ K, h1.union hK, h2.union _ h5 hxK hKp, h3.union_left hKD,
      h4.mono (inter_subset_inter_left _ subset_union_left), .inr hyK⟩
  obtain ⟨d, hdt, hdH, hdW⟩ := exists_thread (A := A) (t := t) (W := {s | Rch (f (A.q s, t))}) ht
    (fun s hs ↦ hs.1) (fun z hz ↦ ⟨A.q ⁻¹' V, (hV.preimage A.continuous_q).mem_nhds (hAV hz),
      fun s hs ↦ ⟨{f (A.q s, t)}, isCompact_singleton, isPreconnected_singleton,
        disjoint_singleton_left.2 hs.2.2,
          ⟨_, rfl, (A.q s, t), ⟨subset_closure hs.1, mem_univ _⟩, rfl⟩,
          rfl⟩⟩) fun z hz ↦ ⟨A.q ⁻¹' V', (hV'.preimage A.continuous_q).mem_nhds (hBV hz),
      disjoint_left.2 fun s hs hs' ↦ by
        obtain ⟨K, h1, h2, h3, h4, h5⟩ := hs'
        obtain ⟨x, hx, hxD⟩ := hcut K (subset_univ _) h1 ⟨h4.mono inter_subset_left, h2⟩ h4
          ⟨_, h5, (A.q s, t), ⟨subset_closure hs.1, mem_univ _⟩, rfl⟩
        exact h3.le_bot ⟨hx, hxD⟩⟩
  have hE (a : ℕ × Option ι) : ∃ E : Finset (Thread A × ℝ), ∀ υ ∉ E, ∀ x,
      maps A C υ x = (A.q (d.s a.1 a.2), t) →
        blk (maps A C) (fun _ ↦ Bridge.seam C q₀) υ x ∉ D := by
    obtain ⟨O, E, -, hpO, -, h3⟩ := Attach.exists_nhds (g := maps A C)
      (hD.isOpen_compl.preimage (Glued.continuous_mk (M := fun _ ↦ Bridge.seam C q₀)))
      (b := (A.q (d.s a.1 a.2), t)) (hdH a.1 a.2).2
    exact ⟨E, fun i hi x hx ↦ h3 i hi x (hx ▸ hpO)⟩
  choose E hE using hE
  obtain ⟨ξ, hξ⟩ : ∃ ξ : ℝ, (d, ξ) ∉ ⋃ a, (E a : Set (Thread A × ℝ)) := by
    by_contra! hc
    have h2 : (⋃ a, (E a : Set (Thread A × ℝ))).Countable :=
      countable_iUnion fun a ↦ (E a).countable_toSet
    have h3 := h2.preimage (Prod.mk_right_injective d)
    rw [eq_univ_of_forall (s := Prod.mk d ⁻¹' _) hc] at h3
    exact Cardinal.not_countable_real h3
  let k : Bk C → Total A C q₀ := blk (maps A C) _ (d, ξ)
  have hk : Continuous k := continuous_blk hg _
  have hkD (j o) (b) (hb : b ∈ eo o) : k (block (sgs C) j b) ∉ D :=
    hE (j, o) (d, ξ) (fun h ↦ hξ (mem_iUnion.2 ⟨_, h⟩)) _ ((gl_eo d j hb).trans (by rw [hdt]))
  have hkf (j o) (b) (hb : b ∈ eo o) (hbq : sg b = q₀) :
      k (block (sgs C) j b) = f (A.q (d.s j o), t) :=
    (blk_seam (g := maps A C) (M := fun _ ↦ Bridge.seam C q₀) (i := (d, ξ))
      (mem_seam_of_eo hb hbq)).trans (congrArg f ((gl_eo d j hb).trans (by rw [hdt])))
  by_cases hall : ∀ y, k (base (sgs C) y) ∈ D
  · refine hSd (dg_preimage (f := fun y ↦ k (base (sgs C) y))
      (Continuous.isClosedEmbedding (hk.comp (continuous_base _)) fun y y' hyy ↦ ?_)
        (hd.mono (by rintro _ ⟨y, -, rfl⟩; exact hall y)))
    by_cases hy : base (sgs C) y ∈ Bridge.seam C q₀
    · by_cases hy' : base (sgs C) y' ∈ Bridge.seam C q₀
      · exact (base_mem_pieces.1 hy).trans (base_mem_pieces.1 hy').symm
      · exact base_injective (sgs C) (block_injective (maps A C) (d, ξ) (blk_eq (g := maps A C)
          (M := fun _ ↦ Bridge.seam C q₀) hy' hyy.symm)).symm
    · exact base_injective (sgs C) (block_injective (maps A C) (d, ξ) (blk_eq (g := maps A C)
        (M := fun _ ↦ Bridge.seam C q₀) hy hyy))
  · push Not at hall
    obtain ⟨y, hy⟩ := hall
    obtain ⟨K, j, c, h1, h2, h3, h4⟩ := exists_joining hC hCu hq hCp hS (hD.preimage hk)
      (fun j o b hb ↦ hkD j o b hb) hy
    obtain ⟨b, hb, hbq, hbK⟩ := h4 _ (.inl rfl)
    obtain ⟨b', hb', hbq', hbK'⟩ := h4 _ (.inr rfl)
    have h5 : Disjoint (k '' K) D := disjoint_image_left.2 h3
    have h6 : f (A.q (d.s j none), t) ∈ k '' K := hkf j _ b hb hbq ▸ mem_image_of_mem k hbK
    have h7 : f (A.q (d.s j (some c)), t) ∈ k '' K := hkf j _ b' hb' hbq' ▸ mem_image_of_mem k hbK'
    have h8 := h2.image k hk.continuousOn
    exact hdW j c ⟨fun h ↦ step h (h1.image hk) h8 h5 h6 h7,
      fun h ↦ step h (h1.image hk) h8 h5 h7 h6⟩

end TopologyByExample.OpenProblems.Resolved.Pinch
