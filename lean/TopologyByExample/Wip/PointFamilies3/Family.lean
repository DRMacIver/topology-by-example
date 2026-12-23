/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus

/-!
# Merging families of finite sets, and trees of finite sets relative to such a family

A merging family in a transitive model is a family of sets of finite nonempty sets of natural
numbers which is closed under supersets, decides finite partitions, is closed under merging, and
has the following choice property: countably many members have finite pieces which can be combined
along every function to a member. The conditions of the forcing are the sets of finite sets with a
least node in which the set of steps above each node belongs to the family.

The main result is `Merging.near`: for a dense open set of conditions, the steps from a node
to those nodes which are the stem of a condition in this set belong to the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} {H : ZFSet.{u}} {p q r B C : Set (Finset ℕ)}
  {o s t u : Finset ℕ}

/-! ### Families -/

/-- The unions of the first and second components of the pairs in `R` with first component
in `B`. -/
def merged (B : Set (Finset ℕ)) (R : Set (Finset ℕ × Finset ℕ)) : Set (Finset ℕ) :=
  {w | ∃ u ∈ B, ∃ v, (u, v) ∈ R ∧ w = u ∪ v}

/-- The function `f` belongs to the model. -/
def Fn (N : Set ZFSet.{u}) {α β : Type} [Coded α] [Coded β] (f : α → β) : Prop :=
  Term N (fun ρ ↦ f (de α (ρ 0)))

/-- Along every function `g` of the model, the finite sets `v (g l, l)` form a member of the
family. -/
def Combining (N : Set ZFSet.{u}) (H : ZFSet.{u}) (v : ℕ × ℕ → Finset ℕ) : Prop :=
  Fn N v ∧ ∀ g : ℕ → ℕ, Fn N g → st {u | ∃ l, u = v (g l, l)} ∈ H

/-- A merging family of sets of finite sets in a transitive model. -/
structure Merging (N : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : H ∈ N
  /-- The set of all finite nonempty sets is a member. -/
  top : st {u : Finset ℕ | u.Nonempty} ∈ H
  /-- The empty set is not a member. -/
  proper : st (∅ : Set (Finset ℕ)) ∉ H
  /-- Supersets of members are members. -/
  up : ∀ ⦃B C : Set (Finset ℕ)⦄, st B ∈ H → Real N C → B ⊆ C → st C ∈ H
  /-- If a union is a member, one of the two sets is a member. -/
  split : ∀ ⦃B C : Set (Finset ℕ)⦄, Real N B → Real N C → st (B ∪ C) ∈ H → st B ∈ H ∨ st C ∈ H
  /-- The nonempty sets of a member which lie beyond a number form a member. -/
  tail : ∀ ⦃B : Set (Finset ℕ)⦄, st B ∈ H → ∀ m : ℕ, st {u ∈ B | u.Nonempty ∧ ∀ a ∈ u, m ≤ a} ∈ H
  /-- Members can be merged. -/
  merge : ∀ ⦃B : Set (Finset ℕ)⦄ ⦃R : Set (Finset ℕ × Finset ℕ)⦄, st B ∈ H → Real N R →
    (∀ u ∈ B, st {v | (u, v) ∈ R} ∈ H) → st (merged B R) ∈ H
  /-- Countably many members have finite pieces which can be combined along every function. -/
  choose : ∀ ⦃R : Set (ℕ × Finset ℕ)⦄, Real N R → (∀ k, st {u | (k, u) ∈ R} ∈ H) →
    ∃ v : ℕ × ℕ → Finset ℕ, Combining N H v ∧ ∀ k l, (k, v (k, l)) ∈ R

section Definable

variable [TransitiveModel N]

/-- A set of natural numbers is represented by the set of its elements. -/
theorem st_rd {α : Type} [Coded α] {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega) :
    st (rd α x) = x := by
  refine ZFSet.ext fun y ↦ (mem_st (α := α)).trans ⟨fun ⟨_, ha, he⟩ ↦ he ▸ ha, fun hy ↦ ?_⟩
  have he := en_de (α := α) (h hy)
  exact ⟨de α y, show en (de α y) ∈ x from he.symm ▸ hy, he.symm⟩

/-- Membership of a definable set in a family belonging to the model is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.memFam {α : Type} [Coded α]
    {S : (ℕ → ZFSet.{u}) → Set α} (hS : STerm N S) (hH : H ∈ N) :
    DefinablePred N (fun ρ ↦ st (S ρ) ∈ H) := by
  have h1 : DefinablePred N (fun ρ ↦ ∀ a : α, a ∈ rd α (ρ 0) ↔ a ∈ S (fun n ↦ ρ (n + 1))) := by
    rdef [hS, DefTerm.var]
  have h : DefinablePred N (fun ρ ↦ ∃ x ∈ H, (∀ y ∈ x, y ∈ (ZFSet.omega : ZFSet.{u})) ∧
      ∀ a : α, a ∈ rd α x ↔ a ∈ S ρ) := by
    zfdef [h1]
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, h, fun _ hy ↦ st_subset _ hy, fun a ↦ by simp⟩⟩
  rintro ⟨x, hx, hs, h⟩
  have he : S ρ = rd α x := Set.ext fun a ↦ (h a).symm
  rwa [he, st_rd hs]

/-- The members of a family belong to the model. -/
theorem Merging.real (hH : Merging N H) (h : st B ∈ H) : Real N B := trans hH.mem h

omit [TransitiveModel N] in
/-- The members of a family are nonempty. -/
theorem Merging.exists_mem (hH : Merging N H) (h : st B ∈ H) : ∃ u, u ∈ B := by
  by_contra! hn
  exact hH.proper (Set.eq_empty_iff_forall_notMem.mpr hn ▸ h)

end Definable

/-! ### Conditions -/

/-- The steps from the node `s` to other nodes of `p`. -/
def Steps (p : Set (Finset ℕ)) (s : Finset ℕ) : Set (Finset ℕ) :=
  {u | u.Nonempty ∧ Below s u ∧ s ∪ u ∈ p}

/-- The set `p` is a condition with stem `o`. -/
structure IsCond (H : ZFSet.{u}) (p : Set (Finset ℕ)) (o : Finset ℕ) : Prop where
  /-- The stem is a node. -/
  stem : o ∈ p
  /-- The nodes are end extensions of the stem. -/
  ext : ∀ s ∈ p, Ext o s
  /-- The steps above each node form a member of the family. -/
  steps : ∀ s ∈ p, st (Steps p s) ∈ H

/-- The part of `p` above the node `s`. -/
def above (s : Finset ℕ) (p : Set (Finset ℕ)) : Set (Finset ℕ) := {t ∈ p | Ext s t}

/-- The part above a node is a subset. -/
theorem above_subset : above s p ⊆ p := fun _ h ↦ h.1

/-- The steps in a part are the steps in the whole set. -/
theorem steps_above (h : Ext s t) : Steps (above s p) t = Steps p t :=
  Set.ext fun _ ↦ ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3.1⟩, fun ⟨h1, h2, h3⟩ ↦
    ⟨h1, h2, h3, h.trans h2.ext⟩⟩

/-- Subsets have fewer steps. -/
theorem steps_mono (h : q ⊆ p) : Steps q s ⊆ Steps p s := fun _ hu ↦ ⟨hu.1, hu.2.1, h hu.2.2⟩

/-- The part above a node is a condition. -/
theorem IsCond.above (h : IsCond H p o) (hs : s ∈ p) : IsCond H (above s p) s where
  stem := ⟨hs, .refl s⟩
  ext _ ht := ht.2
  steps t ht := by
    rw [steps_above ht.2]
    exact h.steps t ht.1

/-- The stem is unique. -/
theorem IsCond.stem_unique (h : IsCond H p o) (h' : IsCond H p t) : o = t :=
  (h.ext t h'.stem).antisymm (h'.ext o h.stem)

section Model

variable [TransitiveModel N]

/-- The part above a node is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.above {S : (ℕ → ZFSet.{u}) →
    Set (Finset ℕ)} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hf : Term N f) (hS : STerm N S) :
    STerm N (fun ρ ↦ above (f ρ) (S ρ)) := by
  unfold MergeTree.above
  rdef [hf, hS]

/-- The set of steps is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.steps {S : (ℕ → ZFSet.{u}) →
    Set (Finset ℕ)} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hS : STerm N S) (hf : Term N f) :
    STerm N (fun ρ ↦ Steps (S ρ) (f ρ)) := by
  unfold Steps
  rdef [hf, hS]

/-- Being a condition with a given stem is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.isCond {S : (ℕ → ZFSet.{u}) →
    Set (Finset ℕ)} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hH : H ∈ N) (hS : STerm N S)
    (hf : Term N f) : DefinablePred N (fun ρ ↦ IsCond H (S ρ) (f ρ)) := by
  have h2 : DefinablePred N (fun ρ ↦
      st (Steps (S (fun n ↦ ρ (n + 1))) (de (Finset ℕ) (ρ 0))) ∈ H) :=
    (STerm.steps hS.shift (.ofDef (.var 0))).memFam hH
  have h : DefinablePred N (fun ρ ↦ f ρ ∈ S ρ ∧ (∀ s ∈ S ρ, Ext (f ρ) s) ∧
      ∀ s ∈ S ρ, st (Steps (S ρ) s) ∈ H) := by
    refine .and (hf.mem hS) (.and (by rdef [hf, hS]) (all_coded ?_))
    exact (Term.mem (.ofDef (.var 0)) hS.shift).imp h2
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3⟩⟩

variable (N H) in
/-- A definable set of conditions which contains all stronger conditions. -/
structure IsOpenSet (D : Set (Finset ℕ) → Prop) : Prop where
  /-- The set is definable. -/
  defn : DefinablePred N (fun ρ ↦ D (rd (Finset ℕ) (ρ 0)))
  /-- Stronger conditions belong to the set. -/
  mono : ∀ ⦃q r o⦄, D q → r ⊆ q → Real N r → IsCond H r o → D r

variable (N H) in
/-- Every condition contained in `p` has a stronger condition in `D`. -/
def DenseBelow (D : Set (Finset ℕ) → Prop) (p : Set (Finset ℕ)) : Prop :=
  ∀ q o, Real N q → IsCond H q o → q ⊆ p → ∃ r t, Real N r ∧ IsCond H r t ∧ r ⊆ q ∧ D r

variable (N H) in
/-- The finite set `s` is the stem of a condition in `D` contained in `p`. -/
def Settled (D : Set (Finset ℕ) → Prop) (p : Set (Finset ℕ)) (s : Finset ℕ) : Prop :=
  ∃ r, Real N r ∧ IsCond H r s ∧ r ⊆ p ∧ D r

variable (N H) in
/-- The steps from `s` to settled nodes. -/
def Near (D : Set (Finset ℕ) → Prop) (p : Set (Finset ℕ)) (s : Finset ℕ) : Set (Finset ℕ) :=
  {u ∈ Steps p s | Settled N H D p (s ∪ u)}

variable {D : Set (Finset ℕ) → Prop}

/-- Being settled is definable. -/
theorem IsOpenSet.definable_settled (hD : IsOpenSet N H D) (hH : H ∈ N) (hp : Real N p) :
    STerm N (fun _ ↦ {s | Settled N H D p s}) := by
  refine ex_real ?_
  have h1 : DefinablePred N (fun ρ ↦ IsCond H (rd (Finset ℕ) (ρ 0)) (de (Finset ℕ) (ρ 1))) :=
    STerm.isCond hH (.ofDef (.var 0)) (.ofDef (.var 1))
  have h2 : DefinablePred N (fun ρ ↦ rd (Finset ℕ) (ρ 0) ⊆ p) :=
    STerm.subset (.ofDef (.var 0)) (.const hp)
  exact h1.and (h2.and ((hD.defn.reindex fun _ ↦ 0).of_iff fun _ _ ↦ Iff.rfl))

/-- **Near extensions.** If `D` is an open set of conditions which is dense below `p`, then from
each node of `p` the steps to those nodes which are stems of conditions in `D` below `p` form a
member of the family. -/
theorem Merging.near (hH : Merging N H) (hp : Real N p) (hpo : IsCond H p o)
    (hD : IsOpenSet N H D) (hd : DenseBelow N H D p) (hs : s ∈ p) : st (Near N H D p s) ∈ H := by
  have hset := hD.definable_settled hH.mem hp
  have hnear : STerm N (fun ρ ↦ Near N H D p (de (Finset ℕ) (ρ 0))) := by
    have : STerm N (fun ρ ↦ {u | u ∈ Steps p (de (Finset ℕ) (ρ 0)) ∧
        de (Finset ℕ) (ρ 0) ∪ u ∈ {s | Settled N H D p s}}) := by
      rdef [hset, STerm.steps]
    exact this
  -- the nodes for which the claim holds
  let S : Set (Finset ℕ) := {s ∈ p | st (Near N H D p s) ∈ H}
  have hS : Real N S := STerm.real (T := S)
    ((Term.mem (.ofDef (.var 0)) (.const hp)).and (hnear.memFam hH.mem))
  by_contra hn
  have hsteps (t : Finset ℕ) {X : Set (Finset ℕ)} (hX : Real N X) : Real N (Steps X t) :=
    STerm.real (T := Steps X t) (.steps (.const hX) (.const t))
  -- a node with many steps into `S` belongs to `S`
  have hclosed : ∀ t ∈ p, st (Steps S t) ∈ H → t ∈ S := fun t ht hB ↦ by
    let R : Set (Finset ℕ × Finset ℕ) := {x | x.2 ∈ Near N H D p (t ∪ x.1)}
    have hR : Real N R := STerm.real (T := R) (by
      have h1 : DefinablePred N (fun ρ ↦ (de (Finset ℕ) (ρ 0)) ∈
          Near N H D p (de (Finset ℕ) (ρ 1))) := hnear
      exact rel2 (α := Finset ℕ) (β := Finset ℕ) (R := fun v w ↦ v ∈ Near N H D p w) h1
        (t := fun ρ ↦ (de (Finset ℕ × Finset ℕ) (ρ 0)).2)
        (s := fun ρ ↦ t ∪ (de (Finset ℕ × Finset ℕ) (ρ 0)).1)
        (.snd (.ofDef (.var 0))) (.union (.const t) (.fst (.ofDef (.var 0)))))
    refine ⟨ht, hH.up (hH.merge hB hR fun u hu ↦ hu.2.2.2)
      (by simpa using STerm.real_of (ρ := fun _ ↦ en t) hnear fun _ ↦
        trans omega_mem (en_mem_omega t)) ?_⟩
    · rintro _ ⟨u, hu, v, ⟨⟨hv0, hv1, hv2⟩, hv3⟩, rfl⟩
      rw [Finset.union_assoc] at hv2 hv3
      refine ⟨⟨hu.1.mono Finset.subset_union_left, fun a ha b hb ↦ ?_, hv2⟩, hv3⟩
      exact (Finset.mem_union.mp hb).elim (hu.2.1 a ha b)
        (hv1 a (Finset.mem_union_left _ ha) b)
  -- the nodes outside `S` form a condition
  let q : Set (Finset ℕ) := {t ∈ p | t ∉ S ∧ Ext s t}
  have hq : Real N q := STerm.real (T := q) (by
    have := STerm.const (N := N) hp
    have := STerm.const (N := N) hS
    rdef)
  have hqs : IsCond H q s := by
    refine ⟨⟨hs, fun h ↦ hn h.2, .refl s⟩, fun _ h ↦ h.2.2, fun t ht ↦ ?_⟩
    have hsplit : Steps p t = Steps S t ∪ Steps q t := by
      ext u
      constructor
      · rintro ⟨h1, h2, h3⟩
        by_cases h : t ∪ u ∈ S
        · exact .inl ⟨h1, h2, h⟩
        · exact .inr ⟨h1, h2, h3, h, ht.2.2.trans h2.ext⟩
      · rintro (h | h)
        · exact ⟨h.1, h.2.1, h.2.2.1⟩
        · exact ⟨h.1, h.2.1, h.2.2.1⟩
    exact (hH.split (hsteps t hS) (hsteps t hq) (hsplit ▸ hpo.steps t ht.1)).resolve_left
      fun h ↦ ht.2.1 (hclosed t ht.1 h)
  obtain ⟨r, t, hr, hrt, hrq, hDr⟩ := hd q s hq hqs fun _ h ↦ h.1
  have hrp : r ⊆ p := fun _ h ↦ (hrq h).1
  refine (hrq hrt.stem).2.1 ⟨hrp hrt.stem, hH.up (hrt.steps t hrt.stem) ?_ fun u hu ↦
    ⟨steps_mono hrp hu, above (t ∪ u) r, ?_, hrt.above hu.2.2, above_subset.trans hrp,
      hD.mono hDr above_subset ?_ (hrt.above hu.2.2)⟩⟩
  · simpa using STerm.real_of (ρ := fun _ ↦ en t) hnear fun _ ↦ trans omega_mem (en_mem_omega t)
  all_goals exact STerm.real (T := above (t ∪ u) r) (.above (.const _) (.const hr))

end Model

end TopologyByExample.Forcing.MergeTree
