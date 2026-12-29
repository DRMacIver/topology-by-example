/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.UniversalSpaces

/-!
# Coordinates for a Ψ-space remainder

A stage records some members of the almost disjoint family and some
coordinates of the desired compactum. The values of a coordinate on the
natural numbers determine its continuous extension to βℕ. We require
that its joint values on ℕ* belong to the current projection, that each
old member has just one joint value, and that every point of the
projection still has a representative avoiding all old members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

/-- An index of the target cube together with a proposed coordinate on the naturals. -/
abbrev Entry := OmegaOne × (ℕ → unitInterval)

/-- The two families built simultaneously in the recursion. -/
structure Frame where
  /-- Sets of naturals used to form the Ψ-space. -/
  sets : Set (Set ℕ)
  /-- The coordinate functions constructed so far, each with its index. -/
  coords : Set Entry

/-- The ultrafilter contains every cofinite set. -/
def Free (p : Ultrafilter ℕ) := (p : Filter ℕ) ≤ cofinite

/-- The ultrafilter contains none of the chosen sets. -/
def Avoids (d : Frame) (p : Ultrafilter ℕ) := ∀ A ∈ d.sets, A ∉ p

/-- The chosen coordinates converge along `p` to the coordinates of `x`. -/
def Matches {K : Type} (c : K → OmegaOne → unitInterval) (d : Frame)
    (p : Ultrafilter ℕ) (x : K) : Prop :=
  ∀ t ∈ d.coords, Ultrafilter.extend t.2 p = c x t.1

/-- Almost disjointness, convergence on the chosen sets, and realisation of the target. -/
structure Valid {K : Type} (c : K → OmegaOne → unitInterval) (d : Frame) : Prop where
  inf : ∀ A ∈ d.sets, A.Infinite
  ad : ∀ A ∈ d.sets, ∀ B ∈ d.sets, A ≠ B → (A ∩ B).Finite
  agrees : ∀ A ∈ d.sets, ∀ p q, Free p → Free q → A ∈ p → A ∈ q →
    ∀ t ∈ d.coords, Ultrafilter.extend t.2 p = Ultrafilter.extend t.2 q
  total : ∀ p, Free p → ∃ x, Matches c d p x
  onto : ∀ x, ∃ p, Free p ∧ Avoids d p ∧ Matches c d p x

/-- Both families in the frame are countable. -/
def Small (d : Frame) := d.sets.Countable ∧ d.coords.Countable

/-- Passage to an extension of both families. -/
structure Grows (d e : Frame) : Prop where
  sets : d.sets ⊆ e.sets
  coords : d.coords ⊆ e.coords

variable {K : Type} {c : K → OmegaOne → unitInterval}
  {d e : Frame} {p q : Ultrafilter ℕ} {A B : Set ℕ} {x : K}

theorem Free.not_finite (hp : Free p) (ha : A ∈ p) : A.Infinite := by
  intro hf
  exact Ultrafilter.compl_notMem_iff.mpr ha (hp hf.compl_mem_cofinite)

theorem free_mem (ha : A.Infinite) : ∃ p, Free p ∧ A ∈ p := by
  have hn : (cofinite ⊓ 𝓟 A).NeBot := by
    rw [inf_principal_neBot_iff]
    intro B hB
    obtain ⟨x, hx, h⟩ := ha.exists_notMem_finite (mem_cofinite.mp hB)
    exact ⟨x, not_not.mp h, hx⟩
  obtain ⟨u, hu⟩ := (cofinite ⊓ 𝓟 A).exists_ultrafilter_le
  exact ⟨u, hu.trans inf_le_left, hu (mem_inf_of_right (mem_principal_self A))⟩

theorem Free.atTop_le (hp : Free p) : (p : Filter ℕ) ≤ atTop := by
  rwa [← Nat.cofinite_eq_atTop]

theorem eventual_of_free {P : ℕ → Prop} (h : ∀ p, Free p → ∀ᶠ n in p, P n) :
    ∀ᶠ n in (atTop : Filter ℕ), P n := by
  rw [← Nat.cofinite_eq_atTop]
  by_contra hn
  obtain ⟨p, hp, hx⟩ := free_mem (show ({n | P n}ᶜ : Set ℕ).Infinite from
    fun hf ↦ hn (mem_cofinite.mpr hf))
  exact Ultrafilter.compl_notMem_iff.mpr (h p hp) hx

theorem ext_lim {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (f : ℕ → Y) (p : Ultrafilter ℕ) :
    Tendsto f (p : Filter ℕ) (𝓝 (Ultrafilter.extend f p)) :=
  ultrafilter_extend_eq_iff.mp rfl

theorem Grows.refl (d : Frame) : Grows d d := ⟨Subset.rfl, Subset.rfl⟩

theorem Grows.trans {f : Frame} (h : Grows d e) (h' : Grows e f) :
    Grows d f := ⟨h.sets.trans h'.sets, h.coords.trans h'.coords⟩

theorem Avoids.restrict (ha : Avoids e p) (he : Grows d e) : Avoids d p :=
  fun _ h ↦ ha _ (he.sets h)

theorem Matches.restrict (ha : Matches c e p x) (he : Grows d e) : Matches c d p x :=
  fun _ h ↦ ha _ (he.coords h)

/-- Take the union of a family of frames component by component. -/
def join {ι : Type} (s : ι → Frame) : Frame :=
  ⟨⋃ i, (s i).sets, ⋃ i, (s i).coords⟩

theorem grows_join {ι : Type} (s : ι → Frame) (i) : Grows (s i) (join s) :=
  ⟨subset_iUnion (fun j ↦ (s j).sets) i, subset_iUnion (fun j ↦ (s j).coords) i⟩

theorem small_join {ι : Type} [Countable ι] (s : ι → Frame) (h : ∀ i, Small (s i)) :
    Small (join s) := ⟨countable_iUnion fun i ↦ (h i).1, countable_iUnion fun i ↦ (h i).2⟩

theorem closed_gap (d : Frame) :
    IsClosed {p | Free p ∧ Avoids d p} := by
  have h₁ : IsClosed {p | Free p} := by
    have he : {p | Free p} =
        ⋂ A ∈ (cofinite : Filter ℕ), {p : Ultrafilter ℕ | A ∈ p} := by
      ext p
      simp only [mem_ofPred_eq, mem_iInter]
      exact ⟨fun h _ ha ↦ h ha, fun h _ ha ↦ h _ ha⟩
    rw [he]
    exact isClosed_biInter fun _ _ ↦ ultrafilter_isClosed_basic _
  have h₂ : IsClosed {p | Avoids d p} := by
    unfold Avoids
    simp only [ofPred_forall]
    exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      (ultrafilter_isOpen_basic _).isClosed_compl
  exact h₁.inter h₂

theorem closed_representatives (c : K → OmegaOne → unitInterval) (d : Frame) (x : K) :
    IsClosed {p | Free p ∧ Avoids d p ∧ Matches c d p x} := by
  have h₃ : IsClosed {p | Matches c d p x} := by
    unfold Matches
    simp only [ofPred_forall]
    exact isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_ultrafilter_extend t.2) continuous_const
  rw [show {p | Free p ∧ Avoids d p ∧ Matches c d p x} =
      {p | Free p ∧ Avoids d p} ∩ {p | Matches c d p x} by ext p; exact and_assoc.symm]
  exact (closed_gap d).inter h₃

theorem valid_join [TopologicalSpace K] [Nonempty K] [CompactSpace K] (hc : Continuous c)
    {ι : Type} [LinearOrder ι] (s : ι → Frame)
    (hv : ∀ i, Valid c (s i)) (hs : ∀ i j, i ≤ j → Grows (s i) (s j)) :
    Valid c (join s) := by
  have grow (i j : ι) := hs i (max i j) (le_max_left ..)
  have grow' (i j : ι) := hs j (max i j) (le_max_right ..)
  constructor
  · intro A hA
    obtain ⟨i, hi⟩ := mem_iUnion.mp hA
    exact (hv i).inf A hi
  · intro A hA B hB hne
    obtain ⟨i, hi⟩ := mem_iUnion.mp hA
    obtain ⟨j, hj⟩ := mem_iUnion.mp hB
    exact (hv _).ad A ((grow i j).sets hi) B ((grow' i j).sets hj) hne
  · intro A hA p q hp hq hpA hqA t ht
    obtain ⟨i, hi⟩ := mem_iUnion.mp hA
    obtain ⟨j, hj⟩ := mem_iUnion.mp ht
    exact (hv _).agrees A ((grow i j).sets hi) _ _ hp hq hpA hqA t ((grow' i j).coords hj)
  · intro p hp
    let F (i : ι) := {x | Matches c (s i) p x}
    have hf (i) : IsClosed (F i) := by
      unfold F Matches
      simp only [ofPred_forall]
      exact isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
        isClosed_eq continuous_const ((continuous_apply t.1).comp hc)
    have hd : Directed (· ⊇ ·) F := fun i j ↦ ⟨max i j, fun _ h ↦ Matches.restrict h (grow i j),
      fun _ h ↦ Matches.restrict h (grow' i j)⟩
    cases isEmpty_or_nonempty ι with
    | inl he => exact ⟨Classical.arbitrary _, fun _ ht ↦
        (mem_iUnion.mp ht).elim fun i _ ↦ isEmptyElim i⟩
    | inr hn =>
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        F hd (fun i ↦ (hv i).total p hp) (fun i ↦ (hf i).isCompact) hf
      refine ⟨x, fun t ht ↦ ?_⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp ht
      exact mem_iInter.mp hx i t hi
  · intro x
    let F (i : ι) := {p | Free p ∧ Avoids (s i) p ∧ Matches c (s i) p x}
    have hf (i) : IsClosed (F i) := closed_representatives ..
    have hd : Directed (· ⊇ ·) F := fun i j ↦ ⟨max i j,
      fun _ h ↦ ⟨h.1, h.2.1.restrict (grow i j), h.2.2.restrict (grow i j)⟩,
      fun _ h ↦ ⟨h.1, h.2.1.restrict (grow' i j), h.2.2.restrict (grow' i j)⟩⟩
    cases isEmpty_or_nonempty ι with
    | inl he =>
      obtain ⟨p, hp, _⟩ := free_mem infinite_univ
      exact ⟨p, hp, fun _ ht ↦ (mem_iUnion.mp ht).elim fun i _ ↦ isEmptyElim i,
        fun _ ht ↦ (mem_iUnion.mp ht).elim fun i _ ↦ isEmptyElim i⟩
    | inr hn =>
      obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        F hd (fun i ↦ (hv i).onto x) (fun i ↦ (hf i).isCompact) hf
      refine ⟨p, (mem_iInter.mp hp (Classical.choice hn)).1, ?_, ?_⟩
      · intro A hA
        obtain ⟨i, hi⟩ := mem_iUnion.mp hA
        exact (mem_iInter.mp hp i).2.1 _ hi
      · intro t ht
        obtain ⟨i, hi⟩ := mem_iUnion.mp ht
        exact (mem_iInter.mp hp i).2.2 _ hi

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
