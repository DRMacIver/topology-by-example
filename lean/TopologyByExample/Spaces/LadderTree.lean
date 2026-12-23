/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Finite sequences of countable ordinals with a branch for each ladder

The points are the finite sequences of countable ordinals together with one infinite
sequence for each countable limit ordinal, strictly increasing and cofinal in it.
A neighbourhood of a finite sequence contains all but finitely many of the cones over
its one-term extensions. The space is ω-Rothberger and its ω-covers have groupable
ω-subcovers, but the second player has no winning strategy in the Menger game and the
space is not k-Lindelöf.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.LadderTree

open OrdinalCombinatorics CoverGames

/-- The countable ordinals. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- The chosen increasing sequence cofinal in a countable limit ordinal. -/
def rung (d : LimitStage) : ℕ → I := (Classical.choice (exists_ladder d)).point

theorem rung_lt (d : LimitStage) (n : ℕ) : rung d n < d.val :=
  (Classical.choice (exists_ladder d)).below n

theorem rung_strictMono (d : LimitStage) : StrictMono (rung d) :=
  (Classical.choice (exists_ladder d)).strictMono

theorem rung_cofinal (d : LimitStage) {b : I} (hb : b < d.val) : ∃ n, b < rung d n :=
  (Classical.choice (exists_ladder d)).cofinal b hb

theorem rung_injective : Function.Injective rung := by
  have key {d e : LimitStage} (h : rung d = rung e) : ¬d.val < e.val := fun hl ↦ by
    obtain ⟨n, hn⟩ := rung_cofinal e hl
    exact (h ▸ hn).not_gt (rung_lt d n)
  exact fun d e h ↦ Subtype.ext (le_antisymm (not_lt.mp (key h.symm)) (not_lt.mp (key h)))

/-- The finite sequences and the chosen infinite sequences. -/
inductive Space
  /-- A finite sequence of countable ordinals. -/
  | node (t : List I)
  /-- The infinite sequence chosen for a limit ordinal. -/
  | branch (d : LimitStage)

open Space

instance : Inhabited Space := ⟨node []⟩

instance : Nontrivial Space := by
  obtain ⟨a⟩ : Nonempty I := inferInstance
  exact ⟨node [], node [a], by simp⟩

/-- The term of a point at a given position, if there is one. -/
def entry : Space → ℕ → Option I
  | node t, n => t[n]?
  | branch d, n => some (rung d n)

/-- The points extending a finite sequence. -/
def cone (t : List I) : Set Space := {x | ∀ i (h : i < t.length), entry x i = some t[i]}

/-- The points agreeing with an infinite sequence in the first `n` places. -/
def tube (c : ℕ → I) (n : ℕ) : Set Space := {x | ∀ i < n, entry x i = some (c i)}

/-- The first `n` terms of an infinite sequence. -/
def seg (c : ℕ → I) (n : ℕ) : List I := (List.range n).map c

theorem cone_seg (c : ℕ → I) (n : ℕ) : cone (seg c n) = tube c n := by
  ext x
  simp [cone, tube, seg]

theorem mem_cone_node {s t : List I} : node s ∈ cone t ↔ t <+: s := by
  rw [List.prefix_iff_getElem?]
  rfl

theorem mem_cone_self (t : List I) : node t ∈ cone t := mem_cone_node.mpr List.prefix_rfl

theorem cone_mono {s t : List I} (h : t <+: s) : cone s ⊆ cone t := by
  intro x hx i hi
  rw [hx i (hi.trans_le h.length_le), h.getElem hi]

theorem mem_cone_append {t : List I} {a : I} {x : Space} :
    x ∈ cone (t ++ [a]) ↔ x ∈ cone t ∧ entry x t.length = some a := by
  constructor
  · intro h
    refine ⟨cone_mono (List.prefix_append _ _) h, ?_⟩
    simpa using h t.length (by simp)
  · rintro ⟨h, ha⟩ i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp (by simpa using hi) with hi | rfl
    · rw [List.getElem_append_left hi]
      exact h i hi
    · simpa using ha

theorem mem_cone_cases {t : List I} {x : Space} (h : x ∈ cone t) :
    x = node t ∨ ∃ a, x ∈ cone (t ++ [a]) := by
  cases he : entry x t.length with
  | some a => exact Or.inr ⟨a, mem_cone_append.mpr ⟨h, he⟩⟩
  | none =>
    cases x with
    | branch d => simp [entry] at he
    | node s =>
      left
      have hl : s.length ≤ t.length := by simpa [entry] using he
      rw [(mem_cone_node.mp h).eq_of_length_le hl]

/-- A set is open if with each finite sequence it contains all but finitely many of the
cones over its one-term extensions, and with each branch the cone over a finite part. -/
instance : TopologicalSpace Space where
  IsOpen U := (∀ t, node t ∈ U → ∃ S : Set I, S.Finite ∧ ∀ a ∉ S, cone (t ++ [a]) ⊆ U) ∧
    ∀ d, branch d ∈ U → ∃ n, tube (rung d) n ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨∅, finite_empty, fun _ _ ↦ subset_univ _⟩,
    fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun t ht ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨S, hS, hs⟩ := hU.1 t ht.1
      obtain ⟨T, hT, ht⟩ := hV.1 t ht.2
      exact ⟨S ∪ T, hS.union hT, fun a ha ↦ subset_inter (hs a fun h ↦ ha (Or.inl h))
        (ht a fun h ↦ ha (Or.inr h))⟩
    · obtain ⟨m, hm⟩ := hU.2 d hd.1
      obtain ⟨n, hn⟩ := hV.2 d hd.2
      exact ⟨max m n, fun x hx ↦ ⟨hm fun i hi ↦ hx i (hi.trans_le (le_max_left _ _)),
        hn fun i hi ↦ hx i (hi.trans_le (le_max_right _ _))⟩⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun t ⟨U, hU, ht⟩ ↦ ?_, fun d ⟨U, hU, hd⟩ ↦ ?_⟩
    · obtain ⟨S, hS, hs⟩ := (h U hU).1 t ht
      exact ⟨S, hS, fun a ha ↦ (hs a ha).trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨n, hn⟩ := (h U hU).2 d hd
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (∀ t, node t ∈ U → ∃ S : Set I, S.Finite ∧ ∀ a ∉ S, cone (t ++ [a]) ⊆ U) ∧
    ∀ d, branch d ∈ U → ∃ n, tube (rung d) n ⊆ U := Iff.rfl

theorem isOpen_cone (t : List I) : IsOpen (cone t) := by
  refine isOpen_iff.mpr ⟨fun s hs ↦ ⟨∅, finite_empty, fun a _ ↦ cone_mono
    ((mem_cone_node.mp hs).trans (List.prefix_append _ _))⟩, fun d hd ↦ ⟨t.length, ?_⟩⟩
  intro x hx i hi
  rw [hx i hi]
  exact hd i hi

theorem isClosed_cone (t : List I) : IsClosed (cone t) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr ⟨fun s hs ↦ ⟨{a | t[s.length]? = some a}, ?_, fun a ha x hx hxt ↦ ?_⟩,
    fun d hd ↦ ⟨t.length, fun x hx hxt ↦ hd fun i hi ↦ ?_⟩⟩
  · exact Set.Subsingleton.finite fun a ha b hb ↦ Option.some.inj (ha.symm.trans hb)
  · obtain ⟨hs', ha'⟩ := mem_cone_append.mp hx
    rcases lt_or_ge s.length t.length with hl | hl
    · refine ha ?_
      change t[s.length]? = some a
      rw [List.getElem?_eq_getElem hl, ← hxt _ hl, ha']
    · refine hs fun i hi ↦ ?_
      have h := hs' i (hi.trans_le hl)
      rw [hxt i hi] at h
      change s[i]? = _
      rw [h, List.getElem?_eq_getElem]
  · exact (hx i hi).symm.trans (hxt i hi)

theorem isClopen_cone (t : List I) : IsClopen (cone t) := ⟨isClosed_cone t, isOpen_cone t⟩

theorem isClopen_tube (c : ℕ → I) (n : ℕ) : IsClopen (tube c n) :=
  cone_seg c n ▸ isClopen_cone _

theorem branch_mem_tube (d : LimitStage) (n : ℕ) : branch d ∈ tube (rung d) n :=
  fun _ _ ↦ rfl

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (t | d) U hx hU
  · obtain ⟨S, hS, hs⟩ := (isOpen_iff.mp hU).1 t hx
    refine ⟨cone t \ ⋃ a ∈ S, cone (t ++ [a]),
      (isClopen_cone t).diff (hS.isClopen_biUnion fun a _ ↦ isClopen_cone _),
      ⟨mem_cone_self t, ?_⟩, ?_⟩
    · simp only [mem_iUnion, not_exists]
      intro a _ h
      simpa using (mem_cone_node.mp h).length_le
    · rintro y ⟨hy, hn⟩
      obtain rfl | ⟨a, ha⟩ := mem_cone_cases hy
      · exact hx
      · exact hs a (fun h ↦ hn (mem_biUnion h ha)) ha
  · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).2 d hx
    exact ⟨_, isClopen_tube _ n, branch_mem_tube d n, hn⟩

private theorem eq_of_cones {x y : Space} (h : ∀ t, x ∈ cone t ↔ y ∈ cone t) : x = y := by
  have key (s : List I) (d : LimitStage)
      (h : ∀ t, node s ∈ cone t ↔ branch d ∈ cone t) : False := by
    have h' := (h (seg (rung d) (s.length + 1))).mpr (cone_seg _ _ ▸ branch_mem_tube d _)
    simpa [seg] using (mem_cone_node.mp h').length_le
  rcases x with s | d <;> rcases y with t | e
  · have h1 := mem_cone_node.mp ((h t).mpr (mem_cone_self t))
    have h2 := mem_cone_node.mp ((h s).mp (mem_cone_self s))
    rw [h2.eq_of_length_le h1.length_le]
  · exact (key s e h).elim
  · exact (key t d fun u ↦ (h u).symm).elim
  · congr 1
    apply rung_injective
    funext n
    have h' := (h (seg (rung d) (n + 1))).mp (cone_seg _ _ ▸ branch_mem_tube d _)
    rw [cone_seg] at h'
    exact (Option.some.inj (h' n n.lt_succ_self)).symm

instance : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨t, ht⟩ := not_forall.mp fun h ↦ hxy (eq_of_cones h)
  by_cases hx : x ∈ cone t
  · have hy : y ∉ cone t := fun h ↦ ht (iff_of_true hx h)
    exact ⟨_, _, isOpen_cone t, (isClosed_cone t).isOpen_compl, hx, hy, disjoint_compl_right⟩
  · have hy : y ∈ cone t := by_contra fun h ↦ ht (iff_of_false hx h)
    exact ⟨_, _, (isClosed_cone t).isOpen_compl, isOpen_cone t, hx, hy, disjoint_compl_left⟩

instance : FrechetUrysohnSpace Space where
  closure_subset_seqClosure A x hx := by
    by_cases h : x ∈ A
    · exact subset_seqClosure h
    cases x with
    | node t =>
      have hi : {a | (cone (t ++ [a]) ∩ A).Nonempty}.Infinite := by
        intro hf
        obtain ⟨y, ⟨hy, hn⟩, hyA⟩ := mem_closure_iff.mp hx
          (cone t \ ⋃ a ∈ {a | (cone (t ++ [a]) ∩ A).Nonempty}, cone (t ++ [a]))
          ((isClopen_cone t).diff (hf.isClopen_biUnion fun a _ ↦ isClopen_cone _)).isOpen
          ⟨mem_cone_self t, by
            simp only [mem_iUnion, not_exists]
            intro a _ h
            simpa using (mem_cone_node.mp h).length_le⟩
        obtain rfl | ⟨a, ha⟩ := mem_cone_cases hy
        · exact h hyA
        · exact hn (mem_biUnion (show a ∈ {a | (cone (t ++ [a]) ∩ A).Nonempty} from
            ⟨y, ha, hyA⟩) ha)
      let e := hi.natEmbedding
      choose y hy hyA using fun n ↦ (e n).property
      refine ⟨y, hyA, tendsto_nhds.mpr fun U hU ht ↦ ?_⟩
      obtain ⟨S, hS, hs⟩ := (isOpen_iff.mp hU).1 t ht
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        hS.eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ hs _ hn (hy n)
    | branch d =>
      choose y hy hyA using fun n ↦
        mem_closure_iff.mp hx _ (isClopen_tube (rung d) n).isOpen (branch_mem_tube d n)
      refine ⟨y, hyA, tendsto_nhds.mpr fun U hU hd ↦ ?_⟩
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).2 d hd
      filter_upwards [eventually_ge_atTop n] with m hm
      exact hn fun i hi ↦ hy m i (hi.trans_le hm)

/-! ### Compact sets -/

/-- A compact set leaves every infinite sequence that is not a point of the space. -/
theorem compact_avoids {K : Set Space} (hK : IsCompact K) {c : ℕ → I}
    (hc : ∀ d, rung d ≠ c) : ∃ n, Disjoint K (tube c n) := by
  have hcov : K ⊆ ⋃ n, (tube c n)ᶜ := by
    intro x _
    by_contra h
    simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at h
    cases x with
    | node t => simpa [entry] using h (t.length + 1) t.length t.length.lt_succ_self
    | branch d => exact hc d (funext fun n ↦ Option.some.inj (h (n + 1) n n.lt_succ_self))
  obtain ⟨n, hn⟩ := hK.elim_directed_cover (fun n ↦ (tube c n)ᶜ)
    (fun n ↦ (isClopen_tube c n).compl.isOpen) hcov
    (directed_of_isDirected_le fun m n hmn ↦ compl_subset_compl.mpr fun x hx i hi ↦
      hx i (hi.trans_le hmn))
  exact ⟨n, disjoint_left.mpr hn⟩

private theorem not_rung {c : ℕ → I} {m n : ℕ} (hmn : m < n) (h : c m = c n)
    (d : LimitStage) : rung d ≠ c := by
  rintro rfl
  exact (rung_strictMono d hmn).ne h

private theorem exists_cone {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ t, cone t ⊆ U := by
  obtain ⟨t | d, hx⟩ := hne
  · obtain ⟨S, hS, hs⟩ := (isOpen_iff.mp hU).1 t hx
    obtain ⟨a, ha⟩ := hS.exists_notMem
    exact ⟨_, hs a ha⟩
  · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).2 d hx
    exact ⟨_, (cone_seg _ _).trans_subset hn⟩

instance nowhereLocallyCompactSpace : NowhereLocallyCompactSpace Space where
  out K hK := by
    by_contra h
    obtain ⟨t, ht⟩ := exists_cone isOpen_interior (ne_empty_iff_nonempty.mp h)
    obtain ⟨z⟩ : Nonempty I := inferInstance
    let c : ℕ → I := fun i ↦ t.getD i z
    have hc : ∀ n, t.length ≤ n → c n = z := fun n hn ↦ by simp [c, hn]
    obtain ⟨n, hn⟩ := compact_avoids hK (c := c)
      (not_rung t.length.lt_succ_self ((hc _ le_rfl).trans (hc _ (Nat.le_succ _)).symm))
    refine disjoint_left.mp hn (interior_subset (ht (a := node (seg c (max n t.length))) ?_)) ?_
    · rw [mem_cone_node, List.prefix_iff_getElem?]
      intro i hi
      simp [seg, c, hi]
    · intro i hi
      simp [entry, seg, hi]

theorem not_baire : ¬BaireSpace Space := by
  intro _
  obtain ⟨z⟩ : Nonempty I := inferInstance
  let D (n : ℕ) : Set Space := {x | (entry x n).isSome}
  have ho (n) : IsOpen (D n) := by
    refine isOpen_iff.mpr ⟨fun t ht ↦ ⟨∅, finite_empty, fun a _ x hx ↦ ?_⟩,
      fun d _ ↦ ⟨n + 1, fun x hx ↦ ?_⟩⟩
    · have hn : n < t.length := by simpa [D, entry] using ht
      change (entry x n).isSome
      rw [(mem_cone_append.mp hx).1 n hn]
      rfl
    · change (entry x n).isSome
      rw [hx n n.lt_succ_self]
      rfl
  have hd (n) : Dense (D n) := by
    refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
    obtain ⟨t, ht⟩ := exists_cone hU hne
    refine ⟨node (t ++ List.replicate (n + 1) z),
      ht (mem_cone_node.mpr (List.prefix_append _ _)), ?_⟩
    simp [D, entry]
    omega
  obtain ⟨x, hx, hm⟩ := (dense_iInter_of_isOpen_nat ho hd).inter_open_nonempty _
    (isOpen_cone [z, z]) ⟨_, mem_cone_self _⟩
  cases x with
  | node t => simpa [D, entry] using mem_iInter.mp hm t.length
  | branch d =>
    have h0 := Option.some.inj (hx 0 (by simp))
    have h1 := Option.some.inj (hx 1 (by simp))
    exact (rung_strictMono d Nat.zero_lt_one).ne (h0.trans h1.symm)

/-! ### Closure points -/

/-- The least ordinal bounding the terms of a finite sequence. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem cof_ne : Order.cof I ≠ Cardinal.aleph0 := by
  simpa only [I, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

private theorem list_bound {d : I} (hd : IsSuccLimit d) (l : List I) (hl : ∀ b ∈ l, b < d) :
    ∃ a < d, ∀ b ∈ l, b < a := by
  induction l with
  | nil => exact ⟨⊥, hd.bot_lt, by simp⟩
  | cons x l ih =>
    obtain ⟨a, ha, ih⟩ := ih fun b hb ↦ hl b (List.mem_cons_of_mem _ hb)
    obtain ⟨c, hc, hcd⟩ := hd.lt_iff_nonempty_Ioo.1 (max_lt ha (hl x List.mem_cons_self))
    refine ⟨c, hcd, fun b hb ↦ ?_⟩
    rcases List.mem_cons.mp hb with rfl | hb
    · exact (le_max_right _ _).trans_lt hc
    · exact (ih b hb).trans ((le_max_left _ _).trans_lt hc)

/-- Diagonal intersection over finite sequences of countable ordinals. -/
private theorem club_lists {J : Type} (r : J → List I)
    (hr : ∀ a, {j | ∀ b ∈ r j, b < a}.Countable) (C : J → Set I) (hC : ∀ j, IsClub (C j)) :
    ∃ D : Set I, IsClub D ∧ ∀ d ∈ D, IsSuccLimit d ∧ ∀ j, (∀ b ∈ r j, b < d) → d ∈ C j := by
  have hE (a : I) : IsClub (⋂ j ∈ {j | ∀ b ∈ r j, b < a}, C j) := by
    have := (hr a).to_subtype
    rw [biInter_eq_iInter]
    exact IsClub.iInter_of_countable cof_ne fun j ↦ hC j
  refine ⟨_, isClub_limitStages.inter cof_ne (IsClub.diag cof_ne hE), ?_⟩
  rintro d ⟨hd, hD⟩
  refine ⟨hd, fun j hj ↦ ?_⟩
  obtain ⟨a, ha, hj⟩ := list_bound hd _ hj
  exact mem_iInter₂.mp (hD a ha) j hj

private theorem countable_lists (a : I) : {t : List I | ∀ b ∈ t, b < a}.Countable := by
  refine (countable_range fun l : List (Iio a) ↦ l.map Subtype.val).mono fun t ht ↦ ?_
  exact ⟨t.attachWith _ ht, by simp⟩

/-- The points lying below a countable ordinal. -/
private def lower (a : I) : Set Space :=
  node '' {t | ∀ b ∈ t, b < a} ∪ branch '' {d | d.val < a}

private theorem countable_lower (a : I) : (lower a).Countable :=
  ((countable_lists a).image _).union
    (((to_countable (Iio a)).preimage Subtype.val_injective).image _)

private theorem lower_mono {a b : I} (h : a ≤ b) : lower a ⊆ lower b := by
  rintro _ (⟨t, ht, rfl⟩ | ⟨d, hd, rfl⟩)
  · exact Or.inl ⟨t, fun c hc ↦ (ht c hc).trans_le h, rfl⟩
  · exact Or.inr ⟨d, lt_of_lt_of_le hd h, rfl⟩

/-- A point outside the part below `d`, other than the branch at `d`, has a longest initial
segment with terms below `d`. -/
private theorem exit (d : LimitStage) {x : Space} (hx : x ≠ branch d) (hl : x ∉ lower d.val) :
    ∃ t : List I, (∀ b ∈ t, b < d.val) ∧ ∃ a, d.val ≤ a ∧ x ∈ cone (t ++ [a]) := by
  classical
  have hex : ∃ n a, entry x n = some a ∧ d.val ≤ a := by
    cases x with
    | node t =>
      by_contra! h
      refine hl (Or.inl ⟨t, fun b hb ↦ ?_, rfl⟩)
      obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hb
      exact h i _ (List.getElem?_eq_getElem hi)
    | branch e =>
      have hle : d.val < e.val := by
        refine lt_of_le_of_ne (not_lt.mp fun h ↦ hl (Or.inr ⟨e, h, rfl⟩)) fun h ↦ hx ?_
        rw [Subtype.ext h]
      obtain ⟨n, hn⟩ := rung_cofinal e hle
      exact ⟨n, _, rfl, hn.le⟩
  obtain ⟨a, ha, hda⟩ := Nat.find_spec hex
  have hmin {i : ℕ} (hi : i < Nat.find hex) : ∃ b, entry x i = some b ∧ b < d.val := by
    have hs : ∃ b, entry x i = some b := by
      cases x with
      | branch e => exact ⟨_, rfl⟩
      | node t =>
        have hl : Nat.find hex < t.length := by
          by_contra h
          have hn : t[Nat.find hex]? = none := List.getElem?_eq_none (not_lt.mp h)
          exact Option.some_ne_none _ (ha.symm.trans hn)
        exact ⟨_, List.getElem?_eq_getElem (hi.trans hl)⟩
    obtain ⟨b, hb⟩ := hs
    exact ⟨b, hb, not_le.mp fun h ↦ Nat.find_min hex hi ⟨b, hb, h⟩⟩
  choose! c hc hcd using fun i (hi : i < Nat.find hex) ↦ hmin hi
  refine ⟨seg c (Nat.find hex), ?_, a, hda, mem_cone_append.mpr ⟨?_, ?_⟩⟩
  · intro b hb
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hb
    exact hcd i (List.mem_range.mp hi)
  · rw [cone_seg]
    exact fun i hi ↦ hc i hi
  · simpa [seg] using ha

/-- Given open neighbourhoods of all finite sets, countably many finite sets suffice for
their neighbourhoods to contain every finite set. -/
private theorem countable_centres (u : Finset Space → ℕ → Set Space)
    (ho : ∀ G k, IsOpen (u G k)) (hu : ∀ (G : Finset Space) k, (G : Set Space) ⊆ u G k) :
    ∃ 𝒢 : Set (Finset Space), 𝒢.Countable ∧
      ∀ F : Finset Space, ∃ G ∈ 𝒢, ∀ k, (F : Set Space) ⊆ u G k := by
  classical
  have hS (G k t) : ∃ S : Set I, S.Finite ∧
      (node t ∈ u G k → ∀ a ∉ S, cone (t ++ [a]) ⊆ u G k) := by
    by_cases h : node t ∈ u G k
    · obtain ⟨S, hS, hs⟩ := (isOpen_iff.mp (ho G k)).1 t h
      exact ⟨S, hS, fun _ ↦ hs⟩
    · exact ⟨∅, finite_empty, fun h' ↦ (h h').elim⟩
  choose S hS hs using hS
  have hcount (a : I) : {G : Finset Space | (G : Set Space) ⊆ lower a}.Countable := by
    refine ((countable_ofPred_finite_subset (countable_lower a)).preimage
      Finset.coe_injective).mono fun G hG ↦ ?_
    exact And.intro G.finite_toSet hG
  have hbound (a : I) : ∃ b, ∀ G : Finset Space, (G : Set Space) ⊆ lower a → ∀ k t,
      (∀ c ∈ t, c < a) → S G k t ⊆ Iio b := by
    have hc : (⋃ G ∈ {G : Finset Space | (G : Set Space) ⊆ lower a}, ⋃ k : ℕ,
        ⋃ t ∈ {t : List I | ∀ c ∈ t, c < a}, S G k t).Countable :=
      (hcount a).biUnion fun G _ ↦ countable_iUnion fun k ↦
        (countable_lists a).biUnion fun t _ ↦ (hS G k t).countable
    obtain ⟨b, hb⟩ := exists_bound_of_countable hc
    exact ⟨b, fun G hG k t ht x hx ↦ hb (mem_biUnion hG (mem_iUnion.mpr
      ⟨k, mem_biUnion (show t ∈ {t : List I | ∀ c ∈ t, c < a} from ht) hx⟩))⟩
  choose f hf using hbound
  have hclub := isClub_limitStages.inter cof_ne (IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a))
  have hinf : ({d : I | IsSuccLimit d} ∩ {d | ∀ a < d, d ∈ Ioi (f a)}).Infinite := by
    intro h
    obtain ⟨b, hb⟩ := exists_bound_of_countable h.countable
    obtain ⟨d, hd, hbd⟩ := hclub.isCofinal b
    exact (hb hd).not_ge hbd
  let e := hinf.natEmbedding
  let d (n : ℕ) : LimitStage := ⟨(e n).val, (e n).property.1⟩
  have hdinj : Function.Injective d := fun m n h ↦
    e.injective (Subtype.ext (congrArg (fun z : LimitStage ↦ z.val) h))
  refine ⟨⋃ n, {G | (G : Set Space) ⊆ lower (d n).val},
    countable_iUnion fun n ↦ hcount _, fun F ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, branch (d n) ∉ F := by
    by_contra! h
    exact infinite_univ ((F.finite_toSet.preimage
      (Function.Injective.injOn fun m n h ↦ hdinj (branch.inj h))).subset fun n _ ↦ h n)
  have hproj (x : Space) (hx : x ∈ F) : ∃ y ∈ lower (d n).val, x = y ∨
      ∃ t, y = node t ∧ (∀ b ∈ t, b < (d n).val) ∧
        ∃ a, (d n).val ≤ a ∧ x ∈ cone (t ++ [a]) := by
    by_cases hl : x ∈ lower (d n).val
    · exact ⟨x, hl, Or.inl rfl⟩
    · obtain ⟨t, ht, a, ha, hx'⟩ := exit (d n) (fun h ↦ hn (h ▸ hx)) hl
      exact ⟨_, Or.inl ⟨t, ht, rfl⟩, Or.inr ⟨t, rfl, ht, a, ha, hx'⟩⟩
  choose! p hp hpx using hproj
  have hG : ((F.image p : Finset Space) : Set Space) ⊆ lower (d n).val := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
    exact hp x hx
  refine ⟨F.image p, mem_iUnion.mpr ⟨n, hG⟩, fun k x hx ↦ ?_⟩
  have hpu : p x ∈ u (F.image p) k := hu _ k (Finset.mem_image_of_mem p hx)
  rcases hpx x hx with h | ⟨t, ht, htd, a, ha, hxa⟩
  · rwa [h]
  rw [ht] at hpu
  refine hs _ k t hpu a (fun haS ↦ ?_) hxa
  -- the finite set and the sequence already lie below some earlier ordinal
  have hlim := (d n).property
  have hfin : ∃ b < (d n).val, ((F.image p : Finset Space) : Set Space) ⊆ lower b := by
    generalize F.image p = G at hG
    induction G using Finset.induction_on with
    | empty => exact ⟨⊥, hlim.bot_lt, by simp⟩
    | insert y G _ ih =>
      obtain ⟨b, hb, hGb⟩ := ih ((Finset.coe_subset.mpr (Finset.subset_insert y G)).trans hG)
      obtain ⟨c, hc, hyc⟩ : ∃ c < (d n).val, y ∈ lower c := by
        rcases hG (Finset.mem_insert_self y G) with ⟨s, hs, rfl⟩ | ⟨e, he, rfl⟩
        · obtain ⟨c, hc, hs⟩ := list_bound hlim s hs
          exact ⟨c, hc, Or.inl ⟨s, hs, rfl⟩⟩
        · obtain ⟨c, hc, hcd⟩ := hlim.lt_iff_nonempty_Ioo.1 he
          exact ⟨c, hcd, Or.inr ⟨e, hc, rfl⟩⟩
      refine ⟨max b c, max_lt hb hc, ?_⟩
      rw [Finset.coe_insert]
      exact insert_subset (lower_mono (le_max_right _ _) hyc)
        (hGb.trans (lower_mono (le_max_left _ _)))
  obtain ⟨b, hb, hGb⟩ := hfin
  have htb : ∀ c ∈ t, c < b := by
    have := hGb (Finset.mem_image_of_mem p hx)
    rw [ht] at this
    rcases this with ⟨s, hs, he⟩ | ⟨e, _, he⟩
    · cases he
      exact hs
    · cases he
  exact ((hf b _ hGb k t htb haS).trans ((e n).property.2 b hb)).not_ge ha

/-- A single member of each ω-cover can be chosen so that the chosen sets form an ω-cover. -/
theorem omegaRothberger : Wins .omega .one .sequence Space := by
  classical
  have key (U : ℕ → Set (Set Space)) (hU : ∀ n, Legal .omega (U n)) :
      ∃ v : ℕ → Set Space, (∀ n, v n ∈ U n) ∧ Covers .omega (range v) := by
    have h (G : Finset Space) (n : ℕ) : ∃ w ∈ U n, (G : Set Space) ⊆ w :=
      (hU n).2.2.2 _ G.finite_toSet
    choose w hw hGw using h
    obtain ⟨𝒢, hc, hF⟩ := countable_centres w (fun G n ↦ (hU n).2.1 _ (hw G n)) hGw
    obtain ⟨g, hg⟩ := hc.exists_eq_range (by
      obtain ⟨G, hG, _⟩ := hF ∅
      exact ⟨G, hG⟩)
    refine ⟨fun n ↦ w (g n) n, fun n ↦ hw _ _, fun s hs ↦ ?_⟩
    change s.Finite at hs
    obtain ⟨G, hG, hsG⟩ := hF hs.toFinset
    obtain ⟨n, rfl⟩ : G ∈ range g := hg ▸ hG
    exact ⟨_, ⟨n, rfl⟩, by simpa using hsG n⟩
  choose! v hv hcov using key
  refine ⟨fun U n ↦ {v U n}, fun U V n h ↦ ?_, fun U hU ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hU n), _, rfl⟩, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ h i trivial]
  · rw [iUnion_singleton_eq_range]
    exact hcov U hU

/-- Every ω-cover has a groupable ω-subcover. -/
theorem omegaChooseGroupable : SelectionPrinciples.OmegaChooseGroupable Space := by
  classical
  intro U hU
  have h (G : Finset Space) : ∃ w : ℕ → Set Space,
      Function.Injective w ∧ ∀ k, w k ∈ U ∧ (G : Set Space) ⊆ w k := by
    have hinf : {w ∈ U | (G : Set Space) ⊆ w}.Infinite := fun hf ↦ by
      obtain ⟨w, hw, hG⟩ := hU.2.finite_subset_avoid G hf
      exact hw.2 ⟨hw.1, hG⟩
    let e := hinf.natEmbedding
    exact ⟨fun k ↦ (e k).val, Subtype.val_injective.comp e.injective, fun k ↦ (e k).property⟩
  choose w hinj hw using h
  obtain ⟨𝒢, hc, hF⟩ := countable_centres w (fun G k ↦ hU.1.isOpen _ (hw G k).1)
    fun G k ↦ (hw G k).2
  obtain ⟨g, hg⟩ := hc.exists_eq_range (by
    obtain ⟨G, hG, _⟩ := hF ∅
    exact ⟨G, hG⟩)
  have hfresh (A : Set (Set Space)) (hA : A.Finite) (G) : ∃ k, w G k ∉ A := by
    by_contra! h
    exact infinite_range_of_injective (hinj G) (hA.subset (range_subset_iff.mpr h))
  choose! k hk using hfresh
  let F (n : ℕ) (A : Set (Set Space)) : Set (Set Space) :=
    (fun i ↦ w (g i) (k A (g i))) '' Iic n
  have hfin (n A) : (F n A).Finite := (finite_Iic n).image _
  let A : ℕ → Set (Set Space) := Nat.rec ∅ fun n a ↦ a ∪ F n a
  have hA (n) : (A n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact ih.union (hfin n _)
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  have hdis {i j} (hij : i < j) : Disjoint (F i (A i)) (F j (A j)) := by
    refine Set.disjoint_left.mpr ?_
    rintro _ hi ⟨l, _, rfl⟩
    exact hk _ (hA j) _ (hmono hij (show _ ∈ A i ∪ F i (A i) from Or.inr hi))
  refine SelectionPrinciples.omegaGroupable_of_blocks hU (fun n ↦ F n (A n))
    (fun n ↦ ⟨hfin n _, ⟨_, mem_image_of_mem _ (mem_Iic.mpr n.zero_le)⟩, ?_⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hdis fun e ↦ (hdis e).symm) fun s ↦ ?_
  · rintro _ ⟨i, _, rfl⟩
    exact (hw _ _).1
  · obtain ⟨G, hG, hsG⟩ := hF s
    obtain ⟨i, rfl⟩ : G ∈ range g := hg ▸ hG
    filter_upwards [eventually_ge_atTop i] with n hn
    exact ⟨_, ⟨i, hn, rfl⟩, hsG _⟩

/-! ### The Menger game -/

private theorem seg_prefix (c : ℕ → I) {m n : ℕ} (h : m ≤ n) : seg c m <+: seg c n := by
  rw [List.prefix_iff_getElem?]
  intro i hi
  have hm : i < m := by simpa [seg] using hi
  simp [seg, hm.trans_le h]

private theorem prefix_seg_of_mem {t : List I} {d : LimitStage} (h : branch d ∈ cone t) :
    t = seg (rung d) t.length := by
  refine List.ext_getElem (by simp [seg]) fun i hi _ ↦ ?_
  simpa [seg] using (Option.some.inj (h i hi)).symm

/-- A growing chain of finite sequences has an infinite limit. -/
private theorem chain_limit (s : ℕ → List I) (hs : ∀ n, s n <+: s (n + 1))
    (hl : ∀ n, n ≤ (s n).length) : ∃ c : ℕ → I, ∀ n, s n = seg c (s n).length := by
  have hmono {m n : ℕ} (h : m ≤ n) : s m <+: s n := by
    induction h with
    | refl => exact List.prefix_rfl
    | step _ ih => exact ih.trans (hs _)
  refine ⟨fun i ↦ (s (i + 1))[i]'(hl (i + 1)), fun n ↦ ?_⟩
  refine List.ext_getElem (by simp [seg]) fun i hi _ ↦ ?_
  simp only [seg, List.getElem_map, List.getElem_range]
  rcases le_total n (i + 1) with h | h
  · exact (hmono h).getElem hi
  · exact ((hmono h).getElem (hl (i + 1))).symm

/-- A set of finite sequences containing an initial segment of every infinite sequence
outside the space contains one of `rung d` for a club of ordinals `d`. -/
private theorem club_caught (T : Set (List I))
    (hT : ∀ c : ℕ → I, (∀ d, rung d ≠ c) → ∃ n, seg c n ∈ T) :
    ∃ C : Set I, IsClub C ∧ ∀ d : LimitStage, d.val ∈ C → ∃ t ∈ T, branch d ∈ cone t := by
  classical
  by_contra! hno
  let E (t : List I) : Set I :=
    {a | ∃ d : LimitStage, d.val = a ∧ branch d ∈ cone t ∧ ∀ u ∈ T, branch d ∉ cone u}
  let S : Set (List I) := {t | IsStationary (E t)}
  have hmono {s t : List I} (h : s <+: t) (ht : t ∈ S) : s ∈ S := by
    refine IsStationary.mono ht ?_
    rintro _ ⟨d, rfl, hd, hu⟩
    exact ⟨d, rfl, cone_mono h hd, hu⟩
  have hnil : [] ∈ S := by
    intro C hC
    obtain ⟨d, hd, hu⟩ := hno C hC
    exact ⟨d.val, ⟨d, rfl, fun i hi ↦ absurd hi (by simp), hu⟩, hd⟩
  -- stationary sequences extend to stationary sequences with arbitrarily large terms
  have hgrow (t : List I) (ht : t ∈ S) (b : I) : ∃ u ∈ S, t <+: u ∧ ∃ a ∈ u, b < a := by
    by_contra! h
    have hC (u : List I) : ∃ C : Set I, IsClub C ∧
        (t <+: u → (∃ a ∈ u, b < a) → Disjoint (E u) C) := by
      by_cases hu : t <+: u ∧ ∃ a ∈ u, b < a
      · have hn : u ∉ S := fun hS ↦ by
          obtain ⟨a, ha, hba⟩ := hu.2
          exact (h u hS hu.1 a ha).not_gt hba
        obtain ⟨C, hC, hd⟩ := not_isStationary_iff.mp hn
        exact ⟨C, hC, fun _ _ ↦ hd⟩
      · exact ⟨univ, IsClub.univ, fun h1 h2 ↦ (hu ⟨h1, h2⟩).elim⟩
    choose C hC hd using hC
    obtain ⟨D, hD, hDC⟩ := club_lists id countable_lists C hC
    obtain ⟨_, ⟨d, rfl, hdt, hu⟩, hdD, hbd⟩ := ht (hD.inter cof_ne (isClub_Ioi b))
    obtain ⟨n, hn⟩ := rung_cofinal d hbd
    let u := seg (rung d) (max (n + 1) t.length)
    have htu : t <+: u := by
      rw [prefix_seg_of_mem hdt]
      exact seg_prefix _ (by simp)
    refine disjoint_left.mp (hd u htu ⟨rung d n, ?_, hn⟩)
      ⟨d, rfl, cone_seg _ _ ▸ branch_mem_tube d _, hu⟩ ((hDC _ hdD).2 u ?_)
    · exact List.mem_map.mpr ⟨n, List.mem_range.mpr
        (n.lt_succ_self.trans_le (le_max_left _ _)), rfl⟩
    · intro a ha
      obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha
      exact rung_lt d i
  -- the tree of stationary sequences branches
  obtain ⟨p, hp, q, hq, hpq⟩ : ∃ p ∈ S, ∃ q ∈ S, ¬p <+: q ∧ ¬q <+: p := by
    by_contra! h
    have hc : S.Countable := by
      refine (MapsTo.countable_of_injOn (f := List.length) (t := univ) (fun _ _ ↦ trivial)
        (fun s hs t ht hl ↦ ?_) countable_univ)
      by_cases hst : s <+: t
      · exact hst.eq_of_length hl
      · exact ((h s hs t ht hst).eq_of_length hl.symm).symm
    obtain ⟨b, hb⟩ := exists_bound_of_countable
      (hc.biUnion fun t _ ↦ (t.finite_toSet : {a | a ∈ t}.Finite).countable)
    obtain ⟨u, hu, _, a, ha, hba⟩ := hgrow [] hnil b
    exact (hb (mem_biUnion hu ha)).not_gt hba
  have hstep (z : S × S) : ∃ w : S × S, z.1.val <+: w.1.val ∧ z.2.val <+: w.2.val ∧
      (∃ a ∈ w.1.val, (∀ b ∈ z.1.val, b < a) ∧ ∀ b ∈ z.2.val, b < a) ∧
      ∃ a ∈ w.2.val, (∀ b ∈ z.2.val, b < a) ∧ ∀ b ∈ w.1.val, b < a := by
    have hb (s t : List I) : ∃ b, (∀ a ∈ s, a < b) ∧ ∀ a ∈ t, a < b := by
      obtain ⟨b, hb⟩ := exists_bound_of_countable
        ((s ++ t).finite_toSet : {a | a ∈ s ++ t}.Finite).countable
      exact ⟨b, fun a ha ↦ hb (List.mem_append_left _ ha),
        fun a ha ↦ hb (List.mem_append_right _ ha)⟩
    obtain ⟨b, hb1, hb2⟩ := hb z.1.val z.2.val
    obtain ⟨u, hu, hzu, a, ha, hba⟩ := hgrow _ z.1.property b
    obtain ⟨b', hb1', hb2'⟩ := hb z.2.val u
    obtain ⟨v, hv, hzv, a', ha', hba'⟩ := hgrow _ z.2.property b'
    exact ⟨⟨⟨u, hu⟩, ⟨v, hv⟩⟩, hzu, hzv,
      ⟨a, ha, fun x hx ↦ (hb1 x hx).trans hba, fun x hx ↦ (hb2 x hx).trans hba⟩,
      ⟨a', ha', fun x hx ↦ (hb1' x hx).trans hba', fun x hx ↦ (hb2' x hx).trans hba'⟩⟩
  choose f hf1 hf2 hf3 hf4 using hstep
  let z : ℕ → S × S := Nat.rec (⟨p, hp⟩, ⟨q, hq⟩) fun _ ↦ f
  have hlen {s t : List I} (h : s <+: t) (ha : ∃ a ∈ t, ∀ b ∈ s, b < a) :
      s.length < t.length := by
    refine lt_of_le_of_ne h.length_le fun hl ↦ ?_
    obtain ⟨a, ha, hs⟩ := ha
    rw [← h.eq_of_length hl] at ha
    exact (hs a ha).false
  have hl1 (n) : n ≤ (z n).1.val.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      obtain ⟨a, ha, h, _⟩ := hf3 (z n)
      exact ih.trans_lt (hlen (hf1 (z n)) ⟨a, ha, h⟩)
  have hl2 (n) : n ≤ (z n).2.val.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      obtain ⟨a, ha, h, _⟩ := hf4 (z n)
      exact ih.trans_lt (hlen (hf2 (z n)) ⟨a, ha, h⟩)
  obtain ⟨c, hc⟩ := chain_limit (fun n ↦ (z n).1.val) (fun n ↦ hf1 (z n)) hl1
  obtain ⟨c', hc'⟩ := chain_limit (fun n ↦ (z n).2.val) (fun n ↦ hf2 (z n)) hl2
  -- a limit of stationary sequences is a point of the space
  have hgood {c : ℕ → I} (h : ∀ n, seg c n ∈ S) : ∃ d, rung d = c := by
    by_contra! hb
    obtain ⟨n, hn⟩ := hT c hb
    obtain ⟨_, d, _, hd, hu⟩ := (h n).nonempty
    exact hu _ hn hd
  obtain ⟨d, rfl⟩ := hgood (c := c) fun n ↦
    hmono ((seg_prefix c (hl1 n)).trans (hc n ▸ List.prefix_rfl)) (z n).1.property
  obtain ⟨e, rfl⟩ := hgood (c := c') fun n ↦
    hmono ((seg_prefix c' (hl2 n)).trans (hc' n ▸ List.prefix_rfl)) (z n).2.property
  have hmem {c : ℕ → I} {l : List I} (h : l = seg c l.length) {n : ℕ} (hn : n < l.length) :
      c n ∈ l := h ▸ List.mem_map.mpr ⟨n, List.mem_range.mpr hn, rfl⟩
  have hbelow {d : LimitStage} {l : List I} (h : l = seg (rung d) l.length) {a : I}
      (ha : a ∈ l) : a < d.val := by
    rw [h] at ha
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha
    exact rung_lt d i
  have h1 : ¬d.val < e.val := fun h ↦ by
    obtain ⟨n, hn⟩ := rung_cofinal e h
    obtain ⟨a, ha, _, hlt⟩ := hf3 (z (n + 1))
    exact (hn.trans (hlt _ (hmem (hc' (n + 1)) (hl2 (n + 1))))).not_gt
      (hbelow (hc (n + 1 + 1)) ha)
  have h2 : ¬e.val < d.val := fun h ↦ by
    obtain ⟨n, hn⟩ := rung_cofinal d h
    obtain ⟨a, ha, _, hlt⟩ := hf4 (z n)
    exact (hn.trans (hlt _ (hmem (hc (n + 1)) (hl1 (n + 1))))).not_gt
      (hbelow (hc' (n + 1)) ha)
  have hde : d = e := Subtype.ext (le_antisymm (not_lt.mp h2) (not_lt.mp h1))
  subst hde
  have hp' : p = seg (rung d) p.length := hc 0
  have hq' : q = seg (rung d) q.length := hc' 0
  rcases le_total p.length q.length with h | h
  · exact hpq.1 (hp' ▸ hq' ▸ seg_prefix _ h)
  · exact hpq.2 (hp' ▸ hq' ▸ seg_prefix _ h)

/-- The cover by the complements of the initial tubes of an infinite sequence. -/
private def shed (c : ℕ → I) : Set (Set Space) := range fun n ↦ (tube c n)ᶜ

private theorem legal_shed {c : ℕ → I} (hc : ∀ d, rung d ≠ c) : Legal .point (shed c) := by
  refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (isClopen_tube c n).compl.isOpen
  · rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := compact_avoids (isCompact_singleton (x := x)) hc
    exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.mpr (disjoint_singleton_left.mp hn)⟩

/-- The second player has no winning strategy in the Menger game. -/
theorem not_strategicMenger : ¬Wins .point .fin .history Space := by
  classical
  rintro ⟨F, hF, hw⟩
  -- the response to a cover presented after a finite history
  let R (h : List (Set (Set Space))) (W : Set (Set Space)) : Set (Set Space) :=
    F (fun i ↦ (h ++ [W])[i]?.getD W) h.length
  let Hit (h : List (Set (Set Space))) (t : List I) (c : ℕ → I) : Prop :=
    (∀ d, rung d ≠ c) ∧ ∀ u ∈ R h (shed c), Disjoint u (cone t)
  let g (h : List (Set (Set Space))) (t : List I) : ℕ → I :=
    if H : ∃ c, Hit h t c then H.choose else fun _ ↦ ⊥
  let hist : List (List I) → List (Set (Set Space)) :=
    List.rec [] fun t _ h ↦ h ++ [shed (g h t)]
  have hlegal (h t) : Legal .point (shed (g h t)) := by
    refine legal_shed ?_
    by_cases H : ∃ c, Hit h t c
    · simpa only [g, dite_eq_left H] using H.choose_spec.1
    · simpa only [g, dite_eq_right H] using
        not_rung Nat.zero_lt_one (c := fun _ ↦ (⊥ : I)) rfl
  have hhist (p : List (List I)) : ∀ W ∈ hist p, Legal .point W := by
    induction p with
    | nil => exact fun W hW ↦ (List.not_mem_nil hW).elim
    | cons t p ih =>
      intro W hW
      rcases List.mem_append.mp hW with h | h
      · exact ih W h
      · exact List.mem_singleton.mp h ▸ hlegal _ _
  have hclub (p : List (List I)) : ∃ C : Set I, IsClub C ∧
      ∀ d : LimitStage, d.val ∈ C → ∃ t, (∃ c, Hit (hist p) t c) ∧ branch d ∈ cone t := by
    refine club_caught {t | ∃ c, Hit (hist p) t c} fun c hc ↦ ?_
    have hU (n : ℕ) : Legal .point ((hist p ++ [shed c])[n]?.getD (shed c)) := by
      rcases hn : (hist p ++ [shed c])[n]? with _ | W
      · exact legal_shed hc
      · rcases List.mem_append.mp (List.mem_of_getElem? hn) with h | h
        · exact hhist p W h
        · exact List.mem_singleton.mp h ▸ legal_shed hc
    obtain ⟨hsub, hfin⟩ := (hw _ hU).1 (hist p).length
    have hsub' : ∀ u ∈ R (hist p) (shed c), ∃ n, (tube c n)ᶜ = u := by
      intro u hu
      simpa [shed] using hsub hu
    choose! m hm using hsub'
    obtain ⟨N, hN⟩ := (hfin.image m).bddAbove
    refine ⟨N, c, hc, fun u hu ↦ ?_⟩
    rw [cone_seg, ← hm u hu]
    exact disjoint_compl_left_iff_subset.mpr fun x hx i hi ↦
      hx i (hi.trans_le (hN (mem_image_of_mem m hu)))
  choose C hC hCt using hclub
  have hcount (a : I) : {p : List (List I) | ∀ b ∈ p.flatten, b < a}.Countable := by
    have := (countable_lists a).to_subtype
    refine (countable_range fun l : List {t : List I | ∀ b ∈ t, b < a} ↦
      l.map Subtype.val).mono fun p hp ↦ ?_
    refine ⟨p.attachWith (fun t ↦ t ∈ {t : List I | ∀ b ∈ t, b < a})
      fun t ht b hb ↦ hp b (List.mem_flatten_of_mem ht hb), ?_⟩
    exact List.attachWith_map_subtype_val _
  obtain ⟨D, hD, hDC⟩ := club_lists List.flatten hcount C hC
  obtain ⟨a, ha⟩ := hD.nonempty
  let d : LimitStage := ⟨a, (hDC a ha).1⟩
  have hnext (p : List (List I)) (hp : ∀ b ∈ p.flatten, b < a) :
      ∃ t, (∃ c, Hit (hist p) t c) ∧ branch d ∈ cone t := hCt p d ((hDC a ha).2 p hp)
  choose! t ht htd using hnext
  let P : ℕ → List (List I) := Nat.rec [] fun _ p ↦ t p :: p
  have hP (n) : ∀ b ∈ (P n).flatten, b < a := by
    induction n with
    | zero => exact fun b hb ↦ (List.not_mem_nil hb).elim
    | succ n ih =>
      intro b hb
      rcases List.mem_append.mp (show b ∈ t (P n) ++ (P n).flatten from hb) with h | h
      · rw [prefix_seg_of_mem (htd _ ih)] at h
        obtain ⟨i, _, rfl⟩ := List.mem_map.mp h
        exact rung_lt d i
      · exact ih b h
  let U (n : ℕ) : Set (Set Space) := shed (g (hist (P n)) (t (P n)))
  have hlen (n) : (hist (P n)).length = n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change (hist (P n) ++ [U n]).length = n + 1
      simp [ih]
  have hget (n i) (hi : i < n) : (hist (P n))[i]? = some (U i) := by
    induction n with
    | zero => exact (Nat.not_lt_zero i hi).elim
    | succ n ih =>
      change (hist (P n) ++ [U n])[i]? = _
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
      · rw [List.getElem?_append_left (h.trans_eq (hlen n).symm), ih h]
      · rw [List.getElem?_append_right (hlen i).le, hlen]
        simp
  obtain ⟨u, hu, hdu⟩ := (hw U fun n ↦ hlegal _ _).2 {branch d} ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hR : F U n = R (hist (P n)) (U n) := by
    change F U n = F _ (hist (P n)).length
    rw [hlen n]
    refine hF _ _ n fun i hi ↦ ?_
    change U i = (hist (P (n + 1)))[i]?.getD (U n)
    rw [hget (n + 1) i (Nat.lt_succ_of_le hi)]
    rfl
  have hhit : Hit (hist (P n)) (t (P n)) (g (hist (P n)) (t (P n))) := by
    have H := ht _ (hP n)
    simpa only [g, dite_eq_left H] using H.choose_spec
  exact disjoint_left.mp (hhit.2 u (hR ▸ hn)) (hdu rfl) (htd _ (hP n))

/-! ### Covers of compact sets -/

/-- An infinite sequence with prescribed first two terms, followed by zeros. -/
private def line (b x : I) : ℕ → I
  | 0 => b
  | 1 => x
  | _ => ⊥

private theorem line_not_rung (b x : I) (d : LimitStage) : rung d ≠ line b x :=
  not_rung (Nat.lt_succ_self 2) rfl d

/-- Finite sequences ending in zeros, with finitely many lengths for each second term. -/
private def fan (b : I) (M : I → Set ℕ) : Set Space :=
  insert (node [b]) {y | ∃ x, ∃ m ∈ M x, y = node (seg (line b x) (m + 2))}

private theorem compact_fan (b : I) {M : I → Set ℕ} (hM : ∀ x, (M x).Finite) :
    IsCompact (fan b M) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  obtain ⟨S, hS, hs⟩ := (isOpen_iff.mp (ho i)).1 _ hi
  have hf : (fan b M \ U i).Finite := by
    refine (hS.biUnion fun x _ ↦ (hM x).image fun m ↦ node (seg (line b x) (m + 2))).subset ?_
    rintro _ ⟨rfl | ⟨x, m, hm, rfl⟩, hn⟩
    · exact (hn hi).elim
    · refine mem_biUnion (by_contra fun hx ↦ hn (hs x hx ?_)) (mem_image_of_mem _ hm)
      exact mem_cone_node.mpr (seg_prefix (line b x) (Nat.le_add_left 2 m))
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

private theorem node_mem_tube (c : ℕ → I) (n : ℕ) : node (seg c n) ∈ tube c n :=
  cone_seg c n ▸ mem_cone_self _

private theorem tube_anti (c : ℕ → I) {m n : ℕ} (h : m ≤ n) : tube c n ⊆ tube c m :=
  fun _ hx i hi ↦ hx i (hi.trans_le h)

/-- Some k-cover has no countable k-subcover. -/
theorem not_kLindelof : ¬CountableSubcover .compact Space := by
  classical
  intro ⟨hL⟩
  have he (a : I) : ∃ e : I → ℕ, InjOn e (Iio a) :=
    countable_iff_exists_injOn.mp (to_countable (Iio a))
  choose e he using he
  obtain ⟨o, ho⟩ : ∃ o : I, ⊥ < o := exists_gt ⊥
  let Q (a x : I) : Set Space := tube (line o a) (e a x + 2) ∪ tube (line ⊥ x) (e a x + 2)
  have hleg : Legal .compact {U | ∃ a x, x < a ∧ (Q a x)ᶜ = U} := by
    refine ⟨⟨_, o, ⊥, ho, rfl⟩, ?_, ?_, fun K hK ↦ ?_⟩
    · rintro _ ⟨a, x, _, rfl⟩
      exact ((isClopen_tube _ _).union (isClopen_tube _ _)).compl.isOpen
    · rintro _ ⟨a, x, _, h⟩
      have hn : node (seg (line o a) (e a x + 2)) ∈ (Q a x)ᶜ := h ▸ mem_univ _
      exact hn (Or.inl (node_mem_tube _ _))
    change IsCompact K at hK
    choose g hg using fun x ↦ compact_avoids hK (line_not_rung ⊥ x)
    choose h hh using fun a ↦ compact_avoids hK (line_not_rung o a)
    obtain ⟨k, hk⟩ : ∃ k, ¬{x | g x = k}.Countable := by
      by_contra! hc
      obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_iUnion hc)
      exact lt_irrefl b (hb (mem_iUnion.mpr ⟨g b, rfl⟩))
    have hki : {x | g x = k}.Infinite := fun hf ↦ hk hf.countable
    let ι := hki.natEmbedding
    obtain ⟨a, ha⟩ := exists_bound_of_countable (countable_range fun n ↦ (ι n).val)
    have hinj : Function.Injective fun n ↦ e a (ι n).val := fun m n hmn ↦
      ι.injective (Subtype.ext (he a (ha ⟨m, rfl⟩) (ha ⟨n, rfl⟩) hmn))
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (infinite_range_of_injective hinj).exists_gt (max k (h a))
    refine ⟨_, ⟨a, (ι n).val, ha ⟨n, rfl⟩, rfl⟩, ?_⟩
    refine subset_compl_iff_disjoint_right.mpr (disjoint_union_right.mpr ⟨?_, ?_⟩)
    · exact (hh a).mono_right (tube_anti _
        (((le_max_right _ _).trans hn.le).trans (Nat.le_add_right _ 2)))
    · have hgk : g (ι n).val = k := (ι n).property
      exact (hg _).mono_right (tube_anti _
        (hgk.le.trans (((le_max_left _ _).trans hn.le).trans (Nat.le_add_right _ 2))))
  obtain ⟨V, hVU, hVc, hV⟩ := hL _ hleg
  have hVQ : ∀ U ∈ V, ∃ a x, x < a ∧ (Q a x)ᶜ = U := fun U hU ↦ hVU hU
  choose! a x hxa hQ using hVQ
  obtain ⟨ν, hν⟩ := countable_iff_exists_injOn.mp ((hVc.image a).union (hVc.image x))
  have hfin (n : ℕ) : {b ∈ a '' V ∪ x '' V | ν b ≤ n}.Finite :=
    Set.Finite.of_finite_image ((finite_Iic n).subset (by
      rintro _ ⟨b, hb, rfl⟩
      exact hb.2)) (hν.mono fun _ h ↦ h.1)
  let M (y : I) : Set ℕ := (fun b ↦ e b y) '' {b ∈ a '' V ∪ x '' V | ν b ≤ ν y}
  let N (b : I) : Set ℕ := (fun y ↦ e b y) '' {y ∈ a '' V ∪ x '' V | ν y ≤ ν b}
  obtain ⟨u, hu, hK⟩ := hV _ ((compact_fan ⊥ fun y ↦ (hfin (ν y)).image _).union
    (compact_fan o fun b ↦ (hfin (ν b)).image _) : IsCompact (fan ⊥ M ∪ fan o N))
  have hau : a u ∈ a '' V ∪ x '' V := Or.inl ⟨u, hu, rfl⟩
  have hxu : x u ∈ a '' V ∪ x '' V := Or.inr ⟨u, hu, rfl⟩
  rw [← hQ u hu] at hK
  rcases le_total (ν (a u)) (ν (x u)) with h | h
  · exact hK (Or.inl (Or.inr ⟨x u, _, ⟨a u, ⟨hau, h⟩, rfl⟩, rfl⟩))
      (Or.inr (node_mem_tube _ _))
  · exact hK (Or.inr (Or.inr ⟨a u, _, ⟨x u, ⟨hxu, h⟩, rfl⟩, rfl⟩))
      (Or.inl (node_mem_tube _ _))

end TopologyByExample.LadderTree
