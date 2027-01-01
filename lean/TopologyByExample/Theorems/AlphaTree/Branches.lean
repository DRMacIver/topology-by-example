/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Scheme
public import TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Convergence on subtrees is well-foundedness

A test meeting infinitely many active labels must still meet infinitely
many below some child, since it can reach only finitely many children.
Repeating this step gives a branch. Conversely, one test contains all
the labels of any given branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {X P : Type*} {f : ℕ → X} {B : P → Set X}

/-- Follow a rule for choosing the next move in reverse histories. -/
theorem follow (r : List ℕ → ℕ) : ∃ a : ℕ → ℕ, ∀ i, a i = r (past a i) := by
  let L : ℕ → List ℕ := Nat.rec [] fun _ v ↦ r v :: v
  let a (i) := r (L i)
  have he (i) : past a i = L i := by
    induction i with
    | zero => rfl
    | succ i ih => rw [past, ih]
  exact ⟨a, fun i ↦ congr_arg r (he i).symm⟩

/-- Edges whose far end belongs to the tree H. -/
def active (H : List ℕ → Prop) : Set Edge := {e | H (e.2 :: e.1)}

/-- Positions strictly below v with active label. -/
private def below (T : Scheme f B) (H : List ℕ → Prop) (v : List ℕ) : Set X :=
  {z | ∃ (w : List ℕ) (n : ℕ), H (n :: (w ++ v)) ∧ T.label (w ++ v, n) = z}

variable (T : Scheme f B) (H : List ℕ → Prop)

private theorem below_sub (v) : below T H v ⊆ T.region v := by
  rintro _ ⟨w, n, -, rfl⟩
  have h (w : List ℕ) : T.region (w ++ v) ⊆ T.region v := by
    induction w with
    | nil => exact Subset.rfl
    | cons m w ih => exact (T.sub (w ++ v) m).trans ih
  exact h w (T.sub (w ++ v) n (T.mem _ _))

private theorem below_split (v) {z} (hz : z ∈ below T H v) :
    ∃ n, z ∈ insert (T.label (v, n)) (below T H (n :: v)) := by
  obtain ⟨w, m, hm, rfl⟩ := hz
  induction w using List.reverseRecOn with
  | nil => exact ⟨m, mem_insert _ _⟩
  | append_singleton w n _ =>
    simp only [List.append_assoc, List.singleton_append] at hm ⊢
    exact ⟨n, mem_insert_of_mem _ ⟨w, m, hm, rfl⟩⟩

private theorem deeper (p : P) (v : List ℕ) (hv : (below T H v ∩ B p).Infinite) :
    ∃ n, (below T H (n :: v) ∩ B p).Infinite := by
  by_contra! hf
  obtain ⟨N, hn⟩ := eventually_atTop.1 (T.avoid v p)
  refine hv (((finite_Iio N).biUnion (t := fun n ↦
    insert (T.label (v, n)) (below T H (n :: v) ∩ B p)) fun n _ ↦
      (hf n).insert _).subset ?_)
  rintro z ⟨hz, hp⟩
  obtain ⟨n, he⟩ := below_split T H v hz
  have hr : z ∈ T.region (n :: v) := by
    rcases mem_insert_iff.mp he with rfl | h
    · exact T.mem _ _
    exact below_sub T H _ h
  have hlt : n < N := lt_of_not_ge fun h ↦ disjoint_left.mp (hn n h) hr hp
  refine mem_iUnion₂.mpr ⟨n, hlt, ?_⟩
  rcases mem_insert_iff.mp he with rfl | h
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨h, hp⟩

private theorem branch_of_infinite (hh : ∀ n v, H (n :: v) → H v)
    (p : P) (hp : (T.label '' active H ∩ B p).Infinite) :
    ∃ a : ℕ → ℕ, ∀ i, H (past a i) := by
  choose! r hr using deeper T H p
  obtain ⟨a, ha⟩ := follow r
  have hi (i) : (below T H (past a i) ∩ B p).Infinite := by
    induction i with
    | zero =>
      apply hp.mono
      rintro _ ⟨⟨⟨v, n⟩, hv, rfl⟩, hz⟩
      exact ⟨⟨v, n, by simpa only [past, List.append_nil] using
        (show H (n :: v) from hv), by rw [past, List.append_nil]⟩, hz⟩
    | succ i ih =>
      rw [past, ha i]
      exact hr _ ih
  refine ⟨a, fun i ↦ ?_⟩
  obtain ⟨_, ⟨w, n, hw, -⟩, -⟩ := (hi i).nonempty
  have aux (u : List ℕ) : H (u ++ past a i) → H (past a i) := by
    induction u with
    | nil => exact id
    | cons m u ih => exact fun h ↦ ih (hh m _ h)
  exact aux w (hh n _ hw)

/-- Labels along a branch are distinct. -/
theorem injective_path {t : Edge → X} (hu : Injective t) (a : ℕ → ℕ) :
    Injective (fun i ↦ t (past a i, a i)) := by
  intro i j h
  have he : past a i = past a j := congr_arg Prod.fst (hu h)
  simpa only [past_length] using congr_arg List.length he

/-- The convergent hereditary selections of labels are exactly those
coming from trees with no infinite branch. -/
theorem Scheme.converges_iff [TopologicalSpace X] {x : X} (ht : Injective T.label)
    (hb : TestedBy x (range f) B) (hh : ∀ n v, H (n :: v) → H v) :
    Converges x (T.label '' active H) ↔ ¬ ∃ a : ℕ → ℕ, ∀ i, H (past a i) := by
  have hd : T.label '' active H ⊆ range f := by
    rintro _ ⟨e, -, rfl⟩
    exact mem_range_self (T.index e)
  rw [hb _ hd]
  constructor
  · rintro h ⟨a, ha⟩
    obtain ⟨p, hp⟩ := T.branch a
    refine infinite_range_of_injective (injective_path ht a) ((h p).subset ?_)
    rintro _ ⟨i, rfl⟩
    exact ⟨⟨(past a i, a i), ha (i + 1), rfl⟩, hp i⟩
  exact fun hn p ↦ of_not_not fun he ↦ hn (branch_of_infinite T H hh p he)

end TopologyByExample.Alpha.Obstruction
