/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.CodeTools
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Convergence

/-!
# Preserving embeddings into sequence spaces

Over a coded subspace of the base we can record the active labels discretely.
Write each support there as a countable union of clopen sets. On each of
these sets read the entire label as a single symbol, using a dummy symbol
off the set. Along with codes for the base point and the ordinary labels
these observations recover the topology of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

private theorem tendsto_code {X I D : Type} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] {e : X → ℕ → D} (he : IsEmbedding e) {f : I → X}
    {l : Filter I} {x : X} (h : ∀ n, ∀ᶠ i in l, e (f i) n = e x n) :
    Tendsto f l (𝓝 x) := by
  apply he.isInducing.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro n
  rw [nhds_discrete D, tendsto_pure]
  exact h n

namespace Supports

variable {X C : Type} [TopologicalSpace X] [TopologicalSpace C]
  [T1Space X] [T1Space C] (s : Supports X) (B : Set C)

/-- The full preimage of a coded subspace is coded as well. -/
theorem hasCode_preimage (hc : HasCode C) {S : Set X} (hs : HasCode ↥S) :
    HasCode ↥(s.base B ⁻¹' S) := by
  classical
  let T := s.base B ⁻¹' S
  let p (u : T) : S := ⟨s.base B u.val, u.property⟩
  have hp : Continuous p := ((s.continuous_base B).comp continuous_subtypeVal).subtype_mk _
  let z (n : ℕ) (u : T) := s.label B n u.val
  have hz (n : ℕ) : Continuous (z n) := (s.continuous_label B n).comp continuous_subtypeVal
  choose G hG hU using fun n ↦ exists_gates hs ((s.op n).preimage
    (continuous_subtypeVal (p := fun x ↦ x ∈ S)))
  obtain ⟨D, _, _, e, he⟩ := hs
  obtain ⟨E, _, _, g, hg⟩ := hc
  let a (n k : ℕ) (u : T) : Option C := if p u ∈ G n k then some (z n u) else none
  have ha (n k : ℕ) (u : T) : ∀ᶠ v in 𝓝 u, a n k v = a n k u := by
    by_cases h : p u ∈ G n k
    · have hu : s.base B u.val ∈ s.U n := (hU n (p u)).mpr ⟨k, h⟩
      have hnb : z n u ∉ B := (u.val.property.1 n).1 hu
      have ht := (s.sheet_clopen B n hnb).isOpen.preimage
        (show Continuous (Subtype.val : T → s.model B) from continuous_subtypeVal)
      filter_upwards [((hG n k).isOpen.preimage hp).mem_nhds h, ht.mem_nhds ⟨hu, rfl⟩] with v hv hv'
      have heq : z n v = z n u := hv'.2
      rw [show a n k v = some (z n v) from ite_eq_left hv, heq]
      exact (ite_eq_left h).symm
    · filter_upwards [((hG n k).isClosed.isOpen_compl.preimage hp).mem_nhds h] with v hv
      exact (ite_eq_right hv).trans (ite_eq_right h).symm
  let obs : ℕ ⊕ (ℕ × ℕ) ⊕ (ℕ × ℕ) → T → D ⊕ E ⊕ Option C
    | .inl i, u => .inl (e (p u) i)
    | .inr (.inl (n, i)), u => .inr (.inl (g (z n u) i))
    | .inr (.inr (n, k)), u => .inr (.inr (a n k u))
  refine hasCode_of_detects obs ?_ ?_
  · intro i d
    apply isOpen_iff_mem_nhds.mpr
    intro u hu
    change obs i u = d at hu
    subst d
    rcases i with i | ⟨n, i⟩ | ⟨n, k⟩
    · have h := ((continuous_apply i).comp (he.continuous.comp hp)).tendsto u
      rw [nhds_discrete D, tendsto_pure] at h
      exact h.mono fun _ hv ↦ congrArg Sum.inl hv
    · have h := ((continuous_apply i).comp (hg.continuous.comp (hz n))).tendsto u
      rw [nhds_discrete E, tendsto_pure] at h
      exact h.mono fun _ hv ↦ congrArg (fun t ↦ Sum.inr (Sum.inl t)) hv
    · exact (ha n k u).mono fun _ hv ↦ congrArg (fun t ↦ Sum.inr (Sum.inr t)) hv
  · intro l u h
    have hbase : Tendsto p l (𝓝 (p u)) :=
      tendsto_code he fun i ↦ (h (.inl i)).mono fun _ hv ↦ Sum.inl.inj hv
    change Tendsto id l (𝓝 u)
    refine tendsto_subtype_rng.mpr (s.tendsto_model B
      (continuous_subtypeVal.continuousAt.tendsto.comp hbase) ?_ ?_)
    · intro n
      exact tendsto_code hg fun i ↦ (h (.inr (.inl (n, i)))).mono fun _ hv ↦
        Sum.inl.inj (Sum.inr.inj hv)
    · intro n hu
      obtain ⟨k, hk⟩ := (hU n (p u)).mp hu
      filter_upwards [h (.inr (.inr (n, k))), hbase.eventually ((hG n k).isOpen.eventually_mem hk)]
        with v hv hv'
      have heq : a n k v = a n k u := Sum.inr.inj (Sum.inr.inj hv)
      change p v ∈ G n k at hv'
      exact Option.some.inj (by simpa only [a, ite_eq_left hk, ite_eq_left hv'] using heq :
        some (z n v) = some (z n u))

/-- Lifting preserves the finite cover by coded subspaces. -/
theorem codedCover (hc : HasCode C) (m : ℕ) (hx : CodedCover X m) :
    CodedCover ↥(s.model B) m := by
  obtain ⟨S, hcov, hs⟩ := hx
  exact ⟨fun i ↦ s.base B ⁻¹' S i, fun y ↦ hcov (s.base B y),
    fun i ↦ s.hasCode_preimage B hc (hs i)⟩

end Supports

end TopologyByExample.OpenProblems.DimensionGap
