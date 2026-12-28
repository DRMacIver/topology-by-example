/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinTreeSilver

/-!
# Trees with levels of size at most `ℵ₁` under the Proper Forcing Axiom

The partial order of conditions for a tree with levels of size at most `ℵ₁` satisfies Baumgartner's
Axiom A if the continuum is larger than `ℵ₁`. Hence, under the Proper Forcing Axiom, there is an
increasing `ω₁`-sequence of levels such that all nodes on these levels are covered by countably many
antichains and by disjoint tails of cofinal branches; the first node of each tail belongs to one of
the antichains as well.

This is a form of two theorems of J. E. Baumgartner on trees of height `ω₁` and `ω₂` with levels of
size at most `ℵ₁`; see *Applications of the proper forcing axiom*, Handbook of Set-Theoretic
Topology (1984), Section 7.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

open SetTheory

variable {I κ T : Type} [LinearOrder I] [LinearOrder κ] [PartialOrder T] {ht : T → κ}
  {A : Set (Cond I ht)} {σ : Side I ht}

/-- Countably many properties that persist and can be achieved can be achieved together. -/
theorem Side.exists_all {ι : Type} [Countable ι] {Q : ι → Side I ht → Prop}
    (hmono : ∀ e σ τ, σ ≤ τ → Q e σ → Q e τ) (h : ∀ e σ, ∃ τ, σ ≤ τ ∧ Q e τ) (σ : Side I ht) :
    ∃ τ, σ ≤ τ ∧ ∀ e, Q e τ := by
  classical
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat ι
  have h' (n : ℕ) (σ : Side I ht) : ∃ τ, σ ≤ τ ∧ ∀ e, c e = n → Q e τ := by
    by_cases he : ∃ e, c e = n
    · obtain ⟨e, rfl⟩ := he
      obtain ⟨τ, hτ, hQ⟩ := h e σ
      exact ⟨τ, hτ, fun e' he' ↦ hc he' ▸ hQ⟩
    · exact ⟨σ, le_rfl, fun e h ↦ (he ⟨e, h⟩).elim⟩
  choose g hg hQ using h'
  let f : ℕ → Side I ht := fun n ↦ Nat.rec σ (fun n τ ↦ g n τ) n
  obtain ⟨τ, hτ, -⟩ := Side.exists_iSup f (monotone_nat_of_le_succ fun n ↦ hg n _)
  exact ⟨τ, hτ 0, fun e ↦ hmono e _ _ (hτ (c e + 1)) (hQ (c e) _ e rfl)⟩

/-- After extending the side, extensions by `k` nodes reach only countably many members of an
antichain. -/
theorem exists_countable_hit (hc : ℵ₁ < (𝔠 : Cardinal.{0})) (hT : IsThinTree ht)
    (hI : CountablyBounded I) [Nonempty I] (hA : IsForcingAntichain A) (k : ℕ) {K : Set (T × ℕ)}
    (hK : K.Finite) (σ : Side I ht) : ∃ τ, σ ≤ τ ∧ ∃ A' : Set (Cond I ht), A'.Countable ∧
      ∀ (L : Fin k → T × ℕ) a, Hit A τ K L a → a ∈ A' := by
  induction k generalizing K σ with
  | zero =>
    have h := not_large (σ := σ) (k := 0) hc hT hI hA hK
    simp only [Large, Big] at h
    push Not at h
    obtain ⟨τ, hτ, E, -, A', hA', h⟩ := h
    refine ⟨τ, hτ, A', hA', fun L a hL ↦ ?_⟩
    by_contra ha
    obtain ⟨i, -⟩ := h L a hL ha
    exact i.elim0
  | succ k ih =>
    have h := not_large (σ := σ) (k := k + 1) hc hT hI hA hK
    simp only [Large, Big] at h
    push Not at h
    obtain ⟨τ, hτ, E, hE, A', hA', h⟩ := h
    have := hE.to_subtype
    obtain ⟨υ, hυ, hυ'⟩ := Side.exists_all (Q := fun (e : E × ℕ) τ ↦
      ∃ A' : Set (Cond I ht), A'.Countable ∧ ∀ (L : Fin k → T × ℕ) a,
        Hit A τ (insert (e.1.val, e.2) K) L a → a ∈ A')
      (fun e σ τ hst ⟨B, hB, h⟩ ↦ ⟨B, hB, fun L a hL ↦ h L a (hL.anti hst)⟩)
      (fun e σ ↦ ih (hK.insert _) σ) τ
    choose B hB hB' using hυ'
    refine ⟨υ, hτ.trans hυ, A' ∪ ⋃ e, B e, hA'.union (countable_iUnion hB), fun L a hL ↦ ?_⟩
    by_cases ha : a ∈ A'
    · exact .inl ha
    obtain ⟨i, hi⟩ := h L a (hL.anti hυ) ha
    refine .inr (mem_iUnion.2 ⟨(⟨_, hi⟩, (L i).2), hB' _ (L ∘ i.succAbove) a ?_⟩)
    have he : insert (L i) K ∪ range (L ∘ i.succAbove) = K ∪ range L := by
      ext x
      constructor
      · rintro ((rfl | hx) | ⟨j, rfl⟩)
        exacts [.inr (mem_range_self i), .inl hx, .inr (mem_range_self _)]
      · rintro (hx | ⟨j, rfl⟩)
        · exact .inl (.inr hx)
        · rcases eq_or_ne j i with rfl | hj
          · exact .inl (.inl rfl)
          · obtain ⟨l, rfl⟩ := Fin.exists_succAbove_eq hj
            exact .inr ⟨l, rfl⟩
    have h' : Hit A υ (insert (L i) K) (L ∘ i.succAbove) a := by
      unfold Hit
      rw [he]
      exact hL
    exact h'

/-- The side of a condition can be extended so that the condition becomes compatible with only
countably many members of an antichain. -/
theorem exists_countable_compat (hc : ℵ₁ < (𝔠 : Cardinal.{0})) (hT : IsThinTree ht)
    (hI : CountablyBounded I) [Nonempty I] (hA : IsForcingAntichain A) (p : Cond I ht) :
    ∃ q : Cond I ht, p ≤ q ∧ q.colours = p.colours ∧ {a ∈ A | Compatible q a}.Countable := by
  obtain ⟨τ, hτ, h⟩ := Side.exists_all (Q := fun (k : ℕ) τ ↦
    ∃ A' : Set (Cond I ht), A'.Countable ∧ ∀ (L : Fin k → T × ℕ) a,
      Hit A τ p.colours L a → a ∈ A')
    (fun e σ τ hst ⟨B, hB, h⟩ ↦ ⟨B, hB, fun L a hL ↦ h L a (hL.anti hst)⟩)
    (fun k σ ↦ exists_countable_hit hc hT hI hA k p.finite σ) p.side
  choose B hB hB' using h
  refine ⟨⟨τ, p.colours, p.finite, p.fits.mono hτ⟩, ⟨hτ, subset_rfl⟩, rfl,
    (countable_iUnion hB).mono ?_⟩
  rintro a ⟨ha, r, hqr, har⟩
  have := r.finite.to_subtype
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin r.colours
  have he : p.colours ∪ range (fun i ↦ (e.symm i).val) = r.colours := by
    have h1 : range (fun i ↦ (e.symm i).val) = r.colours := by
      rw [show (fun i ↦ (e.symm i).val) = Subtype.val ∘ e.symm from rfl,
        e.symm.surjective.range_comp, Subtype.range_coe]
    rw [h1, union_eq_right]
    exact hqr.2
  refine mem_iUnion.2 ⟨k, hB' k (fun i ↦ (e.symm i).val) a ⟨ha, r.side, hqr.1, ?_⟩⟩
  rw [he]
  exact ⟨r.fits, har.1, har.2⟩

/-- The conditions satisfy Axiom A if the continuum is larger than `ℵ₁`. -/
theorem isAxiomA (hc : ℵ₁ < (𝔠 : Cardinal.{0})) (hT : IsThinTree ht) (hI : CountablyBounded I)
    [Nonempty I] : IsAxiomA (Cond I ht) :=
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
       obtain ⟨τ, hτ, -⟩ := Side.exists_iSup (fun n ↦ (f n).side)
         (monotone_nat_of_le_succ fun n ↦ (hf n).1.1)
       exact ⟨⟨τ, (f 0).colours, (f 0).finite, (f 0).fits.mono (hτ 0)⟩,
         fun n ↦ ⟨⟨hτ n, (hc n).subset⟩, (hc n).symm⟩⟩
     countable_compat := fun p _ A hA ↦ by
       obtain ⟨q, h1, h2, h3⟩ := exists_countable_compat hc hT hI hA p
       exact ⟨q, ⟨h1, h2⟩, h3⟩ }⟩

variable (I ht) in
/-- An increasing sequence of levels, indexed by a cofinal subset of `I`, whose nodes are covered by
countably many antichains and by disjoint tails of cofinal branches. -/
structure Covering (ψ : I → κ) where
  /-- The chosen levels with their indices. -/
  levels : Set (I × κ)
  /-- The branches, each with the level on which its tail begins. -/
  tails : Set ((κ → T) × κ)
  /-- The antichains. -/
  colour : ℕ → Set T
  chain : ∀ u ∈ levels, ∀ v ∈ levels, u = v ∨ Below u v ∨ Below v u
  exists_level : ∀ i, ∃ u ∈ levels, i ≤ u.1 ∧ ψ i ≤ u.2
  branch : ∀ r ∈ tails, IsBranch ht r.1
  mem : ∀ r ∈ tails, ∃ u ∈ levels, u.2 = r.2
  split : ∀ r ∈ tails, ∀ s ∈ tails, r ≠ s → r.1 (max r.2 s.2) ≠ s.1 (max r.2 s.2)
  not_lt : ∀ n, ∀ s ∈ colour n, ∀ t ∈ colour n, ¬ s < t
  cover : ∀ u ∈ levels, ∀ t, ht t = u.2 →
    (∃ n, t ∈ colour n) ∨ ∃ r ∈ tails, r.2 < u.2 ∧ r.1 u.2 = t

/-- The conditions that decide the `ξ`-th node on the `i`-th level. -/
def decides (ψ : I → κ) (e : κ → I → T) (p : I × I) : Set (Cond I ht) :=
  {q | (∃ u ∈ q.side.levels, p.1 ≤ u.1 ∧ ψ p.1 ≤ u.2) ∧ ∀ u ∈ q.side.levels, u.1 = p.1 →
    ht (e u.2 p.2) = u.2 → (∃ n, (e u.2 p.2, n) ∈ q.colours) ∨
      ∃ r ∈ q.side.tails, r.2 < u.2 ∧ r.1 u.2 = e u.2 p.2}

theorem isUpperSet_decides (ψ : I → κ) (e : κ → I → T) (p : I × I) :
    IsUpperSet (decides (ht := ht) ψ e p) := by
  rintro q q' hqq ⟨⟨v, hv, hv1, hv2⟩, h⟩
  refine ⟨⟨v, Side.levels_subset hqq.1 hv, hv1, hv2⟩, fun u hu hup he ↦ ?_⟩
  by_cases hu' : u ∈ q.side.levels
  · rcases h u hu' hup he with ⟨n, hn⟩ | ⟨r, hr, h'⟩
    exacts [.inl ⟨n, hqq.2 hn⟩, .inr ⟨r, Side.tails_subset hqq.1 hr, h'⟩]
  · exact absurd (hup ▸ (Side.below_of_notMem hqq.1 hu hu' hv).1) hv1.not_gt

theorem isCofinal_decides (hT : IsThinTree ht) (hI : CountablyBounded I) (ψ : I → κ)
    (e : κ → I → T) (p : I × I) : IsCofinal (decides (ht := ht) ψ e p) := by
  classical
  intro q
  obtain ⟨x, hx⟩ := hT.bounded (insert (ψ p.1) q.side.heights)
    (q.side.countable_heights.insert _)
  obtain ⟨τ, hτ, i, hi, hτl⟩ := Side.exists_level hI q.side
    (fun y hy ↦ hx y (mem_insert_of_mem _ hy)) p.1
  have h1 : ∃ u ∈ τ.levels, p.1 ≤ u.1 ∧ ψ p.1 ≤ u.2 :=
    ⟨(i, x), hτl ▸ mem_insert _ _, hi.le, (hx _ (mem_insert _ _)).le⟩
  by_cases hu : ∃ u ∈ τ.levels, u.1 = p.1 ∧ ht (e u.2 p.2) = u.2 ∧
      ¬ ∃ r ∈ τ.tails, r.2 < u.2 ∧ r.1 u.2 = e u.2 p.2
  · obtain ⟨u, hu, hup, he, hr⟩ := hu
    obtain ⟨n, hn⟩ := (q.finite.image Prod.snd).infinite_compl.nonempty
    have hn' (x) (hx : x ∈ q.colours) : x.2 ≠ n := fun he ↦ hn ⟨x, hx, he⟩
    have hq := q.fits.mono hτ
    refine ⟨⟨τ, insert (e u.2 p.2, n) q.colours, q.finite.insert _, ⟨?_, ?_, ?_⟩⟩, ⟨h1, ?_⟩,
      hτ, subset_insert _ _⟩
    · rintro y (rfl | hy)
      exacts [⟨u, hu, he.symm⟩, hq.level y hy]
    · rintro y (rfl | hy) r hrt hlt
      · simp only [he] at hlt ⊢
        exact fun h ↦ hr ⟨r, hrt, hlt, h⟩
      · exact hq.free y hy r hrt hlt
    · rintro y (rfl | hy) z (rfl | hz) hyz
      · exact lt_irrefl _
      · exact (hn' z hz hyz.symm).elim
      · exact (hn' y hy hyz).elim
      · exact hq.not_lt y hy z hz hyz
    · intro v hv hvp _
      have hvu : v = u := by
        rcases τ.chain v hv u hu with h | h | h
        exacts [h, (h.1.ne (hvp.trans hup.symm)).elim, (h.1.ne (hup.trans hvp.symm)).elim]
      exact .inl ⟨n, hvu ▸ mem_insert _ _⟩
  · push Not at hu
    exact ⟨⟨τ, q.colours, q.finite, q.fits.mono hτ⟩, ⟨h1, fun u hu' hup he ↦
      .inr (hu u hu' hup he)⟩, hτ, subset_rfl⟩

/-- Under the Proper Forcing Axiom a tree with levels of size at most `ℵ₁` has a covering. -/
theorem nonempty_covering (hc : ℵ₁ < (𝔠 : Cardinal.{0})) (h : PFA) (hT : IsThinTree ht)
    (hI : CountablyBounded I) [Nonempty I] [Nonempty T] (hcard : #I = ℵ₁) (ψ : I → κ) :
    Nonempty (Covering I ht ψ) := by
  classical
  have he (x : κ) : ∃ e : I → T, ∀ t, ht t = x → ∃ ξ, e ξ = t := by
    have h1 : #(ht ⁻¹' {x}) ≤ #I := hcard ▸ hT.card_le x
    obtain ⟨g⟩ := h1
    exact ⟨Function.extend g Subtype.val fun _ ↦ Classical.arbitrary T,
      fun t ht' ↦ ⟨g ⟨t, ht'⟩, g.injective.extend_apply _ _ _⟩⟩
  choose e he using he
  have : Nonempty (Cond I ht) := ⟨⟨⟨∅, ∅, countable_empty, countable_empty, by simp, by simp,
    by simp, by simp⟩, ∅, finite_empty, ⟨by simp, by simp, by simp⟩⟩⟩
  have hle : #(range (decides (ht := ht) ψ e)) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, hcard, mul_eq_self (aleph0_le_aleph 1)]
  obtain ⟨G, ⟨-, hG, hGd⟩, hGD⟩ := h (Cond I ht) (isProper_of_isAxiomA (isAxiomA hc hT hI))
    (range (decides ψ e)) (by
      rintro _ ⟨p, rfl⟩
      exact ⟨isUpperSet_decides ψ e p, isCofinal_decides hT hI ψ e p⟩) hle
  refine ⟨⟨⋃ p ∈ G, p.side.levels, ⋃ p ∈ G, p.side.tails,
    fun n ↦ {t | ∃ p ∈ G, (t, n) ∈ p.colours}, fun u hu v hv ↦ ?_, fun i ↦ ?_, fun r hr ↦ ?_,
    fun r hr ↦ ?_, fun r hr s hs hrs ↦ ?_, ?_, fun u hu t ht' ↦ ?_⟩⟩
  · obtain ⟨p, hp, hu⟩ := mem_iUnion₂.1 hu
    obtain ⟨q, hq, hv⟩ := mem_iUnion₂.1 hv
    obtain ⟨r, -, hpr, hqr⟩ := hG p hp q hq
    exact r.side.chain u (Side.levels_subset hpr.1 hu) v (Side.levels_subset hqr.1 hv)
  · obtain ⟨p, hp, ⟨u, hu, h1⟩, -⟩ := hGD _ (mem_range_self (i, i))
    exact ⟨u, mem_iUnion₂.2 ⟨p, hp, hu⟩, h1⟩
  · obtain ⟨p, -, hr⟩ := mem_iUnion₂.1 hr
    exact p.side.branch r hr
  · obtain ⟨p, hp, hr⟩ := mem_iUnion₂.1 hr
    obtain ⟨u, hu, h⟩ := p.side.mem r hr
    exact ⟨u, mem_iUnion₂.2 ⟨p, hp, hu⟩, h⟩
  · obtain ⟨p, hp, hr⟩ := mem_iUnion₂.1 hr
    obtain ⟨q, hq, hs⟩ := mem_iUnion₂.1 hs
    obtain ⟨c, -, hpc, hqc⟩ := hG p hp q hq
    exact c.side.split r (Side.tails_subset hpc.1 hr) s (Side.tails_subset hqc.1 hs) hrs
  · rintro n s ⟨p, hp, hs⟩ t ⟨q, hq, ht'⟩
    obtain ⟨r, -, hpr, hqr⟩ := hG p hp q hq
    exact r.fits.not_lt _ (hpr.2 hs) _ (hqr.2 ht') rfl
  · obtain ⟨p, hp, hu⟩ := mem_iUnion₂.1 hu
    obtain ⟨ξ, rfl⟩ := he _ t ht'
    obtain ⟨q, hq, hqd⟩ := hGD _ (mem_range_self (u.1, ξ))
    obtain ⟨r, hr, hpr, hqr⟩ := hG p hp q hq
    rcases (isUpperSet_decides ψ e (u.1, ξ) hqr hqd).2 u (Side.levels_subset hpr.1 hu) rfl ht'
      with ⟨n, hn⟩ | ⟨s, hs, h1⟩
    · exact .inl ⟨n, r, hr, hn⟩
    · exact .inr ⟨s, mem_iUnion₂.2 ⟨r, hr, hs⟩, h1⟩

end TopologyByExample.OpenProblems.Resolved.ThinTrees
