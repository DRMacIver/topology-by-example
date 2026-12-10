/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A first-countable subspace of a compact Hausdorff product

Support for TBE-OP-3105.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3105

open AlexandroffDuplicate SpmAndArxivSurveys

/-- The Cantor space indexing the columns. -/
abbrev B := ℕ → Bool

/-- The ambient horizontal compactum, the Alexandroff duplicate of the Cantor space. -/
abbrev Y := AlexandroffDuplicate B

/-- At infinite height only the inner copy is retained. -/
abbrev Space := {p : Y × OnePoint ℕ // p.2 = ∞ → p.1 ∈ range inner}

/-- All sets in a T₁ space are saturated. -/
theorem saturated {A : Type} [TopologicalSpace A] [T1Space A] (K : Set A) :
    IsSaturatedSet K := by
  apply Subset.antisymm
  · intro x hx
    exact mem_sInter.mpr fun _ h => h.2 hx
  · intro x hx
    by_contra hn
    have hsub : K ⊆ {x}ᶜ := fun y hy e => hn (mem_singleton_iff.mp e ▸ hy)
    exact (mem_sInter.mp hx _ ⟨isOpen_compl_singleton, hsub⟩) rfl

/-- A full horizontal slice at finite height. -/
def level (n : ℕ) (y : Y) : Space := ⟨(y, n), by simp⟩

/-- The indicated point in an outer column. -/
def dot (b : B) (n : ℕ) := level n (outer b)

/-- A point on the top compact set. -/
def topPoint (b : B) : Space := ⟨(inner b, ∞), fun _ => mem_range_self b⟩

/-- The roof is continuously parametrized by the Cantor space. -/
theorem cont_top : Continuous topPoint :=
  (AlexandroffDuplicate.continuous_inner.prodMk continuous_const).subtype_mk _

/-- The top set as a point of the upper hyperspace. -/
def roof : SmythCarrier Space :=
  ⟨range topPoint, range_nonempty _, isCompact_range cont_top, saturated _⟩

private theorem heights : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
    using (OnePoint.tendsto_coe_infty (X := ℕ))

/-- A compact subset contains only boundedly many heights in each fixed outer column. -/
theorem eventually_misses (K : SmythCarrier Space) (b : B) :
    ∀ᶠ n in atTop, dot b n ∉ K.val := by
  let z : Y × OnePoint ℕ := (outer b, ∞)
  have hc := (K.property.2.1.image continuous_subtypeVal).isClosed
  have hout : z ∉ Subtype.val '' K.val := by
    rintro ⟨p, _, he⟩
    obtain ⟨c, hc⟩ := p.property (congrArg Prod.snd he)
    exact inner_ne_outer c b (hc.trans (congrArg Prod.fst he))
  have ht : Tendsto (fun n : ℕ => (outer b, (n : OnePoint ℕ))) atTop (𝓝 z) :=
    tendsto_const_nhds.prodMk_nhds heights
  filter_upwards [ht (hc.isOpen_compl.mem_nhds hout)] with n hn hm
  exact hn (mem_image_of_mem Subtype.val hm)

/-- There are more than countably many columns. -/
theorem not_countable_columns : ¬ (univ : Set B).Countable := by
  have he : Cardinal.mk B = Cardinal.continuum.{0} := by simp [B]
  intro h
  let := countable_univ_iff.mp h
  have hle : Cardinal.mk B ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  exact Cardinal.aleph0_lt_continuum.not_ge (he ▸ hle)

private theorem finite_compl {V : Set Y} (hv : IsOpen V) (hi : range inner ⊆ V) :
    Vᶜ.Finite := by
  have hopen (z : ↥(Vᶜ : Set Y)) : IsOpen ({z.val} : Set Y) := by
    obtain ⟨y, hy⟩ : ∃ y, z.val = outer y := by
      have hz := z.property
      generalize he : z.val = q at hz ⊢
      induction q using AlexandroffDuplicate.induction with
      | inner b => exact (hz (hi (mem_range_self b))).elim
      | outer b => exact ⟨b, rfl⟩
    rw [hy]
    exact isOpen_singleton_outer y
  have hcov : Vᶜ ⊆ ⋃ z : ↥(Vᶜ : Set Y), ({z.val} : Set Y) := fun z hz =>
    mem_iUnion.mpr ⟨⟨z, hz⟩, rfl⟩
  obtain ⟨F, hf⟩ := hv.isClosed_compl.isCompact.elim_finite_subcover _ hopen hcov
  exact (F.finite_toSet.image Subtype.val).subset fun z hz => by simpa using hf hz

/-- Every open neighborhood of the roof contains a compact slice missing at most n outer
columns at height n. -/
theorem slice_in_open (U : Set Space) (hu : IsOpen U) (hr : roof.val ⊆ U) :
    ∃ (L : SmythCarrier Space) (n : ℕ) (F : Finset B), L.val ⊆ U ∧
      F.card ≤ n ∧ ∀ b ∉ F, dot b n ∈ L.val := by
  classical
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp hu
  have htop : range (inner : B → Y) ×ˢ ({∞} : Set (OnePoint ℕ)) ⊆ O := by
    rintro ⟨_, _⟩ ⟨⟨b, rfl⟩, rfl⟩
    have := hr (mem_range_self (f := topPoint) b)
    rwa [← he] at this
  obtain ⟨V, W, hv, hw, hi, hinf, hrect⟩ :=
    generalized_tube_lemma (isCompact_range AlexandroffDuplicate.continuous_inner)
      isCompact_singleton ho htop
  have hfin := finite_compl hv hi
  have hclosed : IsClosed V := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    induction y using AlexandroffDuplicate.induction with
    | inner b => exact (hy (hi (mem_range_self b))).elim
    | outer b =>
      exact mem_of_superset ((isOpen_singleton_outer b).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  let F := (hfin.preimage (show Injective (outer : B → Y) from fun _ _ e => outer_inj.mp e).injOn
    ).toFinset
  obtain ⟨n, hn, hw'⟩ := ((eventually_ge_atTop F.card).and
    (heights (hw.mem_nhds (hinf rfl)))).exists
  have cont : Continuous (level n) := (continuous_id.prodMk continuous_const).subtype_mk _
  let K := level n '' V
  have hk : K.Nonempty := ⟨_, mem_image_of_mem _ (hi (mem_range_self (default : B)))⟩
  refine ⟨⟨K, hk, hclosed.isCompact.image cont, saturated _⟩, n, F, ?_, hn, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    rw [← he]
    exact hrect ⟨hy, hw'⟩
  · intro b hb
    apply mem_image_of_mem
    by_contra h
    exact hb (by simpa [F] using h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3105
