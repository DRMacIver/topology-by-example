/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Images
public import TopologyByExample.Theorems.SparseTwin042

/-!
# Local symmetries of marked sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

open OpenProblems.Solutions.ClopenTranslationSwap

/-- An old homeomorphism moving only finitely many rows acts on the marked sum. -/
def lift (hp : (p : Filter ℕ) ≤ cofinite) (a : ℕ → K) (g : (ℕ × K) ≃ₜ (ℕ × K))
    (F : Set ℕ) (hf : F.Finite) (h : ∀ z, z.1 ∉ F → g z = z) :
    Space p a ≃ₜ Space p a := by
  have hc (e : (ℕ × K) ≃ₜ (ℕ × K)) (he : ∀ z, z.1 ∉ F → e z = z) :
      Continuous (put p a ∘ e ∘ (val : Space p a → ℕ × K)) := by
    refine of_old e.continuous fun U hu hn ↦ ?_
    refine mem_of_superset (inter_mem ((open_iff.mp hu).2 hn)
      (show Fᶜ ∈ p from hp hf.compl_mem_cofinite)) fun n hx ↦ ?_
    change put p a (e (n, a n)) ∈ U
    rw [he _ hx.2]
    exact hx.1
  exact ⟨(equiv.trans g.toEquiv).trans equiv.symm, hc g h,
    hc g.symm fun z hz ↦ g.symm_apply_eq.mpr (h z hz).symm⟩

variable [T2Space K] [ZeroDimensionalSpace K] [HomogeneousSpace K]

/-- Carry one point of an old open set to any other, fixing its complement.
Only two rows are needed. -/
theorem move (hp : (p : Filter ℕ) ≤ cofinite) {W : Set (Space p a)}
    (hw : IsOpen (put p a ⁻¹' W)) {x y : Space p a} (hx : x ∈ W) (hy : y ∈ W) :
    ∃ e : Space p a ≃ₜ Space p a, e x = y ∧ ∀ z, z ∉ W → e z = z := by
  classical
  by_cases h : x = y
  · exact ⟨Homeomorph.refl _, h, fun _ _ ↦ rfl⟩
  let d : ℕ ≃ₜ ℕ := ⟨Equiv.swap (row x) (row y),
    continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out (val x).2 (val y).2
  let t := d.prodCongr e
  have ht : t (val x) = val y := Prod.ext (Equiv.swap_apply_left _ _) he
  have hn : val x ≠ val y := fun he ↦ h (congrArg (put p a) he)
  obtain ⟨P, Q, hP, hQ, hxP, hyQ, hd⟩ := t2_separation hn
  let F : Set ℕ := {row x, row y}
  let U := put p a ⁻¹' W ∩ Prod.fst ⁻¹' F
  have hu : IsOpen U := hw.inter ((isOpen_discrete _).preimage continuous_fst)
  have ox : val x ∈ U := ⟨hx, Or.inl rfl⟩
  have oy : val y ∈ U := ⟨hy, Or.inr rfl⟩
  let V := (P ∩ U) ∩ t ⁻¹' (Q ∩ U)
  have hv : IsOpen V := (hP.inter hu).inter ((hQ.inter hu).preimage t.continuous)
  have hxV : val x ∈ V := ⟨⟨hxP, ox⟩, show t (val x) ∈ Q ∩ U by rw [ht]; exact ⟨hyQ, oy⟩⟩
  let j (k : K) := (row x, k)
  obtain ⟨B, hb, hxb, hB⟩ := exists_isClopen_mem_of_isOpen
    (hv.preimage (show Continuous j from continuous_const.prodMk continuous_id))
    (show (val x).2 ∈ j ⁻¹' V from hxV)
  let A := {row x} ×ˢ B
  have hA : IsClopen A := (isClopen_discrete _).prod hb
  have hm : A ⊆ V := by
    rintro ⟨n, k⟩ ⟨hn, hk⟩
    change n = row x at hn
    subst n
    exact hB hk
  have hdisj (z) (hz : z ∈ A) : t z ∉ A :=
    fun hf ↦ hd.ne_of_mem (hm hf).1.1 (hm hz).2.1 rfl
  let g := clopenSwap t A hA hdisj
  have fix (z) (hz : z ∉ U) : g z = z := by
    refine clopenSwap_apply_of_not_mem _ _ _ _ (fun h ↦ hz (hm h).1.2) ?_
    exact fun h ↦ hz (by simpa using (hm h).2.2)
  refine ⟨lift hp a g F ((finite_singleton _).insert _)
    (fun z hz ↦ fix z fun h ↦ hz h.2), ?_, ?_⟩
  · change put p a (g (val x)) = y
    rw [show g (val x) = t (val x) from clopenSwap_apply_of_mem _ _ _ _ ⟨rfl, hxb⟩, ht]
    rfl
  · intro z hz
    exact congrArg (put p a) (fix (val z) fun h ↦ hz h.1)

end

end TopologyByExample.SectionSum
