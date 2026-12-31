/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle050
import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import all TopologyByExample.OpenProblems.Resolved.TychonoffCofinite

/-!
# The nontrivial connected subsets are the cocountable ones

Under GCH we construct a Tychonoff space of size `ℵ₁` in the product of `ℵ₂` real lines.
We start with a matrix of nonzero values realizing countable patterns on stationary sets.
We then arrange each uncountable set of rows to contain all zeros of a column, with specified
signs at two chosen points. Each column changes only on a nonstationary set, and the rows
assigned value zero have dense projections onto the later columns.

The connectedness argument adapts Deklan Webster's `TychonoffCofinite` and uses its separation
lemma. That module was written by Claude Opus 5.6 (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Topology Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Gruenhage

open OrdinalCombinatorics

local notation "R" => OrdinalCombinatorics.OmegaOne
local notation "C" => RudinDowker.Index 1

private theorem card_rows : #R = ℵ₁ := by
  change #(RudinDowker.Index 0) = _
  rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]

private theorem le_un (A : Set R) (hA : ¬A.Countable) : #R ≤ #A := by
  rw [card_rows]
  exact not_lt.mp fun h ↦ hA (le_aleph0_iff_subtype_countable.1 (lt_aleph_one_iff.1 h))

private theorem partition :
    ∃ s : R → R, ∀ i, IsStationary {a | s a = i} := by
  classical
  have hex (a : R) : ∃ n, IsStationary (ulamCell univ a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club IsStationary.univ (isClub_Ioi a)
  choose row hrow using hex
  have hun : ∃ n, ¬({a : R | row a = n}).Countable := by
    by_contra! hc
    have hh : (univ : Set R).Countable := by
      convert countable_iUnion hc using 1
      ext a
      simp
    exact uncountable_of_isStationary IsStationary.univ hh
  obtain ⟨n, hn⟩ := hun
  obtain ⟨e⟩ := le_un _ hn
  let f (b : R) := if h : ∃ i, b ∈ ulamCell univ (e i).val n then h.choose else b
  refine ⟨f, fun i ↦ (show IsStationary (ulamCell univ (e i).val n) by
    simpa only [show row (e i).val = n from (e i).property] using hrow (e i).val).mono ?_⟩
  intro b hb
  have h : ∃ i, b ∈ ulamCell univ (e i).val n := ⟨i, hb⟩
  change f b = i
  rw [show f b = h.choose from dite_eq_left h]
  exact e.injective (Subtype.ext (by
    by_contra hne
    exact disjoint_left.1 (ulamCell_disjoint univ n hne) h.choose_spec hb))

private theorem ch (h : Cardinals.GCH.{0}) : 𝔠 = (ℵ₁ : Cardinal.{0}) :=
  (h _ le_rfl).trans succ_aleph0

private theorem pow (h : Cardinals.GCH.{0}) : #(Set R) = #C := by
  rw [mk_set, card_rows, h _ (aleph0_le_aleph 1), succ_aleph,
    RudinDowker.cardinal_index, Nat.cast_one]

private abbrev Table :=
  (ℕ × ℕ → R) × (ℕ → Set (ℕ × ℕ)) × (ℕ → ℝ)

private theorem card_table (h : Cardinals.GCH.{0}) : #Table = #R := by
  have hω : #(ℕ × ℕ) = ℵ₀ := by simp
  have hc : #(Set (ℕ × ℕ)) = 𝔠 := by rw [mk_set, hω]; rfl
  unfold Table
  rw [mk_prod, mk_prod, mk_arrow, mk_arrow, mk_arrow]
  simp only [lift_id, hω, mk_nat, hc, mk_real, card_rows, ← ch h, continuum_power_aleph0,
    mul_eq_self aleph0_le_continuum]

private noncomputable def entry (t : Table) (u : Set R) : ℝ := by
  classical
  exact if h : ∃ n, t.2.1 n = t.1 ⁻¹' u ∧ t.2.2 n ≠ 0 then t.2.2 h.choose else 1

private theorem entry_ne (t : Table) (u : Set R) : entry t u ≠ 0 := by
  unfold entry
  split
  · rename_i h
    exact h.choose_spec.2
  · exact one_ne_zero

/-- A countable set of columns can be distinguished by countably many membership tests. -/
private theorem table_exists (e : C ≃ Set R) {J : Set C} (hJ : J.Countable)
    (y : C → ℝ) (hy : ∀ i, y i ≠ 0) : ∃ t : Table, ∀ j ∈ J, entry t (e j) = y j := by
  classical
  rcases J.eq_empty_or_nonempty with rfl | h
  · exact ⟨Classical.arbitrary _, by simp⟩
  obtain ⟨f, rfl⟩ := hJ.exists_eq_range h
  have sep (p : ℕ × ℕ) : ∃ a : R, (a ∈ e (f p.1) ↔ a ∈ e (f p.2)) → f p.1 = f p.2 := by
    by_contra! hg
    obtain ⟨a⟩ := (inferInstance : Nonempty R)
    exact (hg a).2 (e.injective (Set.ext fun b ↦ (hg b).1))
  choose g hg using sep
  let t : Table := (g, fun n ↦ g ⁻¹' e (f n), y ∘ f)
  refine ⟨t, ?_⟩
  rintro _ ⟨n, rfl⟩
  have hm : ∃ m, t.2.1 m = t.1 ⁻¹' e (f n) ∧ t.2.2 m ≠ 0 := ⟨n, rfl, hy _⟩
  unfold entry
  rw [dite_eq_left hm]
  exact congrArg y (hg (hm.choose, n) (Set.ext_iff.1 hm.choose_spec.1 _))

private theorem initial (h : Cardinals.GCH.{0}) :
    ∃ x : C → R → ℝ, (∀ j a, x j a ≠ 0) ∧
      ∀ J : Set C, J.Countable → ∀ y : C → ℝ, (∀ j, y j ≠ 0) →
        IsStationary {a | ∀ j ∈ J, x j a = y j} := by
  obtain ⟨s, hs⟩ := partition
  obtain ⟨e⟩ := Cardinal.eq.1 (pow h).symm
  obtain ⟨c⟩ := Cardinal.eq.1 (card_table h).symm
  refine ⟨fun j a ↦ entry (c (s a)) (e j), fun _ _ ↦ entry_ne _ _, fun J hJ y hy ↦ ?_⟩
  obtain ⟨t, ht⟩ := table_exists e hJ y hy
  obtain ⟨i, rfl⟩ := c.surjective t
  refine (hs i).mono fun a ha j hj ↦ ?_
  change entry (c (s a)) (e j) = _
  rw [show s a = i from ha, ht j hj]

private theorem avoid {D : Set R} (hD : ¬D.Countable) {B : Set R} (hB : B.Countable) :
    ∃ r ∈ D, r ∉ B := by
  by_contra! h
  exact hD (hB.mono h)

private theorem select (D : R → Set R) (hD : ∀ i, ¬(D i).Countable) (a b : R) :
    ∃ f : R → R, Function.Injective f ∧ ¬IsStationary (range f) ∧
      ∀ i, f i ∈ D i ∧ f i ≠ a ∧ f i ≠ b := by
  classical
  have pick (i : R) (g : ∀ j : R, j < i → R) :
      ∃ r ∈ D i, r ∉
        insert a (insert b (insert i (Iio i ∪ range fun j : Iio i ↦ g j j.property))) :=
    avoid (hD i) ((((countable_coe_iff.1 (inferInstance : Countable (Iio i))).union
      (countable_range _)).insert _).insert _ |>.insert _)
  choose G hG hg using pick
  let wf := (wellFounded_lt : WellFounded ((· < ·) : R → R → Prop))
  let f := wf.fix («C» := fun _ ↦ R) G
  have aux (i : R) :
      f i ∈ D i ∧ f i ≠ a ∧ f i ≠ b ∧ i < f i ∧ ∀ j, j < i → f i ≠ f j := by
    rw [show f i = G i (fun j _ ↦ f j) from wf.fix_eq G i]
    have hn := hg i (fun j _ ↦ f j)
    simp only [mem_insert_iff, mem_union, mem_Iio, not_or, not_lt] at hn
    exact ⟨hG _ _, hn.1, hn.2.1, lt_of_le_of_ne hn.2.2.2.1 (Ne.symm hn.2.2.1),
      fun j hj he ↦ hn.2.2.2.2 ⟨⟨j, hj⟩, he.symm⟩⟩
  have hinj : Function.Injective f := by
    intro i j h
    rcases lt_trichotomy i j with hlt | he | hgt
    · exact ((aux j).2.2.2.2 i hlt h.symm).elim
    · exact he
    · exact ((aux i).2.2.2.2 j hgt h).elim
  refine ⟨f, hinj, ?_, fun i ↦ ⟨(aux i).1, (aux i).2.1, (aux i).2.2.1⟩⟩
  intro hs
  have hreg : ∀ r ∈ range f, Function.invFun f r < r := by
    rintro _ ⟨i, rfl⟩
    rw [Function.leftInverse_invFun hinj]
    exact (aux i).2.2.2.1
  obtain ⟨i, hi⟩ := CompactHausdorff.fodor_omegaOne hs hreg
  apply uncountable_of_isStationary hi
  refine (countable_singleton (f i)).mono ?_
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  rw [Function.leftInverse_invFun hinj] at hj
  exact congrArg f hj

private theorem card_prod {A B : Type} (ha : #A ≤ #R) (hb : #B ≤ #R) : #(A × B) ≤ #R := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le (by rw [card_rows]; exact aleph0_le_aleph _) ha hb

/-- Simultaneously realize each request on uncountably many rows, changing only
a nonstationary set of entries. -/
private theorem patch {L : Type} [Nonempty L] (hL : #L ≤ #R)
    (D : L → Set R) (hD : ∀ i, ¬(D i).Countable) (v : L → ℝ)
    (u : R → ℝ) (hu : ∀ i, u i ≠ 0) (a b : R) (hab : a ≠ b) :
    ∃ y : R → ℝ, ¬IsStationary {i | y i ≠ u i} ∧ y a < 0 ∧ 0 < y b ∧
      (∀ i, y i = 0 → ∃ k, i ∈ D k ∧ v k = 0) ∧
      ∀ k, ¬{i ∈ D k | y i = v k}.Countable := by
  classical
  obtain ⟨e⟩ : Nonempty (L × R ↪ R) := card_prod hL le_rfl
  let g (i : R) := (Function.invFun e i).1
  have hg (k : L) (i : R) : g (e (k, i)) = k :=
    congrArg Prod.fst (Function.leftInverse_invFun e.injective _)
  obtain ⟨f, hf, hs, hm⟩ := select (D ∘ g) (fun i ↦ hD _) a b
  let y (r : R) : ℝ := if r = a then -1 else if r = b then 1 else
    if r ∈ range f then v (g (Function.invFun f r)) else u r
  refine ⟨y, ?_, by simp [y], by simp [y, hab.symm], ?_, ?_⟩
  · intro h
    have hsub : {i | y i ≠ u i} ⊆ ({a, b} : Set R) ∪ range f := by
      intro i hi
      by_contra hn
      simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hn
      exact hi (by simp only [y, ite_eq_right hn.1.1, ite_eq_right hn.1.2, ite_eq_right hn.2])
    exact ((isStationary_union_iff omegaOne_cof_ne_aleph0).1 (h.mono hsub)).elim
      (fun h' ↦ uncountable_of_isStationary h' (toFinite _).countable) hs
  · intro i hi
    unfold y at hi
    split at hi
    · simp at hi
    split at hi
    · simp at hi
    split at hi
    · rename_i h
      obtain ⟨j, rfl⟩ := h
      rw [Function.leftInverse_invFun hf] at hi
      exact ⟨g j, (hm j).1, hi⟩
    exact (hu _ hi).elim
  · intro k hc
    let p (i : R) := e (k, i)
    have hp : Function.Injective p := fun _ _ he ↦ (Prod.mk.inj (e.injective he)).2
    apply uncountable_of_isStationary (IsStationary.univ (α := R))
    refine (hc.preimage (hf.comp hp)).mono ?_
    intro i _
    change f (p i) ∈ D k ∧ y (f (p i)) = v k
    have hmem : f (p i) ∈ D (g (p i)) := (hm _).1
    rw [show g (p i) = k from hg k i] at hmem
    exact ⟨hmem, by simp [y, (hm (p i)).2.1, (hm (p i)).2.2,
      Function.leftInverse_invFun hf (p i), show g (p i) = k from hg k i]⟩

private abbrev Task := {t : Set R × R × R // ¬t.1.Countable ∧ t.2.1 ≠ t.2.2}

private theorem tasks (h : Cardinals.GCH.{0}) : ∃ t : C → Task, Function.Surjective t := by
  classical
  have hR : ℵ₀ ≤ #R := by rw [card_rows]; exact aleph0_le_aleph _
  have : Infinite R := aleph0_le_mk_iff.1 hR
  obtain ⟨a, b, hab⟩ := exists_pair_ne R
  have : Nonempty Task := ⟨⟨(univ, a, b), uncountable_of_isStationary IsStationary.univ, hab⟩⟩
  have hRC : #R ≤ #C := by rw [← pow h, mk_set]; exact (cantor _).le
  have ht : #Task ≤ #C := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le (hR.trans hRC) (pow h).le ((card_prod le_rfl le_rfl).trans hRC)
  obtain ⟨e⟩ := ht
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

private theorem card_tests (h : Cardinals.GCH.{0}) (j : C) :
    #(Finset (Iio j × ℝ) × ℝ) ≤ #R := by
  have : Infinite R := aleph0_le_mk_iff.1 (by rw [card_rows]; exact aleph0_le_aleph _)
  have hi : #(Iio j) ≤ #R := by
    rw [card_rows, ← lt_succ_iff, succ_aleph]
    simpa only [Nat.cast_one] using RudinDowker.cardinal_initial_lt j
  have hr : #ℝ ≤ #R := by rw [mk_real, card_rows, ch h]
  obtain ⟨e⟩ := card_prod hi hr
  exact card_prod ((mk_le_of_injective (Finset.map_injective e)).trans_eq
    (mk_finset_of_infinite _)) hr

private def slice {j : C} (p : ∀ i, i < j → R → ℝ) (F : Finset (Iio j × ℝ)) : Set R :=
  {r | ∀ z ∈ F, p z.1 z.1.property r = z.2}

private def Good {j : C} (t : Task) (u : R → ℝ) (p : ∀ i, i < j → R → ℝ) (y : R → ℝ) :
    Prop :=
  ¬IsStationary {i | y i ≠ u i} ∧ y t.val.2.1 < 0 ∧ 0 < y t.val.2.2 ∧
    (∀ i, y i = 0 → i ∈ t.val.1) ∧ ¬{i | y i = 0}.Countable ∧
    ∀ F : Finset (Iio j × ℝ), ¬(slice p F).Countable → ∀ v : ℝ, v ≠ 0 →
      ¬{i ∈ slice p F | y i = v}.Countable

private theorem step (h : Cardinals.GCH.{0}) (t : Task) (u : R → ℝ) (hu : ∀ i, u i ≠ 0)
    {j : C} (p : ∀ i, i < j → R → ℝ) : ∃ y, Good t u p y := by
  classical
  let D (l : Finset (Iio j × ℝ) × ℝ) : Set R :=
    if l.2 = 0 ∨ (slice p l.1).Countable then t.val.1 else slice p l.1
  have hd (l) : ¬ (D l).Countable := by
    unfold D
    split
    · exact t.property.1
    · exact (not_or.1 ‹¬(_ ∨ _)›).2
  obtain ⟨y, hs, ha, hb, hz, hd'⟩ := patch (card_tests h j) D hd Prod.snd u hu
    t.val.2.1 t.val.2.2 t.property.2
  refine ⟨y, hs, ha, hb, ?_, fun hc ↦ hd' (∅, 0) (hc.mono fun _ hi ↦ hi.2), ?_⟩
  · intro i hi
    obtain ⟨k, hk, hk0⟩ := hz i hi
    simpa only [D, ite_eq_left (Or.inl hk0)] using hk
  intro F hF v hv
  have he : D (F, v) = slice p F := ite_eq_right (not_or.2 ⟨hv, hF⟩)
  simpa only [he] using hd' (F, v)

private theorem matrix (h : Cardinals.GCH.{0}) :
    ∃ x : R → C → ℝ,
      (∀ J : Set C, J.Countable → ∀ y : C → ℝ, (∀ j, y j ≠ 0) →
        ¬{a | ∀ j ∈ J, x a j = y j}.Countable) ∧
      (∀ E : Set R, ¬E.Countable → ∀ a b : R, a ≠ b →
        ∃ j : C, x a j < 0 ∧ 0 < x b j ∧ ∀ i, x i j = 0 → i ∈ E) ∧
      ∀ j : C, ∀ J : Finset C, (∀ i ∈ J, j < i) →
        ∀ y : C → ℝ, (∀ i, y i ≠ 0) →
          ¬{r | x r j = 0 ∧ ∀ i ∈ J, x r i = y i}.Countable := by
  classical
  obtain ⟨u, hu, hu'⟩ := initial h
  obtain ⟨t, ht⟩ := tasks h
  choose G hG using fun (j : C) (p : ∀ i, i < j → R → ℝ) ↦ step h (t j) (u j) (hu j) p
  let wf := (wellFounded_lt : WellFounded ((· < ·) : C → C → Prop))
  let x := wf.fix («C» := fun _ ↦ R → ℝ) G
  have hx (j : C) : Good (t j) (u j) (fun i (_ : i < j) ↦ x i) (x j) := by
    rw [show x j = G j (fun i _ ↦ x i) from wf.fix_eq G j]
    exact hG _ _
  refine ⟨fun a j ↦ x j a, ?_, ?_, ?_⟩
  · intro J hJ y hy hc
    let B : Set R := ⋃ j : J, {a | x j a ≠ u j a}
    have : Countable J := hJ.to_subtype
    have hB : ¬IsStationary B := by
      intro hs
      obtain ⟨j, hj⟩ := (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1 hs
      exact (hx j).1 hj
    apply uncountable_of_isStationary _ hc
    refine ((isStationary_union_iff omegaOne_cof_ne_aleph0).1
      ((hu' J hJ y hy).mono (t := {a | ∀ j ∈ J, x j a = y j} ∪ B) ?_)).resolve_right hB
    intro a ha
    apply or_iff_not_imp_right.2
    intro h j hj
    have he : x j a = u j a := by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨⟨j, hj⟩, hn⟩)
    exact he.trans (ha _ hj)
  · intro E hE a b hab
    obtain ⟨j, hj⟩ := ht ⟨(E, a, b), hE, hab⟩
    have hh := hx j
    rw [hj] at hh
    exact ⟨j, hh.2.1, hh.2.2.1, hh.2.2.2.1⟩
  intro j J
  induction J using Finset.induction_on_max with
  | empty =>
    intro _ y _
    simpa using (hx j).2.2.2.2.1
  | insert k J hJ ih =>
    intro hj y hy hc
    have hjk := hj k (Finset.mem_insert_self _ _)
    let G' := insert j J
    have hlt (i : C) (hi : i ∈ G') : i < k := by
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact hjk
      exact hJ _ hi
    let z (i : G') : Iio k × ℝ := (⟨i, hlt _ i.property⟩, if i.val = j then 0 else y i)
    let F := G'.attach.image z
    let S := slice (j := k) (fun i _ ↦ x i) F
    have hS (r) : r ∈ S ↔ x j r = 0 ∧ ∀ i ∈ J, x i r = y i := by
      constructor
      · intro hr
        have hval (i : C) (hi : i ∈ G') : x i r = if i = j then 0 else y i :=
          hr (z ⟨i, hi⟩) (Finset.mem_image.2 ⟨_, Finset.mem_attach _ _, rfl⟩)
        refine ⟨by simpa using hval j (Finset.mem_insert_self _ _), fun i hi ↦ ?_⟩
        have hji := hj i (Finset.mem_insert_of_mem hi)
        simpa only [ite_eq_right hji.ne'] using hval i (Finset.mem_insert_of_mem hi)
      · rintro ⟨hr, ha⟩ p hp
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
        change x i r = if i.val = j then 0 else y i
        split
        · rename_i he
          rw [he, hr]
        · rename_i hn
          exact ha _ ((Finset.mem_insert.1 i.property).resolve_left hn)
    have hs' : ¬S.Countable := fun h' ↦ ih (fun i hi ↦ hj i (Finset.mem_insert_of_mem hi))
      y hy (h'.mono fun r hr ↦ (hS r).2 hr)
    apply (hx k).2.2.2.2.2 F hs' (y k) (hy k)
    apply hc.mono
    intro r hr
    exact ⟨((hS r).1 hr.1).1, fun i hi ↦ by
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact hr.2
      exact ((hS r).1 hr.1).2 _ hi⟩

open TychonoffCofinite

/-- The countable chain condition suffices to get countable support of closures of opens.
This works also for cubes of weight strictly above the continuum. -/
private theorem support {P : Set (C → ℝ)} (hP : IsOpen P) :
    ∃ A : Set C, A.Countable ∧ Determined A (closure P) := by
  classical
  let B : Set (Set (C → ℝ)) :=
    {s | s ⊆ P ∧ IsOpen s ∧ ∃ J : Finset C, Determined J s}
  have hp : P ⊆ ⋃₀ B := by
    intro p hp
    obtain ⟨J, ε, hε, hJ⟩ := exists_box hP hp
    refine ⟨{z | ∀ i ∈ J, |z i - p i| < ε},
      ⟨fun z hz ↦ hJ z hz, isOpen_box J ε p, J, ?_⟩, fun i _ ↦ ?_⟩
    · intro x hx z hz i hi
      rw [hz i hi]
      exact hx i hi
    · simpa using hε
  obtain ⟨D, hd, hc, hs⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily
    (ccc_pi_of_separable (Y := fun _ : C ↦ ℝ)) (𝒰 := B) (fun _ h ↦ h.2.1)
  choose J hJ using fun s : D ↦ (hd s.property).2.2
  have he : closure P = closure (⋃₀ D) := le_antisymm (closure_minimal (hp.trans hs)
    isClosed_closure) (closure_mono (sUnion_subset fun _ h ↦ (hd h).1))
  rw [he]
  have : Countable D := hc.to_subtype
  refine ⟨⋃ s : D, (J s : Set C), countable_iUnion fun s ↦ (J s).countable_toSet,
    Determined.closure ?_⟩
  rintro x ⟨s, hs, hx⟩ z hz
  exact ⟨s, hs, hJ ⟨s, hs⟩ x hx z fun i hi ↦ hz i (mem_iUnion.2 ⟨⟨s, hs⟩, hi⟩)⟩

private theorem bounded {A : Set C} (ha : A.Countable) : ∃ α, A ⊆ Iio α := by
  by_contra! hn
  have hh : IsCofinal A := by
    intro α
    by_contra! he
    exact hn α fun a h ↦ he a h
  have hle := (cof_le hh).trans (le_aleph0_iff_subtype_countable.2 ha)
  rw [RudinDowker.cof_index] at hle
  exact (aleph0_lt_aleph.2 (by simp)).not_ge hle

private theorem connected {S : Set (C → ℝ)}
    (hmatch : ∀ J : Set C, J.Countable → ∀ y : C → ℝ, (∀ j, y j ≠ 0) →
      ∃ z ∈ S, ∀ j ∈ J, z j = y j)
    (hzero : ∀ j : C, ∀ J : Finset C, (∀ i ∈ J, j < i) →
      ∀ y : C → ℝ, (∀ i, y i ≠ 0) → ∃ z ∈ S, z j = 0 ∧ ∀ i ∈ J, z i = y i) :
    IsPreconnected S := by
  have hdense : Dense S := by
    refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
    obtain ⟨J, ε, hε, hJ⟩ := exists_box hU hy
    obtain ⟨z, hz, hzy⟩ := hmatch J J.countable_toSet (pert (ε / 2) y)
      (pert_ne (half_pos hε).ne' y)
    refine ⟨z, hJ z fun i hi ↦ ?_, hz⟩
    rw [hzy i hi]
    exact (abs_pert_sub (half_pos hε) y i).trans_lt (half_lt_self hε)
  intro P Q hP hQ hcov hPne hQne
  by_contra hne
  have hdis : Disjoint P Q := by
    refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun h ↦ hne ?_)
    obtain ⟨y, hy, hyS⟩ := hdense.inter_open_nonempty _ (hP.inter hQ) h
    exact ⟨y, hyS, hy⟩
  obtain ⟨A, hA, ha⟩ := support hP
  obtain ⟨B, hB, hb⟩ := support hQ
  have h₁ : P ⊆ (closure Q)ᶜ := subset_compl_iff_disjoint_right.2 (hdis.closure_right hP)
  have h₂ : Q ⊆ (closure P)ᶜ := subset_compl_iff_disjoint_right.2 (hdis.symm.closure_right hQ)
  have h₃ : Disjoint (closure Q)ᶜ (closure P)ᶜ := by
    refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun h ↦ ?_)
    obtain ⟨y, hy, hyS⟩ := hdense.inter_open_nonempty _
      (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl) h
    exact (hcov hyS).elim (fun hp ↦ hy.2 (subset_closure hp)) fun hq ↦ hy.1 (subset_closure hq)
  obtain ⟨α, hα⟩ := bounded hA
  have hcov' := hcov.trans (union_subset_union h₁ h₂)
  refine no_separation isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl h₃
    (hPne.mono (inter_subset_right.trans h₁)) (hQne.mono (inter_subset_right.trans h₂))
    (α := α) (fun y hy z hz ↦ ha.compl y hy z fun i hi ↦ hz i (hα hi))
    (fun y hy ↦ ?_) fun j J hJ y ε hε ↦ ?_
  · obtain ⟨z, hz, hzy⟩ := hmatch _ (hA.union hB) y hy
    rcases hcov' hz with hp | hq
    · exact Or.inl (hb.compl z hp y fun i hi ↦ (hzy i (Or.inr hi)).symm)
    · exact Or.inr (ha.compl z hq y fun i hi ↦ (hzy i (Or.inl hi)).symm)
  · obtain ⟨z, hz, hzj, hzy⟩ := hzero j J hJ (pert (ε / 2) y) (pert_ne (half_pos hε).ne' y)
    refine ⟨z, hcov' hz, hzj, fun i hi ↦ ?_⟩
    rw [hzy i hi]
    exact (abs_pert_sub (half_pos hε) y i).trans_lt (half_lt_self hε)

/-- Under GCH a Tychonoff space of size `ℵ₁` has exactly the cocountable sets as its
nontrivial connected sets. -/
public theorem op1393 (h : Cardinals.GCH.{0}) :
    PearlTopologyProceedings1.PearlNewClassicGruenhageCoLessCardConnected := by
  obtain ⟨x, hm, he, hz⟩ := matrix h
  have hx : Function.Injective x := by
    intro a b hab
    by_contra hne
    obtain ⟨j, ha, hb, -⟩ := he univ (uncountable_of_isStationary IsStationary.univ) a b hne
    rw [hab] at ha
    exact lt_asymm ha hb
  let e := Equiv.ofInjective x hx
  have hX : #(range x) = ℵ₁ := (Cardinal.mk_congr e.symm).trans card_rows
  have count (A : Set (range x)) : #A < #(range x) ↔ A.Countable := by
    rw [hX, lt_aleph_one_iff, mk_le_aleph0_iff, countable_coe_iff]
  refine ⟨range x, inferInstance, fun hc ↦ ?_, inferInstance, fun S hS ↦ ?_⟩
  · have hle := mk_le_aleph0_iff.2 hc
    rw [hX, ← succ_aleph0] at hle
    exact (lt_succ _).not_ge hle
  rw [count]
  constructor
  · intro hcon
    let E := e ⁻¹' Sᶜ
    by_contra hn
    have hE : ¬E.Countable := by
      intro hc
      apply hn
      apply (hc.image e).mono
      intro z hz
      exact ⟨e.symm z, by simpa [E] using hz, e.apply_symm_apply z⟩
    obtain ⟨⟨_, a, rfl⟩, haS, ⟨_, b, rfl⟩, hbS, hab⟩ := hS
    obtain ⟨j, ha, hb, h0⟩ := he E hE a b (fun h' ↦ hab (by subst h'; rfl))
    have hd : Continuous fun y : range x ↦ y.val j :=
      (continuous_apply j).comp continuous_subtypeVal
    obtain ⟨⟨_, i, rfl⟩, hi, hz'⟩ := hcon.isPreconnected.intermediate_value haS hbS
      hd.continuousOn (mem_Icc.2 ⟨ha.le, hb.le⟩)
    exact h0 i hz' hi
  intro hc
  refine ⟨hS.nonempty, IsInducing.subtypeVal.isPreconnected_image.1 ?_⟩
  have hsub {i} (hi : i ∉ e ⁻¹' Sᶜ) : x i ∈ Subtype.val '' S := ⟨e i, not_not.1 hi, rfl⟩
  refine connected (fun J hJ y hy ↦ ?_) fun j J hJ y hy ↦ ?_
  · obtain ⟨i, hi, hi'⟩ := avoid (hm J hJ y hy) (hc.preimage e.injective)
    exact ⟨x i, hsub hi', hi⟩
  · obtain ⟨i, hi, hi'⟩ := avoid (hz j J hJ y hy) (hc.preimage e.injective)
    exact ⟨x i, hsub hi', hi⟩

end TopologyByExample.OpenProblems.Resolved.Gruenhage
