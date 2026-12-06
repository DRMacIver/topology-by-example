/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch04.S_ramsey_original
import Halbeisen.Ch09.I9_0

/-!
# Halbeisen 11.S.ch_implies_ramsey: Ramsey ultrafilters under CH or under p = c

The item remarks that under the continuum hypothesis, or more generally when the pseudo-intersection number
equals the continuum, a Ramsey ultrafilter on `ω` can be constructed easily. The continuum hypothesis is the
book's example and the equality `𝔭 = 𝔠` the weaker assumption, so each is stated as its own theorem. Both
use the glossary notions `CH`, `pseudoIntersectionNumber` and `IsRamseyUltrafilter`; the existence claim is
the conclusion of each theorem.

The proof of the weaker statement runs as follows. There are `𝔠` colourings of pairs. Enumerate them by the
ordinals below `𝔠.ord`, and build by transfinite recursion a sequence of infinite sets that is decreasing
modulo finite sets. At a successor stage, the next set is an infinite subset of the previous one that is
homogeneous for the colouring of that stage (Ramsey's theorem for pairs). At a limit stage, the next set is a
pseudo-intersection of the earlier ones; this exists because fewer than `𝔭 = 𝔠` sets with the finite
intersection property have a pseudo-intersection. The sets generate a filter which, together with the
cofinite sets, has the finite intersection property, and any ultrafilter extending it is a free ultrafilter
containing a homogeneous set for every colouring. The continuum hypothesis gives `𝔭 = 𝔠`, because
`ℵ₁ ≤ 𝔭` (Chapter 9) and `𝔭 ≤ 𝔠` always holds.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Chosen sets

`homogSel` and `pseudoSel` select, by choice, the sets the recursion needs. They are total: outside their
hypotheses they return a default value, and the invariants below never rely on that default. -/

open Classical in
/-- A chosen infinite subset of `S` that is homogeneous for the colouring `π` of pairs. -/
private noncomputable def homogSel (S : Set ℕ) (π : Finset ℕ → Fin 2) : Set ℕ :=
  if h : S.Infinite then Classical.choose (ramsey_original S h 2 2 (by norm_num) π) else S

private lemma homogSel_spec {S : Set ℕ} (hS : S.Infinite) (π : Finset ℕ → Fin 2) :
    homogSel S π ⊆ S ∧ (homogSel S π).Infinite ∧ IsHomogeneous π 2 (homogSel S π) := by
  unfold homogSel
  simp only [hS, ↓reduceDIte]
  exact Classical.choose_spec (ramsey_original S hS 2 2 (by norm_num) π)

open Classical in
/-- A chosen pseudo-intersection of a family, when one exists. -/
private noncomputable def pseudoSel (F : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection F then Classical.choose h else univ

private lemma pseudoSel_spec {F : Set (Set ℕ)} (h : HasPseudoIntersection F) :
    IsPseudoIntersection F (pseudoSel F) := by
  unfold pseudoSel
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

/-! ### Almost inclusion -/

private lemma almostSubset_refl' (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

private lemma almostSubset_of_subset {x y z : Set ℕ} (h : x ⊆ y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  exact Set.Finite.subset hyz (Set.sdiff_subset_sdiff_left h)

/-! ### Families with the sfip from chains -/

/-- Finite subfamilies of an almost-decreasing family of infinite sets have an infinite intersection. The
strengthened statement: some `z` (either `univ` or a member of the family) is infinite and almost contained
in the intersection of the subfamily. -/
private lemma exists_almostSubset_inter {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, AlmostSubset x y ∨ AlmostSubset y x) (G : Finset (Set ℕ)) :
    (G : Set (Set ℕ)) ⊆ R → ∃ z : Set ℕ, (z = univ ∨ z ∈ R) ∧ z.Infinite ∧ AlmostSubset z (⋂ x ∈ G, x) := by
  induction G using Finset.induction_on with
  | empty =>
    intro _
    exact ⟨univ, Or.inl rfl, Set.infinite_univ, by simp [AlmostSubset]⟩
  | @insert a G haG ih =>
    intro hG
    have hG' : (G : Set (Set ℕ)) ⊆ R := fun x hx => hG (by simp [hx])
    obtain ⟨z, hz, hzi, hzG⟩ := ih hG'
    have ha : a ∈ R := hG (by simp)
    have hainf : a.Infinite := hinf a ha
    rw [Finset.set_biInter_insert]
    rcases hz with rfl | hzR
    · refine ⟨a, Or.inr ha, hainf, ?_⟩
      unfold AlmostSubset at *
      refine Set.Finite.subset hzG ?_
      intro n hn
      exact ⟨mem_univ _, fun hI => hn.2 ⟨hn.1, hI⟩⟩
    · rcases hchain a ha z hzR with h | h
      · refine ⟨a, Or.inr ha, hainf, ?_⟩
        unfold AlmostSubset at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hnz : n ∈ z
        · exact Or.inr ⟨hnz, fun hI => hn.2 ⟨hn.1, hI⟩⟩
        · exact Or.inl ⟨hn.1, hnz⟩
      · refine ⟨z, Or.inr hzR, hzi, ?_⟩
        unfold AlmostSubset at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hna : n ∈ a
        · exact Or.inr ⟨hn.1, fun hI => hn.2 ⟨hna, hI⟩⟩
        · exact Or.inl ⟨hn.1, hna⟩

private lemma hasSFIP_of_chain {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, AlmostSubset x y ∨ AlmostSubset y x) : HasSFIP R := by
  intro G hG
  obtain ⟨z, -, hzi, hzG⟩ := exists_almostSubset_inter hinf hchain G hG
  by_contra hfin
  have hIf : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hfin
  apply hzi
  refine Set.Finite.subset (Set.Finite.union hzG hIf) ?_
  intro n hn
  by_cases h : n ∈ ⋂ x ∈ G, x
  · exact Or.inr h
  · exact Or.inl ⟨hn, h⟩

/-- A family of cardinality below `𝔭` with the sfip has a pseudo-intersection. -/
private lemma hasPseudo_of_small {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hlt : Cardinal.mk F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact absurd (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hn) (not_le.2 hlt)

/-! ### The transfinite recursion -/

open Classical in
/-- One step of the recursion: at a successor `succ β`, a homogeneous infinite subset of the set at `β` for
the colouring `col β`; otherwise a pseudo-intersection of the sets at the smaller ordinals. -/
private noncomputable def seqStep (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0})
    (prev : (γ : Ordinal.{0}) → γ < α → Set ℕ) : Set ℕ :=
  if h : ∃ β, Order.succ β = α then
    homogSel (prev (Classical.choose h) ((Order.lt_succ (Classical.choose h)).trans_eq (Classical.choose_spec h)))
      (col (Classical.choose h))
  else pseudoSel (Set.range fun γ : Set.Iio α => prev γ.1 γ.2)

private noncomputable def seqG (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (wellFounded_lt) (seqStep col) α

private lemma seqG_eq (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0}) :
    seqG col α = seqStep col α (fun γ _ => seqG col γ) := by
  unfold seqG
  exact WellFounded.fix_eq _ _ _

private lemma succ_injective_ord {a b : Ordinal.{0}} (h : Order.succ a = Order.succ b) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have h1 : Order.succ a ≤ b := Order.succ_le_of_lt hab
    rw [h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ b))
  · exact hab
  · have h1 : Order.succ b ≤ a := Order.succ_le_of_lt hab
    rw [← h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ a))

private lemma seqG_succ (col : Ordinal.{0} → Finset ℕ → Fin 2) (β : Ordinal.{0}) :
    seqG col (Order.succ β) = homogSel (seqG col β) (col β) := by
  rw [seqG_eq]
  unfold seqStep
  have h : ∃ γ, Order.succ γ = Order.succ β := ⟨β, rfl⟩
  simp only [h, ↓reduceDIte]
  have hc : Classical.choose h = β := succ_injective_ord (Classical.choose_spec h)
  rw [hc]

private lemma seqG_limit (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0})
    (hα : ¬ ∃ β, Order.succ β = α) :
    seqG col α = pseudoSel (Set.range fun γ : Set.Iio α => seqG col γ.1) := by
  rw [seqG_eq]
  unfold seqStep
  simp only [hα, ↓reduceDIte]

/-- The cardinality of the sets at the ordinals below `α` is below `𝔭` when `α < 𝔠.ord` and `𝔭 = 𝔠`. -/
private lemma card_range_lt {α : Ordinal.{0}} (hα : α < Cardinal.ord Cardinal.continuum.{0})
    (f : Ordinal.{0} → Set ℕ) (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    Cardinal.mk (Set.range fun γ : Set.Iio α => f γ.1) < pseudoIntersectionNumber := by
  rw [hp]
  have h1 := Cardinal.mk_range_le_lift (f := fun γ : Set.Iio α => f γ.1)
  have h2 : Cardinal.mk (Set.Iio α) = Cardinal.lift.{1} α.card := Ordinal.cardinalMk_Iio α
  have h3 : α.card < Cardinal.continuum.{0} := Cardinal.lt_ord.1 hα
  have h4 : Cardinal.lift.{1} α.card < Cardinal.lift.{1} Cardinal.continuum.{0} := Cardinal.lift_lt.2 h3
  apply Cardinal.lift_lt.1
  calc Cardinal.lift.{1} (Cardinal.mk (Set.range fun γ : Set.Iio α => f γ.1))
      ≤ Cardinal.lift.{1} (Cardinal.mk (Set.Iio α)) := by
        simpa using h1
    _ = Cardinal.lift.{1} α.card := by rw [h2]; simp
    _ < Cardinal.lift.{1} Cardinal.continuum.{0} := h4

/-- The sets of the recursion, for ordinals below `𝔠.ord`, form a decreasing family of infinite sets, and each
is a pseudo-intersection of the earlier ones (or, at a successor, a homogeneous subset of its predecessor). -/
private lemma seqG_good (col : Ordinal.{0} → Finset ℕ → Fin 2)
    (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    ∀ α : Ordinal.{0}, α < Cardinal.ord Cardinal.continuum.{0} →
      (seqG col α).Infinite ∧ ∀ γ, γ ≤ α → AlmostSubset (seqG col α) (seqG col γ) := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro hα
    by_cases hs : ∃ β, Order.succ β = α
    · obtain ⟨β, rfl⟩ := hs
      have hβo : β < Cardinal.ord Cardinal.continuum.{0} := (Order.lt_succ β).trans hα
      obtain ⟨hβinf, hβle⟩ := ih β (Order.lt_succ β) hβo
      obtain ⟨hsub, hinf, -⟩ := homogSel_spec hβinf (col β)
      rw [seqG_succ]
      refine ⟨hinf, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact almostSubset_of_subset hsub (hβle γ (Order.lt_succ_iff.1 h))
      · subst h
        rw [seqG_succ]
        exact almostSubset_refl' _
    · have hy : IsPseudoIntersection (Set.range fun γ : Set.Iio α => seqG col γ.1) (seqG col α) := by
        rw [seqG_limit col α hs]
        have hmem : ∀ x ∈ Set.range fun γ : Set.Iio α => seqG col γ.1, x.Infinite := by
          rintro x ⟨⟨γ, hγ⟩, rfl⟩
          exact (ih γ hγ (hγ.trans hα)).1
        have hchain : ∀ x ∈ Set.range fun γ : Set.Iio α => seqG col γ.1,
            ∀ y ∈ Set.range fun γ : Set.Iio α => seqG col γ.1, AlmostSubset x y ∨ AlmostSubset y x := by
          rintro x ⟨⟨γ, hγ⟩, rfl⟩ y ⟨⟨δ, hδ⟩, rfl⟩
          rcases le_total γ δ with h | h
          · exact Or.inr ((ih δ hδ (hδ.trans hα)).2 γ h)
          · exact Or.inl ((ih γ hγ (hγ.trans hα)).2 δ h)
        have hs' := hasSFIP_of_chain hmem hchain
        have hlt := card_range_lt hα (fun γ => seqG col γ) hp
        have hpseudo := hasPseudo_of_small hs' hlt
        exact pseudoSel_spec hpseudo
      refine ⟨hy.1, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact hy.2 _ ⟨⟨γ, h⟩, rfl⟩
      · rw [h]
        exact almostSubset_refl' _

/-! ### The enumeration of colourings -/

open Classical in
/-- An enumeration of all colourings of pairs by the ordinals below `𝔠.ord` (the default colouring is used
outside this range). -/
private noncomputable def colOf (ε : Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2))
    (α : Ordinal.{0}) : Finset ℕ → Fin 2 :=
  if h : α < Cardinal.ord Cardinal.continuum.{0} then ε ⟨α, h⟩ else fun _ => 0

private lemma colOf_surj (ε : Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2))
    (π : Finset ℕ → Fin 2) : ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ colOf ε α = π := by
  have h : (ε.symm π).1 < Cardinal.ord Cardinal.continuum.{0} := (ε.symm π).2
  refine ⟨(ε.symm π).1, h, ?_⟩
  unfold colOf
  simp only [h, ↓reduceDIte]
  simp

private lemma colEquiv_nonempty :
    Nonempty (Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2)) := by
  have hC : Cardinal.mk (Finset ℕ → Fin 2) = Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk (Finset ℕ → Fin 2) = Cardinal.mk (Fin 2) ^ Cardinal.mk (Finset ℕ) :=
      (Cardinal.power_def (Fin 2) (Finset ℕ)).symm
    rw [h1]
    simp [Cardinal.two_power_aleph0]
  have hI : Cardinal.mk (Set.Iio (Cardinal.ord Cardinal.continuum.{0})) =
      Cardinal.lift.{1} Cardinal.continuum.{0} := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  exact Cardinal.lift_mk_eq'.1 (by rw [hI, hC]; simp)

/-! ### The ultrafilter -/

/-- Given the recursion over an enumeration of all colourings, the filter generated by its sets and the
cofinite sets extends to a free ultrafilter containing a homogeneous set for every colouring. -/
private lemma exists_ramsey_of_seq (col : Ordinal.{0} → Finset ℕ → Fin 2)
    (hsurj : ∀ π : Finset ℕ → Fin 2, ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ col α = π)
    (hgood : ∀ α : Ordinal.{0}, α < Cardinal.ord Cardinal.continuum.{0} →
      (seqG col α).Infinite ∧ ∀ γ, γ ≤ α → AlmostSubset (seqG col α) (seqG col γ)) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  let S : Set (Set ℕ) := {x | ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ x = seqG col α}
  have hSinf : ∀ x ∈ S, x.Infinite := by
    rintro x ⟨α, hα, rfl⟩
    exact (hgood α hα).1
  have hSchain : ∀ x ∈ S, ∀ y ∈ S, AlmostSubset x y ∨ AlmostSubset y x := by
    rintro x ⟨α, hα, rfl⟩ y ⟨β, hβ, rfl⟩
    rcases le_total α β with h | h
    · exact Or.inr ((hgood β hβ).2 α h)
    · exact Or.inl ((hgood α hα).2 β h)
  have hSS : HasSFIP S := hasSFIP_of_chain hSinf hSchain
  have hfin : ∀ t ⊆ S, t.Finite → (⋂₀ t).Infinite := by
    intro t ht hfin
    have h := hSS hfin.toFinset (by simpa using ht)
    convert h using 1
    ext x
    simp
  let F : Filter ℕ := Filter.generate S ⊓ Filter.cofinite
  have hF : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    obtain ⟨T, hTS, hTfin, hTs⟩ := Filter.mem_generate_iff.1 hs
    have hsinf : s.Infinite := Set.Infinite.mono hTs (hfin T hTS hTfin)
    have h2 := hsinf.sdiff (Filter.mem_cofinite.1 ht)
    rw [Set.sdiff_compl] at h2
    exact h2.nonempty
  have := hF
  let U : Ultrafilter ℕ := Ultrafilter.of F
  have hUF : ∀ s ∈ F, s ∈ (U : Filter ℕ) := fun s hs => Filter.le_def.1 (Ultrafilter.of_le F) s hs
  have hmemS : ∀ s ∈ S, s ∈ (U : Filter ℕ) := fun s hs =>
    hUF s (Filter.mem_inf_of_left (Filter.mem_generate_of_mem hs))
  refine ⟨U, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · intro x hx
      by_contra hxi
      have hxf : x.Finite := Set.not_infinite.1 hxi
      have h1 : xᶜ ∈ (U : Filter ℕ) :=
        hUF _ (Filter.mem_inf_of_right (Filter.mem_cofinite.2 (by rwa [compl_compl])))
      have h3 := Filter.inter_mem hx h1
      rw [Set.inter_compl_self] at h3
      exact Set.not_nonempty_empty (Filter.nonempty_of_mem h3)
    · intro s hs
      exact hUF s (Filter.mem_inf_of_right (Filter.mem_cofinite.2 hs))
  · intro π
    obtain ⟨α, hα, hcol⟩ := hsurj π
    have hlim : Order.IsSuccLimit (Cardinal.ord Cardinal.continuum.{0}) :=
      Cardinal.isSuccLimit_ord Cardinal.aleph0_le_continuum
    have hsucc : Order.succ α < Cardinal.ord Cardinal.continuum.{0} := hlim.succ_lt hα
    have hxS : seqG col (Order.succ α) ∈ S := ⟨Order.succ α, hsucc, rfl⟩
    refine ⟨seqG col (Order.succ α), hmemS _ hxS, ?_⟩
    rw [seqG_succ, hcol]
    exact (homogSel_spec (hgood α hα).1 π).2.2

/-! ### The theorems -/

/-- Halbeisen 11.S.ch_implies_ramsey. Under the continuum hypothesis, there is a Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  intro hCH
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hp : pseudoIntersectionNumber = Cardinal.continuum.{0} := by
    apply le_antisymm pseudoIntersectionNumber_le_continuum
    have h := aleph_one_le_pseudoIntersectionNumber
    rw [hCH'] at h
    exact h
  obtain ⟨ε⟩ := colEquiv_nonempty
  exact exists_ramsey_of_seq (colOf ε) (colOf_surj ε) (seqG_good (colOf ε) hp)

/-- Halbeisen 11.S.ch_implies_ramsey. If the pseudo-intersection number equals the continuum, then there is a
Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum :
    pseudoIntersectionNumber = Cardinal.continuum.{0} → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  intro hp
  obtain ⟨ε⟩ := colEquiv_nonempty
  exact exists_ramsey_of_seq (colOf ε) (colOf_surj ε) (seqG_good (colOf ε) hp)

end Halbeisen
