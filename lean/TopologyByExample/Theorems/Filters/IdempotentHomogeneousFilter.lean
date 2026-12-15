/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Cofinite
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# A free filter on the naturals isomorphic to its Fubini square and to its restrictions

A filter `ℱ` on `ℕ` is *idempotent* if it is isomorphic to its Fubini square `ℱ²`, and
*homogeneous* if it is isomorphic to its restriction `ℱ | A` to every positive set `A`.

Read subsets of the naturals as matrices via the pairing function. Generate the least
ideal containing the finite sets and closed under taking matrices with small rows
off a small exceptional set. Its dual filter is isomorphic to its Fubini square.

To prove homogeneity we recursively embed the naturals into each positive set.
The row and column maps for each embedding are themselves members of the same
family of embeddings, up to two exceptional points. Induction on the generation
of the ideal then shows that images and preimages of small sets are small.
A pointwise form of Cantor–Bernstein gives the desired bijection.

## Main statement

* `TopologyByExample.IdempotentHomogeneousFilter.exists_filter`: there is a proper free
  filter on `ℕ`
  isomorphic to its Fubini square and to its restriction to every positive set.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Function

namespace TopologyByExample.IdempotentHomogeneousFilter

private def row (A : Set ℕ) (x : ℕ) : Set ℕ := Nat.pair x ⁻¹' A

private theorem finite_row {A : Set ℕ} (h : A.Finite) (x : ℕ) : (row A x).Finite :=
  h.preimage (Injective.injOn (f := Nat.pair x) fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2)

private inductive SmallSet : Set ℕ → Prop
  | finite {A : Set ℕ} (hA : A.Finite) : SmallSet A
  | matrix {A U} (hU : SmallSet U) (h : ∀ i ∉ U, SmallSet (row A i)) : SmallSet A

private theorem SmallSet.missing {A : Set ℕ} (h : SmallSet A) : ∃ x, x ∉ A := by
  induction h with
  | finite hA => exact hA.infinite_compl.nonempty
  | matrix _ _ ih ir =>
    obtain ⟨i, hi⟩ := ih
    obtain ⟨j, hj⟩ := ir i hi
    exact ⟨Nat.pair i j, hj⟩

private theorem positive_univ : ¬SmallSet univ := by
  intro h
  obtain ⟨x, hx⟩ := h.missing
  exact hx (mem_univ x)

private theorem SmallSet.mono {A B : Set ℕ} (h : SmallSet A) (hs : B ⊆ A) : SmallSet B := by
  induction h generalizing B with
  | finite hA => exact .finite (hA.subset hs)
  | matrix hu _ _ ir =>
    exact .matrix hu fun i hi ↦ ir i hi (preimage_mono hs)

private theorem SmallSet.add_finite {A B : Set ℕ} (h : SmallSet A) (hb : B.Finite) :
    SmallSet (A ∪ B) := by
  induction h generalizing B with
  | finite hA => exact .finite (hA.union hb)
  | matrix hu _ _ ir => exact .matrix hu fun i hi ↦ ir i hi (finite_row hb i)

private theorem SmallSet.union {A B : Set ℕ} (h : SmallSet A) (hb : SmallSet B) :
    SmallSet (A ∪ B) := by
  induction h generalizing B with
  | finite hA => rw [union_comm]; exact hb.add_finite hA
  | matrix hu hr iu ir =>
    cases hb with
    | finite hB => exact (SmallSet.matrix hu hr).add_finite hB
    | matrix hv hr =>
      refine .matrix (iu hv) fun i hi ↦ ?_
      exact ir i (fun h ↦ hi (Or.inl h)) (hr i fun h ↦ hi (Or.inr h))

private def rows (A : Set ℕ) : Set ℕ := {i | ¬SmallSet (row A i)}

private theorem small_iff_rows (A : Set ℕ) : SmallSet A ↔ SmallSet (rows A) := by
  classical
  constructor
  · intro h
    cases h with
    | finite hA =>
      exact (SmallSet.finite finite_empty).mono fun i hi ↦ (hi (.finite (finite_row hA i))).elim
    | matrix hU hr =>
      exact hU.mono fun i hi ↦ by_contra fun hn ↦ hi (hr i hn)
  · intro h
    exact .matrix h fun i hi ↦ by_contra hi

private def dual : Filter ℕ where
  sets := {S | SmallSet Sᶜ}
  univ_sets := .finite (by simp)
  sets_of_superset h hs := h.mono (compl_subset_compl.mpr hs)
  inter_sets {S T} hS hT := by
    change SmallSet (S ∩ T)ᶜ
    rw [compl_inter]
    exact hS.union hT

private theorem square (S : Set ℕ) :
    S ∈ dual ↔ {x | {y | (x, y) ∈ Nat.pairEquiv.symm '' S} ∈ dual} ∈ dual := by
  have hrow (x : ℕ) : {y | (x, y) ∈ Nat.pairEquiv.symm '' S} = row S x := by
    ext y
    rw [mem_ofPred_eq, Equiv.image_eq_preimage_symm]
    rfl
  simp_rw [hrow]
  exact small_iff_rows Sᶜ

private abbrev Pos := {A : Set ℕ // ¬SmallSet A}

private theorem two (A : Pos) : A.val.Nontrivial :=
  Set.Infinite.nontrivial (fun h ↦ A.property (.finite h))

private def leaves (A : Pos) := (two A).choose

private def tailSet (A : Pos) := A.val \ {(leaves A).1, (leaves A).2}

private theorem tail_positive (A : Pos) : ¬SmallSet (tailSet A) := by
  intro h
  apply A.property
  apply (h.add_finite ((finite_singleton (leaves A).2).insert (leaves A).1)).mono
  exact fun x hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

private def outer (A : Pos) : Pos :=
  ⟨rows (tailSet A), fun h ↦ tail_positive A ((small_iff_rows _).mpr h)⟩

open scoped Classical in
private def inner (A : Pos) (i : ℕ) : Pos :=
  if h : i ∈ (outer A).val then ⟨row (tailSet A) i, h⟩ else ⟨univ, positive_univ⟩

private theorem inner_val {A : Pos} {i : ℕ} (hi : i ∈ (outer A).val) :
    (inner A i).val = row (tailSet A) i := by
  simp [inner, hi]

private theorem right_lt {n : ℕ} (hn : 2 ≤ n) : (Nat.unpair n).2 < n := by
  have h := Nat.pair_unpair n
  generalize Nat.unpair n = p at h ⊢
  obtain ⟨a, b⟩ := p
  change b < n
  change Nat.pair a b = n at h
  unfold Nat.pair at h
  split at h
  · by_cases hb : 2 ≤ b
    · have := Nat.mul_le_mul_right b hb
      omega
    · have : b = 1 := by omega
      subst b
      omega
  · have : 0 < a := by
      by_contra ht
      have : a = 0 := by omega
      subst a
      omega
    omega

private def embed (n : ℕ) (A : Pos) : ℕ :=
  if _hn : 2 ≤ n then
    let i := embed (Nat.unpair n).1 (outer A)
    Nat.pair i (embed (Nat.unpair n).2 (inner A i))
  else if n = 0 then (leaves A).1 else (leaves A).2
termination_by n
decreasing_by
  · exact Nat.unpair_lt (by omega)
  · exact right_lt _hn

private def f (A : Pos) (n : ℕ) := embed n A

private theorem f_zero (A : Pos) : f A 0 = (leaves A).1 := by rw [f, embed]; simp
private theorem f_one (A : Pos) : f A 1 = (leaves A).2 := by rw [f, embed]; simp

private theorem f_pair (A : Pos) (x y : ℕ) (h : 2 ≤ Nat.pair x y) :
    f A (Nat.pair x y) =
      Nat.pair (f (outer A) x) (f (inner A (f (outer A) x)) y) := by
  unfold f
  rw [embed, dite_eq_left h, Nat.unpair_pair]

private theorem f_node (A : Pos) {n : ℕ} (hn : 2 ≤ n) :
    f A n = Nat.pair (f (outer A) (Nat.unpair n).1)
      (f (inner A (f (outer A) (Nat.unpair n).1)) (Nat.unpair n).2) := by
  simpa only [Nat.pair_unpair] using
    f_pair A (Nat.unpair n).1 (Nat.unpair n).2 (by simpa using hn)

private theorem node_mem (A : Pos) {n : ℕ} (hn : 2 ≤ n)
    (h : ∀ m < n, ∀ B, f B m ∈ B.val) : f A n ∈ tailSet A := by
  have hx := h _ (Nat.unpair_lt (show 1 ≤ n by omega)) (outer A)
  have hy := h _ (right_lt hn) (inner A (f (outer A) (Nat.unpair n).1))
  rw [inner_val hx] at hy
  rw [f_node A hn]
  exact hy

private theorem f_mem (n : ℕ) (A : Pos) : f A n ∈ A.val := by
  induction n using Nat.strong_induction_on generalizing A with
  | ind n ih =>
    by_cases hn : 2 ≤ n
    · exact (node_mem A hn ih).1
    rcases (show n = 0 ∨ n = 1 by omega) with rfl | rfl
    · rw [f_zero]
      exact (two A).choose_fst_mem
    · rw [f_one]
      exact (two A).choose_snd_mem

private theorem f_not_leaf (A : Pos) {n : ℕ} (hn : 2 ≤ n) :
    f A n ∉ ({(leaves A).1, (leaves A).2} : Set ℕ) :=
  (node_mem A hn fun m _ ↦ f_mem m).2

private theorem f_inj (A : Pos) : Injective (f A) := by
  intro n m
  induction n using Nat.strong_induction_on generalizing A m with
  | ind n ih =>
    intro he
    by_cases hn : 2 ≤ n
    · have hm : 2 ≤ m := by
        by_contra h
        apply f_not_leaf A hn
        rw [he]
        rcases (show m = 0 ∨ m = 1 by omega) with rfl | rfl <;> simp [f_zero, f_one]
      rw [f_node A hn, f_node A hm, Nat.pair_eq_pair] at he
      have h₁ := ih _ (Nat.unpair_lt (show 1 ≤ n by omega)) (outer A) he.1
      have h₂ := he.2
      rw [← h₁] at h₂
      have h₃ := ih _ (right_lt hn) _ h₂
      exact Nat.pairEquiv.symm.injective (Prod.ext h₁ h₃)
    · have hm : m < 2 := by
        by_contra h
        apply f_not_leaf A (show 2 ≤ m by omega)
        rw [← he]
        rcases (show n = 0 ∨ n = 1 by omega) with rfl | rfl <;> simp [f_zero, f_one]
      have hne : (leaves A).1 ≠ (leaves A).2 := (two A).choose_fst_ne_choose_snd
      rcases (show n = 0 ∨ n = 1 by omega) with rfl | rfl <;>
        rcases (show m = 0 ∨ m = 1 by omega) with rfl | rfl <;>
        simp_all only [f_zero, f_one, hne.symm]

private theorem image_row {A : Pos} {D : Set ℕ} {i y : ℕ}
    (h : y ∈ row (f A '' (D \ {0, 1})) i) :
    ∃ x, f (outer A) x = i ∧ y ∈ f (inner A i) '' row D x := by
  obtain ⟨n, ⟨hn, hne⟩, he⟩ := h
  have h₂ : 2 ≤ n := by
    simp only [mem_insert_iff, mem_singleton_iff] at hne
    omega
  rw [f_node A h₂, Nat.pair_eq_pair] at he
  refine ⟨(Nat.unpair n).1, he.1, (Nat.unpair n).2, ?_, ?_⟩
  · simpa [row] using hn
  · rw [← he.1]
    exact he.2

private theorem small_image {D : Set ℕ} (h : SmallSet D) (A : Pos) : SmallSet (f A '' D) := by
  induction h generalizing A with
  | finite hd => exact .finite (hd.image _)
  | @matrix D U _ _ iu ir =>
    have hrest : SmallSet (f A '' (D \ {0, 1})) := by
      refine .matrix (iu (outer A)) fun i hi ↦ ?_
      by_cases hr : ∃ x, f (outer A) x = i
      · obtain ⟨x, hx⟩ := hr
        refine (ir x (fun hu ↦ hi ⟨x, hu, hx⟩) (inner A i)).mono fun y hy ↦ ?_
        obtain ⟨z, hz, hm⟩ := image_row hy
        rwa [f_inj (outer A) (hz.trans hx.symm)] at hm
      · exact (SmallSet.finite finite_empty).mono fun y hy ↦
          (hr ((image_row hy).imp fun _ hx ↦ hx.1)).elim
    refine (hrest.add_finite (((finite_singleton 1).insert 0).image (f A))).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    by_cases hv : x ∈ ({0, 1} : Set ℕ)
    · exact Or.inr ⟨x, hv, rfl⟩
    · exact Or.inl ⟨x, ⟨hx, hv⟩, rfl⟩

private theorem small_preimage {D : Set ℕ} (h : SmallSet D) (A : Pos) :
    SmallSet (f A ⁻¹' D) := by
  induction h generalizing A with
  | finite hd => exact .finite (hd.preimage (f_inj A).injOn)
  | @matrix D U _ _ iu ir =>
    have hrest : SmallSet (f A ⁻¹' D \ {0, 1}) := by
      refine .matrix (iu (outer A)) fun i hi ↦ ?_
      refine (ir _ hi (inner A (f (outer A) i))).mono fun y hy ↦ ?_
      have he : f A (Nat.pair i y) ∈ D := hy.1
      have hne : Nat.pair i y ∉ ({0, 1} : Set ℕ) := hy.2
      simp only [mem_insert_iff, mem_singleton_iff] at hne
      rw [f_pair A i y (by omega)] at he
      exact he
    refine (hrest.add_finite ((finite_singleton 1).insert 0)).mono fun x hx ↦ ?_
    exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

private theorem onto_positive (H : Pos) :
    ∃ e : ℕ ≃ H.val, ∀ D : Set ℕ, SmallSet D ↔ SmallSet (Subtype.val '' (e '' D)) := by
  let j : ℕ → H.val := fun n ↦ ⟨f H n, f_mem n H⟩
  have hj : Injective j := fun _ _ he ↦ f_inj H (congrArg Subtype.val he)
  obtain ⟨k, hk, hr⟩ := Embedding.schroeder_bernstein_of_rel hj Subtype.val_injective
    (fun n y ↦ y.val = f H n ∨ y.val = n) (fun _ ↦ Or.inl rfl) (fun _ ↦ Or.inr rfl)
  refine ⟨Equiv.ofBijective k hk, fun D ↦ ?_⟩
  let M := Subtype.val '' (k '' D)
  change SmallSet D ↔ SmallSet M
  constructor
  · intro h
    refine ((small_image h H).union h).mono ?_
    rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩
    rcases hr n with he | he
    · exact Or.inl ⟨n, hn, he.symm⟩
    · exact Or.inr (he.symm ▸ hn)
  · intro h
    refine ((small_preimage h H).union h).mono fun n hn ↦ ?_
    have hm : (k n).val ∈ M := ⟨_, ⟨n, hn, rfl⟩, rfl⟩
    rcases hr n with he | he
    · rw [he] at hm
      exact Or.inl hm
    · exact Or.inr (he ▸ hm)

private theorem compl_image {A : Set ℕ} (e : ℕ ≃ {n : ℕ // n ∉ A}) (S : Set ℕ) :
    (Subtype.val '' (e '' S) ∪ A)ᶜ = Subtype.val '' (e '' Sᶜ) := by
  ext n
  constructor
  · intro hn
    have hna : n ∉ A := fun h ↦ hn (Or.inr h)
    obtain ⟨m, hm⟩ := e.surjective ⟨n, hna⟩
    refine ⟨⟨n, hna⟩, ⟨m, ?_, hm⟩, rfl⟩
    exact fun hs ↦ hn (Or.inl ⟨⟨n, hna⟩, ⟨m, hs, hm⟩, rfl⟩)
  · rintro ⟨_, ⟨m, hm, rfl⟩, rfl⟩ (⟨_, ⟨k, hk, rfl⟩, he⟩ | ha)
    · exact hm (e.injective (Subtype.ext he) ▸ hk)
    · exact (e m).property ha
/-- There is a proper free filter `ℱ` on `ℕ` isomorphic to its Fubini square `ℱ²` and to `ℱ | A` for
every `A ∉ ℱ`. It is the dual of the ideal generated by the finite sets and the matrix rule. -/
public theorem exists_filter :
    ∃ ℱ : Filter ℕ, ℱ ≠ ⊥ ∧ ℱ ≤ cofinite ∧
      (∃ e : ℕ ≃ ℕ × ℕ, ∀ S : Set ℕ,
        S ∈ ℱ ↔ {a : ℕ | {b : ℕ | (a, b) ∈ e '' S} ∈ ℱ} ∈ ℱ) ∧
      ∀ A : Set ℕ, A ∉ ℱ →
        ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
          S ∈ ℱ ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ ℱ := by
  refine ⟨dual, ?_, fun _ h ↦ SmallSet.finite (mem_cofinite.mp h),
    ⟨Nat.pairEquiv.symm, square⟩, fun A hA ↦ ?_⟩
  · intro he
    have h : (∅ : Set ℕ) ∈ dual := by rw [he]; exact mem_bot
    change SmallSet (∅ : Set ℕ)ᶜ at h
    rw [compl_empty] at h
    exact positive_univ h
  · obtain ⟨e, he⟩ := onto_positive ⟨Aᶜ, hA⟩
    refine ⟨e, fun S ↦ ?_⟩
    change SmallSet Sᶜ ↔ SmallSet (Subtype.val '' (e '' S) ∪ A)ᶜ
    exact (he Sᶜ).trans (iff_of_eq (congrArg SmallSet (compl_image (A := A) e S).symm))

end TopologyByExample.IdempotentHomogeneousFilter
