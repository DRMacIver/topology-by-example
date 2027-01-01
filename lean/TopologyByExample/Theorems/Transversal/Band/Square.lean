/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Fast
public import TopologyByExample.Theorems.Transversal.Band.Failure
public import TopologyByExample.Theorems.Transversal.Slice.Space
public import TopologyByExample.Theorems.Transversal.Product.Three
public import TopologyByExample.Theorems.Transversal.Product.Cross
public import TopologyByExample.Theorems.Transversal.Product.Powers

/-!
# The partial dichotomy can fail on a square

Under 𝔟 = 𝔡 both factors can be countable and almost discrete. Taking
their union along the two axes yields a space whose partial dichotomy
is lost in every power with at least two factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

open Topology

/-- Two countable almost discrete spaces with both dichotomies, one with
a countable k-network, such that their product loses the partial dichotomy.
Even the unrestricted full dichotomy survives. -/
theorem exists_pair (h : boundingNumber = dominatingNumber) :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      Countable X ∧ T2Space X ∧ FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧
      CountableKNetwork X ∧ UnrestrictedFullTransversalDichotomy X ∧
      PartialTransversalDichotomy X ∧
      Countable Y ∧ T2Space Y ∧ FrechetUrysohnSpace Y ∧ AlmostDiscreteSpace Y ∧
      UnrestrictedFullTransversalDichotomy Y ∧ PartialTransversalDichotomy Y ∧
      UnrestrictedFullTransversalDichotomy (X × Y) ∧ ¬PartialTransversalDichotomy (X × Y) := by
  obtain ⟨f, hf⟩ := exists_fast h
  let := top f
  refine ⟨Slice.Space, D, _, top f, Slice.countable, Slice.t2, Slice.frechet,
    Slice.almost, Slice.countableKNetwork, Slice.unrestricted, Slice.partialDichotomy,
    inferInstance, hausdorff f, frechet f, almostDiscrete f, unrestricted hf, partialDichotomy hf,
    Slice.unrestricted.prod (unrestricted hf), fun hp ↦ ?_⟩
  refine failure hf Slice.injective Slice.converges_iff (q := id) (y := origin) injective_id ?_
    (hp.out (Slice.x, origin))
  intro A
  rw [image_id]
  exact converges_iff

/-- Any power with at least two factors contains the square. -/
theorem failure_power {X I : Type} [TopologicalSpace X] [Nontrivial I]
    (h : ¬PartialTransversalDichotomy (X × X)) : ¬PartialTransversalDichotomy (I → X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne I
  let e (z : X × X) (i : I) := if i = a then z.1 else z.2
  have he : Continuous e := continuous_pi fun i ↦ by
    by_cases h : i = a
    · simpa only [e, ite_eq_left h] using (continuous_fst : Continuous (Prod.fst : X × X → X))
    simpa only [e, ite_eq_right h] using (continuous_snd : Continuous (Prod.snd : X × X → X))
  have hl : LeftInverse (fun t : I → X ↦ (t a, t b)) e := fun z ↦ by simp [e, hab.symm]
  exact fun ht ↦ h (ht.of_embedding
    (hl.isEmbedding ((continuous_apply a).prodMk (continuous_apply b)) he))

/-- One witness loses the partial dichotomy on all its nontrivial
powers while retaining full selection with overlaps on the countable power. -/
theorem exists_square (h : boundingNumber = dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T2Space X ∧
      FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧ ¬Space .four X ∧
      UnrestrictedFullTransversalDichotomy X ∧ PartialTransversalDichotomy X ∧
      UnrestrictedFullTransversalDichotomy (X × X) ∧ ¬PartialTransversalDichotomy (X × X) ∧
      UnrestrictedFullTransversalDichotomy (ℕ → X) ∧
      ∀ I : Type, Nontrivial I → ¬PartialTransversalDichotomy (I → X) := by
  obtain ⟨X, Y, t, v, _, _, _, _, -, hx, hp, _, _, _, _, hy, hq, -, hn⟩ := exists_pair h
  obtain ⟨Z, w, hc, ht, hf, ha, hu, hb, he⟩ :=
    exists_square_of_failure hx hy hp hq hn
  exact ⟨Z, w, hc, ht, hf, ha, fun hs ↦ he (hb.prod_of_three (three_of_four_partial hs hb)),
    hu, hb, hu.prod hu, he, unrestrictedFull_pi_of_small (Y := fun _ : ℕ ↦ Z)
      (Cardinal.mk_nat.trans_lt aleph0_lt_distributivityNumber) fun _ ↦ hu,
    fun I _ ↦ failure_power he⟩

end TopologyByExample.Alpha.Transversal.Band
