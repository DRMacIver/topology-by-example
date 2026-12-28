/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Exponential ω-density in σ-compact spaces of countable tightness

For each sequence choose a closed neighbourhood missing that sequence. Close off a set of
cardinality at most continuum under taking representatives in each compact piece of every
finite intersection of the chosen neighbourhoods. Compactness and countable tightness then
bring any countable transversal back into this set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ExponentialDensity

open QagtPartQ3

variable {X : Type}

/-- For each compact piece, meet all the finite intersections indexed by sequences in `D`. -/
private theorem representatives (K : ℕ → Set X) (C : (ℕ → X) → Set X) (x : X) :
    ∃ D : Set X, x ∈ D ∧ #D ≤ 𝔠 ∧ ∀ (n : ℕ) (P : Finset (ℕ → D)),
      (∃ y ∈ K n, ∀ i ∈ P, y ∈ C (Subtype.val ∘ i)) →
      ∃ y ∈ D, y ∈ K n ∧ ∀ i ∈ P, y ∈ C (Subtype.val ∘ i) := by
  classical
  let I := ℕ × Finset (ℕ → ℕ)
  let T (s : ℕ → X) (p : I) := {y ∈ K p.1 | ∀ i ∈ p.2, y ∈ C (s ∘ i)}
  let pick (s : ℕ → X) (p : I) := if h : (T s p).Nonempty then h.choose else x
  have hsize (s) : #(range (pick s)) ≤ 𝔠 := by
    refine mk_range_le.trans ?_
    simp [I, mk_prod, mk_finset_of_infinite]
  obtain ⟨D, hx, hd, hcl⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 (fun s ↦ range (pick s)) hsize x
  refine ⟨D, hx, hd, fun n P h ↦ ?_⟩
  let B := ⋃ i : P, range (Subtype.val ∘ i.val)
  have hb : B.Countable := countable_iUnion fun _ ↦ countable_range _
  have hs : insert x B ⊆ D := insert_subset hx
    (iUnion_subset fun _ ↦ range_subset_iff.mpr fun _ ↦ Subtype.property _)
  obtain ⟨s, he⟩ := (hb.insert x).exists_eq_range (insert_nonempty _ _)
  have lift (i : P) (m : ℕ) : ∃ j, s j = (i.val m).val :=
    he.subset (mem_insert_of_mem x (mem_iUnion.mpr ⟨i, mem_range_self m⟩))
  choose u hu using lift
  have eu (i : P) : s ∘ u i = Subtype.val ∘ i.val := funext (hu i)
  let p : I := (n, Finset.univ.image u)
  have hn : (T s p).Nonempty := by
    obtain ⟨y, hy, hp⟩ := h
    refine ⟨y, hy, fun f hf ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hf
    rw [eu]
    exact hp _ i.property
  have hm : pick s p ∈ T s p := by
    rw [show pick s p = hn.choose from dite_eq_left hn]
    exact hn.choose_spec
  refine ⟨pick s p, hcl s (fun j ↦ hs (he.symm.subset (mem_range_self j)))
    (mem_range_self p), hm.1, fun i hi ↦ ?_⟩
  simpa only [eu] using hm.2 _ (Finset.mem_image_of_mem u (Finset.mem_univ (⟨i, hi⟩ : P)))

variable [TopologicalSpace X]

/-- TBE-OP-3182. A σ-compact countably tight space of exponential ω-density is separable. -/
public theorem op3182 : TkachukSigmaCompactCountablyTightExpOmegaDensitySeparableZfc := by
  classical
  intro X _ _ _ _ h
  by_contra hn
  have avoid (s : ℕ → X) :
      ∃ C : Set X, IsClosed C ∧ (interior C).Nonempty ∧ C ⊆ (closure (range s))ᶜ := by
    have nd : ¬ Dense (range s) := fun hd ↦ hn ⟨_, countable_range s, hd⟩
    obtain ⟨x, hx⟩ := not_forall.mp nd
    obtain ⟨C, hc, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds hx)
    exact ⟨C, hcl, ⟨x, mem_interior_iff_mem_nhds.mpr hc⟩, hs⟩
  choose C hcl hi hs using avoid
  obtain ⟨K, hk, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  obtain ⟨x⟩ : Nonempty X := by
    by_contra he
    exact hn ⟨∅, countable_empty, fun y ↦ (he ⟨y⟩).elim⟩
  obtain ⟨D, hx, hd, rep⟩ := representatives K C x
  let U (i : ℕ → D) := interior (C (Subtype.val ∘ i))
  have us : #(range U) ≤ 𝔠 := by
    refine mk_range_le.trans ?_
    simp only [mk_arrow, lift_id, mk_nat]
    exact (power_le_power_right hd).trans_eq continuum_power_aleph0
  obtain ⟨A, ha, hit⟩ := h (range U) (by
    rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_interior, hi _⟩) us
  have transfer (a : A) : ∃ b ∈ closure D, ∀ i : ℕ → D, a.val ∈ U i →
      b ∈ C (Subtype.val ∘ i) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ a.val : a.val ∈ ⋃ n, K n)
    let I := {i : ℕ → D // a.val ∈ U i}
    have hp (F : Finset I) :
        ((K n ∩ closure D) ∩ ⋂ i ∈ F, C (Subtype.val ∘ i.val)).Nonempty := by
      have exists_a : ∃ y ∈ K n, ∀ i ∈ F.image Subtype.val, y ∈ C (Subtype.val ∘ i) := by
        refine ⟨a.val, hn, fun i hi ↦ ?_⟩
        obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
        exact interior_subset j.property
      obtain ⟨y, hd, hk, hy⟩ := rep n _ exists_a
      exact ⟨y, ⟨hk, subset_closure hd⟩, mem_iInter₂.mpr fun j hj ↦
        hy _ (Finset.mem_image_of_mem _ hj)⟩
    obtain ⟨b, ⟨-, hb⟩, hc⟩ := ((hk n).inter_right isClosed_closure).inter_iInter_nonempty
      (fun i : I ↦ C (Subtype.val ∘ i.val)) (fun _ ↦ hcl _) hp
    exact ⟨b, hb, fun i hi ↦ mem_iInter.mp hc ⟨i, hi⟩⟩
  choose b hb ht using transfer
  choose S hS hc hm using fun a ↦ CountablyTightSpace.out D (b a) (hb a)
  have : Countable A := ha
  obtain ⟨s, he⟩ := ((countable_iUnion hc).insert x).exists_eq_range (insert_nonempty _ _)
  have hsD : range s ⊆ D := he ▸ insert_subset hx (iUnion_subset hS)
  let i (m : ℕ) : D := ⟨s m, hsD (mem_range_self m)⟩
  obtain ⟨y, hy, hyi⟩ := hit _ (mem_range_self i)
  let a : A := ⟨y, hy⟩
  exact hs (Subtype.val ∘ i) (ht a i hyi)
    (closure_mono (show S a ⊆ range s from fun z hz ↦
      he.subset (mem_insert_of_mem x (mem_iUnion.mpr ⟨a, hz⟩))) (hm a))

end TopologyByExample.OpenProblems.Resolved.ExponentialDensity
