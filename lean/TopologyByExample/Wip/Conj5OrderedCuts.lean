/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions

/-!
# Ordered pairs of countable separators

Fix two sets which must lie on opposite sides of an open cut. Its remainder
is the closed set missed by both sides. A point is forced if it belongs to
the remainder of every admissible cut with these prescriptions.

We allow any family of admissible remainders at the start. If the forced
sets stay finite while the prescriptions exhaust the two sides of a given
cut, two ordered cuts realize the initial forced set as the exact intersection
of their remainders. Their own remainders lie in a closed countable union of
admissible ones. The two resulting remainders need not themselves be admissible.

The construction uses the diagonal idea of the two-core notes on traces and
the local finiteness argument in `InfiniteRemoval`. It does not assume there
is a fixed countable set supporting the original family of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5OrderedCuts

variable {X : Type*} [TopologicalSpace X]

/-- Open sides of a cut with countable remainder. -/
structure Cut (P Q : Set X) : Prop where
  left : IsOpen P
  right : IsOpen Q
  disj : Disjoint P Q
  small : (P ∪ Q)ᶜ.Countable

/-- Points omitted by every cut with the indicated prescriptions and
an admissible remainder. -/
def forced (𝒜 : Set (Set X)) (U V : Set X) : Set X :=
  {x | ∀ P Q : Set X, Cut P Q → (P ∪ Q)ᶜ ∈ 𝒜 → U ⊆ P → V ⊆ Q → x ∉ P ∪ Q}

/-- Countably many open sets approximating two sides from within. -/
structure Approx (U : ℕ → Set X) (P : Set X) : Prop where
  op : ∀ n, IsOpen (U n)
  mono : Monotone U
  exh : ⋃ n, U n = P

omit [TopologicalSpace X] in
private theorem diagonal {D : Set X} (hd : D.Countable) {J : ℕ → Set X}
    (hf : ∀ n, (J n).Finite) (h : Disjoint D (J 0)) :
    ∃ k : D → ℕ, (∀ d, d.val ∉ J (k d)) ∧ ∀ m, {d | k d < m}.Finite := by
  classical
  let := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let k (d : D) := Nat.findGreatest (fun n ↦ d.val ∉ J n) (e d)
  refine ⟨k, fun d ↦ Nat.findGreatest_spec (P := fun n ↦ d.val ∉ J n)
    (Nat.zero_le (e d)) (disjoint_left.mp h d.property), ?_⟩
  intro m
  refine (((finite_Iio m).preimage he.injOn).union
    ((hf m).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D)).injOn)).subset ?_
  intro d hlt
  rcases lt_or_ge (e d) m with hl | hl
  · exact Or.inl hl
  · exact Or.inr (by_contra fun hn ↦
      not_lt.mpr (Nat.le_findGreatest (P := fun n ↦ d.val ∉ J n) hl hn) hlt)

variable {P Q : Set X} {U V : ℕ → Set X}

private theorem open_inter {D : Type*} {k : D → ℕ}
    (hk : ∀ m, {d | k d < m}.Finite) (hu : Approx U P)
    (G : D → Set X) (ho : ∀ d, IsOpen (G d)) (hg : ∀ d, U (k d) ⊆ G d) :
    IsOpen (P ∩ ⋂ d, G d) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨hx, hxg⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.exh.symm ▸ hx : x ∈ ⋃ i, U i)
  have ht : (⋂ d ∈ {d | k d < n}, G d) ∈ 𝓝 x :=
    (biInter_mem (hk n)).mpr fun d _ ↦ (ho d).mem_nhds (mem_iInter.mp hxg d)
  filter_upwards [(hu.op n).mem_nhds hn, ht] with y hy hs
  refine ⟨hu.exh ▸ mem_iUnion.mpr ⟨n, hy⟩, mem_iInter.mpr fun d ↦ ?_⟩
  rcases lt_or_ge (k d) n with hl | hl
  · exact mem_iInter₂.mp hs d hl
  · exact hg d (hu.mono hl hy)

/-- The intersection of the two remainders can be made exactly the forced set.
The first left side lies in `P` and the second right side lies in `Q`.
Each of the two opposite sides contains its counterpart in the original cut. -/
theorem ordered_cuts {𝒜 : Set (Set X)} (hpq : Cut P Q) (ha : (P ∪ Q)ᶜ ∈ 𝒜)
    (hu : Approx U P) (hv : Approx V Q)
    (hf : ∀ n, (forced 𝒜 (U n) (V n)).Finite) :
    ∃ L R M N : Set X, Cut L R ∧ Cut M N ∧
      U 0 ⊆ L ∧ L ⊆ P ∧ Q ⊆ R ∧ V 0 ⊆ N ∧ N ⊆ Q ∧ P ⊆ M ∧
      ((L ∪ R)ᶜ ∩ (M ∪ N)ᶜ = forced 𝒜 (U 0) (V 0)) ∧
      ∃ T : Set X, IsClosed T ∧ T.Countable ∧ (L ∪ R)ᶜ ∪ (M ∪ N)ᶜ ⊆ T ∧
        ∀ x ∈ T, ∃ S ∈ 𝒜, x ∈ S ∧ S ⊆ T := by
  classical
  let J (n : ℕ) := forced 𝒜 (U n) (V n)
  let D := (P ∪ Q)ᶜ \ J 0
  have hd : D.Countable := hpq.small.mono sdiff_subset
  obtain ⟨k, hk, hfin⟩ := diagonal (J := J) hd hf disjoint_sdiff_left
  have step (d : D) : ∃ G H : Set X, Cut G H ∧ (G ∪ H)ᶜ ∈ 𝒜 ∧
      U (k d) ⊆ G ∧ V (k d) ⊆ H ∧ d.val ∈ G ∪ H := by
    have hn := hk d
    simp only [J, forced, mem_ofPred_eq] at hn
    push Not at hn
    exact hn
  choose G H hc hg hU hV hmem using step
  let := hd.to_subtype
  let T := (P ∪ Q)ᶜ ∪ ⋃ d, (G d ∪ H d)ᶜ
  have ht : T.Countable := hpq.small.union (countable_iUnion fun d ↦ (hc d).small)
  let L := P ∩ ⋂ d, G d
  let N := Q ∩ ⋂ d, H d
  let R := Q ∪ ⋃ d, H d
  let M := P ∪ ⋃ d, G d
  have hl : IsOpen L := open_inter hfin hu G (fun d ↦ (hc d).left) hU
  have hn : IsOpen N := open_inter hfin hv H (fun d ↦ (hc d).right) hV
  have hlr : (L ∪ R)ᶜ ⊆ T := by
    intro x hx
    by_contra he
    have hp : x ∈ P := (show x ∈ P ∪ Q from by_contra fun h ↦ he (.inl h)).resolve_right
      (fun h ↦ hx (.inr (.inl h)))
    refine hx (.inl ⟨hp, mem_iInter.mpr fun d ↦ ?_⟩)
    exact (show x ∈ G d ∪ H d from by_contra fun h ↦
      he (.inr (mem_iUnion.mpr ⟨d, h⟩))).resolve_right (fun h ↦ hx (.inr (.inr
        (mem_iUnion.mpr ⟨d, h⟩))))
  have hmn : (M ∪ N)ᶜ ⊆ T := by
    intro x hx
    by_contra he
    have hq : x ∈ Q := (show x ∈ P ∪ Q from by_contra fun h ↦ he (.inl h)).resolve_left
      (fun h ↦ hx (.inl (.inl h)))
    refine hx (.inr ⟨hq, mem_iInter.mpr fun d ↦ ?_⟩)
    exact (show x ∈ G d ∪ H d from by_contra fun h ↦
      he (.inr (mem_iUnion.mpr ⟨d, h⟩))).resolve_left (fun h ↦ hx (.inl (.inr
        (mem_iUnion.mpr ⟨d, h⟩))))
  have hup : U 0 ⊆ P := (subset_iUnion U 0).trans hu.exh.subset
  have hvq : V 0 ⊆ Q := (subset_iUnion V 0).trans hv.exh.subset
  refine ⟨L, R, M, N, ⟨hl, hpq.right.union (isOpen_iUnion fun d ↦ (hc d).right), ?_,
    ht.mono hlr⟩, ⟨hpq.left.union (isOpen_iUnion fun d ↦ (hc d).left), hn, ?_, ht.mono hmn⟩,
    subset_inter hup (subset_iInter fun d ↦ (hu.mono (Nat.zero_le _)).trans (hU d)),
    inter_subset_left, subset_union_left,
    subset_inter hvq (subset_iInter fun d ↦ (hv.mono (Nat.zero_le _)).trans (hV d)),
    inter_subset_left, subset_union_left, ?_, T, ?_, ht, union_subset hlr hmn, ?_⟩
  · apply disjoint_left.mpr
    rintro x ⟨hx, hgx⟩ (hq | h)
    · exact disjoint_left.mp hpq.disj hx hq
    obtain ⟨d, hd⟩ := mem_iUnion.mp h
    exact disjoint_left.mp (hc d).disj (mem_iInter.mp hgx d) hd
  · apply disjoint_left.mpr
    rintro x (hp | h) ⟨hq, hhx⟩
    · exact disjoint_left.mp hpq.disj hp hq
    obtain ⟨d, hd⟩ := mem_iUnion.mp h
    exact disjoint_left.mp (hc d).disj hd (mem_iInter.mp hhx d)
  · ext x
    constructor
    · rintro ⟨hlx, hnx⟩
      by_contra hx
      have hxd : x ∈ D := ⟨fun h ↦ h.elim (fun p ↦ hnx (.inl (.inl p)))
        (fun q ↦ hlx (.inr (.inl q))), hx⟩
      rcases hmem ⟨x, hxd⟩ with h | h
      · exact hnx (.inl (.inr (mem_iUnion.mpr ⟨_, h⟩)))
      · exact hlx (.inr (.inr (mem_iUnion.mpr ⟨_, h⟩)))
    · intro hx
      have h₀ := hx P Q hpq ha hup hvq
      have h₁ (d : D) := hx (G d) (H d) (hc d) (hg d)
        ((hu.mono (Nat.zero_le _)).trans (hU d)) ((hv.mono (Nat.zero_le _)).trans (hV d))
      have hG : x ∉ ⋃ d, G d := fun h ↦ by
        obtain ⟨d, hd⟩ := mem_iUnion.mp h
        exact h₁ d (.inl hd)
      have hH : x ∉ ⋃ d, H d := fun h ↦ by
        obtain ⟨d, hd⟩ := mem_iUnion.mp h
        exact h₁ d (.inr hd)
      exact ⟨fun h ↦ h.elim (fun p ↦ h₀ (.inl p.1))
        (fun r ↦ r.elim (fun q ↦ h₀ (.inr q)) hH),
        fun h ↦ h.elim (fun m ↦ m.elim (fun p ↦ h₀ (.inl p)) hG)
          (fun n ↦ h₀ (.inr n.1))⟩
  · rw [← isOpen_compl_iff]
    let W (n : ℕ) := U n ∪ V n
    have hw : Approx W (P ∪ Q) := ⟨fun n ↦ (hu.op n).union (hv.op n),
      fun _ _ h ↦ union_subset_union (hu.mono h) (hv.mono h), by
        simp only [W, iUnion_union_distrib, hu.exh, hv.exh]⟩
    have he : Tᶜ = (P ∪ Q) ∩ ⋂ d, (G d ∪ H d) := by
      unfold T
      rw [compl_union, compl_compl, compl_iUnion]
      simp only [compl_compl]
    rw [he]
    exact open_inter hfin hw _ (fun d ↦ (hc d).left.union (hc d).right)
      (fun d ↦ union_subset_union (hU d) (hV d))
  · rintro x (h | h)
    · exact ⟨_, ha, h, subset_union_left⟩
    obtain ⟨d, hd⟩ := mem_iUnion.mp h
    exact ⟨_, hg d, hd, fun y hy ↦ .inr (mem_iUnion.mpr ⟨d, hy⟩)⟩

end TopologyByExample.Conj5OrderedCuts
