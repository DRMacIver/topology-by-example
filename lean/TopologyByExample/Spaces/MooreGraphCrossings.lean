/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSize
public import TopologyByExample.Spaces.MooreGraphTwoSets
public import TopologyByExample.Spaces.MooreGraphExpansion

/-!
# An obstruction on large sets of vertices

Suppose that across any two sufficiently large sets there are edges
at arbitrarily high levels on both ends. Thinning makes the thresholds
constant and leaves an edge common to two proposed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} (A : Data V) (κ : Cardinal.{0})

/-- Above every common threshold there is an edge across any two
vertex sets of cardinality greater than κ. -/
def Crossings : Prop :=
  ∀ S T : Set V, κ < #S → κ < #T → ∀ n : ℕ, ∃ e : A.Edge,
    e.left ∈ S ∧ e.right ∈ T ∧ n ≤ e.l ∧ n ≤ e.r

variable {A κ} {S T : Set V}

theorem mk_iUnion_nat (hk : ℵ₀ ≤ κ) {F : ℕ → Set V} (hF : ∀ n, #(F n) ≤ κ) :
    #(⋃ n, F n) ≤ κ := by
  refine (mk_iUnion_le _).trans ?_
  rw [mk_nat]
  exact (mul_le_mul' hk (ciSup_le hF)).trans_eq (mul_eq_self hk)

private theorem large_fiber (hk : ℵ₀ ≤ κ) (hs : κ < #S) (f : V → ℕ) :
    ∃ n, κ < #{x ∈ S | f x = n} := by
  by_contra! h
  apply hs.not_ge
  refine (mk_le_mk_of_subset ?_).trans (mk_iUnion_nat hk h)
  exact fun x hx ↦ mem_iUnion.mpr ⟨f x, hx, rfl⟩

theorem Crossings.witness (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hs : κ < #S)
    (ht : κ < #T) (f g : V → ℕ) :
    ∃ e : A.Edge, e.left ∈ S ∧ e.right ∈ T ∧ f e.left ≤ e.l ∧ g e.right ≤ e.r := by
  obtain ⟨n, hn⟩ := large_fiber hk hs f
  obtain ⟨m, hm⟩ := large_fiber hk ht g
  obtain ⟨e, ⟨hx, hf⟩, ⟨hy, hg⟩, hl, hr⟩ := h _ _ hn hm (max n m)
  exact ⟨e, hx, hy, hf.le.trans ((le_max_left _ _).trans hl),
    hg.le.trans ((le_max_right _ _).trans hr)⟩

/-- Every separated vertex family has size at most κ. -/
theorem Crossings.small (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hs : A.Separated S) :
    #S ≤ κ := by
  by_contra! ht
  obtain ⟨f, hf⟩ := hs
  obtain ⟨e, hx, hy, hl, hr⟩ := h.witness hk ht ht f f
  exact (hf e hx hy).elim hl.not_gt hr.not_gt

theorem Crossings.not_across (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    (hs : κ < #S) (ht : κ < #T) : ¬A.Across S T := by
  rintro ⟨f, g, hf⟩
  obtain ⟨e, hx, hy, hl, hr⟩ := h.witness hk hs ht f g
  exact disjoint_left.mp (hf _ hx _ hy) ((edge_mem_star (e := e)).mpr (.inl ⟨rfl, hl⟩))
    (edge_mem_star.mpr (.inr ⟨rfl, hr⟩))

/-- The whole vertex set may witness failure even of weak separation. -/
theorem Crossings.small_expansion (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    {E : Set A.Space} (he : E ⊆ A.vertices) (hp : Expands E) : #E ≤ κ := by
  rw [← A.mk_labels_eq he]
  exact h.small hk (separated_of_expands hp)

/-- The closure of an open set containing more than κ vertices misses at most κ vertices. -/
theorem Crossings.small_complement (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    {U : Set A.Space} (hu : IsOpen U) (hs : κ < #(A.labels U)) :
    #(A.labels (closure U)ᶜ) ≤ κ := by
  by_contra! ht
  exact h.not_across hk hs ht (across_of_separatedNhds
    ⟨U, (closure U)ᶜ, hu, isClosed_closure.isOpen_compl, Subset.rfl, Subset.rfl,
      disjoint_compl_right.mono_left subset_closure⟩)


theorem Crossings.not_collectionwiseHausdorff (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    (hv : κ < #V) : ¬CollectionwiseHausdorffSpace A.Space := by
  intro hc
  have hs := h.small hk (A.collectionwiseHausdorff_iff.mp hc)
  rw [mk_univ] at hs
  exact hv.not_ge hs

theorem exists_large_fibers (hk : ℵ₀ ≤ κ) (hv : κ < #V) :
    ∃ p : V → ℕ, ∀ n, κ < #{x | p x = n} := by
  have : Infinite V := aleph0_le_mk_iff.mp (hk.trans hv.le)
  have he : #(ℕ × V) = #V := by
    simp only [mk_prod, lift_id, mk_nat, aleph0_mul_mk_eq]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun x ↦ (e.symm x).1, fun n ↦ hv.trans_le ?_⟩
  refine mk_le_of_injective
    (f := fun x ↦ ⟨e (n, x), show (e.symm (e (n, x))).1 = n by simp⟩) ?_
  exact fun x y h ↦ (Prod.mk.inj (e.injective (congrArg Subtype.val h))).2

theorem Crossings.not_normal (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hv : κ < #V) :
    ¬NormalSpace A.Space := by
  intro hn
  obtain ⟨p, hp⟩ := exists_large_fibers hk hv
  exact h.not_across hk (hp 0) (hp 1) ((A.normal_iff.mp hn) _ _
    (disjoint_left.mpr fun _ hx hy ↦ Nat.zero_ne_one ((Eq.symm hx).trans hy)))

end TopologyByExample.MooreGraphs.Data
