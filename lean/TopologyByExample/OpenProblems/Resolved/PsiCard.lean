/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Coding continuous functions on a Lindelöf Σ-space

Fix a family of continuous real functions separating the points of `X`.
Lindelöfness of the square shows that each continuous function depends
on a sequence of tests from this family. For each such sequence we
construct a countable set of sample points that distinguishes all the
functions depending on it. The key is to retain the separable metric
coordinate of a Lindelöf Σ-presentation alongside the tests. The resulting
map is proper, so equality on a dense set of samples implies equality
everywhere.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

open Set TopologicalSpace
open Cardinal hiding univ

variable {X I : Type} [TopologicalSpace X]

/-- The square of a Lindelöf Σ-space is Lindelöf. -/
public theorem square_lindelof (hX : IsLindelofSigmaSpace X) :
    LindelofSpace (X × X) := by
  obtain ⟨_, K, M, tK, tM, F, φ, hK, hT, hs, hm, hF, hφ, hsur⟩ := hX
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  let e := Homeomorph.prodProdProdComm K M K M
  have he := hF.isClosedEmbedding_subtypeVal
  have : LindelofSpace (F × F) := isLindelof_univ_iff.mp
    ((e.isClosedEmbedding.comp (he.prodMap he)).isLindelof_preimage isLindelof_univ)
  exact LindelofSpace.of_continuous_surjective (hφ.prodMap hφ) (hsur.prodMap hsur)

/-- The pairs distinguished by `f` form an Fσ in the square. -/
private theorem countable_tests [LindelofSpace (X × X)] [Nonempty I]
    (a : I → X → ℝ) (ha : ∀ i, Continuous (a i))
    (hs : ∀ x y, (∀ i, a i x = a i y) → x = y) (f : CpSpace X) :
    ∃ p : ℕ → I, ∀ x y, (fun n ↦ a (p n) x) = (fun n ↦ a (p n) y) → f.val x = f.val y := by
  have hG : IsGδ {z : X × X | f.val z.1 = f.val z.2} :=
    (isClosed_diagonal.isGδ.preimage (f.property.prodMap f.property) :)
  have hL : IsLindelof {z : X × X | f.val z.1 = f.val z.2}ᶜ := by
    obtain ⟨V, ho, he⟩ := hG.eq_iInter_nat
    rw [he, compl_iInter]
    exact isLindelof_iUnion fun n ↦ (ho n).isClosed_compl.isLindelof
  let U (i : I) := {z : X × X | a i z.1 ≠ a i z.2}
  have ho (i : I) : IsOpen (U i) :=
    isOpen_ne_fun ((ha i).comp continuous_fst) ((ha i).comp continuous_snd)
  have hc : {z : X × X | f.val z.1 = f.val z.2}ᶜ ⊆ ⋃ i, U i := by
    intro z hz
    by_contra hn
    exact hz (congrArg f.val (hs _ _ fun i ↦ by
      by_contra h
      exact hn (mem_iUnion.mpr ⟨i, h⟩)))
  obtain ⟨S, hS, hcov⟩ := hL.elim_countable_subcover U ho hc
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨p, hp⟩ := (hS.insert i).exists_eq_range (insert_nonempty _ _)
  refine ⟨p, fun x y he ↦ ?_⟩
  by_contra hn
  have hmem : (x, y) ∈ ⋃ j ∈ S, U j := hcov hn
  obtain ⟨j, hj, hne⟩ := mem_iUnion₂.mp hmem
  obtain ⟨n, rfl⟩ := show j ∈ range p by rw [← hp]; exact mem_insert_of_mem _ hj
  exact hne (congrFun he n)

/-- All functions constant on the fibres of one test map can be compared
on the same countable sample. -/
private theorem sample [Nonempty X] (hX : IsLindelofSigmaSpace X)
    (u : X → ℕ → ℝ) (hu : Continuous u) :
    ∃ d : ℕ → X, ∀ f g : CpSpace X,
      (∀ x y, u x = u y → f.val x = f.val y) →
      (∀ x y, u x = u y → g.val x = g.val y) →
      (∀ n, f.val (d n) = g.val (d n)) → f = g := by
  obtain ⟨_, K, M, tK, tM, F, φ, hK, hT, hs, hm, hF, hφ, hsur⟩ := hX
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  let q : F → M × (ℕ → ℝ) := fun z ↦ (z.val.2, u (φ z))
  have hq : Continuous q := continuous_subtypeVal.snd.prodMk (hu.comp hφ)
  have hproper : IsProperMap q :=
    isProperMap_of_comp_of_t2 hq continuous_fst
      (isProperMap_snd_of_compactSpace.comp hF.isProperMap_subtypeVal)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨z₀, _⟩ := hsur x₀
  have : Nonempty (range q) := ⟨⟨q z₀, mem_range_self _⟩⟩
  obtain ⟨d, hd⟩ := exists_dense_seq (↥(range q))
  choose t ht using fun n ↦ (show ∃ z, q z = (d n).val from (d n).property)
  refine ⟨fun n ↦ φ (t n), fun f g hf hg hfg ↦ Subtype.ext (funext fun x ↦ ?_)⟩
  let A := {z : F | f.val (φ z) = g.val (φ z)}
  have hA : IsClosed A := isClosed_eq (f.property.comp hφ) (g.property.comp hφ)
  have hall (w : range q) : w.val ∈ q '' A := by
    refine hd.induction_on (p := fun v ↦ v.val ∈ q '' A) w
      ((hproper.isClosedMap A hA).preimage continuous_subtypeVal) ?_
    exact fun n ↦ ⟨t n, hfg n, ht n⟩
  obtain ⟨z, rfl⟩ := hsur x
  obtain ⟨y, hy, he⟩ := hall ⟨q z, mem_range_self z⟩
  have h : u (φ y) = u (φ z) := congrArg Prod.snd he
  change f.val (φ y) = g.val (φ y) at hy
  exact (hf _ _ h).symm.trans (hy.trans (hg _ _ h))

/-- A sequence of tests and a single real number encode any element of `C_p(X)`. -/
public theorem card_bound [Infinite I] (hX : IsLindelofSigmaSpace X)
    (a : I → X → ℝ) (ha : ∀ i, Continuous (a i))
    (hs : ∀ x y, (∀ i, a i x = a i y) → x = y) :
    Nonempty (CpSpace X ↪ (ℕ → I) × ℝ) := by
  classical
  rcases isEmpty_or_nonempty X with he | hx
  · obtain ⟨i⟩ := (inferInstance : Nonempty I)
    exact ⟨⟨fun _ ↦ (fun _ ↦ i, 0), fun _ _ _ ↦ Subtype.ext (funext fun x ↦ isEmptyElim x)⟩⟩
  have := square_lindelof hX
  choose p hp using countable_tests a ha hs
  choose d hd using fun t : ℕ → I ↦
    sample hX (fun x n ↦ a (t n) x) (continuous_pi fun n ↦ ha (t n))
  have hR : #(ℕ → ℝ) ≤ #ℝ := by rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]
  obtain ⟨e⟩ := hR
  refine ⟨⟨fun f ↦ (p f, e (fun n ↦ f.val (d (p f) n))), fun f g he ↦ ?_⟩⟩
  have he₁ : p f = p g := congrArg Prod.fst he
  have he₂ : (fun n ↦ f.val (d (p f) n)) = (fun n ↦ g.val (d (p g) n)) :=
    e.injective (congrArg Prod.snd he)
  rw [← he₁] at he₂
  exact hd (p f) f g (hp f) (by rw [he₁]; exact hp g) (congrFun he₂)

end TopologyByExample.OpenProblems.Resolved.PsiLabels
