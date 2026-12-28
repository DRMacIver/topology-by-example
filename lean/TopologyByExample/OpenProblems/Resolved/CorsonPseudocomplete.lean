/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.CorsonPiBase

/-!
# The `G_δ`-points of a Corson compact space form a pseudocomplete space

Let `X` be a compact Hausdorff space with a point-countable `π`-base. Going through the `π`-base
along a well-order, one obtains a `π`-base of regular open sets in which every proper inclusion
`V ⊆ U` is strong, that is, `closure V ⊆ U` (`exists_strong_piBase`). If moreover every nonempty
closed `G_δ`-set of `X` contains a point which is a `G_δ`-set, then the traces of this `π`-base
show that the subspace of these points is pseudocomplete (`isPseudocomplete_gDeltaPoints`). Corson
compact spaces satisfy both conditions, which answers a question of Tkachuk.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CorsonPseudocomplete

open OpenProblems.QagtPartQ2

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A regular open neighbourhood `V` of `y` in `W` which is strongly contained in every member of a
given family that contains it, if only countably many members of the family contain `y`. -/
theorem exists_regular_nhd {W : Set X} (hW : IsOpen W) {y : X} (hy : y ∈ W) {ι : Type}
    (A : ι → Set X) (hA : {i | y ∈ A i}.Countable) :
    ∃ V : Set X, y ∈ V ∧ interior (closure V) = V ∧ closure V ⊆ W ∧
      ∀ i, V ⊆ A i → closure V ⊆ A i := by
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hW.isClosed_compl
    (isClosed_singleton (x := y)) (disjoint_singleton_right.2 fun h ↦ h hy)
  let O : ℝ → Set X := fun a ↦ {x | a < f x}
  have hO (a : ℝ) : IsOpen (O a) := isOpen_lt continuous_const f.continuous
  have hcl (a : ℝ) : closure (O a) ⊆ {x | a ≤ f x} :=
    closure_minimal (fun x (hx : a < f x) ↦ show a ≤ f x from hx.le)
      (isClosed_le continuous_const f.continuous)
  let B : ι → Set ℝ := fun i ↦ {a | O a ⊆ A i ∧ ¬ closure (O a) ⊆ A i}
  have hB (i : ι) : (B i).Subsingleton := by
    have key {a b : ℝ} (ha : a ∈ B i) (hb : b ∈ B i) : ¬ a < b := fun hab ↦
      hb.2 (((hcl b).trans fun x hx ↦ lt_of_lt_of_le hab hx).trans ha.1)
    exact fun a ha b hb ↦ le_antisymm (not_lt.1 (key hb ha)) (not_lt.1 (key ha hb))
  have hcount : (⋃ i ∈ {i | y ∈ A i}, B i).Countable :=
    hA.biUnion fun i _ ↦ (hB i).countable
  obtain ⟨a, ha, ha0, ha1⟩ := (hcount.dense_compl ℝ).exists_between (zero_lt_one (α := ℝ))
  have hyO : y ∈ O a := by
    change a < f y
    rw [hf1 (mem_singleton y)]
    exact ha1
  have hOV : O a ⊆ interior (closure (O a)) := (hO a).subset_interior_closure
  have hVcl : closure (interior (closure (O a))) = closure (O a) :=
    Subset.antisymm (closure_minimal interior_subset isClosed_closure) (closure_mono hOV)
  refine ⟨interior (closure (O a)), hOV hyO, by rw [hVcl], ?_, fun i hi ↦ ?_⟩
  · rw [hVcl]
    intro x hx
    by_contra hxW
    have h1 : a ≤ f x := hcl a hx
    rw [hf0 hxW] at h1
    exact absurd h1 (not_le.2 ha0)
  · rw [hVcl]
    by_contra hcon
    exact ha (mem_biUnion (show i ∈ {i | y ∈ A i} from hi (hOV hyO)) ⟨hOV.trans hi, hcon⟩)

/-- What is required of the set chosen at the index `ξ`, given the sets chosen before. -/
def Good {J : Type} [LT J] (W : J → Set X) (ξ : J) (prior : ∀ η : J, η < ξ → Set X)
    (V : Set X) : Prop :=
  ((∃ η, ∃ h : η < ξ, (prior η h).Nonempty ∧ prior η h ⊆ W ξ) ∧ V = ∅) ∨
    ((¬ ∃ η, ∃ h : η < ξ, (prior η h).Nonempty ∧ prior η h ⊆ W ξ) ∧ V.Nonempty ∧
      interior (closure V) = V ∧ closure V ⊆ W ξ ∧
      ∀ η, ∀ h : η < ξ, prior η h ⊆ W η → V ⊆ prior η h → closure V ⊆ prior η h)

/-- A point-countable `π`-base indexed by a well-ordered set yields a `π`-base of regular open sets
in which all proper inclusions are strong. -/
theorem exists_strong_piBase_of_wellFounded {J : Type} [LinearOrder J] [WellFoundedLT J]
    (W : J → Set X) (hW : ∀ ξ, IsOpen (W ξ) ∧ (W ξ).Nonempty)
    (hbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ ξ, W ξ ⊆ V)
    (hc : ∀ x : X, {ξ | x ∈ W ξ}.Countable) :
    ∃ Q : Set (Set X), (∀ U ∈ Q, U.Nonempty ∧ interior (closure U) = U) ∧
      (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ Q, U ⊆ V) ∧
      ∀ U ∈ Q, ∀ V ∈ Q, V ⊆ U → V ≠ U → closure V ⊆ U := by
  have hstep (ξ : J) (prior : ∀ η : J, η < ξ → Set X) : ∃ V, Good W ξ prior V := by
    by_cases h : ∃ η, ∃ h : η < ξ, (prior η h).Nonempty ∧ prior η h ⊆ W ξ
    · exact ⟨∅, Or.inl ⟨h, rfl⟩⟩
    obtain ⟨hξ, y, hy⟩ := hW ξ
    let ι := {η : J // ∃ h : η < ξ, prior η h ⊆ W η}
    let A : ι → Set X := fun i ↦ prior i.val i.property.choose
    have hA : {i | y ∈ A i}.Countable :=
      ((hc y).preimage_of_injOn (f := fun i : ι ↦ i.val) Subtype.val_injective.injOn).mono
        fun i hi ↦ i.property.choose_spec hi
    obtain ⟨V, hyV, hV, hVW, hVA⟩ := exists_regular_nhd hξ hy A hA
    exact ⟨V, Or.inr ⟨h, ⟨y, hyV⟩, hV, hVW, fun η hη hsub hVη ↦ hVA ⟨η, hη, hsub⟩ hVη⟩⟩
  choose step hstep using hstep
  let U : J → Set X := (wellFounded_lt (α := J)).fix step
  have hU (ξ : J) : Good W ξ (fun η _ ↦ U η) (U ξ) := by
    have h1 : U ξ = step ξ fun η _ ↦ U η := (wellFounded_lt (α := J)).fix_eq step ξ
    rw [h1]
    exact hstep ξ _
  have hsub (ξ : J) : U ξ ⊆ W ξ := by
    rcases hU ξ with h | h
    · rw [h.2]
      exact empty_subset _
    · exact subset_closure.trans h.2.2.2.1
  refine ⟨{V | V.Nonempty ∧ ∃ ξ, U ξ = V}, ?_, fun O hO hne ↦ ?_, ?_⟩
  · rintro V ⟨hV, ξ, rfl⟩
    rcases hU ξ with h | h
    · exact absurd h.2 hV.ne_empty
    · exact ⟨hV, h.2.2.1⟩
  · obtain ⟨ξ, hξ⟩ := hbase O hO hne
    rcases hU ξ with ⟨⟨η, _, h1, h2⟩, -⟩ | h
    · exact ⟨U η, ⟨h1, η, rfl⟩, h2.trans hξ⟩
    · exact ⟨U ξ, ⟨h.2.1, _, rfl⟩, (hsub _).trans hξ⟩
  · rintro _ ⟨hξ, ξ, rfl⟩ _ ⟨hζ, ζ, rfl⟩ hle hne
    rcases lt_trichotomy ξ ζ with h | h | h
    · rcases hU ζ with h1 | h1
      · exact absurd h1.2 hζ.ne_empty
      · exact h1.2.2.2.2 ξ h (hsub ξ) hle
    · exact absurd (by rw [h]) hne
    · rcases hU ξ with h1 | h1
      · exact absurd h1.2 hξ.ne_empty
      · exact absurd ⟨ζ, h, hζ, hle.trans (hsub ξ)⟩ h1.1

/-- A point-countable `π`-base yields a `π`-base of regular open sets in which all proper inclusions
are strong. -/
theorem exists_strong_piBase {P : Set (Set X)} (hP : ∀ U ∈ P, IsOpen U ∧ U.Nonempty)
    (hbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V)
    (hc : ∀ x : X, {U ∈ P | x ∈ U}.Countable) :
    ∃ Q : Set (Set X), (∀ U ∈ Q, U.Nonempty ∧ interior (closure U) = U) ∧
      (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ Q, U ⊆ V) ∧
      ∀ U ∈ Q, ∀ V ∈ Q, V ⊆ U → V ≠ U → closure V ⊆ U := by
  obtain ⟨J, _, _, ⟨e⟩⟩ : ∃ (J : Type) (_ : LinearOrder J) (_ : WellFoundedLT J),
      Nonempty (J ≃ P) :=
    ⟨(Cardinal.mk P).ord.ToType, inferInstance, inferInstance,
      Cardinal.eq.1 (Cardinal.mk_ord_toType _)⟩
  refine exists_strong_piBase_of_wellFounded (fun j ↦ (e j).val)
    (fun j ↦ hP _ (e j).property) (fun V hV hne ↦ ?_) fun x ↦ ?_
  · obtain ⟨U, hU, hUV⟩ := hbase V hV hne
    exact ⟨e.symm ⟨U, hU⟩, by rwa [e.apply_symm_apply]⟩
  · exact ((hc x).preimage_of_injOn (f := fun j ↦ (e j).val)
      (Subtype.val_injective.comp e.injective).injOn).mono fun j hj ↦ by
        exact ⟨(e j).property, hj⟩

/-- If every nonempty closed `G_δ`-set contains a point which is a `G_δ`-set, then these points form
a dense set. -/
theorem dense_gDeltaPoints
    (hG : ∀ Z : Set X, IsClosed Z → IsGδ Z → Z.Nonempty → (Z ∩ gDeltaPoints X).Nonempty) :
    Dense (gDeltaPoints X) := by
  refine dense_iff_inter_open.2 fun W hW ⟨x, hx⟩ ↦ ?_
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hW.isClosed_compl
    (isClosed_singleton (x := x)) (disjoint_singleton_right.2 fun h ↦ h hx)
  obtain ⟨y, hy, hyG⟩ := hG (f ⁻¹' {1}) (isClosed_singleton.preimage f.continuous)
    ((isClosed_singleton (x := (1 : ℝ))).isGδ.preimage f.continuous) ⟨x, hf1 (mem_singleton x)⟩
  refine ⟨y, ?_, hyG⟩
  by_contra hyW
  have h1 : f y = 1 := hy
  rw [hf0 hyW] at h1
  exact zero_ne_one h1

/-- If a compact Hausdorff space has a point-countable `π`-base, and its `G_δ`-points meet every
nonempty closed `G_δ`-set, then the subspace of `G_δ`-points is pseudocomplete. -/
theorem isPseudocomplete_gDeltaPoints {P : Set (Set X)} (hP : ∀ U ∈ P, IsOpen U ∧ U.Nonempty)
    (hbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V)
    (hc : ∀ x : X, {U ∈ P | x ∈ U}.Countable)
    (hG : ∀ Z : Set X, IsClosed Z → IsGδ Z → Z.Nonempty → (Z ∩ gDeltaPoints X).Nonempty) :
    IsPseudocomplete (gDeltaPoints X) := by
  have hd := dense_gDeltaPoints hG
  obtain ⟨Q, hQ, hQbase, hstrong⟩ := exists_strong_piBase hP hbase hc
  have hopen {U : Set X} (hU : U ∈ Q) : IsOpen U := by
    rw [← (hQ U hU).2]
    exact isOpen_interior
  have hmeet {U : Set X} (hU : U ∈ Q) : ∃ y ∈ U, y ∈ gDeltaPoints X :=
    dense_iff_inter_open.1 hd U (hopen hU) (hQ U hU).1
  refine ⟨fun U hU ⟨x, hx⟩ ↦ ?_, fun _ ↦ {V | ∃ U ∈ Q, Subtype.val ⁻¹' U = V}, fun _ ↦ ⟨?_, ?_⟩, ?_⟩
  · obtain ⟨T, hT, hTc, hTU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    exact ⟨interior T, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 hT⟩,
      (closure_minimal interior_subset hTc).trans hTU⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨y, hyU, hyG⟩ := hmeet hU
    exact ⟨(hopen hU).preimage continuous_subtypeVal, ⟨⟨y, hyG⟩, hyU⟩⟩
  · rintro W hW ⟨x, hx⟩
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨U, hU, hUW⟩ := hQbase W' hW' ⟨x, hx⟩
    exact ⟨_, ⟨U, hU, rfl⟩, preimage_mono hUW⟩
  · intro V hV hcl
    choose U hU hUV using hV
    have hstep (n : ℕ) : U (n + 1) ⊆ U n := by
      have h1 : U (n + 1) ∩ gDeltaPoints X ⊆ U n := by
        rintro y ⟨hy, hyG⟩
        have h2 : (⟨y, hyG⟩ : gDeltaPoints X) ∈ V n :=
          hcl n (subset_closure (by rw [← hUV (n + 1)]; exact hy))
        rw [← hUV n] at h2
        exact h2
      have h3 : U (n + 1) ⊆ closure (U n) :=
        (hd.open_subset_closure_inter (hopen (hU (n + 1)))).trans (closure_mono h1)
      rw [← (hQ _ (hU n)).2]
      exact interior_maximal h3 (hopen (hU (n + 1)))
    have hanti : Antitone U := antitone_nat_of_succ_le hstep
    obtain ⟨y, hyG, hy⟩ : ∃ y ∈ gDeltaPoints X, ∀ n, y ∈ U n := by
      by_cases hcase : ∃ m, ∀ n, m ≤ n → U (n + 1) = U n
      · obtain ⟨m, hm⟩ := hcase
        obtain ⟨y, hyU, hyG⟩ := hmeet (hU m)
        have h1 (n : ℕ) (hn : m ≤ n) : U n = U m := by
          induction n, hn using Nat.le_induction with
          | base => rfl
          | succ n hn ih => rw [hm n hn, ih]
        refine ⟨y, hyG, fun n ↦ ?_⟩
        have h2 : y ∈ U (max m n) := by
          rw [h1 _ (le_max_left m n)]
          exact hyU
        exact hanti (le_max_right m n) h2
      · push Not at hcase
        have hZ : ⋂ n, closure (U n) = ⋂ n, U n := by
          refine Subset.antisymm (fun x hx ↦ mem_iInter.2 fun n ↦ ?_)
            (iInter_mono fun n ↦ subset_closure)
          obtain ⟨k, hk, hne⟩ := hcase n
          exact hanti hk (hstrong _ (hU k) _ (hU (k + 1)) (hstep k) hne (mem_iInter.1 hx (k + 1)))
        have hne : (⋂ n, closure (U n)).Nonempty :=
          IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
            (Antitone.directed_ge fun a b hab ↦ closure_mono (hanti hab))
            (fun n ↦ (hQ _ (hU n)).1.closure) (fun n ↦ isClosed_closure.isCompact)
            fun n ↦ isClosed_closure
        obtain ⟨y, hy, hyG⟩ := hG (⋂ n, closure (U n)) (isClosed_iInter fun n ↦ isClosed_closure)
          (by rw [hZ]; exact IsGδ.iInter_of_isOpen fun n ↦ hopen (hU n)) hne
        rw [hZ] at hy
        exact ⟨y, hyG, mem_iInter.1 hy⟩
    refine ⟨⟨y, hyG⟩, mem_iInter.2 fun n ↦ ?_⟩
    rw [← hUV n]
    exact hy n

/-- The subspace of `G_δ`-points of a Corson compact space is pseudocomplete. -/
theorem op2651 : TkachukCorsonCompactFcPseudocomplete := by
  intro X _ _ _ hX
  obtain ⟨K⟩ := Retractions.nonempty_corsonCoordinates hX
  obtain ⟨P, hP, hbase, hc⟩ := CorsonPiBase.exists_pointCountable_piBase K
  exact isPseudocomplete_gDeltaPoints hP hbase hc fun Z hZ hG hne ↦
    let ⟨y, hy, hyG⟩ := CorsonPiBase.exists_isGδ_singleton K hZ hG hne
    ⟨y, hy, hyG⟩

end TopologyByExample.OpenProblems.Resolved.CorsonPseudocomplete
