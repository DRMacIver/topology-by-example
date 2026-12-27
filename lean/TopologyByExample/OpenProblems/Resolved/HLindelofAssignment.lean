/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AddPoints
public import TopologyByExample.OpenProblems.Resolved.BadPairs
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# An H-Lindelöf space without a good assignment of open ultrafilters

Let `A` and `B` be sets of size `ℵ₁` and `ℵ₂` and let a countable set `bad ξ η ⊆ A` be assigned to
the pairs of elements of `B` as in `BadPairs`. To the σ-compact space
`(B → Bool) × (A → Bool) × ℕ` we add a point for each `x ∈ A` and one more point `∞`. The
neighbourhoods of `x` consist of points `(c, d, n)` with `d x = true` such that `c ξ` and `c η` are
not both true when `x ∈ bad ξ η`; for the neighbourhoods of `∞` one can prescribe `c ξ = true` for
finitely many `ξ`. The closure of a neighbourhood of `∞` contains almost all `x ∈ A`, so the space
is H-Lindelöf. If an open ultrafilter converging to `x` is chosen for every `x`, then there is `ξ`
such that the neighbourhood of `∞` given by `c ξ = true` belongs to none of them. It follows that a
suitable open cover has no countable subfamily which meets all chosen ultrafilters.

This answers in the negative the second part of a question of A. Bella (Q&A in General
Topology 36).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

variable {A B : Type}

/-- The σ-compact open part of the space. -/
abbrev Ground (A B : Type) : Type := (B → Bool) × (A → Bool) × ℕ

/-- The trace on the ground of the neighbourhoods of the point `∞`. -/
def topFilter (A B : Type) : Filter (Ground A B) where
  sets := {T | ∃ (F : Finset B) (P : Finset A) (n : ℕ), ∀ g : Ground A B, (∀ ξ ∈ F, g.1 ξ = true) →
    (∀ x ∈ P, g.2.1 x = false) → n ≤ g.2.2 → g ∈ T}
  univ_sets := ⟨∅, ∅, 0, fun _ _ _ _ ↦ mem_univ _⟩
  sets_of_superset := by
    rintro S T ⟨F, P, n, h⟩ hST
    exact ⟨F, P, n, fun g h1 h2 h3 ↦ hST (h g h1 h2 h3)⟩
  inter_sets := by
    classical
    rintro S T ⟨F, P, n, h⟩ ⟨F', P', n', h'⟩
    refine ⟨F ∪ F', P ∪ P', max n n', fun g h1 h2 h3 ↦ ⟨h g ?_ ?_ ?_, h' g ?_ ?_ ?_⟩⟩
    · exact fun ξ hξ ↦ h1 ξ (Finset.mem_union_left _ hξ)
    · exact fun x hx ↦ h2 x (Finset.mem_union_left _ hx)
    · exact (le_max_left _ _).trans h3
    · exact fun ξ hξ ↦ h1 ξ (Finset.mem_union_right _ hξ)
    · exact fun x hx ↦ h2 x (Finset.mem_union_right _ hx)
    · exact (le_max_right _ _).trans h3

/-- The trace on the ground of the neighbourhoods of the point `x`. -/
def pointFilter (bad : B → B → Set A) (x : A) : Filter (Ground A B) where
  sets := {T | ∃ (E : Finset (B × B)) (P : Finset A) (n : ℕ), ∀ g : Ground A B,
    (∀ p ∈ E, x ∈ bad p.1 p.2 → ¬ (g.1 p.1 = true ∧ g.1 p.2 = true)) → g.2.1 x = true →
    (∀ y ∈ P, y ≠ x → g.2.1 y = false) → n ≤ g.2.2 → g ∈ T}
  univ_sets := ⟨∅, ∅, 0, fun _ _ _ _ _ ↦ mem_univ _⟩
  sets_of_superset := by
    rintro S T ⟨F, P, n, h⟩ hST
    exact ⟨F, P, n, fun g h1 h2 h3 h4 ↦ hST (h g h1 h2 h3 h4)⟩
  inter_sets := by
    classical
    rintro S T ⟨F, P, n, h⟩ ⟨F', P', n', h'⟩
    refine ⟨F ∪ F', P ∪ P', max n n', fun g h1 h2 h3 h4 ↦ ⟨h g ?_ h2 ?_ ?_, h' g ?_ h2 ?_ ?_⟩⟩
    · exact fun ξ hξ ↦ h1 ξ (Finset.mem_union_left _ hξ)
    · exact fun x hx ↦ h3 x (Finset.mem_union_left _ hx)
    · exact (le_max_left _ _).trans h4
    · exact fun ξ hξ ↦ h1 ξ (Finset.mem_union_right _ hξ)
    · exact fun x hx ↦ h3 x (Finset.mem_union_right _ hx)
    · exact (le_max_right _ _).trans h4

/-- The filters of all additional points; `none` is the point `∞`. -/
def filters (bad : B → B → Set A) : Option A → Filter (Ground A B)
  | none => topFilter A B
  | some x => pointFilter bad x

/-- The space. -/
abbrev Space (bad : B → B → Set A) : Type := AddPoints (filters bad)

/-- The points whose first coordinate is true at `ξ`. -/
def on (A : Type) (ξ : B) : Set (Ground A B) := (fun g ↦ g.1 ξ) ⁻¹' {true}

/-- The points whose second coordinate has the value `b` at `x`. -/
def val (B : Type) (x : A) (b : Bool) : Set (Ground A B) := (fun g ↦ g.2.1 x) ⁻¹' {b}

/-- The points whose third coordinate belongs to `s`. -/
def level (A B : Type) (s : Set ℕ) : Set (Ground A B) := (fun g ↦ g.2.2) ⁻¹' s

theorem isOpen_on (ξ : B) : IsOpen (on A ξ) := (isOpen_discrete _).preimage (by fun_prop)

theorem isOpen_val (x : A) (b : Bool) : IsOpen (val B x b) :=
  (isOpen_discrete _).preimage (by fun_prop)

theorem isOpen_level (s : Set ℕ) : IsOpen (level A B s) :=
  (isOpen_discrete s).preimage (by fun_prop)

variable {bad : B → B → Set A}

theorem on_mem (ξ : B) : on A ξ ∈ filters bad none :=
  ⟨{ξ}, ∅, 0, fun _ h _ _ ↦ h ξ (Finset.mem_singleton_self ξ)⟩

theorem val_mem_none (x : A) : val B x false ∈ filters bad none :=
  ⟨∅, {x}, 0, fun _ _ h _ ↦ h x (Finset.mem_singleton_self x)⟩

theorem val_mem_self (x : A) : val B x true ∈ filters bad (some x) :=
  ⟨∅, ∅, 0, fun _ _ h _ _ ↦ h⟩

theorem val_mem_ne {x y : A} (h : y ≠ x) : val B y false ∈ filters bad (some x) :=
  ⟨∅, {y}, 0, fun _ _ _ h' _ ↦ h' y (Finset.mem_singleton_self y) h⟩

theorem level_mem (n : ℕ) (d : Option A) : level A B (Ioi n) ∈ filters bad d := by
  cases d with
  | none => exact ⟨∅, ∅, n + 1, fun _ _ _ h ↦ h⟩
  | some x => exact ⟨∅, ∅, n + 1, fun _ _ _ _ h ↦ h⟩

theorem pair_mem {ξ η : B} {x : A} (h : x ∈ bad ξ η) :
    (on A ξ ∩ on A η)ᶜ ∈ filters bad (some x) :=
  ⟨{(ξ, η)}, ∅, 0, fun _ h' _ _ _ ↦ h' (ξ, η) (Finset.mem_singleton_self _) h⟩

theorem disjoint_val (x : A) : Disjoint (val B x true) (val B x false) :=
  Set.disjoint_left.2 fun g (h1 : g.2.1 x = true) (h2 : g.2.1 x = false) ↦ by simp [h1] at h2

/-- The space is Hausdorff. -/
theorem t2Space_space : T2Space (Space bad) := by
  apply AddPoints.t2Space
  · rintro (_ | x) (_ | y) h
    · exact absurd rfl h
    · exact ⟨_, _, isOpen_val _ _, isOpen_val _ _, val_mem_none y, val_mem_self y,
        (disjoint_val y).symm⟩
    · exact ⟨_, _, isOpen_val _ _, isOpen_val _ _, val_mem_self x, val_mem_none x, disjoint_val x⟩
    · exact ⟨_, _, isOpen_val _ _, isOpen_val _ _, val_mem_self x,
        val_mem_ne fun h' ↦ h (h' ▸ rfl), disjoint_val x⟩
  · intro g d
    refine ⟨_, _, isOpen_level {g.2.2}, isOpen_level (Ioi g.2.2), rfl, level_mem _ d, ?_⟩
    refine Set.disjoint_left.2 fun g' h1 h2 ↦ ?_
    have h1' : g'.2.2 = g.2.2 := h1
    have h2' : g.2.2 < g'.2.2 := h2
    omega

/-- The closure of a neighbourhood of `∞` contains almost all other additional points. -/
theorem countable_notMem_closure (hbad : ∀ ξ η, (bad ξ η).Countable) {U : Set (Space bad)}
    (hU : IsOpen U) (h : AddPoints.new none ∈ U) :
    {x | AddPoints.new (some x) ∉ closure U}.Countable := by
  classical
  obtain ⟨F, P, n, hF⟩ := hU.2 none h
  have hc : ((P : Set A) ∪ ⋃ ξ ∈ F, ⋃ η ∈ F, bad ξ η).Countable :=
    P.countable_toSet.union (F.countable_toSet.biUnion fun ξ _ ↦
      F.countable_toSet.biUnion fun η _ ↦ hbad ξ η)
  refine hc.mono fun x hx ↦ ?_
  by_contra hx'
  rw [mem_union, not_or] at hx'
  obtain ⟨hxP, hxF⟩ := hx'
  apply hx
  refine AddPoints.new_mem_closure ?_
  rintro T ⟨E, P', n', hT⟩
  refine ⟨(fun ξ ↦ decide (ξ ∈ F), fun y ↦ decide (y = x), n + n'), hF _ ?_ ?_ ?_, hT _ ?_ ?_ ?_ ?_⟩
  · intro ξ hξ
    simpa using hξ
  · intro y hy
    simpa using fun h' : y = x ↦ hxP (h' ▸ hy)
  · simp
  · rintro ⟨ξ, η⟩ _ hbx ⟨h1, h2⟩
    exact hxF (mem_iUnion₂.2 ⟨ξ, by simpa using h1, mem_iUnion₂.2 ⟨η, by simpa using h2, hbx⟩⟩)
  · simp
  · intro y _ hy
    simpa using hy
  · simp

/-- The space is H-Lindelöf. -/
theorem isHLindelof_space (hbad : ∀ ξ η, (bad ξ η).Countable) :
    QagtPartQ2.IsHLindelof (Space bad) := by
  classical
  refine ⟨t2Space_space, fun 𝒰 hU hcov ↦ ?_⟩
  have hex (p : Space bad) : ∃ U ∈ 𝒰, p ∈ U := by
    have h : p ∈ ⋃₀ 𝒰 := hcov ▸ mem_univ p
    exact h
  choose f hf hpf using hex
  let W := f (.new none)
  have hcomp (n : ℕ) : IsCompact (AddPoints.old '' level A B {n} : Set (Space bad)) := by
    have : level A B {n} = univ ×ˢ (univ ×ˢ {n}) := by
      ext g
      simp [level]
    rw [this]
    exact (isCompact_univ.prod (isCompact_univ.prod isCompact_singleton)).image
      AddPoints.continuous_old
  choose t ht using fun n ↦ (hcomp n).elim_finite_subcover f
    (fun p ↦ hU _ (hf p)) fun p _ ↦ mem_iUnion.2 ⟨p, hpf p⟩
  let C : Set A := {x | AddPoints.new (some x) ∉ closure W}
  have hC : C.Countable := countable_notMem_closure hbad (hU _ (hf _)) (hpf _)
  refine ⟨(⋃ n, f '' (t n : Set (Space bad))) ∪ (fun x ↦ f (.new (some x))) '' C, {W}, ?_, ?_, ?_,
    ?_⟩
  · rintro _ (h | ⟨x, -, rfl⟩)
    · obtain ⟨n, p, -, rfl⟩ := mem_iUnion.1 h
      exact hf p
    · exact hf _
  · exact (countable_iUnion fun n ↦ (t n).countable_toSet.image f).union (hC.image _)
  · intro V hV
    rw [Finset.mem_singleton.1 hV]
    exact hf _
  · refine eq_univ_of_forall fun p ↦ ?_
    cases p with
    | old g =>
      obtain ⟨p, hp, hgp⟩ := mem_iUnion₂.1 (ht g.2.2 (mem_image_of_mem _ (show g ∈ level A B _ from
        rfl)))
      exact Or.inl ⟨f p, Or.inl (mem_iUnion.2 ⟨_, mem_image_of_mem f hp⟩), hgp⟩
    | new d =>
      cases d with
      | none => exact Or.inr (mem_iUnion₂.2 ⟨W, Finset.mem_singleton_self W,
          subset_closure (hpf _)⟩)
      | some x =>
        by_cases hx : x ∈ C
        · exact Or.inl ⟨_, Or.inr (mem_image_of_mem _ hx), hpf _⟩
        · exact Or.inr (mem_iUnion₂.2 ⟨W, Finset.mem_singleton_self W, not_not.1 hx⟩)

/-- An H-Lindelöf space need not have an assignment of convergent open ultrafilters which is
Lindelöf with respect to all open covers. -/
theorem op3394 : ¬ QagtPartQ2.BellaHLindelofSomeAssignmentLindelof := by
  intro H
  obtain ⟨A, B, bad, hA, hbad, hS⟩ := exists_badPairs
  obtain ⟨α, hα, hcov⟩ := H (Space bad) (isHLindelof_space hbad)
  have hinter {x : A} {U V : Set (Space bad)} (h1 : U ∈ α (.new (some x)))
      (h2 : V ∈ α (.new (some x))) : (U ∩ V).Nonempty :=
    ((hα _).1.1 _ ((hα _).1.2.2.1 U h1 V h2)).2
  have hnbhd {x : A} {T : Set (Ground A B)} (hT : IsOpen T) (h : T ∈ filters bad (some x)) :
      AddPoints.nbhd (filters bad) (some x) T ∈ α (.new (some x)) :=
    (hα _).2 _ (AddPoints.isOpen_nbhd hT h) (mem_insert _ _)
  have hdisj {x : A} {T : Set (Ground A B)} (hT : IsOpen T) (h : T ∈ filters bad (some x))
      {U : Set (Space bad)} (hU : U ∈ α (.new (some x))) (hx : .new (some x) ∉ U) :
      (T ∩ AddPoints.old ⁻¹' U).Nonempty := by
    obtain ⟨p, hp, hp'⟩ := hinter (hnbhd hT h) hU
    rcases hp with rfl | ⟨g, hg, rfl⟩
    · exact absurd hp' hx
    · exact ⟨g, hg, hp'⟩
  let O (ξ : B) : Set (Space bad) := AddPoints.nbhd (filters bad) none (on A ξ)
  have hO (ξ : B) : IsOpen (O ξ) := AddPoints.isOpen_nbhd (isOpen_on ξ) (on_mem ξ)
  obtain ⟨ξ, hξ⟩ := hS (fun x ↦ {ξ | O ξ ∈ α (.new (some x))}) (by
    intro x ξ hξ η hη hx
    have hop : IsOpen ((on A ξ ∩ on A η)ᶜ) := by
      have : IsClosed (on A ξ ∩ on A η) :=
        ((isClosed_discrete _).preimage (by fun_prop)).inter
          ((isClosed_discrete _).preimage (by fun_prop))
      exact this.isOpen_compl
    obtain ⟨g, hg, hg'⟩ := hdisj hop (pair_mem hx) ((hα _).1.2.2.1 _ hξ _ hη)
      (fun h ↦ by simpa using AddPoints.new_mem_nbhd.1 h.1)
    rw [preimage_inter, AddPoints.preimage_nbhd, AddPoints.preimage_nbhd] at hg'
    exact hg hg')
  let V (x : A) : Set (Space bad) := AddPoints.nbhd (filters bad) (some x) (val B x true)
  have hV (x : A) : IsOpen (V x) := AddPoints.isOpen_nbhd (isOpen_val x true) (val_mem_self x)
  let L (n : ℕ) : Set (Space bad) := AddPoints.old '' level A B {n}
  obtain ⟨𝒱, h𝒱, hc, hmeet⟩ := hcov ({O ξ} ∪ (range V ∪ range L)) (by
    rintro U (rfl | ⟨x, rfl⟩ | ⟨n, rfl⟩)
    · exact hO ξ
    · exact hV x
    · exact AddPoints.isOpen_image_old (isOpen_level _)) (by
    refine eq_univ_of_forall fun p ↦ ?_
    cases p with
    | old g => exact ⟨L g.2.2, Or.inr (Or.inr ⟨_, rfl⟩), mem_image_of_mem _ rfl⟩
    | new d =>
      cases d with
      | none => exact ⟨O ξ, Or.inl rfl, mem_insert _ _⟩
      | some x => exact ⟨V x, Or.inr (Or.inl ⟨x, rfl⟩), mem_insert _ _⟩)
  have hVmem (x : A) : V x ∈ 𝒱 := by
    obtain ⟨U, hU, hUx⟩ := hmeet (.new (some x))
    rcases h𝒱 hU with rfl | ⟨y, rfl⟩ | ⟨n, rfl⟩
    · exact absurd hUx (hξ x)
    · by_cases hxy : y = x
      · exact hxy ▸ hU
      · obtain ⟨g, hg, hg'⟩ := hdisj (isOpen_val y false) (val_mem_ne hxy) hUx
          (fun h ↦ hxy (by simpa using (AddPoints.new_mem_nbhd.1 h).symm))
        rw [AddPoints.preimage_nbhd] at hg'
        exact (Set.disjoint_left.1 (disjoint_val y) hg' hg).elim
    · obtain ⟨g, hg, g', hg', h⟩ := hdisj (isOpen_level (Ioi n)) (level_mem n _) hUx
        (by rintro ⟨g, -, h⟩; cases h)
      cases h
      have h1 : g.2.2 = n := hg'
      have h2 : n < g.2.2 := hg
      omega
  have hinj : Function.Injective V := by
    intro x y h
    have h1 : AddPoints.new (some x) ∈ V y := h ▸ mem_insert _ _
    simpa using AddPoints.new_mem_nbhd.1 h1
  have : Countable A := by
    have := hc.to_subtype
    exact Function.Injective.countable (f := fun x ↦ (⟨V x, hVmem x⟩ : 𝒱))
      fun x y h ↦ hinj (congrArg Subtype.val h)
  exact not_countable (α := A) this

end TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

end
