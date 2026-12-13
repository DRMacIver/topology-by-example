/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Basic

/-!
# A closed family coded by binary choices

The diagonal argument is the usual Jones obstruction to normality, stated relative to
the closure of a countable set. Compactness in the coarser membership topology
will certify closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- Binary sequences coding both branches and subsets of a countable space. -/
abbrev Branch := ℕ → Bool

/-- The closure of a countable set cannot contain this closed discrete family. -/
theorem jones {Y : Type} [TopologicalSpace Y] [NormalSpace Y] (q : Branch → Y)
    (hc : IsClosed (range q)) (hd : ∀ b, ∃ V : Set Y, IsOpen V ∧ q b ∈ V ∧
      ∀ c, q c ∈ V → b = c)
    (D : Set Y) (hD : D.Countable) (hdense : ∀ b, q b ∈ closure D) : False := by
  classical
  have allClosed (S : Set Branch) : IsClosed (q '' S) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨b, rfl⟩ := closure_minimal (image_subset_range q S) hc hy
    obtain ⟨V, hv, hvb, hi⟩ := hd b
    obtain ⟨_, hcv, ⟨c, hc, rfl⟩⟩ := _root_.mem_closure_iff.mp hy V hv hvb
    exact ⟨c, hc, congrArg q (hi c hcv).symm⟩
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hD
  let code (b : Branch) := {y : Y | ∃ i : ↥D, i.val = y ∧ b (e i) = true}
  let S := {b | q b ∉ closure (code b)}
  have dis : Disjoint (q '' S) (q '' Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨b, hb, rfl⟩ ⟨c, hc, heq⟩
    obtain ⟨_, _, hvb, hi⟩ := hd b
    exact hc ((hi c (heq.symm ▸ hvb)) ▸ hb)
  obtain ⟨U, V, hu, hv, hs, ht, hdis⟩ :=
    normal_separation (allClosed S) (allClosed Sᶜ) dis
  let b (n : ℕ) : Bool := decide (∃ i : ↥D, e i = n ∧ i.val ∈ U)
  have eq : code b = U ∩ D := by
    ext y
    constructor
    · rintro ⟨i, rfl, hi⟩
      obtain ⟨j, hj, huj⟩ := of_decide_eq_true hi
      exact ⟨he hj ▸ huj, i.property⟩
    · rintro ⟨h, h'⟩
      exact ⟨⟨y, h'⟩, rfl, decide_eq_true ⟨⟨y, h'⟩, rfl, h⟩⟩
  by_cases hb : b ∈ S
  · apply hb
    rw [eq]
    exact hu.inter_closure ⟨hs (mem_image_of_mem _ hb), hdense b⟩
  · apply hb
    change q b ∉ closure (code b)
    rw [eq]
    exact fun h ↦ disjoint_left.mp (hdis.closure_left hv)
      (closure_mono inter_subset_left h) (ht ⟨b, hb, rfl⟩)

variable {I X : Type} [MetricSpace X] {f : Spaced I X}

/-- Compact parameter space and clopen membership give a closed range. -/
theorem closed_branches (q : Branch → Spot f)
    (h : ∀ i, IsClopen {b | i ∈ (q b).s}) : IsClosed (range q) := by
  let G := {z : Spot f × Branch | ∀ i, i ∈ z.1.s ↔ i ∈ (q z.2).s}
  have hg : IsClosed G := by
    refine closed_all fun i ↦ ?_
    simp only [iff_iff_implies_and_implies]
    refine closed_and (closed_imp ?_ ?_) (closed_imp ?_ ?_)
    · exact (closed_miss i).preimage continuous_fst
    · exact (h i).1.preimage continuous_snd
    · exact (h i).2.isClosed_compl.preimage continuous_snd
    · exact (closed_bit i).preimage continuous_fst
  have eq : range q = Prod.fst '' G := by
    ext y
    constructor
    · rintro ⟨b, rfl⟩
      exact ⟨(q b, b), fun _ ↦ Iff.rfl, rfl⟩
    · rintro ⟨⟨z, b⟩, hz, rfl⟩
      exact ⟨b, (Spot.ext (Set.ext hz)).symm⟩
  rw [eq]
  exact isClosedMap_fst_of_compactSpace _ hg

/-- Branches differing only on countably many bits share a countable dense hull. -/
theorem common_closure (q : Branch → Spot f) (S : Set I) (hs : S.Countable)
    (h : ∀ b c i, i ∉ S → i ∈ (q b).s → i ∈ (q c).s) :
    ∃ D : Set (Spot f), D.Countable ∧ ∀ b, q b ∈ closure D := by
  classical
  let C := (q (fun _ ↦ true)).s \ S
  let D := {A : Spot f | C ⊆ A.s ∧ (A.s ∩ S).Finite ∧ A.s ⊆ C ∪ S}
  refine ⟨D, ?_, fun b ↦ _root_.mem_closure_iff.mpr ?_⟩
  · have := hs.to_subtype
    let emb (A : ↥D) : Finset ↥S :=
      ((A.property.2.1.preimage (f := (Subtype.val : ↥S → I))
        Subtype.val_injective.injOn)).toFinset
    have he (A : ↥D) (i : ↥S) : i ∈ emb A ↔ i.val ∈ A.val.s := by
      simp [emb]
    apply countable_coe_iff.mp
    apply Injective.countable (f := emb)
    intro A B hab
    apply Subtype.ext
    apply Spot.ext
    ext i
    by_cases hi : i ∈ S
    · rw [← he A ⟨i, hi⟩, hab, he]
    · exact ⟨fun ha ↦ B.property.1 ((A.property.2.2 ha).resolve_right hi),
        fun hb ↦ A.property.1 ((B.property.2.2 hb).resolve_right hi)⟩
  · intro U hu hb
    obtain ⟨t⟩ := getTests hu hb
    obtain ⟨i, hi⟩ := (q b).ne
    let A : Spot f := ⟨C ∪ insert i t.F, i, Or.inr (mem_insert _ _)⟩
    have sub : A.s ⊆ (q b).s := by
      rintro j (hj | hj)
      · exact h _ b j hj.2 hj.1
      · exact insert_subset hi t.sub hj
    refine ⟨A, t.down (fun j hj ↦ Or.inr (mem_insert_of_mem _ hj)) sub,
      ⟨subset_union_left, (t.fin.insert i).subset ?_, ?_⟩⟩
    · exact fun _ hj ↦ hj.1.resolve_left (fun hc ↦ hc.2 hj.2)
    · intro j hj
      by_cases hk : j ∈ S
      · exact Or.inr hk
      · exact Or.inl ⟨h b _ j hk (sub hj), hk⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
