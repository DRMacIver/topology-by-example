/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable witnesses for sections with a late prefix

Use a countable rectangular representation of the relation. In each last
factor choose a witness outside the exceptional initial segment. If the
prefix is distinct and misses all the chosen constants, this single choice
per rectangle suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X n A D H t u p x : ZFSet.{u}}

/-- Agreement at the first `n` entries. -/
def Same (n t u : ZFSet.{u}) : Prop := ∀ i ∈ n, apply t i = apply u i

/-- A witness for the section containing `t` can be taken from `D` or the diagonal. -/
def Found (n A D t : ZFSet.{u}) : Prop :=
  ∃ u ∈ A, Same n t u ∧ (apply u n ∈ D ∨ ∃ i ∈ n, apply u n = apply t i)

/-- Witnesses suffice for all sections. -/
def Hits (n A D : ZFSet.{u}) : Prop := ∀ t ∈ A, Found n A D t

/-- The section property on all powers of the vertex set. -/
def Sections (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel V X (more n),
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ Hits n A D

/-- Agreement of prefixes is first-order. -/
theorem def_same : Definable3 V Same := by unfold Same; zfdef

/-- The property of a set of possible witnesses is first-order. -/
theorem def_hits : Definable3 V Hits := by
  unfold Hits Found
  zfdef [def_same]

/-- A witness can still be used after enlarging the supply of constants. -/
theorem Found.mono (h : Found n A D t) (hs : D ⊆ H) : Found n A H t := by
  obtain ⟨u, hu, he, h⟩ := h
  exact ⟨u, hu, he, h.imp_left fun h ↦ hs h⟩

/-- A prefix and a new last entry give a distinct tuple. -/
theorem distinct_more (h : Distinct n t) (hne : ∀ i ∈ n, apply t n ≠ apply t i) :
    Distinct (more n) t := by
  intro i hi j hj he
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi <;>
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · rfl
  · exact (hne j hj he).elim
  · exact (hne i hi he.symm).elim
  exact h i hi j hj he

/-- Extending avoidance to the final entry. -/
theorem avoids_more (h : Avoids n t D) (hne : apply t n ∉ D) : Avoids (more n) t D := by
  intro i hi
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact hne
  exact h i hi

/-- Distinctness of the prefix passes to a tuple agreeing there. -/
theorem Same.distinct (h : Same n t u) (ht : Distinct n t) : Distinct n u :=
  fun _ hi _ hj he ↦ ht _ hi _ hj ((h _ hi).trans (he.trans (h _ hj).symm))

/-- Avoidance by a prefix passes to a tuple agreeing there. -/
theorem Same.avoids (h : Same n t u) (ht : Avoids n t D) : Avoids n u D :=
  fun _ hi ↦ (h _ hi) ▸ ht _ hi

/-- There is a countable supply of constants handling every section whose
prefix is distinct and omits those constants. -/
theorem late_sections (c : Construction V) (hn : n ∈ ZFSet.omega)
    (ha : A ∈ borel V c.X (more n)) :
    ∃ H ∈ V, H ⊆ c.X ∧ IsCountableIn V H ∧
      ∀ t ∈ A, Distinct n t → Avoids n t H → Found n A H t := by
  have hm := ZFSet.omega_succ hn
  have hi := ZFSet.mem_insert n n
  obtain ⟨E, he, hc, hE, β, hβ, hr⟩ := represent c hm ha
  have hk := c.mem_old hβ
  have hv := trans (omega_mem (M := V)) hn
  have hd : Definable2 V fun p x ↦ x ∉ c.old β ∧ InTreeBody x (apply p n) := by
    zfdef [definable_body]
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable he c.mem_X hd fun p hp ↦
    c.fresh (apply_mem_codomain (hE _ hp) hi) hk (c.count_old hβ) (c.old_sub hβ)
  let H := c.old β ∪ ran f
  have hs : H ⊆ c.X := by
    intro x hx
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact c.old_sub hβ hx
    obtain ⟨p, hp⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  refine ⟨H, union_mem hk (ran_mem hf), hs, isCountableIn_union hk (ran_mem hf)
    (c.count_old hβ) (isCountableIn_ran he hc hf hff), fun t ht hdt hav ↦ ?_⟩
  by_cases h' : apply t n ∈ H ∨ ∃ i ∈ n, apply t n = apply t i
  · exact ⟨t, ht, fun _ _ ↦ rfl, h'⟩
  have ht' := borel_sub c.mem_X (trans omega_mem hm) ha ht
  have htβ : Late c (more n) β t :=
    ⟨ht', distinct_more hdt (fun _ hh e ↦ h' (.inr ⟨_, hh, e⟩)),
      (avoids_more hav (fun h ↦ h' (.inl h))).mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  obtain ⟨p, hp, ho⟩ := (hr _ htβ).mp ht
  have hfx : apply f p ∈ H :=
    ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hp⟩))
  obtain ⟨u, hu, hu', hu''⟩ := replace_entry hm (htβ.func hm) hi (hs hfx)
  have heu : Same n t u :=
    fun _ hj ↦ (hu'' _ (old_index _ hj) (fun e ↦ ZFSet.mem_irrefl _ (e ▸ hj))).symm
  have huβ : Late c (more n) β u := by
    refine ⟨(mem_tuples c.mem_X hm).mpr hu, distinct_more (heu.distinct hdt) ?_,
      avoids_more ((heu.avoids hav).mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) ?_⟩
    · intro i hii h'
      exact heu.avoids hav _ hii ((hu'.symm.trans h') ▸ hfx)
    rw [hu']
    exact (h _ hp).1
  refine ⟨u, (hr u huβ).mpr ⟨p, hp, fun i hii ↦ ?_⟩, heu, .inl (hu'.symm ▸ hfx)⟩
  rcases ZFSet.mem_insert_iff.mp hii with rfl | hii
  · rw [hu']
    exact (h _ hp).2
  rw [← heu _ hii]
  exact ho _ (old_index _ hii)

end TopologyByExample.Forcing.CaptureTraces
