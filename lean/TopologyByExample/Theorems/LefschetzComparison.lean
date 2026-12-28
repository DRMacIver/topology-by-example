/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LefschetzLocality
import TopologyByExample.Theorems.SparseTwin031

/-!
# Comparing fixed points in different spaces

Pass to the product and compare maps taking values in graphs. Cyclic invariance
of the trace takes us back to the original spaces. This permits a local calculation
in a sphere without computing the homology of a manifold with a ball removed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Filter Topology

namespace TopologyByExample.Lefschetz

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homotopic maps have the same Lefschetz number. -/
theorem number_homotopic {f g : C(X, X)} (h : f.Homotopic g) : number f = number g := by
  unfold number
  exact congrArg finsum (funext fun n ↦ by rw [singularHomologyMap_congr_homotopic ℚ h n])

/-- The identity has vanishing Lefschetz number when the Euler characteristic vanishes. -/
theorem number_id_zero (h : EulerCharacteristicZeroSpace X) :
    number (ContinuousMap.id X) = 0 := by
  obtain ⟨N, hN, hf, hs⟩ := h.out
  have ht (n : ℕ) : LinearMap.trace ℚ _ (singularHomologyMap ℚ (ContinuousMap.id X) n).hom =
      (Module.finrank ℚ (SingularHomology ℚ X n) : ℚ) := by
    rw [singularHomologyMap_id]
    exact LinearMap.trace_id ℚ (SingularHomology ℚ X n)
  unfold number
  simp_rw [ht]
  rw [finsum_eq_sum_of_support_subset _ (s := Finset.range N) ?_]
  · exact_mod_cast hs
  · intro n hn
    apply Finset.mem_range.mpr
    by_contra! hle
    have := hN n hle
    exact hn (by simp only [Module.finrank_zero_of_subsingleton, Nat.cast_zero, mul_zero])

variable [CompactSpace X] [CompactSpace Y] [CWComplexSpace X] [CWComplexSpace Y]

/-- The two composites of maps between compact CW complexes have the same Lefschetz number. -/
theorem number_comp_comm (p : C(X, Y)) (q : C(Y, X)) :
    number (q.comp p) = number (p.comp q) := by
  obtain ⟨_, hx⟩ := cw_finite_homology X
  obtain ⟨_, hy⟩ := cw_finite_homology Y
  unfold number
  refine congrArg finsum (funext fun n ↦ ?_)
  have := (hx n).1
  have := (hy n).1
  rw [singularHomologyMap_comp, singularHomologyMap_comp]
  exact congrArg ((-1 : ℚ) ^ n * ·) (LinearMap.trace_comp_comm'
    (singularHomologyMap ℚ p n).hom (singularHomologyMap ℚ q n).hom)

/-- Compare a map with a model in a second compact CW complex. The model has one
extra fixed point where it is locally constant. The retraction `p` onto the graph of
`a` reads the second coordinate near the shared fixed points. -/
theorem number_compare [Nonempty X] (f : C(X, X)) (g : C(Y, Y))
    (a : C(X, Y)) (b : C(Y, X)) (p : C(X × Y, X)) (v : Y)
    (hpa : ∀ x, p (x, a x) = x)
    (hf : ∀ x, f x = x → a x ≠ v ∧
      (∀ᶠ z in 𝓝 (x, a x), p z = b z.2) ∧
      (∀ᶠ y in 𝓝 (a x), f (b y) = b (g y) ∧ a (f (b y)) = g y))
    (hg : ∀ y, g y = y → y = v ∨ (f (b y) = b y ∧ a (b y) = y))
    (hv : ∀ᶠ y in 𝓝 v, g y = v) :
    number g = number f + number (ContinuousMap.const Y v) := by
  let i := (ContinuousMap.id X).prodMk a
  let j := b.prodMk (ContinuousMap.id Y)
  let q : C(X × Y, Y) := .snd
  let A := i.comp (f.comp p)
  let B := j.comp (g.comp q)
  let C₀ := j.comp ((ContinuousMap.const Y v).comp q)
  have ha (z : X × Y) (hz : A z = z) :
      ∃ x, f x = x ∧ z = (x, a x) := by
    have he : p z = f (p z) := (congrArg p hz.symm).trans (hpa _)
    exact ⟨p z, he.symm, hz.symm.trans (congrArg i he.symm)⟩
  have hc (z : X × Y) (hz : C₀ z = z) : A z ≠ z := by
    intro h
    obtain ⟨x, hx, rfl⟩ := ha z h
    exact (hf x hx).1 (congrArg Prod.snd hz.symm)
  have hs : LocalSum B A C₀ := by
    intro z
    by_cases h : C₀ z = z
    · refine Or.inr (Or.inr ⟨?_, hc _ h⟩)
      have he : z.2 = v := congrArg Prod.snd h.symm
      have ht : Tendsto Prod.snd (𝓝 z) (𝓝 v) := by rw [← he]; exact continuous_snd.continuousAt
      filter_upwards [ht.eventually hv] with t ht'
      exact congrArg j ht'
    by_cases h' : A z = z
    · obtain ⟨x, hx, rfl⟩ := ha z h'
      obtain ⟨_, hp, he⟩ := hf x hx
      refine Or.inr (Or.inl ⟨?_, h⟩)
      have ht : Tendsto Prod.snd (𝓝 (x, a x)) (𝓝 (a x)) := continuous_snd.continuousAt
      filter_upwards [hp, ht.eventually he] with t ht' ht''
      change (b (g t.2), g t.2) = (f (p t), a (f (p t)))
      rw [ht']
      exact Prod.ext ht''.1.symm ht''.2.symm
    refine Or.inl ⟨?_, h', h⟩
    intro hb
    have he : g z.2 = z.2 := congrArg Prod.snd hb
    have hz : z = (b z.2, z.2) := hb.symm.trans (congrArg j he)
    rcases hg _ he with hv' | ⟨hx, hy⟩
    · exact h ((congrArg j hv'.symm).trans hz.symm)
    · apply h'
      have he' : z = i (b z.2) := hz.trans (congrArg (Prod.mk (b z.2)) hy.symm)
      have hp : p z = b z.2 := (congrArg p he').trans (hpa _)
      exact (congrArg i ((congrArg f hp).trans hx)).trans he'.symm
  have : T2Space X := CWComplexSpace.t2
  have : CWComplexSpace (X × Y) := CWComplexes.prod_cwComplex_of_locallyCompact_left
  have : Nonempty Y := ⟨v⟩
  have eA : (f.comp p).comp i = f := ContinuousMap.ext fun x ↦ congrArg f (hpa x)
  have eB : (g.comp q).comp j = g := rfl
  have eC : ((ContinuousMap.const Y v).comp q).comp j = ContinuousMap.const Y v := rfl
  have hn := hs.number_eq_add
  unfold A B C₀ at hn
  rwa [number_comp_comm _ j, number_comp_comm _ i, number_comp_comm _ j, eA, eB, eC] at hn

end TopologyByExample.Lefschetz
