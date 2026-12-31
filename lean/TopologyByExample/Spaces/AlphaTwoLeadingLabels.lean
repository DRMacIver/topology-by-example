/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeading
public import TopologyByExample.Theorems.AlphaTwoBisequential

/-!
# Reading labels in a paratopological group

At a fixed centre the label of a positive first difference determines
which basic neighbourhoods contain the point. This transfers bisequentiality
from the label space. Every dense subset has representatives of all labels,
so a label space with isolated nonroot points embeds in every dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Alpha

/-- A subspace inherits bisequentiality by pulling the sets of the
ultrafilter back from the ambient space. -/
theorem Bisequential.of_inducing {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → X} (h : Bisequential X) (hf : IsInducing f) : Bisequential Y := by
  intro y p hp
  obtain ⟨B, hb, hd, hv⟩ := h (f y) (p.map f)
    ((map_mono hp).trans (hf.continuous.tendsto y))
  refine ⟨fun n ↦ f ⁻¹' B n, fun n ↦ hb n, fun i j hij ↦ preimage_mono (hd hij),
    fun V hV ↦ ?_⟩
  rw [hf.nhds_eq_comap] at hV
  obtain ⟨U, hu, hsub⟩ := mem_comap.mp hV
  obtain ⟨n, hn⟩ := hv U hu
  exact ⟨n, (preimage_mono hn).trans hsub⟩

namespace Leading

variable {X : Type*} {r : X} {e : ℕ ≃ {x : X // x ≠ r}}
variable {x y : Group e} {n : ℕ}

open Classical in
/-- The label of a positive first difference. All other points go to the root. -/
def label (x y : Group e) : X :=
  if h : ∃ n, Step x y n then (e h.choose).val else r

/-- The label of the centre itself is the root. -/
theorem label_self (x : Group e) : label x x = r := by
  have h : ¬∃ n, Step x x n := fun ⟨_, hs⟩ ↦ hs.ne rfl
  rw [label, dite_eq_right h]

/-- A positive first difference determines the label. -/
theorem Step.label_eq (h : Step x y n) : label x y = (e n).val := by
  have he : ∃ n, Step x y n := ⟨n, h⟩
  rw [label, dite_eq_left he, he.choose_spec.unique h]

/-- A permitted move has a permitted label whenever the root is permitted. -/
theorem label_mem {V : Set X} (hr : r ∈ V) (hy : y ∈ basic x V) : label x y ∈ V := by
  rcases hy with rfl | ⟨n, hn, hs⟩
  · rwa [label_self]
  rwa [hs.label_eq]

variable [TopologicalSpace X]

/-- The label map is continuous at its centre. -/
theorem label_tends (x : Group e) : Tendsto (label x) (𝓝 x) (𝓝 r) :=
  tendsto_def.mpr fun _ hv ↦ mem_of_superset (basic_mem x hv) fun _ hy ↦
    label_mem (mem_of_mem_nhds hv) hy

/-- A decreasing family for the image ultrafilter lifts to the group. -/
theorem bisequential (h : Bisequential X) (e : ℕ ≃ {x : X // x ≠ r}) :
    Bisequential (Group e) := by
  intro x p hp
  obtain ⟨B, hb, hd, hv⟩ := h r (p.map (label x))
    ((map_mono hp).trans (label_tends x))
  refine ⟨fun n ↦ basic x (B n), fun n ↦ ?_, fun _ _ hij ↦ basic_mono x (hd hij),
    fun V hV ↦ ?_⟩
  · have hu : basic x univ ∈ p := hp (basic_mem x univ_mem)
    filter_upwards [hu, Ultrafilter.mem_map.mp (hb n)] with y hy hy'
    rcases hy with rfl | ⟨i, -, hs⟩
    · exact self_mem _ _
    exact .inr ⟨i, hs.label_eq ▸ (show label x y ∈ B n from hy'), hs⟩
  obtain ⟨U, hu, hsub⟩ := basic_inside hV
  obtain ⟨n, hn⟩ := hv U hu
  exact ⟨n, (basic_mono x hn).trans hsub⟩

variable [T1Space X]

/-- Away from the centre the label is locally constant. -/
theorem label_continuous (x : Group e) : Continuous (label x) := by
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  by_cases h : y = x
  · subst y
    unfold ContinuousAt
    rw [label_self]
    exact label_tends x
  refine (tendsto_const_nhds (x := label x y)).congr' ?_
  filter_upwards [stable h] with z hz
  by_cases he : ∃ n, Step x y n
  · obtain ⟨n, hn⟩ := he
    exact hn.label_eq.trans ((hz.2 _).mpr hn).label_eq.symm
  have hn : ¬∃ n, Step x z n := fun ⟨i, hi⟩ ↦ he ⟨i, (hz.2 i).mp hi⟩
  simp only [label, he, hn, dite_false]

/-- Every dense set realizes every positive leading index from each centre. -/
theorem dense_step {D : Set (Group e)} (hd : Dense D) (x : Group e) (n : ℕ) :
    ∃ z ∈ D, Step x z n := by
  let a : Group e := (Finsupp.single n 1 : ℕ →₀ ℤ)
  have h : Step (0 : Group e) a n := by
    refine ⟨fun i hi ↦ (Finsupp.single_eq_of_ne hi.ne).symm, ?_⟩
    change (0 : ℤ) < (Finsupp.single n 1 : ℕ →₀ ℤ) n
    simp
  have hs := h.shift x
  rw [zero_add] at hs
  obtain ⟨z, hz, hD⟩ := mem_closure_iff_nhds.mp (hd (a + x)) _ (stable hs.ne.symm)
  exact ⟨z, hD, (hz.2 n).mpr hs⟩

/-- Every dense subspace contains a copy of the label space if all
points other than the root are isolated. -/
theorem dense_embedding (ho : ∀ x : X, x ≠ r → IsOpen {x})
    {D : Set (Group e)} (hd : Dense D) : ∃ f : X → D, IsEmbedding f := by
  classical
  obtain ⟨x, hx⟩ := hd.nonempty
  choose a ha hs using dense_step hd x
  let f (u : X) : D := if h : u = r then ⟨x, hx⟩ else
    ⟨a (e.symm ⟨u, h⟩), ha _⟩
  have hr : (f r).val = x := by simp [f]
  have he (u : X) (h : u ≠ r) :
      Step x (f u).val (e.symm ⟨u, h⟩) := by
    simp only [f, h, dite_false]
    exact hs _
  refine ⟨f, Function.LeftInverse.isEmbedding (f := label x ∘ Subtype.val)
    ?_ ((label_continuous x).comp continuous_subtypeVal) ?_⟩
  · intro u
    by_cases h : u = r
    · subst u
      change label x (f r).val = r
      rw [hr, label_self]
    change label x (f u).val = u
    rw [(he u h).label_eq, e.apply_symm_apply]
  refine IsInducing.subtypeVal.continuous_iff.mpr (continuous_iff_continuousAt.mpr fun u ↦ ?_)
  by_cases h : u = r
  · subst u
    refine tendsto_def.mpr fun V hv ↦ ?_
    rw [Function.comp_apply, hr] at hv
    obtain ⟨U, hu, hsub⟩ := basic_inside hv
    refine mem_of_superset hu fun y hy ↦ hsub ?_
    by_cases hy' : y = r
    · subst y
      exact .inl hr
    exact .inr ⟨_, by rw [e.apply_symm_apply]; exact hy, he y hy'⟩
  refine tendsto_def.mpr fun V hv ↦ ?_
  exact mem_of_superset ((ho u h).mem_nhds rfl)
    (singleton_subset_iff.mpr (show (f u).val ∈ V from mem_of_mem_nhds hv))

end Leading

end TopologyByExample.Alpha
