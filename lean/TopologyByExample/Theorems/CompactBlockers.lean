/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Compact
import Mathlib.SetTheory.Ordinal.Family

/-!
# Finite transversals for closed sets

On a compact space of cardinality less than the continuum, a family of closed sets has a
finite transversal if every sequence from the family has a point in infinitely many terms.
No separation axiom is needed.

Rank a closed set when some finite set meets all its nonempty closed subsets that have
no earlier rank. An unranked closed set splits into two disjoint unranked closed sets.
Iteration would give a distinct point on every branch of the binary tree. Once all
closed sets have ranks, choosing each term to avoid the finite sets attached to earlier
intersections makes infinitely many visits to any one point impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample

namespace CompactBlockers

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A set enters at stage `α` if a finite set meets all of its nonempty closed subsets
which have not entered at a strictly earlier stage. -/
private def stage (s : Set X) (α : Ordinal.{u}) : Prop :=
  ∃ b : Set X, b.Finite ∧ ∀ t : Set X, IsClosed t → t.Nonempty → t ⊆ s → Disjoint t b →
    ∃ β : Iio α, stage t β.val
termination_by α
decreasing_by exact β.property

private def Ranked (s : Set X) : Prop := {α | stage s α}.Nonempty

private noncomputable def rank (s : Set X) : Ordinal.{u} := sInf {α | stage s α}

private theorem stage_rank {s : Set X} (hs : Ranked s) : stage s (rank s) :=
  csInf_mem (s := {α | stage s α}) hs

private theorem exists_blocker {s : Set X} (hs : Ranked s) :
    ∃ b : Set X, b.Finite ∧ ∀ t : Set X, IsClosed t → t.Nonempty → t ⊆ s → Disjoint t b →
      Ranked t ∧ rank t < rank s := by
  have h := stage_rank hs
  rw [stage] at h
  obtain ⟨b, hb, hstep⟩ := h
  refine ⟨b, hb, fun t ht hne hts hd ↦ ?_⟩
  obtain ⟨β, hβ⟩ := hstep t ht hne hts hd
  exact ⟨⟨β.val, hβ⟩, (csInf_le' (s := {α | stage t α}) hβ).trans_lt β.property⟩

private theorem avoid_finite {s : Set X} (hs : ¬ Ranked s) {b : Set X} (hb : b.Finite) :
    ∃ t : Set X, IsClosed t ∧ t.Nonempty ∧ t ⊆ s ∧ Disjoint t b ∧ ¬ Ranked t := by
  by_contra! h
  refine hs ⟨⨆ t : Set X, rank t + 1, ?_⟩
  change stage s _
  rw [stage]
  exact ⟨b, hb, fun t ht hne hts hd ↦
    ⟨⟨rank t, Ordinal.lt_iSup_add_one rank t⟩, stage_rank (h t ht hne hts hd)⟩⟩

private theorem unranked_nonempty {s : Set X} (hs : ¬ Ranked s) : s.Nonempty := by
  obtain ⟨_, _, ht, hts, _⟩ := avoid_finite hs finite_empty
  exact ht.mono hts

/-- A ranked overlap between two unranked closed sets can be removed by shrinking
the first set. -/
private theorem shrink {a b : Set X} (ha : ¬ Ranked a) (hcb : IsClosed b)
    (hr : Ranked (a ∩ b)) :
    ∃ t : Set X, IsClosed t ∧ ¬ Ranked t ∧ t ⊆ a ∧ Disjoint t b := by
  induction h : rank (a ∩ b) using WellFoundedLT.induction generalizing a with
  | ind α ih =>
    obtain ⟨d, hdf, hstep⟩ := exists_blocker hr
    obtain ⟨t, ht, -, hta, htd, htr⟩ := avoid_finite ha hdf
    by_cases htb : Disjoint t b
    · exact ⟨t, ht, htr, hta, htb⟩
    obtain ⟨htr', hlt⟩ := hstep (t ∩ b) (ht.inter hcb)
      (not_disjoint_iff_nonempty_inter.mp htb) (inter_subset_inter_left _ hta)
      (htd.mono_left inter_subset_left)
    obtain ⟨u, hu, hur, hut, hub⟩ := ih _ (hlt.trans_eq h) htr htr' rfl
    exact ⟨u, hu, hur, hut.trans hta, hub⟩

private abbrev Large (X : Type u) [TopologicalSpace X] :=
  {s : Set X // IsClosed s ∧ ¬ Ranked s}

variable [CompactSpace X]

/-- If every two unranked closed subsets met, their intersections would also be
unranked. Compactness would then provide a point in all of them. -/
private theorem split (s : Large X) :
    ∃ f : Bool → Large X, (∀ i, (f i).val ⊆ s.val) ∧
      Disjoint (f false).val (f true).val := by
  classical
  by_contra h
  let I := {t : Large X // t.val ⊆ s.val}
  let S : I → Set X := fun i ↦ i.val.val
  have : Nonempty I := ⟨⟨s, Subset.rfl⟩⟩
  have hdir : Directed (· ⊇ ·) S := by
    intro i j
    have hr : ¬ Ranked (S i ∩ S j) := by
      intro hr
      obtain ⟨t, ht, htr, hti, hd⟩ := shrink i.val.property.2 j.val.property.1 hr
      apply h
      refine ⟨(fun b ↦ if b then j.val else ⟨t, ht, htr⟩), ?_, hd⟩
      rintro (_ | _)
      · exact hti.trans i.property
      · exact j.property
    exact ⟨⟨⟨S i ∩ S j, i.val.property.1.inter j.val.property.1, hr⟩,
      inter_subset_left.trans i.property⟩, inter_subset_left, inter_subset_right⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S
    hdir (fun i ↦ unranked_nonempty i.val.property.2)
    (fun i ↦ i.val.property.1.isCompact) (fun i ↦ i.val.property.1)
  obtain ⟨t, ht, -, hts, hd, htr⟩ := avoid_finite s.property.2 (finite_singleton x)
  exact disjoint_left.mp hd (mem_iInter.mp hx ⟨⟨t, ht, htr⟩, hts⟩) rfl

/-- An unranked closed set supplies a distinct point for each infinite binary sequence. -/
private theorem continuum_le (s : Large X) : Cardinal.continuum ≤ Cardinal.mk X := by
  choose child hsub hdis using split (X := X)
  let path (a : ℕ → Bool) : ℕ → Large X :=
    Nat.rec s fun n t ↦ child t (a n)
  have branch (a : ℕ → Bool) : ∃ x, ∀ n, x ∈ (path a n).val := by
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (path a n).val) (fun n ↦ hsub (path a n) (a n))
      (fun n ↦ unranked_nonempty (path a n).property.2) s.property.1.isCompact
      (fun n ↦ (path a n).property.1)
    exact ⟨x, mem_iInter.mp hx⟩
  choose p hp using branch
  have hinj : Function.Injective p := by
    intro a b h
    have bit (n : ℕ) (hn : path a n = path b n) : a n = b n := by
      have ha : p a ∈ (child (path a n) (a n)).val := hp a (n + 1)
      have hb : p b ∈ (child (path b n) (b n)).val := hp b (n + 1)
      rw [h, hn] at ha
      have hd := disjoint_left.mp (hdis (path b n))
      cases hi : a n <;> cases hj : b n
      · rfl
      · rw [hi] at ha
        rw [hj] at hb
        exact (hd ha hb).elim
      · rw [hi] at ha
        rw [hj] at hb
        exact (hd hb ha).elim
      · rfl
    have same (n : ℕ) : path a n = path b n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        change child (path a n) (a n) = child (path b n) (b n)
        rw [bit n ih, ih]
    exact funext fun n ↦ bit n (same n)
  simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.two_power_aleph0, Cardinal.lift_continuum, Cardinal.lift_uzero] using
      Cardinal.lift_mk_le_lift_mk_of_injective hinj

private theorem ranked (hsize : Cardinal.mk X < Cardinal.continuum) (s : Set X) :
    Ranked s := by
  by_contra h
  obtain ⟨t, ht, -, -, -, hn⟩ := avoid_finite h finite_empty
  exact hsize.not_ge (continuum_le ⟨t, ht, hn⟩)

/-- Keep all finite intersections of terms already chosen. Each new term must miss
the finite sets that witness the ranks of all these intersections. -/
private theorem transversal {Y : Type*} (hsize : Cardinal.mk X < Cardinal.continuum)
    (F : Y → Set X) (hclosed : ∀ y, IsClosed (F y))
    (hseq : ∀ s : ℕ → Y, ∃ x, ∃ᶠ n in atTop, x ∈ F (s n)) :
    ∃ T : Set X, T.Finite ∧ ∀ y, ∃ x ∈ T, x ∈ F y := by
  by_contra! h
  choose B hfin hstep using fun s : Set X ↦ exists_blocker (ranked hsize s)
  let Family := {C : Set (Set X) // C.Finite}
  have miss (C : Family) : ∃ y, ∀ s ∈ C.val, Disjoint (F y) (B s) := by
    obtain ⟨y, hy⟩ := h _ (C.property.biUnion fun s _ ↦ hfin s)
    exact ⟨y, fun s hs ↦ disjoint_left.mpr fun x hx hxs ↦
      hy x (mem_biUnion hs hxs) hx⟩
  choose pick hpick using miss
  let next (C : Family) : Family :=
    ⟨C.val ∪ (fun s ↦ s ∩ F (pick C)) '' C.val,
      C.property.union (C.property.image _)⟩
  let hist : ℕ → Family := Nat.rec ⟨{univ}, finite_singleton _⟩ fun _ C ↦ next C
  have hmono : Monotone fun n ↦ (hist n).val :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  obtain ⟨x, hx⟩ := hseq fun n ↦ pick (hist n)
  let R := {α : Ordinal.{u} | ∃ n, ∃ s ∈ (hist n).val, IsClosed s ∧ x ∈ s ∧ rank s = α}
  have hne : R.Nonempty :=
    ⟨rank (univ : Set X), 0, univ, rfl, isClosed_univ, mem_univ x, rfl⟩
  obtain ⟨n, s, hs, hsc, hxs, hr⟩ := csInf_mem hne
  obtain ⟨j, hj, hxj⟩ := frequently_atTop.mp hx n
  have hsj : s ∈ (hist j).val := hmono hj hs
  have ht : s ∩ F (pick (hist j)) ∈ (hist (j + 1)).val :=
    Or.inr ⟨s, hsj, rfl⟩
  have htc := hsc.inter (hclosed (pick (hist j)))
  have htx : x ∈ s ∩ F (pick (hist j)) := ⟨hxs, hxj⟩
  have hlt := (hstep s _ htc ⟨x, htx⟩ inter_subset_left
    ((hpick _ s hsj).mono_left inter_subset_right)).2
  exact (hlt.trans_eq hr).not_ge (csInf_le' (s := R) ⟨j + 1, _, ht, htc, htx, rfl⟩)

end CompactBlockers

/-- For a family of closed sets, if every sequence of members contains some point of a
fixed compact set infinitely often, and the compact set has cardinality strictly below
the continuum, then finitely many of its points meet every member of the family. -/
public theorem compact_finite_transversal {X Y : Type*} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K) (hsize : Cardinal.mk K < Cardinal.continuum)
    (F : Y → Set X) (hclosed : ∀ y, IsClosed (F y))
    (hseq : ∀ s : ℕ → Y, ∃ x ∈ K, ∃ᶠ n in atTop, x ∈ F (s n)) :
    ∃ T : Set X, T.Finite ∧ T ⊆ K ∧ ∀ y, ∃ x ∈ T, x ∈ F y := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  obtain ⟨T, ht, hhit⟩ := CompactBlockers.transversal hsize
    (fun y ↦ Subtype.val ⁻¹' F y) (fun y ↦ (hclosed y).preimage continuous_subtypeVal)
    (fun s ↦ by
      obtain ⟨x, hx, hxs⟩ := hseq s
      exact ⟨⟨x, hx⟩, hxs⟩)
  refine ⟨Subtype.val '' T, ht.image _, ?_, fun y ↦ ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · obtain ⟨x, hx, hxy⟩ := hhit y
    exact ⟨x.val, mem_image_of_mem _ hx, hxy⟩

end TopologyByExample
