/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Countable products of `w`-spaces

In Gruenhage's game at a point `p`, the point-picking player has no winning strategy if and only
if from every sequence of sets with `p` in their closures one can choose points converging to `p`
(P. L. Sharma). This selection property passes from the finite subproducts to a countable product
by thinning out one coordinate at a time and choosing diagonally. So a countable product all of
whose finite subproducts are `w`-spaces is a `w`-space, which refutes the existence statement
TBE-OP-2138.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SmallWProducts

open QagtPartQ2

/-- Points converging to `p` can be chosen from any sequence of sets with `p` in their closures. -/
def Star {X : Type} [TopologicalSpace X] (p : X) : Prop :=
  ∀ A : ℕ → Set X, (∀ n, p ∈ closure (A n)) →
    ∃ x : ℕ → X, (∀ n, x n ∈ A n) ∧ Tendsto x atTop (𝓝 p)

/-- The selection property for families indexed by a countably infinite type. -/
theorem Star.denumerable {X : Type} [TopologicalSpace X] {p : X} (h : Star p) {ι : Type}
    [Denumerable ι] (A : ι → Set X) (hA : ∀ i, p ∈ closure (A i)) :
    ∃ x : ι → X, (∀ i, x i ∈ A i) ∧ Tendsto x cofinite (𝓝 p) := by
  let e := Denumerable.eqv ι
  obtain ⟨x, hx, hp⟩ := h (fun n => A (e.symm n)) fun n => hA _
  refine ⟨fun i => x (e i), fun i => by simpa using hx (e i), ?_⟩
  rw [← Nat.cofinite_eq_atTop] at hp
  exact hp.comp e.injective.tendsto_cofinite

/-- In a `w`-space every point has the selection property. -/
theorem star_of_isGruenhageSmallWSpace {X : Type} [TopologicalSpace X]
    (h : IsGruenhageSmallWSpace X) (p : X) : Star p := by
  classical
  intro A hA
  by_contra hno
  refine h p ⟨fun n V => if h : (A n ∩ V (Fin.last n)).Nonempty then h.some else p,
    fun V hV => ?_⟩
  have key : ∀ n, (if h : (A n ∩ V n).Nonempty then h.some else p) ∈ A n ∩ V n := fun n => by
    have hne : (A n ∩ V n).Nonempty := by
      obtain ⟨y, hy, hyA⟩ := mem_closure_iff.1 (hA n) (V n) (hV n).1 (hV n).2
      exact ⟨y, hyA, hy⟩
    rw [dite_eq_left hne]
    exact hne.some_mem
  exact ⟨fun n => (key n).2, fun ht => hno ⟨_, fun n => (key n).1, ht⟩⟩

section Game

variable {X : Type} [TopologicalSpace X] (E : ℕ → (ℕ → Set X) → ℕ → Set X)

/-- The play reached at a node of the tree (nodes are read from the end of the list), continued by
the whole space. -/
private def pos : List ℕ → ℕ → Set X
  | [] => fun _ => univ
  | k :: s => Function.update (pos s) s.length (E s.length (pos s) k)

/-- The branch chosen by `k`. -/
private def branch (k : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => k (branch k n) :: branch k n

private theorem length_branch (k : List ℕ → ℕ) (n : ℕ) : (branch k n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [branch, ih]

omit [TopologicalSpace X] in
private theorem pos_branch (k : List ℕ → ℕ) (i m : ℕ) (h : i < m) :
    pos E (branch k m) i = pos E (branch k (i + 1)) i := by
  induction m, h using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [← ih]
    change Function.update _ _ _ i = _
    rw [Function.update_of_ne]
    rw [length_branch]
    omega

end Game

/-- The selection property defeats every strategy of the point-picking player. -/
theorem isGruenhageSmallWSpace_of_star {X : Type} [TopologicalSpace X] (h : ∀ p : X, Star p) :
    IsGruenhageSmallWSpace X := by
  rintro p ⟨τ, hτ⟩
  have step : ∀ (n : ℕ) (V : ℕ → Set X), ∃ U : ℕ → Set X, (∀ m, IsOpen (V m) ∧ p ∈ V m) →
      (∀ k, IsOpen (U k) ∧ p ∈ U k) ∧
      Tendsto (fun k => τ n fun i => Function.update V n (U k) i.val) atTop (𝓝 p) := by
    intro n V
    by_cases hV : ∀ m, IsOpen (V m) ∧ p ∈ V m
    · obtain ⟨x, hx, hxp⟩ := h p
        (fun _ => {y | ∃ U, (IsOpen U ∧ p ∈ U) ∧ (τ n fun i => Function.update V n U i.val) = y})
        (fun _ => mem_closure_iff.2 fun O hO hpO => by
          have hleg : ∀ m, IsOpen (Function.update V n O m) ∧ p ∈ Function.update V n O m := by
            intro m
            by_cases hm : m = n
            · subst hm
              simpa using ⟨hO, hpO⟩
            · simpa [Function.update_of_ne hm] using hV m
          have := (hτ _ hleg).1 n
          rw [Function.update_self] at this
          exact ⟨_, this, O, ⟨hO, hpO⟩, rfl⟩)
      choose U hU hUx using hx
      refine ⟨U, fun _ => ⟨hU, ?_⟩⟩
      simpa only [hUx] using hxp
    · exact ⟨fun _ => univ, fun h => absurd h hV⟩
  choose E hE using step
  have hleg : ∀ s m, IsOpen (pos E s m) ∧ p ∈ pos E s m := by
    intro s
    induction s with
    | nil => exact fun _ => ⟨isOpen_univ, mem_univ _⟩
    | cons k s ih =>
      intro m
      change IsOpen (Function.update (pos E s) s.length (E s.length (pos E s) k) m) ∧
        p ∈ Function.update (pos E s) s.length (E s.length (pos E s) k) m
      by_cases hm : m = s.length
      · subst hm
        rw [Function.update_self]
        exact (hE _ _ ih).1 k
      · rw [Function.update_of_ne hm]
        exact ih m
  let r : List ℕ → ℕ → X := fun s k => τ s.length fun i => pos E (k :: s) i.val
  have hr : ∀ s, Tendsto (r s) atTop (𝓝 p) := fun s => (hE s.length _ (hleg s)).2
  obtain ⟨x, hx, hxp⟩ := (h p).denumerable (fun s => range (r s)) fun s =>
    mem_closure_of_tendsto (hr s) (Eventually.of_forall fun k => mem_range_self k)
  choose k hk using hx
  have hb : Function.Injective (branch k) := fun m n hmn => by
    rw [← length_branch k m, hmn, length_branch]
  have hplay := hτ (fun n => pos E (branch k (n + 1)) n) fun n => hleg _ n
  refine hplay.2 ?_
  have hlim : Tendsto (fun n => x (branch k n)) atTop (𝓝 p) := by
    rw [← Nat.cofinite_eq_atTop]
    exact hxp.comp hb.tendsto_cofinite
  refine hlim.congr fun n => ?_
  rw [← hk]
  have gen : ∀ m, m = n → (τ m fun i => pos E (branch k (n + 1)) i.val) =
      τ n fun i => pos E (branch k (i.val + 1)) i.val := by
    rintro m rfl
    exact congrArg _ (funext fun i => pos_branch E k _ _ i.isLt)
  exact gen _ (length_branch k n)

section Product

variable {X : ℕ → Type} [∀ n, TopologicalSpace (X n)]

/-- A factor inherits the selection property from the corresponding subproduct with one factor. -/
theorem star_factor {p : ∀ n, X n} {i : ℕ}
    (h : Star (fun j : ({i} : Finset ℕ) => p j.val)) : Star (p i) := by
  intro A hA
  let j : ({i} : Finset ℕ) := ⟨i, Finset.mem_singleton_self i⟩
  obtain ⟨x, hx, hxp⟩ := h (fun n => (fun y => y j) ⁻¹' A n) fun n =>
    (isOpenMap_eval j).preimage_closure_subset_closure_preimage (hA n)
  exact ⟨fun n => x n j, hx, (tendsto_pi_nhds.1 hxp) j⟩

/-- Each column of `T` is infinite. -/
private def Large (T : Set (ℕ × ℕ)) : Prop := ∀ n, {k | (n, k) ∈ T}.Infinite

private theorem thin {Y : Type} [TopologicalSpace Y] {q : Y} (hq : Star q) {b : ℕ → ℕ → Y}
    (hb : ∀ n, Tendsto (b n) atTop (𝓝 q)) {T : Set (ℕ × ℕ)} (hT : Large T) :
    ∃ T' ⊆ T, Large T' ∧ ∀ W ∈ 𝓝 q, {r ∈ T' | b r.1 r.2 ∉ W}.Finite := by
  obtain ⟨x, hx, hxq⟩ := hq.denumerable
    (fun r : ℕ × ℕ => {y | ∃ k, ((r.1, k) ∈ T ∧ r.2 ≤ k) ∧ b r.1 k = y}) (by
      rintro ⟨n, m⟩
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨m', hm'⟩ := eventually_atTop.1 ((hb n).eventually hW)
      obtain ⟨k, hk, hk'⟩ := (hT n).exists_gt (max m m')
      exact ⟨b n k, hm' k ((le_max_right _ _).trans hk'.le), k,
        ⟨hk, (le_max_left _ _).trans hk'.le⟩, rfl⟩)
  choose k hk hkx using hx
  refine ⟨range fun r : ℕ × ℕ => (r.1, k r), ?_, ?_, ?_⟩
  · rintro _ ⟨r, rfl⟩
    exact (hk r).1
  · intro n
    refine infinite_of_not_bddAbove ?_
    rintro ⟨B, hB⟩
    have h1 : k (n, B + 1) ≤ B := hB ⟨(n, B + 1), rfl⟩
    have h2 := (hk (n, B + 1)).2
    dsimp only at h2
    omega
  · intro W hW
    have hfin : {r | x r ∉ W}.Finite := hxq.eventually hW
    refine (hfin.image fun r : ℕ × ℕ => (r.1, k r)).subset ?_
    rintro _ ⟨⟨r, rfl⟩, hr⟩
    refine ⟨r, ?_, rfl⟩
    rwa [mem_ofPred_eq, ← hkx r]

/-- The selection property passes from the finite subproducts to the countable product. -/
theorem star_pi {p : ∀ n, X n} (h : ∀ F : Finset ℕ, Star (fun j : F => p j.val)) : Star p := by
  classical
  intro A hA
  have hap : ∀ n, ∃ a : ℕ → ∀ i, X i, (∀ k, a k ∈ A n) ∧
      ∀ i < n, Tendsto (fun k => a k i) atTop (𝓝 (p i)) := by
    intro n
    let ρ : (∀ i, X i) → ∀ j : Finset.range n, X j.val := fun y j => y j.val
    have hρ : Continuous ρ := continuous_pi fun j => continuous_apply _
    obtain ⟨x, hx, hxp⟩ := h (Finset.range n) (fun _ => ρ '' A n) fun _ =>
      image_closure_subset_closure_image hρ ⟨p, hA n, rfl⟩
    choose a ha hax using hx
    refine ⟨a, ha, fun i hi => ?_⟩
    have := tendsto_pi_nhds.1 hxp ⟨i, Finset.mem_range.2 hi⟩
    simpa only [← hax] using this
  choose a haA ha using hap
  let b : ∀ i, ℕ → ℕ → X i := fun i n k => if i < n then a n k i else p i
  have hb : ∀ i n, Tendsto (b i n) atTop (𝓝 (p i)) := by
    intro i n
    by_cases hi : i < n
    · simpa only [b, ite_eq_left hi] using ha n i hi
    · simp only [b, ite_eq_right hi]
      exact tendsto_const_nhds
  have hstep : ∀ (i : ℕ) (T : {T // Large T}), ∃ T' : {T // Large T}, T'.val ⊆ T.val ∧
      ∀ W ∈ 𝓝 (p i), {r ∈ T'.val | b i r.1 r.2 ∉ W}.Finite := by
    intro i T
    obtain ⟨T', h1, h2, h3⟩ := thin (star_factor (h {i})) (hb i) T.property
    exact ⟨⟨T', h2⟩, h1, h3⟩
  choose S hS hSW using hstep
  let T : ℕ → {T // Large T} := fun n =>
    Nat.rec ⟨univ, fun _ => by simpa using infinite_univ⟩ (fun i T => S i T) n
  have hT : ∀ i j, i ≤ j → (T j).val ⊆ (T i).val := by
    intro i j hij
    induction hij with
    | refl => exact Subset.rfl
    | step _ ih => exact (hS _ _).trans ih
  have hdiag : ∀ n, ∃ k, (n, k) ∈ (T (n + 1)).val := fun n => ((T (n + 1)).property n).nonempty
  choose k hk using hdiag
  refine ⟨fun n => a n (k n), fun n => haA _ _, tendsto_pi_nhds.2 fun i => ?_⟩
  intro W hW
  have hfin := hSW i (T i) W hW
  have hfin' : {n | (n, k n) ∈ (T (i + 1)).val ∧ b i n (k n) ∉ W}.Finite :=
    Finite.of_finite_image (f := fun n => (n, k n))
      (hfin.subset (by rintro _ ⟨n, hn, rfl⟩; exact hn))
      fun m _ n _ hmn => congrArg Prod.fst hmn
  have hev : ∀ᶠ n in atTop, ¬ ((n, k n) ∈ (T (i + 1)).val ∧ b i n (k n) ∉ W) := by
    rw [← Nat.cofinite_eq_atTop]
    simpa [Filter.Eventually, mem_cofinite, compl_ofPred] using hfin'
  change ∀ᶠ n in atTop, a n (k n) i ∈ W
  filter_upwards [hev, eventually_gt_atTop i] with n hn hin
  have hmem : (n, k n) ∈ (T (i + 1)).val := hT (i + 1) (n + 1) (by omega) (hk n)
  have := not_not.1 fun hc => hn ⟨hmem, hc⟩
  simpa only [b, ite_eq_left hin] using this

end Product

/-- **TBE-OP-2138**, refuted: a countable product all of whose finite subproducts are `w`-spaces
is a `w`-space. -/
theorem op2138 : ¬ NyikosCountableProductWSpaceNotWSpace := by
  rintro ⟨X, _, -, hF, hX⟩
  exact hX (isGruenhageSmallWSpace_of_star fun p => star_pi fun F =>
    star_of_isGruenhageSmallWSpace (hF F) _)

end TopologyByExample.OpenProblems.Resolved.SmallWProducts
