/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.Filter.CountablyGenerated
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A filter with prescribed gaps and a selection property under CH

At each countable stage, record families of finite sets which must meet
every filter member by containment. Interleaving finite witnesses with
gaps preserves these requirements as the filter grows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.GapFilter

/-- A proper filter containing every cofinite set. -/
def CofiniteBasis (F : Filter ℕ) : Prop := F.NeBot ∧ F ≤ Filter.cofinite

/-- For each function some filter member avoids arbitrarily late prescribed intervals. -/
def Gaps (F : Filter ℕ) : Prop :=
  ∀ f : ℕ → ℕ, ∃ A ∈ F, ∀ k : ℕ, ∃ n ≥ k, Disjoint A (Set.Icc n (f n))

/-- One finite set can be chosen per family so that every filter member contains a choice. -/
def Rothberger (F : Filter ℕ) : Prop :=
  ∀ P : ℕ → Set (Finset ℕ), (∀ n, ∀ A ∈ F, ∃ s ∈ P n, (s : Set ℕ) ⊆ A) →
    ∃ s : ℕ → Finset ℕ, (∀ n, s n ∈ P n) ∧ ∀ A ∈ F, ∃ n, (s n : Set ℕ) ⊆ A

private abbrev Family := Set (Finset ℕ)

/-- Every filter member contains a member of this family. -/
private def Positive (F : Filter ℕ) (P : Family) : Prop :=
  ∀ A ∈ F, ∃ s ∈ P, (s : Set ℕ) ⊆ A

private def singletons : Family := range (fun n : ℕ ↦ ({n} : Finset ℕ))

/-- A filter and the countable family of requirements to be preserved. -/
private structure Stage where
  F : Filter ℕ
  Q : Set Family
  gen : F.IsCountablyGenerated
  cof : F ≤ Filter.cofinite
  count : Q.Countable
  one : singletons ∈ Q
  pos : ∀ P ∈ Q, Positive F P

private theorem Stage.proper (S : Stage) : S.F.NeBot := by
  apply forall_mem_nonempty_iff_neBot.mp
  intro A hA
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := S.pos _ S.one A hA
  exact ⟨n, hn (by simp)⟩

private def start : Stage where
  F := atTop
  Q := {singletons}
  gen := inferInstance
  cof := atTop_le_cofinite
  count := countable_singleton _
  one := rfl
  pos := by
    rintro _ rfl A hA
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hA
    exact ⟨_, ⟨n, rfl⟩, by simpa using hn⟩

private def Extends (S T : Stage) : Prop := T.F ≤ S.F ∧ S.Q ⊆ T.Q

private theorem Extends.trans {S T U : Stage} (h : Extends S T) (g : Extends T U) :
    Extends S U := ⟨g.1.trans h.1, h.2.trans g.2⟩

private abbrev Challenge := (ℕ → ℕ) × (ℕ → Family)

/-- An extension answering both parts of a challenge. -/
private def Answers (T : Stage) (C : Challenge) : Prop :=
  (∃ A ∈ T.F, ∀ k : ℕ, ∃ n ≥ k, Disjoint A (Set.Icc n (C.1 n))) ∧
  ((∀ i, Positive T.F (C.2 i)) →
    ∃ s : ℕ → Finset ℕ, (∀ i, s i ∈ C.2 i) ∧ range s ∈ T.Q)

/-- Choose once for each basic set and protect the whole range at later stages. -/
private theorem protect (S : Stage) (P : ℕ → Family) :
    ∃ T : Stage, Extends S T ∧ ((∀ i, Positive S.F (P i)) →
      ∃ s : ℕ → Finset ℕ, (∀ i, s i ∈ P i) ∧ range s ∈ T.Q) := by
  by_cases h : ∀ i, Positive S.F (P i)
  · let := S.gen
    obtain ⟨B, hB⟩ := S.F.exists_antitone_basis
    choose s hmem hsub using fun i ↦ h i _ (hB.mem i)
    have hr : Positive S.F (range s) := by
      intro A hA
      obtain ⟨i, hi⟩ := hB.mem_iff.mp hA
      exact ⟨s i, mem_range_self i, (hsub i).trans hi⟩
    let T : Stage := {
      S with
      Q := insert (range s) S.Q
      count := S.count.insert _
      one := mem_insert_of_mem _ S.one
      pos := by
        rintro U (rfl | hu)
        · exact hr
        · exact S.pos _ hu }
    exact ⟨T, ⟨le_rfl, subset_insert _ _⟩, fun _ ↦ ⟨s, hmem, mem_insert _ _⟩⟩
  · exact ⟨S, ⟨le_rfl, Subset.rfl⟩, fun hh ↦ (h hh).elim⟩

/-- Choose a moving lower bound on finite witnesses so their union has prescribed gaps. -/
private theorem separate (f : ℕ → ℕ) (W : ℕ → ℕ → Finset ℕ)
    (hw : ∀ i m, (W i m : Set ℕ) ⊆ Ici m) :
    ∃ u : ℕ → ℕ, ∀ k : ℕ, ∃ n ≥ k,
      Disjoint (⋃ i, (W i (u i) : Set ℕ)) (Set.Icc n (f n)) := by
  let b (i m : ℕ) := m + (W i m).sup id + 1
  let u : ℕ → ℕ := Nat.rec 0 (fun i m ↦ max (b i m) (f (b i m)) + 1)
  have hu (i : ℕ) : u (i + 1) = max (b i (u i)) (f (b i (u i))) + 1 := rfl
  have hb (i m : ℕ) : m < b i m := by unfold b; omega
  have hlt (i : ℕ) : b i (u i) < u (i + 1) := by rw [hu]; omega
  have hmono : StrictMono u :=
    strictMono_nat_of_lt_succ fun i ↦ (hb _ _).trans (hlt i)
  refine ⟨u, fun k ↦ ⟨b k (u k), (hmono.id_le k).trans (hb _ _).le, ?_⟩⟩
  apply Set.disjoint_left.mpr
  intro x hx hmem
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  rcases hmem with ⟨hx₁, hx₂⟩
  rcases lt_trichotomy i k with hik | rfl | hki
  · have hle : x ≤ (W i (u i)).sup id := Finset.le_sup (f := id) hi
    have h₁ := (hlt i).trans_le (hmono.monotone hik)
    have h₂ := hb k (u k)
    unfold b at h₁
    omega
  · have hle : x ≤ (W i (u i)).sup id := Finset.le_sup (f := id) hi
    unfold b at hx₁
    omega
  · have hle : u i ≤ x := hw i _ hi
    have h₁ : u (k + 1) ≤ u i := hmono.monotone hki
    rw [hu] at h₁
    omega

/-- Adjoin a set with gaps after arranging a witness for every requirement and basis term. -/
private theorem thin (S : Stage) (f : ℕ → ℕ) :
    ∃ T : Stage, Extends S T ∧ ∃ A ∈ T.F, ∀ k : ℕ, ∃ n ≥ k, Disjoint A (Set.Icc n (f n)) := by
  let := S.gen
  let : Countable S.Q := S.count.to_subtype
  let : Nonempty S.Q := ⟨⟨singletons, S.one⟩⟩
  obtain ⟨B, hB⟩ := S.F.exists_antitone_basis
  obtain ⟨e, he⟩ := exists_surjective_nat (S.Q × ℕ)
  have htail (m : ℕ) : Ici m ∈ S.F := S.cof (by
    rw [Nat.cofinite_eq_atTop]
    exact Ici_mem_atTop _)
  choose W hw hsub using fun i m ↦
    S.pos _ (e i).1.property _ (inter_mem (hB.mem (e i).2) (htail m))
  obtain ⟨u, hu⟩ := separate f W fun i m ↦ (hsub i m).trans inter_subset_right
  let A := ⋃ i, (W i (u i) : Set ℕ)
  let G := S.F ⊓ Filter.principal A
  have hp : ∀ P ∈ S.Q, Positive G P := by
    intro P hP V hV
    obtain ⟨j, hj⟩ := hB.mem_iff.mp (mem_inf_principal.mp hV)
    obtain ⟨i, hi⟩ := he (⟨P, hP⟩, j)
    refine ⟨W i (u i), by simpa [hi] using hw i (u i), ?_⟩
    intro x hx
    have hb : x ∈ B j := by simpa [hi] using (hsub i (u i) hx).1
    exact hj hb (mem_iUnion.mpr ⟨i, hx⟩)
  let T : Stage := { S with
    F := G
    gen := inferInstanceAs (S.F ⊓ Filter.principal A).IsCountablyGenerated
    cof := inf_le_left.trans S.cof
    pos := hp }
  exact ⟨T, ⟨inf_le_left, Subset.rfl⟩, A, le_principal_iff.mp inf_le_right, hu⟩

private theorem advance (S : Stage) (C : Challenge) :
    ∃ T : Stage, Extends S T ∧ Answers T C := by
  obtain ⟨U, hu, hsel⟩ := protect S C.2
  obtain ⟨T, ht, hgap⟩ := thin U C.1
  have he := hu.trans ht
  refine ⟨T, he, hgap, fun hp ↦ ?_⟩
  obtain ⟨s, hs, hr⟩ := hsel fun i A ha ↦ hp i A (he.1 ha)
  exact ⟨s, hs, ht.2 hr⟩

private def Chain {ι : Type} [LinearOrder ι] (p : ι → Stage) : Prop :=
  ∀ i j, i ≤ j → Extends (p i) (p j)

/-- Every filter member is present at a single stage of a nonempty chain. -/
private theorem appears {ι : Type} [LinearOrder ι] [Nonempty ι] {p : ι → Stage}
    (h : Chain p) {A : Set ℕ} (ha : A ∈ ⨅ i, (p i).F) : ∃ i, A ∈ (p i).F := by
  have hd : Directed (· ≥ ·) (fun i ↦ (p i).F) := fun i j ↦
    ⟨max i j, (h _ _ (le_max_left i j)).1, (h _ _ (le_max_right i j)).1⟩
  exact (mem_iInf_of_directed hd _).mp ha

/-- The union of a chain of filter families still satisfies every recorded requirement. -/
private theorem persists {ι : Type} [LinearOrder ι] [Nonempty ι] {p : ι → Stage}
    (h : Chain p) {P : Family} (hp : P ∈ ⋃ i, (p i).Q) : Positive (⨅ i, (p i).F) P := by
  intro A ha
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨j, hj⟩ := appears h ha
  exact (p (max i j)).pos P ((h _ _ (le_max_left i j)).2 hi) A
    ((h _ _ (le_max_right i j)).1 hj)

/-- Every countable chain has an upper bound, starting with the cofinite filter
when the chain is empty. -/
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
      pos := fun _ hp ↦ persists h hp }
    exact ⟨T, fun j ↦ ⟨iInf_le _ j, subset_iUnion (fun i ↦ (p i).Q) j⟩⟩

private theorem answer_chain (C : Challenge) (a : OmegaOne) (p : Iio a → Stage)
    (h : Chain p) : ∃ T : Stage, (∀ i, Extends (p i) T) ∧ Answers T C := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨U, hU⟩ := upper h
  obtain ⟨T, ht, hA⟩ := advance U C
  exact ⟨T, fun i ↦ (hU i).trans ht, hA⟩

private noncomputable def next (C : Challenge) (a : OmegaOne) (p : Iio a → Stage) : Stage := by
  classical
  exact if h : Chain p then (answer_chain C a p h).choose else start

private theorem next_spec (C : Challenge) (a : OmegaOne) (p : Iio a → Stage) (h : Chain p) :
    (∀ i, Extends (p i) (next C a p)) ∧ Answers (next C a p) C := by
  classical
  simp only [next, dite_eq_left h]
  exact (answer_chain C a p h).choose_spec

private noncomputable def stages (C : OmegaOne → Challenge) : OmegaOne → Stage :=
  wellFounded_lt.fix fun a old ↦ next (C a) a (fun i ↦ old i i.property)

private theorem stages_spec (C : OmegaOne → Challenge) (a : OmegaOne) :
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

/-- Under CH there are enough countable ordinals to schedule the challenges. -/
private theorem enumerate (hCH : continuum.{0} = aleph 1) :
    ∃ C : OmegaOne → Challenge, Function.Surjective C := by
  have hF : #(Set (Finset ℕ)) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have h : #Challenge ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    change #((ℕ → ℕ) × (ℕ → Set (Finset ℕ))) ≤ 𝔠
    simp only [mk_prod, mk_arrow, lift_id, mk_nat,
      aleph0_power_aleph0]
    exact (mul_le_mul' le_rfl (power_le_power_right hF)).trans_eq
      (by rw [continuum_power_aleph0, continuum_mul_self])
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH gives a proper free filter with gaps and the finite-set selection property. -/
theorem exists_filter (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Rothberger F := by
  obtain ⟨C, hC⟩ := enumerate hCH
  let p := stages C
  have hc : Chain p := fun i j hij ↦ (stages_spec C j).1 i hij
  let F := ⨅ i, (p i).F
  have hle (i : OmegaOne) : F ≤ (p i).F := iInf_le _ i
  refine ⟨F, ⟨?_, (hle ⊥).trans (p ⊥).cof⟩, ?_, ?_⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    intro A ha
    obtain ⟨i, hi⟩ := appears hc ha
    exact (p i).proper.nonempty_of_mem hi
  · intro f
    obtain ⟨i, hi⟩ := hC (f, fun _ ↦ ∅)
    have h := (stages_spec C i).2
    rw [hi] at h
    obtain ⟨A, ha, hgap⟩ := h.1
    exact ⟨A, hle i ha, hgap⟩
  · intro P hp
    obtain ⟨i, hi⟩ := hC (id, P)
    have h := (stages_spec C i).2
    rw [hi] at h
    obtain ⟨s, hs, hr⟩ := h.2 fun n A ha ↦ hp n A (hle i ha)
    refine ⟨s, hs, fun A ha ↦ ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ :=
      persists hc (P := range s) (mem_iUnion.mpr ⟨i, hr⟩) A ha
    exact ⟨j, hj⟩

end TopologyByExample.GapFilter
