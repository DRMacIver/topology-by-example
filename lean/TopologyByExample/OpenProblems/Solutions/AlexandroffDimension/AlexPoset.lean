/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Dimensions of partial orders with the upper-set topology

A partial order carrying the topology whose open sets are its upper sets is an Alexandroff
`T₀`-space, and every Alexandroff `T₀`-space arises this way. This file computes, or bounds,
the classical dimensions of such spaces in terms of the order.

* `smallInd_le_of_rank`, `largeInd_le_of_rank`: a strictly monotone rank function into
  `{0, …, h}` gives `ind ≤ h` and `Ind ≤ h`.
* `not_smallInd_of_chain`: a strict chain of `k + 2` points gives `ind > k`. So `ind` is the
  height of the order.
* `largeInd_succ_of`: `Ind ≤ h + 1` as soon as the frontiers of the open neighbourhoods of
  nonempty closed sets have `Ind ≤ h`.
* `not_largeInd_of_config`: a configuration of minimal points `p 0, …, p (k + 1)` and points
  `q 1, …, q (k + 1)` with `p i ≤ q j` exactly when `i ≤ j` (and `p 0 ≤ q 1`) gives `Ind > k`.
* `coveringDimLe_of_cover`, `quasiCoveringDimLe_of_width`: upper bounds for the covering and
  the quasi covering dimensions, and `card_le_ncard_of_refines`: the counting argument behind
  all the lower bounds for covering-type dimensions.

Several of these facts are known: for instance, that `ind` of an Alexandroff `T₀`-space is the
height of its specialization order, and the description of the covering dimension of a finite
space through its minimal open sets, are recorded in the survey of Georgiou, Hattori, Megaritis
and Sereti (Questions and Answers in General Topology 42 (2024)) with references there. The
proofs here are the agents' own; they are not claimed as new and have not been checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- Open sets are the upper sets. -/
theorem isOpen_iff {s : Set α} : IsOpen s ↔ IsUpperSet s :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-- Closed sets are the lower sets. -/
theorem isClosed_iff {s : Set α} : IsClosed s ↔ IsLowerSet s :=
  Topology.IsUpperSet.isClosed_iff_isLower

/-- The frontier of an upper set `V` consists of the points outside `V` below a point of `V`. -/
theorem mem_frontier_iff {V : Set α} (hV : IsUpperSet V) {y : α} :
    y ∈ frontier V ↔ y ∉ V ∧ ∃ v ∈ V, y ≤ v := by
  rw [frontier, (isOpen_iff.2 hV).interior_eq, Topology.IsUpperSet.closure_eq_lowerClosure]
  simp only [mem_sdiff, SetLike.mem_coe, mem_lowerClosure]
  tauto

/-- A point of the frontier of an upper set `V` lies strictly below a point of `V`. -/
theorem lt_of_mem_frontier {V : Set α} (hV : IsUpperSet V) {y : α} (hy : y ∈ frontier V) :
    ∃ v ∈ V, y < v := by
  obtain ⟨hyV, v, hv, hyv⟩ := (mem_frontier_iff hV).1 hy
  exact ⟨v, hv, lt_of_le_of_ne hyv fun h => hyV (h ▸ hv)⟩

/-- A subspace of an upper-set space carries the upper-set topology of the induced order. -/
instance isUpperSet_subtype (S : Set α) : Topology.IsUpperSet S := by
  refine ⟨TopologicalSpace.ext (funext fun U => propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨W, hW, rfl⟩ a b hab ha
    exact isOpen_iff.1 hW hab ha
  · intro hU
    refine ⟨upperClosure (Subtype.val '' U), isOpen_iff.2 (upperClosure _).upper, ?_⟩
    ext x
    simp only [mem_preimage, SetLike.mem_coe, mem_upperClosure, mem_image]
    constructor
    · rintro ⟨_, ⟨u, hu, rfl⟩, hux⟩
      exact hU (show u ≤ x from hux) hu
    · intro hx
      exact ⟨x, ⟨x, hx, rfl⟩, le_rfl⟩

/-- An upper-set space is Alexandroff. -/
theorem isAlexandroffSpace {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] : IsAlexandroffSpace β := fun _ h𝒰 =>
  isOpen_iff.2 (isUpperSet_sInter fun U hU => isOpen_iff.1 (h𝒰 U hU))

/-- An upper-set space on a partial order is `T₀`. -/
instance t0Space : T0Space α :=
  (t0Space_iff_inseparable α).2 fun x y h => by
    rw [inseparable_iff_specializes_and, Topology.IsUpperSet.specializes_iff_le,
      Topology.IsUpperSet.specializes_iff_le] at h
    exact le_antisymm h.2 h.1

/-! ### The inductive dimensions -/

/-- A strictly monotone rank function with values `≤ h` gives `ind ≤ h`. -/
theorem smallInd_le_of_rank : ∀ (h : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (ρ : β → ℕ), StrictMono ρ → (∀ x, ρ x ≤ h) →
    SmallInductiveDimLe h β
  | 0, β, _, _, _, ρ, hρ, hle => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_iff.2 (IsUpperSet.Ici x), le_rfl,
      fun y hy => isOpen_iff.1 hU hy hx, ?_⟩
    refine eq_empty_of_forall_notMem fun y hy => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (IsUpperSet.Ici x) hy
    have := hρ hyv
    have := hle v
    omega
  | h + 1, β, _, _, _, ρ, hρ, hle => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_iff.2 (IsUpperSet.Ici x), le_rfl,
      fun y hy => isOpen_iff.1 hU hy hx, ?_⟩
    refine smallInd_le_of_rank h (fun y : frontier (Ici x) => ρ y)
      (fun a b hab => hρ hab) fun y => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (IsUpperSet.Ici x) y.property
    have := hρ hyv
    have := hle v
    omega

/-- A strictly monotone rank function with values `≤ h` gives `Ind ≤ h`. -/
theorem largeInd_le_of_rank : ∀ (h : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (ρ : β → ℕ), StrictMono ρ → (∀ x, ρ x ≤ h) →
    LargeInductiveDimLe h β
  | 0, β, _, _, _, ρ, hρ, hle => by
    intro F U _ hU hFU
    refine ⟨U, hU, hFU, le_rfl, eq_empty_of_forall_notMem fun y hy => ?_⟩
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (isOpen_iff.1 hU) hy
    have := hρ hyv
    have := hle v
    omega
  | h + 1, β, _, _, _, ρ, hρ, hle => by
    intro F U _ hU hFU
    refine ⟨U, hU, hFU, le_rfl, ?_⟩
    refine largeInd_le_of_rank h (fun y : frontier U => ρ y) (fun a b hab => hρ hab)
      fun y => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (isOpen_iff.1 hU) y.property
    have := hρ hyv
    have := hle v
    omega

/-- The empty space has `Ind ≤ h` for every `h`. -/
theorem largeInd_of_isEmpty : ∀ (h : ℕ) (X : Type*) [TopologicalSpace X] [IsEmpty X],
    LargeInductiveDimLe h X
  | 0, X, _, _ => by
    intro F U _ _ _
    exact ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, frontier_empty⟩
  | h + 1, X, _, _ => by
    intro F U _ _ _
    refine ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, ?_⟩
    have : IsEmpty (frontier (∅ : Set X)) := ⟨fun y => isEmptyElim y.val⟩
    exact largeInd_of_isEmpty h _

/-- `Ind ≤ h + 1` as soon as, for every nonempty closed `F` inside an open `U`, the frontier of
`U` has `Ind ≤ h`. -/
theorem largeInd_succ_of {X : Type*} [TopologicalSpace X] {h : ℕ}
    (H : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U → F.Nonempty →
      LargeInductiveDimLe h (frontier U)) :
    LargeInductiveDimLe (h + 1) X := by
  intro F U hF hU hFU
  rcases F.eq_empty_or_nonempty with rfl | hne
  · refine ⟨∅, isOpen_empty, empty_subset _, empty_subset _, ?_⟩
    have : IsEmpty (frontier (∅ : Set X)) := by rw [frontier_empty]; infer_instance
    exact largeInd_of_isEmpty h _
  · exact ⟨U, hU, hFU, le_rfl, H F U hF hU hFU hne⟩

/-- A strict chain of `k + 2` points gives `ind > k`. -/
theorem not_smallInd_of_chain : ∀ (k : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (c : Fin (k + 2) → β), StrictMono c → ¬ SmallInductiveDimLe k β
  | 0, β, _, _, _, c, hc, hind => by
    obtain ⟨V, hV, hxV, hVU, hfr⟩ :=
      hind (c 1) (Ici (c 1)) (isOpen_iff.2 (IsUpperSet.Ici _)) le_rfl
    have hVeq : V = Ici (c 1) := hVU.antisymm fun y hy => isOpen_iff.1 hV hy hxV
    have hlt : c 0 < c 1 := hc (by decide)
    have : c 0 ∈ frontier V := by
      rw [mem_frontier_iff (isOpen_iff.1 hV), hVeq]
      exact ⟨hlt.not_ge, c 1, le_rfl, hlt.le⟩
    simp [hfr] at this
  | k + 1, β, _, _, _, c, hc, hind => by
    obtain ⟨V, hV, hxV, hVU, hfr⟩ :=
      hind (c (Fin.last _)) (Ici (c (Fin.last _))) (isOpen_iff.2 (IsUpperSet.Ici _)) le_rfl
    have hVeq : V = Ici (c (Fin.last _)) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy hxV
    subst hVeq
    have hmem : ∀ i : Fin (k + 2), c i.castSucc ∈ frontier (Ici (c (Fin.last _))) := by
      intro i
      have hlt : c i.castSucc < c (Fin.last _) := hc (Fin.castSucc_lt_last i)
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      exact ⟨hlt.not_ge, _, le_rfl, hlt.le⟩
    exact not_smallInd_of_chain k (fun i => ⟨c i.castSucc, hmem i⟩)
      (fun i j hij => show c i.castSucc < c j.castSucc from hc (Fin.castSucc_lt_castSucc_iff.2 hij))
      hfr

/-- The configuration of `not_largeInd_of_config`: minimal points `p 0, …, p (k + 1)` and points
`q 1, …, q (k + 1)` with `p i ≤ q j` for `i ≤ j`, `p i ≰ q j` for `j < i`, and `q` monotone.
-/
structure IndConfig {β : Type} [PartialOrder β] (k : ℕ) (p q : ℕ → β) : Prop where
  min : ∀ i ≤ k + 1, ∀ a, a ≤ p i → a = p i
  inj : ∀ i ≤ k + 1, ∀ j ≤ k + 1, p i = p j → i = j
  le : ∀ i j, 1 ≤ j → j ≤ k + 1 → i ≤ j → p i ≤ q j
  not_le : ∀ i j, 1 ≤ j → j < i → i ≤ k + 1 → ¬ p i ≤ q j
  mono : ∀ j j', 1 ≤ j → j ≤ j' → j' ≤ k + 1 → q j ≤ q j'

/-- A configuration `IndConfig k p q` gives `Ind > k`: the closed point `p (k + 1)` and its
minimal neighbourhood leave no choice of partition, and the frontier contains the configuration
`IndConfig (k - 1)`. -/
theorem not_largeInd_of_config : ∀ (k : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (p q : ℕ → β), IndConfig k p q → ¬ LargeInductiveDimLe k β := by
  intro k
  induction k with
  | zero =>
    intro β _ _ _ p q hc hind
    have hF : IsClosed ({p 1} : Set β) :=
      isClosed_iff.2 fun a b hab ha => by
        rw [mem_singleton_iff] at ha ⊢
        exact hc.min 1 le_rfl b (ha ▸ hab)
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := hind {p 1} (Ici (p 1)) hF
      (isOpen_iff.2 (IsUpperSet.Ici _)) (by simp)
    have hVeq : V = Ici (p 1) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy (hFV rfl)
    subst hVeq
    have h0 : p 0 ∈ frontier (Ici (p 1)) := by
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      refine ⟨fun h => ?_, q 1, hc.le 1 1 le_rfl le_rfl le_rfl, hc.le 0 1 le_rfl le_rfl
        (by omega)⟩
      have := hc.inj 0 (by omega) 1 le_rfl (hc.min 0 (by omega) _ h).symm
      omega
    simp [hfr] at h0
  | succ k ih =>
    intro β _ _ _ p q hc hind
    have hF : IsClosed ({p (k + 2)} : Set β) :=
      isClosed_iff.2 fun a b hab ha => by
        rw [mem_singleton_iff] at ha ⊢
        exact hc.min (k + 2) le_rfl b (ha ▸ hab)
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := hind {p (k + 2)} (Ici (p (k + 2))) hF
      (isOpen_iff.2 (IsUpperSet.Ici _)) (by simp)
    have hVeq : V = Ici (p (k + 2)) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy (hFV rfl)
    subst hVeq
    have hpm : ∀ i ≤ k + 1, p i ∈ frontier (Ici (p (k + 2))) := by
      intro i hi
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      refine ⟨fun h => ?_, q (k + 2), hc.le _ _ (by omega) le_rfl le_rfl,
        hc.le _ _ (by omega) le_rfl (by omega)⟩
      have := hc.inj i (by omega) (k + 2) le_rfl (hc.min i (by omega) _ h).symm
      omega
    have hqm : ∀ j, 1 ≤ j → j ≤ k + 1 → q j ∈ frontier (Ici (p (k + 2))) := by
      intro j hj1 hj2
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      exact ⟨hc.not_le _ _ hj1 (by omega) le_rfl, q (k + 2), hc.le _ _ (by omega) le_rfl
        le_rfl, hc.mono j (k + 2) hj1 (by omega) le_rfl⟩
    let S := frontier (Ici (p (k + 2)))
    let p' : ℕ → S := fun i => if h : i ≤ k + 1 then ⟨p i, hpm i h⟩ else ⟨p 0, hpm 0 (by omega)⟩
    let q' : ℕ → S := fun j =>
      if h : 1 ≤ j ∧ j ≤ k + 1 then ⟨q j, hqm j h.1 h.2⟩ else ⟨p 0, hpm 0 (by omega)⟩
    have hp' : ∀ i ≤ k + 1, (p' i : β) = p i := fun i hi => by simp [p', hi]
    have hq' : ∀ j, 1 ≤ j → j ≤ k + 1 → (q' j : β) = q j := fun j h1 h2 => by
      simp [q', h1, h2]
    refine ih p' q' ⟨?_, ?_, ?_, ?_, ?_⟩ hfr
    · intro i hi a ha
      apply Subtype.ext
      rw [hp' i (by omega)]
      exact hc.min i (by omega) a (by simpa [hp' i (by omega)] using
        (show (a : β) ≤ p' i from ha))
    · intro i hi j hj h
      have := congrArg Subtype.val h
      rw [hp' i (by omega), hp' j (by omega)] at this
      exact hc.inj i (by omega) j (by omega) this
    · intro i j h1 h2 hij
      change (p' i : β) ≤ q' j
      rw [hp' i (by omega), hq' j h1 (by omega)]
      exact hc.le i j h1 (by omega) hij
    · intro i j h1 h2 h3 hle
      change (p' i : β) ≤ q' j at hle
      rw [hp' i (by omega), hq' j h1 (by omega)] at hle
      exact hc.not_le i j h1 h2 (by omega) hle
    · intro j j' h1 h2 h3
      change (q' j : β) ≤ q' j'
      rw [hq' j h1 (by omega), hq' j' (by omega) h3]
      exact hc.mono j j' h1 h2 (by omega)

/-! ### Covering-type dimensions -/

/-- The counting argument behind the lower bounds: if every member of a refinement `V` of upper
sets meets the points `a j` in a set contained in one member of `U`, each member of `U` contains
at most one `a j`, and every `a j` is covered, then a point above every `a j` lies in at least
`r` members of `V`. -/
theorem card_le_ncard_of_refines {β : Type*} [Preorder β] {r m r' : ℕ} (a : Fin r → β)
    (V : Fin m → Set β) (U : Fin r' → Set β) (hup : ∀ l, IsUpperSet (V l))
    (hVU : ∀ l, ∃ i, ∀ j, a j ∈ V l → a j ∈ U i)
    (hU : ∀ i j j', a j ∈ U i → a j' ∈ U i → j = j')
    (hcov : ∀ j, ∃ l, a j ∈ V l) (x : β) (hx : ∀ j, a j ≤ x) :
    r ≤ {l : Fin m | x ∈ V l}.ncard := by
  choose l hl using hcov
  have hinj : Function.Injective l := by
    intro j j' h
    obtain ⟨i, hi⟩ := hVU (l j)
    exact hU i j j' (hi j (hl j)) (hi j' (h ▸ hl j'))
  calc r = (range l).ncard := by rw [ncard_range_of_injective hinj, Nat.card_eq_fintype_card,
          Fintype.card_fin]
    _ ≤ _ := ncard_le_ncard (by rintro _ ⟨j, rfl⟩; exact hup _ (hx j) (hl j))

/-- Covering dimension `≤ n` from `n + 1` points whose upper closures cover the space. -/
theorem coveringDimLe_of_cover (n : ℕ) (a : Fin (n + 1) → α) (ha : ∀ x, ∃ j, a j ≤ x) :
    CoveringDimLe n α := by
  intro k U hU hcov
  have hmem : ∀ j, ∃ i, a j ∈ U i := fun j => by
    have : a j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa using this
  choose i hi using hmem
  refine ⟨n + 1, fun j => Ici (a j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun y hy => isOpen_iff.1 (hU _) hy (hi j)⟩, ?_, fun x => ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 (ha x)
  · calc _ ≤ (univ : Set (Fin (n + 1))).ncard := ncard_le_ncard (subset_univ _)
      _ = n + 1 := by simp

/-- Lower bound for the covering dimension: `r` distinct minimal points whose upper closures
cover the space, all below one point, force `r ≤ k + 1`. -/
theorem card_le_of_coveringDimLe {k : ℕ} (hk : CoveringDimLe k α) {r : ℕ} (a : Fin r → α)
    (hmin : ∀ j y, y ≤ a j → y = a j) (hinj : Function.Injective a) (hcov : ∀ x, ∃ j, a j ≤ x)
    (x : α) (hx : ∀ j, a j ≤ x) : r ≤ k + 1 := by
  obtain ⟨m, V, hV, hVcov, hord⟩ := hk r (fun j => Ici (a j))
    (fun j => isOpen_iff.2 (IsUpperSet.Ici _))
    (eq_univ_of_forall fun x => mem_iUnion.2 (hcov x))
  refine le_trans (card_le_ncard_of_refines a V (fun j => Ici (a j))
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_) (fun j => ?_) x hx)
    (hord x)
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · exact hinj ((hmin j _ hj).symm.trans (hmin j' _ hj'))
  · have : a j ∈ ⋃ l, V l := hVcov ▸ mem_univ _
    simpa using this

/-- Quasi covering dimension `≤ n` for a finite order of width `≤ n + 1`. -/
theorem quasiCoveringDimLe_of_width [Finite α] (n : ℕ)
    (hw : ∀ s : Finset α, IsAntichain (· ≤ ·) (s : Set α) → s.card ≤ n + 1) :
    QuasiCoveringDimLe n α := by
  intro r U hU _
  set W := ⋃ i, U i
  have hWup : IsUpperSet W := isUpperSet_iUnion fun i => isOpen_iff.1 (hU i)
  set M : Set α := {x | Minimal (· ∈ W) x}
  have hMfin : M.Finite := toFinite M
  set s := hMfin.toFinset
  have hs : s.card ≤ n + 1 := hw s (by simpa [s] using setOfPred_minimal_antichain (· ∈ W))
  let e := s.equivFin.symm
  have hmem : ∀ j, ∃ i, (e j : α) ∈ U i := fun j => by
    have : (e j : α) ∈ W := ((hMfin.mem_toFinset).1 (e j).property).prop
    simpa [W] using this
  choose i hi using hmem
  refine ⟨s.card, fun j => Ici (e j : α), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun y hy => isOpen_iff.1 (hU _) hy (hi j)⟩, ?_, fun x => ?_⟩
  · ext y
    simp only [mem_iUnion, mem_Ici]
    constructor
    · rintro ⟨j, hj⟩
      exact hWup hj ((hMfin.mem_toFinset).1 (e j).property).prop
    · intro hy
      obtain ⟨b, hby, hb⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ W) y hy
      refine ⟨e.symm ⟨b, (hMfin.mem_toFinset).2 hb⟩, ?_⟩
      simpa using hby
  · calc _ ≤ (univ : Set (Fin s.card)).ncard := ncard_le_ncard (subset_univ _)
      _ ≤ n + 1 := by simpa using hs

/-- Lower bound for the quasi covering dimension: an antichain of `r` points whose upper
closure is dense, all below one point, forces `r ≤ k + 1`. -/
theorem card_le_of_quasiCoveringDimLe {k : ℕ} (hk : QuasiCoveringDimLe k α) {r : ℕ}
    (a : Fin r → α) (hanti : ∀ i j, a i ≤ a j → i = j) (hdense : ∀ y, ∃ j z, a j ≤ z ∧ y ≤ z)
    (x : α) (hx : ∀ j, a j ≤ x) : r ≤ k + 1 := by
  have hD : Dense (⋃ j, Ici (a j)) := by
    rw [dense_iff_closure_eq, Topology.IsUpperSet.closure_eq_lowerClosure]
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨j, z, hjz, hyz⟩ := hdense y
    simp only [SetLike.mem_coe, mem_lowerClosure, mem_iUnion, mem_Ici]
    exact ⟨z, ⟨j, hjz⟩, hyz⟩
  obtain ⟨m, V, hV, hVeq, hord⟩ := hk r (fun j => Ici (a j))
    (fun j => isOpen_iff.2 (IsUpperSet.Ici _)) hD
  refine le_trans (card_le_ncard_of_refines a V (fun j => Ici (a j))
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_) (fun j => ?_) x hx)
    (hord x)
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · exact (hanti i j hj).symm.trans (hanti i j' hj')
  · have : a j ∈ ⋃ l, V l := hVeq ▸ mem_iUnion.2 ⟨j, le_rfl⟩
    simpa using this

end TopologyByExample.OpenProblems.Solutions.AlexPoset
