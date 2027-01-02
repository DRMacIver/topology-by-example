/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Basic
public import TopologyByExample.Theorems.Transversal.Basic
public import TopologyByExample.Theorems.AlphaGameHistory
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The outgoing stars defeat the partial transversal dichotomy

Every thinning of the stars retaining at least one edge per vertex
contains a path. Its vertices visit infinitely many rows. Yet a
convergent set has infinite intersection with only finitely many
stars. Already the stars at the first level witness failure of α₄.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.TransversalStars

open Games

variable {A G : Set Point} {x y v : Point}

private theorem tail_of_mem (h : x ∈ star v) : List.tail x = v := by
  obtain ⟨i, rfl⟩ := h
  rfl

private theorem length_of_mem (h : x ∈ star v) :
    List.length x = List.length v + 1 := by
  obtain ⟨i, rfl⟩ := h
  rfl

/-- A chain contains at most one word of each length. -/
theorem Chain.eq_of_length (h : Chain G) (hx : x ∈ G) (hy : y ∈ G)
    (hl : List.length x = List.length y) : x = y :=
  (h x y hx hy).elim (fun he ↦ he.eq_of_length hl) fun he ↦ (he.eq_of_length hl.symm).symm

/-- A chain contributes at most one edge at each star. -/
theorem Chain.star_subsingleton (h : Chain G) (v : Point) : (star v ∩ G).Subsingleton :=
  fun _ hx _ hy ↦ h.eq_of_length hx.2 hy.2 ((length_of_mem hx.1).trans (length_of_mem hy.1).symm)

/-- A set of edges with the same parent meets at most one star. -/
theorem SameTail.stars_subsingleton (h : SameTail G) :
    {v | (star v ∩ G).Nonempty}.Subsingleton := by
  rintro v ⟨x, hx, hx'⟩ w ⟨y, hy, hy'⟩
  exact (tail_of_mem hx).symm.trans ((h x y hx' hy').trans (tail_of_mem hy))

/-- Infinite intersections with a convergent set occur at only finitely many stars. -/
theorem finite_thick_stars (h : Converges root A) :
    {v | (star v ∩ A).Infinite}.Finite := by
  obtain ⟨F, hf, hg, hs⟩ := (converges_iff A).mp h
  have aux (G) (hG : G ∈ F) : {v | (star v ∩ G).Infinite}.Finite := by
    rcases hg G hG with hc | ht
    · exact finite_empty.subset fun v hv ↦ (hv (hc.star_subsingleton v).finite).elim
    exact ht.stars_subsingleton.finite.subset fun _ hv ↦ Set.Infinite.nonempty hv
  refine (hf.biUnion aux).subset ?_
  intro v hv
  by_contra hn
  have fin (G) (hG : G ∈ F) : (star v ∩ G).Finite :=
    not_infinite.mp fun hi ↦ hn (mem_iUnion₂.mpr ⟨G, hG, hi⟩)
  refine hv ((hf.biUnion fin).subset ?_)
  intro x hx
  obtain ⟨G, hG, hm⟩ := hs hx.2
  exact mem_iUnion₂.mpr ⟨G, hG, hx.1, hm⟩

/-- At a fixed level only finitely many stars even meet a convergent set. -/
theorem finite_level_stars (h : Converges root A) (n : ℕ) :
    {v : Point | List.length v = n ∧ (star v ∩ A).Nonempty}.Finite := by
  obtain ⟨F, hf, hg, hs⟩ := (converges_iff A).mp h
  have aux (G) (hG : G ∈ F) :
      {v : Point | List.length v = n ∧ (star v ∩ G).Nonempty}.Finite := by
    rcases hg G hG with hc | ht
    · apply Set.Subsingleton.finite
      rintro v ⟨hv, x, hx, hx'⟩ w ⟨hw, y, hy, hy'⟩
      have he := hc.eq_of_length hx' hy' (by rw [length_of_mem hx, length_of_mem hy, hv, hw])
      exact (tail_of_mem hx).symm.trans ((congrArg List.tail he).trans (tail_of_mem hy))
    exact ht.stars_subsingleton.finite.subset fun _ hv ↦ hv.2
  refine (hf.biUnion aux).subset ?_
  rintro v ⟨hv, x, hx, hx'⟩
  obtain ⟨G, hG, hm⟩ := hs hx'
  exact mem_iUnion₂.mpr ⟨G, hG, hv, x, hx, hm⟩

/-- Any sequence of stars is an array of countably infinite convergent rows. -/
theorem star_rows (g : ℕ → Point) : Rows root (star ∘ g) :=
  fun i ↦ ⟨to_countable _, infinite_star (g i), (generator_star _).converges⟩

/-- Distinct vertices have disjoint stars. -/
theorem disjoint_stars {g : ℕ → Point} (hg : Injective g) :
    Pairwise (Disjoint on (star ∘ g)) :=
  fun _ _ hij ↦ disjoint_left.mpr fun _ hx hy ↦
    hij (hg ((tail_of_mem hx).symm.trans (tail_of_mem hy)))

private theorem past_suffix (a : ℕ → ℕ) {i j : ℕ} (h : i ≤ j) : past a i <:+ past a j := by
  induction h with
  | refl => exact List.suffix_refl _
  | step _ ih => exact ih.trans (List.suffix_cons _ _)

/-- The visited edges in a play lie on a single path. -/
theorem chain_past (a : ℕ → ℕ) : Chain (range fun i ↦ past a (i + 1)) := by
  rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
  exact (le_total (i + 1) (j + 1)).imp (past_suffix a) (past_suffix a)

/-- The edges of the complete path specified by its successive choices. -/
@[expose] def path (a : ℕ → ℕ) : Set Point := range fun i ↦ past a (i + 1)

private theorem next_edge {v x : List ℕ} (hs : v <:+ x) (hne : v ≠ x) :
    ∃ k : ℕ, k :: v <:+ x := by
  obtain ⟨w, rfl⟩ := hs
  induction w using List.reverseRecOn with
  | nil => exact (hne rfl).elim
  | append_singleton w n _ =>
    exact ⟨n, w, by rw [List.append_assoc, List.singleton_append]⟩

private theorem Chain.next (h : Chain G) (v : List ℕ) :
    ∃ k : ℕ, ∀ x ∈ G, v <:+ x → v ≠ x → k :: v <:+ x := by
  by_cases ht : ∃ x ∈ G, v <:+ x ∧ v ≠ x
  · obtain ⟨x, hx, hs, hn⟩ := ht
    obtain ⟨k, hk⟩ := next_edge hs hn
    refine ⟨k, fun y hy hvy hne ↦ ?_⟩
    rcases h x y hx hy with hxy | hyx
    · exact hk.trans hxy
    exact List.suffix_of_suffix_length_le hk hyx
      (Nat.succ_le_iff.mpr (lt_of_not_ge fun hle ↦ hne (hvy.eq_of_length_le hle)))
  exact ⟨0, fun x hx hs hn ↦ (ht ⟨x, hx, hs, hn⟩).elim⟩

/-- A possibly sparse chain extends to a complete path. -/
theorem Chain.subset_path (h : Chain G) : ∃ a, G ⊆ insert root (path a) := by
  choose r hr using h.next
  obtain ⟨a, ha⟩ := follow r
  refine ⟨a, fun x hx ↦ ?_⟩
  have hs (n : ℕ) (hn : n ≤ List.length x) : past a n <:+ x := by
    induction n with
    | zero => exact List.nil_suffix
    | succ n ih =>
      rw [past, ha n]
      refine hr _ x hx (ih (Nat.le_of_succ_le hn)) fun he ↦ ?_
      have eq := (past_length a n).symm.trans (congrArg List.length he)
      exact Nat.not_lt_of_ge eq.ge hn
  have he := (hs _ le_rfl).eq_of_length (past_length _ _)
  cases hn : List.length x with
  | zero =>
    rw [hn] at he
    exact mem_insert_iff.mpr (.inl he.symm)
  | succ i =>
    rw [hn] at he
    exact mem_insert_of_mem _ ⟨i, he⟩

/-- Every common-parent generator lies in a star apart from the root. -/
theorem SameTail.subset_star (h : SameTail G) : ∃ v, G ⊆ insert root (star v) := by
  rcases G.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨root, empty_subset _⟩
  refine ⟨List.tail x, fun y hy ↦ ?_⟩
  rw [h _ _ hx hy]
  change List ℕ at y
  cases y with
  | nil => exact mem_insert _ _
  | cons k v => exact mem_insert_of_mem _ ⟨k, rfl⟩

/-- Equivalently, apart from the root a convergent set is covered by
finitely many complete paths and outgoing stars. -/
theorem converges_iff_paths (A : Set Point) :
    Converges root A ↔ ∃ F : Set (Set Point), F.Finite ∧
      F ⊆ range path ∪ range star ∧ A ⊆ insert root (⋃₀ F) := by
  rw [converges_iff]
  constructor
  · rintro ⟨F, hf, hg, hs⟩
    have extend (G) (hG : G ∈ F) : ∃ S ∈ range path ∪ range star, G ⊆ insert root S := by
      rcases hg G hG with hc | ht
      · obtain ⟨a, ha⟩ := hc.subset_path
        exact ⟨_, .inl (mem_range_self a), ha⟩
      obtain ⟨v, hv⟩ := ht.subset_star
      exact ⟨_, .inr (mem_range_self v), hv⟩
    choose! H hH hsub using extend
    refine ⟨H '' F, hf.image _, image_subset_iff.mpr fun G hG ↦ hH G hG, fun x hx ↦ ?_⟩
    obtain ⟨G, hG, hm⟩ := hs hx
    exact insert_subset_insert (subset_sUnion_of_mem (mem_image_of_mem H hG)) (hsub _ hG hm)
  rintro ⟨F, hf, hg, hs⟩
  refine ⟨insert {root} F, hf.insert _, ?_, ?_⟩
  · intro S hS
    rcases mem_insert_iff.mp hS with rfl | h
    · right
      rintro _ _ rfl rfl
      rfl
    rcases hg h with ⟨a, rfl⟩ | ⟨v, rfl⟩
    · exact .inl (chain_past a)
    exact generator_star v
  rwa [sUnion_insert, singleton_union]

/-- A nonempty choice in each star suffices to trace a chain meeting
infinitely many of the chosen parts. -/
theorem thinning (e : ℕ ≃ Point) (t : ℕ → Set Point) (ht : ∀ i, t i ⊆ (star ∘ e) i)
    (hne : ∀ i, (t i).Nonempty) :
    ∃ A ⊆ ⋃ i, t i, Chain A ∧ Captures t A .four := by
  have pick (v : List ℕ) : ∃ k : ℕ, k :: v ∈ t (e.symm v) := by
    obtain ⟨x, hx⟩ := hne (e.symm v)
    have hm : x ∈ star v := (congrArg star (e.apply_symm_apply v)).subset (ht _ hx)
    obtain ⟨k, rfl⟩ := hm
    exact ⟨k, hx⟩
  choose r hr using pick
  obtain ⟨a, ha⟩ := follow r
  let b (i : ℕ) := e.symm (past a i)
  have hb : Injective b := e.symm.injective.comp (past_injective a)
  have hit (i : ℕ) : past a (i + 1) ∈ t (b i) := by
    rw [past, ha i]
    exact hr _
  refine ⟨_, range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨b i, hit i⟩, chain_past a, ?_⟩
  refine (infinite_range_of_injective hb).mono ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨_, hit i, mem_range_self i⟩

/-- All stars together violate the partial transversal dichotomy at the root. -/
theorem not_partialAt : ¬PartialAt root := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Point) := nonempty_equiv_of_countable
  intro h
  obtain ⟨A, ha, hc⟩ := h (star ∘ e) (star_rows e) (disjoint_stars e.injective) fun t ht hi ↦ by
    obtain ⟨A, _, hg, hc⟩ := thinning e t ht fun i ↦ (hi i).nonempty
    exact ⟨A, Generator.converges (.inl hg), hc⟩
  exact hc ((finite_thick_stars ha).preimage e.injective.injOn)

/-- Stars with parents of length one witness failure of α₄. -/
theorem not_selects_four : ¬Selects .four root := by
  let g : ℕ → Point := fun i ↦ [i]
  have hg : Injective g := fun _ _ h ↦ (List.cons.inj h).1
  intro h
  obtain ⟨A, ha, hc⟩ := selects_iff_disjoint.mp h _ (star_rows g) (disjoint_stars hg)
  exact hc (((finite_level_stars ha 1).preimage hg.injOn).subset fun _ hi ↦ ⟨rfl, hi⟩)

/-- The space fails the partial transversal dichotomy. -/
theorem not_partial : ¬PartialTransversalDichotomy Point := fun h ↦ not_partialAt (h.out root)

/-- The space fails α₄. -/
theorem not_four : ¬Space .four Point := fun h ↦ not_selects_four (h.out root)

end TopologyByExample.Alpha.TransversalStars
