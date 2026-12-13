/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0843.Basic

/-!
# Character estimates from finite witnesses

Classify points by the least number of coordinates needed for one fixed
tolerance. A finite induction on the number of coordinates remaining gives
small local bases relative to each class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] {κ : Cardinal.{0}}

/-- At each point the relative topology has a base with at most κ members.
The neighborhoods in the family are given as ambient open sets. -/
def CharacterBound (S : Set A) (κ : Cardinal.{0}) : Prop :=
  ∀ a ∈ S, ∃ I : Type, #I ≤ κ ∧ ∃ V : I → Set A, (∀ i, IsOpen (V i) ∧ a ∈ V i) ∧
    ∀ O : Set A, IsOpen O → a ∈ O → ∃ i, V i ∩ S ⊆ O

/-- A finite test with room for `t` extra coordinates. The smaller the neighborhood
of `R`, the more restrictive the test. -/
def Controls (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (a : A) (κ : Cardinal.{0})
    (R : Finset B) (t : ℕ) : Prop :=
  ∃ I : Type, #I ≤ κ ∧ ∃ V : I → Set A, (∀ i, IsOpen (V i) ∧ a ∈ V i) ∧
    ∀ O : Set A, IsOpen O → a ∈ O → ∃ (i : I) (U : Set B), IsOpen U ∧ ↑R ⊆ U ∧
      ∀ b ∈ V i, ∀ L : Finset B, L.card ≤ t → Witness e δ b (U ∪ ↑L) → b ∈ O

/-- A finite collection of choices of size at most an infinite cardinal κ
can be made simultaneously within the same bound. -/
theorem mk_choices {J : Type} [Finite J] (hk : ℵ₀ ≤ κ) {I : J → Type}
    (hI : ∀ j, #(I j) ≤ κ) : #((j : J) → I j) ≤ κ := by
  have := Fintype.ofFinite J
  rw [mk_pi]
  refine (Cardinal.prod_le_prod _ (fun _ ↦ κ) hI).trans ?_
  rw [prod_const, lift_id, lift_id, mk_fintype, power_natCast]
  exact power_nat_le hk

variable {e : CpSpace B ≃ₜ CpSpace A} {δ : ℝ} {a : A}

/-- With no extra coordinates, separate the finitely many possibilities left
by openness of the homeomorphism. -/
theorem controls_zero [T35Space A] (hk : ℵ₀ ≤ κ) (hδ : 0 < δ)
    (R : Finset B) : Controls e δ a κ R 0 := by
  obtain ⟨D, hD⟩ := finite_control e hδ R
  obtain ⟨K, hk', hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (show ((D : Set A) \ {a})ᶜ ∈ 𝓝 a from
      D.finite_toSet.sdiff.isClosed.isOpen_compl.mem_nhds (by simp))
  refine ⟨Unit, mk_le_aleph0.trans hk, fun _ ↦ interior K,
    fun _ ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr hk'⟩, fun O hO ha ↦ ?_⟩
  obtain ⟨g, hg, h⟩ := hD (Kᶜ ∪ O) (hc.isOpen_compl.union hO) (by
    intro x hx
    by_cases he : x = a
    · exact Or.inr (he.symm ▸ ha)
    · exact Or.inl fun hK ↦ hsub hK ⟨hx, he⟩)
  refine ⟨(), {y | |g.val y| < δ}, isOpen_lt g.property.abs continuous_const,
    fun y hy ↦ hg y hy, fun b hb L hL hw ↦ ?_⟩
  have hl : L = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hL)
  subst L
  by_contra hn
  exact hw g (by simp [small]) (h b fun ht ↦ ht.elim (fun hh ↦ hh (interior_subset hb)) hn)

private theorem shrink {x : B} [RegularSpace B] {U : Set B} (ho : IsOpen U) (h : x ∈ U) :
    ∃ W : Set B, IsOpen W ∧ x ∈ W ∧ closure W ⊆ U := by
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds h)
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk,
    (closure_minimal interior_subset hc).trans hs⟩

/-- One step of the character induction. Failure of control by `R` gives finitely
many alternatives for an additional coordinate. -/
theorem controls_succ [T35Space B] (hk : ℵ₀ ≤ κ) (hδ : 0 < δ)
    (hB : CharacterBound (univ : Set B) κ) {R : Finset B} {t : ℕ}
    (hR : ¬ Witness e δ a (↑R)) [DecidableEq B]
    (ih : ∀ y ∉ R, Controls e δ a κ (insert y R) t) :
    Controls e δ a κ R (t + 1) := by
  classical
  obtain ⟨J, hdj, hJ⟩ := force_extra hδ hR
  choose I hI V hV h using fun j : J ↦ ih j.val (Finset.disjoint_left.mp hdj j.property)
  choose P hP W hW hb using fun j : J ↦ hB j.val (mem_univ _)
  let U (p : ∀ j, P j) := ⋃ j, W j (p j)
  choose g hg hg' using fun p ↦ hJ (U p) (isOpen_iUnion fun j ↦ (hW j (p j)).1)
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, (hW _ _).2⟩)
  refine ⟨((j : J) → I j) × ((j : J) → P j), ?_,
    fun z ↦ bad e (g z.2) ∩ ⋂ j, V j (z.1 j), ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hk (mk_choices hk hI) (mk_choices hk hP)
  · exact fun z ↦ ⟨(isOpen_bad _ _).inter (isOpen_iInter_of_finite fun j ↦ (hV j _).1),
      hg _, mem_iInter.mpr fun j ↦ (hV j _).2⟩
  intro O hO ha
  choose i N ho hs hn using fun j ↦ h j O hO ha
  have aux (j : J) : ∃ p : P j, W j p ⊆ N j ∧ closure (W j p) ⊆ (↑R : Set B)ᶜ := by
    obtain ⟨T, ht, hj, hc⟩ := shrink ((ho j).inter R.finite_toSet.isClosed.isOpen_compl)
      (show j.val ∈ N j ∩ (↑R : Set B)ᶜ from
        ⟨hs j (Finset.mem_insert_self ..), Finset.disjoint_left.mp hdj j.property⟩)
    obtain ⟨p, hp⟩ := hb j T ht hj
    rw [inter_univ] at hp
    exact ⟨p, hp.trans (subset_closure.trans (hc.trans inter_subset_left)),
      (closure_mono hp).trans (hc.trans inter_subset_right)⟩
  choose p hp hc using aux
  let T := ⋂ j, N j \ closure (W j (p j))
  refine ⟨(i, p), T, isOpen_iInter_of_finite fun j ↦ (ho j).sdiff isClosed_closure, ?_, ?_⟩
  · intro y hy
    exact mem_iInter.mpr fun j ↦ ⟨hs j (Finset.mem_insert_of_mem hy), fun h' ↦ hc j h' hy⟩
  intro b hb' L hL hw
  have hm : ∃ x ∈ L, x ∈ U p := by
    by_contra! hno
    apply hw (g p) _ hb'.1
    rintro x (hx | hx)
    · exact hg' _ _ fun hu ↦ by
        obtain ⟨j, hj⟩ := mem_iUnion.mp hu
        exact (mem_iInter.mp hx j).2 (subset_closure hj)
    · exact hg' _ _ (hno x hx)
  obtain ⟨x, hx, hxU⟩ := hm
  obtain ⟨j, hj⟩ := mem_iUnion.mp hxU
  apply hn j b (mem_iInter.mp hb'.2 j) (L.erase x)
  · have hpos := Finset.card_pos.mpr (show L.Nonempty from ⟨x, hx⟩)
    rw [Finset.card_erase_of_mem hx]
    omega
  · apply hw.mono
    rintro y (hy | hy)
    · exact Or.inl (mem_iInter.mp hy j).1
    by_cases he : y = x
    · exact Or.inl (he.symm ▸ hp j hj)
    · exact Or.inr (Finset.mem_erase.mpr ⟨he, hy⟩)

/-- Points with a common tolerance and minimal witness size. -/
def Stratum (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (n : ℕ) : Set A :=
  {a | (∃ F : Finset B, F.card = n ∧ Witness e δ a (↑F)) ∧
    ∀ R : Finset B, R.card < n → ¬ Witness e δ a (↑R)}

theorem mem_stratum (e : CpSpace B ≃ₜ CpSpace A) (a : A) :
    ∃ m n : ℕ, a ∈ Stratum e (1 / ((m : ℝ) + 1)) n := by
  classical
  obtain ⟨m, F, hf⟩ := has_witness e a
  have h : ∃ n : ℕ, ∃ D : Finset B, D.card = n ∧ Witness e (1 / ((m : ℝ) + 1)) a (↑D) :=
    ⟨_, F, rfl, hf⟩
  exact ⟨m, Nat.find h, Nat.find_spec h, fun R hr hw ↦ Nat.find_min h hr ⟨R, rfl, hw⟩⟩

/-- The bound on character of the original space transfers to each stratum. -/
theorem character_stratum [T35Space A] [T35Space B] (e : CpSpace B ≃ₜ CpSpace A)
    (hk : ℵ₀ ≤ κ) (hδ : 0 < δ) (hB : CharacterBound (univ : Set B) κ) (n : ℕ) :
    CharacterBound (Stratum e δ n) κ := by
  classical
  intro a ha
  have aux (t : ℕ) (R : Finset B) (hr : R.card + t = n) : Controls e δ a κ R t := by
    induction t generalizing R with
    | zero => exact controls_zero hk hδ R
    | succ t ih =>
      apply controls_succ hk hδ hB (ha.2 R (by omega))
      intro y hy
      apply ih
      rw [Finset.card_insert_of_notMem hy]
      omega
  obtain ⟨I, hi, V, hv, h⟩ := aux n ∅ (by simp)
  refine ⟨I, hi, V, hv, fun O ho hO ↦ ?_⟩
  obtain ⟨i, U, -, -, ht⟩ := h O ho hO
  refine ⟨i, ?_⟩
  rintro b ⟨hb, ⟨⟨F, hf, hw⟩, -⟩⟩
  exact ht b hb F hf.le (hw.mono subset_union_right)

/-- The usual bound on character by finite coordinate tests. -/
theorem character_cp (X : Type) [TopologicalSpace X] (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ) :
    CharacterBound (univ : Set (CpSpace X)) κ := by
  classical
  intro a _
  let I := {s : Finset (X × ℚ × ℚ) // a ∈ cpBox s}
  refine ⟨I, (mk_subtype_le _).trans ?_, fun s ↦ cpBox s.val, ?_, ?_⟩
  · rcases finite_or_infinite X with h | h
    · exact mk_le_aleph0.trans hk
    · obtain ⟨f, hf⟩ := exists_injective_finset (X := X)
      exact (mk_le_of_injective hf).trans hx
  · intro s
    refine ⟨?_, s.property⟩
    have he : cpBox s.val = ⋂ t ∈ s.val, (fun g : CpSpace X ↦ g.val t.1) ⁻¹'
        Ioo (t.2.1 : ℝ) t.2.2 := by ext g; simp [cpBox]
    change IsOpen (cpBox s.val)
    rw [he]
    exact isOpen_biInter_finset fun t _ ↦ isOpen_Ioo.preimage (continuous_eval t.1)
  · intro O hO ha
    obtain ⟨s, hs, h⟩ := exists_cpBox_subset hO ha
    exact ⟨⟨s, hs⟩, inter_subset_left.trans h⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843
