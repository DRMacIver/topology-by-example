/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraph
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Paths in graphs on dense sets

When vertices are limits of sequences from the chosen dense set, continuous paths
along successively smaller edges reach every vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DenseGraph

section Chains
variable {Y : Type*} [TopologicalSpace Y] {T : Set Y} {y : Y}

/-- A ray tending to a point of the same subspace completes to a path. -/
theorem joinedIn_of_ray {f : ℝ → Y} (hc : ContinuousOn f (Ici 0))
    (ht : Tendsto f atTop (𝓝 y)) (hs : MapsTo f (Ici 0) T) (hy : y ∈ T) :
    JoinedIn T y (f 0) := by
  let g : ℝ → ℝ := fun x ↦ max 0 (x⁻¹ + (-1))
  let F : ℝ → Y := fun x ↦ if x = 0 then y else f (g x)
  have hF0 : F 0 = y := by simp [F]
  refine JoinedIn.ofLine (f := F) ?_ hF0 (by simp [F,g]) ?_
  · intro t _
    by_cases he : t = 0
    · subst t
      refine ContinuousWithinAt.mono (t := Ici (0 : ℝ)) ?_ Icc_subset_Ici_self
      rw [← continuousWithinAt_sdiff_self,Ici_sdiff_left,ContinuousWithinAt,hF0]
      have hg : Tendsto g (𝓝[>] 0) atTop :=
        tendsto_atTop_mono (fun _ ↦ le_max_right _ _)
          (tendsto_atTop_add_const_right _ _ tendsto_inv_nhdsGT_zero)
      refine (ht.comp hg).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with t ht
      simp [F, (show 0 < t from ht).ne']
    · have hg : ContinuousAt g t := by unfold g; fun_prop
      have hh : ContinuousAt (f ∘ g) t := by
        have hw : Tendsto g (𝓝 t) (𝓝[Ici 0] (g t)) :=
          tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within g hg
            (Eventually.of_forall fun _ ↦ le_max_left _ _)
        exact (hc (g t) (le_max_left _ _)).tendsto.comp hw
      apply ContinuousAt.continuousWithinAt
      exact hh.congr (by filter_upwards [isOpen_compl_singleton.mem_nhds he] with x hx
                         simp [F,show x ≠ 0 from hx])
  · rintro _ ⟨t,_,rfl⟩
    unfold F
    split
    · exact hy
    · exact hs (le_max_left _ _)

theorem joinedIn_of_chain (u : ℕ → Y) (p : ∀ n, Path (u n) (u (n + 1)))
    (hmem : ∀ n t, p n t ∈ T) (hy : y ∈ T)
    (ht : ∀ W ∈ 𝓝 y, ∀ᶠ n in atTop, ∀ t, p n t ∈ W) :
    JoinedIn T y (u 0) := by
  let f : ℝ → Y := fun t ↦ (p ⌊t⌋₊).extend (t - ⌊t⌋₊)
  have hm (t : ℝ) (ht : 0 ≤ t) : t - ⌊t⌋₊ ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (Nat.floor_le ht),by linarith [Nat.lt_floor_add_one t]⟩
  have hf : ContinuousOn f (Ici 0) := by
    let K := fun n : ℕ ↦ Icc (n : ℝ) (n+1)
    have hK : LocallyFinite K := by
      intro x
      obtain ⟨m,hm⟩ := exists_nat_gt (x+1)
      refine ⟨Iio (x+1),Iio_mem_nhds (by linarith), (finite_Iio m).subset ?_⟩
      rintro n ⟨t,ht,h'⟩
      exact Nat.cast_lt.mp (lt_of_le_of_lt ht.1 (lt_trans h' hm))
    have hsub : Ici (0 : ℝ) ⊆ ⋃ n, K n := by
      intro t ht
      exact mem_iUnion.mpr ⟨⌊t⌋₊,Nat.floor_le ht,(Nat.lt_floor_add_one t).le⟩
    refine (hK.continuousOn_iUnion (fun _ ↦ isClosed_Icc) fun n ↦ ?_).mono hsub
    apply ((p n).continuous_extend.comp (continuous_id.sub (continuous_const
      (y := (n : ℝ))))).continuousOn.congr
    rintro t ⟨ha,hb⟩
    rcases hb.eq_or_lt with he | hl
    · subst t
      have he : ⌊(n : ℝ) + 1⌋₊ = n+1 := by
        rw [← Nat.cast_add_one,Nat.floor_natCast]
      simp [f,he]
    · have he : ⌊t⌋₊ = n := (Nat.floor_eq_iff ((Nat.cast_nonneg n).trans ha)).mpr ⟨ha,hl⟩
      subst n; rfl
  have h0 : f 0 = u 0 := by simp [f]
  rw [← h0]
  refine joinedIn_of_ray hf ?_ (fun t h ↦ ?_) hy
  · intro W hW
    change ∀ᶠ t in atTop, f t ∈ W
    filter_upwards [(tendsto_nat_floor_atTop (α := ℝ)).eventually (ht W hW),
      eventually_ge_atTop (0 : ℝ)]
      with t h ht
    rw [show f t = _ from (p _).extend_apply (hm t ht)]
    exact h _
  · unfold f
    rw [Path.extend_apply _ (hm t h)]
    exact hmem _ _

end Chains


variable {X : Type*} [TopologicalSpace X] {S : Set X}

theorem join_source (i : DenseGraphEdge S) (t : ℝ) {T : Set (DenseGraph S)}
    (h : v i.a.val ∈ T) (k : ∀ z ≤ t, edge i z ∈ T) :
    JoinedIn T (v i.a.val) (edge i t) := by
  let f : ℝ → DenseGraph S := fun s ↦ edge i (t - s)
  have ht : Tendsto f atTop (𝓝 (v i.a.val)) := by
    intro W hW
    obtain ⟨U,_,ha,r,_,k⟩ := tube_basis hW
    change ∀ᶠ s in atTop, f s ∈ W
    filter_upwards [eventually_gt_atTop (t+r)] with s hs
    exact k (show edge i (t-s) ∈ tube S U r from Or.inr (Or.inl ⟨ha,by linarith⟩))
  simpa [f] using joinedIn_of_ray (show Continuous f by unfold f; fun_prop).continuousOn
    ht (fun s hs ↦ k (t-s) (sub_le_self _ hs)) h

theorem join_target (i : DenseGraphEdge S) (t : ℝ) {T : Set (DenseGraph S)}
    (h : v i.b.val ∈ T) (k : ∀ z ≥ t, edge i z ∈ T) :
    JoinedIn T (v i.b.val) (edge i t) := by
  let f : ℝ → DenseGraph S := fun s ↦ edge i (t + s)
  have ht : Tendsto f atTop (𝓝 (v i.b.val)) := by
    intro W hW
    obtain ⟨U,_,hb,r,_,k⟩ := tube_basis hW
    change ∀ᶠ s in atTop, f s ∈ W
    filter_upwards [eventually_gt_atTop (r-t)] with s hs
    exact k (show edge i (t+s) ∈ tube S U r from Or.inr (Or.inr ⟨hb,by linarith⟩))
  simpa [f] using joinedIn_of_ray (show Continuous f by unfold f; fun_prop).continuousOn
    ht (fun s hs ↦ k (t+s) (le_add_of_nonneg_right hs)) h

theorem vertex_path (a b : S) :
    ∃ p : Path (v (S := S) a.val) (v b.val),
      ∀ (U : Set X) (r : ℝ), a.val ∈ U → b.val ∈ U → ∀ t, p t ∈ tube S U r := by
  by_cases h : a = b
  · subst b
    exact ⟨Path.refl _,fun U r ha _ _ ↦ ha⟩
  let i : DenseGraphEdge S := ⟨a,b,h,0⟩
  let T : Set (DenseGraph S) := {v a.val,v b.val} ∪ range (edge i)
  have hj : JoinedIn T (v a.val) (v b.val) :=
    (join_source i 0 (Or.inl (Or.inl rfl)) (fun z _ ↦ Or.inr (mem_range_self _))).trans
      (join_target i 0 (Or.inl (Or.inr rfl)) (fun z _ ↦ Or.inr (mem_range_self _))).symm
  refine ⟨hj.somePath,fun U r ha hb t ↦ ?_⟩
  have hsub : T ⊆ tube S U r := by
    rintro z ((rfl | h) | ⟨w,rfl⟩)
    · exact ha
    · rw [mem_singleton_iff.mp h]
      exact hb
    · exact Or.inl ⟨ha,hb⟩
  exact hsub (hj.somePath_mem t)


theorem pathConnected_tube {U : Set X} (hne : U.Nonempty) (r : ℝ)
    (hs : ∀ x ∈ U, ∃ u : ℕ → S, (∀ n, (u n).val ∈ U) ∧
      Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)) :
    IsPathConnected (tube S U r) := by
  obtain ⟨x,hx⟩ := hne
  obtain ⟨w,hw,_⟩ := hs x hx
  let a := w 0
  have hv (b : S) (hb : b.val ∈ U) : JoinedIn (tube S U r) (v a.val) (v b.val) := by
    obtain ⟨p,hp⟩ := vertex_path a b
    exact ⟨p,hp U r (hw 0) hb⟩
  refine ⟨v a.val,hw 0,?_⟩
  intro z hz
  cases z with
  | v y =>
    obtain ⟨u,hu,ht⟩ := hs y hz
    choose p hp using fun n ↦ vertex_path (u n) (u (n + 1))
    refine (hv (u 0) (hu 0)).trans (JoinedIn.symm ?_)
    refine joinedIn_of_chain (fun n ↦ v (u n).val) p
      (fun n ↦ hp n U r (hu n) (hu _)) hz ?_
    intro W hW
    obtain ⟨V,hV,hy,s,_,k⟩ := tube_basis hW
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (hV.eventually_mem hy))
    filter_upwards [eventually_ge_atTop N] with n hn
    exact fun t ↦ k (hp n V s (hN n hn) (hN _ (hn.trans (Nat.le_succ _))) t)
  | edge i t =>
    rcases hz with ⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩
    · exact (hv i.a ha).trans (join_source i t ha (fun _ _ ↦ Or.inl ⟨ha,hb⟩))
    · exact (hv i.a ha).trans (join_source i t ha
        (fun s hs ↦ Or.inr (Or.inl ⟨ha,hs.trans_lt ht⟩)))
    · exact (hv i.b hb).trans (join_target i t hb
        (fun s hs ↦ Or.inr (Or.inr ⟨hb,ht.trans_le hs⟩)))

theorem locallyPathConnected_of_seq
    (hs : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ u : ℕ → S, (∀ n, (u n).val ∈ U) ∧
      Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)) :
    LocallyPathConnectedSpace (DenseGraph S) := by
  refine ⟨fun z ↦ ?_⟩
  rw [hasBasis_self]
  intro W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,hx,r,hr,k⟩ := tube_basis hW
    exact ⟨_,(isOpen_tube hU hr).mem_nhds hx,
      pathConnected_tube ⟨x,hx⟩ r (hs U hU),k⟩
  | edge i t =>
    obtain ⟨V,⟨hV,hp⟩,k⟩ := (path_connected_basis t).mem_iff.mp
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_,(isOpenMap_edge i).image_mem_nhds hV,
      hp.image (continuous_edge i),image_subset_iff.mpr k⟩

/-- Fréchet–Urysohn vertices can be approached by sequences of chosen vertices. -/
theorem locallyPathConnected_frechet [FrechetUrysohnSpace X] :
    LocallyPathConnectedSpace (onDense X) := by
  apply locallyPathConnected_of_seq
  intro U hU x hx
  have h : x ∈ closure (U ∩ selected X) := by
    apply mem_closure_iff.mpr
    intro V hV hv
    obtain ⟨y,⟨hy,hy'⟩,hys⟩ := dense_selected.inter_open_nonempty _
      (hU.inter hV) ⟨x,hx,hv⟩
    exact ⟨y,hy',hy,hys⟩
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h
  exact ⟨fun n ↦ ⟨u n,(hu n).2⟩,fun n ↦ (hu n).1,ht⟩

/-- If some countable set is sequentially dense, the graph is path connected and locally path
connected. -/
theorem paths_of_seqClosure [Nonempty X]
    (h : ∃ S : Set X, S.Countable ∧ seqClosure S = univ) :
    PathConnectedSpace (onDense X) ∧ LocallyPathConnectedSpace (onDense X) := by
  have hs : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ u : ℕ → selected X, (∀ n, (u n).val ∈ U) ∧
      Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := by
    intro U hU x hx
    obtain ⟨u, hu, ht⟩ := (seqClosure_selected h).symm ▸ mem_univ x
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht.eventually (hU.eventually_mem hx))
    exact ⟨fun n ↦ ⟨u (n + N), hu _⟩, fun n ↦ hN _ (Nat.le_add_left _ _),
      (tendsto_add_atTop_iff_nat N).mpr ht⟩
  have := locallyPathConnected_of_seq hs
  exact ⟨pathConnectedSpace_iff_connectedSpace.mpr inferInstance, this⟩

/-- When every vertex is chosen, direct edges suffice. -/
theorem locallyPathConnected_full : LocallyPathConnectedSpace (DenseGraph (univ : Set X)) :=
  locallyPathConnected_of_seq fun _ _ x hx ↦
    ⟨fun _ ↦ ⟨x,trivial⟩,fun _ ↦ hx,tendsto_const_nhds⟩

end TopologyByExample.DenseGraph
