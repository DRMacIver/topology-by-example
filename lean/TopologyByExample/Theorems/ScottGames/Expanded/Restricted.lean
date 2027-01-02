/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiLuzin
import all TopologyByExample.Theorems.DomainQuasiTwinsOrder
import all TopologyByExample.Theorems.DomainQuasiTwinsScott

/-!
# A weaker trace assumption for tagged products

We only need the trace condition for alphabets of relative size at most
1/(i+2). The two local proofs below adapt DomainQuasiTwinsOrder and
DomainQuasiTwinsScott, using their private definitions and chain lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QuasiTwins

/-- One finite set of letters per coordinate. -/
abbrev Box := (i : ℕ) → Finset (Alphabet i)

/-- A bound independent of the height of the tagged product. -/
def Slim (T : Box) : Prop := ∀ i, (T i).card ≤ (i + 2) ^ i

/-- Only these small products need a countable intersection with the labels. -/
def SlimThin (A : Set Label) : Prop :=
  ∀ T : Box, Slim T → {a : Label | a ∈ A ∧ ∀ i, a i ∈ T i}.Countable

variable {A : Set Label}

theorem slim (x : Space A) : Slim x.T := by
  intro i
  apply (x.bound i).trans
  apply Nat.pow_le_pow_right (by omega)
  have h : ((i : ℝ) + 1) * x.t < ↑i + 1 := mul_lt_of_lt_one_right (by positivity) x.high
  exact Nat.lt_succ_iff.mp ((Nat.floor_lt' (Nat.succ_ne_zero i)).mpr (by simpa using h))

theorem Slim.proper {T : Box} (h : Slim T) (i : ℕ) : T i ≠ Finset.univ := by
  intro e
  have he := h i
  rw [e, Finset.card_univ, Fintype.card_fin] at he
  exact (Nat.pow_le_pow_right (by omega : 0 < i + 2) (Nat.le_succ i)).not_gt he

private theorem countable_available' (h : SlimThin A) (x : Space A) : (available x).Countable := by
  let B := {a : A | ∀ i, a.val i ∈ x.T i}
  have hc : B.Countable := by
    apply ((h x.T (slim x)).preimage (f := (Subtype.val : A → Label))
      Subtype.val_injective).mono
    exact fun a ha ↦ ⟨a.property, ha⟩
  apply (hc.prod (to_countable (univ : Set Bool))).mono
  exact fun _ hp ↦ ⟨hp.1, trivial⟩

/-- All tags that may require explicit exclusion at a point form
a countable set. The other exclusions follow from the letter tests. -/
theorem slim_first (h : SlimThin A) : FirstCountableTopology (Space A) := by
  classical
  constructor
  intro x
  have : Countable (available x) := (countable_available' h x).to_subtype
  let B (p : ℕ × Finset (available x)) := N x (x.t + 1 / (p.1 + 1 : ℝ)) p.1
    (p.2.image Subtype.val)
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨r, n, F, hr, hf, hs⟩ := basic hu
    have need (p : F) : ∃ k : ℕ, ∃ G : Finset (available x),
        ∀ y : Space A, (∀ i < k, y.T i ⊆ x.T i) → (∀ q ∈ G, q.val ∉ y.R) → p.val ∉ y.R := by
      by_cases ha : ∀ i, p.val.1.val i ∈ x.T i
      · let q : available x := ⟨p, ha, hf p p.property⟩
        exact ⟨0, {q}, fun _ _ ht ↦ ht q (Finset.mem_singleton_self _)⟩
      push Not at ha
      obtain ⟨i, hi⟩ := ha
      exact ⟨i+1, ∅, fun y hy _ hm ↦
        hi (hy i (Nat.lt_succ_self i) (y.fits _ hm i))⟩
    choose k G hg using need
    let I : Finset F := Finset.univ
    have ht : ∀ᶠ m : ℕ in atTop, 1 / (m + 1 : ℝ) < r - x.t :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (sub_pos.mpr hr))
    obtain ⟨m, hm, hmn, hmk⟩ :=
      (ht.and ((eventually_ge_atTop n).and (eventually_ge_atTop (I.sup k)))).exists
    refine ⟨(m, I.biUnion G), trivial, fun y hy ↦ hs ⟨hy.1.trans ?_,
      fun i hi ↦ hy.2.1 i (hi.trans_le hmn), fun p hp ↦ ?_⟩⟩
    · exact (lt_sub_iff_add_lt'.mp hm)
    · let j : F := ⟨p, hp⟩
      have hj : j ∈ I := Finset.mem_univ _
      exact hg j y (fun i hi ↦ hy.2.1 i (hi.trans_le ((Finset.le_sup hj).trans hmk)))
        fun q hq ↦ hy.2.2 _ (Finset.mem_image.mpr
          ⟨q, Finset.mem_biUnion.mpr ⟨j, hj, hq⟩, rfl⟩)
  · rintro ⟨⟨m, G⟩, _, hs⟩
    refine mem_of_superset ((isOpen_N _ _ _ _).mem_nhds ?_) hs
    refine ⟨lt_add_of_pos_right _ (by positivity), fun _ _ ↦ Finset.Subset.refl _, ?_⟩
    intro p hp
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hp
    exact q.property.2

/-- The topology is the Scott topology. A failure of openness would
give a convergent sequence of counterexamples, then a directed family
of counterexamples with its supremum in the Scott-open set. -/
theorem slim_scott (h : SlimThin A) : ScottTopologySpace (Space A) where
  isOpen_iff_isScottOpenSpec U := by
    have := slim_first h
    have := t0Space (A := A)
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd z hz hm ↦ ?_⟩
      obtain ⟨y, hy, hc⟩ := dSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hz.eq hy
      obtain ⟨d, hu, hd'⟩ := mem_closure_iff.mp hc U ho hm
      exact ⟨d, hd', hu⟩
    · rintro ⟨hs, hd⟩
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_contra hn
      have hc : x ∈ closure Uᶜ := by
        rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
      obtain ⟨v, hv, hv'⟩ := mem_closure_iff_seq_limit.mp hc
      obtain ⟨w, hw, hu, hs'⟩ := chain v hv'
      have hdir : DirectedOn SpecLE (range w) := directedOn_range.mpr fun i j ↦
        ⟨max i j, hw _ _ (le_max_left _ _), hw _ _ (le_max_right _ _)⟩
      obtain ⟨z, hz, _⟩ := dSpace.exists_lub_and_mem_closure _ (range_nonempty w) hdir
      have hzy := hu z (fun n ↦ hz.1 _ (mem_range_self n))
      obtain ⟨_, ⟨i, rfl⟩, hm⟩ := hd _ (range_nonempty w) hdir z hz
        (isSaturated_iff_forall_specLE.mp hs _ hx _ hzy)
      obtain ⟨j, hj⟩ := hs' i
      exact hv j (isSaturated_iff_forall_specLE.mp hs _ hm _ hj)

/-- The strengthened negative direction, with the compactness and
coherence bits of the basic example included. -/
theorem slim_counterexample (ha : ¬A.Countable) (h : SlimThin A) :
    DSpace (Space A) ∧ ScottTopologySpace (Space A) ∧
      LocallyCompactSpace (Space A) ∧ CoherentSpace (Space A) ∧
      FirstCountableTopology (Space A) ∧ ¬CompactSpace (Space A) ∧
      ¬ConvergentlyStronglyChoquetSpace (Space A) :=
  ⟨dSpace, slim_scott h, locallyCompactSpace, coherent, slim_first h,
    not_compact, not_convergentlyStronglyChoquet ha⟩

end TopologyByExample.QuasiTwins
