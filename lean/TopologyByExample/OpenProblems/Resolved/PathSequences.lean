/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
import Mathlib.Data.Set.Card
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn

/-!
# Convergent sequences of paths in a tree

A family `P` of subsets of a set `T` is called a family of paths for a relation `r` on `T` if its
members are chains and are closed under passing from `t` to `u` with `r t u`, and if `r` has no
infinite strictly increasing sequences. The set `T` is thought of as a tree in which `r t u` says
that `t` lies above `u`.

If `A` is a set of paths, there is a countable subset `C` of `A` such that every `a` in `A` belongs
to `C` or contains the pointwise limit of a sequence in `C`. For the proof, close a point of `A` off
under two operations. The first one adds for `c` countably many members of `A` which realize the
first `ω` traces of members of `A` on `c`. The second one adds for `c` and `c'` a set of members of
`A` whose pairwise intersections are `c ∩ c'` and which is countably infinite or maximal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.PathSequences

/-- A family of paths. -/
public structure IsPaths {T : Type*} (r : T → T → Prop) (P : Set (Set T)) : Prop where
  /-- Paths are chains. -/
  chain : ∀ s ∈ P, ∀ t ∈ s, ∀ u ∈ s, r t u ∨ r u t
  /-- Paths are closed under passing to earlier elements. -/
  up : ∀ s ∈ P, ∀ t ∈ s, ∀ u, r t u → u ∈ s
  /-- There are no infinite strictly increasing sequences. -/
  wf : ∀ f : ℕ → T, (∀ n, r (f n) (f (n + 1))) → ∃ n, r (f (n + 1)) (f n)

/-- Pointwise convergence of a sequence of sets. -/
@[expose] public def Converges {T : Type*} (s : ℕ → Set T) (u : Set T) : Prop :=
  ∀ t, ∃ N, ∀ n ≥ N, t ∈ s n ↔ t ∈ u

variable {T : Type*} {r : T → T → Prop} {P : Set (Set T)}

theorem converges_of_almostDisjoint {s : ℕ → Set T} {u : Set T}
    (h : ∀ t ∈ u, ∃ N, ∀ n ≥ N, t ∈ s n) (h' : ∀ m n, m < n → ∀ t, t ∈ s m → t ∈ s n → t ∈ u) :
    Converges s u := by
  intro t
  by_cases ht : t ∈ u
  · exact (h t ht).imp fun N hN n hn ↦ iff_of_true (hN n hn) ht
  by_cases hs : ∃ m, t ∈ s m
  · obtain ⟨m, hm⟩ := hs
    exact ⟨m + 1, fun n hn ↦ iff_of_false (fun h ↦ ht (h' m n hn t hm h)) ht⟩
  · exact ⟨0, fun n _ ↦ iff_of_false (fun h ↦ hs ⟨n, h⟩) ht⟩

/-- Paths whose traces on a path increase strictly converge to the union of the traces. -/
theorem converges_of_strictMono (hP : IsPaths r P) {s : Set T} (hs : s ∈ P) {a : ℕ → Set T}
    (ha : ∀ n, a n ∈ P) (hm : StrictMono fun n ↦ a n ∩ s) : Converges a (⋃ n, a n ∩ s) := by
  refine converges_of_almostDisjoint (fun t ht ↦ ?_) fun m n hmn t htm htn ↦ ?_
  · obtain ⟨N, hN⟩ := mem_iUnion.1 ht
    exact ⟨N, fun n hn ↦ (hm.monotone hn hN).1⟩
  · by_contra htu
    have hts : t ∉ s := fun h ↦ htu (mem_iUnion.2 ⟨m, htm, h⟩)
    obtain ⟨e, he, hem⟩ := exists_of_ssubset (hm hmn)
    rcases hP.chain _ (ha n) t htn e he.1 with h | h
    · exact hem ⟨hP.up _ (ha m) t htm e h, he.2⟩
    · exact hts (hP.up s hs e he.2 t h)

/-- Paths with constant pairwise intersections converge to the intersection. -/
theorem converges_of_inter_eq {a : ℕ → Set T} {p : Set T} (ha : ∀ m n, m ≠ n → a m ∩ a n = p) :
    Converges a p :=
  converges_of_almostDisjoint
    (fun t ht ↦ ⟨0, fun n _ ↦ (ha n (n + 1) (Nat.lt_succ_self n).ne ▸ ht : t ∈ a n ∩ a (n + 1)).1⟩)
    fun m n hmn _ h h' ↦ ha m n hmn.ne ▸ ⟨h, h'⟩

theorem inter_total (hP : IsPaths r P) {c a b : Set T} (hc : c ∈ P) (ha : a ∈ P) (hb : b ∈ P) :
    c ∩ a ⊆ c ∩ b ∨ c ∩ b ⊆ c ∩ a := by
  by_contra! h
  obtain ⟨⟨x, hx, hx'⟩, y, hy, hy'⟩ := And.imp not_subset.1 not_subset.1 h
  rcases hP.chain c hc x hx.1 y hy.1 with h | h
  · exact hy' ⟨hy.1, hP.up a ha x hx.2 y h⟩
  · exact hx' ⟨hx.1, hP.up b hb y hy.2 x h⟩

theorem not_strictAnti (hP : IsPaths r P) {c : Set T} (hc : c ∈ P) {a : ℕ → Set T}
    (ha : ∀ n, a n ∈ P) (h : ∀ n, c ∩ a (n + 1) ⊂ c ∩ a n) : False := by
  choose x hx hx' using fun n ↦ exists_of_ssubset (h n)
  have h1 (n : ℕ) : ¬ r (x (n + 1)) (x n) := fun hr ↦
    hx' n ⟨(hx n).1, hP.up _ (ha _) _ (hx (n + 1)).2 _ hr⟩
  obtain ⟨n, hn⟩ := hP.wf x fun n ↦
    (hP.chain c hc _ (hx n).1 _ (hx (n + 1)).1).resolve_right (h1 n)
  exact h1 n hn

/-- Countably many members of `A` realize the first `ω` traces on `c`. -/
theorem exists_traces (hP : IsPaths r P) {A : Set (Set T)} (hA : A ⊆ P) {c : Set T} (hc : c ∈ P) :
    ∃ G ⊆ A, G.Countable ∧ ∀ a ∈ A, (∃ g ∈ G, c ∩ g = c ∩ a) ∨
      ∃ g : ℕ → Set T, (∀ n, g n ∈ G) ∧ (StrictMono fun n ↦ g n ∩ c) ∧ ∀ n, g n ∩ c ⊆ a := by
  classical
  let N : Set (Set T) := (c ∩ ·) '' A
  have htot : ∀ p ∈ N, ∀ q ∈ N, p ⊆ q ∨ q ⊆ p := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    exact inter_total hP hc (hA ha) (hA hb)
  have hanti (f : ℕ → Set T) (hf : ∀ n, f n ∈ N) (h : ∀ n, f (n + 1) ⊂ f n) : False := by
    choose a ha hfa using hf
    obtain rfl : (fun n ↦ c ∩ a n) = f := funext hfa
    exact not_strictAnti hP hc (fun n ↦ hA (ha n)) h
  let D : Set (Set T) := {p ∈ N | {q ∈ N | q ⊂ p}.Finite}
  have hD : D.Countable := by
    refine (mapsTo_univ (fun p ↦ {q ∈ N | q ⊂ p}.ncard) D).countable_of_injOn
      (fun p hp q hq hpq ↦ ?_) (to_countable _)
    by_contra hne
    wlog h : p ⊆ q generalizing p q
    · exact this q hq p hp hpq.symm (Ne.symm hne) ((htot p hp.1 q hq.1).resolve_left h)
    have h1 : p ⊂ q := h.ssubset_of_ne hne
    refine (ncard_lt_ncard ?_ hq.2).ne hpq
    exact ⟨fun x hx ↦ ⟨hx.1, hx.2.trans h1⟩, fun h2 ↦ (h2 ⟨hp.1, h1⟩).2.ne rfl⟩
  choose! rep hrep hrep' using fun p (hp : p ∈ N) ↦ hp
  refine ⟨rep '' D, ?_, hD.image rep, fun a ha ↦ ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hrep p hp.1
  have hq : c ∩ a ∈ N := mem_image_of_mem _ ha
  by_cases hfin : {q ∈ N | q ⊂ c ∩ a}.Finite
  · exact .inl ⟨_, mem_image_of_mem rep ⟨hq, hfin⟩, hrep' _ hq⟩
  right
  have hinf : (D ∩ {q | q ⊂ c ∩ a}).Infinite := by
    intro hf
    have h1 (p : Set T) (hp : p ∈ N) (hpa : p ⊂ c ∩ a) (hpD : p ∉ D) :
        ∃ q ∈ N, q ⊂ c ∩ a ∧ q ∉ D ∧ q ⊂ p := by
      by_contra! h
      exact hpD ⟨hp, hf.subset fun q hq ↦
        ⟨by_contra fun hqD ↦ h q hq.1 (hq.2.trans hpa) hqD hq.2, hq.2.trans hpa⟩⟩
    obtain ⟨p, ⟨hp, hpa⟩, hpD⟩ : ({q ∈ N | q ⊂ c ∩ a} \ D).Nonempty := by
      by_contra hn
      refine hfin (hf.subset fun q hq ↦ ⟨?_, hq.2⟩)
      exact sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 hn) hq
    choose! next h2 h3 h4 h5 using h1
    have h6 (n : ℕ) : next^[n] p ∈ N ∧ next^[n] p ⊂ c ∩ a ∧ next^[n] p ∉ D := by
      induction n with
      | zero => exact ⟨hp, hpa, hpD⟩
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact ⟨h2 _ ih.1 ih.2.1 ih.2.2, h3 _ ih.1 ih.2.1 ih.2.2, h4 _ ih.1 ih.2.1 ih.2.2⟩
    refine hanti _ (fun n ↦ (h6 n).1) fun n ↦ ?_
    rw [Function.iterate_succ_apply']
    exact h5 _ (h6 n).1 (h6 n).2.1 (h6 n).2.2
  let f := hinf.natEmbedding
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· ⊂ ·) fun n ↦ (f n).val
  · have h1 (n : ℕ) : rep (f (g n)).val ∩ c = (f (g n)).val := by
      rw [inter_comm]
      exact hrep' _ (f (g n)).prop.1.1
    refine ⟨fun n ↦ rep (f (g n)).val, fun n ↦ mem_image_of_mem rep (f (g n)).prop.1, ?_, ?_⟩
    · intro m n hmn
      simp only [h1]
      exact hg m n hmn
    · exact fun n ↦ (h1 n).trans_subset ((f (g n)).prop.2.subset.trans inter_subset_right)
  · refine (hanti (fun n ↦ (f (g n)).val) (fun n ↦ (f (g n)).prop.1.1) fun n ↦ ?_).elim
    have h1 := (htot _ (f (g n)).prop.1.1 _ (f (g (n + 1))).prop.1.1)
    have h2 := hg n (n + 1) n.lt_succ_self
    have h3 : (f (g n)).val ≠ (f (g (n + 1))).val := fun h ↦
      n.lt_succ_self.ne (g.injective (f.injective (Subtype.ext h)))
    exact (h1.resolve_left fun h ↦ h2 (h.ssubset_of_ne h3)).ssubset_of_ne h3.symm

/-- A set of members of `A` containing `p` with pairwise intersections `p` which is countably
infinite or countable and maximal. -/
theorem exists_fan (A : Set (Set T)) (p : Set T) : ∃ H ⊆ A, H.Countable ∧ (∀ a ∈ H, p ⊆ a) ∧
    (∀ a ∈ H, ∀ b ∈ H, a ≠ b → a ∩ b = p) ∧
    (H.Infinite ∨ ∀ a ∈ A, p ⊆ a → a ∉ H → ∃ b ∈ H, a ∩ b ≠ p) := by
  let S : Set (Set (Set T)) := {H | H ⊆ A ∧ (∀ a ∈ H, p ⊆ a) ∧
    ∀ a ∈ H, ∀ b ∈ H, a ≠ b → a ∩ b = p}
  obtain ⟨H, hH⟩ : ∃ H, Maximal (· ∈ S) H := by
    refine zorn_subset S fun c hc hch ↦ ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_, ?_⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro a ⟨s, hs, ha⟩
      exact (hc hs).2.1 a ha
    · rintro a ⟨s, hs, ha⟩ b ⟨t, ht, hb⟩ hab
      rcases hch.total hs ht with h | h
      · exact (hc ht).2.2 a (h ha) b hb hab
      · exact (hc hs).2.2 a ha b (h hb) hab
  by_cases hc : H.Countable
  · refine ⟨H, hH.prop.1, hc, hH.prop.2.1, hH.prop.2.2, .inr fun a ha hpa haH ↦ ?_⟩
    by_contra! h
    refine haH (hH.le_of_ge (y := insert a H) ⟨insert_subset ha hH.prop.1, ?_, ?_⟩
      (subset_insert a H) (mem_insert a H))
    · rintro b (rfl | hb)
      exacts [hpa, hH.prop.2.1 b hb]
    · rintro b (rfl | hb) b' (rfl | hb') hne
      · exact (hne rfl).elim
      · exact h b' hb'
      · exact inter_comm _ _ ▸ h b hb
      · exact hH.prop.2.2 b hb b' hb' hne
  · have hi : H.Infinite := fun h ↦ hc h.countable
    let f := hi.natEmbedding
    have h1 : range (fun n ↦ (f n).val) ⊆ H := range_subset_iff.2 fun n ↦ (f n).prop
    refine ⟨range fun n ↦ (f n).val, h1.trans hH.prop.1, countable_range _,
      fun a ha ↦ hH.prop.2.1 a (h1 ha), fun a ha b hb ↦ hH.prop.2.2 a (h1 ha) b (h1 hb), .inl ?_⟩
    exact infinite_range_of_injective (Subtype.val_injective.comp f.injective)

/-- Every set `A` of paths has a countable subset `C` such that each member of `A` belongs to `C` or
contains the limit of a sequence in `C`. -/
public theorem exists_countable (hP : IsPaths r P) {A : Set (Set T)} (hA : A ⊆ P) :
    ∃ C ⊆ A, C.Countable ∧ ∀ a ∈ A, a ∈ C ∨
      ∃ (c : ℕ → Set T) (u : Set T), (∀ n, c n ∈ C) ∧ Converges c u ∧ u ⊆ a := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨a₀, ha₀⟩
  · exact ⟨∅, subset_rfl, countable_empty, by simp⟩
  choose! G hGA hGc hG using fun c (hc : c ∈ A) ↦ exists_traces hP hA (hA hc)
  choose H hHA hHc hHp hHi hH using fun p ↦ exists_fan A p
  let step (S : Set (Set T)) : Set (Set T) :=
    S ∪ ((⋃ c ∈ S, G c) ∪ ⋃ c ∈ S, ⋃ c' ∈ S, H (c ∩ c'))
  let C (n : ℕ) : Set (Set T) := step^[n] {a₀}
  have hsucc (n : ℕ) : C (n + 1) = step (C n) := Function.iterate_succ_apply' step n _
  have hmono : Monotone C := monotone_nat_of_le_succ fun n ↦ by
    rw [hsucc]
    exact subset_union_left
  have hCA (n : ℕ) : C n ⊆ A ∧ (C n).Countable := by
    induction n with
    | zero => exact ⟨singleton_subset_iff.2 ha₀, countable_singleton a₀⟩
    | succ n ih =>
      rw [hsucc]
      refine ⟨union_subset ih.1 (union_subset (iUnion₂_subset fun c hc ↦ hGA c (ih.1 hc))
        (iUnion₂_subset fun c _ ↦ iUnion₂_subset fun c' _ ↦ hHA _)), ih.2.union
          ((ih.2.biUnion fun c hc ↦ hGc c (ih.1 hc)).union
            (ih.2.biUnion fun c _ ↦ ih.2.biUnion fun c' _ ↦ hHc _))⟩
  have hGC {c : Set T} (hc : c ∈ ⋃ n, C n) : G c ⊆ ⋃ n, C n := by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    refine Subset.trans ?_ (subset_iUnion C (n + 1))
    rw [hsucc]
    exact subset_union_of_subset_right (subset_union_of_subset_left (subset_biUnion_of_mem hn) _) _
  have hHC {c c' : Set T} (hc : c ∈ ⋃ n, C n) (hc' : c' ∈ ⋃ n, C n) :
      H (c ∩ c') ⊆ ⋃ n, C n := by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    obtain ⟨n', hn'⟩ := mem_iUnion.1 hc'
    refine Subset.trans ?_ (subset_iUnion C (max n n' + 1))
    rw [hsucc]
    refine subset_union_of_subset_right (subset_union_of_subset_right ?_ _) _
    exact subset_iUnion₂_of_subset c (hmono (le_max_left _ _) hn)
      (subset_iUnion₂_of_subset c' (hmono (le_max_right _ _) hn') subset_rfl)
  have hCA' : ⋃ n, C n ⊆ A := iUnion_subset fun n ↦ (hCA n).1
  refine ⟨⋃ n, C n, hCA', countable_iUnion fun n ↦ (hCA n).2, fun a ha ↦ ?_⟩
  by_cases haC : a ∈ ⋃ n, C n
  · exact .inl haC
  right
  by_cases hatt : ∃ c ∈ ⋃ n, C n, ∀ c' ∈ ⋃ n, C n, a ∩ c' ⊆ a ∩ c
  · obtain ⟨c, hc, hmax⟩ := hatt
    rcases hG c (hCA' hc) a ha with ⟨g, hg, hga⟩ | ⟨g, hg, hgm, hga⟩
    · have hHg := hHC hc (hGC hc hg)
      rcases hH (c ∩ g) with hi | hi
      · let f := hi.natEmbedding
        refine ⟨fun n ↦ (f n).val, c ∩ g, fun n ↦ hHg (f n).prop, converges_of_inter_eq
          fun m n hmn ↦ hHi _ _ (f m).prop _ (f n).prop fun h ↦
            hmn (f.injective (Subtype.ext h)), hga ▸ inter_subset_right⟩
      · obtain ⟨b, hb, hab⟩ := hi a ha (hga ▸ inter_subset_right) fun h ↦ haC (hHg h)
        refine (hab (subset_antisymm ?_ (subset_inter (hga ▸ inter_subset_right)
          (hHp _ b hb)))).elim
        rw [hga, inter_comm c a]
        exact hmax b (hHg hb)
    · exact ⟨g, _, fun n ↦ hGC hc (hg n), converges_of_strictMono hP (hA (hCA' hc))
        (fun n ↦ hA (hCA' (hGC hc (hg n)))) hgm, iUnion_subset hga⟩
  · push Not at hatt
    choose! next h1 h2 using hatt
    have h3 (n : ℕ) : next^[n] a₀ ∈ ⋃ n, C n := by
      induction n with
      | zero => exact mem_iUnion.2 ⟨0, rfl⟩
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact h1 _ ih
    refine ⟨fun n ↦ next^[n] a₀, _, h3, converges_of_strictMono hP (hA ha)
      (fun n ↦ hA (hCA' (h3 n))) (strictMono_nat_of_lt_succ fun n ↦ ?_),
      iUnion_subset fun n ↦ inter_subset_right⟩
    rw [Function.iterate_succ_apply', inter_comm, inter_comm (next _)]
    have h4 := h2 _ (h3 n)
    exact ⟨(inter_total hP (hA ha) (hA (hCA' (h3 n))) (hA (hCA' (h1 _ (h3 n))))).resolve_right h4,
      h4⟩

end TopologyByExample.OpenProblems.Resolved.PathSequences
