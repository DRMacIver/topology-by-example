/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpGamma
public import TopologyByExample.Theorems.Develop

/-!
# Strict Fréchet selection for maps to developable spaces

A finite list of covers from a development gives an open test on the domain
for two maps to be close. The tests allow simultaneous approximations from
different subsets of the function space without a separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples Develop

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A common closure point of countably many sets is the limit of a sequence
choosing one point from each set in order. -/
@[expose] def StrictlyFrechetUrysohn (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (A : ℕ → Set X) (x : X), (∀ n, x ∈ closure (A n)) →
    ∃ a : ℕ → X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x)

/-- Constant sequences of sets recover the Fréchet–Urysohn property. -/
theorem StrictlyFrechetUrysohn.frechet (h : StrictlyFrechetUrysohn X) :
    FrechetUrysohnSpace X :=
  ⟨fun A x hx ↦ h (fun _ ↦ A) x fun _ ↦ hx⟩

/-- Strict Fréchet selection passes to subspaces and to induced topologies. -/
theorem StrictlyFrechetUrysohn.inducing (h : StrictlyFrechetUrysohn Y)
    {f : X → Y} (hf : IsInducing f) : StrictlyFrechetUrysohn X := by
  intro A x hx
  obtain ⟨b, hb, ht⟩ := h (fun n ↦ f '' A n) (f x)
    (fun n ↦ image_closure_subset_closure_image hf.continuous (mem_image_of_mem f (hx n)))
  choose a ha he using hb
  refine ⟨a, ha, hf.tendsto_nhds_iff.mpr ?_⟩
  rwa [show f ∘ a = b from funext he]

/-- One label per row, with eventual membership counted with multiplicity.
Labels may depend on the row, repeat a set, or give the whole space. -/
theorem SelectionPrinciples.OmegaGamma.diagonal {ι : ℕ → Type*}
    (h : OmegaGamma X) (U : ∀ n, ι n → Set X) (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n (s : Finset X), ∃ i, (s : Set X) ⊆ U n i) :
    ∃ u : ∀ n, ι n, ∀ x, ∀ᶠ n in atTop, x ∈ U n (u n) := by
  choose u hu using fun n ↦ h.eventually_mem (U n) (ho n) (hc n)
  obtain ⟨k, hk⟩ := isEventualSelectionSet_univ_of_omegaGamma h
    (fun n m ↦ U n (u n m)) (fun n m ↦ ho n _) fun x _ n ↦ hu n x
  exact ⟨fun n ↦ u n (k n), fun x ↦ hk x (mem_univ x)⟩

namespace PointwiseFunctionSpace

/-- On a γ-space every developable target gives a strictly Fréchet–Urysohn
pointwise function space. -/
theorem strict_of_gerlitsNagy [Developable Y] (h : GerlitsNagy X) :
    StrictlyFrechetUrysohn (PointwiseFunctionSpace X Y) := by
  intro A f hf
  obtain ⟨V, ho, hb⟩ := Developable.out (X := Y)
  let U (n : ℕ) (g : A n) : Set X := ⋂ k ∈ Iic n,
    ⋃ y, (f.toFun ⁻¹' V k y) ∩ (g.val.toFun ⁻¹' V k y)
  have hU (n : ℕ) (g : A n) : IsOpen (U n g) :=
    (finite_Iic n).isOpen_biInter fun k _ ↦ isOpen_iUnion fun y ↦
      ((ho k y).1.preimage f.toContinuousMap.continuous).inter
        ((ho k y).1.preimage g.val.toContinuousMap.continuous)
  have hc (n : ℕ) (s : Finset X) : ∃ g : A n, (s : Set X) ⊆ U n g := by
    obtain ⟨g, hg, hs⟩ := exists_mem_of_mem_closure (hf n) s.finite_toSet
      (fun x ↦ ⋂ k ∈ Iic n, V k (f.toFun x))
      (fun x ↦ (finite_Iic n).isOpen_biInter fun k _ ↦ (ho k _).1)
      (fun x ↦ mem_iInter₂.mpr fun k _ ↦ (ho k _).2)
    exact ⟨⟨g, hg⟩, fun x hx ↦ mem_iInter₂.mpr fun k hk ↦ mem_iUnion.mpr
      ⟨f.toFun x, (ho k _).2, mem_iInter₂.mp (hs x hx) k hk⟩⟩
  obtain ⟨g, hg⟩ := (omegaGamma_of_selectionS1 h).diagonal U hU hc
  refine ⟨fun n ↦ (g n).val, fun n ↦ (g n).property,
    isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨k, hk⟩ := hb (f.toFun x) W hw
  filter_upwards [hg x, eventually_ge_atTop k] with n hn hkn
  obtain ⟨y, hy, hy'⟩ := mem_iUnion.mp (mem_iInter₂.mp hn k hkn)
  exact hk y hy hy'

/-- The ordinary Fréchet conclusion for a developable range. -/
theorem frechet_of_gerlitsNagy_developable [Developable Y] (h : GerlitsNagy X) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) :=
  (strict_of_gerlitsNagy h).frechet

end PointwiseFunctionSpace

end TopologyByExample
