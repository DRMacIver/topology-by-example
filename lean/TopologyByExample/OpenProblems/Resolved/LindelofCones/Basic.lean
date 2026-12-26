/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonSouslinQ.Answers

/-!
# Lindelöf cones

The principle LC of *Lindelöf cones* says that there are a compact hereditarily Lindelöf Hausdorff
space and a point-countable family of `ℵ₁` distinct nonempty clopen sets, the *cones*, which
together with countably many further clopen sets separate the points. The union of any subfamily
of the cones is the union of a countable subfamily.

The strong form of LC also asks for *finite selections*: if a set `D n` of indices is given for
each `n`, then there are finite sets `F n ⊆ D n` such that for each index `a` and almost all `n`,
if `a ∈ D n` then the cone of `a` is covered by the cones of the members of `F n`. If `𝔟 > ℵ₁`
then the two forms are equivalent. A Souslin tree gives the strong form.

The strong form of LC and an uncountable `Q`-set give a completely normal Corson compactum which is
not hereditarily paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.ConeSpaces

open CardinalCharacteristics GruenhageKoszmider SuslinLine OpenProblems.FrontierMined

/-- There are `ℵ₁` countable ordinals. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- A compact hereditarily Lindelöf Hausdorff space with a point-countable family of `ℵ₁` distinct
nonempty clopen sets `C a` which, with countably many further clopen sets `B n`, separate the
points. -/
structure IsConeSpace (Y : Type) [TopologicalSpace Y] (C : OmegaOne → Set Y) (B : ℕ → Set Y) :
    Prop where
  compact : CompactSpace Y
  haus : T2Space Y
  lindelof : HereditarilyLindelofSpace Y
  clopen : ∀ a, IsClopen (C a)
  nonempty : ∀ a, (C a).Nonempty
  inj : Function.Injective C
  countable : ∀ y, {a | y ∈ C a}.Countable
  clopen' : ∀ n, IsClopen (B n)
  separates : ∀ x y, (∀ a, x ∈ C a ↔ y ∈ C a) → (∀ n, x ∈ B n ↔ y ∈ B n) → x = y

/-- The principle LC of Lindelöf cones. -/
def LindelofCones : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (C : OmegaOne → Set Y) (B : ℕ → Set Y), IsConeSpace Y C B

/-- For all sets `D n` of indices there are finite subsets `F n` such that each set `C a` is
covered, for almost all `n` with `a ∈ D n`, by the sets with indices in `F n`. -/
def FiniteSelections {Y : Type} (C : OmegaOne → Set Y) : Prop :=
  ∀ D : ℕ → Set OmegaOne, ∃ F : ℕ → Set OmegaOne, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ D n) ∧
    ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n → C a ⊆ ⋃ b ∈ F n, C b

/-- The strong form of the principle of Lindelöf cones, with finite selections. -/
def StrongLindelofCones : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (C : OmegaOne → Set Y) (B : ℕ → Set Y),
    IsConeSpace Y C B ∧ FiniteSelections C

theorem StrongLindelofCones.lindelofCones (h : StrongLindelofCones) : LindelofCones :=
  let ⟨Y, t, C, B, h, _⟩ := h
  ⟨Y, t, C, B, h⟩

namespace IsConeSpace

variable {Y : Type} [TopologicalSpace Y] {C : OmegaOne → Set Y} {B : ℕ → Set Y}

/-- Any nonempty set of indices has a sequence of members such that each cone of the set is
covered by the cones of finitely many members of the sequence. -/
theorem exists_enum (h : IsConeSpace Y C B) {S : Set OmegaOne} (hS : S.Nonempty) :
    ∃ e : ℕ → OmegaOne, (∀ i, e i ∈ S) ∧ ∀ a ∈ S, ∃ m, C a ⊆ ⋃ i ∈ Iic m, C (e i) := by
  have := h.compact
  have := h.lindelof
  obtain ⟨J, hJ, hJS⟩ := (HereditarilyLindelofSpace.isLindelof
    (⋃ a : S, C a)).elim_countable_subcover (fun a : S ↦ C a) (fun a ↦ (h.clopen a).isOpen)
      Subset.rfl
  have : Nonempty S := hS.to_subtype
  obtain ⟨e, he⟩ : ∃ e : ℕ → S, J ⊆ range e := by
    rcases J.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ Classical.arbitrary S, empty_subset _⟩
    · obtain ⟨e, rfl⟩ := hJ.exists_eq_range hne
      exact ⟨e, Subset.rfl⟩
  refine ⟨fun i ↦ e i, fun i ↦ (e i).property, fun a ha ↦ ?_⟩
  obtain ⟨t, ht⟩ := (h.clopen a).isClosed.isCompact.elim_finite_subcover (fun i ↦ C (e i))
    (fun i ↦ (h.clopen _).isOpen) fun y hy ↦ by
      obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hJS (mem_iUnion.2 ⟨⟨a, ha⟩, hy⟩))
      obtain ⟨i, rfl⟩ := he hb
      exact mem_iUnion.2 ⟨i, hyb⟩
  obtain ⟨m, hm⟩ := t.bddAbove
  exact ⟨m, ht.trans (biUnion_subset_biUnion_left fun i hi ↦ hm hi)⟩

/-- All sets `D i` of indices have sequences of members as in `exists_enum`, where the number of
members needed for the cone of `a` is given by a function `f a`. -/
theorem exists_enums {ι : Type*} (h : IsConeSpace Y C B) (D : ι → Set OmegaOne) :
    ∃ (e : ι → ℕ → OmegaOne) (f : OmegaOne → ι → ℕ), ∀ a n, a ∈ D n →
      (∀ i, e n i ∈ D n) ∧ C a ⊆ ⋃ i ∈ Iic (f a n), C (e n i) := by
  have key : ∀ n, ∃ e : ℕ → OmegaOne, (D n).Nonempty →
      (∀ i, e i ∈ D n) ∧ ∀ a ∈ D n, ∃ m, C a ⊆ ⋃ i ∈ Iic m, C (e i) := by
    intro n
    by_cases hD : (D n).Nonempty
    · obtain ⟨e, he⟩ := h.exists_enum hD
      exact ⟨e, fun _ ↦ he⟩
    · exact ⟨fun _ ↦ ⊥, fun h ↦ (hD h).elim⟩
  choose e he using key
  have key' : ∀ a n, ∃ m, a ∈ D n → C a ⊆ ⋃ i ∈ Iic m, C (e n i) := by
    intro a n
    by_cases ha : a ∈ D n
    · obtain ⟨m, hm⟩ := (he n ⟨a, ha⟩).2 a ha
      exact ⟨m, fun _ ↦ hm⟩
    · exact ⟨0, fun h ↦ (ha h).elim⟩
  choose f hf using key'
  exact ⟨e, f, fun a n ha ↦ ⟨(he n ⟨a, ha⟩).1, hf a n ha⟩⟩

omit [TopologicalSpace Y] in
/-- Finite selections given by the first `g n` members of a sequence for each `n`. -/
theorem exists_finiteSelections {D : ℕ → Set OmegaOne} (e : ℕ → ℕ → OmegaOne) (g : ℕ → ℕ)
    (h : ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n →
      (∀ i, e n i ∈ D n) ∧ C a ⊆ ⋃ i ∈ Iic (g n), C (e n i)) :
    ∃ F : ℕ → Set OmegaOne, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ D n) ∧
      ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n → C a ⊆ ⋃ b ∈ F n, C b := by
  refine ⟨fun n ↦ {b ∈ D n | ∃ i ≤ g n, e n i = b}, fun n ↦ ?_, fun n b hb ↦ hb.1, fun a ↦ ?_⟩
  · exact ((finite_Iic (g n)).image (e n)).subset fun b hb ↦ hb.2
  · obtain ⟨k, hk⟩ := h a
    refine ⟨k, fun n hn ha y hy ↦ ?_⟩
    obtain ⟨hD, hC⟩ := hk n hn ha
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hC hy)
    exact mem_iUnion₂.2 ⟨e n i, ⟨hD i, i, hi, rfl⟩, hyi⟩

/-- If `𝔟 > ℵ₁`, then all cones have finite selections. -/
theorem finiteSelections (h : IsConeSpace Y C B) (hb : ℵ₁ < boundingNumber) :
    FiniteSelections C := by
  intro D
  obtain ⟨e, f, hf⟩ := h.exists_enums D
  have hc : #(range f) ≤ ℵ₁ := mk_range_le.trans mk_omegaOne.le
  obtain ⟨g, hg⟩ : IsEventuallyBounded (range f) := by
    by_contra hn
    exact (IsUnbounded.boundingNumber_le hn |>.trans hc).not_gt hb
  refine exists_finiteSelections e g fun a ↦ ?_
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hg (f a) (mem_range_self a))
  exact ⟨k, fun n hn ha ↦ ⟨(hf a n ha).1, (hf a n ha).2.trans
    (biUnion_subset_biUnion_left fun i hi ↦ le_trans hi (hk n hn))⟩⟩

/-- The cones, the further clopen sets and the whole space, as a separating family. -/
def label (C : OmegaOne → Set Y) (B : ℕ → Set Y) : Option (OmegaOne ⊕ ℕ) → Set Y
  | none => univ
  | some (.inl a) => C a
  | some (.inr n) => B n

/-- The space of cones as a level of the construction of compacta. -/
noncomputable def layer (h : IsConeSpace Y C B) : Layer (Option (OmegaOne ⊕ ℕ)) :=
  have := h.compact
  have := h.haus
  have := h.lindelof
  have : PerfectlyNormalSpace Y :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  { Pt := Y
    cone := label C B
    clopen := fun
      | none => isClopen_univ
      | some (.inl a) => h.clopen a
      | some (.inr n) => h.clopen' n
    base := none
    root := rfl
    separates := fun x y hxy ↦ h.separates x y (fun a ↦ hxy (some (.inl a)))
      fun n ↦ hxy (some (.inr n)) }

theorem countable_label (h : IsConeSpace Y C B) (y : Y) : {w | y ∈ label C B w}.Countable := by
  refine ((countable_singleton none).union (((h.countable y).image fun a ↦ some (.inl a)).union
    (countable_range fun n : ℕ ↦ some (.inr n)))).mono ?_
  rintro (_ | a | n) hw
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨a, hw, rfl⟩)
  · exact Or.inr (Or.inr ⟨n, rfl⟩)

end IsConeSpace

/-- If `𝔟 > ℵ₁`, then the two forms of the principle of Lindelöf cones are equivalent. -/
theorem LindelofCones.strong (h : LindelofCones) (hb : ℵ₁ < boundingNumber) :
    StrongLindelofCones :=
  let ⟨Y, t, C, B, h⟩ := h
  ⟨Y, t, C, B, h, h.finiteSelections hb⟩

/-- Different nodes of a Souslin tree have different sets of paths. -/
theorem pathCone_injective (T : BinarySouslinTree) : Function.Injective T.pathCone := by
  have key : ∀ s t : T.Node, T.pathCone s = T.pathCone t → T.height s ≤ T.height t → s = t := by
    intro s t h hle
    obtain ⟨x, hx⟩ := BinarySouslinTree.pathCone_nonempty s
    have hst : T.Prefix s t := (BinarySouslinTree.Path.total hx (h ▸ hx)).elim id fun hts ↦
      (T.eq_of_prefix_of_height_le hts hle).symm ▸ T.prefix_refl _
    rcases hle.eq_or_lt with he | hlt
    · exact T.eq_of_prefix_of_height_le hst he.ge
    · exfalso
      rcases BinarySouslinTree.left_or_right hst hlt with hl | hr
      · obtain ⟨y, hy⟩ := BinarySouslinTree.pathCone_nonempty (T.right s)
        have hyt : y ∈ T.pathCone t :=
          h ▸ BinarySouslinTree.pathCone_anti (T.prefix_right s) hy
        rcases BinarySouslinTree.Path.total hy (BinarySouslinTree.pathCone_anti hl hyt) with h | h
        · exact BinarySouslinTree.not_left_and_right (T.prefix_refl _) h
        · exact BinarySouslinTree.not_left_and_right h (T.prefix_refl _)
      · obtain ⟨y, hy⟩ := BinarySouslinTree.pathCone_nonempty (T.left s)
        have hyt : y ∈ T.pathCone t :=
          h ▸ BinarySouslinTree.pathCone_anti (T.prefix_left s) hy
        rcases BinarySouslinTree.Path.total hy (BinarySouslinTree.pathCone_anti hr hyt) with h | h
        · exact BinarySouslinTree.not_left_and_right h (T.prefix_refl _)
        · exact BinarySouslinTree.not_left_and_right (T.prefix_refl _) h
  intro s t h
  rcases le_total (T.height s) (T.height t) with hle | hle
  · exact key s t h hle
  · exact (key t s h.symm hle).symm

/-- A Souslin tree has `ℵ₁` nodes. -/
theorem nonempty_equiv_node (T : BinarySouslinTree) : Nonempty (OmegaOne ≃ T.Node) := by
  choose t ht using fun a : OmegaOne ↦ T.normal T.root a (T.height_root ▸ bot_le)
  have hinj : Function.Injective t := fun a b h ↦ by rw [← (ht a).1, ← (ht b).1, h]
  refine Cardinal.eq.1 (le_antisymm (mk_le_of_injective hinj) ?_)
  have hU : (univ : Set T.Node) = ⋃ a, {t | T.height t = a} :=
    (eq_univ_of_forall fun t ↦ mem_iUnion.2 ⟨T.height t, rfl⟩).symm
  rw [← mk_univ (α := T.Node), hU]
  refine (mk_iUnion_le _).trans (mul_le_of_le ?_ ?_ ?_)
  · exact mk_omegaOne ▸ aleph0_le_aleph 1
  · exact le_rfl
  · exact ciSup_le' fun a ↦ (le_aleph0_iff_set_countable.2 (T.level_countable a)).trans
      (mk_omegaOne ▸ aleph0_le_aleph 1)

/-- A Souslin tree gives Lindelöf cones with finite selections. -/
theorem strongLindelofCones_of_souslinTree (hT : ExistsBinarySouslinTree) :
    StrongLindelofCones := by
  obtain ⟨T⟩ := hT
  obtain ⟨e⟩ := nonempty_equiv_node T
  refine ⟨T.Path, inferInstance, fun a ↦ T.pathCone (e a), fun _ ↦ univ,
    { compact := inferInstance
      haus := inferInstance
      lindelof := inferInstance
      clopen := fun a ↦ BinarySouslinTree.isClopen_pathCone _
      nonempty := fun a ↦ BinarySouslinTree.pathCone_nonempty _
      inj := (pathCone_injective T).comp e.injective
      countable := fun y ↦ (BinarySouslinTree.countable_path y).preimage e.injective
      clopen' := fun _ ↦ isClopen_univ
      separates := fun x y h _ ↦ BinarySouslinTree.Path.ext_pathCone fun t ↦ by
        simpa only [e.apply_symm_apply] using h (e.symm t) }, fun D ↦ ?_⟩
  obtain ⟨F, hf, hsub, hcov⟩ := CorsonSouslinQ.exists_finite_selections T e.injective D
  refine ⟨F, hf, hsub, fun a ↦ ?_⟩
  obtain ⟨k, hk⟩ := hcov a
  refine ⟨k, fun n hn hna ↦ ?_⟩
  obtain ⟨b, hb, hba⟩ := hk n hn hna
  exact (BinarySouslinTree.pathCone_anti hba).trans
    (subset_biUnion_of_mem (u := fun b ↦ T.pathCone (e b)) hb)

/-- Lindelöf cones with finite selections and an uncountable `Q`-set give a system of clopen sets
indexed by `ω₁`, where each point of a level is in countably many of the clopen sets. -/
theorem StrongLindelofCones.exists_system (h : StrongLindelofCones)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ∃ G : System OmegaOne, ∀ n x, {w | x ∈ (G.L n).cone w}.Countable := by
  obtain ⟨Y, _, C, B, h, hsel⟩ := h
  obtain ⟨Q, hunc, hq⟩ := hQ
  obtain ⟨X, hu, hs⟩ := CorsonSouslinQ.exists_supports hunc hq
  refine ⟨{ Label := Option (OmegaOne ⊕ ℕ), L := fun _ ↦ h.layer, X := X, unbounded := hu,
            split := hs, word := fun a _ ↦ some (.inl a), nonempty := fun a _ _ ↦ h.nonempty a,
            inj := fun _ _ _ _ _ he ↦ Sum.inl.inj (Option.some.inj he),
            cover := fun S ↦ ?_ }, fun _ ↦ h.countable_label⟩
  obtain ⟨F, hf, hsub, hcov⟩ := hsel fun n ↦ {b | b ∈ S ∧ n ∈ X b}
  refine ⟨F, hf, hsub, fun a ha ↦ ?_⟩
  obtain ⟨k, hk⟩ := hcov a
  exact ⟨k, fun n hn hna ↦ hk n hn ⟨ha, hna⟩⟩

/-- If there are Lindelöf cones with finite selections and an uncountable `Q`-set, then there is a
completely normal Corson compactum which is not hereditarily paracompact. -/
theorem StrongLindelofCones.exists_corsonCompactum (h : StrongLindelofCones)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ChFrontier24NotHparAndT5AndCorson := by
  obtain ⟨G, hG⟩ := h.exists_system hQ
  exact ⟨OnePoint (Space G), inferInstance, inferInstance, inferInstance,
    not_hereditarilyParacompact G, completelyNormal G, corson G hG⟩

/-- If there are Lindelöf cones and an uncountable `Q`-set and `𝔟 > ℵ₁`, then there is a completely
normal Corson compactum which is not hereditarily paracompact. -/
theorem LindelofCones.exists_corsonCompactum (h : LindelofCones) (hb : ℵ₁ < boundingNumber)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ChFrontier24NotHparAndT5AndCorson :=
  (h.strong hb).exists_corsonCompactum hQ

end TopologyByExample.ConeSpaces
