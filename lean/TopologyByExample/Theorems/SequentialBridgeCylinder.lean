/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Compactness.Compact

/-!
# Extending sequentially continuous binary functions

In a binary cube indexed by subsets of an uncountable set, each ultrafilter
takes opposite values on complementary pairs of coordinates. A sequentially
continuous binary function defined at least on all points violating this
condition extends to the full cube. The key is that shifts into the domain
converge pointwise to the identity, and one further shift avoids every
coordinate used by the resulting countable family of continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.SequentialBridge

/-- Index set of the principal points. -/
abbrev I := UniformUltrafilterOmegaOne

/-- The binary cube with a coordinate for each set of indices. -/
abbrev Cube := Set I → Bool

/-- A point with equal values on some pair of complementary coordinates. -/
def Bad (x : Cube) : Prop := ∃ A, x A = x Aᶜ

/-- Continuous binary maps on the compact cube use finitely many coordinates. -/
theorem finite_support {g : Cube → Bool} (hg : Continuous g) :
    ∃ s : Set (Set I), s.Finite ∧ ∀ x y : Cube, (∀ A ∈ s, x A = y A) → g x = g y := by
  let D := {z : Cube × Cube | g z.1 ≠ g z.2}
  have hc : IsClosed D := (isClosed_discrete {t : Bool × Bool | t.1 ≠ t.2}).preimage
    ((hg.comp continuous_fst).prodMk (hg.comp continuous_snd))
  let U (A : Set I) := {z : Cube × Cube | z.1 A ≠ z.2 A}
  have ho (A) : IsOpen (U A) := isOpen_ne_fun ((continuous_apply A).comp continuous_fst)
    ((continuous_apply A).comp continuous_snd)
  have hcov : D ⊆ ⋃ A, U A := by
    intro z hz
    by_contra hn
    exact hz (congrArg g (funext fun A ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨A, h⟩)))
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover U ho hcov
  refine ⟨s, s.finite_toSet, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨A, hA, ne⟩ := mem_iUnion₂.mp (hs (show (x, y) ∈ D from hn))
  exact ne (he A hA)

/-- Force the two coordinates determined by one singleton to agree. -/
def shift (i : I) (x : Cube) (A : Set I) : Bool := by
  classical
  exact if A = {i} ∨ A = {i}ᶜ then true else x A

/-- Every shifted point violates the complementary pair condition. -/
theorem shift_bad (i : I) (x : Cube) : Bad (shift i x) :=
  ⟨{i}, by simp [shift]⟩

/-- Shifting is continuous in the product topology. -/
theorem continuous_shift (i : I) : Continuous (shift i) := by
  refine continuous_pi fun A ↦ ?_
  by_cases h : A = {i} ∨ A = {i}ᶜ
  · simpa only [shift, ite_eq_left h] using (continuous_const : Continuous fun _ : Cube ↦ true)
  simpa only [shift, ite_eq_right h] using (continuous_apply A : Continuous fun x : Cube ↦ x A)

/-- Shifting along an injective sequence converges pointwise to the identity. -/
theorem tendsto_shift {i : ℕ → I} (hi : Function.Injective i) (x : Cube) :
    Tendsto (fun n ↦ shift (i n) x) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro A
  have hne (B : Set I) : ∀ᶠ n in atTop, B ≠ {i n} := by
    by_cases h : ∃ n, B = {i n}
    · obtain ⟨m, rfl⟩ := h
      filter_upwards [eventually_ne_atTop m] with n hn
      exact fun e ↦ hn (hi (singleton_injective e.symm))
    exact Eventually.of_forall (not_exists.mp h)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hne A, hne Aᶜ] with n hn hn'
  have h : ¬(A = {i n} ∨ A = {i n}ᶜ) := not_or.mpr
    ⟨hn, fun e ↦ hn' (by rw [e, compl_compl])⟩
  simp only [shift, ite_eq_right h]

/-- A single shift avoids countably many specified coordinates. -/
private theorem exists_shift {T : Set (Set I)} (ht : T.Countable) :
    ∃ j, ∀ x : Cube, ∀ A ∈ T, shift j x A = x A := by
  let f (i : I) : Set I := {i}
  let g (i : I) : Set I := {i}ᶜ
  have hf : Function.Injective f := singleton_injective
  have hg : Function.Injective g := fun _ _ e ↦ hf (compl_injective e)
  have hsmall := (ht.preimage hf).union (ht.preimage hg)
  obtain ⟨j, hj⟩ := ultra.nonempty_of_mem
    (mem_ultra_of_countable_compl (s := (f ⁻¹' T ∪ g ⁻¹' T)ᶜ) (by rwa [compl_compl]))
  refine ⟨j, fun x A hA ↦ ?_⟩
  have h : ¬(A = {j} ∨ A = {j}ᶜ) := by
    rintro (rfl | rfl)
    · exact hj (Or.inl hA)
    · exact hj (Or.inr hA)
  simp only [shift, ite_eq_right h]

/-- Sequentially continuous binary functions on any subspace containing every point
with a defective pair of complementary coordinates extend to the whole product. -/
theorem exists_continuous_extension_of_bad
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set Cube} (hS : {x | Bad x} ⊆ S) {f : S → Bool}
    (hf : ∀ (u : ℕ → S) (x : S), (∀ n, Bad (u n).val) → Tendsto u atTop (𝓝 x) →
      Tendsto (f ∘ u) atTop (𝓝 (f x))) :
    ∃ g : Cube → Bool, Continuous g ∧ ∀ x : S, g x.val = f x := by
  let p (j : I) (x : Cube) : S := ⟨shift j x, hS (shift_bad _ _)⟩
  have hcont (j) : Continuous (f ∘ p j) := by
    apply hfull
    intro u x hu
    have hp : Continuous (p j) := (continuous_shift j).subtype_mk _
    exact hf (p j ∘ u) (p j x) (fun _ ↦ shift_bad _ _) (hp.seqContinuous hu)
  obtain ⟨k, -⟩ := ultra.nonempty_of_mem univ_mem
  let i (n : ℕ) : I := (k.1, n)
  have hi : Function.Injective i := fun _ _ e ↦ congrArg Prod.snd e
  choose T hT hdep using fun n ↦ finite_support (hcont (i n))
  obtain ⟨j, hj⟩ := exists_shift (countable_iUnion fun n ↦ (hT n).countable)
  refine ⟨f ∘ p j, hcont j, fun x ↦ ?_⟩
  have ht (y : S) : Tendsto (fun n ↦ f (p (i n) y.val)) atTop (𝓝 (f y)) :=
    hf (fun n ↦ p (i n) y.val) y (fun _ ↦ shift_bad _ _)
      (tendsto_subtype_rng.mpr (tendsto_shift hi y.val))
  exact tendsto_nhds_unique_of_eventuallyEq (ht (p j x.val)) (ht x)
    (Eventually.of_forall fun n ↦ hdep n _ _ fun A hA ↦ hj x.val A (mem_iUnion.mpr ⟨n, hA⟩))

/-- A sequentially continuous binary map on a subspace containing all the
defective points extends to a continuous binary map on the cube. -/
theorem exists_continuous_extension
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set Cube} (hS : {x | Bad x} ⊆ S) {f : S → Bool} (hf : SeqContinuous f) :
    ∃ g : Cube → Bool, Continuous g ∧ ∀ x : S, g x.val = f x :=
  exists_continuous_extension_of_bad hfull hS fun _ _ _ hu ↦ hf hu

open Classical in
/-- The point coding the fixed uniform ultrafilter. -/
def centre : Cube := fun A ↦ decide (A ∈ ultra)

open Classical in
/-- The point coding the principal ultrafilter at one index. -/
def mark (i : I) : Cube := fun A ↦ decide (i ∈ A)

/-- Evaluating the uniform ultrafilter. -/
@[simp] theorem centre_eq_true (A : Set I) : centre A = true ↔ A ∈ ultra := by simp [centre]

/-- Evaluating a principal ultrafilter. -/
@[simp] theorem mark_eq_true (i : I) (A : Set I) : mark i A = true ↔ i ∈ A := by simp [mark]

/-- The centre satisfies the complementary pair condition. -/
theorem not_bad_centre : ¬Bad centre := by
  rintro ⟨A, h⟩
  have hh : centre A = true ↔ centre Aᶜ = true := by rw [h]
  simp [Ultrafilter.compl_mem_iff_notMem] at hh

/-- The marked points satisfy the complementary pair condition. -/
theorem not_bad_mark (i : I) : ¬Bad (mark i) := by
  rintro ⟨A, h⟩
  have hh : mark i A = true ↔ mark i Aᶜ = true := by rw [h]
  simp at hh

/-- No principal point equals the centre. -/
theorem mark_ne_centre (i : I) : mark i ≠ centre := by
  intro h
  have hi := (mark_eq_true i {i}).mpr rfl
  rw [h, centre_eq_true] at hi
  exact notMem_ultra_of_countable (countable_singleton i) hi

/-- The marked points are distinct. -/
theorem mark_injective : Function.Injective mark := by
  intro i j h
  have hi := (mark_eq_true i {i}).mpr rfl
  rw [h, mark_eq_true] at hi
  exact hi.symm

/-- Along the uniform ultrafilter the principal points converge to the centre. -/
theorem tendsto_mark : Tendsto mark (ultra : Filter I) (𝓝 centre) := by
  apply tendsto_pi_nhds.mpr
  intro A
  apply tendsto_nhds_of_eventually_eq
  rcases ultra.mem_or_compl_mem A with h | h
  · filter_upwards [show A ∈ (ultra : Filter I) from h] with i hi
    rw [(mark_eq_true _ _).mpr hi, (centre_eq_true _).mpr h]
  · filter_upwards [show Aᶜ ∈ (ultra : Filter I) from h] with i hi
    have hi' : i ∉ A := hi
    simp [mark, centre, hi', ultra.compl_mem_iff_notMem.mp h]

end TopologyByExample.SequentialBridge
