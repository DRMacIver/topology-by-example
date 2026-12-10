/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.SuccessorCardinalStages

/-!
# Hausdorff spaces of countable spread have at most `2 ^ 2 ^ ℵ₀` points

If `X` is a Hausdorff space in which every discrete subset is countable, then
`#X ≤ 2 ^ 2 ^ ℵ₀`. This is the countable case of the bound `|X| ≤ 2 ^ 2 ^ s(X)`.

## Proof

* **Covering lemma.** If every point `x` of a set `S` lies in an open set `U x`, there is a
  countable `C ⊆ S` with `S ⊆ closure C ∪ ⋃ y ∈ C, U y`. Otherwise one chooses, by recursion
  along `ω₁`, points `x_a ∈ S` outside the closure of the earlier points and outside the sets
  `U` of the earlier points. The set `U x_a \ closure {x_b : b < a}` isolates `x_a` among all
  chosen points, so they form an uncountable discrete set.
* **Small closures.** The closure of a countable set `D` has at most `2 ^ 2 ^ ℵ₀` points: a point
  is determined by the traces on `D` of its open neighbourhoods.
* **Small pseudobases.** Every point `x` is the intersection of at most `2 ^ 2 ^ ℵ₀` open sets:
  separate each `y ≠ x` from `x` by disjoint open sets `V y ∋ y` and `W y ∋ x`, apply the covering
  lemma to `{x}ᶜ` and the sets `V y`, and take the sets `W y` (`y ∈ C`) together with the
  complements of the points of `closure C`.
* **Closing off.** A set `H` of size at most `2 ^ 2 ^ ℵ₀` containing a given point is closed
  under countably many operations of arity `ℕ`, each producing at most `2 ^ 2 ^ ℵ₀` points
  (an `ω₁`-indexed union of stages). We close under closures of countable sets and under the
  choice of a point outside `closure D ∪ ⋃ₙ Gₙ` for countable `D ⊆ H` and members `Gₙ` of the
  pseudobases of points of `D`.
* **`H` is everything.** Given `p ∉ H`, pick for each `x ∈ H` a pseudobase member `G x ∌ p`.
  The covering lemma gives countable `C ⊆ H` with `H ⊆ closure C ∪ ⋃ y ∈ C, G y`; neither side
  contains `p`, so `H` contains a point outside the right-hand side, which is absurd.

## References

The bound `|X| ≤ 2 ^ 2 ^ s(X)` for Hausdorff spaces is due to A. Hajnal and I. Juhász,
*Discrete subspaces of topological spaces*, Indag. Math. 29 (1967) (not read here). The argument
above is a self-contained closing-off proof, outlined by an AI model (OpenAI's Codex, GPT-6.2
Astra) and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Cardinal Order Function

namespace TopologyByExample.CardinalFunctions.CountableSpread

universe u

section ClosingOff

variable {X : Type u}

/-- One closing-off step: add the point `x₀` and every `F s` with `s` valued in `P`. -/
def step (F : (ℕ → X) → Set X) (x₀ : X) (P : Set X) : Set X :=
  insert x₀ (P ∪ ⋃ s : ℕ → P, F fun n => (s n).val)

/-- The stages of the closing-off construction, indexed by the countable ordinals. -/
def stages (F : (ℕ → X) → Set X) (x₀ : X) :
    SuccessorStages.Stage.{u} ℵ₀ → Set X :=
  wellFounded_lt.fix fun a old => step F x₀ (⋃ b : Iio a, old b.val b.property)

/-- The recursive equation of the stages. -/
theorem stages_eq (F : (ℕ → X) → Set X) (x₀ : X) (a : SuccessorStages.Stage.{u} ℵ₀) :
    stages F x₀ a = step F x₀ (⋃ b : Iio a, stages F x₀ b.val) := by
  rw [stages, WellFounded.fix_eq]

/-- Closing off under operations of arity `ℕ`: if `μ ^ ℵ₀ = μ` and each `F s` has at most `μ`
points, some set of at most `μ` points containing `x₀` is closed under `F`. -/
theorem exists_closed_under {μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (hμω : μ ^ ℵ₀ = μ)
    (F : (ℕ → X) → Set X) (hF : ∀ s, #(F s) ≤ μ) (x₀ : X) :
    ∃ H : Set X, x₀ ∈ H ∧ #H ≤ μ ∧ ∀ s : ℕ → X, (∀ n, s n ∈ H) → F s ⊆ H := by
  have hstep : ∀ P : Set X, #P ≤ μ → #(step F x₀ P) ≤ μ := by
    intro P hP
    have harrow : #(ℕ → P) ≤ μ := by
      simp only [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
      rw [← hμω]
      exact power_le_power_right hP
    have hU : #(⋃ s : ℕ → P, F fun n => (s n).val) ≤ μ :=
      (mk_iUnion_le _).trans ((mul_le_mul' harrow (ciSup_le' fun s => hF _)).trans
        (mul_eq_self hμ).le)
    calc
      #(step F x₀ P) ≤ #(P ∪ ⋃ s : ℕ → P, F fun n => (s n).val : Set X) + 1 := mk_insert_le
      _ ≤ (#P + #(⋃ s : ℕ → P, F fun n => (s n).val)) + 1 := add_le_add (mk_union_le _ _) le_rfl
      _ ≤ (μ + μ) + 1 := add_le_add (add_le_add hP hU) le_rfl
      _ = μ := by rw [add_eq_self hμ, add_one_eq hμ]
  have hstages : ∀ a, #(stages F x₀ a) ≤ μ := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      rw [stages_eq]
      apply hstep
      calc
        #(⋃ b : Iio a, stages F x₀ b.val) ≤ #(Iio a) * ⨆ b : Iio a, #(stages F x₀ b.val) :=
          mk_iUnion_le _
        _ ≤ μ * μ := mul_le_mul' ((SuccessorStages.cardinal_Iio_le a).trans hμ)
          (ciSup_le' fun b => ih b.val b.property)
        _ = μ := mul_eq_self hμ
  have hω₁ : #(SuccessorStages.Stage.{u} ℵ₀) ≤ μ := by
    rw [SuccessorStages.cardinal_stage]
    refine succ_le_of_lt ((cantor ℵ₀).trans_le ?_)
    rw [← hμω]
    exact power_le_power_right (ofNat_le_aleph0.trans hμ)
  refine ⟨⋃ a, stages F x₀ a, ?_, ?_, ?_⟩
  · obtain ⟨a⟩ := SuccessorStages.nonempty_stage (le_refl (ℵ₀ : Cardinal.{u}))
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert _ _
  · exact (mk_iUnion_le _).trans ((mul_le_mul' hω₁ (ciSup_le' hstages)).trans
      (mul_eq_self hμ).le)
  · intro s hs
    choose g hg using fun n => mem_iUnion.1 (hs n)
    obtain ⟨a, ha⟩ := SuccessorStages.exists_strict_upper_bound
      (le_refl (ℵ₀ : Cardinal.{u})) (ι := ULift.{u} ℕ) (by simp) fun n => g n.down
    let t : ℕ → ⋃ b : Iio a, stages F x₀ b.val :=
      fun n => ⟨s n, mem_iUnion.2 ⟨⟨g n, ha ⟨n⟩⟩, hg n⟩⟩
    intro y hy
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert_of_mem _ (Or.inr (mem_iUnion.2 ⟨t, hy⟩))

end ClosingOff

variable {X : Type u} [TopologicalSpace X]

section Cover

variable (S : Set X) (U : X → Set X)

/-- The points of `S` neither in the closure of `P` nor in a set `U y` with `y ∈ P`. -/
def uncovered (P : Set X) : Set X := S \ (closure P ∪ ⋃ y ∈ P, U y)

/-- The `ω₁`-sequence choosing at each stage an uncovered point, when there is one. -/
def coverSeq [Nonempty X] : SuccessorStages.Stage.{u} ℵ₀ → X :=
  wellFounded_lt.fix fun a old =>
    Classical.epsilon (· ∈ uncovered S U (range fun b : Iio a => old b.val b.property))

/-- The recursive equation of `coverSeq`. -/
theorem coverSeq_eq [Nonempty X] (a : SuccessorStages.Stage.{u} ℵ₀) :
    coverSeq S U a = Classical.epsilon (· ∈ uncovered S U (coverSeq S U '' Iio a)) := by
  rw [coverSeq, WellFounded.fix_eq, image_eq_range]

end Cover

/-- **Covering lemma.** In a space whose discrete subsets are countable, if each point `x` of `S`
lies in an open set `U x`, then `S ⊆ closure C ∪ ⋃ y ∈ C, U y` for some countable `C ⊆ S`. -/
theorem exists_countable_cover (hs : ∀ D : Set X, IsDiscrete D → D.Countable)
    (S : Set X) (U : X → Set X) (hU : ∀ x ∈ S, IsOpen (U x) ∧ x ∈ U x) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C ∪ ⋃ y ∈ C, U y := by
  by_contra hcon
  have hne : ∀ C ⊆ S, C.Countable → (uncovered S U C).Nonempty := by
    intro C hCS hC
    by_contra h
    refine hcon ⟨C, hCS, hC, fun x hx => ?_⟩
    by_contra hx'
    exact h ⟨x, hx, hx'⟩
  obtain ⟨x₀, hx₀⟩ := hne ∅ (empty_subset _) countable_empty
  have : Nonempty X := ⟨x₀⟩
  set f := coverSeq S U with hf
  have hcount : ∀ a, (f '' Iio a).Countable := fun a =>
    (le_aleph0_iff_set_countable.1 (SuccessorStages.cardinal_Iio_le a)).image f
  have hmem : ∀ a, f a ∈ uncovered S U (f '' Iio a) := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      have hsub : f '' Iio a ⊆ S := by
        rintro _ ⟨b, hb, rfl⟩
        exact (ih b hb).1
      rw [hf, coverSeq_eq]
      exact Classical.epsilon_spec (hne _ hsub (hcount a))
  have hlt : ∀ a b, b < a → f b ≠ f a := by
    intro a b hba he
    exact (hmem a).2 (Or.inl (subset_closure ⟨b, hba, he⟩))
  have hinj : Injective f := by
    intro a b he
    rcases lt_trichotomy a b with h | h | h
    · exact absurd he (hlt b a h)
    · exact h
    · exact absurd he.symm (hlt a b h)
  have hdisc : IsDiscrete (range f) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨a, rfl⟩
    refine ⟨U (f a) \ closure (f '' Iio a), ((hU _ (hmem a).1).1).sdiff isClosed_closure, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_sdiff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hzU, hzc⟩, b, rfl⟩
      rcases lt_trichotomy b a with h | h | h
      · exact absurd (subset_closure (mem_image_of_mem f h)) hzc
      · rw [h]
      · exact absurd (mem_biUnion (mem_image_of_mem f h) hzU) fun h' => (hmem b).2 (Or.inr h')
    · rintro rfl
      exact ⟨⟨(hU _ (hmem a).1).2, (hmem a).2 ∘ Or.inl⟩, a, rfl⟩
  have hle : #(SuccessorStages.Stage.{u} ℵ₀) ≤ ℵ₀ := by
    rw [← mk_range_eq f hinj]
    exact le_aleph0_iff_set_countable.2 (hs _ hdisc)
  rw [SuccessorStages.cardinal_stage] at hle
  exact (lt_succ (ℵ₀ : Cardinal.{u})).not_ge hle

/-- In a Hausdorff space the closure of a countable set has at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_closure_le [T2Space X] {D : Set X} (hD : D.Countable) :
    #(closure D) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  let φ : closure D → Set (Set D) :=
    fun x => {A | ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V = A}
  have hφ : Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation (Subtype.coe_ne_coe.2 hne)
    have hmem : Subtype.val ⁻¹' V ∈ φ y := by
      rw [← hxy]
      exact ⟨V, hV, hxV, rfl⟩
    obtain ⟨V', hV', hyV', hpre⟩ := hmem
    obtain ⟨d, ⟨hdV', hdW⟩, hdD⟩ :=
      mem_closure_iff.1 y.property (V' ∩ W) (hV'.inter hW) ⟨hyV', hyW⟩
    have hdV : (⟨d, hdD⟩ : D) ∈ Subtype.val ⁻¹' V := hpre ▸ hdV'
    exact disjoint_left.1 hVW hdV hdW
  calc
    #(closure D) ≤ #(Set (Set D)) := mk_le_of_injective hφ
    _ = (2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ #D := by rw [mk_set, mk_set]
    _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := power_le_power_left two_ne_zero
      (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 hD))

/-- In a Hausdorff space whose discrete subsets are countable, every point `x` has a family of at
most `2 ^ 2 ^ ℵ₀` open neighbourhoods whose intersection is `{x}`. -/
theorem exists_pseudobase [T2Space X] (hs : ∀ D : Set X, IsDiscrete D → D.Countable) (x : X) :
    ∃ N : Set (Set X), #N ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ ∧ (∀ G ∈ N, IsOpen G ∧ x ∈ G) ∧
      ∀ z, z ≠ x → ∃ G ∈ N, z ∉ G := by
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  choose! V W hV hW hyV hxW hVW using fun (y : X) (hy : y ≠ x) => t2_separation hy
  obtain ⟨C, hCS, hC, hcov⟩ :=
    exists_countable_cover hs {x}ᶜ V fun y hy => ⟨hV y hy, hyV y hy⟩
  refine ⟨W '' C ∪ (fun p => ({p}ᶜ : Set X)) '' (closure C \ {x}), ?_, ?_, ?_⟩
  · calc
      _ ≤ #(W '' C) + #((fun p => ({p}ᶜ : Set X)) '' (closure C \ {x})) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ := add_le_add
          (mk_image_le.trans ((le_aleph0_iff_set_countable.2 hC).trans hμ))
          (mk_image_le.trans ((mk_le_mk_of_subset sdiff_subset).trans (mk_closure_le hC)))
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  · rintro G (⟨y, hy, rfl⟩ | ⟨p, ⟨-, hpx⟩, rfl⟩)
    · exact ⟨hW y (hCS hy), hxW y (hCS hy)⟩
    · exact ⟨isOpen_compl_singleton, fun h => hpx (mem_singleton_iff.2 h).symm⟩
  · intro z hz
    rcases hcov (show z ∈ ({x}ᶜ : Set X) from hz) with hz' | hz'
    · exact ⟨{z}ᶜ, Or.inr ⟨z, ⟨hz', hz⟩, rfl⟩, fun h => h rfl⟩
    · obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 hz'
      exact ⟨W y, Or.inl ⟨y, hy, rfl⟩, disjoint_left.1 (hVW y (hCS hy)) hzy⟩

/-- **Countable spread bound.** A Hausdorff space in which every discrete subset is countable has
at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_le_two_pow_two_pow_aleph0 [T2Space X]
    (hs : ∀ D : Set X, IsDiscrete D → D.Countable) : #X ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · simp
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  have hμω : ((2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ ℵ₀) ^ ℵ₀ = 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    rw [← power_mul, Cardinal.mul_eq_left ((cantor _).le) ((cantor _).le) aleph0_ne_zero]
  choose N hNcard hNopen hNsep using exists_pseudobase hs
  let out : (s : ℕ → X) → (∀ n, N (s n)) → X := fun s W =>
    if h : (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty then h.choose else x₀
  have hout : ∀ s W, (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty →
      out s W ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    intro s W h
    simp only [out, dite_eq_left h]
    exact h.choose_spec
  let F : (ℕ → X) → Set X := fun s => closure (range s) ∪ range (out s)
  have hF : ∀ s, #(F s) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    intro s
    have hpi : #(∀ n, N (s n)) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
      rw [mk_pi, ← hμω]
      calc
        prod (fun n => #(N (s n))) ≤ prod fun _ : ℕ => 2 ^ (2 : Cardinal) ^ ℵ₀ :=
          prod_le_prod _ _ fun n => hNcard (s n)
        _ = _ := by simp [prod_const]
    calc
      #(F s) ≤ #(closure (range s)) + #(range (out s)) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ :=
        add_le_add (mk_closure_le (countable_range s)) (mk_range_le.trans hpi)
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  obtain ⟨H, hx₀H, hHcard, hHF⟩ := exists_closed_under hμ hμω F hF x₀
  suffices hH : H = Set.univ by
    rw [← mk_univ, ← hH]
    exact hHcard
  refine eq_univ_of_forall fun p => ?_
  by_contra hp
  choose! G hGN hpG using fun x (hx : x ∈ H) => hNsep x p fun h => hp (h ▸ hx)
  obtain ⟨C, hCH, hC, hcov⟩ :=
    exists_countable_cover hs H G fun x hx => hNopen x _ (hGN x hx)
  obtain ⟨s, hs⟩ := (hC.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hsH : ∀ n, s n ∈ H := fun n => insert_subset hx₀H hCH (hs ▸ mem_range_self n)
  let W : ∀ n, N (s n) := fun n => ⟨G (s n), hGN _ (hsH n)⟩
  have hFH := hHF s hsH
  have hpout : p ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    rintro (h | h)
    · exact hp (hFH (Or.inl h))
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact hpG _ (hsH n) hn
  have hq := hout s W ⟨p, hpout⟩
  apply hq
  rcases hcov (hFH (Or.inr (mem_range_self W))) with h | h
  · exact Or.inl (closure_mono (hs ▸ subset_insert _ _) h)
  · obtain ⟨y, hy, hyG⟩ := mem_iUnion₂.1 h
    have hy' : y ∈ range s := hs ▸ mem_insert_of_mem x₀ hy
    obtain ⟨n, rfl⟩ := hy'
    exact Or.inr (mem_iUnion.2 ⟨n, hyG⟩)

end TopologyByExample.CardinalFunctions.CountableSpread
