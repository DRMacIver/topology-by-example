/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchPlan

/-!
# Countable closure for two orientations

For a family of pairs take a countable set of indices and a countable
set of nodes. Require agreement on the existence of witnesses to joint
observations, and allow extra countable selections at finite sets of nodes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting (Code Rows numbers SplitsImage)

variable {ι N T : Type}

/-- All nodes mentioned in a packet. -/
def support (z : Packet N T) : Set N := insert z.1.1 (Prod.fst '' (z.2 : Set (N × T)))

private theorem support_fin (z : Packet N T) : (support z).Finite :=
  (z.2.finite_toSet.image _).insert _

private theorem packets [Countable T] {K : Set N} (hk : K.Countable) :
    {z : Packet N T | support z ⊆ K}.Countable := by
  have h := hk.prod (countable_univ (α := T))
  apply (h.prod (count_parts h)).mono
  exact fun z hz ↦ ⟨⟨hz (mem_insert _ _), trivial⟩,
    fun q hq ↦ ⟨hz (Or.inr (mem_image_of_mem _ hq)), trivial⟩⟩

/-- One predicate for the occurrence of a packet in each orientation. -/
abbrev Occurs (ι N T : Type) := Bool → ι → Packet N T → Prop

/-- Packet codes occurring in the family, before taking a trace. -/
def observed (p : Pack N T) (W : Occurs ι N T) (b : Bool) : Set Code :=
  {c | ∃ z, p z = c ∧ ∃ i, W b i z}

/-- The countable subfamily and subtree, with the needed closure properties. -/
structure Hull (p : Pack N T) (W : Occurs ι N T) (a : ((Bool × N) × ℕ) ↪ Code)
    (cone : N → Set N) (mark : ι → ι → Set N)
    (seed : Finset N → Set ι) (C : Set ι) (K : Set N)
    (L : Set Code) : Prop where
  /-- The selected indices are countable. -/
  small : C.Countable
  /-- The selected nodes are countable. -/
  narrow : K.Countable
  /-- The subtree is downward closed. -/
  lower : ∀ t ∈ K, cone t ⊆ K
  /-- All marked nodes are present. -/
  marked : ∀ i ∈ C, ∀ j ∈ C, mark i j ⊆ K
  /-- All auxiliary choices for a finite set of selected nodes are present. -/
  seeded : ∀ F ∈ parts K, seed F ⊆ C
  /-- A row at an omitted node is fresh for the trace. -/
  outside : ∀ t ∉ K, ∀ b m, a ((b, t), m) ∉ L
  /-- The trace agrees exactly with the selected observations. -/
  trace : ∀ b z, p z ∈ observed p W b ∩ L ↔ support z ⊆ K ∧ ∃ i ∈ C, W b i z

/-- Close one countable set of codes, using both traces provided by the model. -/
theorem select [Countable T] (p : Pack N T) (W : Occurs ι N T)
    (a : ((Bool × N) × ℕ) ↪ Code) (cone : N → Set N)
    (mark : ι → ι → Set N) (seed : Finset N → Set ι)
    (hd : ∀ t, (cone t).Countable) (hm : ∀ i j, (mark i j).Countable) (hs : ∀ F, (seed F).Countable)
    (n : N ↪ Code) (e : ι ↪ Code) (S : Rows) (hS : S.Splitting) :
    ∃ C K L, Hull p W a cone mark seed C K L ∧
      ∀ b R, R.Countable → ∀ i ∉ L, i ∉ S.bad R →
        SplitsImage (S.row i) R (observed p W b ∩ L) := by
  classical
  let Z := {q : Bool × Packet N T | ∃ i, W q.1 i q.2}
  let pick (q : Z) := (show ∃ i, W q.val.1 i q.val.2 from q.property).choose
  let inv (F : Finset Code) := (fun z : (Bool × N) × ℕ ↦ n z.1.2) '' (a ⁻¹' ↑F)
  let back (F : Finset Code) := ⋃ z ∈ p ⁻¹' (↑F : Set Code), n '' support z
  let rep (F : Finset Code) := (fun q ↦ e (pick q)) ''
    {q : Z | p q.val.2 ∈ F}
  let pairs (F : Finset Code) := ⋃ i ∈ e ⁻¹' (↑F : Set Code),
    ⋃ j ∈ e ⁻¹' (↑F : Set Code), n '' mark i j
  let add (F : Finset Code) := ⋃ A ∈ parts (n ⁻¹' (↑F : Set Code)), e '' seed A
  let obs (F : Finset Code) := p '' {z | support z ⊆ n ⁻¹' (↑F : Set Code)}
  let lower (F : Finset Code) := ⋃ t ∈ n ⁻¹' (↑F : Set Code), n '' cone t
  let H (F : Finset Code) := (inv F ∪ lower F) ∪ back F ∪ rep F ∪ pairs F ∪ add F ∪ obs F
  have hH (F : Finset Code) : (H F).Countable := by
    have hf := F.countable_toSet
    have hp := hf.preimage p.injective
    have hn := hf.preimage n.injective
    have he := hf.preimage e.injective
    have hr : {q : Z | p q.val.2 ∈ F}.Countable := by
      apply (((countable_univ (α := Bool)).prod hp).preimage
        (Subtype.val_injective (p := fun z ↦ z ∈ Z))).mono
      exact fun _ h ↦ ⟨trivial, h⟩
    exact (((((((hf.preimage a.injective).image _).union
      (hn.biUnion fun t _ ↦ (hd t).image _)).union
      (hp.biUnion fun z _ ↦ (support_fin z).countable.image _)).union
      (hr.image _)).union (he.biUnion fun i _ ↦ he.biUnion fun j _ ↦ (hm i j).image _)).union
      ((count_parts hn).biUnion fun A _ ↦ (hs A).image _)).union ((packets hn).image _)
  obtain ⟨L, hL, cl, sp⟩ := hS (observed p W false) (observed p W true) H hH
  let C := e ⁻¹' L
  let K := n ⁻¹' L
  have forward (z : Packet N T) (hz : support z ⊆ K) : p z ∈ L := by
    let F := (support_fin z).toFinset.image n
    have hf : (↑F : Set Code) ⊆ L := by
      intro c hc
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hc
      exact hz ((support_fin z).mem_toFinset.mp ht)
    exact cl F hf (Or.inr ⟨z, fun t ht ↦ Finset.mem_image_of_mem n
      ((support_fin z).mem_toFinset.mpr ht), rfl⟩)
  refine ⟨C, K, L, ⟨hL.preimage e.injective, hL.preimage n.injective, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro t ht u hu
    apply cl {n t} (by simpa using (show n t ∈ L from ht))
    exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr
      (mem_iUnion₂.mpr ⟨t, by simp, mem_image_of_mem _ hu⟩))))))
  · intro i hi j hj t ht
    change e i ∈ L at hi
    change e j ∈ L at hj
    apply cl {e i, e j} (by simp [Set.insert_subset_iff, hi, hj])
    exact Or.inl (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨i, by simp, mem_iUnion₂.mpr
      ⟨j, by simp, mem_image_of_mem _ ht⟩⟩)))
  · intro F hF i hi
    have hf : (↑(F.image n) : Set Code) ⊆ L := by
      rw [Finset.coe_image]
      exact image_subset_iff.mpr hF
    exact cl _ hf (Or.inl (Or.inr (mem_iUnion₂.mpr
      ⟨F, fun _ h ↦ Finset.mem_image_of_mem n h, mem_image_of_mem _ hi⟩)))
  · intro t ht b m h
    apply ht
    apply cl {a ((b, t), m)} (by simpa)
    exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl ⟨((b, t), m), by simp, rfl⟩)))))
  · intro b z
    constructor
    · rintro ⟨⟨z', hz', hw⟩, hz⟩
      obtain rfl := p.injective hz'
      let q : Z := ⟨(b, z'), hw⟩
      have hc := cl {p z'} (by simpa)
      refine ⟨fun t ht ↦ hc (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr
        (mem_iUnion₂.mpr ⟨z', by simp, mem_image_of_mem _ ht⟩)))))), pick q,
        hc (Or.inl (Or.inl (Or.inl (Or.inr ⟨q, Finset.mem_singleton_self _, rfl⟩)))), ?_⟩
      exact (show ∃ i, W q.val.1 i q.val.2 from q.property).choose_spec
    · rintro ⟨hz, i, _, hi⟩
      exact ⟨⟨z, rfl, i, hi⟩, forward z hz⟩
  · intro b R hr i hi hb
    cases b
    · exact (sp R hr i hi hb).1
    · exact (sp R hr i hi hb).2

end TopologyByExample.OpenProblems.Resolved.CohenProducts
