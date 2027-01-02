/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Direct.Joint
public import TopologyByExample.Theorems.BorelGaps.Diagonal

/-!
# Direct countable separation for parametrised mutual orthogonals

Keep track of a family of pairs of parameters and a ground set on
which they resist countable separation. On smaller such conditions
we can fix the side admitting diagonal unions once and for all.
Refining the other side by one label at a time gives a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation.Direct

private abbrev Pair := Bool → ℕ → ℕ

/-- A countable list of colourings handles all pairs from R on K,
allowing finitely many errors in each colour. -/
private def Small {X : Type} (f : Bool → (ℕ → ℕ) → Set X) (R : Set Pair) (K : Set X) : Prop :=
  ∃ L : Set (X → Bool), L.Countable ∧ ∀ r ∈ R, ∃ c ∈ L,
    ∀ i, {x ∈ K | x ∈ f i (r i) ∧ c x ≠ i}.Finite

variable {X : Type} {f : Bool → (ℕ → ℕ) → Set X} {R S : Set Pair} {K V : Set X}

private theorem Small.mono (h : Small f R K) (hr : S ⊆ R) (hk : V ⊆ K) :
    Small f S V := by
  obtain ⟨L, hl, he⟩ := h
  refine ⟨L, hl, fun r hs ↦ ?_⟩
  obtain ⟨c, hc, ht⟩ := he r (hr hs)
  exact ⟨c, hc, fun i ↦ (ht i).subset fun _ h ↦ ⟨hk h.1, h.2⟩⟩

private theorem Small.union (h : Small f R K) (h' : Small f R V) : Small f R (K ∪ V) := by
  classical
  obtain ⟨L, hl, he⟩ := h
  obtain ⟨M, hm, he'⟩ := h'
  let join (p : (X → Bool) × (X → Bool)) (x : X) := if x ∈ K then p.1 x else p.2 x
  refine ⟨join '' (L ×ˢ M), (hl.prod hm).image _, fun r hr ↦ ?_⟩
  obtain ⟨b, hb, ht⟩ := he r hr
  obtain ⟨c, hc, ht'⟩ := he' r hr
  refine ⟨join (b, c), mem_image_of_mem join ⟨hb, hc⟩, fun i ↦
    ((ht i).union (ht' i)).subset ?_⟩
  rintro x ⟨hx, hy, hz⟩
  by_cases hk : x ∈ K
  · exact Or.inl ⟨hk, hy, by simpa [join, hk] using hz⟩
  exact Or.inr ⟨hx.resolve_left hk, hy, by simpa [join, hk] using hz⟩

/-- Concentrate an ultrafilter on subsets of K resisting separation. -/
private theorem large_ultrafilter (h : ¬ Small f R K) :
    ∃ μ : Ultrafilter X, ∀ V ∈ μ, ¬ Small f R (K ∩ V) := by
  let F : Filter X :=
    { sets := {A | Small f R (K \ A)}
      univ_sets := ⟨{fun _ ↦ true}, countable_singleton _, fun _ _ ↦
        ⟨_, rfl, fun _ ↦ finite_empty.subset fun _ hx ↦ (hx.1.2 trivial).elim⟩⟩
      sets_of_superset := fun ha hab ↦ ha.mono Subset.rfl (sdiff_subset_sdiff Subset.rfl hab)
      inter_sets := fun {A B} ha hb ↦ (ha.union hb).mono Subset.rfl (by
        intro x hx
        by_cases hx' : x ∈ A
        · exact Or.inr ⟨hx.1, fun h ↦ hx.2 ⟨hx', h⟩⟩
        exact Or.inl ⟨hx.1, hx'⟩) }
  have : F.NeBot := by
    refine ⟨fun he ↦ ?_⟩
    have hs : Small f R (K \ ∅) := empty_mem_iff_bot.mpr he
    exact h (hs.mono Subset.rfl fun _ hx ↦ ⟨hx, notMem_empty _⟩)
  refine ⟨Ultrafilter.of F, fun V hv hs ↦ Ultrafilter.compl_notMem_iff.mpr hv ?_⟩
  exact Ultrafilter.of_le F (show Vᶜ ∈ F from
    hs.mono Subset.rfl fun _ hx ↦ ⟨hx.1, not_not.mp hx.2⟩)

/-- The opposite family admits diagonal unions along an ultrafilter
whose members keep the condition large. -/
private def Available (f : Bool → (ℕ → ℕ) → Set X) (i : Bool) (R : Set Pair) (K : Set X) :=
  ∃ μ : Ultrafilter X, (∀ V ∈ μ, ¬ Small f R (K ∩ V)) ∧ DiagonalAt (orth (range (f i))) μ

private theorem fixed_side (ho : ∀ i, orth (range (f i)) = range (f (!i)))
    (hf : ∀ x, IsOpen {p | x ∈ f false p}) (h : ¬ Small f univ univ) :
    ∃ i R K, ¬ Small f R K ∧ ∀ S ⊆ R, ∀ V ⊆ K, ¬ Small f S V → Available f i S V := by
  by_cases hall : ∀ R K, ¬ Small f R K → Available f false R K
  · exact ⟨false, univ, univ, h, fun S _ V _ ↦ hall S V⟩
  push Not at hall
  obtain ⟨R, K, hr, hn⟩ := hall
  refine ⟨true, R, K, hr, fun S hs V hv ht ↦ ?_⟩
  obtain ⟨μ, hm⟩ := large_ultrafilter ht
  have hi : Bipolar (range (f false)) := by rw [Bipolar, ho, ho]; rfl
  rcases hi.diagonal_or_orth μ ⟨_, rfl, hf⟩ with hdiag | hd
  · exact ⟨μ, hm, by rw [ho]; exact hdiag⟩
  exact (hn ⟨μ, fun W hw hw' ↦ hm W hw
    (hw'.mono hs (inter_subset_inter_left _ hv)), hd⟩).elim

/-- Prescribe the next digit and a fresh label while retaining largeness.
Openness reduces the labels to a countable list even for arbitrary X. -/
private theorem fix_label (i : Bool) (hf : ∀ x, IsOpen {a | x ∈ f i a})
    (h : ¬ Small f R K) {L : Set X} (hl : L.Finite) (n : ℕ) :
    ∃ d ∈ K, d ∉ L ∧ ∃ k, ¬ Small f {r ∈ R | r i n = k ∧ d ∈ f i (r i)} K := by
  by_contra! hbad
  let T (d : (K \ L : Set X)) := {a | d.val ∈ f i a}
  obtain ⟨D, hc, he⟩ := isOpen_iUnion_countable T fun d ↦ hf d.val
  have : Countable D := hc.to_subtype
  choose C hC hsep using fun (d : D) k ↦ hbad d.val.val d.val.property.1 d.val.property.2 k
  let c : X → Bool := fun _ ↦ !i
  refine h ⟨insert c (⋃ d, ⋃ k, C d k), (countable_iUnion fun d ↦
    countable_iUnion (hC d)).insert c, fun r hr ↦ ?_⟩
  by_cases hm : r i ∈ ⋃ d, T d
  · rw [← he] at hm
    obtain ⟨d, hd, hd'⟩ := mem_iUnion₂.mp hm
    obtain ⟨b, hb, hb'⟩ := hsep ⟨d, hd⟩ (r i n) r ⟨hr, rfl, hd'⟩
    exact ⟨b, mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨_, _, hb⟩), hb'⟩
  refine ⟨c, mem_insert _ _, fun j ↦ hl.subset ?_⟩
  rintro x ⟨hx, hx', hh⟩
  have hji : j = i := by
    change (!i) ≠ j at hh
    cases i <;> cases j <;> first | rfl | exact (hh rfl).elim
  subst j
  exact by_contra fun hn ↦ hm (mem_iUnion_of_mem ⟨x, hx, hn⟩ hx')

private theorem small_univ (ho : ∀ i, orth (range (f i)) = range (f (!i)))
    (hf : ∀ i x, IsClopen {a | x ∈ f i a}) : Small f univ univ := by
  by_contra h
  obtain ⟨i, R, K, hr, ha⟩ := fixed_side ho (fun x ↦ (hf false x).isOpen) h
  let P (U : Set (ℕ → ℕ)) (V : Set X) :=
    V ⊆ K ∧ ∃ S ⊆ R, ¬ Small f S V ∧ ∀ r ∈ S, r i ∈ U
  refine no_refinement (fun x ↦ (hf i x).isClosed) (fun x ↦ (hf (!i) x).isClosed)
    (ho i).symm P ⟨univ, K, Subset.rfl, R, Subset.rfl, hr, fun _ _ ↦ mem_univ _⟩ ?_ ?_
  · rintro U V ⟨_, S, _, hs, hu⟩
    by_contra hn
    exact hs ⟨∅, countable_empty, fun r h ↦ (hn ⟨r i, hu r h⟩).elim⟩
  rintro U V ⟨hv, S, hs, ht, hu⟩ L hl n
  obtain ⟨d, hd, hd', k, hnew⟩ := fix_label i (fun x ↦ (hf i x).isOpen) ht hl n
  let T := {r ∈ S | r i n = k ∧ d ∈ f i (r i)}
  have htr : T ⊆ R := fun _ h ↦ hs h.1
  obtain ⟨μ, hm, D, hD, _, hdiag⟩ := ha T htr V hv hnew
  refine ⟨d, hd, hd', k, fun m ↦ V ∩ D m, fun m ↦
    ⟨inter_subset_left, inter_subset_left.trans hv, T, htr, hm _ (hD m),
      fun r h ↦ ⟨hu r h.1, h.2⟩⟩, ?_⟩
  intro B hb hsub A hA
  have hfin := hdiag B hb (fun m ↦ (hsub m).trans inter_subset_right) A hA
  refine (hfin.insert d).subset ?_
  rintro x ⟨rfl | hx, hx'⟩
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨hx, hx'⟩

/-- Mutual orthogonals with clopen membership codes on Baire space
admit a countable list of separators modulo finite sets. -/
public theorem countablySeparated_of_codes {X : Type} {I : Bool → Set (Set X)}
    (ho : ∀ i, orth (I i) = I (!i))
    (hp : ∀ i, ∃ f : (ℕ → ℕ) → Set X, range f = I i ∧ ∀ x : X, IsClopen {a | x ∈ f a}) :
    CountablySeparated (I false) (I true) := by
  choose f he hf using hp
  have h : ∀ i, orth (range (f i)) = range (f (!i)) := fun i ↦ by rw [he, ho, he]
  obtain ⟨L, hl, hs⟩ := small_univ h hf
  rw [← he false, ← he true]
  refine ⟨(fun c ↦ {x | c x = false}) '' L, hl.image _, ?_⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
  let r : Pair := fun i ↦ if i then b else a
  obtain ⟨c, hc, hh⟩ := hs r (mem_univ _)
  refine ⟨_, mem_image_of_mem _ hc, (hh false).subset ?_, (hh true).subset ?_⟩
  · exact fun _ hx ↦ ⟨mem_univ _, hx.1, hx.2⟩
  exact fun _ hx ↦ ⟨mem_univ _, hx.1, fun he ↦ Bool.false_ne_true
    (Eq.trans (Eq.symm hx.2) he)⟩

end TopologyByExample.Alpha.Transversal.Separation.Direct
