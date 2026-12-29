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

open Set Filter Topology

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

/-- Transfer an assignment to a retract by extending the map through
the retraction and viewing the region in the original space. -/
@[expose] def Index.retract (I : Index Y) (i : C(X, Y)) (p : C(Y, X))
    (hi : Function.LeftInverse p i) : Index X where
  eval U f := I.eval (i '' U) (i.comp (f.comp p))
  total f := by
    have he : (f.comp p).comp i = f := ContinuousMap.ext fun x ↦ congrArg f (hi x)
    rw [I.support, number_comp_comm _ i, he]
    exact fun y hy ↦ ⟨f (p y), mem_univ _, hy⟩
  union f {U V} hd := by
    rw [image_union, I.union _ (disjoint_image_of_injective hi.injective hd)]
  congr {U f g} h := by
    apply I.congr
    rintro _ ⟨x, hx, rfl⟩
    rcases h x hx with ⟨hf, hg⟩ | he
    · simp only [ContinuousMap.comp_apply, hi x]
      exact Or.inl ⟨hi.injective.ne hf, hi.injective.ne hg⟩
    · have ht := p.continuous.tendsto (i x)
      rw [hi x] at ht
      exact Or.inr (show ∀ᶠ y in 𝓝 (i x), _ from
        (ht.eventually he).mono fun y hy ↦ congrArg i hy)
  zero {U f} h := by
    apply I.zero
    rintro _ ⟨x, hx, rfl⟩
    simp only [ContinuousMap.comp_apply, hi x]
    exact hi.injective.ne (h x hx)

/-- Compare a fixed point with the corresponding germ in a second compact
CW-complex. The second map has just one further fixed point, at which it is
locally constant. In the product the two graph maps agree near the shared point. -/
theorem number_compare_at (f : C(X, X)) (g : C(Y, Y))
    (a : C(X, Y)) (b : C(Y, X)) (p : C(X × Y, X)) (u : X) (v : Y)
    (hpa : ∀ x, p (x, a x) = x) (hba : b (a u) = u) (hne : a u ≠ v)
    (hp : ∀ᶠ z in 𝓝 (u, a u), p z = b z.2)
    (he : ∀ᶠ y in 𝓝 (a u), f (b y) = b (g y) ∧ a (f (b y)) = g y)
    (hg : ∀ y, g y = y → y = v ∨ y = a u)
    (hv : ∀ᶠ y in 𝓝 v, g y = v) :
    ∃ I : Index X, number g = I.eval {u} f + number (ContinuousMap.const Y v) := by
  let i := (ContinuousMap.id X).prodMk a
  let j := b.prodMk (ContinuousMap.id Y)
  let q : C(X × Y, Y) := .snd
  let A := i.comp (f.comp p)
  let B := j.comp (g.comp q)
  let C₀ := j.comp ((ContinuousMap.const Y v).comp q)
  have : T2Space X := CWComplexSpace.t2
  have : CWComplexSpace (X × Y) := CWComplexes.prod_cwComplex_of_locallyCompact_left
  have : Nonempty (X × Y) := ⟨(u, v)⟩
  obtain ⟨J⟩ := exists_index (X × Y)
  let S : Set (X × Y) := {(u, a u)}
  have ht : Tendsto Prod.snd (𝓝 (u, a u)) (𝓝 (a u)) := continuous_snd.continuousAt
  have hs : J.eval S B = J.eval S A := by
    apply J.congr
    rintro _ (rfl : _ = (u, a u))
    right
    filter_upwards [hp, ht.eventually he] with t ht' ht''
    change (b (g t.2), g t.2) = (f (p t), a (f (p t)))
    rw [ht']
    exact Prod.ext ht''.1.symm ht''.2.symm
  have hc : J.eval Sᶜ B = J.eval Sᶜ C₀ := by
    apply J.congr
    intro z hz
    by_cases h : z.2 = v
    · have h' : Tendsto Prod.snd (𝓝 z) (𝓝 v) := by rw [← h]; exact continuous_snd.continuousAt
      right
      filter_upwards [h'.eventually hv] with t ht'
      exact congrArg j ht'
    refine Or.inl ⟨?_, fun h' ↦ h (congrArg Prod.snd h'.symm)⟩
    intro hb
    have h' : g z.2 = z.2 := congrArg Prod.snd hb
    have hz' : z = (b z.2, z.2) := hb.symm.trans (congrArg j h')
    rw [(hg _ h').resolve_left h, hba] at hz'
    exact hz hz'
  have hC : J.eval Sᶜ C₀ = number C₀ := by
    apply J.support
    rintro z h (rfl : z = (u, a u))
    exact hne (congrArg Prod.snd h.symm)
  have h := J.partition B S
  rw [hs, hc, hC] at h
  have eB : (g.comp q).comp j = g := rfl
  have eC : ((ContinuousMap.const Y v).comp q).comp j = ContinuousMap.const Y v := rfl
  unfold B C₀ at h
  rw [number_comp_comm _ j, number_comp_comm _ j, eB, eC] at h
  refine ⟨J.retract i p hpa, ?_⟩
  change number g = J.eval (i '' {u}) A + _
  rw [image_singleton]
  exact h.symm

end TopologyByExample.Lefschetz
