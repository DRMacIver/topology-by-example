/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveStage
public import Mathlib.Data.Set.Card
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-!
# Clopen sets separate a point of some thread from its other points

Each clopen subset of the inverse limit of the atoms which separates two disjoint large sets of
labels contains the first point of some thread and none of its other points, or the other way
round. Otherwise a majority argument gives a value for each atom, and the values of the labels
below the atom of the first stage lead to a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Curve

/-- If no tuple `(i, j₁, …, j_r)` separates its first element from the others, then nearly all
elements have the same value. -/
theorem majority {ι P : Type} [Finite ι] [Finite P] (ψ : Sym2 P → Prop)
    (h : ∀ f : Option ι ↪ P, ∃ c, ψ s(f none, f none) ↔ ψ s(f none, f (some c)))
    (h1 : 2 * Nat.card ι ≤ {i | ψ s(i, i)}.ncard) (h0 : 2 * Nat.card ι ≤ {i | ¬ψ s(i, i)}.ncard) :
    IsEmpty P := by
  classical
  by_contra hP
  rw [not_isEmpty_iff] at hP
  have := Fintype.ofFinite P
  have := Fintype.ofFinite ι
  set r := Nat.card ι with hr
  let B (i : P) : Finset P := {j | ¬(ψ s(i, i) ↔ ψ s(i, j))}
  have hB (i) : (B i).card < r := by
    by_contra! hc
    obtain ⟨f⟩ : Nonempty (ι ↪ B i) := Function.Embedding.nonempty_of_card_le (by
      rw [Fintype.card_coe, ← Nat.card_eq_fintype_card]
      exact hc)
    have hf (c) : ¬(ψ s(i, i) ↔ ψ s(i, (f c).val)) := (Finset.mem_filter.1 (f c).property).2
    let g : Option ι ↪ P := ⟨fun j ↦ j.elim i fun c ↦ (f c).val, by
      rintro (_ | c) (_ | c') hcc
      · rfl
      · refine (hf c' ?_).elim
        rw [← show i = (f c').val from hcc]
      · refine (hf c ?_).elim
        rw [show (f c).val = i from hcc]
      · exact congrArg some (f.injective (Subtype.ext hcc))⟩
    obtain ⟨c, hc⟩ := h g
    exact hf c hc
  let P1 : Finset P := {i | ψ s(i, i)}
  let P0 : Finset P := {i | ¬ψ s(i, i)}
  have e1 : {i | ψ s(i, i)}.ncard = P1.card := by
    rw [← ncard_coe_finset]
    congr 1
    ext i
    simp [P1]
  have e0 : {i | ¬ψ s(i, i)}.ncard = P0.card := by
    rw [← ncard_coe_finset]
    congr 1
    ext i
    simp [P0]
  rw [e1] at h1
  rw [e0] at h0
  have h2 : (P1 ×ˢ P0).card ≤ P1.card * (r - 1) + P0.card * (r - 1) := by
    have h3 : P1 ×ˢ P0 ⊆ (P1.sigma B).image (fun p ↦ (p.1, p.2)) ∪
        (P0.sigma B).image (fun p ↦ (p.2, p.1)) := by
      rintro ⟨i, j⟩ hij
      obtain ⟨hi, hj⟩ := Finset.mem_product.1 hij
      have hi' : ψ s(i, i) := (Finset.mem_filter.1 hi).2
      have hj' : ¬ψ s(j, j) := (Finset.mem_filter.1 hj).2
      rw [Finset.mem_union, Finset.mem_image, Finset.mem_image]
      by_cases hs : ψ s(i, j)
      · refine .inr ⟨⟨j, i⟩, Finset.mem_sigma.2 ⟨hj, ?_⟩, rfl⟩
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h ↦ hj' (h.2 ?_)⟩
        rwa [Sym2.eq_swap]
      · refine .inl ⟨⟨i, j⟩, Finset.mem_sigma.2 ⟨hi, ?_⟩, rfl⟩
        exact Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h ↦ hs (h.1 hi')⟩
    have h4 (Q : Finset P) : (Q.sigma B).card ≤ Q.card * (r - 1) := by
      rw [Finset.card_sigma]
      refine (Finset.sum_le_card_nsmul _ _ (r - 1) fun i _ ↦ ?_).trans_eq (smul_eq_mul _ _)
      exact Nat.le_sub_one_of_lt (hB i)
    exact (Finset.card_le_card h3).trans ((Finset.card_union_le _ _).trans
      (add_le_add (Finset.card_image_le.trans (h4 _)) (Finset.card_image_le.trans (h4 _))))
  rw [Finset.card_product] at h2
  have hr0 : 0 < r := (Nat.zero_le _).trans_lt (hB hP.some)
  obtain ⟨s, hs⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
  rw [hs] at h1 h0 h2
  rw [Nat.add_sub_cancel] at h2
  nlinarith

variable {ι : Type} {M q : ℕ}

/-- A clopen set depends only on finitely many coordinates. -/
theorem exists_factor [Finite ι] {W : Set (Lim ι M q)} (hW : IsClopen W) :
    ∃ n, ∀ x y, atom x n = atom y n → x ∈ W → y ∈ W := by
  by_contra! hc
  let T (n : ℕ) : Set (Lim ι M q × Lim ι M q) :=
    (⋂ i < n, {p | p.1 i = p.2 i}) ∩ {p | p.1 ∈ W ∧ p.2 ∉ W}
  have hT (n) : IsClosed (T n) := by
    refine (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ ?_).inter
      ((hW.1.preimage continuous_fst).inter (hW.compl.1.preimage continuous_snd))
    exact isClosed_eq (by fun_prop) (by fun_prop)
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun n p hp ↦ ⟨mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hp.1 i (hi.trans n.lt_succ_self), hp.2⟩)
    (fun n ↦ by
      obtain ⟨x, y, h, hx, hy⟩ := hc n
      exact ⟨(x, y), mem_iInter₂.2 (atom_eq_iff.1 h), hx, hy⟩) (hT 0).isCompact hT
  rw [mem_iInter] at hp
  have h1 : p.1 = p.2 := funext fun i ↦ mem_iInter₂.1 (hp (i + 1)).1 i i.lt_succ_self
  exact (hp 0).2.2 (h1 ▸ (hp 0).2.1)

/-- The atoms below a given atom. -/
def child {n : ℕ} (β : At ι M q n) (c : Cell ι M q n) : At ι M q (n + 1) := (β, c)

/-- The values of a function on the atoms of a window separate the first atom from the others. -/
def Bad {n : ℕ} (φ : At ι M q n → Prop) (e : Wd ι M q n) : Prop :=
  ∀ c, ¬(φ (tup e none) ↔ φ (tup e (some c)))

/-- Values on the atoms of a stage without bad windows, compatible with a given set. -/
def Good (W : Set (Lim ι M q)) (n : ℕ) (φ : At ι M q n → Prop) : Prop :=
  (∀ e, ¬Bad φ e) ∧ (∀ a, (∀ z, atom z n = a → z ∈ W) → φ a) ∧
    ∀ a, (∀ z, atom z n = a → z ∉ W) → ¬φ a

variable [Finite ι]

theorem Good.not_both {W : Set (Lim ι M q)} {n : ℕ} {φ : At ι M q (n + 1) → Prop}
    (h : Good W (n + 1) φ) (hq : 0 < q) (β : At ι M q n)
    (h1 : 2 * Nat.card ι ≤ {i | φ (child β (diag i))}.ncard) :
    {i | ¬φ (child β (diag i))}.ncard < 2 * Nat.card ι := by
  by_contra! h0
  refine (majority (ι := ι) (fun c ↦ φ (child β c)) (fun f ↦ ?_) h1 h0).false (.inr ⟨0, hq⟩)
  by_contra! hc
  exact h.1 (fresh (β, f)) fun c ↦ by
    have := hc c
    intro h
    rcases this with h1 | h1
    · exact h1.2 (h.1 h1.1)
    · exact h1.1 (h.2 h1.2)

theorem Good.exists_pred [Nonempty ι] {W : Set (Lim ι M q)} {n : ℕ}
    {φ : At ι M q (n + 1) → Prop} (h : Good W (n + 1) φ) (hq : 2 * Nat.card ι ≤ q)
    (hM : 2 * Nat.card ι * (Nat.card ι + 1) ≤ M) : ∃ φ', Good W n φ' := by
  classical
  have hr : 0 < Nat.card ι := Nat.card_pos
  refine ⟨fun β ↦ 2 * Nat.card ι ≤ {i | φ (child β (diag i))}.ncard, fun e he ↦ ?_, fun β hβ ↦ ?_,
    fun β hβ h1 ↦ ?_⟩
  · let D (j : Option ι) : Finset (Fin M) := {m | ¬(φ (tup (copy e m) j) ↔
      2 * Nat.card ι ≤ {i | φ (child (tup e j) (diag i))}.ncard)}
    have hinj : Function.Injective fun m : Fin M ↦ (.inl (e, m) : Lb ι M q n) :=
      fun m m' h ↦ (Prod.ext_iff.1 (Sum.inl_injective h)).2
    have hD (j) : (D j).card < 2 * Nat.card ι := by
      by_cases hj : 2 * Nat.card ι ≤ {i | φ (child (tup e j) (diag i))}.ncard
      · refine lt_of_le_of_lt ?_ (h.not_both (by omega) _ hj)
        rw [← Finset.card_image_of_injective _ hinj, ← ncard_coe_finset]
        refine ncard_le_ncard ?_ (toFinite _)
        intro i hi
        obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hi
        have h2 := (Finset.mem_filter.1 hm).2
        exact fun h3 ↦ h2 ⟨fun _ ↦ hj, fun _ ↦ h3⟩
      · refine lt_of_le_of_lt ?_ (not_le.1 hj)
        rw [← Finset.card_image_of_injective _ hinj, ← ncard_coe_finset]
        refine ncard_le_ncard ?_ (toFinite _)
        intro i hi
        obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hi
        have h2 := (Finset.mem_filter.1 hm).2
        exact not_not.1 fun h3 ↦ h2 ⟨fun h4 ↦ (h3 h4).elim, fun h4 ↦ (hj h4).elim⟩
    have := Fintype.ofFinite ι
    obtain ⟨m, hm⟩ : ∃ m, m ∉ Finset.univ.biUnion D := by
      by_contra! hc
      have h1 : (Finset.univ.biUnion D).card < M := by
        refine (Finset.card_biUnion_le).trans_lt (lt_of_lt_of_le
          (Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun j _ ↦ hD j) ?_)
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_option, ← Nat.card_eq_fintype_card,
          smul_eq_mul, mul_comm]
        exact hM
      rw [Finset.eq_univ_of_forall hc, Finset.card_univ, Fintype.card_fin] at h1
      exact lt_irrefl _ h1
    have hm' (j) : φ (tup (copy e m) j) ↔
        2 * Nat.card ι ≤ {i | φ (child (tup e j) (diag i))}.ncard := by
      by_contra hj
      exact hm (Finset.mem_biUnion.2 ⟨j, Finset.mem_univ _, Finset.mem_filter.2
        ⟨Finset.mem_univ _, hj⟩⟩)
    refine h.1 (copy e m) fun c hc ↦ he c ?_
    rwa [hm', hm'] at hc
  · have h1 : {i : Lb ι M q n | φ (child β (diag i))} = univ := eq_univ_of_forall fun i ↦
      h.2.1 _ fun z hz ↦ hβ z (Prod.ext_iff.1 hz).1
    change _ ≤ ncard _
    rw [h1, ncard_univ, Nat.card_sum, Nat.card_fin]
    omega
  · have h2 : {i : Lb ι M q n | φ (child β (diag i))} = ∅ := eq_empty_of_forall_notMem fun i ↦
      h.2.2 _ fun z hz ↦ hβ z (Prod.ext_iff.1 hz).1
    change _ ≤ ncard _ at h1
    rw [h2, ncard_empty] at h1
    omega

/-- The points whose first coordinate is a label with number in a given set. -/
def lab (s : Set (Fin q)) : Set (Lim ι M q) := {z | ∃ i ∈ s, z 0 = diag (.inr i)}

omit [Finite ι] in
theorem mem_lab {s : Set (Fin q)} {z : Lim ι M q} : z ∈ lab s ↔ ∃ i ∈ s, z 0 = diag (.inr i) :=
  Iff.rfl

omit [Finite ι] in
theorem isClosed_lab (s : Set (Fin q)) : IsClosed (lab (ι := ι) (M := M) s) :=
  (isClosed_discrete {c : Cell ι M q 0 | ∃ i ∈ s, c = diag (.inr i)}).preimage (continuous_apply 0)

/-- The forcing lemma. -/
theorem exists_bad_thread [Nonempty ι] (hM : 2 * Nat.card ι * (Nat.card ι + 1) ≤ M)
    {s s' : Set (Fin q)} (hs : 2 * Nat.card ι ≤ s.ncard) (hs' : 2 * Nat.card ι ≤ s'.ncard)
    {W : Set (Lim ι M q)} (hW : IsClopen W) (h1 : lab s ⊆ W) (h2 : Disjoint W (lab s')) :
    ∃ g, ∃ z ∈ Pt g none, ∀ c, ∀ y, Rel g none (some c) z y → ¬(z ∈ W ↔ y ∈ W) := by
  classical
  have hr : 0 < Nat.card ι := Nat.card_pos
  have hq : 2 * Nat.card ι ≤ q := hs.trans ((ncard_le_card s).trans_eq (Nat.card_fin q))
  by_contra! hc
  obtain ⟨n, hn⟩ := exists_factor hW
  have h0 : Good W n (fun a ↦ ∃ z ∈ W, atom z n = a) := by
    refine ⟨fun e he ↦ ?_, fun a ha ↦ ?_, ?_⟩
    · obtain ⟨z, hz, hze⟩ := exists_thread (lt_of_lt_of_le (by positivity) hM) (by omega) e
      obtain ⟨c, y, hy, hcy⟩ := hc _ z hz
      refine he c ?_
      obtain ⟨e', h3, h4, h5⟩ := hy n (org_lt e)
      obtain ⟨rfl, -⟩ := wd_unique h3 h4 hze
      have h6 {x : Lim ι M q} : (∃ z ∈ W, atom z n = atom x n) ↔ x ∈ W :=
        ⟨fun ⟨z, hz, h⟩ ↦ hn _ _ h hz, fun hx ↦ ⟨x, hx, rfl⟩⟩
      rw [← h4, ← h5]
      exact (h6.trans hcy).trans h6.symm
    · obtain ⟨z, hz, -⟩ := surjective_atom (fun _ ↦ diag (.inr ⟨0, by omega⟩)) n a
      exact ⟨z, ha z hz, hz⟩
    · rintro a ha ⟨z, hz, h⟩
      exact ha z h hz
  have key : ∀ m, (∃ φ, Good W (m + 1) φ) → ∃ φ, Good W 1 φ := by
    intro m
    induction m with
    | zero => exact id
    | succ m ih => exact fun ⟨φ, h⟩ ↦ ih (h.exists_pred hq hM)
  obtain ⟨φ, hφ⟩ : ∃ φ, Good W 1 φ := by
    cases n with
    | zero =>
      have hz (i : Fin q) : ∃ z : Lim ι M q, z 0 = diag (.inr i) :=
        ⟨fun _ ↦ diag (.inr i), rfl⟩
      obtain ⟨i, hi⟩ : s.Nonempty := nonempty_of_ncard_ne_zero (by omega)
      obtain ⟨i', hi'⟩ : s'.Nonempty := nonempty_of_ncard_ne_zero (by omega)
      obtain ⟨z, hz1⟩ := hz i
      obtain ⟨z', hz2⟩ := hz i'
      exact (h2.le_bot ⟨hn z z' rfl (h1 ⟨i, hi, hz1⟩), i', hi', hz2⟩).elim
    | succ n => exact key n ⟨_, h0⟩
  have hinr : Function.Injective fun i : Fin q ↦ (.inr i : Lb ι M q 0) := Sum.inr_injective
  refine (hφ.not_both (by omega) () (hs.trans ?_)).not_ge (hs'.trans ?_)
  · rw [← ncard_image_of_injective _ hinr]
    refine ncard_le_ncard ?_ (toFinite _)
    rintro _ ⟨i, hi, rfl⟩
    exact hφ.2.1 _ fun z hz ↦ h1 ⟨i, hi, (Prod.ext_iff.1 hz).2⟩
  · rw [← ncard_image_of_injective _ hinr]
    refine ncard_le_ncard ?_ (toFinite _)
    rintro _ ⟨i, hi, rfl⟩
    exact hφ.2.2 _ fun z hz hzW ↦ h2.le_bot ⟨hzW, i, hi, (Prod.ext_iff.1 hz).2⟩

end TopologyByExample.OpenProblems.Resolved.Curve
