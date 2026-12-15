/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularFamily
public import TopologyByExample.Cardinals.LargePowerSingularMerge
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Capturing large families using prefixes of selected branches

At height ω₁, all countably generated nodes together may be too numerous.
Use only nodes which are actual prefixes of selected branches. A large
family has a nonisolated member in the prefix topology, since an isolating
prefix for every member would code the family by the small levels.
Approximations to that member at countably many increasing levels give
a node of the required kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.SingularTests

open NodeTree (Node Near)

variable {μ : Cardinal.{0}}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev Code (f : Family μ) :=
  Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)

private theorem mk_code_le (f : Family μ) : #(Code f) ≤ aleph 1 := by
  rw [Code, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
    (ciSup_le' f.prefixes)).trans_eq (mul_eq_self (aleph0_le_aleph _)))

private theorem nonisolated (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ b : E, ∀ i : I, ∃ c ∈ E, (∀ j ≤ i, c.val j = b.val.val j) ∧
      ∃ k, c.val k ≠ b.val.val k := by
  by_contra! h
  choose t ht using h
  let g (b : E) : Code f := ⟨t b, _, mem_range_self b.val⟩
  have hi : Injective g := by
    intro a b he
    let bit (j : I) (z : Code f) := if h : j ≤ z.1 then z.2.val ⟨j, h⟩ else false
    have ht' : t a = t b := congrArg Sigma.fst he
    apply Subtype.ext
    apply Subtype.ext
    symm
    refine funext (ht a b.val b.property ?_)
    intro j hj
    have hj' : j ≤ t b := hj.trans_eq ht'
    simpa only [bit, g, hj, hj', ↓reduceDIte] using congrArg (bit j) he.symm
  exact hE.not_ge ((mk_le_of_injective hi).trans (mk_code_le _))

private theorem first_bound (s : ℕ → I) : ∃ i : I, ∀ j, j < i ↔ ∃ n, j ≤ s n := by
  let U := {i : I | ∀ n, s n < i}
  have hu : U.Nonempty := by
    have hc : Order.cof I = aleph 1 := by
      rw [Ordinal.cof_toType, Cardinal.isRegular_aleph_one.cof_ord]
    have hn : ¬ IsCofinal (range s) := by
      intro he
      have hw : (ℵ₀ : Cardinal.{0}) < aleph 1 := by simp
      exact hw.not_ge (hc.ge.trans ((Order.cof_le he).trans (mk_range_le.trans_eq mk_nat)))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun n ↦ hi _ (mem_range_self n)⟩
  let i := WellFounded.min wellFounded_lt U hu
  have hi : i ∈ U := WellFounded.min_mem wellFounded_lt U hu
  refine ⟨i, fun j ↦ ⟨fun hj ↦ ?_, fun ⟨n, hn⟩ ↦ hn.trans_lt (hi n)⟩⟩
  by_contra! h
  exact WellFounded.not_lt_min wellFounded_lt U (show j ∈ U from h) hj

private def decode (f : Family μ) (z : Code f) : Set I × Branch :=
  (Iio z.1, fun j ↦ if h : j < z.1 then z.2.val ⟨j, h.le⟩ else false)

/-- Keep the countably generated prefixes of actual branches that other
selected branches approach arbitrarily closely. -/
def Family.anchors (f : Family μ) : Set (Node I) :=
  {s | (∃ b : f.B, ∀ i ∈ s.dom, b.val i = s.bits i) ∧
    ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}

theorem mk_anchors_le (f : Family μ) : #f.anchors ≤ aleph 1 := by
  have hc (s : f.anchors) : (s.val.dom, s.val.bits) ∈ range (decode f) := by
    obtain ⟨i, hi⟩ := first_bound s.val.cut
    obtain ⟨b, hb⟩ := s.property.1
    have h (j : I) : j ∈ s.val.dom ↔ j < i := (s.val.mem_iff j).trans (hi j).symm
    let z : Code f := ⟨i, _, mem_range_self b⟩
    refine ⟨z, Prod.ext (Set.ext fun j ↦ (h j).symm) (funext fun j ↦ ?_)⟩
    by_cases hj : j < i
    · simpa [decode, z, hj] using hb j ((h j).mpr hj)
    · simp [decode, z, hj, s.val.pad j ((h j).not.mpr hj)]
  let code (s : f.anchors) : range (decode f) := ⟨_, hc s⟩
  have hi : Injective code := by
    intro s t he
    have h := congrArg Subtype.val he
    exact Subtype.ext (Node.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
  exact (mk_le_of_injective hi).trans (mk_range_le.trans (mk_code_le _))

theorem capture (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ s ∈ f.anchors, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val := by
  obtain ⟨b, hb⟩ := nonisolated f E hE
  choose c hc hag k hk using hb
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun _ i ↦ k i
  obtain ⟨i, hi⟩ := first_bound s
  let z : Code f := ⟨i, _, mem_range_self b.val⟩
  let t : Node I := ⟨(decode f z).1, (decode f z).2, ⟨s, hi⟩, by
    intro j hj
    exact dite_eq_right hj⟩
  have he (j : I) (hj : j < i) : t.bits j = b.val.val j := by
    simp [t, decode, z, hj]
  have ht (j : I) (hj : j ∈ t.dom) : ∃ a ∈ E, Near t j a.val := by
    obtain ⟨n, hn⟩ := (hi j).mp hj
    have hs : k (s n) < i := (hi _).mpr ⟨n + 1, le_rfl⟩
    refine ⟨c (s n), hc _, fun l hl ↦ (hag _ _ (hl.trans hn)).trans
      (he l (hl.trans_lt hj)).symm, k (s n), hs, ?_⟩
    rw [he _ hs]
    exact hk _
  refine ⟨t, ⟨⟨b.val, fun j hj ↦ (he j hj).symm⟩, fun j hj ↦ ?_⟩, ht⟩
  obtain ⟨a, _, ha⟩ := ht j hj
  exact ⟨a, ha⟩

/-- At most ℵ₁ special nodes suffice to capture every set of more than ℵ₁ branches. -/
theorem exists_anchors (f : Family μ) :
    ∃ S : Set (Node I), #S ≤ aleph 1 ∧
      (∀ s ∈ S, ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val) ∧
      ∀ E : Set f.B, aleph 1 < #E → ∃ s ∈ S, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val :=
  ⟨f.anchors, mk_anchors_le f, fun _ h ↦ h.2, capture f⟩

/-- Supply the selected anchors to the general branch construction. -/
def input (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Branches.Family (aleph 1) μ where
  I := I
  color := f.color
  B := f.B
  infinite := aleph0_le_aleph _
  le := h
  mk_I := (mk_ord_toType _).le
  mk_B := f.mk_B
  prefixes := f.prefixes
  rich := f.rich
  anchors := f.anchors
  mk_anchors := mk_anchors_le f
  approach := fun _ h ↦ h.2
  capture := capture f

/-- A family with small levels on ω₁ gives a system of layered tests. -/
def scheme (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Scheme (aleph 1) μ :=
  Layers.Branches.scheme (input h f)

assert_standard_axioms scheme

end TopologyByExample.Cardinals.SingularTests
