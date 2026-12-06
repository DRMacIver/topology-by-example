/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.2: the Δ-system lemma

The item states that every uncountable family of finite sets contains an uncountable subfamily and a
finite set Δ such that any two distinct members of the subfamily intersect exactly in Δ. The family
is a set of subsets of an arbitrary type `α` (universe `u`), each member carrying a finiteness
hypothesis, and "uncountable" is the negation of `Set.Countable`, which in the glossary means finite
or countably infinite.

The proof first reduces to families whose members have bounded size, since an uncountable family
of finite sets has an uncountable part of bounded size. For a bounded family, induction on the bound
runs as follows. Drop the empty member. Take a maximal pairwise disjoint subfamily `D`. If `D` is
uncountable it is itself a Δ-system with Δ empty. Otherwise the union of `D` is countable, every
remaining member meets it, and so some point lies in uncountably many members. Removing that point
from those members gives a smaller bounded family, to which the induction hypothesis applies; adding
the point back gives the required subfamily and kernel.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Helper for the Δ-system lemma: removing and restoring a point that lies in a set. -/
private lemma insert_diff_singleton_eq_of_mem {β : Type u} {t : β} {x : Set β} (h : t ∈ x) :
    insert t (x \ {t}) = x := by
  ext z
  by_cases hz : z = t <;> simp [hz, h]

/-- Helper for the Δ-system lemma: the bounded-size form, proved by induction on the bound. -/
private theorem delta_system_bounded {α : Type u} (n : ℕ) :
    ∀ E : Set (Set α), (∀ x ∈ E, x.Finite ∧ x.ncard ≤ n) → ¬ E.Countable →
      ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
        ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  induction n with
  | zero =>
    intro E hE hnc
    exfalso
    apply hnc
    refine (Set.countable_singleton (∅ : Set α)).mono ?_
    intro x hx
    obtain ⟨hfin, hcard⟩ := hE x hx
    have h0 : x.ncard = 0 := by omega
    exact (Set.ncard_eq_zero hfin).1 h0
  | succ n ih =>
    intro E hE hnc
    -- The nonempty members.
    set E₁ : Set (Set α) := {x | x ∈ E ∧ x.Nonempty} with hE₁def
    have hE₁E : E₁ ⊆ E := fun x hx => hx.1
    have hE₁fin : ∀ x ∈ E₁, x.Finite := fun x hx => (hE x hx.1).1
    have hE₁ : ¬ E₁.Countable := by
      intro h
      apply hnc
      refine (Set.Countable.insert (∅ : Set α) h).mono ?_
      intro x hx
      rcases Set.eq_empty_or_nonempty x with h0 | hne
      · rw [h0]
        exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _ ⟨hx, hne⟩
    -- A maximal pairwise disjoint subfamily of `E₁`, by Zorn's lemma.
    obtain ⟨D, hDmax⟩ : ∃ D, Maximal (· ∈ {D : Set (Set α) | D ⊆ E₁ ∧
        ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint x y}) D := by
      apply zorn_subset
      intro c hcS hc
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
      · intro x hx
        obtain ⟨s, hs, hxs⟩ := hx
        exact (hcS hs).1 hxs
      · intro x hx y hy hxy
        obtain ⟨s, hs, hxs⟩ := hx
        obtain ⟨t, ht, hyt⟩ := hy
        rcases eq_or_ne s t with rfl | hst
        · exact (hcS hs).2 x hxs y hyt hxy
        · rcases hc hs ht hst with h | h
          · exact (hcS ht).2 x (h hxs) y hyt hxy
          · exact (hcS hs).2 x hxs y (h hyt) hxy
    obtain ⟨hDsub, hDdisj⟩ := hDmax.1
    by_cases hDc : D.Countable
    · -- The union of `D` is countable: some point lies in uncountably many members of `E₁`.
      have hT : (⋃₀ D).Countable :=
        hDc.sUnion (fun d hd => (hE₁fin d (hDsub hd)).countable)
      have hcover : ∀ x ∈ E₁, ∃ t ∈ x, t ∈ ⋃₀ D := by
        intro x hx
        by_cases hxD : x ∈ D
        · obtain ⟨t, ht⟩ := hx.2
          exact ⟨t, ht, Set.mem_sUnion.2 ⟨x, hxD, ht⟩⟩
        · by_contra hno
          apply hxD
          have hdisj : ∀ d ∈ D, Disjoint x d := by
            intro d hd
            rw [Set.disjoint_left]
            intro t ht htd
            exact hno ⟨t, ht, Set.mem_sUnion.2 ⟨d, hd, htd⟩⟩
          have hins : insert x D ∈ {D : Set (Set α) | D ⊆ E₁ ∧
              ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint x y} := by
            refine ⟨Set.insert_subset_iff.2 ⟨hx, hDsub⟩, ?_⟩
            intro a ha b hb hab
            rcases ha with rfl | ha
            · rcases hb with rfl | hb
              · exact absurd rfl hab
              · exact hdisj b hb
            · rcases hb with rfl | hb
              · exact (hdisj a ha).symm
              · exact hDdisj a ha b hb hab
          exact hDmax.2 hins (Set.subset_insert x D) (Set.mem_insert x D)
      have hfind : ∃ t ∈ ⋃₀ D, ¬ {x | x ∈ E₁ ∧ t ∈ x}.Countable := by
        by_contra hcon
        push Not at hcon
        apply hE₁
        have key : (⋃ t ∈ ⋃₀ D, {x | x ∈ E₁ ∧ t ∈ x}).Countable :=
          hT.biUnion (fun t ht => hcon t ht)
        refine key.mono ?_
        intro x hx
        obtain ⟨t, htx, ht⟩ := hcover x hx
        exact Set.mem_iUnion₂.2 ⟨t, ht, ⟨hx, htx⟩⟩
      obtain ⟨t, -, htc⟩ := hfind
      -- The members of `E₁` through `t`, with `t` removed.
      set Et : Set (Set α) := {x | x ∈ E₁ ∧ t ∈ x} with hEt
      set F : Set (Set α) := (fun x => x \ {t}) '' Et with hF
      have hF_prop : ∀ y ∈ F, y.Finite ∧ y.ncard ≤ n := by
        rintro y ⟨x, hxEt, rfl⟩
        obtain ⟨hxE₁, htx⟩ := hxEt
        have hxfin : x.Finite := (hE x (hE₁E hxE₁)).1
        have hxcard : x.ncard ≤ n + 1 := (hE x (hE₁E hxE₁)).2
        refine ⟨hxfin.sdiff, ?_⟩
        rw [Set.ncard_sdiff_singleton_of_mem htx]
        omega
      have hFnc : ¬ F.Countable := by
        intro hFc
        apply htc
        refine (hFc.image (fun y => insert t y)).mono ?_
        intro x hx
        obtain ⟨hxE₁, htx⟩ := hx
        refine ⟨x \ {t}, ⟨x, ⟨hxE₁, htx⟩, rfl⟩, ?_⟩
        exact insert_diff_singleton_eq_of_mem htx
      obtain ⟨C', hC'F, hC'nc, Δ', hΔ'fin, hΔ'⟩ := ih F hF_prop hFnc
      refine ⟨{x | x ∈ Et ∧ x \ {t} ∈ C'}, ?_, ?_, insert t Δ', hΔ'fin.insert t, ?_⟩
      · intro x hx
        exact hE₁E hx.1.1
      · intro hCc
        apply hC'nc
        refine (hCc.image (fun x => x \ {t})).mono ?_
        intro y hy
        obtain ⟨x, hxEt, rfl⟩ := hC'F hy
        exact ⟨x, ⟨hxEt, hy⟩, rfl⟩
      · intro x hx y hy hxy
        obtain ⟨hxE, hxC⟩ := hx
        obtain ⟨hyE, hyC⟩ := hy
        have htx : t ∈ x := hxE.2
        have hty : t ∈ y := hyE.2
        have hx_eq : insert t (x \ {t}) = x := insert_diff_singleton_eq_of_mem htx
        have hy_eq : insert t (y \ {t}) = y := insert_diff_singleton_eq_of_mem hty
        have hne : x \ {t} ≠ y \ {t} := by
          intro h
          apply hxy
          calc x = insert t (x \ {t}) := hx_eq.symm
            _ = insert t (y \ {t}) := by rw [h]
            _ = y := hy_eq
        have hI := hΔ' (x \ {t}) hxC (y \ {t}) hyC hne
        have key : x ∩ y = insert t ((x \ {t}) ∩ (y \ {t})) := by
          ext z
          by_cases hz : z = t <;> simp [hz, htx, hty]
        rw [key, hI]
    · exact ⟨D, fun x hx => hE₁E (hDsub hx), hDc, ∅, Set.finite_empty, fun x hx y hy hxy =>
        Set.disjoint_iff_inter_eq_empty.1 (hDdisj x hx y hy hxy)⟩

/-- Halbeisen 14.2. For an uncountable collection `E` of finite sets, we find an uncountable
sub-collection `C ⊆ E` and a finite set `Δ` so that any two different members of `C` meet exactly
in `Δ`. -/
theorem exists_uncountable_delta_system {α : Type u} (E : Set (Set α))
    (hfin : ∀ x ∈ E, x.Finite) (hE : ¬ E.Countable) :
    ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
      ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  -- Some part of bounded size is uncountable, since `E` is the union of these parts.
  have hbig : ∃ n : ℕ, ¬ {x | x ∈ E ∧ x.ncard ≤ n}.Countable := by
    by_contra h
    push Not at h
    apply hE
    have hU : E = ⋃ n : ℕ, {x | x ∈ E ∧ x.ncard ≤ n} := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
      constructor
      · intro hx
        exact ⟨x.ncard, hx, le_rfl⟩
      · rintro ⟨n, hx, -⟩
        exact hx
    rw [hU]
    exact Set.countable_iUnion h
  obtain ⟨n, hn⟩ := hbig
  obtain ⟨C, hCsub, hC, Δ, hΔ, hpair⟩ :=
    delta_system_bounded n {x | x ∈ E ∧ x.ncard ≤ n} (fun x hx => ⟨hfin x hx.1, hx.2⟩) hn
  exact ⟨C, fun x hx => (hCsub hx).1, hC, Δ, hΔ, hpair⟩

end Halbeisen
