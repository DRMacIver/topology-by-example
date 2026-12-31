/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakQuotient
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CountableDispersionSet
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# Coherent spaces with a countable dispersion set

Two limits in a coherent T₁ space produce a cofinite subspace.
Every such subspace has an open patch in its closure lying in any
dispersion set. Tests above that patch, together with the tests above
the original point, suffice for countable cs*-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

open CoherentTotallyDisconnected

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y]

omit [T1Space Y] in
private theorem compact_insert {y : Y} {T : Set Y} (hc : Alpha.Converges y T) :
    IsCompact (insert y T) := by
  have ht : Tendsto (Subtype.val : T → Y) cofinite (𝓝 y) := by
    intro U hu
    exact mem_cofinite.mpr (((hc U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  simpa only [Subtype.range_coe] using ht.isCompact_insert_range_of_cofinite

private theorem cofinite_of_two_limits [CoherentSpace Y]
    {x y : Y} (hne : x ≠ y) {T : Set Y} (hi : T.Infinite)
    (hx : Alpha.Converges x T) (hy : Alpha.Converges y T) :
    ∃ M ⊆ T, M.Infinite ∧ ∀ U : Set Y, IsOpen U → (M ∩ U).Nonempty → (M \ U).Finite := by
  have compact (S : Set Y) (hs : S ⊆ T) : IsCompact S := by
    have h (z : Y) (hz : Alpha.Converges z T) : IsCompact (insert z S) :=
      compact_insert (fun U hu ↦ (hz U hu).subset (sdiff_subset_sdiff_left hs))
    have hi := CoherentSpace.isCompact_inter _ _ (h x hx) (isSaturated_of_t1 _)
      (h y hy) (isSaturated_of_t1 _)
    have he : insert x S ∩ insert y S = S := by
      ext z
      simp only [mem_inter_iff, mem_insert_iff]
      exact ⟨fun h ↦ h.1.elim (fun hx ↦ h.2.resolve_left (fun hy ↦ hne (hx.symm.trans hy))) id,
        fun hz ↦ ⟨.inr hz, .inr hz⟩⟩
    rwa [he] at hi
  have : NoetherianSpace T := noetherianSpace_iff_isCompact.mpr fun S ↦ by
    rw [Subtype.isCompact_iff]
    exact compact _ (Subtype.coe_image_subset T S)
  exact InfiniteNoetherianSubset.exists_cofinite_subset T hi

private theorem patch {E M : Set Y} (he : IsTotallyDisconnected Eᶜ) (hi : M.Infinite)
    (hc : ∀ U : Set Y, IsOpen U → (M ∩ U).Nonempty → (M \ U).Finite) :
    ∃ V : Set Y, IsOpen V ∧ (M ∩ V).Nonempty ∧ closure M ∩ V ⊆ E := by
  by_contra! hn
  let C := closure M \ E
  have hit (V : Set Y) (hv : IsOpen V) (hV : (M ∩ V).Nonempty) :
      (C ∩ V).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (hn V hv hV)
    exact ⟨y, ⟨hy.1, hy'⟩, hy.2⟩
  have pc : IsPreconnected C := by
    rintro U V hu hv _ ⟨u, huc, hu'⟩ ⟨v, hvc, hv'⟩
    obtain ⟨a, hau, ha⟩ := mem_closure_iff.mp huc.1 _ hu hu'
    obtain ⟨b, hbv, hb⟩ := mem_closure_iff.mp hvc.1 _ hv hv'
    apply hit _ (hu.inter hv)
    obtain ⟨z, hz, hz'⟩ := (hi.sdiff ((hc U hu ⟨a, ha, hau⟩).union
      (hc V hv ⟨b, hb, hbv⟩))).nonempty
    exact ⟨z, hz, by_contra fun h ↦ hz' (.inl ⟨hz, h⟩),
      by_contra fun h ↦ hz' (.inr ⟨hz, h⟩)⟩
  have hf : C.Finite := (he C (fun _ h ↦ h.2) pc).finite
  obtain ⟨z, hz, hn⟩ := (hi.sdiff hf).nonempty
  obtain ⟨w, hw, hn'⟩ := hit _ hf.isClosed.isOpen_compl ⟨z, hz, hn⟩
  exact hn' hw

section Tests

variable {ι : Type*} {q : ι → Y} {D : ι → ℕ → Set Y}
  (ha : ∀ i, Antitone (D i))
  (ho : ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U)

include ha ho in
private theorem test_in_patch {E M U : Set Y} (he : IsTotallyDisconnected Eᶜ)
    (hi : M.Infinite) (hc : ∀ W : Set Y, IsOpen W → (M ∩ W).Nonempty → (M \ W).Finite)
    (hu : IsOpen U) (hs : M ⊆ U) :
    ∃ i, q i ∈ E ∧ q i ∈ U ∧ ∀ k, (D i k ∩ M).Infinite := by
  obtain ⟨V, hv, ⟨a, haM, haV⟩, sub⟩ := patch he hi hc
  let T := M \ {a}
  let W := (U ∩ V) ∩ Tᶜ
  have hw : ¬IsOpen W := by
    intro h
    have hw' : a ∈ W := ⟨⟨hs haM, haV⟩, fun e ↦ e.2 rfl⟩
    exact (hi.sdiff (finite_singleton a))
      ((hc W h ⟨a, haM, hw'⟩).subset fun _ h ↦ ⟨h.1, fun z ↦ z.2 h⟩)
  rw [ho] at hw
  push Not at hw
  obtain ⟨i, hiW, hbad⟩ := hw
  obtain ⟨m, hm⟩ := (ho _).mp (hu.inter hv) i hiW.1
  have hit (k) : (D i k ∩ T).Nonempty := by
    by_contra hn
    exact hbad (max m k) fun z hz ↦ ⟨hm (ha i (le_max_left ..) hz),
      fun h ↦ hn ⟨z, ha i (le_max_right ..) hz, h⟩⟩
  have hcl : q i ∈ closure M := by
    refine mem_closure_iff.mpr fun P hp hip ↦ ?_
    obtain ⟨k, hk⟩ := (ho _).mp hp i hip
    obtain ⟨z, hz, hzM⟩ := hit k
    exact ⟨z, hk hz, hzM.1⟩
  exact ⟨i, sub ⟨hcl, hiW.1.2⟩, hiW.1.1, fun k ↦
    (infinite_hits ha ho hiW.2 hit k).mono (inter_subset_inter Subset.rfl sdiff_subset)⟩

include ha ho in
private theorem test_of_coherent [CoherentSpace Y] {E U : Set Y}
    (he : IsTotallyDisconnected Eᶜ) (hu : IsOpen U) {y : Y} (hy : y ∈ U)
    {S : Set Y} (hi : S.Infinite) (hs : Alpha.Converges y S) :
    ∃ i, q i ∈ insert y E ∧ q i ∈ U ∧ ∀ k, (D i k ∩ S).Infinite := by
  let T := (S ∩ U) \ {y}
  have hsub : T ⊆ S := fun _ ht ↦ ht.1.1
  have ht : T.Infinite := by
    have hsu : (S ∩ U).Infinite := by
      apply (hi.sdiff (hs U (hu.mem_nhds hy))).mono
      intro z h
      refine ⟨h.1, ?_⟩
      exact by_contra fun hn ↦ h.2 ⟨h.1, hn⟩
    exact hsu.sdiff (finite_singleton y)
  have hcy : Alpha.Converges y T :=
    fun V hv ↦ (hs V hv).subset (sdiff_subset_sdiff_left hsub)
  by_cases h : ∃ i, q i = y ∧ ∀ k, (D i k ∩ T).Nonempty
  · obtain ⟨i, he, hit⟩ := h
    refine ⟨i, .inl he, he.symm ▸ hy, fun k ↦ ?_⟩
    exact (infinite_hits (i := i) (S := T) ha ho (fun hn ↦ hn.2 he) hit k).mono
      (inter_subset_inter Subset.rfl hsub)
  push Not at h
  obtain ⟨z, -, hne, -, B, hB, hb, hcz⟩ :=
    WeakLimits.extra_limit ha ho ht hcy (fun h ↦ h.2 rfl)
      (fun i e ↦ (h i e).imp fun _ hh ↦ disjoint_iff_inter_eq_empty.mpr hh)
      finite_empty (notMem_empty _) hu hy
  obtain ⟨M, hm, hin, hc⟩ := cofinite_of_two_limits hne hb hcz
    (fun V hv ↦ (hcy V hv).subset (sdiff_subset_sdiff_left hB))
  have hmT := hm.trans hB
  obtain ⟨i, he, hiU, heach⟩ := test_in_patch ha ho he hin hc hu (fun _ h ↦ (hmT h).1.2)
  exact ⟨i, .inr he, hiU, fun k ↦ (heach k).mono
    (inter_subset_inter Subset.rfl (hmT.trans hsub))⟩

end Tests

/-- Countably many tests over a dispersion set, in addition to those
over the point, suffice for countable cs*-character. -/
theorem csStar_coherent [CoherentSpace Y] [HasCountableDispersionSet Y]
    {q : X → Y} (h : IsQuotientMap q) [Weak X] (hf : ∀ y, (q ⁻¹' {y}).Countable) :
    Alpha.CountableCsStar Y := by
  obtain ⟨D, -, ha, ho⟩ := image_test h
  obtain ⟨E, hc, he⟩ := HasCountableDispersionSet.exists_set (X := Y)
  intro y
  have cnt : (q ⁻¹' insert y E).Countable := by
    refine ((hc.insert y).biUnion fun z _ ↦ hf z).mono fun i hi ↦ ?_
    exact mem_iUnion₂.mpr ⟨q i, hi, rfl⟩
  refine ⟨⋃ i ∈ q ⁻¹' insert y E, range (D i), cnt.biUnion fun i _ ↦ countable_range _,
    fun U hu hy S hi hs ↦ ?_⟩
  obtain ⟨i, hi, hiU, hhit⟩ := test_of_coherent ha ho he hu hy hi hs
  obtain ⟨k, hk⟩ := (ho _).mp hu i hiU
  exact ⟨D i k, mem_iUnion₂.mpr ⟨i, hi, mem_range_self _⟩, hk, hhit k⟩

end TopologyByExample.RadialMore.Weak
