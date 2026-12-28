/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePolicy

/-!
# Running all the blocks

For the construction of A. Dow, *Compact C-closed spaces need not be sequential*,
we realize the split and promise orders of every block in one finite-support
iteration. The input is a first-order definition of the exit test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel Slots

/-- The data fixed before constructing the iteration. -/
structure Plan (M : CTM.{u}) where
  /-- The name schedule. -/
  S : Schedule M
  /-- Graph of the slot function. -/
  L : ZFSet.{u}
  layout_mem : L ∈ M.carrier
  layout : ∀ b i α, ZFSet.pair (ZFSet.pair b i) α ∈ L ↔
    b ∈ aleph2In M.carrier ∧ i ∈ insert (aleph1In M.carrier) (aleph1In M.carrier) ∧
      α = slot (aleph1In M.carrier) b i
  /-- The table of codings of promise conditions. -/
  E : ZFSet.{u}
  table_mem : E ∈ M.carrier
  func : IsFunction E
  domain : dom E = aleph1In M.carrier
  promise : ∀ d ∈ aleph1In M.carrier, Promise.Codes M.carrier (aleph1In M.carrier) d (apply E d)
  /-- The enumeration of finite lists. -/
  e : ZFSet.{u}
  list_mem : e ∈ M.carrier
  split : Split.Codes (aleph1In M.carrier) e
  /-- Additional data, such as the decoding of natural numbers at each level. -/
  A : ZFSet.{u}
  extra_mem : A ∈ M.carrier

variable {M : CTM.{u}} {P : Test.{u}} {A b i d α : ZFSet.{u}}
  {B : Book M} {K : Set ZFSet.{u}}

/-- All the data are available in the ground model. -/
theorem exists_plan (h : GCHIn M.carrier) (ha : A ∈ M.carrier) :
    ∃ D : Plan M, D.A = A := by
  obtain ⟨S⟩ := exists_schedule h
  obtain ⟨L, hl, hx⟩ := exists_layout M.carrier
  obtain ⟨E, he, hf, hd, hp⟩ := Promise.all_codes M.carrier
  obtain ⟨e, hm, hs⟩ := Split.exists_codes M.carrier
  exact ⟨⟨S, L, hl, hx, E, he, hf, hd, hp, e, hm, hs, A, ha⟩, rfl⟩

namespace Plan

variable (D : Plan M)

/-- The single ground parameter of the order formula. -/
def param := pack (aleph1In M.carrier) D.S.f D.L D.E D.e D.A

/-- The parameter belongs to the ground model. -/
theorem param_mem : D.param ∈ M.carrier :=
  pair_mem aleph1In_mem (pair_mem D.S.mem (pair_mem D.layout_mem
    (pair_mem D.table_mem (pair_mem D.list_mem D.extra_mem))))

/-- Interpretation of the order in every initial segment. -/
def Runs (P : Test.{u}) (B : Book M) : Prop :=
  ∀ α (hα : α ∈ aleph2In M.carrier), ∀ K (hK : IsGeneric (B.poset (B.index_lt hα)) K),
    ∀ p ∈ aleph1In M.carrier, ∀ q ∈ aleph1In M.carrier,
      ZFSet.pair p q ∈ B.rel hα K ↔ Policy P (M.extend _ hK).carrier (aleph1In M.carrier)
        D.S.f D.L D.E D.e D.param (genericSet (B.poset (B.index_lt hα)) K) α p q

/-- There is one book realizing the plan with these tests. -/
theorem exists_run (h : GCHIn M.carrier) (hP : Uniform P) :
    ∃ B : Book M, D.Runs P B := by
  obtain ⟨B, hb⟩ := exists_book h D.param_mem (pure_policy hP)
  refine ⟨B, fun α hα K hK p hp q hq ↦ ?_⟩
  exact (hb α hα K hK _ (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)).trans policy_iff

variable {D}

/-- All slots other than the ends of blocks run the split order. -/
theorem Runs.ordinary (h : D.Runs P B) (hα : α ∈ aleph2In M.carrier)
    (hn : ∀ a, ¬Ending D.L (aleph1In M.carrier) α a) : Split.Uses B hα D.e := by
  intro K hK p hp q hq
  rw [h α hα K hK _ hp _ hq, ← Split.longer_iff D.split hp hq]
  constructor
  · rintro (⟨-, hx⟩ | ⟨a, -, ha, -⟩)
    · exact hx
    · exact (hn a ha).elim
  · exact fun hx ↦ Or.inl ⟨fun ⟨a, _, ha⟩ ↦ hn a ha, hx⟩

/-- In particular every tree slot runs the split order. -/
theorem Runs.tree (h : D.Runs P B) (hb : b ∈ aleph2In M.carrier)
    (hi : i ∈ aleph1In M.carrier) :
    Split.Uses B (slot_mem hb (ZFSet.mem_insert_of_mem _ hi)) D.e := by
  apply h.ordinary
  intro a ha
  obtain ⟨ha', ho, he⟩ := (D.layout _ _ _).mp ha
  have hh := (Slots.unique hb ha' (ZFSet.mem_insert_of_mem _ hi) ho he).2
  exact ZFSet.mem_irrefl _ (hh ▸ hi)

/-- At the end of a block the exact comparison is the promise order for its
actual limit and the test relation computed in the current model. -/
theorem Runs.order (h : D.Runs P B) (hP : Uniform P) (hb : b ∈ aleph2In M.carrier)
    (hα : α ∈ aleph2In M.carrier) (ha : α = slot (aleph1In M.carrier) b (aleph1In M.carrier))
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) (hd : d ∈ aleph1In M.carrier)
    (hl : Limit (aleph1In M.carrier) D.S.f (genericSet (B.poset (B.index_lt hα)) K) b d) :
    Promise.Order (apply D.E d) (B.rel hα K)
      (tests P (M.extend _ hK).carrier (aleph1In M.carrier) D.param
        (genericSet (B.poset (B.index_lt hα)) K) b) := by
  have hw : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hm := hw (trans aleph2In_mem hb)
  have he : Ending D.L (aleph1In M.carrier) α b :=
    (D.layout _ _ _).mpr ⟨hb, ZFSet.mem_insert _ _, ha⟩
  apply Promise.order_of_compare (D.promise _ hd)
  intro p hp q hq
  rw [h α hα K hK _ hp _ hq]
  constructor
  · rintro (⟨hn, -⟩ | ⟨a, -, h1, x, -, h2, t, -, h3, R, -, rfl, hx⟩)
    · exact (hn ⟨b, hm, he⟩).elim
    obtain ⟨ha', hi, ha''⟩ := (D.layout _ _ _).mp h1
    obtain rfl := (Slots.unique ha' hb hi (ZFSet.mem_insert _ _) (ha''.symm.trans ha)).1
    obtain rfl := h2.unique hl
    rw [apply_eq_of_mem D.func h3]
    exact hx
  · intro hx
    have hg := genericSet_mem_genericExtension _ hK.toIsFilter
    exact Or.inr ⟨b, hm, he, d, hd, hl, _, hw (D.promise _ hd).mem,
      pair_apply_mem D.func (D.domain.symm ▸ hd), _,
      tests_mem hP (hw aleph1In_mem) (hw D.param_mem) hg hm, rfl, hx⟩

/-- The end of a block is a promise stage in every prefix extension. -/
theorem Runs.last (h : D.Runs P B) (hP : Uniform P) (hb : b ∈ aleph2In M.carrier)
    (hα : α ∈ aleph2In M.carrier) (ha : α = slot (aleph1In M.carrier) b (aleph1In M.carrier)) :
    Promise.Uses B hα := by
  intro K hK
  obtain ⟨d, hd, hl⟩ := exists_limit (σ := D.S.f) (b := b)
    (G := genericSet (B.poset (B.index_lt hα)) K)
    (omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero)
  exact ⟨d, hd, _, D.promise _ hd, _, h.order hP hb hα ha hK hd hl⟩

/-- Every coordinate uses the specified order in the finite-support iteration. -/
theorem Runs.good (h : D.Runs P B) (hP : Uniform P) (hα : α ∈ aleph2In M.carrier) :
    B.Good α := by
  by_cases he : ∃ a, Ending D.L (aleph1In M.carrier) α a
  · obtain ⟨a, ha⟩ := he
    obtain ⟨hb, -, hs⟩ := (D.layout _ _ _).mp ha
    exact Promise.good hα (h.last hP hb hα hs)
  · exact Split.good D.split D.list_mem (h.ordinary hα (not_exists.mp he))

end Plan

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
