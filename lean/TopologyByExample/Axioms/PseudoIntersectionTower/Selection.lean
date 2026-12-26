/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Thinning

/-!
# Selection from finite rows

For families of fewer than `𝔭` requirements, eventual finite satisfiability yields an
eventual simultaneous solution on an infinite set of rows. For decreasing sets of
possibilities the same conclusion holds up to (but excluding) `𝔱`. Both facts follow by
coding the disjoint union of the rows in the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument

variable {X : ℕ → Type}
  {ι : Type} [Nonempty ι] {I : Set ℕ}

private def rows (e : (Σ n, X n) ↪ ℕ) (I : Set ℕ) (P : ∀ n, X n → Prop) : Set ℕ :=
  e '' {v | v.1 ∈ I ∧ P v.1 v.2}

private theorem rowInfinite {e : (Σ n, X n) ↪ ℕ} (hI : I.Infinite)
    {P : ∀ n, X n → Prop} (h : ∀ᶠ n in along I, ∃ x, P n x) :
    (rows e I P).Infinite := by
  apply Infinite.image e.injective.injOn
  have H : I ⊆* {n | n ∈ I ∧ ∃ x, P n x} :=
    along_iff.1 ((along_iff.2 (AlmostSubset.refl I)).and h)
  intro hf
  exact H.infinite hI ((hf.image Sigma.fst).subset fun n ⟨hn, x, hx⟩ ↦
    ⟨⟨n, x⟩, ⟨hn, hx⟩, rfl⟩)

variable [∀ n, Finite (X n)]

private theorem rowAlmost {e : (Σ n, X n) ↪ ℕ} {P Q : ∀ n, X n → Prop}
    (h : ∀ᶠ n in along I, ∀ x, P n x → Q n x) : rows e I P ⊆* rows e I Q := by
  let A := {n | ∀ x, P n x → Q n x}
  have hf : (I \ A).Finite := along_iff.1 h
  refine (hf.biUnion fun n _ ↦ finite_range fun x : X n ↦ e ⟨n, x⟩).subset ?_
  rintro _ ⟨⟨⟨n, x⟩, ⟨hn, hx⟩, rfl⟩, hq⟩
  exact mem_biUnion ⟨hn, fun ha ↦ hq ⟨⟨n, x⟩, ⟨hn, ha x hx⟩, rfl⟩⟩ (mem_range_self x)

variable [∀ n, Nonempty (X n)]

private theorem selectRows {e : (Σ n, X n) ↪ ℕ} {P : ι → ∀ n, X n → Prop}
    {Y : Set ℕ} (hY : Y.Infinite) (hs : ∀ i, Y ⊆* rows e I (P i)) :
    ∃ f : ∀ n, X n, ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧
      ∀ i, ∀ᶠ n in along J, P i n (f n) := by
  classical
  let J := {n | ∃ x : X n, e ⟨n, x⟩ ∈ Y}
  have h : ∀ n, ∃ x : X n, n ∈ J → e ⟨n, x⟩ ∈ Y := by
    intro n
    by_cases hn : n ∈ J
    · exact ⟨hn.choose, fun _ ↦ hn.choose_spec⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hn h).elim⟩
  choose f hf using h
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have hJ : J.Infinite := by
    intro hfin
    apply hY
    refine ((hs i₀).union (hfin.biUnion fun n _ ↦
      finite_range fun x : X n ↦ e ⟨n, x⟩)).subset fun y hy ↦ ?_
    by_cases hr : y ∈ rows e I (P i₀)
    · obtain ⟨⟨n, x⟩, _, rfl⟩ := hr
      exact .inr (mem_biUnion (show n ∈ J from ⟨x, hy⟩) (mem_range_self x))
    exact .inl ⟨hy, hr⟩
  have hall (i) : ∀ᶠ n in along J, n ∈ I ∧ P i n (f n) := by
    apply along_iff.2
    have hinj : Function.Injective (fun n ↦ e ⟨n, f n⟩) :=
      fun _ _ he ↦ congrArg Sigma.fst (e.injective he)
    refine (finite_image_iff hinj.injOn).1 ((hs i).subset ?_)
    rintro _ ⟨n, ⟨hn, hbad⟩, rfl⟩
    exact ⟨hf n hn, fun ⟨v, hv, he⟩ ↦ hbad (show (⟨n, f n⟩ : Σ n, X n) ∈
      {v | v.1 ∈ I ∧ P i v.1 v.2} from e.injective he ▸ hv)⟩
  exact ⟨f, J, hJ, along_iff.1 ((hall i₀).mono fun _ h ↦ h.1),
    fun i ↦ (hall i).mono fun _ h ↦ h.2⟩

/-- Simultaneous selection for fewer than `𝔭` finitely satisfiable requirements. -/
theorem select_small (hI : I.Infinite) (hι : #ι < pseudoIntersectionNumber)
    (P : ι → ∀ n, X n → Prop)
    (h : ∀ F : Finset ι, ∀ᶠ n in along I, ∃ x, ∀ i ∈ F, P i n x) :
    ∃ f : ∀ n, X n, ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧
      ∀ i, ∀ᶠ n in along J, P i n (f n) := by
  classical
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Σ n, X n)
  let e : (Σ n, X n) ↪ ℕ := ⟨g, hg⟩
  let T := fun i ↦ rows e I (P i)
  have hF : HasSFIP (range T) := by
    intro G hG
    have hex : ∀ t : G, ∃ i, T i = t.val := fun t ↦ hG t.property
    choose k hk using hex
    refine (rowInfinite (e := e) (P := fun n x ↦ ∀ i ∈ G.attach.image k, P i n x)
      hI (h _)).mono ?_
    rintro _ ⟨v, ⟨hv, hp⟩, rfl⟩
    refine mem_iInter₂.2 fun t ht ↦ ?_
    rw [← show T (k ⟨t, ht⟩) = t from hk ⟨t, ht⟩]
    exact ⟨v, ⟨hv, hp _ (Finset.mem_image_of_mem _ (Finset.mem_attach _ _))⟩, rfl⟩
  have hY : HasPseudoIntersection (range T) := by
    by_contra hn
    exact hι.not_ge ((pseudoIntersectionNumber_le_of_witness hF hn).trans mk_range_le)
  obtain ⟨Y, hY, hs⟩ := hY
  exact selectRows (e := e) hY (fun i ↦ hs _ (mem_range_self i))

/-- Simultaneous selection for a decreasing family of length less than `𝔱`. -/
theorem select_chain [LinearOrder ι] [WellFoundedLT ι] (hI : I.Infinite) (hι : #ι < 𝔱)
    (P : ι → ∀ n, X n → Prop)
    (hi : ∀ i, ∀ᶠ n in along I, ∃ x, P i n x)
    (hd : ∀ i j, i < j → ∀ᶠ n in along I, ∀ x, P j n x → P i n x) :
    ∃ f : ∀ n, X n, ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧
      ∀ i, ∀ᶠ n in along J, P i n (f n) := by
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Σ n, X n)
  let e : (Σ n, X n) ↪ ℕ := ⟨g, hg⟩
  obtain ⟨Y, hY, hs⟩ := thin_chain (T := fun i ↦ rows e I (P i)) hι
    (fun i ↦ rowInfinite hI (hi i)) (fun i j h ↦ rowAlmost (hd i j h))
  exact selectRows hY hs

end TopologyByExample.CardinalCharacteristics.TowerArgument
