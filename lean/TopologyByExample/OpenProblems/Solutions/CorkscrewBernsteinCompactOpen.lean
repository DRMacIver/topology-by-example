/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.TychonoffCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.DeletedCorkscrewBernsteinSpace
public import TopologyByExample.OpenProblems.Solutions.CompactOpenPush
public import TopologyByExample.OpenProblems.Solutions.UniformCorkscrewConeCompactOpen
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# The compact-open homeomorphism groups of the complete Bernstein spaces over the corkscrews

TBE-OP-6011 and TBE-OP-5969: for the complete Bernstein spaces over the Tychonoff corkscrew and
over the deleted Tychonoff corkscrew, the compact-open topology does not make the homeomorphism
group a topological group.

Let `X` be a regular Hausdorff space whose isolated points are dense, with a point `x` that has no
compact neighbourhood and is the limit of isolated points inside each of its neighbourhoods. A
homeomorphism of `X` lifts to the complete Bernstein space `B` over `X` by moving vertices and
the ends of every edge (`CorkscrewBernsteinCompactOpen.liftHomeo`). A compact set `K` of `B` only
involves a compact set of vertices (`CorkscrewBernsteinCompactOpen.isCompact_vertexSet`), and near
`x` its points sit only on edges whose ends both lie in any prescribed neighbourhood of `x`
(`CorkscrewBernsteinCompactOpen.exists_nhds_inside`). So the lift of a transposition of an
isolated point near `x` with an isolated point near `x` and away from those vertices moves the
points of `K` only inside a given neighbourhood of `x`, and the lift of a transposition of two
isolated points away from those vertices fixes `K`, while their composite sends a vertex near `x`
far away (`CorkscrewBernsteinCompactOpen.not_compactOpenHomeoGroup`). Both corkscrews satisfy the
hypotheses at their upper end. Short arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CorkscrewBernsteinCompactOpen

open CompleteBernsteinSpace

section Lift

variable {X : Type*}

/-- The image of an edge under a bijection of the vertices. -/
def liftEdge (σ : X ≃ X) (e : Edge X) : Edge X :=
  ⟨(σ e.val.fst, σ e.val.snd), σ.injective.ne e.property⟩

/-- The self-map of the complete Bernstein space induced by a bijection of the vertices. -/
def liftFun (σ : X ≃ X) : CompleteBernsteinSpace X → CompleteBernsteinSpace X :=
  Sum.map σ (Prod.map (liftEdge σ) id)

theorem liftFun_symm (σ : X ≃ X) (z : CompleteBernsteinSpace X) :
    liftFun σ.symm (liftFun σ z) = z := by
  rcases z with x | ⟨e, s⟩
  · exact congrArg Sum.inl (σ.symm_apply_apply x)
  · exact congrArg Sum.inr (Prod.ext (Subtype.ext (Prod.ext (σ.symm_apply_apply _)
      (σ.symm_apply_apply _))) rfl)

/-- `y` is a vertex of `k`: `k` is the vertex `y` or lies on an edge with an end at `y`. -/
def Attached (y : X) (k : CompleteBernsteinSpace X) : Prop :=
  Sum.elim (fun x ↦ x = y) (fun p : Edge X × OpenB ↦ p.fst.val.fst = y ∨ p.fst.val.snd = y) k

/-- `k` is a vertex in `O` or lies on an edge with both ends in `O`. -/
def Inside (O : Set X) (k : CompleteBernsteinSpace X) : Prop :=
  Sum.elim (· ∈ O) (fun p : Edge X × OpenB ↦ p.fst.val.fst ∈ O ∧ p.fst.val.snd ∈ O) k

theorem liftFun_eq_self {σ : X ≃ X} {k : CompleteBernsteinSpace X}
    (h : ∀ y, Attached y k → σ y = y) : liftFun σ k = k := by
  rcases k with x | ⟨e, s⟩
  · exact congrArg Sum.inl (h x rfl)
  · exact congrArg Sum.inr (Prod.ext (Subtype.ext (Prod.ext (h _ (Or.inl rfl))
      (h _ (Or.inr rfl)))) rfl)

theorem inside_liftFun {σ : X ≃ X} {O : Set X} (hσ : ∀ y ∈ O, σ y ∈ O)
    {k : CompleteBernsteinSpace X} (hk : Inside O k) : Inside O (liftFun σ k) := by
  rcases k with x | ⟨e, s⟩
  · exact hσ x hk
  · exact ⟨hσ _ hk.1, hσ _ hk.2⟩

theorem mem_of_inside {V : Set (CompleteBernsteinSpace X)} {O : Set X}
    (hO : O ⊆ vertex ⁻¹' V)
    (hedge : ∀ u ∈ O, ∀ v ∈ O, ∀ (huv : u ≠ v) (s : OpenB), edgePt ⟨(u, v), huv⟩ s ∈ V)
    {k : CompleteBernsteinSpace X} (hk : Inside O k) : k ∈ V := by
  rcases k with x | ⟨e, s⟩
  · exact hO hk
  · exact hedge _ hk.1 _ hk.2 e.property s

theorem mem_of_attached_inside {y : X} {O : Set X} {k : CompleteBernsteinSpace X}
    (ha : Attached y k) (hk : Inside O k) : y ∈ O := by
  rcases k with x | ⟨e, s⟩
  · exact (show x = y from ha) ▸ hk
  · rcases (show e.val.fst = y ∨ e.val.snd = y from ha) with h | h
    exacts [h ▸ hk.1, h ▸ hk.2]

/-- Distance of an edge point to the nearer end of its edge (`1` at vertices). -/
noncomputable def endDist (k : CompleteBernsteinSpace X) : ℝ :=
  Sum.elim (fun _ ↦ 1) (fun p : Edge X × OpenB ↦ min (dist p.snd.val p₀) (dist p.snd.val p₁)) k

theorem endDist_pos (k : CompleteBernsteinSpace X) : 0 < endDist k := by
  rcases k with x | ⟨e, s⟩
  · exact one_pos
  · exact lt_min (dist_pos.2 s.property.left) (dist_pos.2 s.property.right)

variable [TopologicalSpace X]

theorem continuous_liftFun (σ : X ≃ₜ X) : Continuous (liftFun σ.toEquiv) := by
  refine continuous_def.2 fun W hW ↦ isOpen_iff.2 ⟨hW.1.preimage σ.continuous,
    fun e ↦ hW.2.1 _, fun x hx y hxy ↦ hW.2.2.1 (σ x) hx (σ y) (σ.injective.ne hxy),
    fun x hx ↦ ?_⟩
  obtain ⟨U, hU, hxU, hsub, hedge⟩ := hW.2.2.2 (σ x) hx
  exact ⟨σ ⁻¹' U, hU.preimage σ.continuous, hxU, fun u hu ↦ hsub hu,
    fun u hu v hv huv s ↦ hedge _ hu _ hv _ s⟩

/-- The homeomorphism of the complete Bernstein space induced by a homeomorphism of `X`. -/
def liftHomeo (σ : X ≃ₜ X) : CompleteBernsteinSpace X ≃ₜ CompleteBernsteinSpace X where
  toFun := liftFun σ.toEquiv
  invFun := liftFun σ.symm.toEquiv
  left_inv := liftFun_symm σ.toEquiv
  right_inv := liftFun_symm σ.symm.toEquiv
  continuous_toFun := continuous_liftFun σ
  continuous_invFun := continuous_liftFun σ.symm

/-- A point of `K` near which an ultrafilter of vertices accumulates, through chosen points of
`K` attached to them: either the ultrafilter is principal, or it converges to a vertex `w` of
`K` and eventually the chosen points lie inside each open neighbourhood of `w`. -/
theorem cluster {K : Set (CompleteBernsteinSpace X)} (hK : IsCompact K) (F : Ultrafilter X)
    (φ : X → CompleteBernsteinSpace X)
    (hφ : ∀ᶠ y in (F : Filter X), φ y ∈ K ∧ Attached y (φ y)) :
    (∃ y, ({y} : Set X) ∈ F) ∨ ∃ w, vertex w ∈ K ∧ ∀ O : Set X, IsOpen O → w ∈ O →
      ∀ᶠ y in (F : Filter X), y ∈ O ∧ Inside O (φ y) := by
  obtain ⟨κ, hκK, hκ⟩ := hK.ultrafilter_le_nhds (F.map φ)
    (le_principal_iff.2 (Ultrafilter.mem_map.2 (hφ.mono fun _ h ↦ h.1)))
  rcases κ with w | ⟨e, s⟩
  · refine .inr ⟨w, hκK, fun O hO hw ↦ ?_⟩
    have hW : IsOpen (halfEdgeNbhd O (fun _ ↦ O)
        (fun p q ↦ min (endDist (φ p)) (endDist (φ q)))) :=
      isOpen_halfEdgeNbhd hO (fun _ _ ↦ hO) (fun _ h ↦ h) (fun _ _ ↦ subset_rfl)
        (fun _ _ _ _ ↦ lt_min (endDist_pos _) (endDist_pos _))
    filter_upwards [Ultrafilter.mem_map.1 (hκ (hW.mem_nhds hw)), hφ] with y hy hyK
    obtain ⟨-, ha⟩ := hyK
    replace hy : φ y ∈ halfEdgeNbhd O (fun _ ↦ O)
        (fun p q ↦ min (endDist (φ p)) (endDist (φ q))) := hy
    rcases hk : φ y with x | ⟨e, s⟩
    · rw [hk] at hy ha
      exact ⟨(show x = y from ha) ▸ hy, hy⟩
    rw [hk] at hy ha
    have ha' : e.val.fst = y ∨ e.val.snd = y := ha
    have hle : ∀ p q : X, (p = y ∨ q = y) →
        min (endDist (φ p)) (endDist (φ q)) ≤ min (dist s.val p₀) (dist s.val p₁) := by
      rintro p q (rfl | rfl)
      · exact le_of_le_of_eq (min_le_left _ _) (congrArg endDist hk)
      · exact le_of_le_of_eq (min_le_right _ _) (congrArg endDist hk)
    have hin : Inside O (Sum.inr (e, s) : CompleteBernsteinSpace X) := by
      rcases (hy : (∃ x ∈ O, e.val.fst ∈ O ∧ e.val.snd ∈ O) ∨
          (e.val.fst ∈ O ∧ dist s.val p₀ < min (endDist (φ e.val.fst)) (endDist (φ e.val.snd))) ∨
          (e.val.snd ∈ O ∧ dist s.val p₁ < min (endDist (φ e.val.snd)) (endDist (φ e.val.fst))))
        with ⟨_, _, h⟩ | ⟨_, h⟩ | ⟨_, h⟩
      · exact h
      · exact absurd ((h.trans_le (hle _ _ ha')).trans_le (min_le_left _ _)) (lt_irrefl _)
      · exact absurd ((h.trans_le (hle _ _ ha'.symm)).trans_le (min_le_right _ _))
          (lt_irrefl _)
    exact ⟨mem_of_attached_inside ha hin, hin⟩
  · refine .inl ?_
    have hmem := Ultrafilter.mem_map.1
      (hκ ((isOpenEmbedding_edgePt e).isOpen_range.mem_nhds ⟨s, rfl⟩))
    have h2 : ({e.val.fst} ∪ {e.val.snd} : Set X) ∈ F := by
      filter_upwards [hmem, hφ] with y hy hyK
      obtain ⟨t, ht⟩ := hy
      have ha := hyK.right
      rw [← ht] at ha
      exact (show e.val.fst = y ∨ e.val.snd = y from ha).imp (fun h ↦ h.symm) (fun h ↦ h.symm)
    rcases Ultrafilter.union_mem_iff.1 h2 with h | h
    exacts [⟨_, h⟩, ⟨_, h⟩]

/-- The vertices of the points of `K`. -/
def vertexSet (K : Set (CompleteBernsteinSpace X)) : Set X := {y | ∃ k ∈ K, Attached y k}

theorem isCompact_vertexSet {K : Set (CompleteBernsteinSpace X)} (hK : IsCompact K) :
    IsCompact (vertexSet K) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_
  have hT : vertexSet K ∈ F := le_principal_iff.1 hF
  obtain ⟨y₀, -⟩ := F.nonempty_of_mem hT
  have : Nonempty (CompleteBernsteinSpace X) := ⟨vertex y₀⟩
  choose! φ hφ using fun y (hy : y ∈ vertexSet K) ↦ hy
  rcases cluster hK F φ (Filter.mem_of_superset hT fun y hy ↦ hφ y hy) with ⟨y, hy⟩ | ⟨w, hw, h⟩
  · obtain ⟨z, hz, hzT⟩ := F.nonempty_of_mem (inter_mem hy hT)
    rw [mem_singleton_iff.1 hz] at hzT
    exact ⟨y, hzT, fun S hS ↦ mem_of_superset hy (singleton_subset_iff.2 (mem_of_mem_nhds hS))⟩
  · refine ⟨w, ⟨_, hw, rfl⟩, fun S hS ↦ ?_⟩
    obtain ⟨O, hOS, hO, hwO⟩ := mem_nhds_iff.1 hS
    exact mem_of_superset ((h O hO hwO).mono fun _ h ↦ h.1) hOS

/-- Near `x₀`, other vertices of points of `K` carry only points inside a given neighbourhood. -/
theorem exists_nhds_inside [T2Space X] {K : Set (CompleteBernsteinSpace X)} (hK : IsCompact K)
    (x₀ : X) {U₀ : Set X} (hU₀ : IsOpen U₀) (hx₀ : x₀ ∈ U₀) :
    ∃ U₁ : Set X, IsOpen U₁ ∧ x₀ ∈ U₁ ∧
      ∀ y ∈ U₁, y ≠ x₀ → ∀ k ∈ K, Attached y k → Inside U₀ k := by
  let Bad := {y | y ≠ x₀ ∧ ∃ k ∈ K, Attached y k ∧ ¬Inside U₀ k}
  have hx : x₀ ∉ closure Bad := by
    intro hcl
    obtain ⟨F, hF, hFx⟩ := mem_closure_iff_ultrafilter.1 hcl
    have : Nonempty (CompleteBernsteinSpace X) := ⟨vertex x₀⟩
    choose! φ hφ using fun y (hy : y ∈ Bad) ↦ hy.2
    rcases cluster hK F φ (Filter.mem_of_superset hF fun y hy ↦ ⟨(hφ y hy).1, (hφ y hy).2.1⟩)
      with ⟨y, hy⟩ | ⟨w, -, h⟩
    · obtain ⟨z, hz, hzB⟩ := F.nonempty_of_mem (inter_mem hy hF)
      rw [mem_singleton_iff.1 hz] at hzB
      obtain ⟨z, hz, hz'⟩ := F.nonempty_of_mem
        (inter_mem hy (hFx (isOpen_compl_singleton.mem_nhds (Ne.symm hzB.1))))
      exact hz' hz
    · have hw : w = x₀ := by
        refine tendsto_nhds_unique (f := id) (l := (F : Filter X)) (tendsto_id'.2 fun S hS ↦ ?_)
          (tendsto_id'.2 hFx)
        obtain ⟨O, hOS, hO, hwO⟩ := mem_nhds_iff.1 hS
        exact mem_of_superset ((h O hO hwO).mono fun _ h ↦ h.1) hOS
      subst hw
      obtain ⟨y, hy, hyB⟩ := ((h U₀ hU₀ hx₀).and (Filter.mem_of_superset hF fun y hy ↦ hy)).exists
      exact (hφ y hyB).2.2 hy.2
  refine ⟨U₀ ∩ (closure Bad)ᶜ, hU₀.inter isClosed_closure.isOpen_compl, ⟨hx₀, hx⟩,
    fun y hy hne k hk ha ↦ ?_⟩
  by_contra hin
  exact hy.2 (subset_closure ⟨hne, k, hk, ha, hin⟩)

end Lift

section Main

variable {X : Type*} [TopologicalSpace X]

theorem continuous_swap [T1Space X] [DecidableEq X] {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) : Continuous (Equiv.swap a b) := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y ∈ ({a, b} : Set X)
  · have ho : IsOpen ({y} : Set X) := by
      rcases hy with rfl | hy
      · exact ha
      · exact (show y = b from hy).symm ▸ hb
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  · apply continuousAt_id.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
      (show y ∈ ({a, b}ᶜ : Set X) from hy)] with z hz
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm

theorem exists_lift_swap [T1Space X] [DecidableEq X] {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) :
    ∃ h : CompleteBernsteinSpace X ≃ₜ CompleteBernsteinSpace X,
      ⇑h = liftFun (Equiv.swap a b) :=
  ⟨liftHomeo ⟨Equiv.swap a b, continuous_swap ha hb,
    by simpa [Equiv.symm_swap] using continuous_swap ha hb⟩, rfl⟩

theorem noncompact_exterior [RegularSpace X] (x : X) (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x) :
    ∃ C ∈ 𝓝 x, IsClosed C ∧ ∀ K : Set X, IsCompact K → ¬Cᶜ ⊆ K := by
  by_contra! h
  apply hx
  refine ⟨univ, isCompact_iff_ultrafilter_le_nhds'.mpr ?_, univ_mem⟩
  intro f _
  by_cases hf : (f : Filter X) ≤ 𝓝 x
  · exact ⟨x, trivial, hf⟩
  rw [Filter.le_def] at hf
  push Not at hf
  obtain ⟨S, hS, hn⟩ := hf
  obtain ⟨C, hC, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hS
  obtain ⟨K, hK, hCK⟩ := h C hC hc
  have hm : K ∈ f := Filter.mem_of_superset
    (Ultrafilter.compl_mem_iff_notMem.mpr hn) ((compl_subset_compl.mpr hsub).trans hCK)
  obtain ⟨y, _, hy⟩ := hK.ultrafilter_le_nhds' f hm
  exact ⟨y, trivial, hy⟩

/-- Over a regular Hausdorff space with dense isolated points and a point without compact
neighbourhood approached by isolated points, the complete Bernstein space has no compact-open
topological homeomorphism group. -/
theorem not_compactOpenHomeoGroup [T2Space X] [RegularSpace X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (x : X) (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x)
    (hseq : ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ u : ℕ → X, (∀ n, u n ∈ U ∩ {y : X | IsOpen ({y} : Set X)}) ∧
        Tendsto u atTop (𝓝 x)) :
    ¬CompactOpenHomeoGroup (CompleteBernsteinSpace X) := by
  classical
  obtain ⟨C, hC, hc, hCK⟩ := noncompact_exterior x hx
  have hxi := mem_interior_iff_mem_nhds.mpr hC
  obtain ⟨u, hu, ht⟩ := hseq _ isOpen_interior hxi
  refine CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape (vertex x)
    (ht.isCompact_insert_range.image continuous_vertex)
    (isOpen_openLiftWith (U := interior C) isOpen_interior one_pos) ?_ fun K V hK hV hxV ↦ ?_
  · rintro _ ⟨y, hy, rfl⟩
    exact insert_subset hxi (range_subset_iff.2 fun n ↦ (hu n).1) hy
  obtain ⟨U₀, hU₀, hxU₀, hU₀V, hedge⟩ := hV.2.2.2 x hxV
  obtain ⟨U₁, hU₁, hxU₁, hin⟩ := exists_nhds_inside hK x hU₀ hxU₀
  have hT := isCompact_vertexSet hK
  have hU := (hU₀.inter hU₁).mem_nhds ⟨hxU₀, hxU₁⟩
  obtain ⟨n, hn⟩ := (ht.eventually hU).exists
  have hne : ((U₀ ∩ U₁) \ vertexSet K).Nonempty :=
    Set.not_subset.mp fun h ↦ hx ⟨_, hT, mem_of_superset hU h⟩
  obtain ⟨b, ⟨hbU, hbT⟩, hbo⟩ :=
    hd.inter_open_nonempty _ ((hU₀.inter hU₁).sdiff hT.isClosed) hne
  obtain ⟨c, ⟨hcC, hcT⟩, hco⟩ := hd.inter_open_nonempty _
    (hc.isOpen_compl.sdiff hT.isClosed) (Set.not_subset.mp (hCK _ hT))
  obtain ⟨f, hf⟩ := exists_lift_swap (hu n).2 hbo
  obtain ⟨g, hg⟩ := exists_lift_swap hbo hco
  have hux : u n ≠ x := fun h ↦ hx ⟨{x}, isCompact_singleton, h ▸ (hu n).2.mem_nhds rfl⟩
  refine ⟨f, g, fun k hk ↦ ?_, fun k hk ↦ .inl ?_, vertex (u n),
    mem_image_of_mem _ (mem_insert_of_mem _ (mem_range_self n)), ?_⟩
  · rw [hf]
    by_cases hfix : ∀ y, Attached y k → Equiv.swap (u n) b y = y
    · exact .inl (liftFun_eq_self hfix)
    push Not at hfix
    obtain ⟨y, hy, hmove⟩ := hfix
    have hyu : y = u n := by
      by_contra h
      rcases eq_or_ne y b with rfl | h'
      · exact hbT ⟨k, hk, hy⟩
      · exact hmove (Equiv.swap_apply_of_ne_of_ne h h')
    subst hyu
    have hk' := hin _ hn.2 hux k hk hy
    refine .inr ⟨mem_of_inside hU₀V hedge hk', mem_of_inside hU₀V hedge (inside_liftFun ?_ hk')⟩
    intro z hz
    rw [Equiv.swap_apply_def]
    split_ifs
    exacts [hbU.1, hn.1, hz]
  · rw [hg]
    exact liftFun_eq_self fun y hy ↦ Equiv.swap_apply_of_ne_of_ne
      (fun h ↦ hbT (h ▸ ⟨k, hk, hy⟩)) (fun h ↦ hcT (h ▸ ⟨k, hk, hy⟩))
  · rw [hf, hg]
    intro hmem
    have hc' : vertex c ∈ openLiftWith (interior C) 1 := by
      simpa [liftFun, vertex, Equiv.swap_apply_left] using hmem
    exact hcC (interior_subset hc')

end Main

/-! ### The two corkscrews -/

section Corkscrews

open UniformCorkscrewConeCompactOpen DeletedTychonoffPlank
open TychonoffCorkscrew (gluing)

theorem dense_isolated {Y : Type*} [TopologicalSpace Y] [ScatteredSpace Y] :
    Dense {y : Y | IsOpen ({y} : Set Y)} := by
  rw [dense_iff_inter_open]
  intro U hU ne
  obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
  refine ⟨x, hx, ?_⟩
  change IsOpen ({x} : Set Y)
  apply isOpen_iff_mem_nhds.mpr
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs

/-- **TBE-OP-6011.** The compact-open topology does not make the homeomorphism group of the
complete Bernstein space over the Tychonoff corkscrew a topological group. -/
theorem op6011 : ¬CompactOpenQuestions.CompactOpenGroupTychonoffCorkscrewBernsteinSpace := by
  have := TychonoffCorkscrew.scatteredSpace
  refine not_compactOpenHomeoGroup dense_isolated .pos pos_not_compact_nhds fun U ho hu ↦ ?_
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
  refine ⟨fun n ↦ gluing.chart ((n : ℤ) + N) corner,
    fun n ↦ ⟨hN _ (by omega) _, isOpen_chart_corner _⟩, ?_⟩
  apply (gluing.tendsto_pos fun _ ↦ corner).comp (f := fun n : ℕ ↦ (n : ℤ) + N)
  refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
  exact fun i hi ↦ by omega

theorem deleted_pos_not_compact_nhds :
    ¬∃ K : Set DeletedTychonoffCorkscrew.Space,
      IsCompact K ∧ K ∈ 𝓝 DeletedTychonoffCorkscrew.pos := by
  rintro ⟨K, hk, hm⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  obtain ⟨N, hN⟩ := (DeletedTychonoffCorkscrew.isOpen_iff.mp ho).2 hu
  have hpre : DeletedTychonoffCorkscrew.chart N ⁻¹' K = univ :=
    eq_univ_of_forall fun y ↦ hs (hN N le_rfl y)
  exact plank_not_isCompact
    (hpre ▸ (DeletedTychonoffCorkscrew.closedEmbedding_chart N).isCompact_preimage hk)

/-- **TBE-OP-5969.** The compact-open topology does not make the homeomorphism group of the
complete Bernstein space over the deleted Tychonoff corkscrew a topological group. -/
theorem op5969 : ¬CompactOpenQuestions.CompactOpenGroupDeletedCorkscrewBernsteinSpace := by
  have := DeletedTychonoffCorkscrew.scatteredSpace
  refine not_compactOpenHomeoGroup dense_isolated DeletedTychonoffCorkscrew.pos
    deleted_pos_not_compact_nhds fun U ho hu ↦ ?_
  obtain ⟨N, hN⟩ := (DeletedTychonoffCorkscrew.isOpen_iff.mp ho).2 hu
  refine ⟨fun n ↦ DeletedTychonoffCorkscrew.chart ((n : ℤ) + N) corner,
    fun n ↦ ⟨hN _ (by omega) _, ?_⟩, ?_⟩
  · have h := (isOpen_chart_corner ((n : ℤ) + N)).preimage
      (continuous_subtypeVal (p := (· ∈ ({.neg} : Set TychonoffCorkscrew.Space)ᶜ)))
    rwa [show Subtype.val ⁻¹' {gluing.chart ((n : ℤ) + N) corner} =
      ({DeletedTychonoffCorkscrew.chart ((n : ℤ) + N) corner} : Set _) from
      ext fun z ↦ (Subtype.ext_iff (a2 := DeletedTychonoffCorkscrew.chart _ corner)).symm] at h
  rw [tendsto_subtype_rng]
  apply (gluing.tendsto_pos fun _ ↦ corner).comp (f := fun n : ℕ ↦ (n : ℤ) + N)
  refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
  exact fun i hi ↦ by omega

end Corkscrews

end TopologyByExample.OpenProblems.Solutions.CorkscrewBernsteinCompactOpen
