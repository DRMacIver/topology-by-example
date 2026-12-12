/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Coding continuous maps on arbitrary subspaces

A code records, for each basic open set in the range, which basic opens in the ambient
space are used in describing its inverse image. A single partial continuous map represents
all the restrictions compatible with the code. We also show that removing fewer than
continuum many points of the complex plane leaves a dense, path connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

theorem Large.dense {p : ℂ → Prop} (hp : Large p) : Dense {x | p x} := by
  intro a
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  let f : ℂ → ℝ := fun x ↦ (x - a).re
  have h : ¬ Ioo 0 ε ⊆ f '' {x | ¬ p x} := by
    intro he
    exact hp.not_ge ((mk_Ioo_real hε).symm.le.trans
      ((mk_le_mk_of_subset he).trans mk_image_le))
  obtain ⟨r, hr, hn⟩ := not_subset.mp h
  refine ⟨(r : ℂ) + a, ?_, ?_⟩
  · by_contra hf
    exact hn ⟨_, hf, by simp [f]⟩
  · simpa [dist_add_self_right, abs_of_pos hr.1] using hr.2

theorem Large.arc {p : ℂ → Prop} (hp : Large p) {a b : ℂ} (ha : p a) (hb : p b) :
    ∃ γ : ℝ → ℂ, Continuous γ ∧ γ 0 = a ∧ γ 1 = b ∧ ∀ t ∈ Icc (0 : ℝ) 1, p (γ t) := by
  by_cases he : b = a
  · exact ⟨fun _ ↦ a, continuous_const, rfl, he.symm, fun _ _ ↦ ha⟩
  let v := fun x : ℂ ↦ (x - a) / (b - a)
  let f := fun x : ℂ ↦ (v x).im / ((v x).re * (1 - (v x).re))
  have h : ¬ Set.univ ⊆ f '' {x | ¬ p x} := fun he ↦ hp.not_ge
    (mk_univ_real.symm.le.trans ((mk_le_mk_of_subset he).trans mk_image_le))
  obtain ⟨r, -, hr⟩ := not_subset.mp h
  let γ : ℝ → ℂ := fun t ↦ a + (b - a) * (t + (r * (t * (1 - t)) : ℝ) * Complex.I)
  have hz : γ 0 = a := by simp [γ]
  have ho : γ 1 = b := by simp [γ]
  refine ⟨γ, by unfold γ; fun_prop, hz, ho, ?_⟩
  intro t _
  by_cases ht : t = 0
  · rwa [ht, hz]
  by_cases ht' : 1 - t = 0
  · rwa [(sub_eq_zero.mp ht').symm, ho]
  by_contra hbad
  apply hr
  refine ⟨γ t, hbad, ?_⟩
  have hval : v (γ t) = (t : ℂ) + (r * (t * (1 - t)) : ℝ) * Complex.I := by
    unfold v γ
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (sub_ne_zero.mpr he)]
  unfold f
  rw [hval]
  simp [ht, ht']

theorem Large.eq_of_small_range {p : ℂ → Prop} (hp : Large p) {a b : ℂ} (ha : p a)
    (hb : p b) {f : ℂ → ℂ} (hf : ContinuousOn f {x | p x}) {S : Set ℂ} (hS : #S < 𝔠)
    (hmap : ∀ x, p x → f x ∈ S) : f a = f b := by
  obtain ⟨γ, hγ, hz, ho, hmem⟩ := hp.arc ha hb
  let d := fun x ↦ dist (f a) x
  have hc : ContinuousOn (d ∘ f ∘ γ) (Icc (0 : ℝ) 1) :=
    (continuous_const.dist continuous_id).comp_continuousOn
      (hf.comp hγ.continuousOn hmem)
  by_contra hne
  have hlt : (d ∘ f ∘ γ) 0 < (d ∘ f ∘ γ) 1 := by
    simpa [d, hz, ho] using dist_pos.mpr hne
  apply hS.not_ge
  refine (mk_Icc_real hlt).symm.le.trans ((mk_le_mk_of_subset
    (isPreconnected_Icc.intermediate_value (left_mem_Icc.mpr zero_le_one)
      (right_mem_Icc.mpr zero_le_one) hc)).trans ?_)
  have he : (d ∘ f ∘ γ) '' Icc (0 : ℝ) 1 ⊆ d '' S := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, hmap (γ x) (hmem x hx), rfl⟩
  exact (mk_le_mk_of_subset he).trans mk_image_le

/-- Basic open sets in the ambient space. -/
abbrev Base := ↥(countableBasis Plane)

/-- An ambient open set, represented by basic opens, for each basic open in the range. -/
abbrev Code := Set (Base × Base)

theorem mk_code : #Code ≤ 𝔠 := by
  have : Countable Base := (countable_countableBasis Plane).to_subtype
  rw [show #Code = 2 ^ #(Base × Base) from mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

/-- The graph determined by a code. -/
def Describes (c : Code) (x y : Plane) : Prop :=
  ∀ v : Base, y ∈ v.val ↔ ∃ u : Base, (u, v) ∈ c ∧ x ∈ u.val

theorem Describes.unique {c : Code} {x y z : Plane} (hy : Describes c x y)
    (hz : Describes c x z) : y = z :=
  (isBasis_countableBasis Plane).eq_iff.mpr fun s hs ↦
    (hy ⟨s, hs⟩).trans (hz ⟨s, hs⟩).symm

/-- Decode where a value exists, and choose zero elsewhere. -/
def readCode (c : Code) (x : Plane) : Plane := by
  classical
  exact if h : ∃ y, Describes c x y then h.choose else 0

/-- The domain where the code gives a value. -/
def domain (c : Code) : Set Plane := {x | ∃ y, Describes c x y}

theorem describes_readCode {c : Code} {x : Plane} (hx : x ∈ domain c) :
    Describes c x (readCode c x) := by
  classical
  unfold readCode
  change ∃ y, Describes c x y at hx
  rw [dite_eq_left hx]
  exact hx.choose_spec

theorem Describes.read_eq {c : Code} {x y : Plane} (h : Describes c x y) :
    readCode c x = y :=
  (describes_readCode ⟨y, h⟩).unique h

theorem continuousOn_readCode (c : Code) : ContinuousOn (readCode c) (domain c) := by
  intro x hx V hV
  obtain ⟨v, hv, hmem, hsub⟩ := (isBasis_countableBasis Plane).mem_nhds_iff.mp hV
  obtain ⟨u, hu, hxu⟩ := (describes_readCode hx ⟨v, hv⟩).mp hmem
  change readCode c ⁻¹' V ∈ 𝓝[domain c] x
  filter_upwards [mem_nhdsWithin_of_mem_nhds
    (((isBasis_countableBasis Plane).isOpen u.property).mem_nhds hxu),
    self_mem_nhdsWithin] with y hy hyd
  exact hsub ((describes_readCode hyd ⟨v, hv⟩).mpr ⟨u, hu, hy⟩)

theorem exists_code {A : Type} [TopologicalSpace A] {e f : A → Plane}
    (he : IsInducing e) (hf : Continuous f) :
    ∃ c : Code, ∀ a, Describes c (e a) (f a) := by
  let c : Code := {p | ∀ a, e a ∈ p.1.val → f a ∈ p.2.val}
  refine ⟨c, fun a v ↦ ⟨?_, ?_⟩⟩
  · intro h
    obtain ⟨U, hU, hu⟩ := he.isOpen_iff.mp
      (((isBasis_countableBasis Plane).isOpen v.property).preimage hf)
    have ha : e a ∈ U := show a ∈ e ⁻¹' U by rwa [hu]
    obtain ⟨s, hs, ha', hsub⟩ :=
      (isBasis_countableBasis Plane).exists_subset_of_mem_open ha hU
    refine ⟨⟨s, hs⟩, ?_, ha'⟩
    intro b hb
    change b ∈ f ⁻¹' v.val
    rw [← hu]
    exact hsub hb
  · rintro ⟨u, hu, ha⟩
    exact hu a ha

theorem readCode_eq_of_dense {c : Code} {A : Set Plane} (hA : Dense A) (hd : A ⊆ domain c)
    {f : Plane → Plane} (he : EqOn (readCode c) f A) {x : Plane} (hx : x ∈ domain c)
    (hf : ContinuousAt f x) : readCode c x = f x := by
  have : (𝓝[A] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp (hA x)
  exact tendsto_nhds_unique_of_eventuallyEq ((continuousOn_readCode c x hx).mono hd)
    hf.continuousWithinAt (eventually_mem_nhdsWithin.mono fun _ h ↦ he h)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
