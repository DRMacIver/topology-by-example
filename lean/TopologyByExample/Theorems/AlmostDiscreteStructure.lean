/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CompactOpenShifts
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# The structure of almost discrete spaces

An almost discrete space is given by the neighbourhood filter of its only point `p` that is not
isolated. Every neighbourhood of `p` is open and closed. The intersection of these neighbourhoods is
itself a neighbourhood exactly if the space is Alexandrov.

## Main statements

* `AlmostDiscreteSpace.alexandrovDiscrete_of_openComponents`,
  `AlmostDiscreteSpace.alexandrovDiscrete_of_basicallyDisconnected`,
  `AlmostDiscreteSpace.alexandrovDiscrete_of_cozeroComplemented`: conditions under which an almost
  discrete space is Alexandrov.
* `AlmostDiscreteSpace.locallyCompactSpace`: weak local compactness implies local compactness.
* `AlmostDiscreteSpace.compactOpenHomeoGroup_of_compact`,
  `AlmostDiscreteSpace.compactOpenHomeoGroup_of_alexandrov`: the homeomorphism group is topological
  in the compact-open topology if the space is compact or Alexandrov.
* `AlmostDiscreteSpace.compactSpace_of_compactOpen`: the converse for first countable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.AlmostDiscreteSpace

universe u

variable {X : Type u} [TopologicalSpace X] {p : X}

private theorem isOpen_of_notMem (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) {S : Set X}
    (h : p ∉ S) : IsOpen S := by
  rw [← biUnion_of_singleton S]
  exact isOpen_biUnion fun x hx ↦ hi x fun e ↦ h (e ▸ hx)

private theorem isOpen_of_mem_nhds (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) {S : Set X}
    (h : S ∈ 𝓝 p) : IsOpen S := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  by_cases hp : x = p
  · exact hp ▸ h
  · exact mem_of_superset ((hi x hp).mem_nhds rfl) (singleton_subset_iff.mpr hx)

private theorem isClopen_of_mem_nhds (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) {S : Set X}
    (h : S ∈ 𝓝 p) : IsClopen S :=
  ⟨isOpen_compl_iff.mp (isOpen_of_notMem hi fun hn ↦ hn (mem_of_mem_nhds h)),
    isOpen_of_mem_nhds hi h⟩

private theorem isClopen_singleton (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) {x : X}
    (hx : x ∉ (𝓝 p).ker) : IsClopen ({x} : Set X) := by
  obtain ⟨U, hU, hxU⟩ : ∃ U ∈ 𝓝 p, x ∉ U := by simpa [Filter.ker] using hx
  rw [← isClopen_compl_iff]
  exact isClopen_of_mem_nhds hi (mem_of_superset hU fun y hy h ↦ hxU (h ▸ hy))

private theorem mem_ker : p ∈ (𝓝 p).ker := by
  rw [Filter.mem_ker]
  exact fun U hU ↦ mem_of_mem_nhds hU

/-- An almost discrete space is Alexandrov if its nonisolated point has a least neighbourhood. -/
private theorem alexandrovDiscrete (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    (h : (𝓝 p).ker ∈ 𝓝 p) : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  by_cases hp : p ∈ ⋂₀ S
  · refine isOpen_of_mem_nhds hi (mem_of_superset h fun x hx U hU ↦ ?_)
    exact Filter.mem_ker.mp hx U ((hS U hU).mem_nhds (hp U hU))
  · exact isOpen_of_notMem hi hp

private theorem ker_mem [AlexandrovDiscrete X] (p : X) : (𝓝 p).ker ∈ 𝓝 p := by
  have : (𝓝 p).ker = nhdsKer {p} := by simp [nhdsKer]
  rw [this]
  exact isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl)

/-- An almost discrete space is Alexandrov if and only if its nonisolated point has a least
neighbourhood. -/
theorem alexandrovDiscrete_iff [AlmostDiscreteSpace X] (hp : ¬ IsOpen ({p} : Set X)) :
    AlexandrovDiscrete X ↔ (𝓝 p).ker ∈ 𝓝 p := by
  obtain ⟨q, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain rfl : p = q := by_contra fun h ↦ hp (hi p h)
  exact ⟨fun _ ↦ ker_mem p, alexandrovDiscrete hi⟩

/-- An almost discrete space with open components is Alexandrov. -/
theorem alexandrovDiscrete_of_openComponents [AlmostDiscreteSpace X]
    (h : LocalHomotopy.OpenComponents X) : AlexandrovDiscrete X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine alexandrovDiscrete hi (mem_of_superset ((LocalHomotopy.components_iff.mp h p).mem_nhds
    mem_connectedComponent) fun x hx ↦ Filter.mem_ker.mpr fun U hU ↦ ?_)
  exact isPreconnected_connectedComponent.subset_isClopen (isClopen_of_mem_nhds hi hU)
    ⟨p, mem_connectedComponent, mem_of_mem_nhds hU⟩ hx

private theorem isCozero_of_isClopen {U : Set X} (h : IsClopen U) : IsCozero U := by
  classical
  refine ⟨U.indicator (fun _ ↦ 1), h.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

private theorem isCozero_compl_ker [FirstCountableTopology X]
    (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : IsCozero (𝓝 p).kerᶜ := by
  obtain ⟨U, hU⟩ := (𝓝 p).exists_antitone_basis
  have he : (𝓝 p).kerᶜ = ⋃₀ range fun n ↦ (U n)ᶜ := by
    rw [hU.toHasBasis.ker, sUnion_range]
    simp [compl_iInter]
  rw [he]
  refine isCozero_sUnion (countable_range _) ?_
  rintro _ ⟨n, rfl⟩
  exact isCozero_of_isClopen (isClopen_of_mem_nhds hi (hU.toHasBasis.mem_of_mem trivial)).compl

private theorem exists_twin (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (h : ¬ T1Space X) :
    ∃ k ∈ (𝓝 p).ker, k ≠ p := by
  by_contra! hk
  refine h ⟨fun x ↦ ?_⟩
  by_cases hx : x = p
  · rw [hx, ← isOpen_compl_iff]
    exact isOpen_of_notMem hi (by simp)
  · exact (isClopen_singleton hi fun hm ↦ hx (hk x hm)).isClosed

/-- A first countable basically disconnected almost discrete space that is not `T₁` is
Alexandrov. -/
theorem alexandrovDiscrete_of_basicallyDisconnected [AlmostDiscreteSpace X]
    [FirstCountableTopology X] [BasicallyDisconnectedSpace X] (h : ¬ T1Space X) :
    AlexandrovDiscrete X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨k, hk, hkp⟩ := exists_twin hi h
  have ho := BasicallyDisconnectedSpace.out _ (isCozero_compl_ker (X := X) hi)
  have hkc : k ∉ closure (𝓝 p).kerᶜ := fun hc ↦ by
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp hc {k} (hi k hkp) rfl
    exact hy hk
  by_cases hp : p ∈ closure (𝓝 p).kerᶜ
  · exact (hkc (Filter.mem_ker.mp hk _ (ho.mem_nhds hp))).elim
  · refine alexandrovDiscrete hi (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hp) ?_)
    exact compl_subset_comm.mp subset_closure

/-- A first countable cozero complemented almost discrete space that is not `T₁` is
Alexandrov. -/
theorem alexandrovDiscrete_of_cozeroComplemented [AlmostDiscreteSpace X]
    [FirstCountableTopology X] [CozeroComplementedSpace X] (h : ¬ T1Space X) :
    AlexandrovDiscrete X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨k, hk, hkp⟩ := exists_twin hi h
  obtain ⟨V, ⟨f, hf, hfV⟩, hd, hD⟩ :=
    CozeroComplementedSpace.out _ (isCozero_compl_ker (X := X) hi)
  have hV (x : X) : x ∈ V ↔ f x ≠ 0 := by
    have := Set.ext_iff.mp hfV x
    simp only [mem_preimage, mem_singleton_iff, mem_compl_iff] at this
    tauto
  obtain ⟨y, rfl, hy⟩ := hD.inter_open_nonempty {k} (hi k hkp) ⟨k, rfl⟩
  have hkV := hy.resolve_left fun h ↦ h hk
  have hs : y ⤳ p := specializes_iff_pure.mpr <| by
    rw [Filter.pure_le_iff]
    exact Filter.mem_ker.mp hk
  have hpV : p ∈ V := by
    rw [hV, ← (hs.map hf).eq]
    exact (hV _).mp hkV
  have hVo : IsOpen V := by
    have : V = f ⁻¹' {0}ᶜ := by ext x; simp [hV]
    exact this ▸ isOpen_compl_singleton.preimage hf
  refine alexandrovDiscrete hi (mem_of_superset (hVo.mem_nhds hpV) fun x hx ↦ ?_)
  by_contra hn
  exact hd.le_bot ⟨hn, hx⟩

/-- A weakly locally compact almost discrete space is locally compact. -/
theorem locallyCompactSpace [AlmostDiscreteSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine ⟨fun x U hU ↦ ?_⟩
  by_cases hx : x = p
  · subst hx
    obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
    exact ⟨K ∩ U, inter_mem hKx hU, inter_subset_right,
      hK.inter_right (isClopen_of_mem_nhds hi hU).isClosed⟩
  · exact ⟨{x}, (hi x hx).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hU),
      isCompact_singleton⟩

private theorem finite_of_isCompact (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) {K : Set X}
    (hK : IsCompact K) (hp : p ∉ K) : K.Finite := by
  obtain ⟨t, ht⟩ := hK.elim_nhds_subcover' (fun x _ ↦ {x})
    fun x hx ↦ (hi x fun e ↦ hp (e ▸ hx)).mem_nhds rfl
  exact (t.finite_toSet.biUnion fun x _ ↦ finite_singleton _).subset ht

private theorem apply_eq (hp : ¬ IsOpen ({p} : Set X)) (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    (f : X ≃ₜ X) : f p = p := by
  by_contra h
  have := (hi _ h).preimage f.continuous
  rw [← image_singleton, f.injective.preimage_image] at this
  exact hp this

/-- Suppose that for every homeomorphism mapping a compact set into an open set, the values at
finitely many points suffice for another homeomorphism to do the same. Then the homeomorphism group
is topological in the compact-open topology. -/
theorem compactOpenHomeoGroup_of_finite [AlmostDiscreteSpace X]
    (H : ∀ (g : X ≃ₜ X) (K U : Set X), IsCompact K → IsOpen U → MapsTo g K U →
      ∃ F : Set X, F.Finite ∧ ∀ f : X ≃ₜ X, (∀ x ∈ F, f x = g x) → MapsTo f K U) :
    CompactOpenHomeoGroup X := by
  obtain ⟨p, hp, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hev (g : X ≃ₜ X) (x : X) : ∀ᶠ f in 𝓝 g, f x = g x := by
    by_cases hx : x = p
    · exact .of_forall fun f ↦ by rw [hx, apply_eq hp hi, apply_eq hp hi]
    have hgx : g x ≠ p := fun h ↦ hx (g.injective (h.trans (apply_eq hp hi g).symm))
    have h : Tendsto (fun f : X ≃ₜ X ↦ (⟨f, f.continuous⟩ : C(X, X))) (𝓝 g)
        (𝓝 ⟨g, g.continuous⟩) :=
      continuous_induced_dom.tendsto g
    filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp h {x} isCompact_singleton {g x}
      (hi _ hgx) (by simp [MapsTo])] with f hf
    exact hf rfl
  have hnhds {Y : Type u} {l : Filter Y} {φ : Y → X ≃ₜ X} {g : X ≃ₜ X}
      (h : ∀ x, ∀ᶠ y in l, φ y x = g x) : Tendsto φ l (𝓝 g) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    obtain ⟨F, hF, hFf⟩ := H g K U hK hU hKU
    filter_upwards [(hF.eventually_all).mpr fun x _ ↦ h x] with y hy
    exact hFf (φ y) hy
  constructor
  · refine continuous_iff_continuousAt.mpr fun ⟨f, g⟩ ↦ hnhds fun x ↦ ?_
    filter_upwards [(continuous_fst.tendsto (f, g)).eventually (hev f x),
      (continuous_snd.tendsto (f, g)).eventually (hev g (f x))] with q h1 h2
    exact (congrArg q.2 h1).trans h2
  · refine continuous_iff_continuousAt.mpr fun f ↦ hnhds fun x ↦ ?_
    filter_upwards [hev f (f.symm x)] with g hg
    rw [Homeomorph.symm_apply_eq, hg, Homeomorph.apply_symm_apply]

/-- The homeomorphism group of a compact almost discrete space is topological in the compact-open
topology. -/
theorem compactOpenHomeoGroup_of_compact [AlmostDiscreteSpace X] [CompactSpace X] :
    CompactOpenHomeoGroup X := by
  obtain ⟨p, hp, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine compactOpenHomeoGroup_of_finite fun g K U hK hU hg ↦ ?_
  by_cases hpK : p ∈ K
  · have hpU : p ∈ U := apply_eq hp hi g ▸ hg hpK
    have hf : Uᶜ.Finite := finite_of_isCompact hi hU.isClosed_compl.isCompact fun h ↦ h hpU
    refine ⟨g ⁻¹' Uᶜ, hf.preimage g.injective.injOn, fun f h x hx ↦ by_contra fun hn ↦ ?_⟩
    have h1 := h (g.symm (f x)) (by rwa [mem_preimage, Homeomorph.apply_symm_apply])
    rw [Homeomorph.apply_symm_apply] at h1
    refine hn ?_
    rw [← g.apply_symm_apply (f x), f.injective h1]
    exact hg hx
  · exact ⟨K, finite_of_isCompact hi hK hpK, fun f h x hx ↦ (h x hx).symm ▸ hg hx⟩

/-- The homeomorphism group of an almost discrete Alexandrov space is topological in the
compact-open topology. -/
theorem compactOpenHomeoGroup_of_alexandrov [AlmostDiscreteSpace X] [AlexandrovDiscrete X] :
    CompactOpenHomeoGroup X := by
  obtain ⟨p, hp, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine compactOpenHomeoGroup_of_finite fun g K U hK hU hg ↦ ?_
  have hk := isOpen_of_mem_nhds hi (ker_mem p)
  by_cases hpK : p ∈ K
  · refine ⟨K \ (𝓝 p).ker, finite_of_isCompact hi (hK.diff hk) fun h ↦ h.2 mem_ker,
      fun f h x hx ↦ ?_⟩
    by_cases hxk : x ∈ (𝓝 p).ker
    · have hpU : p ∈ U := apply_eq hp hi g ▸ hg hpK
      have : f ⁻¹' U ∈ 𝓝 p :=
        f.continuous.continuousAt.preimage_mem_nhds (by rw [apply_eq hp hi]; exact hU.mem_nhds hpU)
      exact Filter.mem_ker.mp hxk _ this
    · exact (h x ⟨hx, hxk⟩).symm ▸ hg hx
  · exact ⟨K, finite_of_isCompact hi hK hpK, fun f h x hx ↦ (h x hx).symm ▸ hg hx⟩

/-- If the homeomorphism group of a first countable almost discrete space is topological in the
compact-open topology, then the space is compact or Alexandrov. -/
theorem compactSpace_of_compactOpen [AlmostDiscreteSpace X] [FirstCountableTopology X]
    [CompactOpenHomeoGroup X] (h : ¬ AlexandrovDiscrete X) : CompactSpace X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  by_contra hc
  obtain ⟨O, hO, hOf⟩ : ∃ O ∈ 𝓝 p, Oᶜ.Infinite := by
    by_contra! hO
    refine hc ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun f _ ↦ ?_⟩
    by_cases hf : ↑f ≤ 𝓝 p
    · exact ⟨p, trivial, hf⟩
    · obtain ⟨U, hU, hUf⟩ := Filter.not_le.mp hf
      obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem (hO U hU)
        (Ultrafilter.compl_mem_iff_notMem.mpr hUf)
      exact ⟨x, trivial, hx ▸ pure_le_nhds x⟩
  have hcl : p ∈ closure (𝓝 p).kerᶜ := by
    by_contra hn
    exact h (alexandrovDiscrete hi (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hn)
      (compl_subset_comm.mp subset_closure)))
  obtain ⟨u, hu, hup⟩ := mem_closure_iff_seq_limit.mp hcl
  have hfib (x : X) (hx : x ∉ (𝓝 p).ker) : {n | u n = x}.Finite := by
    have := hup.eventually ((isClopen_singleton hi hx).compl.isOpen.mem_nhds
      fun h ↦ hx (h ▸ mem_ker))
    rw [← Nat.cofinite_eq_atTop] at this
    simpa using this
  have hr : (range u).Infinite := fun hfin ↦ by
    refine infinite_univ (α := ℕ) ((hfin.biUnion fun x hx ↦ hfib x ?_).subset
      fun n _ ↦ mem_iUnion₂.mpr ⟨u n, ⟨n, rfl⟩, rfl⟩)
    obtain ⟨n, rfl⟩ := hx
    exact hu n
  let y := hr.natEmbedding
  let e := hOf.natEmbedding
  have hyi : Function.Injective fun n ↦ (y n : X) := Subtype.val_injective.comp y.injective
  have hei : Function.Injective fun n ↦ (e n : X) := Subtype.val_injective.comp e.injective
  have hyk (n : ℕ) : (y n : X) ∉ (𝓝 p).ker := by
    obtain ⟨m, hm⟩ := (y n).property
    exact hm ▸ hu m
  have hek (n : ℕ) : (e n : X) ∉ (𝓝 p).ker := fun h ↦ (e n).property (Filter.mem_ker.mp h O hO)
  refine CompactOpenShifts.not_compactOpenHomeoGroup_of_isClopen hyi hei
    (fun n ↦ isClopen_singleton hi (hyk n)) (fun n ↦ isClopen_singleton hi (hek n)) (p := p)
    (fun U hU ↦ ?_) (fun x hx ↦ ⟨{x}, (hi x hx).mem_nhds rfl, ?_⟩) (fun x ↦ ?_) inferInstance
  · rw [mem_map, ← Nat.cofinite_eq_atTop, mem_cofinite]
    have h1 := hup.eventually hU
    rw [← Nat.cofinite_eq_atTop] at h1
    refine ((h1 : {n | ¬ u n ∈ U}.Finite).image u |>.preimage hyi.injOn).subset fun n hn ↦ ?_
    obtain ⟨m, hm⟩ := (y n).property
    exact ⟨m, fun h ↦ hn (show (y n : X) ∈ U from hm ▸ h), hm⟩
  · rw [← Nat.cofinite_eq_atTop]
    exact ((finite_singleton x).preimage hyi.injOn).eventually_cofinite_notMem
  · by_cases hx : x = p
    · exact ⟨O, hx ▸ hO, finite_empty.subset fun n hn ↦ (e n).property hn⟩
    · exact ⟨{x}, (hi x hx).mem_nhds rfl, (finite_singleton x).preimage hei.injOn⟩

end TopologyByExample.AlmostDiscreteSpace
