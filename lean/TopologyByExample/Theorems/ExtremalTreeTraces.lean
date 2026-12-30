/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeReading
public import TopologyByExample.Theorems.ExtremalTreeClusters

/-!
# Discrete families with disjoint closures on small subsets

Use a prefix of a binary sequence to select a term of a fixed sequence. This gives
a continuum of cluster points. Any division of fewer than the pseudointersection
number of those points into two parts can be read from finite prefixes. The two
parts then have disjoint closures in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {K : Set X}

private noncomputable def tag : Set ℕ ↪ (ℕ → Bool) := by
  classical
  refine ⟨fun s i ↦ decide (i ∈ s), fun s t he ↦ Set.ext fun i ↦ ?_⟩
  have h := congrFun he i
  simpa only [decide_eq_decide] using h

private noncomputable def branch (s : Set ℕ) (n : ℕ) : Label :=
  ⟨n, initial (tag s) n, fun _ ↦ false⟩

private theorem test_disjoint {x : Label → X} {p : Set ℕ → X} (hx : Separates x)
    (hp : ∀ s, MapClusterPt (p s) atTop (x ∘ branch s))
    (A B : Set (Set ℕ)) (r : Reader)
    (ha : ∀ s ∈ A, ∀ᶠ n in atTop, r n (initial (tag s) n) = true)
    (hb : ∀ s ∈ B, ∀ᶠ n in atTop, r n (initial (tag s) n) = false) :
    Disjoint (closure (p '' A)) (closure (p '' B)) := by
  let D (v : Bool) := {t : Label | r t.1 t.2.1 = v}
  have hd : Disjoint (D true) (D false) := disjoint_left.mpr fun _ ht hf ↦
    Bool.noConfusion (Eq.trans (Eq.symm ht) hf)
  have sub (S : Set (Set ℕ)) (v : Bool)
      (h : ∀ s ∈ S, ∀ᶠ n in atTop, r n (initial (tag s) n) = v) :
      closure (p '' S) ⊆ closure (x '' D v) := by
    refine closure_minimal (image_subset_iff.mpr fun s hs ↦ ?_) isClosed_closure
    exact isClosed_closure.mem_of_mapClusterPt (hp s)
      ((h s hs).mono fun n hn ↦ subset_closure (mem_image_of_mem _ (show branch s n ∈ D v from hn)))
  exact (hx _ _ hd).mono (sub A true ha) (sub B false hb)

private theorem isolate (s : Set ℕ) :
    ∃ r : Reader, (∀ t ∈ ({s} : Set (Set ℕ)), ∀ᶠ n in atTop, r n (initial (tag t) n) = true) ∧
      ∀ t ∈ ({s} : Set (Set ℕ))ᶜ, ∀ᶠ n in atTop, r n (initial (tag t) n) = false := by
  classical
  refine ⟨fun n w ↦ decide (w = initial (tag s) n), ?_, ?_⟩
  · rintro t (rfl : t = s)
    exact Eventually.of_forall fun _ ↦ decide_eq_true rfl
  intro t ht
  have hne : tag t ≠ tag s := fun he ↦ ht (tag.injective he)
  obtain ⟨i, hi⟩ := not_forall.mp (mt funext hne)
  filter_upwards [eventually_gt_atTop i] with n hn
  exact decide_eq_false fun he ↦ hi (congrFun he ⟨i, hn⟩)

/-- In the closure of a sequence whose disjoint parts have disjoint closures there is
a discrete continuum of cluster points. Any two disjoint parts of this family of total
size below the pseudointersection number still have disjoint closures. -/
theorem discrete_family {a : ℕ → X} (ha : Separates a) (hk : IsCountablyCompact K)
    (h : ∀ n, a n ∈ K) :
    ∃ (p : Set ℕ → X) (V : Set ℕ → Set X),
      (∀ s, p s ∈ K ∩ closure (range a)) ∧
      (∀ s, IsOpen (V s)) ∧ (∀ s t, p t ∈ V s ↔ s = t) ∧
      ∀ A B : Set (Set ℕ), #(A ∪ B : Set (Set ℕ)) < pseudoIntersectionNumber →
        Disjoint A B → Disjoint (closure (p '' A)) (closure (p '' B)) := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Label
  let x := a ∘ e
  have hx : Separates x := ha.comp he
  choose p hp hc using fun s ↦ hk.seq_clusterPt (x ∘ branch s)
    (Eventually.of_forall fun _ ↦ h _)
  let V (s : Set ℕ) := (closure (p '' {s}ᶜ))ᶜ
  refine ⟨p, V, fun s ↦ ⟨hp s, ?_⟩, fun _ ↦ isClosed_closure.isOpen_compl,
    fun s t ↦ ⟨?_, ?_⟩, ?_⟩
  · exact isClosed_closure.mem_of_mapClusterPt (hc s)
      (Eventually.of_forall fun _ ↦ subset_closure (mem_range_self _))
  · intro ht
    by_contra hne
    exact ht (subset_closure (mem_image_of_mem p (show t ∈ ({s} : Set (Set ℕ))ᶜ from Ne.symm hne)))
  · rintro rfl
    obtain ⟨r, hr, hr'⟩ := isolate s
    exact disjoint_left.mp (test_disjoint hx hc _ _ r hr hr')
      (subset_closure (mem_image_of_mem _ (mem_singleton s)))
  · intro A B hsmall hd
    have hq : IsQSubset (tag '' (A ∪ B)) :=
      isQSubset_of_lt_pseudoIntersectionNumber (mk_image_le.trans_lt hsmall)
    obtain ⟨r, hr⟩ := reader_of_qSubset tag hq fun s ↦ decide (s ∈ A)
    refine test_disjoint hx hc _ _ r (fun s hs ↦ ?_) (fun s hs ↦ ?_)
    · exact (hr s (Or.inl hs)).mono fun _ hv ↦ hv.trans (decide_eq_true hs)
    · exact (hr s (Or.inr hs)).mono fun _ hv ↦
        hv.trans (decide_eq_false (disjoint_left.mp hd.symm hs))

end TopologyByExample.ExtremalTree
