/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Basic

/-!
# Maximal almost disjoint families with distinct splitting codes

Repeatedly cutting at the least splitter gives a binary tree below any infinite set.
Choose an infinite pseudointersection along each branch. Each earlier generator can
share a code with at most one branch, so a recursion of length the continuum can
always use a fresh code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Alpha.Transversal.Coded

variable {ι : Type} [LinearOrder ι]

namespace BuildMad

/-- A common code on the coordinates preceding the first split. -/
@[expose] def Share (S : ι → Set ℕ) (A B : Set ℕ) : Prop :=
  ∃ i d, Mark S A i d ∧ Mark S B i d

/-- Almost disjointness and avoidance of all common codes. -/
private def Separate (S : ι → Set ℕ) (A B : Set ℕ) : Prop :=
  (A ∩ B).Finite ∧ ¬ Share S A B

/-- The relation on generators is symmetric. -/
private theorem Separate.symm {S : ι → Set ℕ} {A B : Set ℕ} (h : Separate S A B) :
    Separate S B A := by
  refine ⟨inter_comm A B ▸ h.1, ?_⟩
  rintro ⟨i, d, hb, ha⟩
  exact h.2 ⟨i, d, ha, hb⟩

/-- Opposite bits give complementary sides. -/
private theorem side_not (T : Set ℕ) (b : Bool) : side T (!b) = (side T b)ᶜ := by
  cases b with
  | false => exact (compl_compl T).symm
  | true => rfl

/-- An infinite set cannot follow opposite decisions at the same coordinate. -/
private theorem bit_eq {A T : Set ℕ} {b c : Bool} (hA : A.Infinite)
    (hb : A ⊆* side T b) (hc : A ⊆* side T c) : b = c := by
  by_contra h
  have hi := hA.inter_of_finite_sdiff hb
  rw [Bool.eq_not_of_ne h, side_not] at hi
  exact hi hc

/-- A common code preserves a decision made at the first splitter of an ancestor. -/
private theorem share_side {S : ι → Set ℕ} {A B R : Set ℕ} {k : ι} {b : Bool}
    (h : Share S A B) (hr : A ⊆* R) (hmin : ∀ j, Cuts (S j) R → ¬ j < k)
    (hb : A ⊆* side (S k) b) : B ⊆* side (S k) b := by
  obtain ⟨i, d, ha, hB⟩ := h
  have hcut : Cuts (S i) R := by
    intro c
    refine ((ha.1 c).sdiff hr).mono ?_
    exact fun x hx ↦ ⟨by_contra fun hn ↦ hx.2 ⟨hx.1.1, hn⟩, hx.1.2⟩
  have hki : k < i := by
    refine lt_of_le_of_ne (le_of_not_gt (hmin i hcut)) ?_
    rintro rfl
    have hi := ha.1 (!b)
    rw [side_not] at hi
    exact hi hb
  have he := bit_eq ((ha.1 true).mono inter_subset_left) hb (ha.2 k hki)
  rw [he]
  exact hB.2 k hki

/-- A node of the splitting tree is labelled by an infinite set. -/
private abbrev Node := {R : Set ℕ // R.Infinite}

variable [WellFoundedLT ι] {S : ι → Set ℕ}

/-- Each node has a least splitting coordinate. -/
private theorem first (hs : SplitsAll S) (R : Node) :
    ∃ k, Cuts (S k) R.val ∧ ∀ j, Cuts (S j) R.val → ¬ j < k := by
  obtain ⟨i, hi⟩ := hs (fun _ ↦ R.val) fun _ ↦ R.property
  exact wellFounded_lt.has_min {j | Cuts (S j) R.val} ⟨i, hi 0⟩

/-- The coordinate used at a node. -/
private noncomputable def splitAt (hs : SplitsAll S) (R : Node) := (first hs R).choose

/-- Follow the decisions of a binary sequence down the tree rooted at R. -/
private noncomputable def path (hs : SplitsAll S) (R : Node) (p : ℕ → Bool) : ℕ → Node
  | 0 => R
  | n + 1 => ⟨_, (first hs (path hs R p n)).choose_spec.1 (p n)⟩

/-- A set follows a branch if it obeys each decision up to finite error. -/
private def Follows (hs : SplitsAll S) (R : Node) (p : ℕ → Bool) (A : Set ℕ) : Prop :=
  ∀ n, A ⊆* side (S (splitAt hs (path hs R p n))) (p n)

/-- Following a branch determines every bit, by induction from the root. -/
private theorem unique_path {hs : SplitsAll S} {R : Node} {p q : ℕ → Bool} {A : Set ℕ}
    (ha : A.Infinite) (hp : Follows hs R p A) (hq : Follows hs R q A) : p = q := by
  have step (n : ℕ) (h : path hs R p n = path hs R q n) : p n = q n := by
    have hn := hp n
    rw [h] at hn
    exact bit_eq ha hn (hq n)
  have he (n : ℕ) : path hs R p n = path hs R q n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      apply Subtype.ext
      change (path hs R p n).val ∩ side (S (splitAt hs (path hs R p n))) (p n) =
        (path hs R q n).val ∩ side (S (splitAt hs (path hs R q n))) (q n)
      rw [step n ih, ih]
  exact funext fun n ↦ step n (he n)

/-- An infinite representative inside the root follows the branch, as does any set
with which it shares a code. -/
private theorem representative (hs : SplitsAll S) (R : Node) (p : ℕ → Bool) :
    ∃ A ⊆ R.val, A.Infinite ∧ Follows hs R p A ∧ ∀ B, Share S A B → Follows hs R p B := by
  have hm : Antitone fun n ↦ (path hs R p n).val :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  obtain ⟨X, hx, ht⟩ := exists_infinite_forall_almostSubset
    (T := fun n ↦ (path hs R p n).val) (fun n ↦ (path hs R p n).property)
    (fun _ _ h ↦ almostSubset_of_subset (hm h))
  have ha (n) : X ∩ R.val ⊆* (path hs R p n).val := AlmostSubset.subset_trans
    inter_subset_left (ht n)
  have hf : Follows hs R p (X ∩ R.val) :=
    fun n ↦ (ha (n + 1)).trans_subset inter_subset_right
  exact ⟨_, inter_subset_right, hx.inter_of_finite_sdiff (ht 0), hf, fun _ h n ↦
    share_side h (ha n) (first hs _).choose_spec.2 (hf n)⟩

/-- Below every infinite set there are continuum many almost disjoint representatives.
Any given set can share a code with at most one of them. -/
theorem branches (hs : SplitsAll S) {Y : Set ℕ} (hy : Y.Infinite) :
    ∃ f : (ℕ → Bool) → Set ℕ, (∀ p, f p ⊆ Y ∧ (f p).Infinite) ∧
      Pairwise (fun p q ↦ (f p ∩ f q).Finite) ∧
      ∀ p q B, Share S (f p) B → Share S (f q) B → p = q := by
  choose f hsub hi hf hshare using representative hs ⟨Y, hy⟩
  refine ⟨f, fun p ↦ ⟨hsub p, hi p⟩, ?_, ?_⟩
  · intro p q hpq
    refine not_infinite.mp fun hinf ↦ hpq (unique_path (hs := hs) (R := ⟨Y, hy⟩) hinf ?_ ?_)
    · exact fun n ↦ AlmostSubset.subset_trans inter_subset_left (hf p n)
    exact fun n ↦ AlmostSubset.subset_trans inter_subset_right (hf q n)
  intro p q B hp hq
  refine unique_path ?_ (hshare p B hp) (hshare q B hq)
  obtain ⟨i, d, -, hb⟩ := hp
  exact (hb.1 true).mono inter_subset_left

/-- Countably many branches give a seed for the maximal family. -/
private theorem seed (hs : SplitsAll S) :
    ∃ g : ℕ → Set ℕ, (∀ n, (g n).Infinite) ∧ Pairwise (fun n m ↦ Separate S (g n) (g m)) := by
  obtain ⟨f, hi, had, hshare⟩ := branches hs infinite_univ
  let e := Infinite.natEmbedding (ℕ → Bool)
  refine ⟨fun n ↦ f (e n), fun n ↦ (hi _).2, ?_⟩
  intro n m hnm
  have he := e.injective.ne hnm
  refine ⟨had he, ?_⟩
  rintro ⟨i, d, hn, hm⟩
  exact he (hshare _ _ _ ⟨i, d, hn, hm⟩ ⟨i, d, hm, hm⟩)

/-- Fewer than continuum many old sets cannot exhaust the available codes. -/
private theorem fresh (hs : SplitsAll S) {I : Type} (hI : #I < 𝔠) (old : I → Set ℕ)
    {Y : Set ℕ} (hy : Y.Infinite) :
    ∃ A ⊆ Y, A.Infinite ∧ ∀ i, ¬ Share S A (old i) := by
  obtain ⟨f, hf, -, hshare⟩ := branches hs hy
  by_contra! hn
  choose e he using fun p ↦ hn (f p) (hf p).1 (hf p).2
  have he' : Injective e := by
    intro p q hpq
    exact hshare p q (old (e q)) (hpq ▸ he p) (he q)
  have hle := mk_le_of_injective he'
  rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0] at hle
  exact hI.not_ge hle

/-- Each new generator must meet the current request if its predecessors do not. -/
private def Works {I : Type} (S : ι → Set ℕ) (old : I → Set ℕ) (Y A : Set ℕ) : Prop :=
  (∀ i, Separate S A (old i)) ∧
    (Y.Infinite → (∀ i, (old i ∩ Y).Finite) → (A ∩ Y).Infinite)

/-- Add a generator if needed. An empty output creates no conflicts. -/
private theorem step (hs : SplitsAll S) {I : Type} (hI : #I < 𝔠) (old : I → Set ℕ)
    (Y : Set ℕ) : ∃ A, Works S old Y A := by
  by_cases h : Y.Infinite ∧ ∀ i, (old i ∩ Y).Finite
  · obtain ⟨A, ha, hi, hf⟩ := fresh hs hI old h.1
    refine ⟨A, fun i ↦ ⟨?_, hf i⟩, fun _ _ ↦ hi.mono (subset_inter Subset.rfl ha)⟩
    rw [inter_comm]
    exact (h.2 i).subset (inter_subset_inter Subset.rfl ha)
  refine ⟨∅, fun i ↦ ⟨finite_empty.inter_of_left _, ?_⟩, fun hy hd ↦ (h ⟨hy, hd⟩).elim⟩
  rintro ⟨j, d, he, -⟩
  exact he.1 true (finite_empty.inter_of_left _)

/-- Stages are indexed by the initial ordinal of the continuum. -/
private abbrev Index : Type := (𝔠 : Cardinal.{0}).ord.ToType

/-- The countable seed together with an initial segment has size below the continuum. -/
private theorem small (a : Index) : #(ℕ ⊕ Iio a) < 𝔠 := by
  have he : Cardinal.ord #Index = typeLT Index := by
    rw [mk_ord_toType, Ordinal.type_toType]
  have hi := Cardinal.mk_Iio_lt a he
  rw [mk_ord_toType] at hi
  simp only [mk_sum, lift_id, mk_nat]
  exact add_lt_of_lt aleph0_le_continuum aleph0_lt_continuum hi

/-- Carry out the requests after fixing the seed. -/
private noncomputable def build (hs : SplitsAll S) (g : ℕ → Set ℕ) (e : Index → Set ℕ) :
    Index → Set ℕ :=
  wellFounded_lt.fix fun a old ↦
    (step hs (small a) (Sum.elim g fun i ↦ old i.val i.property) (e a)).choose

/-- Every request is met, with all nonempty outputs almost disjoint and differently coded. -/
private theorem schedule (hs : SplitsAll S) (g : ℕ → Set ℕ)
    (hg : Pairwise (fun n m ↦ Separate S (g n) (g m))) :
    ∃ f : ℕ ⊕ Index → Set ℕ, (∀ n, f (.inl n) = g n) ∧
      Pairwise (fun i j ↦ Separate S (f i) (f j)) ∧
      ∀ Y : Set ℕ, Y.Infinite → ∃ i, (f i ∩ Y).Infinite := by
  obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ord_toType _).trans mk_set_nat.symm :
    #Index = #(Set ℕ))
  let u := build hs g e
  let old (a : Index) : ℕ ⊕ Iio a → Set ℕ := Sum.elim g fun i ↦ u i.val
  have hw (a : Index) : Works S (old a) (e a) (u a) := by
    conv => arg 4; rw [show u = build hs g e from rfl, build, WellFounded.fix_eq]
    exact (step hs (small a) (old a) (e a)).choose_spec
  refine ⟨Sum.elim g u, fun _ ↦ rfl, ?_, ?_⟩
  · rintro (n | a) (m | b) h
    · exact hg (fun he ↦ h (congrArg Sum.inl he))
    · exact ((hw b).1 (.inl n)).symm
    · exact (hw a).1 (.inl m)
    rcases lt_trichotomy a b with hlt | rfl | hlt
    · exact ((hw b).1 (.inr ⟨a, hlt⟩)).symm
    · exact (h rfl).elim
    exact (hw a).1 (.inr ⟨b, hlt⟩)
  intro Y hy
  obtain ⟨a, rfl⟩ := e.surjective Y
  by_contra! hn
  refine (hw a).2 hy ?_ (hn (.inr a))
  rintro (n | i)
  · exact hn (.inl n)
  exact hn (.inr i.val)

end BuildMad

open BuildMad

/-- Every well-ordered simultaneous splitting family admits an infinite maximal
almost disjoint family in which distinct members have distinct splitting codes. -/
theorem exists_mad [WellFoundedLT ι] {S : ι → Set ℕ} (hs : SplitsAll S) :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Different S M := by
  obtain ⟨g, hi, hg⟩ := seed hs
  obtain ⟨f, hfg, hf, hm⟩ := schedule hs g hg
  let M := {A ∈ range f | A.Infinite}
  have hsub : range g ⊆ M := by
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨.inl n, hfg n⟩, hi n⟩
  have hinj : Injective g := by
    intro m n he
    by_contra h
    exact hi m ((hg h).1.subset (subset_inter Subset.rfl he.subset))
  have hsep : M.Pairwise (Separate S) := by
    rintro _ ⟨⟨i, rfl⟩, -⟩ _ ⟨⟨j, rfl⟩, -⟩ h
    exact hf (fun he ↦ h (congrArg f he))
  refine ⟨M, ⟨⟨fun _ h ↦ h.2, fun _ ha _ hb h ↦ (hsep ha hb h).1⟩, ?_⟩,
    (infinite_range_of_injective hinj).mono hsub, ?_⟩
  · intro Y hy
    obtain ⟨i, he⟩ := hm Y hy
    exact ⟨f i, ⟨mem_range_self i, he.mono inter_subset_left⟩, he⟩
  intro A ha B hb k d hA hB
  by_contra hne
  exact (hsep ha hb hne).2 ⟨k, d, hA, hB⟩

end TopologyByExample.Alpha.Transversal.Coded
