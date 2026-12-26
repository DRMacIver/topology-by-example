/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PlaneSpace
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# The function space of the union of planes is hereditarily Lindelöf

If the colouring used for the union of planes realises every finite matrix, then the space of
continuous real functions with the topology of pointwise convergence contains no uncountable
right-separated family. A neighbourhood is described by finitely many countable ordinals and by
members of a countable collection; pressing down gives uncountably many functions with the same
description, and the colouring gives two of them of which the later lies in the neighbourhood of
the earlier.

The construction is the one used on `ω₂` in the solution of `TBE-OP-0442`, written by Codex
(OpenAI's AI model) working under the direction of Deklan Webster; the proofs here are adapted
from it. The pressing down lemma is the one of `TopologyByExample.Theorems.TinyBundle057`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PlaneSpace

open TkachukCpOpenProblems
open Solutions.TbeOp0442 (Plane OnLine LineMap along sample sample_hits scalar_tests Basic
  basic_subset)
open PlaneColoring (MatrixColor)

noncomputable section

variable {c : OmegaOne → OmegaOne → ℕ}

private theorem cylinder (f : CpSpace (carrier c)) (B : Basic ℝ) (x : carrier c)
    (h : f.val x ∈ B.val) :
    ∃ (s : Finset OmegaOne) (V : OmegaOne → Set Plane),
      (∀ j, IsOpen (V j) ∧ x.val j ∈ V j) ∧
      ∀ y : carrier c, (∀ j ∈ s, y.val j ∈ V j) → f.val y ∈ B.val := by
  classical
  have ho : IsOpen (f.val ⁻¹' B.val) := (isOpen_of_mem_countableBasis B.property).preimage
    f.property
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp ho
  have hx : x.val ∈ O := show x ∈ Subtype.val ⁻¹' O by rw [he]; exact h
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hO _ hx
  refine ⟨s, fun j ↦ if j ∈ s then u j else Set.univ, ?_, ?_⟩
  · intro j
    by_cases hj : j ∈ s
    · simpa only [hj, ↓reduceIte] using hu j hj
    · simp only [hj, ↓reduceIte, isOpen_univ, mem_univ, and_self]
  · intro y hy
    change y ∈ f.val ⁻¹' B.val
    rw [← he]
    refine hs (fun j hj ↦ ?_)
    simpa only [show j ∈ s from hj, ↓reduceIte] using hy j hj

/-- Data for transferring finitely many pointwise tests to earlier planes. -/
structure Tests (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c))) where
  /-- Finite index set of tests. -/
  F : Finset (carrier c)
  /-- Index of the plane containing each test point. -/
  i : F → OmegaOne
  /-- Plane parameter at each test point. -/
  t : F → Plane
  /-- Scalar test neighbourhood. -/
  B : F → Basic ℝ
  /-- The original function passes its tests. -/
  mem : ∀ x, f.val (point c (i x) (t x)) ∈ (B x).val
  /-- Passing the tests suffices for membership in the given neighbourhood. -/
  suffices_mem : ∀ g : CpSpace (carrier c),
    (∀ x, g.val (point c (i x) (t x)) ∈ (B x).val) → g ∈ U
  /-- One line-valued map for each plane. -/
  u : OmegaOne → LineMap
  /-- Finite set containing all row indices and all cylinder supports. -/
  s : Finset OmegaOne
  /-- All tested planes are in the support. -/
  rows : ∀ x, i x ∈ s
  /-- Open coordinate restrictions around the auxiliary points. -/
  V : F → OmegaOne → Set Plane
  /-- The chosen auxiliary points lie in the respective open sets. -/
  hit : ∀ x j, IsOpen (V x j) ∧ coord c (i x) j ((u (i x)).val (t x)) ∈ V x j
  /-- The cylinder on the support forces the scalar test. -/
  transfer : ∀ x (y : carrier c), (∀ j ∈ s, y.val j ∈ V x j) → f.val y ∈ (B x).val

theorem tests_exist (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c)))
    (ho : IsOpen U) (hf : f ∈ U) : Nonempty (Tests f U) := by
  classical
  obtain ⟨F, w, hw, hsub⟩ := Solutions.TbeOp3534.exists_finset_of_isOpen ho hf
  choose i t he using fun x : F ↦ point_exists c x.val
  choose B hm hb using fun x : F ↦ basic_subset (hw _ x.property).1 (hw _ x.property).2
  have hmem (x : F) : f.val (point c (i x) (t x)) ∈ (B x).val := by
    rw [he]
    exact hm x
  choose u hu using fun j ↦ scalar_tests _ (f.property.comp (point_continuous c j))
    (Finset.univ.image t)
  have aux (x : F) : f.val (point c (i x) ((u (i x)).val (t x))) ∈ (B x).val := by
    have eq := hu (i x) (t x) (Finset.mem_image_of_mem t (Finset.mem_univ x))
    dsimp only [Function.comp_apply] at eq
    rw [eq]
    exact hmem x
  choose S V hV hY using fun x ↦ cylinder f (B x) _ (aux x)
  let s := (Finset.univ.image i) ∪ Finset.univ.biUnion S
  refine ⟨⟨F, i, t, B, hmem, ?_, u, s, ?_, V, hV, ?_⟩⟩
  · intro g hg
    refine hsub g fun x hx ↦ hb ⟨x, hx⟩ ?_
    simpa only [he] using hg ⟨x, hx⟩
  · exact fun x ↦ Finset.mem_union_left _ (Finset.mem_image_of_mem i (Finset.mem_univ x))
  · intro x y hy
    exact hY x y fun j hj ↦ hy j
      (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨x, Finset.mem_univ _, hj⟩))

/-- A fixed index below the bound or a position in the tuple above it. -/
abbrev Label (γ : OmegaOne) (k : ℕ) := Iio γ ⊕ Fin k

/-- The finite record of a neighbourhood, including the matrix to request. -/
abbrev Pattern (γ : OmegaOne) (k : ℕ) :=
  (Fin k → Fin k → ℕ) × Finset (Label γ k × Basic Plane × Basic ℝ)

variable {γ : OmegaOne} {k : ℕ}
variable {f : CpSpace (carrier c)} {U : Set (CpSpace (carrier c))}

/-- Resolve an index by looking up its position in the moving tuple if needed. -/
def labelIndex (a : Fin k → OmegaOne) : Label γ k → OmegaOne :=
  Sum.elim Subtype.val a

/-- Every point on the indicated patch of every recorded plane meets
the corresponding scalar constraint. -/
def Passes (P : Pattern γ k) (a : Fin k → OmegaOne) (g : CpSpace (carrier c)) : Prop :=
  ∀ z ∈ P.2, ∀ t ∈ z.2.1.val, g.val (point c (labelIndex a z.1) t) ∈ z.2.2.val

/-- A pattern transfers membership in `U` to a scalar function on a later
tuple when its matrix is realized between the two tuples. -/
def Transfers (P : Pattern γ k) (a : Fin k → OmegaOne) (f : CpSpace (carrier c))
    (U : Set (CpSpace (carrier c))) : Prop :=
  (∀ g : CpSpace (carrier c), Passes P a g → g ∈ U) ∧
  ∀ b : Fin k → OmegaOne, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
    (∀ i j, c (b i) (a j) = P.1 i j) → Passes P b f

private theorem matrix_for (T : Tests f U) (a : Fin k → OmegaOne) :
    ∃ H : Fin k → Fin k → ℕ, ∀ i j (x : T.F), T.i x = a i →
      (sample (H i j)).val (T.t x) ∈ T.V x (a j) := by
  classical
  have aux (i j : Fin k) : ∃ n, ∀ x : T.F, T.i x = a i →
      (sample n).val (T.t x) ∈ T.V x (a j) := by
    let s := Finset.univ.filter (fun x ↦ T.i x = a i)
    have h (x) (hx : x ∈ s) : IsOpen (T.V x (a j)) ∧
        (composed c (a i) (a j) (T.u (a i))).val (T.t x) ∈ T.V x (a j) := by
      rw [← (Finset.mem_filter.mp hx).2]
      exact T.hit x _
    obtain ⟨n, hn⟩ := sample_hits s T.t (fun x ↦ T.V x (a j)) _ h
    exact ⟨n, fun x hx ↦ hn x (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩)⟩
  choose H hH using aux
  exact ⟨H, hH⟩

private theorem patch_for (T : Tests f U) (a : Fin k → OmegaOne)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j)
    (H : Fin k → Fin k → ℕ)
    (hH : ∀ i j (x : T.F), T.i x = a i → (sample (H i j)).val (T.t x) ∈ T.V x (a j))
    (x : T.F) (r : Label γ k) (hr : labelIndex a r = T.i x) :
    ∃ W : Basic Plane, T.t x ∈ W.val ∧
      ∀ b : Fin k → OmegaOne, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
        (∀ i j, c (b i) (a j) = H i j) →
        ∀ t ∈ W.val, f.val (point c (labelIndex b r) t) ∈ (T.B x).val := by
  rcases r with j | i
  · have ho := (isOpen_of_mem_countableBasis (T.B x).property).preimage
      (f.property.comp (point_continuous c (T.i x)))
    obtain ⟨W, ht, hw⟩ := basic_subset ho (show T.t x ∈ _ from T.mem x)
    refine ⟨W, ht, fun b _ _ _ t h ↦ ?_⟩
    rw [show labelIndex b (.inl j) = T.i x from hr]
    exact hw h
  · change a i = T.i x at hr
    let V (j : Fin k) := (sample (H i j)).val ⁻¹' T.V x (a j)
    have ho : IsOpen (⋂ j, V j) := isOpen_iInter_of_finite fun j ↦
      (T.hit x (a j)).1.preimage (sample (H i j)).val.continuous
    have ht : T.t x ∈ ⋂ j, V j := mem_iInter.mpr fun j ↦ hH i j x hr.symm
    obtain ⟨W, ht, hw⟩ := basic_subset ho ht
    refine ⟨W, ht, fun b hb hlt hc t h ↦ T.transfer x _ fun j hj ↦ ?_⟩
    change coord c (b i) j t ∈ T.V x j
    rcases hi j hj with he | ⟨l, rfl⟩
    · have hx := (T.hit x j).2
      rw [← hr, coord_below c (he.trans_le (ha i))] at hx
      rw [coord_below c (he.trans_le (hb i))]
      exact hx
    · rw [coord_above c (hlt i l), hc]
      exact mem_iInter.mp (hw h) l

/-- The recorded matrix and patches suffice both to enforce this neighbourhood
and to meet earlier neighbourhoods having the same record. -/
theorem transfers_exist (T : Tests f U) (a : Fin k → OmegaOne)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j) :
    ∃ P : Pattern γ k, Transfers P a f U := by
  classical
  obtain ⟨H, hH⟩ := matrix_for T a
  have aux (x : T.F) : ∃ r : Label γ k, labelIndex a r = T.i x := by
    rcases hi _ (T.rows x) with h | ⟨i, hi⟩
    · exact ⟨.inl ⟨_, h⟩, rfl⟩
    · exact ⟨.inr i, hi⟩
  choose r hr using aux
  choose W ht hw using fun x ↦ patch_for T a hi ha H hH x (r x) (hr x)
  let pack (x : T.F) := (r x, W x, T.B x)
  refine ⟨⟨H, Finset.univ.image pack⟩, ?_, ?_⟩
  · intro g hg
    refine T.suffices_mem g fun x ↦ ?_
    rw [← hr x]
    exact hg _ (Finset.mem_image_of_mem pack (Finset.mem_univ x)) _ (ht x)
  · intro b hb hlt hc z hz
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hz
    exact hw x b hb hlt hc

/-- The coordinates at and above the current index give a tuple. -/
private theorem tuple (α : OmegaOne) (s : Finset OmegaOne) :
    ∃ (k : ℕ) (a : Fin k → OmegaOne), Function.Injective a ∧
      (∀ j, α ≤ a j) ∧ ∀ y ∈ s, y < α ∨ y ∈ range a := by
  let t := s.filter (α ≤ ·)
  let e := t.equivFin.symm
  refine ⟨t.card, fun j ↦ (e j).val, Subtype.val_injective.comp e.injective,
    fun j ↦ (Finset.mem_filter.mp (e j).property).2, fun y hy ↦ ?_⟩
  rcases lt_or_ge y α with h | h
  · exact Or.inl h
  · let z : t := ⟨y, Finset.mem_filter.mpr ⟨hy, h⟩⟩
    exact Or.inr ⟨e.symm z, congrArg Subtype.val (e.apply_symm_apply z)⟩

variable (f : OmegaOne → CpSpace (carrier c))
  (U : OmegaOne → Set (CpSpace (carrier c)))

private def Valid (γ α : OmegaOne) (P : Σ k, Pattern γ k) : Prop :=
  γ ≤ α ∧ ∃ a : Fin P.1 → OmegaOne, Function.Injective a ∧ (∀ j, α ≤ a j) ∧
    Transfers P.2 a (f α) (U α)

/-- A limit ordinal of `ω₁`: a point above the least one with no immediate predecessor. -/
private def IsLim (x : OmegaOne) : Prop := ⊥ < x ∧ ∀ y < x, ∃ z, y < z ∧ z < x

/-- A regressive function on the limit points of `ω₁` is constant on a cofinal set. -/
private theorem exists_cofinal_fiber (g : OmegaOne → OmegaOne) (hg : ∀ x, IsLim x → g x < x) :
    ∃ c, ∀ b, ∃ x, IsLim x ∧ b < x ∧ g x = c := by
  by_contra hcon
  push Not at hcon
  choose b hb using hcon
  have hstep : ∀ y : OmegaOne, ∃ z, y < z ∧ ∀ c ≤ y, b c < z := by
    intro y
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iic y).image b).insert y)
    obtain ⟨z, hz⟩ := exists_gt m
    refine ⟨z, ?_, fun c hc ↦ ?_⟩
    · exact (hm (mem_insert _ _)).trans_lt hz
    · exact (hm (mem_insert_of_mem _ ⟨c, hc, rfl⟩)).trans_lt hz
  choose s hs1 hs2 using hstep
  let a : ℕ → OmegaOne := fun n ↦ s^[n] ⊥
  have ha : ∀ n, a n < a (n + 1) := fun n ↦ by
    simpa only [Function.iterate_succ_apply', a] using hs1 (a n)
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
  set α : OmegaOne := ⨆ n, a n with hα
  have hle : ∀ n, a n ≤ α := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ y, y < α → ∃ n, y < a n := fun y hy ↦ (lt_ciSup_iff hbdd).mp hy
  have hlim : IsLim α := by
    refine ⟨?_, fun y hy ↦ ?_⟩
    · have h0 : a 0 < a 1 := ha 0
      exact lt_of_le_of_lt bot_le (h0.trans_le (hle 1))
    · obtain ⟨n, hn⟩ := hlt y hy
      exact ⟨a n, hn, (ha n).trans_le (hle (n + 1))⟩
  have hgα := hg α hlim
  obtain ⟨n, hn⟩ := hlt _ hgα
  have hbn : b (g α) < a (n + 1) := by
    have := hs2 (a n) (g α) hn.le
    simpa [a, Function.iterate_succ_apply'] using this
  exact hb (g α) α hlim (hbn.trans_le (hle (n + 1))) rfl

private theorem high_patterns (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ, ∀ ξ, ∃ α > ξ, ∃ P, Valid f U γ α P := by
  classical
  have aux (i) (hi : IsLim i) : ∃ d < i, ∀ x ∈ (T i).s, x < i → x < d := by
    have (F : Finset OmegaOne) : ∃ d < i, ∀ x ∈ F, x < i → x < d := by
      induction F using Finset.induction_on with
      | empty => exact ⟨⊥, hi.1, fun x hx ↦ absurd hx (Finset.notMem_empty x)⟩
      | insert y F _ ih =>
        obtain ⟨d, hd, h⟩ := ih
        by_cases hy : y < i
        · obtain ⟨z, hz, hzi⟩ := hi.2 (max d y) (max_lt hd hy)
          refine ⟨z, hzi, fun x hx hxi ↦ ?_⟩
          rcases Finset.mem_insert.1 hx with rfl | hx
          · exact (le_max_right _ _).trans_lt hz
          · exact (h x hx hxi).trans ((le_max_left _ _).trans_lt hz)
        · refine ⟨d, hd, fun x hx hxi ↦ ?_⟩
          rcases Finset.mem_insert.1 hx with rfl | hx
          · exact absurd hxi hy
          · exact h x hx hxi
    exact this _
  choose! d hd hs using aux
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber d hd
  refine ⟨γ, fun ξ ↦ ?_⟩
  obtain ⟨α, hα, hξ, he⟩ := hγ ξ
  have hγα : γ ≤ α := he ▸ (hd α hα).le
  obtain ⟨k, a, ha, hb, ht⟩ := tuple α (T α).s
  have h : ∀ j ∈ (T α).s, j < γ ∨ j ∈ range a := by
    intro j hj
    exact (ht j hj).imp_left fun hlt ↦ (hs α hα j hj hlt).trans_eq he
  obtain ⟨P, hp⟩ := transfers_exist (T α) a h (fun j ↦ hγα.trans (hb j))
  exact ⟨α, hξ, ⟨k, P⟩, hγα, a, ha, hb, hp⟩

private theorem repeat_pattern (T : ∀ i, Tests (f i) (U i)) :
    ∃ γ P, ∀ ξ, ∃ α > ξ, Valid f U γ α P := by
  obtain ⟨γ, hγ⟩ := high_patterns f U T
  have : Countable (Iio γ) := (OmegaOne.countable_Iio γ).to_subtype
  by_contra! hn
  choose b hb using hn γ
  obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨α, hα, P, hP⟩ := hγ m
  exact hb P α ((hm (mem_range_self P)).trans_lt hα) hP

/-- For a matrix colouring the function space is hereditarily Lindelöf. -/
theorem hereditarilyLindelof (hc : MatrixColor c) :
    HereditarilyLindelofSpace (CpSpace (carrier c)) := by
  classical
  by_contra hn
  obtain ⟨f, U, ho, hf, hsep⟩ :=
    Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  let T := fun i ↦ (tests_exist (f i) (U i) (ho i) (hf i)).some
  obtain ⟨γ, ⟨k, P⟩, h⟩ := repeat_pattern f U T
  let S := {α | Valid f U γ α ⟨k, P⟩}
  choose! a ha hb ht using fun α (hα : α ∈ S) ↦ hα.2
  have high (ξ) : ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i := by
    obtain ⟨α, hξ, hα⟩ := h ξ
    exact ⟨α, hα, hξ, fun i ↦ hξ.trans_le (hb α hα i)⟩
  obtain ⟨α, hα, β, hβ, hlt, hblock, hcol⟩ := hc k S a high ha P.1
  exact hsep α β hlt ((ht α hα).1 _ ((ht β hβ).2 (a α)
    (fun i ↦ hα.1.trans (hb α hα i)) hblock hcol))


end

end TopologyByExample.OpenProblems.Resolved.PlaneSpace

end
