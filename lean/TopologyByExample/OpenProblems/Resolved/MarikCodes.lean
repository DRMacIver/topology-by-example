/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Codes, lists of pairs and free colourings

This file has the combinatorial ingredients of a Dowker space on `𝔠 × ω`.

* A set `J` of size `2 ^ 𝔠` enumerates all sets of columns. Every column `α` assigns to every
  `j : J` a value, which is a partial function on the levels together with a finite sequence of
  bits. Every assignment on a countable subset of `J` is realized by many columns, but a column
  gives a nontrivial value to only countably many singletons.
* The set `J` is well ordered in such a way that `𝔠` many elements are never cofinal, and all pairs
  of subsets of `𝔠 × ω` are listed cofinally often.
* If a countable set `G α` is given for every column `α`, then the columns can be coloured with
  `ω₁ × ω` in such a way that `β ∈ G α` implies that `α` and `β` have different colours.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MarikSpace

/-- The columns. -/
abbrev Pt : Type := ℕ → Bool

/-- The values: a partial function on the levels and a finite sequence of bits. -/
abbrev Val : Type := (ℕ → Option Bool) × List Bool

/-- A code: countably many columns, countably many traces, and their values. -/
abbrev Code : Type := (ℕ → Pt) × (ℕ → Pt × Set ℕ) × (ℕ → Val)

open Classical in
/-- The element of a singleton. -/
noncomputable def mark (B : Set Pt) : Pt := if h : ∃ β, B = {β} then h.choose else fun _ => false

theorem mark_singleton (β : Pt) : mark {β} = β := by
  have h : ∃ β', ({β} : Set Pt) = {β'} := ⟨β, rfl⟩
  rw [mark, dite_eq_left h]
  exact (singleton_injective h.choose_spec).symm

open Classical in
/-- The value assigned by a code to a set of columns. -/
noncomputable def cval (c : Code) (B : Set Pt) : Val :=
  if h : ∃ i, c.2.1 i = (mark B, c.1 ⁻¹' B) then c.2.2 h.choose else (fun _ => none, [])

private theorem exists_code {𝒜 : Set (Set Pt)} (h𝒜 : 𝒜.Countable) (f : Set Pt → Val) :
    ∃ c, ∀ B ∈ 𝒜, cval c B = f B := by
  rcases 𝒜.eq_empty_or_nonempty with rfl | hne
  · exact ⟨(fun _ _ => false, fun _ => (fun _ => false, ∅), fun _ => (fun _ => none, [])),
      fun B hB => hB.elim⟩
  obtain ⟨A, rfl⟩ := h𝒜.exists_eq_range hne
  have hsep (p : ℕ × ℕ) : ∃ x : Pt, A p.1 ≠ A p.2 → ¬ (x ∈ A p.1 ↔ x ∈ A p.2) := by
    by_cases h : A p.1 = A p.2
    · exact ⟨fun _ => false, fun h' => (h' h).elim⟩
    · by_contra! hx
      exact h (Set.ext fun x => (hx x).2)
  choose x hx using hsep
  refine ⟨(fun n => x n.unpair, fun i => (mark (A i), (fun n => x n.unpair) ⁻¹' A i),
    fun i => f (A i)), ?_⟩
  rintro _ ⟨i, rfl⟩
  have h : ∃ j, (mark (A j), (fun n : ℕ => x n.unpair) ⁻¹' A j) =
    (mark (A i), (fun n : ℕ => x n.unpair) ⁻¹' A i) := ⟨i, rfl⟩
  have h1 : A h.choose = A i := by
    by_contra hne
    refine hx (h.choose, i) hne ?_
    have := Set.ext_iff.mp (congrArg Prod.snd h.choose_spec) (Nat.pair h.choose i)
    simpa only [mem_preimage, Nat.unpair_pair] using this
  rw [cval, dite_eq_left h]
  exact congrArg f h1

private theorem countable_cval (c : Code) : {β : Pt | (cval c {β}).2 ≠ []}.Countable := by
  refine (countable_range fun i => (c.2.1 i).1).mono fun β hβ => ?_
  by_cases h : ∃ i, c.2.1 i = (mark {β}, c.1 ⁻¹' {β})
  · obtain ⟨i, hi⟩ := h
    exact ⟨i, by simp only [hi, mark_singleton]⟩
  · rw [mem_ofPred_eq, cval, dite_eq_right h] at hβ
    exact (hβ rfl).elim

private theorem mk_le : #(Code × Pt) ≤ #Pt := by
  have h1 : #Pt = Cardinal.continuum := by simp
  have h2 : #(ℕ → Pt) = Cardinal.continuum := by simp
  have h3 : #(ℕ → Pt × Set ℕ) = Cardinal.continuum := by simp
  have h4 : #(ℕ → Option Bool) = Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_nat]
    refine Cardinal.power_aleph0_of_le_continuum ?_ ?_
    · exact (by exact_mod_cast (by norm_num : 2 ≤ 3) : (2 : Cardinal.{0}) ≤ 3).trans
        (by rw [Cardinal.mk_option, Cardinal.mk_bool]; norm_num)
    · exact (Cardinal.mk_le_aleph0).trans Cardinal.aleph0_le_continuum
  have h5 : #(ℕ → Val) = Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_prod, h4]
    simp
  rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_prod, h2, h3, h5, h1]
  simp

private theorem exists_columns :
    ∃ g : Pt → Code, ∀ c, ∀ E : Set Pt, E.Countable → ∃ α ∉ E, g α = c := by
  obtain ⟨j⟩ := mk_le
  have : Nonempty (Code × Pt) := by
    obtain ⟨c, -⟩ := exists_code (𝒜 := ∅) countable_empty fun _ => (fun _ => none, [])
    exact ⟨(c, fun _ => false)⟩
  have hs : Function.Surjective (Function.invFun j) := Function.invFun_surjective j.injective
  refine ⟨fun d => (Function.invFun j d).1, fun c E hE => ?_⟩
  have : Uncountable Pt := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.aleph0_lt_continuum
  by_contra! hc
  refine not_countable_univ (α := Pt) ((hE.image fun d => (Function.invFun j d).2).mono ?_)
  rintro x -
  obtain ⟨d, hd⟩ := hs (c, x)
  refine ⟨d, ?_, congrArg Prod.snd hd⟩
  by_contra hdE
  exact hc d hdE (congrArg Prod.fst hd)

/-- The combinatorial data for the construction. -/
structure Frame (J : Type) [LinearOrder J] where
  /-- The set of columns with a given index. -/
  toSet : J → Set Pt
  surj : ∀ B : Set Pt, ∃ j, toSet j = B
  /-- The value that a column assigns to an index. -/
  val : Pt → J → Val
  exists_val : ∀ Ξ : Set J, Ξ.Countable → ∀ E : Set Pt, E.Countable → ∀ f : J → Val,
    ∃ α ∉ E, ∀ j ∈ Ξ, val α j = f j
  countable_val : ∀ α, {β : Pt | ∃ j, toSet j = {β} ∧ (val α j).2 ≠ []}.Countable
  /-- The list of all pairs of subsets of the space. -/
  pair : J → Set (Pt × ℕ) × Set (Pt × ℕ)
  exists_pair : ∀ (f : Pt × ℕ → J) p, ∃ j, (∀ x, f x < j) ∧ pair j = p

private theorem mk_space : #(Pt × ℕ) = Cardinal.continuum := by simp

/-- The combinatorial data exist. -/
theorem exists_frame : ∃ (J : Type) (_ : LinearOrder J) (_ : WellFoundedLT J),
    Nonempty (Frame J) := by
  let c : Cardinal.{0} := 2 ^ Cardinal.continuum
  have hc : Cardinal.continuum < c := Cardinal.cantor _
  have hc0 : Cardinal.aleph0 ≤ c := Cardinal.aleph0_le_continuum.trans hc.le
  let J := c.ord.ToType
  have hJ : #J = c := by simp [J]
  have h1 : #(Set Pt) = c := by simp [c]
  have h2 : #(Set (Pt × ℕ) × Set (Pt × ℕ)) = c := by
    rw [Cardinal.mk_prod, Cardinal.mk_set, mk_space, Cardinal.lift_id]
    exact Cardinal.mul_eq_self hc0
  obtain ⟨e⟩ : Nonempty (J ≃ Set Pt) := Cardinal.eq.mp (hJ.trans h1.symm)
  obtain ⟨p⟩ : Nonempty (J ≃ J × (Set (Pt × ℕ) × Set (Pt × ℕ))) := by
    refine Cardinal.eq.mp ?_
    rw [Cardinal.mk_prod, h2, hJ, Cardinal.lift_id]
    exact (Cardinal.mul_eq_self hc0).symm
  obtain ⟨g, hg⟩ := exists_columns
  refine ⟨J, inferInstance, inferInstance, ⟨⟨e, e.surjective, fun α j => cval (g α) (e j), ?_, ?_,
    fun j => (p j).2, ?_⟩⟩⟩
  · intro Ξ hΞ E hE f
    obtain ⟨c, hc⟩ := exists_code (hΞ.image e) (f ∘ e.symm)
    obtain ⟨α, hα, rfl⟩ := hg c E hE
    refine ⟨α, hα, fun j hj => ?_⟩
    rw [hc _ (mem_image_of_mem e hj)]
    simp
  · intro α
    refine (countable_cval (g α)).mono ?_
    rintro β ⟨j, hj, h⟩
    rwa [hj] at h
  · intro f q
    by_contra! h
    have h3 : range (fun j => p.symm (j, q)) ⊆ ⋃ x, Iic (f x) := by
      rintro _ ⟨j, rfl⟩
      by_contra hj
      simp only [mem_iUnion, mem_Iic, not_exists, not_le] at hj
      exact h _ hj (by simp)
    have h4 : c ≤ #(⋃ x, Iic (f x)) := by
      refine le_trans ?_ (Cardinal.mk_le_mk_of_subset h3)
      rw [Cardinal.mk_range_eq _ fun a b hab => ?_, hJ]
      simpa using hab
    refine absurd (h4.trans Cardinal.mk_iUnion_le_sum_mk) (not_le.mpr ?_)
    have h5 : c = Cardinal.prod fun _ : Pt × ℕ => c := by
      rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, mk_space, ← Cardinal.power_mul]
      simp [c]
    refine lt_of_lt_of_eq (Cardinal.sum_lt_prod _ (fun _ => c) fun x => ?_) h5.symm
    rw [← insert_Iio]
    refine (Cardinal.mk_insert_le).trans_lt ?_
    exact Cardinal.add_lt_of_lt hc0 ((Cardinal.mk_Iio_lt _ (by rw [hJ]; simp [J])).trans_eq hJ)
      (Cardinal.one_lt_aleph0.trans_le hc0)

/-! ### Free colourings -/

private theorem exists_closure {T : Type} {G : T → Set T} (hG : ∀ a, (G a).Countable) (a : T) :
    ∃ D : Set T, D.Countable ∧ a ∈ D ∧ ∀ b ∈ D, G b ⊆ D := by
  let D (n : ℕ) : Set T := Nat.rec {a} (fun _ S => ⋃ b ∈ S, G b) n
  have hD (n : ℕ) : (D n).Countable := by
    induction n with
    | zero => exact countable_singleton a
    | succ n ih => exact ih.biUnion fun b _ => hG b
  refine ⟨⋃ n, D n, countable_iUnion hD, mem_iUnion.mpr ⟨0, rfl⟩, fun b hb x hx => ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hb
  exact mem_iUnion.mpr ⟨n + 1, mem_biUnion hn hx⟩

/-- A colouring with `ω₁ × ω` such that a point has a colour different from that of the other
points of a countable set given with it. -/
theorem exists_colouring {T : Type} {G : T → Set T} (hG : ∀ a, (G a).Countable) :
    ∃ (c : T → OmegaOne) (n : T → ℕ), ∀ a, ∀ b ∈ G a, b ≠ a → c b = c a → n b ≠ n a := by
  classical
  choose D hD haD hDG using exists_closure hG
  obtain ⟨_, hwf⟩ := exists_wellFoundedLT T
  have hh (a : T) : ∃ b, a ∈ D b ∧ ∀ b', a ∈ D b' → b ≤ b' := by
    have hne : {b | a ∈ D b}.Nonempty := ⟨a, haD a⟩
    exact ⟨hwf.min _ hne, hwf.min_mem _ hne, fun b' hb' => not_lt.mp
      (hwf.not_lt_min {b | a ∈ D b} hb')⟩
  choose h hh1 hh2 using hh
  have hpick (S : Set OmegaOne) (hS : S.Countable) : ∃ x, x ∉ S := by
    by_contra! hx
    exact not_countable_univ (hS.mono fun x _ => hx x)
  let F (a : T) (r : (b : T) → b < a → OmegaOne) : OmegaOne :=
    (hpick ((fun b => if hb : h b < a then r (h b) hb else ⊥) '' D a) ((hD a).image _)).choose
  let d : T → OmegaOne := hwf.fix F
  have hd (a b : T) (hb : b ∈ D a) (hba : h b < a) : d (h b) ≠ d a := by
    intro heq
    have h1 : d a = F a fun b _ => d b := hwf.fix_eq F a
    refine (hpick ((fun b => if hb : h b < a then d (h b) else ⊥) '' D a)
      ((hD a).image _)).choose_spec ⟨b, hb, ?_⟩
    simp only [dite_eq_ite, ite_eq_left hba]
    rw [heq, h1]
  have hi (a : T) : ∃ f : T → ℕ, InjOn f (D a) := countable_iff_exists_injOn.mp (hD a)
  choose f hf using hi
  refine ⟨fun a => d (h a), fun a => f (h a) a, fun a b hb hne hc hn => ?_⟩
  have h1 : b ∈ D (h a) := hDG _ _ (hh1 a) hb
  rcases (hh2 b _ h1).lt_or_eq with h2 | h2
  · exact hd _ _ h1 h2 hc
  · simp only [h2] at hn
    exact hne (hf _ h1 (hh1 a) hn)

end TopologyByExample.OpenProblems.Resolved.MarikSpace
