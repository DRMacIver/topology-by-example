/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Data.Nat.Pairing
import TopologyByExample.Theorems.CompactTests.MinimalSupport

/-!
# No universal closed partition into countably many fibres

Test a proposed universal partition on a sequence of copies of itself, relabelled
disjointly and approaching a fresh label. A lift even after a compact cover would
give a minimal closed set supporting lifts. Removing all relatively open
monochromatic patches preserves this property, contradicting the Baire theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set OnePoint

namespace TopologyByExample.CondensedTopology.Cofinite

variable {K T : Type*}

private def label (f : K → ℕ) (s : K × OnePoint ℕ) : ℕ :=
  OnePoint.rec 0 (fun n ↦ (Nat.pair n (f s.1)).succ) s.2

private theorem label_zero (x : K) (f : K → ℕ) : label f (x, ∞) = 0 := rfl

private theorem label_succ (x : K) (f : K → ℕ) (n : ℕ) :
    label f (x, n) = (Nat.pair n (f x)).succ := rfl

variable [TopologicalSpace K] [TopologicalSpace T]

private theorem closed_label {f : K → ℕ} (hf : ∀ n, IsClosed (f ⁻¹' {n})) (i : ℕ) :
    IsClosed (label f ⁻¹' {i}) := by
  cases i with
  | zero =>
    suffices label f ⁻¹' {0} = Prod.snd ⁻¹' {(∞ : OnePoint ℕ)} by
      rw [this]
      exact isClosed_singleton.preimage continuous_snd
    ext ⟨x, t⟩
    induction t using OnePoint.rec <;> simp [label_zero, label_succ]
  | succ m =>
    obtain ⟨n, k, rfl⟩ : ∃ n k, Nat.pair n k = m :=
      ⟨_, _, Nat.pair_unpair m⟩
    suffices label f ⁻¹' {(Nat.pair n k).succ} =
        (f ⁻¹' {k}) ×ˢ {(n : OnePoint ℕ)} by
      rw [this]
      exact (hf k).prod isClosed_singleton
    ext ⟨x, t⟩
    induction t using OnePoint.rec <;> simp [label_zero, label_succ, Nat.pair_eq_pair, and_comm]

private def core (f : K → ℕ) (A : Set K) : Set K :=
  A ∩ ⋂ i, closure (A \ f ⁻¹' {i})

private theorem mem_core {f : K → ℕ} {A : Set K} {x : K} (hx : x ∈ A)
    (h : x ∈ closure (A \ f ⁻¹' {f x})) : x ∈ core f A := by
  refine ⟨hx, mem_iInter.mpr fun i ↦ ?_⟩
  by_cases e : f x = i
  · rwa [← e]
  exact subset_closure ⟨hx, e⟩

private theorem not_subset_core [CompactSpace K] [T2Space K] {f : K → ℕ}
    (hf : ∀ n, IsClosed (f ⁻¹' {n})) (A : Set K) (hc : IsClosed A) (hne : A.Nonempty) :
    ¬ A ⊆ core f A := by
  let : CompactSpace A := isCompact_iff_compactSpace.mp hc.isCompact
  let : Nonempty A := hne.to_subtype
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hf i).preimage (continuous_subtypeVal (p := (· ∈ A))))
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨f y, rfl⟩)
  obtain ⟨U, hU, e⟩ := isOpen_induced_iff.mp (isOpen_interior (s :=
    (Subtype.val : A → K) ⁻¹' (f ⁻¹' {i})))
  intro ha
  obtain ⟨y, hy, hya, hne⟩ := mem_closure_iff.mp
    (mem_iInter.mp (ha x.property).2 i) U hU (show x ∈ Subtype.val ⁻¹' U by rwa [e])
  have h : (⟨y, hya⟩ : A) ∈ (Subtype.val : A → K) ⁻¹' U := hy
  rw [e] at h
  replace h := interior_subset h
  exact hne h

private theorem lift_core [T2Space K] [CompactSpace T]
    {f : K → ℕ} {A : Set K} {r : C(T, K × OnePoint ℕ)} {g : C(T, K)}
    (ha : Supports r g A) (e : ∀ t, f (g t) = label f (r t))
    {s : K × OnePoint ℕ} (h : s ∈ closure {p | p.1 ∈ A ∧ label f p ≠ label f s}) :
    s ∈ r '' (g ⁻¹' core f A) := by
  let B := closure (A \ f ⁻¹' {label f s})
  have hB : IsClosed (r '' (g ⁻¹' B)) :=
    ((isClosed_closure.preimage g.continuous).isCompact.image r.continuous).isClosed
  have hs : s ∈ r '' (g ⁻¹' B) := by
    refine closure_minimal ?_ hB h
    rintro ⟨x, n⟩ ⟨hx, hn⟩
    obtain ⟨t, ht, et⟩ := ha.2.2 x hx n
    refine ⟨t, subset_closure ⟨ht, ?_⟩, et⟩
    change f (g t) ≠ _
    rwa [e t, et]
  obtain ⟨t, ht, et⟩ := hs
  refine ⟨t, mem_core (closure_minimal sdiff_subset ha.1 ht) ?_, et⟩
  rwa [e t, et]

private theorem supports_core [T2Space K] [CompactSpace T]
    {f : K → ℕ} {A : Set K} {r : C(T, K × OnePoint ℕ)} {g : C(T, K)}
    (ha : Supports r g A) (e : ∀ t, f (g t) = label f (r t)) :
    Supports r g (core f A) := by
  have hinf (x : K) (hx : x ∈ A) : (x, ∞) ∈ r '' (g ⁻¹' core f A) := by
    apply lift_core ha e
    refine (continuous_const.prodMk continuous_id : Continuous
      (fun n : OnePoint ℕ ↦ (x, n))).closure_preimage_subset _ ?_
    refine closure_mono ?_ (OnePoint.denseRange_coe (∞ : OnePoint ℕ))
    rintro _ ⟨n, rfl⟩
    exact ⟨hx, Nat.succ_ne_zero _⟩
  refine ⟨ha.1.inter (isClosed_iInter fun _ ↦ isClosed_closure), ?_, ?_⟩
  · obtain ⟨x, hx⟩ := ha.2.1
    obtain ⟨t, ht, _⟩ := hinf x hx
    exact ⟨g t, ht⟩
  intro x hx n
  induction n using OnePoint.rec with
  | infty => exact hinf x hx.1
  | coe n =>
    apply lift_core ha e
    refine (continuous_id.prodMk continuous_const : Continuous
      (fun y : K ↦ (y, (n : OnePoint ℕ)))).closure_preimage_subset _ ?_
    refine closure_mono ?_ (mem_iInter.mp hx.2 (f x))
    rintro y ⟨hy, hne⟩
    exact ⟨hy, fun h ↦ hne (Nat.pair_eq_pair.mp (Nat.succ.inj h)).2⟩

/-- Given a nonempty compact Hausdorff probe of the cofinite naturals, there
is another one which cannot lift through it even locally on a compact cover. -/
theorem exists_obstruction [CompactSpace K] [T2Space K] [Nonempty K]
    (p : C(K, CofiniteTopology ℕ)) :
    ∃ q : C(K × OnePoint ℕ, CofiniteTopology ℕ),
      ∀ (T : Type*) [TopologicalSpace T] [CompactSpace T]
        (r : C(T, K × OnePoint ℕ)) (g : C(T, K)), Function.Surjective r →
        ¬ ∀ t, p (g t) = q (r t) := by
  let f : K → ℕ := fun x ↦ CofiniteTopology.of.symm (p x)
  have hf (i : ℕ) : IsClosed (f ⁻¹' {i}) := by
    have he : f ⁻¹' {i} = p ⁻¹' {CofiniteTopology.of i} := by
      ext x
      exact CofiniteTopology.of.symm_apply_eq
    rw [he]
    exact isClosed_singleton.preimage p.continuous
  let q := fun x ↦ CofiniteTopology.of (label f x)
  have hq : Continuous q := by
    refine continuous_iff_isClosed.mpr fun s hs ↦ ?_
    rcases CofiniteTopology.isClosed_iff.mp hs with rfl | h
    · exact isClosed_univ
    have he : q ⁻¹' s = ⋃ i ∈ s, label f ⁻¹' {CofiniteTopology.of.symm i} := by
      ext x
      simp [q, Equiv.eq_symm_apply]
    rw [he]
    exact h.isClosed_biUnion fun i _ ↦ closed_label hf _
  refine ⟨⟨q, hq⟩, ?_⟩
  intro T _ _ r g hr h
  obtain ⟨A, ha, hmin⟩ := minimal_support r g hr
  have e (t : T) : f (g t) = label f (r t) := CofiniteTopology.of.symm_apply_eq.mpr (h t)
  exact not_subset_core hf A ha.1 ha.2.1 (hmin (supports_core ha e) inter_subset_left)

end TopologyByExample.CondensedTopology.Cofinite
