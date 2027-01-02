/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Action
public import TopologyByExample.Forcing.Cardinals.SizeBound
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Supports for a family of names

Work with automorphisms preserving a distinguished family of names as a whole.
A basis specifies which pointwise stabilizers suffice. The finite and countable
bases use the same proofs of symmetry, the truth lemma and ZF.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}

/-- A ground set of supports. Closure under supersets of stabilizers is implicit.
We only need to dominate each translate, so a cofinal basis suffices. -/
structure SupportBasis (P : ForcingPoset M) (family : ZFSet.{u}) where
  /-- Allowed supports. -/
  sets : ZFSet.{u}
  mem : sets ∈ M
  subset : ∀ ⦃a⦄, a ∈ sets → a ⊆ family
  empty : ∅ ∈ sets
  single : ∀ ⦃x⦄, x ∈ family → {x} ∈ sets
  union : ∀ ⦃a b⦄, a ∈ sets → b ∈ sets → a ∪ b ∈ sets
  move : ∀ π : PosetAutomorphism P, (∀ t ∈ family, π.autName t ∈ family) →
    ∀ ⦃a⦄, a ∈ sets → ∃ b ∈ sets, ∀ t ∈ a, π.autName t ∈ b

/-- Supports satisfying a definable size bound form an invariant basis. -/
def SupportBasis.ofBound (P : ForcingPoset M) {family : ZFSet.{u}} (h : family ∈ M)
    (B : SizeBound M) : SupportBasis P family where
  sets := B.subsets family
  mem := B.subsets_mem h
  subset _ ha := ((B.mem_subsets h).mp ha).2.1
  empty := (B.mem_subsets h).mpr ⟨empty_mem M, ZFSet.empty_subset _, B.empty⟩
  single x hx := (B.mem_subsets h).mpr ⟨singleton_mem (trans h hx),
    fun _ ht ↦ (ZFSet.mem_singleton.mp ht).symm ▸ hx,
    B.insert (trans h hx) (empty_mem M) B.empty⟩
  union a b ha hb := by
    obtain ⟨ha, has, hac⟩ := (B.mem_subsets h).mp ha
    obtain ⟨hb, hbs, hbc⟩ := (B.mem_subsets h).mp hb
    exact (B.mem_subsets h).mpr ⟨union_mem ha hb,
      fun _ ht ↦ (ZFSet.mem_union.mp ht).elim (@has _) (@hbs _), B.union ha hb hac hbc⟩
  move π hp a ha := by
    obtain ⟨ha, has, hac⟩ := (B.mem_subsets h).mp ha
    let b := ZFSet.sep (fun z ↦ ∃ t ∈ a, Renames M P.P π.fn t z) family
    have hm := π.fn_mem
    have hb : b ∈ M := sep_mem_of_definable (by zfdef [definable_renames P]) h
    refine ⟨b, (B.mem_subsets h).mpr ⟨hb, ZFSet.sep_subset,
      B.transfer hb ha hac (R := fun z t ↦ Renames M P.P π.fn t z)
        (by zfdef [definable_renames P]) (fun _ hz ↦ (ZFSet.mem_sep.mp hz).2) ?_⟩,
      fun t ht ↦ ZFSet.mem_sep.mpr
        ⟨hp t (has ht), t, ht, (π.renames_iff (trans ha ht)).mpr rfl⟩⟩
    intro x _ y _ t ht hx hy
    exact ((π.renames_iff (trans ha ht)).mp hx).trans
      ((π.renames_iff (trans ha ht)).mp hy).symm

/-- Finite supports work over any ground model of ZF. -/
abbrev SupportBasis.finite (P : ForcingPoset M) {family : ZFSet.{u}} (h : family ∈ M) :=
  SupportBasis.ofBound P h (.finite M)

/-- The family whose pointwise stabilizers define the permitted supports. -/
structure System (P : ForcingPoset M) where
  /-- The distinguished names. -/
  family : ZFSet.{u}
  /-- The family is in the ground model. -/
  mem : family ∈ M
  /-- Each is a name for this forcing. -/
  name : ∀ ⦃x⦄, x ∈ family → IsName P.P x
  /-- Supports permitted for this family. -/
  basis : SupportBasis P family

namespace System

variable {S : System P} {π σ : PosetAutomorphism P} {a b x y : ZFSet.{u}}

/-- The automorphism permutes the family onto itself. -/
def Preserves (S : System P) (π : PosetAutomorphism P) : Prop :=
  (∀ x ∈ S.family, π.autName x ∈ S.family) ∧
    ∀ y ∈ S.family, ∃ x ∈ S.family, π.autName x = y

theorem preserves_ident (S : System P) : S.Preserves (ident P) :=
  ⟨fun _ hx ↦ (ident_autName (S.name hx)).symm ▸ hx,
    fun y hy ↦ ⟨y, hy, ident_autName (S.name hy)⟩⟩

theorem Preserves.symm (h : S.Preserves π) : S.Preserves π.symm := by
  constructor
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := h.2 y hy
    rwa [π.autName_symm_autName (S.name hx)]
  · exact fun x hx ↦ ⟨_, h.1 x hx, π.autName_symm_autName (S.name hx)⟩

theorem Preserves.comp (h : S.Preserves π) (k : S.Preserves σ) :
    S.Preserves (π.comp σ) := by
  constructor
  · intro x hx
    rw [comp_autName]
    exact h.1 _ (k.1 _ hx)
  · intro z hz
    obtain ⟨y, hy, rfl⟩ := h.2 _ hz
    obtain ⟨x, hx, rfl⟩ := k.2 _ hy
    exact ⟨x, hx, comp_autName _ _ _⟩

/-- Automorphisms fixing every member of a support. -/
def Fixes (π : PosetAutomorphism P) (a : ZFSet.{u}) : Prop :=
  ∀ t ∈ a, π.autName t = t

theorem Fixes.symm (h : Fixes π a) (ha : a ⊆ S.family) : Fixes π.symm a := by
  intro t ht
  exact (congrArg π.symm.autName (h t ht)).symm.trans
    (π.autName_symm_autName (S.name (ha ht)))

theorem Fixes.mono (h : Fixes π a) (hb : b ⊆ a) : Fixes π b :=
  fun _ ht ↦ h _ (hb ht)

theorem Fixes.left (h : Fixes π (a ∪ b)) : Fixes π a :=
  h.mono fun _ ht ↦ ZFSet.mem_union.mpr (.inl ht)

theorem Fixes.right (h : Fixes π (a ∪ b)) : Fixes π b :=
  h.mono fun _ ht ↦ ZFSet.mem_union.mpr (.inr ht)

/-- Fixing the family members in `a` suffices to fix `x`. -/
def Supports (S : System P) (a x : ZFSet.{u}) : Prop :=
  ∀ π : PosetAutomorphism P, S.Preserves π → Fixes π a → π.autName x = x

/-- A name is symmetric when it has a support in the chosen basis. -/
def Supported (S : System P) (x : ZFSet.{u}) : Prop :=
  ∃ a ∈ S.basis.sets, S.Supports a x

theorem supported_of_invariant (h : ∀ π : PosetAutomorphism P, S.Preserves π → π.autName x = x) :
    S.Supported x :=
  ⟨∅, S.basis.empty, fun π hp _ ↦ h π hp⟩

theorem supported_of_mem (hx : x ∈ S.family) : S.Supported x :=
  ⟨{x}, S.basis.single hx, fun _ _ h ↦ h x (ZFSet.mem_singleton.mpr rfl)⟩

theorem supported_check (S : System P) (x : ZFSet.{u}) : S.Supported (check P.one x) :=
  supported_of_invariant fun π _ ↦ π.autName_check x

/-- Transport a support by conjugation. -/
theorem Supported.rename (h : S.Supported x) (hn : IsName P.P x) (hp : S.Preserves π) :
    S.Supported (π.autName x) := by
  obtain ⟨a, ha, hs⟩ := h
  obtain ⟨b, hb, he⟩ := S.basis.move π hp.1 ha
  refine ⟨b, hb, fun σ hσ hfix ↦ ?_⟩
  have hconj : Fixes (π.symm.comp (σ.comp π)) a := by
    intro t ht
    rw [comp_autName, comp_autName, hfix _ (he t ht),
      π.autName_symm_autName (S.name (S.basis.subset ha ht))]
  have heq := hs _ (hp.symm.comp (hσ.comp hp)) hconj
  rw [comp_autName, comp_autName] at heq
  have ht := congrArg π.autName heq
  rwa [π.autName_autName_symm (σ.isName_autName (π.isName_autName hn))] at ht

end System

end TopologyByExample.Forcing.Symmetric
