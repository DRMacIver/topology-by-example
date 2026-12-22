/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Stages
public import TopologyByExample.Forcing.MeasuredQSet.Arith

/-!
# The complexity of stages

Let a family of stages be arithmetical in the members of some family of sets of numbers. Then the
nodes which are kept, the tests at each level and the next stages are arithmetical as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Encodable

variable {ι β : Type*} [Primcodable ι] [Primcodable β] {𝒜 : Set (Set ℕ)}

/-- The choice of the element with the smallest code is arithmetical. -/
theorem ar_pick (h𝒜 : ArithClosed 𝒜) {Q : ι → β → Prop} (hQ : Ar 𝒜 fun p : ι × β ↦ Q p.1 p.2)
    (b : β) : Ar 𝒜 fun p : ι × β ↦ pick (Q p.1) b = p.2 := by
  obtain ⟨F, hF, hFQ⟩ : ∃ F : ι × β → Prop, Ar 𝒜 F ∧ ∀ a b, Q a b ↔ F (a, b) :=
    ⟨_, hQ, fun _ _ ↦ Iff.rfl⟩
  simp only [pick_eq_iff, hFQ]
  arith h𝒜 [hF]

/-- The least element of a set of numbers is arithmetical. -/
theorem ar_sInf (h𝒜 : ArithClosed 𝒜) {X : ι → Set ℕ} (hX : Ar 𝒜 fun p : ι × ℕ ↦ p.2 ∈ X p.1) :
    Ar 𝒜 fun p : ι × ℕ ↦ sInf (X p.1) = p.2 := by
  obtain ⟨F, hF, hFX⟩ : ∃ F : ι × ℕ → Prop, Ar 𝒜 F ∧ ∀ a n, n ∈ X a ↔ F (a, n) :=
    ⟨_, hX, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒜 fun p : ι × ℕ ↦ (F (p.1, p.2) ∧ ∀ m : ℕ, F (p.1, m) → p.2 ≤ m) ∨
      (p.2 = 0 ∧ ∀ m : ℕ, ¬ F (p.1, m)) := by arith h𝒜 [hF]
  refine this.of_iff fun ⟨a, n⟩ ↦ ?_
  simp only [← hFX]
  constructor
  · rintro (⟨h1, h2⟩ | ⟨rfl, h2⟩)
    · exact le_antisymm (Nat.sInf_le h1) (h2 _ (Nat.sInf_mem ⟨n, h1⟩))
    · rw [Set.eq_empty_iff_forall_notMem.mpr h2, Nat.sInf_empty]
  · rintro rfl
    rcases (X a).eq_empty_or_nonempty with h | h
    · exact .inr ⟨by rw [h, Nat.sInf_empty], fun m hm ↦ by simp [h] at hm⟩
    · exact .inl ⟨Nat.sInf_mem h, fun m hm ↦ Nat.sInf_le hm⟩

/-! ### The numbers -/

/-- Adding a label at the end is primitive recursive. -/
theorem primrec_app : Primrec₂ app :=
  Primrec.list_append.comp .fst (Primrec.list_cons.comp .snd (.const []))

private theorem primrec_two_pow : Primrec fun a : ℕ ↦ 2 ^ a :=
  Primrec₂.comp (Primrec₂.unpaired'.mp Nat.Primrec.pow) (.const 2) .id

/-- The function `gro` is primitive recursive. -/
theorem primrec_gro : Primrec gro := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have h : Primrec₂ fun i g : ℕ ↦ 4 * 2 ^ Num.P i * g :=
    Primrec.nat_mul.comp (Primrec.nat_mul.comp (.const 4) (primrec_two_pow.comp (hP.comp .fst)))
      .snd
  refine (Primrec.nat_rec₁ 1 h).of_eq fun i ↦ ?_
  induction i with
  | zero => rfl
  | succ i ih => exact congrArg _ ih

/-- The function `nod` is primitive recursive. -/
theorem primrec_nod : Primrec nod := by
  have hN := Primrec.nat_iff.mpr primrec_labels
  have h : Primrec₂ fun i g : ℕ ↦ g * labels i := Primrec.nat_mul.comp .snd (hN.comp .fst)
  refine (Primrec.nat_rec₁ 1 h).of_eq fun i ↦ ?_
  induction i with
  | zero => rfl
  | succ i ih => rw [nod, Finset.prod_range_succ]; exact congrArg (· * labels i) ih

/-- The function `bd` is primitive recursive. -/
theorem primrec_bd : Primrec bd :=
  Primrec.nat_add.comp (Primrec.nat_add.comp (Primrec.nat_mul.comp primrec_nod primrec_gro)
    (Primrec.nat_mul.comp (.const 2) .id)) (.const 2)

/-! ### Families of stages -/

/-- The components of the stages `σ i` are arithmetical, uniformly in `i`. -/
structure ArStage (𝒜 : Set (Set ℕ)) (σ : ι → Stage) : Prop where
  S : Ar 𝒜 fun p : ι × List ℕ ↦ (σ p.1).S p.2
  dec : Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ (σ p.1).dec p.2.1 p.2.2.1 p.2.2.2
  l : Ar 𝒜 fun p : ι × ℕ ↦ (σ p.1).l = p.2
  lv₀ : Ar 𝒜 fun p : ι × ℕ ↦ (σ p.1).lv₀ = p.2
  ht₀ : Ar 𝒜 fun p : ι × ℕ ↦ (σ p.1).ht₀ = p.2
  St : Ar 𝒜 fun p : ι × Str × List ℕ × List (List ℕ) ↦ (σ p.1).St p.2.1 p.2.2.1 p.2.2.2

namespace ArStage

variable {σ : ι → Stage} {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ}

/-- Families of stages may be reindexed. -/
theorem comp (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) {f : β → ι} (hf : Primrec f) :
    ArStage 𝒜 fun i ↦ σ (f i) where
  S := h.S.comp h𝒜 (f := fun p : β × List ℕ ↦ (f p.1, p.2)) (by arith h𝒜 [hf])
  dec := h.dec.comp h𝒜 (f := fun p : β × List ℕ × ℕ × Test ↦ (f p.1, p.2)) (by arith h𝒜 [hf])
  l := h.l.comp h𝒜 (f := fun p : β × ℕ ↦ (f p.1, p.2)) (by arith h𝒜 [hf])
  lv₀ := h.lv₀.comp h𝒜 (f := fun p : β × ℕ ↦ (f p.1, p.2)) (by arith h𝒜 [hf])
  ht₀ := h.ht₀.comp h𝒜 (f := fun p : β × ℕ ↦ (f p.1, p.2)) (by arith h𝒜 [hf])
  St := h.St.comp h𝒜 (f := fun p : β × Str × List ℕ × List (List ℕ) ↦ (f p.1, p.2))
    (by arith h𝒜 [hf])

/-- Labels are arithmetical. -/
theorem ar_lbls (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : ι × List ℕ × ℕ ↦ p.2.2 ∈ lbls (σ p.1).S p.2.1 := by
  have hN : Primrec labels := Primrec.nat_iff.mpr primrec_labels
  obtain ⟨S, hS, hSi⟩ : ∃ S : ι × List ℕ → Prop, Ar 𝒜 S ∧ ∀ i u, (σ i).S u ↔ S (i, u) :=
    ⟨_, h.S, fun _ _ ↦ Iff.rfl⟩
  simp only [mem_lbls, hSi]
  arith h𝒜 [hS, hN, primrec_app]

/-- The tests which are decided are arithmetical. -/
theorem ar_rd (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ (σ p.1).rd p.2.1 p.2.2.1 p.2.2.2 := by
  obtain ⟨S, hS, hSi⟩ : ∃ S : ι × List ℕ → Prop, Ar 𝒜 S ∧ ∀ i u, (σ i).S u ↔ S (i, u) :=
    ⟨_, h.S, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (σ i).dec u m t ↔ T (i, u, m, t) := ⟨_, h.dec, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [Stage.rd, hSi, hTi]
  arith h𝒜 [hS, hT]

/-- The lengths of the nodes at the levels are arithmetical. -/
theorem ar_lv (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ (σ p.1.1).lv p.1.2 = p.2 := by
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (σ i).rd u m t ↔ T (i, u, m, t) := ⟨_, h.ar_rd h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨X, hX, hXi⟩ : ∃ X : ι × ℕ → Prop, Ar 𝒜 X ∧ ∀ i n, (σ i).l = n ↔ X (i, n) :=
    ⟨_, h.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, hYi⟩ : ∃ Y : ι × ℕ → Prop, Ar 𝒜 Y ∧ ∀ i n, (σ i).lv₀ = n ↔ Y (i, n) :=
    ⟨_, h.lv₀, fun _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ p.2 ∈ (σ p.1.1).lvs p.1.2 := by
    have : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ ∃ n : ℕ, Y (p.1.1, n) ∧ n ≤ p.2 ∧ p.1.2 ≤ p.2 ∧
        ∀ u : List ℕ, p.2 ≤ u.length → ∀ m : ℕ, m < bd p.1.2 → ∃ t : Test, T (p.1.1, u, m, t) := by
      arith h𝒜 [hT, hY, primrec_bd]
    refine this.of_iff fun p ↦ ?_
    simp only [← hYi, ← hTi, exists_eq_left']
    exact Iff.rfl
  obtain ⟨Z, hZ, hZi⟩ : ∃ Z : (ι × ℕ) × ℕ → Prop, Ar 𝒜 Z ∧
    ∀ i j n, sInf ((σ i).lvs j) = n ↔ Z ((i, j), n) :=
      ⟨_, ar_sInf h𝒜 (X := fun p : ι × ℕ ↦ (σ p.1).lvs p.2) h1, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ ∃ n : ℕ, X (p.1.1, n) ∧ ((p.1.2 ≤ n ∧ Y (p.1.1, p.2)) ∨
      (¬ p.1.2 ≤ n ∧ Z (p.1, p.2))) := by arith h𝒜 [hX, hY, hZ]
  refine this.of_iff fun ⟨⟨i, j⟩, n⟩ ↦ ?_
  simp only [← hXi, ← hYi, ← hZi, exists_eq_left', Stage.lv]
  by_cases hj : j ≤ (σ i).l <;> simp [hj]

/-- The lengths of the strings at the levels are arithmetical. -/
theorem ar_ht (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ (σ p.1.1).ht p.1.2 = p.2 := by
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (σ i).rd u m t ↔ T (i, u, m, t) := ⟨_, h.ar_rd h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨X, hX, hXi⟩ : ∃ X : ι × ℕ → Prop, Ar 𝒜 X ∧ ∀ i n, (σ i).l = n ↔ X (i, n) :=
    ⟨_, h.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, hYi⟩ : ∃ Y : ι × ℕ → Prop, Ar 𝒜 Y ∧ ∀ i n, (σ i).ht₀ = n ↔ Y (i, n) :=
    ⟨_, h.ht₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hWi⟩ : ∃ W : (ι × ℕ) × ℕ → Prop, Ar 𝒜 W ∧
    ∀ i j n, (σ i).lv j = n ↔ W ((i, j), n) := ⟨_, h.ar_lv h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ p.2 ∈ (σ p.1.1).hts p.1.2 := by
    have : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ ∃ n e : ℕ, Y (p.1.1, n) ∧ W (p.1, e) ∧ n ≤ p.2 ∧
        bd p.1.2 ≤ p.2 ∧ ∀ u : List ℕ, u.length ≤ e → ∀ m : ℕ, m < bd p.1.2 → ∀ t : Test,
          T (p.1.1, u, m, t) → (∀ s : Str, s ∈ t.1 → s.length ≤ p.2) ∧
            ∀ (q : ℕ) (s : Str) (v : ℕ), (q, s, v) ∈ t.2 → s.length ≤ p.2 := by
      arith h𝒜 [hT, hY, hW, primrec_bd]
    refine this.of_iff fun p ↦ ?_
    simp only [← hYi, ← hTi, ← hWi, exists_and_left, exists_eq_left']
    exact Iff.rfl
  obtain ⟨Z, hZ, hZi⟩ : ∃ Z : (ι × ℕ) × ℕ → Prop, Ar 𝒜 Z ∧
    ∀ i j n, sInf ((σ i).hts j) = n ↔ Z ((i, j), n) :=
      ⟨_, ar_sInf h𝒜 (X := fun p : ι × ℕ ↦ (σ p.1).hts p.2) h1, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒜 fun p : (ι × ℕ) × ℕ ↦ ∃ n : ℕ, X (p.1.1, n) ∧ ((p.1.2 ≤ n ∧ Y (p.1.1, p.2)) ∨
      (¬ p.1.2 ≤ n ∧ Z (p.1, p.2))) := by arith h𝒜 [hX, hY, hZ]
  refine this.of_iff fun ⟨⟨i, j⟩, n⟩ ↦ ?_
  simp only [← hXi, ← hYi, ← hZi, exists_eq_left', Stage.ht]
  by_cases hj : j ≤ (σ i).l <;> simp [hj]

/-- Measures are arithmetical. -/
theorem ar_mass {α : Type*} [Primcodable α] (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    {k : α → ι} (hk : Primrec k) {G : α → List ℕ → Prop}
    (hG : Ar 𝒜 fun p : α × List ℕ ↦ G p.1 p.2) :
    Ar 𝒜 fun p : α × (ℕ × ℕ × List ℕ) ↦
      (1 : ℝ) ≤ p.2.1 * mass (lbls (σ (k p.1)).S) (G p.1) p.2.2.1 p.2.2.2 := by
  have h1 := ar_le_meas h𝒜 (ι := α) (O := fun a ↦ lbls (σ (k a)).S) (G := G)
    ((h.ar_lbls h𝒜).comp h𝒜 (f := fun p : α × List ℕ × ℕ ↦ (k p.1, p.2)) (by arith h𝒜 [hk])) hG
    fun a ↦ lbls_nonempty _
  refine (h1.comp h𝒜 (f := fun p : α × (ℕ × ℕ × List ℕ) ↦
    (p.1, (1, p.2.1), p.2.2.1 - p.2.2.2.length, p.2.2.2)) (by arith h𝒜)).of_iff fun p ↦ ?_
  simp [mass]

/-- Nodes which fit the values are arithmetical. -/
theorem ar_fits (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : (ι × ℕ × List (List ℕ) × Str) × List ℕ ↦
      Fits (σ p.1.1).rd p.1.2.1 p.1.2.2.1 p.1.2.2.2 p.2 := by
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (σ i).rd u m t ↔ T (i, u, m, t) := ⟨_, h.ar_rd h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCi⟩ : ∃ C : (ι × ℕ × List (List ℕ) × Str) × List ℕ → Prop, Ar 𝒜 C ∧
      ∀ i n s z w, (∀ m < n, ∃ t, (σ i).rd w m t ∧ ¬ Meet t z) ↔ C ((i, n, s, z), w) := by
    refine ⟨fun p ↦ ∀ m : ℕ, m < p.1.2.1 → ∃ t : Test, T (p.1.1, p.2, m, t) ∧
      ¬ ∃ r : Str, r ∈ t.1 ∧ r <+: p.1.2.2.2, by arith h𝒜 [hT], fun i n s z w ↦ ?_⟩
    simp only [← hTi]
    exact Iff.rfl
  obtain ⟨K, hK, hKi⟩ : ∃ K : ι × Str × ℕ × List ℕ × ℕ → Prop, Ar 𝒜 K ∧
      ∀ i z j w v, v ∈ vals (σ i).rd z j w ↔ K (i, z, j, w, v) := by
    refine ⟨fun p ↦ ∃ m : ℕ, m ≤ p.2.2.1 ∧ ∃ t : Test, T (p.1, p.2.2.2.1, m, t) ∧
      ∃ r : Str, (p.2.2.1, r, p.2.2.2.2) ∈ t.2 ∧ r <+: p.2.1, by arith h𝒜 [hT],
        fun i z j w v ↦ ?_⟩
    simp only [← hTi]
    exact Iff.rfl
  have : Ar 𝒜 fun p : (ι × ℕ × List (List ℕ) × Str) × List ℕ ↦ C p ∧
      ∀ j : ℕ, j < p.1.2.2.1.length → ∀ v : ℕ,
        (v ∈ p.1.2.2.1[j]?.getD [] → K (p.1.1, p.1.2.2.2, j, p.2, v)) ∧
          (K (p.1.1, p.1.2.2.2, j, p.2, v) → v ∈ p.1.2.2.1[j]?.getD []) := by arith h𝒜 [hC, hK]
  refine this.of_iff fun ⟨⟨i, n, s, z⟩, w⟩ ↦ and_congr (hCi i n s z w).symm ?_
  simp only [← hKi, ← iff_def]

/-- The good choices are arithmetical. -/
theorem ar_isNext (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    (hB : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) :
    Ar 𝒜 fun p : (ι × ℕ × ℕ × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦
      IsNext B (lbls (σ p.1.1).S) (σ p.1.1).rd p.1.2.1 p.1.2.2.1 p.1.2.2.2.1 p.1.2.2.2.2.1
        p.1.2.2.2.2.2 p.2 := by
  classical
  obtain ⟨O, hO, hOi⟩ : ∃ O : ι × List ℕ × ℕ → Prop, Ar 𝒜 O ∧
    ∀ i u d, d ∈ lbls (σ i).S u ↔ O (i, u, d) := ⟨_, h.ar_lbls h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B', hB', hBi⟩ : ∃ B' : ℕ × ℕ × List ℕ → Prop, Ar 𝒜 B' ∧
    ∀ i n c, B i n (List.toFinset c) ↔ B' (i, n, c) := ⟨_, hB, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨M, hM, hMi⟩ : ∃ M : (ι × ℕ × List (List ℕ) × Str) × (ℕ × ℕ × List ℕ) → Prop, Ar 𝒜 M ∧
      ∀ (i : ι) n s z (g e : ℕ) u, (1 : ℝ) ≤ g * mass (lbls (σ i).S) (Fits (σ i).rd n s z) e u ↔
        M ((i, n, s, z), (g, e, u)) :=
    ⟨_, h.ar_mass h𝒜 (α := ι × ℕ × List (List ℕ) × Str) (k := fun a ↦ a.1) .fst
      (G := fun a ↦ Fits (σ a.1).rd a.2.1 a.2.2.1 a.2.2.2) (h.ar_fits h𝒜),
        fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : (ι × ℕ × ℕ × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦
      ¬ p.2 = [] ∧ ∀ (j k : ℕ) (x y : ℕ × List ℕ), j < k → p.2[j]? = some x → p.2[k]? = some y →
        ¬ x.1 = y.1 := by arith h𝒜
  have h2 : Ar 𝒜 fun p : (ι × ℕ × ℕ × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦
      ∀ x : ℕ × List ℕ, x ∈ p.2 → O (p.1.1, p.1.2.2.2.2.1, x.1) ∧
        M ((p.1.1, bd (p.1.2.2.1 + 1), p.1.2.2.2.2.2 ++ [x.2], p.1.2.2.2.1),
          (gro (p.1.2.2.1 + 1), p.1.2.1, app p.1.2.2.2.2.1 x.1)) := by
    arith h𝒜 [hO, hM, primrec_bd, primrec_gro, primrec_app]
  have h3 : Ar 𝒜 fun p : (ι × ℕ × ℕ × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦
      ∀ n : ℕ, (∃ o : List ℕ, (∀ d : ℕ, (d ∈ o → O (p.1.1, p.1.2.2.2.2.1, d)) ∧
        (O (p.1.1, p.1.2.2.2.2.1, d) → d ∈ o)) ∧ B' (p.1.2.2.1, n + 1, o)) →
          ∃ o : List ℕ, (∀ d : ℕ, (d ∈ o → ∃ v : List ℕ, (d, v) ∈ p.2) ∧
            ((∃ v : List ℕ, (d, v) ∈ p.2) → d ∈ o)) ∧ B' (p.1.2.2.1, n, o) := by
    arith h𝒜 [hO, hB']
  refine ((h1.and h𝒜 h2).and h𝒜 h3).of_iff fun ⟨⟨i, e', j, z, u, s⟩, c⟩ ↦ ?_
  simp only [← hOi, ← hMi, ← hBi, ← iff_def]
  have key (o : List ℕ) (X : Finset ℕ) : (∀ d, d ∈ o ↔ d ∈ X) ↔ o.toFinset = X := by
    simp [Finset.ext_iff]
  have key' (o : List ℕ) : (∀ d, d ∈ o ↔ ∃ v, (d, v) ∈ c) ↔
      o.toFinset = (c.map Prod.fst).toFinset := by simp [Finset.ext_iff]
  have hex (X : Finset ℕ) (P : Finset ℕ → Prop) : (∃ o : List ℕ, o.toFinset = X ∧ P o.toFinset) ↔
      P X := ⟨fun ⟨o, h1, h2⟩ ↦ h1 ▸ h2, fun h ↦ ⟨X.toList, by simp, by simpa using h⟩⟩
  simp only [key, key', hex]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
    refine ⟨h1, List.nodup_iff_getElem?_ne_getElem?.mpr fun a b hab hb hne ↦ ?_,
      fun p hp ↦ (h3 p hp).1, fun p hp ↦ (h3 p hp).2, h4⟩
    rw [List.length_map] at hb
    rw [List.getElem?_map, List.getElem?_map, List.getElem?_eq_getElem hb,
      List.getElem?_eq_getElem (hab.trans hb)] at hne
    exact h2 a b _ _ hab (List.getElem?_eq_getElem _) (List.getElem?_eq_getElem hb)
      (Option.some.inj hne)
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨⟨⟨h1, fun a b x y hab hx hy hne ↦ ?_⟩, fun p hp ↦ ⟨h3 p hp, h4 p hp⟩⟩, h5⟩
    have hb := (List.getElem?_eq_some_iff.mp hy).1
    refine List.nodup_iff_getElem?_ne_getElem?.mp h2 a b hab (by rwa [List.length_map]) ?_
    rw [List.getElem?_map, List.getElem?_map, hx, hy]
    exact congrArg some hne

/-- The successors which are chosen are arithmetical. -/
theorem ar_succ (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    (hB : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) :
    Ar 𝒜 fun p : (ι × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦
      ((σ p.1.1).run B).succ p.1.2.1 p.1.2.2.1 p.1.2.2.2 = p.2 := by
  obtain ⟨N, hN, hNi⟩ : ∃ N : (ι × ℕ × ℕ × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) →
      Prop, Ar 𝒜 N ∧ ∀ i e j z u s c,
        pick (IsNext B (lbls (σ i).S) (σ i).rd e j z u s) [] = c ↔ N ((i, e, j, z, u, s), c) :=
    ⟨_, ar_pick h𝒜 (Q := fun a : ι × ℕ × ℕ × Str × List ℕ × List (List ℕ) ↦
      IsNext B (lbls (σ a.1).S) (σ a.1).rd a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2.1 a.2.2.2.2.2)
        (h.ar_isNext h𝒜 hB) [], fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨X, hX, hXi⟩ : ∃ X : (ι × ℕ) × ℕ → Prop, Ar 𝒜 X ∧
    ∀ i j n, (σ i).ht j = n ↔ X ((i, j), n) := ⟨_, h.ar_ht h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hWi⟩ : ∃ W : (ι × ℕ) × ℕ → Prop, Ar 𝒜 W ∧
    ∀ i j n, (σ i).lv j = n ↔ W ((i, j), n) := ⟨_, h.ar_lv h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒜 fun p : (ι × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) ↦ ∃ k e : ℕ,
      X ((p.1.1, p.1.2.2.1.length + 1), k) ∧ W ((p.1.1, p.1.2.2.1.length + 1), e) ∧
        N ((p.1.1, e, p.1.2.2.1.length, p.1.2.1.take k, p.1.2.2.1, p.1.2.2.2), p.2) := by
    arith h𝒜 [hN, hX, hW, Primrec.list_take]
  refine this.of_iff fun p ↦ ?_
  simp only [← hXi, ← hWi, ← hNi, exists_and_left, exists_eq_left']
  exact Iff.rfl

end ArStage

/-- The kept nodes are given by finite sequences of choices. -/
theorem Run.kept_iff {D : Run} {z : Str} {u : List ℕ} {s : List (List ℕ)} : D.Kept z u s ↔
    ∃ (u₀ : List ℕ) (s₀ : List (List ℕ)) (r : List (ℕ × List ℕ)), D.St z u₀ s₀ ∧
      u = u₀ ++ r.map Prod.fst ∧ s = s₀ ++ r.map Prod.snd ∧ ∀ r₁ x r₂, r = r₁ ++ x :: r₂ →
        x ∈ D.succ z (u₀ ++ r₁.map Prod.fst) (s₀ ++ r₁.map Prod.snd) := by
  constructor
  · intro h
    induction h with
    | @start u s h => exact ⟨u, s, [], h, by simp, by simp, fun r₁ x r₂ h ↦ by simp at h⟩
    | @next u s d v h hd ih =>
      obtain ⟨u₀, s₀, r, h0, rfl, rfl, hr⟩ := ih
      refine ⟨u₀, s₀, r ++ [(d, v)], h0, by simp [app], by simp, fun r₁ x r₂ he ↦ ?_⟩
      rcases r₂.eq_nil_or_concat with rfl | ⟨r₃, y, rfl⟩
      · obtain ⟨rfl, h2⟩ := List.append_inj' he rfl
        obtain rfl : (d, v) = x := by simpa using h2
        exact hd
      · rw [List.concat_eq_append, ← List.cons_append, ← List.append_assoc] at he
        exact hr r₁ x r₃ (List.append_inj' he rfl).1
  · rintro ⟨u₀, s₀, r, h0, rfl, rfl, hr⟩
    induction r using List.reverseRecOn with
    | nil => simpa using Kept.start h0
    | append_singleton r x ih =>
      have h1 := ih fun r₁ y r₂ he ↦ hr r₁ y (r₂ ++ [x]) (by simp [he])
      simpa [app] using h1.next (hr r x [] rfl)

namespace ArStage

variable {σ : ι → Stage} {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ}

/-- The kept nodes are arithmetical. -/
theorem ar_kept (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    (hB : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) :
    Ar 𝒜 fun p : ι × Str × List ℕ × List (List ℕ) ↦
      ((σ p.1).run B).Kept p.2.1 p.2.2.1 p.2.2.2 := by
  obtain ⟨X, hX, hXi⟩ : ∃ X : ι × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒜 X ∧
    ∀ i z u s, ((σ i).run B).St z u s ↔ X (i, z, u, s) := ⟨_, h.St, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCi⟩ : ∃ C : (ι × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) → Prop,
    Ar 𝒜 C ∧ ∀ i z u s c, ((σ i).run B).succ z u s = c ↔ C ((i, z, u, s), c) :=
      ⟨_, h.ar_succ h𝒜 hB, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Primrec fun r : List (ℕ × List ℕ) ↦ r.map Prod.fst :=
    Primrec.list_map .id (Primrec.fst.comp₂ Primrec₂.right)
  have h2 : Primrec fun r : List (ℕ × List ℕ) ↦ r.map Prod.snd :=
    Primrec.list_map .id (Primrec.snd.comp₂ Primrec₂.right)
  have : Ar 𝒜 fun p : ι × Str × List ℕ × List (List ℕ) ↦
      ∃ (u₀ : List ℕ) (s₀ : List (List ℕ)) (r : List (ℕ × List ℕ)), X (p.1, p.2.1, u₀, s₀) ∧
        p.2.2.1 = u₀ ++ r.map Prod.fst ∧ p.2.2.2 = s₀ ++ r.map Prod.snd ∧
          ∀ (r₁ : List (ℕ × List ℕ)) (x : ℕ × List ℕ) (r₂ : List (ℕ × List ℕ)),
            r = r₁ ++ x :: r₂ → ∃ c : List (ℕ × List ℕ),
              C ((p.1, p.2.1, u₀ ++ r₁.map Prod.fst, s₀ ++ r₁.map Prod.snd), c) ∧ x ∈ c := by
    arith h𝒜 [hX, hC, h1, h2, Primrec.list_cons]
  refine this.of_iff fun p ↦ ?_
  simp only [← hXi, ← hCi, exists_eq_left', Run.kept_iff]

/-- The strings which meet many new tests are arithmetical. -/
theorem ar_meets (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜) :
    Ar 𝒜 fun p : (ι × ℕ) × ℕ × Str ↦
      Meets (lbls (σ p.1.1).S) (σ p.1.1).rd p.2.1 p.1.2 p.2.2 := by
  obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
    ∀ i u m t, (σ i).rd u m t ↔ T (i, u, m, t) := ⟨_, h.ar_rd h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : (ι × ℕ × Str) × List ℕ ↦
      New (σ p.1.1).rd (bd p.1.2.1) (bd (p.1.2.1 + 1)) p.1.2.2 p.2 := by
    have : Ar 𝒜 fun p : (ι × ℕ × Str) × List ℕ ↦ ∃ m : ℕ, bd p.1.2.1 ≤ m ∧
        m < bd (p.1.2.1 + 1) ∧ ∃ t : Test, T (p.1.1, p.2, m, t) ∧
          ∃ r : Str, r ∈ t.1 ∧ r <+: p.1.2.2 := by arith h𝒜 [hT, primrec_bd]
    refine this.of_iff fun p ↦ ?_
    simp only [← hTi]
    exact Iff.rfl
  obtain ⟨M, hM, hMi⟩ : ∃ M : (ι × ℕ × Str) × (ℕ × ℕ × List ℕ) → Prop, Ar 𝒜 M ∧
      ∀ (i : ι) j z (g e : ℕ) u, (1 : ℝ) ≤ g * mass (lbls (σ i).S)
        (New (σ i).rd (bd j) (bd (j + 1)) z) e u ↔ M ((i, j, z), (g, e, u)) :=
    ⟨_, h.ar_mass h𝒜 (α := ι × ℕ × Str) (k := fun a ↦ a.1) .fst
      (G := fun a ↦ New (σ a.1).rd (bd a.2.1) (bd (a.2.1 + 1)) a.2.2) h1,
        fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨U, hU, hUi⟩ : ∃ U : List ℕ → Prop, Ar 𝒜 U ∧ ∀ u, Full u ↔ U u :=
    ⟨_, ar_full h𝒜, fun _ ↦ Iff.rfl⟩
  obtain ⟨g, hg, hgi⟩ : ∃ g : ℕ → ℕ, Primrec g ∧ ∀ i, g i = 2 * gro i :=
    ⟨_, Primrec.nat_mul.comp (.const 2) primrec_gro, fun _ ↦ rfl⟩
  have : Ar 𝒜 fun p : (ι × ℕ) × ℕ × Str ↦ ∃ u : List ℕ, U u ∧ u.length = p.1.2 ∧
      M ((p.1.1, p.1.2, p.2.2), (g p.1.2, p.2.1, u)) := by arith h𝒜 [hM, hU, hg]
  refine this.of_iff fun p ↦ ?_
  simp only [← hMi, ← hUi, hgi, Nat.cast_mul, Nat.cast_ofNat]
  exact Iff.rfl

/-- **The tests at the levels are arithmetical.** -/
theorem ar_isTst (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    (hB : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hF : Ar 𝒜 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset) :
    Ar 𝒜 fun p : (ι × ℕ) × Test ↦ Run.IsTst B F ((σ p.1.1).run B) p.1.2 p.2 := by
  classical
  obtain ⟨B', hB', hBi⟩ : ∃ B' : ℕ × ℕ × List ℕ → Prop, Ar 𝒜 B' ∧
    ∀ i n c, B i n (List.toFinset c) ↔ B' (i, n, c) := ⟨_, hB, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨F', hF', hFi⟩ : ∃ F' : ℕ × List ℕ × ℕ → Prop, Ar 𝒜 F' ∧
    ∀ i c v, v ∈ F i (List.toFinset c) ↔ F' (i, c, v) := ⟨_, hF, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : Primrec fun r : List (ℕ × List ℕ) ↦ r.map Prod.fst :=
    Primrec.list_map .id (Primrec.fst.comp₂ Primrec₂.right)
  obtain ⟨P, hP, hPi⟩ : ∃ P : ℕ × List (ℕ × List ℕ) × ℕ → Prop, Ar 𝒜 P ∧
      ∀ i c v, Run.Pts B F i c v ↔ P (i, c, v) := by
    refine ⟨fun p ↦ (∃ x : ℕ × List ℕ, x ∈ p.2.1 ∧ p.2.2 ∈ x.2) ∨ (¬ p.2.1 = [] ∧
      B' (p.1, 0, p.2.1.map Prod.fst) ∧ F' (p.1, p.2.1.map Prod.fst, p.2.2)),
        by arith h𝒜 [hB', hF', h1], fun i c v ↦ ?_⟩
    simp only [← hBi, ← hFi]
    exact Iff.rfl
  obtain ⟨X, hX, hXi⟩ : ∃ X : (ι × ℕ) × ℕ → Prop, Ar 𝒜 X ∧
    ∀ i j n, (σ i).ht j = n ↔ X ((i, j), n) := ⟨_, h.ar_ht h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hWi⟩ : ∃ W : (ι × ℕ) × ℕ → Prop, Ar 𝒜 W ∧
    ∀ i j n, (σ i).lv j = n ↔ W ((i, j), n) := ⟨_, h.ar_lv h𝒜, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨M, hM, hMi⟩ : ∃ M : (ι × ℕ) × ℕ × Str → Prop, Ar 𝒜 M ∧
    ∀ i j e z, Meets (lbls (σ i).S) (σ i).rd e j z ↔ M ((i, j), e, z) :=
      ⟨_, h.ar_meets h𝒜, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, hKi⟩ : ∃ K : ι × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒜 K ∧
    ∀ i z u s, ((σ i).run B).Kept z u s ↔ K (i, z, u, s) :=
      ⟨_, h.ar_kept h𝒜 hB, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCi⟩ : ∃ C : (ι × Str × List ℕ × List (List ℕ)) × List (ℕ × List ℕ) → Prop,
    Ar 𝒜 C ∧ ∀ i z u s c, ((σ i).run B).succ z u s = c ↔ C ((i, z, u, s), c) :=
      ⟨_, h.ar_succ h𝒜 hB, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, hYi⟩ : ∃ Y : (ι × ℕ) × Str → Prop, Ar 𝒜 Y ∧ ∀ i j z,
      (z.length = (σ i).ht (j + 1) ∧ Meets (lbls (σ i).S) (σ i).rd ((σ i).lv (j + 1)) j z) ↔
        Y ((i, j), z) := by
    refine ⟨fun p ↦ ∃ k e : ℕ, X ((p.1.1, p.1.2 + 1), k) ∧ W ((p.1.1, p.1.2 + 1), e) ∧
      p.2.length = k ∧ M (p.1, e, p.2), by arith h𝒜 [hX, hW, hM], fun i j z ↦ ?_⟩
    simp only [← hXi, ← hWi, ← hMi, exists_and_left, exists_eq_left']
  obtain ⟨Z, hZ, hZi⟩ : ∃ Z : (ι × ℕ) × ℕ × Str × ℕ → Prop, Ar 𝒜 Z ∧ ∀ i j q z v,
      (q = j ∧ z.length = (σ i).ht (j + 1) ∧ ∃ u s, u.length = j ∧ ((σ i).run B).Kept z u s ∧
        Run.Pts B F j (((σ i).run B).succ z u s) v) ↔ Z ((i, j), q, z, v) := by
    refine ⟨fun p ↦ p.2.1 = p.1.2 ∧ (∃ k : ℕ, X ((p.1.1, p.1.2 + 1), k) ∧ p.2.2.1.length = k) ∧
      ∃ (u : List ℕ) (s : List (List ℕ)), u.length = p.1.2 ∧ K (p.1.1, p.2.2.1, u, s) ∧
        ∃ c : List (ℕ × List ℕ), C ((p.1.1, p.2.2.1, u, s), c) ∧ P (p.1.2, c, p.2.2.2),
          by arith h𝒜 [hX, hK, hC, hP], fun i j q z v ↦ ?_⟩
    simp only [← hXi, ← hKi, ← hCi, ← hPi, exists_eq_left']
  have : Ar 𝒜 fun p : (ι × ℕ) × Test ↦
      (∀ z : Str, (z ∈ p.2.1 → Y (p.1, z)) ∧ (Y (p.1, z) → z ∈ p.2.1)) ∧
        ∀ (q : ℕ) (z : Str) (v : ℕ), ((q, z, v) ∈ p.2.2 → Z (p.1, q, z, v)) ∧
          (Z (p.1, q, z, v) → (q, z, v) ∈ p.2.2) := by arith h𝒜 [hY, hZ]
  refine this.of_iff fun ⟨⟨i, j⟩, t⟩ ↦ ?_
  simp only [← hYi, ← hZi, ← iff_def]
  exact Iff.rfl

/-- **The next stages are arithmetical.** -/
theorem step (h : ArStage 𝒜 σ) (h𝒜 : ArithClosed 𝒜)
    (hB : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) {k : β → ι} (hk : Primrec k)
    {S' : β → List ℕ → Prop} (hS : Ar 𝒜 fun p : β × List ℕ ↦ S' p.1 p.2)
    {D' : β → List ℕ → ℕ → Test → Prop}
    (hD : Ar 𝒜 fun p : β × List ℕ × ℕ × Test ↦ D' p.1 p.2.1 p.2.2.1 p.2.2.2)
    {L : β → ℕ} (hL : Primrec L) :
    ArStage 𝒜 fun b ↦ (σ (k b)).step B (S' b) (D' b) (L b) where
  S := hS
  dec := by
    obtain ⟨T, hT, hTi⟩ : ∃ T : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
      ∀ i u m t, (σ i).dec u m t ↔ T (i, u, m, t) := ⟨_, h.dec, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨T', hT', hTi'⟩ : ∃ T : β × List ℕ × ℕ × Test → Prop, Ar 𝒜 T ∧
      ∀ i u m t, D' i u m t ↔ T (i, u, m, t) := ⟨_, hD, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [Stage.step, hTi, hTi']
    arith h𝒜 [hT, hT', hk, hL, primrec_bd]
  l := by
    simp only [Stage.step]
    arith h𝒜 [hL]
  lv₀ := (h.ar_lv h𝒜).comp h𝒜 (f := fun p : β × ℕ ↦ ((k p.1, L p.1), p.2)) (by arith h𝒜 [hk, hL])
  ht₀ := (h.ar_ht h𝒜).comp h𝒜 (f := fun p : β × ℕ ↦ ((k p.1, L p.1), p.2)) (by arith h𝒜 [hk, hL])
  St := by
    obtain ⟨K, hK, hKi⟩ : ∃ K : ι × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒜 K ∧
      ∀ i z u s, ((σ i).run B).Kept z u s ↔ K (i, z, u, s) :=
        ⟨_, h.ar_kept h𝒜 hB, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [Stage.step, hKi]
    arith h𝒜 [hK, hk, hL]

end ArStage

end TopologyByExample.Forcing.MeasuredQSet
