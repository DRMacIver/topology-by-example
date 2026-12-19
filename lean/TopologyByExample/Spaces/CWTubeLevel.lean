/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeFull
public import TopologyByExample.Spaces.CWTubeLevelThresholds

/-!
# Signed coordinates on the realisation of the disjoint pair order

Encode the two sets in a disjoint pair by the two copies of the index set.
The corresponding barycentric masses have disjoint supports, so their signed
difference retains both. Taking positive thresholds recovers a chain from
any point of the level set. This works both with and without face conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CWTube

open McCord

namespace Layers

variable {V : Type} {D : Set V × Set V → Prop}

/-- A coordinate with a chosen sign occurs in the corresponding set of a pair. -/
def occurs (p : {p // D p}) : V ⊕ V → Prop
  | .inl i => i ∈ p.val.1
  | .inr i => i ∈ p.val.2

theorem occurs_order (p q : {p // D p}) :
    p ≤ q ↔ ∀ i, occurs p i → occurs q i := by
  constructor
  · intro h
    rintro (i | i)
    · exact fun hi ↦ h.1 hi
    · exact fun hi ↦ h.2 hi
  · intro h
    exact ⟨fun i ↦ h (.inl i), fun i ↦ h (.inr i)⟩

variable [Fintype {p // D p}]

/-- The signed vector obtained by averaging the signed indicators along a chain. -/
def vector (w : Realization {p // D p}) (i : V) : ℝ :=
  mass occurs w (.inl i) - mass occurs w (.inr i)

theorem continuous_vector : Continuous (vector (D := D)) :=
  continuous_pi fun i ↦ (continuous_mass occurs (.inl i)).sub (continuous_mass occurs (.inr i))

variable (good : ∀ p : {p // D p}, p.val.1.Nonempty ∧ p.val.2.Nonempty ∧
  Disjoint p.val.1 p.val.2)

include good in
private theorem no_overlap (w : Realization {p // D p}) (i : V) :
    mass occurs w (.inl i) = 0 ∨ mass occurs w (.inr i) = 0 := by
  by_cases h : i ∈ w.greatestVertex.val.1
  · exact Or.inr (mass_zero occurs occurs_order w (.inr i)
      (Set.disjoint_left.mp (good w.greatestVertex).2.2 h))
  · exact Or.inl (mass_zero occurs occurs_order w (.inl i) h)

include good in
private theorem full (w : Realization {p // D p}) : vector w ∈ FullLevel V := by
  obtain ⟨p, -, h⟩ := exists_least w
  obtain ⟨⟨i, hi⟩, ⟨j, hj⟩, -⟩ := good p
  have hi' := mass_one occurs w (.inl i) (fun q hq ↦ (h q hq).1 hi)
  have hj' := mass_one occurs w (.inr j) (fun q hq ↦ (h q hq).2 hj)
  refine ⟨fun k ↦ ?_, ⟨i, ?_⟩, ⟨j, ?_⟩⟩
  · apply abs_le.mpr
    unfold vector
    constructor <;> linarith [mass_nonneg occurs w (.inl k), mass_nonneg occurs w (.inr k),
      mass_le occurs w (.inl k), mass_le occurs w (.inr k)]
  · have hz := (no_overlap good w i).resolve_left (by rw [hi']; exact one_ne_zero)
    rw [vector, hi', hz, sub_zero]
  · have hz := (no_overlap good w j).resolve_right (by rw [hj']; exact one_ne_zero)
    rw [vector, hj', hz, zero_sub]

private theorem support (w : Realization {p // D p}) :
    pos (vector w) ⊆ w.greatestVertex.val.1 ∧ neg (vector w) ⊆ w.greatestVertex.val.2 := by
  constructor
  · intro i hi
    by_contra hn
    change 0 < mass occurs w (.inl i) - mass occurs w (.inr i) at hi
    rw [mass_zero occurs occurs_order w (.inl i) hn] at hi
    exact hi.not_ge (sub_nonpos.mpr (mass_nonneg _ _ _))
  · intro i hi
    by_contra hn
    change mass occurs w (.inl i) - mass occurs w (.inr i) < 0 at hi
    rw [mass_zero occurs occurs_order w (.inr i) hn] at hi
    exact hi.not_ge (sub_nonneg.mpr (mass_nonneg _ _ _))

/-- Separate the two signs into nonnegative coordinates. -/
def parts (x : V → ℝ) : V ⊕ V → ℝ
  | .inl i => max (x i) 0
  | .inr i => max (-x i) 0

include good in
private theorem recover (w : Realization {p // D p}) :
    parts (vector w) = mass occurs w := by
  funext e
  rcases e with i | i
  · rcases no_overlap good w i with h | h
    · rw [parts, vector, h, max_eq_right (sub_nonpos.mpr (mass_nonneg _ _ _))]
    · rw [parts, vector, h, sub_zero, max_eq_left (mass_nonneg _ _ _)]
  · rcases no_overlap good w i with h | h
    · rw [parts, vector, h, zero_sub, neg_neg, max_eq_left (mass_nonneg _ _ _)]
    · rw [parts, vector, h, sub_zero, max_eq_right (neg_nonpos.mpr (mass_nonneg _ _ _))]

include good in
theorem vector_injective : Function.Injective (vector (D := D)) := by
  intro w z h
  have hne (p : {p // D p}) : ∃ i, occurs p i := by
    obtain ⟨i, hi⟩ := (good p).1
    exact ⟨.inl i, hi⟩
  apply mass_injective occurs occurs_order hne
  rw [← recover good, ← recover good, h]

private theorem parts_bound {x : V → ℝ} (h : x ∈ FullLevel V) :
    ∀ i, 0 ≤ parts x i ∧ parts x i ≤ 1 := by
  rintro (i | i)
  · exact ⟨le_max_right _ _, max_le (abs_le.mp (h.1 i)).2 zero_le_one⟩
  · exact ⟨le_max_right _ _, max_le (neg_le.mp (abs_le.mp (h.1 i)).1) zero_le_one⟩

variable [Finite V]

private theorem from_cuts (x : V → ℝ) (hx : x ∈ FullLevel V)
    (h : ∀ t : ℝ, 0 < t → t ≤ 1 → D ({i | t ≤ x i}, {i | t ≤ -x i})) :
    ∃ w : Realization {p // D p}, vector w = x := by
  have cuts (t : ℝ) (ht : 0 < t) (ht' : t ≤ 1) :
      ∃ p : {p // D p}, ∀ i, occurs p i ↔ t ≤ parts x i := by
    refine ⟨⟨_, h t ht ht'⟩, ?_⟩
    rintro (i | i) <;> simp only [occurs, parts, mem_ofPred_eq, le_max_iff, ht.not_ge, or_false]
  obtain ⟨w, hw⟩ := realize occurs occurs_order _ (parts_bound hx) cuts
  refine ⟨w, ?_⟩
  funext i
  rw [vector, hw, parts, parts]
  rcases le_total 0 (x i) with hi | hi
  · rw [max_eq_left hi, max_eq_right (neg_nonpos.mpr hi), sub_zero]
  · rw [max_eq_right hi, max_eq_left (neg_nonneg.mpr hi), zero_sub, neg_neg]

variable (S : Set (V → ℝ)) (C : Set V → Set V → Prop)
    (down : ∀ {a b c d}, a ⊆ c → b ⊆ d → C c d → C a b)
    (order : ∀ a b, D (a, b) ↔ a.Nonempty ∧ b.Nonempty ∧ Disjoint a b ∧ C a b)
    (level : ∀ x, x ∈ S ↔ x ∈ FullLevel V ∧ C (pos x) (neg x))

omit [Fintype {p // D p}] [Finite V] in
include order in
theorem valid (p : {p // D p}) :
    p.val.1.Nonempty ∧ p.val.2.Nonempty ∧ Disjoint p.val.1 p.val.2 := by
  obtain ⟨a, b, c, -⟩ := (order p.val.1 p.val.2).mp p.property
  exact ⟨a, b, c⟩

omit [Finite V] in
include down order level in
theorem vector_mem (w : Realization {p // D p}) : vector w ∈ S :=
  (level _).mpr ⟨full (valid C order) w, down (support w).1 (support w).2
    ((order _ _).mp w.greatestVertex.property).2.2.2⟩

include down order level in
theorem vector_onto (x : V → ℝ) (h : x ∈ S) :
    ∃ w : Realization {p // D p}, vector w = x := by
  obtain ⟨hx, hs⟩ := (level x).mp h
  apply from_cuts x hx
  intro t ht ht'
  obtain ⟨i, hi⟩ := hx.2.1
  obtain ⟨j, hj⟩ := hx.2.2
  refine (order _ _).mpr ⟨⟨i, ?_⟩, ⟨j, ?_⟩, Set.disjoint_left.mpr ?_, down ?_ ?_ hs⟩
  · exact ht'.trans_eq hi.symm
  · change t ≤ -x j
    rwa [hj, neg_neg]
  · intro k hk hk'
    exact (lt_of_lt_of_le ht hk).not_ge (neg_pos.mp (lt_of_lt_of_le ht hk')).le
  · exact fun _ hk ↦ ht.trans_le hk
  · exact fun _ hk ↦ neg_pos.mp (ht.trans_le hk)

/-- Signed coordinates identify the order complex and its level set for any
downward closed constraint on the two supports. -/
def homeo (down : ∀ {a b c d}, a ⊆ c → b ⊆ d → C c d → C a b)
    (order : ∀ a b, D (a, b) ↔ a.Nonempty ∧ b.Nonempty ∧ Disjoint a b ∧ C a b)
    (level : ∀ x, x ∈ S ↔ x ∈ FullLevel V ∧ C (pos x) (neg x)) :
    Realization {p // D p} ≃ₜ ↥S := by
  let f : Realization {p // D p} → S := fun w ↦ ⟨vector w, vector_mem S C down order level w⟩
  have hf : Function.Bijective f := by
    refine ⟨fun w z hw ↦ vector_injective (valid C order) (congrArg Subtype.val hw), ?_⟩
    intro x
    obtain ⟨w, hw⟩ := vector_onto S C down order level x.val x.property
    exact ⟨w, Subtype.ext hw⟩
  have : CompactSpace (Realization {p // D p}) := compactSpace_realization
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
    (continuous_vector.subtype_mk _)

end Layers

variable {V : Type} [Fintype V]

/-- The geometric realisation of the pair order is the signed level set. -/
def levelHomeo (K : Complex V) : Space K ≃ₜ ↥(Level K) := by
  refine Layers.homeo (Level K) (fun a b ↦ K.face a ∧ K.dual.face b)
    (fun h k hs ↦ ⟨K.lower h hs.1, K.dual.lower k hs.2⟩)
    (fun _ _ ↦ Iff.rfl) (fun x ↦ ?_)
  exact ⟨fun ⟨h, ha, hb, hs⟩ ↦ ⟨⟨h, ha, hb⟩, hs⟩, fun ⟨⟨h, ha, hb⟩, hs⟩ ↦ ⟨h, ha, hb, hs⟩⟩

/-- Without face conditions one obtains the ambient set with the two prescribed extrema. -/
def fullHomeo (V : Type) [Fintype V] : Realization (Ambient V) ≃ₜ ↥(FullLevel V) :=
  Layers.homeo (FullLevel V) (fun _ _ ↦ True) (fun _ _ _ ↦ trivial)
    (fun a b ↦ by simp) (fun _ ↦ by simp)

end TopologyByExample.CWTube
