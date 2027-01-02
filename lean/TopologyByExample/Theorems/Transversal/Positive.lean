/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Parametrising the positive witnesses for one matrix

A countable list of sets missing a large part of the matrix cannot
cover the parameter space. On the closed remainder every nonempty
relatively open set has union with small complement. The Baire property
then turns the resulting countably many tests into cofinite capture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.Alpha.Transversal

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P]
  {x : X} {s : ℕ → Set X} {D : Set X} {B : P → Set X}

private theorem remainder (h : HasFull x s) (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (her : ∀ i, s i ⊆ D)
    (hc : ∀ A ⊆ D, A.Countable → Converges x A → ∃ p, A ⊆ B p) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧ ∀ V : Set K, IsOpen V → V.Nonempty →
      ¬ Large s (⋃ p ∈ V, B p.val)ᶜ := by
  let F := {W : Set P | Large s (⋃ p ∈ W, B p)ᶜ}
  have hn : ¬ Tests.Small F univ := by
    rintro ⟨G, hg, hgc, hcov⟩
    obtain ⟨p, -⟩ := hc ∅ (empty_subset _) countable_empty fun _ _ ↦ finite_empty.sdiff
    obtain ⟨W, hw, -⟩ := hcov (mem_univ p)
    obtain ⟨v, hv⟩ := hgc.exists_eq_range ⟨W, hw⟩
    subst G
    obtain ⟨A, ha, hl, he⟩ := h.simultaneous hs hd (fun j ↦ (⋃ q ∈ v j, B q)ᶜ)
      fun j ↦ hg (mem_range_self j)
    obtain ⟨q, hq⟩ := hc A (ha.trans (iUnion_subset her))
      ((countable_iUnion fun i ↦ (hs i).1).mono ha) hl
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hcov (mem_univ q)
    obtain ⟨z, hz, hn⟩ := (he j).nonempty
    exact hn (mem_iUnion₂.mpr ⟨q, hj, hq hz⟩)
  obtain ⟨K, hk, hne, hu⟩ := Tests.remainder hn
  refine ⟨K, hk, hne, fun V ho hv hl ↦ hu V ho hv (Subtype.val '' V) ?_ Subset.rfl⟩
  change Large s (⋃ p ∈ Subtype.val '' V, B p)ᶜ
  simpa only [biUnion_image] using hl

/-- A cofinal positive parametrisation upgrades the existence of a full
transversal on every thinning to cofinite capture on **every** row. -/
theorem HasFull.of_positive (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, Converges x (B p))
    (hc : ∀ A ⊆ D, A.Countable → Converges x A → ∃ p, A ⊆ B p) :
    ∃ A, Converges x A ∧ Captures s A .one := by
  obtain ⟨K, hk, hne, hu⟩ := remainder h hs hd her hc
  have : Nonempty K := hne.to_subtype
  have : BaireSpace K := baire K hk
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  let E n := (⋃ p ∈ v n, B p.val)ᶜ
  obtain ⟨A, ha, ht, hb⟩ := trim E fun j ↦ hu _ (hv.isOpen (mem_range_self j)) (hnv j)
  refine ⟨A, fun U hU ↦ ?_, ht⟩
  obtain ⟨V, hV, hne, hsmall⟩ := Tests.uniform (B := fun p : K ↦ B p.val) (A := D \ U)
    (fun z hz ↦ (ho z hz.1).preimage continuous_subtypeVal)
    (fun p ↦ (hf p.val U hU).subset fun _ hz ↦ ⟨hz.2, hz.1.2⟩)
  obtain ⟨_, ⟨j, rfl⟩, -, hsub⟩ := hv.exists_nonempty_subset hne hV
  have hfin (i) : (s i ∩ (D \ U)).Finite :=
    ((hs i).2.2 U hU).subset fun _ hz ↦ ⟨hz.1, hz.2.2⟩
  refine (hb (D \ U) hfin j (hsmall.subset ?_)).subset fun _ hz ↦
    ⟨hz.1, iUnion_subset her (ha hz.1), hz.2⟩
  intro z hz
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp (not_not.mp hz.2)
  exact ⟨hz.1, p, hsub hp, hm⟩

end TopologyByExample.Alpha.Transversal
