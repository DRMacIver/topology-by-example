/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeExpand

/-!
# Disjoint closed sets escaping an increasing cover

Whenever each point closure fits in one member of the cover, we can
pick points in prescribed unbounded closed sets with pairwise disjoint
closures. Separate them by colour to test a finite dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SeparableTests

open Set Topology

universe u

variable {X : Type u} [TopologicalSpace X]

variable {G : ℕ → Set X}

/-- Choose points in prescribed sets so far out that their closures are
disjoint and form a locally finite family. -/
theorem separated (hg : Monotone G) (ho : ∀ n, IsOpen (G n))
    (hone : ∀ x : X, ∃ n, closure {x} ⊆ G n)
    (A : ℕ → Set X) (ha : ∀ n k, ¬ A n ⊆ G k) :
    ∃ f : ℕ → X, (∀ n, f n ∈ A n ∧ f n ∉ G n) ∧
      Pairwise (fun i j ↦ Disjoint (closure {f i}) (closure {f j})) ∧
      LocallyFinite fun i ↦ closure {f i} := by
  choose b hb using hone
  have step (n : ℕ) (p : Iio n → X) :
      ∃ y ∈ A n, y ∉ G n ∧ ∀ j, Disjoint (closure {p j}) (closure {y}) := by
    obtain ⟨k, hk⟩ := (finite_range fun j ↦ b (p j)).bddAbove
    obtain ⟨y, hy, hn⟩ := not_subset.mp (ha n (max k n))
    refine ⟨y, hy, fun hy' ↦ hn (hg (le_max_right ..) hy'), fun j ↦ ?_⟩
    refine disjoint_left.mpr fun x hx hx' ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr hx').mem_open (ho _)
      (hg ((hk (mem_range_self j)).trans (le_max_left ..)) (hb _ hx))
  choose next hnext hn hdis using step
  let f : ℕ → X := wellFounded_lt.fix fun i old ↦ next i (fun j ↦ old j j.property)
  have hf (n : ℕ) : f n = next n (fun j ↦ f j) := WellFounded.fix_eq _ _ _
  have hfn (n : ℕ) : f n ∉ G n := hf n ▸ hn _ _
  have hd {i j : ℕ} (hij : i < j) : Disjoint (closure {f i}) (closure {f j}) := by
    rw [hf j]
    exact hdis j (fun m ↦ f m) ⟨i, hij⟩
  refine ⟨f, fun n ↦ ⟨(hf n).symm ▸ hnext _ _, hfn n⟩, ?_, ?_⟩
  · intro i j hij
    exact hij.lt_or_gt.elim hd fun hj ↦ (hd hj).symm
  intro x
  refine ⟨_, (ho (b x)).mem_nhds (hb x (subset_closure rfl)),
    (finite_Iio (b x)).subset ?_⟩
  rintro j ⟨y, hy, hyg⟩
  exact lt_of_not_ge fun hj ↦ hfn j (hg hj
    ((specializes_iff_mem_closure.mpr hy).mem_open (ho _) hyg))

/-- The expansions can be made to reach arbitrarily high into each of a
countable family of test closures. -/
theorem colours (hg : Monotone G) (ho : ∀ n, IsOpen (G n))
    (hone : ∀ x : X, ∃ n, closure {x} ⊆ G n)
    {d : ℕ} (hd : CoveringDimLe X d)
    (A : ℕ → Set X) (ha : ∀ n k, ¬ closure (A n) ⊆ G k) :
    ∃ V : Fin (d + 2) → Set X, (∀ i, IsOpen (V i)) ∧
      (∀ n i k, ¬ closure (A n ∩ V i) ⊆ G k) ∧ ∀ x, ¬ ∀ i, x ∈ V i := by
  obtain ⟨f, hf, hdis, hlf⟩ := separated hg ho hone
    (fun m ↦ closure (A m.unpair.2.unpair.1)) fun _ ↦ ha _
  let C (i : Fin (d + 2)) := ⋃ n : ℕ, ⋃ (_ : n.unpair.1 = i.val), closure {f n}
  have hc (i) : IsClosed (C i) := by
    have hl : LocallyFinite (fun n : ℕ ↦ ⋃ (_ : n.unpair.1 = i.val), closure {f n}) :=
      hlf.subset fun _ ↦ iUnion_subset fun _ ↦ Subset.rfl
    exact hl.isClosed_iUnion fun _ ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hp : Pairwise fun i j ↦ Disjoint (C i) (C j) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨m, hm, hmx⟩ := mem_iUnion₂.mp hx
    obtain ⟨n, hn, hnx⟩ := mem_iUnion₂.mp hy
    have hmn : m ≠ n := fun e ↦ hij (Fin.ext (hm.symm.trans (e.symm ▸ hn)))
    exact disjoint_left.mp (hdis hmn) hmx hnx
  obtain ⟨V, hv, hs, he⟩ := Escape.expand hd C hc hp
  refine ⟨V, hv, ?_, he⟩
  intro n i k h
  let m := Nat.pair i.val (Nat.pair n k)
  have hm : f m ∈ V i := hs i (mem_iUnion₂.mpr ⟨m, by simp [m], subset_closure rfl⟩)
  have hf' : f m ∈ closure (A n) := by simpa [m] using (hf m).1
  refine (hf m).2 (hg ((Nat.right_le_pair n k).trans (Nat.right_le_pair ..)) (h ?_))
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨x, ⟨hxu, hxv⟩, hxa⟩ := mem_closure_iff.mp hf' _ (hu.inter (hv i)) ⟨hx, hm⟩
  exact ⟨x, hxu, hxa, hxv⟩

end TopologyByExample.SeparableTests
