/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsKilling

/-!
# Killing with one generic quadruple

We derive the hypotheses of the killing step from the existence of one quadruple of linked sets
which meets the dense sets of the ground model. Each of the four sets is generic for the poset of
the tower, since a condition for one of them extends to a quadruple (`exists_linked_extension`).
If `Δ ⊆ E` is in the ground model, then the symmetric difference of the first set and `Δ` is again
the first of four linked generic sets, since the change by `Δ` is an automorphism of the poset of
linked sets (`shiftQuad`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

variable {T : Set Cond} {E Δ : Set ℕ}

/-- The condition `p` with its values changed on the set `ρ`. -/
@[expose] def flip (p : Cond) (ρ : Set ℕ) : Cond := (p.1, symmDiff p.2 (ρ ∩ p.1))

private theorem flip_flip (p : Cond) (ρ : Set ℕ) : flip (flip p ρ) ρ = p := by
  simp only [flip, symmDiff_symmDiff_cancel_right]

private theorem flip_mem {p : Cond} (hp : p ∈ towerPoset T) {ρ : Set ℕ}
    (hρ : (ρ ∩ p.1).Finite) : flip p ρ ∈ towerPoset T := by
  have h := symmDiff_mem_towerPoset hp hρ
  rwa [inter_assoc, inter_self] at h

private theorem mem_flip {p : Cond} {ρ : Set ℕ} {n : ℕ} (hn : n ∈ p.1) :
    n ∈ (flip p ρ).2 ↔ ¬ (n ∈ p.2 ↔ n ∈ ρ) := by
  simp only [flip, mem_symmDiff, mem_inter_iff, hn, and_true]
  tauto

private theorem mem_symmDiff_iff {A B : Set ℕ} {n : ℕ} :
    n ∈ symmDiff A B ↔ ¬ (n ∈ A ↔ n ∈ B) := by
  rw [mem_symmDiff]
  tauto

private theorem fits_flip {p : Cond} {X ρ σ : Set ℕ} (h : Fits p X)
    (hρ : ∀ n ∈ p.1, n ∈ ρ ↔ n ∈ σ) : Fits (flip p ρ) (symmDiff X σ) := fun n hn ↦ by
  have hn' : n ∈ p.1 := hn
  rw [mem_flip hn', mem_symmDiff_iff, h n hn', hρ n hn']

private theorem extends_flip {p q : Cond} {ρ σ : Set ℕ} (h : Extends q p)
    (hρ : ∀ n ∈ p.1, n ∈ ρ ↔ n ∈ σ) : Extends (flip q σ) (flip p ρ) :=
  ⟨h.1, fun n hn ↦ by
    have hn' : n ∈ p.1 := hn
    rw [mem_flip hn', mem_flip (h.1 hn'), h.2 n hn', hρ n hn']⟩

/-! ### Extension of one coordinate -/

/-- An extension of one member of a quadruple of linked conditions can be completed to an extension
of the quadruple. -/
theorem exists_linked_extension (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {Q : Fin 4 → Cond}
    (hQ : Q ∈ linkedPoset T E) (k : Fin 4) {q : Cond} (hq : q ∈ towerPoset T)
    (hqk : Extends q (Q k)) :
    ∃ Q' ∈ linkedPoset T E, (∀ l, Extends (Q' l) (Q l)) ∧ Q' k = q := by
  classical
  obtain ⟨hQT, hQE, W, hW, hWQ⟩ := hQ
  let F := (q.1 ∩ E) \ (Q k).1
  have hF : F.Finite := (finite_dom_inter hE hq).subset sdiff_subset
  have hQE' (l : Fin 4) : (Q l).1 ∩ E = (Q k).1 ∩ E := (hQE l).trans (hQE k).symm
  have hd (l : Fin 4) : Disjoint F (Q l).1 := disjoint_left.mpr fun n hn hn' ↦
    hn.2 ((Set.ext_iff.mp (hQE' l) n).mp ⟨hn', hn.1.2⟩).1
  let Q' (l : Fin 4) : Cond := if l = k then q else ((Q l).1 ∪ F, (Q l).2 ∪ q.2 ∩ F)
  have hk : Q' k = q := ite_eq_left rfl
  have hl {l : Fin 4} (h : l ≠ k) : Q' l = ((Q l).1 ∪ F, (Q l).2 ∪ q.2 ∩ F) := ite_eq_right h
  have hT (l : Fin 4) : Q' l ∈ towerPoset T ∧ Extends (Q' l) (Q l) := by
    by_cases h : l = k
    · subst h
      exact hk.symm ▸ ⟨hq, hqk⟩
    · rw [hl h]
      exact extend_mem (hQT l) hF (hd l) q.2
  have hdom (l : Fin 4) : (Q' l).1 ∩ E = (Q k).1 ∩ E ∪ F := by
    by_cases h : l = k
    · subst h
      rw [hk]
      ext n
      have := @hqk.1 n
      simp only [F, mem_inter_iff, mem_union, Set.mem_sdiff]
      tauto
    · rw [hl h, union_inter_distrib_right, hQE' l]
      congr 1
      exact inter_eq_left.mpr fun n hn ↦ hn.1.2
  let Z (l : Fin 4) : Set ℕ := {n | if n ∈ F then n ∈ q.2 else
    if l = k ∧ n ∈ q.1 then n ∈ q.2 else n ∈ W l}
  have hZW {l : Fin 4} {n : ℕ} (hn : n ∈ E) (hnF : n ∉ F) : n ∈ Z l ↔ n ∈ W l := by
    simp only [Z, mem_ofPred_eq, hnF, ite_false]
    split_ifs with h
    · obtain ⟨rfl, h⟩ := h
      have h' : n ∈ (Q l).1 := by_contra fun h' ↦ hnF ⟨⟨h, hn⟩, h'⟩
      exact (hqk.2 n h').trans (hWQ l n h').symm
    · rfl
  have hZF {l : Fin 4} {n : ℕ} (hnF : n ∈ F) : n ∈ Z l ↔ n ∈ q.2 := by
    simp only [Z, mem_ofPred_eq, hnF, ite_true]
  refine ⟨Q', ⟨fun l ↦ (hT l).1, fun l ↦ (hdom l).trans (hdom 0).symm, Z, ⟨?_, ?_⟩, fun l ↦ ?_⟩,
    fun l ↦ (hT l).2, hk⟩
  · ext n
    by_cases hn : n ∈ E
    · by_cases hnF : n ∈ F
      · simp only [mem_inter_iff, hZF hnF, and_self]
      · have := Set.ext_iff.mp hW.1 n
        simpa only [mem_inter_iff, hZW hn hnF] using this
    · simp only [mem_inter_iff, hn, and_false]
  · ext n
    by_cases hn : n ∈ E
    · by_cases hnF : n ∈ F
      · simp only [mem_inter_iff, mem_union, hZF hnF, or_self]
      · have := Set.ext_iff.mp hW.2 n
        simpa only [mem_inter_iff, mem_union, hZW hn hnF] using this
    · simp only [mem_inter_iff, hn, and_false]
  · intro n hn
    by_cases h : l = k
    · subst h
      rw [hk] at hn ⊢
      simp only [Z, mem_ofPred_eq, hn, and_true, ite_true, ite_self]
    · rw [hl h] at hn ⊢
      by_cases hnF : n ∈ F
      · have h1 : n ∉ (Q l).2 := fun h' ↦ disjoint_left.mp (hd l) hnF ((hQT l).1 h')
        rw [hZF hnF]
        simp only [mem_union, h1, mem_inter_iff, hnF, and_true, false_or]
      · have h1 := hWQ l n (hn.resolve_right hnF)
        simp only [Z, mem_ofPred_eq, hnF, h, false_and, ite_false, h1, mem_union, mem_inter_iff,
          and_false, or_false]

/-! ### The change by a set of the ground model -/

/-- The automorphism of the poset of linked sets which changes the first set by `Δ`, keeps the
second one, and adjusts the intersection and the union. -/
@[expose] def shiftQuad (Δ : Set ℕ) (Q : Fin 4 → Cond) : Fin 4 → Cond :=
  ![flip (Q 0) Δ, Q 1, flip (Q 2) (Δ ∩ (Q 1).2), flip (Q 3) (Δ \ (Q 1).2)]

/-- The corresponding change of four linked sets. -/
@[expose] def shiftSets (Δ : Set ℕ) (Z : Fin 4 → Set ℕ) : Fin 4 → Set ℕ :=
  ![symmDiff (Z 0) Δ, Z 1, symmDiff (Z 2) (Δ ∩ Z 1), symmDiff (Z 3) (Δ \ Z 1)]

theorem Linked.shiftSets {Z : Fin 4 → Set ℕ} (h : Linked E Z) :
    Linked E (shiftSets Δ Z) := by
  constructor
  · change symmDiff (Z 2) (Δ ∩ Z 1) ∩ E = symmDiff (Z 0) Δ ∩ Z 1 ∩ E
    ext n
    have := Set.ext_iff.mp h.1 n
    simp only [mem_inter_iff, mem_symmDiff] at this ⊢
    by_cases n ∈ E <;> by_cases n ∈ Z 1 <;> by_cases n ∈ Δ <;> simp_all
  · change symmDiff (Z 3) (Δ \ Z 1) ∩ E = (symmDiff (Z 0) Δ ∪ Z 1) ∩ E
    ext n
    have := Set.ext_iff.mp h.2 n
    simp only [mem_inter_iff, mem_union, Set.mem_sdiff, mem_symmDiff] at this ⊢
    by_cases n ∈ E <;> by_cases n ∈ Z 1 <;> by_cases n ∈ Δ <;> simp_all

section Shift

variable (hΔ : Δ ⊆ E) {Q : Fin 4 → Cond}

include hΔ

private theorem fits_second {X : Set ℕ} (hQ : Q ∈ linkedPoset T E) (h : Fits (Q 1) X) (k : Fin 4)
    {n : ℕ} (hn : n ∈ (Q k).1) (hnΔ : n ∈ Δ) : n ∈ (Q 1).2 ↔ n ∈ X :=
  (h n ((Set.ext_iff.mp ((hQ.2.1 k).trans (hQ.2.1 1).symm) n).mp ⟨hn, hΔ hnΔ⟩).1).symm

theorem fits_shiftQuad {Z : Fin 4 → Set ℕ} (hQ : Q ∈ linkedPoset T E)
    (h : ∀ k, Fits (Q k) (Z k)) (k : Fin 4) :
    Fits (shiftQuad Δ Q k) (shiftSets Δ Z k) := by
  have h1 {k : Fin 4} {n : ℕ} := fits_second hΔ hQ (h 1) k (n := n)
  fin_cases k
  · exact fits_flip (h 0) fun _ _ ↦ Iff.rfl
  · exact h 1
  · exact fits_flip (h 2) fun n hn ↦ and_congr_right fun hnΔ ↦ h1 hn hnΔ
  · exact fits_flip (h 3) fun n hn ↦ and_congr_right fun hnΔ ↦ not_congr (h1 hn hnΔ)

theorem shiftQuad_mem (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) (hQ : Q ∈ linkedPoset T E) :
    shiftQuad Δ Q ∈ linkedPoset T E := by
  have hf (k : Fin 4) {ρ : Set ℕ} (hρ : ρ ⊆ Δ) : (ρ ∩ (Q k).1).Finite :=
    (finite_dom_inter hE (hQ.1 k)).subset fun n hn ↦ ⟨hn.2, hΔ (hρ hn.1)⟩
  refine ⟨fun k ↦ ?_, fun k ↦ ?_, ?_⟩
  · fin_cases k
    exacts [flip_mem (hQ.1 0) (hf 0 Subset.rfl), hQ.1 1, flip_mem (hQ.1 2) (hf 2 inter_subset_left),
      flip_mem (hQ.1 3) (hf 3 sdiff_subset)]
  · have h : (shiftQuad Δ Q k).1 = (Q k).1 := by
      fin_cases k <;> rfl
    rw [h]
    exact hQ.2.1 k
  · obtain ⟨-, -, W, hW, hWQ⟩ := id hQ
    exact ⟨_, hW.shiftSets, fits_shiftQuad hΔ hQ hWQ⟩

theorem extends_shiftQuad {Q' : Fin 4 → Cond} (hQ : Q ∈ linkedPoset T E)
    (h : ∀ k, Extends (Q' k) (Q k)) (k : Fin 4) :
    Extends (shiftQuad Δ Q' k) (shiftQuad Δ Q k) := by
  have h1 {k : Fin 4} {n : ℕ} := fits_second hΔ hQ (h 1).2 k (n := n)
  fin_cases k
  · exact extends_flip (h 0) fun _ _ ↦ Iff.rfl
  · exact h 1
  · exact extends_flip (h 2) fun n hn ↦ and_congr_right fun hnΔ ↦ h1 hn hnΔ
  · exact extends_flip (h 3) fun n hn ↦ and_congr_right fun hnΔ ↦ not_congr (h1 hn hnΔ)

omit hΔ in
theorem shiftQuad_shiftQuad (Q : Fin 4 → Cond) : shiftQuad Δ (shiftQuad Δ Q) = Q := by
  funext k
  fin_cases k
  exacts [flip_flip _ _, rfl, flip_flip _ _, flip_flip _ _]

end Shift

/-! ### Dense sets for one coordinate -/

/-- The quadruples whose `k`-th member contains almost all of the domain of `t`. -/
@[expose] def above (T : Set Cond) (E : Set ℕ) (k : Fin 4) (t : Cond) : Set (Fin 4 → Cond) :=
  {Q | Q ∈ linkedPoset T E ∧ ∀ᶠ n in atTop, n ∈ t.1 → n ∈ (Q k).1}

/-- The quadruples whose `k`-th member decides `j` for the name `Y`. -/
@[expose] def decides (T : Set Cond) (E : Set ℕ) (Y : Name) (k : Fin 4) (j : ℕ) :
    Set (Fin 4 → Cond) :=
  {Q | Q ∈ linkedPoset T E ∧ (Y.yes (Q k) j ∨ Y.no (Q k) j)}

/-- The quadruples whose first member extends a member of `D`. -/
@[expose] def firstIn (T : Set Cond) (E : Set ℕ) (D : Set Cond) : Set (Fin 4 → Cond) :=
  {Q | Q ∈ linkedPoset T E ∧ ∃ p ∈ D, Extends (Q 0) p}

/-- A set of quadruples is dense in the poset of linked sets. -/
@[expose] def IsDenseQuad (T : Set Cond) (E : Set ℕ) (D : Set (Fin 4 → Cond)) : Prop :=
  D ⊆ linkedPoset T E ∧ ∀ Q ∈ linkedPoset T E, ∃ Q' ∈ D, ∀ k, Extends (Q' k) (Q k)

theorem isDenseQuad_above (hT : IsTower T) (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) (k : Fin 4) {t : Cond}
    (ht : t ∈ T) : IsDenseQuad T E (above T E k t) := by
  refine ⟨fun Q hQ ↦ hQ.1, fun Q hQ ↦ ?_⟩
  obtain ⟨h, s, hs, h1, h2⟩ := id (hQ.1 k)
  rw [almostEq_iff_eventually] at h1
  rcases hT.linear s hs t ht with hst | hst
  · have hq : (((Q k).1 ∪ t.1, (Q k).2 ∪ (t.2 ∩ t.1) \ (Q k).1) : Cond) ∈ towerPoset T := by
      refine ⟨union_subset_union h fun n hn ↦ hn.1.2, t, ht, almostEq_iff_eventually.mpr ?_, ?_⟩
      · filter_upwards [h1, hst] with n h1 h3
        rw [mem_union, h1]
        exact ⟨fun h ↦ h.elim (fun h ↦ (h3 h).1) id, .inr⟩
      · filter_upwards [h1, h2, hst] with n h1 h2 h3 h4
        by_cases hn : n ∈ (Q k).1
        · simp only [mem_union, Set.mem_sdiff, hn, not_true, and_false, or_false,
            h2 (h1.mp hn), (h3 (h1.mp hn)).2]
        · have hn' : n ∉ (Q k).2 := fun h' ↦ hn (h h')
          simp only [mem_union, hn', Set.mem_sdiff, mem_inter_iff, h4, hn, not_false_eq_true,
            and_true, false_or]
    obtain ⟨Q', h3, h4, h5⟩ := exists_linked_extension hE hQ k hq ⟨subset_union_left,
      fun n hn ↦ by simp only [mem_union, Set.mem_sdiff, hn, not_true, and_false, or_false]⟩
    refine ⟨Q', ⟨h3, .of_forall fun n hn ↦ ?_⟩, h4⟩
    rw [h5]
    exact .inr hn
  · refine ⟨Q, ⟨hQ, ?_⟩, fun _ ↦ .refl _⟩
    filter_upwards [h1, hst] with n h1 h3 h4
    exact h1.mpr (h3 h4).1

theorem isDenseQuad_decides (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {Y : Name} {ρ : Set ℕ}
    (hρ : ρ.Finite) (k : Fin 4) (j : ℕ)
    (hY : ∀ p ∈ towerPoset T, ∃ q ∈ towerPoset T, Extends q p ∧ (Y.yes q j ∨ Y.no q j)) :
    IsDenseQuad T E (decides T E (Y.shift ρ) k j) := by
  refine ⟨fun Q hQ ↦ hQ.1, fun Q hQ ↦ ?_⟩
  obtain ⟨q, hq, h1, h2⟩ := hY _ (flip_mem (hQ.1 k) (hρ.subset (inter_subset_left (t := (Q k).1))))
  have h3 := extends_flip (ρ := ρ) (σ := ρ) h1 fun _ _ ↦ Iff.rfl
  rw [flip_flip] at h3
  obtain ⟨Q', h4, h5, h6⟩ := exists_linked_extension hE hQ k
    (flip_mem hq (hρ.subset inter_subset_left)) h3
  refine ⟨Q', ⟨h4, ?_⟩, h5⟩
  rw [h6]
  change Y.yes (flip (flip q ρ) ρ) j ∨ Y.no (flip (flip q ρ) ρ) j
  rwa [flip_flip]

theorem isDenseQuad_firstIn (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {D : Set Cond}
    (hD : IsDense (towerPoset T) D) : IsDenseQuad T E (firstIn T E D) := by
  refine ⟨fun Q hQ ↦ hQ.1, fun Q hQ ↦ ?_⟩
  obtain ⟨q, hq, h1⟩ := hD.2 _ (hQ.1 0)
  obtain ⟨Q', h2, h3, h4⟩ := exists_linked_extension hE hQ 0 (hD.1 hq) h1
  exact ⟨Q', ⟨h2, q, hq, h4.symm ▸ .refl q⟩, h3⟩

/-- The family `𝓠` contains the dense sets which make the four sets generic for the poset of the
tower over the ground model, and it is closed under the change by the members of `R` inside `E`. -/
structure GroundQuads (T : Set Cond) (E : Set ℕ) (Y : Name) (R : Set (Set ℕ)) (𝓓 : Set (Set Cond))
    (𝓠 : Set (Set (Fin 4 → Cond))) : Prop where
  /-- The dense sets which make the four sets code the tower. -/
  above_mem : ∀ k, ∀ t ∈ T, above T E k t ∈ 𝓠
  /-- The dense sets which make the finite changes of the four sets decide the name. -/
  decides_mem : ∀ ρ : Set ℕ, ρ.Finite → ∀ k j, decides T E (Y.shift ρ) k j ∈ 𝓠
  /-- The dense sets for the first set. -/
  firstIn_mem : ∀ D ∈ 𝓓, firstIn T E D ∈ 𝓠
  /-- The family is closed under the change by `Δ`. -/
  shift_mem : ∀ Δ ∈ R, Δ ⊆ E → ∀ D ∈ 𝓠, {Q | Q ∈ linkedPoset T E ∧ shiftQuad Δ Q ∈ D} ∈ 𝓠
  /-- The conditions which decide a number for the name are dense. -/
  dense : ∀ j, ∀ p ∈ towerPoset T, ∃ q ∈ towerPoset T, Extends q p ∧ (Y.yes q j ∨ Y.no q j)

/-- Four linked sets which meet the dense sets of the ground model code the tower and decide the
name. -/
theorem GroundQuads.genericTuple {Y : Name} {R : Set (Set ℕ)} {𝓓 : Set (Set Cond)}
    {𝓠 : Set (Set (Fin 4 → Cond))} (hg : GroundQuads T E Y R 𝓓 𝓠) (hT : IsTower T)
    (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {Z : Fin 4 → Set ℕ} (hl : Linked E Z)
    (hm : ∀ D ∈ 𝓠, IsDenseQuad T E D → ∃ Q ∈ D, ∀ k, Fits (Q k) (Z k)) :
    GenericTuple T E 𝓠 Y Z := by
  refine ⟨hl, fun k t ht ↦ ?_, fun k X' hX' j ↦ ?_, fun D hD h1 h2 ↦ hm D hD ⟨h1, h2⟩⟩
  · obtain ⟨Q, ⟨hQ, h1⟩, h2⟩ := hm _ (hg.above_mem k t ht) (isDenseQuad_above hT hE k ht)
    obtain ⟨-, s, hs, h3, h4⟩ := hQ.1 k
    have h5 : ∀ᶠ n in atTop, n ∈ s.1 → n ∈ t.1 → (n ∈ s.2 ↔ n ∈ t.2) :=
      (hT.linear s hs t ht).elim (fun h ↦ h.mono fun n hn h1 _ ↦ (hn h1).2)
        (fun h ↦ h.mono fun n hn _ h1 ↦ (hn h1).2.symm)
    filter_upwards [h1, almostEq_iff_eventually.mp h3, h4, h5] with n h1 h3 h4 h5 h6
    have h7 := h3.mp (h1 h6)
    exact (h2 k n (h1 h6)).trans ((h4 h7).trans (h5 h7 h6))
  · obtain ⟨Q, ⟨hQ, h1⟩, h2⟩ := hm _ (hg.decides_mem _ hX' k j)
      (isDenseQuad_decides hE hX' k j (hg.dense j))
    refine ⟨_, flip_mem (hQ.1 k) (hX'.subset inter_subset_left), ?_, h1⟩
    have := fits_symmDiff (ρ := symmDiff (Z k) X') (h2 k)
    rwa [symmDiff_symmDiff_cancel_left] at this

/-- **The killing step with one generic quadruple.** Let four linked sets of the extension meet the
dense sets of the ground model. If `Φ` is not induced on the subsets of `E` in the ground model by
one of the relations `follow`, then there is a set `X` in the extension which codes the tower, all
of whose finite changes decide the name `Y`, and such that `Φ (X ∩ E)` differs in infinitely many
points of `Φ E` from the value of the name at every finite change of `X`. Moreover `X` is a member
of a quadruple of linked sets meeting the same dense sets. -/
theorem exists_generic_of_linked {Y : Name} {Φ : Set ℕ → Set ℕ} {R S : Set (Set ℕ)}
    {𝓓 : Set (Set Cond)} {𝓠 : Set (Set (Fin 4 → Cond))} (hg : Ground T E Y Φ R 𝓓 𝓠)
    (hq : GroundQuads T E Y R 𝓓 𝓠) (hΦ : PartialAut Φ S) (hRS : R ⊆ S) {Z : Fin 4 → Set ℕ}
    (hl : Linked E Z) (hZS : ∀ k, Z k ∈ S)
    (hm : ∀ D ∈ 𝓠, IsDenseQuad T E D → ∃ Q ∈ D, ∀ k, Fits (Q k) (Z k))
    (hE : ¬ ∃ ρ : Set ℕ, ρ.Finite ∧ ∃ p ∈ towerPoset T, ∃ m,
      (∀ i, (follow T E (Φ E) (Y.shift ρ) p m i).Finite) ∧
      Pairwise (Function.onFun Disjoint (follow T E (Φ E) (Y.shift ρ) p m)) ∧
      ∀ Δ ∈ R, Δ ⊆ E → addMap (follow T E (Φ E) (Y.shift ρ) p m) Δ =* Φ Δ) :
    ∃ Z' : Fin 4 → Set ℕ, GenericTuple T E 𝓠 Y Z' ∧ ∃ k, Z' k ∈ S ∧ ∀ ρ : Set ℕ, ρ.Finite →
      ¬ Φ (Z' k ∩ E) =* Y.val (towerPoset T) (symmDiff (Z' k) ρ) ∩ Φ E := by
  have hsd {A B : Set ℕ} (hA : A ∈ S) (hB : B ∈ S) : A \ B ∈ S := by
    have : A \ B = symmDiff A (A ∩ B) := by
      ext n
      simp only [Set.mem_sdiff, mem_symmDiff, mem_inter_iff]
      tauto
    exact this ▸ hΦ.symmDiff_mem _ hA _ (hΦ.inter_mem _ hA _ hB)
  refine exists_generic_forall_not_almostEq hg hΦ hRS (X := Z 0) (fun D hD hD' ↦ ?_)
    (fun Δ hΔ hΔE ↦ ⟨shiftSets Δ Z, rfl, hq.genericTuple hg.tower hg.trace_finite hl.shiftSets
      fun D hD hD' ↦ ?_, fun k ↦ ?_⟩) hE
  · obtain ⟨Q, ⟨-, p, hp, h1⟩, h2⟩ := hm _ (hq.firstIn_mem D hD)
      (isDenseQuad_firstIn hg.trace_finite hD')
    exact ⟨p, hp, h1.fits (h2 0)⟩
  · obtain ⟨Q, ⟨h1, h2⟩, h3⟩ := hm _ (hq.shift_mem Δ hΔ hΔE D hD) ⟨fun Q hQ ↦ hQ.1, fun Q hQ ↦ by
      obtain ⟨Q', h1, h2⟩ := hD'.2 _ (shiftQuad_mem hΔE hg.trace_finite hQ)
      refine ⟨shiftQuad Δ Q', ⟨shiftQuad_mem hΔE hg.trace_finite (hD'.1 h1), ?_⟩, fun k ↦ ?_⟩
      · rwa [shiftQuad_shiftQuad]
      · have h3 := extends_shiftQuad hΔE (shiftQuad_mem hΔE hg.trace_finite hQ) h2 k
        rwa [shiftQuad_shiftQuad] at h3⟩
    exact ⟨_, h2, fits_shiftQuad hΔE h1 h3⟩
  · have hΔS := hRS hΔ
    fin_cases k
    exacts [hΦ.symmDiff_mem _ (hZS 0) _ hΔS, hZS 1,
      hΦ.symmDiff_mem _ (hZS 2) _ (hΦ.inter_mem _ hΔS _ (hZS 1)),
      hΦ.symmDiff_mem _ (hZS 3) _ (hsd hΔS (hZS 1))]

end TopologyByExample.TrivialAutomorphisms
