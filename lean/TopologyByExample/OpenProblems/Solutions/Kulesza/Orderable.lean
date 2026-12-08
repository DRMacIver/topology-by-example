/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.T5
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Herrlich's lemma: linearly ordered spaces with a clopen base

A linearly ordered topological space with a clopen base separates every two disjoint closed sets
`A`, `B` by a clopen set. For each component `K` of `Bᶜ` (a maximal order-convex subset) meeting
`A`, the clopen cuts below and above `A ∩ K` give a clopen `J(K)` with `A ∩ K ⊆ J(K) ⊆ K`; the
union of the `J(K)` is the separating clopen set.

## Main results

* `clopenSeparated_of_orderTopology`: a linearly ordered space with a clopen base is
  `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order Interval

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- The order-connected components of an open set are open. -/
theorem isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.2 fun y hy => ?_
  rw [ordConnectedComponent_eq (mem_ordConnectedComponent.1 hy)]
  exact ordConnectedComponent_mem_nhds.2 (hU.mem_nhds (ordConnectedComponent_subset hy))

/-- The closure of an order-connected component of an open set `U` adds only points outside
`U`. -/
theorem closure_ordConnectedComponent_subset {U : Set X} (hU : IsOpen U) (x : X) :
    closure (ordConnectedComponent U x) ⊆ ordConnectedComponent U x ∪ Uᶜ := by
  intro y hy
  by_cases hyU : y ∈ U
  · left
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hy _
      ((isOpen_ordConnectedComponent hU y).mem_nhds (self_mem_ordConnectedComponent.2 hyU))
    exact mem_ordConnectedComponent_trans hz2 (mem_ordConnectedComponent_comm.1 hz1)
  · exact Or.inr hyU

/-- Lower cut: if every point of a closed set `F` has a clopen neighbourhood inside `K`, some
clopen set contains every strict lower bound of `K` and misses `F`. -/
theorem exists_isClopen_lowerCut {F K : Set X} (hF : IsClosed F)
    (hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K) :
    ∃ D : Set X, IsClopen D ∧ (∀ y, (∀ k ∈ K, y < k) → y ∈ D) ∧ Disjoint D F := by
  by_cases hmin : ∃ a ∈ F, ∀ b ∈ F, a ≤ b
  · obtain ⟨a, haF, ha⟩ := hmin
    obtain ⟨V, hVc, haV, hVK⟩ := hV a haF
    refine ⟨Iic a \ V, ⟨isClosed_Iic.sdiff hVc.isOpen, ?_⟩, ?_, ?_⟩
    · have : Iic a \ V = Iio a \ V := by
        ext y
        simp only [Set.mem_sdiff, mem_Iic, mem_Iio]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨lt_of_le_of_ne h1 (by rintro rfl; exact h2 haV), h2⟩
        · rintro ⟨h1, h2⟩
          exact ⟨h1.le, h2⟩
      rw [this]
      exact isOpen_Iio.sdiff hVc.isClosed
    · intro y hy
      exact ⟨(hy a (hVK haV)).le, fun hyV => (hy y (hVK hyV)).false⟩
    · rw [Set.disjoint_left]
      rintro y ⟨hya, hyV⟩ hyF
      exact hyV (le_antisymm hya (ha y hyF) ▸ haV)
  · push Not at hmin
    refine ⟨{y | ∀ a ∈ F, y < a}, ⟨?_, ?_⟩, ?_, ?_⟩
    · have : {y | ∀ a ∈ F, y < a} = ⋂ a ∈ F, Iic a := by
        ext y
        simp only [mem_ofPred_eq, mem_iInter, mem_Iic]
        refine ⟨fun h a ha => (h a ha).le, fun h a ha => ?_⟩
        obtain ⟨b, hbF, hba⟩ := hmin a ha
        exact lt_of_le_of_lt (h b hbF) hba
      rw [this]
      exact isClosed_biInter fun a _ => isClosed_Iic
    · refine isOpen_iff_mem_nhds.2 fun y hy => ?_
      have hyF : y ∉ F := fun h => (hy y h).false
      refine mem_of_superset
        (ordConnectedComponent_mem_nhds.2 (hF.isOpen_compl.mem_nhds hyF)) ?_
      intro z hz a ha
      rcases le_or_gt z y with h | h
      · exact h.trans_lt (hy a ha)
      · by_contra hza
        push Not at hza
        exact mem_ordConnectedComponent.1 hz (Icc_subset_uIcc ⟨(hy a ha).le, hza⟩) ha
    · intro y hy a ha
      obtain ⟨V, -, haV, hVK⟩ := hV a ha
      exact hy a (hVK haV)
    · rw [Set.disjoint_left]
      intro y hy hyF
      exact (hy y hyF).false

/-- Upper cut, the order dual of `exists_isClopen_lowerCut`. -/
theorem exists_isClopen_upperCut {F K : Set X} (hF : IsClosed F)
    (hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K) :
    ∃ E : Set X, IsClopen E ∧ (∀ y, (∀ k ∈ K, k < y) → y ∈ E) ∧ Disjoint E F :=
  exists_isClopen_lowerCut (X := Xᵒᵈ) (F := OrderDual.ofDual ⁻¹' F)
    (K := OrderDual.ofDual ⁻¹' K) hF hV

/-- A closed set inside an open order-connected set `K` of a linearly ordered space with a
clopen base lies in a clopen subset of `K`. -/
theorem exists_isClopen_between_of_ordConnected [ZeroDimensionalSpace X] {F K : Set X}
    (hF : IsClosed F) (hK : IsOpen K) (hKc : K.OrdConnected) (hFK : F ⊆ K) :
    ∃ J : Set X, IsClopen J ∧ F ⊆ J ∧ J ⊆ K := by
  have hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K := fun x hx => by
    obtain ⟨V, hV, hxV, hVK⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open (hFK hx) hK
    exact ⟨V, hV, hxV, hVK⟩
  obtain ⟨D, hD, hD1, hD2⟩ := exists_isClopen_lowerCut hF hV
  obtain ⟨E, hE, hE1, hE2⟩ := exists_isClopen_upperCut hF hV
  refine ⟨(D ∪ E)ᶜ, (hD.union hE).compl, fun y hy hyDE => ?_, fun y hy => ?_⟩
  · rcases hyDE with h | h
    · exact Set.disjoint_left.1 hD2 h hy
    · exact Set.disjoint_left.1 hE2 h hy
  · by_contra hyK
    by_cases h : ∀ k ∈ K, y < k
    · exact hy (Or.inl (hD1 y h))
    · push Not at h
      obtain ⟨k₁, hk₁, hk₁y⟩ := h
      refine hy (Or.inr (hE1 y fun k hk => ?_))
      by_contra hky
      push Not at hky
      exact hyK (hKc.out hk₁ hk ⟨hk₁y, hky⟩)

/-- A clopen set between `A ∩ K` and `K`, for the component `K` of `Bᶜ` through `x ∈ A`. -/
theorem exists_isClopen_between [ZeroDimensionalSpace X] {A B : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {x : X} (_hx : x ∈ A) :
    ∃ J : Set X, IsClopen J ∧ A ∩ ordConnectedComponent Bᶜ x ⊆ J ∧
      J ⊆ ordConnectedComponent Bᶜ x := by
  refine exists_isClopen_between_of_ordConnected ?_
    (isOpen_ordConnectedComponent hB.isOpen_compl x) inferInstance inter_subset_right
  refine closure_subset_iff_isClosed.1 fun y hy => ?_
  have hyA : y ∈ A := closure_minimal inter_subset_left hA hy
  rcases closure_ordConnectedComponent_subset hB.isOpen_compl x
    (closure_mono inter_subset_right hy) with h | h
  · exact ⟨hyA, h⟩
  · exact absurd (not_not.1 h) (Set.disjoint_left.1 hAB hyA)

omit [TopologicalSpace X] [OrderTopology X] in
/-- A pure order lemma for the assembly: two points `z`, `z'` on the same side of `y`, with
points `x`, `x'` such that neither `[z, x]` nor `[z', x']` contains `y`, and neither `[y, z]` nor
`[y, z']` contains `x` or `x'`. -/
private lemma uIcc_aux {x x' y z z' : X} (h₁ : y ∉ [[z, x]]) (h₂ : x ∉ [[y, z]])
    (h₃ : y ∉ [[z', x']]) (h₄ : x' ∉ [[y, z']]) (h₅ : x ∉ [[y, z']]) (h₆ : x' ∉ [[y, z]])
    (hs : z < y ↔ z' < y) (hz : z ≠ y) (hz' : z' ≠ y) : z ∈ [[x', z']] ∨ z' ∈ [[x, z]] := by
  rcases lt_or_gt_of_ne hz with hzy | hzy
  · have hzy' := hs.1 hzy
    have hx : x < z := by
      by_contra hc
      push Not at hc
      rcases le_total x y with h | h
      · exact h₂ (mem_uIcc.2 (Or.inr ⟨hc, h⟩))
      · exact h₁ (mem_uIcc.2 (Or.inl ⟨hzy.le, h⟩))
    have hx' : x' < z' := by
      by_contra hc
      push Not at hc
      rcases le_total x' y with h | h
      · exact h₄ (mem_uIcc.2 (Or.inr ⟨hc, h⟩))
      · exact h₃ (mem_uIcc.2 (Or.inl ⟨hzy'.le, h⟩))
    rcases le_total z z' with hzz | hzz
    · refine Or.inl (mem_uIcc.2 (Or.inl ⟨?_, hzz⟩))
      by_contra hc
      push Not at hc
      exact h₆ (mem_uIcc.2 (Or.inr ⟨hc.le, (hx'.trans hzy').le⟩))
    · refine Or.inr (mem_uIcc.2 (Or.inl ⟨?_, hzz⟩))
      by_contra hc
      push Not at hc
      exact h₅ (mem_uIcc.2 (Or.inr ⟨hc.le, (hx.trans hzy).le⟩))
  · have hzy' : y < z' := lt_of_le_of_ne (not_lt.1 fun h => (hs.2 h).not_gt hzy) hz'.symm
    have hx : z < x := by
      by_contra hc
      push Not at hc
      rcases le_total y x with h | h
      · exact h₂ (mem_uIcc.2 (Or.inl ⟨h, hc⟩))
      · exact h₁ (mem_uIcc.2 (Or.inr ⟨h, hzy.le⟩))
    have hx' : z' < x' := by
      by_contra hc
      push Not at hc
      rcases le_total y x' with h | h
      · exact h₄ (mem_uIcc.2 (Or.inl ⟨h, hc⟩))
      · exact h₃ (mem_uIcc.2 (Or.inr ⟨h, hzy'.le⟩))
    rcases le_total z z' with hzz | hzz
    · refine Or.inr (mem_uIcc.2 (Or.inr ⟨hzz, ?_⟩))
      by_contra hc
      push Not at hc
      exact h₅ (mem_uIcc.2 (Or.inl ⟨(hzy.trans hx).le, hc.le⟩))
    · refine Or.inl (mem_uIcc.2 (Or.inr ⟨hzz, ?_⟩))
      by_contra hc
      push Not at hc
      exact h₆ (mem_uIcc.2 (Or.inl ⟨(hzy'.trans hx').le, hc.le⟩))

/-- **Herrlich's lemma** (for spaces with a clopen base): a linearly ordered topological space
with a clopen base has large inductive dimension zero. -/
theorem clopenSeparated_of_orderTopology [ZeroDimensionalSpace X] : ClopenSeparated X := by
  intro A B hA hB hAB
  classical
  set K : X → Set X := fun x => ordConnectedComponent Bᶜ x with hKdef
  have hKeq : ∀ {y z : X}, z ∈ K y → K z = K y := fun hz =>
    (ordConnectedComponent_eq (mem_ordConnectedComponent.1 hz)).symm
  have hKnhds : ∀ {y : X}, y ∉ B → K y ∈ 𝓝 y := fun hyB =>
    ordConnectedComponent_mem_nhds.2 (hB.isOpen_compl.mem_nhds hyB)
  have hJ : ∀ x : {x // x ∈ A}, ∃ J : Set X, IsClopen J ∧ A ∩ K x ⊆ J ∧ J ⊆ K x :=
    fun x => exists_isClopen_between hA hB hAB x.property
  choose g hg using hJ
  let G : Set X → Set X := fun S => if h : ∃ x : {x // x ∈ A}, K x = S then g h.choose else ∅
  have hG : ∀ y, IsClopen (G (K y)) ∧ G (K y) ⊆ K y ∧ (y ∈ A → y ∈ G (K y)) ∧
      ((G (K y)).Nonempty → ∃ x ∈ A, x ∈ K y) := by
    intro y
    by_cases h : ∃ x : {x // x ∈ A}, K x = K y
    · have hGy : G (K y) = g h.choose := dite_eq_left h
      have hc : K h.choose = K y := h.choose_spec
      obtain ⟨h1, h2, h3⟩ := hg h.choose
      rw [hc] at h2 h3
      rw [hGy]
      refine ⟨h1, h3, fun hyA => h2 ⟨hyA, ?_⟩, fun _ => ⟨h.choose, h.choose.property, ?_⟩⟩
      · exact self_mem_ordConnectedComponent.2 (Set.disjoint_left.1 hAB hyA)
      · have hm : (h.choose : X) ∈ K h.choose :=
          self_mem_ordConnectedComponent.2 (Set.disjoint_left.1 hAB h.choose.property)
        rwa [hc] at hm
    · have hGy : G (K y) = ∅ := dite_eq_right h
      rw [hGy]
      exact ⟨isClopen_empty, empty_subset _, fun hyA => (h ⟨⟨y, hyA⟩, rfl⟩).elim,
        fun hne => absurd hne (by simp)⟩
  set C : Set X := {y | y ∉ B ∧ y ∈ G (K y)} with hCdef
  -- two points of `C` in an order-connected set missing `A`, on the same side of a point of `B`,
  -- lie in the same component of `Bᶜ`
  have hside : ∀ {y z z' : X}, y ∈ B → z ∈ C → z' ∈ C → z ∈ ordConnectedComponent Aᶜ y →
      z' ∈ ordConnectedComponent Aᶜ y → (z < y ↔ z' < y) → K z = K z' := by
    intro y z z' hyB hz hz' hzU hz'U hs
    obtain ⟨x, hxA, hxK⟩ := (hG z).2.2.2 ⟨z, hz.2⟩
    obtain ⟨x', hx'A, hx'K⟩ := (hG z').2.2.2 ⟨z', hz'.2⟩
    have h₁ : y ∉ [[z, x]] := fun h => mem_ordConnectedComponent.1 hxK h hyB
    have h₂ : x ∉ [[y, z]] := fun h => mem_ordConnectedComponent.1 hzU h hxA
    have h₃ : y ∉ [[z', x']] := fun h => mem_ordConnectedComponent.1 hx'K h hyB
    have h₄ : x' ∉ [[y, z']] := fun h => mem_ordConnectedComponent.1 hz'U h hx'A
    have h₅ : x ∉ [[y, z']] := fun h => mem_ordConnectedComponent.1 hz'U h hxA
    have h₆ : x' ∉ [[y, z]] := fun h => mem_ordConnectedComponent.1 hzU h hx'A
    rcases uIcc_aux h₁ h₂ h₃ h₄ h₅ h₆ hs (by rintro rfl; exact hz.1 hyB)
      (by rintro rfl; exact hz'.1 hyB) with h | h
    · have hzK : z ∈ K z' := (inferInstance : (K z').OrdConnected).uIcc_subset hx'K
        (self_mem_ordConnectedComponent.2 hz'.1) h
      exact hKeq hzK
    · have hzK : z' ∈ K z := (inferInstance : (K z).OrdConnected).uIcc_subset hxK
        (self_mem_ordConnectedComponent.2 hz.1) h
      exact (hKeq hzK).symm
  refine ⟨C, ⟨?_, ?_⟩, fun y hyA => ⟨Set.disjoint_left.1 hAB hyA, (hG y).2.2.1 hyA⟩, ?_⟩
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy => ?_)
    by_cases hyB : y ∈ B
    · have hyA : y ∉ A := fun hyA => Set.disjoint_left.1 hAB hyA hyB
      set U := ordConnectedComponent Aᶜ y
      have hU : U ∈ 𝓝 y := ordConnectedComponent_mem_nhds.2 (hA.isOpen_compl.mem_nhds hyA)
      let L : Set X := if h : ∃ z, z ∈ C ∧ z ∈ U ∧ z < y then G (K h.choose) else ∅
      let R : Set X := if h : ∃ z, z ∈ C ∧ z ∈ U ∧ y < z then G (K h.choose) else ∅
      have hL : IsClosed L ∧ y ∉ L ∧ ∀ z, z ∈ C → z ∈ U → z < y → z ∈ L := by
        by_cases h : ∃ z, z ∈ C ∧ z ∈ U ∧ z < y
        · have hL' : L = G (K h.choose) := dite_eq_left h
          obtain ⟨hc1, hc2, hc3⟩ := h.choose_spec
          refine ⟨hL' ▸ (hG _).1.isClosed, fun hyL => ?_, fun z hz hzU hzy => ?_⟩
          · exact ordConnectedComponent_subset ((hG _).2.1 (hL' ▸ hyL)) hyB
          · rw [hL', ← hside hyB hz hc1 hzU hc2 (iff_of_true hzy hc3)]
            exact hz.2
        · have hL' : L = ∅ := dite_eq_right h
          exact ⟨hL' ▸ isClosed_empty, hL' ▸ notMem_empty y,
            fun z hz hzU hzy => (h ⟨z, hz, hzU, hzy⟩).elim⟩
      have hR : IsClosed R ∧ y ∉ R ∧ ∀ z, z ∈ C → z ∈ U → y < z → z ∈ R := by
        by_cases h : ∃ z, z ∈ C ∧ z ∈ U ∧ y < z
        · have hR' : R = G (K h.choose) := dite_eq_left h
          obtain ⟨hc1, hc2, hc3⟩ := h.choose_spec
          refine ⟨hR' ▸ (hG _).1.isClosed, fun hyR => ?_, fun z hz hzU hzy => ?_⟩
          · exact ordConnectedComponent_subset ((hG _).2.1 (hR' ▸ hyR)) hyB
          · rw [hR', ← hside hyB hz hc1 hzU hc2
              (iff_of_false (not_lt.2 hzy.le) (not_lt.2 hc3.le))]
            exact hz.2
        · have hR' : R = ∅ := dite_eq_right h
          exact ⟨hR' ▸ isClosed_empty, hR' ▸ notMem_empty y,
            fun z hz hzU hzy => (h ⟨z, hz, hzU, hzy⟩).elim⟩
      refine mem_of_superset (inter_mem hU ((hL.1.union hR.1).isOpen_compl.mem_nhds ?_)) ?_
      · rintro (h | h)
        · exact hL.2.1 h
        · exact hR.2.1 h
      · rintro z ⟨hzU, hzLR⟩ hz
        rcases lt_trichotomy z y with h | rfl | h
        · exact hzLR (Or.inl (hL.2.2 z hz hzU h))
        · exact hz.1 hyB
        · exact hzLR (Or.inr (hR.2.2 z hz hzU h))
    · have hyG : y ∉ G (K y) := fun h => hy ⟨hyB, h⟩
      refine mem_of_superset (inter_mem (hKnhds hyB)
        ((hG y).1.isClosed.isOpen_compl.mem_nhds hyG)) ?_
      rintro z ⟨hzK, hzG⟩ ⟨-, hz⟩
      rw [hKeq hzK] at hz
      exact hzG hz
  · refine isOpen_iff_mem_nhds.2 fun y hy => ?_
    refine mem_of_superset (inter_mem (hKnhds hy.1) ((hG y).1.isOpen.mem_nhds hy.2)) ?_
    rintro z ⟨hzK, hzG⟩
    exact ⟨ordConnectedComponent_subset hzK, by rw [hKeq hzK]; exact hzG⟩
  · exact Set.disjoint_left.2 fun y hy => hy.1

end TopologyByExample.OpenProblems.Solutions.Kulesza
