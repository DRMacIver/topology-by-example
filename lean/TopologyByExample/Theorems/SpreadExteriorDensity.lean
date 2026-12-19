/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadDensity
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Density bounds using the exteriors of regular open sets

At each point choose countably many regular open sets missing it. To
detect points on their boundaries, record countable samples from their
exteriors. The covering lemma for countable spread applied separately
at each coordinate then gives a closing-off argument for density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.SpreadDensity

open Cardinals CardinalFunctions.CountableSpread

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem image_cover (A : Set X) (f : X → X) (U : X → Set X)
    (ho : ∀ x, IsOpen (U x)) (hx : ∀ x, f x ∈ U x) :
    ∃ D ⊆ A, D.Countable ∧ f '' A ⊆ closure (f '' D) ∪ ⋃ x ∈ D, U x := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨∅, empty_subset _, countable_empty, fun x ↦ isEmptyElim x⟩
  choose! g hg he using fun y (hy : y ∈ f '' A) ↦ hy
  obtain ⟨C, hc, hC, hcov⟩ := exists_countable_cover CountableSpread.out (f '' A)
    (fun y ↦ U (g y)) fun y hy ↦ ⟨ho _, by
      have hm := hx (g y)
      rwa [he y hy] at hm⟩
  refine ⟨g '' C, image_subset_iff.mpr (fun y hy ↦ hg y (hc hy)), hC.image _,
    hcov.trans (union_subset_union (closure_mono ?_) ?_)⟩
  · exact fun y hy ↦ ⟨_, mem_image_of_mem g hy, he y (hc hy)⟩
  exact iUnion₂_subset fun y hy _ hz ↦ mem_iUnion₂.mpr ⟨g y, mem_image_of_mem g hy, hz⟩

-- A pair of sequences specifies a countable list of open sets and their
-- marked points. Keep one witness to simultaneous avoidance, if possible.
private theorem density_of_samples (C : X → Set X) (hc : ∀ x, (C x).Countable)
    (y : X → ℕ → X) (V : X → ℕ → Set X)
    (ho : ∀ x i, IsOpen (V x i)) (hy : ∀ x i, y x i ∈ V x i)
    (avoid : ∀ x p, p ∉ closure (C x) → ∀ W : Set X, IsOpen W → p ∈ W →
      ∃ i, y p i ∈ W ∧ y p i ∉ V x i) :
    density X ≤ 𝔠 := by
  classical
  apply (density_le_iff aleph0_le_continuum).mpr
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · exact ⟨∅, fun x ↦ isEmptyElim x, by simp⟩
  let B (s : ℕ → X) (j : ℕ → ℕ) :=
    {z : X | ∀ n, y z (j n) ∉ closure (range fun k ↦ y (s k) (j k)) ∪ V (s n) (j n)}
  let pick (s : ℕ → X) (j : ℕ → ℕ) :=
    if h : (B s j).Nonempty then h.choose else x₀
  let F (s : ℕ → X) := (C (s 0) ∪ range (y (s 0))) ∪ range (pick s)
  have hF (s : ℕ → X) : #(F s) ≤ 𝔠 := by
    have hr : #(range (pick s)) ≤ 𝔠 := by
      simpa [aleph0_power_aleph0] using mk_range_le_lift (f := pick s)
    exact (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr ((hc _).union (countable_range _))).trans
        aleph0_le_continuum) hr)
  obtain ⟨H, h₀, hsize, hclosed⟩ :=
    exists_closed_under aleph0_le_continuum continuum_power_aleph0 F hF x₀
  refine ⟨H, fun p ↦ ?_, hsize⟩
  by_contra hp
  have hH (x : X) (hx : x ∈ H) : C x ∪ range (y x) ⊆ H :=
    subset_union_left.trans (hclosed (fun _ ↦ x) fun _ ↦ hx)
  choose! i hi hv using fun x (hx : x ∈ H) ↦ avoid x p
    (fun h ↦ hp (closure_mono (subset_union_left.trans (hH x hx)) h))
    _ isClosed_closure.isOpen_compl hp
  let A (k : ℕ) := {x ∈ H | i x = k}
  choose D hd hcount hcov using fun k ↦ image_cover (A k) (fun x ↦ y x k)
    (fun x ↦ V x k) (fun x ↦ ho x k) (fun x ↦ hy x k)
  obtain ⟨s, hs⟩ := ((countable_iUnion hcount).insert x₀).exists_eq_range (insert_nonempty _ _)
  have hsh (n) : s n ∈ H :=
    (insert_subset h₀ (iUnion_subset fun k ↦ (hd k).trans (sep_subset _ _)))
      (hs ▸ mem_range_self n)
  let j := i ∘ s
  let t (k) := y (s k) (j k)
  have hth : range t ⊆ H :=
    range_subset_iff.mpr fun k ↦ hH _ (hsh k) (Or.inr (mem_range_self _))
  have hmiss : (B s j).Nonempty := by
    refine ⟨p, fun n h ↦ ?_⟩
    exact h.elim (fun h ↦ hi _ (hsh n) (closure_mono hth h)) (hv _ (hsh n))
  have exists_index {k x} (hx : x ∈ D k) : ∃ n, s n = x ∧ j n = k := by
    have hmem : x ∈ range s := hs ▸ mem_insert_of_mem _ (mem_iUnion.mpr ⟨k, hx⟩)
    obtain ⟨n, rfl⟩ := hmem
    exact ⟨n, rfl, (hd _ hx).2⟩
  have no (z : X) (hz : z ∈ H) (hb : z ∈ B s j) : False := by
    let k := i z
    have hz' : y z k ∈ (fun x ↦ y x k) '' A k := ⟨z, ⟨hz, rfl⟩, rfl⟩
    rcases hcov k hz' with h | h
    · have hsub : (fun x ↦ y x k) '' D k ⊆ range t := by
        rintro _ ⟨x, hx, rfl⟩
        obtain ⟨n, hn, hj⟩ := exists_index hx
        exact ⟨n, by simp only [t, hn, hj]⟩
      obtain ⟨_, ⟨x, hx, -⟩⟩ := closure_nonempty_iff.mp ⟨_, h⟩
      obtain ⟨n, _, hj⟩ := exists_index hx
      exact hb n (Or.inl (by rw [hj]; exact closure_mono hsub h))
    obtain ⟨x, hx, hv⟩ := mem_iUnion₂.mp h
    obtain ⟨n, hn, hj⟩ := exists_index hx
    exact hb n (Or.inr (by rw [hj, hn]; exact hv))
  have hm : pick s j ∈ H := hclosed s hsh (Or.inr (mem_range_self _))
  apply no _ hm
  rw [show pick s j = hmiss.choose from dite_eq_left hmiss]
  exact hmiss.choose_spec

private theorem lists (x : X) (B : Set X) (hb : B.Countable)
    (sep : ∀ p ∉ closure B, ∃ U : Set X, IsRegularOpen U ∧ p ∈ U ∧ Disjoint B U)
    (sample : ∀ U : Set X, IsRegularOpen U → Disjoint B U →
      ∃ f : ℕ → X, (∀ n, f n ∉ closure U) ∧ x ∈ closure (range f)) :
    ∃ (C : Set X) (U : ℕ → Set X) (f : ℕ → ℕ → X), C.Countable ∧
      (∀ p ∉ closure C, ∃ j, p ∈ U j) ∧
      ∀ j, IsOpen (U j) ∧ (∀ n, f j n ∉ closure (U j)) ∧ x ∈ closure (range (f j)) := by
  choose! V hv hp hd using sep
  obtain ⟨A, ha, hc, he⟩ := exists_countable_cover CountableSpread.out (closure B)ᶜ V
    fun p h ↦ ⟨(hv p h).isOpen, hp p h⟩
  obtain ⟨U, hu⟩ := ((hc.image V).insert ∅).exists_eq_range (insert_nonempty _ _)
  have good (j : ℕ) : IsRegularOpen (U j) ∧ Disjoint B (U j) := by
    have hm : U j ∈ insert ∅ (V '' A) := hu ▸ mem_range_self j
    rcases hm with h | ⟨p, hp, h⟩
    · rw [h]
      exact ⟨isRegularOpen_iff.mpr (by simp), disjoint_empty _⟩
    rw [← h]
    exact ⟨hv _ (ha hp), hd _ (ha hp)⟩
  choose f hf hcl using fun j ↦ sample _ (good j).1 (good j).2
  refine ⟨B ∪ A, U, f, hb.union hc, fun p h ↦ ?_,
    fun j ↦ ⟨(good j).1.isOpen, hf j, hcl j⟩⟩
  rw [closure_union, mem_union, not_or] at h
  obtain ⟨q, hq, hp⟩ := mem_iUnion₂.mp ((he h.1).resolve_left h.2)
  have hm : V q ∈ range U := hu ▸ mem_insert_of_mem _ (mem_image_of_mem V hq)
  obtain ⟨j, hj⟩ := hm
  exact ⟨j, hj.symm ▸ hp⟩

/-- For each point, choose a countable set that can be separated from
points outside its closure by regular opens. If the given point can be
approached by countable subsets of the corresponding exteriors then the
density is at most the continuum. -/
theorem of_regular_samples
    (h : ∀ x : X, ∃ B : Set X, B.Countable ∧
      (∀ p ∉ closure B, ∃ U : Set X, IsRegularOpen U ∧ p ∈ U ∧ Disjoint B U) ∧
      ∀ U : Set X, IsRegularOpen U → Disjoint B U →
        ∃ f : ℕ → X, (∀ n, f n ∉ closure U) ∧ x ∈ closure (range f)) :
    density X ≤ 𝔠 := by
  choose B hb hsep hs using h
  choose C U f hc hu hf using fun x ↦ lists x (B x) (hb x) (hsep x) (hs x)
  refine density_of_samples C hc (fun x i ↦ f x i.unpair.1 i.unpair.2)
    (fun x i ↦ (closure (U x i.unpair.1))ᶜ)
    (fun _ _ ↦ isClosed_closure.isOpen_compl) (fun x _ ↦ (hf x _).2.1 _) ?_
  intro x p hp W hw hpw
  obtain ⟨j, hj⟩ := hu x p hp
  obtain ⟨_, ⟨hW, hu⟩, n, rfl⟩ := mem_closure_iff.mp (hf p j).2.2 _
    (hw.inter (hf x j).1) ⟨hpw, hj⟩
  refine ⟨Nat.pair j n, ?_⟩
  simp only [Nat.unpair_pair, mem_compl_iff, not_not]
  exact ⟨hW, subset_closure hu⟩

omit [CountableSpread X] in
private theorem semiregular_separation [SemiregularSpace X] (B : Set X) (p : X)
    (hp : p ∉ closure B) : ∃ U : Set X, IsRegularOpen U ∧ p ∈ U ∧ Disjoint B U := by
  obtain ⟨U, hu, h, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    hp isClosed_closure.isOpen_compl
  exact ⟨U, hu, h, disjoint_left.mpr fun _ hb h ↦ hs h (subset_closure hb)⟩

omit [CountableSpread X] in
private theorem tight_samples [CountablyTightSpace X] (x : X)
    (U : Set X) (hu : IsRegularOpen U) (hd : Disjoint {x} U) :
    ∃ f : ℕ → X, (∀ n, f n ∉ closure U) ∧ x ∈ closure (range f) := by
  have hx : x ∈ closure (closure U)ᶜ := by
    rw [closure_compl, isRegularOpen_iff.mp hu]
    exact disjoint_left.mp hd rfl
  obtain ⟨A, ha, hc, hx⟩ := CountablyTightSpace.out _ _ hx
  obtain ⟨f, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hx⟩)
  exact ⟨f, fun n ↦ ha (mem_range_self n), hx⟩

/-- A semiregular space of countable spread and countable tightness
has density at most the continuum. -/
theorem semiregular_tight [SemiregularSpace X] [CountablyTightSpace X] :
    density X ≤ 𝔠 :=
  of_regular_samples fun x ↦
    ⟨{x}, countable_singleton _, semiregular_separation _, tight_samples x⟩

/-- In a semi-Hausdorff space one can choose each regular open set to omit
a specified point, which suffices under countable tightness. -/
theorem semiHausdorff_tight [SemiHausdorffSpace X] [CountablyTightSpace X] :
    density X ≤ 𝔠 := by
  refine of_regular_samples fun x ↦ ⟨{x}, countable_singleton _, ?_, tight_samples x⟩
  intro p hp
  obtain ⟨U, hu, h, hx⟩ := SemiHausdorffSpace.out (show p ≠ x from fun he ↦ hp (subset_closure he))
  exact ⟨U, hu, h, disjoint_singleton_left.mpr hx⟩

/-- Countable local π-bases also suffice for the density bound in the
semiregular case. -/
theorem semiregular_pi [SemiregularSpace X] [CountablePiCharacter X] :
    density X ≤ 𝔠 := by
  apply of_regular_samples
  intro x
  obtain ⟨B, hb⟩ := PiBounds.local_family x
  choose b h using fun i ↦ (hb.1 _ (mem_range_self (f := B) i)).2
  refine ⟨range b, countable_range _, semiregular_separation _, ?_⟩
  intro U hu hd
  have out (n : ℕ) : ∃ z ∈ B n, z ∉ closure U := by
    by_contra! hn
    have hs : B n ⊆ interior (closure U) :=
      interior_maximal (fun _ hz ↦ hn _ hz) (hb.1 _ (mem_range_self n)).1
    rw [isRegularOpen_iff.mp hu] at hs
    exact disjoint_left.mp hd (mem_range_self n) (hs (h n))
  choose f hf he using out
  refine ⟨f, he, mem_closure_iff.mpr fun W hw hx ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hb.2 W hw hx
  exact ⟨_, hs (hf n), mem_range_self n⟩

end TopologyByExample.SpreadDensity
