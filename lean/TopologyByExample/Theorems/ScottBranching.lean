/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottRanks
import all TopologyByExample.Theorems.ScottRanks
import Mathlib.Topology.Compactness.LocallyCompact
import TopologyByExample.Theorems.SparseTwin051

/-!
# Common lower bounds preserving countable branching

Given a system of indices, specify decreasing nonempty sets
of successors at each index. A successor can refine the set containing
it. If all the labels lie in a compact subset of an open set in a
locally compact Scott space, a single point of the open set lies below
the labels of a nonempty subsystem still meeting every requirement at
each of its indices.

Two applications of the Scott lower bound lemma give the successor
and limit steps of a countable ordinal induction. Compactness then
allows all the countably many requirements to be met at once.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ScottBranching

variable {ι X : Type*} [TopologicalSpace X]

/-- Each index has arbitrarily fine choices of successors. Once a choice
has been made, further choices can stay within the original set. -/
structure System (ι : Type*) where
  /-- The choices allowed at an index for each natural number. -/
  next : ι → ℕ → Set ι
  anti : ∀ i, Antitone (next i)
  inhabited : ∀ i n, (next i n).Nonempty
  refine : ∀ i n, ∀ j ∈ next i n, ∃ m, next j m ⊆ next i n

variable (R : System ι) (p : ι → X)

/-- Use the ordinal ordering for the recursion defining survival. -/
local instance : WellFoundedRelation OmegaOne := ⟨(· < ·), wellFounded_lt⟩

/-- The indices surviving a given rank with a prescribed lower bound. -/
private def survives (x : X) (α : OmegaOne) : Set ι :=
  {i | SpecLE x (p i) ∧ ∀ β < α, ∀ n, ∃ j ∈ R.next i n, j ∈ survives x β}
termination_by α
decreasing_by assumption

private theorem lower {x : X} {α : OmegaOne} {i : ι} (h : i ∈ survives R p x α) :
    SpecLE x (p i) := by
  rw [survives] at h
  exact h.1

private theorem weaken {x y : X} (hxy : SpecLE x y) {α β : OmegaOne} (hle : β ≤ α) :
    survives R p y α ⊆ survives R p x β := by
  induction β using WellFoundedLT.induction generalizing α with
  | ind β ih =>
    intro i hi
    rw [survives] at hi ⊢
    refine ⟨hxy.trans hi.1, fun γ hγ n ↦ ?_⟩
    obtain ⟨j, hj, hj'⟩ := hi.2 γ (hγ.trans_le hle) n
    exact ⟨j, hj, ih γ hγ le_rfl hj'⟩

variable {K T L U : Set X} [ScottTopologySpace X]

/-- A shared lower bound at each earlier rank suffices. The lower bound
can vary with the rank and the successor neighbourhood. -/
private theorem diagonal (hL : IsCompact L) (hU : IsOpen U) (hLU : L ⊆ U)
    {α : OmegaOne} (hne : (Iio α).Nonempty) (i : ι)
    (h : ∀ β < α, ∀ n, ∃ j ∈ R.next i n, ∃ z : X, j ∈ survives R p z β ∧
      ∃ w ∈ L, SpecLE w (p i) ∧ SpecLE w z) :
    ∃ x ∈ U, i ∈ survives R p x α := by
  let r (n : ℕ) := (Finset.Iic n).sup (OmegaOne.enumIio α)
  have hr (n : ℕ) : r n < α :=
    (Finset.sup_lt_iff (bot_lt_of_lt hne.choose_spec)).mpr fun k _ ↦ OmegaOne.enumIio_lt hne k
  choose j hj z hz w hw hi hwz using fun n ↦ h (r n) (hr n) n
  obtain ⟨x, hx, hfreq⟩ := SecondScott.lower_bound hL hU hLU w hw
  refine ⟨x, hx, ?_⟩
  rw [survives]
  obtain ⟨k, -, hk⟩ := hfreq 0
  refine ⟨hk.trans (hi k), fun β hβ n ↦ ?_⟩
  obtain ⟨l, hl⟩ := OmegaOne.exists_enumIio_eq hβ
  obtain ⟨m, hm, hxm⟩ := hfreq (max n l)
  have hle : β ≤ r m := hl ▸ Finset.le_sup (f := OmegaOne.enumIio α)
    (Finset.mem_Iic.mpr (le_trans (le_max_right _ _) hm))
  exact ⟨j m, R.anti i ((le_max_left _ _).trans hm) (hj m),
    weaken R p (hxm.trans (hwz m)) hle (hz m)⟩

/-- If every index in a prescribed set failed the diagonal criterion,
successively staying in the failed requirements would produce labels
with no two witnesses sharing a lower bound. -/
private theorem greedy (hT : IsCompact T) (hTL : T ⊆ interior L)
    {α : OmegaOne} (hne : (Iio α).Nonempty)
    (ih : ∀ β < α, ∀ i n, ∃ j ∈ R.next i n, ∃ z ∈ T, j ∈ survives R p z β)
    (a : ι) (k : ℕ) :
    ∃ i ∈ R.next a k, ∀ β < α, ∀ n, ∃ j ∈ R.next i n, ∃ z : X,
      j ∈ survives R p z β ∧ ∃ w ∈ L, SpecLE w (p i) ∧ SpecLE w z := by
  by_contra! h
  let P := {s : ι × ℕ × OmegaOne // R.next s.1 s.2.1 ⊆ R.next a k ∧ s.2.2 < α}
  let region (s : P) := R.next s.val.1 s.val.2.1
  let level (s : P) := s.val.2.2
  choose i hi z hz hr using fun s : P ↦ ih (level s) s.property.2 s.val.1 s.val.2.1
  choose β hb n hn using fun s : P ↦ h (i s) (s.property.1 (hi s))
  choose m hm using fun s : P ↦ R.refine _ _ _ (hi s)
  let step (s : P) : P :=
    ⟨(i s, max (m s) (n s), max (level s) (β s)),
      (R.anti _ (le_max_left _ _)).trans ((hm s).trans s.property.1),
      max_lt s.property.2 (hb s)⟩
  let d : ℕ → P := Nat.rec ⟨(a, k, hne.choose), Subset.rfl, hne.choose_spec⟩ (fun _ ↦ step)
  have hreg : Antitone (region ∘ d) := antitone_nat_of_succ_le fun l ↦
    (R.anti _ (le_max_left _ _)).trans (hm (d l))
  have hlev : Monotone (level ∘ d) := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
  obtain ⟨w, hw, hwz⟩ := SecondScott.lower_bound hT isOpen_interior hTL (z ∘ d) fun l ↦ hz (d l)
  obtain ⟨l, -, hl⟩ := hwz 0
  obtain ⟨r, hrl, hwr⟩ := hwz (l + 1)
  have hmem : i (d r) ∈ R.next (i (d l)) (n (d l)) :=
    R.anti _ (le_max_right _ _) (hreg hrl (hi (d r)))
  have hle : β (d l) ≤ level (d r) :=
    (show β (d l) ≤ level (d (l + 1)) from le_max_right _ _).trans (hlev hrl)
  exact hn (d l) _ hmem (z (d r)) (weaken R p (specLE_refl _) hle (hr (d r)))
    w (interior_subset hw) (hl.trans (lower R p (hr (d l)))) hwr

variable [LocallyCompactSpace X]

/-- Every choice of successors contains an index surviving any prescribed
countable rank, for a suitable lower bound in the open set. -/
private theorem ranks (hK : IsCompact K) (hp : ∀ i, p i ∈ K) (α : OmegaOne)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ i n, ∃ j ∈ R.next i n, ∃ x ∈ U, j ∈ survives R p x α := by
  induction α using WellFoundedLT.induction generalizing U with
  | ind α ih =>
    intro i n
    rcases (Iio α).eq_empty_or_nonempty with he | hne
    · obtain ⟨j, hj⟩ := R.inhabited i n
      refine ⟨j, hj, p j, hKU (hp j), ?_⟩
      rw [survives]
      exact ⟨specLE_refl _, fun β hβ ↦ False.elim (he.subset (show β ∈ Iio α from hβ))⟩
    obtain ⟨L, hL, hKL, hLU⟩ := exists_compact_between hK hU hKU
    obtain ⟨T, hT, hKT, hTL⟩ := exists_compact_between hK isOpen_interior hKL
    have earlier (β) (hb : β < α) (a : ι) (k : ℕ) :
        ∃ j ∈ R.next a k, ∃ x ∈ T, j ∈ survives R p x β := by
      obtain ⟨j, hj, x, hx, h⟩ := ih β hb isOpen_interior hKT a k
      exact ⟨j, hj, x, interior_subset hx, h⟩
    obtain ⟨j, hj, hd⟩ := greedy R p hT hTL hne earlier i n
    exact ⟨j, hj, diagonal R p hL hU hLU hne j hd⟩

variable [Countable ι]

omit [ScottTopologySpace X] [LocallyCompactSpace X] in
/-- On a countable index set, a single countable rank detects every
finite pattern that can be realised at all countable ranks. -/
private theorem uniform_rank (L : Set X) :
    ∃ α : OmegaOne, ∀ F : Finset ι, (∃ x ∈ L, ∀ i ∈ F, i ∈ survives R p x α) →
      ∀ β : OmegaOne, ∃ x ∈ L, ∀ i ∈ F, i ∈ survives R p x β := by
  let fits (F : Finset ι) (α : OmegaOne) :=
    ∃ x ∈ L, ∀ i ∈ F, i ∈ survives R p x α
  have first (F) : ∃ α, fits F α → ∀ β, fits F β := by
    by_cases h : ∀ β, fits F β
    · exact ⟨⊥, fun _ ↦ h⟩
    obtain ⟨α, hα⟩ := not_forall.mp h
    exact ⟨α, fun h ↦ (hα h).elim⟩
  choose a ha using first
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨α, ?_⟩
  rintro F ⟨x, hx, hf⟩
  exact ha F ⟨x, hx, fun i hi ↦
    weaken R p (specLE_refl _) (hα (mem_range_self F)) (hf i hi)⟩

omit [ScottTopologySpace X] [LocallyCompactSpace X] in
/-- Meet the requirements of all indices retained so far while keeping
arbitrarily high ranks available for the next step. -/
private theorem realise (hL : IsCompact L) {i : ι}
    (hi : ∀ α, ∃ x ∈ L, i ∈ survives R p x α) :
    ∃ A : Set ι, i ∈ A ∧ (∀ j ∈ A, ∀ n, ∃ k ∈ R.next j n, k ∈ A) ∧
      ∃ x ∈ L, ∀ j ∈ A, SpecLE x (p j) := by
  classical
  obtain ⟨α, hα⟩ := uniform_rank R p L
  obtain ⟨β, hβ⟩ := exists_gt α
  let S := {F : Finset ι // ∃ x ∈ L, ∀ j ∈ F, j ∈ survives R p x α}
  have step (n : ℕ) (F : S) :
      ∃ G : S, F.val ⊆ G.val ∧ ∀ j ∈ F.val, ∃ k ∈ R.next j n, k ∈ G.val := by
    obtain ⟨x, hx, h⟩ := hα F.val F.property β
    have ext (j : ↥F.val) : ∃ k ∈ R.next j.val n, k ∈ survives R p x α := by
      have hj := h j.val j.property
      rw [survives] at hj
      exact hj.2 α hβ n
    choose k hk hk' using ext
    let G := F.val ∪ Finset.univ.image k
    have hg (j) (hj : j ∈ G) : j ∈ survives R p x α := by
      rcases Finset.mem_union.mp hj with hj | hj
      · exact weaken R p (specLE_refl _) hβ.le (h j hj)
      obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hj
      exact hk' l
    refine ⟨⟨G, x, hx, hg⟩, Finset.subset_union_left, fun j hj ↦ ?_⟩
    exact ⟨_, hk ⟨j, hj⟩, Finset.mem_union_right _ (Finset.mem_image_of_mem k
      (Finset.mem_univ _))⟩
  choose nextS hs he using step
  obtain ⟨x, hx, hxi⟩ := hi α
  let start : S := ⟨{i}, x, hx, fun j hj ↦ (Finset.mem_singleton.mp hj).symm ▸ hxi⟩
  let d : ℕ → S := Nat.rec start nextS
  let F (n : ℕ) : Set ι := (d n).val
  have hm : Monotone F := monotone_nat_of_le_succ fun n ↦ hs n (d n)
  let A := ⋃ n, F n
  refine ⟨A, mem_iUnion.mpr ⟨0, Finset.mem_singleton_self _⟩, ?_, ?_⟩
  · intro j hj n
    obtain ⟨l, hl⟩ := mem_iUnion.mp hj
    obtain ⟨k, hk, hk'⟩ := he (max l n) (d (max l n)) j (hm (le_max_left _ _) hl)
    exact ⟨k, R.anti j (le_max_right _ _) hk, mem_iUnion.mpr ⟨max l n + 1, hk'⟩⟩
  have hfin (s : Finset A) :
      (L ∩ ⋂ j ∈ s, closure ({p j.val} : Set X)).Nonempty := by
    choose a ha using fun j : A ↦ mem_iUnion.mp j.property
    obtain ⟨y, hy, hyf⟩ := (d (s.sup a)).property
    exact ⟨y, hy, mem_iInter₂.mpr fun j hj ↦
      lower R p (hyf j.val (hm (Finset.le_sup (f := a) hj) (ha j)))⟩
  obtain ⟨y, hy, hy'⟩ := hL.inter_iInter_nonempty (fun j : A ↦ closure {p j.val})
    (fun _ ↦ isClosed_closure) hfin
  exact ⟨y, hy, fun j hj ↦ mem_iInter.mp hy' ⟨j, hj⟩⟩

/-- Inside any prescribed successor set one can retain a nonempty
subsystem with a common lower bound in the open set. -/
theorem select (hK : IsCompact K) (hp : ∀ i, p i ∈ K)
    (hU : IsOpen U) (hKU : K ⊆ U) (i : ι) (n : ℕ) :
    ∃ x ∈ U, ∃ A : Set ι, A.Nonempty ∧ A ⊆ R.next i n ∧
      (∀ j ∈ A, SpecLE x (p j)) ∧ ∀ j ∈ A, ∀ m, ∃ k ∈ R.next j m, k ∈ A := by
  obtain ⟨L, hL, hKL, hLU⟩ := exists_compact_between hK hU hKU
  obtain ⟨α, hα⟩ := uniform_rank R p L
  obtain ⟨j, hj, z, hz, hr⟩ := ranks R p hK hp α isOpen_interior hKL i n
  have h (β) : ∃ x ∈ L, j ∈ survives R p x β := by
    obtain ⟨x, hx, hx'⟩ := hα {j} ⟨z, interior_subset hz, fun i hi ↦
      (Finset.mem_singleton.mp hi).symm ▸ hr⟩ β
    exact ⟨x, hx, hx' j (Finset.mem_singleton_self j)⟩
  obtain ⟨A, hA, he, x, hx, hxl⟩ := realise R p hL h
  refine ⟨x, hLU hx, A ∩ R.next i n, ⟨j, hA, hj⟩, inter_subset_right,
    fun k hk ↦ hxl k hk.1, ?_⟩
  rintro k ⟨hk, hk'⟩ m
  obtain ⟨l, hl⟩ := R.refine i n k hk'
  obtain ⟨a, ha, ha'⟩ := he k hk (max m l)
  exact ⟨a, R.anti _ (le_max_left _ _) ha, ha', hl (R.anti _ (le_max_right _ _) ha)⟩

omit [Countable ι] in
/-- The full index set can be arbitrary. It suffices to start at one
index and close under one choice for each of its countably many requests. -/
theorem select_countable (hK : IsCompact K) (hp : ∀ i, p i ∈ K)
    (hU : IsOpen U) (hKU : K ⊆ U) (i : ι) (n : ℕ) :
    ∃ x ∈ U, ∃ A : Set ι, A.Countable ∧ A.Nonempty ∧ A ⊆ R.next i n ∧
      (∀ j ∈ A, SpecLE x (p j)) ∧ ∀ j ∈ A, ∀ m, ∃ k ∈ R.next j m, k ∈ A := by
  choose f hf using R.inhabited
  let g (l : List ℕ) := l.foldl f i
  let S : System (List ℕ) :=
    { next := fun l m ↦ g ⁻¹' R.next (g l) m
      anti := fun l _ _ h ↦ preimage_mono (R.anti (g l) h)
      inhabited := fun l m ↦ ⟨l ++ [m], by
        simpa only [mem_preimage, g, List.foldl_append, List.foldl_cons, List.foldl_nil]
          using hf (g l) m⟩
      refine := fun l m k h ↦ by
        obtain ⟨a, ha⟩ := R.refine (g l) m (g k) h
        exact ⟨a, preimage_mono ha⟩ }
  obtain ⟨x, hx, A, hA, hs, hl, he⟩ := select S (p ∘ g) hK (fun l ↦ hp (g l)) hU hKU [] n
  refine ⟨x, hx, g '' A, (to_countable A).image _, hA.image _, image_subset_iff.mpr hs,
    forall_mem_image.mpr hl, ?_⟩
  rintro _ ⟨l, h, rfl⟩ m
  obtain ⟨k, hk, hk'⟩ := he l h m
  exact ⟨g k, hk, mem_image_of_mem _ hk'⟩

open Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] [T1Space Y]

/-- For any labelling of a crowded subspace of a first-countable T₁ space,
a countable crowded subset can be selected whose labels share a lower bound.
There is no continuity assumption on the labelling. -/
theorem crowded {D : Set Y} (hne : D.Nonempty) (hc : Preperfect D)
    (f : Y → X) (hK : IsCompact K) (hf : MapsTo f D K)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ x ∈ U, ∃ A ⊆ D, A.Countable ∧ A.Nonempty ∧ Preperfect A ∧ ∀ j ∈ A, SpecLE x (f j) := by
  obtain ⟨B, ho, hm, ha, hb⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := Y)
  let S : System D :=
    { next := fun i n ↦ {j | j.val ∈ B i.val n ∧ j.val ≠ i.val}
      anti := fun i _ _ h j hj ↦ ⟨ha i.val h hj.1, hj.2⟩
      inhabited := fun i n ↦ by
        obtain ⟨j, ⟨hj, hj'⟩, hne⟩ := preperfect_iff_nhds.mp hc i.val i.property _
          ((ho i.val n).mem_nhds (hm i.val n))
        exact ⟨⟨j, hj'⟩, hj, hne⟩
      refine := fun i n j hj ↦ by
        obtain ⟨k, hk⟩ := hb j.val (B i.val n \ {i.val})
          (((ho i.val n).sdiff isClosed_singleton).mem_nhds ⟨hj.1, hj.2⟩)
        exact ⟨k, fun _ h ↦ hk h.1⟩ }
  obtain ⟨x, hx, A, ha', hn, -, hl, he⟩ := select_countable S (fun i ↦ f i.val) hK
    (fun i ↦ hf i.property) hU hKU ⟨hne.some, hne.some_mem⟩ 0
  refine ⟨x, hx, Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property),
    ha'.image _, hn.image _, preperfect_iff_nhds.mpr ?_, forall_mem_image.mpr hl⟩
  rintro _ ⟨i, hi, rfl⟩ V hv
  obtain ⟨n, hn⟩ := hb i.val V hv
  obtain ⟨j, hj, hj'⟩ := he i hi n
  exact ⟨j.val, ⟨hn hj.1, mem_image_of_mem _ hj'⟩, hj.2⟩

end TopologyByExample.ScottBranching
