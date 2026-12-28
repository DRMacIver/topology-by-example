/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.UniversalSamples
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith

/-!
# A continuous function universal with a Lindelöf Σ-parameter

We prove second countability in the Galway question (TBE-OP-1430).
Lift the parameter to a space mapping properly to a second-countable
space and pull back a countable base. This gives sets `E n` of parameters.
For each parameter and any two points, some `E n` containing that parameter
has small oscillation near both points. Also, at any fixed point, the values
of the functions from some such `E n` are bounded.

Choose a countable set of samples reproducing finite lists of oscillation,
bound and comparison tests. A sequence of samples approximating these tests
at a point `x` is eventually bounded under every continuous function. If
`x` were outside the closure of the samples, we could shrink neighborhoods
along the sequence to be locally finite. Indeed, at a potential accumulation
point `z`, compare to one fixed earlier sample using a set `E n` with small
oscillation near both `x` and `z`. The comparison tests would force the values
at `x` and `z` of every continuous function to be within six units.

Local finiteness would permit unbounded spikes, proving that the sample
set is dense. The interiors of the balls for the uniform comparisons over
`E n`, centred on the sample set, now form a countable base.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Set Topology Filter TopologicalSpace Opit2Ch57To70

variable {X Y M : Type}

private def patch (F : Y → X → ℝ) (S : Set Y) (x : X) (r : ℝ) : Set X :=
  {z | ∀ t ∈ S, |F t z - F t x| ≤ r}

private theorem common {F : Y → X → ℝ} {S : Set Y} {x y z : X}
    {a b : ℝ} (hx : z ∈ patch F S x a) (hy : z ∈ patch F S y b) :
    x ∈ patch F S y (a + b) := by
  intro t ht
  have h : |F t x - F t z| ≤ a := by rw [abs_sub_comm]; exact hx t ht
  exact (abs_sub_le _ (F t z) _).trans (add_le_add h (hy t ht))

variable [TopologicalSpace X]

private theorem params [TopologicalSpace Y] [TopologicalSpace M] [SecondCountableTopology M]
    (q : Y → M) (hq : IsProperMap q) (F : Y → X → ℝ)
    (hf : Continuous (fun p : Y × X ↦ F p.1 p.2)) :
    ∃ E : ℕ → Set Y,
      (∀ t x z, ∃ n, t ∈ E n ∧ patch F (E n) x 1 ∈ 𝓝 x ∧ patch F (E n) z 1 ∈ 𝓝 z) ∧
      (∀ t x, ∃ (n b : ℕ), t ∈ E n ∧ ∀ u ∈ E n, F u x ≤ b) := by
  obtain ⟨B, hb⟩ := exists_seq_basis M
  have tube (m : M) (x : X) :
      ∃ W ∈ 𝓝 m, patch F (q ⁻¹' W) x 1 ∈ 𝓝 x := by
    let bad := {p : Y × X | 1 ≤ |F p.1 p.2 - F p.1 x|}
    have hbad : IsClosed bad :=
      isClosed_le continuous_const (hf.sub (hf.comp (continuous_fst.prodMk continuous_const))).abs
    let T := Prod.map q (id : X → X) '' bad
    have hT : IsClosed T := (hq.prodMap isProperMap_id).isClosedMap _ hbad
    have h : (m, x) ∈ Tᶜ := by
      rintro ⟨⟨u, v⟩, huv, he⟩
      have hv : v = x := congrArg Prod.snd he
      subst v
      change 1 ≤ |F u x - F u x| at huv
      rw [sub_self, abs_zero] at huv
      exact one_pos.not_ge huv
    obtain ⟨W, V, hw, hv, hm, hx, hsub⟩ := isOpen_prod_iff.mp hT.isOpen_compl m x h
    refine ⟨W, hw.mem_nhds hm, mem_of_superset (hv.mem_nhds hx) ?_⟩
    intro v hv' u hu
    apply le_of_not_ge
    exact fun hn ↦ hsub (show (q u, v) ∈ W ×ˢ V from ⟨hu, hv'⟩) ⟨(u, v), hn, rfl⟩
  refine ⟨fun n ↦ q ⁻¹' B n, ?_, ?_⟩
  · intro t x z
    obtain ⟨W, hw, hx⟩ := tube (q t) x
    obtain ⟨V, hv, hz⟩ := tube (q t) z
    obtain ⟨_, ⟨n, rfl⟩, ht, hs⟩ := hb.mem_nhds_iff.mp (inter_mem hw hv)
    exact ⟨n, ht, mem_of_superset hx (fun _ h u hu ↦ h u (hs hu).1),
      mem_of_superset hz (fun _ h u hu ↦ h u (hs hu).2)⟩
  · intro t x
    have hc : Continuous (fun u ↦ F u x) :=
      hf.comp (continuous_id.prodMk continuous_const)
    have hk := hq.isCompact_preimage (isCompact_singleton (x := q t))
    obtain ⟨r, hr⟩ := hk.bddAbove_image hc.continuousOn
    obtain ⟨b, hb'⟩ := exists_nat_gt r
    let T := q '' {u | (b : ℝ) ≤ F u x}
    have hT : IsClosed T := hq.isClosedMap _ (isClosed_le continuous_const hc)
    have hm : q t ∈ Tᶜ := by
      rintro ⟨u, hu, heu⟩
      exact hb'.not_ge (le_trans hu (hr ⟨u, heu, rfl⟩))
    obtain ⟨_, ⟨n, rfl⟩, ht, hs⟩ := hb.isOpen_iff.mp hT.isOpen_compl _ hm
    exact ⟨n, b, ht, fun u hu ↦ le_of_not_ge fun hn ↦ hs hu ⟨u, hn, rfl⟩⟩

variable [T35Space X] {F : Y → X → ℝ} {E : ℕ → Set Y}

private theorem separate
    (hu : ∀ f : X → ℝ, Continuous f → ∃ t, ∀ x, F t x = f x)
    (x : X) (U : Set X) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ t, F t x = 0 ∧ ∀ z ∉ U, F t z = 8 := by
  obtain ⟨g, hg, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular_isOpen x U ho hx
  obtain ⟨t, ht⟩ := hu (fun z ↦ 8 * (g z : ℝ))
    (continuous_const.mul (continuous_subtypeVal.comp hg))
  refine ⟨t, by simp [ht, h₀], fun z hz ↦ ?_⟩
  have h : g z = 1 := h₁ hz
  simp [ht, h]

private theorem locallyFinite_of_comparisons
    (hu : ∀ f : X → ℝ, Continuous f → ∃ t, ∀ x, F t x = f x)
    (he : ∀ t x z, ∃ n, t ∈ E n ∧ patch F (E n) x 1 ∈ 𝓝 x ∧ patch F (E n) z 1 ∈ 𝓝 z)
    (x : X) (y : ℕ → X) (V : ℕ → Set X)
    (hx : ∃ W ∈ 𝓝 x, ∀ i, V i ⊆ Wᶜ)
    (hv : ∀ i n, n < i → patch F (E n) x 1 ∈ 𝓝 x → V i ⊆ patch F (E n) (y i) 1)
    (ht : ∀ n j, ∃ N, ∀ i ≥ N, y i ∈ patch F (E n) (y j) 4 → x ∈ patch F (E n) (y j) 4) :
    LocallyFinite V := by
  intro z
  by_cases hxz : x = z
  · subst z
    obtain ⟨W, hw, hsub⟩ := hx
    refine ⟨W, hw, (finite_empty).subset ?_⟩
    rintro i ⟨v, h₁, h₂⟩
    exact (hsub i h₁ h₂).elim
  obtain ⟨t, h₀, h₈⟩ := separate hu x {z}ᶜ isClosed_singleton.isOpen_compl hxz
  obtain ⟨n, htn, ha, hb⟩ := he t x z
  let W := patch F (E n) z 1
  refine ⟨W, hb, ?_⟩
  have hit (i : ℕ) (hi : n < i) (h : (V i ∩ W).Nonempty) :
      y i ∈ patch F (E n) z 2 := by
    obtain ⟨v, hv', hw⟩ := h
    simpa only [one_add_one_eq_two] using common (hv i n hi ha hv') hw
  by_cases hj : ∃ j, n < j ∧ (V j ∩ W).Nonempty
  · obtain ⟨j, hj, hj'⟩ := hj
    have h := hit j hj hj'
    obtain ⟨N, hN⟩ := ht n j
    refine (finite_Iio (max (n+1) N)).subset ?_
    intro i hi
    by_contra hn
    have hle : max (n+1) N ≤ i := le_of_not_gt hn
    have hi' := hit i ((le_max_left _ _).trans hle) hi
    have hc : y i ∈ patch F (E n) (y j) 4 := by
      intro u htu
      have hrev : |F u z - F u (y j)| ≤ 2 := by rw [abs_sub_comm]; exact h u htu
      have hh := (abs_sub_le _ (F u z) _).trans (add_le_add (hi' u htu) hrev)
      linarith
    have h₁ := abs_le.mp (hN i ((le_max_right _ _).trans hle) hc t htn)
    have h₂ := abs_le.mp (h t htn)
    have h₃ := h₈ z (by simp)
    linarith
  · exact (finite_Iic n).subset fun i hi ↦ le_of_not_gt fun hn ↦ hj ⟨i, hn, hi⟩

private theorem second_countable [Nonempty X]
    (hu : ∀ f : X → ℝ, Continuous f → ∃ t, ∀ x, F t x = f x)
    (he : ∀ t x z, ∃ n, t ∈ E n ∧ patch F (E n) x 1 ∈ 𝓝 x ∧ patch F (E n) z 1 ∈ 𝓝 z)
    (hb : ∀ t x, ∃ (n b : ℕ), t ∈ E n ∧ ∀ u ∈ E n, F u x ≤ b) :
    SecondCountableTopology X := by
  let A (n : ℕ) (x : X) := patch F (E n) x 1 ∈ 𝓝 x
  obtain ⟨D, hc, hd⟩ := observations A (fun n b x ↦ ∀ u ∈ E n, F u x ≤ b)
    (fun n z x ↦ x ∈ patch F (E n) z 4)
  have hD : Dense D := by
    intro x
    by_contra hx
    obtain ⟨y, hy, hA, hB, hC⟩ := hd x
    obtain ⟨W, hw, hw', hsub⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hx)
    let S (i : ℕ) := {n | n < i ∧ A n x}
    let V (i : ℕ) := Wᶜ ∩ ⋂ n ∈ S i, patch F (E n) (y i) 1
    have hv (i : ℕ) : V i ∈ 𝓝 (y i) := by
      have hf : (S i).Finite := (finite_Iio i).subset fun _ h ↦ h.1
      exact inter_mem (hw'.isOpen_compl.mem_nhds (fun h ↦ hsub h (subset_closure (hy i))))
        ((biInter_mem hf).mpr fun n hn ↦ hA i n hn.1 hn.2)
    have hl : LocallyFinite V := locallyFinite_of_comparisons hu he x y V
      ⟨W, hw, fun _ _ h ↦ h.1⟩
      (fun _ n hn ha _ h ↦ mem_iInter₂.mp h.2 n ⟨hn, ha⟩)
      (fun n j ↦ hC n _ (hy j))
    obtain ⟨f, hf, hf'⟩ := spikes y V hv hl
    obtain ⟨t, ht⟩ := hu f hf
    obtain ⟨n, b, htn, hb'⟩ := hb t x
    let i := max n b + 1
    have hn : n < i := Nat.lt_succ_of_le (le_max_left _ _)
    have hi : b < i := Nat.lt_succ_of_le (le_max_right _ _)
    have h := hB i n b hn hi hb' t htn
    rw [ht] at h
    exact (Nat.cast_lt (α := ℝ) |>.mpr hi).not_ge ((hf' i).trans h)
  have : Countable D := hc.to_subtype
  let B (p : ℕ × D) := interior (patch F (E p.1) p.2.val 2)
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  intro x U hx ho
  obtain ⟨t, h₀, h₈⟩ := separate hu x U ho hx
  obtain ⟨n, htn, ha, -⟩ := he t x x
  obtain ⟨d, hd', hd''⟩ := hD.inter_nhds_nonempty ha
  refine ⟨B (n, ⟨d, hd'⟩), mem_range_self _, mem_interior_iff_mem_nhds.mpr ?_, ?_⟩
  · refine mem_of_superset ha fun z hz u hu' ↦ ?_
    have h : |F u x - F u d| ≤ 1 := by rw [abs_sub_comm]; exact hd'' u hu'
    simpa only [one_add_one_eq_two] using
      (abs_sub_le _ (F u x) _).trans (add_le_add (hz u hu') h)
  · intro z hz
    by_contra hn
    have h₁ := abs_le.mp (hd'' t htn)
    have h₂ := abs_le.mp (interior_subset (show z ∈ interior (patch F (E n) d 2) from hz) t htn)
    have h₃ := h₈ z hn
    linarith

/-- TBE-OP-1430. The continuous universal forces even second countability. -/
public theorem op1430 : GalwayContinuousUniversalLindelofSigmaMetrizable := by
  rintro X Y tX tY hX ⟨_, K, M, tK, tM, S, φ, hK, hT, hs, hm, hS, hφ, hsur⟩ ⟨F, hf, hu⟩
  rcases isEmpty_or_nonempty X with he | hx
  · exact metrizableSpace_of_t3_secondCountable X
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  let q : S → M := fun y ↦ y.val.2
  have hq : IsProperMap q := isProperMap_snd_of_compactSpace.comp hS.isProperMap_subtypeVal
  let G (y : S) (x : X) := F (φ y, x)
  obtain ⟨E, he, hb⟩ := params q hq G (hf.comp (hφ.prodMap continuous_id))
  have : SecondCountableTopology X := second_countable (F := G) (E := E) (by
    intro f h
    obtain ⟨y, hy⟩ := hu f h
    obtain ⟨s, rfl⟩ := hsur y
    exact ⟨s, hy⟩) he hb
  exact metrizableSpace_of_t3_secondCountable X

end TopologyByExample.OpenProblems.Resolved.Galway
