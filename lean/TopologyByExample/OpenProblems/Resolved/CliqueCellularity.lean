/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.ScaleColouring
import TopologyByExample.Spaces.HomogeneousCellularity.Properties
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# The successor of the cellularity need not be a precaliber

We refute in ZFC that the successor of the cellularity is a precaliber of every space. Let `μ` be
the singular cardinal and `R` the graph on `μ⁺` of `ScaleColouring`. The space consists of the
finite cliques of `R`, where a set is open if it contains with each clique all larger ones, and of
`μ` isolated points. By the Δ-system lemma and the first property of `R`, among `μ⁺` finite cliques
there are always two whose union is a clique; so the cellularity is `μ`. The cliques containing the
point `α` form an open set `U α`, and a centred subfamily of size `μ⁺` of these sets would give a
clique of size `μ⁺`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.CliqueCellularity

open SuccLine DominatingScale

/-- The cardinal `μ`. -/
private noncomputable abbrev mu : Cardinal.{0} := limitCardinal

/-- The finite cliques of a graph. -/
private abbrev Clique (R : Line mu → Line mu → Prop) : Type :=
  {s : Finset (Line mu) // ∀ α ∈ s, ∀ β ∈ s, α ≠ β → R α β}

/-- Among `μ⁺` finite cliques there are two whose union is a clique. -/
private theorem exists_union {R : Line mu → Line mu → Prop} (hsym : ∀ α β, R α β → R β α)
    (hR : ∀ a : Line mu → Finset (Line mu), (∀ ξ, (a ξ).Nonempty) →
      (∀ ξ η, ξ ≠ η → Disjoint (a ξ) (a η)) → ∃ ξ η, ξ ≠ η ∧ ∀ α ∈ a ξ, ∀ β ∈ a η, R α β)
    (s : Line mu → Clique R) : ∃ ξ η, ξ ≠ η ∧ ∃ t : Clique R, s ξ ≤ t ∧ s η ≤ t := by
  classical
  have hμ : ℵ₀ ≤ mu := aleph0_le_limitCardinal
  obtain ⟨J, -, hJ, Δ, hΔ⟩ := HomogeneousCellularity.exists_delta_system
    (isRegular_succ hμ) (hμ.trans_lt (Order.lt_succ _)) (Set.univ : Set (Line mu))
    (fun ξ ↦ (s ξ).val) (by rw [mk_univ, mk_line])
  rw [← mk_line] at hJ
  obtain ⟨u⟩ := Cardinal.le_def _ _ |>.1 hJ
  have hu {ξ η} (h : ξ ≠ η) : (u ξ).val ≠ (u η).val := fun h' ↦ h (u.injective (Subtype.ext h'))
  have hΔ' {ξ η} (h : ξ ≠ η) := hΔ _ (u ξ).property _ (u η).property (hu h)
  have hsub (ξ) : Δ ⊆ (s (u ξ)).val := by
    obtain ⟨η, hη⟩ := exists_gt' hμ ξ
    rw [← hΔ' hη.ne]
    exact Finset.inter_subset_left
  by_cases hne : ∀ ξ, ((s (u ξ)).val \ Δ).Nonempty
  · obtain ⟨ξ, η, hξη, h⟩ := hR (fun ξ ↦ (s (u ξ)).val \ Δ) hne fun ξ η h ↦ by
      rw [Finset.disjoint_left]
      intro α hα hβ
      rw [Finset.mem_sdiff] at hα hβ
      exact hα.2 (hΔ' h ▸ Finset.mem_inter.2 ⟨hα.1, hβ.1⟩)
    refine ⟨u ξ, u η, hu hξη, ⟨(s (u ξ)).val ∪ (s (u η)).val, ?_⟩, Finset.subset_union_left,
      Finset.subset_union_right⟩
    have key : ∀ α ∈ (s (u ξ)).val, ∀ β ∈ (s (u η)).val, α ≠ β → R α β := by
      intro α hα β hβ hαβ
      by_cases h1 : α ∈ Δ
      · exact (s (u η)).property α (hsub η h1) β hβ hαβ
      by_cases h2 : β ∈ Δ
      · exact (s (u ξ)).property α hα β (hsub ξ h2) hαβ
      exact h α (Finset.mem_sdiff.2 ⟨hα, h1⟩) β (Finset.mem_sdiff.2 ⟨hβ, h2⟩)
    intro α hα β hβ hαβ
    rcases Finset.mem_union.1 hα with hα | hα <;> rcases Finset.mem_union.1 hβ with hβ | hβ
    · exact (s (u ξ)).property α hα β hβ hαβ
    · exact key α hα β hβ hαβ
    · exact hsym _ _ (key β hβ α hα hαβ.symm)
    · exact (s (u η)).property α hα β hβ hαβ
  · push Not at hne
    obtain ⟨ξ, hξ⟩ := hne
    obtain ⟨η, hη⟩ := exists_gt' hμ ξ
    refine ⟨u ξ, u η, hu hη.ne, s (u η), ?_, le_rfl⟩
    exact (Finset.sdiff_eq_empty_iff_subset.1 hξ).trans (hsub η)

/-- The successor of the cellularity is not always a precaliber. The answer to the question of
A. V. Arhangel'skii is thus negative in ZFC. -/
public theorem op2954 :
    ¬ PearlTopologyProceedings2.ArhangelskiiS15SuccCellularityAlwaysPrecaliber := by
  classical
  intro H
  obtain ⟨R, hsym, hR, hno⟩ := ScaleColouring.exists_graph
  have hμ : ℵ₀ ≤ mu := aleph0_le_limitCardinal
  let : TopologicalSpace (Clique R) := Topology.upperSet (Clique R)
  have hU : Topology.IsUpperSet (Clique R) := ⟨rfl⟩
  let : TopologicalSpace mu.out := ⊥
  have : DiscreteTopology mu.out := ⟨rfl⟩
  have hle (𝒰 : Set (Set (Clique R ⊕ mu.out))) (h1 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
      (h2 : 𝒰.PairwiseDisjoint id) : #𝒰 ≤ mu := by
    choose p hp using fun U : 𝒰 ↦ (h1 U.val U.property).2
    have hinj : Function.Injective p := by
      intro U V hUV
      refine Subtype.ext (h2.elim_set U.property V.property (p U) (hp U) (hUV ▸ hp V))
    have hA : #{U : 𝒰 | ∃ x, p U = Sum.inr x} ≤ mu := by
      have : ∀ U : {U : 𝒰 | ∃ x, p U = Sum.inr x}, ∃ x, p U.val = Sum.inr x := fun U ↦ U.property
      choose x hx using this
      refine (mk_le_of_injective (f := x) fun U V hUV ↦ ?_).trans (mk_out mu).le
      exact Subtype.ext (hinj ((hx U).trans ((congrArg _ hUV).trans (hx V).symm)))
    have hB : #{U : 𝒰 | ∃ s, p U = Sum.inl s} ≤ mu := by
      by_contra! hlt
      have h3 := Order.succ_le_of_lt hlt
      rw [← mk_line] at h3
      obtain ⟨e⟩ := Cardinal.le_def _ _ |>.1 h3
      choose s hs using fun ξ ↦ (e ξ).property
      obtain ⟨ξ, η, hξη, t, ht1, ht2⟩ := exists_union hsym hR s
      have h4 (ξ) (h : s ξ ≤ t) : Sum.inl t ∈ (e ξ).val.val := by
        have h5 : IsOpen (Sum.inl ⁻¹' (e ξ).val.val : Set (Clique R)) :=
          (h1 _ (e ξ).val.property).1.preimage continuous_inl
        exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 h5) h
          (show Sum.inl (s ξ) ∈ (e ξ).val.val from hs ξ ▸ hp _)
      have h6 := h2.elim_set (e ξ).val.property (e η).val.property _ (h4 ξ ht1) (h4 η ht2)
      exact hξη (e.injective (Subtype.ext (Subtype.ext h6)))
    have hAB : (Set.univ : Set 𝒰) ⊆
        {U : 𝒰 | ∃ x, p U = Sum.inr x} ∪ {U : 𝒰 | ∃ s, p U = Sum.inl s} := by
      intro U _
      rcases h : p U with s | x
      · exact Or.inr ⟨s, h⟩
      · exact Or.inl ⟨x, h⟩
    rw [← mk_univ]
    exact (mk_le_mk_of_subset hAB).trans ((mk_union_le _ _).trans (add_le_of_le hμ hA hB))
  have hcell : topCellularity (Clique R ⊕ mu.out) = mu := by
    refine le_antisymm (csSup_le' ?_) (le_csSup ⟨mu, ?_⟩ ⟨range fun x ↦ {Sum.inr x}, ?_, ?_, ?_⟩)
    · rintro _ ⟨𝒰, h1, h2, rfl⟩
      exact hle 𝒰 h1 h2
    · rintro _ ⟨𝒰, h1, h2, rfl⟩
      exact hle 𝒰 h1 h2
    · rintro _ ⟨x, rfl⟩
      refine ⟨?_, singleton_nonempty _⟩
      have h := isOpenMap_inr (X := Clique R) _ (isOpen_discrete ({x} : Set mu.out))
      rwa [image_singleton] at h
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
      refine disjoint_singleton.2 fun h ↦ hxy ?_
      simpa using h
    · rw [mk_range_eq _ fun x y h ↦ by simpa using h, mk_out]
  obtain ⟨S, hS, hcen⟩ := H (Clique R ⊕ mu.out) (Line mu) (by rw [hcell, max_eq_right hμ, mk_line])
    (fun α ↦ Sum.inl '' {s : Clique R | α ∈ s.val}) fun α ↦ by
      refine ⟨isOpenMap_inl _ (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 ?_), ?_⟩
      · intro s t hst hs
        exact hst hs
      · refine ⟨_, ⟨⟨{α}, ?_⟩, Finset.mem_singleton_self α, rfl⟩⟩
        intro β hβ γ hγ hne
        rw [Finset.mem_singleton] at hβ hγ
        exact absurd (hβ.trans hγ.symm) hne
  obtain ⟨e⟩ := Cardinal.eq.1 hS
  obtain ⟨ξ, η, hξη, h⟩ := hno (fun ξ ↦ (e.symm ξ).val)
    (Subtype.val_injective.comp e.symm.injective)
  obtain ⟨x, hx⟩ := hcen {(e.symm ξ).val, (e.symm η).val} (by simp)
  simp only [Finset.mem_insert, Finset.mem_singleton, iInter_iInter_eq_or_left,
    iInter_iInter_eq_left, mem_inter_iff] at hx
  obtain ⟨⟨s, hs, rfl⟩, ⟨s', hs', h'⟩⟩ := hx
  obtain rfl := Sum.inl_injective h'
  exact h (s'.property _ hs _ hs' fun h ↦ hξη (e.symm.injective (Subtype.ext h)))

end TopologyByExample.OpenProblems.Resolved.CliqueCellularity
