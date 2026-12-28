/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaKillingStates
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Embeddings with a killing property

Assume the continuum hypothesis, and let `X` be an extremally disconnected space with at most
continuum many clopen subsets. Recursion on the countable ordinals gives a map `e` from `X` to the
space of ultrafilters on `ℕ`, together with a continuous increasing chain of countable algebras
`P α` which exhaust the subsets of `ℕ`, such that every clopen subset of `X` is
`{x | S ∈ e x}` for some `S`, and such that the following holds. If below every member of `P α` in
some `e x` there is another one which is disjoint from `N`, then `N` belongs to no `e x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DyadicAbsolute

/-- A map to the space of ultrafilters together with a chain of countable algebras such that
nowhere dense sets in the sense of one of the algebras miss the image. -/
structure KillingEmbedding (X : Type) [TopologicalSpace X] where
  /-- The chain of algebras. -/
  P : OmegaOne → BooleanSubalgebra (Set ℕ)
  /-- The map. -/
  e : X → Ultrafilter ℕ
  mono : Monotone P
  countable : ∀ α, (P α : Set (Set ℕ)).Countable
  cont : ∀ α, (Iio α).Nonempty → (∀ β < α, ∃ γ < α, β < γ) → ∀ S ∈ P α, ∃ β < α, S ∈ P β
  exhaust : ∀ S, ∃ α, S ∈ P α
  isOpen : ∀ S, IsOpen {x | S ∈ e x}
  represent : ∀ U : Clopens X, ∃ S, ∀ x, S ∈ e x ↔ x ∈ U
  kill : ∀ α, ∀ N : Set ℕ, (∀ R ∈ P α, (∃ x, R ∈ e x) →
    ∃ R' ∈ P α, R' ⊆ R ∧ (∃ x, R' ∈ e x) ∧ Disjoint R' N) → ∀ x, Nᶜ ∈ e x

variable {X : Type} [TopologicalSpace X]

theorem exists_schedule_clopens (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) (hX : #(Clopens X) ≤ 𝔠) :
    ∃ σ : OmegaOne → Set ℕ × Clopens X, Function.Surjective σ := by
  have h1 : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  have h : #(Set ℕ × Clopens X) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0, h1, ← hCH]
    exact (mul_le_mul' le_rfl hX).trans_eq continuum_mul_self
  obtain ⟨i⟩ := h
  exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩

/-- Under the continuum hypothesis there is a killing embedding. -/
theorem nonempty_killingEmbedding [ExtremallyDisconnected X] (hCH : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hX : #(Clopens X) ≤ 𝔠) : Nonempty (KillingEmbedding X) := by
  obtain ⟨σ, hσ⟩ := exists_schedule_clopens hCH hX
  have hstep (α : OmegaOne) (s : State X) : ∃ t : State X, s ≤ t ∧
      (s.Good ∧ (s.P : Set (Set ℕ)).Countable → t.Good ∧ (t.P : Set (Set ℕ)).Countable ∧
        (σ α).1 ∈ t.P ∧ (∃ S' ∈ t.P, ∀ x, S' ∈ t.F x ↔ x ∈ (σ α).2) ∧ ∀ N : Set ℕ,
        (∀ R ∈ s.P, (∃ x, R ∈ s.F x) →
          ∃ R' ∈ s.P, R' ⊆ R ∧ (∃ x, R' ∈ s.F x) ∧ Disjoint R' N) → ∀ x, Nᶜ ∈ t.F x) := by
    by_cases h : s.Good ∧ (s.P : Set (Set ℕ)).Countable
    · obtain ⟨t, h1, h2, h3, h4⟩ := h.1.exists_step h.2 (σ α).1 (σ α).2
      exact ⟨t, h3, fun _ ↦ ⟨h1, h2, h4⟩⟩
    · exact ⟨s, le_rfl, fun h' ↦ (h h').elim⟩
  choose stp hstp1 hstp2 using hstep
  let f : OmegaOne → State X := wellFounded_lt.fix fun α old ↦ stp α
    (State.lim fun b : Option (Iio α) ↦ b.elim (State.initial X) fun b ↦ old b.val b.property)
  let fam (α : OmegaOne) (b : Option (Iio α)) : State X :=
    b.elim (State.initial X) fun b ↦ f b.val
  let g (α : OmegaOne) : State X := State.lim (fam α)
  have hf (α : OmegaOne) : f α = stp α (g α) := wellFounded_lt.fix_eq _ α
  have hgf (α : OmegaOne) : g α ≤ f α := (hstp1 α _).trans_eq (hf α).symm
  have hfg {β α : OmegaOne} (h : β < α) : f β ≤ g α := State.le_lim (fam α) (some ⟨β, h⟩)
  have hig (α : OmegaOne) : State.initial X ≤ g α := State.le_lim (fam α) none
  have hmono : Monotone f := by
    intro β α h
    rcases h.eq_or_lt with rfl | h
    · exact le_rfl
    · exact (hfg h).trans (hgf α)
  have hdir (α : OmegaOne) : Directed (· ≤ ·) (fam α) := by
    rintro (_ | b) (_ | c)
    · exact ⟨none, le_rfl, le_rfl⟩
    · exact ⟨some c, (hig _).trans (hgf _), le_rfl⟩
    · exact ⟨some b, le_rfl, (hig _).trans (hgf _)⟩
    · exact ⟨some (max b c), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  have hgood (α : OmegaOne) : (g α).Good ∧ ((g α).P : Set (Set ℕ)).Countable := by
    refine wellFounded_lt.induction
      (C := fun α ↦ (g α).Good ∧ ((g α).P : Set (Set ℕ)).Countable) α fun α ih ↦ ?_
    have hfam (b : Option (Iio α)) : (fam α b).Good ∧ ((fam α b).P : Set (Set ℕ)).Countable := by
      cases b with
      | none => exact ⟨State.good_initial, (Set.toFinite {⊥, ⊤}).countable⟩
      | some b =>
        have := hstp2 b.val _ (ih b.val b.property)
        rw [← hf] at this
        exact ⟨this.1, this.2.1⟩
    refine ⟨State.good_lim (hdir α) fun b ↦ (hfam b).1, ?_⟩
    have : ((g α).P : Set (Set ℕ)) = ⋃ b, ((fam α b).P : Set (Set ℕ)) := by
      ext S
      rw [mem_iUnion]
      exact State.mem_lim_P (hdir α)
    rw [this]
    have := (OmegaOne.countable_Iio α).to_subtype
    exact countable_iUnion fun b ↦ (hfam b).2
  have hfs (α : OmegaOne) := hstp2 α _ (hgood α)
  simp only [← hf] at hfs
  have : Nonempty OmegaOne := inferInstance
  let u : State X := State.lim f
  have hu : u.Good := State.good_lim hmono.directed_le fun α ↦ (hfs α).1
  have hfu (α : OmegaOne) : f α ≤ u := State.le_lim f α
  have huP (S : Set ℕ) : S ∈ u.P := by
    obtain ⟨α, hα⟩ := hσ (S, ⊥)
    have := (hfs α).2.2.1
    rw [hα] at this
    exact (hfu α).1 this
  let e (x : X) : Ultrafilter ℕ := Ultrafilter.ofComplNotMemIff (u.F x) fun S ↦
    not_iff_comm.1 (hu.compl_mem_iff (huP S) x).symm
  have he {S : Set ℕ} {x : X} : S ∈ e x ↔ S ∈ u.F x := Iff.rfl
  have heg {α : OmegaOne} {S : Set ℕ} (hS : S ∈ (g α).P) (x : X) : S ∈ e x ↔ S ∈ (g α).F x :=
    (hgood α).1.mem_iff_of_le hu ((hgf α).trans (hfu α)) hS x
  refine ⟨⟨fun α ↦ (g α).P, e, fun β α h ↦ ?_, fun α ↦ (hgood α).2, fun α h0 h S hS ↦ ?_,
    fun S ↦ ?_, fun S ↦ hu.isOpen_mem S, fun U ↦ ?_, fun α N hN x ↦ ?_⟩⟩
  · rcases h.eq_or_lt with rfl | h
    · exact le_rfl
    · exact ((hgf β).trans (hfg h)).1
  · obtain ⟨b, hb⟩ := (State.mem_lim_P (hdir α)).1 hS
    cases b with
    | none =>
      obtain ⟨β, hβ⟩ := h0
      exact ⟨β, hβ, (hig β).1 hb⟩
    | some b =>
      obtain ⟨γ, hγ, hbγ⟩ := h b.val b.property
      exact ⟨γ, hγ, (hfg hbγ).1 hb⟩
  · obtain ⟨α, hα⟩ := (State.mem_lim_P hmono.directed_le).1 (huP S)
    obtain ⟨γ, hγ⟩ := exists_gt α
    exact ⟨γ, (hfg hγ).1 hα⟩
  · obtain ⟨α, hα⟩ := hσ (∅, U)
    obtain ⟨S, hS, hSU⟩ := (hfs α).2.2.2.1
    rw [hα] at hSU
    exact ⟨S, fun x ↦ ((hfs α).1.mem_iff_of_le hu (hfu α) hS x).trans (hSU x)⟩
  · refine (hfu α).2.2 x ((hfs α).2.2.2.2 N (fun R hR ⟨y, hy⟩ ↦ ?_) x)
    obtain ⟨R', h1, h2, ⟨z, hz⟩, h3⟩ := hN R hR ⟨y, (heg hR y).2 hy⟩
    exact ⟨R', h1, h2, ⟨z, (heg h1 z).1 hz⟩, h3⟩

namespace KillingEmbedding

variable (E : KillingEmbedding X)

theorem isClopen (S : Set ℕ) : IsClopen {x | S ∈ E.e x} := by
  refine ⟨⟨?_⟩, E.isOpen S⟩
  have : {x | S ∈ E.e x}ᶜ = {x | Sᶜ ∈ E.e x} := by
    ext x
    exact Ultrafilter.compl_mem_iff_notMem.symm
  rw [this]
  exact E.isOpen _

theorem continuous : Continuous E.e := by
  refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
  rintro _ ⟨S, rfl⟩
  exact E.isOpen S

theorem isEmbedding [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    Topology.IsEmbedding E.e := by
  refine (E.continuous.isClosedEmbedding fun x y hxy ↦ ?_).isEmbedding
  by_contra hne
  obtain ⟨U, hU, hxU, hyU⟩ := exists_isClopen_of_totally_separated hne
  obtain ⟨S, hS⟩ := E.represent ⟨U, hU⟩
  exact hyU ((hS y).1 (hxy ▸ (hS x).2 hxU))

end KillingEmbedding

end TopologyByExample.OpenProblems.Resolved.DyadicAbsolute
