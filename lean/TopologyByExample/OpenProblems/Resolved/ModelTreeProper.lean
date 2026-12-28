/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelTreeSides
import Mathlib.Data.Set.Countable

/-!
# The conditions form a proper partial order

The partial order of `ModelTreeSides` satisfies Baumgartner's Axiom A: the countable part of a
condition can be extended, without changing the coloured part, so that the result is compatible with
only countably many members of a given antichain. For the proof one closes off below a countable
ordinal `δ`, and lists all pairs `(K, N)` of a finite coloured part `K` below `δ` and a finite set
`N` of nodes on level `δ`. At step `(K, N)` one either forbids that `K` is extended by nodes above
`δ`, or finds an extension `K ∪ G` above a member of the antichain, with `G` below `δ` and no node
of `G` below a node of `N`.

Under the Proper Forcing Axiom it follows that every tree of height at most `ω₁` with countable
levels is covered by disjoint tails and countably many antichains.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.TreeTails

open SetTheory

variable {T : Type} [PartialOrder T] {ht : T → OmegaOne}
  {A : Set (Cond ht)} {S : Set (Set T) × Set T} {K G : Set (T × ℕ)}

variable (ht) in
/-- The finite sets of coloured nodes below level `δ`. -/
def Low (δ : OmegaOne) : Set (Set (T × ℕ)) := {K | K.Finite ∧ ∀ x ∈ K, ht x.1 < δ}

theorem countable_low (hT : IsTree ht) (δ : OmegaOne) : (Low ht δ).Countable := by
  refine (countable_ofPred_finite_subset ((hT.countable_lt δ).prod
    (countable_univ (α := ℕ)))).mono ?_
  exact fun K hK ↦ ⟨hK.1, fun x hx ↦ ⟨hK.2 x hx, mem_univ _⟩⟩

omit [PartialOrder T] in
theorem low_mono {δ δ' : OmegaOne} (h : δ ≤ δ') : Low ht δ ⊆ Low ht δ' :=
  fun _ hK ↦ ⟨hK.1, fun x hx ↦ (hK.2 x hx).trans_le h⟩

/-- A countable family of countable parts of conditions and a countable ordinal that are closed
under the choices needed in the construction. -/
structure Closed (A : Set (Cond ht)) (M : Set (Set (Set T) × Set T)) (δ : OmegaOne) : Prop where
  countable : M.Countable
  isSide : ∀ S ∈ M, IsSide ht S
  small : ∀ S ∈ M, ∀ K ∈ Low ht δ, ¬ Big A S K →
    ∃ S' ∈ M, S ≤ S' ∧ ∀ G, Real A S' K G → ∃ x ∈ G, ht x.1 < δ
  avoid : ∀ S ∈ M, ∀ K ∈ Low ht δ, Big A S K → ∀ (m : ℕ) (β : Fin m → Set T),
    (∀ j, Chained (β j)) → ∃ G ∈ Low ht δ, (∀ x ∈ G, ∀ j, x.1 ∉ β j) ∧
      ∃ p : Cond ht, S ≤ p.side ∧ p.side ∈ M ∧ p.colours = K ∪ G ∧ ∃ a ∈ A, a ≤ p

theorem exists_closed (hT : IsTree ht) (A : Set (Cond ht)) {S₀ : Set (Set T) × Set T}
    (hS₀ : IsSide ht S₀) (δ₀ : OmegaOne) : ∃ M δ, Closed A M δ ∧ S₀ ∈ M ∧ δ₀ ≤ δ := by
  classical
  -- the choices
  have h1 (S : Set (Set T) × Set T) (K : Set (T × ℕ)) : ∃ S' : Set (Set T) × Set T,
      ∃ γ : OmegaOne, IsSide ht S → IsSide ht S' ∧ (¬ Big A S K →
        S ≤ S' ∧ ∀ G, Real A S' K G → ∃ x ∈ G, ht x.1 < γ) := by
    by_cases hS : IsSide ht S ∧ ¬ Big A S K
    · have h := hS.2
      unfold Big at h
      push Not at h
      obtain ⟨S', h1, h2, γ, h3⟩ := h
      exact ⟨S', γ, fun _ ↦ ⟨h2, fun _ ↦ ⟨h1, h3⟩⟩⟩
    · exact ⟨S, ⊥, fun h ↦ ⟨h, fun h' ↦ (hS ⟨h, h'⟩).elim⟩⟩
  choose n γ hn using h1
  have h2 (S : Set (Set T) × Set T) (K G : Set (T × ℕ)) : ∃ S' : Set (Set T) × Set T,
      IsSide ht S → IsSide ht S' ∧ (Real A S K G →
        ∃ p : Cond ht, S ≤ p.side ∧ p.side = S' ∧ p.colours = K ∪ G ∧ ∃ a ∈ A, a ≤ p) := by
    by_cases h : Real A S K G
    · obtain ⟨p, hp, h⟩ := h
      exact ⟨p.side, fun _ ↦ ⟨p.isSide, fun _ ↦ ⟨p, hp, rfl, h⟩⟩⟩
    · exact ⟨S, fun h' ↦ ⟨h', fun h'' ↦ (h h'').elim⟩⟩
  choose w hw using h2
  have h3 (S : Set (Set T) × Set T) (K : Set (T × ℕ)) (m : ℕ) : ∃ α, IsSide ht S → Big A S K →
      ∀ β : Fin m → Set T, (∀ j, Chained (β j)) →
        ∃ G, Real A S K G ∧ (∀ x ∈ G, ht x.1 < α) ∧ ∀ x ∈ G, ∀ j, x.1 ∉ β j := by
    by_cases h : IsSide ht S ∧ Big A S K
    · obtain ⟨α, hα⟩ := h.2.exists_height hT h.1 m
      exact ⟨α, fun _ _ ↦ hα⟩
    · exact ⟨⊥, fun h' h'' ↦ (h ⟨h', h''⟩).elim⟩
  choose α hα using h3
  -- one step of the closure
  let X := {M : Set (Set (Set T) × Set T) // M.Countable ∧ ∀ S ∈ M, IsSide ht S} × OmegaOne
  have hstep (x : X) : ∃ y : X, x.1.val ⊆ y.1.val ∧ x.2 ≤ y.2 ∧ ∀ S ∈ x.1.val, ∀ K ∈ Low ht x.2,
      n S K ∈ y.1.val ∧ γ S K ≤ y.2 ∧ (∀ m, α S K m ≤ y.2) ∧
        ∀ G ∈ Low ht x.2, w S K G ∈ y.1.val := by
    obtain ⟨⟨M, hM, hMs⟩, δ⟩ := x
    have hL := countable_low hT δ
    obtain ⟨δ', hδ'⟩ := OmegaOne.bddAbove_of_countable (s := insert δ
      (⋃ S ∈ M, ⋃ K ∈ Low ht δ, insert (γ S K) (range (α S K))))
      (Countable.insert _ (hM.biUnion fun S _ ↦ hL.biUnion fun K _ ↦
        (countable_range _).insert _))
    have hδ'' {S K} (hS : S ∈ M) (hK : K ∈ Low ht δ) {ε}
        (hε : ε ∈ insert (γ S K) (range (α S K))) :
        ε ≤ δ' := hδ' (mem_insert_of_mem _ (mem_iUnion₂.2 ⟨S, hS, mem_iUnion₂.2 ⟨K, hK, hε⟩⟩))
    refine ⟨⟨⟨M ∪ ⋃ S ∈ M, ⋃ K ∈ Low ht δ, insert (n S K) (w S K '' Low ht δ), ?_, ?_⟩, δ'⟩,
      subset_union_left, hδ' (mem_insert _ _), fun S hS K hK ↦ ⟨.inr ?_,
        hδ'' hS hK (mem_insert _ _), fun m ↦ hδ'' hS hK (mem_insert_of_mem _ (mem_range_self m)),
        fun G hG ↦ .inr ?_⟩⟩
    · exact hM.union (hM.biUnion fun S _ ↦ hL.biUnion fun K _ ↦ (hL.image _).insert _)
    · rintro S (hS | hS)
      · exact hMs S hS
      · obtain ⟨S', hS', hS⟩ := mem_iUnion₂.1 hS
        obtain ⟨K, hK, rfl | ⟨G, hG, rfl⟩⟩ := mem_iUnion₂.1 hS
        · exact (hn S' K (hMs S' hS')).1
        · exact (hw S' K G (hMs S' hS')).1
    · exact mem_iUnion₂.2 ⟨S, hS, mem_iUnion₂.2 ⟨K, hK, mem_insert _ _⟩⟩
    · exact mem_iUnion₂.2 ⟨S, hS, mem_iUnion₂.2 ⟨K, hK, mem_insert_of_mem _ ⟨G, hG, rfl⟩⟩⟩
  choose f hf1 hf2 hf3 using hstep
  let x (k : ℕ) : X := f^[k] ⟨⟨{S₀}, countable_singleton _, by rintro _ rfl; exact hS₀⟩, δ₀⟩
  have hx (k : ℕ) : x (k + 1) = f (x k) := Function.iterate_succ_apply' _ _ _
  have hx1 : Monotone fun k ↦ (x k).1.val :=
    monotone_nat_of_le_succ fun k ↦ by rw [hx]; exact hf1 _
  have hx2 : Monotone fun k ↦ (x k).2 := monotone_nat_of_le_succ fun k ↦ by rw [hx]; exact hf2 _
  have hbdd : BddAbove (range fun k ↦ (x k).2) :=
    OmegaOne.bddAbove_of_countable (countable_range _)
  have hle (k : ℕ) : (x k).2 ≤ ⨆ k, (x k).2 := le_ciSup hbdd k
  have hlow {K} (hK : K ∈ Low ht (⨆ k, (x k).2)) (k : ℕ) : ∃ l ≥ k, K ∈ Low ht (x l).2 := by
    obtain ⟨hf, hK⟩ := hK
    have h (y) (hy : y ∈ K) : ∃ l, ht y.1 < (x l).2 := exists_lt_of_lt_ciSup (hK y hy)
    choose! l hl using h
    obtain ⟨b, hb⟩ := (hf.image l).bddAbove
    exact ⟨max b k, le_max_right _ _, hf, fun y hy ↦ (hl y hy).trans_le
      (hx2 ((hb (mem_image_of_mem l hy)).trans (le_max_left _ _)))⟩
  have hmem {S K} (hS : S ∈ ⋃ k, (x k).1.val) (hK : K ∈ Low ht (⨆ k, (x k).2)) (j : ℕ) :
      ∃ l ≥ j, S ∈ (x l).1.val ∧ K ∈ Low ht (x l).2 := by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hS
    obtain ⟨l, hl, hKl⟩ := hlow hK (max j k)
    exact ⟨l, (le_max_left _ _).trans hl, hx1 ((le_max_right _ _).trans hl) hk, hKl⟩
  refine ⟨⋃ k, (x k).1.val, ⨆ k, (x k).2,
    ⟨countable_iUnion fun k ↦ (x k).1.property.1, fun S hS ↦ ?_, fun S hS K hK hb ↦ ?_,
      fun S hS K hK hb m β hβ ↦ ?_⟩, mem_iUnion.2 ⟨0, rfl⟩, hle 0⟩
  · obtain ⟨k, hk⟩ := mem_iUnion.1 hS
    exact (x k).1.property.2 S hk
  · obtain ⟨l, -, hSl, hKl⟩ := hmem hS hK 0
    obtain ⟨h1, h2, -⟩ := hf3 (x l) S hSl K hKl
    rw [← hx] at h1 h2
    obtain ⟨h4, h5⟩ := (hn S K ((x l).1.property.2 S hSl)).2 hb
    refine ⟨n S K, mem_iUnion.2 ⟨_, h1⟩, h4, fun G hG ↦ ?_⟩
    obtain ⟨y, hy, hyγ⟩ := h5 G hG
    exact ⟨y, hy, hyγ.trans_le (h2.trans (hle _))⟩
  · obtain ⟨l, -, hSl, hKl⟩ := hmem hS hK 0
    obtain ⟨-, -, h2, -⟩ := hf3 (x l) S hSl K hKl
    rw [← hx] at h2
    obtain ⟨G, hG, hGα, hGβ⟩ := hα S K m ((x l).1.property.2 S hSl) hb β hβ
    have hGL : G ∈ Low ht (⨆ k, (x k).2) :=
      ⟨hG.finite, fun y hy ↦ (hGα y hy).trans_le ((h2 m).trans (hle _))⟩
    obtain ⟨j, hj, hGj⟩ := hlow hGL l
    obtain ⟨-, -, -, h4⟩ := hf3 (x j) S (hx1 hj hSl) K (low_mono (hx2 hj) hKl)
    have h5 := h4 G hGj
    rw [← hx] at h5
    obtain ⟨p, hp1, hp2, hp3⟩ := (hw S K G ((x l).1.property.2 S hSl)).2 hG
    exact ⟨G, hGL, hGβ, p, hp1, mem_iUnion.2 ⟨_, hp2 ▸ h5⟩, hp3⟩

/-- An increasing sequence of countable parts of conditions has an upper bound. -/
theorem isSide_iSup {S : ℕ → Set (Set T) × Set T} (hS : ∀ n, IsSide ht (S n)) (hm : Monotone S) :
    IsSide ht (⋃ n, (S n).1, ⋃ n, (S n).2) := by
  refine ⟨countable_iUnion fun n ↦ (hS n).countable_fst,
    countable_iUnion fun n ↦ (hS n).countable_snd, fun c hc ↦ ?_, fun c hc d hd hne ↦ ?_,
    fun c hc ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    exact (hS n).tail c hn
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    obtain ⟨k, hk⟩ := mem_iUnion.1 hd
    exact (hS (max n k)).disjoint c ((hm (le_max_left n k)).1 hn) d
      ((hm (le_max_right n k)).1 hk) hne
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    refine disjoint_iUnion_right.2 fun k ↦ ?_
    exact ((hS (max n k)).avoid c ((hm (le_max_left n k)).1 hn)).mono_right
      (hm (le_max_right n k)).2

/-- The countable part of a condition can be extended so that the result is compatible with only
countably many members of a given antichain. -/
theorem exists_countable_compat (hT : IsTree ht) (hA : IsForcingAntichain A) (p : Cond ht) :
    ∃ q : Cond ht, p ≤ q ∧ q.colours = p.colours ∧ {a ∈ A | Compatible q a}.Countable := by
  classical
  obtain ⟨δ₀, hδ₀⟩ := exists_bound_ht (ht := ht) p.finite
  obtain ⟨M, δ, hM, hpM, hδ⟩ := exists_closed hT A p.isSide δ₀
  let N : Set (Set T) := {N | N.Finite ∧ N ⊆ ht ⁻¹' {δ}}
  have hN : N.Countable := countable_ofPred_finite_subset (hT.countable δ)
  obtain ⟨e, he⟩ := ((countable_low hT δ).prod hN).exists_eq_range
    ⟨(∅, ∅), ⟨finite_empty, by simp⟩, finite_empty, empty_subset _⟩
  -- one step of the construction
  have hstep (S : M) (k : ℕ) : ∃ S' : M, S.val ≤ S'.val ∧
      ((∀ G, Real A S'.val (e k).1 G → ∃ x ∈ G, ht x.1 < δ) ∨
        ∃ G ∈ Low ht δ, (∀ x ∈ G, ∀ y ∈ (e k).2, ¬ x.1 < y) ∧
          ∃ q : Cond ht, q.side = S'.val ∧ q.colours = (e k).1 ∪ G ∧ ∃ a ∈ A, a ≤ q) := by
    have hek : e k ∈ Low ht δ ×ˢ N := he ▸ mem_range_self k
    by_cases hb : Big A S.val (e k).1
    · obtain ⟨m, g, hg⟩ := hek.2.1.fin_embedding
      obtain ⟨G, hG, hGN, q, h1, h2, h3⟩ := hM.avoid S S.property _ hek.1 hb m
        (fun j ↦ {t | t < g j}) fun j s hs t ht ↦ hT.lin (g j) s t hs ht
      refine ⟨⟨q.side, h2⟩, h1, .inr ⟨G, hG, fun x hx y hy ↦ ?_, q, rfl, h3⟩⟩
      rw [← hg] at hy
      obtain ⟨j, rfl⟩ := hy
      exact hGN x hx j
    · obtain ⟨S', hS', h1, h2⟩ := hM.small S S.property _ hek.1 hb
      exact ⟨⟨S', hS'⟩, h1, .inl h2⟩
  choose f hf1 hf2 using hstep
  let S (k : ℕ) : M := Nat.rec ⟨p.side, hpM⟩ (fun k S ↦ f S k) k
  have hSs (k : ℕ) : S (k + 1) = f (S k) k := rfl
  have hSm : Monotone fun k ↦ (S k).val := monotone_nat_of_le_succ fun k ↦ hf1 _ _
  let S' : Set (Set T) × Set T := (⋃ n, (S n).val.1, ⋃ n, (S n).val.2)
  have hS' : IsSide ht S' := isSide_iSup (fun n ↦ hM.isSide _ (S n).property) hSm
  have hle (k : ℕ) : (S k).val ≤ S' :=
    ⟨subset_iUnion (fun n ↦ (S n).val.1) k, subset_iUnion (fun n ↦ (S n).val.2) k⟩
  let q : Cond ht := ⟨S', p.colours, hS', p.finite, fun x hx ↦ (hle 0).2 (p.mem_side x hx),
    p.not_lt⟩
  refine ⟨q, ⟨hle 0, subset_rfl⟩, rfl, ?_⟩
  -- the countably many members of the antichain met in the construction
  let R (x : (Set (Set T) × Set T) × Set (T × ℕ)) : Set (Cond ht) :=
    {a | a ∈ A ∧ ∃ r : Cond ht, r.side = x.1 ∧ r.colours = x.2 ∧ a ≤ r}
  have hR (x) : (R x).Subsingleton := by
    rintro a ⟨ha, r, hr1, hr2, har⟩ b ⟨hb, s, hs1, hs2, hbs⟩
    by_contra hne
    exact hA a ha b hb hne ⟨r, har, hbs.1.trans (hs1.trans hr1.symm).le,
      hbs.2.trans (hs2.trans hr2.symm).subset⟩
  refine ((hM.countable.prod (countable_low hT δ)).biUnion fun x _ ↦ (hR x).countable).mono ?_
  rintro a ⟨ha, r, hqr, har⟩
  -- the part of the coloured set below level `δ`, and the traces of the rest on level `δ`
  let K : Set (T × ℕ) := {x ∈ r.colours | ht x.1 < δ}
  let H : Set (T × ℕ) := {x ∈ r.colours | δ ≤ ht x.1}
  have hKH : r.colours = K ∪ H := by
    ext x
    refine ⟨fun hx ↦ (lt_or_ge (ht x.1) δ).imp (⟨hx, ·⟩) (⟨hx, ·⟩), ?_⟩
    rintro (hx | hx)
    exacts [hx.1, hx.1]
  have htr (x : T × ℕ) : ∃ y, x ∈ H → y ≤ x.1 ∧ ht y = δ := by
    by_cases hx : x ∈ H
    · obtain ⟨y, h⟩ := hT.exists_le x.1 hx.2
      exact ⟨y, fun _ ↦ h⟩
    · exact ⟨x.1, fun h ↦ (hx h).elim⟩
  choose g hg using htr
  have hK : K ∈ Low ht δ := ⟨r.finite.subset fun x hx ↦ hx.1, fun x hx ↦ hx.2⟩
  have hHf : H.Finite := r.finite.subset fun x hx ↦ hx.1
  obtain ⟨k, hk⟩ : (K, g '' H) ∈ range e := he ▸ ⟨hK, hHf.image g, by
    rintro _ ⟨x, hx, rfl⟩
    exact (hg x hx).2⟩
  have hSr : (S (k + 1)).val ≤ r.side := (hle (k + 1)).trans hqr.1
  rcases hf2 (S k) k with h | ⟨G, hG, hGN, s, hs1, hs2, b, hb, hbs⟩
  · rw [hk] at h
    obtain ⟨x, hx, hxδ⟩ := h H ⟨r, hSr, hKH, a, ha, har⟩
    exact (hx.2.not_gt hxδ).elim
  · rw [hk] at hs2 hGN
    rw [← hSs] at hs1
    have hab : a = b := by
      by_contra hne
      refine hA a ha b hb hne ⟨⟨r.side, r.colours ∪ G, r.isSide, r.finite.union hG.1, ?_, ?_⟩,
        ⟨har.1, har.2.trans subset_union_left⟩, hbs.1.trans (hs1.le.trans hSr), ?_⟩
      · rintro x (hx | hx)
        · exact r.mem_side x hx
        · exact (hs1.le.trans hSr).2 (s.mem_side x (hs2 ▸ mem_union_right _ hx))
      · have hKG (x) (hx : x ∈ K ∪ G) (y) (hy : y ∈ K ∪ G) : x.2 = y.2 → ¬ x.1 < y.1 :=
          s.not_lt x (hs2 ▸ hx) y (hs2 ▸ hy)
        intro x hx y hy hxy hlt
        rw [hKH, union_assoc, union_comm H, ← union_assoc] at hx hy
        rcases hx with hx | hx <;> rcases hy with hy | hy
        · exact hKG x hx y hy hxy hlt
        · rcases hx with hx | hx
          · exact r.not_lt x hx.1 y hy.1 hxy hlt
          · refine hGN x hx (g y) (mem_image_of_mem g hy) ?_
            exact hT.lt_of_ht hlt.le (hg y hy).1 ((hG.2 x hx).trans_eq (hg y hy).2.symm)
        · have h1 : ht y.1 < δ := by
            rcases hy with hy | hy
            exacts [hy.2, hG.2 y hy]
          exact ((hT.lt _ _ hlt).trans h1).not_ge hx.2
        · exact r.not_lt x hx.1 y hy.1 hxy hlt
      · exact hbs.2.trans (hs2.subset.trans (union_subset_union_left _ fun x hx ↦ hx.1))
    refine mem_iUnion₂.2 ⟨((S (k + 1)).val, K ∪ G), ⟨(S (k + 1)).property, hK.1.union hG.1, ?_⟩,
      ha, s, hs1, hs2, hab ▸ hbs⟩
    rintro x (hx | hx)
    exacts [hx.2, hG.2 x hx]

/-- The partial order of conditions satisfies Axiom A. -/
theorem isAxiomA (hT : IsTree ht) : IsAxiomA (Cond ht) :=
  ⟨{ leN := fun _ p q ↦ p ≤ q ∧ q.colours = p.colours
     refl := fun _ _ ↦ ⟨le_rfl, rfl⟩
     trans := fun _ {_ _ _} h k ↦ ⟨h.1.trans k.1, k.2.trans h.2⟩
     le_of_leN := fun _ {_ _} h ↦ h.1
     leN_of_succ := fun _ {_ _} h ↦ h
     fusion := fun f hf ↦ by
       have hc (n : ℕ) : (f n).colours = (f 0).colours := by
         induction n with
         | zero => rfl
         | succ n ih => exact (hf n).2.trans ih
       have hm : Monotone fun n ↦ (f n).side := monotone_nat_of_le_succ fun n ↦ (hf n).1.1
       have hle (n : ℕ) : (f n).side ≤ (⋃ n, (f n).side.1, ⋃ n, (f n).side.2) :=
         ⟨subset_iUnion (fun n ↦ (f n).side.1) n, subset_iUnion (fun n ↦ (f n).side.2) n⟩
       exact ⟨⟨_, (f 0).colours, isSide_iSup (fun n ↦ (f n).isSide) hm, (f 0).finite,
         fun x hx ↦ (hle 0).2 ((f 0).mem_side x hx), (f 0).not_lt⟩,
         fun n ↦ ⟨⟨hle n, (hc n).subset⟩, (hc n).symm⟩⟩
     countable_compat := fun p _ A hA ↦ by
       obtain ⟨q, h1, h2, h3⟩ := exists_countable_compat hT hA p
       exact ⟨q, ⟨h1, h2⟩, h3⟩ }⟩

/-- Under the Proper Forcing Axiom a tree of height at most `ω₁` with countable levels is covered by
disjoint tails and countably many antichains. -/
theorem exists_tails (h : PFA) (hT : IsTree ht) : ∃ (R : Set (Set T)) (E : ℕ → Set T),
    (∀ c ∈ R, IsTail ht c) ∧ (∀ c ∈ R, ∀ d ∈ R, c ≠ d → Disjoint c d) ∧
      (∀ i, ∀ s ∈ E i, ∀ t ∈ E i, ¬ s < t) ∧ ∀ t, (∃ c ∈ R, t ∈ c) ∨ ∃ i, t ∈ E i := by
  classical
  let D (t : T) : Set (Cond ht) := {p | (∃ c ∈ p.side.1, t ∈ c) ∨ ∃ i, (t, i) ∈ p.colours}
  have : Nonempty (Cond ht) := ⟨⟨(∅, ∅), ∅, ⟨countable_empty, countable_empty, by simp, by simp,
    by simp⟩, finite_empty, by simp, by simp⟩⟩
  have hD (t : T) : IsUpperSet (D t) ∧ IsCofinal (D t) := by
    refine ⟨fun p q hpq ↦ ?_, fun p ↦ ?_⟩
    · rintro (⟨c, hc, htc⟩ | ⟨i, hi⟩)
      · exact .inl ⟨c, hpq.1.1 hc, htc⟩
      · exact .inr ⟨i, hpq.2 hi⟩
    · by_cases ht1 : ∃ c ∈ p.side.1, t ∈ c
      · exact ⟨p, .inl ht1, le_rfl⟩
      · push Not at ht1
        obtain ⟨i, hi⟩ := (p.finite.image Prod.snd).infinite_compl.nonempty
        have hi' (x) (hx : x ∈ p.colours) : x.2 ≠ i := fun he ↦ hi ⟨x, hx, he⟩
        refine ⟨⟨(p.side.1, insert t p.side.2), insert (t, i) p.colours, ⟨p.isSide.countable_fst,
          p.isSide.countable_snd.insert _, p.isSide.tail, p.isSide.disjoint, fun c hc ↦ ?_⟩,
          p.finite.insert _, ?_, ?_⟩, .inr ⟨i, mem_insert _ _⟩,
          ⟨le_rfl, subset_insert _ _⟩, subset_insert _ _⟩
        · refine disjoint_left.2 fun s hs ↦ ?_
          rintro (rfl | hs')
          · exact ht1 c hc hs
          · exact disjoint_left.1 (p.isSide.avoid c hc) hs hs'
        · rintro x (rfl | hx)
          · exact mem_insert _ _
          · exact mem_insert_of_mem _ (p.mem_side x hx)
        · rintro x (rfl | hx) y (rfl | hy) hxy
          · exact lt_irrefl _
          · exact (hi' y hy hxy.symm).elim
          · exact (hi' x hx hxy).elim
          · exact p.not_lt x hx y hy hxy
  have hcard : #(range D) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    have h1 : (⋃ α : OmegaOne, ht ⁻¹' {α}) = Set.univ :=
      eq_univ_of_forall fun t ↦ mem_iUnion.2 ⟨ht t, rfl⟩
    have h2 : #OmegaOne = ℵ₁ := by
      rw [show OmegaOne = (Ordinal.omega 1 : Ordinal.{0}).ToType from rfl, mk_toType,
        Ordinal.card_omega]
    rw [← mk_univ, ← h1]
    refine (mk_iUnion_le _).trans ?_
    rw [h2]
    refine (mul_le_mul' le_rfl (ciSup_le' fun α ↦ (hT.countable α).le_aleph0)).trans ?_
    exact (mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero).le
  obtain ⟨G, ⟨-, hG, -⟩, hGD⟩ := h (Cond ht) (isProper_of_isAxiomA (isAxiomA hT)) (range D)
    (by rintro _ ⟨t, rfl⟩; exact hD t) hcard
  refine ⟨⋃ p ∈ G, p.side.1, fun i ↦ {t | ∃ p ∈ G, (t, i) ∈ p.colours}, fun c hc ↦ ?_,
    fun c hc d hd hne ↦ ?_, ?_, fun t ↦ ?_⟩
  · obtain ⟨p, -, hc⟩ := mem_iUnion₂.1 hc
    exact p.isSide.tail c hc
  · obtain ⟨p, hp, hc⟩ := mem_iUnion₂.1 hc
    obtain ⟨q, hq, hd⟩ := mem_iUnion₂.1 hd
    obtain ⟨r, -, hpr, hqr⟩ := hG p hp q hq
    exact r.isSide.disjoint c (hpr.1.1 hc) d (hqr.1.1 hd) hne
  · rintro i s ⟨p, hp, hs⟩ t ⟨q, hq, ht'⟩
    obtain ⟨r, -, hpr, hqr⟩ := hG p hp q hq
    exact r.not_lt _ (hpr.2 hs) _ (hqr.2 ht') rfl
  · obtain ⟨p, hp, h1 | ⟨i, hi⟩⟩ := hGD (D t) (mem_range_self t)
    · obtain ⟨c, hc, htc⟩ := h1
      exact .inl ⟨c, mem_iUnion₂.2 ⟨p, hp, hc⟩, htc⟩
    · exact .inr ⟨i, p, hp, hi⟩

end TopologyByExample.OpenProblems.Resolved.TreeTails
