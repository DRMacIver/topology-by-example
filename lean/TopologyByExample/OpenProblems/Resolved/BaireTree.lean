/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.SpecialOrders

/-!
# Baire trees and special off-diagonal squares

By the Baumgartner–Malitz–Reinhardt theorem, under Martin's axiom at ℵ₁ a splitting
Baire tree of height ω₁ with countable levels has cofinal chains in every cone.
Two incompatible cones then give a chain through the off-diagonal square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.BaireTree

open Set EncyclopediaAndHandbook
open Cardinal hiding univ

private abbrev W := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem mk_W : #W = ℵ₁ := mk_ord_toType _

private theorem countable_initial (a : W) : (Iic a).Countable := by
  rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
  have hw : (#W).ord = Ordinal.type LT.lt (α := W) := by
    rw [mk_W]
    exact (Ordinal.type_toType _).symm
  exact (mk_Iic_lt a hw (aleph0_lt_aleph_one.le.trans_eq mk_W.symm)).trans_eq mk_W

variable {U : Type} [PartialOrder U] {ht : U → W} (h : IsKappaTree ℵ₁ ht)

include h

private theorem above {x y z : U} (hx : x < z) (hy : y < z) (hl : ht x < ht y) : x < y := by
  obtain ⟨u, ⟨hu, he⟩, _⟩ := h.2.1 y (ht x) hl
  have he' : u = x := (h.2.1 z (ht x) (h.1 z x hx)).unique ⟨hu.trans hy, he⟩ ⟨hx, rfl⟩
  exact he' ▸ hu

private theorem tree_order {x y z : U} (hx : x < z) (hy : y < z) : x ≤ y ∨ y ≤ x := by
  rcases lt_trichotomy (ht x) (ht y) with hl | he | hl
  · exact Or.inl (above h hx hy hl).le
  · exact Or.inl ((h.2.1 z (ht y) (h.1 z y hy)).unique ⟨hx, he⟩ ⟨hy, rfl⟩).le
  exact Or.inr (above h hy hx hl).le

private theorem small : #U ≤ ℵ₁ := by
  have H (a : W) : Nonempty ({x | ht x = a} ↪ ℕ) := by
    change #({x | ht x = a} : Set U) ≤ #ℕ
    rw [mk_nat, ← lt_aleph_one_iff]
    exact (h.2.2 a).2
  let f (x : U) := (ht x, (H (ht x)).some ⟨x, rfl⟩)
  have hf : Function.Injective f := by
    intro x y he
    have hx : ht x = ht y := congrArg Prod.fst he
    let p (a : W) (z : U) (hz : ht z = a) := (H a).some ⟨z, hz⟩
    have hg : (f x).2 = p (ht y) x hx := by
      generalize ht y = a at hx ⊢
      subst a
      rfl
    have he' : p (ht y) x hx = p (ht y) y rfl := hg.symm.trans (congrArg Prod.snd he)
    exact congrArg Subtype.val ((H _).some.injective he')
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat, mk_W]
  exact Cardinal.mul_le_of_le aleph0_lt_aleph_one.le le_rfl aleph0_lt_aleph_one.le

private theorem bounded_chains (x : U) (C : Set (Ici x))
    (hb : ∃ a, ∀ p ∈ C, ht p.val ≤ a) : C.Countable := by
  obtain ⟨a, ha⟩ := hb
  have hc (i : W) : {p : U | ht p = i}.Countable :=
    le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (h.2.2 i).2)
  have hs := ((countable_initial a).biUnion fun i _ ↦ hc i).preimage
    (show Function.Injective (Subtype.val : Ici x → U) from Subtype.val_injective)
  apply hs.mono
  intro p hp
  exact mem_iUnion₂.mpr ⟨ht p.val, ha p hp, rfl⟩

private theorem cofinal_branch
    (spl : ∀ x : U, ∃ y z : U, x ≤ y ∧ x ≤ z ∧ ¬ y ≤ z ∧ ¬ z ≤ y)
    (baire : ∀ D : ℕ → Set U, (∀ n, (∀ x : U, ∃ y ∈ D n, x ≤ y) ∧
      ∀ x ∈ D n, ∀ y : U, x ≤ y → y ∈ D n) →
      ∀ x : U, ∃ y : U, x ≤ y ∧ ∀ n, y ∈ D n)
    (x : U) (spec : (∀ C : Set (Ici x), IsChain (· ≤ ·) C → C.Countable) →
      ∃ c : Ici x → ℕ, ∀ u v, u < v → c u ≠ c v) :
    ∃ b : W → U, ∀ a, ht (b a) = a ∧ (ht x < a → x < b a) ∧
      ∀ i < a, b i < b a := by
  have H : ∃ C : Set (Ici x), IsChain (· ≤ ·) C ∧ ∀ a, ∃ p ∈ C, a < ht p.val := by
    by_contra! hC
    obtain ⟨c, hc⟩ := spec fun C hC' ↦ bounded_chains h x C (hC C hC')
    let D (n : ℕ) := {u : U | ∀ v : Ici x, u ≤ v.val → c v ≠ n}
    have hd (n : ℕ) : (∀ u : U, ∃ y ∈ D n, u ≤ y) ∧
        ∀ u ∈ D n, ∀ v : U, u ≤ v → v ∈ D n := by
      refine ⟨fun u ↦ ?_, fun _ hu _ huv v hv ↦ hu v (huv.trans hv)⟩
      by_cases hu : u ∈ D n
      · exact ⟨u, hu, le_rfl⟩
      simp only [D, mem_ofPred_eq, not_forall, ne_eq, not_not] at hu
      obtain ⟨v, hv, he⟩ := hu
      obtain ⟨y, z, hy, hz, hyz, _⟩ := spl v.val
      have hlt : v.val < y := lt_of_le_not_ge hy fun he' ↦ hyz (he'.trans hz)
      exact ⟨y, fun w hw hcw ↦ hc v w (hlt.trans_le hw) (he.trans hcw.symm), hv.trans hy⟩
    obtain ⟨u, hu, hU⟩ := baire D hd x
    exact hU (c ⟨u, hu⟩) ⟨u, hu⟩ le_rfl rfl
  obtain ⟨C, hC, hh⟩ := H
  choose p hp ht' using hh
  choose b hb _ using fun a ↦ h.2.1 (p a).val a (ht' a)
  refine ⟨b, fun a ↦ ⟨(hb a).2, fun ha ↦ ?_, fun i hi ↦ ?_⟩⟩
  · have hx : x < (p a).val :=
      lt_of_le_of_ne (p a).property (fun e ↦ (ha.trans (ht' a)).ne (congrArg ht e))
    exact above h hx (hb a).1 (ha.trans_eq (hb a).2.symm)
  have hl : ht (b i) < ht (b a) := (hb i).2.trans_lt (hi.trans_eq (hb a).2.symm)
  rcases hC.total (hp i) (hp a) with hia | hai
  · exact above h ((hb i).1.trans_le hia) (hb a).1 hl
  exact above h (hb i).1 ((hb a).1.trans_le hai) hl

private theorem incompatible_branches
    (f : {p : U × U // ht p.fst = ht p.snd ∧ p.fst ≠ p.snd} → ℕ)
    (hf : ∀ p q, f p = f q → p ≠ q → ¬ (p.val.fst ≤ q.val.fst ∧ p.val.snd ≤ q.val.snd))
    {x y : U} (hxy : ¬ x ≤ y) (hyx : ¬ y ≤ x)
    {b c : W → U} (hb : ∀ a, ht (b a) = a ∧ (ht x < a → x < b a) ∧ ∀ i < a, b i < b a)
    (hc : ∀ a, ht (c a) = a ∧ (ht y < a → y < c a) ∧ ∀ i < a, c i < c a) :
    False := by
  let k := max (ht x) (ht y)
  have hne (a : Ioi k) : b a ≠ c a := by
    intro he
    have hx := (hb a).2.1 ((le_max_left _ _).trans_lt a.property)
    have hy := (hc a).2.1 ((le_max_right _ _).trans_lt a.property)
    rw [he] at hx
    exact (tree_order h hx hy).elim hxy hyx
  let p (a : Ioi k) : {p : U × U // ht p.fst = ht p.snd ∧ p.fst ≠ p.snd} :=
    ⟨(b a, c a), (hb a).1.trans (hc a).1.symm, hne a⟩
  have hit (a d : Ioi k) (had : a < d) : f (p a) ≠ f (p d) := by
    have hl := (hb d).2.2 a had
    exact fun he ↦ hf _ _ he (fun h ↦ hl.ne (congrArg (fun v ↦ v.val.1) h))
      ⟨hl.le, ((hc d).2.2 a had).le⟩
  have hi : Function.Injective (f ∘ p) := fun a d he ↦
    le_antisymm (le_of_not_gt fun h ↦ hit d a h he.symm) (le_of_not_gt fun h ↦ hit a d h he)
  have ht : (Ioi k).Countable := countable_coe_iff.mp hi.countable
  have hw : (univ : Set W).Countable := by simpa using (countable_initial k).union ht
  exact aleph0_lt_aleph_one.not_ge (mk_W.symm.le.trans (mk_le_aleph0_iff.mpr
    (countable_univ_iff.mp hw)))

omit h in
/-- The negative consistency direction of TBE-OP-4064 under Martin's axiom at ℵ₁. -/
public theorem of_ma (ma : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ ZfcBaireTreeSizeCSpecialOffDiagonal := by
  rintro ⟨T, _, t, ht, _, hs, hd, f, hf⟩
  have branch (x : T) :=
    cofinal_branch ht hs hd x (fun hc ↦ SpecialOrders.exists_coloring ma
      (fun _ _ _ hu hv ↦ tree_order ht hu hv) hc ((mk_set_le _).trans (small ht)))
  have hn : Nonempty W := mk_ne_zero_iff.mp (mk_W.trans_ne
    (aleph0_pos.trans aleph0_lt_aleph_one).ne')
  obtain ⟨p, _⟩ := (ht.2.2 (Classical.arbitrary W)).1
  obtain ⟨x, y, _, _, hxy, hyx⟩ := hs p
  obtain ⟨b, hb⟩ := branch x
  obtain ⟨c, hc⟩ := branch y
  exact incompatible_branches ht f hf hxy hyx hb hc

end TopologyByExample.OpenProblems.Resolved.BaireTree
