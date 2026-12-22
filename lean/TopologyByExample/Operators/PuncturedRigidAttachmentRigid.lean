/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.PuncturedRigidAttachmentDense
import Mathlib.Tactic.TypeStar

/-!
# Rigidity and local connectedness of punctured rigid attachments

Let `N` be a dense subset of a space `X` such that every point of `X` outside `N` has arbitrarily
small open neighbourhoods `W` with `W ∩ N` preconnected (`LocallyPreconnectedTrace`). Then an
open set `s` of `X` and its trace `s ∩ N` can be split into the same numbers of nonempty
disjoint relatively open pieces (`HasOpenSplit`). In particular the trace of a preconnected open
set is preconnected.

The tips of a rigid attachment have such neighbourhoods: the sets of points whose coordinate on
the tip's edge is close to the edge length are compact and shrink to the tip, and their points
away from the tips are joined inside them to the edge by geodesic truncation. Hence:

* the punctured attachment over a locally connected base is locally connected;
* removing a point splits the punctured attachment into as many pieces as it splits the
  attachment. A self-homeomorphism fixes the dense set of branch points whose images lie off
  the base, so the punctured attachment over a Hausdorff preconnected base is rigid whenever
  the sequence has dense range.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
The extension to bases with cut points was written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

/-! ### Open splittings and dense subsets -/

section OpenSplit

variable {X : Type*} [TopologicalSpace X]

/-- `s` can be split by `m` open sets of the ambient space into nonempty pairwise disjoint
relatively open pieces. -/
def HasOpenSplit (s : Set X) (m : ℕ) : Prop :=
  ∃ U : Fin m → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, (U i ∩ s).Nonempty) ∧
    (∀ i j, i ≠ j → Disjoint (U i ∩ s) (U j ∩ s)) ∧ s ⊆ ⋃ i, U i

/-- Every point outside `N` has arbitrarily small open neighbourhoods with preconnected trace
on `N`. -/
def LocallyPreconnectedTrace (N : Set X) : Prop :=
  ∀ c ∉ N, ∀ U ∈ 𝓝 c, ∃ W, IsOpen W ∧ c ∈ W ∧ W ⊆ U ∧ IsPreconnected (W ∩ N)

/-- A set split into `m` open pieces is not covered by fewer than `m` preconnected subsets. -/
theorem HasOpenSplit.le_of_preconnected_cover {s : Set X} {m n : ℕ} (hs : HasOpenSplit s m)
    (V : Fin n → Set X) (hVc : ∀ j, IsPreconnected (V j)) (hVs : ∀ j, V j ⊆ s)
    (hcov : s ⊆ ⋃ j, V j) : m ≤ n := by
  classical
  obtain ⟨U, hUo, hUne, hUdisj, hUcov⟩ := hs
  choose x hx using hUne
  choose j hj using fun i ↦ mem_iUnion.1 (hcov (hx i).2)
  suffices hinj : Injective j by simpa using Fintype.card_le_of_injective j hinj
  intro i₁ i₂ hij
  by_contra hne
  let v : Set X := ⋃ (k : Fin m) (_ : k ≠ i₁), U k
  have hvo : IsOpen v := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hsub : V (j i₁) ⊆ U i₁ ∪ v := fun z hz ↦ by
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hUcov (hVs _ hz))
    by_cases hki : k = i₁
    · exact Or.inl (hki ▸ hk)
    · exact Or.inr (mem_iUnion₂.2 ⟨k, hki, hk⟩)
  have hx₂ : x i₂ ∈ V (j i₁) := by rw [hij]; exact hj i₂
  obtain ⟨z, hzV, hz1, hz2⟩ := hVc (j i₁) (U i₁) v (hUo i₁) hvo hsub ⟨x i₁, hj i₁, (hx i₁).1⟩
    ⟨x i₂, hx₂, mem_iUnion₂.2 ⟨i₂, Ne.symm hne, (hx i₂).1⟩⟩
  obtain ⟨k, hki, hzk⟩ := mem_iUnion₂.1 hz2
  exact Set.disjoint_left.1 (hUdisj i₁ k (Ne.symm hki)) ⟨hz1, hVs _ hzV⟩ ⟨hzk, hVs _ hzV⟩

/-- An open splitting of an open set restricts to a dense subset. -/
theorem HasOpenSplit.inter_dense {s N : Set X} {m : ℕ} (hs : HasOpenSplit s m) (hso : IsOpen s)
    (hN : Dense N) : HasOpenSplit (s ∩ N) m := by
  obtain ⟨U, hUo, hUne, hUdisj, hUcov⟩ := hs
  refine ⟨U, hUo, fun i ↦ ?_, fun i j hij ↦ ?_, fun x hx ↦ hUcov hx.1⟩
  · obtain ⟨y, hyU, hyN⟩ := hN.inter_open_nonempty _ ((hUo i).inter hso) (hUne i)
    exact ⟨y, hyU.1, hyU.2, hyN⟩
  · exact (hUdisj i j hij).mono (inter_subset_inter_right _ inter_subset_left)
      (inter_subset_inter_right _ inter_subset_left)

/-- An open splitting of the trace of an open set on a dense subset with locally preconnected
traces extends to the open set. -/
theorem HasOpenSplit.of_inter_dense {s N : Set X} {m : ℕ} (hs : HasOpenSplit (s ∩ N) m)
    (hso : IsOpen s) (hN : Dense N) (hloc : LocallyPreconnectedTrace N) : HasOpenSplit s m := by
  classical
  obtain ⟨U, hUo, hUne, hUdisj, hUcov⟩ := hs
  let U' : Fin m → Set X := fun i ↦ ⋃₀ {W | IsOpen W ∧ W ∩ (s ∩ N) ⊆ U i}
  have hU'o : ∀ i, IsOpen (U' i) := fun i ↦ isOpen_sUnion fun W hW ↦ hW.1
  have hsub : ∀ i, U i ⊆ U' i := fun i x hx ↦ mem_sUnion_of_mem hx ⟨hUo i, inter_subset_left⟩
  refine ⟨U', hU'o, fun i ↦ ?_, fun i j hij ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨y, hyU, hys, -⟩ := hUne i
    exact ⟨y, hsub i hyU, hys⟩
  · refine Set.disjoint_left.2 fun z hz1 hz2 ↦ ?_
    obtain ⟨W₁, ⟨hW₁o, hW₁⟩, hzW₁⟩ := mem_sUnion.1 hz1.1
    obtain ⟨W₂, ⟨hW₂o, hW₂⟩, hzW₂⟩ := mem_sUnion.1 hz2.1
    obtain ⟨y, ⟨⟨hy1, hy2⟩, hys⟩, hyN⟩ :=
      hN.inter_open_nonempty _ ((hW₁o.inter hW₂o).inter hso) ⟨z, ⟨hzW₁, hzW₂⟩, hz1.2⟩
    exact Set.disjoint_left.1 (hUdisj i j hij) ⟨hW₁ ⟨hy1, hys, hyN⟩, hys, hyN⟩
      ⟨hW₂ ⟨hy2, hys, hyN⟩, hys, hyN⟩
  · by_cases hzN : z ∈ N
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ⟨hz, hzN⟩)
      exact mem_iUnion.2 ⟨i, hsub i hi⟩
    obtain ⟨W, hWo, hzW, hWs, hWc⟩ := hloc z hzN s (hso.mem_nhds hz)
    obtain ⟨w, hwW, hwN⟩ := hN.inter_open_nonempty W hWo ⟨z, hzW⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ⟨hWs hwW, hwN⟩)
    have hWU : W ∩ N ⊆ U i := by
      let v : Set X := ⋃ (k : Fin m) (_ : k ≠ i), U k
      by_contra hnot
      obtain ⟨y, hyWN, hyU⟩ := not_subset.1 hnot
      obtain ⟨k, hk⟩ := mem_iUnion.1 (hUcov ⟨hWs hyWN.1, hyWN.2⟩)
      have hki : k ≠ i := fun h ↦ hyU (h ▸ hk)
      have hcov : W ∩ N ⊆ U i ∪ v := fun x hx ↦ by
        obtain ⟨l, hl⟩ := mem_iUnion.1 (hUcov ⟨hWs hx.1, hx.2⟩)
        by_cases hli : l = i
        · exact Or.inl (hli ▸ hl)
        · exact Or.inr (mem_iUnion₂.2 ⟨l, hli, hl⟩)
      obtain ⟨x, hxWN, hx1, hx2⟩ := hWc (U i) v (hUo i)
        (isOpen_iUnion fun l ↦ isOpen_iUnion fun _ ↦ hUo l) hcov ⟨w, ⟨hwW, hwN⟩, hi⟩
        ⟨y, hyWN, mem_iUnion₂.2 ⟨k, hki, hk⟩⟩
      obtain ⟨l, hli, hxl⟩ := mem_iUnion₂.1 hx2
      exact Set.disjoint_left.1 (hUdisj i l (Ne.symm hli)) ⟨hx1, hWs hxWN.1, hxWN.2⟩
        ⟨hxl, hWs hxWN.1, hxWN.2⟩
    exact mem_iUnion.2 ⟨i, mem_sUnion_of_mem hzW ⟨hWo, fun x hx ↦ hWU ⟨hx.1, hx.2.2⟩⟩⟩

/-- The trace of a preconnected open set on a dense subset with locally preconnected traces is
preconnected. -/
theorem IsPreconnected.inter_dense {V N : Set X} (hV : IsPreconnected V) (hVo : IsOpen V)
    (hN : Dense N) (hloc : LocallyPreconnectedTrace N) : IsPreconnected (V ∩ N) := by
  by_contra hnot
  rw [IsPreconnected] at hnot
  push Not at hnot
  obtain ⟨u, v, hu, hv, hcov, ⟨a, ha⟩, ⟨b, hb⟩, hemp⟩ := hnot
  have hsplit : HasOpenSplit (V ∩ N) 2 := by
    refine ⟨![u, v], Fin.forall_fin_two.2 ⟨hu, hv⟩,
      Fin.forall_fin_two.2 ⟨⟨a, ha.2, ha.1⟩, ⟨b, hb.2, hb.1⟩⟩, ?_, fun x hx ↦ ?_⟩
    · have huv : Disjoint (u ∩ (V ∩ N)) (v ∩ (V ∩ N)) :=
        Set.disjoint_left.2 fun x hx1 hx2 ↦ hemp.subset ⟨hx1.2, hx1.1, hx2.1⟩
      intro i j hij
      fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · exact huv
      · exact huv.symm
      · exact absurd rfl hij
    · rcases hcov hx with h | h
      · exact mem_iUnion.2 ⟨0, h⟩
      · exact mem_iUnion.2 ⟨1, h⟩
  have h2 := (hsplit.of_inter_dense hVo hN hloc).le_of_preconnected_cover ![V]
    (Fin.forall_fin_one.2 hV) (Fin.forall_fin_one.2 subset_rfl)
    (fun x hx ↦ mem_iUnion.2 ⟨0, hx⟩)
  omega

/-- Open splittings of subsets of a subtype correspond to open splittings of their images. -/
theorem hasOpenSplit_image_val {p : X → Prop} {s : Set (Subtype p)} {m : ℕ} :
    HasOpenSplit s m ↔ HasOpenSplit (Subtype.val '' s) m := by
  constructor
  · rintro ⟨U, hUo, hUne, hUdisj, hUcov⟩
    choose O hOo hOpre using fun i ↦ isOpen_induced_iff.1 (hUo i)
    refine ⟨O, hOo, fun i ↦ ?_, fun i j hij ↦ ?_, ?_⟩
    · obtain ⟨x, hxU, hxs⟩ := hUne i
      refine ⟨x.val, ?_, x, hxs, rfl⟩
      rw [← hOpre i] at hxU
      exact hxU
    · refine Set.disjoint_left.2 ?_
      rintro _ ⟨hz1, x, hxs, rfl⟩ ⟨hz2, -⟩
      have h1 : x ∈ U i := by rw [← hOpre i]; exact hz1
      have h2 : x ∈ U j := by rw [← hOpre j]; exact hz2
      exact Set.disjoint_left.1 (hUdisj i j hij) ⟨h1, hxs⟩ ⟨h2, hxs⟩
    · rintro _ ⟨x, hxs, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov hxs)
      refine mem_iUnion.2 ⟨i, ?_⟩
      rw [← hOpre i] at hi
      exact hi
  · rintro ⟨O, hOo, hOne, hOdisj, hOcov⟩
    refine ⟨fun i ↦ Subtype.val ⁻¹' O i, fun i ↦ (hOo i).preimage continuous_subtypeVal,
      fun i ↦ ?_, fun i j hij ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨_, hzO, x, hxs, rfl⟩ := hOne i
      exact ⟨x, hzO, hxs⟩
    · refine Set.disjoint_left.2 fun x hx1 hx2 ↦ ?_
      exact Set.disjoint_left.1 (hOdisj i j hij) ⟨hx1.1, x, hx1.2, rfl⟩ ⟨hx2.1, x, hx1.2, rfl⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hOcov ⟨x, hx, rfl⟩)
      exact mem_iUnion.2 ⟨i, hi⟩

/-- Open splittings are carried along homeomorphisms. -/
theorem HasOpenSplit.image_homeomorph {Y : Type*} [TopologicalSpace Y] (h : X ≃ₜ Y) {s : Set X}
    {m : ℕ} (hs : HasOpenSplit s m) : HasOpenSplit (h '' s) m := by
  obtain ⟨U, hUo, hUne, hUdisj, hUcov⟩ := hs
  refine ⟨fun i ↦ h '' U i, fun i ↦ h.isOpenMap _ (hUo i), fun i ↦ ?_, fun i j hij ↦ ?_, ?_⟩
  · obtain ⟨x, hxU, hxs⟩ := hUne i
    exact ⟨h x, mem_image_of_mem h hxU, mem_image_of_mem h hxs⟩
  · rw [← image_inter h.injective, ← image_inter h.injective]
    exact disjoint_image_of_injective h.injective (hUdisj i j hij)
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov hx)
    exact mem_iUnion.2 ⟨i, mem_image_of_mem h hi⟩

end OpenSplit

open RigidAttachmentsConstruction

namespace RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-- The points of the edge `e` of the `n`-th attached subtree at heights `f t`. -/
def edgePath (n e : ℕ) (hanc : stemEdge n ∈ ancestors e) (f : ℝ → ℝ) (hf0 : ∀ t, 0 < f t)
    (hf1 : ∀ t, f t ≤ edgeLen e) (t : ℝ) : RigidAttachment K d :=
  ⟨(d n, subEdgePt n e (f t) (hf0 t).le (hf1 t)),
    Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hanc (hf0 t) (hf1 t)⟩⟩

theorem ne_zero_of_stemEdge_mem_ancestors {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) :
    e ≠ 0 := by
  rintro rfl
  rw [ancestors, dite_eq_left rfl, Finset.mem_singleton] at hanc
  exact stemEdge_ne_zero n hanc

theorem continuous_edgePath {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) {f : ℝ → ℝ}
    (hf : Continuous f) (hf0 : ∀ t, 0 < f t) (hf1 : ∀ t, f t ≤ edgeLen e) :
    Continuous (edgePath (d := d) n e hanc f hf0 hf1) := by
  have he0 := ne_zero_of_stemEdge_mem_ancestors hanc
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun a ↦ ?_)) _
  by_cases hae : a = e
  · subst hae
    have hfun : (fun t ↦ subEdgePt n a (f t) (hf0 t).le (hf1 t) a) =
        fun t ↦ (⟨f t, (hf0 t).le, (hf1 t).trans (edgeLen_le_one a)⟩ : I) :=
      funext fun t ↦ Subtype.ext (subEdgePt_self n a he0 _ _ _)
    rw [hfun]
    exact hf.subtype_mk _
  · have hconst : (fun t ↦ subEdgePt n e (f t) (hf0 t).le (hf1 t) a) =
        fun _ ↦ subEdgePt n e (f 0) (hf0 0).le (hf1 0) a := by
      funext t
      apply Subtype.ext
      rw [subEdgePt_coord_eq_parent he0 rfl rfl _ _ (attach_pos e).le
          (attach_lt_parent he0).le hae,
        subEdgePt_coord_eq_parent he0 rfl rfl _ _ (attach_pos e).le
          (attach_lt_parent he0).le hae]
    rw [hconst]
    exact continuous_const

omit [TopologicalSpace K] in
theorem edgePath_coord {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) {f : ℝ → ℝ}
    (hf0 : ∀ t, 0 < f t) (hf1 : ∀ t, f t ≤ edgeLen e) (t : ℝ) :
    ((edgePath (d := d) n e hanc f hf0 hf1 t).val.2 e : ℝ) = f t :=
  subEdgePt_self n e (ne_zero_of_stemEdge_mem_ancestors hanc) (f t) (hf0 t).le (hf1 t)

omit [TopologicalSpace K] in
theorem not_isTip_edgePath {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) {f : ℝ → ℝ}
    (hf0 : ∀ t, 0 < f t) (hf1 : ∀ t, f t ≤ edgeLen e) {t : ℝ} (ht : f t < edgeLen e) :
    ¬IsTip (edgePath (d := d) n e hanc f hf0 hf1 t).val := by
  rw [not_isTip_iff]
  exact subEdgePt_lt_edgeLen hanc (hf0 t) ht

omit [TopologicalSpace K] in
/-- A point with a positive coordinate `e` lies in the attached subtree containing `e`. -/
theorem mem_subtree_of_pos {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) {y : RigidAttachment K d}
    (hy : 0 < (y.val.2 e : ℝ)) : y.val.1 = d n ∧ IsSubtreePoint n y.val.2 := by
  have hne : y.val.2 ≠ 0 := fun h ↦ by simp [h] at hy
  obtain ⟨m, h1, hsub⟩ := y.property.resolve_left hne
  obtain rfl : m = n := stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hy)
    hanc
  exact ⟨h1, hsub⟩

/-- The tips of the attachment space have arbitrarily small open neighbourhoods whose points
off the tips form a preconnected set. -/
theorem locallyPreconnectedTrace :
    LocallyPreconnectedTrace {x : RigidAttachment K d | ¬IsTip x.val} := by
  intro c hc U hU
  have hct : IsTip c.val := not_not.1 hc
  obtain ⟨n, e, h1, hanc, he, heq⟩ := exists_eq_tip hct
  have he0 := ne_zero_of_stemEdge_mem_ancestors hanc
  set L := edgeLen e with hLdef
  have hL : 0 < L := edgeLen_pos e
  have hcoord : Continuous fun y : RigidAttachment K d ↦ (y.val.2 e : ℝ) :=
    continuous_subtypeVal.comp
      ((continuous_apply e).comp (continuous_snd.comp continuous_subtypeVal))
  let V : ℕ → Set (RigidAttachment K d) := fun m ↦ {y | L - L / (m + 2) ≤ (y.val.2 e : ℝ)}
  have hsmall : ∀ m : ℕ, 0 < L - L / (m + 2) := fun m ↦ by
    have : L / (m + 2) ≤ L / 2 :=
      div_le_div_of_nonneg_left hL.le two_pos (by linarith [m.cast_nonneg (α := ℝ)])
    linarith
  have hVsub : ∀ m, V m ⊆ range (fiberIncl (d := d) n) := fun m y hy ↦ by
    obtain ⟨hy1, hsub⟩ := mem_subtree_of_pos hanc (lt_of_lt_of_le (hsmall m) hy)
    exact ⟨⟨y.val.2, hsub⟩, Subtype.ext (Prod.ext hy1.symm rfl)⟩
  have hVcl : ∀ m, IsClosed (V m) := fun m ↦ isClosed_le continuous_const hcoord
  have hVc : ∀ m, IsCompact (V m) := fun m ↦
    (isCompact_range (continuous_fiberIncl n)).of_isClosed_subset (hVcl m) (hVsub m)
  have hVanti : Antitone V := fun m m' hmm' y hy ↦ by
    have hy' : L - L / (m' + 2) ≤ (y.val.2 e : ℝ) := hy
    change L - L / (m + 2) ≤ (y.val.2 e : ℝ)
    have : L / (m' + 2) ≤ L / (m + 2) := div_le_div_of_nonneg_left hL.le (by positivity)
      (by have := (Nat.cast_le (α := ℝ)).2 hmm'; linarith)
    linarith
  have hInter : (⋂ m, V m) = {c} := by
    ext y
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hy
      have hye : (y.val.2 e : ℝ) = L := by
        refine le_antisymm (coord_le_len y e) (le_of_not_gt fun hlt ↦ ?_)
        obtain ⟨m, hm⟩ := exists_nat_gt (L / (L - (y.val.2 e : ℝ)))
        have hpos : 0 < L - (y.val.2 e : ℝ) := by linarith
        have h2 := hy m
        have : L / (m + 2) < L - (y.val.2 e : ℝ) := by
          rw [div_lt_iff₀ (by positivity)]
          rw [div_lt_iff₀ hpos] at hm
          nlinarith
        change L - L / (m + 2) ≤ (y.val.2 e : ℝ) at h2
        linarith
      obtain ⟨hy1, hsub⟩ := mem_subtree_of_pos hanc (hye ▸ hL)
      have hyeq := isSubtreePoint_eq_tip hsub hye
      apply Subtype.ext
      refine Prod.ext (hy1.trans h1.symm) ?_
      rw [hyeq, heq]
      funext a
      apply Subtype.ext
      simp only [subEdgePt, hye, hLdef]
    · intro hyc m
      rw [hyc]
      change L - L / (m + 2) ≤ (c.val.2 e : ℝ)
      rw [he]
      linarith [div_pos hL (by positivity : (0 : ℝ) < m + 2)]
  obtain ⟨m, hmU⟩ := exists_subset_nhds_of_isCompact' hVanti.directed_ge hVc hVcl
    (by rw [hInter, nhdsSet_singleton]; exact hU)
  set s := L - L / (m + 2) with hsdef
  have hs0 : 0 < s := hsmall m
  have hsL : s < L := by linarith [div_pos hL (by positivity : (0 : ℝ) < m + 2)]
  let W : Set (RigidAttachment K d) := {y | s < (y.val.2 e : ℝ)}
  have hWo : IsOpen W := isOpen_lt continuous_const hcoord
  refine ⟨W, hWo, by change s < (c.val.2 e : ℝ); rw [he]; exact hsL,
    fun y hy ↦ hmU (by change s ≤ (y.val.2 e : ℝ); exact le_of_lt hy), ?_⟩
  let tq : ℝ := (s + L) / 2
  have htq0 : 0 < tq := by positivity
  have htqs : s < tq := by simp only [tq]; linarith
  have htqL : tq < L := by simp only [tq]; linarith
  let q : RigidAttachment K d :=
    edgePath n e hanc (fun _ ↦ tq) (fun _ ↦ htq0) (fun _ ↦ htqL.le) 0
  refine isPreconnected_of_forall q fun y hy ↦ ?_
  obtain ⟨hyW, hyN⟩ := hy
  have hyW' : s < (y.val.2 e : ℝ) := hyW
  have hyL : (y.val.2 e : ℝ) < L := (not_isTip_iff y).1 hyN e
  have hypos : 0 < (y.val.2 e : ℝ) := hs0.trans hyW'
  obtain ⟨hy1, hsub⟩ := mem_subtree_of_pos hanc hypos
  -- the geodesic from `y` down to its edge
  let r₀ := subPrefixLen e y.val.2 + (y.val.2 e : ℝ)
  let r₁ := subTotalLen y.val.2
  have hr : r₀ ≤ r₁ := by
    have hsum : Summable (fun a ↦ (y.val.2 a : ℝ)) :=
      Summable.of_nonneg_of_le (fun a ↦ (y.val.2 a).property.1) (isSubtreePoint_le_len hsub)
        summable_edgeLen
    have heq' : r₀ = ∑ a ∈ ancestors e, (y.val.2 a : ℝ) := by
      simp only [r₀]
      unfold subPrefixLen strictAncestors
      rw [add_comm, Finset.add_sum_erase (ancestors e) (fun a ↦ (y.val.2 a : ℝ))
        (mem_ancestors_self e)]
    rw [heq']
    exact hsum.sum_le_tsum (ancestors e) (fun a _ ↦ (y.val.2 a).property.1)
  let g : ℝ → RigidAttachment K d := fun r ↦ attachGeodesic r y
  have hg : Continuous g := continuous_attachGeodesic.comp (continuous_id.prodMk continuous_const)
  -- the edge segment between the heights of `y` and `q`
  let a := min (y.val.2 e : ℝ) tq
  let b := max (y.val.2 e : ℝ) tq
  have ha0 : 0 < a := lt_min hypos htq0
  have hbL : b < L := max_lt hyL htqL
  have has : s < a := lt_min hyW' htqs
  let f : ℝ → ℝ := fun t ↦ max a (min t b)
  have hf0 : ∀ t, 0 < f t := fun t ↦ lt_of_lt_of_le ha0 (le_max_left _ _)
  have hfL : ∀ t, f t < L := fun t ↦
    max_lt (lt_of_le_of_lt min_le_max hbL) (lt_of_le_of_lt (min_le_right _ _) hbL)
  have hfs : ∀ t, s < f t := fun t ↦ lt_of_lt_of_le has (le_max_left _ _)
  have hf1 : ∀ t, f t ≤ L := fun t ↦ (hfL t).le
  let E := edgePath (d := d) n e hanc f hf0 hf1
  have hfy : f (y.val.2 e : ℝ) = y.val.2 e := by
    simp only [f, a, b, min_eq_left (le_max_left _ _), max_eq_right (min_le_left _ _)]
  have hftq : f tq = tq := by
    simp only [f, a, b, min_eq_left (le_max_right _ _), max_eq_right (min_le_right _ _)]
  have hp : g r₀ = E (y.val.2 e) := by
    apply Subtype.ext
    refine Prod.ext hy1 ?_
    change subGeodesic r₀ y.val.2 = _
    rw [subGeodesic_at_edge hsub hypos]
    funext a'
    apply Subtype.ext
    simp only [E, edgePath, subEdgePt, hfy]
  have hq : E tq = q := by
    apply Subtype.ext
    refine Prod.ext rfl ?_
    funext a'
    apply Subtype.ext
    simp only [E, q, edgePath, subEdgePt, hftq]
  have hT₁ : g '' Icc r₀ r₁ ⊆ W ∩ {x | ¬IsTip x.val} := by
    rintro _ ⟨r, hr', rfl⟩
    refine ⟨?_, fun h ↦ hyN (isTip_of_isTip_attachGeodesic h)⟩
    change s < (subGeodesic r y.val.2 e : ℝ)
    rw [subGeodesic_eq_of_ge hr'.1]
    exact hyW'
  have hT₂ : E '' Icc a b ⊆ W ∩ {x | ¬IsTip x.val} := by
    rintro _ ⟨t, -, rfl⟩
    refine ⟨?_, not_isTip_edgePath hanc hf0 hf1 (hfL t)⟩
    change s < ((E t).val.2 e : ℝ)
    rw [edgePath_coord]
    exact hfs t
  refine ⟨g '' Icc r₀ r₁ ∪ E '' Icc a b, union_subset hT₁ hT₂, Or.inr ⟨tq, ⟨min_le_right _ _,
    le_max_right _ _⟩, hq⟩, Or.inl ⟨r₁, ⟨hr, le_rfl⟩, attachGeodesic_totalLen y⟩, ?_⟩
  exact (isPreconnected_Icc.image g hg.continuousOn).union (g r₀) ⟨r₀, ⟨le_rfl, hr⟩, rfl⟩
    ⟨y.val.2 e, ⟨min_le_left _ _, le_max_left _ _⟩, hp.symm⟩
    (isPreconnected_Icc.image E (continuous_edgePath hanc
      (continuous_const.max (continuous_id.min continuous_const)) hf0 hf1).continuousOn)

end RigidAttachment

namespace PuncturedRigidAttachment

open RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-- Removing a point splits the punctured attachment into as many open pieces as it splits the
attachment. -/
theorem hasOpenSplit_compl_iff [T2Space K] (x : PuncturedRigidAttachment K d) (m : ℕ) :
    HasOpenSplit ({x}ᶜ : Set (PuncturedRigidAttachment K d)) m ↔
      HasOpenSplit ({x.val}ᶜ : Set (RigidAttachment K d)) m := by
  have himg : Subtype.val '' ({x}ᶜ : Set (PuncturedRigidAttachment K d)) =
      {x.val}ᶜ ∩ {y : RigidAttachment K d | ¬IsTip y.val} := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨fun h ↦ hz (Subtype.ext h), z.property⟩
    · rintro ⟨hy, hyN⟩
      exact ⟨⟨y, hyN⟩, fun h ↦ hy (congrArg Subtype.val h), rfl⟩
  rw [hasOpenSplit_image_val, himg]
  exact ⟨fun h ↦ h.of_inter_dense isOpen_compl_singleton dense_setOf_not_isTip
    locallyPreconnectedTrace, fun h ↦ h.inter_dense isOpen_compl_singleton dense_setOf_not_isTip⟩

omit [TopologicalSpace K] in
theorem not_isTip_treeBranchPt {n k : ℕ} (hk : IsTreeBranch n k) :
    ¬IsTip (treeBranchPt d n k hk).val := by
  rw [not_isTip_iff]
  exact subEdgePt_lt_edgeLen hk (branchAttach_pos k) (branchAttach_lt k)

/-- The branch point of spec `k` of the `n`-th subtree, as a point of the punctured attachment. -/
def branchPt (d : ℕ → K) (n k : ℕ) (hk : IsTreeBranch n k) : PuncturedRigidAttachment K d :=
  ⟨treeBranchPt d n k hk, not_isTip_treeBranchPt hk⟩

theorem hasOpenSplit_branchPt [T2Space K] [PreconnectedSpace K] {n k : ℕ}
    (hk : IsTreeBranch n k) :
    HasOpenSplit ({branchPt d n k hk}ᶜ : Set (PuncturedRigidAttachment K d)) (k + 3) := by
  rw [hasOpenSplit_compl_iff]
  change HasOpenSplit ({treeBranchPt d n k hk}ᶜ : Set (RigidAttachment K d)) (k + 3)
  obtain ⟨U, hUo, hUne, hUdisj, -, hUcov⟩ := treeBranchPt_complement_partition (d := d) hk
  have hUsub : ∀ i, U i ⊆ {treeBranchPt d n k hk}ᶜ := fun i ↦ hUcov ▸ subset_iUnion U i
  refine ⟨U, hUo, fun i ↦ ?_, fun i j hij ↦ ?_, hUcov.symm.subset⟩
  · rw [inter_eq_left.2 (hUsub i)]
    exact hUne i
  · rw [inter_eq_left.2 (hUsub i), inter_eq_left.2 (hUsub j)]
    exact hUdisj hij

theorem le_of_hasOpenSplit_branchPt [T2Space K] [PreconnectedSpace K] {n k m : ℕ}
    (hk : IsTreeBranch n k) {x : PuncturedRigidAttachment K d}
    (hx : x.val = treeBranchPt d n k hk) (h : HasOpenSplit ({x}ᶜ : Set _) m) : m ≤ k + 3 := by
  rw [hasOpenSplit_compl_iff, hx] at h
  obtain ⟨V, -, -, -, hVc, hVcov⟩ := treeBranchPt_complement_partition (d := d) hk
  exact h.le_of_preconnected_cover V hVc (fun j ↦ hVcov ▸ subset_iUnion V j) hVcov.symm.subset

theorem le_two_of_hasOpenSplit_off_base [T2Space K] [PreconnectedSpace K]
    {x : PuncturedRigidAttachment K d} (hoff : x.val.val.2 ≠ 0)
    (hx : ∀ (n k : ℕ) (hk : IsTreeBranch n k), x.val ≠ treeBranchPt d n k hk) {m : ℕ}
    (h : HasOpenSplit ({x}ᶜ : Set _) m) : m ≤ 2 := by
  rw [hasOpenSplit_compl_iff] at h
  obtain ⟨V, hVc, hVcov⟩ := nonTreeBranchPt_complement_le_two_off_base hoff hx
  exact h.le_of_preconnected_cover V hVc (fun j ↦ hVcov ▸ subset_iUnion V j) hVcov.symm.subset

/-- The punctured attachment over a Hausdorff preconnected base along a sequence with dense
range is rigid. -/
theorem rigidSpace [T2Space K] [PreconnectedSpace K]
    (hd_dense : Dense (range d)) : RigidSpace (PuncturedRigidAttachment K d) := by
  refine ⟨fun h ↦ ?_⟩
  have hsplit : ∀ (x : PuncturedRigidAttachment K d) (m : ℕ),
      HasOpenSplit ({x}ᶜ : Set _) m → HasOpenSplit ({h x}ᶜ : Set _) m := fun x m hx ↦ by
    have := hx.image_homeomorph h
    rwa [image_compl_eq h.bijective, image_singleton] at this
  have hsplit' : ∀ (x : PuncturedRigidAttachment K d) (m : ℕ),
      HasOpenSplit ({h x}ᶜ : Set _) m → HasOpenSplit ({x}ᶜ : Set _) m := fun x m hx ↦ by
    have := hx.image_homeomorph h.symm
    rwa [image_compl_eq h.symm.bijective, image_singleton, Homeomorph.symm_apply_apply] at this
  have hfix : ∀ (n k : ℕ) (hk : IsTreeBranch n k), (h (branchPt d n k hk)).val.val.2 ≠ 0 →
      h (branchPt d n k hk) = branchPt d n k hk := by
    intro n k hk hoff
    have h1 := hsplit _ _ (hasOpenSplit_branchPt (d := d) hk)
    have hmem : ∃ (n' k' : ℕ) (hk' : IsTreeBranch n' k'),
        (h (branchPt d n k hk)).val = treeBranchPt d n' k' hk' := by
      by_contra hnot
      push Not at hnot
      have := le_two_of_hasOpenSplit_off_base hoff hnot h1
      omega
    obtain ⟨n', k', hk', hEq⟩ := hmem
    have hle1 : k + 3 ≤ k' + 3 := le_of_hasOpenSplit_branchPt hk' hEq h1
    have h2 : HasOpenSplit ({h (branchPt d n k hk)}ᶜ : Set _) (k' + 3) := by
      have hb : h (branchPt d n k hk) = branchPt d n' k' hk' := Subtype.ext hEq
      rw [hb]
      exact hasOpenSplit_branchPt hk'
    have hle2 : k' + 3 ≤ k + 3 := le_of_hasOpenSplit_branchPt hk rfl (hsplit' _ _ h2)
    obtain rfl : k = k' := by omega
    obtain rfl : n = n' := stemEdge_eq_of_ancestors hk hk'
    exact Subtype.ext hEq
  have hdense : Dense {x : PuncturedRigidAttachment K d |
      ∃ (n k : ℕ) (hk : IsTreeBranch n k), x = branchPt d n k hk} := by
    rw [dense_iff_inter_open]
    rintro U hUo ⟨x, hxU⟩
    obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hUo
    have hxO : x.val ∈ O := by rw [← hOpre] at hxU; exact hxU
    obtain ⟨_, hzO, n, k, hk, rfl⟩ :=
      (dense_treeBranchPts hd_dense).inter_open_nonempty O hOo ⟨x.val, hxO⟩
    refine ⟨branchPt d n k hk, ?_, n, k, hk, rfl⟩
    rw [← hOpre]
    exact hzO
  apply Homeomorph.ext
  intro x
  let O := {x : PuncturedRigidAttachment K d | x.val.val.2 ≠ 0}
  have ho : IsOpen O :=
    (isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      continuous_const).isOpen_compl
  have hd : Dense O := hdense.mono (by
    rintro _ ⟨n, k, hk, rfl⟩
    exact treeBranchPt_snd_ne_zero hk)
  have hgood := hdense.inter_of_isOpen_right (hd.preimage h.isOpenMap) (ho.preimage h.continuous)
  refine congrFun (Continuous.ext_on hgood h.continuous continuous_id ?_) x
  rintro _ ⟨⟨n, k, hk, rfl⟩, hoff⟩
  exact hfix n k hk hoff

/-- The punctured attachment over a locally connected base is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace K] :
    LocallyConnectedSpace (PuncturedRigidAttachment K d) := by
  have hR : LocallyConnectedSpace (RigidAttachment K d) := RigidAttachment.locallyConnectedSpace
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨U', hU'U, hU'o, hxU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hU'o
  have hxO : x.val ∈ O := by rw [← hOpre] at hxU'; exact hxU'
  obtain ⟨V, hVO, hVo, hxV, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hR) x.val O (hOo.mem_nhds hxO)
  refine ⟨Subtype.val ⁻¹' V, fun y hy ↦ hU'U (hOpre ▸ hVO hy), hVo.preimage continuous_subtypeVal,
    hxV, ⟨x, hxV⟩, ?_⟩
  have himg : Subtype.val '' (Subtype.val ⁻¹' V : Set (PuncturedRigidAttachment K d)) =
      V ∩ {y : RigidAttachment K d | ¬IsTip y.val} := by
    rw [image_preimage_eq_inter_range, Subtype.range_coe_subtype]
  rw [← (IsEmbedding.subtypeVal (p := fun y : RigidAttachment K d ↦
    ¬IsTip y.val)).isInducing.isPreconnected_image, himg]
  exact IsPreconnected.inter_dense hVc.isPreconnected hVo dense_setOf_not_isTip
    locallyPreconnectedTrace

end PuncturedRigidAttachment

end TopologyByExample
