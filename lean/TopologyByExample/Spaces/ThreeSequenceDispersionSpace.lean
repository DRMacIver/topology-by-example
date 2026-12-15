/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# A semiregular space with a dispersion point that is not coherent

The witness is countable. It has three sequences of isolated points `a n`, `b n`, `c n`, two
points `u` and `v`, and a point `p`. A neighbourhood of `u` contains final segments of the
sequences `a` and `b`, a neighbourhood of `v` contains final segments of `a` and `c`, and the only
neighbourhood of `p` is the whole space.

* The space is connected, because every nonempty open set covering `p` is the whole space, and
  removing `p` leaves a totally disconnected space: an isolated point is clopen there, and `u`
  and `v` are separated by the open sets `{u} ∪ a ∪ b` and `{v} ∪ a ∪ c`, which meet only in
  isolated points.
* The basic neighbourhoods `{u} ∪ {a n, b n | n ≥ N}`, their analogues at `v`, the isolated
  singletons and the whole space are regular open, and they form a base.
* The sets `{u} ∪ a ∪ b` and `{v} ∪ a ∪ c` are open, hence saturated, and compact (each is a
  union of two convergent sequences with their limits), but their intersection is the infinite
  discrete set of the points `a n`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThreeSequenceDispersionSpace

/-- The points of the witness. -/
inductive Pt : Type
  | p
  | u
  | v
  | a (n : ℕ)
  | b (n : ℕ)
  | c (n : ℕ)
  deriving DecidableEq

/-- The open sets: the whole space is the only open set containing `p`; open sets containing `u`
contain final segments of `a` and `b`, and open sets containing `v` contain final segments of `a`
and `c`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  (Pt.p ∈ U → U = univ) ∧ (Pt.u ∈ U → ∃ N, ∀ n ≥ N, Pt.a n ∈ U ∧ Pt.b n ∈ U) ∧
    (Pt.v ∈ U → ∃ N, ∀ n ≥ N, Pt.a n ∈ U ∧ Pt.c n ∈ U)

/-- The topology of the witness. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨fun _ ↦ rfl, fun _ ↦ ⟨0, fun _ _ ↦ ⟨trivial, trivial⟩⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ ⟨trivial, trivial⟩⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun h ↦ by rw [hs.1 h.1, ht.1 h.2, univ_inter], fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hs.2.1 h.1
      obtain ⟨M, hM⟩ := ht.2.1 h.2
      exact ⟨max N M, fun n hn ↦ ⟨⟨(hN n (le_of_max_le_left hn)).1,
        (hM n (le_of_max_le_right hn)).1⟩, (hN n (le_of_max_le_left hn)).2,
        (hM n (le_of_max_le_right hn)).2⟩⟩
    · obtain ⟨N, hN⟩ := hs.2.2 h.1
      obtain ⟨M, hM⟩ := ht.2.2 h.2
      exact ⟨max N M, fun n hn ↦ ⟨⟨(hN n (le_of_max_le_left hn)).1,
        (hM n (le_of_max_le_right hn)).1⟩, (hN n (le_of_max_le_left hn)).2,
        (hM n (le_of_max_le_right hn)).2⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hU, h⟩
      exact eq_univ_of_univ_subset ((hF U hU).1 h ▸ subset_sUnion_of_mem hU)
    · rintro ⟨U, hU, h⟩
      obtain ⟨N, hN⟩ := (hF U hU).2.1 h
      exact ⟨N, fun n hn ↦ ⟨⟨U, hU, (hN n hn).1⟩, ⟨U, hU, (hN n hn).2⟩⟩⟩
    · rintro ⟨U, hU, h⟩
      obtain ⟨N, hN⟩ := (hF U hU).2.2 h
      exact ⟨N, fun n hn ↦ ⟨⟨U, hU, (hN n hn).1⟩, ⟨U, hU, (hN n hn).2⟩⟩⟩

/-- Open sets of the witness, unfolded. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The isolated points: those of the three sequences. -/
def IsIso : Pt → Prop
  | .a _ => True
  | .b _ => True
  | .c _ => True
  | _ => False

/-- Isolated points have open singletons. -/
theorem isOpen_singleton_of_isIso {z : Pt} (hz : IsIso z) : IsOpen ({z} : Set Pt) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩ <;> rw [mem_singleton_iff] at h <;> subst h <;>
    exact hz.elim

/-- Removing an isolated point from the complement of `p` leaves an open set. -/
theorem isOpen_compl_p_diff {z : Pt} (hz : IsIso z) : IsOpen ({Pt.p}ᶜ \ {z} : Set Pt) := by
  refine ⟨fun h ↦ (h.1 rfl).elim, fun _ ↦ ?_, fun _ ↦ ?_⟩
  all_goals
    refine ⟨(match z with | .a n => n + 1 | .b n => n + 1 | .c n => n + 1 | _ => 0),
      fun n hn ↦ ⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩⟩ <;>
    · rintro rfl
      simp at hn

/-- An isolated point lying in the closure of a set lies in the set. -/
theorem mem_of_mem_closure {z : Pt} (hz : IsIso z) {s : Set Pt} (h : z ∈ closure s) : z ∈ s := by
  obtain ⟨w, hw, hws⟩ := mem_closure_iff.1 h {z} (isOpen_singleton_of_isIso hz) rfl
  rw [mem_singleton_iff] at hw
  exact hw ▸ hws

/-- The basic neighbourhoods of `u`. -/
def nbhdU (N : ℕ) : Set Pt := {x | x = Pt.u ∨ ∃ n ≥ N, x = Pt.a n ∨ x = Pt.b n}

/-- The basic neighbourhoods of `v`. -/
def nbhdV (N : ℕ) : Set Pt := {x | x = Pt.v ∨ ∃ n ≥ N, x = Pt.a n ∨ x = Pt.c n}

theorem isOpen_nbhdU (N : ℕ) : IsOpen (nbhdU N) := by
  refine ⟨?_, fun _ ↦ ⟨N, fun n hn ↦ ⟨Or.inr ⟨n, hn, Or.inl rfl⟩, Or.inr ⟨n, hn, Or.inr rfl⟩⟩⟩, ?_⟩
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h

theorem isOpen_nbhdV (N : ℕ) : IsOpen (nbhdV N) := by
  refine ⟨?_, ?_, fun _ ↦ ⟨N, fun n hn ↦ ⟨Or.inr ⟨n, hn, Or.inl rfl⟩, Or.inr ⟨n, hn, Or.inr rfl⟩⟩⟩⟩
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h

/-- An open set containing `p`, `u` or `v` contains two distinct points `a N` and `a (N + 1)`. -/
theorem exists_a_mem {W : Set Pt} (hW : IsOpen W) {x : Pt} (hx : x ∈ W) (hiso : ¬ IsIso x) :
    ∃ N, Pt.a N ∈ W ∧ Pt.a (N + 1) ∈ W := by
  rcases x with _ | _ | _ | n | n | n
  · rw [hW.1 hx]
    exact ⟨0, trivial, trivial⟩
  · obtain ⟨N, hN⟩ := hW.2.1 hx
    exact ⟨N, (hN N le_rfl).1, (hN (N + 1) (by omega)).1⟩
  · obtain ⟨N, hN⟩ := hW.2.2 hx
    exact ⟨N, (hN N le_rfl).1, (hN (N + 1) (by omega)).1⟩
  all_goals exact (hiso trivial).elim

/-- The regular open sets form a base. -/
theorem semiregularSpace : SemiregularSpace Pt := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  have hreg : ∀ s : Set Pt, IsOpen s → (∀ x, ¬ IsIso x → x ∈ interior (closure s) → x ∈ s) →
      interior (closure s) = s := by
    intro s hs h
    refine subset_antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure hs)
    by_cases hx' : IsIso x
    · exact mem_of_mem_closure hx' (interior_subset hx)
    · exact h x hx' hx
  intro x U hx hU
  by_cases hxi : IsIso x
  · refine ⟨{x}, hreg _ (isOpen_singleton_of_isIso hxi) fun y hy hyW ↦ ?_, rfl,
      singleton_subset_iff.2 hx⟩
    obtain ⟨N, h0, h1⟩ := exists_a_mem isOpen_interior hyW hy
    have e0 := mem_of_mem_closure (z := Pt.a N) trivial (interior_subset h0)
    have e1 := mem_of_mem_closure (z := Pt.a (N + 1)) trivial (interior_subset h1)
    rw [mem_singleton_iff] at e0 e1
    rw [← e1] at e0
    simp at e0
  rcases x with _ | _ | _ | n | n | n
  · refine ⟨univ, by simp, trivial, by rw [hU.1 hx]⟩
  · obtain ⟨N, hN⟩ := hU.2.1 hx
    refine ⟨nbhdU N, hreg _ (isOpen_nbhdU N) fun y hy hyW ↦ ?_, Or.inl rfl, ?_⟩
    · have hWo := isOpen_iff.1 (isOpen_interior (s := closure (nbhdU N)))
      rcases y with _ | _ | _ | m | m | m
      · have := (hWo.1 hyW) ▸ mem_univ (Pt.c N)
        have := mem_of_mem_closure (z := Pt.c N) trivial (interior_subset this)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · exact Or.inl rfl
      · obtain ⟨M, hM⟩ := hWo.2.2 hyW
        have := mem_of_mem_closure (z := Pt.c M) trivial (interior_subset (hM M le_rfl).2)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      all_goals exact (hy trivial).elim
    · rintro y (rfl | ⟨m, hm, rfl | rfl⟩)
      · exact hx
      · exact (hN m hm).1
      · exact (hN m hm).2
  · obtain ⟨N, hN⟩ := hU.2.2 hx
    refine ⟨nbhdV N, hreg _ (isOpen_nbhdV N) fun y hy hyW ↦ ?_, Or.inl rfl, ?_⟩
    · have hWo := isOpen_iff.1 (isOpen_interior (s := closure (nbhdV N)))
      rcases y with _ | _ | _ | m | m | m
      · have := (hWo.1 hyW) ▸ mem_univ (Pt.b N)
        have := mem_of_mem_closure (z := Pt.b N) trivial (interior_subset this)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · obtain ⟨M, hM⟩ := hWo.2.1 hyW
        have := mem_of_mem_closure (z := Pt.b M) trivial (interior_subset (hM M le_rfl).2)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · exact Or.inl rfl
      all_goals exact (hy trivial).elim
    · rintro y (rfl | ⟨m, hm, rfl | rfl⟩)
      · exact hx
      · exact (hN m hm).1
      · exact (hN m hm).2
  all_goals exact (hxi trivial).elim

/-- The space is preconnected: an open set containing `p` is the whole space. -/
instance : PreconnectedSpace Pt where
  isPreconnected_univ := by
    intro U V hU hV _ hUne hVne
    by_cases hp : Pt.p ∈ U
    · rw [hU.1 hp, univ_inter]
      simpa using hVne
    · have hpV : Pt.p ∈ V := by
        rcases (‹univ ⊆ U ∪ V› (mem_univ Pt.p)) with h | h
        · exact (hp h).elim
        · exact h
      rw [hV.1 hpV, inter_univ]
      simpa using hUne

/-- Removing `p` leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl : IsTotallyDisconnected ({Pt.p}ᶜ : Set Pt) := by
  intro t ht htc
  have hiso : ∀ z ∈ t, IsIso z → t ⊆ {z} := by
    intro z hz hiso
    rcases htc.subset_or_subset (isOpen_singleton_of_isIso hiso) (isOpen_compl_p_diff hiso)
      (disjoint_singleton_left.2 fun h ↦ h.2 rfl)
      (fun x hx ↦ by
        by_cases hxz : x = z
        · exact Or.inl hxz
        · exact Or.inr ⟨ht hx, hxz⟩) with h | h
    · exact h
    · exact ((h hz).2 rfl).elim
  intro x hx y hy
  by_cases hx' : IsIso x
  · exact (hiso x hx hx' hy).symm
  by_cases hy' : IsIso y
  · exact hiso y hy hy' hx
  by_contra hxy
  have hU : IsOpen (nbhdU 0) := isOpen_nbhdU 0
  have hV : IsOpen (nbhdV 0) := isOpen_nbhdV 0
  have hcov : t ⊆ nbhdU 0 ∪ nbhdV 0 := by
    intro z hz
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl (Or.inr ⟨m, zero_le, Or.inl rfl⟩)
    · exact Or.inl (Or.inr ⟨m, zero_le, Or.inr rfl⟩)
    · exact Or.inr (Or.inr ⟨m, zero_le, Or.inr rfl⟩)
  have hmemU : ∀ z ∈ t, ¬ IsIso z → (z ∈ nbhdU 0 ↔ z = Pt.u) := by
    intro z hz hz'
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · simp [nbhdU]
    · simp [nbhdU]
    all_goals exact (hz' trivial).elim
  have hmemV : ∀ z ∈ t, ¬ IsIso z → (z ∈ nbhdV 0 ↔ z = Pt.v) := by
    intro z hz hz'
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · simp [nbhdV]
    · simp [nbhdV]
    all_goals exact (hz' trivial).elim
  have hcases : ∀ z ∈ t, ¬ IsIso z → z = Pt.u ∨ z = Pt.v := by
    intro z hz hz'
    rcases hcov hz with h | h
    · exact Or.inl ((hmemU z hz hz').1 h)
    · exact Or.inr ((hmemV z hz hz').1 h)
  have hne : (t ∩ nbhdU 0).Nonempty ∧ (t ∩ nbhdV 0).Nonempty := by
    rcases hcases x hx hx' with rfl | rfl <;> rcases hcases y hy hy' with rfl | rfl
    · exact (hxy rfl).elim
    · exact ⟨⟨_, hx, Or.inl rfl⟩, ⟨_, hy, Or.inl rfl⟩⟩
    · exact ⟨⟨_, hy, Or.inl rfl⟩, ⟨_, hx, Or.inl rfl⟩⟩
    · exact (hxy rfl).elim
  obtain ⟨z, hz, hzU, hzV⟩ := htc _ _ hU hV hcov hne.1 hne.2
  by_cases hz' : IsIso z
  · have := hiso z hz hz' hx
    rw [mem_singleton_iff] at this
    exact hx' (this ▸ hz')
  · rw [hmemU z hz hz'] at hzU
    rw [hmemV z hz hz'] at hzV
    rw [hzU] at hzV
    cases hzV

/-- The point `p` is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint Pt :=
  ⟨⟨Pt.p, isTotallyDisconnected_compl⟩⟩

/-- The sequence `a` converges to `u`. -/
theorem tendsto_a_u : Tendsto Pt.a atTop (𝓝 Pt.u) := by
  refine tendsto_nhds.2 fun s hs hu ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.1 hu
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).1⟩

/-- The sequence `b` converges to `u`. -/
theorem tendsto_b_u : Tendsto Pt.b atTop (𝓝 Pt.u) := by
  refine tendsto_nhds.2 fun s hs hu ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.1 hu
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).2⟩

/-- The sequence `a` converges to `v`. -/
theorem tendsto_a_v : Tendsto Pt.a atTop (𝓝 Pt.v) := by
  refine tendsto_nhds.2 fun s hs hv ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.2 hv
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).1⟩

/-- The sequence `c` converges to `v`. -/
theorem tendsto_c_v : Tendsto Pt.c atTop (𝓝 Pt.v) := by
  refine tendsto_nhds.2 fun s hs hv ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.2 hv
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).2⟩

/-- The space is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace Pt := by
  intro h
  have hK₁ : IsCompact (nbhdU 0) := by
    have : nbhdU 0 = insert Pt.u (range Pt.a) ∪ insert Pt.u (range Pt.b) := by
      ext x
      simp only [nbhdU, ge_iff_le, zero_le, true_and, mem_ofPred_eq, mem_union, mem_insert_iff,
        mem_range]
      constructor
      · rintro (rfl | ⟨n, rfl | rfl⟩)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inl (Or.inr ⟨n, rfl⟩)
        · exact Or.inr (Or.inr ⟨n, rfl⟩)
      · rintro ((rfl | ⟨n, rfl⟩) | (rfl | ⟨n, rfl⟩))
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inl rfl⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inr rfl⟩
    rw [this]
    exact tendsto_a_u.isCompact_insert_range.union tendsto_b_u.isCompact_insert_range
  have hK₂ : IsCompact (nbhdV 0) := by
    have : nbhdV 0 = insert Pt.v (range Pt.a) ∪ insert Pt.v (range Pt.c) := by
      ext x
      simp only [nbhdV, ge_iff_le, zero_le, true_and, mem_ofPred_eq, mem_union, mem_insert_iff,
        mem_range]
      constructor
      · rintro (rfl | ⟨n, rfl | rfl⟩)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inl (Or.inr ⟨n, rfl⟩)
        · exact Or.inr (Or.inr ⟨n, rfl⟩)
      · rintro ((rfl | ⟨n, rfl⟩) | (rfl | ⟨n, rfl⟩))
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inl rfl⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inr rfl⟩
    rw [this]
    exact tendsto_a_v.isCompact_insert_range.union tendsto_c_v.isCompact_insert_range
  have hK := h.isCompact_inter _ _ hK₁ (TopologyByExample.IsOpen.isSaturated (isOpen_nbhdU 0))
    hK₂ (TopologyByExample.IsOpen.isSaturated (isOpen_nbhdV 0))
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ ({Pt.a n} : Set Pt))
    (fun n ↦ isOpen_singleton_of_isIso trivial)
    (by
      rintro x ⟨(rfl | ⟨n, -, rfl | rfl⟩), (h | ⟨m, -, h | h⟩)⟩ <;> cases h
      exact mem_iUnion.2 ⟨n, rfl⟩)
  have hmem : Pt.a (t.sup id + 1) ∈ nbhdU 0 ∩ nbhdV 0 :=
    ⟨Or.inr ⟨_, zero_le, Or.inl rfl⟩, Or.inr ⟨_, zero_le, Or.inl rfl⟩⟩
  obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hmem)
  rw [mem_singleton_iff] at hci
  cases hci
  have : t.sup id + 1 ≤ t.sup id := Finset.le_sup (f := id) hi
  omega

end TopologyByExample.ThreeSequenceDispersionSpace
