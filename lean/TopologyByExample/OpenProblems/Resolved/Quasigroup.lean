/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Data.Set.Countable
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Tauto

/-!
# Congruences of compact topological quasigroups

A congruence of a topological quasigroup is an equivalence relation that is compatible with the
multiplication and the two divisions. The saturation of an open set for a congruence is open. For a
closed congruence `R` of a compact quasigroup and a countable family of clopen sets there is a
selection of points `t x` in the classes of `R` that is constant on the classes and for which the
preimages of the clopen sets of the family are clopen. On a compact zero-dimensional
quasigroup, every clopen set belongs to a countable family of clopen sets that determines a closed
congruence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Quasigroup

/-- A topological quasigroup. -/
structure Quasi (X : Type) [TopologicalSpace X] where
  /-- The multiplication. -/
  mul : X → X → X
  /-- The left division. -/
  ldiv : X → X → X
  /-- The right division. -/
  rdiv : X → X → X
  /-- The multiplication is continuous. -/
  continuous_mul : Continuous fun p : X × X ↦ mul p.1 p.2
  /-- The left division is continuous. -/
  continuous_ldiv : Continuous fun p : X × X ↦ ldiv p.1 p.2
  /-- The right division is continuous. -/
  continuous_rdiv : Continuous fun p : X × X ↦ rdiv p.1 p.2
  /-- The right division gives a solution. -/
  rdiv_mul : ∀ a b, mul (rdiv a b) b = a
  /-- The solution is unique. -/
  mul_rdiv : ∀ a b, rdiv (mul a b) b = a
  /-- The left division gives a solution. -/
  mul_ldiv : ∀ a b, mul b (ldiv b a) = a
  /-- The solution is unique. -/
  ldiv_mul : ∀ a b, ldiv b (mul b a) = a

variable {X : Type} [TopologicalSpace X]

/-- The relation is preserved by the operation. -/
def Compat (R : X → X → Prop) (o : X → X → X) : Prop :=
  ∀ a a' b b', R a a' → R b b' → R (o a b) (o a' b')

/-- A congruence of a quasigroup. -/
structure IsCong (q : Quasi X) (R : X → X → Prop) : Prop where
  /-- The relation is an equivalence relation. -/
  equiv : Equivalence R
  /-- The relation is compatible with the multiplication. -/
  mul : Compat R q.mul
  /-- The relation is compatible with the left division. -/
  ldiv : Compat R q.ldiv
  /-- The relation is compatible with the right division. -/
  rdiv : Compat R q.rdiv

theorem IsCong.iInter {q : Quasi X} {ι : Type} {R : ι → X → X → Prop} (h : ∀ i, IsCong q (R i))
    (s : Set ι) : IsCong q fun x y ↦ ∀ i ∈ s, R i x y where
  equiv := ⟨fun x i _ ↦ (h i).equiv.refl x, fun h1 i hi ↦ (h i).equiv.symm (h1 i hi),
    fun h1 h2 i hi ↦ (h i).equiv.trans (h1 i hi) (h2 i hi)⟩
  mul _ _ _ _ h1 h2 i hi := (h i).mul _ _ _ _ (h1 i hi) (h2 i hi)
  ldiv _ _ _ _ h1 h2 i hi := (h i).ldiv _ _ _ _ (h1 i hi) (h2 i hi)
  rdiv _ _ _ _ h1 h2 i hi := (h i).rdiv _ _ _ _ (h1 i hi) (h2 i hi)

/-- Saturations of open sets are open. -/
theorem isOpen_saturation {q : Quasi X} {R : X → X → Prop} (hR : IsCong q R) {U : Set X}
    (hU : IsOpen U) : IsOpen {x | ∃ y, R x y ∧ y ∈ U} := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro x ⟨y, hxy, hy⟩
  let f (x' : X) : X := q.mul (q.rdiv x' (q.ldiv x x)) (q.ldiv x y)
  have hf : Continuous f := q.continuous_mul.comp ((q.continuous_rdiv.comp
    (continuous_id.prodMk continuous_const)).prodMk continuous_const)
  have h1 : f x = y := by
    have h2 : q.rdiv x (q.ldiv x x) = x := by
      have h3 := q.mul_rdiv x (q.ldiv x x)
      rwa [q.mul_ldiv] at h3
    change q.mul (q.rdiv x (q.ldiv x x)) (q.ldiv x y) = y
    rw [h2, q.mul_ldiv]
  have h2 : f ⁻¹' U ∈ 𝓝 x := hf.continuousAt.preimage_mem_nhds (hU.mem_nhds (h1.symm ▸ hy))
  refine mem_of_superset h2 fun x' hx' ↦ ⟨f x', ?_, hx'⟩
  have h3 : R (f x') (q.mul (q.rdiv x' (q.ldiv x x)) (q.ldiv x x)) :=
    hR.mul _ _ _ _ (hR.equiv.refl _) (hR.ldiv _ _ _ _ (hR.equiv.refl _) (hR.equiv.symm hxy))
  rw [q.rdiv_mul] at h3
  exact hR.equiv.symm h3

theorem isClopen_saturation [CompactSpace X] {q : Quasi X} {R : X → X → Prop} (hR : IsCong q R)
    (hc : IsClosed {p : X × X | R p.1 p.2}) {U : Set X} (hU : IsClopen U) :
    IsClopen {x | ∃ y, R x y ∧ y ∈ U} := by
  refine ⟨?_, isOpen_saturation hR hU.2⟩
  have h1 := isClosedMap_snd_of_compactSpace (X := X) (Y := X) _
    ((hc.preimage continuous_swap).inter (hU.1.preimage continuous_fst))
  convert h1 using 1
  ext x
  constructor
  · rintro ⟨y, h2, h3⟩
    exact ⟨(y, x), ⟨h2, h3⟩, rfl⟩
  · rintro ⟨⟨y, x'⟩, ⟨h2, h3⟩, rfl⟩
    exact ⟨y, h2, h3⟩

section Selection

open Classical in
/-- The set of points of `S` with lexicographically maximal initial segment. -/
noncomputable def lex (c : ℕ → Set X) (S : Set X) : ℕ → Set X
  | 0 => S
  | n + 1 => if (lex c S n ∩ c n).Nonempty then lex c S n ∩ c n else lex c S n \ c n

omit [TopologicalSpace X] in
theorem lex_subset (c : ℕ → Set X) (S : Set X) (n : ℕ) : lex c S (n + 1) ⊆ lex c S n := by
  rw [lex]
  split_ifs
  · exact inter_subset_left
  · exact sdiff_subset

omit [TopologicalSpace X] in
theorem lex_nonempty (c : ℕ → Set X) {S : Set X} (hS : S.Nonempty) (n : ℕ) :
    (lex c S n).Nonempty := by
  induction n with
  | zero => exact hS
  | succ n ih =>
    rw [lex]
    split_ifs with h
    · exact h
    · obtain ⟨x, hx⟩ := ih
      exact ⟨x, hx, fun h1 ↦ h ⟨x, hx, h1⟩⟩

theorem lex_closed {c : ℕ → Set X} (hc : ∀ n, IsClopen (c n)) {S : Set X} (hS : IsClosed S)
    (n : ℕ) : IsClosed (lex c S n) := by
  induction n with
  | zero => exact hS
  | succ n ih =>
    rw [lex]
    split_ifs
    · exact ih.inter (hc n).1
    · exact ih.sdiff (hc n).2

variable [CompactSpace X] {q : Quasi X} {R : X → X → Prop} (hR : IsCong q R)
  (hc : IsClosed {p : X × X | R p.1 p.2})
include hR hc

theorem isClopen_lex {c : ℕ → Set X} (hcl : ∀ n, IsClopen (c n)) (n : ℕ) :
    ∀ E, IsClopen E → IsClopen {x | (lex c {y | R x y} n ∩ E).Nonempty} := by
  induction n with
  | zero => exact fun E hE ↦ isClopen_saturation hR hc hE
  | succ n ih =>
    intro E hE
    have h : {x | (lex c {y | R x y} (n + 1) ∩ E).Nonempty} =
        ({x | (lex c {y | R x y} n ∩ c n).Nonempty} ∩
          {x | (lex c {y | R x y} n ∩ (c n ∩ E)).Nonempty}) ∪
        ({x | (lex c {y | R x y} n ∩ c n).Nonempty}ᶜ ∩
          {x | (lex c {y | R x y} n ∩ (E \ c n)).Nonempty}) := by
      ext x
      change (lex c {y | R x y} (n + 1) ∩ E).Nonempty ↔
        ((lex c {y | R x y} n ∩ c n).Nonempty ∧ (lex c {y | R x y} n ∩ (c n ∩ E)).Nonempty) ∨
        (¬ (lex c {y | R x y} n ∩ c n).Nonempty ∧ (lex c {y | R x y} n ∩ (E \ c n)).Nonempty)
      rw [lex]
      split_ifs with h1
      · rw [inter_assoc]
        simp [h1]
      · have h2 : lex c {y | R x y} n \ c n ∩ E = lex c {y | R x y} n ∩ (E \ c n) := by
          ext z
          exact ⟨fun h ↦ ⟨h.1.1, h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩
        rw [h2]
        simp [h1]
    rw [h]
    exact ((ih _ (hcl n)).inter (ih _ ((hcl n).inter hE))).union
      ((ih _ (hcl n)).compl.inter (ih _ (hE.inter (hcl n).compl)))

/-- A selection of points in the classes of a closed congruence. -/
theorem exists_selection [Nonempty X] {𝒞 : Set (Set X)} (h𝒞 : 𝒞.Countable)
    (hcl : ∀ C ∈ 𝒞, IsClopen C) : ∃ t : X → X, (∀ x, R x (t x)) ∧ (∀ x y, R x y → t x = t y) ∧
      ∀ C ∈ 𝒞, IsClopen (t ⁻¹' C) := by
  rcases 𝒞.eq_empty_or_nonempty with rfl | hne
  · obtain ⟨t, h1, h2, -⟩ : ∃ t : X → X, (∀ x, R x (t x)) ∧ (∀ x y, R x y → t x = t y) ∧ True := by
      let s : Setoid X := ⟨R, hR.equiv⟩
      exact ⟨fun x ↦ (Quotient.mk s x).out, fun x ↦ hR.equiv.symm (Quotient.mk_out (s := s) x),
        fun x y h ↦ congrArg Quotient.out (Quotient.sound (s := s) h), trivial⟩
    exact ⟨t, h1, h2, by simp⟩
  obtain ⟨c, rfl⟩ := h𝒞.exists_eq_range hne
  have hcl' (n : ℕ) : IsClopen (c n) := hcl _ ⟨n, rfl⟩
  let t (x : X) : X := Classical.epsilon (· ∈ ⋂ n, lex c {y | R x y} n)
  have ht (x : X) : t x ∈ ⋂ n, lex c {y | R x y} n := by
    refine Classical.epsilon_spec (p := (· ∈ ⋂ n, lex c {y | R x y} n)) ?_
    have hS : IsClosed {y | R x y} := hc.preimage (Continuous.prodMk_right x)
    exact IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _ (lex_subset c _)
      (lex_nonempty c ⟨x, hR.equiv.refl x⟩) (lex_closed hcl' hS 0).isCompact
      (lex_closed hcl' hS)
  refine ⟨t, fun x ↦ mem_iInter.1 (ht x) 0, fun x y hxy ↦ ?_, ?_⟩
  · have h1 : {z | R x z} = {z | R y z} := by
      ext z
      exact ⟨hR.equiv.trans (hR.equiv.symm hxy), hR.equiv.trans hxy⟩
    simp only [t, h1]
  · rintro _ ⟨n, rfl⟩
    convert isClopen_lex hR hc hcl' n _ (hcl' n) using 1
    ext x
    have h1 := mem_iInter.1 (ht x) (n + 1)
    rw [lex] at h1
    split_ifs at h1 with h2
    · exact ⟨fun _ ↦ h2, fun _ ↦ h1.2⟩
    · exact ⟨fun h ↦ (h1.2 h).elim, fun h ↦ (h2 h).elim⟩

end Selection

section Determination

/-- The family `𝒞` determines the operation. -/
def Determines (𝒞 : Set (Set X)) (o : X → X → X) : Prop := ∀ C ∈ 𝒞, ∃ 𝓕 ⊆ 𝒞, 𝓕.Finite ∧
  ∀ a a' b b', (∀ D ∈ 𝓕, (a ∈ D ↔ a' ∈ D) ∧ (b ∈ D ↔ b' ∈ D)) → (o a b ∈ C ↔ o a' b' ∈ C)

/-- A family of clopen sets that determines all operations of the quasigroup. -/
structure Good (q : Quasi X) (𝒞 : Set (Set X)) : Prop where
  /-- The family is countable. -/
  countable : 𝒞.Countable
  /-- The sets of the family are clopen. -/
  clopen : ∀ C ∈ 𝒞, IsClopen C
  /-- The family determines the multiplication. -/
  mul : Determines 𝒞 q.mul
  /-- The family determines the left division. -/
  ldiv : Determines 𝒞 q.ldiv
  /-- The family determines the right division. -/
  rdiv : Determines 𝒞 q.rdiv

/-- The equivalence relation of a family of sets. -/
def Same (𝒞 : Set (Set X)) (x y : X) : Prop := ∀ C ∈ 𝒞, (x ∈ C ↔ y ∈ C)

omit [TopologicalSpace X] in
theorem Determines.compat {𝒞 : Set (Set X)} {o : X → X → X} (h : Determines 𝒞 o) :
    Compat (Same 𝒞) o := fun a a' b b' h1 h2 C hC ↦ by
  obtain ⟨𝓕, h𝓕, -, h3⟩ := h C hC
  exact h3 a a' b b' fun D hD ↦ ⟨h1 D (h𝓕 hD), h2 D (h𝓕 hD)⟩

theorem Good.isCong {q : Quasi X} {𝒞 : Set (Set X)} (h : Good q 𝒞) : IsCong q (Same 𝒞) where
  equiv := ⟨fun _ _ _ ↦ Iff.rfl, fun h1 C hC ↦ (h1 C hC).symm,
    fun h1 h2 C hC ↦ (h1 C hC).trans (h2 C hC)⟩
  mul := h.mul.compat
  ldiv := h.ldiv.compat
  rdiv := h.rdiv.compat

theorem isClosed_same {𝒞 : Set (Set X)} (h : ∀ C ∈ 𝒞, IsClopen C) :
    IsClosed {p : X × X | Same 𝒞 p.1 p.2} := by
  have h1 : {p : X × X | Same 𝒞 p.1 p.2} =
      ⋂ C ∈ 𝒞, ((Prod.fst ⁻¹' C ∩ Prod.snd ⁻¹' C) ∪ (Prod.fst ⁻¹' Cᶜ ∩ Prod.snd ⁻¹' Cᶜ)) := by
    ext p
    simp only [Same, mem_ofPred_eq, mem_iInter, mem_union, mem_inter_iff, mem_preimage,
      mem_compl_iff]
    exact forall₂_congr fun C _ ↦ by tauto
  rw [h1]
  refine isClosed_biInter fun C hC ↦ ?_
  exact (((h C hC).1.preimage continuous_fst).inter ((h C hC).1.preimage continuous_snd)).union
    (((h C hC).compl.1.preimage continuous_fst).inter ((h C hC).compl.1.preimage continuous_snd))

variable [CompactSpace X] [ZeroDimensionalSpace X]

theorem exists_finite_determination {W : Set (X × X)} (hW : IsClopen W) :
    ∃ 𝓕 : Set (Set X), 𝓕.Finite ∧ (∀ D ∈ 𝓕, IsClopen D) ∧ ∀ a a' b b',
      (∀ D ∈ 𝓕, (a ∈ D ↔ a' ∈ D) ∧ (b ∈ D ↔ b' ∈ D)) → ((a, b) ∈ W ↔ (a', b') ∈ W) := by
  have hbox (W : Set (X × X)) (hW : IsOpen W) (p : X × X) (hp : p ∈ W) : ∃ A B : Set X,
      IsClopen A ∧ IsClopen B ∧ p.1 ∈ A ∧ p.2 ∈ B ∧ A ×ˢ B ⊆ W := by
    obtain ⟨A, B, hA, hB, h1, h2, h3⟩ := isOpen_prod_iff.1 hW p.1 p.2 hp
    obtain ⟨A', hA', h4, h5⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open h1 hA
    obtain ⟨B', hB', h6, h7⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open h2 hB
    exact ⟨A', B', hA', hB', h4, h6, (prod_mono h5 h7).trans h3⟩
  have h (p : X × X) : ∃ A B : Set X, IsClopen A ∧ IsClopen B ∧ p.1 ∈ A ∧ p.2 ∈ B ∧
      (A ×ˢ B ⊆ W ∨ A ×ˢ B ⊆ Wᶜ) := by
    by_cases hp : p ∈ W
    · obtain ⟨A, B, h1, h2, h3, h4, h5⟩ := hbox W hW.2 p hp
      exact ⟨A, B, h1, h2, h3, h4, Or.inl h5⟩
    · obtain ⟨A, B, h1, h2, h3, h4, h5⟩ := hbox Wᶜ hW.compl.2 p hp
      exact ⟨A, B, h1, h2, h3, h4, Or.inr h5⟩
  choose A B hA hB hpA hpB hAB using h
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun p ↦ A p ×ˢ B p)
    (fun p ↦ (hA p).2.prod (hB p).2) fun p _ ↦ mem_iUnion.2 ⟨p, hpA p, hpB p⟩
  refine ⟨A '' s ∪ B '' s, (s.finite_toSet.image A).union (s.finite_toSet.image B), ?_, ?_⟩
  · rintro _ (⟨p, -, rfl⟩ | ⟨p, -, rfl⟩)
    · exact hA p
    · exact hB p
  · intro a a' b b' h1
    obtain ⟨p, hp, h2⟩ := mem_iUnion₂.1 (hs (mem_univ (a, b)))
    have h3 : (a', b') ∈ A p ×ˢ B p :=
      ⟨(h1 _ (Or.inl ⟨p, hp, rfl⟩)).1.1 h2.1, (h1 _ (Or.inr ⟨p, hp, rfl⟩)).2.1 h2.2⟩
    rcases hAB p with h4 | h4
    · exact iff_of_true (h4 h2) (h4 h3)
    · exact iff_of_false (h4 h2) (h4 h3)

/-- Every clopen set belongs to a countable family that determines a congruence. -/
theorem exists_good (q : Quasi X) {U : Set X} (hU : IsClopen U) : ∃ 𝒞, Good q 𝒞 ∧ U ∈ 𝒞 := by
  have h (o : X → X → X) (ho : Continuous fun p : X × X ↦ o p.1 p.2) (C : Set X) :
      ∃ 𝓕 : Set (Set X), 𝓕.Finite ∧ (∀ D ∈ 𝓕, IsClopen D) ∧ (IsClopen C → ∀ a a' b b',
        (∀ D ∈ 𝓕, (a ∈ D ↔ a' ∈ D) ∧ (b ∈ D ↔ b' ∈ D)) → (o a b ∈ C ↔ o a' b' ∈ C)) := by
    by_cases hC : IsClopen C
    · obtain ⟨𝓕, h1, h2, h3⟩ := exists_finite_determination (hC.preimage ho)
      exact ⟨𝓕, h1, h2, fun _ ↦ h3⟩
    · exact ⟨∅, finite_empty, by simp, fun h ↦ (hC h).elim⟩
  choose f1 hf1 hc1 hd1 using h q.mul q.continuous_mul
  choose f2 hf2 hc2 hd2 using h q.ldiv q.continuous_ldiv
  choose f3 hf3 hc3 hd3 using h q.rdiv q.continuous_rdiv
  let f (C : Set X) : Set (Set X) := f1 C ∪ f2 C ∪ f3 C
  have hf (C : Set X) : (f C).Finite := ((hf1 C).union (hf2 C)).union (hf3 C)
  let S : ℕ → Set (Set X) := fun n ↦ Nat.rec {U} (fun _ 𝒮 ↦ ⋃ C ∈ 𝒮, f C) n
  have hS (n : ℕ) : S (n + 1) = ⋃ C ∈ S n, f C := rfl
  have hScl (n : ℕ) : ∀ C ∈ S n, IsClopen C := by
    induction n with
    | zero =>
      intro C hC
      have h1 : C = U := hC
      exact h1 ▸ hU
    | succ n ih =>
      intro D hD
      rw [hS] at hD
      obtain ⟨C, -, h1⟩ := mem_iUnion₂.1 hD
      rcases h1 with (h1 | h1) | h1
      · exact hc1 C D h1
      · exact hc2 C D h1
      · exact hc3 C D h1
  have hSc (n : ℕ) : (S n).Countable := by
    induction n with
    | zero => exact countable_singleton U
    | succ n ih => exact ih.biUnion fun C _ ↦ (hf C).countable
  have hstep {C : Set X} (hC : C ∈ ⋃ n, S n) : f C ⊆ ⋃ n, S n := by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hC
    exact fun D hD ↦ mem_iUnion.2 ⟨n + 1, mem_iUnion₂.2 ⟨C, hn, hD⟩⟩
  have hcl (C : Set X) (hC : C ∈ ⋃ n, S n) : IsClopen C := by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hC
    exact hScl n C hn
  refine ⟨⋃ n, S n, ⟨countable_iUnion hSc, hcl, fun C hC ↦ ?_, fun C hC ↦ ?_, fun C hC ↦ ?_⟩,
    mem_iUnion.2 ⟨0, rfl⟩⟩
  · exact ⟨f1 C, fun D hD ↦ hstep hC (Or.inl (Or.inl hD)), hf1 C, hd1 C (hcl C hC)⟩
  · exact ⟨f2 C, fun D hD ↦ hstep hC (Or.inl (Or.inr hD)), hf2 C, hd2 C (hcl C hC)⟩
  · exact ⟨f3 C, fun D hD ↦ hstep hC (Or.inr hD), hf3 C, hd3 C (hcl C hC)⟩

end Determination

end TopologyByExample.OpenProblems.Resolved.Quasigroup
