/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockBound

/-!
# Keeping missing coordinates under control

Refine the product topology on the codes and the compact parameters
by making the bounding functions continuous on the whole space.
Fixed-code slices retain their original topology, as do fixed-parameter
slices when only boundedly many positions can have positive weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology Set

namespace TopologyByExample.Banach.Hyperplane

variable {I K : Type*} {A : Assignment I} [TopologicalSpace K] {w : Bounds K}

/-- The refined product of codes and parameters. -/
structure Domain (A : Assignment I) (w : Bounds K) where
  /-- The enumeration with blocks. -/
  code : Codes A
  /-- The parameter within that slice. -/
  param : K

namespace Domain

/-- Include the values at all labels as extra coordinates. -/
def graph (x : Domain A w) : (Codes A × K) × (I → ℝ) :=
  ((x.code, x.param), w.read x.code x.param)

instance : TopologicalSpace (Domain A w) := TopologicalSpace.induced graph inferInstance

theorem isEmbedding_graph : IsEmbedding (graph (A := A) (w := w)) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro ⟨m, t⟩ ⟨m', t'⟩ he
  obtain ⟨hm, ht⟩ := Prod.mk.inj (show (m, t) = (m', t') from congrArg Prod.fst he)
  rw [hm, ht]

instance [T2Space K] : T2Space (Domain A w) := isEmbedding_graph.t2Space

instance [RegularSpace K] : RegularSpace (Domain A w) :=
  isEmbedding_graph.isInducing.regularSpace

theorem continuous_base : Continuous (fun x : Domain A w ↦ (x.code, x.param)) :=
  isEmbedding_graph.continuous.fst

theorem continuous_param : Continuous (param (A := A) (w := w)) :=
  continuous_base.snd

theorem continuous_read (i : I) :
    Continuous (fun x : Domain A w ↦ w.read x.code x.param i) :=
  (continuous_apply i).comp isEmbedding_graph.continuous.snd

theorem continuous_fixed_code (m : Codes A) :
    Continuous (mk (w := w) m) :=
  isEmbedding_graph.continuous_iff.mpr
    ((continuous_const.prodMk continuous_id).prodMk (continuous_pi (w.continuous_read_fixed m)))

end Domain

/-- Specifying the value of an individual entry is an open condition. -/
theorem isOpen_entry (j : ℕ) (a : Entry I) :
    IsOpen {m : Codes A | m.val j = a} :=
  (isOpen_discrete ({a} : Set (Entry I))).preimage
    (show Continuous (fun m : Codes A ↦ m.val j) from
      (continuous_apply j).comp continuous_subtypeVal)

/-- At a label already present in the code, continuity holds for
the ordinary product topology. -/
theorem Bounds.continuousAt_read {m : Codes A} {i : I} (hi : i ∈ range (labels m)) (t : K) :
    ContinuousAt (fun p : Codes A × K ↦ w.read p.1 p.2 i) (m, t) := by
  obtain ⟨j, rfl⟩ := hi
  refine ((w.continuous (m.val j).block j).comp continuous_snd).continuousAt.congr ?_
  have h : ∀ᶠ p : Codes A × K in 𝓝 (m, t), p.1.val j = m.val j :=
    ((isOpen_entry j (m.val j)).preimage continuous_fst).mem_nhds rfl
  filter_upwards [h] with p hp
  have he : labels m j = labels p.1 j := congrArg Entry.label hp.symm
  simp only [Function.comp_apply, he, w.read_label, hp]

/-- Prefix of length n. -/
def initial (n : ℕ) (m : Codes A) : Fin n → Entry I :=
  fun i ↦ m.val i.val

theorem isOpen_initial {n : ℕ} (s : Fin n → Entry I) :
    IsOpen {m : Codes A | initial n m = s} := by
  simp only [funext_iff, ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_entry i.val (s i)

theorem exists_initial_mem {m : Codes A} {U : Set (Codes A)} (h : U ∈ 𝓝 m) :
    ∃ n, ∀ c : Codes A, initial n c = initial n m → c ∈ U := by
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp h
  obtain ⟨P, hp, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, v, hs, hs'⟩ := isOpen_pi_iff.mp hp m.val hm
  refine ⟨s.sup id + 1, fun c hc ↦ hv (hs' fun i hi ↦ ?_)⟩
  have he : c.val i = m.val i :=
    congrFun hc ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩
  rw [he]
  exact (hs i hi).2

/-- No additional restrictions on the codes at parameters with
finitely many potentially nonzero positions. -/
theorem Domain.continuous_fixed_param (t : K) (n : ℕ)
    (h : ∀ F j, n ≤ j → w.weight F j t = 0) :
    Continuous (fun m : Codes A ↦ Domain.mk (w := w) m t) := by
  refine isEmbedding_graph.continuous_iff.mpr
    ((continuous_id.prodMk continuous_const).prodMk (continuous_pi fun i ↦ ?_))
  change Continuous fun m : Codes A ↦ w.read m t i
  apply continuous_iff_continuousAt.mpr
  intro m
  by_cases hi : i ∈ range (labels m)
  · exact (Bounds.continuousAt_read (w := w) hi t).comp (f := fun c : Codes A ↦ (c, t))
      (continuous_id.prodMk continuous_const).continuousAt
  refine (continuousAt_const (y := (0 : ℝ))).congr ?_
  filter_upwards [(isOpen_initial (initial n m)).mem_nhds
    (show m ∈ {c | initial n c = initial n m} from rfl)] with c hc
  by_cases he : i ∈ range (labels c)
  · obtain ⟨j, rfl⟩ := he
    rw [w.read_label]
    refine (h _ _ (le_of_not_gt fun hj ↦ hi ⟨j, ?_⟩)).symm
    exact congrArg Entry.label (congrFun (show initial n c = initial n m from hc) ⟨j, hj⟩).symm
  exact (w.read_of_missing c t he).symm

end TopologyByExample.Banach.Hyperplane
