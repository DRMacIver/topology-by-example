/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# Sequences among private leaves

A sequence of projections converging to a missing point of the projection
lifts through arbitrary choices: by T₁ it eventually avoids each of the
finitely many exceptional projections. At the point's own row, an infinite
set already supplies a convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem nhds_base (x : X) :
    𝓝 (base x) = comap proj (𝓝 x) ⊓ (pure (base x) ⊔ cofinite) := by
  refine le_antisymm (le_inf (map_le_iff_le_comap.mp (continuous_proj.tendsto (base x))) ?_) ?_
  · intro U hu
    have ho : IsOpen U := isClosed_compl_iff.mp (show Uᶜ.Finite from hu.2).isClosed
    exact ho.mem_nhds hu.1
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨S, F, hs, hxS, hf, hsub⟩ := ho x hx
  have h₁ : expand S ∈ comap proj (𝓝 x) := ⟨S, hs.mem_nhds hxS, Subset.rfl⟩
  have h₂ : (leaf '' F)ᶜ ∈ pure (base x) ⊔ cofinite :=
    ⟨by simp, (hf.image leaf).compl_mem_cofinite⟩
  exact mem_of_superset (inter_mem_inf h₁ h₂) (hsub.trans hv)

/-- Countable sets of leaves allow a countable choice of finite exceptions. -/
theorem firstCountable_iff [Countable X] : FirstCountableTopology (FiniteLeafExtension X) ↔
    FirstCountableTopology X := by
  refine ⟨fun _ ↦ embedding.isInducing.firstCountableTopology, fun _ ↦ ⟨?_⟩⟩
  rintro (x | p)
  · obtain ⟨g, hg⟩ := Countable.exists_injective_nat (FiniteLeafExtension X)
    rw [nhds_base, ← hg.comap_cofinite_eq, Nat.cofinite_eq_atTop]
    infer_instance
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (clopen_leaf p).isOpen]
  infer_instance

private theorem lift_seq {A : Set (FiniteLeafExtension X)} {x : X} {u : ℕ → X}
    (hu : ∀ n, u n ∈ proj '' A) (hne : ∀ n, u n ≠ x) (ht : Tendsto u atTop (𝓝 x)) :
    base x ∈ seqClosure A := by
  choose v hv he using (show ∀ n, ∃ z ∈ A, proj z = u n from hu)
  have hc : Tendsto v atTop cofinite := by
    apply le_cofinite_iff_eventually_ne.mpr
    intro z
    have hm : ∀ᶠ n in atTop, u n ≠ proj z := by
      by_cases e : x = proj z
      · exact Eventually.of_forall fun n ↦ e ▸ hne n
      exact ht.eventually_ne e
    change ∀ᶠ n in atTop, v n ≠ z
    exact hm.mono fun n hn e ↦ hn ((he n).symm.trans (congrArg proj e))
  refine ⟨v, hv, ?_⟩
  rw [nhds_base, tendsto_inf]
  refine ⟨tendsto_comap_iff.mpr ?_, hc.mono_right le_sup_right⟩
  rwa [show proj ∘ v = u from funext he]

omit [T1Space X] in
private theorem projected_closure {A : Set (FiniteLeafExtension X)} {x : X}
    (hx : base x ∈ closure A) (hn : base x ∉ seqClosure A) :
    x ∈ closure (proj '' A \ {x}) := by
  have hm : ∀ᶠ n in atTop, leaf (x, n) ∉ A := by
    by_contra h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, leaf (x, n) ∈ A from h)
    exact hn ⟨_, he, (tendsto_leaf tendsto_const_nhds).comp hφ.tendsto_atTop⟩
  rw [← Nat.cofinite_eq_atTop] at hm
  have hf : {n | leaf (x, n) ∈ A}.Finite := by simpa [eventually_cofinite] using hm
  refine mem_closure_iff.mpr fun S hs hxS ↦ ?_
  obtain ⟨z, hz, ha⟩ := mem_closure_iff.mp hx _ (open_basic hs (hf.image fun n ↦ (x, n)))
    (base_mem.mpr hxS)
  refine ⟨proj z, hz.1, mem_image_of_mem _ ha, ?_⟩
  change proj z ≠ x
  rintro rfl
  rcases z with y | ⟨y, n⟩
  · exact hn (subset_seqClosure ha)
  exact hz.2 (mem_image_of_mem _ ⟨n, ha, rfl⟩)

/-- Fréchet–Urysohnness is preserved and reflected over a T₁ base. -/
theorem frechet_iff : FrechetUrysohnSpace (FiniteLeafExtension X) ↔
    FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ embedding.isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  rintro A (x | p) hx
  · by_contra hn
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (projected_closure hx hn)
    exact hn (lift_seq (fun n ↦ (hu n).1) (fun n ↦ (hu n).2) ht)
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (clopen_leaf p).isOpen rfl
  exact subset_seqClosure hm

/-- Sequentiality is preserved and reflected over a T₁ base. -/
theorem sequential_iff : SequentialSpace (FiniteLeafExtension X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ PointExtension.sequential_closed embedding, fun _ ↦ ⟨?_⟩⟩
  intro A ha
  apply isClosed_of_closure_subset
  rintro (x | p) hx
  · by_contra hn
    have hseq {z} (hz : z ∈ seqClosure A) : z ∈ A := by
      obtain ⟨_, hu, ht⟩ := hz
      exact ha hu ht
    have hc : IsSeqClosed (proj '' A \ {x}) := by
      intro u y hu ht
      by_contra hy
      have hm : base y ∈ A := hseq (lift_seq (fun n ↦ (hu n).1)
        (fun n he ↦ hy (he ▸ hu n)) ht)
      exact hy ⟨mem_image_of_mem proj hm, fun he ↦ hn ((show y = x from he) ▸ hm)⟩
    exact (hc.isClosed.closure_subset (projected_closure hx (mt hseq hn))).2 rfl
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (clopen_leaf p).isOpen rfl
  exact hm

/-- Coherence forces uniqueness of sequential limits on a T₁ base. -/
theorem uniqueLimits_of_coherent [CoherentSpace (FiniteLeafExtension X)] :
    UniqueSequentialLimitsSpace X := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hn
  let v := fun n ↦ leaf (u n, n)
  have hc := CoherentSpace.isCompact_inter _ _ (tendsto_leaf ha).isCompact_insert_range
    (SmythPowerdomain.isSaturated_of_t1Space _) (tendsto_leaf hb).isCompact_insert_range
    (SmythPowerdomain.isSaturated_of_t1Space _)
  have he : insert (base a) (range v) ∩ insert (base b) (range v) = range v := by
    refine Subset.antisymm ?_ (subset_inter (subset_insert _ _) (subset_insert _ _))
    rintro z ⟨(rfl | hz), (hz' | hz')⟩
    · exact (hn (base.inj hz')).elim
    · exact hz'
    · exact hz
    exact hz
  have hk : IsCompact (range v) := he ▸ hc
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun n ↦ {v n})
    (fun n ↦ (clopen_leaf _).isOpen) (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, rfl⟩)
  obtain ⟨n, hn'⟩ := F.exists_nat_subset_range
  obtain ⟨m, hm, heq⟩ := mem_iUnion₂.mp (hf (mem_range_self n))
  exact (ne_of_lt (Finset.mem_range.mp (hn' hm))) (congrArg Prod.snd (leaf.inj heq)).symm

end TopologyByExample.FiniteLeafExtension
