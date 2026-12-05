import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.28. Paracompactness is hereditary with respect to `F_σ`-subsets: if `X` is paracompact
and `M ⊆ X` is a countable union of closed subsets of `X`, then the subspace `M` is paracompact. -/
theorem isParacompact_of_isFsigma_subset {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (M : Set X) (hM : IsFsigma M) : IsParacompact ↥M := by
  -- Paracompact spaces are regular (Theorem 5.1.11 needs this).
  obtain ⟨hT2, hXP⟩ := hX
  have hPc : ParacompactSpace X := (isParacompact_iff.1 ⟨hT2, hXP⟩).2
  have hXreg : IsRegularSpace X := isRegularSpace_iff_t3Space.2 inferInstance
  have : T3Space X := isRegularSpace_iff_t3Space.1 hXreg
  have hMreg : IsRegularSpace ↥M := isRegularSpace_iff_t3Space.2 inferInstance
  obtain ⟨F, hFc, hMF⟩ := hM
  refine ((tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hMreg).out 1 2).2 ?_
  intro S A hA
  have hAc : ⋃ s, A s = univ := hA.1
  have hVex : ∀ s, ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = A s :=
    fun s => isOpen_induced_iff.1 (hA.2 s)
  choose V hVo hVA using hVex
  -- For each `i`, the open cover `{V_s} ∪ {X ∖ F_i}` of `X`.
  have hCcov : ∀ i : ℕ, IsOpenCover (fun o : Option S => o.elim (F i)ᶜ V) := by
    intro i
    refine ⟨?_, ?_⟩
    · refine eq_univ_of_forall fun x => ?_
      by_cases hx : x ∈ F i
      · have hxM : x ∈ M := by
          rw [hMF]
          exact mem_iUnion.2 ⟨i, hx⟩
        have h1 : (⟨x, hxM⟩ : ↥M) ∈ ⋃ s, A s := by
          rw [hAc]
          exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 h1
        refine mem_iUnion.2 ⟨some s, ?_⟩
        show x ∈ V s
        rw [← hVA s] at hs
        exact hs
      · exact mem_iUnion.2 ⟨none, hx⟩
    · intro o
      cases o with
      | none => exact (hFc i).isOpen_compl
      | some s => exact hVo s
  -- Locally finite open refinements `B i` of these covers in `X`.
  choose T B hBo hBR hBlf using fun i : ℕ => hXP (Option S) (fun o : Option S => o.elim (F i)ᶜ V)
    (hCcov i)
  refine ⟨(Σ i : ℕ, {t : T i // (B i t ∩ F i).Nonempty}),
    fun p => Subtype.val ⁻¹' B p.1 p.2.1, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the family covers `M`
    refine eq_univ_of_forall fun y => ?_
    have hy : (y : X) ∈ ⋃ n, F n := by
      rw [← hMF]
      exact y.2
    obtain ⟨i, hi⟩ := mem_iUnion.1 hy
    have hcov : (y : X) ∈ ⋃ t, B i t := by
      have hc : ⋃ t, B i t = univ := (hBo i).1
      rw [hc]
      exact mem_univ _
    obtain ⟨t, ht⟩ := mem_iUnion.1 hcov
    exact mem_iUnion.2 ⟨⟨i, ⟨t, y, ht, hi⟩⟩, ht⟩
  · intro p
    exact ((hBo p.1).2 p.2.1).preimage continuous_subtype_val
  · -- refinement of `{A_s}`
    intro p
    obtain ⟨o, ho⟩ := hBR p.1 p.2.1
    cases o with
    | none =>
      exfalso
      obtain ⟨y, hy1, hy2⟩ := p.2.2
      have h3 : y ∈ (F p.1)ᶜ := ho hy1
      exact h3 hy2
    | some s =>
      refine ⟨s, fun y hy => ?_⟩
      rw [← hVA s]
      exact ho hy
  · -- σ-locally finite: the pieces with a fixed first index form a locally finite subfamily
    refine ⟨fun n => {p | p.1 = n}, fun n => ?_, fun p => ⟨p.1, rfl⟩⟩
    intro y
    obtain ⟨U, hU, hfin⟩ := hBlf n (y : X)
    refine ⟨Subtype.val ⁻¹' U, ⟨hU.1.preimage continuous_subtype_val, hU.2⟩, ?_⟩
    have hT : Set.Finite {t : {t : T n // (B n t ∩ F n).Nonempty} | (U ∩ B n t.1).Nonempty} :=
      hfin.preimage Subtype.val_injective.injOn
    have hI := hT.image (fun t => (⟨n, t⟩ : Σ i : ℕ, {t : T i // (B i t ∩ F i).Nonempty}))
    refine (hI.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨⟨i, t⟩, hi⟩ ⟨z, hz1, hz2⟩
    have hin : i = n := hi
    subst hin
    exact ⟨t, ⟨z, hz1, hz2⟩, rfl⟩

end Engelking
