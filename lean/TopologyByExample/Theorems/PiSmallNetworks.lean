/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalProperties

/-!
# Countability and continuous functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets distinguishing a sequence gives an unbounded function. -/
theorem finite_of_pseudo_p [PSpace X] (h : RegularSpace X ∧ T2Space X)
    [PseudocompactSpace X] : Finite X := by
  classical
  obtain ⟨hr, ht⟩ := h
  by_contra hn
  have : Infinite X := not_finite_iff_infinite.mp hn
  let x := Infinite.natEmbedding X
  have step (n : ℕ) : ∃ V : Set X, IsClopen V ∧ x n ∈ V ∧ ∀ m, x m ∈ V → m = n := by
    have hc : IsClosed (range x \ {x n}) :=
      PSpace.isClosed_of_countable ((countable_range x).mono sdiff_subset)
    obtain ⟨V, hv, hx, hs⟩ := PSpace.exists_isClopen_subset
      (hc.isOpen_compl.mem_nhds (show x n ∉ range x \ {x n} by simp))
    exact ⟨V, hv, hx, fun m hm ↦ by_contra fun hne ↦
      hs hm ⟨mem_range_self _, fun he ↦ hne (x.injective he)⟩⟩
  choose V hv hx hs using step
  let A (z : X) : Set ℕ := {n | z ∈ V n}
  let label (s : Set ℕ) : ℝ := if h : s.Nonempty then h.choose else 0
  have hl : Continuous (label ∘ A) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    let W (n : ℕ) := if z ∈ V n then V n else (V n)ᶜ
    have ho (n : ℕ) : IsOpen (W n) := by
      unfold W
      split
      · exact (hv n).2
      · exact (hv n).1.isOpen_compl
    have hz : z ∈ ⋂ n, W n := mem_iInter.mpr fun n ↦ by simp [W]; split <;> simp_all
    suffices he : (label ∘ A) =ᶠ[𝓝 z] fun _ ↦ label (A z) from
      tendsto_const_nhds.congr' he.symm
    filter_upwards [(PSpace.isOpen_iInter W ho).mem_nhds hz] with y hy
    apply congrArg label
    ext n
    have hw : y ∈ W n := mem_iInter.mp hy n
    change y ∈ V n ↔ z ∈ V n
    by_cases hn : z ∈ V n <;> simp_all [W]
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨_, hl⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have ha : (A (x n)).Nonempty := ⟨n, hx n⟩
  have he : label (A (x n)) = n := by
    simp only [label, dite_eq_left ha]
    rw [show ha.choose = n from (hs _ _ ha.choose_spec).symm]
  exact hn.not_ge (he ▸ (show label (A (x n)) ≤ b from hb (mem_range_self (x n))))

/-- A scattered Lindelöf space with closed neighbourhood bases and Gδ points is countable. -/
theorem countable_of_scattered_gdelta [RegularSpace X] [LindelofSpace X] [ScatteredSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : Countable X := by
  let S : Set X := {x | ¬ ∃ U ∈ 𝓝 x, U.Countable}
  suffices he : S = ∅ by
    have : LocallyCountableSpace X := ⟨fun x ↦ by_contra fun hn ↦
      (show x ∉ S from he ▸ notMem_empty x) hn⟩
    exact LocallyCountableSpace.countable
  by_contra hn
  obtain ⟨x, hx, U, hu, hs⟩ := ScatteredSpace.exists_isolated (ne_empty_iff_nonempty.mp hn)
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨W, hw, he⟩ := isGδ_iff_eq_iInter_nat.mp (h x)
  have step (n : ℕ) : (K \ W n).Countable := by
    have hh (z : X) : ∃ V ∈ 𝓝 z, z ∈ K \ W n → V.Countable := by
      by_cases hz : z ∈ K \ W n
      · have hzs : z ∉ S := fun hm ↦ hz.2 (iInter_subset W n
          (he ▸ (show z ∈ ({x} : Set X) from hs ⟨hku hz.1, hm⟩)))
        obtain ⟨V, hv, hvc⟩ := not_not.mp hzs
        exact ⟨V, hv, fun _ ↦ hvc⟩
      · exact ⟨univ, univ_mem, fun hm ↦ (hz hm).elim⟩
    choose V hv hv' using hh
    obtain ⟨t, ht, ht', hcov⟩ := (hc.sdiff (hw n)).isLindelof.elim_nhds_subcover V
      fun z _ ↦ hv z
    exact (ht.biUnion fun z hz ↦ hv' z (ht' z hz)).mono hcov
  apply hx
  refine ⟨K, hk, ((countable_iUnion step).insert x).mono fun z hz ↦ ?_⟩
  by_cases hzx : z = x
  · exact Or.inl hzx
  have hzw : z ∉ ⋂ n, W n := by rwa [← he]
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hzw)
  exact Or.inr (mem_iUnion.mpr ⟨n, hz, hn⟩)

/-- Choose one separating function for each separable pair of network members. -/
theorem submetrizable_of_network [FunctionallyHausdorffSpace X] [CountableNetwork X] :
    SubmetrizableSpace X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  have := hc.to_subtype
  let I := {p : N × N // ∃ f : C(X, ℝ), ∀ x ∈ p.1.val, ∀ y ∈ p.2.val, f x ≠ f y}
  choose F hF using fun i : I ↦ i.property
  let g (x : X) (i : I) := F i x
  have hg : Continuous g := continuous_pi fun i ↦ (F i).continuous
  have hi : Function.Injective g := by
    intro x y he
    by_contra hne
    obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hf
    obtain ⟨A, ha, hxa, hs⟩ := hn x _ (hu.preimage f.continuous) hx
    obtain ⟨B, hb, hyb, ht⟩ := hn y _ (hv.preimage f.continuous) hy
    let i : I := ⟨(⟨A, ha⟩, ⟨B, hb⟩), f, fun a h b k e ↦
      disjoint_left.mp hd (hs h) (e.symm ▸ (show f b ∈ V from ht k))⟩
    exact hF i x hxa y hyb (congrFun he i)
  refine ⟨⟨induced g inferInstance, hg.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := induced g inferInstance
  exact IsEmbedding.metrizableSpace (f := g) ⟨⟨rfl⟩, hi⟩

end TopologyByExample
