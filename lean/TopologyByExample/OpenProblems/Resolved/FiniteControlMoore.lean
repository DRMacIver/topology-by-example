/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresSeparate
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.Submetrizable

/-!
# Finite control, normal Moore spaces and manifolds

Finite control turns normality into collectionwise normality in first countable
spaces. Bing's metrization theorem applies to Moore spaces. For the reflection
question it suffices to pad a pair of closed sets with empty sets to obtain a
family of cardinality exactly ℵ₁.

The theorem that finite control makes normal first countable spaces collectionwise normal, and
its consistency relative to a supercompact cardinal, are due to Deklan Webster's modules
`ProductMeasuresSeparate` and `ProductMeasuresConsistency`. They formalise a theorem of
P. J. Nyikos, *A provisional solution to the normal Moore space problem*, Proc. Amer. Math. Soc.
78 (1980), 429–435, with Cohen reals in place of the product measure extension axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open EncyclopediaAndHandbook Opit1SetTheoretic SetTheoreticFlagship

/-- Under finite control a normal Moore space is metrizable. -/
theorem metrizable (h : Principle) {X : Type} [TopologicalSpace X]
    (hm : IsMooreSpace X) [NormalSpace X] : MetrizableSpace X := by
  obtain ⟨_, ht, G, ho, hr⟩ := hm
  have : FirstCountableTopology X := by
    refine ⟨fun x ↦ ?_⟩
    choose U hu hx using fun n ↦ mem_sUnion.mp ((ho n).2.symm ▸ mem_univ x)
    have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) U := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
      · obtain ⟨V, hv, hv', hxv⟩ := mem_nhds_iff.mp hs
        obtain ⟨n, hn⟩ := hr x V hv' hxv
        exact ⟨n, trivial, fun _ hy ↦ hv (hn ⟨_, ⟨hu n, hx n⟩, hy⟩)⟩
      rintro ⟨n, -, hn⟩
      exact mem_of_superset (((ho n).1 _ (hu n)).mem_nhds (hx n)) hn
    exact HasCountableBasis.isCountablyGenerated ⟨hb, to_countable _⟩
  have : CollectionwiseNormalSpace X := by
    refine ⟨fun S hs hd ↦ ?_⟩
    obtain ⟨U, hu, hp⟩ := isCollectionwiseNormal h S (fun s ↦ s.val)
      (fun s ↦ hs _ s.property) hd
    exact ⟨U, fun s ↦ (hu s).1, fun s ↦ (hu s).2, hp⟩
  refine metrizableSpace_of_collectionwiseNormal_development
    ⟨G, fun n ↦ (ho n).1, fun n ↦ (ho n).2, ?_⟩
  intro x V hv hx
  obtain ⟨n, hn⟩ := hr x V hv hx
  exact ⟨n, fun U hu hx _ hy ↦ hn ⟨U, ⟨hu, hx⟩, hy⟩⟩

/-- TBE-OP-0380. Submetrizability follows from metrizability. -/
theorem op0380 (h : Principle) : ReedNormalMooreSubmetrizable := by
  intro X _ hm hn
  have := metrizable h hm
  infer_instance

/-- TBE-OP-0953. No bound on cardinality is needed. -/
theorem op0953 (h : Principle) : NormalMooreSizeCMetrizable :=
  fun _ _ _ hm _ ↦ metrizable h hm

/-- TBE-OP-2965. Use the diagonal embedding into the metrizable square. -/
theorem op2965 (h : Principle) : ReedSquareNormalMooreSubmetrizable := by
  intro X _ hm hn
  have := metrizable h hm
  have hd : IsEmbedding (fun x : X ↦ (x, x)) :=
    IsEmbedding.of_leftInverse (f := Prod.fst) (fun _ ↦ rfl)
      continuous_fst (continuous_id.prodMk continuous_id)
  have := hd.metrizableSpace
  infer_instance

/-- TBE-OP-2116. The hypothesis for ℵ₁ indices already implies normality. -/
theorem op2116 (h : Principle) : TallAlephOneCwnMooreMetrizable := by
  classical
  intro X _ hm hc
  have : NormalSpace X := by
    refine ⟨fun A B ha hb hd ↦ ?_⟩
    obtain ⟨i, j, hij⟩ := exists_pair_ne OmegaOne
    let F (k : OmegaOne) := if k = i then A else if k = j then B else ∅
    have hf (k) : IsClosed (F k) := by
      unfold F
      split_ifs <;> first | assumption | exact isClosed_empty
    have casesF {k : OmegaOne} {y : X} (hy : y ∈ F k) :
        (k = i ∧ y ∈ A) ∨ (k = j ∧ y ∈ B) := by
      unfold F at hy
      split_ifs at hy with h1 h2
      · exact .inl ⟨h1, hy⟩
      · exact .inr ⟨h2, hy⟩
      · exact (notMem_empty _ hy).elim
    have ht : OpenProblems.IsDiscreteFamily F := by
      intro x
      by_cases hx : x ∈ A
      · refine ⟨Bᶜ, hb.isOpen_compl, hd.subset_compl_right hx, ?_⟩
        rintro p q ⟨y, hy, hyp⟩ ⟨z, hz, hzq⟩
        exact ((casesF hyp).resolve_right fun h ↦ hy h.2).1.trans
          ((casesF hzq).resolve_right fun h ↦ hz h.2).1.symm
      refine ⟨Aᶜ, ha.isOpen_compl, hx, ?_⟩
      rintro p q ⟨y, hy, hyp⟩ ⟨z, hz, hzq⟩
      exact ((casesF hyp).resolve_left fun h ↦ hy h.2).1.trans
        ((casesF hzq).resolve_left fun h ↦ hz h.2).1.symm
    have he : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    obtain ⟨U, hu, hp⟩ := hc _ F he hf ht
    exact ⟨U i, U j, (hu i).1, (hu j).1, by simpa [F] using (hu i).2,
      by simpa [F, hij.symm] using (hu j).2, hp hij⟩
  exact metrizable h hm

/-- TBE-OP-0730. The Euclidean charts give first countability. -/
theorem op0730 (h : Principle) : EveryNormalManifoldCollectionwiseNormal := by
  intro n _ X _ hm hn
  have : FirstCountableTopology X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, ho, hx, ⟨e⟩⟩ := hm.2 x
    have : FirstCountableTopology U := e.isEmbedding.firstCountableTopology
    rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq (⟨x, hx⟩ : U)]
    infer_instance
  exact isCollectionwiseNormal h

/-- TBE-OP-2966. A σ-disjoint base is point-countable. -/
theorem op2966 (h : Principle) : ¬ TallNormalSigmaDisjointBaseNonCwn := by
  rintro ⟨X, _, hn, _, ⟨B, hd, hb⟩, hc⟩
  have : FirstCountableTopology X := by
    refine ⟨fun x ↦ HasCountableBasis.isCountablyGenerated
      ⟨hb.nhds_hasBasis (a := x), ?_⟩⟩
    have hs (n) : {U ∈ B n | x ∈ U}.Subsingleton :=
      fun _ hu _ hv ↦ by_contra fun hne ↦
        disjoint_left.mp (hd n hu.1 hv.1 hne) hu.2 hv.2
    refine (countable_iUnion fun n ↦ (hs n).countable).mono ?_
    rintro U ⟨hu, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, hn, hx⟩
  exact hc (isCollectionwiseNormal h)

/-- TBE-OP-4254. The example required for the second conjunct cannot exist. -/
theorem op4254 (h : Principle) : ¬ TallNormalFirstCountableWeaklyCwnNotCwn := by
  rintro ⟨-, X, _, _, hn, hf, hc⟩
  exact hc (isCollectionwiseNormal h)

end TopologyByExample.OpenProblems.Resolved.FiniteControl
