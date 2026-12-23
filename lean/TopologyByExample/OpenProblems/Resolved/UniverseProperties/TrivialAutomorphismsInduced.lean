/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsTrace

/-!
# The relation computed from a name

Suppose that the values of a name at four linked generic sets are, modulo finite sets, the images
of these sets under an automorphism of `P(ℕ)/Fin`, up to finite changes of the generic sets. We
read off the name a relation between points `i` of `E` and numbers `j`: the condition `p` forces
that `j` is in the value if and only if `i` is in the generic set. The relation is given by an
explicit formula in the forcing relation of the name. The image of the first generic set is the
image under this relation, together with a set given by a formula of the same kind.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

variable {T : Set Cond} {E e : Set ℕ}

/-- Below `p` the name `Y` decides `j` in accordance with the value of the condition at `i`. -/
@[expose] def Follows (T : Set Cond) (Y : Name) (p : Cond) (i j : ℕ) : Prop :=
  ∀ q ∈ towerPoset T, Extends q p → i ∈ q.1 →
    (Y.yes q j → i ∈ q.2) ∧ (Y.no q j → i ∉ q.2)

/-- The numbers `j ≥ m` of `e` which follow the point `i` of `E` below `p`. -/
@[expose] def follow (T : Set Cond) (E e : Set ℕ) (Y : Name) (p : Cond) (m i : ℕ) : Set ℕ :=
  {j | i ∈ E ∧ i ∉ p.1 ∧ j ∈ e ∧ m ≤ j ∧ Follows T Y p i j}

/-- The numbers `j ≥ m` of `e` which follow no point below `p`. -/
@[expose] def idle (T : Set Cond) (E e : Set ℕ) (Y : Name) (p : Cond) (m : ℕ) : Set ℕ :=
  {j | j ∈ e ∧ m ≤ j ∧ ∀ i, j ∉ follow T E e Y p m i}

/-- The numbers `j ≥ m` of `e` which follow no point below `p` and are forced into the value by
some extension of `p`. -/
@[expose] def idleYes (T : Set Cond) (E e : Set ℕ) (Y : Name) (p : Cond) (m : ℕ) : Set ℕ :=
  {j | j ∈ idle T E e Y p m ∧ ∃ q ∈ towerPoset T, Extends q p ∧ Y.yes q j}

/-- A number follows the point `i` below `p` if and only if its membership in the value of the name
is the membership of `i`, for all finite changes of a generic set outside the domain of `p`. -/
theorem follows_iff {Y : Name} {X : Set ℕ} {p : Cond} {i j : ℕ} (hT : IsTower T)
    (hX : Codes X T) (hY : Y.Coherent (towerPoset T))
    (hd : ∀ X', (symmDiff X X').Finite → Y.Decided (towerPoset T) X') (hp : p ∈ towerPoset T)
    (hpX : Fits p X) :
    Follows T Y p i j ↔ ∀ X', IsChange p.1 X X' → (j ∈ Y.val (towerPoset T) X' ↔ i ∈ X') := by
  constructor
  · intro h X' hc
    obtain ⟨q, hq, hqX, hqj⟩ := hd X' hc.1 j
    have hX' := hX.congr hc.1
    have hpX' := fits_of_isChange hc Subset.rfl hpX
    have hr := hX'.res_mem (hT.isDom_union (hT.isDom_union (isDom_of_mem hp) (isDom_of_mem hq))
      (hT.isDom_of_finite (finite_singleton i)))
    have hi : i ∈ p.1 ∪ q.1 ∪ {i} := .inr rfl
    obtain ⟨h1, h2⟩ := h _ hr (extends_res hpX' (subset_union_left.trans subset_union_left)) hi
    have he := extends_res hqX
      ((subset_union_right (s := p.1)).trans (subset_union_left (t := {i})))
    rcases mem_val_iff hT hX' hY hr (fits_res _ _) (hqj.imp (hY.yes_mono _ hq _ hr he j)
      (hY.no_mono _ hq _ hr he j)) with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact iff_of_true h3 (h1 h4).1
    · exact iff_of_false h3 fun h5 ↦ h2 h4 ⟨h5, hi⟩
  · intro h q hq hqp hi
    obtain ⟨X', hc, hqX⟩ := hX.exists_change hq hpX hqp
    have h1 := (h X' hc).trans (hqX i hi)
    refine ⟨fun h2 ↦ h1.mp ⟨q, hq, hqX, h2⟩, fun h2 h3 ↦ ?_⟩
    rcases mem_val_iff hT (hX.congr hc.1) hY hq hqX (.inr h2) with h4 | h4
    exacts [hY.consistent _ hq j h4.2 h2, h4.1 (h1.mpr h3)]

/-- The value of a name at a generic set, computed from the relation. -/
theorem mem_val_iff_follow {Y : Name} {X : Set ℕ} {p : Cond} {m : ℕ} (hT : IsTower T)
    (hX : Codes X T) (hY : Y.Coherent (towerPoset T))
    (hd : ∀ X', (symmDiff X X').Finite → Y.Decided (towerPoset T) X') (hp : p ∈ towerPoset T)
    (hpX : Fits p X)
    (h : ∀ j ∈ e, m ≤ j →
      (∀ X', IsChange p.1 X X' → (j ∈ Y.val (towerPoset T) X' ↔ j ∈ Y.val (towerPoset T) X)) ∨
      ∃ i ∈ E, i ∉ p.1 ∧ ∀ X', IsChange p.1 X X' → (j ∈ Y.val (towerPoset T) X' ↔ i ∈ X')) :
    Pairwise (Function.onFun Disjoint (follow T E e Y p m)) ∧ ∀ j ∈ e, m ≤ j →
      (j ∈ Y.val (towerPoset T) X ↔
        j ∈ addMap (follow T E e Y p m) X ∪ idleYes T E e Y p m) := by
  have hiff {i j : ℕ} := follows_iff (i := i) (j := j) hT hX hY hd hp hpX
  have hu {i i' j : ℕ} (h1 : j ∈ follow T E e Y p m i) (h2 : j ∈ follow T E e Y p m i') :
      i = i' := by
    by_contra hne
    have hc : IsChange p.1 X (symmDiff X {i}) := by
      rw [IsChange, symmDiff_symmDiff_cancel_left]
      exact ⟨finite_singleton i, disjoint_singleton_left.mpr h1.2.1⟩
    have h3 := (hiff.mp h1.2.2.2.2 X (.refl _ _)).symm.trans (hiff.mp h2.2.2.2.2 X (.refl _ _))
    have h4 := (hiff.mp h1.2.2.2.2 _ hc).symm.trans (hiff.mp h2.2.2.2.2 _ hc)
    have hne' : ¬ i' = i := fun h ↦ hne h.symm
    simp only [mem_symmDiff, mem_singleton_iff, hne', not_true, and_false, true_and, false_or,
      not_false_eq_true, and_true, false_and, or_false] at h4
    exact iff_not_self (h3.trans h4.symm)
  refine ⟨fun i i' hne ↦ disjoint_left.mpr fun j h1 h2 ↦ hne (hu h1 h2), fun j hj hm ↦ ?_⟩
  by_cases hf : ∃ i, j ∈ follow T E e Y p m i
  · obtain ⟨i, hi⟩ := hf
    rw [hiff.mp hi.2.2.2.2 X (.refl _ _)]
    constructor
    · exact fun h ↦ .inl (mem_biUnion h hi)
    · rintro (h | h)
      · obtain ⟨i', h1, h2⟩ := mem_iUnion₂.mp h
        exact hu h2 hi ▸ h1
      · exact (h.1.2.2 i hi).elim
  · push Not at hf
    have hid : j ∈ idle T E e Y p m := ⟨hj, hm, hf⟩
    have hc := (h j hj hm).resolve_right fun ⟨i, h1, h2, h3⟩ ↦
      hf i ⟨h1, h2, hj, hm, hiff.mpr h3⟩
    constructor
    · rintro ⟨q, hq, hqX, h1⟩
      have hr := hX.res_mem (hT.isDom_union (isDom_of_mem hp) (isDom_of_mem hq))
      exact .inr ⟨hid, _, hr, extends_res hpX subset_union_left,
        hY.yes_mono _ hq _ hr (extends_res hqX subset_union_right) j h1⟩
    · rintro (h1 | ⟨-, q, hq, hqp, h1⟩)
      · obtain ⟨i, -, h2⟩ := mem_iUnion₂.mp h1
        exact (hf i h2).elim
      · obtain ⟨X', h2, h3⟩ := hX.exists_change hq hpX hqp
        exact (hc X' h2).mp ⟨q, hq, h3, h1⟩

/-! ### Automorphisms on a family of sets -/

/-- On the family `S` of sets, `Φ` is compatible with the Boolean operations modulo finite sets, and
the finite sets are those with finite image. -/
structure PartialAut (Φ : Set ℕ → Set ℕ) (S : Set (Set ℕ)) : Prop where
  /-- The family is closed under intersections. -/
  inter_mem : ∀ A ∈ S, ∀ B ∈ S, A ∩ B ∈ S
  /-- The family is closed under symmetric differences. -/
  symmDiff_mem : ∀ A ∈ S, ∀ B ∈ S, symmDiff A B ∈ S
  /-- Intersections are preserved. -/
  inter : ∀ A ∈ S, ∀ B ∈ S, Φ (A ∩ B) =* Φ A ∩ Φ B
  /-- Unions are preserved. -/
  union : ∀ A ∈ S, ∀ B ∈ S, Φ (A ∪ B) =* Φ A ∪ Φ B
  /-- Symmetric differences are preserved. -/
  symmDiff : ∀ A ∈ S, ∀ B ∈ S, Φ (symmDiff A B) =* symmDiff (Φ A) (Φ B)
  /-- The image of a set is finite if and only if the set is. -/
  finite : ∀ A ∈ S, (Φ A).Finite ↔ A.Finite

/-- Four linked sets which are generic for the poset of linked sets over the family `𝓠` of dense
sets, and all of whose finite changes decide the name `Y`. -/
structure GenericTuple (T : Set Cond) (E : Set ℕ) (𝓠 : Set (Set (Fin 4 → Cond))) (Y : Name)
    (X : Fin 4 → Set ℕ) : Prop where
  /-- The sets are linked on `E`. -/
  linked : Linked E X
  /-- The sets code the tower. -/
  codes : ∀ k, Codes (X k) T
  /-- The finite changes decide the name. -/
  decided : ∀ k X', (symmDiff (X k) X').Finite → Y.Decided (towerPoset T) X'
  /-- The sets meet the dense sets of the family. -/
  meets : ∀ D ∈ 𝓠, D ⊆ linkedPoset T E →
    (∀ Q ∈ linkedPoset T E, ∃ Q' ∈ D, ∀ k, Extends (Q' k) (Q k)) → ∃ Q ∈ D, ∀ k, Fits (Q k) (X k)

/-- **The image of a generic set.** If the image under `Φ` of each of four linked generic sets, cut
down to `E`, is the value of the name at some finite change of the set, then the image of the first
one is computed by the relation read off from the name. -/
theorem GenericTuple.exists_image {𝓠 : Set (Set (Fin 4 → Cond))} {Y : Name} {X : Fin 4 → Set ℕ}
    {Φ : Set ℕ → Set ℕ} {S : Set (Set ℕ)} (h : GenericTuple T E 𝓠 Y X) (hT : IsTower T)
    (hY : Y.Coherent (towerPoset T)) (hΦ : PartialAut Φ S) (hE : E ∈ S) (hXS : ∀ k, X k ∈ S)
    (h𝓠 : ∀ ρ : Fin 4 → Set ℕ, (∀ k, (ρ k).Finite) → ∀ m,
      settle T E (Φ E) (fun k ↦ Y.shift (ρ k)) m ∈ 𝓠)
    (hv : ∀ k, ∃ ρ : Set ℕ, ρ.Finite ∧
      Φ (X k ∩ E) =* Y.val (towerPoset T) (symmDiff (X k) ρ) ∩ Φ E) :
    ∃ ρ : Set ℕ, ρ.Finite ∧ ∃ p ∈ towerPoset T, ∃ m,
      Pairwise (Function.onFun Disjoint (follow T E (Φ E) (Y.shift ρ) p m)) ∧
      Φ (X 0 ∩ E) =* addMap (follow T E (Φ E) (Y.shift ρ) p m) (X 0) ∪
        idleYes T E (Φ E) (Y.shift ρ) p m := by
  choose ρ hρ hv using hv
  let Y' (k : Fin 4) := Y.shift (ρ k)
  have hd : Deciding T Y' X := ⟨h.codes, fun k ↦ hY.shift (hρ k), fun k X' hX' ↦
    Name.Decided.shift (hρ k) (h.decided k _ (by
      have := AlmostEq.trans (Y := X') hX' (Z := symmDiff X' (ρ k)) (by
        rw [AlmostEq, symmDiff_symmDiff_cancel_left]; exact hρ k)
      exact this))⟩
  have hv' (k : Fin 4) : Φ (X k ∩ E) =* (Y' k).val (towerPoset T) (X k) ∩ Φ E := by
    rw [Name.val_shift (hρ k)]
    exact hv k
  have hi (k : Fin 4) := hΦ.inter_mem _ (hXS k) _ hE
  have h2 := hΦ.inter _ (hi 0) _ (hi 1)
  have h3 := hΦ.union _ (hi 0) _ (hi 1)
  rw [← inter_inter_distrib_right, ← h.linked.1] at h2
  rw [← union_inter_distrib_right, ← h.linked.2] at h3
  obtain ⟨m, hm⟩ := eventually_atTop.mp ((almostEq_iff_eventually.mp h2).and
    ((almostEq_iff_eventually.mp h3).and ((almostEq_iff_eventually.mp (hv' 0)).and
      ((almostEq_iff_eventually.mp (hv' 1)).and ((almostEq_iff_eventually.mp (hv' 2)).and
        (almostEq_iff_eventually.mp (hv' 3)))))))
  obtain ⟨Q, ⟨hQ, hs⟩, hf⟩ := h.meets _ (h𝓠 ρ hρ m) (fun Q hQ ↦ hQ.1)
    fun Q hQ ↦ exists_mem_settle _ _ _ hQ
  have hr : Respects T E (Φ E) Y' m Q := by
    refine hs.resolve_left fun ⟨j, hj, hmj, hvi⟩ ↦ ?_
    have hy (k : Fin 4) (hk : (Y' k).yes (Q k) j) : j ∈ (Y' k).val (towerPoset T) (X k) :=
      ⟨_, hQ.1 k, hf k, hk⟩
    have hn (k : Fin 4) (hk : (Y' k).no (Q k) j) : j ∉ (Y' k).val (towerPoset T) (X k) :=
      ((mem_val_iff hT (h.codes k) (hd.coherent k) (hQ.1 k) (hf k) (.inr hk)).resolve_left
        fun h ↦ (hd.coherent k).consistent _ (hQ.1 k) j h.2 hk).1
    obtain ⟨k2, k3, l0, l1, l2, l3⟩ := hm j hmj
    simp only [mem_inter_iff, mem_union, hj, and_true] at k2 k3 l0 l1 l2 l3
    rw [l0, l1, l2] at k2
    rw [l0, l1, l3] at k3
    rcases hvi with ⟨h4, h5, h6⟩ | ⟨h4, h5⟩ | ⟨h4, h5⟩ | ⟨h4, h5, h6⟩ | ⟨h4, h5⟩ | ⟨h4, h5⟩
    · exact hn 2 h6 (k2.mpr ⟨hy 0 h4, hy 1 h5⟩)
    · exact hn 0 h4 (k2.mp (hy 2 h5)).1
    · exact hn 1 h4 (k2.mp (hy 2 h5)).2
    · exact (k3.mp (hy 3 h6)).elim (hn 0 h4) (hn 1 h5)
    · exact hn 3 h5 (k3.mpr (.inl (hy 0 h4)))
    · exact hn 3 h5 (k3.mpr (.inr (hy 1 h4)))
  obtain ⟨p, hp, hpX, ht⟩ := exists_trace hr hT hd hQ h.linked hf
  obtain ⟨h4, h5⟩ := mem_val_iff_follow hT (h.codes 0) (hd.coherent 0) (hd.decided 0) hp hpX ht
  refine ⟨ρ 0, hρ 0, p, hp, m, h4, almostEq_iff_eventually.mpr ?_⟩
  filter_upwards [eventually_ge_atTop m, almostEq_iff_eventually.mp (hv' 0)] with j h6 h7
  rw [h7]
  constructor
  · exact fun h ↦ (h5 j h.2 h6).mp h.1
  · intro h
    have hj : j ∈ Φ E := by
      rcases h with h | h
      · obtain ⟨i, -, h⟩ := mem_iUnion₂.mp h
        exact h.2.2.1
      · exact h.1.1
    exact ⟨(h5 j hj h6).mpr h, hj⟩

end TopologyByExample.TrivialAutomorphisms
