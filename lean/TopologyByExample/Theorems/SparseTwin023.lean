/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Closure
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Theorems.SparseTwin023`

Sparse DAG bundle of 16 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BernsteinUncountableClosed
section _Consolidated_001

/-!
# A Bernstein set for the uncountable closed subsets of the real line

There are exactly continuum many uncountable closed subsets of `ℝ`, each of cardinality continuum,
so the recursion of `TopologyByExample.BernsteinRecursion` gives a set `bern` such that `bern`
and its complement meet every uncountable closed subset of `ℝ`. Here we record that the complement
meets every such set and that `bern` is uncountable.

The declarations are in the namespace `TopologyByExample.BernsteinUncountableClosed`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.BernsteinUncountableClosed

/-- Uncountable closed subsets of the real line. -/
abbrev UClosed := {C : Set ℝ // IsClosed C ∧ ¬ C.Countable}

/-- Every uncountable closed subset of `ℝ` has cardinality continuum. -/
theorem cardinal_member (C : UClosed) : #C.val = continuum := by
  apply le_antisymm
  · exact (mk_set_le C.val).trans mk_real.le
  · obtain ⟨f, hfC, -, hf⟩ := C.property.1.exists_nat_bool_injection_of_not_countable C.property.2
    have h1 : #(ℕ → Bool) ≤ #C.val :=
      mk_le_of_injective (f := fun x ↦ (⟨f x, hfC ⟨x, rfl⟩⟩ : C.val))
        fun x y h ↦ hf (congrArg Subtype.val h)
    have h2 : #(ℕ → Bool) = continuum := by
      rw [← two_power_aleph0, ← mk_bool, ← mk_nat, ← power_def]
    rw [← h2]
    exact h1

/-- There are at most continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family_le : #UClosed ≤ continuum := by
  obtain ⟨Bs, hBc, _, hB⟩ := exists_countable_basis ℝ
  let : Countable Bs := hBc.to_subtype
  let code : UClosed → Set Bs := fun C ↦ {b | (b : Set ℝ) ⊆ C.valᶜ}
  have hi : Function.Injective code := by
    intro C D he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff C.property.1.isOpen_compl D.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #UClosed ≤ #(Set Bs) := mk_le_of_injective hi
    _ = 2 ^ #Bs := mk_set
    _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- Unit intervals as uncountable closed sets. -/
def unitIcc (r : ℝ) : UClosed :=
  ⟨Icc r (r + 1), isClosed_Icc, fun h ↦ by
    have := h.le_aleph0
    rw [mk_Icc_real (by linarith)] at this
    exact (not_le.2 aleph0_lt_continuum) this⟩

/-- There are exactly continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family : #UClosed = continuum := by
  apply le_antisymm cardinal_family_le
  have hi : Function.Injective unitIcc := by
    intro r s h
    have h' : Icc r (r + 1) = Icc s (s + 1) := congrArg Subtype.val h
    have hr : r ∈ Icc s (s + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    have hs : s ∈ Icc r (r + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    exact le_antisymm hs.1 hr.1
  simpa only [mk_real] using mk_le_of_injective hi

/-- An enumeration of the uncountable closed sets by the continuum. -/
def enumeration : BernsteinRecursion.Index ≃ UClosed :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans cardinal_family.symm)).some

/-- The recursively chosen pairs of points. -/
def pairs : BernsteinRecursion.Index → ℝ × ℝ :=
  BernsteinRecursion.pairs (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _)

/-- The Bernstein set: the first points of the chosen pairs. -/
def bern : Set ℝ := range fun a ↦ (pairs a).1

/-- Every uncountable closed set meets the complement of the Bernstein set. -/
theorem meets_compl {C : Set ℝ} (hC : IsClosed C) (hunc : ¬ C.Countable) :
    (C ∩ bernᶜ).Nonempty := by
  obtain ⟨a, ha⟩ := enumeration.surjective ⟨C, hC, hunc⟩
  have hspec := BernsteinRecursion.pairs_spec (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _) a
  refine ⟨(pairs a).2, ?_, ?_⟩
  · have := hspec.2.1
    rw [ha] at this
    exact this
  · intro hx
    exact (BernsteinRecursion.disjoint_ranges (fun a ↦ (enumeration a).val)
      (fun _ ↦ cardinal_member _)).le_bot ⟨hx, mem_range_self a⟩

/-- The Bernstein set is uncountable. -/
theorem not_countable_bern : ¬ bern.Countable := by
  intro h
  have hinj := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  have h1 : #BernsteinRecursion.Index ≤ #bern :=
    mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
      fun a b hab ↦ hinj (congrArg Subtype.val hab)
  rw [BernsteinRecursion.cardinal_index] at h1
  exact (not_le.2 aleph0_lt_continuum) (h1.trans h.le_aleph0)

end TopologyByExample.BernsteinUncountableClosed

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.GameBranches
section _Consolidated_002

/-!
# Simultaneous choice of incomparable binary words

Given finitely many sets of words, each escaping every finite union of branches,
choose one word from each so that no branch contains two of the chosen words.
For each set take a net escaping the branches. Along an ultrafilter, the
zero-padded words have a coordinatewise limit. When choosing a word we avoid
all these limits, so later choices can be made incompatible with this one.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.BranchGame

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- A finite binary word together with its length. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- The initial segment of length n. -/
def initialWord (b : Path) (n : ℕ) : Word := ⟨n, fun i ↦ b i.val⟩

/-- A branch of the binary tree. -/
def line (b : Path) : Set Word := {x | ∀ i : Fin x.1, x.2 i = b i.val}

theorem prefix_mem (b : Path) (n : ℕ) : initialWord b n ∈ line b := fun _ ↦ rfl

/-- Words outside finitely many specified branches. -/
def misses (x : Word) (F : Finset Path) : Prop := ∀ b ∈ F, x ∉ line b

/-- A large set of words escapes every finite union of branches. -/
def Large (A : Set Word) : Prop := ∀ F : Finset Path, ∃ x ∈ A, misses x F

private def pad (x : Word) : Path := fun n ↦ if h : n < x.1 then x.2 ⟨n, h⟩ else false

private theorem comparable {x y : Word} {b : Path} (hx : x ∈ line b) (hy : y ∈ line b)
    (h : x.1 ≤ y.1) : x ∈ line (pad y) := by
  intro i
  have hi := i.isLt.trans_le h
  simp only [pad, dite_eq_left hi]
  exact (hx i).trans (hy ⟨i.val, hi⟩).symm

/-- The limit path records the words which are eventually initial segments. -/
private theorem escape (A : Set Word) (hA : Large A) :
    ∃ b : Path, ∀ F : Finset Path, ∀ E : Finset Word, (∀ y ∈ E, y ∉ line b) →
      ∃ x ∈ A, misses x F ∧ ∀ y ∈ E, ∀ c : Path, x ∈ line c → y ∉ line c := by
  classical
  choose f hf hm using hA
  let u := Ultrafilter.of (atTop : Filter (Finset Path))
  have lim (n : ℕ) : ∃ v : Bool, ∀ᶠ I in u, pad (f I) n = v := by
    rcases u.em (fun I ↦ pad (f I) n = true) with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h.mono fun I hi ↦ by simpa using hi⟩
  choose b hb using lim
  refine ⟨b, fun F E he ↦ ?_⟩
  have avoid (c : Path) : ∀ᶠ I in u, f I ∉ line c :=
    ((eventually_finset_mem_atTop c).filter_mono (Ultrafilter.of_le _)).mono
      fun I hi ↦ hm I c hi
  have sep (y : Word) (hy : y ∈ E) :
      ∀ᶠ I in u, ∀ c : Path, f I ∈ line c → y ∉ line c := by
    have hall := eventually_all.mpr (fun i : Fin y.1 ↦ hb i.val)
    filter_upwards [hall, avoid (pad y)] with I hi hn c hc hyc
    rcases le_total (f I).1 y.1 with h | h
    · exact hn (comparable hc hyc h)
    exact he y hy fun i ↦ (comparable hyc hc h i).trans (hi i)
  obtain ⟨I, hI, hi⟩ := ((eventually_all_finset F |>.mpr fun c _ ↦ avoid c).and
    ((eventually_all_finset E).mpr sep)).exists
  exact ⟨f I, hf I, hI, hi⟩

/-- Simultaneously choose one word in each large set, no two on a common path. -/
theorem choose_incomparable {ι : Type} [Finite ι] (A : ι → Set Word) (hA : ∀ i, Large (A i)) :
    ∃ f : ι → Word, (∀ i, f i ∈ A i) ∧
      ∀ i j, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
  classical
  let := Fintype.ofFinite ι
  choose b hb using fun i ↦ escape _ (hA i)
  let F := Finset.univ.image b
  have sel (s : Finset ι) : ∃ f : ι → Word, (∀ i ∈ s, f i ∈ A i ∧ misses (f i) F) ∧
      ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
    induction s using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ initialWord (fun _ ↦ false) 0, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨f, hf, hd⟩ := ih
      have he : ∀ y ∈ s.image f, y ∉ line (b i) := by
        intro y hy
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
        exact (hf j hj).2 _ (Finset.mem_image_of_mem b (Finset.mem_univ i))
      obtain ⟨x, hx, hm, hs⟩ := hb i F _ he
      let g := Function.update f i x
      have hg (j) (hj : j ∈ s) : g j = f j :=
        Function.update_of_ne (fun h : j = i ↦ hi (h ▸ hj)) _ _
      have gi : g i = x := Function.update_self ..
      refine ⟨g, ?_, ?_⟩
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rw [gi]
          exact ⟨hx, hm⟩
        · rw [hg j hj]
          exact hf j hj
      intro j hj k hk h c
      rcases Finset.mem_insert.mp hj with e₁ | hjs <;>
        rcases Finset.mem_insert.mp hk with e₂ | hks
      · exact (h (e₁.trans e₂.symm)).elim
      · rw [e₁, gi, hg k hks]
        exact hs _ (Finset.mem_image_of_mem f hks) c
      · rw [hg j hjs, e₂, gi]
        exact fun h₁ h₂ ↦ hs _ (Finset.mem_image_of_mem f hjs) c h₂ h₁
      · rw [hg j hjs, hg k hks]
        exact hd _ hjs _ hks h c
  obtain ⟨f, hf, hd⟩ := sel Finset.univ
  exact ⟨f, fun i ↦ (hf i (Finset.mem_univ i)).1,
    fun i j ↦ hd i (Finset.mem_univ i) j (Finset.mem_univ j)⟩

/-- Meeting every basic cell arbitrarily high after finitely many branch deletions. -/
def Hit (U : ℕ → Set Word) (R : Set Path) (A : Set Word) : Prop :=
  ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n : ℕ,
    ∃ x ∈ A, x ∈ U i ∧ n ≤ x.1 ∧ misses x F

/-- Sufficiently long prefixes of a path avoid a fixed finite set of other paths. -/
theorem off_line {b : Path} {F : Finset Path} (hb : b ∉ F) :
    ∃ n : ℕ, ∀ x ∈ line b, n ≤ x.1 → misses x F := by
  have h (c : Path) (hc : c ∈ F) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → x ∉ line c := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp (show b ≠ c from fun e ↦ hb (e ▸ hc))
    filter_upwards [eventually_ge_atTop (j + 1)] with n hn x hx hnx hxc
    let i : Fin x.1 := ⟨j, hn.trans hnx⟩
    exact hj ((hx i).symm.trans (hxc i))
  obtain ⟨n, hn⟩ := ((eventually_all_finset F).mpr h).exists
  exact ⟨n, fun x hx hnx c hc ↦ hn c hc x hx hnx⟩

/-- Any set which is not large admits a finite cover by branches. -/
theorem covered {A : Set Word} (h : ¬ Large A) :
    ∃ K : Finset Path, ∀ x ∈ A, ∃ b ∈ K, x ∈ line b := by
  unfold Large misses at h
  push Not at h
  exact h

/-- On a set covered by K, excluding F eventually amounts to excluding K ∩ F. -/
theorem cutoff (K F : Finset Path) :
    ∃ n : ℕ, ∀ x : Word, n ≤ x.1 → (∃ b ∈ K, x ∈ line b) →
      (∀ b ∈ K, b ∈ F → x ∉ line b) → misses x F := by
  have h (b : Path) (_ : b ∈ K) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → b ∉ F → misses x F := by
    by_cases hb : b ∈ F
    · exact Eventually.of_forall fun _ _ _ _ hn ↦ (hn hb).elim
    obtain ⟨n, hn⟩ := off_line hb
    filter_upwards [eventually_ge_atTop n] with m hm x hx hmx _
    exact hn x hx (hm.trans hmx)
  obtain ⟨n, hn⟩ := ((eventually_all_finset K).mpr h).exists
  refine ⟨n, ?_⟩
  rintro x hx ⟨b, hb, hxb⟩ ha
  exact hn b hb x hxb hx (fun hf ↦ ha b hb hf hxb)

end TopologyByExample.BranchGame

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.GameLimit
section _Consolidated_003

/-!
# Limits of finite plays

When each finite play extends the preceding one and the lengths grow without
bound, every coordinate stabilizes. The resulting infinite play respects the
same constraints and contains every word from every finite stage.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.BranchGame

/-- Each word is an allowed move after the preceding words. -/
def Legal (D : List Word → Set Word) (s : List Word) : Prop :=
  ∀ j : Fin s.length, s.get j ∈ D (s.take j.val)

/-- Appending an allowed move preserves legality. -/
theorem legal_append {D : List Word → Set Word} {s : List Word} (hs : Legal D s)
    {x : Word} (hx : x ∈ D s) : Legal D (s ++ [x]) := by
  rintro ⟨i, hi⟩
  change (s ++ [x])[i]'hi ∈ D ((s ++ [x]).take i)
  by_cases h : i < s.length
  · rw [List.getElem_append_left h, List.take_append_of_le_length h.le]
    exact hs ⟨i, h⟩
  · have he : i = s.length := by
      have hi' : i < s.length + 1 := by simpa using hi
      exact Nat.le_antisymm (Nat.le_of_lt_succ hi') (Nat.le_of_not_gt h)
    subst i
    rw [List.take_append_length, List.getElem_append_right (Nat.le_refl s.length),
      List.getElem_singleton]
    exact hx

/-- A growing sequence of legal plays determines a legal infinite play
whose range contains all the finite plays. -/
theorem limit_play {D : List Word → Set Word} (s : ℕ → List Word) (hs : ∀ n, Legal D (s n))
    (hp : ∀ n, s n <+: s (n + 1)) (hl : ∀ n, n ≤ (s n).length) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧
      ∀ n, ∀ y ∈ s n, y ∈ Set.range x := by
  have pref (m n : ℕ) (h : m ≤ n) : s m <+: s n := by
    induction n, h using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (hp n)
  have bound (i : ℕ) : i < (s (i + 1)).length := hl (i + 1)
  let x (i : ℕ) := (s (i + 1))[i]'(bound i)
  have agree (m i : ℕ) (hi : i < (s m).length) : x i = (s m)[i] := by
    rcases Nat.le_total (i + 1) m with h | h
    · exact (pref _ _ h).getElem (bound i)
    · exact ((pref _ _ h).getElem hi).symm
  refine ⟨x, ?_, ?_⟩
  · intro n
    have he : (List.ofFn fun i : Fin n ↦ x i.val) = (s (n + 1)).take n := by
      apply List.ext_getElem
      · rw [List.length_ofFn, List.length_take_of_le (bound n).le]
      · intro i _ hi
        rw [List.getElem_ofFn, List.getElem_take]
        exact agree _ i (hi.trans_le (List.length_take_le' _ _))
    rw [he]
    exact hs (n + 1) ⟨n, bound n⟩
  · intro n y hy
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hy
    exact ⟨i, agree n i hi⟩

end TopologyByExample.BranchGame

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.GameCounting
section _Consolidated_004

/-!
# Counting paths and strategies in the branch game

The possible responses at each finite history can be coded by one subset of
a countable set. To bound an exceptional set of paths, take the ultrafilter
limit of finite labels distinguishing successively longer initial segments.
The limiting labels distinguish the paths themselves.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.BranchGame

/-- There are continuum many binary paths. -/
theorem path_card : #Path = 𝔠 := by
  rw [Path, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

/-- The sets of possible responses to all finite histories admit codes of size continuum. -/
theorem strategies_card : #(List Word → Set Word) ≤ 𝔠 := by
  let code (D : List Word → Set Word) : Set (List Word × Word) := {p | p.2 ∈ D p.1}
  have hi : Function.Injective code := by
    intro D E h
    funext s
    ext x
    exact iff_of_eq (congrArg (fun A : Set (List Word × Word) ↦ (s, x) ∈ A) h)
  calc
    #(List Word → Set Word) ≤ #(Set (List Word × Word)) := mk_le_of_injective hi
    _ = 2 ^ #(List Word × Word) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A family of finite exceptions indexed by two naturals and a finite subset
of fewer than continuum many paths cannot exhaust all paths. -/
theorem good_path (R : Set Path) (hR : #R < 𝔠) (Bad : ℕ → Finset Path → ℕ → Set Path)
    (hf : ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, (Bad i F n).Finite) :
    ∃ b : Path, ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, b ∉ Bad i F n := by
  classical
  have hfin : #(Finset R) < 𝔠 := by
    have hle : #(Finset R) ≤ #(List R) := mk_le_of_surjective List.toFinset_surjective
    exact (hle.trans (mk_list_le_max R)).trans_lt (max_lt aleph0_lt_continuum hR)
  let forget (E : Finset R) := E.map (Function.Embedding.subtype (· ∈ R))
  have sub (E : Finset R) : (↑(forget E) : Set Path) ⊆ R := by
    intro b hb
    obtain ⟨c, _, rfl⟩ := Finset.mem_map.mp hb
    exact c.property
  let A (E : Finset R) := ⋃ i, ⋃ n, Bad i (forget E) n
  have hc (E : Finset R) : (A E).Countable :=
    countable_iUnion fun i ↦ countable_iUnion fun n ↦ (hf i _ (sub E) n).countable
  have hu : #(⋃ E, A E) < 𝔠 :=
    (mk_iUnion_le A).trans_lt (mul_lt_of_lt aleph0_le_continuum hfin
      ((ciSup_le' fun E ↦ (hc E).le_aleph0).trans_lt aleph0_lt_continuum))
  have hout : ∃ b, b ∉ ⋃ E, A E := by
    by_contra h
    have hall : (univ : Set Path) ⊆ ⋃ E, A E :=
      fun b _ ↦ Classical.byContradiction fun hb ↦ h ⟨b, hb⟩
    exact hu.not_ge ((mk_univ.trans path_card).ge.trans (mk_le_mk_of_subset hall))
  obtain ⟨b, hb⟩ := hout
  refine ⟨b, fun i F hF n h ↦ hb ?_⟩
  let E := F.subtype (· ∈ R)
  have he : forget E = F := Finset.subtype_map_of_mem (fun _ hx ↦ hF hx)
  refine mem_iUnion.mpr ⟨E, mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨n, ?_⟩⟩⟩
  rw [he]
  exact h

/-- If a fixed finite set of labels distinguishes the prefixes in a family
at arbitrarily large lengths, the family itself is finite. -/
theorem finite_bad (S : Set Path) (F : Finset Path)
    (h : ∀ m : ℕ, ∃ k ≥ m, ∃ f : Path → Path, (∀ b ∈ S, f b ∈ F) ∧
      ∀ a ∈ S, ∀ b ∈ S, f a = f b → initialWord a k = initialWord b k) : S.Finite := by
  choose k hk rest using h
  choose f hf hd using rest
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have label (b : S) : ∃ x : F, ∀ᶠ m in u, f m b.val = x.val := by
    apply (Ultrafilter.eventually_exists_iff (f := u)
      (P := fun (x : F) m ↦ f m b.val = x.val)).mp
    exact Eventually.of_forall fun m ↦ ⟨⟨_, hf m b.val b.property⟩, rfl⟩
  choose g hg using label
  refine Set.finite_coe_iff.mp (Finite.of_injective g ?_)
  intro a b he
  apply Subtype.ext
  funext i
  have ha := hg a
  rw [he] at ha
  have ht : ∀ᶠ m in u, i < m := (eventually_gt_atTop i).filter_mono (Ultrafilter.of_le _)
  obtain ⟨m, him, ham, hbm⟩ := (ht.and (ha.and (hg b))).exists
  have eq := hd m a.val a.property b.val b.property (ham.trans hbm.symm)
  have hp : initialWord a.val (k m) ∈ line b.val := eq.symm ▸ prefix_mem b.val (k m)
  exact hp ⟨i, him.trans_le (hk m)⟩

end TopologyByExample.BranchGame

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.GameTree
section _Consolidated_005

/-!
# A tree of plays for dense selection

A move assigned to a cell may be delayed by playing a finite legal continuation.
On a large set of available moves we separate the choices across the entire
level of the tree. On a small set we remember a finite list of branches to
avoid from then on. This guarantees eventual success in that cell.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BranchGame

variable {U : ℕ → Set Word} {D : List Word → Set Word} {R : Set Path}

/-- A legal history with a finite list of branches excluded from future choices. -/
private structure State (D : List Word → Set Word) (R : Set Path) where
  hist : List Word
  legal : Legal D hist
  old : Finset Path
  sub : (↑old : Set Path) ⊆ R

private def avail (s : State D R) (V : Set Word) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x s.old ∧
    ∃ t : List Word, s.hist <+: t ∧ Legal D t ∧ x ∈ D t}

/-- Taking a step also records how to handle a cell with finitely covered choices. -/
private structure Step (s : State D R) (V : Set Word) (n : ℕ) (x : Word)
    (q : State D R) : Prop where
  mem : x ∈ avail s V n
  saved : x ∈ q.hist
  ext : s.hist <+: q.hist
  longer : s.hist.length < q.hist.length
  keep : s.old ⊆ q.old
  remember : ¬ Large (avail s V n) → ∃ K : Finset Path,
    (∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b) ∧ ∀ b ∈ K, b ∈ R → b ∈ q.old

private theorem advance {s : State D R} {V : Set Word} {n : ℕ} {x : Word}
    (hx : x ∈ avail s V n) : ∃ q, Step s V n x q := by
  classical
  have hc : ∃ K : Finset Path, ¬ Large (avail s V n) →
      ∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b := by
    by_cases h : Large (avail s V n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  obtain ⟨K, hk⟩ := hc
  obtain ⟨t, hst, ht, hxt⟩ := hx.2.2.2
  let q : State D R := ⟨t ++ [x], legal_append ht hxt, s.old ∪ K.filter (· ∈ R), by
    intro b hb
    exact (Finset.mem_union.mp hb).elim (fun h ↦ s.sub h)
      (fun h ↦ (Finset.mem_filter.mp h).2)⟩
  refine ⟨q, hx, by simp [q], hst.trans (List.prefix_append _ _), ?_,
    Finset.subset_union_left, fun h ↦ ⟨K, hk h, ?_⟩⟩
  · simpa [q] using Nat.lt_succ_of_le hst.length_le
  · exact fun b hb hr ↦ Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨hb, hr⟩))

private abbrev Level (D : List Word → Set Word) (R : Set Path) (n : ℕ) :=
  (Fin n → Bool) → State D R

private theorem level_step (hd : ∀ s, Hit U R (D s)) (i n : ℕ) (s : Level D R n) :
    ∃ (f : (Fin n → Bool) → Word) (q : Level D R n),
      (∀ j, Step (s j) (U i) n (f j) (q j)) ∧
      ∀ j k, Large (avail (s j) (U i) n) → Large (avail (s k) (U i) n) →
        j ≠ k → ∀ b, f j ∈ line b → f k ∉ line b := by
  classical
  let A (j : Fin n → Bool) := avail (s j) (U i) n
  obtain ⟨g, hg, hsep⟩ := choose_incomparable
    (fun j : {j // Large (A j)} ↦ A j.val) (fun j ↦ j.property)
  have he (j) : (A j).Nonempty := by
    obtain ⟨x, hx, hu, hn, hm⟩ := hd (s j).hist i (s j).old (s j).sub n
    exact ⟨x, hu, hn, hm, _, List.prefix_rfl, (s j).legal, hx⟩
  let f (j) := if hj : Large (A j) then g ⟨j, hj⟩ else (he j).choose
  have hf (j) : f j ∈ A j := by
    unfold f
    split
    · exact hg _
    · exact (he j).choose_spec
  choose q hq using fun j ↦ advance (hf j)
  refine ⟨f, q, hq, fun j k hj hk hne ↦ ?_⟩
  rw [show f j = g ⟨j, hj⟩ from dite_eq_left hj, show f k = g ⟨k, hk⟩ from dite_eq_left hk]
  exact hsep _ _ (fun h ↦ hne (congrArg Subtype.val h))

private def bits (a : Path) (n : ℕ) : Fin n → Bool := fun i ↦ a i.val

private def cellAt (U : ℕ → Set Word) (n : ℕ) := U (Nat.unpair n).1

private theorem tree (hd : ∀ s, Hit U R (D s)) :
    ∃ (s : Path → ℕ → State D R) (f : Path → ℕ → Word),
      (∀ a n, Step (s a n) (cellAt U n) n (f a n) (s a (n + 1))) ∧
      ∀ a b n, Large (avail (s a n) (cellAt U n) n) →
        Large (avail (s b n) (cellAt U n) n) →
        ∀ c, f a n ∈ line c → f b n ∈ line c → initialWord a n = initialWord b n := by
  classical
  choose f q hq hsep using fun n ↦ level_step hd (Nat.unpair n).1 n
  let root : State D R := ⟨[], fun j ↦ Fin.elim0 j, ∅, by simp⟩
  let L : ∀ n, Level D R n := Nat.rec (motive := Level D R)
    (fun _ ↦ root) (fun n l j ↦ q n l (fun i ↦ j i.castSucc))
  refine ⟨fun a n ↦ L n (bits a n), fun a n ↦ f n (L n) (bits a n),
    fun a n ↦ hq n (L n) (bits a n), ?_⟩
  intro a b n ha hb c hx hy
  have he : bits a n = bits b n := by
    by_contra h
    exact hsep n (L n) _ _ ha hb h c hx hy
  exact congrArg (Sigma.mk n) he

private theorem later {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1))) (m k : ℕ) (hle : m ≤ k) :
    (s m).hist <+: (s k).hist ∧ (s m).old ⊆ (s k).old := by
  induction k, hle using Nat.le_induction with
  | base => exact ⟨List.prefix_rfl, Finset.Subset.refl _⟩
  | succ k _ ih => exact ⟨ih.1.trans (hs k).ext, ih.2.trans (hs k).keep⟩

/-- A path missing a prescribed patch must always have had large choices
on visits to its cell. Once a finite cover is available, future choices
avoid all its branches in R and eventually escape any other finite deletion. -/
private theorem large_of_miss {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1)))
    {i l : ℕ} {F : Finset Path} (hf : (↑F : Set Path) ⊆ R)
    (hm : ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f n) F)
    {n : ℕ} (hi : cellAt U n = U i) : Large (avail (s n) (cellAt U n) n) := by
  by_contra h
  obtain ⟨K, hcover, hsave⟩ := (hs n).remember h
  obtain ⟨m, hcut⟩ := cutoff K F
  let k := Nat.pair i (max (n + 1) (max l m))
  have hk : cellAt U k = U i := by simp [k, cellAt]
  have hb : max (n + 1) (max l m) ≤ k := Nat.right_le_pair _ _
  obtain ⟨hn, hrem⟩ := max_le_iff.mp hb
  obtain ⟨hl, hm'⟩ := max_le_iff.mp hrem
  obtain ⟨hu, hlen, hmiss, t, hst, ht, hxt⟩ := (hs k).mem
  have ha : f k ∈ avail (s n) (cellAt U n) n := by
    obtain ⟨hp, ho⟩ := later hs n k (Nat.le_of_lt hn)
    exact ⟨by rwa [hi, ← hk], (Nat.le_of_lt hn).trans hlen, fun b h ↦ hmiss b (ho h),
      t, hp.trans hst, ht, hxt⟩
  exact hm k hk hl (hcut _ (hm'.trans hlen) (hcover _ ha)
    fun b hb hbf ↦ hmiss b ((later hs _ _ hn).2 (hsave b hb (hf hbf))))

/-- For fewer than continuum many branches, every tree of dense response sets
has a legal play meeting all the density tests. -/
theorem select_play (hr : #R < 𝔠) (hd : ∀ s, Hit U R (D s)) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U R (range x) := by
  classical
  obtain ⟨s, f, hs, sep⟩ := tree hd
  let Bad (i : ℕ) (F : Finset Path) (l : ℕ) :=
    {a : Path | ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F}
  have hf (i : ℕ) (F : Finset Path) (hF : (↑F : Set Path) ⊆ R) (l : ℕ) :
      (Bad i F l).Finite := by
    apply finite_bad _ F
    intro m
    let k := Nat.pair i (max l m)
    have hk : cellAt U k = U i := by simp [cellAt, k]
    have hl : max l m ≤ k := Nat.right_le_pair _ _
    have lab (a : Path) (ha : a ∈ Bad i F l) : ∃ b ∈ F, f a k ∈ line b := by
      have h := ha k hk ((le_max_left _ _).trans hl)
      unfold misses at h
      push Not at h
      exact h
    choose! g hg hline using lab
    refine ⟨k, (le_max_right _ _).trans hl, g, hg, ?_⟩
    intro a ha b hb he
    exact sep a b k (large_of_miss (hs a) hF ha hk) (large_of_miss (hs b) hF hb hk)
      (g b) (he ▸ hline a ha) (hline b hb)
  obtain ⟨a, ha⟩ := good_path R hr Bad hf
  have hl (n : ℕ) : n ≤ (s a n).hist.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.lt_of_le_of_lt ih (hs a n).longer
  obtain ⟨x, hx, hm⟩ := limit_play (fun n ↦ (s a n).hist)
    (fun n ↦ (s a n).legal) (fun n ↦ (hs a n).ext) hl
  refine ⟨x, hx, fun i F hF l ↦ ?_⟩
  have h : ¬ ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F := ha i F hF l
  push Not at h
  obtain ⟨n, hn, hln, hmiss⟩ := h
  exact ⟨f a n, hm _ _ (hs a n).saved, hn ▸ (hs a n).mem.1,
    hln.trans (hs a n).mem.2.1, hmiss⟩

end TopologyByExample.BranchGame

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.GameCells
section _Consolidated_006

/-!
# A Hausdorff basis containing whole levels

Code each point by a sequence beginning with a word prescribed by its level and
continuing with the point itself at every subsequent coordinate. The tails
separate points. By scheduling every word at arbitrarily high levels we ensure
that every basic cylinder contains whole levels of unbounded index.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.BranchGame

/-- On a countable set partitioned into countably many nonempty levels, there is a
Hausdorff topology with a countable basis each member of which contains arbitrarily
high levels. In particular every set meeting all levels meets every basic open. -/
theorem cells {X : Type} [Countable X] (level : X → ℕ) (onto : Function.Surjective level) :
    ∃ (t : TopologicalSpace X) (U : ℕ → Set X),
      @T2Space X t ∧ @TopologicalSpace.IsTopologicalBasis X t (Set.range U) ∧
      ∀ i n : ℕ, ∃ k ≥ n, ∀ x, level x = k → x ∈ U i := by
  obtain ⟨x₀, _⟩ := onto 0
  let : Nonempty (Σ n : ℕ, Fin n → X) := ⟨⟨1, fun _ ↦ x₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Σ n : ℕ, Fin n → X)
  let word (x : X) := e (Nat.unpair (level x)).1
  let code (x : X) (j : ℕ) := if h : j < (word x).1 then (word x).2 ⟨j, h⟩ else x
  have tail (x : X) (j : ℕ) (h : (word x).1 ≤ j) : code x j = x := by
    simp only [code, dite_eq_right (not_lt.mpr h)]
  let cell (w : Σ n : ℕ, Fin n → X) := {x : X | ∀ j : Fin w.1, code x j.val = w.2 j}
  let U (i : ℕ) := cell (e i)
  let pref (x : X) (n : ℕ) : Σ m : ℕ, Fin m → X := ⟨n, fun j ↦ code x j.val⟩
  have hmem (x : X) (n : ℕ) : x ∈ cell (pref x n) := fun _ ↦ rfl
  have hrange (w : Σ n : ℕ, Fin n → X) : cell w ∈ range U := by
    obtain ⟨i, hi⟩ := he w
    exact ⟨i, congrArg cell hi⟩
  have hsub (x : X) (n i : ℕ) (hn : (e i).1 ≤ n) (hx : x ∈ U i) :
      cell (pref x n) ⊆ U i := by
    intro y hy j
    exact (hy ⟨j.val, lt_of_lt_of_le j.isLt hn⟩).trans (hx j)
  let : TopologicalSpace X := generateFrom (range U)
  have hb : IsTopologicalBasis (range U) := by
    refine ⟨?_, ?_, rfl⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ x ⟨hi, hj⟩
      let m := max (e i).1 (e j).1
      exact ⟨_, hrange (pref x m), hmem x m,
        subset_inter (hsub x m i (le_max_left _ _) hi) (hsub x m j (le_max_right _ _) hj)⟩
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, hrange (pref x 0), hmem x 0⟩
  refine ⟨generateFrom (range U), U, ?_, hb, ?_⟩
  · constructor
    intro x y hxy
    let m := max (word x).1 (word y).1
    have hx := tail x m (le_max_left _ _)
    have hy := tail y m (le_max_right _ _)
    refine ⟨_, _, hb.isOpen (hrange (pref x (m + 1))), hb.isOpen (hrange (pref y (m + 1))),
      hmem x _, hmem y _, Set.disjoint_left.mpr ?_⟩
    intro z hzx hzy
    have hxz : code z m = code x m := hzx ⟨m, Nat.lt_succ_self _⟩
    have hyz : code z m = code y m := hzy ⟨m, Nat.lt_succ_self _⟩
    exact hxy (hx.symm.trans (hxz.symm.trans (hyz.trans hy)))
  · intro i n
    refine ⟨Nat.pair i n, Nat.right_le_pair _ _, ?_⟩
    intro x hx j
    have he : word x = e i := by simp [word, hx]
    unfold code
    rw [he, dite_eq_left j.isLt]

end TopologyByExample.BranchGame

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.GameTopology
section _Consolidated_007

/-!
# A Hausdorff topology on the binary tree for the point-picking game

Start with the cells containing whole levels of unbounded index. Refine the
topology by allowing the deletion of finitely many specified branches and all
words below a given length. Every countable family of nonempty opens is met
by a single branch whose complement is open and nonempty.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.BranchGame

private def patch (V : Set Word) (F : Finset Path) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x F}

private abbrev refined (t : TopologicalSpace Word) (B : Set Path) : TopologicalSpace Word where
  IsOpen W := ∀ x ∈ W, ∃ (V : Set Word) (F : Finset Path) (n : ℕ),
    IsOpen[t] V ∧ (↑F : Set Path) ⊆ B ∧ x ∈ patch V F n ∧ patch V F n ⊆ W
  isOpen_univ _ hx := ⟨univ, ∅, 0, @isOpen_univ Word t, by simp,
    ⟨hx, Nat.zero_le _, by simp [misses]⟩, subset_univ _⟩
  isOpen_inter _ _ hW hZ x hx := by
    classical
    obtain ⟨V, F, n, hV, hF, hxV, h₁⟩ := hW x hx.1
    obtain ⟨Y, G, m, hY, hG, hxY, h₂⟩ := hZ x hx.2
    refine ⟨V ∩ Y, F ∪ G, max n m, hV.inter hY, ?_,
      ⟨⟨hxV.1, hxY.1⟩, max_le hxV.2.1 hxY.2.1, ?_⟩, ?_⟩
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (fun h ↦ hF h) (fun h ↦ hG h)
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (hxV.2.2 b) (hxY.2.2 b)
    · intro y hy
      obtain ⟨hn, hm⟩ := max_le_iff.mp hy.2.1
      exact ⟨h₁ ⟨hy.1.1, hn, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inl hb))⟩,
        h₂ ⟨hy.1.2, hm, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inr hb))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨W, hW, hw⟩ := mem_sUnion.mp hx
    obtain ⟨V, F, n, hV, hF, hxV, h⟩ := hs W hW x hw
    exact ⟨V, F, n, hV, hF, hxV, h.trans (subset_sUnion_of_mem hW)⟩

private theorem refined_le (t : TopologicalSpace Word) (B : Set Path) : refined t B ≤ t := by
  intro W hW x hx
  exact ⟨W, ∅, 0, hW, by simp, ⟨hx, Nat.zero_le _, by simp [misses]⟩,
    fun _ hy ↦ hy.1⟩

private theorem contains_patch {t : TopologicalSpace Word} {U : ℕ → Set Word}
    (hU : @IsTopologicalBasis Word t (range U)) {B : Set Path} {W : Set Word}
    (ho : IsOpen[refined t B] W) (hne : W.Nonempty) :
    ∃ (i : ℕ) (F : Finset Path) (n : ℕ), (↑F : Set Path) ⊆ B ∧ patch (U i) F n ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, F, n, hV, hF, hxV, h⟩ := ho x hx
  obtain ⟨_, ⟨i, rfl⟩, _, hi⟩ := hU.exists_subset_of_mem_open hxV.1 hV
  exact ⟨i, F, n, hF, fun _ hy ↦ h ⟨hi hy.1, hy.2⟩⟩

/-- For any uncountable family of paths one can make exactly the corresponding
finite branch deletions part of the density test. Every countable family of nonempty
opens then has a nondense transversal. -/
public theorem topology :
    ∃ U : ℕ → Set Word, ∀ B : Set Path, ¬ B.Countable →
      ∃ t : TopologicalSpace Word, @T2Space Word t ∧
        (∀ A, @Dense Word t A ↔ Hit U B A) ∧
        (∀ C : Set (Set Word), C.Countable → (∀ W ∈ C, IsOpen[t] W ∧ W.Nonempty) →
          ∃ L : Set Word, ¬ @Dense Word t L ∧ ∀ W ∈ C, (L ∩ W).Nonempty) := by
  classical
  have onto : Function.Surjective (fun x : Word ↦ x.1) :=
    fun n ↦ ⟨initialWord (fun _ ↦ false) n, rfl⟩
  obtain ⟨t, U, h₂, hU, hlevel⟩ := cells (fun x : Word ↦ x.1) onto
  have meet (i : ℕ) (F : Finset Path) (n : ℕ) {b : Path} (hb : b ∉ F) :
      (line b ∩ patch (U i) F n).Nonempty := by
    obtain ⟨m, hm⟩ := off_line hb
    obtain ⟨k, hk, hall⟩ := hlevel i (max n m)
    obtain ⟨hn, hmk⟩ := max_le_iff.mp hk
    exact ⟨initialWord b k, prefix_mem b k, hall (initialWord b k) rfl, hn,
      hm _ (prefix_mem b k) hmk⟩
  have hop (i : ℕ) : IsOpen[t] (U i) := hU.isOpen (mem_range_self i)
  refine ⟨U, fun B hB ↦ ?_⟩
  let : TopologicalSpace Word := refined t B
  have outside (S : Set Path) (hs : S.Countable) : ∃ b ∈ B, b ∉ S :=
    Set.not_subset.mp fun h ↦ hB (hs.mono h)
  have dense (A : Set Word) : Dense A ↔ Hit U B A := by
    constructor
    · intro hA i F hF n
      obtain ⟨b, _, hb⟩ := outside _ F.finite_toSet.countable
      have ho : IsOpen (patch (U i) F n) := fun _ hx ↦
        ⟨U i, F, n, hop i, hF, hx, Subset.rfl⟩
      exact hA.exists_mem_open ho ((meet i F n hb).mono inter_subset_right)
    · intro hA
      refine dense_iff_inter_open.mpr fun W ho hw ↦ ?_
      obtain ⟨i, F, n, hF, hsub⟩ := contains_patch hU ho hw
      obtain ⟨x, hx, h⟩ := hA i F hF n
      exact ⟨x, hsub h, hx⟩
  refine ⟨refined t B, t2Space_antitone (refined_le t B) h₂, dense, ?_⟩
  intro C hc ho
  let : Countable C := hc.to_subtype
  choose i F n hs using fun W : C ↦
    contains_patch hU (ho W.val W.property).1 (ho W.val W.property).2
  obtain ⟨b, hb, hout⟩ := outside (⋃ W : C, (↑(F W) : Set Path))
    (countable_iUnion fun W ↦ (F W).finite_toSet.countable)
  refine ⟨line b, ?_, ?_⟩
  · intro hd
    obtain ⟨x, hx, _, _, hm⟩ := (dense _).mp hd 0 {b} (by simpa using hb) 0
    exact hm b (Finset.mem_singleton_self _) hx
  · intro W hW
    let w : C := ⟨W, hW⟩
    have hbw : b ∉ F w := fun h ↦ hout (mem_iUnion.mpr ⟨w, h⟩)
    obtain ⟨x, hx, h⟩ := meet (i w) (F w) (n w) hbw
    exact ⟨x, hx, (hs w).2 h⟩

end TopologyByExample.BranchGame

end _Consolidated_007

-- Source: TopologyByExample.Theorems.GameReserve
section _Consolidated_008

/-!
# Reserving a set of cardinality continuum

Each requirement can be met by keeping a countable set of points out of the
answer. We mark those points and reserve one fresh point at every stage.
The recursion follows the approach of Lucas Wiman in the project's
`OpenProblems.Solutions.OkunevProduct.Partition`, allowing countable marks
for arbitrary requirements.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Cardinal Set

namespace TopologyByExample.BranchGame

open BernsteinRecursion

private structure ChoiceAt (C : Type) where
  marks : Set C
  small : marks.Countable
  point : C

private abbrev Valid {C : Type} (P : Index → Set C → Prop) (a : Index)
    (old : ∀ c, c < a → ChoiceAt C) (d : ChoiceAt C) : Prop :=
  (∀ B : Set C, (∀ c (hc : c < a), (old c hc).point ∈ B) → Disjoint B d.marks → P a B) ∧
  (∀ c (hc : c < a), (old c hc).point ∉ d.marks) ∧ d.point ∉ d.marks ∧
  (∀ c (hc : c < a), d.point ∉ (old c hc).marks) ∧
  ∀ c (hc : c < a), d.point ≠ (old c hc).point

private theorem chooseAt {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B)
    (a : Index) (old : ∀ c, c < a → ChoiceAt C) :
    ∃ d : ChoiceAt C, Valid P a old d := by
  let R := range fun c : Iio a ↦ (old c c.property).point
  have hR : #R < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  obtain ⟨T, hT, hd, hp⟩ := step a R hR
  let M := ⋃ c : Iio a, (old c c.property).marks
  have hM : #M < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a) ?_)
    exact (ciSup_le' fun c : Iio a ↦ (old c c.property).small.le_aleph0).trans_lt
      aleph0_lt_continuum
  have hQ : #(R ∪ M ∪ T : Set C) < 𝔠 := by
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hR hM))
      (hT.le_aleph0.trans_lt aleph0_lt_continuum))
  obtain ⟨x, _, hx⟩ := exists_outside ((mk_univ (α := C)).trans hC) hQ
  refine ⟨⟨T, hT, x⟩, ?_, ?_, fun h ↦ hx (Or.inr h), ?_, ?_⟩
  · intro B hB hBT
    refine hp B ?_ hBT
    rintro _ ⟨c, rfl⟩
    exact hB c c.property
  · intro c hc
    exact Set.disjoint_left.mp hd ⟨⟨c, hc⟩, rfl⟩
  · intro c hc h
    exact hx (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, h⟩)))
  · intro c hc h
    exact hx (Or.inl (Or.inl ⟨⟨c, hc⟩, h.symm⟩))

private theorem reserve_index {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  let build (a : Index) (old : ∀ c, c < a → ChoiceAt C) := (chooseAt hC P step a old).choose
  let d : Index → ChoiceAt C := wellFounded_lt.fix build
  have spec (a : Index) : Valid P a (fun c _ ↦ d c) (d a) := by
    have he : d a = build a (fun c _ ↦ d c) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (chooseAt hC P step a fun c _ ↦ d c).choose_spec
  have inj : Function.Injective (fun a ↦ (d a).point) := by
    intro a c h
    rcases lt_trichotomy a c with hlt | he | hgt
    · exact ((spec c).2.2.2.2 a hlt h.symm).elim
    · exact he
    · exact ((spec a).2.2.2.2 c hgt h).elim
  refine ⟨range (fun a ↦ (d a).point), (mk_range_eq _ inj).trans cardinal_index, ?_⟩
  intro a
  apply (spec a).1 _ (fun c _ ↦ mem_range_self c)
  apply Set.disjoint_left.mpr
  rintro _ ⟨c, rfl⟩
  rcases lt_trichotomy c a with h | rfl | h
  · exact (spec a).2.1 c h
  · exact (spec c).2.2.1
  · exact (spec c).2.2.2.1 a h

/-- Meet at most continuum many requirements by reserving fresh points and
protecting countably many exclusions at each stage. -/
public theorem reserve {C I : Type} (hC : #C = 𝔠) (hI : #I ≤ 𝔠) (P : I → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  classical
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨univ, mk_univ.trans hC, fun i ↦ (h.false i).elim⟩
  | inr h =>
    have hi : #I ≤ #Index := by rw [cardinal_index]; exact hI
    obtain ⟨e⟩ := hi
    obtain ⟨B, hB, hp⟩ := reserve_index hC (fun a ↦ P (Function.invFun e a))
      (fun a ↦ step (Function.invFun e a))
    refine ⟨B, hB, fun i ↦ ?_⟩
    obtain ⟨a, rfl⟩ := Function.invFun_surjective e.injective i
    exact hp a

end TopologyByExample.BranchGame

end _Consolidated_008

-- Source: TopologyByExample.Theorems.GameProtection
section _Consolidated_009

/-!
# Keeping a selected play dense

When a set hits every cell after arbitrary finite deletions from R, the
same remains true after enlarging R provided we keep countably many paths out.
For each cell and each height, we only need to protect a finite cover of the
remaining words if one exists.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.BranchGame

/-- A countable set of paths suffices to protect all the hits of a single play. -/
theorem protect {U : ℕ → Set Word} {R : Set Path} {A : Set Word} (ha : Hit U R A) :
    ∃ T : Set Path, T.Countable ∧ Disjoint R T ∧ ∀ B, Disjoint B T → Hit U B A := by
  classical
  let S (i n : ℕ) := {x : Word | x ∈ A ∧ x ∈ U i ∧ n ≤ x.1}
  have aux (i n : ℕ) : ∃ K : Finset Path,
      ¬ Large (S i n) → ∀ x ∈ S i n, ∃ b ∈ K, x ∈ line b := by
    by_cases h : Large (S i n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  choose K hk using aux
  let T := (⋃ i, ⋃ n, (K i n : Set Path)) \ R
  refine ⟨T, (countable_iUnion fun i ↦ countable_iUnion fun n ↦
    (K i n).finite_toSet.countable).mono sdiff_subset, disjoint_left.mpr fun _ h ht ↦ ht.2 h, ?_⟩
  intro B hd i F hf n
  by_cases h : Large (S i n)
  · obtain ⟨x, ⟨hx, hi, hn⟩, hm⟩ := h F
    exact ⟨x, hx, hi, hn, hm⟩
  obtain ⟨m, hm⟩ := cutoff (K i n) F
  obtain ⟨x, hx, hi, hl, hmiss⟩ := ha i (F.filter (· ∈ R))
    (fun _ hb ↦ (Finset.mem_filter.mp hb).2) (max m n)
  have hn := (le_max_right _ _).trans hl
  refine ⟨x, hx, hi, hn, hm x ((le_max_left _ _).trans hl)
    (hk i n h x ⟨hx, hi, hn⟩) ?_⟩
  intro b hb hbf
  have hr : b ∈ R := by
    by_contra hbr
    exact disjoint_left.mp hd (hf hbf) ⟨mem_iUnion₂.mpr ⟨i, n, hb⟩, hbr⟩
  exact hmiss b (Finset.mem_filter.mpr ⟨hbf, hr⟩)

end TopologyByExample.BranchGame

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.GameDuality
section _Consolidated_010

/-!
# Defeating strategies in the point-picking game

For POINT, the set of possible replies to the next open move is dense. We keep
a compatible history of open moves for each finite sequence of points, so that
a dense selection from the reply sets yields a single play against POINT.

For OPEN on a countable space, all possible moves form a countable family.
A nondense set meeting every member lets POINT stay in that set throughout play.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.BranchGame

variable {X : Type} [TopologicalSpace X]

private abbrev Move (X : Type) [TopologicalSpace X] :=
  {W : Set X // IsOpen W ∧ W.Nonempty}

private def reply (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X)
    {n : ℕ} (p : Fin n → Move X) (W : Move X) : X :=
  τ n (fun i => (Fin.snoc (α := fun _ => Move X) p W i).val)

-- For an unattainable point, invFun chooses an arbitrary legal open move.
private noncomputable def history [Nonempty (Move X)]
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X) :
    (n : ℕ) → (Fin n → X) → Fin n → Move X
  | 0, _ => Fin.elim0
  | n + 1, h =>
    let p := history τ n (fun i => h i.castSucc)
    Fin.snoc p (Function.invFun (reply τ p) (h (Fin.last n)))

/-- A dense selection against every tree of dense sets defeats every POINT strategy. -/
public theorem no_point [Nonempty X]
    (hs : ∀ D : List X → Set X, (∀ s, Dense (D s)) →
      ∃ x : ℕ → X, (∀ n, x n ∈ D (List.ofFn fun i : Fin n => x i.val)) ∧ Dense (range x)) :
    ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
      (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
        ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  rintro ⟨τ, hτ, hwin⟩
  let : Nonempty (Move X) := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have legal {n : ℕ} (p : Fin n → Move X) (W : Move X) : reply τ p W ∈ W.val := by
    let q : Fin (n + 1) → Move X := Fin.snoc p W
    have hq : q (Fin.last n) = W := Fin.snoc_last _ _
    have h := hτ n (fun i => (q i).val) (fun i => (q i).property)
    change reply τ p W ∈ (q (Fin.last n)).val at h
    rw [hq] at h
    exact h
  let D (s : List X) : Set X := List.ofFnRec (C := fun _ => Set X)
    (fun n h => range (reply τ (history τ n h))) s
  have hD (n : ℕ) (h : Fin n → X) :
      D (List.ofFn h) = range (reply τ (history τ n h)) :=
    List.ofFnRec_ofFn (C := fun _ => Set X) (fun m f => range (reply τ (history τ m f))) h
  have denseD (s : List X) : Dense (D s) := by
    rw [← List.ofFn_get s, hD]
    apply dense_iff_inter_open.mpr
    intro W ho hw
    let V : Move X := ⟨W, ho, hw⟩
    exact ⟨_, legal _ V, mem_range_self V⟩
  obtain ⟨x, hx, hd⟩ := hs D denseD
  let p (n : ℕ) := history τ n (fun i => x i.val)
  let U (n : ℕ) := Function.invFun (reply τ (p n)) (x n)
  have step (n : ℕ) : p (n + 1) = Fin.snoc (p n) (U n) := by
    unfold p
    rw [history]
    rfl
  have hp (n : ℕ) : p n = fun i => U i.val := by
    induction n with
    | zero => exact funext fun i => Fin.elim0 i
    | succ n ih =>
      rw [step, ih]
      exact Fin.snoc_init_self (fun i : Fin (n + 1) => U i.val)
  have he : (fun n => τ n (fun i : Fin (n + 1) => (U i.val).val)) = x := by
    funext n
    have hn := hx n
    rw [hD] at hn
    have eq : reply τ (p n) (U n) = x n :=
      Function.invFun_eq (f := reply τ (p n)) (b := x n) hn
    unfold reply at eq
    rw [← step n, hp] at eq
    exact eq
  apply hwin (fun n => (U n).val) (fun n => (U n).property)
  rw [he]
  exact hd

private def play (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i => play m i.val)
termination_by n
decreasing_by exact i.isLt

/-- On a countable space, a nondense transversal for every countable family of
nonempty open sets defeats every OPEN strategy. -/
public theorem no_open [Countable X]
    (hs : ∀ U : Set (Set X), U.Countable → (∀ W ∈ U, IsOpen W ∧ W.Nonempty) →
      ∃ L : Set X, ¬ Dense L ∧ ∀ W ∈ U, (L ∩ W).Nonempty) :
    ¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
      (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
      ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x) := by
  rintro ⟨σ, hσ, hwin⟩
  let U := range (fun p : Σ n : ℕ, Fin n → X => σ p.1 p.2)
  obtain ⟨L, hL, hmeet⟩ := hs U (countable_range _) (by
    rintro _ ⟨⟨n, s⟩, rfl⟩
    exact hσ n s)
  have hit (n : ℕ) (s : Fin n → X) : ∃ x, x ∈ L ∧ x ∈ σ n s :=
    hmeet _ ⟨⟨n, s⟩, rfl⟩
  let m (n : ℕ) (s : Fin n → X) := (hit n s).choose
  have hx (n : ℕ) : play m n ∈ L ∧ play m n ∈ σ n (fun i => play m i.val) := by
    rw [play]
    exact (hit n (fun i => play m i.val)).choose_spec
  apply hL
  apply (hwin (play m) (fun n => (hx n).2)).mono
  rintro _ ⟨n, rfl⟩
  exact (hx n).1

end TopologyByExample.BranchGame

end _Consolidated_010

-- Source: TopologyByExample.Theorems.GameNeutral
section _Consolidated_011

/-!
# A countable Hausdorff space with a neutral point-picking game

Use the finite binary words. Start from a Hausdorff basis whose members
contain arbitrarily high whole levels. Add the complements of selected
branches as open sets. An uncountable selection defeats OPEN because a
single selected branch can meet every move of a given strategy.

To defeat POINT we arrange that every tree of dense response sets admits
a dense play. At each stage of a recursion of length continuum, fewer than
continuum many branches have been selected. This lets us find the play by
the finite exception argument in GameTree. Keeping countably many paths
out of the selection protects that play at all later stages.

## Main statement

* `TopologyByExample.BranchGame.exists_neutral_space`: in ZFC there is a nonempty Hausdorff space in
  which neither player has a winning strategy in the point-picking game.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.BranchGame

private theorem select_branches (U : ℕ → Set Word) :
    ∃ B : Set BranchGame.Path, #B = 𝔠 ∧ ∀ D : List Word → Set Word,
      (∀ s, Hit U B (D s)) → ∃ x : ℕ → Word,
        (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U B (range x) := by
  apply reserve path_card strategies_card
  intro D R hr
  by_cases h : ∀ s, Hit U R (D s)
  · obtain ⟨x, hx, hd⟩ := select_play hr h
    obtain ⟨T, ht, hrt, hp⟩ := protect hd
    exact ⟨T, ht, hrt, fun B _ hb _ ↦ ⟨x, hx, hp B hb⟩⟩
  refine ⟨∅, countable_empty, disjoint_empty _, fun B hB _ hd ↦ ?_⟩
  exact (h fun s i F hf n ↦ hd s i F (hf.trans hB) n).elim

/-- In ZFC there is a nonempty Hausdorff space in which neither player has a winning strategy in
the point-picking game: OPEN cannot force the chosen points to be dense, and POINT cannot force them
not to be dense. -/
public theorem exists_neutral_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧
      (¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
        (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
        ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x)) ∧
      ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
        (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
        ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
          ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  obtain ⟨U, hu⟩ := topology
  obtain ⟨B, hb, hsel⟩ := select_branches U
  obtain ⟨t, ht, hd, ho⟩ := hu B (fun hc ↦ aleph0_lt_continuum.not_ge (hb ▸ hc.le_aleph0))
  have : Nonempty Word := ⟨initialWord (fun _ ↦ false) 0⟩
  refine ⟨Word, t, this, ht, no_open ho, no_point ?_⟩
  intro D hD
  obtain ⟨x, hx, hx'⟩ := hsel D fun s ↦ (hd _).mp (hD s)
  exact ⟨x, hx, (hd _).mpr hx'⟩

end TopologyByExample.BranchGame

end _Consolidated_011

-- Source: TopologyByExample.Theorems.IndependentLinkedFilters
section _Consolidated_012

/-!
# Filter extensions preserving an independent linked matrix

Finite patterns use finitely many columns. Deciding an arbitrary subset costs
only finitely many columns, leaving all other patterns compatible with the
extended filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A finite admissible pattern of rows and linking degrees in finitely many columns. -/
structure Pattern (ι : Type*) where
  /-- The columns used by the pattern. -/
  columns : Finset ι
  /-- The finite collection of rows used in each column. -/
  rows : ι → Finset ι
  /-- The linking degree used in each column. -/
  degree : ι → ℕ
  /-- The number of chosen rows does not exceed the linking degree. -/
  admissible : ∀ y ∈ columns, (rows y).card ≤ degree y

/-- The subset prescribed by a finite pattern. -/
def Pattern.realization (p : Pattern ι) (A : ι → ι → ℕ → Set α) : Set α :=
  {z | ∀ y ∈ p.columns, ∀ x ∈ p.rows y, z ∈ A x y (p.degree y)}

/-- An empty pattern imposes no condition. -/
def Pattern.empty : Pattern ι := ⟨∅, fun _ ↦ ∅, fun _ ↦ 0, by simp⟩

@[simp] theorem Pattern.realization_empty (A : ι → ι → ℕ → Set α) :
    (Pattern.empty : Pattern ι).realization A = univ := by ext; simp [realization, empty]

/-- Patterns supported on disjoint columns can be combined. -/
def Pattern.combine (p q : Pattern ι) : Pattern ι := by
  classical
  exact ⟨p.columns ∪ q.columns,
    fun y ↦ if y ∈ p.columns then p.rows y else q.rows y,
    fun y ↦ if y ∈ p.columns then p.degree y else q.degree y,
    fun y hy ↦ by
      by_cases hp : y ∈ p.columns
      · simpa [hp] using p.admissible y hp
      · simpa [hp] using q.admissible y
          ((Finset.mem_union.mp hy).resolve_left hp)⟩

/-- Combining disjoint patterns intersects their realizations. -/
theorem Pattern.realization_combine (p q : Pattern ι)
    (h : Disjoint p.columns q.columns) (A : ι → ι → ℕ → Set α) :
    (p.combine q).realization A = p.realization A ∩ q.realization A := by
  classical
  ext z
  constructor
  · intro hz
    constructor
    · intro y hy x hx
      simpa [combine, hy] using
        hz y (Finset.mem_union_left _ hy) x (by simpa [combine, hy] using hx)
    · intro y hy x hx
      have hp : y ∉ p.columns := fun hp ↦ Finset.disjoint_left.mp h hp hy
      simpa [combine, hp] using
        hz y (Finset.mem_union_right _ hy) x (by simpa [combine, hp] using hx)
  · rintro ⟨hp, hq⟩ y hy x hx
    by_cases hpy : y ∈ p.columns
    · simpa [combine, hpy] using hp y hpy x (by simpa [combine, hpy] using hx)
    · have hqy := (Finset.mem_union.mp hy).resolve_left hpy
      simpa [combine, hpy] using hq y hqy x (by simpa [combine, hpy] using hx)

/-- Every admissible pattern on the available columns remains compatible with the filter. -/
def Independent (A : ι → ι → ℕ → Set α) (F : Filter α) (K : Set ι) : Prop :=
  ∀ p : Pattern ι, (p.columns : Set ι) ⊆ K → NeBot (F ⊓ 𝓟 (p.realization A))

/-- Independence in particular guarantees a proper filter. -/
theorem Independent.neBot {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) : NeBot F := by
  simpa using h Pattern.empty (by simp [Pattern.empty])

/-- Restricting the collection of available columns preserves independence. -/
theorem Independent.restrict {A : ι → ι → ℕ → Set α} {F : Filter α} {K L : Set ι}
    (h : Independent A F K) (hLK : L ⊆ K) : Independent A F L :=
  fun p hp ↦ h p (hp.trans hLK)

/-- Adding one finite pattern to the filter costs only the columns of that pattern. -/
theorem Independent.extend_pattern {A : ι → ι → ℕ → Set α} {F : Filter α}
    {K : Set ι} (h : Independent A F K) (p : Pattern ι)
    (hp : (p.columns : Set ι) ⊆ K) :
    Independent A (F ⊓ 𝓟 (p.realization A)) (K \ p.columns) := by
  classical
  intro q hq
  have hd : Disjoint p.columns q.columns := Finset.disjoint_left.mpr fun x hx hxq ↦
    (hq hxq).2 hx
  have hc : ((p.combine q).columns : Set ι) ⊆ K := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hp hx
    · exact (hq hx).1
  have hn := h (p.combine q) hc
  rwa [Pattern.realization_combine p q hd, ← inf_principal, ← inf_assoc] at hn

/-- An arbitrary subset can be decided while sacrificing only finitely many columns. -/
theorem Independent.reject {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) (s : Set α) (hs : ¬Independent A (F ⊓ 𝓟 s) K) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ sᶜ ∈ G := by
  classical
  unfold Independent at hs
  push Not at hs
  obtain ⟨p, hp, hbad⟩ := hs
  refine ⟨F ⊓ 𝓟 (p.realization A), p.columns, inf_le_left, hp,
    h.extend_pattern p hp, ?_⟩
  apply inf_principal_eq_bot.mp
  have he : (F ⊓ 𝓟 s) ⊓ 𝓟 (p.realization A) = ⊥ := by
    simpa only [neBot_iff, not_not] using hbad
  simpa only [inf_assoc, inf_comm, inf_left_comm] using he

/-- An arbitrary subset can be decided while sacrificing only finitely many columns. -/
theorem Independent.decide {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) (s : Set α) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ (s ∈ G ∨ sᶜ ∈ G) := by
  by_cases hs : Independent A (F ⊓ 𝓟 s) K
  · refine ⟨F ⊓ 𝓟 s, ∅, inf_le_left, by simp, ?_, Or.inl ?_⟩
    · simpa using hs
    · exact mem_inf_of_right (mem_principal_self s)
  · obtain ⟨G, D, hGF, hDK, hG, hsG⟩ := h.reject s hs
    exact ⟨G, D, hGF, hDK, hG, Or.inr hsG⟩

/-- A directed limit preserves independence on every common collection of columns. -/
theorem Independent.iInf {τ : Type*} [Nonempty τ] {A : ι → ι → ℕ → Set α}
    {F : τ → Filter α} {K : Set ι} (h : ∀ t, Independent A (F t) K)
    (hd : Directed (· ≥ ·) F) : Independent A (⨅ t, F t) K := by
  intro p hp
  have hd' : Directed (· ≥ ·) (fun t ↦ F t ⊓ 𝓟 (p.realization A)) := by
    intro s t
    obtain ⟨u, hus, hut⟩ := hd s t
    exact ⟨u, inf_le_inf_right _ hus, inf_le_inf_right _ hut⟩
  have hn := iInf_neBot_of_directed' hd' (fun t ↦ h t p hp)
  apply hn.mono
  refine le_inf (le_iInf fun t ↦ (iInf_le _ t).trans inf_le_left) ?_
  exact (iInf_le _ (Classical.arbitrary τ)).trans inf_le_right

end TopologyByExample.LinkedFilters

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.LinkedOKRefinement
section _Consolidated_013

/-!
# The OK refinement supplied by one linked column

A decreasing sequence of filter members is refined by continuum many sets.
The intersection of `n` distinct refinements is almost contained in the `n`th
member of the sequence. Only the chosen column is consumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A finite intersection of members of a family. -/
def finiteIntersection (V : ι → Set α) (E : Finset ι) : Set α := ⋂ x ∈ E, V x

/-- The filter generated by adjoining a family of sets to a given filter. -/
def adjoinFamily (F : Filter α) (V : ι → Set α) : Filter α :=
  ⨅ E : Finset ι, F ⊓ 𝓟 (finiteIntersection V E)

/-- Adjoining a family extends the original filter. -/
theorem adjoinFamily_le (F : Filter α) (V : ι → Set α) : adjoinFamily F V ≤ F :=
  (iInf_le _ ∅).trans inf_le_left

/-- Every adjoined set belongs to the resulting filter. -/
theorem mem_adjoinFamily (F : Filter α) (V : ι → Set α) (x : ι) :
    V x ∈ adjoinFamily F V := by
  classical
  have hle : adjoinFamily F V ≤ F ⊓ 𝓟 (finiteIntersection V {x}) := by
    unfold adjoinFamily
    exact iInf_le (fun E : Finset ι ↦ F ⊓ 𝓟 (finiteIntersection V E)) {x}
  apply hle
  simpa [finiteIntersection] using
    (mem_inf_of_right (mem_principal_self (finiteIntersection V {x})) :
      finiteIntersection V {x} ∈ F ⊓ 𝓟 (finiteIntersection V {x}))

/-- Finite intersections form a decreasing directed family of principal filters. -/
theorem finiteIntersection_directed (F : Filter α) (V : ι → Set α) :
    Directed (· ≥ ·) (fun E : Finset ι ↦ F ⊓ 𝓟 (finiteIntersection V E)) := by
  classical
  intro E D
  refine ⟨E ∪ D, inf_le_inf_left _ (principal_mono.mpr ?_),
    inf_le_inf_left _ (principal_mono.mpr ?_)⟩
  · intro z hz
    exact mem_iInter₂.mpr fun x hx ↦ mem_iInter₂.mp hz x (Finset.mem_union_left _ hx)
  · intro z hz
    exact mem_iInter₂.mpr fun x hx ↦ mem_iInter₂.mp hz x (Finset.mem_union_right _ hx)

/-- The standard refinement supplied by a single column. -/
def okaySets (A : ι → ι → ℕ → Set α) (β : ι) (U : ℕ → Set α) (x : ι) : Set α :=
  ⋃ k : ℕ, A x β (k + 1) ∩ U (k + 1)

/-- Every degree contributes to the OK refinement. -/
theorem mem_okaySets {A : ι → ι → ℕ → Set α} {β x : ι} {U : ℕ → Set α}
    {k : ℕ} {z : α} (hA : z ∈ A x β (k + 1)) (hU : z ∈ U (k + 1)) :
    z ∈ okaySets A β U x := mem_iUnion.mpr ⟨k, hA, hU⟩

/-- The linkedness bound makes each finite refinement intersection almost subordinate. -/
theorem okaySets_finite_error (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (β : ι) (U : ℕ → Set α) (hU : Antitone U) (E : Finset ι) (hE : E.Nonempty) :
    (finiteIntersection (okaySets A β U) E \ U E.card).Finite := by
  have hc : E.card = (E.card - 1) + 1 := by have := Finset.card_pos.mpr hE; omega
  apply (hfinite β (E.card - 1) E hc).subset
  rintro z ⟨hz, hzU⟩
  apply mem_iInter₂.mpr
  intro x hx
  obtain ⟨k, hkA, hkU⟩ := mem_iUnion.mp (mem_iInter₂.mp hz x hx)
  have hk : k + 1 < E.card := by
    by_contra hn
    exact hzU (hU (le_of_not_gt hn) hkU)
  exact hmono x β (by omega) hkA

/-- A pattern using exactly one column. -/
def Pattern.single (β : ι) (E : Finset ι) (n : ℕ) (h : E.card ≤ n) : Pattern ι :=
  ⟨{β}, fun _ ↦ E, fun _ ↦ n, fun _ _ ↦ h⟩

/-- Adjoining the OK family preserves every pattern on the remaining columns. -/
theorem Independent.adjoin_okaySets {A : ι → ι → ℕ → Set α} {F : Filter α}
    {K : Set ι} (h : Independent A F K) (β : ι) (hβ : β ∈ K)
    (U : ℕ → Set α) (hU : ∀ n, U n ∈ F) :
    Independent A (adjoinFamily F (okaySets A β U)) (K \ {β}) := by
  classical
  intro q hq
  let V := okaySets A β U
  have hfinite (E : Finset ι) :
      NeBot ((F ⊓ 𝓟 (finiteIntersection V E)) ⊓ 𝓟 (q.realization A)) := by
    let p := Pattern.single β E (E.card + 1) (Nat.le_succ _)
    have hp : (p.columns : Set ι) ⊆ K := by simpa [p, Pattern.single] using hβ
    have hd : Disjoint p.columns q.columns := by
      apply Finset.disjoint_left.mpr
      intro x hx hxq
      have he : x = β := by simpa [p, Pattern.single] using hx
      exact (hq hxq).2 he
    have hc : ((p.combine q).columns : Set ι) ⊆ K := by
      intro x hx
      rcases Finset.mem_union.mp hx with hx | hx
      · exact hp hx
      · exact (hq hx).1
    have hn := h (p.combine q) hc
    have hUf : F ⊓ 𝓟 (U (E.card + 1)) = F := inf_eq_left.mpr
      (le_principal_iff.mpr (hU _))
    have hn' : NeBot ((F ⊓ 𝓟 (U (E.card + 1))) ⊓
        𝓟 ((p.combine q).realization A)) := by simpa [hUf] using hn
    apply hn'.mono
    rw [inf_assoc, inf_principal, inf_assoc, inf_principal]
    apply inf_le_inf_left
    apply principal_mono.mpr
    rintro z ⟨hzU, hzp⟩
    rw [Pattern.realization_combine p q hd] at hzp
    refine ⟨mem_iInter₂.mpr fun x hx ↦ ?_, hzp.2⟩
    apply mem_okaySets (k := E.card) _ hzU
    exact hzp.1 β (by simp [p, Pattern.single]) x hx
  have hd := finiteIntersection_directed (F ⊓ 𝓟 (q.realization A)) V
  have hn : NeBot (⨅ E : Finset ι,
      (F ⊓ 𝓟 (q.realization A)) ⊓ 𝓟 (finiteIntersection V E)) :=
    iInf_neBot_of_directed' hd fun E ↦ by
      simpa only [inf_assoc, inf_comm, inf_left_comm] using hfinite E
  apply hn.mono
  refine le_inf (le_iInf fun E ↦ ?_) ?_
  · exact le_inf (((iInf_le _ E).trans inf_le_left).trans inf_le_left)
      ((iInf_le _ E).trans inf_le_right)
  · exact ((iInf_le _ ∅).trans inf_le_left).trans inf_le_right

end TopologyByExample.LinkedFilters

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.LinkedSequenceRequirements
section _Consolidated_014

/-!
# Resolving an entire sequence requirement

Each decreasing sequence is either excluded from the eventual ultrafilter or
given an OK refinement immediately. This avoids any regularity assumption on
the continuum or any need to enumerate a requirement repeatedly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A sequence is either excluded or supplied with an OK refinement in the filter. -/
def SequenceHandled (ι : Type*) (F : Filter α) (U : ℕ → Set α) : Prop :=
  (∃ n, (U n)ᶜ ∈ F) ∨ ∃ V : ι → Set α, (∀ x, V x ∈ F) ∧
    ∀ E : Finset ι, E.Nonempty → (finiteIntersection V E \ U E.card).Finite

/-- A handled requirement remains handled in every stronger filter. -/
theorem SequenceHandled.mono {F G : Filter α} {U : ℕ → Set α}
    (h : SequenceHandled ι F U) (hGF : G ≤ F) : SequenceHandled ι G U := by
  rcases h with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact Or.inl ⟨n, hGF hn⟩
  · exact Or.inr ⟨V, fun x ↦ hGF (hV x), hVU⟩

/-- One decreasing sequence can be resolved at the cost of finitely many columns. -/
theorem Independent.handleSequence {A : ι → ι → ℕ → Set α}
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {F : Filter α} {K : Set ι} (h : Independent A F K) (hK : K.Nonempty)
    (U : ℕ → Set α) (hU : Antitone U) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ SequenceHandled ι G U := by
  classical
  by_cases hall : ∀ n, Independent A (F ⊓ 𝓟 (U n)) K
  · let H := ⨅ n : ℕ, F ⊓ 𝓟 (U n)
    have hd : Directed (· ≥ ·) (fun n ↦ F ⊓ 𝓟 (U n)) := by
      intro n m
      exact ⟨max n m, inf_le_inf_left _ (principal_mono.mpr (hU (le_max_left _ _))),
        inf_le_inf_left _ (principal_mono.mpr (hU (le_max_right _ _)))⟩
    have hH : Independent A H K := Independent.iInf hall hd
    have hHF : H ≤ F := (iInf_le _ 0).trans inf_le_left
    have hUH (n : ℕ) : U n ∈ H := by
      have hle : H ≤ F ⊓ 𝓟 (U n) := iInf_le _ n
      exact hle (mem_inf_of_right (mem_principal_self _))
    obtain ⟨β, hβ⟩ := hK
    refine ⟨adjoinFamily H (okaySets A β U), {β}, (adjoinFamily_le _ _).trans hHF,
      by simpa using hβ, ?_, Or.inr ?_⟩
    · simpa using hH.adjoin_okaySets β hβ U hUH
    · exact ⟨okaySets A β U, mem_adjoinFamily _ _,
        okaySets_finite_error A hmono hfinite β U hU⟩
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    obtain ⟨G, D, hGF, hDK, hG, hnot⟩ := h.reject (U n) hn
    exact ⟨G, D, hGF, hDK, hG, Or.inl ⟨n, hnot⟩⟩

/-- Handling a constant sequence decides the corresponding set in a free filter. -/
theorem SequenceHandled.constant_decided [Nonempty ι] {F : Filter α}
    (hfree : F ≤ cofinite) (s : Set α) (h : SequenceHandled ι F (fun _ ↦ s)) :
    s ∈ F ∨ sᶜ ∈ F := by
  classical
  rcases h with ⟨_, hn⟩ | ⟨V, hV, hVU⟩
  · exact Or.inr hn
  · let x := Classical.arbitrary ι
    have he : (V x \ s).Finite := by
      simpa [finiteIntersection] using hVU {x} (Finset.singleton_nonempty x)
    apply Or.inl
    apply mem_of_superset (inter_mem (hV x) (hfree he.compl_mem_cofinite))
    intro z hz
    by_contra hzs
    exact hz.2 ⟨hz.1, hzs⟩

/-- Replacing a sequence by its finite initial intersections makes it decreasing. -/
def decreasingSequence (U : ℕ → Set α) (n : ℕ) : Set α := ⋂ k ≤ n, U k

/-- Initial finite intersections decrease with their index. -/
theorem decreasingSequence_antitone (U : ℕ → Set α) : Antitone (decreasingSequence U) := by
  intro n m hnm z hz
  exact mem_iInter₂.mpr fun k hk ↦ mem_iInter₂.mp hz k (hk.trans hnm)

/-- The normalized sequence refines each of its original terms. -/
theorem decreasingSequence_subset (U : ℕ → Set α) (n : ℕ) :
    decreasingSequence U n ⊆ U n := fun _ hz ↦ mem_iInter₂.mp hz n le_rfl

/-- Normalization preserves membership in any filter. -/
theorem decreasingSequence_mem {F : Filter α} {U : ℕ → Set α}
    (hU : ∀ n, U n ∈ F) (n : ℕ) : decreasingSequence U n ∈ F := by
  exact (biInter_mem (finite_Iic n)).mpr fun k _ ↦ hU k

end TopologyByExample.LinkedFilters

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.LinkedFilterRecursion
section _Consolidated_015

/-!
# A continuum-length recursion with finite column costs

Each proper initial segment consumes fewer than continuum many columns. Directed
limits preserve all patterns on the remaining columns. The resulting filter
handles every scheduled decreasing sequence, without assuming regularity of the
continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.LinkedFilters

/-- Stages indexed by the initial ordinal of cardinality continuum. -/
abbrev Stage := BernsteinRecursion.Index

instance : Infinite Stage := Cardinal.infinite_iff.mpr
  (by simpa only [BernsteinRecursion.cardinal_index] using aleph0_le_continuum)

/-- The data retained after one stage. -/
structure StageData (ι α : Type) where
  /-- The filter after resolving this stage's requirement. -/
  filter : Filter α
  /-- The finitely many columns consumed at this stage. -/
  spent : Finset ι

/-- The matrix, initial filter and decreasing sequence requirements for the recursion. -/
structure Programme (ι α : Type) where
  /-- The linked matrix. -/
  matrix : ι → ι → ℕ → Set α
  /-- Matrix entries increase with their linking degree. -/
  monotone : ∀ x y, Monotone (matrix x y)
  /-- Each excess intersection within a column is finite. -/
  finite_excess : ∀ y n (E : Finset ι), E.card = n + 1 →
    (⋂ x ∈ E, matrix x y n).Finite
  /-- The starting filter. -/
  initial : Filter α
  /-- All columns are initially independent. -/
  independent : Independent matrix initial univ
  /-- There are continuum many available columns. -/
  cardinal : #ι = 𝔠
  /-- The decreasing sequence assigned to each stage. -/
  requirement : Stage → ℕ → Set α
  /-- Each requirement is decreasing. -/
  antitone : ∀ a, Antitone (requirement a)

variable {ι α : Type}

/-- The columns consumed strictly before the current stage. -/
def usedBefore {a : Stage} (old : Iio a → StageData ι α) : Set ι :=
  ⋃ b : Iio a, ((old b).spent : Set ι)

/-- Finitely many columns per earlier stage cannot exhaust continuum many columns. -/
theorem available_nonempty (hι : #ι = 𝔠) {a : Stage} (old : Iio a → StageData ι α) :
    (usedBefore old)ᶜ.Nonempty := by
  have hi : (⨆ b : Iio a, #((old b).spent : Set ι)) ≤ ℵ₀ :=
    ciSup_le' fun _ ↦ mk_le_aleph0
  have hb : #(usedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le (fun b : Iio a ↦ ((old b).spent : Set ι))).trans
      (by gcongr)
  have hsmall : #(usedBefore old) < 𝔠 := hb.trans_lt
    (mul_lt_of_lt aleph0_le_continuum (BernsteinRecursion.cardinal_initial a)
      aleph0_lt_continuum)
  obtain ⟨x, _, hx⟩ := BernsteinRecursion.exists_outside
    (C := (univ : Set ι)) (by simpa using hι) hsmall
  exact ⟨x, hx⟩

/-- The invariants needed from an earlier history. -/
structure GoodHistory (p : Programme ι α) {a : Stage} (old : Iio a → StageData ι α) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b, (old b).filter ≤ p.initial
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → (old c).filter ≤ (old b).filter
  /-- Every earlier filter supports all columns still available now. -/
  independent : ∀ b, Independent p.matrix (old b).filter (usedBefore old)ᶜ

/-- The filter generated by the initial filter and the earlier chain. -/
def pastFilter (p : Programme ι α) {a : Stage} (old : Iio a → StageData ι α) : Filter α :=
  ⨅ b : Option (Iio a), b.elim p.initial (fun b ↦ (old b).filter)

/-- The earlier filters and the initial filter form a decreasing directed family. -/
theorem GoodHistory.directed {p : Programme ι α} {a : Stage}
    {old : Iio a → StageData ι α} (h : GoodHistory p old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦
      b.elim p.initial (fun b ↦ (old b).filter)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

/-- The filter at the start of a stage supports every unconsumed column. -/
theorem GoodHistory.past_independent {p : Programme ι α} {a : Stage}
    {old : Iio a → StageData ι α} (h : GoodHistory p old) :
    Independent p.matrix (pastFilter p old) (usedBefore old)ᶜ := by
  apply Independent.iInf _ h.directed
  intro b
  cases b with
  | none => exact p.independent.restrict (subset_univ _)
  | some b => exact h.independent b

/-- The guarantees supplied by one completed stage. -/
structure StepProperty (p : Programme ι α) (a : Stage) (old : Iio a → StageData ι α)
    (d : StageData ι α) : Prop where
  /-- The new filter extends the initial one. -/
  extends_initial : d.filter ≤ p.initial
  /-- The new filter extends every earlier filter. -/
  extends_past : ∀ b, d.filter ≤ (old b).filter
  /-- All remaining columns are independent. -/
  independent : Independent p.matrix d.filter (usedBefore old ∪ d.spent)ᶜ
  /-- The current requirement has been resolved. -/
  handled : SequenceHandled ι d.filter (p.requirement a)

/-- A valid earlier history can always be extended through its next requirement. -/
theorem Programme.exists_step (p : Programme ι α) (a : Stage)
    (old : Iio a → StageData ι α) (h : GoodHistory p old) :
    ∃ d : StageData ι α, StepProperty p a old d := by
  obtain ⟨G, D, hGF, _, hG, hU⟩ := h.past_independent.handleSequence
    p.monotone p.finite_excess (available_nonempty p.cardinal old)
    (p.requirement a) (p.antitone a)
  refine ⟨⟨G, D⟩, ⟨hGF.trans (iInf_le _ none),
    fun b ↦ hGF.trans (iInf_le _ (some b)), ?_, hU⟩⟩
  simpa only [sdiff_eq, compl_union] using hG

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def Programme.step (p : Programme ι α) (a : Stage) (old : Iio a → StageData ι α) :
    StageData ι α := by
  classical
  exact if h : GoodHistory p old then (p.exists_step a old h).choose else ⟨p.initial, ∅⟩

/-- A valid input history receives the promised extension. -/
theorem Programme.step_spec (p : Programme ι α) (a : Stage)
    (old : Iio a → StageData ι α) (h : GoodHistory p old) :
    StepProperty p a old (p.step a old) := by
  simpa only [Programme.step, dite_eq_left h] using (p.exists_step a old h).choose_spec

/-- The actual continuum-length sequence of filter extensions. -/
def Programme.stages (p : Programme ι α) : Stage → StageData ι α :=
  wellFounded_lt.fix fun a old ↦ p.step a (fun b : Iio a ↦ old b b.property)

/-- The recursion equation at one stage. -/
theorem Programme.stages_eq (p : Programme ι α) (a : Stage) :
    p.stages a = p.step a (fun b : Iio a ↦ p.stages b) := by
  rw [Programme.stages, WellFounded.fix_eq]

/-- Every stage satisfies its extension, independence and requirement invariants. -/
theorem Programme.stages_spec (p : Programme ι α) (a : Stage) :
    StepProperty p a (fun b : Iio a ↦ p.stages b) (p.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction with
  | h a ih =>
    have hh : GoodHistory p (fun b : Iio a ↦ p.stages b) := by
      constructor
      · intro b
        exact (ih b b.property).extends_initial
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).extends_past ⟨b, hbc⟩
        · exact le_rfl
      · intro b
        apply (ih b b.property).independent.restrict
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage) < a :=
            lt_trans (show (c.val : Stage) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [p.stages_eq a]
    exact p.step_spec a _ hh

/-- The filters form an antitone sequence in the filter order. -/
theorem Programme.stages_antitone (p : Programme ι α) :
    Antitone (fun a ↦ (p.stages a).filter) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (p.stages_spec b).extends_past ⟨a, hab⟩
  · exact le_rfl

/-- The final filter is generated by all stages. -/
def Programme.result (p : Programme ι α) : Filter α := ⨅ a, (p.stages a).filter

/-- The final filter is proper. -/
theorem Programme.result_neBot (p : Programme ι α) : NeBot p.result := by
  apply iInf_neBot_of_directed' p.stages_antitone.directed_ge
  intro a
  exact (p.stages_spec a).independent.neBot

/-- The final filter extends the initial filter. -/
theorem Programme.result_le_initial (p : Programme ι α) : p.result ≤ p.initial :=
  (iInf_le _ (Classical.arbitrary Stage)).trans (p.stages_spec _).extends_initial

/-- Every scheduled sequence is handled in the final filter. -/
theorem Programme.result_handles (p : Programme ι α) (a : Stage) :
    SequenceHandled ι p.result (p.requirement a) :=
  (p.stages_spec a).handled.mono (iInf_le _ a)

end TopologyByExample.LinkedFilters

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.NovakRecursion
section _Consolidated_016

/-!
# Selection avoiding an involution

The recursion keeps one point per stage. Its initial-segment bound does not
require the indexing cardinal to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Ordinal
namespace TopologyByExample.NovakRecursion

variable {X : Type} (κ : Cardinal) (hκ : ℵ₀ ≤ κ)

/-- Stages indexed by the initial ordinal of the prescribed cardinal. -/
abbrev Index := κ.ord.ToType

/-- Every proper initial segment is smaller than the indexing cardinal. -/
theorem cardinal_initial (a : Index κ) : #(Iio a) < κ := by
  have h : Cardinal.ord #(Index κ) = typeLT (Index κ) := by
    rw [Cardinal.mk_ord_toType, Ordinal.type_toType]
  simpa only [Cardinal.mk_ord_toType] using Cardinal.mk_Iio_lt a h

include hκ

/-- A stage avoids all previous selected points and their images. -/
theorem exists_fresh (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) (a : Index κ) (old : ∀ b, b < a → X) :
    ∃ x ∈ C a, ∀ b (hb : b < a), x ≠ old b hb ∧ x ≠ f (old b hb) := by
  let M := range (fun b : Iio a ↦ old b b.property) ∪
    range (fun b : Iio a ↦ f (old b b.property))
  have hm : #M < κ := (mk_union_le _ _).trans_lt
    (add_lt_of_lt hκ (mk_range_le.trans_lt (cardinal_initial κ a))
      (mk_range_le.trans_lt (cardinal_initial κ a)))
  have hn : ¬C a ⊆ M := fun h ↦ hm.not_ge ((hC a).trans (mk_le_mk_of_subset h))
  obtain ⟨x, hx, hxm⟩ := not_subset.mp hn
  exact ⟨x, hx, fun b hb ↦
    ⟨fun he ↦ hxm (Or.inl ⟨⟨b, hb⟩, he.symm⟩),
      fun he ↦ hxm (Or.inr ⟨⟨b, hb⟩, he.symm⟩)⟩⟩

/-- Select one fresh point at every stage. -/
def points (f : X → X) (C : Index κ → Set X) (hC : ∀ a, κ ≤ #(C a)) : Index κ → X :=
  wellFounded_lt.fix fun a old ↦ (exists_fresh κ hκ f C hC a old).choose

/-- The selected point belongs to its prescribed set and avoids earlier points and images. -/
theorem points_spec (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) (a : Index κ) :
    points κ hκ f C hC a ∈ C a ∧
      ∀ b < a, points κ hκ f C hC a ≠ points κ hκ f C hC b ∧
        points κ hκ f C hC a ≠ f (points κ hκ f C hC b) := by
  rw [points, WellFounded.fix_eq]
  exact (exists_fresh κ hκ f C hC a (fun b _ ↦ points κ hκ f C hC b)).choose_spec

/-- All selected points are distinct. -/
theorem points_injective (f : X → X) (C : Index κ → Set X)
    (hC : ∀ a, κ ≤ #(C a)) : Function.Injective (points κ hκ f C hC) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((points_spec κ hκ f C hC b).2 a h).1 he.symm)
  · exact h
  · exact False.elim (((points_spec κ hκ f C hC a).2 b h).1 he)

/-- For a fixed-point-free involution, the selected range is disjoint from its image. -/
theorem disjoint_image (f : X → X) (hf : Function.Involutive f)
    (hn : ∀ x, f x ≠ x) (C : Index κ → Set X) (hC : ∀ a, κ ≤ #(C a)) :
    Disjoint (range (points κ hκ f C hC)) (f '' range (points κ hκ f C hC)) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨_, ⟨b, rfl⟩, he⟩
  rcases lt_trichotomy a b with h | rfl | h
  · have he' := congrArg f he
    rw [hf] at he'
    exact ((points_spec κ hκ f C hC b).2 a h).2 he'
  · exact hn _ he
  · exact ((points_spec κ hκ f C hC a).2 b h).2 he.symm

end TopologyByExample.NovakRecursion

end
end _Consolidated_016
