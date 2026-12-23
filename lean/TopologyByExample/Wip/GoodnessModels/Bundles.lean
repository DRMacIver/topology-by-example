/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Internal
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Bundles in good submodels

A *task* is a triple `(i, (s, Y))` of a number, a finite set of natural numbers and a finite set of
patterns. Let `R` be a labelled set of tasks in a submodel `K`. We ask for tasks with the numbers
`0, …, n - 1` in the section of `R` at a label whose finite sets of natural numbers have the same
colour, for each colouring of the natural numbers with `m` colours.

By compactness finitely many tasks are enough for all colourings. The unions of the sets of patterns
of such finite sets of tasks form a labelled set in `K`. A finite set of tasks and a colouring
matter only below some number, so this labelled set is described by a bounded formula, and it is
extendable if `R` is. Hence a good submodel has the following property. If for each finite set `H`
of ordinals below its height the tasks can be chosen such that all patterns miss `H`, then they can
be chosen in the submodel, finitely many for all colourings, such that all patterns show a hit.

* `exists_finite_catch`: compactness;
* `Ample`: submodels which contain the sets that are needed;
* `bundles`, `bundles_mem`, `extendable_bundles`: the labelled set;
* `GoodAt.exists_catch`: the property of good submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

/-- For finitely many sets `E i` of points with finite supports, suppose that for each colouring
each `E i` has a point whose support has some colour, the same for all `i`. Then finitely many
points are enough for all colourings. -/
theorem exists_finite_catch {α : Type*} {supp : α → Set ℕ} {n m : ℕ} {E : ℕ → Set α}
    (hE : ∀ i, ∀ p ∈ E i, (supp p).Finite)
    (h : ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ p ∈ E i, ∀ x ∈ supp p, c x = e) :
    ∃ W : Set (ℕ × α), W.Finite ∧ (∀ q ∈ W, q.2 ∈ E q.1) ∧
      ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ p, (i, p) ∈ W ∧ ∀ x ∈ supp p, c x = e := by
  suffices h1 : ∃ W : Set (ℕ × α), W.Finite ∧ (∀ q ∈ W, q.2 ∈ E q.1) ∧
      ∀ c ∈ (univ : Set (ℕ → Fin m)), ∃ e, ∀ i < n, ∃ p, (i, p) ∈ W ∧ ∀ x ∈ supp p, c x = e by
    obtain ⟨W, h2, h3, h4⟩ := h1
    exact ⟨W, h2, h3, fun c ↦ h4 c (mem_univ c)⟩
  refine isCompact_univ.induction_on ⟨∅, by simp, by simp, by simp⟩
    (fun s t hst ⟨W, h1, h2, h3⟩ ↦ ⟨W, h1, h2, fun c hc ↦ h3 c (hst hc)⟩) ?_ ?_
  · rintro s t ⟨W, h1, h2, h3⟩ ⟨W', h1', h2', h3'⟩
    refine ⟨W ∪ W', h1.union h1', fun q hq ↦ hq.elim (h2 q) (h2' q), ?_⟩
    rintro c (hc | hc)
    · obtain ⟨e, he⟩ := h3 c hc
      exact ⟨e, fun i hi ↦ let ⟨p, hp, hx⟩ := he i hi; ⟨p, .inl hp, hx⟩⟩
    · obtain ⟨e, he⟩ := h3' c hc
      exact ⟨e, fun i hi ↦ let ⟨p, hp, hx⟩ := he i hi; ⟨p, .inr hp, hx⟩⟩
  · intro c _
    obtain ⟨e, he⟩ := h c
    choose p hpE hp using fun i : Fin n ↦ he i i.isLt
    have hS : (⋃ i, supp (p i)).Finite := finite_iUnion fun i ↦ hE i _ (hpE i)
    refine ⟨{d | ∀ x ∈ ⋃ i, supp (p i), d x = c x}, mem_nhdsWithin_of_mem_nhds ?_,
      range fun i : Fin n ↦ ((i : ℕ), p i), finite_range _, ?_, fun d hd ↦ ⟨e, fun i hi ↦
        ⟨p ⟨i, hi⟩, ⟨⟨i, hi⟩, rfl⟩, fun x hx ↦ (hd x (mem_iUnion.mpr ⟨_, hx⟩)).trans
          (hp ⟨i, hi⟩ x hx)⟩⟩⟩
    · have h3 : {d : ℕ → Fin m | ∀ x ∈ ⋃ i, supp (p i), d x = c x} =
          ⋂ x ∈ ⋃ i, supp (p i), {d | d x = c x} := by
        ext d
        simp
      rw [h3, Filter.biInter_mem hS]
      intro x _
      have h3 : Continuous fun d : ℕ → Fin m ↦ d x := continuous_apply x
      have h4 : IsOpen {d : ℕ → Fin m | d x = c x} :=
        (isOpen_discrete ({c x} : Set (Fin m))).preimage h3
      exact h4.mem_nhds rfl
    · rintro _ ⟨i, rfl⟩
      exact hpE i

/-! ### The labelled set of bundles -/

/-- The tasks. -/
def tasks (O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (fins ZFSet.omega) (fins (patterns O)))

/-- The triples `((u, i), σ)` such that `σ` is an initial part of the label with number `i` which is
combined in a label with the initial part `u`. -/
def columns : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ (l i j : ℕ) (a b : ZFSet.{u}), x = ZFSet.pair (ZFSet.pair
    (ZFSet.pair (zfNat l) a) (zfNat i)) (ZFSet.pair (zfNat j) b) ∧ b ⊆ zfNat j ∧
      ∀ x < j, Nat.pair i x < l ∧ (zfNat x ∈ b ↔ zfNat (Nat.pair i x) ∈ a))
    (ZFSet.prod (ZFSet.prod stemSet ZFSet.omega) stemSet)

/-- The sets which are needed for bundles of patterns belong to `K`. -/
structure Ample (O K : ZFSet.{u}) : Prop extends Rich O K where
  /-- The finite sets of natural numbers. -/
  numbers : GoodnessModels.fins ZFSet.omega ∈ K
  /-- The finite sets of tasks. -/
  tasks : GoodnessModels.fins (tasks O) ∈ K
  /-- The finite sets of pairs of natural numbers. -/
  colourings : GoodnessModels.fins (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ K
  /-- The relation between combined labels and their columns. -/
  columns : columns ∈ K

/-- The finite set `W` of tasks in the section of `R` at the initial part `u` has the union `Y` of
sets of patterns, and for each colouring, given by a finite relation in `C`, of the numbers below
the length of `u` it contains tasks for all numbers in `n` with the same colour in `m`. The sets
`ω`, `f` and `F` bound the quantifiers. -/
def IsBundle (R n m ω f F C u Y W : ZFSet.{u}) : Prop :=
  (∀ q ∈ W, ZFSet.pair u q ∈ R) ∧
  (∀ y ∈ Y, ∃ q ∈ W, ∃ i ∈ ω, ∃ s ∈ f, ∃ Y' ∈ F, q = ZFSet.pair i (ZFSet.pair s Y') ∧ y ∈ Y') ∧
  (∀ q ∈ W, ∀ i ∈ ω, ∀ s ∈ f, ∀ Y' ∈ F, q = ZFSet.pair i (ZFSet.pair s Y') → Y' ⊆ Y) ∧
  ∃ l ∈ ω, ∃ a ∈ f, u = ZFSet.pair l a ∧
    ∀ c ∈ C, (∀ x ∈ l, ∃ e ∈ m, ZFSet.pair x e ∈ c) →
      ∃ e ∈ m, ∀ i ∈ n, ∃ q ∈ W, ∃ s ∈ f, ∃ Y' ∈ F, q = ZFSet.pair i (ZFSet.pair s Y') ∧
        ∀ x ∈ s, ZFSet.pair x e ∈ c

/-- The labelled set of the unions of the sets of patterns in bundles. -/
def bundles (O R : ZFSet.{u}) (n m : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ u ∈ stemSet, ∃ Y ∈ fins (patterns O), x = ZFSet.pair u Y ∧
    ∃ W ∈ fins (tasks O), IsBundle R (zfNat n) (zfNat m) ZFSet.omega (fins ZFSet.omega)
      (fins (patterns O)) (fins (ZFSet.prod ZFSet.omega ZFSet.omega)) u Y W) (items O)

variable {O K R z θ e h i s u x y H Y W q : ZFSet.{u}} {Z : Set ZFSet.{u}} {n m : ℕ}

theorem mem_bundles : ZFSet.pair u Y ∈ bundles O R n m ↔ ZFSet.pair u Y ∈ items O ∧
    ∃ W ∈ fins (tasks O), IsBundle R (zfNat n) (zfNat m) ZFSet.omega (fins ZFSet.omega)
      (fins (patterns O)) (fins (ZFSet.prod ZFSet.omega ZFSet.omega)) u Y W := by
  rw [bundles, ZFSet.mem_sep]
  refine and_congr_right fun h1 ↦ ⟨?_, fun h2 ↦ ?_⟩
  · rintro ⟨u', -, Y', -, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h3
  · obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp h1
    exact ⟨u, h3, Y, h4, rfl, h2⟩

theorem mem_tasks : ZFSet.pair i (ZFSet.pair s Y) ∈ tasks O ↔
    i ∈ ZFSet.omega ∧ s ∈ fins ZFSet.omega ∧ Y ∈ fins (patterns O) := by
  rw [tasks, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]

/-- A finite set of tasks. -/
theorem exists_fins {A : ZFSet.{u}} {S : Set ZFSet.{u}} (hS : S.Finite) (hA : ∀ x ∈ S, x ∈ A) :
    ∃ F ∈ fins A, ∀ x, x ∈ F ↔ x ∈ S := by
  have h1 (x : ZFSet.{u}) : x ∈ ZFSet.sep (· ∈ S) A ↔ x ∈ S :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp (hA x))
  exact ⟨_, mem_fins.mpr ⟨ZFSet.sep_subset, hS.subset fun x hx ↦ (h1 x).mp hx⟩, h1⟩

/-- A finite set of tasks has a finite union of sets of patterns. -/
theorem exists_union (hW : W ∈ fins (tasks O)) : ∃ Y ∈ fins (patterns O), ∀ y, y ∈ Y ↔
    ∃ i s Y', ZFSet.pair i (ZFSet.pair s Y') ∈ W ∧ y ∈ Y' := by
  obtain ⟨h1, h2⟩ := mem_fins.mp hW
  refine exists_fins (S := {y | ∃ i s Y', ZFSet.pair i (ZFSet.pair s Y') ∈ W ∧ y ∈ Y'}) ?_ ?_
  · refine (h2.biUnion (t := fun q ↦ {y | ∃ i s Y', q = ZFSet.pair i (ZFSet.pair s Y') ∧ y ∈ Y'})
      fun q hq ↦ ?_).subset ?_
    · obtain ⟨i, -, q', hq', rfl⟩ := ZFSet.mem_prod.mp (h1 hq)
      obtain ⟨s, -, Y, hY, rfl⟩ := ZFSet.mem_prod.mp hq'
      refine (mem_fins.mp hY).2.subset ?_
      rintro y ⟨i', s', Y', h3, h4⟩
      obtain ⟨-, h5⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h5
      exact h4
    · rintro y ⟨i, s, Y', h3, h4⟩
      exact mem_biUnion (x := ZFSet.pair i (ZFSet.pair s Y')) h3 ⟨i, s, Y', rfl, h4⟩
  · rintro y ⟨i, s, Y', h3, h4⟩
    exact (mem_fins.mp (mem_tasks.mp (h1 h3)).2.2).1 h4

/-- The condition for a bundle, without bounds for the quantifiers. -/
theorem isBundle_iff (hW : W ∈ fins (tasks O)) : IsBundle R (zfNat n) (zfNat m) ZFSet.omega
      (fins ZFSet.omega) (fins (patterns O)) (fins (ZFSet.prod ZFSet.omega ZFSet.omega)) u Y W ↔
    (∀ q ∈ W, ZFSet.pair u q ∈ R) ∧
    (∀ y, y ∈ Y ↔ ∃ i s Y', ZFSet.pair i (ZFSet.pair s Y') ∈ W ∧ y ∈ Y') ∧
    ∃ l ∈ ZFSet.omega, ∃ a ∈ fins ZFSet.omega, u = ZFSet.pair l a ∧
      ∀ c ∈ fins (ZFSet.prod ZFSet.omega ZFSet.omega),
        (∀ x ∈ l, ∃ e ∈ zfNat m, ZFSet.pair x e ∈ c) →
          ∃ e ∈ zfNat m, ∀ i ∈ zfNat n, ∃ s Y', ZFSet.pair i (ZFSet.pair s Y') ∈ W ∧
            ∀ x ∈ s, ZFSet.pair x e ∈ c := by
  have hWT := (mem_fins.mp hW).1
  constructor
  · rintro ⟨h1, h2, h3, l, hl, a, ha, h4, h5⟩
    refine ⟨h1, fun y ↦ ⟨fun hy ↦ ?_, ?_⟩, l, hl, a, ha, h4, fun c hc hcl ↦ ?_⟩
    · obtain ⟨q, hq, i, -, s, -, Y', -, rfl, hy⟩ := h2 y hy
      exact ⟨i, s, Y', hq, hy⟩
    · rintro ⟨i, s, Y', hq, hy⟩
      obtain ⟨h6, h7, h8⟩ := mem_tasks.mp (hWT hq)
      exact h3 _ hq i h6 s h7 Y' h8 rfl hy
    · obtain ⟨e, he, h6⟩ := h5 c hc hcl
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨q, hq, s, -, Y', -, rfl, h7⟩ := h6 i hi
      exact ⟨s, Y', hq, h7⟩
  · rintro ⟨h1, h2, l, hl, a, ha, h4, h5⟩
    refine ⟨h1, fun y hy ↦ ?_, ?_, l, hl, a, ha, h4, fun c hc hcl ↦ ?_⟩
    · obtain ⟨i, s, Y', hq, hy⟩ := (h2 y).mp hy
      obtain ⟨h6, h7, h8⟩ := mem_tasks.mp (hWT hq)
      exact ⟨_, hq, i, h6, s, h7, Y', h8, rfl, hy⟩
    · rintro _ hq i - s - Y' - rfl y hy
      exact (h2 y).mpr ⟨i, s, Y', hq, hy⟩
    · obtain ⟨e, he, h6⟩ := h5 c hc hcl
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨s, Y', hq, h7⟩ := h6 i hi
      obtain ⟨-, h8, h9⟩ := mem_tasks.mp (hWT hq)
      exact ⟨_, hq, s, h8, Y', h9, rfl, h7⟩

/-- The labelled set of bundles belongs to each submodel which contains the tasks. -/
theorem bundles_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hK : Model N θ K) (hW : Ample O K)
    (hR : R ∈ K) : bundles O R n m ∈ K := by
  have hω := hK.omega_mem hR
  have hωK := hK.countable_subset hω isCountableIn_omega
  refine hK.sep hW.items (R := fun ρ ↦ ∃ u ∈ ρ 1, ∃ Y ∈ ρ 2, ρ 0 = ZFSet.pair u Y ∧ ∃ W ∈ ρ 3,
      IsBundle (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 2) (ρ 9) u Y W)
    (by unfold IsBundle; bounded)
    [stemSet, fins (patterns O), fins (tasks O), R, zfNat n, zfNat m, ZFSet.omega, fins ZFSet.omega,
      fins (ZFSet.prod ZFSet.omega ZFSet.omega)]
    (by simp [hW.stems, hW.sets, hW.tasks, hR, hωK (zfNat_mem_omega _), hω, hW.numbers,
      hW.colourings]) fun _ _ ↦ Iff.rfl

/-- **The labelled set of bundles is extendable**, with the same initial parts of labels. -/
theorem extendable_bundles (hRT : ∀ u q, ZFSet.pair u q ∈ R → q ∈ tasks O)
    (hgrow : ∀ u i s Y, ZFSet.pair u (ZFSet.pair i (ZFSet.pair s Y)) ∈ R → ∀ H ∈ fins O,
      ∃ Y', ZFSet.pair u (ZFSet.pair i (ZFSet.pair s Y')) ∈ R ∧ ∀ y' ∈ Y', ∃ y ∈ Y,
        Grows O H y' y) : Extendable O (bundles O R n m) := by
  refine ⟨ZFSet.sep_subset, fun u Y hY H hH ↦ ?_⟩
  obtain ⟨hi, W, hW, hB⟩ := mem_bundles.mp hY
  obtain ⟨h1, h2, l, hl, a, ha, h3, h4⟩ := (isBundle_iff hW).mp hB
  obtain ⟨hWT, hWf⟩ := mem_fins.mp hW
  have h5 (q : {q // q ∈ W}) : ∃ q', ZFSet.pair u q' ∈ R ∧ ∃ i s Y Y',
      q.val = ZFSet.pair i (ZFSet.pair s Y) ∧ q' = ZFSet.pair i (ZFSet.pair s Y') ∧
        ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y := by
    obtain ⟨q, hq⟩ := q
    obtain ⟨i, -, q', hq', rfl⟩ := ZFSet.mem_prod.mp (hWT hq)
    obtain ⟨s, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp hq'
    obtain ⟨Y', h5, h6⟩ := hgrow u i s Y (h1 _ hq) H hH
    exact ⟨_, h5, i, s, Y, Y', rfl, rfl, h6⟩
  choose g hgR hg using h5
  have : Finite {q // q ∈ W} := hWf.to_subtype
  obtain ⟨W', hW', hWm⟩ := exists_fins (A := tasks O) (finite_range g) (by
    rintro _ ⟨q, rfl⟩
    exact hRT u _ (hgR q))
  obtain ⟨Y', hY', hYm⟩ := exists_union hW'
  refine ⟨Y', mem_bundles.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hi).1, hY'⟩, W',
    hW', (isBundle_iff hW').mpr ⟨fun q hq ↦ ?_, hYm, l, hl, a, ha, h3, fun c hc hcl ↦ ?_⟩⟩,
      fun y' hy' ↦ ?_⟩
  · obtain ⟨q, rfl⟩ := (hWm q).mp hq
    exact hgR q
  · obtain ⟨e, he, h5⟩ := h4 c hc hcl
    refine ⟨e, he, fun i hi ↦ ?_⟩
    obtain ⟨s, Y₀, hq, h6⟩ := h5 i hi
    obtain ⟨i', s', Y₁, Y₂, h7, h8, -⟩ := hg ⟨_, hq⟩
    obtain ⟨rfl, h9⟩ := ZFSet.pair_inj.mp h7
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h9
    exact ⟨s, Y₂, (hWm _).mpr ⟨_, h8⟩, h6⟩
  · obtain ⟨i, s, Y₂, hq, hy⟩ := (hYm y').mp hy'
    obtain ⟨q, hq⟩ := (hWm _).mp hq
    obtain ⟨i', s', Y₁, Y₃, h7, h8, h9⟩ := hg q
    obtain ⟨-, h10⟩ := ZFSet.pair_inj.mp (hq.symm.trans h8)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h10
    obtain ⟨y, hy, h11⟩ := h9 y' hy
    exact ⟨y, (h2 y).mpr ⟨i', s', Y₁, h7 ▸ q.property, hy⟩, h11⟩

/-! ### Bundles of hit patterns -/

/-- The labelled set `R` belongs to longer initial parts of a label with each element. -/
def Upward (R : ZFSet.{u}) : Prop :=
  ∀ (z q : ZFSet.{u}) (k l : ℕ), k ≤ l → ZFSet.pair (ZFSet.pair (zfNat k) (z ∩ zfNat k)) q ∈ R →
    ZFSet.pair (ZFSet.pair (zfNat l) (z ∩ zfNat l)) q ∈ R

/-- Finitely many elements of a section are seen from one initial part. -/
theorem Upward.exists_stem (hR : Upward R) {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : S ⊆ zsect R z) :
    ∃ k, ∀ l ≥ k, ∀ q ∈ S, ZFSet.pair (ZFSet.pair (zfNat l) (z ∩ zfNat l)) q ∈ R := by
  choose! k hk using h
  obtain ⟨b, hb⟩ := (hS.image k).bddAbove
  exact ⟨b, fun l hl q hq ↦ hR z q _ l ((hb ⟨q, hq, rfl⟩).trans hl) (hk hq)⟩

theorem finite_nat (hs : s ∈ fins ZFSet.omega) : {j : ℕ | zfNat j ∈ s}.Finite :=
  (mem_fins.mp hs).2.preimage zfNat_injective.injOn

/-- **Bundles in good submodels.** Let `R` be a labelled set of tasks in the good submodel `K`, such
that the patterns can be extended. Suppose that for each finite set `H` of ordinals below the height
and for each colouring there are tasks in the section, with the numbers below `n` and the same
colour, whose patterns miss `H`. Then the submodel contains finitely many tasks in the section which
are enough for all colourings, such that all patterns show a hit. -/
theorem GoodAt.exists_catch {N : Set ZFSet.{u}} [TransitiveModel N] (hK : Model N θ K)
    (hW : Ample O K) (hgood : GoodAt K Z O e h (Model.height N K)) (hz : z ∈ Z) (hR : R ∈ K)
    (hRT : ∀ u q, ZFSet.pair u q ∈ R → q ∈ tasks O) (hup : Upward R)
    (hgrow : ∀ u i s Y, ZFSet.pair u (ZFSet.pair i (ZFSet.pair s Y)) ∈ R → ∀ H ∈ fins O,
      ∃ Y', ZFSet.pair u (ZFSet.pair i (ZFSet.pair s Y')) ∈ R ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y)
    (hc : ∀ H ∈ fins (Model.height N K), ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ s Y,
      ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∈ zsect R z ∧ (∀ y ∈ Y, Misses O H y) ∧
        ∀ j, zfNat j ∈ s → c j = e) :
    ∃ W ∈ K, W ⊆ K ∧ {q | q ∈ W}.Finite ∧ (∀ q ∈ W, q ∈ zsect R z) ∧
      (∀ i s Y, ZFSet.pair i (ZFSet.pair s Y) ∈ W → ∀ y ∈ Y, Shows O e h (Model.height N K) y) ∧
      ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ s Y, ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∈ W ∧
        ∀ j, zfNat j ∈ s → c j = e := by
  classical
  have hBK := bundles_mem (n := n) (m := m) hK hW hR
  have hBe := extendable_bundles (n := n) (m := m) hRT hgrow
  have hsT {i s Y : ZFSet.{u}} (h : ZFSet.pair i (ZFSet.pair s Y) ∈ zsect R z) :
      s ∈ fins ZFSet.omega ∧ Y ∈ fins (patterns O) := by
    obtain ⟨k, hk⟩ := h
    exact (mem_tasks.mp (hRT _ _ hk)).2
  obtain ⟨Y, hYK, hY, hhit⟩ := hgood.exists_shows hK hW.toRich hBK hBe hz fun H hH ↦ by
    -- finitely many tasks for all colourings
    obtain ⟨W₀, h1, h2, h3⟩ := exists_finite_catch (n := n) (m := m)
      (supp := fun p : ZFSet.{u} × ZFSet.{u} ↦ {j | zfNat j ∈ p.1})
      (E := fun i ↦ {p | ZFSet.pair (zfNat i) (ZFSet.pair p.1 p.2) ∈ zsect R z ∧
        ∀ y ∈ p.2, Misses O H y}) (fun i p hp ↦ finite_nat (hsT hp.1).1) fun c ↦ by
          obtain ⟨e, he⟩ := hc H hH c
          refine ⟨e, fun i hi ↦ ?_⟩
          obtain ⟨s, Y, h1, h2, h3⟩ := he i hi
          exact ⟨(s, Y), ⟨h1, h2⟩, h3⟩
    let g (q : ℕ × (ZFSet.{u} × ZFSet.{u})) : ZFSet.{u} :=
      ZFSet.pair (zfNat q.1) (ZFSet.pair q.2.1 q.2.2)
    have hgR : g '' W₀ ⊆ zsect R z := by
      rintro _ ⟨q, hq, rfl⟩
      exact (h2 q hq).1
    obtain ⟨k, hk⟩ := hup.exists_stem (h1.image g) hgR
    obtain ⟨b, hb⟩ := (h1.biUnion fun q hq ↦ finite_nat (hsT (h2 q hq).1).1).bddAbove
    obtain ⟨W, hWT, hWm⟩ := exists_fins (A := tasks O) (h1.image g) fun q hq ↦
      hRT _ _ (hk k le_rfl q hq)
    obtain ⟨Y, hY, hYm⟩ := exists_union hWT
    let l := max k (b + 1)
    have hst : ZFSet.pair (zfNat l) (z ∩ zfNat l) ∈ stemSet :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, mem_fins.mpr ⟨fun x hx ↦ zfNat_subset_omega l
        (ZFSet.mem_inter.mp hx).2, (finite_zfNat l).subset fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩
    refine ⟨Y, ⟨l, mem_bundles.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hst, hY⟩, W, hWT,
      (isBundle_iff hWT).mpr ⟨fun q hq ↦ hk l (le_max_left _ _) q ((hWm q).mp hq), hYm, _,
        (ZFSet.pair_mem_prod.mp hst).1, _, (ZFSet.pair_mem_prod.mp hst).2, rfl, fun c _ hcl ↦ ?_⟩⟩⟩,
          fun y hy ↦ ?_⟩
    · have h4 (j : ℕ) (hj : j < l) : ∃ e : Fin m, ZFSet.pair (zfNat j) (zfNat e) ∈ c := by
        obtain ⟨e, he, h5⟩ := hcl _ (zfNat_mem_iff.mpr hj)
        obtain ⟨e, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega m he)
        exact ⟨⟨e, zfNat_mem_iff.mp he⟩, h5⟩
      obtain ⟨e₀, -⟩ := h4 b (lt_of_lt_of_le (Nat.lt_succ_self b) (le_max_right _ _))
      obtain ⟨e, he⟩ := h3 fun j ↦ if hj : j < l then (h4 j hj).choose else e₀
      refine ⟨zfNat e, zfNat_mem_iff.mpr e.isLt, fun i hi ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega n hi)
      obtain ⟨p, hp, h5⟩ := he i (zfNat_mem_iff.mp hi)
      refine ⟨p.1, p.2, (hWm _).mpr ⟨_, hp, rfl⟩, fun x hx ↦ ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp ((mem_fins.mp (hsT (h2 _ hp).1).1).1 hx)
      have hjb : j ≤ b := hb (mem_biUnion (x := (i, p)) hp hx)
      have hj : j < l := (Nat.lt_succ_of_le hjb).trans_le (le_max_right _ _)
      have h6 := h5 j hx
      simp only [dite_eq_left hj] at h6
      exact h6 ▸ (h4 j hj).choose_spec
    · obtain ⟨i, s, Y', h4, h5⟩ := (hYm y).mp hy
      obtain ⟨q, hq, h6⟩ := (hWm _).mp h4
      obtain ⟨-, h7⟩ := ZFSet.pair_inj.mp h6
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h7
      exact (h2 q hq).2 y h5
  -- the bundle in the submodel
  obtain ⟨l, hl⟩ := hY
  obtain ⟨-, W, hWT, hB⟩ := mem_bundles.mp hl
  have hω := hK.omega_mem hR
  have hωK := hK.countable_subset hω isCountableIn_omega
  have hst : ZFSet.pair (zfNat l) (z ∩ zfNat l) ∈ K := StemOf.mem hK hR ⟨l, rfl⟩
  obtain ⟨W, hWK, hWT, hB⟩ := hK.witness hW.tasks (R := fun ρ ↦ IsBundle (ρ 1) (ρ 2) (ρ 3) (ρ 4)
      (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 0)) (by unfold IsBundle; bounded)
    [R, zfNat n, zfNat m, ZFSet.omega, fins ZFSet.omega, fins (patterns O),
      fins (ZFSet.prod ZFSet.omega ZFSet.omega), ZFSet.pair (zfNat l) (z ∩ zfNat l), Y]
    (by simp [hR, hωK (zfNat_mem_omega _), hω, hW.numbers, hW.sets, hW.colourings, hst, hYK])
    (fun _ _ ↦ Iff.rfl) ⟨W, hWT, hB⟩
  obtain ⟨h1, h2, l', hl', a, -, h3, h4⟩ := (isBundle_iff hWT).mp hB
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h3
  refine ⟨W, hWK, hK.countable_subset hWK (CccPrecaliber.isCountableIn_of_finite (hK.trans hWK)
    (mem_fins.mp hWT).2), (mem_fins.mp hWT).2, fun q hq ↦ ⟨l, h1 q hq⟩, fun i s Y' h5 y hy ↦
      hhit y ((h2 y).mpr ⟨i, s, Y', h5, hy⟩), fun c ↦ ?_⟩
  obtain ⟨c', hc', hcm⟩ := exists_fins (A := ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
    ((finite_lt_nat l).image fun j ↦ ZFSet.pair (zfNat j) (zfNat (c j))) (by
      rintro _ ⟨j, -, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)
  obtain ⟨e, he, h5⟩ := h4 c' hc' fun x hx ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega l hx)
    exact ⟨_, zfNat_mem_iff.mpr (c j).isLt, (hcm _).mpr ⟨j, zfNat_mem_iff.mp hx, rfl⟩⟩
  obtain ⟨e, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega m he)
  refine ⟨⟨e, zfNat_mem_iff.mp he⟩, fun i hi ↦ ?_⟩
  obtain ⟨s, Y', h6, h7⟩ := h5 _ (zfNat_mem_iff.mpr hi)
  refine ⟨s, Y', h6, fun j hj ↦ ?_⟩
  obtain ⟨j', -, h8⟩ := (hcm _).mp (h7 _ hj)
  obtain ⟨h9, h10⟩ := ZFSet.pair_inj.mp h8
  obtain rfl := zfNat_injective h9
  exact Fin.ext (zfNat_injective h10)

end TopologyByExample.GoodnessModels
