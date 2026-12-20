/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Chain
import TopologyByExample.Spaces.CWWedgeBase
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# The uniform and weak bouquets have the same homotopy type

The pinching homotopy is continuous in the uniform topology by acting
in every coordinate. It is continuous in the weak topology by currying
the paths and testing on each characteristic interval. At the pinched
end the map from the uniform bouquet to the weak bouquet is continuous
because it is constant on a neighbourhood of the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotChain

open PilotPetals CWComplexes

private theorem uniform_map (H : C(I × Circle, Circle)) (hh : ∀ t, H (t, 1) = 1) :
    ∃ G : C(I × Space, Space), ∀ t i x, G (t, petal 1 i x) = petal 1 i (H (t, x)) := by
  let f (p : I × Space) := H (p.1, coord p.2)
  let g (p : I × Space) (j : ℕ) := H (p.1, proj j p.2)
  have he (t : I) (i : ℕ) (x : Circle) :
      (f (t, petal 1 i x), g (t, petal 1 i x)) = point 1 i (H (t, x)) := by
    refine Prod.ext rfl (funext fun j ↦ ?_)
    change H (t, proj j (petal 1 i x)) = if j = i then H (t, x) else 1
    rcases eq_or_ne j i with rfl | hn
    · rw [proj_petal, ite_eq_left rfl]
    · rw [proj_petal_ne hn, hh, ite_eq_right hn]
  have hm (p : I × Space) : (f p, g p) ∈ ⋃ i, range (point 1 i) := by
    obtain ⟨t, z⟩ := p
    obtain ⟨i, x, rfl⟩ := cover z
    exact mem_iUnion.mpr ⟨i, _, (he t i x).symm⟩
  refine ⟨⟨fun p ↦ ⟨_, hm p⟩, ?_⟩, fun t i x ↦ Subtype.ext (he t i x)⟩
  have hf : Continuous f := H.continuous.comp
    (continuous_fst.prodMk (continuous_coord.comp continuous_snd))
  have hg : Continuous g := continuous_pi fun i ↦ H.continuous.comp
    (continuous_fst.prodMk ((continuous_proj i).comp continuous_snd))
  exact (hf.prodMk hg).subtype_mk _

private theorem weak_map (H : C(I × Circle, Circle)) (G : C(I × Space, Space))
    (hg : ∀ t i x, G (t, petal 1 i x) = petal 1 i (H (t, x))) :
    Continuous fun p : I × Bouquet ℕ ↦ identify.symm (G (p.1, identify p.2)) := by
  let F (z : Bouquet ℕ) (t : I) := identify.symm (G (t, identify z))
  have he (i : ℕ) (x : Circle) (t : I) :
      F (Bouquet.petalCircle i x) t = Bouquet.petalCircle i (H (t, x)) := by
    unfold F
    rw [identify_circle, hg, identify_petal]
  have hf (z : Bouquet ℕ) : Continuous (F z) := by
    obtain ⟨i, x, rfl⟩ := weak_cover z
    rw [funext (he i x)]
    exact (Bouquet.continuous_petalCircle i).comp
      (H.continuous.comp (continuous_id.prodMk continuous_const))
  let k (z : Bouquet ℕ) : C(I, Bouquet ℕ) := ⟨F z, hf z⟩
  have hk : Continuous k := by
    apply (Bouquet.continuous_iff k).mpr
    intro i
    let l : C(I × I, Bouquet ℕ) :=
      ⟨fun p ↦ Bouquet.petalCircle i (H (p.2, Bouquet.unitToCircle p.1)),
        (Bouquet.continuous_petalCircle i).comp (H.continuous.comp
          (continuous_snd.prodMk (Bouquet.continuous_unitToCircle.comp continuous_fst)))⟩
    have e : k ∘ Bouquet.petal i = l.curry := by
      funext x
      apply ContinuousMap.ext
      intro t
      change F (Bouquet.petal i x) t = Bouquet.petalCircle i (H (t, Bouquet.unitToCircle x))
      rw [← Bouquet.petalCircle_unitToCircle, he]
    rw [e]
    exact l.curry.continuous
  exact (hk.comp continuous_snd).eval continuous_fst

private theorem pinched_map (H : C(I × Circle, Circle)) (G : C(I × Space, Space))
    (hg : ∀ t i x, G (t, petal 1 i x) = petal 1 i (H (t, x)))
    (he : ∀ᶠ x in 𝓝 (1 : Circle), H (0, x) = 1) :
    Continuous fun z ↦ identify.symm (G (0, z)) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases h : z = root 1
  · subst z
    apply (continuous_const (X := Space) (y := Bouquet.center (ι := ℕ))).continuousAt.congr
    filter_upwards [(continuous_coord.tendsto (root (1 : Circle))).eventually he] with w hw
    obtain ⟨i, x, rfl⟩ := cover w
    change H (0, x) = 1 at hw
    rw [hg, identify_petal, hw, circle_one]
  obtain ⟨i, x, rfl⟩ := cover z
  let f (z : Space) := Bouquet.petalCircle i (H (0, proj i z))
  have hf : Continuous f := (Bouquet.continuous_petalCircle i).comp
    (H.continuous.comp (continuous_const.prodMk (continuous_proj i)))
  apply hf.continuousAt.congr
  have hn : proj i (petal 1 i x) ≠ (1 : Circle) := by
    rw [proj_petal]
    exact fun e ↦ h (e.symm ▸ petal_root 1 i)
  have hu : proj i ⁻¹' {(1 : Circle)}ᶜ ∈ 𝓝 (petal 1 i x) :=
    (isOpen_compl_singleton.preimage (continuous_proj i)).mem_nhds hn
  filter_upwards [hu] with w hw
  have e := hg 0 i (proj i w)
  rw [petal_proj hw] at e
  rw [e, identify_petal]

/-- Uniform pinching converts the pointwise identification to a homotopy equivalence. -/
theorem equivalent : Nonempty (ContinuousMap.HomotopyEquiv Space (Bouquet ℕ)) := by
  obtain ⟨H, h₁, hfix, h₀⟩ := pinch
  obtain ⟨G, hg⟩ := uniform_map H hfix
  have he (z : Space) : G (1, z) = z := by
    obtain ⟨i, x, rfl⟩ := cover z
    rw [hg, h₁]
  let f : C(Space, Bouquet ℕ) := ⟨_, pinched_map H G hg h₀⟩
  let g : C(Bouquet ℕ, Space) := ⟨identify, continuous_forget⟩
  refine ⟨⟨f, g, ⟨⟨G, fun z ↦ ?_, he⟩⟩, ⟨⟨⟨_, weak_map H G hg⟩, fun _ ↦ rfl, fun z ↦ ?_⟩⟩⟩⟩
  · exact (identify.apply_symm_apply _).symm
  · change identify.symm (G (1, identify z)) = z
    rw [he, identify.symm_apply_apply]

/-- The CW bouquet has a free fundamental group and infinite-rank first homology. -/
theorem algebra : TorsionFreeFundamentalGroupSpace Space ∧
    ¬TrivialFirstHomologySpace Space ∧ ¬FinitelyGeneratedHomologySpace Space := by
  obtain ⟨e⟩ := equivalent
  exact ⟨(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
      Bouquet.torsionFreeFundamentalGroupSpace,
    fun h ↦ Bouquet.not_trivialFirstHomologySpace
      ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h),
    fun h ↦ Bouquet.not_finitelyGeneratedHomologySpace
      ((finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mp h)⟩

end TopologyByExample.PilotChain
