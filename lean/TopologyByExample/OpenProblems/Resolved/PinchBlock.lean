/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PinchPath
public import TopologyByExample.OpenProblems.Resolved.PinchRim
import TopologyByExample.OpenProblems.Resolved.AttachCut
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# Neighbourhoods lifted to a sequence of bridges

A neighbourhood in the product of the pinched interval and the interval is lifted to an open subset
of the space with a sequence of bridges. If the limit of the sequence belongs to the rim, then the
lifted set contains, for almost all members of the sequence, all bridges, no bridge, or the second
halves of the bridges with one number. So the rim of the lifted set consists of a subset of one
member of the closed cover and of a zero-dimensional set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval Filter

namespace TopologyByExample.OpenProblems.Resolved.Pinch

open Grid Bridge Attach ClosedUnions

variable {ι : Type} {A : Pinch ι}

theorem isTotallyDisconnected_closure_sdiff (N : Set I) :
    IsTotallyDisconnected (closure N \ N) := by
  intro t ht htp x hx y hy
  by_contra hxy
  wlog h : x < y generalizing x y
  · exact this hy hx (Ne.symm hxy) (lt_of_le_of_ne (not_lt.1 h) (Ne.symm hxy))
  obtain ⟨z, hz⟩ := exists_between h
  have h1 : Icc x y ⊆ t := htp.ordConnected.out hx hy
  obtain ⟨u, hu, huN⟩ := mem_closure_iff.1 (ht (h1 ⟨hz.1.le, hz.2.le⟩)).1 _ isOpen_Ioo hz
  exact (ht (h1 (Ioo_subset_Icc_self hu))).2 huN

namespace Thread

variable (d : Thread A) (N : Nb A)

/-- The times of the points of the lifted set. -/
def times (j : ℕ) (c : ι) : Set I :=
  {τ | ((τ : ℝ) ≤ 1 / 2 → d.fst j τ ∉ N.Q) ∧ (1 / 2 ≤ (τ : ℝ) → d.snd j c τ ∉ N.Q) ∧ d.t ∉ N.S'}

theorem isOpen_times (j : ℕ) (c : ι) : IsOpen (d.times N j c) := by
  have h1 : IsClosed ({τ : I | (τ : ℝ) ≤ 1 / 2} ∩ d.fst j ⁻¹' N.Q) :=
    (isClosed_le continuous_subtypeVal continuous_const).inter
      (N.isClosed_Q.preimage (d.continuous_fst' j))
  have h2 : IsClosed ({τ : I | 1 / 2 ≤ (τ : ℝ)} ∩ d.snd j c ⁻¹' N.Q) :=
    (isClosed_le continuous_const continuous_subtypeVal).inter
      (N.isClosed_Q.preimage (d.continuous_snd' j c))
  have h3 : IsClosed {τ : I | d.t ∈ N.S'} := isClosed_const
  convert ((h1.union h2).union h3).isOpen_compl using 1
  ext τ
  constructor
  · rintro ⟨h4, h5, h6⟩ ((h | h) | h)
    · exact h4 h.1 h.2
    · exact h5 h.1 h.2
    · exact h6 h
  · intro h
    exact ⟨fun h4 h5 ↦ h (.inl (.inl ⟨h4, h5⟩)), fun h4 h5 ↦ h (.inl (.inr ⟨h4, h5⟩)),
      fun h4 ↦ h (.inr h4)⟩

theorem mem_times_low (j : ℕ) (c : ι) {τ : I} (h : (τ : ℝ) ≤ 1 / 4) :
    τ ∈ d.times N j c ↔ d.s j none ∉ N.Q ∧ d.t ∉ N.S' := by
  constructor
  · rintro ⟨h1, -, h3⟩
    exact ⟨d.fst_low j h ▸ h1 (by linarith), h3⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun _ ↦ (d.fst_low j h).symm ▸ h1, fun h4 ↦ by linarith, h2⟩

theorem mem_times_high (j : ℕ) (c : ι) {τ : I} (h : 3 / 4 ≤ (τ : ℝ)) :
    τ ∈ d.times N j c ↔ d.s j (some c) ∉ N.Q ∧ d.t ∉ N.S' := by
  constructor
  · rintro ⟨-, h1, h3⟩
    exact ⟨d.snd_high j c h ▸ h1 (by linarith), h3⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun h4 ↦ by linarith, fun _ ↦ (d.snd_high j c h).symm ▸ h1, h2⟩

theorem zero_notMem (j : ℕ) (c : ι) : (0 : I) ∉ closure (d.times N j c) \ d.times N j c := by
  rintro ⟨h1, h2⟩
  obtain ⟨τ, h3, h4⟩ := mem_closure_iff.1 h1 {τ : I | (τ : ℝ) < 1 / 4}
    (isOpen_lt continuous_subtypeVal continuous_const) (by simp)
  exact h2 ((d.mem_times_low N j c (by simp)).2 ((d.mem_times_low N j c (le_of_lt h3)).1 h4))

theorem one_notMem (j : ℕ) (c : ι) : (1 : I) ∉ closure (d.times N j c) \ d.times N j c := by
  rintro ⟨h1, h2⟩
  obtain ⟨τ, h3, h4⟩ := mem_closure_iff.1 h1 {τ : I | 3 / 4 < (τ : ℝ)}
    (isOpen_lt continuous_const continuous_subtypeVal) (by norm_num)
  exact h2 ((d.mem_times_high N j c (by norm_num)).2 ((d.mem_times_high N j c (le_of_lt h3)).1 h4))

theorem q_mem_iff {s : I} (hs : s ∉ A.Z) : A.q s ∈ A.q '' N.Q ↔ s ∈ N.Q :=
  ⟨fun ⟨x, hx, h⟩ ↦ A.injOn_q s hs x h ▸ hx, fun h ↦ ⟨s, h, rfl⟩⟩

theorem path_mem_low {j : ℕ} {c : ι} {τ : I} (h : (d.path j c τ, d.t) ∈ N.low) :
    τ ∈ d.times N j c := by
  refine ⟨fun h1 h2 ↦ h.1 ?_, fun h1 h2 ↦ h.1 ?_, h.2⟩
  · exact d.path_le j c h1 ▸ ⟨_, h2, rfl⟩
  · exact d.path_ge j c h1 ▸ ⟨_, h2, rfl⟩

theorem path_mem_up {j : ℕ} {c : ι} {τ : I} (h : τ ∈ d.times N j c) :
    (d.path j c τ, d.t) ∈ N.up := by
  obtain ⟨h1, h2, h3⟩ := h
  have hP {s : I} (hs : s ∉ N.Q) : s ∈ N.P := (N.union.ge (mem_univ s)).resolve_right hs
  refine ⟨?_, (N.union_S.ge (mem_univ _)).resolve_right h3⟩
  rcases le_total (τ : ℝ) (1 / 2) with h | h
  · exact d.path_le j c h ▸ ⟨_, hP (h1 h), rfl⟩
  · exact d.path_ge j c h ▸ ⟨_, hP (h2 h), rfl⟩

/-- The limits which belong to the open set: all of them, none of them, or one with a positive
number. -/
theorem trichotomy : (∀ o, d.x o ∉ N.Q) ∨ (∀ o, d.x o ∈ N.Q) ∨
    ∃ c, d.x (some c) ∉ N.Q ∧ ∀ o ≠ some c, d.x o ∈ N.Q := by
  by_cases h1 : ∀ o, d.x o ∉ N.Q
  · exact .inl h1
  by_cases h2 : ∀ o, d.x o ∈ N.Q
  · exact .inr (.inl h2)
  push Not at h1 h2
  obtain ⟨o₁, h1⟩ := h1
  obtain ⟨o₂, h2⟩ := h2
  rcases d.type with h | ⟨e, he, h⟩
  · exact (h2 (h o₂ ▸ h o₁ ▸ h1)).elim
  have key (o) (ho : d.x o ∉ N.Q) : o = some (N.l e) := by
    obtain ⟨e', -, h3, h4⟩ := N.sect (d.x o)
      ⟨d.mem_Z o, (N.union.ge (mem_univ _)).resolve_right ho⟩ (d.x o₁) ⟨d.mem_Z o₁, h1⟩
        ((d.q_eq o).trans (d.q_eq o₁).symm)
    have h5 : e' = e := by
      by_contra hne
      exact (A.disjoint_om e' e hne).le_bot ⟨h3, (d.q_eq o).symm ▸ he⟩
    subst h5
    exact A.unique_sec e' o _ _ (h o) h4
  exact .inr (.inr ⟨N.l e, key o₂ h2 ▸ h2, fun o ho ↦ not_not.1 fun h3 ↦ ho (key o h3)⟩)

/-- Almost all segments lie on the same side as their limits. -/
theorem eventually_side [Finite ι] : ∃ j₀, ∀ j ≥ j₀, (∀ τ, d.fst j τ ∈ N.Q ↔ d.x none ∈ N.Q) ∧
    ∀ c τ, d.snd j c τ ∈ N.Q ↔ d.x (some c) ∈ N.Q := by
  classical
  have hx (o) (h : d.x o ∈ N.Q) : d.x o ∉ N.P := fun h' ↦
    N.disjoint.le_bot ⟨⟨h', h⟩, d.mem_Z o⟩
  obtain ⟨j₀, hj₀⟩ := d.eventually_mem (U := fun o ↦ if d.x o ∈ N.Q then N.Pᶜ else N.Qᶜ)
    (fun o ↦ by
      split_ifs
      · exact N.isClosed_P.isOpen_compl
      · exact N.isClosed_Q.isOpen_compl) (fun o ↦ by
      split_ifs with h
      · exact hx o h
      · exact h)
  have key {o : Option ι} {s : I} (h : s ∈ if d.x o ∈ N.Q then N.Pᶜ else N.Qᶜ) :
      s ∈ N.Q ↔ d.x o ∈ N.Q := by
    split_ifs at h with h1
    · exact iff_of_true ((N.union.ge (mem_univ s)).resolve_left h) h1
    · exact iff_of_false h h1
  exact ⟨j₀, fun j hj ↦ ⟨fun τ ↦ key ((hj₀ j hj).1 τ), fun c τ ↦ key ((hj₀ j hj).2 c τ)⟩⟩

variable {S : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

/-- The parts of the lifted set in the bridges. -/
def lift (C : ι → Set S) (j : ℕ) : Set (Br C) :=
  Bridge.mk '' {w | tau w ∈ d.times N j (arm w)}

omit [TopologicalSpace ι] in
theorem lift_saturated (j : ℕ) : ∀ x ∈ {w : Pre C | tau w ∈ d.times N j (arm w)}, ∀ y,
    Bridge.mk x = Bridge.mk y → y ∈ {w : Pre C | tau w ∈ d.times N j (arm w)} := by
  intro x hx y hxy
  rcases Bridge.mk_eq.1 hxy with rfl | ⟨-, ⟨h1, h2⟩ | ⟨h, h1, h2⟩⟩
  · exact hx
  · have h3 : tau x ∈ d.times N j (arm x) := hx
    rw [h1] at h3
    change tau y ∈ d.times N j (arm y)
    rw [h2]
    exact (d.mem_times_low N j _ (by simp)).2 ((d.mem_times_low N j _ (by simp)).1 h3)
  · have h3 : tau x ∈ d.times N j (arm x) := hx
    change tau y ∈ d.times N j (arm y)
    rwa [h2, ← h1, ← h]

omit [TopologicalSpace ι] in
theorem mk_mem_lift {j : ℕ} {w : Pre C} :
    Bridge.mk w ∈ d.lift N C j ↔ tau w ∈ d.times N j (arm w) :=
  Bridge.mk_mem_image (d.lift_saturated N j)

/-- The lifted set. -/
noncomputable def roof (C : ι → Set S) (q₀ : S) : Set (Bk C) :=
  pieces (sgs C) {y | (∀ o, d.x o ∉ N.Q) ∧ d.t ∉ N.S' ∧ (y = q₀ → A.q (d.x none) ∉ A.q '' N.Q)}
    (d.lift N C)

/-- The zero-dimensional parts of the rim. -/
def bars (C : ι → Set S) (j : ℕ) : Set (Br C) :=
  Bridge.mk '' {w | tau w ∈ closure (d.times N j (arm w)) \ d.times N j (arm w)}

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

theorem bars_spec (j : ℕ) : IsClosed (d.bars N C j) ∧ Cut 1 (d.bars N C j) :=
  cut_one_times (fun c ↦ isClosed_closure.sdiff (d.isOpen_times N j c))
    (fun _ ↦ isTotallyDisconnected_closure_sdiff _) (d.zero_notMem N j)
    (d.one_notMem N j)

omit [TopologicalSpace S] [CompactSpace S] [T2Space S] [Finite ι] in
theorem isOpen_setOf_arm {F : ι → Set I} (hF : ∀ c, IsOpen (F c)) :
    IsOpen {w : Pre C | tau w ∈ F (arm w)} := by
  have h : {w : Pre C | tau w ∈ F (arm w)} =
      ⋃ c, {w | arm w ∈ ({c} : Set ι)} ∩ {w | tau w ∈ F c} := by
    ext w
    simp
  rw [h]
  exact isOpen_iUnion fun c ↦ ((isOpen_discrete _).preimage continuous_arm).inter
    ((hF c).preimage continuous_tau)

omit [CompactSpace S] [T2Space S] [Finite ι] in
theorem isOpen_lift (j : ℕ) : IsOpen (d.lift N C j) :=
  Bridge.isOpen_image (d.lift_saturated N j) (isOpen_setOf_arm (d.isOpen_times N j))

theorem closure_lift (j : ℕ) : closure (d.lift N C j) ⊆ d.lift N C j ∪ d.bars N C j := by
  have h1 : IsClosed {w : Pre C | tau w ∈ closure (d.times N j (arm w))} := by
    have h := isOpen_setOf_arm (C := C) (F := fun c ↦ (closure (d.times N j c))ᶜ)
      fun c ↦ isClosed_closure.isOpen_compl
    convert h.isClosed_compl using 1
    ext w
    exact not_not.symm
  refine (closure_minimal (image_mono (show {w : Pre C | tau w ∈ d.times N j (arm w)} ⊆
    {w | tau w ∈ closure (d.times N j (arm w))} from
      fun w hw ↦ subset_closure hw)) (Bridge.isClosed_image h1)).trans ?_
  rintro _ ⟨w, hw, rfl⟩
  by_cases h : tau w ∈ d.times N j (arm w)
  · exact .inl ⟨w, h, rfl⟩
  · exact .inr ⟨w, ⟨hw, h⟩, rfl⟩

theorem isOpen_roof (q₀ : S) : IsOpen (d.roof N C q₀) := by
  obtain ⟨j₀, hj₀⟩ := d.eventually_side N
  refine isOpen_pieces continuous_sgs (d.isOpen_lift N) ?_
  rintro y ⟨h1, h2, h3⟩
  have h4 (j) (hj : j ∉ Finset.range j₀) (b : Br C) : b ∈ d.lift N C j := by
    obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
    obtain ⟨h5, h6⟩ := hj₀ j (by simpa using hj)
    exact (d.mk_mem_lift N).2 ⟨fun _ h ↦ h1 _ ((h5 _).1 h), fun _ h ↦ h1 _ ((h6 _ _).1 h), h2⟩
  by_cases hp : A.q (d.x none) ∉ A.q '' N.Q
  · exact ⟨univ, Finset.range j₀, isOpen_univ, mem_univ y, fun z _ ↦ ⟨h1, h2, fun _ ↦ hp⟩,
      fun j hj b _ ↦ h4 j hj b⟩
  · exact ⟨{q₀}ᶜ, Finset.range j₀, isOpen_compl_singleton, fun h ↦ hp (h3 h),
      fun z hz ↦ ⟨h1, h2, fun h ↦ (hz h).elim⟩, fun j hj b _ ↦ h4 j hj b⟩

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
theorem low_subset_roof (q₀ : S) : d.g ⁻¹' N.low ⊆ d.roof N C q₀ := by
  refine pieces_ext (fun y hy ↦ ?_) fun j b hb ↦ ?_
  · obtain ⟨h1, h2⟩ : (A.q (d.x none), d.t) ∈ N.low := hy
    exact base_mem_pieces.2 ⟨fun o ho ↦ h1 ⟨_, ho, d.q_eq o⟩, h2, fun _ ↦ h1⟩
  · obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
    exact block_mem_pieces.2 ((d.mk_mem_lift N).2 (d.path_mem_low N hb))

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
theorem roof_subset_up (q₀ : S) : d.roof N C q₀ ⊆ d.g ⁻¹' N.up := by
  refine pieces_ext (fun y hy ↦ ?_) fun j b hb ↦ ?_
  · obtain ⟨h1, h2, -⟩ := base_mem_pieces.1 hy
    exact ⟨⟨_, (N.union.ge (mem_univ _)).resolve_right (h1 none), rfl⟩,
      (N.union_S.ge (mem_univ _)).resolve_right h2⟩
  · obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
    exact d.path_mem_up N ((d.mk_mem_lift N).1 (block_mem_pieces.1 hb))

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
theorem seam_roof {q₀ : S} {x : Bk C} (hx : x ∈ seam C q₀) (h : x ∈ d.roof N C q₀) :
    d.g x ∈ N.low := by
  rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, b, rfl⟩
  · obtain ⟨h1, h2, h3⟩ := base_mem_pieces.1 h
    exact ⟨h3 (base_mem_pieces.1 hx), h2⟩
  · obtain ⟨h1, -⟩ : IsEnd b ∧ sg b ∈ ({q₀} : Set S) := block_mem_pieces.1 hx
    obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
    have h2 := (d.mk_mem_lift N).1 (block_mem_pieces.1 h)
    change (d.path j (arm w) (tau w), d.t) ∈ N.low
    rcases h1 with h1 | h1
    · have h3 : tau w = 0 := h1
      rw [h3] at h2 ⊢
      obtain ⟨h4, h5⟩ := (d.mem_times_low N j _ (by simp)).1 h2
      rw [d.path_zero]
      exact ⟨fun h ↦ h4 ((q_mem_iff N (d.notMem_Z j none)).1 h), h5⟩
    · have h3 : tau w = 1 := h1
      rw [h3] at h2 ⊢
      obtain ⟨h4, h5⟩ := (d.mem_times_high N j _ (by norm_num)).1 h2
      rw [d.path_one]
      exact ⟨fun h ↦ h4 ((q_mem_iff N (d.notMem_Z j _)).1 h), h5⟩

end Thread

end TopologyByExample.OpenProblems.Resolved.Pinch
