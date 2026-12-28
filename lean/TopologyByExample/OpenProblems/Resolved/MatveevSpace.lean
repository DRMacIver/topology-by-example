/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# A discrete boundary above countably many copies of a cube

Each point of the boundary determines a point of a Cantor cube. A
neighbourhood at that boundary point includes an increasing sequence
of clopen patches on the successive copies of the cube. The union of
the patches must be dense in a neighbourhood of the corresponding
cube point. This allows us to replace many such sequences by a single
one using the countable chain condition.

The coordinates of the cube record arbitrary subsets of the boundary.
We repeat each coordinate to leave some copies unused by any family
of at most continuum many finite restrictions.

The arrangement of cube layers and a discrete boundary is related to
Levy and Matveev, Weak extent in normal spaces (2005), Proposition 10.
Here the boundary topology uses local density of increasing patches.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Matveev

/-- The boundary has cardinality continuum. -/
abbrev D := ℝ

/-- A subset of the boundary, together with a tag for this copy. -/
abbrev Label := Set D × Set D

/-- The compact cube used on each layer. -/
abbrev K := Label → Bool

/-- The cube point encoding membership of d in every subset. -/
def pt (d : D) : K := by
  classical
  exact fun l ↦ decide (d ∈ l.1)

/-- The boundary and the countably many layers. -/
def X := D ⊕ (ℕ × K)

/-- Include a point on the boundary. -/
def top (d : D) : X := Sum.inl d

/-- Include the nth copy of the cube. -/
def layer (n : ℕ) (k : K) : X := Sum.inr (n, k)

/-- Cut a set down to one layer. -/
def trace (U : Set X) (n : ℕ) := layer n ⁻¹' U

theorem cases (x : X) : (∃ d, x = top d) ∨ ∃ n k, x = layer n k := by
  rcases x with d | ⟨n, k⟩
  · exact Or.inl ⟨d, rfl⟩
  exact Or.inr ⟨n, k, rfl⟩

theorem top_injective : Function.Injective top :=
  fun _ _ h ↦ Sum.inl.inj h

theorem layer_injective (n : ℕ) : Function.Injective (layer n) :=
  fun _ _ h ↦ (Prod.mk.inj (Sum.inr.inj h)).2

theorem layer_eq {m n : ℕ} {k l : K} (h : layer m k = layer n l) : m = n ∧ k = l :=
  Prod.mk.inj (Sum.inr.inj h)

theorem top_ne_layer (d : D) (n : ℕ) (k : K) : top d ≠ layer n k :=
  Sum.inl_ne_inr

/-- Increasing clopen sets on successive copies of the cube. -/
structure Patch where
  /-- The piece in each layer. -/
  B : ℕ → Set K
  /-- Each piece is clopen. -/
  clopen : ∀ n, IsClopen (B n)
  /-- Once included, a cube point occurs at all later levels. -/
  mono : Monotone B

namespace Patch

/-- Intersect the two sequences layer by layer. -/
def meet (P Q : Patch) : Patch where
  B n := P.B n ∩ Q.B n
  clopen n := (P.clopen n).inter (Q.clopen n)
  mono _ _ h := inter_subset_inter (P.mono h) (Q.mono h)

theorem meet_dense (P Q : Patch) {x : K}
    (hp : x ∈ interior (closure (⋃ n, P.B n)))
    (hq : x ∈ interior (closure (⋃ n, Q.B n))) :
    x ∈ interior (closure (⋃ n, (P.meet Q).B n)) := by
  have ho' : IsOpen (interior (closure (⋃ n, P.B n)) ∩ interior (closure (⋃ n, Q.B n))) :=
    isOpen_interior.inter isOpen_interior
  refine ho'.subset_interior_iff.mpr ?_ ⟨hp, hq⟩
  intro y hy
  refine mem_closure_iff.mpr fun O ho hyo ↦ ?_
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset hy.1) _
    (ho.inter isOpen_interior) ⟨hyo, hy.2⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz'
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (interior_subset hz.2) _
    (ho.inter (P.clopen n).isOpen) ⟨hz.1, hn⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hw'
  exact ⟨w, hw.1, mem_iUnion.mpr ⟨max n m, P.mono (le_max_left _ _) hw.2,
    Q.mono (le_max_right _ _) hm⟩⟩

theorem inside (P : Patch) {x : K} {n : ℕ} (h : x ∈ P.B n) :
    x ∈ interior (closure (⋃ m, P.B m)) :=
  (P.clopen n).isOpen.subset_interior_iff.mpr ((subset_iUnion P.B n).trans subset_closure) h

end Patch

instance : TopologicalSpace X where
  IsOpen U := (∀ n, IsOpen (trace U n)) ∧ ∀ d, top d ∈ U →
    ∃ P : Patch, (∀ n, P.B n ⊆ trace U n) ∧ pt d ∈ interior (closure (⋃ n, P.B n))
  isOpen_univ := by
    let P : Patch := ⟨fun _ ↦ univ, fun _ ↦ isClopen_univ, monotone_const⟩
    exact ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
      ⟨P, fun _ ↦ Subset.rfl, P.inside (n := 0) (mem_univ _)⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), ?_⟩
    intro d hd
    obtain ⟨P, hp, hp'⟩ := hu.2 d hd.1
    obtain ⟨Q, hq, hq'⟩ := hv.2 d hd.2
    exact ⟨P.meet Q, fun n ↦ inter_subset_inter (hp n) (hq n), P.meet_dense Q hp' hq'⟩
  isOpen_sUnion S hs := by
    constructor
    · intro n
      rw [trace, preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1 n
    · intro d hd
      obtain ⟨U, h, hd'⟩ := mem_sUnion.mp hd
      obtain ⟨P, hp, hp'⟩ := (hs U h).2 d hd'
      exact ⟨P, fun n ↦ (hp n).trans (preimage_mono (subset_sUnion_of_mem h)), hp'⟩

theorem open_iff (U : Set X) : IsOpen U ↔
    (∀ n, IsOpen (trace U n)) ∧ ∀ d, top d ∈ U →
      ∃ P : Patch, (∀ n, P.B n ⊆ trace U n) ∧ pt d ∈ interior (closure (⋃ n, P.B n)) :=
  Iff.rfl

theorem continuous_layer (n : ℕ) : Continuous (layer n) :=
  continuous_def.mpr fun U h ↦ ((open_iff U).mp h).1 n

theorem open_layer (n : ℕ) : IsOpenMap (layer n) := by
  intro V hv
  refine (open_iff _).mpr ⟨fun m ↦ ?_, ?_⟩
  · by_cases h : m = n
    · subst m
      rw [trace, preimage_image_eq _ (layer_injective n)]
      exact hv
    · have h' : trace (layer n '' V) m = ∅ := by
        refine eq_empty_of_forall_notMem fun k hk ↦ ?_
        obtain ⟨l, _, hl⟩ := hk
        exact h (layer_eq hl.symm).1
      rw [h']
      exact isOpen_empty
  · rintro d ⟨k, _, hk⟩
    exact False.elim (top_ne_layer _ _ _ hk.symm)

private theorem open_tail (U : Set X) (ho : ∀ n, IsOpen (trace U n))
    (m : ℕ) (h : ∀ n, m ≤ n → trace U n = univ) : IsOpen U := by
  let P : Patch := {
    B := fun n ↦ if m ≤ n then univ else ∅
    clopen := by
      intro n
      split
      · exact isClopen_univ
      exact isClopen_empty
    mono := by
      intro i j hij
      by_cases hi : m ≤ i
      · simp [hi, hi.trans hij]
      simp [hi] }
  refine (open_iff _).mpr ⟨ho, fun d _ ↦ ⟨P, ?_, ?_⟩⟩
  · intro n
    by_cases hn : m ≤ n
    · simp [h n hn]
    simp [P, hn]
  · have he : (⋃ n, P.B n) = univ :=
      eq_univ_of_forall fun k ↦ mem_iUnion.mpr ⟨m, by simp [P]⟩
    simp [he]

instance : T1Space X where
  t1 x := by
    apply isOpen_compl_iff.mp
    rcases cases x with ⟨d, rfl⟩ | ⟨m, k, rfl⟩
    · have ht (n : ℕ) : trace {top d}ᶜ n = univ :=
        eq_univ_of_forall fun l ↦ (top_ne_layer d n l).symm
      exact open_tail _ (fun n ↦ by rw [ht]; exact isOpen_univ) 0 (fun n _ ↦ ht n)
    · have ht (n : ℕ) (hne : n ≠ m) : trace {layer m k}ᶜ n = univ :=
        eq_univ_of_forall fun _ he ↦ hne (layer_eq he).1
      refine open_tail _ (fun n ↦ ?_) (m + 1) (fun n hn ↦ ht n (Nat.ne_of_gt hn))
      by_cases hn : n = m
      · subst n
        have hs : layer m ⁻¹' {layer m k} = {k} := by
          ext l
          exact (layer_injective m).eq_iff
        rw [trace, preimage_compl, hs]
        exact isOpen_compl_singleton
      rw [ht _ hn]
      exact isOpen_univ

theorem closed_discrete_top : IsClosed (range top) ∧ IsDiscrete (range top) := by
  have h (S : Set D) : IsOpen (top '' S)ᶜ := by
    have ht (n : ℕ) : trace (top '' S)ᶜ n = univ := by
      refine eq_univ_of_forall fun k hk ↦ ?_
      obtain ⟨d, _, hd⟩ := hk
      exact top_ne_layer _ _ _ hd
    exact open_tail _ (fun n ↦ by rw [ht]; exact isOpen_univ) 0 (fun n _ ↦ ht n)
  refine ⟨isOpen_compl_iff.mp (by simpa using h univ),
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  rintro _ ⟨d, rfl⟩
  refine ⟨_, h {d}ᶜ, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨hx, e, rfl⟩
    by_contra he
    exact hx ⟨e, fun he' ↦ he (congrArg top he'), rfl⟩
  · rintro _ rfl
    refine ⟨?_, mem_range_self _⟩
    rintro ⟨e, he, he'⟩
    exact he (top_injective he')

/-- A clopen cylinder reserving one copy of a coordinate. -/
def marker (A b : Set D) : Set K := {k | k (A, b) = true}

theorem clopen_marker (A b : Set D) : IsClopen (marker A b) :=
  (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply (A, b))

theorem pt_marker (A b : Set D) (d : D) : pt d ∈ marker A b ↔ d ∈ A := by
  simp [marker, pt]

theorem open_marker (A b : Set D) : IsOpen
    ({x | ∃ d ∈ A, x = top d} ∪ {x | ∃ n, ∃ k : K, k (A, b) = true ∧ x = layer n k}) := by
  let U : Set X := {x | ∃ d ∈ A, x = top d} ∪ {x | ∃ n, ∃ k : K, k (A, b) = true ∧ x = layer n k}
  have he (n) : trace U n = marker A b := by
    ext k
    constructor
    · rintro (⟨d, _, h⟩ | ⟨m, l, hl, h⟩)
      · exact False.elim (top_ne_layer _ _ _ h.symm)
      exact (layer_eq h).2.symm ▸ hl
    · exact fun hk ↦ Or.inr ⟨n, k, hk, rfl⟩
  have hc := clopen_marker A b
  let P : Patch := ⟨fun _ ↦ marker A b, fun _ ↦ hc, monotone_const⟩
  refine (open_iff U).mpr ⟨fun n ↦ by rw [he]; exact hc.isOpen, fun d hd ↦ ?_⟩
  have hd' : d ∈ A := by
    rcases hd with ⟨e, he', h⟩ | ⟨n, k, _, h⟩
    · exact (top_injective h).symm ▸ he'
    exact False.elim (top_ne_layer _ _ _ h)
  refine ⟨P, fun n ↦ (he n).symm.subset, ?_⟩
  exact P.inside (n := 0) ((pt_marker A b d).mpr hd')

end TopologyByExample.OpenProblems.Resolved.Matveev
