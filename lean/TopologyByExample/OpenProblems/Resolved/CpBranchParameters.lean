/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBranchColors

/-!
# Lindelöf images with finitely many branch parameters

In a Polish space of parameters a branch of the prescribed colour must
satisfy an additional Fσ requirement. The map of interest need be continuous
only while such branches are held fixed. A remaining closed set, after the
ordinary interiors have been covered, lies in countably many fibres. On
each fibre we can freeze another branch and induct.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.CpBranches

/-- A parameter is admissible if each branch of its prescribed colour passes
the corresponding countable union of closed tests. -/
@[expose] def Valid {P ι : Type} (c : Branch → ℕ) (v : ι → P → Branch)
    (k : ι → ℕ) (E : ι → ℕ → Set P) (p : P) : Prop :=
  ∀ i, c (v i p) = k i → ∃ m, p ∈ E i m

/-- The image of all admissible parameters is Lindelöf. -/
theorem parameters {P ι Z : Type} [TopologicalSpace P] [PolishSpace P] [Finite ι]
    [TopologicalSpace Z] {c : Branch → ℕ} (hc : Good c)
    (v : ι → P → Branch) (hv : ∀ i, Continuous (v i)) (k : ι → ℕ)
    (E : ι → ℕ → Set P) (hE : ∀ i m, IsClosed (E i m)) (φ : P → Z)
    (hφ : ∀ p, ContinuousWithinAt φ {q | ∀ i, c (v i p) = k i → v i q = v i p} p) :
    IsLindelof (φ '' {p | Valid c v k E p}) := by
  classical
  let := Fintype.ofFinite ι
  let V := {p | Valid c v k E p}
  suffices main : ∀ (J : Finset ι) (K : Set P), IsClosed K →
      (∀ i ∉ J, ∀ p ∈ K, ∀ q ∈ K, v i p = v i q) →
      (∀ i ∉ J, ∀ p ∈ K, c (v i p) = k i → ∃ m, p ∈ E i m) →
      IsLindelof (φ '' (K ∩ V)) by
    simpa only [univ_inter, V] using main Finset.univ univ isClosed_univ
      (by simp) (by simp)
  intro J
  induction J using Finset.strongInductionOn with
  | _ J ih =>
    intro K hK hfix hadm
    rw [isLindelof_iff_countable_subcover]
    intro α U hu hcov
    let W := fun a ↦ interior ((K ∩ V)ᶜ ∪ φ ⁻¹' U a)
    let O := ⋃ a, W a
    have ho : IsOpen O := isOpen_iUnion fun _ ↦ isOpen_interior
    obtain ⟨S, hs, he⟩ := isOpen_iUnion_countable W fun _ ↦ isOpen_interior
    have bad (p : P) (hp : p ∈ K \ O) : ∃ i : J, c (v i.val p) = k i.val := by
      by_contra! hn
      have hvp : p ∈ V := by
        intro i hi
        by_cases h : i ∈ J
        · exact (hn ⟨i, h⟩ hi).elim
        exact hadm i h p hp.1 hi
      obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov (mem_image_of_mem _ ⟨hp.1, hvp⟩))
      have hh : ContinuousWithinAt φ (K ∩ V) p := (hφ p).mono fun q hq i hi ↦
        hfix i (fun h ↦ hn ⟨i, h⟩ hi) q hq.1 p hp.1
      have hh' : φ ⁻¹' U a ∈ 𝓝[K ∩ V] p := hh.preimage_mem_nhdsWithin ((hu a).mem_nhds ha)
      refine hp.2 (mem_iUnion.mpr ⟨a, mem_interior_iff_mem_nhds.mpr ?_⟩)
      filter_upwards [mem_nhdsWithin_iff_eventually.mp hh'] with q hq
      exact or_iff_not_imp_left.mpr fun h ↦ hq (not_not.mp h)
    obtain ⟨T, ht, hT⟩ := fibres hc (fun i : J ↦ v i.val) (fun i ↦ hv i.val)
      (fun i ↦ k i.val) (hK.sdiff ho) bad
    let L (i : J) (b : Branch) (m : ℕ) :=
      K ∩ (v i.val ⁻¹' {b}) ∩ (if c b = k i.val then E i.val m else univ)
    have hL (i : J) (b : Branch) (m : ℕ) : IsLindelof (φ '' (L i b m ∩ V)) := by
      apply ih (J.erase i.val) (Finset.erase_ssubset i.property)
      · exact (hK.inter (isClosed_singleton.preimage (hv i.val))).inter
          (by split_ifs <;> first | exact hE _ _ | exact isClosed_univ)
      · intro j hj p hp q hq
        by_cases h : j = i.val
        · subst j
          exact (show v i.val p = b from hp.1.2).trans (show v i.val q = b from hq.1.2).symm
        exact hfix j (fun h' ↦ hj (Finset.mem_erase.mpr ⟨h, h'⟩)) p hp.1.1 q hq.1.1
      · intro j hj p hp hc'
        by_cases h : j = i.val
        · subst j
          rw [show v i.val p = b from hp.1.2] at hc'
          exact ⟨m, by simpa only [hc', ↓reduceIte] using hp.2⟩
        exact hadm j (fun h' ↦ hj (Finset.mem_erase.mpr ⟨h, h'⟩)) p hp.1.1 hc'
    have hrest : IsLindelof (⋃ i : J, ⋃ b ∈ T i, ⋃ m, φ '' (L i b m ∩ V)) :=
      isLindelof_iUnion fun i ↦ (ht i).isLindelof_biUnion fun b _ ↦
        isLindelof_iUnion (hL i b)
    obtain ⟨R, hr, hR⟩ := hrest.elim_countable_subcover U hu (by
      intro z hz
      obtain ⟨i, hz⟩ := mem_iUnion.mp hz
      obtain ⟨b, _, hz⟩ := mem_iUnion₂.mp hz
      obtain ⟨m, p, hp, rfl⟩ := mem_iUnion.mp hz
      exact hcov (mem_image_of_mem _ ⟨hp.1.1.1, hp.2⟩))
    refine ⟨S ∪ R, hs.union hr, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    by_cases h : p ∈ O
    · obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp (show p ∈ ⋃ a ∈ S, W a from he.symm ▸ h)
      exact mem_iUnion₂.mpr ⟨a, .inl ha, (interior_subset hpa).resolve_left (not_not.mpr hp)⟩
    · obtain ⟨i, hi⟩ := hT p ⟨hp.1, h⟩
      obtain ⟨m, hm⟩ : ∃ m, p ∈ L i (v i.val p) m := by
        by_cases h' : c (v i.val p) = k i.val
        · obtain ⟨m, hm⟩ := hp.2 i.val h'
          exact ⟨m, ⟨hp.1, rfl⟩, by simpa only [h', ↓reduceIte] using hm⟩
        exact ⟨0, ⟨hp.1, rfl⟩, by simp [h']⟩
      obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp (hR (mem_iUnion.mpr
        ⟨i, mem_iUnion₂.mpr ⟨_, hi, mem_iUnion.mpr ⟨m, _, ⟨hm, hp.2⟩, rfl⟩⟩⟩))
      exact mem_iUnion₂.mpr ⟨a, .inr ha, hpa⟩

end TopologyByExample.OpenProblems.Resolved.CpBranches
