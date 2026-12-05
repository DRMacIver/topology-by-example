import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_1
import Engelking.Ch3.S3_6.I3_6_3
import Engelking.Ch3.S3_6.I3_6_11
open Set Topology
namespace Engelking

/-! ## Helpers for 3.6.14

Strategy. Given an infinite closed `F ⊆ βℕ` we build pairwise disjoint open sets `V n` and points
`a n ∈ F ∩ V n` by a recursion that keeps the remainder `F ∖ (V 0 ∪ … ∪ V (n-1))` infinite. Then
`A = cl {a n}` extends every bounded function on `ℕ` (3.6.14, "by induction" step), so by 3.6.3
`A` is `βℕ`. -/

/-- One step of the recursion: if `F ∖ C` is infinite and `C` is closed, pick a point `a` of `F ∖ C`
and an open `V ∋ a` whose closure misses `C`, such that `F ∖ (C ∪ cl V)` is still infinite. -/
private theorem exists_step_open {Z : Type*} [TopologicalSpace Z] [T2Space Z] [CompactSpace Z]
    {F C : Set Z} (hC : IsClosed C) (hinf : (F \ C).Infinite) :
    ∃ a ∈ F \ C, ∃ V : Set Z, IsOpen V ∧ a ∈ V ∧ closure V ∩ C = ∅ ∧
      (F \ (C ∪ closure V)).Infinite := by
  by_cases hiso : ∃ a ∈ F \ C, ∃ O : Set Z, IsOpen O ∧ O ∩ (F \ C) = {a}
  · -- Case 1: `a` is isolated in `F ∖ C`.
    obtain ⟨a, haK, O, hO, hOK⟩ := hiso
    have haO : a ∈ O := by
      have h : a ∈ O ∩ (F \ C) := by rw [hOK]; exact Set.mem_singleton a
      exact h.1
    obtain ⟨u, hu, hau, hucl⟩ := normal_exists_closure_subset (isClosed_singleton (x := a))
      (hC.isOpen_compl.inter hO) (Set.singleton_subset_iff.2 ⟨haK.2, haO⟩)
    refine ⟨a, haK, u, hu, hau (Set.mem_singleton a), ?_, ?_⟩
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => (hucl hx.1).1 hx.2
    · apply (hinf.sdiff (Set.finite_singleton a)).mono
      intro x hx
      refine ⟨hx.1.1, ?_⟩
      rintro (hxC | hxu)
      · exact hx.1.2 hxC
      · have hxO : x ∈ O ∩ (F \ C) := ⟨(hucl hxu).2, hx.1⟩
        rw [hOK] at hxO
        exact hx.2 hxO
  · -- Case 2: `F ∖ C` has no isolated point.
    push Not at hiso
    obtain ⟨a, haK, b, hbK, hab⟩ := hinf.nontrivial
    have hcl : IsClosed (C ∪ {b}) := hC.union isClosed_singleton
    have haC : a ∈ (C ∪ {b})ᶜ := by
      simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_singleton_iff, not_or]
      exact ⟨haK.2, hab⟩
    obtain ⟨u, hu, hau, hucl⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := a)) hcl.isOpen_compl (Set.singleton_subset_iff.2 haC)
    have hbnu : b ∉ closure u := fun h => hucl h (Or.inr (Set.mem_singleton b))
    refine ⟨a, haK, u, hu, hau (Set.mem_singleton a), ?_, ?_⟩
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx =>
        hucl hx.1 (Or.inl hx.2)
    · by_contra hfin
      rw [Set.not_infinite] at hfin
      set H := (F \ (C ∪ closure u)) \ {b} with hH
      have hHf : H.Finite := hfin.sdiff
      have hHc : IsClosed H := hHf.isClosed
      have hO' : IsOpen (Hᶜ ∩ (closure u)ᶜ) := hHc.isOpen_compl.inter isClosed_closure.isOpen_compl
      have heq : (Hᶜ ∩ (closure u)ᶜ) ∩ (F \ C) = {b} := by
        apply Set.Subset.antisymm
        · rintro y ⟨⟨hyH, hyu⟩, hyK⟩
          by_contra hyb
          exact hyH ⟨⟨hyK.1, fun h => h.elim hyK.2 hyu⟩, hyb⟩
        · rw [Set.singleton_subset_iff]
          exact ⟨⟨fun h => h.2 (Set.mem_singleton b), hbnu⟩, hbK⟩
      exact hiso b hbK _ hO' heq

/-- The recursion producing pairwise disjoint open sets `V n` with `a n ∈ V n ∩ F`
in an infinite subset `F` of a compact Hausdorff space. -/
private theorem exists_disjoint_open_seq {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] {F : Set Z} (hinf : F.Infinite) :
    ∃ (a : ℕ → Z) (V : ℕ → Set Z), (∀ n, a n ∈ F) ∧ (∀ n, IsOpen (V n)) ∧ (∀ n, a n ∈ V n) ∧
      Pairwise (fun m n => Disjoint (V m) (V n)) := by
  classical
  let States := {C : Set Z // IsClosed C ∧ (F \ C).Infinite}
  have hstep : ∀ c : States, ∃ p : Z × Set Z, p.1 ∈ F \ c.1 ∧ IsOpen p.2 ∧ p.1 ∈ p.2 ∧
      closure p.2 ∩ c.1 = ∅ ∧ (F \ (c.1 ∪ closure p.2)).Infinite := by
    intro c
    obtain ⟨a, ha, V, hV, haV, hcl, hi⟩ := exists_step_open c.2.1 c.2.2
    exact ⟨(a, V), ha, hV, haV, hcl, hi⟩
  choose g hg using hstep
  let next : States → States := fun c =>
    ⟨c.1 ∪ closure (g c).2, c.2.1.union isClosed_closure, (hg c).2.2.2.2⟩
  let h0 : States := ⟨∅, isClosed_empty, by rwa [Set.sdiff_empty]⟩
  let S : ℕ → States := fun n => next^[n] h0
  have hSsucc : ∀ n, (S (n + 1)).1 = (S n).1 ∪ closure (g (S n)).2 := by
    intro n
    show (next^[n + 1] h0).1 = _
    rw [Function.iterate_succ_apply']
  have hmono : ∀ m n, m ≤ n → (S m).1 ⊆ (S n).1 := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih => rw [hSsucc k]; exact ih.trans Set.subset_union_left
  have hVsub : ∀ m, closure (g (S m)).2 ⊆ (S (m + 1)).1 := by
    intro m
    rw [hSsucc m]
    exact Set.subset_union_right
  have hdisj : ∀ m n, m < n → Disjoint (g (S m)).2 (g (S n)).2 := by
    intro m n hmn
    refine Set.disjoint_left.2 fun x hxm hxn => ?_
    have hx1 : x ∈ (S n).1 := hmono (m + 1) n hmn (hVsub m (subset_closure hxm))
    have hempty : closure (g (S n)).2 ∩ (S n).1 = ∅ := (hg (S n)).2.2.2.1
    exact (Set.eq_empty_iff_forall_notMem.1 hempty) x ⟨subset_closure hxn, hx1⟩
  refine ⟨fun n => (g (S n)).1, fun n => (g (S n)).2, fun n => ((hg (S n)).1).1,
    fun n => (hg (S n)).2.1, fun n => (hg (S n)).2.2.1, ?_⟩
  intro m n hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hdisj m n h
  · exact (hdisj n m h).symm

/-- The weight is monotone along embeddings: this is used for the weight of subspaces. -/
private theorem weight_le_of_isEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hBc⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := hf.isInducing.isOpen_iff.1 hV
      obtain ⟨x, hx⟩ := hne
      obtain ⟨A0, hA0, hWA⟩ := hB.2 W hW ⟨f x, hx⟩
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A0, Set.image_mono hA0, ?_⟩
      rw [hWA, Set.preimage_sUnion, Set.sUnion_image]
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hBc

private theorem weight_congr_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) : weight X = weight Y :=
  le_antisymm (weight_le_of_isEmbedding h h.isEmbedding)
    (weight_le_of_isEmbedding h.symm h.symm.isEmbedding)

/-- Given pairwise disjoint open sets `V n ∋ a n` of `βℕ`, the closure of `{a n}` is homeomorphic to `βℕ`:
each bounded function on `ℕ` extends over it, and then 3.6.3 identifies it with `βℕ`. -/
private theorem exists_homeo_closure_range (hN : IsTychonoff ℕ)
    (a : ℕ → (betaCompactification ℕ hN).Y) (V : ℕ → Set (betaCompactification ℕ hN).Y)
    (hVo : ∀ n, IsOpen (V n)) (haV : ∀ n, a n ∈ V n)
    (hdisj : Pairwise fun m n => Disjoint (V m) (V n)) :
    Nonempty (↥(closure (Set.range a)) ≃ₜ (betaCompactification ℕ hN).Y) := by
  classical
  have : CompactSpace (closure (Set.range a)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let c : ℕ → closure (Set.range a) := fun n => ⟨a n, subset_closure ⟨n, rfl⟩⟩
  have hinj : Function.Injective c := by
    intro m n hmn
    have h1 : a m = a n := congrArg Subtype.val hmn
    by_contra hne
    exact Set.disjoint_left.1 (hdisj hne) (haV m) (by rw [h1]; exact haV n)
  have hemb : Topology.IsEmbedding c := by
    refine ⟨⟨?_⟩, hinj⟩
    ext s
    constructor
    · intro _
      rw [isOpen_induced_iff]
      refine ⟨Subtype.val ⁻¹' (⋃ n ∈ s, V n), ?_, ?_⟩
      · exact (isOpen_biUnion fun n _ => hVo n).preimage continuous_subtype_val
      · ext m
        constructor
        · intro hm
          obtain ⟨n, hn, hmn⟩ := Set.mem_iUnion₂.1 hm
          by_cases hnm : n = m
          · rw [← hnm]
            exact hn
          · exact absurd (haV m) (Set.disjoint_left.1 (hdisj hnm) hmn)
        · intro hm
          exact Set.mem_iUnion₂.2 ⟨m, hm, haV m⟩
    · intro _
      exact isOpen_discrete s
  have hdense : DenseRange c := by
    intro x
    rw [closure_subtype]
    have hsub : Set.range a ⊆ Subtype.val '' Set.range c := by
      rintro _ ⟨n, rfl⟩
      exact ⟨c n, ⟨n, rfl⟩, rfl⟩
    exact closure_mono hsub x.2
  let K : Compactification ℕ :=
    { Y := ↥(closure (Set.range a))
      c := c
      isEmbedding := hemb
      dense := hdense }
  have hK : ∀ f : ℕ → unitInterval, Continuous f →
      ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : ℕ, F (K.c x) = f x := by
    intro f _hf
    let hv : ℕ → unitInterval := fun m =>
      if hm : ∃ n, (betaCompactification ℕ hN).c m ∈ V n then f (Classical.choose hm) else 0
    obtain ⟨G, hG, hGc⟩ := exists_continuous_extension_betaCompactification hN
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) hv continuous_of_discreteTopology
    have hfn : ∀ n, V n ⊆ {x | G x = f n} := by
      intro n
      have hE : IsClosed {x | G x = f n} := isClosed_eq hG continuous_const
      have hsub : V n ∩ Set.range (betaCompactification ℕ hN).c ⊆ {x | G x = f n} := by
        rintro x ⟨hxV, m, rfl⟩
        have hm : ∃ k, (betaCompactification ℕ hN).c m ∈ V k := ⟨n, hxV⟩
        have hk : Classical.choose hm = n := by
          by_contra hne
          exact Set.disjoint_left.1 (hdisj hne) (Classical.choose_spec hm) hxV
        show G ((betaCompactification ℕ hN).c m) = f n
        rw [hGc m]
        simp [hv, hm, hk]
      have hden : V n ⊆ closure (V n ∩ Set.range (betaCompactification ℕ hN).c) :=
        (show Dense (Set.range (betaCompactification ℕ hN).c) from
          (betaCompactification ℕ hN).dense).open_subset_closure_inter (hVo n)
      exact hden.trans (closure_minimal hsub hE)
    refine ⟨fun y => G y.1, hG.comp continuous_subtype_val, fun x => ?_⟩
    exact hfn x (haV x)
  obtain ⟨e, -⟩ := compactificationEquiv_beta_of_unitInterval_extension ℕ hN K hK
  exact ⟨e⟩

/-- The cardinality and the weight of `βℕ`, transported from `β` of a discrete space of cardinality `ℵ₀`
(3.6.11) along a homeomorphism `ℕ ≃ₜ D(ℵ₀)` through 3.6.1. -/
private theorem card_weight_betaN (hN : IsTychonoff ℕ) :
    Cardinal.mk (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) ∧
      weight (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ Cardinal.aleph0 := by
  have hD : IsTychonoff (DiscreteSpace (Cardinal.aleph0.{0})) :=
    isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨e⟩ : Nonempty (ℕ ≃ DiscreteSpace (Cardinal.aleph0.{0})) := by
    rw [← Cardinal.eq, mk_discreteSpace, Cardinal.mk_nat]
  let eh : ℕ ≃ₜ DiscreteSpace (Cardinal.aleph0.{0}) :=
    { toEquiv := e
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  let β' := betaCompactification (DiscreteSpace (Cardinal.aleph0.{0})) hD
  let α : Compactification ℕ :=
    { Y := β'.Y
      c := fun n => β'.c (eh n)
      isEmbedding := β'.isEmbedding.comp eh.isEmbedding
      dense := by
        show Dense (Set.range (β'.c ∘ eh))
        rw [Function.Surjective.range_comp eh.surjective]
        exact β'.dense }
  have hext : ∀ (Z : Type) [TopologicalSpace Z], IsCompactSpace Z → ∀ f : ℕ → Z, Continuous f →
      ∃ F : α.Y → Z, Continuous F ∧ ∀ x : ℕ, F (α.c x) = f x := by
    intro Z _ hZ f _hf
    obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hD hZ (f ∘ eh.symm)
      continuous_of_discreteTopology
    refine ⟨F, hF, fun x => ?_⟩
    show F (β'.c (eh x)) = f x
    rw [hFc (eh x)]
    simp
  obtain ⟨g, -⟩ := compactificationEquiv_betaCompactification_of_forall_extendable hN α hext
  have hcard' := mk_betaCompactification_discreteSpace (Cardinal.aleph0.{0}) le_rfl hD
  have hwt' := weight_betaCompactification_discreteSpace (Cardinal.aleph0.{0}) le_rfl hD
  exact ⟨(Cardinal.mk_congr g.symm.toEquiv).trans hcard',
    (weight_congr_homeomorph g.symm).trans hwt'⟩

/-- Engelking 3.6.14 (first claim). Every infinite closed subset `F` of the Čech–Stone compactification `βℕ`
contains a subset `A` that is homeomorphic to `βℕ`. The space `βℕ` is `betaCompactification ℕ hN`
(the concrete form of `βX` from 3.6.D.beta), with `hN` the Tychonoff hypothesis on `ℕ`, as in the sibling items. -/
theorem exists_subset_homeomorph_betaCompactification_of_isClosed_infinite
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    ∃ A : Set (betaCompactification ℕ hN).Y, A ⊆ F ∧
      Nonempty (↥A ≃ₜ (betaCompactification ℕ hN).Y) := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  exact ⟨closure (Set.range a), closure_minimal (Set.range_subset_iff.2 haF) hF,
    exists_homeo_closure_range hN a V hVo haV hdisj⟩

/-- Engelking 3.6.14 (cardinality). An infinite closed subset `F` of `βℕ` has cardinality `2 ^ 𝔠`. -/
theorem mk_of_isClosed_infinite_betaCompactification
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    Cardinal.mk (↥F) = (2 : Cardinal) ^ Cardinal.continuum := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  obtain ⟨e⟩ := exists_homeo_closure_range hN a V hVo haV hdisj
  have hAF : closure (Set.range a) ⊆ F := closure_minimal (Set.range_subset_iff.2 haF) hF
  obtain ⟨hmk, -⟩ := card_weight_betaN hN
  apply le_antisymm
  · calc Cardinal.mk (↥F) ≤ Cardinal.mk (betaCompactification ℕ hN).Y := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) := hmk
      _ = (2 : Cardinal) ^ Cardinal.continuum := rfl
  · calc (2 : Cardinal) ^ Cardinal.continuum = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) := rfl
      _ = Cardinal.mk (betaCompactification ℕ hN).Y := hmk.symm
      _ = Cardinal.mk (↥(closure (Set.range a))) := Cardinal.mk_congr e.symm.toEquiv
      _ ≤ Cardinal.mk (↥F) := Cardinal.mk_le_mk_of_subset hAF

/-- Engelking 3.6.14 (weight). An infinite closed subset `F` of `βℕ` has weight `𝔠`. -/
theorem weight_of_isClosed_infinite_betaCompactification
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    weight (↥F) = Cardinal.continuum := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  obtain ⟨e⟩ := exists_homeo_closure_range hN a V hVo haV hdisj
  have hAF : closure (Set.range a) ⊆ F := closure_minimal (Set.range_subset_iff.2 haF) hF
  obtain ⟨-, hw⟩ := card_weight_betaN hN
  apply le_antisymm
  · calc weight (↥F) ≤ weight (betaCompactification ℕ hN).Y :=
          weight_le_of_isEmbedding Subtype.val Topology.IsEmbedding.subtypeVal
      _ = (2 : Cardinal) ^ Cardinal.aleph0 := hw
      _ = Cardinal.continuum := rfl
  · calc Cardinal.continuum = (2 : Cardinal) ^ Cardinal.aleph0 := rfl
      _ = weight (betaCompactification ℕ hN).Y := hw.symm
      _ = weight (↥(closure (Set.range a))) := (weight_congr_homeomorph e).symm
      _ ≤ weight (↥F) :=
          weight_le_of_isEmbedding (Set.inclusion hAF) (Topology.IsEmbedding.inclusion hAF)

end Engelking
