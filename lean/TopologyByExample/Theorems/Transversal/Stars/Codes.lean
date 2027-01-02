/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Basic
public import TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Fσ codes for convergence along stars and paths

Failure of either the chain condition or the common-parent condition
is witnessed by two coordinates. Thus the generators form a compact
family. For any fixed number of generators the covering condition is
closed, including when the enumeration repeats points or omits them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.Alpha.TransversalStars

private def read (v : Point → Bool) : Set Point := {x | v x = true}

/-- Checking a fixed relation on every pair of coded points is a closed condition. -/
theorem closed_pairs (R : Point → Point → Prop) :
    IsClosed {v : Point → Bool | ∀ x y, v x = true → v y = true → R x y} := by
  let K (x y : Point) := {v : Point → Bool | v x = true → v y = true → R x y}
  have hk (x y : Point) : IsClosed (K x y) := by
    by_cases hr : R x y
    · rw [show K x y = univ from eq_univ_of_forall fun _ _ _ ↦ hr]
      exact isClosed_univ
    have ho (a : Point) : IsOpen {v : Point → Bool | v a = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage
        (show Continuous (fun v : Point → Bool ↦ v a) from continuous_apply _)
    convert ((ho x).inter (ho y)).isClosed_compl using 1
    ext v
    exact ⟨fun h hv ↦ hr (h hv.1 hv.2), fun h hx hy ↦ (h ⟨hx, hy⟩).elim⟩
  convert isClosed_iInter (fun x ↦ isClosed_iInter fun y ↦ hk x y) using 1
  ext v
  rw [mem_iInter₂]
  rfl

/-- The generator codes form a compact family of sets of words. -/
theorem isCompact_generators :
    IsCompact {v : Point → Bool | Generator {x | v x = true}} :=
  ((closed_pairs fun x y ↦ x <:+ y ∨ y <:+ x).union
    (closed_pairs fun x y ↦ List.tail x = List.tail y)).isCompact

private abbrev Witness (m : ℕ) := (ℕ → Bool) × (Fin m → Point → Bool)

private def layer (P : Set Point → Prop) (f : ℕ → Point) (m : ℕ) : Set (Witness m) :=
  (⋂ i, {z | P (read (z.2 i))}) ∩
    ⋂ j, ({z | z.1 j = true}ᶜ ∪ ⋃ i, {z | z.2 i (f j) = true})

private theorem layer_closed {P : Set Point → Prop}
    (hp : IsCompact {v : Point → Bool | P {x | v x = true}}) (f : ℕ → Point) (m : ℕ) :
    IsClosed (layer P f m) := by
  refine (isClosed_iInter fun i ↦ ?_).inter (isClosed_iInter fun j ↦ ?_)
  · exact hp.isClosed.preimage
      (show Continuous (fun z : Witness m ↦ z.2 i) from (continuous_apply i).comp continuous_snd)
  have h : Continuous (fun z : Witness m ↦ z.1 j) := (continuous_apply j).comp continuous_fst
  refine ((isOpen_discrete {true}).preimage h).isClosed_compl.union
    (isClosed_iUnion_of_finite fun i ↦ ?_)
  exact isClosed_eq ((continuous_apply (f j)).comp
    ((continuous_apply i).comp continuous_snd)) continuous_const

/-- Codes for subsets covered by finitely many members of a compact family
are Fσ along every sequence. -/
theorem finiteCover_codes_eq_iUnion_closed {P : Set Point → Prop}
    (hp : IsCompact {v : Point → Bool | P {x | v x = true}}) (f : ℕ → Point) :
    ∃ K : ℕ → Set (ℕ → Bool), (∀ m, IsClosed (K m)) ∧
      {z | FinitelyCovered P (f '' decode z)} = ⋃ m, K m := by
  classical
  let K (m : ℕ) := Prod.fst '' layer P f m
  refine ⟨K, fun m ↦ ((layer_closed hp f m).isCompact.image continuous_fst).isClosed, ?_⟩
  ext z
  change FinitelyCovered P (f '' decode z) ↔ _
  constructor
  · rintro ⟨F, hf, hg, hs⟩
    have : Finite F := hf
    obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin F
    let c (i : Fin m) (x : Point) := decide (x ∈ (e.symm i).val)
    have hread (i) : read (c i) = (e.symm i).val := by
      ext x
      simp only [read, c, mem_ofPred_eq, decide_eq_true_eq]
    refine mem_iUnion.mpr ⟨m, (z, c),
      ⟨mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun j ↦ ?_⟩, rfl⟩
    · change P (read (c i))
      rw [hread]
      exact hg _ (e.symm i).property
    by_cases hj : z j = true
    · obtain ⟨G, hG, hm⟩ := hs (mem_image_of_mem f (show j ∈ decode z from hj))
      refine .inr (mem_iUnion.mpr ⟨e ⟨G, hG⟩, ?_⟩)
      change f j ∈ read (c (e ⟨G, hG⟩))
      rwa [hread, Equiv.symm_apply_apply]
    exact .inl hj
  intro hz
  obtain ⟨m, ⟨z, c⟩, ⟨hg, hs⟩, rfl⟩ := mem_iUnion.mp hz
  refine ⟨range (fun i ↦ read (c i)), finite_range _,
    forall_mem_range.mpr (mem_iInter.mp hg), ?_⟩
  rintro _ ⟨j, hj, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp ((mem_iInter.mp hs j).resolve_left fun h ↦ h hj)
  exact mem_sUnion.mpr ⟨read (c i), mem_range_self i, hi⟩

/-- The convergence codes are a countable union of closed sets, one
for each possible size of a cover by generators. -/
theorem codes_eq_iUnion_closed (f : ℕ → Point) :
    ∃ K : ℕ → Set (ℕ → Bool), (∀ m, IsClosed (K m)) ∧
      TallIdeal.codes (convergingFamily root f) = ⋃ m, K m := by
  obtain ⟨K, hk, he⟩ := finiteCover_codes_eq_iUnion_closed isCompact_generators f
  refine ⟨K, hk, ?_⟩
  rw [← he]
  ext z
  exact converges_iff _

/-- In the Cantor cube the same closed levels are compact. -/
theorem sigmaCompact_codes (f : ℕ → Point) :
    IsSigmaCompact (TallIdeal.codes (convergingFamily root f)) := by
  obtain ⟨K, hk, he⟩ := codes_eq_iUnion_closed f
  exact ⟨K, fun i ↦ (hk i).isCompact, he.symm⟩

/-- In particular the convergence codes are analytic on every countable support. -/
theorem analytic_codes (f : ℕ → Point) :
    MeasureTheory.AnalyticSet (TallIdeal.codes (convergingFamily root f)) := by
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨K, hk, he⟩ := codes_eq_iUnion_closed f
  rw [he]
  exact MeasureTheory.AnalyticSet.iUnion fun i ↦ (hk i).analyticSet

/-- For an isolated point, convergence means that the selected values
belong to a finite set. Each fixed finite bound gives a closed condition. -/
theorem sigmaCompact_codes_of_isolated {X : Type*} [TopologicalSpace X] [Countable X]
    {x : X} (ho : IsOpen ({x} : Set X)) (f : ℕ → X) :
    IsSigmaCompact (TallIdeal.codes (convergingFamily x f)) := by
  classical
  let K (F : Finset X) := ⋂ i, ⋂ (_ : f i ∉ F), {z : ℕ → Bool | z i = false}
  have hk (F) : IsClosed (K F) := isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const
  suffices TallIdeal.codes (convergingFamily x f) = ⋃ F, K F by
    rw [this]
    exact isSigmaCompact_iUnion_of_isCompact K fun F ↦ (hk F).isCompact
  ext z
  change Converges x (f '' decode z) ↔ _
  constructor
  · intro h
    have hf := (h _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x)
    refine mem_iUnion.mpr ⟨hf.toFinset, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact Bool.eq_false_iff.mpr fun he ↦ hi (hf.mem_toFinset.mpr ⟨i, he, rfl⟩)
  intro h U _
  obtain ⟨F, hF⟩ := mem_iUnion.mp h
  refine (F.finite_toSet.subset ?_).sdiff
  rintro _ ⟨i, hi, rfl⟩
  exact by_contra fun hn ↦ Bool.noConfusion ((show z i = true from hi).symm.trans
    (mem_iInter₂.mp hF i hn))

/-- Every point of the star and path space has σ-compact convergence codes. -/
theorem sigmaCompact_codes_at (x : Point) (f : ℕ → Point) :
    IsSigmaCompact (TallIdeal.codes (convergingFamily x f)) := by
  rcases eq_or_ne x root with rfl | hx
  · exact sigmaCompact_codes f
  exact sigmaCompact_codes_of_isolated (isolated x hx) f

end TopologyByExample.Alpha.TransversalStars
