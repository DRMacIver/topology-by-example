/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# The small inductive dimension of subsets

For subsets `S` of a topological space we define the relation `D β S`, which says that
`1 + ind S ≤ β`: each point of `S` has arbitrarily small neighbourhoods `V` whose boundary in `S`
satisfies `D γ` for some `γ < β`. We compare it with the finite and transfinite dimensions of the
catalogue and prove that it is monotone under subspaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.IndRelation

open OpenProblems.QagtPartQ2

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The boundary of `V` in the subspace `S`. -/
def bd (S V : Set X) : Set X := (S ∩ closure (S ∩ V)) \ V

/-- The relation `1 + ind S ≤ β`. -/
def D (β : Ordinal.{0}) (S : Set X) : Prop :=
  ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∃ γ, ∃ _ : γ < β, D γ (bd S V)
termination_by β

/-- The relation `1 + ind_x S ≤ β`. -/
def At (β : Ordinal.{0}) (x : X) (S : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∃ γ < β, D γ (bd S V)

theorem D_iff {β : Ordinal.{0}} {S : Set X} : D β S ↔ ∀ x ∈ S, At β x S := by
  rw [D]
  simp only [At, exists_prop]

theorem D_empty (β : Ordinal.{0}) : D β (∅ : Set X) := D_iff.2 fun _ h ↦ h.elim

theorem eq_empty_of_D {S : Set X} (h : D 0 S) : S = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨V, -, -, -, γ, hγ, -⟩ := D_iff.1 h x hx univ isOpen_univ (mem_univ x)
  exact not_lt_zero hγ

theorem At.mono_index {β γ : Ordinal.{0}} (h : β ≤ γ) {x : X} {S : Set X} (hx : At β x S) :
    At γ x S := fun U hU hxU ↦ by
  obtain ⟨V, h1, h2, h3, δ, h4, h5⟩ := hx U hU hxU
  exact ⟨V, h1, h2, h3, δ, h4.trans_le h, h5⟩

theorem D.mono_index {β γ : Ordinal.{0}} (h : β ≤ γ) {S : Set X} (hS : D β S) : D γ S :=
  D_iff.2 fun x hx ↦ (D_iff.1 hS x hx).mono_index h

theorem preimage_bd {e : Y → X} (he : Continuous e) {S : Set X} {Z : Set Y} (hZ : Z ⊆ e ⁻¹' S)
    (V : Set X) : bd Z (e ⁻¹' V) ⊆ e ⁻¹' bd S V := fun _ hz ↦
  ⟨⟨hZ hz.1.1, map_mem_closure he hz.1.2 fun _ hw ↦ ⟨hZ hw.1, hw.2⟩⟩, hz.2⟩

/-- The dimension is monotone under inducing maps. -/
theorem D.of_isInducing {e : Y → X} (he : IsInducing e) : ∀ (β : Ordinal.{0}) {S : Set X}
    {Z : Set Y}, Z ⊆ e ⁻¹' S → D β S → D β Z := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro S Z hZ h
    refine D_iff.2 fun y hy U hU hyU ↦ ?_
    obtain ⟨U', hU', rfl⟩ := he.isOpen_iff.1 hU
    obtain ⟨V, hV, hyV, hVU, γ, hγ, hD⟩ := D_iff.1 h (e y) (hZ hy) U' hU' hyU
    refine ⟨e ⁻¹' V, hV.preimage he.continuous, hyV, preimage_mono hVU, γ, hγ,
      ih γ hγ (preimage_bd he.continuous hZ V) hD⟩

theorem D.mono {β : Ordinal.{0}} {S Z : Set X} (h : Z ⊆ S) (hS : D β S) : D β Z :=
  D.of_isInducing IsInducing.id β h hS

theorem At.of_isInducing {e : Y → X} (he : IsInducing e) {β : Ordinal.{0}} {S : Set X}
    {Z : Set Y} (hZ : Z ⊆ e ⁻¹' S) {y : Y} (h : At β (e y) S) : At β y Z := by
  intro U hU hyU
  obtain ⟨U', hU', rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨V, hV, hyV, hVU, γ, hγ, hD⟩ := h U' hU' hyU
  refine ⟨e ⁻¹' V, hV.preimage he.continuous, hyV, preimage_mono hVU, γ, hγ,
    D.of_isInducing he γ (preimage_bd he.continuous hZ V) hD⟩

/-- The dimension of a subspace, computed in the ambient space. -/
theorem D.image {e : Y → X} (he : IsEmbedding e) : ∀ (β : Ordinal.{0}) {Z : Set Y},
    D β Z → D β (e '' Z) := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro Z h
    refine D_iff.2 ?_
    rintro _ ⟨y, hy, rfl⟩ U hU hyU
    obtain ⟨V, hV, hyV, hVU, γ, hγ, hD⟩ :=
      D_iff.1 h y hy _ (hU.preimage he.continuous) hyU
    obtain ⟨V', hV', rfl⟩ := he.isInducing.isOpen_iff.1 hV
    refine ⟨V' ∩ U, hV'.inter hU, ⟨hyV, hyU⟩, inter_subset_right, γ, hγ,
      (ih γ hγ hD).mono ?_⟩
    rintro _ ⟨⟨⟨z, hz, rfl⟩, hcl⟩, hn⟩
    refine ⟨z, ⟨⟨hz, ?_⟩, fun h ↦ hn ⟨h, hVU h⟩⟩, rfl⟩
    rw [he.isInducing.closure_eq_preimage_closure_image]
    refine closure_mono ?_ hcl
    rintro _ ⟨⟨w, hw, rfl⟩, hw'⟩
    exact ⟨w, ⟨hw, hw'.1⟩, rfl⟩

theorem D_coe {β : Ordinal.{0}} {S : Set X} : D β (univ : Set S) ↔ D β S := by
  constructor
  · intro h
    have := h.image IsEmbedding.subtypeVal
    rwa [image_univ, Subtype.range_coe] at this
  · exact fun h ↦ D.of_isInducing IsInducing.subtypeVal β (fun x _ ↦ x.property) h

theorem bd_univ {V : Set X} (hV : IsOpen V) : bd univ V = frontier V := by
  rw [bd, univ_inter, univ_inter, hV.frontier_eq]

/-! ### Comparison with the catalogue -/

theorem small_iff : ∀ (n : ℕ) (X : Type u) [TopologicalSpace X],
    SmallInductiveDimLe n X ↔ D ((n : Ordinal.{0}) + 1) (univ : Set X)
  | 0, X, _ => by
    rw [D_iff]
    constructor
    · intro h x _ U hU hx
      obtain ⟨V, h1, h2, h3, h4⟩ := h x U hU hx
      refine ⟨V, h1, h2, h3, 0, by simp, ?_⟩
      rw [bd_univ h1, h4]
      exact D_empty 0
    · intro h x U hU hx
      obtain ⟨V, h1, h2, h3, γ, h4, h5⟩ := h x (mem_univ x) U hU hx
      refine ⟨V, h1, h2, h3, ?_⟩
      rw [bd_univ h1] at h5
      rw [Nat.cast_zero, zero_add, Order.lt_one_iff] at h4
      subst h4
      exact eq_empty_of_D h5
  | n + 1, X, _ => by
    rw [D_iff]
    constructor
    · intro h x _ U hU hx
      obtain ⟨V, h1, h2, h3, h4⟩ := h x U hU hx
      refine ⟨V, h1, h2, h3, (n : Ordinal.{0}) + 1, ?_, ?_⟩
      · exact_mod_cast Nat.lt_succ_self (n + 1)
      · rw [bd_univ h1]
        exact D_coe.1 ((small_iff n _).1 h4)
    · intro h x U hU hx
      obtain ⟨V, h1, h2, h3, γ, h4, h5⟩ := h x (mem_univ x) U hU hx
      refine ⟨V, h1, h2, h3, (small_iff n _).2 (D_coe.2 ?_)⟩
      rw [bd_univ h1] at h5
      refine h5.mono_index ?_
      rw [← Order.succ_eq_add_one, Order.lt_succ_iff] at h4
      exact_mod_cast h4

theorem smallAt_iff (n : ℕ) (x : X) :
    SmallIndAtLe n X x ↔ At ((n : Ordinal.{0}) + 1) x (univ : Set X) := by
  cases n with
  | zero =>
    refine forall_congr' fun U ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      exists_congr fun V ↦ and_congr_right fun h1 ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_
    rw [bd_univ h1]
    constructor
    · intro h
      refine ⟨0, by simp, ?_⟩
      rw [h]
      exact D_empty 0
    · rintro ⟨γ, h4, h5⟩
      rw [Nat.cast_zero, zero_add, Order.lt_one_iff] at h4
      subst h4
      exact eq_empty_of_D h5
  | succ n =>
    refine forall_congr' fun U ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      exists_congr fun V ↦ and_congr_right fun h1 ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_
    rw [bd_univ h1, small_iff, D_coe]
    constructor
    · exact fun h ↦ ⟨(n : Ordinal.{0}) + 1, by exact_mod_cast Nat.lt_succ_self (n + 1), h⟩
    · rintro ⟨γ, h4, h5⟩
      refine h5.mono_index ?_
      rw [← Order.succ_eq_add_one, Order.lt_succ_iff] at h4
      exact_mod_cast h4

theorem transfinite_iff {α : Ordinal.{0}} {X : Type} [TopologicalSpace X] :
    TransfiniteSmallIndLe α X ↔ D (1 + α) (univ : Set X) := by
  constructor
  · rintro ⟨R, h1, h2, h3⟩
    have key : ∀ β S, R β S → D β S := by
      intro β
      induction β using WellFoundedLT.induction with
      | ind β ih =>
        intro S hS
        refine D_iff.2 fun x hx U hU hxU ↦ ?_
        rcases eq_or_ne β 0 with rfl | hβ
        · exact ((h2 S hS ▸ hx : x ∈ (∅ : Set X))).elim
        · obtain ⟨V, a, b, c, γ, hγ, hR⟩ := h3 β S (pos_of_ne_zero hβ) hS x hx U hU hxU
          exact ⟨V, a, b, c, γ, hγ, ih γ hγ _ hR⟩
    exact key _ _ h1
  · intro h
    exact ⟨D, h, fun S hS ↦ eq_empty_of_D hS, fun β S _ hS x hx ↦ D_iff.1 hS x hx⟩

theorem transfiniteAt_iff {α : Ordinal.{0}} {X : Type} [TopologicalSpace X] {x : X} :
    TransfiniteSmallIndAtLe α X x ↔ At (1 + α) x (univ : Set X) := by
  refine forall_congr' fun U ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    exists_congr fun V ↦ and_congr_right fun h1 ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ?_
  rw [bd_univ h1]
  constructor
  · rintro ⟨h2, h3⟩
    rcases eq_or_ne α 0 with rfl | hα
    · refine ⟨0, by simp, ?_⟩
      rw [h2 rfl]
      exact D_empty 0
    · obtain ⟨β, hβ, h4⟩ := h3 (pos_of_ne_zero hα)
      exact ⟨1 + β, (add_lt_add_iff_left 1).2 hβ, D_coe.1 (transfinite_iff.1 h4)⟩
  · rintro ⟨γ, hγ, h2⟩
    refine ⟨?_, fun hα ↦ ?_⟩
    · rintro rfl
      rw [add_zero, Order.lt_one_iff] at hγ
      subst hγ
      exact eq_empty_of_D h2
    · rcases lt_or_ge γ 1 with h | h
      · rw [Order.lt_one_iff] at h
        subst h
        exact ⟨0, hα, transfinite_iff.2 (D_coe.2 (h2.mono_index zero_le))⟩
      · refine ⟨γ - 1, ?_, transfinite_iff.2 (D_coe.2 ?_)⟩
        · rwa [← add_lt_add_iff_left 1, Ordinal.add_sub_cancel_of_le h]
        · rwa [Ordinal.add_sub_cancel_of_le h]

end TopologyByExample.OpenProblems.Resolved.IndRelation
