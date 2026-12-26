/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Pool

/-!
# Conditional comparisons in a coherent iteration

Each row of the function `f` specifies when a prefix forces a
comparison of entries at the next coordinate. The comparison of two
longer conditions uses the prefix of the stronger one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {i j p q r f g e e' n ξ η : ZFSet.{u}}

/-- Restricting twice to nested domains gives the smaller restriction. -/
theorem restrict_twice (h : j ⊆ i) : restrict (restrict p i) j = restrict p j := by
  ext z
  simp only [mem_restrict]
  constructor
  · exact fun ⟨⟨hz, _⟩, h'⟩ ↦ ⟨hz, h'⟩
  · rintro ⟨hz, a, ha, b, rfl⟩
    exact ⟨⟨hz, a, h ha, b, rfl⟩, a, ha, b, rfl⟩

/-- A comparison of entries at coordinate `j` is required under prefix `p`. -/
def Test (f j p e e' : ZFSet.{u}) : Prop :=
  ZFSet.pair p (ZFSet.pair e e') ∈ apply f j

/-- Every old coordinate is retained and the stronger prefix forces the comparison. -/
def Extends (f p q : ZFSet.{u}) : Prop :=
  dom q ⊆ dom p ∧ ∀ j ∈ dom q, Test f j (restrict p j) (apply p j) (apply q j)

/-- Extension is uniformly definable in the comparison book and the conditions. -/
theorem extends_def : Definable3 V Extends := by
  change Definable3 V (fun f p q ↦ dom q ⊆ dom p ∧ ∀ j ∈ dom q,
    ZFSet.pair (restrict p j) (ZFSet.pair (apply p j) (apply q j)) ∈ apply f j)
  zfdef [apply_def (V := V), apply_internal (V := V)]

/-- A comparison is unchanged by replacing the book by another agreeing on the coordinate. -/
theorem test_congr (h : apply f j = apply g j) : Test f j p e e' ↔ Test g j p e e' := by
  rw [Test, Test, h]

/-- Extension is unchanged by replacing the book by one agreeing on the support. -/
theorem extends_congr (h : ∀ j ∈ dom q, apply f j = apply g j) :
    Extends f p q ↔ Extends g p q :=
  and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ test_congr (h j hj)

/-- Ordinal restriction preserves extension. -/
theorem Extends.cut (hpq : Extends f p q) (hp : IsFunction p) (hq : IsFunction q)
    (hi : i.IsOrdinal) : Extends f (restrict p i) (restrict q i) := by
  rw [Extends, dom_restrict, dom_restrict]
  refine ⟨fun _ h ↦ ZFSet.mem_inter.mpr ((ZFSet.mem_inter.mp h).imp_left fun hx ↦ hpq.1 hx), ?_⟩
  intro j hj
  obtain ⟨hjq, hji⟩ := ZFSet.mem_inter.mp hj
  rw [apply_restrict hp (hpq.1 hjq) hji, apply_restrict hq hjq hji,
    restrict_twice (hi.isTransitive j hji)]
  exact hpq.2 j hjq

namespace Plan

variable {wide : Bool} {C : Plan V wide}

/-- The comparison relation at a cut. -/
def rel (C : Plan V wide) (f i : ZFSet.{u}) :=
  ZFSet.pairSep (Extends f) (C.pool i) (C.pool i)

/-- Membership in the comparison relation. -/
theorem mem_rel : ZFSet.pair p q ∈ C.rel f i ↔ C.Valid i p ∧ C.Valid i q ∧ Extends f p q := by
  rw [rel, Filling.pair_mem_pairSep, mem_pool, mem_pool]

/-- The relation belongs to the model. -/
theorem rel_mem (C : Plan V wide) (hf : f ∈ V) (hi : i ∈ V) : C.rel f i ∈ V :=
  pairSep_mem (by zfdef [extends_def (V := V)]) (C.pool_mem hi) (C.pool_mem hi)

/-- The set of conditions is internal, in the form needed for definable terms. -/
theorem pool_internal (C : Plan V wide) : ∀ i ∈ V, C.pool i ∈ V :=
  fun _ hi ↦ C.pool_mem hi

/-- The order relation as a function of the book and the cut is uniformly definable. -/
theorem rel_def (C : Plan V wide) : Definable3 V (fun R f i ↦ R = C.rel f i) := by
  have h : Definable3 V (fun R f i ↦ ∀ z ∈ V, z ∈ R ↔ ∃ p ∈ C.pool i, ∃ q ∈ C.pool i,
      z = ZFSet.pair p q ∧ Extends f p q) := by
    zfdef [C.pool_def, C.pool_internal, extends_def (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.rel (ρ 1) (ρ 2)
  rw [internal_ext (hρ 0) (C.rel_mem (hρ 1) (hρ 2))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by rw [rel, ZFSet.mem_pairSep])

/-- The order relation is internal, in the form needed for definable terms. -/
theorem rel_internal (C : Plan V wide) : ∀ f ∈ V, ∀ i ∈ V, C.rel f i ∈ V :=
  fun _ hf _ hi ↦ C.rel_mem hf hi

/-- Books agreeing through a cut determine the same comparisons there. -/
theorem rel_congr (C : Plan V wide) (h : ∀ j ∈ i, apply f j = apply g j) :
    C.rel f i = C.rel g i := by
  ext z
  rw [rel, rel, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun hq ↦ and_congr_right fun _ ↦ ?_
  exact extends_congr fun j hj ↦ h j ((mem_pool.mp hq).bound hj)

end Plan

end TopologyByExample.Forcing.CaptureIteration
