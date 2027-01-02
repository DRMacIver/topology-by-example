/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.FirstFibres
public import TopologyByExample.Theorems.AlphaProductsFrechet

/-!
# When strong selection on finite subproducts suffices

Hold one arbitrary factor fixed throughout the finite projection
argument. If each remaining factor is a proper image of a Hausdorff
α₃ space with first-countable fibres, then for a countable family
strong Fréchet selection can be tested on finite subfamilies alone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {I : Type*} {X Y : I → Type*} [∀ i, TopologicalSpace (X i)]
  [∀ i, TopologicalSpace (Y i)] {Z : Type*} [TopologicalSpace Z]

/-- The usual finite projection argument, with the last factor always retained. -/
theorem strong_product_of_finite [Countable I] (h : Space .four ((∀ i, X i) × Z))
    (hf : ∀ F : Set I, F.Finite → FrechetUrysohnSpace ((∀ i : F, X i.val) × Z)) :
    StronglyFrechetUrysohn ((∀ i, X i) × Z) := by
  rintro A ⟨x, z⟩ hd ha
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat I
  let F (n) := c ⁻¹' Iic n
  let proj (n) (p : (∀ i, X i) × Z) := (fun i : F n ↦ p.1 i.val, p.2)
  have hs (n) : ∃ u : ℕ → (∀ i, X i) × Z, (∀ k, u k ∈ A n) ∧
      Tendsto (proj n ∘ u) atTop (𝓝 (proj n (x, z))) := by
    have hp : Continuous (proj n) :=
      (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_fst).prodMk continuous_snd
    have he := mem_closure_image hp.continuousAt (ha n)
    obtain ⟨v, hv, ht⟩ := (hf (F n) ((finite_Iic n).preimage hc.injOn)).closure_subset_seqClosure
      _ he
    choose u hu hu' using hv
    exact ⟨u, hu, ht.congr' (.of_forall fun k ↦ (hu' k).symm)⟩
  choose u hu ht using hs
  let v (n k) := (fun i ↦ if c i ≤ n then (u n k).1 i else x i, (u n k).2)
  have hv (n) : Tendsto (v n) atTop (𝓝 (x, z)) := by
    apply Tendsto.prodMk_nhds _ (ht n).snd_nhds
    refine tendsto_pi_nhds.mpr fun i ↦ ?_
    by_cases hi : c i ≤ n
    · simpa only [v, ite_eq_left hi, proj, comp_apply] using
        tendsto_pi_nhds.mp (ht n).fst_nhds ⟨i, hi⟩
    simp only [ite_eq_right hi]
    exact tendsto_const_nhds
  obtain ⟨r, s, hr, hs⟩ := sequence_diagonal hv
  refine StronglyFrechetUrysohn.reindex hd (u := fun n ↦ u (r n) (s n)) hr.tendsto_atTop
    (Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_) hs.snd_nhds) (fun _ ↦ hu _ _)
  exact (tendsto_pi_nhds.mp hs.fst_nhds i).congr'
    ((hr.tendsto_atTop.eventually_ge_atTop (c i)).mono fun _ hn ↦ ite_eq_left hn)

/-- The finite subproducts embed whenever each factor is nonempty. -/
theorem strong_finite [∀ i, Nonempty (X i)] (h : StronglyFrechetUrysohn ((∀ i, X i) × Z))
    (F : Set I) : StronglyFrechetUrysohn ((∀ i : F, X i.val) × Z) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ F) X
  let a := Classical.arbitrary (∀ i : {i // i ∉ F}, X i.val)
  exact h.inducing ((e.symm.isEmbedding.comp (isEmbedding_prodMkLeft a)).prodMap
    IsEmbedding.id).isInducing

variable {p : ∀ i, X i → Y i} [∀ i, T2Space (X i)] [Countable I]

/-- The extra α₄ condition is automatic in the covering product. -/
theorem FirstFibres.strong_pi (hp : ∀ i, FirstFibres (p i)) (hx : ∀ i, Space .three (X i))
    (hz : Space .four Z)
    (hf : ∀ F : Set I, F.Finite → StronglyFrechetUrysohn ((∀ i : F, Y i.val) × Z)) :
    StronglyFrechetUrysohn ((∀ i, Y i) × Z) := by
  apply ((FirstFibres.pi hp).product_iff Z).mp
  apply strong_product_of_finite (three_pi_four_prod hx hz)
  intro F hF
  exact ((FirstFibres.pi (fun i : F ↦ hp i)).lift (hf F hF)).frechet

/-- Under these hypotheses no new obstruction appears at countable arity. -/
theorem FirstFibres.strong_pi_iff [∀ i, Nonempty (Y i)]
    (hp : ∀ i, FirstFibres (p i)) (hx : ∀ i, Space .three (X i)) :
    StronglyFrechetUrysohn ((∀ i, Y i) × Z) ↔
      ∀ F : Set I, F.Finite → StronglyFrechetUrysohn ((∀ i : F, Y i.val) × Z) := by
  refine ⟨fun h F _ ↦ strong_finite h F, fun hf ↦ FirstFibres.strong_pi hp hx ?_ hf⟩
  let y := Classical.arbitrary (∀ i : (∅ : Set I), Y i.val)
  exact ((hf ∅ finite_empty).inducing (isEmbedding_prodMkRight y).isInducing).alphaFour

end TopologyByExample.Alpha
