/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Theorems.Sapirovskii.Converse

/-!
# A formulation of TBE-OP-0562 by Cantor cube images

For compact Hausdorff spaces without nontrivial convergent sequences, ask whether
a closed subspace mapping onto an uncountable Cantor cube guarantees a closed
subspace mapping onto the Cantor cube of weight continuum. This statement about
all such compacta is equivalent to Šapirovskiĭ's trilemma.

To express the maps in the language of sets, record the traces of ambient open
sets on the closed domain. Each trace is clopen and the traces realize every
membership pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set TopologicalSpace Topology Sapirovskii
open PearlTopologyProceedings1

variable {X : Type} [TopologicalSpace X]

/-- The opens in `D` restrict on one closed subset of `X` to clopens which
realize every pattern. Their indicator functions give a map onto `2^D`. -/
def CubeFamily (D : Set (Set X)) : Prop :=
  (∀ U ∈ D, IsOpen U) ∧ ∃ K : Set X, IsClosed K ∧
    (∀ U ∈ D, ∃ V : Set X, IsOpen V ∧ ∀ x ∈ K, x ∈ V ↔ x ∉ U) ∧
    ∀ A ⊆ D, ∃ x ∈ K, ∀ U ∈ D, x ∈ U ↔ U ∈ A

/-- A cube family gives a continuous surjection onto the corresponding cube. -/
theorem CubeFamily.surjection {D : Set (Set X)} (h : CubeFamily D) :
    ∃ K : Set X, IsClosed K ∧ ∃ f : K → D → Bool, Continuous f ∧ Surjective f := by
  classical
  obtain ⟨ho, K, hK, hcl, hp⟩ := h
  let f : K → D → Bool := fun x U ↦ decide (x.val ∈ U.val)
  refine ⟨K, hK, f, continuous_pi fun U ↦ ?_, fun b ↦ ?_⟩
  · apply continuous_discrete_rng.mpr
    intro i
    cases i
    · obtain ⟨V, hV, hmem⟩ := hcl U U.property
      refine isOpen_induced_iff.mpr ⟨V, hV, ?_⟩
      ext x
      simp [f, hmem x x.property]
    · refine isOpen_induced_iff.mpr ⟨U.val, ho U U.property, ?_⟩
      ext x
      simp [f]
  · let A := {U : Set X | ∃ hU : U ∈ D, b ⟨U, hU⟩ = true}
    obtain ⟨x, hx, hmem⟩ := hp A (fun _ ⟨hU, _⟩ ↦ hU)
    refine ⟨⟨x, hx⟩, funext fun U ↦ ?_⟩
    apply Bool.eq_iff_iff.mpr
    simp [f, hmem U U.property, A, U.property]

/-- Each coordinate of a surjection from a closed subspace to a cube can be
represented by an ambient open. Distinct coordinates require distinct opens. -/
theorem cubeFamily_of_surjection {ι : Type} {K : Set X} (hK : IsClosed K)
    {f : K → ι → Bool} (hf : Continuous f) (hs : Surjective f) :
    ∃ D : Set (Set X), CubeFamily D ∧ #D = #ι := by
  classical
  have hop (i : ι) (b : Bool) : IsOpen {x : K | f x i = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage ((continuous_apply i).comp hf)
  choose U ho hU using fun i ↦ isOpen_induced_iff.mp (hop i true)
  have hu (i : ι) (x : K) : x.val ∈ U i ↔ f x i = true :=
    Set.ext_iff.mp (hU i) x
  have hi : Injective U := by
    intro i j he
    obtain ⟨x, hx⟩ := hs fun k ↦ decide (i = k)
    have hxi : x.val ∈ U i := (hu i x).mpr (by simp [hx])
    have hxj := (hu j x).mp (he ▸ hxi)
    simpa [hx] using hxj
  refine ⟨range U, ⟨?_, K, hK, ?_, ?_⟩, lift_inj.mp (mk_range_eq_of_injective hi)⟩
  · rintro _ ⟨i, rfl⟩
    exact ho i
  · rintro _ ⟨i, rfl⟩
    obtain ⟨V, hV, hmem⟩ := isOpen_induced_iff.mp (hop i false)
    refine ⟨V, hV, fun x hx ↦ ?_⟩
    have hv : x ∈ V ↔ f ⟨x, hx⟩ i = false := Set.ext_iff.mp hmem ⟨x, hx⟩
    exact hv.trans (by simpa using not_congr (hu i ⟨x, hx⟩).symm)
  · intro A _
    obtain ⟨x, hx⟩ := hs fun i ↦ decide (U i ∈ A)
    refine ⟨x, x.property, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact (hu i x).trans (by simp [hx])

/-- A closed subspace mapping onto a cube carries a dyadic system in the ambient space. -/
private theorem dyadic_of_surjection {ι : Type} {K : Set X} (hK : IsClosed K)
    {f : K → ι → Bool} (hf : Continuous f) (hs : Surjective f) :
    ∃ A B : ι → Set X, IsDyadicSystem A B := by
  classical
  let C : Bool → ι → Set X := fun b i ↦ Subtype.val '' {x : K | f x i = b}
  have hc (b : Bool) (i : ι) : IsClosed (C b i) :=
    hK.isClosedEmbedding_subtypeVal.isClosedMap _
      (isClosed_eq ((continuous_apply i).comp hf) continuous_const)
  refine ⟨C true, C false, hc true, hc false, fun i ↦ disjoint_left.mpr ?_,
    fun F G hdisj ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := Subtype.val_injective he
    exact Bool.false_ne_true ((Eq.symm hy).trans hx)
  · obtain ⟨x, hx⟩ := hs fun i ↦ decide (i ∈ F)
    refine ⟨x, mem_iInter₂.mpr fun i hi ↦ ⟨x, ?_, rfl⟩,
      mem_iInter₂.mpr fun i hi ↦ ⟨x, ?_, rfl⟩⟩
    · simp [hx, hi]
    · simp [hx, Finset.disjoint_right.mp hdisj hi]

/-- The closed-subspace cube image of weight continuum supplied by a copy of `βℕ`. -/
theorem exists_isClosed_cube_of_containsBetaNat [CompactSpace X] [T2Space X]
    (h : ContainsBetaNat X) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → unitInterval → Bool, Continuous φ ∧ Surjective φ := by
  let := ContinuumCube.separableSpace
  obtain ⟨f, hf⟩ := exists_dense_seq ContinuumCube
  have hcont := continuous_ultrafilter_extend f
  have hd : DenseRange (Ultrafilter.extend f) :=
    DenseRange.of_comp (g := pure) (by rwa [ultrafilter_extend_extends])
  have hs : Surjective (Ultrafilter.extend f) :=
    range_eq_univ.mp ((isCompact_range hcont).isClosed.closure_eq.symm.trans hd.closure_eq)
  obtain ⟨Y, hY, φ, hφ, hsurj⟩ := exists_isClosed_surjective_of_surjective_cube hcont hs
  obtain ⟨e, he⟩ := h.out
  have : Infinite unitInterval := aleph0_le_mk_iff.mp (mk_unitInterval.symm ▸ aleph0_le_continuum)
  obtain ⟨g, hg, hg'⟩ := exists_continuous_surjective_cube_of_isClosedEmbedding
    ((he.continuous.isClosedEmbedding he.injective).comp hY.isClosedEmbedding_subtypeVal) hφ hsurj
  exact exists_isClosed_surjective_of_surjective_cube hg hg'

/-- Some nonempty closed part of `βℕ` has π-character at least continuum everywhere. -/
theorem exists_isClosed_continuum_le_topPiCharacterAt :
    ∃ K : Set (Ultrafilter ℕ), IsClosed K ∧ K.Nonempty ∧ ∀ p : K, 𝔠 ≤ topPiCharacterAt K p := by
  obtain ⟨Y, hY, φ, hφ, hs⟩ := exists_isClosed_cube_of_containsBetaNat
    (X := Ultrafilter ℕ) ⟨id, IsEmbedding.id⟩
  have hι : ℵ₀ < #unitInterval := mk_unitInterval.symm ▸ aleph0_lt_continuum
  simpa only [mk_unitInterval] using
    exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hι hY hφ hs

/-- A cube family of size at least continuum detects `βℕ`. -/
theorem containsBetaNat_iff_cubeFamily [CompactSpace X] [T2Space X] :
    ContainsBetaNat X ↔ ∃ D : Set (Set X), CubeFamily D ∧ 𝔠 ≤ #D := by
  constructor
  · intro h
    obtain ⟨K, hK, f, hf, hs⟩ := exists_isClosed_cube_of_containsBetaNat h
    obtain ⟨D, hD, hd⟩ := cubeFamily_of_surjection hK hf hs
    exact ⟨D, hD, (hd.trans mk_unitInterval).ge⟩
  · rintro ⟨D, hD, hd⟩
    obtain ⟨K, hK, f, hf, hs⟩ := hD.surjection
    obtain ⟨A, B, hAB⟩ := dyadic_of_surjection hK hf hs
    obtain ⟨g, hg⟩ := hAB.exists_isClosedEmbedding_ultrafilter_of_continuum_le hd
    exact ⟨g, hg.isEmbedding⟩

/-- The trilemma in terms of closed subspaces mapping onto Cantor cubes. -/
theorem iff_cubeFamilies :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq ↔
      ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        ¬ HasNontrivialConvergentSequence X →
        (∃ D : Set (Set X), CubeFamily D ∧ ¬ D.Countable) →
        ∃ D : Set (Set X), CubeFamily D ∧ 𝔠 ≤ #D := by
  constructor
  · rintro h X _ _ _ hn ⟨D, hD, hd⟩
    have hcard : ℵ₀ < #D := lt_of_not_ge (fun hle ↦ hd (le_aleph0_iff_set_countable.mp hle))
    obtain ⟨K, hK, f, hf, hs⟩ := hD.surjection
    obtain ⟨F, hF, ⟨p, hp⟩, hπ⟩ :=
      exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hcard hK hf hs
    have hi : Infinite F := by
      refine ⟨fun hfin ↦ ?_⟩
      have := hfin
      have hc : topPiCharacterAt F ⟨p, hp⟩ ≤ ℵ₀ :=
        topPiCharacterAt_le_aleph0_iff.mpr ⟨_, isLocalPiBase_nonempty_open _, to_countable _⟩
      exact hcard.not_ge ((hπ _).trans hc)
    have hc := isCompact_iff_compactSpace.mp hF.isCompact
    rcases h F hi hc inferInstance with ⟨⟨g, hg⟩⟩ | ⟨x, hx⟩ | ⟨⟨u, x, hu, ht⟩⟩
    · exact containsBetaNat_iff_cubeFamily.mp ⟨_, IsEmbedding.subtypeVal.comp hg⟩
    · exact (hcard.not_ge ((hπ x).trans hx)).elim
    · exact (hn ⟨⟨Subtype.val ∘ u, x.val, Subtype.val_injective.comp hu,
        (continuous_subtypeVal.tendsto x).comp ht⟩⟩).elim
  · intro h X _ _ hc ht
    by_cases hseq : HasNontrivialConvergentSequence X
    · exact Or.inr (Or.inr hseq)
    by_cases hπ : ∃ x : X, topPiCharacterAt X x ≤ ℵ₀
    · exact Or.inr (Or.inl hπ)
    obtain ⟨K, hK, f, hf, hs⟩ :=
      exists_isClosed_surjective_cantorCube_omegaOne (X := X) (not_exists.mp hπ)
    obtain ⟨D, hD, hd⟩ := cubeFamily_of_surjection hK hf hs
    refine Or.inl (containsBetaNat_iff_cubeFamily.mpr (h X hc ht hseq ⟨D, hD, ?_⟩))
    rw [← le_aleph0_iff_set_countable, hd, not_le]
    exact aleph0_lt_mk_iff.mpr inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
