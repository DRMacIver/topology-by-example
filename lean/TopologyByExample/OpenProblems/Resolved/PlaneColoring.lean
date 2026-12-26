/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.MetricSpace.Polish

/-!
# A matrix colouring of pairs of countable ordinals under the Continuum Hypothesis

Under the Continuum Hypothesis there is a colouring of the pairs of countable ordinals by natural
numbers such that every prescribed finite matrix of colours occurs between two members of every
unbounded family of finite tuples. The colouring is built by recursion: all sequences of pairwise
disjoint tuples are listed in type `ω₁`, and the colours `c(·, β)` are chosen generically for the
countably many sequences listed before `β`. Each step is an application of the Baire category
theorem in a countable power of `ℕ`.

This is the countable analogue of the colouring on `ω₂` of S. Shelah, *Colouring and
non-productivity of ℵ₂-c.c.*

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PlaneColoring

/-- On unbounded families of tuples every prescribed finite matrix occurs between two tuples whose
indices and coordinates are in increasing blocks. -/
@[expose] def MatrixColor (c : OmegaOne → OmegaOne → ℕ) : Prop :=
  ∀ (k : ℕ) (S : Set OmegaOne) (a : OmegaOne → Fin k → OmegaOne),
    (∀ ξ, ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i) →
    (∀ α ∈ S, Function.Injective (a α)) → ∀ H : Fin k → Fin k → ℕ,
    ∃ α ∈ S, ∃ β ∈ S, α < β ∧ (∀ i j, a α i < a β j) ∧
      ∀ i j, c (a α i) (a β j) = H i j

/-- A sequence of `k`-tuples without repetitions, also between different tuples. -/
private def Disj {k : ℕ} (s : ℕ → Fin k → OmegaOne) : Prop :=
  Function.Injective fun p : ℕ × Fin k ↦ s p.1 p.2

/-- One function meets countably many requirements, each infinitely often. -/
private theorem generic {J : Type} [Countable J] (k : J → ℕ) (s : ∀ j, ℕ → Fin (k j) → OmegaOne)
    (A : J → Set ℕ) (h : ∀ j, Fin (k j) → ℕ) :
    ∃ g : OmegaOne → ℕ, ∀ j, Disj (s j) → (A j).Infinite →
      {n | n ∈ A j ∧ ∀ i, g (s j n i) = h j i}.Infinite := by
  classical
  let C : Set OmegaOne := ⋃ j, range fun p : ℕ × Fin (k j) ↦ s j p.1 p.2
  have hC : C.Countable := countable_iUnion fun j ↦ countable_range _
  have : Countable C := hC.to_subtype
  have hm (j n i) : s j n i ∈ C := mem_iUnion.2 ⟨j, (n, i), rfl⟩
  let G (p : J × ℕ) : Set (C → ℕ) :=
    {g | Disj (s p.1) → (A p.1).Infinite → ∃ n ≥ p.2, n ∈ A p.1 ∧
      ∀ i, g ⟨s p.1 n i, hm _ _ _⟩ = h p.1 i}
  have hd : Dense (⋂ p, G p) := by
    refine dense_iInter_of_isOpen (fun p ↦ ?_) fun p ↦ ?_
    · by_cases hp : Disj (s p.1) ∧ (A p.1).Infinite
      · have : G p = ⋃ n ∈ {n | n ≥ p.2 ∧ n ∈ A p.1},
            ⋂ i, (fun g : C → ℕ ↦ g ⟨s p.1 n i, hm _ _ _⟩) ⁻¹' {h p.1 i} := by
          ext g
          simp only [G, hp.1, hp.2, forall_const, mem_ofPred_eq, mem_iUnion, mem_iInter,
            mem_preimage, mem_singleton_iff, exists_prop, and_assoc]
        rw [this]
        exact isOpen_biUnion fun n _ ↦ isOpen_iInter_of_finite fun i ↦
          (isOpen_discrete _).preimage (continuous_apply _)
      · have : G p = Set.univ := eq_univ_of_forall fun g h1 h2 ↦ (hp ⟨h1, h2⟩).elim
        rw [this]
        exact isOpen_univ
    · refine dense_iff_inter_open.2 fun O hO ⟨g, hg⟩ ↦ ?_
      obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hO g hg
      by_cases hp : Disj (s p.1) ∧ (A p.1).Infinite
      · have hbad : {n | ∃ i, (⟨s p.1 n i, hm _ _ _⟩ : C) ∈ F}.Finite := by
          have h1 : ((fun q : ℕ × Fin (k p.1) ↦ (⟨s p.1 q.1 q.2, hm _ _ _⟩ : C)) ⁻¹'
              (F : Set C)).Finite :=
            F.finite_toSet.preimage fun x _ y _ hxy ↦ hp.1 (congrArg Subtype.val hxy)
          refine (h1.image Prod.fst).subset ?_
          rintro n ⟨i, hi⟩
          exact ⟨(n, i), hi, rfl⟩
        obtain ⟨n, hnA, hn⟩ := (hp.2.sdiff (hbad.union (finite_lt_nat p.2))).nonempty
        have hn1 : ∀ i, (⟨s p.1 n i, hm _ _ _⟩ : C) ∉ F := fun i hi ↦ hn (Or.inl ⟨i, hi⟩)
        have hn2 : p.2 ≤ n := not_lt.1 fun h ↦ hn (Or.inr h)
        let g' : C → ℕ := fun x ↦ if hx : ∃ i, s p.1 n i = x.val then h p.1 hx.choose else g x
        refine ⟨g', hF ?_, fun _ _ ↦ ⟨n, hn2, hnA, fun i ↦ ?_⟩⟩
        · intro x hx
          have : ¬ ∃ i, s p.1 n i = x.val := by
            rintro ⟨i, hi⟩
            exact hn1 i (by rwa [show (⟨s p.1 n i, hm _ _ _⟩ : C) = x from Subtype.ext hi])
          simp only [g', this, dite_eq_right, not_false_eq_true]
          exact (hu x hx).2
        · have hx : ∃ i', s p.1 n i' = s p.1 n i := ⟨i, rfl⟩
          have : hx.choose = i :=
            congrArg Prod.snd (hp.1 (a₁ := (n, _)) (a₂ := (n, i)) hx.choose_spec)
          simp only [g', hx, dite_eq_left]
          rw [this]
      · exact ⟨g, hg, fun h1 h2 ↦ (hp ⟨h1, h2⟩).elim⟩
  obtain ⟨g, hg⟩ := hd.nonempty
  refine ⟨fun x ↦ if hx : x ∈ C then g ⟨x, hx⟩ else 0, fun j h1 h2 ↦ ?_⟩
  refine infinite_of_forall_exists_gt fun t ↦ ?_
  obtain ⟨n, hn, hA, he⟩ := mem_iInter.1 hg (j, t + 1) h1 h2
  exact ⟨n, ⟨hA, fun i ↦ by simpa only [hm, dite_eq_left] using he i⟩, hn⟩

/-- The members of a sequence of tuples meeting a finite list of requirements. -/
private def Meets (d : OmegaOne → OmegaOne → ℕ) {k : ℕ} (s : ℕ → Fin k → OmegaOne)
    (L : List (OmegaOne × (Fin k → ℕ))) : Set ℕ :=
  {n | ∀ p ∈ L, ∀ i, d p.1 (s n i) = p.2 i}

private theorem exists_columns (e : OmegaOne → Σ k, ℕ → Fin k → OmegaOne) :
    ∃ d : OmegaOne → OmegaOne → ℕ, ∀ β, ∀ ξ < β, Disj (e ξ).2 →
      ∀ L : List (OmegaOne × (Fin (e ξ).1 → ℕ)), (∀ p ∈ L, p.1 < β) →
        (Meets d (e ξ).2 L).Infinite → ∀ h : Fin (e ξ).1 → ℕ,
        (Meets d (e ξ).2 ((β, h) :: L)).Infinite := by
  classical
  have step (β : OmegaOne) (prev : ∀ b, b < β → OmegaOne → ℕ) : ∃ g : OmegaOne → ℕ,
      ∀ ξ < β, Disj (e ξ).2 → ∀ (L : List (Iio β × (Fin (e ξ).1 → ℕ))) (h : Fin (e ξ).1 → ℕ),
        {n | ∀ p ∈ L, ∀ i, prev p.1.val p.1.property ((e ξ).2 n i) = p.2 i}.Infinite →
        {n | (∀ p ∈ L, ∀ i, prev p.1.val p.1.property ((e ξ).2 n i) = p.2 i) ∧
          ∀ i, g ((e ξ).2 n i) = h i}.Infinite := by
    have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
    obtain ⟨g, hg⟩ := generic
      (J := Σ ξ : Iio β, List (Iio β × (Fin (e ξ.val).1 → ℕ)) × (Fin (e ξ.val).1 → ℕ))
      (fun j ↦ (e j.1.val).1) (fun j ↦ (e j.1.val).2)
      (fun j ↦ {n | ∀ p ∈ j.2.1, ∀ i, prev p.1.val p.1.property ((e j.1.val).2 n i) = p.2 i})
      (fun j ↦ j.2.2)
    exact ⟨g, fun ξ hξ hd L h hL ↦ hg ⟨⟨ξ, hξ⟩, L, h⟩ hd hL⟩
  choose st hst using step
  let d : OmegaOne → OmegaOne → ℕ := wellFounded_lt.fix st
  have hd (β) : d β = st β fun b _ ↦ d b := wellFounded_lt.fix_eq st β
  refine ⟨d, fun β ξ hξ hs L hL hi h ↦ ?_⟩
  let L' : List (Iio β × (Fin (e ξ).1 → ℕ)) :=
    L.attach.map fun p ↦ (⟨p.val.1, hL _ p.property⟩, p.val.2)
  have hL' (n : ℕ) : (∀ p ∈ L', ∀ i, d p.1.val ((e ξ).2 n i) = p.2 i) ↔ n ∈ Meets d (e ξ).2 L := by
    simp only [L', List.mem_map, List.mem_attach, true_and, Meets, mem_ofPred_eq]
    constructor
    · intro H p hp
      exact H _ ⟨⟨p, hp⟩, rfl⟩
    · rintro H _ ⟨p, rfl⟩
      exact H _ p.property
  have key := hst β (fun b _ ↦ d b) ξ hξ hs L' h (hi.mono fun n hn ↦ (hL' n).2 hn)
  refine key.mono ?_
  rintro n ⟨h1, h2⟩ p hp
  rcases List.mem_cons.1 hp with rfl | hp
  · rw [hd]
    exact h2
  · exact (hL' n).1 h1 p hp

private theorem exists_listing (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ e : OmegaOne → Σ k, ℕ → Fin k → OmegaOne, Function.Surjective e := by
  have h1 : #OmegaOne = 𝔠 := by
    rw [hCH, OmegaOne, mk_toType, Ordinal.card_omega]
  have h2 : #(Σ k, ℕ → Fin k → OmegaOne) ≤ #OmegaOne := by
    have h3 (k : ℕ) : #(ℕ → Fin k → OmegaOne) ≤ 𝔠 := by
      have : #(ℕ × Fin k → OmegaOne) ≤ 𝔠 := by
        rw [mk_pi, prod_const, lift_id, lift_id, h1]
        refine (power_le_power_left continuum_ne_zero (mk_le_aleph0 (α := ℕ × Fin k))).trans_eq ?_
        exact continuum_power_aleph0
      exact (mk_congr (Equiv.curry ℕ (Fin k) OmegaOne)).symm.le.trans this
    rw [h1, mk_sigma]
    refine (sum_le_mk_mul_iSup _).trans ?_
    rw [mk_nat]
    exact (mul_le_mul_right (ciSup_le' h3) _).trans_eq aleph0_mul_continuum
  obtain ⟨f⟩ := (Cardinal.le_def _ _).1 h2
  have : Nonempty (Σ k, ℕ → Fin k → OmegaOne) := ⟨⟨0, fun _ i ↦ i.elim0⟩⟩
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

/-- Under the Continuum Hypothesis there is a matrix colouring on `ω₁`. -/
theorem exists_matrixColor (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ c, MatrixColor c := by
  classical
  obtain ⟨e, he⟩ := exists_listing hCH
  obtain ⟨d, hd⟩ := exists_columns e
  refine ⟨fun α β ↦ d β α, fun k S a high inj H ↦ ?_⟩
  choose f hfS hf hfa using high
  -- a sequence of tuples in increasing blocks
  have hnext (α : OmegaOne) : ∃ ξ, α ≤ ξ ∧ ∀ i, a α i ≤ ξ := by
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable ((countable_range (a α)).insert α)
    exact ⟨m, hm (mem_insert _ _), fun i ↦ hm (mem_insert_of_mem _ (mem_range_self i))⟩
  choose nx hnx hnxa using hnext
  let α : ℕ → OmegaOne := fun n ↦ Nat.rec (f ⊥) (fun _ x ↦ f (nx x)) n
  have hαs (n) : α (n + 1) = f (nx (α n)) := rfl
  have hαS (n) : α n ∈ S := by
    cases n
    · exact hfS _
    · exact hfS _
  let t : ℕ → OmegaOne := fun n ↦ nx (α n)
  have htm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦
    (hf (nx (α n))).trans_le ((hαs n).ge.trans (hnx _))
  have hlow {m n : ℕ} (h : m < n) (i : Fin k) : t m < a (α n) i := by
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
    rw [hαs]
    exact (htm.monotone (Nat.lt_succ_iff.1 h)).trans_lt (hfa _ i)
  have hdis : Disj fun n ↦ a (α n) := by
    rintro ⟨m, i⟩ ⟨n, j⟩ h
    have h : a (α m) i = a (α n) j := h
    rcases lt_trichotomy m n with hmn | rfl | hmn
    · exact absurd h ((hnxa _ i).trans_lt (hlow hmn j)).ne
    · rw [inj _ (hαS m) h]
    · exact absurd h.symm ((hnxa _ j).trans_lt (hlow hmn i)).ne
  obtain ⟨ξ, hξ⟩ := he ⟨k, fun n ↦ a (α n)⟩
  obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable ((countable_range t).insert ξ)
  have hξm : ξ ≤ m := hm (mem_insert _ _)
  have htm' (n) : t n ≤ m := hm (mem_insert_of_mem _ (mem_range_self n))
  let β := f m
  have key (T : Finset (Fin k)) :
      {n | ∀ j ∈ T, ∀ i, d (a β j) (a (α n) i) = H i j}.Infinite := by
    refine Finset.induction_on_max_value (a β) T ?_ fun j T hj hle ih ↦ ?_
    · simpa only [Finset.notMem_empty, false_implies, implies_true, ofPred_true] using
        infinite_univ
    · have hcol : ∀ (q : Σ k, ℕ → Fin k → OmegaOne), q = ⟨k, fun n ↦ a (α n)⟩ → e ξ = q →
          ∀ L : List (OmegaOne × (Fin k → ℕ)), (∀ p ∈ L, p.1 < a β j) →
          (Meets d (fun n ↦ a (α n)) L).Infinite → ∀ h : Fin k → ℕ,
          (Meets d (fun n ↦ a (α n)) ((a β j, h) :: L)).Infinite := by
        rintro _ rfl hq
        have := hd (a β j) ξ (hξm.trans_lt (hfa m j))
        rw [hq] at this
        exact this hdis
      have := hcol _ rfl hξ (T.toList.map fun l ↦ (a β l, fun i ↦ H i l)) ?_ ?_ fun i ↦ H i j
      · refine this.mono fun n hn l hl i ↦ ?_
        rcases Finset.mem_insert.1 hl with rfl | hl
        · exact hn _ List.mem_cons_self i
        · exact hn _ (List.mem_cons_of_mem _
            (List.mem_map.2 ⟨l, Finset.mem_toList.2 hl, rfl⟩)) i
      · intro p hp
        obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hp
        have hl := Finset.mem_toList.1 hl
        exact (hle l hl).lt_of_ne fun h ↦ hj (inj _ (hfS m) h ▸ hl)
      · refine ih.mono fun n hn p hp i ↦ ?_
        obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hp
        exact hn l (Finset.mem_toList.1 hl) i
  obtain ⟨n, hn⟩ := (key Finset.univ).nonempty
  refine ⟨α n, hαS n, β, hfS m, ((hnx _).trans (htm' n)).trans_lt (hf m), fun i j ↦ ?_,
    fun i j ↦ hn j (Finset.mem_univ j) i⟩
  exact ((hnxa _ i).trans (htm' n)).trans_lt (hfa m j)

end TopologyByExample.OpenProblems.Resolved.PlaneColoring

end
