/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Cover

/-!
# Choosing the neighbourhoods

At a new point exhaust the countably many earlier centres by finite lists. In
each block avoid the listed neighbourhoods that the required target points already
miss. This ensures eventual avoidance of every earlier basic neighbourhood while
retaining both kinds of convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {f : Blocks T} {p : Point T}

private theorem earlier_misses (h : Built f (prior p)) {q : Point T} (hq : q.Before p) :
    p ∉ tail q (f q) 0 := by
  intro hm
  rcases ((h.valid q hq).bounds hm).1 with he | hb
  · subst q
    exact before_wf.irrefl.irrefl _ hq
  · exact before_wf.irrefl.irrefl _ (hb.trans hq)

private theorem isolated_step (f : Blocks T) (hl : ¬IsSuccLimit p.ht)
    (h : Built f (prior p)) : Admissible f p (fun _ ↦ ∅) := by
  have ht (n : ℕ) : tail p (fun _ ↦ ∅) n = {p} := by
    ext x
    simp only [tail, mem_ofPred_eq, notMem_empty, and_false, exists_false, or_false,
      mem_singleton_iff]
  refine ⟨fun _ ↦ .empty, fun _ _ e ↦ e.elim, ?_, ?_, ?_, fun hl' ↦ (hl hl').elim,
    fun _ ↦ ht 0⟩
  · intro q hq
    refine ⟨0, ?_⟩
    rw [ht, disjoint_singleton_left]
    exact earlier_misses h hq
  · intro s hs
    exact ⟨0, (ht 0).subset.trans (singleton_subset_iff.mpr hs)⟩
  · intro n a ha
    have hn := (not_isSuccLimit_iff.mp hl).resolve_left (not_isMin_of_lt ha)
    rw [isSuccPrelimit_iff_succ_lt] at hn
    push Not at hn
    obtain ⟨d, hd, he⟩ := hn
    refine ⟨d, hd, fun y hy hdy ↦ ?_⟩
    have heq := T.eq_of_prefix hy (le_antisymm (T.height_le hy) (he.trans (succ_le_of_lt hdy)))
    exact Or.inl (Point.ext heq rfl)

private theorem limit_step (hl : IsSuccLimit p.ht) (P : Plan p) (h : Built f (prior p)) :
    ∃ b, Admissible f p b := by
  classical
  have : Nonempty (Point T) := ⟨p⟩
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp (countable_before p)
  let F := fun i ↦ ((Finset.range (i + 1)).image e).filter fun q ↦
    q.Before p ∧ Disjoint (P.target i) (tail q (f q) 0)
  choose b hb ht hu using fun i ↦
    P.cover h i (F i) (fun _ hq ↦ (Finset.mem_filter.mp hq).2)
  refine ⟨b, hb, fun i _ hq ↦ (hu i hq).1, ?_, ?_, ?_, ?_, fun hn ↦ (hn hl).elim⟩
  · intro q hq
    obtain ⟨j, hj⟩ := he hq
    obtain ⟨n, hn⟩ := P.avoids hl hq (h.valid _ hq)
    refine ⟨max n j, disjoint_left.mpr ?_⟩
    rintro r (rfl | ⟨i, hi, hr⟩) hrq
    · exact earlier_misses h hq hrq
    have hj' : j ≤ i := (le_max_right _ _).trans hi
    have hf : q ∈ F i := Finset.mem_filter.mpr
      ⟨Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hj'), hj⟩,
       hq, hn i ((le_max_left _ _).trans hi)⟩
    exact (hu i hr).2.2 q hf hrq
  · intro s hs
    obtain ⟨n, hn⟩ := P.narrow hs
    refine ⟨n, ?_⟩
    rintro r (rfl | ⟨i, hi, hr⟩)
    · exact hs
    · exact hn i hi (hu i hr).2.1
  · intro n _ _
    refine ⟨P.a n, P.bound n, fun y hy hlt ↦ ?_⟩
    rcases (T.height_le hy).eq_or_lt with heq | hlt'
    · exact Or.inl (Point.ext (T.eq_of_prefix hy heq) rfl)
    obtain ⟨i, hi, ht'⟩ := P.covers n hy hlt hlt'
    exact Or.inr ⟨i, hi, ht i ht'⟩
  · intro _ n m hnm
    exact ⟨P.side n, P.top n, Or.inr ⟨n, le_rfl, ht n (Or.inr ⟨rfl, hnm.symm⟩)⟩⟩

/-- The next choice of blocks can always be made. -/
theorem step (h : Built f (prior p)) : ∃ b, Admissible f p b := by
  by_cases hl : IsSuccLimit p.ht
  · obtain ⟨P⟩ := Plan.exists_plan hl
    exact limit_step hl P h
  · exact ⟨_, isolated_step f hl h⟩

/-- The simultaneous construction by well-founded recursion. -/
theorem exists_blocks (T : Tree) : ∃ f : Blocks T, ∀ p, Admissible f p (f p) := by
  classical
  let extend := fun (p : Point T) (u : ∀ q : Point T, q.Before p → ℕ → Set (Point T)) ↦
    fun q ↦ if h : q.Before p then u q h else fun _ ↦ ∅
  let F := fun p u ↦ Classical.epsilon (Admissible (extend p u) p)
  let f : Blocks T := before_wf.fix (C := fun _ ↦ ℕ → Set (Point T)) F
  refine ⟨f, fun p ↦ ?_⟩
  induction p using before_wf.induction with
  | h p ih =>
    let g := extend p (fun q _ ↦ f q)
    have hg (q : Point T) (hq : q.Before p) : g q = f q := dite_eq_left hq
    have h : Built f (prior p) := ⟨fun hq hr ↦ hq.trans hr, ih⟩
    obtain ⟨b, hb⟩ := step h
    have hex : ∃ b, Admissible g p b := ⟨b, hb.congr (fun q hq ↦ (hg q hq).symm)⟩
    have he : f p = Classical.epsilon (Admissible g p) :=
      before_wf.fix_eq (C := fun _ ↦ ℕ → Set (Point T)) F p
    rw [he]
    exact (Classical.epsilon_spec hex).congr hg

/-- Fix one such choice of blocks for the tree. -/
noncomputable def blocks (T : Tree) : Blocks T := (exists_blocks T).choose

/-- The chosen blocks meet all the conditions at each centre. -/
theorem valid (p : Point T) : Admissible (blocks T) p (blocks T p) :=
  (exists_blocks T).choose_spec p

/-- The whole point set now satisfies the initial segment conditions. -/
theorem built (T : Tree) : Built (blocks T) univ :=
  ⟨fun _ _ ↦ mem_univ _, fun p _ ↦ valid p⟩

end Point

end TopologyByExample.SouslinDowker
