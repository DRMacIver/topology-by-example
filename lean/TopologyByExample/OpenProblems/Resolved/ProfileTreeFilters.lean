/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTreeEmbed
public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Tactic

/-!
# Nonisomorphic homogeneous idempotent filters (TBE-OP-11258)

For each free ultrafilter on the labels, the dual filter on the trees
is isomorphic to its Fubini square and to each positive restriction.
To distinguish them, observe that the ultrafilter on the labels is a
projection of the dual filter. If the dual filters were all isomorphic
then all free ultrafilters would be projections of one filter on a
countable set.

The argument for positive restrictions adapts the proof of TBE-OP-0738
written by Codex under the direction of Evgenii Pavlov. This file was
written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileTree

private def c : ℕ ≃ T := nonempty_equiv_of_countable.some

private def pair : (T × T) ≃ T := nonempty_equiv_of_countable.some

/- Make the node operation surjective by absorbing all leaves into one row. -/
private def pack : T × T → T
  | (.leaf 0, .leaf a) => .leaf a
  | (.leaf 0, .node x y) => .node (.leaf 0) (pair (x, y))
  | (i, j) => .node i j

private def unpack : T → T × T
  | .leaf a => (.leaf 0, .leaf a)
  | .node (.leaf 0) z => (.leaf 0, .node (pair.symm z).1 (pair.symm z).2)
  | .node i j => (i, j)

private def packing : (T × T) ≃ T where
  toFun := pack
  invFun := unpack
  left_inv t := by
    obtain ⟨(_ | _) | _, _ | _⟩ := t <;> simp [pack, unpack]
  right_inv t := by
    rcases t with _ | ⟨(_ | _) | _, _⟩ <;> simp [unpack, pack]

private theorem packing_eq {x : T} (hx : x ≠ .leaf 0) (y : T) :
    packing (x, y) = .node x y := by
  rcases x with (_ | _) | _ <;> first | rfl | exact (hx rfl).elim

private def splitTrees : ℕ ≃ ℕ × ℕ :=
  (c.trans packing.symm).trans (c.symm.prodCongr c.symm)

private def dual (p : Free) : Filter ℕ where
  sets := {S | Small p.val (c.symm ⁻¹' Sᶜ)}
  univ_sets := by simp [Small.empty]
  sets_of_superset h hs := h.mono (preimage_mono (compl_subset_compl.mpr hs))
  inter_sets {S U} hS hU := by
    change Small p.val (c.symm ⁻¹' (S ∩ U)ᶜ)
    rw [compl_inter, preimage_union]
    exact hS.union hU

private theorem proper (p : Free) : (∅ : Set ℕ) ∉ dual p := by
  change ¬ Small p.val (c.symm ⁻¹' (∅ : Set ℕ)ᶜ)
  simpa using (large_univ (p := p.val))

private theorem square (p : Free) (S : Set ℕ) :
    S ∈ dual p ↔ {x | {y | (x, y) ∈ splitTrees '' S} ∈ dual p} ∈ dual p := by
  let R := {i | ¬ Small p.val (row (c.symm ⁻¹' Sᶜ) i)}
  let Q := {i : T | {y | (c.symm i, y) ∈ splitTrees '' S} ∉ dual p}
  have he (i : T) (hi : i ≠ .leaf 0) : i ∈ R ↔ i ∈ Q := by
    apply not_congr
    apply iff_of_eq
    apply congrArg (Small p.val)
    ext j
    change (c.symm (.node i j) ∉ S) ↔ (c.symm i, c.symm j) ∉ splitTrees '' S
    rw [Equiv.image_eq_preimage_symm]
    simp [splitTrees, packing_eq hi]
  change Small p.val (c.symm ⁻¹' Sᶜ) ↔ Small p.val Q
  rw [rows_iff]
  have hs : Small p.val {T.leaf 0} := finite (finite_singleton _)
  exact ⟨fun h ↦ (h.union hs).mono fun i hi ↦
    or_iff_not_imp_right.mpr fun hn ↦ (he i hn).mpr hi,
    fun h ↦ (h.union hs).mono fun i hi ↦
      or_iff_not_imp_right.mpr fun hn ↦ (he i hn).mp hi⟩

private theorem homogeneous (p : Free) (A : Set ℕ) (hA : A ∉ dual p) :
    ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
      S ∈ dual p ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ dual p := by
  let H : Positive p := ⟨c.symm ⁻¹' Aᶜ, hA⟩
  obtain ⟨j, hj, hm, hi, hr⟩ := embedding H
  let f : T → {n : ℕ // n ∉ A} := fun x ↦ ⟨c.symm (j x), hm x⟩
  have hf : Injective f := fun _ _ h ↦ hj (c.symm.injective (congrArg Subtype.val h))
  obtain ⟨k, hk, he⟩ := Embedding.schroeder_bernstein_of_rel hf
    (c.injective.comp Subtype.val_injective) (fun x y ↦ c y.val = j x ∨ c y.val = x)
    (fun _ ↦ .inl (c.apply_symm_apply _)) (fun _ ↦ .inr rfl)
  let e := c.trans (Equiv.ofBijective k hk)
  refine ⟨e, fun S ↦ ?_⟩
  let D := c.symm ⁻¹' Sᶜ
  let U := c.symm ⁻¹' (Subtype.val '' (e '' S) ∪ A)ᶜ
  have rel (n : ℕ) : c (e n).val = j (c n) ∨ c (e n).val = c n := he (c n)
  change Small p.val D ↔ Small p.val U
  constructor
  · intro h
    refine ((hi D h).union h).mono fun x hx ↦ ?_
    have hn : c.symm x ∉ A := fun ha ↦ hx (.inr ha)
    obtain ⟨n, hne⟩ := e.surjective ⟨c.symm x, hn⟩
    have hd : c n ∈ D := by
      change c.symm (c n) ∉ S
      rw [c.symm_apply_apply]
      exact fun hs ↦ hx (.inl ⟨_, ⟨n, hs, hne⟩, rfl⟩)
    have hh := rel n
    rw [hne, c.apply_symm_apply] at hh
    exact hh.elim (fun he ↦ .inl ⟨_, hd, he.symm⟩) fun he ↦ .inr (he.symm ▸ hd)
  · intro h
    refine ((hr U h).union h).mono fun x hx ↦ ?_
    have hu : c (e (c.symm x)).val ∈ U := by
      change c.symm (c (e (c.symm x)).val) ∉ Subtype.val '' (e '' S) ∪ A
      rw [c.symm_apply_apply]
      rintro (⟨_, ⟨n, hn, rfl⟩, he⟩ | ha)
      · exact hx (e.injective (Subtype.ext he) ▸ hn)
      exact (e _).property ha
    have hh := rel (c.symm x)
    rw [c.apply_symm_apply] at hh
    exact hh.elim (fun he ↦ .inl (show j x ∈ U from he ▸ hu)) fun he ↦ .inr (he ▸ hu)


private theorem projection (p : Free) (S : Set ℕ) :
    S ∈ p.val ↔ (label ∘ c) ⁻¹' S ∈ dual p := by
  change S ∈ p.val ↔ Small p.val (c.symm ⁻¹' ((label ∘ c) ⁻¹' S)ᶜ)
  rw [show c.symm ⁻¹' ((label ∘ c) ⁻¹' S)ᶜ = label ⁻¹' Sᶜ by ext; simp]
  constructor
  · exact fun h ↦ label_small fun hh ↦ Ultrafilter.compl_mem_iff_notMem.mp hh h
  intro h
  by_contra hn
  have hu := (label_small hn).union h
  rw [← preimage_union, union_compl_self, preimage_univ] at hu
  exact large_univ hu

private theorem omitted (p : Free) :
    ∃ q : Free, ¬ ∃ f : ℕ → ℕ, ∀ S : Set ℕ, S ∈ q.val ↔ f ⁻¹' S ∈ dual p := by
  by_contra! h
  have hh (q : Ultrafilter ℕ) : ∃ f : ℕ → ℕ, ∀ S : Set ℕ,
      S ∈ q ↔ f ⁻¹' S ∈ dual p := by
    rcases q.le_cofinite_or_eq_pure with he | ⟨a, rfl⟩
    · exact h ⟨q, he⟩
    refine ⟨fun _ ↦ a, fun S ↦ ?_⟩
    change a ∈ S ↔ _
    by_cases ha : a ∈ S
    · rw [show (fun _ : ℕ ↦ a) ⁻¹' S = Set.univ by ext; simp [ha]]
      exact iff_of_true ha univ_mem
    rw [show (fun _ : ℕ ↦ a) ⁻¹' S = ∅ by ext; simp [ha]]
    exact iff_of_false ha (proper p)
  choose f hf using hh
  have hi : Injective f := by
    intro x y he
    exact Ultrafilter.ext fun S ↦ by rw [hf x S, hf y S, he]
  have hle := mk_le_of_injective hi
  rw [mk_ultrafilter_of_infinite, ← power_def ℕ ℕ, mk_nat,
    two_power_aleph0, aleph0_power_aleph0] at hle
  exact (cantor _).not_ge hle

private theorem properties (p : Free) :
    dual p ≠ ⊥ ∧ dual p ≤ cofinite ∧
    (∃ e : ℕ ≃ ℕ × ℕ, ∀ S : Set ℕ,
      S ∈ dual p ↔ {a : ℕ | {b : ℕ | (a, b) ∈ e '' S} ∈ dual p} ∈ dual p) ∧
    ∀ A : Set ℕ, A ∉ dual p →
      ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
        S ∈ dual p ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ dual p :=
  ⟨fun he ↦ proper p (by rw [he]; exact mem_bot),
    fun _ h ↦ finite ((mem_cofinite.mp h).preimage c.symm.injective.injOn),
    ⟨splitTrees, square p⟩, homogeneous p⟩

/-- Two nonisomorphic idempotent homogeneous free filters on the natural numbers. -/
theorem op11258 : JournalFollowUps.TwoNonIsomorphicIdempotentHomogeneousFreeFilters := by
  let p : Free := ⟨hyperfilter ℕ, hyperfilter_le_cofinite⟩
  obtain ⟨q, hq⟩ := omitted p
  refine ⟨dual p, dual q, properties p, properties q, ?_⟩
  rintro ⟨σ, hσ⟩
  refine hq ⟨(label ∘ c) ∘ σ, fun S ↦ ?_⟩
  rw [preimage_comp, hσ, σ.image_preimage]
  exact projection q S

assert_standard_axioms op11258

end TopologyByExample.OpenProblems.Resolved.ProfileTree
