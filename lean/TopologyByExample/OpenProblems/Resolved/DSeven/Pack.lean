/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Color

/-!
# Families of separated points

A discrete family of marked points with isolating neighbourhoods serves for
spread. Requiring the neighbourhoods themselves to be pairwise disjoint
serves for cellularity. Large open subspaces provide the first kind of
family by the Hajnal–Juhász argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

open Order

variable {κ μ : Cardinal.{0}} {X : Type} [TopologicalSpace X] {A : Type} {c : Prop}

/-- Points with isolating neighbourhoods, disjoint if `c` holds. -/
structure Pack (c : Prop) (X : Type) [TopologicalSpace X] (A : Type) where
  /-- The distinguished points. -/
  x : A → X
  /-- An open neighbourhood isolating each distinguished point. -/
  U : A → Set X
  op : ∀ a, IsOpen (U a)
  mem : ∀ a, x a ∈ U a
  sep : ∀ a b, a ≠ b → x a ∉ U b
  disj : c → Pairwise (Disjoint on U)

namespace Pack

variable (p : Pack c X A)

theorem inj : Injective p.x := by
  intro a b h
  exact by_contra fun hn => p.sep a b hn (h.symm ▸ p.mem b)

theorem spread (p : Pack c X A) : #A ≤ topSpread X := by
  have hd : IsDiscrete (range p.x) := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, a, rfl⟩
    refine isOpen_induced_iff.mpr ⟨_, p.op a, ?_⟩
    ext ⟨_, b, rfl⟩
    change p.x b ∈ p.U a ↔ _ = _
    by_cases h : b = a
    · subst b
      exact iff_of_true (p.mem _) rfl
    · exact iff_of_false (p.sep _ _ h) (fun he => h (p.inj (congrArg Subtype.val he)))
  have hb : BddAbove {α : Cardinal.{0} | ∃ D : Set X, IsDiscrete D ∧ #D = α} :=
    ⟨#X, by rintro _ ⟨D, _, rfl⟩; exact mk_set_le _⟩
  exact le_csSup hb ⟨_, hd, mk_range_eq _ p.inj⟩

theorem cellularity (p : Pack True X A) : #A ≤ topCellularity X := by
  have hdis : Pairwise (Disjoint on p.U) := p.disj trivial
  have hinj : Injective p.U := by
    intro a b he
    exact by_contra fun hn => (disjoint_left.mp (hdis hn)) (p.mem a) (he ▸ p.mem a)
  have hb : BddAbove {α : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = α} :=
    ⟨#(Set X), by rintro _ ⟨𝒰, _, _, rfl⟩; exact mk_set_le _⟩
  refine le_csSup hb ⟨range p.U, ?_, ?_, mk_range_eq _ hinj⟩
  · rintro _ ⟨a, rfl⟩
    exact ⟨p.op a, _, p.mem a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact hdis (ne_of_apply_ne _ hne)

end Pack

/-- A large open region has large discrete subspaces. -/
theorem discrete [T2Space X] (s : Scale κ) (hκ : ℵ₀ < κ)
    {W : Set X} (ho : IsOpen W) (hw : κ ≤ #W) (ha : #A < κ) :
    ∃ p : Pack False X A, ∀ a, p.U a ⊆ W := by
  classical
  let μ := max ℵ₀ #A
  have hμ : ℵ₀ ≤ μ := le_max_left _ _
  have hlt : μ < κ := max_lt hκ ha
  have hh (a b : W) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a.val ∈ U ∧ b.val ∈ V ∧
      (a ≠ b → Disjoint U V) := by
    by_cases h : a = b
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun hn => (hn h).elim⟩
    obtain ⟨U, V, hu, hv, h1, h2, hd⟩ := t2_separation (mt Subtype.ext h)
    exact ⟨U, V, hu, hv, h1, h2, fun _ => hd⟩
  choose U V hu hv h1 h2 hd using hh
  let f (a b d : W) : Fin 4 :=
    if a.val ∈ V b d then (if d.val ∈ U a b then 3 else 2)
    else if d.val ∈ U a b then 1 else 0
  obtain ⟨x, k, hx, hf⟩ := triples hμ ((s.small (s.small hlt)).trans_le hw) f
  have : NoMaxOrder (Index μ) := Cardinal.noMaxOrder (hμ.trans (le_succ _))
  obtain ⟨e⟩ := (show #A ≤ #(Index μ) by
    simpa [Index] using (le_max_right ℵ₀ #A).trans (le_succ μ))
  let b (a : A) := succ (e a)
  let d (a : A) := succ (b a)
  refine ⟨⟨fun a => (x (b a)).val,
    fun a => W ∩ (V (x (e a)) (x (b a)) ∩ U (x (b a)) (x (d a))),
    fun _ => ho.inter ((hv _ _).inter (hu _ _)),
    fun _ => ⟨(x _).property, h2 _ _, h1 _ _⟩, ?_, False.elim⟩, fun _ => inter_subset_left⟩
  rintro a j han ⟨-, hvj, huj⟩
  have h1j : e j < b j := lt_succ _
  have h2j : b j < d j := lt_succ _
  have hd₁ := disjoint_left.mp (hd _ _ (hx.ne h1j.ne))
  have hd₂ := disjoint_left.mp (hd _ _ (hx.ne h2j.ne))
  rcases lt_or_gt_of_ne (e.injective.ne han) with h | h
  · rcases (show b a ≤ e j from succ_le_of_lt h).eq_or_lt with he | he
    · rw [he] at hvj
      exact hd₁ (h1 _ _) hvj
    have hco := (hf _ _ _ he h1j).trans (hf _ _ _ (he.trans h1j) h2j).symm
    have hnv : (x (b a)).val ∉ V (x (b j)) (x (d j)) := hd₂ huj
    simp only [f, hvj, hnv, ↓reduceIte] at hco
    split_ifs at hco <;> omega
  · have hj : b j < b a := (succ_le_of_lt h).trans_lt (lt_succ _)
    rcases (show d j ≤ b a from succ_le_of_lt hj).eq_or_lt with he | he
    · rw [← he] at huj
      exact hd₂ huj (h2 _ _)
    have hco := (hf _ _ _ h1j hj).trans (hf _ _ _ h2j he).symm
    have hnu : (x (b a)).val ∉ U (x (e j)) (x (b j)) := fun hm => hd₁ hm hvj
    simp only [f, huj, hnu, ↓reduceIte] at hco
    split_ifs at hco <;> omega

end TopologyByExample.OpenProblems.Resolved.DSeven
