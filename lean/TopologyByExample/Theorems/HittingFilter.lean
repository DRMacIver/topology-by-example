/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Order.Interval.Set.Nat
import Mathlib.Order.Filter.CountablyGenerated
import TopologyByExample.Spaces.OmegaOne

/-!
# Positive selections protected by disjoint finite blocks

Under CH we build a filter on the naturals for which each sequence of
positive sets has a selector meeting every filter member in increasingly
large finite blocks. Nevertheless, no countable family of infinite sets
refines the filter. The recursion follows the countable-stage construction
for filters with gaps, with a different preservation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.HittingFilter

/-- A set meeting each member of the filter. -/
def Positive (F : Filter ℕ) (A : Set ℕ) : Prop :=
  ∀ U ∈ F, (A ∩ U).Nonempty

/-- The blocks in an increasing sequence, indexed using the pairing function. -/
def block (e : ℕ → ℕ) (n : ℕ) : Set ℕ :=
  (fun j ↦ e (Nat.pair n j)) '' Iio (n + 1)

/-- Each block is finite. -/
theorem block_finite (e : ℕ → ℕ) (n : ℕ) : (block e n).Finite :=
  (finite_Iio _).image _

/-- The blocks of an injective sequence are pairwise disjoint. -/
theorem block_disjoint {e : ℕ → ℕ} (he : Function.Injective e) :
    Pairwise (fun i j ↦ Disjoint (block e i) (block e j)) := by
  intro i j hij
  apply disjoint_left.mpr
  rintro _ ⟨a, _, rfl⟩ ⟨b, _, h⟩
  exact hij (Nat.pair_eq_pair.mp (he h)).1.symm

/-- A strictly increasing selector whose blocks meet each filter member
in a number of points tending to infinity. -/
def Protected (F : Filter ℕ) (e : ℕ → ℕ) : Prop :=
  StrictMono e ∧ ∀ U ∈ F, ∀ k : ℕ, ∀ᶠ n in atTop, k ≤ (block e n ∩ U).ncard

/-- Positive selections with protected range and failure of countable refinement
by infinite sets. -/
structure Good (F : Filter ℕ) : Prop where
  /-- The filter is proper. -/
  proper : F.NeBot
  /-- The filter contains every cofinite set. -/
  cof : F ≤ Filter.cofinite
  /-- A selector from each sequence of positive sets. -/
  select : ∀ A : ℕ → Set ℕ, (∀ n, Positive F (A n)) →
    ∃ e : ℕ → ℕ, (∀ n, e n ∈ A n) ∧ Protected F e
  /-- The complement of a filter member meets all the given infinite sets. -/
  hit : ∀ B : ℕ → Set ℕ, (∀ n, (B n).Infinite) →
    ∃ U ∈ F, ∀ n, ¬ B n ⊆ U

private theorem protect_of_tendsto {F : Filter ℕ} {e : ℕ → ℕ}
    (he : StrictMono e) (ht : Tendsto e atTop F) : Protected F e := by
  refine ⟨he, fun U hu k ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually hu)
  filter_upwards [eventually_ge_atTop m, eventually_ge_atTop k] with n hn hk
  have hs : block e n ⊆ U := by
    rintro _ ⟨j, _, rfl⟩
    exact hm _ (hn.trans (Nat.left_le_pair _ _))
  have hi : Function.Injective (fun j ↦ e (Nat.pair n j)) :=
    fun _ _ h ↦ (Nat.pair_eq_pair.mp (he.injective h)).2
  rw [inter_eq_left.mpr hs, block, ncard_image_of_injective _ hi, ncard_Iio_nat]
  exact hk.trans (Nat.le_succ _)

private structure Stage where
  F : Filter ℕ
  Q : Set (ℕ → ℕ)
  gen : F.IsCountablyGenerated
  cof : F ≤ Filter.cofinite
  count : Q.Countable
  one : id ∈ Q
  preserve : ∀ e ∈ Q, Protected F e

private theorem Stage.proper (S : Stage) : S.F.NeBot := by
  apply forall_mem_nonempty_iff_neBot.mp
  intro U hu
  obtain ⟨n, hn⟩ := ((S.preserve _ S.one).2 U hu 1).exists
  obtain ⟨x, _, hx⟩ := (ncard_pos ((block_finite id n).inter_of_left _)).mp hn
  exact ⟨x, hx⟩

private def start : Stage where
  F := atTop
  Q := {id}
  gen := inferInstance
  cof := atTop_le_cofinite
  count := countable_singleton _
  one := rfl
  preserve := by
    rintro _ rfl
    exact protect_of_tendsto strictMono_id tendsto_id

private def Extends (S T : Stage) : Prop := T.F ≤ S.F ∧ S.Q ⊆ T.Q

private theorem Extends.trans {S T U : Stage} (h : Extends S T) (g : Extends T U) :
    Extends S U := ⟨g.1.trans h.1, h.2.trans g.2⟩

private theorem protect (S : Stage) (A : ℕ → Set ℕ) :
    ∃ T : Stage, Extends S T ∧ ((∀ i, Positive S.F (A i)) →
      ∃ e : ℕ → ℕ, (∀ i, e i ∈ A i) ∧ e ∈ T.Q) := by
  by_cases h : ∀ i, Positive S.F (A i)
  · let := S.gen
    obtain ⟨B, hB⟩ := S.F.exists_antitone_basis
    have htail (m : ℕ) : Ici m ∈ S.F := S.cof (by
      rw [Nat.cofinite_eq_atTop]
      exact Ici_mem_atTop _)
    choose x hx using fun i m ↦ h i _ (inter_mem (hB.mem i) (htail m))
    let e : ℕ → ℕ := Nat.rec (x 0 0) fun i y ↦ x (i + 1) (y + 1)
    have he : StrictMono e :=
      strictMono_nat_of_lt_succ fun i ↦ (hx (i + 1) (e i + 1)).2.2
    have hm (i : ℕ) : e i ∈ A i ∩ B i := by
      cases i with
      | zero => exact ⟨(hx 0 0).1, (hx 0 0).2.1⟩
      | succ i => exact ⟨(hx _ (e i + 1)).1, (hx _ (e i + 1)).2.1⟩
    have ht : Tendsto e atTop S.F := by
      intro U hu
      obtain ⟨n, hn⟩ := hB.mem_iff.mp hu
      exact eventually_atTop.mpr ⟨n, fun i hi ↦ hn (hB.antitone hi (hm i).2)⟩
    let T : Stage := { S with
      Q := insert e S.Q
      count := S.count.insert _
      one := mem_insert_of_mem _ S.one
      preserve := by
        rintro u (rfl | hu)
        · exact protect_of_tendsto he ht
        · exact S.preserve _ hu }
    exact ⟨T, ⟨le_rfl, subset_insert _ _⟩, fun _ ↦
      ⟨e, fun i ↦ (hm i).1, mem_insert _ _⟩⟩
  exact ⟨S, ⟨le_rfl, Subset.rfl⟩, fun hh ↦ (h hh).elim⟩

/-- Space the choices so that any one protected sequence eventually has
at most one choice in each block. -/
private theorem thin (S : Stage) (B : ℕ → Set ℕ) (hb : ∀ i, (B i).Infinite) :
    ∃ H : Set ℕ, (∀ i, ¬ B i ⊆ Hᶜ) ∧
      ∀ e ∈ S.Q, ∀ᶠ n in atTop, (block e n ∩ H).Subsingleton := by
  let : Countable S.Q := S.count.to_subtype
  let : Nonempty S.Q := ⟨⟨id, S.one⟩⟩
  obtain ⟨q, hq⟩ := exists_surjective_nat S.Q
  have hw (i m : ℕ) : ∃ x ∈ B (i + 1), m < x ∧
      ∀ j ≤ i, ∀ n ≤ m, ∀ z ∈ block (q j).val n, z < x := by
    obtain ⟨v, hv⟩ := ((finite_Iic i).biUnion (t := fun j ↦
      ⋃ n ∈ Iic m, block (q j).val n) fun j _ ↦
      (finite_Iic m).biUnion fun n _ ↦ block_finite (q j).val n).bddAbove
    obtain ⟨x, hx, hgt⟩ := (hb (i + 1)).exists_notMem_finite (finite_Iic (max m v))
    have ht : max m v < x := lt_of_not_ge hgt
    exact ⟨x, hx, (le_max_left _ _).trans_lt ht, fun j hj n hn z hz ↦
      (hv (mem_iUnion₂.mpr ⟨j, hj, mem_iUnion₂.mpr ⟨n, hn, hz⟩⟩)).trans_lt
        ((le_max_right _ _).trans_lt ht)⟩
  choose x hx hm hs using hw
  obtain ⟨b, h0⟩ := (hb 0).nonempty
  let y : ℕ → ℕ := Nat.rec b x
  have hy : StrictMono y := strictMono_nat_of_lt_succ fun i ↦ hm i (y i)
  have hmem (i) : y i ∈ B i := by
    cases i with
    | zero => exact h0
    | succ i => exact hx i (y i)
  refine ⟨range y, fun i hi ↦ hi (hmem i) (mem_range_self _), fun e he ↦ ?_⟩
  obtain ⟨j, hj⟩ := hq ⟨e, he⟩
  filter_upwards [eventually_gt_atTop (y j)] with n hn
  have hle {i k} (hi : y i ∈ block e n) (hk : y k ∈ block e n) : k ≤ i := by
    have hni : n ≤ y i := by
      obtain ⟨r, _, hr⟩ := hi
      exact (Nat.left_le_pair n r).trans (((S.preserve e he).1.id_le _).trans_eq hr)
    have hji : j ≤ i := (hy.lt_iff_lt.mp (hn.trans_le hni)).le
    by_contra! hlt
    have hl := hs i (y i) j hji n hni (y k) (by rw [hj]; exact hk)
    exact hl.not_ge (hy.monotone hlt)
  rintro _ ⟨hi, i, rfl⟩ _ ⟨hk, k, rfl⟩
  exact congrArg y (le_antisymm (hle hk hi) (hle hi hk))

private theorem hit (S : Stage) (B : ℕ → Set ℕ) :
    ∃ T : Stage, Extends S T ∧ ((∀ i, (B i).Infinite) →
      ∃ U ∈ T.F, ∀ i, ¬ B i ⊆ U) := by
  by_cases h : ∀ i, (B i).Infinite
  · obtain ⟨H, hB, hh⟩ := thin S B h
    let := S.gen
    let G := S.F ⊓ Filter.principal Hᶜ
    have hp : ∀ e ∈ S.Q, Protected G e := by
      intro e he
      refine ⟨(S.preserve _ he).1, fun U hu k ↦ ?_⟩
      have hmem := mem_inf_principal.mp hu
      filter_upwards [(S.preserve _ he).2 _ hmem (k + 1), hh e he] with n hn hs
      let C := block e n ∩ {x | x ∈ Hᶜ → x ∈ U}
      have hc : C.Finite := (block_finite e n).inter_of_left _
      have hle : (C ∩ H).ncard ≤ 1 :=
        (ncard_le_one_iff (hc.inter_of_left _)).mpr
          fun ha hb ↦ hs ⟨ha.1.1, ha.2⟩ ⟨hb.1.1, hb.2⟩
      have heq := ncard_inter_add_ncard_sdiff_eq_ncard C H hc
      change k + 1 ≤ C.ncard at hn
      have hsub : C \ H ⊆ block e n ∩ U := fun _ hx ↦ ⟨hx.1.1, hx.1.2 hx.2⟩
      exact le_trans (by omega) (ncard_le_ncard hsub ((block_finite _ _).inter_of_left _))
    let T : Stage := { S with
      F := G
      gen := inferInstanceAs (S.F ⊓ Filter.principal Hᶜ).IsCountablyGenerated
      cof := inf_le_left.trans S.cof
      preserve := hp }
    exact ⟨T, ⟨inf_le_left, Subset.rfl⟩, fun _ ↦
      ⟨Hᶜ, le_principal_iff.mp inf_le_right, hB⟩⟩
  exact ⟨S, ⟨le_rfl, Subset.rfl⟩, fun hh ↦ (h hh).elim⟩

private abbrev Test := ℕ → Set ℕ

private def Answers (S : Stage) (A : Test) : Prop :=
  ((∀ n, Positive S.F (A n)) → ∃ e : ℕ → ℕ, (∀ n, e n ∈ A n) ∧ e ∈ S.Q) ∧
  ((∀ n, (A n).Infinite) → ∃ U ∈ S.F, ∀ n, ¬ A n ⊆ U)

private def Chain {ι : Type} [LinearOrder ι] (p : ι → Stage) : Prop :=
  ∀ i j, i ≤ j → Extends (p i) (p j)

private theorem appears {ι : Type} [LinearOrder ι] [Nonempty ι] {p : ι → Stage}
    (h : Chain p) {A : Set ℕ} (ha : A ∈ ⨅ i, (p i).F) : ∃ i, A ∈ (p i).F := by
  have hd : Directed (· ≥ ·) (fun i ↦ (p i).F) := fun i j ↦
    ⟨max i j, (h _ _ (le_max_left i j)).1, (h _ _ (le_max_right i j)).1⟩
  exact (mem_iInf_of_directed hd _).mp ha

private theorem persists {ι : Type} [LinearOrder ι] [Nonempty ι] {p : ι → Stage}
    (h : Chain p) {e : ℕ → ℕ} (he : e ∈ ⋃ i, (p i).Q) :
    Protected (⨅ i, (p i).F) e := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp he
  refine ⟨((p i).preserve _ hi).1, fun U hu ↦ ?_⟩
  obtain ⟨j, hj⟩ := appears h hu
  exact ((p (max i j)).preserve _ ((h _ _ (le_max_left i j)).2 hi)).2 U
    ((h _ _ (le_max_right i j)).1 hj)

private theorem upper {ι : Type} [LinearOrder ι] [Countable ι] {p : ι → Stage}
    (h : Chain p) : ∃ T : Stage, ∀ i, Extends (p i) T := by
  cases isEmpty_or_nonempty ι with
  | inl he => exact ⟨start, fun i ↦ isEmptyElim i⟩
  | inr hn =>
    let i := Classical.choice hn
    let : ∀ j, (p j).F.IsCountablyGenerated := fun j ↦ (p j).gen
    let T : Stage := {
      F := ⨅ j, (p j).F
      Q := ⋃ j, (p j).Q
      gen := inferInstance
      cof := (iInf_le _ i).trans (p i).cof
      count := countable_iUnion fun j ↦ (p j).count
      one := mem_iUnion.mpr ⟨i, (p i).one⟩
      preserve := fun _ hp ↦ persists h hp }
    exact ⟨T, fun j ↦ ⟨iInf_le _ j, subset_iUnion (fun i ↦ (p i).Q) j⟩⟩

private theorem advance (A : Test) (a : OmegaOne) (p : Iio a → Stage)
    (h : Chain p) : ∃ T : Stage, (∀ i, Extends (p i) T) ∧ Answers T A := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨S, hS⟩ := upper h
  obtain ⟨R, hr, hsel⟩ := protect S A
  obtain ⟨T, ht, hh⟩ := hit R A
  refine ⟨T, fun i ↦ (hS i).trans (hr.trans ht), fun hp ↦ ?_, hh⟩
  obtain ⟨e, he, hq⟩ := hsel fun n U hu ↦ hp n U ((hr.trans ht).1 hu)
  exact ⟨e, he, ht.2 hq⟩

private noncomputable def next (A : Test) (a : OmegaOne) (p : Iio a → Stage) : Stage := by
  classical
  exact if h : Chain p then (advance A a p h).choose else start

private theorem next_spec (A : Test) (a : OmegaOne) (p : Iio a → Stage) (h : Chain p) :
    (∀ i, Extends (p i) (next A a p)) ∧ Answers (next A a p) A := by
  classical
  simp only [next, dite_eq_left h]
  exact (advance A a p h).choose_spec

private noncomputable def stages (C : OmegaOne → Test) : OmegaOne → Stage :=
  wellFounded_lt.fix fun a old ↦ next (C a) a (fun i ↦ old i i.property)

private theorem stages_spec (C : OmegaOne → Test) (a : OmegaOne) :
    (∀ i, i ≤ a → Extends (stages C i) (stages C a)) ∧ Answers (stages C a) (C a) := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    let p : Iio a → Stage := fun i ↦ stages C i
    have hc : Chain p := fun i j hij ↦ (ih j j.property).1 i hij
    have he : stages C a = next (C a) a p := by
      rw [stages, WellFounded.fix_eq]
      rfl
    obtain ⟨het, ha⟩ := next_spec (C a) a p hc
    rw [← he] at het ha
    refine ⟨?_, ha⟩
    intro i hi
    rcases hi.eq_or_lt with rfl | hi
    · exact ⟨le_rfl, Subset.rfl⟩
    · exact het ⟨i, hi⟩

private theorem enumerate (hCH : continuum.{0} = aleph 1) :
    ∃ C : OmegaOne → Test, Function.Surjective C := by
  have h : #Test = #OmegaOne := by
    change #(ℕ → Set ℕ) = #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [mk_toType, Ordinal.card_omega, mk_arrow, mk_set, lift_id, lift_id, mk_nat,
      two_power_aleph0, continuum_power_aleph0, hCH]
  obtain ⟨e⟩ := h.le
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Under CH, one filter has both positive selections with large blocks and
no countable refinement by infinite sets. -/
theorem exists_good (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ F : Filter ℕ, Good F := by
  obtain ⟨C, hC⟩ := enumerate hCH
  let p := stages C
  have hc : Chain p := fun i j hij ↦ (stages_spec C j).1 i hij
  let F := ⨅ i, (p i).F
  have hle (i : OmegaOne) : F ≤ (p i).F := iInf_le _ i
  refine ⟨F, ?_, (hle ⊥).trans (p ⊥).cof, ?_, ?_⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    intro A ha
    obtain ⟨i, hi⟩ := appears hc ha
    exact (p i).proper.nonempty_of_mem hi
  · intro A ha
    obtain ⟨i, hi⟩ := hC A
    have h := (stages_spec C i).2
    rw [hi] at h
    obtain ⟨e, he, hr⟩ := h.1 fun n U hu ↦ ha n U (hle i hu)
    exact ⟨e, he, persists hc (mem_iUnion.mpr ⟨i, hr⟩)⟩
  · intro B hb
    obtain ⟨i, hi⟩ := hC B
    have h := (stages_spec C i).2
    rw [hi] at h
    obtain ⟨U, hu, hB⟩ := h.2 hb
    exact ⟨U, hle i hu, hB⟩

end TopologyByExample.HittingFilter
