import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_1

open Set Topology

namespace Engelking

universe u

/-- The family of products `∏ W_s` where `W_s` is taken from `B_s` for all but finitely many
indices `s`, and is the whole space `X_s` for the remaining ones. -/
private def pifam {S : Type u} {X : S → Type u} (B : ∀ s, Set (Set (X s))) :
    Set (Set (∀ s, X s)) :=
  {P | ∃ W : ∀ s, Set (X s), {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧
    P = Set.pi univ W}

/-- Counting: if `|S| ≤ m`, `m` is infinite and every `B_s` has cardinality at most `m`, then the
family `pifam B` has cardinality at most `m`. A member is determined by a finite set of indices
together with a choice of a basic set for each of them. -/
private theorem card_pifam_le {S : Type u} {X : S → Type u} {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m) (B : ∀ s, Set (Set (X s)))
    (hB : ∀ s, Cardinal.mk (B s) ≤ m) : Cardinal.mk (pifam B) ≤ m := by
  classical
  let F : (Σ I : Finset S, ∀ s : I, ↥(B (s : S))) → Set (∀ s, X s) := fun p =>
    Set.pi univ (fun s => if h : s ∈ p.1 then (p.2 ⟨s, h⟩).1 else univ)
  have hsub : pifam B ⊆ Set.range F := by
    rintro P ⟨W, hfin, hW, rfl⟩
    refine ⟨⟨hfin.toFinset, fun s => ⟨W s.1, hW s.1 ((hfin.mem_toFinset).1 s.2)⟩⟩, ?_⟩
    show Set.pi univ _ = Set.pi univ W
    congr 1
    funext s
    by_cases h : s ∈ hfin.toFinset
    · simp [h]
    · have hWs : W s = univ := by
        by_contra hne
        exact h ((hfin.mem_toFinset).2 hne)
      simp [h, hWs]
  have hFS : Cardinal.mk (Finset S) ≤ m := by
    rcases finite_or_infinite S with hfin | hinf
    · exact (Cardinal.mk_le_aleph0).trans hm
    · rw [Cardinal.mk_finset_of_infinite]
      exact hS
  have hT : Cardinal.mk (Σ I : Finset S, ∀ s : I, ↥(B (s : S))) ≤ m := by
    rw [Cardinal.mk_sigma]
    calc Cardinal.sum (fun I : Finset S => Cardinal.mk (∀ s : I, ↥(B (s : S))))
        ≤ Cardinal.sum (fun _ : Finset S => m) := by
          apply Cardinal.sum_le_sum
          intro I
          rw [Cardinal.mk_pi]
          calc Cardinal.prod (fun s : I => Cardinal.mk ↥(B (s : S)))
              ≤ Cardinal.prod (fun _ : I => m) :=
                Cardinal.prod_le_prod _ _ (fun s => hB (s : S))
            _ = m ^ Cardinal.mk I := Cardinal.prod_const' _ _
            _ ≤ m := by
              rw [Cardinal.mk_fintype]
              exact Cardinal.power_nat_le hm
      _ = Cardinal.mk (Finset S) * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans hT)

/-- The family `pifam B` is a local base at `x` as soon as each `B_s` is a local base at `x_s`. -/
private theorem isBaseAt_pifam {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {x : ∀ s, X s} {B : ∀ s, Set (Set (X s))} (hB : ∀ s, IsBaseAt (x s) (B s)) :
    IsBaseAt x (pifam B) := by
  classical
  refine ⟨?_, ?_⟩
  · rintro _ ⟨W, hfin, hW, rfl⟩
    have hWo : ∀ s, IsOpen (W s) := fun s => by
      by_cases h : W s = univ
      · rw [h]
        exact isOpen_univ
      · exact ((hB s).1 (W s) (hW s h)).1
    have hWx : ∀ s, x s ∈ W s := fun s => by
      by_cases h : W s = univ
      · rw [h]
        exact mem_univ _
      · exact ((hB s).1 (W s) (hW s h)).2
    refine ⟨?_, fun s _ => hWx s⟩
    have heq : Set.pi univ W = Set.pi {s | W s ≠ univ} W := by
      ext y
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_ofPred_eq]
      constructor
      · intro h s _
        exact h s
      · intro h s
        by_cases hs : W s = univ
        · rw [hs]
          trivial
        · exact h s hs
    rw [heq]
    exact isOpen_set_pi hfin fun s _ => hWo s
  · intro V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hVo x hxV
    have hb : ∀ s : S, s ∈ I → ∃ b ∈ B s, x s ∈ b ∧ b ⊆ u s := fun s hs =>
      (hB s).2 (u s) ⟨(hu s hs).1, (hu s hs).2⟩
    choose! b hbB hxb hbu using hb
    let W : ∀ s, Set (X s) := fun s => if s ∈ I then b s else univ
    have hWI : ∀ s ∈ I, W s = b s := fun s hs => by simp [W, hs]
    have hWn : ∀ s, s ∉ I → W s = univ := fun s hs => by simp [W, hs]
    refine ⟨Set.pi univ W, ⟨W, ?_, ?_, rfl⟩, ?_, ?_⟩
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      exact absurd (hWn s hsI) hs
    · intro s hs
      by_cases hsI : s ∈ I
      · rw [hWI s hsI]
        exact hbB s hsI
      · exact absurd (hWn s hsI) hs
    · rw [Set.mem_pi]
      intro i _
      by_cases hi : i ∈ I
      · rw [hWI i hi]
        exact hxb i hi
      · rw [hWn i hi]
        exact mem_univ _
    · intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hyi := hy i (mem_univ i)
      rw [hWI i hi] at hyi
      exact hbu i hi hyi

/-- Engelking 2.3.13. The weight of a Cartesian product of at most `m` spaces, each of weight at
most `m`, is at most `m`, where `m` is an infinite cardinal. -/
theorem weight_pi_le_of_forall_weight_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, weight (X s) ≤ m) (hS : Cardinal.mk S ≤ m) :
    weight (∀ s, X s) ≤ m := by
  choose B hBase hBm using fun s => weight_le_iff.1 (hX s)
  have hsub : {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
      {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} ⊆
      pifam B := by
    rintro P ⟨W, _, h1, h2, h3⟩
    exact ⟨W, h1, h2, h3⟩
  calc weight (∀ s, X s)
      ≤ Cardinal.mk {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
          {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} :=
        weight_le_mk (isBase_pi_of_factorBases B hBase)
    _ ≤ Cardinal.mk (pifam B) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ m := card_pifam_le hm hS B hBm

/-- Engelking 2.3.13. The character of a Cartesian product of at most `m` spaces, each of
character at most `m`, is at most `m`, where `m` is an infinite cardinal. -/
theorem character_pi_le_of_forall_character_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, character (X s) ≤ m) (hS : Cardinal.mk S ≤ m) :
    character (∀ s, X s) ≤ m := by
  have hloc : ∀ (s : S) (y : X s), ∃ B : Set (Set (X s)), IsBaseAt y B ∧ Cardinal.mk B ≤ m :=
    fun s y => charAt_le_iff.1 (character_le_iff.1 (hX s) y)
  choose! B hBase hBm using hloc
  rw [character_le_iff]
  intro x
  exact charAt_le_iff.2 ⟨pifam (fun s => B s (x s)), isBaseAt_pifam (fun s => hBase s (x s)),
    card_pifam_le hm hS (fun s => B s (x s)) (fun s => hBm s (x s))⟩

end Engelking
