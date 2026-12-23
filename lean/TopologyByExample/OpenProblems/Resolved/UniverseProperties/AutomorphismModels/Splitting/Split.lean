/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Cofinal

/-!
# Splitting the sets on which an automorphism is not induced

Let `N ⊆ V` be transitive models, and let `Φ` be an automorphism of the sets of natural numbers in
`V` modulo finite sets which also acts in `N`, such that the induced parts are the same in both
models. Suppose that `V` splits the unfilled towers of `N` in the sense of `SplitsTowers`: for each
unfilled tower of functions in `N` there are two disjoint sets in `V` such that the restrictions of
the tower to both sets have no filler in `V`. Consider an increasing sequence `A` in `N` such that
`Φ` is induced on the complement of no `A n`. Then there are in `V` two disjoint sets on which `Φ`
is not induced, both with finite intersections with all `A n` (`exists_split`).

If `Φ` is induced in `N` on all sets orthogonal to `A`, then a cofinal tower of functions on these
sets has no filler, for a filler would induce `Φ` outside some `A n`. Otherwise let `b` be a set
orthogonal to `A` on which `Φ` is not induced. If each sequence of subsets of `b` on which `Φ` is
induced has an upper bound of this kind, then either a cofinal tower of functions on such sets has
no filler, or some infinite set has no infinite subset on which `Φ` is induced, and its halves are
as required. If there is a sequence without an upper bound, then the first case applies to it, or
a set orthogonal to it and its complement in `b` are as required.

The argument follows Section 2 of A. Dow, *Autohomeomorphisms of pre-images of `ℕ*`*,
arXiv:2207.10557, but it uses unfilled towers in one intermediate model in place of the coherence
principles for the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.OCAZFC
  Forcing.FilterMiller

/-- No one-to-one partial function in `V` contains all terms of the sequence restricted to `c`
modulo finite sets. -/
@[expose] def UnfilledOn (N V : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) (c : Set ℕ) :
    Prop :=
  ∀ r, FilterMiller.Real V r → PartialInj r →
    ∃ ξ ∈ aleph1In N, ¬ {p | p ∈ term S ξ ∧ p.1 ∈ c ∧ p ∉ r}.Finite

/-- For each unfilled tower of functions in `N` whose domains are orthogonal to an increasing
sequence there are two disjoint sets in `V`, orthogonal to the sequence, such that the restrictions
of the tower to these sets have no filler in `V`. -/
@[expose] def SplitsTowers (N V : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ S, FunTower N S → UnfilledOn N N S univ → ∀ A : ℕ → Set ℕ,
    FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1} → Monotone A → (∀ i, ∃ k, i ∈ A k) →
      (∀ ξ ∈ aleph1In N, Orth A (domain (term S ξ))) →
        ∃ c c', FilterMiller.Real V c ∧ FilterMiller.Real V c' ∧ Disjoint c c' ∧ Orth A c ∧
          Orth A c' ∧ UnfilledOn N V S c ∧ UnfilledOn N V S c'

/-- All reals of `V` belong to models between `N` and `V` on which `Φ` acts and over which there
are Cohen reals in `V`. -/
@[expose] def Approximated (N V : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ (b : Set ℕ) (g : Set (ℕ × ℕ)), FilterMiller.Real V b → FilterMiller.Real V g →
    ∃ (N' : Set ZFSet.{u}) (_ : TransitiveModel N'), N ⊆ N' ∧ N' ⊆ V ∧ FilterMiller.Real N' b ∧
      FilterMiller.Real N' g ∧ (∀ A, FilterMiller.Real N' A →
        ∃ B, FilterMiller.Real N' B ∧ Φ B =* A) ∧ ∃ x, CohenOver N' x ∧ FilterMiller.Real V x

theorem Orth.mono {A : ℕ → Set ℕ} {b b' : Set ℕ} (h : Orth A b) (hb : b' ⊆ b) : Orth A b' :=
  fun k ↦ (h k).subset (inter_subset_inter_left _ hb)

section Model

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Φ : Set ℕ → Set ℕ}

private theorem num (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)

/-- An infinite set in the model has two disjoint infinite subsets in the model. -/
theorem exists_halves {x : Set ℕ} (hx : FilterMiller.Real N x) (hi : x.Infinite) :
    ∃ E C, FilterMiller.Real N E ∧ FilterMiller.Real N C ∧ Disjoint E C ∧ E ⊆ x ∧ C ⊆ x ∧
      E.Infinite ∧ C.Infinite := by
  classical
  let cnt (p : ℕ) : ℕ := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun k v ↦ if k ∈ x then v + 1 else v) p
  have hcnt (p : ℕ) : cnt p = Nat.count (· ∈ x) p := by
    induction p with
    | zero => simp [cnt]
    | succ p ih =>
      rw [Nat.count_succ, ← ih]
      change (if p ∈ x then cnt p + 1 else cnt p) = _
      split_ifs <;> rfl
  have ht : Term N (fun ρ : ℕ → ZFSet.{u} ↦ cnt (de ℕ (ρ 0))) :=
    Term.natRec (b := fun _ ↦ 0) (s := fun k v _ ↦ if k ∈ x then v + 1 else v) (.const 0)
      (Term.ite (Term.mem (num 0) (.const hx)) (Term.succ (num 1)) (num 1)) (num 0)
  have hE : FilterMiller.Real N {p | p ∈ x ∧ ∃ m : ℕ, cnt p = m + m} :=
    STerm.real (.setOf (.and (Term.mem (num 0) (.const hx)) (ex_coded
      (Term.eq ht.shift (Term.add (num 0) (num 0))))))
  have hnth (k : ℕ) : Nat.nth (· ∈ x) k ∈ x := Nat.nth_mem_of_infinite hi k
  have hc (k : ℕ) : cnt (Nat.nth (· ∈ x) k) = k := by
    rw [hcnt]
    exact Nat.count_nth_of_infinite (p := (· ∈ x)) hi k
  have hinj := Nat.nth_injective (p := (· ∈ x)) hi
  refine ⟨_, _, hE, hx.diff hE, Set.disjoint_sdiff_right, fun p h ↦ h.1, Set.sdiff_subset, ?_, ?_⟩
  · refine (Set.infinite_range_of_injective (f := fun m ↦ Nat.nth (· ∈ x) (m + m))
      fun a b h ↦ ?_).mono ?_
    · have := hinj h
      omega
    · rintro _ ⟨m, rfl⟩
      exact ⟨hnth _, m, hc _⟩
  · refine (Set.infinite_range_of_injective (f := fun m ↦ Nat.nth (· ∈ x) (m + m + 1))
      fun a b h ↦ ?_).mono ?_
    · have := hinj h
      omega
    · rintro _ ⟨m, rfl⟩
      refine ⟨hnth _, fun ⟨_, l, hl⟩ ↦ ?_⟩
      rw [hc] at hl
      omega

omit [TransitiveModel N] in
theorem Ind.mono {b b' : Set ℕ} (h : Ind N Φ b) (hb : b' ⊆ b) : Ind N Φ b' :=
  let ⟨g, hg, hi⟩ := h; ⟨g, hg, InducedOn.mono hi Subset.rfl hb⟩

theorem AutIn.ind_of_finite (hΦ : AutIn N Φ) {b : Set ℕ} (hb : b.Finite) : Ind N Φ b :=
  ⟨∅, STerm.real (.setOf (.prop' False)), fun l ↦ by simp, fun Δ hΔ h ↦
    .of_finite (by
      convert finite_empty
      exact Set.eq_empty_of_forall_notMem fun j hj ↦ let ⟨_, _, h⟩ := mem_img.mp hj; h)
      ((hΦ.aut.finite Δ hΔ).mpr (hb.subset h))⟩

theorem AutIn.ind_union (hΦ : AutIn N Φ) {b b' : Set ℕ} (hbN : FilterMiller.Real N b)
    (h : Ind N Φ b) (h' : Ind N Φ b') : Ind N Φ (b ∪ b') := by
  obtain ⟨g, hg, hgf, hgi⟩ := h
  obtain ⟨g', hg', hgf', hgi'⟩ := h'
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  refine ⟨{p | (p.1 ∈ b ∧ p ∈ g) ∨ (p.1 ∉ b ∧ p ∈ g')}, STerm.real (.setOf
    (.or (.and (Term.mem w.fst (.const hbN)) (Term.mem w (.const hg)))
      (.and (.not (Term.mem w.fst (.const hbN))) (Term.mem w (.const hg'))))), fun l ↦
      ((hgf l).union (hgf' l)).subset fun j hj ↦ hj.imp (·.2) (·.2), fun Δ hΔ hs ↦ ?_⟩
  have h1 := hΔ.inter hbN
  have h2 := hΔ.diff hbN
  have h3 : img {p | (p.1 ∈ b ∧ p ∈ g) ∨ (p.1 ∉ b ∧ p ∈ g')} Δ =
      img g (Δ ∩ b) ∪ img g' (Δ \ b) := by
    ext j
    simp only [mem_img, mem_union, mem_ofPred_eq]
    constructor
    · rintro ⟨l, hl, ⟨h4, h5⟩ | ⟨h4, h5⟩⟩
      exacts [.inl ⟨l, ⟨hl, h4⟩, h5⟩, .inr ⟨l, ⟨hl, h4⟩, h5⟩]
    · rintro (⟨l, ⟨hl, h4⟩, h5⟩ | ⟨l, ⟨hl, h4⟩, h5⟩)
      exacts [⟨l, hl, .inl ⟨h4, h5⟩⟩, ⟨l, hl, .inr ⟨h4, h5⟩⟩]
  have h4 := (hgi _ h1 inter_subset_right).union
    (hgi' _ h2 fun l hl ↦ (hs hl.1).resolve_left hl.2)
  have h5 := hΦ.aut.union _ h1 _ h2
  rw [Set.inter_union_sdiff] at h5
  rw [h3]
  exact h4.trans h5.symm

/-- A one-to-one partial function which contains `g` modulo a finite set gives the images of the
subsets of the domain of `g`. -/
theorem AutIn.img_of_filler (hΦ : AutIn N Φ) {g r : Set (ℕ × ℕ)} (hg : FilterMiller.Real N g)
    (hri : PartialInj r) (hi : InducedOn N Φ (domain g) g)
    (hf : (g \ r).Finite) {b : Set ℕ} (hb : FilterMiller.Real N b)
    (hbg : (b \ domain g).Finite) : img r b =* Φ b := by
  have hgd := real_domain hg
  have h1 := hb.inter hgd
  have h2 := hb.diff hgd
  have h3 := hi.2 _ h1 inter_subset_right
  have h4 := hΦ.aut.union _ h1 _ h2
  rw [Set.inter_union_sdiff] at h4
  have h5 : Φ b =* Φ (b ∩ domain g) := h4.trans <| by
    refine almostEq_iff.mpr ⟨((hΦ.aut.finite _ h2).mpr hbg).subset fun j hj ↦
      hj.1.resolve_left hj.2, finite_empty.subset fun j hj ↦ hj.2 (.inl hj.1)⟩
  refine AlmostEq.trans ?_ (h3.trans h5.symm)
  refine almostEq_iff.mpr ⟨?_, (hf.image Prod.snd).subset fun j hj ↦ ?_⟩
  · refine ((hbg.union (hf.image Prod.fst)).biUnion fun l _ ↦ hri.finite_rows l).subset ?_
    rintro j ⟨hj, hj'⟩
    obtain ⟨l, hl, h⟩ := mem_img.mp hj
    refine mem_biUnion (x := l) ?_ h
    by_cases h6 : l ∈ domain g
    · obtain ⟨j', h7⟩ := h6
      by_cases h8 : (l, j') ∈ r
      · obtain rfl : j = j' := (hri _ h _ h8).mp rfl
        exact (hj' (mem_img.mpr ⟨l, ⟨hl, j, h7⟩, h7⟩)).elim
      · exact .inr ⟨_, ⟨h7, h8⟩, rfl⟩
    · exact .inl ⟨hl, h6⟩
  · obtain ⟨l, hl, h⟩ := mem_img.mp hj.1
    exact ⟨(l, j), ⟨h, fun h' ↦ hj.2 (mem_img.mpr ⟨l, hl.1, h'⟩)⟩, rfl⟩

/-- The property "orthogonal to the sequence" is definable. -/
theorem orth_def {A : ℕ → Set ℕ} (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    {T : (ℕ → ZFSet.{u}) → Set ℕ} (hT : STerm N T) : DefinablePred N (fun ρ ↦ Orth A (T ρ)) := by
  have h1 : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ (A (de ℕ (ρ 0)))ᶜ) :=
    .compl (.setOf (P := fun i ρ ↦ i ∈ A (de ℕ (ρ 0)))
      ((Term.mem (.prodMk (num 1) (num 0)) (.const hA)).of_iff fun _ _ ↦ Iff.rfl))
  refine DefinablePred.of_iff (all_coded (P := fun k ρ ↦ (T ρ \ (A k)ᶜ).Finite)
    (finite_diff_def hT.shift h1)) fun ρ _ ↦ forall_congr' fun k ↦ ?_
  rw [Set.sdiff_compl]

end Model

variable {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V] {Φ : Set ℕ → Set ℕ}
  {A : ℕ → Set ℕ}

/-- If the restriction to `c` of a tower of functions which induce `Φ` has no filler, then `Φ` is
not induced on `c`. -/
theorem UnfilledOn.not_ind (hV : PartialAut Φ {A | FilterMiller.Real V A})
    (hl : LocalTo N V Φ) (ha : Approximated N V Φ) {S : ZFSet.{u}} (hS : FunTower N S)
    (hi : ∀ ξ ∈ aleph1In N, InducedOn N Φ (domain (term S ξ)) (term S ξ)) {c : Set ℕ}
    (hc : FilterMiller.Real V c) (hu : UnfilledOn N V S c) : ¬ Ind V Φ c := by
  rintro ⟨r, hr, hrf, hri⟩
  obtain ⟨N', _, hN, hNV, hcN, hrN, hs, x, hx, hxV⟩ := ha c r hc hr
  obtain ⟨H, hH, hHi, hHc, hHf, hHΦ⟩ := exists_partialInj (g := fun l ↦ {j | (l, j) ∈ r}) hNV hx
    hxV hV hs hcN hrN hrf hri
  obtain ⟨ξ, hξ, h⟩ := hu H (hNV hH) hHi
  have hg := hS.real hξ
  have hgi := hS.inj ξ hξ
  let g' : Set (ℕ × ℕ) := {p | p ∈ term S ξ ∧ p.1 ∈ c}
  have w : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hg' : FilterMiller.Real N' g' := STerm.real (.setOf (.and
    (Term.mem w (.const (hN hg))) (Term.mem w.fst (.const hcN))))
  have hgi' : PartialInj g' := fun p hp q hq ↦ hgi p hp.1 q hq.1
  have h1 := hl.extend _ _ (real_domain hg) hg (hi ξ hξ)
  have h2 : InducedOn V Φ (domain g') g' := by
    refine ⟨hgi'.finite_rows, fun Δ hΔ hΔd ↦ ?_⟩
    have h3 : img g' Δ = img (term S ξ) Δ := by
      ext j
      simp only [mem_img]
      exact exists_congr fun l ↦ and_congr_right fun hl ↦
        ⟨fun h ↦ h.1, fun h ↦ ⟨h, let ⟨_, h⟩ := hΔd hl; h.2⟩⟩
    rw [h3]
    exact h1.2 Δ hΔ fun l hl ↦ let ⟨j, h⟩ := hΔd hl; ⟨j, h.1⟩
  refine h ((finite_diff_of_induced hNV hx hxV hg' hH hgi' hHi h2 ⟨hHi.finite_rows,
    fun Δ hΔ h ↦ hHΦ Δ hΔ (h.trans hHc)⟩ (hHf.subset fun l ⟨⟨j, h⟩, h'⟩ ↦ ⟨h.2, h'⟩)).subset
      fun p ⟨h3, h4, h5⟩ ↦ ⟨⟨h3, h4⟩, h5⟩)

/-- The conclusion of the splitting theorem: two disjoint sets orthogonal to the sequence on which
the automorphism is not induced. -/
private def Splittable (V : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) (A : ℕ → Set ℕ) : Prop :=
  ∃ E C, FilterMiller.Real V E ∧ FilterMiller.Real V C ∧ Disjoint E C ∧ Orth A E ∧ Orth A C ∧
    ¬ Ind V Φ E ∧ ¬ Ind V Φ C

section Cases

variable (hN : N ⊆ V) {x : Set ℕ} (hx : CohenOver N x) (hxV : FilterMiller.Real V x)
  (hCH : CHIn N) (hΦ : AutIn N Φ) (hV : PartialAut Φ {A | FilterMiller.Real V A})
  (hl : LocalTo N V Φ) (ha : Approximated N V Φ) (hs : SplitsTowers N V)

include hN hx hxV hCH hΦ hV hl ha hs

/-- A family with upper bounds either has a filler for its functions or splits. -/
private theorem filler_or_split (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    (hm : Monotone A) (hu : ∀ i, ∃ k, i ∈ A k) {J : Set ℕ → Prop}
    (hJ : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm N T → DefinablePred N (fun ρ ↦ J (T ρ)))
    (h0 : J ∅) (hsub : ∀ b b', J b → b' ⊆ b → J b')
    (hdir : ∀ c : Set (ℕ × ℕ), FilterMiller.Real N c → (∀ n, J {i | (n, i) ∈ c}) →
      ∃ d, FilterMiller.Real N d ∧ J d ∧ ∀ n, ({i | (n, i) ∈ c} \ d).Finite)
    (hind : ∀ b, FilterMiller.Real N b → J b → Ind N Φ b) (ho : ∀ b, J b → Orth A b) :
    Splittable V Φ A ∨ ∃ r, FilterMiller.Real N r ∧ PartialInj r ∧
      ∀ b, FilterMiller.Real N b → J b → img r b =* Φ b := by
  obtain ⟨S, hS, hSi, hSc⟩ := exists_cofinal_tower hN hx hxV hCH hΦ hV hl hJ h0 hsub hdir hind
  by_cases h : UnfilledOn N N S univ
  · obtain ⟨c, c', hc, hc', hd, h1, h2, h3, h4⟩ := hs S hS h A hA hm hu
      fun ξ hξ ↦ ho _ (hSi ξ hξ).1
    exact .inl ⟨c, c', hc, hc', hd, h1, h2,
      h3.not_ind hV hl ha hS (fun ξ hξ ↦ (hSi ξ hξ).2) hc,
      h4.not_ind hV hl ha hS (fun ξ hξ ↦ (hSi ξ hξ).2) hc'⟩
  · unfold UnfilledOn at h
    push Not at h
    obtain ⟨r, hr, hri, hrf⟩ := h
    refine .inr ⟨r, hr, hri, fun b hb hbJ ↦ ?_⟩
    obtain ⟨ξ, hξ, h⟩ := hSc b hb hbJ
    exact hΦ.img_of_filler (hS.real hξ) hri (hSi ξ hξ).2
      ((hrf ξ hξ).subset fun p hp ↦ ⟨hp.1, mem_univ _, hp.2⟩) hb h

/-- The case in which the automorphism is induced on all orthogonal sets. -/
private theorem split_of_all (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    (hm : Monotone A) (hu : ∀ i, ∃ k, i ∈ A k) (hn : ∀ n, ¬ Ind N Φ (A n)ᶜ)
    (hall : ∀ b, FilterMiller.Real N b → Orth A b → Ind N Φ b) : Splittable V Φ A := by
  refine (filler_or_split hN hx hxV hCH hΦ hV hl ha hs hA hm hu (J := Orth A)
    (fun T hT ↦ orth_def hA hT) (fun k ↦ by simp) (fun b b' h h' ↦ h.mono h') (fun c hc hcn ↦ ?_)
    hall fun _ h ↦ h).resolve_right ?_
  · refine ⟨{i | ∃ n : ℕ, (n, i) ∈ c ∧ i ∉ A n}, STerm.real (.setOf (ex_coded
      (.and (Term.mem (.prodMk (num 0) (num 1)) (.const hc))
        (.not ((Term.mem (.prodMk (num 0) (num 1)) (.const hA)).of_iff fun _ _ ↦ Iff.rfl))))),
      fun k ↦ ?_, fun n ↦ (hcn n n).subset fun i ⟨h1, h2⟩ ↦
        ⟨h1, by_contra fun h ↦ h2 ⟨n, h1, h⟩⟩⟩
    refine ((Set.finite_Iio k).biUnion fun n _ ↦ hcn n k).subset fun i ⟨⟨n, h1, h2⟩, h3⟩ ↦ ?_
    exact mem_biUnion (show n < k from by_contra fun h ↦ h2 (hm (not_lt.mp h) h3)) ⟨h1, h3⟩
  · rintro ⟨r, hr, hri, hrf⟩
    obtain ⟨n, h⟩ := hΦ.exists_tail hA hm hu hr hrf hri
    exact hn n ⟨r, hr, hri.finite_rows, fun Δ hΔ hs ↦
      h Δ hΔ (Set.disjoint_left.mpr fun i hi ↦ hs hi)⟩

/-- **Splitting.** If the unfilled towers of `N` are split in `V`, then outside each increasing
sequence in `N` such that `Φ` is induced on the complement of no member there are two disjoint sets
in `V` on which `Φ` is not induced. -/
theorem exists_split (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    (hm : Monotone A) (hu : ∀ i, ∃ k, i ∈ A k) (hn : ∀ n, ¬ Ind V Φ (A n)ᶜ) :
    ∃ E C, FilterMiller.Real V E ∧ FilterMiller.Real V C ∧ Disjoint E C ∧ Orth A E ∧ Orth A C ∧
      ¬ Ind V Φ E ∧ ¬ Ind V Φ C := by
  have hiff {b : Set ℕ} (hb : FilterMiller.Real N b) : Ind N Φ b ↔ Ind V Φ b := hl.exists_iff hN hb
  have hAr (k : ℕ) : FilterMiller.Real N (A k) := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (num 0)) (.const hA))) :
      STerm N fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ A p.1}})
  have hcompl {b : Set ℕ} (hb : FilterMiller.Real N b) : FilterMiller.Real N bᶜ :=
    STerm.real (STerm.const hb).compl
  by_cases hall : ∀ b, FilterMiller.Real N b → Orth A b → Ind N Φ b
  · exact split_of_all hN hx hxV hCH hΦ hV hl ha hs hA hm hu
      (fun n h ↦ hn n ((hiff (hcompl (hAr n))).mp h)) hall
  push Not at hall
  obtain ⟨b, hb, hbo, hbn⟩ := hall
  by_cases hdir : ∀ c : Set (ℕ × ℕ), FilterMiller.Real N c →
      (∀ n, {i | (n, i) ∈ c} ⊆ b ∧ Ind N Φ {i | (n, i) ∈ c}) →
        ∃ d, FilterMiller.Real N d ∧ (d ⊆ b ∧ Ind N Φ d) ∧ ∀ n, ({i | (n, i) ∈ c} \ d).Finite
  · -- the sets on which the automorphism is induced have upper bounds
    rcases filler_or_split hN hx hxV hCH hΦ hV hl ha hs hA hm hu (J := fun d ↦ d ⊆ b ∧ Ind N Φ d)
      (fun T hT ↦ .and (STerm.subset hT (.const hb))
        (ex_real (hΦ.inducedOn_def hT.shift (.ofDef (.var 0)))))
      ⟨Set.empty_subset _, hΦ.ind_of_finite finite_empty⟩
      (fun d d' h h' ↦ ⟨h'.trans h.1, h.2.mono h'⟩) hdir (fun d _ h ↦ h.2)
      (fun d h ↦ hbo.mono h.1) with h | ⟨r, hr, hri, hrf⟩
    · exact h
    obtain ⟨Δ, hΔ, hΔb, hne⟩ : ∃ Δ, FilterMiller.Real N Δ ∧ Δ ⊆ b ∧ ¬ img r Δ =* Φ Δ := by
      by_contra! hno
      exact hbn ⟨r, hr, hri.finite_rows, hno⟩
    obtain ⟨y, hy, hyΔ, hyi, hyf⟩ := hΦ.exists_disjoint_image hr hri hΔ hne
    have hno {d : Set ℕ} (hd : FilterMiller.Real N d) (hdy : d ⊆ y) (hdi : d.Infinite) :
        ¬ Ind V Φ d := fun h ↦ by
      have h1 := hrf d hd ⟨hdy.trans (hyΔ.trans hΔb), (hiff hd).mpr h⟩
      refine hdi ((hΦ.aut.finite d hd).mp (((almostEq_iff.mp h1).2.union
        ((hΦ.aut.almost_subset hd hy hdy).union hyf)).subset fun j hj ↦ ?_))
      by_cases h2 : j ∈ img r d
      · by_cases h3 : j ∈ Φ y
        · exact .inr (.inr ⟨img_mono hdy h2, h3⟩)
        · exact .inr (.inl ⟨hj, h3⟩)
      · exact .inl ⟨hj, h2⟩
    obtain ⟨E, C, hE, hC, hEC, hEy, hCy, hEi, hCi⟩ := exists_halves hy hyi
    have hyo := hbo.mono (hyΔ.trans hΔb)
    exact ⟨E, C, hN hE, hN hC, hEC, hyo.mono hEy, hyo.mono hCy, hno hE hEy hEi, hno hC hCy hCi⟩
  -- some sequence has no upper bound
  push Not at hdir
  obtain ⟨c, hc, hcn, hcd⟩ := hdir
  let A' (n : ℕ) : Set ℕ := {i | i ∉ b ∨ (∃ m : ℕ, m ≤ n ∧ (m, i) ∈ c) ∨ i ≤ n}
  have hA' : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A' p.1} := by
    have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    exact STerm.real (.setOf (.or (.not (Term.mem (w 0).snd (.const hb)))
      (.or (ex_coded (.and (Term.le (num 0) (w 1).fst)
        (Term.mem (.prodMk (num 0) (w 1).snd) (.const hc)))) (Term.le (w 0).snd (w 0).fst))))
  have hm' : Monotone A' := fun m n h i hi ↦
    hi.imp id fun hi ↦ hi.imp (fun ⟨l, h1, h2⟩ ↦ ⟨l, h1.trans h, h2⟩) fun h1 ↦ h1.trans h
  have hu' (i : ℕ) : ∃ k, i ∈ A' k := ⟨i, .inr (.inr le_rfl)⟩
  have hAo {d : Set ℕ} (hd : Orth A' d) : Orth A d := fun k ↦
    ((hd 0).union (hbo k)).subset fun i ⟨h1, h2⟩ ↦ by
      by_cases h : i ∈ b
      exacts [.inr ⟨h, h2⟩, .inl ⟨h1, .inl h⟩]
  have hrow (n : ℕ) : FilterMiller.Real N {i | (n, i) ∈ c} :=
    STerm.real (.setOf (Term.mem (.prodMk (.const n) (num 0)) (.const hc)))
  have hAr' (k : ℕ) : FilterMiller.Real N (A' k) := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (num 0)) (.const hA'))) :
      STerm N fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ A' p.1}})
  have hn' (n : ℕ) : ¬ Ind N Φ (A' n)ᶜ := fun h ↦ by
    have h1 (l : ℕ) : FilterMiller.Real N {i | ∃ m : ℕ, m < l ∧ (m, i) ∈ c} ∧
        Ind N Φ {i | ∃ m : ℕ, m < l ∧ (m, i) ∈ c} := by
      induction l with
      | zero =>
        have h2 : {i | ∃ m : ℕ, m < 0 ∧ (m, i) ∈ c} = ∅ :=
          Set.eq_empty_of_forall_notMem fun i ⟨m, h, _⟩ ↦ (Nat.not_lt_zero m h).elim
        rw [h2]
        exact ⟨STerm.real (.setOf (.prop' False)), hΦ.ind_of_finite finite_empty⟩
      | succ l ih =>
        have h2 : {i | ∃ m : ℕ, m < l + 1 ∧ (m, i) ∈ c} =
            {i | ∃ m : ℕ, m < l ∧ (m, i) ∈ c} ∪ {i | (l, i) ∈ c} := by
          ext i
          constructor
          · rintro ⟨m, h3, h4⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp h3 with h3 | rfl
            exacts [.inl ⟨m, h3, h4⟩, .inr h4]
          · rintro (⟨m, h3, h4⟩ | h4)
            exacts [⟨m, h3.trans l.lt_succ_self, h4⟩, ⟨l, l.lt_succ_self, h4⟩]
        rw [h2]
        exact ⟨STerm.real (.union (.const ih.1) (.const (hrow l))),
          hΦ.ind_union ih.1 ih.2 (hcn l).2⟩
    have h2 := hΦ.ind_union (hcompl (hAr' n)) h (hΦ.ind_union (h1 (n + 1)).1 (h1 (n + 1)).2
      (hΦ.ind_of_finite (Set.finite_Iic n)))
    refine hbn (h2.mono fun i hi ↦ ?_)
    by_cases h3 : i ∈ A' n
    · rcases h3 with h3 | ⟨m, h4, h5⟩ | h3
      exacts [(h3 hi).elim, .inr (.inl ⟨m, Nat.lt_succ_of_le h4, h5⟩), .inr (.inr h3)]
    · exact .inl h3
  by_cases hall : ∀ e, FilterMiller.Real N e → Orth A' e → Ind N Φ e
  · obtain ⟨E, C, h1, h2, h3, h4, h5, h6⟩ :=
      split_of_all hN hx hxV hCH hΦ hV hl ha hs hA' hm' hu' hn' hall
    exact ⟨E, C, h1, h2, h3, hAo h4, hAo h5, h6⟩
  push Not at hall
  obtain ⟨e, he, heo, hen⟩ := hall
  have he' := he.inter hb
  have hC := hb.diff he'
  refine ⟨e ∩ b, b \ (e ∩ b), hN he', hN hC, Set.disjoint_sdiff_right,
    hbo.mono inter_subset_right, hbo.mono Set.sdiff_subset, fun h ↦ hen ?_, fun h ↦ ?_⟩
  · refine (hΦ.ind_union he' ((hiff he').mpr h) (hΦ.ind_of_finite (heo 0))).mono fun i hi ↦ ?_
    by_cases h1 : i ∈ b
    exacts [.inl ⟨hi, h1⟩, .inr ⟨hi, .inl h1⟩]
  · obtain ⟨n, h1⟩ := hcd _ hC ⟨Set.sdiff_subset, (hiff hC).mpr h⟩
    refine h1 ((heo n).subset fun i ⟨h2, h3⟩ ↦ ?_)
    exact ⟨by_contra fun h4 ↦ h3 ⟨(hcn n).1 h2, fun h5 ↦ h4 h5.1⟩, .inr (.inl ⟨n, le_rfl, h2⟩)⟩

end Cases

end TopologyByExample.TrivialAutomorphisms
