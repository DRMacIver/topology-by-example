/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import all TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.SparseTwin009

/-!
# First countable factors and a single power under CH

We build on the Boolean cube construction of `Solutions.Escape` for the CH example of
J. E. Vaughan, *Products of perfectly normal, sequentially compact spaces*, J. London
Math. Soc. (2) 14 (1976), 517–520. We reuse its ultrafilter argument and show that
the clopen coordinate sets furnish countable neighbourhoods. The resulting factors
are first countable. For the power question take their Σ-product. A sequence there
uses only countably many coordinates, while the full product is a continuous image
of a power by diagonal evaluation.

This file was written by Codex (OpenAI GPT-6) under Evgenii Pavlov's direction.
-/

noncomputable section

open Set Filter Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.EscapePowers

open Escape

private theorem locallyCountable (s : I → ℕ → I) (p : Free) :
    LocallyCountableSpace (Factor s p) := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨i, hi⟩ := y.property
  let U : Set (Factor s p) := {x | x.val i = true}
  have heval : Continuous (fun x : Factor s p ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have ho : IsOpen U := (isOpen_discrete ({true} : Set Bool)).preimage heval
  have hy : y ∈ U := by
    change y.val i = true
    rw [← hi]
    simp [point, (stage p s i).diag]
  refine ⟨U, ho.mem_nhds hy, ((OmegaOne.countable_Iic i).image (embed s p)).mono ?_⟩
  intro x hx
  obtain ⟨j, hj⟩ := x.property
  change x.val i = true at hx
  rw [← hj] at hx
  have hji : j ∈ cells p s i := by simpa [point] using hx
  exact ⟨j, (stage p s i).bound hji, Subtype.ext hj⟩

/-- The diagonal sequence from `Escape.negative` witnesses the failure for these factors. -/
private theorem badProduct (s : I → ℕ → I) :
    ¬ CountablyCompactSpace (∀ p, Factor s p) := by
  intro _
  let x : ℕ → ∀ p, Factor s p := fun n p ↦ embed s p (e n)
  obtain ⟨y, _, hy⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  let p : Free := ⟨q, hq⟩
  obtain ⟨i, hi⟩ := (y p).property
  have h := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht p)) i
  have h' : ∀ᶠ n in (q : Filter ℕ), point p s (e n) i = (y p).val i :=
    h.eventually (show ∀ᶠ b in 𝓝 ((y p).val i), b = (y p).val i by
      rw [nhds_discrete]
      exact eventually_pure.mpr rfl)
  obtain ⟨n, hn, hn'⟩ := (h'.and (stage p s i).avoid).exists
  rw [← hi] at hn
  simp [point, hn', (stage p s i).diag] at hn

/-- TBE-OP-0735. Under CH the factors can all be first countable and Hausdorff. -/
public theorem op0735 (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬ Opit1SetTheoretic.NyikosFirstCountableCountablyCompactProductive := by
  intro H
  obtain ⟨s, hs⟩ := schedule ch
  refine badProduct s (H Free (Factor s) fun p ↦ ?_)
  have := Escape.compact s hs p
  have := locallyCountable s p
  exact ⟨inferInstance, firstCountable_of_countablyCompact_of_gdeltaPoints
    gdeltaPoints_of_locallyCountable, inferInstance⟩

section Sigma

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)] (b : ∀ i, X i)

private abbrev Supported := {f : ∀ i, X i // {i | f i ≠ b i}.Countable}

private theorem seqSupported [∀ i, SeqCompactSpace (X i)] : SeqCompactSpace (Supported b) := by
  classical
  apply isSeqCompact_univ_iff.mp
  intro x _
  let J := ⋃ n : ℕ, {i | (x n).val i ≠ b i}
  have hJ : J.Countable := countable_iUnion fun n ↦ (x n).property
  have : Countable J := hJ.to_subtype
  let t : ℕ → ∀ i : J, X i.val := fun n i ↦ (x n).val i.val
  obtain ⟨u, _, φ, hφ, ht⟩ := SeqCompactSpace.isSeqCompact_univ
    (X := ∀ i : J, X i.val) (x := t) (fun _ ↦ mem_univ _)
  let f : ∀ i, X i := fun i ↦ if h : i ∈ J then u ⟨i, h⟩ else b i
  have hf : {i | f i ≠ b i}.Countable := hJ.mono fun i hi ↦ by
    by_contra hn
    exact hi (dite_eq_right hn)
  refine ⟨⟨f, hf⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr ?_)⟩
  intro i
  change Tendsto (fun n ↦ (x (φ n)).val i) atTop (𝓝 (f i))
  by_cases hi : i ∈ J
  · rw [show f i = u ⟨i, hi⟩ from dite_eq_left hi]
    exact tendsto_pi_nhds.mp ht ⟨i, hi⟩
  · rw [show f i = b i from dite_eq_right hi]
    apply tendsto_const_nhds.congr'
    exact Eventually.of_forall fun n ↦ Eq.symm <| by_contra fun hn ↦
      hi (mem_iUnion.mpr ⟨φ n, hn⟩)

private theorem transfer {κ : Type} {e : ι → κ} (he : Injective e)
    [CountablyCompactSpace (κ → Supported b)] : CountablyCompactSpace (∀ i, X i) := by
  classical
  let proj : (κ → Supported b) → ∀ i, X i := fun y i ↦ (y (e i)).val i
  have hc : Continuous proj := continuous_pi fun i ↦
    (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_apply (e i)))
  have hs : Surjective proj := by
    intro x
    let row : ι → Supported b := fun i ↦ ⟨fun j ↦ if j = i then x j else b j,
      (countable_singleton i).mono fun j hj ↦ by
        by_contra h
        exact hj (ite_eq_right h)⟩
    let z : Supported b := ⟨b, by simp⟩
    refine ⟨extend e row (fun _ ↦ z), funext fun i ↦ ?_⟩
    unfold proj
    rw [he.extend_apply]
    simp [row]
  refine ⟨?_⟩
  simpa only [image_univ, hs.range_eq] using
    CountablyCompactSpace.isCountablyCompact_univ.image hc

end Sigma

/-- TBE-OP-0731. A single sequentially compact Tychonoff space with a bad power under CH. -/
public theorem op0731 (ch : Cardinal.continuum.{0} = ℵ₁) :
    EncyclopediaAndHandbook.ZfcSingleSeqCompactSpacePowerTwoPowCNotCountCompact := by
  obtain ⟨s, hs⟩ := schedule ch
  have : ∀ p, SeqCompactSpace (Factor s p) := Escape.compact s hs
  let b : ∀ p, Factor s p := fun p ↦ embed s p (e 0)
  refine ⟨Supported b, inferInstance, Set (Set ℕ), inferInstance, seqSupported b,
    by rw [mk_set, mk_set_nat], ?_⟩
  intro _
  let code : Free → Set (Set ℕ) := fun p ↦ {A | A ∈ p.val}
  have hcode : Injective code := fun _ _ h ↦
    Subtype.ext (Ultrafilter.ext fun A ↦ Set.ext_iff.mp h A)
  exact badProduct s (transfer b hcode)

end TopologyByExample.OpenProblems.Solutions.EscapePowers
