/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Spaces.CantorSetPerfect

/-!
# A tree of Cantor sets under CH

Under CH the Cantor space has a countable dense set `D` and an `ω₁`-sequence of pairwise disjoint
copies of itself such that every open set containing `D` contains all but countably many of the
copies. Iterating gives a tree, indexed by the finite sequences of countable ordinals, of Cantor
sets in the real line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CantorTree

open OrdinalCombinatorics

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- Recursion of length `ω₁` with a property of the values. -/
theorem exists_rec {T : Type} (Ok : T → Prop) (P : ∀ α : Ω₁, (∀ γ < α, T) → T → Prop)
    (h : ∀ α (prev : ∀ γ < α, T), (∀ γ hγ, Ok (prev γ hγ)) → ∃ t, Ok t ∧ P α prev t) :
    ∃ F : Ω₁ → T, ∀ α, Ok (F α) ∧ P α (fun γ _ => F γ) (F α) := by
  classical
  have hne : Nonempty Ω₁ := inferInstance
  obtain ⟨t0⟩ : Nonempty T := by
    let α := (wellFounded_lt (α := Ω₁)).min Set.univ ⟨hne.some, mem_univ _⟩
    obtain ⟨t, -⟩ := h α (fun γ hγ => (WellFounded.not_lt_min _ _ (mem_univ γ) hγ).elim)
      fun γ hγ => (WellFounded.not_lt_min _ _ (mem_univ γ) hγ).elim
    exact ⟨t⟩
  let G : ∀ α : Ω₁, (∀ γ < α, T) → T := fun α prev =>
    if h : ∃ t, Ok t ∧ P α prev t then h.choose else t0
  let F : Ω₁ → T := (wellFounded_lt (α := Ω₁)).fix G
  have hF : ∀ α, F α = G α fun γ _ => F γ := fun α => WellFounded.fix_eq _ _ _
  refine ⟨F, fun α => ?_⟩
  induction α using (wellFounded_lt (α := Ω₁)).induction with
  | _ α ih =>
  have hex := h α (fun γ _ => F γ) fun γ hγ => (ih γ hγ).1
  have : F α = hex.choose := by
    rw [hF α]
    exact dite_eq_left hex
  rw [this]
  exact hex.choose_spec

/-- Countably many closed sets with empty interior are avoided by a copy of the Cantor space. -/
theorem exists_copy {ι : Type} [Countable ι] (N : ι → Set (ℕ → Bool)) (hc : ∀ i, IsClosed (N i))
    (hi : ∀ i, interior (N i) = ∅) :
    ∃ f : (ℕ → Bool) → (ℕ → Bool), Continuous f ∧ Function.Injective f ∧
      ∀ i, Disjoint (range f) (N i) := by
  have : PolishSpace (ℕ → Bool) := {}
  let G : Set (ℕ → Bool) := ⋂ i, (N i)ᶜ
  have hG : IsGδ G := .iInter_of_isOpen fun i => (hc i).isOpen_compl
  have hunc : ¬ G.Countable := by
    intro hcount
    have : Countable G := hcount.to_subtype
    let M : ι ⊕ G → Set (ℕ → Bool) := Sum.elim N fun g => {g.val}
    have hM : ⋃ i, M i = Set.univ := by
      refine eq_univ_of_forall fun x => ?_
      by_cases hx : x ∈ G
      · exact mem_iUnion.2 ⟨Sum.inr ⟨x, hx⟩, rfl⟩
      · simp only [G, mem_iInter, mem_compl_iff, not_forall, not_not] at hx
        obtain ⟨i, hx⟩ := hx
        exact mem_iUnion.2 ⟨Sum.inl i, hx⟩
    obtain ⟨i, hint⟩ := nonempty_interior_of_iUnion_of_closed (f := M) (by
      rintro (i | g)
      · exact hc i
      · exact isClosed_singleton) hM
    rcases i with i | g
    · exact hint.ne_empty (hi i)
    · exact hint.ne_empty (interior_singleton g.val)
  have := hG.polishSpace
  obtain ⟨f, -, hf, hinj⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (C := (Set.univ : Set G)) (by rwa [countable_univ_iff, countable_coe_iff])
  refine ⟨fun x => (f x).val, continuous_subtypeVal.comp hf, Subtype.val_injective.comp hinj,
    fun i => disjoint_left.2 ?_⟩
  rintro _ ⟨x, rfl⟩ hx
  exact mem_iInter.1 (f x).property i hx

/-- Under CH the open supersets of a set in the Cantor space are enumerated in type `ω₁`. -/
theorem exists_open_enumeration (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (D : Set (ℕ → Bool)) :
    ∃ U : Ω₁ → Set (ℕ → Bool), (∀ α, IsOpen (U α) ∧ D ⊆ U α) ∧
      ∀ O, IsOpen O → D ⊆ O → ∃ α, U α = O := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis (ℕ → Bool)
  let I := {S : Set B // D ⊆ ⋃ s ∈ S, s.val}
  have key : ∀ O, IsOpen O → D ⊆ O → ∃ S : I, ⋃ s ∈ S.val, s.val = O := by
    intro O hO hDO
    have he : ⋃ s ∈ {s : B | s.val ⊆ O}, s.val = O := by
      refine subset_antisymm (iUnion₂_subset fun s hs => hs) fun x hx => ?_
      obtain ⟨s, hs, hxs, hsO⟩ := hB.exists_subset_of_mem_open hx hO
      exact mem_iUnion₂.2 ⟨⟨s, hs⟩, hsO, hxs⟩
    exact ⟨⟨_, he.symm ▸ hDO⟩, he⟩
  have : Nonempty I := by
    obtain ⟨S, -⟩ := key Set.univ isOpen_univ (subset_univ D)
    exact ⟨S⟩
  have hBc' : #B ≤ ℵ₀ := hBc.le_aleph0
  have hI : #I ≤ #Ω₁ := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_set, RudinDowker.cardinal_index]
    calc (2 : Cardinal.{0}) ^ #B ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hBc'
      _ = 𝔠 := two_power_aleph0
      _ = _ := by simpa using hCH
  obtain ⟨g⟩ := Cardinal.le_def _ _ |>.1 hI
  refine ⟨fun α => ⋃ s ∈ (Function.invFun g α).val, s.val, fun α => ⟨?_, ?_⟩, fun O hO hDO => ?_⟩
  · exact isOpen_iUnion fun s => isOpen_iUnion fun _ => hB.isOpen s.property
  · exact (Function.invFun g α).property
  · obtain ⟨S, hS⟩ := key O hO hDO
    refine ⟨g S, ?_⟩
    dsimp only
    rw [Function.leftInverse_invFun g.injective S]
    exact hS

/-- The one-step construction. -/
theorem exists_step (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (D : Set (ℕ → Bool)) (f : Ω₁ → (ℕ → Bool) → (ℕ → Bool)), D.Countable ∧
      (∀ α, Continuous (f α) ∧ Function.Injective (f α)) ∧
      (∀ α β, α ≠ β → Disjoint (range (f α)) (range (f β))) ∧
      ∀ O, IsOpen O → D ⊆ O → {α | ¬ range (f α) ⊆ O}.Countable := by
  obtain ⟨D, hD, hDd⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  obtain ⟨U, hU, hUs⟩ := exists_open_enumeration hCH D
  have hcompl : ∀ S : Set (ℕ → Bool), Disjoint S D → interior S = ∅ := fun S hS => by
    by_contra hne
    obtain ⟨x, hx, hxD⟩ := hDd.inter_open_nonempty _ isOpen_interior
      (ne_empty_iff_nonempty.1 hne)
    exact disjoint_left.1 hS (interior_subset hx) hxD
  obtain ⟨f, hf⟩ := exists_rec
    (fun f : (ℕ → Bool) → (ℕ → Bool) =>
      Continuous f ∧ Function.Injective f ∧ Disjoint (range f) D)
    (fun α prev f => (∀ γ hγ, Disjoint (range f) (range (prev γ hγ))) ∧
      ∀ γ < α, range f ⊆ U γ) (by
    intro α prev hprev
    have : Countable (Iio α) := (to_countable (Iio α)).to_subtype
    have : Countable D := hD.to_subtype
    let N : (Iio α ⊕ Iio α) ⊕ D → Set (ℕ → Bool) :=
      Sum.elim (Sum.elim (fun γ => range (prev γ.val γ.property)) fun γ => (U γ.val)ᶜ)
        fun d => {d.val}
    obtain ⟨f, h1, h2, h3⟩ := exists_copy N (by
      rintro ((γ | γ) | d)
      · exact (isCompact_range (hprev γ.val γ.property).1).isClosed
      · exact (hU γ.val).1.isClosed_compl
      · exact isClosed_singleton) (by
      rintro ((γ | γ) | d)
      · exact hcompl _ (hprev γ.val γ.property).2.2
      · exact hcompl _ (disjoint_left.2 fun x hx hxD => hx ((hU γ.val).2 hxD))
      · exact interior_singleton d.val)
    refine ⟨f, ⟨h1, h2, disjoint_left.2 fun x hx hxD => ?_⟩, fun γ hγ => ?_, fun γ hγ => ?_⟩
    · exact disjoint_left.1 (h3 (Sum.inr ⟨x, hxD⟩)) hx rfl
    · exact h3 (Sum.inl (Sum.inl ⟨γ, hγ⟩))
    · exact fun x hx => not_not.1 fun hc =>
        disjoint_left.1 (h3 (Sum.inl (Sum.inr ⟨γ, hγ⟩))) hx hc)
  refine ⟨D, f, hD, fun α => ⟨(hf α).1.1, (hf α).1.2.1⟩, fun α β hne => ?_, fun O hO hDO => ?_⟩
  · rcases lt_or_gt_of_ne hne with h | h
    · exact ((hf β).2.1 α h).symm
    · exact (hf α).2.1 β h
  · obtain ⟨β, rfl⟩ := hUs O hO hDO
    obtain ⟨b, hb⟩ := exists_gt β
    refine (to_countable (Iio b)).mono fun α hα => ?_
    by_contra hc
    exact hα ((hf α).2.2 β (hb.trans_le (not_lt.1 hc)))

/-- The tree of Cantor sets in the line: `K s` is the compact set and `E s` its countable subset
at the node `s` (written with the last term first). -/
theorem exists_tree (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ K E : List Ω₁ → Set ℝ,
      (∀ s, IsCompact (K s) ∧ (K s).Nonempty) ∧ (∀ s, (E s).Countable ∧ E s ⊆ K s) ∧
      (∀ α s, K (α :: s) ⊆ K s) ∧
      (∀ α β s, α ≠ β → Disjoint (K (α :: s)) (K (β :: s))) ∧
      ∀ s O, IsOpen O → E s ⊆ O → {α | ¬ K (α :: s) ⊆ O}.Countable := by
  obtain ⟨D, f, hD, hf, hdisj, hO⟩ := exists_step hCH
  obtain ⟨φ, -, hφ, hφi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (C := (Set.univ : Set ℝ)) not_countable_univ
  let c : List Ω₁ → (ℕ → Bool) → ℝ := fun s =>
    List.rec φ (fun α _ g => g ∘ f α) s
  have hc : ∀ s, Continuous (c s) ∧ Function.Injective (c s) := fun s => by
    induction s with
    | nil => exact ⟨hφ, hφi⟩
    | cons α s ih => exact ⟨ih.1.comp (hf α).1, ih.2.comp (hf α).2⟩
  have hr : ∀ α s, range (c (α :: s)) = c s '' range (f α) := fun α s => range_comp _ _
  refine ⟨fun s => range (c s), fun s => c s '' D, fun s => ⟨isCompact_range (hc s).1,
    range_nonempty _⟩, fun s => ⟨hD.image _, image_subset_range _ _⟩, fun α s => ?_,
    fun α β s hne => ?_, fun s O hOo hEO => ?_⟩
  · dsimp only
    rw [hr]
    exact image_subset_range _ _
  · dsimp only
    rw [hr, hr]
    exact (disjoint_image_iff (hc s).2).2 (hdisj α β hne)
  · refine (hO (c s ⁻¹' O) (hOo.preimage (hc s).1) (image_subset_iff.1 hEO)).mono ?_
    intro α hα h
    apply hα
    dsimp only
    rw [hr]
    exact image_subset_iff.2 h

end TopologyByExample.OpenProblems.Resolved.CantorTree
