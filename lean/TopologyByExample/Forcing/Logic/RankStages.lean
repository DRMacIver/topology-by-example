/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.WellFoundedSets

/-!
# Rank induction inside a well-founded transitive set

Close the empty stage under relative power sets and unions. Two
inductions show that the stages form a chain. Their union exhausts a
transitive internally well-founded set. No ordinal arithmetic,
Replacement or external well-foundedness is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {T A B C : M.Domain}

/-- All sets in T whose elements lie in A. -/
abbrev layer [M.Has .separation] (T A : M.Domain) : M.Domain :=
  M.cut T fun x => x ⊆ A

theorem mem_layer [M.Has .separation] {x : M.Domain} :
    x ∈ layer T A ↔ x ∈ T ∧ x ⊆ A := mem_cut

theorem layer_mono [M.Has .separation] (h : A ⊆ B) : layer T A ⊆ layer T B :=
  fun _ hx => mem_layer.mpr ⟨(mem_layer.mp hx).1, subset_trans (mem_layer.mp hx).2 h⟩

/-- A family linearly ordered by inclusion. -/
def Chain (M : MembershipModel.{u}) (C : M.Domain) : Prop :=
  ∀ X ∈ C, ∀ Y ∈ C, X ⊆ Y ∨ Y ⊆ X

derive_membership Chain

namespace Rank

variable [M.Has .extensionality] [M.Has .union] [M.Has .powerset] [M.Has .separation]

/-- The least family of subsets of T closed under the two operations.
The union rule includes the empty union. -/
def stages (T : M.Domain) : M.Domain :=
  M.cut (M.power T) fun A => ∀ H, (∀ B ∈ H, layer T B ∈ H) →
    (∀ D, D ⊆ H → M.sUnion D ∈ H) → A ∈ H

theorem mem_stages : A ∈ stages T ↔ A ⊆ T ∧ ∀ H, (∀ B ∈ H, layer T B ∈ H) →
    (∀ D, D ⊆ H → M.sUnion D ∈ H) → A ∈ H :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

theorem step (h : A ∈ stages T) : layer T A ∈ stages T :=
  mem_stages.mpr ⟨fun _ hx => (mem_layer.mp hx).1, fun H hs hu =>
    hs _ ((mem_stages.mp h).2 H hs hu)⟩

theorem union (h : C ⊆ stages T) : M.sUnion C ∈ stages T := by
  refine mem_stages.mpr ⟨?_, fun H hs hu => hu _ fun _ ha => (mem_stages.mp (h _ ha)).2 H hs hu⟩
  intro x hx
  obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx
  exact (mem_stages.mp (h _ ha)).1 _ hxa

theorem induction {P : M.Domain → Prop}
    (hs : ∀ A ∈ stages T, P A → P (layer T A))
    (hu : ∀ C, C ⊆ stages T → (∀ A ∈ C, P A) → P (M.sUnion C))
    (hd : M.ClassDef P := by set_definable) : ∀ A ∈ stages T, P A := by
  let H := M.cut (stages T) P hd
  have e (A) : A ∈ H ↔ A ∈ stages T ∧ P A := mem_cut
  intro A ha
  apply And.right ∘ (e A).mp
  apply (mem_stages.mp ha).2 H
  · intro B hb
    obtain ⟨hk, hp⟩ := (e B).mp hb
    exact (e _).mpr ⟨step hk, hs B hk hp⟩
  · intro C hc
    have sub : C ⊆ stages T := fun _ ha => ((e _).mp (hc _ ha)).1
    exact (e _).mpr ⟨union sub, hu C sub fun _ ha => ((e _).mp (hc _ ha)).2⟩

omit [M.Has .extensionality] [M.Has .powerset] [M.Has .separation] in
theorem union_compare (h : ∀ A ∈ C, A ⊆ B ∨ B ⊆ A) :
    M.sUnion C ⊆ B ∨ B ⊆ M.sUnion C := by
  by_cases k : ∃ A ∈ C, B ⊆ A
  · obtain ⟨A, ha, hs⟩ := k
    exact .inr fun _ hx => mem_sUnion.mpr ⟨A, ha, hs _ hx⟩
  · left
    intro x hx
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx
    exact ((h _ ha).resolve_right fun e => k ⟨A, ha, e⟩) _ hxa

theorem chain (T : M.Domain) : M.Chain (stages T) := by
  apply induction (P := fun A => ∀ B ∈ stages T, A ⊆ B ∨ B ⊆ A)
  · intro A _ ha
    apply induction (P := fun B => layer T A ⊆ B ∨ B ⊆ layer T A)
    · intro B hb _
      exact (ha B hb).imp layer_mono layer_mono
    · intro D _ ih
      exact (union_compare fun _ hx => (ih _ hx).symm).symm
  · intro D _ ih B hb
    exact union_compare fun _ hx => ih _ hx B hb

theorem exhausts (ht : M.TransitiveSet T) (hw : M.WellFoundedOn T) : T ∈ stages T := by
  let A := M.sUnion (stages T)
  have ha : A ∈ stages T := union (subset_refl _)
  have h : T ⊆ A := by
    apply hw.induction (P := fun x => x ∈ A)
    intro x hx ih
    exact mem_sUnion.mpr ⟨_, step ha, mem_layer.mpr ⟨hx, fun _ hy => ih _ hy (ht _ hx _ hy)⟩⟩
  exact eq_of_subsets (mem_stages.mp ha).1 h ▸ ha

end Rank

/-- Prove a property of T by relative power sets and unions of chains. -/
theorem WellFoundedOn.rank_induction [M.Has .extensionality] [M.Has .separation]
    [M.Has .union] [M.Has .powerset] (hw : M.WellFoundedOn T) (ht : M.TransitiveSet T)
    {P : M.Domain → Prop} (hs : ∀ A, A ⊆ T → P A → P (layer T A))
    (hu : ∀ C, M.Chain C → (∀ A ∈ C, A ⊆ T) → (∀ A ∈ C, P A) → P (M.sUnion C))
    (hd : M.ClassDef P := by set_definable) : P T := by
  refine Rank.induction (P := P) (fun A ha => hs A (Rank.mem_stages.mp ha).1)
    ?_ hd T (Rank.exhausts ht hw)
  intro C hc ih
  have chain : M.Chain C :=
    fun _ ha _ hb => Rank.chain T _ (hc _ ha) _ (hc _ hb)
  exact hu _ chain (fun _ ha => (Rank.mem_stages.mp (hc _ ha)).1) ih

end TopologyByExample.Forcing.MembershipModel
