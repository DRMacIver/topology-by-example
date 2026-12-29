/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# Almost disjoint families with a selection property for finite tuples

Assign a column to each member of an almost disjoint family on the naturals.
Under CH we arrange for maximality on the naturals, together with a selection
property when the sets are lifted into their respective columns. The distinction
between these two conditions gives the different behaviour of finite and countable
powers in TBE-OP-4953 and TBE-OP-4954.

At each stage we protect a sequence of finite tuples by adding a single row.
We use a column visited only finitely often, and include in the new row every
coordinate projection that still needs protection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileColumns

/-- A column and a subset of the naturals assigned to this column. -/
abbrev Row := ℕ × Set ℕ

/-- The isolated points covered by a row. -/
def trace (a : Row) := {n : ℕ | n.unpair.1 = a.1 ∧ n.unpair.2 ∈ a.2}

@[simp] theorem pair_mem (i m : ℕ) (a : Row) :
    Nat.pair i m ∈ trace a ↔ i = a.1 ∧ m ∈ a.2 := by simp [trace]

/-- Distinct rows have almost disjoint supports, even across columns. -/
def Separate (A : Set Row) : Prop := A.Pairwise fun a b ↦ (a.2 ∩ b.2).Finite

/-- A natural parameter and a tuple of coded isolated points. -/
abbrev Test (k : ℕ) := ℕ × (Fin k → ℕ)

variable {k : ℕ} {A : Set Row} {R : Set (Test k)}

/-- Every finite list of rows admits arbitrarily far tuples avoiding it. -/
def Eligible (A : Set Row) (R : Set (Test k)) : Prop :=
  ∀ m : ℕ, ∀ F ⊆ A, F.Finite → ∃ p ∈ R, m ≤ p.1 ∧
    ∀ i, m ≤ p.2 i ∧ ∀ a ∈ F, p.2 i ∉ trace a

/-- One sequence simultaneously escapes every row. -/
def Selected (A : Set Row) (R : Set (Test k)) : Prop :=
  ∃ p : ℕ → Test k, (∀ n, p n ∈ R ∧ n ≤ (p n).1 ∧ ∀ i, n ≤ (p n).2 i) ∧
    ∀ a ∈ A, ∀ i, ∀ᶠ n in atTop, (p n).2 i ∉ trace a

/-- The family of rows required for the compactum. -/
structure System (A : Set Row) : Prop where
  /-- Almost disjoint supports. -/
  separate : Separate A
  /-- No finite union of supports is cofinite. -/
  escape : ∀ F ⊆ A, F.Finite → ∀ m, ∃ n ≥ m, ∀ a ∈ F, n ∉ a.2
  /-- Maximality before lifting the supports into their columns. -/
  meets : ∀ B : Set ℕ, B.Infinite → ∃ a ∈ A, (B ∩ a.2).Infinite
  /-- Selection in every finite arity after the lift. -/
  select : ∀ k, ∀ R : Set (Test k), Eligible A R → Selected A R

/-- Encounter every member of a countable family in a finite approximation. -/
theorem eventually_finite {X : Type} {s : Set X} (E : FiniteExhaustion s) {x : X}
    (hx : x ∈ s) : ∀ᶠ n in atTop, x ∈ E n := by
  have : x ∈ ⋃ n, E n := by rw [E.iUnion_eq]; exact hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp this
  exact (eventually_ge_atTop n).mono fun _ h ↦ E.mono h hn

private theorem initial (hc : A.Countable) (hr : Eligible A R) : Selected A R := by
  let E := hc.finiteExhaustion
  have hs (m : ℕ) : E m ⊆ A := (subset_iUnion (fun n ↦ E n) m).trans E.iUnion_eq.subset
  choose p hp hm ha using fun n ↦ hr n _ (hs n) (E.finite n)
  exact ⟨p, fun n ↦ ⟨hp n, hm n, fun i ↦ (ha n i).1⟩, fun a h i ↦
    (eventually_finite E h).mono fun n hn ↦ (ha n i).2 a hn⟩

private def Decided (f : ℕ → ℕ) (U : Set (Set ℕ)) (s : Set ℕ) : Prop :=
  (∃ a ∈ U, ∀ n ∈ s, f n ∈ a) ∨ ∀ a ∈ U, {n ∈ s | f n ∈ a}.Finite

private theorem Decided.mono {f : ℕ → ℕ} {U : Set (Set ℕ)} {s t : Set ℕ}
    (h : Decided f U s) (ht : t ⊆ s) : Decided f U t := by
  rcases h with ⟨b, hb, hh⟩ | h
  · exact Or.inl ⟨b, hb, fun n hn ↦ hh n (ht hn)⟩
  exact Or.inr fun a ha ↦ (h _ ha).subset fun _ hn ↦ ⟨ht hn.1, hn.2⟩

private theorem thin (f : Fin k → ℕ → ℕ) (U : Set (Set ℕ)) {s : Set ℕ}
    (hs : s.Infinite) : ∃ t ⊆ s, t.Infinite ∧ ∀ i, Decided (f i) U t := by
  classical
  suffices ∀ F : Finset (Fin k), ∃ t ⊆ s, t.Infinite ∧ ∀ i ∈ F, Decided (f i) U t by
    simpa using this Finset.univ
  intro F
  induction F using Finset.induction_on with
  | empty => exact ⟨s, Subset.rfl, hs, by simp⟩
  | @insert i F _ ih =>
    obtain ⟨t, ht, hi, hd⟩ := ih
    by_cases h : ∀ a ∈ U, {n ∈ t | f i n ∈ a}.Finite
    · refine ⟨t, ht, hi, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact Or.inr h
      exact hd j hj
    push Not at h
    obtain ⟨a, ha, hinf⟩ := h
    let v := {n ∈ t | f i n ∈ a}
    have hv : v ⊆ t := fun _ hn ↦ hn.1
    refine ⟨v, hv.trans ht, hinf, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact Or.inl ⟨a, ha, fun _ hn ↦ hn.2⟩
    exact (hd j hj).mono hv

private theorem insert_row (hs : Separate A) (b : Row)
    (hb : ∀ a ∈ A, (b.2 ∩ a.2).Finite) : Separate (insert b A) := by
  intro a ha c hc hn
  rcases ha with rfl | ha <;> rcases hc with rfl | hc
  · exact (hn rfl).elim
  · exact hb _ hc
  · rw [inter_comm]
    exact hb _ ha
  exact hs ha hc hn

private theorem columns (f : Fin k → ℕ → ℕ) {s : Set ℕ} (hs : s.Infinite)
    (hf : ∀ i, Decided (f i) (range fun c ↦ {c}) s) :
    ∃ j, ∀ i, {n ∈ s | f i n = j}.Finite := by
  have h (i) : ∃ j, ∀ c ≠ j, {n ∈ s | f i n = c}.Finite := by
    rcases hf i with ⟨_, ⟨b, rfl⟩, hh⟩ | hh
    · exact ⟨b, fun c hc ↦ (finite_empty (α := ℕ)).subset
        fun n hn ↦ (hc (hn.2.symm.trans (hh n hn.1))).elim⟩
    exact ⟨0, fun c _ ↦ hh {c} (mem_range_self _)⟩
  choose j hj using h
  obtain ⟨m, -, hm⟩ := hs.exists_notMem_finite (finite_range j)
  exact ⟨m, fun i ↦ hj i m fun he ↦ hm ⟨i, he.symm⟩⟩

private theorem supports (f : Fin k → ℕ → ℕ) {s : Set ℕ}
    (hf : ∀ i, Decided (f i) (Prod.snd '' A) s) :
    ∃ B : Set ℕ, (∀ a ∈ A, (B ∩ a.2).Finite) ∧
      ∀ i, (∃ a ∈ A, f i '' s ⊆ a.2) ∨ f i '' s ⊆ B := by
  let J := {i | ¬∃ a ∈ A, f i '' s ⊆ a.2}
  let B := ⋃ i ∈ J, f i '' s
  refine ⟨B, ?_, fun i ↦ or_iff_not_imp_left.mpr fun hi _ hn ↦
    mem_iUnion₂.mpr ⟨i, hi, hn⟩⟩
  intro a ha
  have h (i) (hi : i ∈ J) : (f i '' s ∩ a.2).Finite := by
    rcases hf i with ⟨_, ⟨b, hb, rfl⟩, h⟩ | h
    · exact (hi ⟨b, hb, image_subset_iff.mpr h⟩).elim
    refine ((h _ (mem_image_of_mem _ ha)).image (f i)).subset ?_
    rintro _ ⟨⟨n, hn, rfl⟩, hna⟩
    exact ⟨n, ⟨hn, hna⟩, rfl⟩
  refine ((toFinite J).biUnion h).subset ?_
  rintro n ⟨hn, hna⟩
  obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp hn
  exact mem_iUnion₂.mpr ⟨i, hi, hni, hna⟩

private theorem finite_avoid {F : Set ℕ} (hf : F.Finite) {u : ℕ → ℕ}
    (hu : Tendsto u atTop atTop) : ∀ᶠ n in atTop, u n ∉ F :=
  hu.eventually (by rw [← Nat.cofinite_eq_atTop]; exact hf.eventually_cofinite_notMem)

private def Protected (A : Set Row) (R : Set (Test k)) :=
  ∀ D, A ⊆ D → Separate D → Eligible D R → Selected D R

private theorem protect (hc : A.Countable) (hs : Separate A) (R : Set (Test k)) :
    ∃ C, A ⊆ C ∧ C.Countable ∧ Separate C ∧ Protected C R := by
  by_cases h : Eligible A R
  case neg =>
    refine ⟨A, Subset.rfl, hc, hs, fun D hd _ hr ↦ ?_⟩
    exact (h fun m F hF ↦ hr m F (hF.trans hd)).elim
  obtain ⟨p, hp, ha⟩ := initial hc h
  let f (i : Fin k) (n : ℕ) := ((p n).2 i).unpair.1
  let g (i : Fin k) (n : ℕ) := ((p n).2 i).unpair.2
  obtain ⟨s, -, hs', hf⟩ := thin f (range fun c ↦ {c}) infinite_univ
  obtain ⟨t, hts, ht, hg⟩ := thin g (Prod.snd '' A) hs'
  obtain ⟨j, hj⟩ := columns f ht fun i ↦ (hf i).mono hts
  obtain ⟨B, hb, hcov⟩ := supports g hg
  let b : Row := (j, B)
  let C := insert b A
  have covers (i) : ∃ a ∈ C, g i '' t ⊆ a.2 := by
    rcases hcov i with ⟨a, h, hv⟩ | hv
    · exact ⟨a, Or.inr h, hv⟩
    exact ⟨b, Or.inl rfl, hv⟩
  choose u hu hu' using ht.exists_gt
  have ul : Tendsto u atTop atTop := tendsto_atTop_mono (fun n ↦ (hu' n).le) tendsto_id
  refine ⟨C, subset_insert _ _, hc.insert b, insert_row hs b hb, fun D hd hD _ ↦ ?_⟩
  refine ⟨fun n ↦ p (u n), fun n ↦ ⟨(hp _).1, (hu' n).le.trans (hp _).2.1,
    fun i ↦ (hu' n).le.trans ((hp _).2.2 i)⟩, fun a had i ↦ ?_⟩
  by_cases hac : a ∈ C
  · rcases hac with rfl | ho
    · exact (finite_avoid (hj i) ul).mono fun n hn h ↦ hn ⟨hu n, h.1⟩
    exact ul.eventually (ha a ho i)
  obtain ⟨c, hcc, hgc⟩ := covers i
  have hf' := (hD had (hd hcc) (fun he ↦ hac (he.symm ▸ hcc))).image (Nat.pair a.1)
  have hv : Tendsto (fun n ↦ (p (u n)).2 i) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (hp (u n)).2.2 i) ul
  refine (finite_avoid hf' hv).mono fun n hn h ↦ hn ?_
  refine ⟨g i (u n), ⟨h.2, hgc (mem_image_of_mem _ (hu n))⟩, ?_⟩
  rw [← h.1]
  exact Nat.pair_unpair _

private def seed (j : ℕ) : Row := (j, {n | n.unpair.1 = j})

private theorem separate_seed : Separate (range seed) := by
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact (finite_empty (α := ℕ)).subset fun _ hn ↦
    (h (congrArg seed (Eq.trans (Eq.symm hn.1) hn.2))).elim

private theorem escape (hs : Separate A) (h : range seed ⊆ A) (F : Set Row)
    (hF : F ⊆ A) (hf : F.Finite) (m : ℕ) : ∃ n ≥ m, ∀ a ∈ F, n ∉ a.2 := by
  obtain ⟨j, -, hj⟩ := infinite_univ.exists_notMem_finite (hf.image Prod.fst)
  have ht (a) (ha : a ∈ F) : ((seed j).2 ∩ a.2).Finite :=
    hs (h (mem_range_self j)) (hF ha) fun e ↦ hj ⟨a, ha, congrArg Prod.fst e.symm⟩
  have hi : (seed j).2.Infinite := infinite_of_forall_exists_gt fun M ↦
    ⟨Nat.pair j (M + 1), by simp [seed], (Nat.lt_succ_self _).trans_le (Nat.right_le_pair _ _)⟩
  obtain ⟨n, hn, hn'⟩ := hi.exists_notMem_finite ((hf.biUnion ht).union (finite_Iio m))
  exact ⟨n, le_of_not_gt fun he ↦ hn' (Or.inr he),
    fun a ha hna ↦ hn' (Or.inl (mem_iUnion₂.mpr ⟨a, ha, hn, hna⟩))⟩

private abbrev ColumnTask := Σ k, Set (Test k)

private def Done (A : Set Row) (B : Set ℕ) (T : ColumnTask) (C : Set Row) :=
  A ⊆ C ∧ (A.Countable → Separate A → C.Countable ∧ Separate C ∧
    (B.Infinite → ∃ a ∈ C, (B ∩ a.2).Infinite) ∧ Protected C T.2)

private theorem exists_done (A : Set Row) (B : Set ℕ) (T : ColumnTask) :
    ∃ C, Done A B T C := by
  by_cases h : A.Countable ∧ Separate A
  case neg => exact ⟨A, Subset.rfl, fun hc hs ↦ (h ⟨hc, hs⟩).elim⟩
  have hplus : ∃ D, A ⊆ D ∧ D.Countable ∧ Separate D ∧
      (B.Infinite → ∃ a ∈ D, (B ∩ a.2).Infinite) := by
    by_cases hd : ∀ a ∈ A, (B ∩ a.2).Finite
    · exact ⟨insert (0, B) A, subset_insert _ _, h.1.insert _, insert_row h.2 _ hd,
        fun hb ↦ ⟨_, Or.inl rfl, by simpa using hb⟩⟩
    push Not at hd
    exact ⟨A, Subset.rfl, h.1, h.2, fun _ ↦ hd⟩
  obtain ⟨D, had, hd, hs, hb⟩ := hplus
  obtain ⟨C, hdc, hc, hsep, hp⟩ := protect hd hs T.2
  refine ⟨C, had.trans hdc, fun _ _ ↦ ⟨hc, hsep, ?_, hp⟩⟩
  intro hB
  obtain ⟨a, ha, hm⟩ := hb hB
  exact ⟨a, hdc ha, hm⟩

section Recursion

variable (B : OmegaOne → Set ℕ) (T : OmegaOne → Σ k, Set (Test k))

private noncomputable def stage (B : OmegaOne → Set ℕ) (T : OmegaOne → ColumnTask) :
    OmegaOne → Set Row := by
  classical
  exact (wellFounded_lt (α := OmegaOne)).fix (C := fun _ ↦ Set Row) fun a old ↦
    (exists_done (range seed ∪ ⋃ b, ⋃ h : b < a, old b h) (B a) (T a)).choose

private theorem stage_done (a : OmegaOne) :
    Done (range seed ∪ ⋃ b < a, stage B T b) (B a) (T a) (stage B T a) := by
  conv => arg 4; rw [stage, WellFounded.fix_eq]
  exact (exists_done (range seed ∪ ⋃ b < a, stage B T b) (B a) (T a)).choose_spec

private theorem stage_mono : Monotone (stage B T) := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | h
  · exact Subset.rfl
  exact fun _ hc ↦ (stage_done B T b).1 (Or.inr (mem_iUnion₂.mpr ⟨a, h, hc⟩))

private theorem earlier_separate (S : Set OmegaOne) (hs : ∀ a ∈ S, Separate (stage B T a)) :
    Separate (range seed ∪ ⋃ a ∈ S, stage B T a) := by
  have hseed (a) : range seed ⊆ stage B T a := fun _ h ↦ (stage_done B T a).1 (Or.inl h)
  intro x hx y hy hn
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact separate_seed hx hy hn
  · obtain ⟨b, hb, hby⟩ := mem_iUnion₂.mp hy
    exact hs b hb (hseed b hx) hby hn
  · obtain ⟨a, ha, hax⟩ := mem_iUnion₂.mp hx
    exact hs a ha hax (hseed a hy) hn
  obtain ⟨a, ha, hax⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hby⟩ := mem_iUnion₂.mp hy
  rcases le_total a b with h | h
  · exact hs b hb (stage_mono B T h hax) hby hn
  exact hs a ha hax (stage_mono B T h hby) hn

private theorem stage_result (a : OmegaOne) :
    (stage B T a).Countable ∧ Separate (stage B T a) ∧
      ((B a).Infinite → ∃ r ∈ stage B T a, (B a ∩ r.2).Infinite) ∧
      Protected (stage B T a) (T a).2 := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    exact (stage_done B T a).2 ((countable_range seed).union
      ((OmegaOne.countable_Iio a).biUnion fun b hb ↦ (ih b hb).1))
      (earlier_separate B T (Iio a) fun b hb ↦ (ih b hb).2.1)

end Recursion

open Cardinal

private theorem enumerate {X : Type} [Nonempty X] (hc : #X ≤ 𝔠)
    (ch : continuum.{0} = aleph 1) : ∃ f : OmegaOne → X, Function.Surjective f := by
  have h : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ : Nonempty (X ↪ OmegaOne) := (Cardinal.le_def _ _).mp (by rwa [h, ← ch])
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH gives an almost disjoint system whose columns admit simultaneous escape
for finite tuples. -/
theorem system_of_ch (ch : continuum.{0} = aleph 1) : ∃ A, System A := by
  have hB : #(Set ℕ) ≤ 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]
  have hT : #ColumnTask ≤ 𝔠 := by
    rw [ColumnTask, mk_sigma]
    refine (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_nat.le.trans aleph0_le_continuum)
      (ciSup_le' fun k ↦ (?_ : _ ≤ 𝔠))).trans (mul_eq_self aleph0_le_continuum).le)
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨B, hb⟩ := enumerate hB ch
  obtain ⟨T, ht⟩ := enumerate hT ch
  let A := range seed ∪ ⋃ a ∈ (Set.univ : Set OmegaOne), stage B T a
  have hsub (a) : stage B T a ⊆ A :=
    fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨a, mem_univ _, h⟩)
  have hs : Separate A := earlier_separate B T _ fun a _ ↦ (stage_result B T a).2.1
  refine ⟨A, hs, escape hs subset_union_left, ?_, ?_⟩
  · intro C hc
    obtain ⟨a, rfl⟩ := hb C
    obtain ⟨r, hr, he⟩ := (stage_result B T a).2.2.1 hc
    exact ⟨r, hsub a hr, he⟩
  intro k R hr
  obtain ⟨a, he⟩ := ht ⟨k, R⟩
  have hp := (stage_result B T a).2.2.2
  rw [he] at hp
  exact hp A (hsub a) hs hr

end TopologyByExample.OpenProblems.Resolved.ProfileColumns
