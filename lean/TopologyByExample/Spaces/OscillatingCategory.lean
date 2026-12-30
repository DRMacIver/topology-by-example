/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingDiagonal
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Baire.Lemmas

/-!
# Category and separation on the oscillating rows

The same orbit argument used for hereditary Lindelöfness also gives freedom
to prescribe a new coordinate at one stage. This rules out both Baireness
and extremal disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

/-- At stage i, any unmentioned late coordinate can take every value in a cylinder. -/
def Free (i : Ω) (x : Space) : Prop :=
  ∀ (F : Finset Ω) (α : Ω), i < α → α ∉ F → ∀ n : ℕ,
    ∃ y : Space, (∀ β ∈ F, y.val β = x.val β) ∧ y.val α = n

/-- In every sequence of rows escaping the bounded initial segments,
some row allows an arbitrary value at any new coordinate above its stage. -/
theorem exists_free (p : Ω → Ω × Bool) (h : ∀ i, i ≤ (p i).1) :
    ∃ i, Free i (point (p i)) := by
  classical
  let x := point ∘ p
  by_contra! hb
  have hbad (i : Ω) : ∃ (F : Finset Ω) (α : Ω), i < α ∧ α ∉ F ∧ ∃ n,
      ∀ y : Space, (∀ β ∈ F, y.val β = (x i).val β) → y.val α ≠ n := by
    have h' : ¬ Free i (x i) := hb i
    unfold Free at h'
    push Not at h'
    exact h'
  choose F a ha hn n hno using hbad
  let G (i : Ω) := insert (a i) (F i)
  let w (i α : Ω) := if α = a i then n i else (x i).val α
  have hsmall (d : Ω) : {i | (p i).1 ≤ d}.Countable :=
    (OmegaOne.countable_Iic d).mono fun i hi ↦ (h i).trans hi
  have hw (i α : Ω) (hα : α ≤ i) : w i α = (x i).val α :=
    ite_eq_right (hα.trans_lt (ha i)).ne
  obtain ⟨i, t, -, he⟩ := hit_row x p (fun _ ↦ rfl) hsmall G w hw
  refine hno i (x t) (fun β hβ ↦ ?_) ?_
  · exact (he β (Finset.mem_insert_of_mem hβ)).trans
      (ite_eq_right (show β ≠ a i from fun he ↦ hn i (he ▸ hβ)))
  exact (he _ (Finset.mem_insert_self _ _)).trans (ite_eq_left rfl)

/-- There is a countably infinite block of coordinates strictly above each i. -/
private theorem block (i : Ω) :
    ∃ b : ℕ → Ω, Function.Injective b ∧ ∀ n, i < b n := by
  let : Infinite (Ioi i) := (Set.Ioi_infinite i).to_subtype
  let e := Infinite.natEmbedding (Ioi i)
  exact ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun n ↦ (e n).property⟩

/-- A nonempty open set of rows with indices above i. -/
private theorem unbounded_open (i : Ω) : ∃ V : Set Space,
    IsOpen V ∧ V.Nonempty ∧ ∀ p, point p ∈ V → i ≤ p.1 := by
  let T : Set (Ω × Bool) := Iic i ×ˢ univ
  have ht : T.Countable := (OmegaOne.countable_Iic i).prod countable_univ
  refine ⟨(point '' T)ᶜ, (countableSetsClosed.out _ (ht.image point)).isOpen_compl,
    ?_, fun p hp ↦ le_of_not_ge fun h ↦ hp (mem_image_of_mem _ ⟨h, trivial⟩)⟩
  obtain ⟨j, hj⟩ := exists_gt i
  refine ⟨point (j, false), ?_⟩
  rintro ⟨q, hq, he⟩
  exact hj.not_ge ((injective_point he) ▸ hq : (j, false) ∈ T).1

/-- Baireness would force a whole countable block of coordinates to be
constant on one cylinder in each of these open sets. -/
private theorem rigid_of_baire (hB : BaireSpace Space) (i : Ω) :
    ∃ p : Ω × Bool, i ≤ p.1 ∧ ¬ Free i (point p) := by
  obtain ⟨b, hb, hi⟩ := block i
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  let r (x : Space) (a : Iic d) := x.val a.val
  have hr : Continuous r := continuous_pi fun a ↦ coord_continuous _
  let C (v : range r) := r ⁻¹' {v.val}
  have hc (v : range r) : IsClosed (C v) := isClosed_singleton.preimage hr
  have hall : ⋃ v, C v = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨⟨_, mem_range_self x⟩, rfl⟩
  have : Countable (range r) := (countable_initial d).to_subtype
  obtain ⟨V, hv, hn, hp⟩ := unbounded_open i
  obtain ⟨x, hx, h⟩ := (dense_iUnion_interior_of_closed hc hall).inter_open_nonempty V hv hn
  obtain ⟨p, rfl⟩ := surjective_point x
  obtain ⟨v, hmem⟩ := mem_iUnion.mp h
  obtain ⟨F, hF⟩ := cylinder isOpen_interior hmem
  obtain ⟨k, hk⟩ := (F.finite_toSet.preimage hb.injOn).exists_notMem
  refine ⟨p, hp p hx, fun hfree ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := hfree F _ (hi k) hk ((point p).val (b k) + 1)
  have hvy : r y = v.val := interior_subset (hF y hy)
  have hvp : r (point p) = v.val := interior_subset hmem
  have hval : y.val (b k) = (point p).val (b k) :=
    congrFun (hvy.trans hvp.symm) ⟨_, hd (mem_range_self k)⟩
  exact (Nat.succ_ne_self _) (he.symm.trans hval)

theorem not_baire : ¬ BaireSpace Space := by
  intro h
  choose p hp hbad using rigid_of_baire h
  obtain ⟨i, hi⟩ := exists_free p hp
  exact hbad i hi

/-- First disagreement on a block, with a prescribed positive increment. -/
private def deviation (x : Space) (b : ℕ → Ω) (k : ℕ) :=
  {y : Space | ∃ n, (∀ j < n, y.val (b j) = x.val (b j)) ∧
    y.val (b n) = x.val (b n) + k + 1}

private theorem open_deviation (x : Space) (b : ℕ → Ω) (k : ℕ) :
    IsOpen (deviation x b k) := by
  rw [isOpen_iff_forall_mem_open]
  rintro y ⟨n, hn, h⟩
  let A := ⋂ j ∈ Finset.range (n + 1), {z : Space | z.val (b j) = y.val (b j)}
  have ha : IsOpen A := isOpen_biInter_finset fun j _ ↦
    (isOpen_discrete ({y.val (b j)} : Set ℕ)).preimage (coord_continuous _)
  refine ⟨A, ?_, ha, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  intro z hz
  have he (j : ℕ) (hj : j ≤ n) : z.val (b j) = y.val (b j) :=
    mem_iInter₂.mp hz j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
  exact ⟨n, fun j hj ↦ (he j hj.le).trans (hn j hj), (he _ le_rfl).trans h⟩

private theorem mem_closure_deviation {i : Ω} {x : Space} (hx : Free i x)
    (b : ℕ → Ω) (hb : Function.Injective b) (hi : ∀ n, i < b n) (k : ℕ) :
    x ∈ closure (deviation x b k) := by
  rw [mem_closure_iff]
  intro U hu hxu
  obtain ⟨F, hF⟩ := cylinder hu hxu
  obtain ⟨n, hn⟩ := (F.finite_toSet.preimage hb.injOn).exists_notMem
  let G := F ∪ (Finset.range n).image b
  have hng : b n ∉ G := by
    simp only [G, Finset.mem_union, Finset.mem_image, Finset.mem_range]
    rintro (h | ⟨m, hm, h⟩)
    · exact hn h
    · exact hm.ne (hb h)
  obtain ⟨y, hy, he⟩ := hx G _ (hi n) hng (x.val (b n) + k + 1)
  refine ⟨y, hF y (fun a ha ↦ hy a (Finset.mem_union_left _ ha)), n, fun j hj ↦ ?_, he⟩
  exact hy _ (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨_, Finset.mem_range.mpr hj, rfl⟩))

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space := by
  intro h
  obtain ⟨i, hx⟩ := exists_free (fun i ↦ (i, false)) fun _ ↦ le_rfl
  obtain ⟨b, hb, hi⟩ := block i
  let x := point (i, false)
  have hd : Disjoint (deviation x b 0) (deviation x b 1) := by
    rw [disjoint_left]
    rintro y ⟨n, hn, hne⟩ ⟨m, hm, hme⟩
    rcases lt_trichotomy n m with h | rfl | h
    · have := hm n h
      omega
    · omega
    · have := hn m h
      omega
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (open_deviation _ _ _) (open_deviation _ _ _))
    (mem_closure_deviation hx b hb hi 0) (mem_closure_deviation hx b hb hi 1)

end TopologyByExample.OscillatingPairs
