/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PnAronszajn.Candidates
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The choice among the candidates

Let `E` be an unbounded antichain of nodes of the coordinate `i`, and let candidates
`x n e`, `n < n₀`, be given for each node `e`, where `n₀` is larger than the number of the
coordinates in `L`. If in one of these coordinates the nodes of the `n`-th candidates contain an
unbounded chain, then on an unbounded subset of `E` the nodes of all other candidates form
antichains in this coordinate. So each coordinate excludes at most one `n`, and for one of the
others the indices `x n e` have pairwise incomparable nodes in the coordinate `i`, and each of the
coordinates in `L` either has pairwise incomparable nodes or no unbounded chain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S J E Z : ZFSet.{u}}

/-- A smaller set of indices has fewer nodes. -/
theorem nodes_mono {O s A B : ZFSet.{u}} (h : A ⊆ B) : nodes O s A ⊆ nodes O s B := fun _ hy ↦
  let ⟨hy, ξ, hξ, h'⟩ := ZFSet.mem_sep.mp hy
  ZFSet.mem_sep.mpr ⟨hy, ξ, h hξ, h'⟩

/-- Either the elements of `X` are pairwise incomparable, or there is no unbounded chain in `X`. -/
@[expose] def IsTame (N : Set ZFSet.{u}) [TransitiveModel N] (S X : ZFSet.{u}) : Prop :=
  IsFree S X ∨ NoChain N S X

/-- The condition passes to smaller sets. -/
theorem IsTame.mono {X Y : ZFSet.{u}} (h : IsTame N S X) (hY : Y ⊆ X) : IsTame N S Y :=
  h.imp (fun h x hx y hy ↦ h x (hY hx) y (hY hy))
    fun h C hC hCY ↦ h C hC fun _ hz ↦ hY (hCY hz)

/-- The set of the values of `x` on `E`. -/
private noncomputable def img (J x E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ e ∈ E, ZFSet.pair e ξ ∈ x) J

private theorem mem_img {x ξ : ZFSet.{u}} (hx : ZFSet.IsFunc Z J x) (hE : E ⊆ Z) :
    ξ ∈ img J x E ↔ ∃ e ∈ E, apply x e = ξ := by
  have hxi := isFunction_of_isFunc hx
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, e, he, h⟩ ↦ ⟨e, he, apply_eq_of_mem hxi h⟩, ?_⟩
  rintro ⟨e, he, rfl⟩
  exact ⟨apply_mem_codomain hx (hE he), e, he,
    pair_apply_mem hxi ((dom_eq_of_isFunc hx).symm ▸ hE he)⟩

private theorem mem_nodes_img {s x y : ZFSet.{u}} (hs : IsCoordinate N J s) (hJO : J ⊆ aleph1In N)
    (hx : ZFSet.IsFunc Z J x) (hE : E ⊆ Z) :
    y ∈ nodes (aleph1In N) s (img J x E) ↔ ∃ e ∈ E, apply s (apply x e) = y := by
  refine (mem_nodes hs.func fun _ h ↦ hJO (ZFSet.sep_subset h)).trans ⟨?_, ?_⟩
  · rintro ⟨ξ, hξ, rfl⟩
    obtain ⟨e, he, rfl⟩ := (mem_img hx hE).mp hξ
    exact ⟨e, he, rfl⟩
  · rintro ⟨e, he, rfl⟩
    exact ⟨_, (mem_img hx hE).mpr ⟨e, he, rfl⟩, rfl⟩

private theorem img_mono {x A B : ZFSet.{u}} (h : A ⊆ B) : img J x A ⊆ img J x B := fun _ hξ ↦
  let ⟨hξ, e, he, h'⟩ := ZFSet.mem_sep.mp hξ
  ZFSet.mem_sep.mpr ⟨hξ, e, h he, h'⟩

/-- An unbounded subset such that all nodes of the candidates for an element are below all larger
elements. -/
private theorem exists_sparse {s x : ℕ → ZFSet.{u}} {n₀ : ℕ}
    (hJO : J ⊆ aleph1In N) (hE : E ∈ N) (hEZ : E ⊆ Z) (hEO : E ⊆ aleph1In N)
    (hEu : IsCofinalAleph1In N E) (hx : ∀ n < n₀, x n ∈ N ∧ ZFSet.IsFunc Z J (x n))
    (hJ : J ∈ N) (F : Finset (ℕ × ℕ))
    (hs : ∀ p ∈ F, IsCoordinate N J (s p.1) ∧ p.2 < n₀) :
    ∃ E' ∈ N, E' ⊆ E ∧ IsCofinalAleph1In N E' ∧ ∀ p ∈ F, ∀ e ∈ E', ∀ e' ∈ E', e ∈ e' →
      apply (s p.1) (apply (x p.2) e) ∈ e' := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨E, hE, fun _ h ↦ h, hEu, by simp⟩
  | insert p F _ ih =>
    obtain ⟨E', hE', hEE, hu, h⟩ := ih fun p hp ↦ hs p (Finset.mem_insert_of_mem hp)
    obtain ⟨hsp, hp⟩ := hs p (Finset.mem_insert_self _ _)
    obtain ⟨hxm, hxf⟩ := hx _ hp
    have hsm := hsp.mem
    have hxi := isFunction_of_isFunc hxf
    have hxp {e} (he : e ∈ E') : ZFSet.pair e (apply (x p.2) e) ∈ x p.2 :=
      pair_apply_mem hxi ((dom_eq_of_isFunc hxf).symm ▸ hEZ (hEE he))
    have hxJ {e} (he : e ∈ E') := apply_mem_codomain hxf (hEZ (hEE he))
    obtain ⟨E₁, hE₁, hEE₁, hu₁, h₁⟩ := exists_spread hE' (fun _ h ↦ hEO (hEE h)) hu
      (R := fun e β ↦ ∃ ξ ∈ J, ZFSet.pair e ξ ∈ x p.2 ∧ ZFSet.pair ξ β ∈ s p.1) (by zfdef)
        fun e he ↦ ⟨_, hsp.apply_mem (hJO (hxJ he)), _, hxJ he, hxp he,
          (hsp.pair_iff (hJO (hxJ he))).mpr rfl⟩
    refine ⟨E₁, hE₁, fun _ h ↦ hEE (hEE₁ h), hu₁, fun q hq e he e' he' hee ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq
    · obtain ⟨β, hβ, ξ, hξ, h2, h3⟩ := h₁ e he e' he' hee
      rw [apply_eq_of_mem hxi h2, (hsp.pair_iff (hJO hξ)).mp h3]
      exact hβ
    · exact h q hq e (hEE₁ he) e' (hEE₁ he') hee

/-- **The choice of a candidate.** -/
theorem exists_next_indices {s x : ℕ → ZFSet.{u}} {k i n₀ : ℕ} {L : Finset ℕ}
    (hS : IsTreeOrder N S) (hJ : J ∈ N) (hJO : J ⊆ aleph1In N)
    (hs : ∀ m < k, IsCoordinate N J (s m)) (hi : i < k) (hL : ∀ l ∈ L, l < k)
    (hx : ∀ n < n₀, x n ∈ N ∧ ZFSet.IsFunc Z J (x n))
    (hxe : ∀ e ∈ Z, IsCandidate J S s k i L n₀ (fun n ↦ apply (x n) e) e) (hLn : L.card < n₀)
    (hE : E ∈ N) (hEZ : E ⊆ Z) (hEO : E ⊆ aleph1In N) (hEu : IsCofinalAleph1In N E)
    (hEf : IsFree S E) :
    ∃ J' ∈ N, J' ⊆ J ∧ IsCofinalAleph1In N J' ∧ IsFree S (nodes (aleph1In N) (s i) J') ∧
      ∀ l ∈ L, IsTame N S (nodes (aleph1In N) (s l) J') := by
  classical
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨E₁, hE₁, hEE₁, hu₁, hsp⟩ := exists_sparse (s := s) hJO hE hEZ hEO hEu hx hJ
    (Finset.range k ×ˢ Finset.range n₀) fun p hp ↦
      ⟨hs _ (Finset.mem_range.mp (Finset.mem_product.mp hp).1),
        Finset.mem_range.mp (Finset.mem_product.mp hp).2⟩
  have hsp {m n e e'} (hm : m < k) (hn : n < n₀) (he : e ∈ E₁) (he' : e' ∈ E₁) (h : e ∈ e') :
      apply (s m) (apply (x n) e) ∈ e' := hsp (m, n) (Finset.mem_product.mpr
    ⟨Finset.mem_range.mpr hm, Finset.mem_range.mpr hn⟩) e he e' he' h
  have hE₁Z : E₁ ⊆ Z := fun _ h ↦ hEZ (hEE₁ h)
  have hE₁O : E₁ ⊆ aleph1In N := fun _ h ↦ hEO (hEE₁ h)
  have himg {n A} (hn : n < n₀) (hA : A ∈ N) : img J (x n) A ∈ N := by
    have := (hx n hn).1
    exact sep_mem_of_definable (by zfdef) hJ
  have key (L' : Finset ℕ) (hL' : L' ⊆ L) : ∃ E' ∈ N, E' ⊆ E₁ ∧ IsCofinalAleph1In N E' ∧
      ∃ D : Finset ℕ, D.card ≤ L'.card ∧ ∀ l ∈ L', ∀ n < n₀, n ∉ D →
        IsTame N S (nodes (aleph1In N) (s l) (img J (x n) E')) := by
    induction L' using Finset.induction_on with
    | empty => exact ⟨E₁, hE₁, fun _ h ↦ h, hu₁, ∅, by simp, by simp⟩
    | insert l L' hlL ih =>
      obtain ⟨E', hE', hEE, hu, D, hD, h⟩ := ih fun l hl ↦ hL' (Finset.mem_insert_of_mem hl)
      have hlL' := hL' (Finset.mem_insert_self _ _)
      have hlk := hL l hlL'
      have hsl := hs l hlk
      have hsm := hsl.mem
      have hEZ' : E' ⊆ Z := fun _ h ↦ hE₁Z (hEE h)
      by_cases hch : ∃ n < n₀, ∃ C ∈ N, C ⊆ nodes (aleph1In N) (s l) (img J (x n) E') ∧
          IsLinked S C ∧ IsCofinalAleph1In N C
      swap
      · refine ⟨E', hE', hEE, hu, D, hD.trans (Finset.card_le_card (Finset.subset_insert _ _)),
          fun m hm n hn hnD ↦ ?_⟩
        rcases Finset.mem_insert.mp hm with rfl | hm
        · exact .inr fun C hC hCn hCl hCu ↦ hch ⟨n, hn, C, hC, hCn, hCl, hCu⟩
        · exact h m hm n hn hnD
      obtain ⟨n, hn, C, hC, hCn, hCl, hCu⟩ := hch
      obtain ⟨hxm, hxf⟩ := hx n hn
      let E'' := ZFSet.sep (fun e ↦ ∃ ξ ∈ J, ZFSet.pair e ξ ∈ x n ∧
        ∃ y ∈ C, ZFSet.pair ξ y ∈ s l) E'
      have hE'' : E'' ∈ N := sep_mem_of_definable (by zfdef) hE'
      have hEE'' : E'' ⊆ E' := ZFSet.sep_subset
      have hxi := isFunction_of_isFunc hxf
      have hxJ {e n} (hn : n < n₀) (he : e ∈ E') := apply_mem_codomain (hx n hn).2 (hEZ' he)
      have hE''C {e} (he : e ∈ E'') : apply (s l) (apply (x n) e) ∈ C := by
        obtain ⟨-, ξ, hξ, h1, y, hy, h2⟩ := ZFSet.mem_sep.mp he
        rw [apply_eq_of_mem hxi h1, (hsl.pair_iff (hJO hξ)).mp h2]
        exact hy
      refine ⟨E'', hE'', fun _ h ↦ hEE (hEE'' h), fun γ hγ ↦ ?_, insert n D, ?_,
        fun m hm n' hn' hnD ↦ ?_⟩
      · obtain ⟨e₀, he₀, hγe⟩ := hu γ hγ
        have he₀' := hE₁O (hEE he₀)
        obtain ⟨y, hy, hey⟩ := hCu e₀ he₀'
        obtain ⟨e, he, rfl⟩ := (mem_nodes_img hsl hJO hxf hEZ').mp (hCn hy)
        have he' := hE₁O (hEE he)
        refine ⟨e, ZFSet.mem_sep.mpr ⟨he, _, hxJ hn he, pair_apply_mem hxi
          ((dom_eq_of_isFunc hxf).symm ▸ hEZ' he), _, hy,
            (hsl.pair_iff (hJO (hxJ hn he))).mpr rfl⟩, ?_⟩
        rcases (ho.mem he').mem_trichotomous (ho.mem he₀') with h' | h' | h'
        · exact (ZFSet.mem_asymm hey (hsp hlk hn (hEE he) (hEE he₀) h')).elim
        · exact h' ▸ hγe
        · exact (ho.mem he').isTransitive.mem_trans hγe h'
      · rw [Finset.card_insert_of_notMem hlL]
        exact (Finset.card_insert_le _ _).trans (by omega)
      have hnn : n' ≠ n := fun h ↦ hnD (h ▸ Finset.mem_insert_self _ _)
      rcases Finset.mem_insert.mp hm with rfl | hm
      swap
      · exact (h m hm n' hn' fun h ↦ hnD (Finset.mem_insert_of_mem h)).mono
          (nodes_mono (img_mono hEE''))
      -- the nodes of the other candidates are incomparable
      refine .inl fun y hy z hz hyz ↦ ?_
      have hEZ'' : E'' ⊆ Z := fun _ h ↦ hEZ' (hEE'' h)
      obtain ⟨e, he, rfl⟩ := (mem_nodes_img hsl hJO (hx n' hn').2 hEZ'').mp hy
      obtain ⟨e', he', rfl⟩ := (mem_nodes_img hsl hJO (hx n' hn').2 hEZ'').mp hz
      have h1 := hEE (hEE'' he)
      have h2 := hEE (hEE'' he')
      have hc := hxe e (hE₁Z h1)
      have hc' := hxe e' (hE₁Z h2)
      rcases (ho.mem (hE₁O h1)).mem_trichotomous (ho.mem (hE₁O h2)) with h' | h' | h'
      · have h3 := hsp hlk hn h1 h2 h'
        have h3' := hsp hlk hn' h1 h2 h'
        have h4 := hc'.node n hn m hlk
        have h5 := (ho.mem (hsl.apply_mem (hJO (hc'.mem n hn)))).isTransitive.mem_trans h3 h4
        have h6 := hCl _ (hE''C he) _ (hE''C he') h5
        have h7 := hc'.trace m hlL' n' hn' n hn _ h3' hyz
        rcases (ho.mem (hsl.apply_mem (hJO (hc.mem n hn)))).mem_trichotomous
          (ho.mem (hsl.apply_mem (hJO (hc.mem n' hn')))) with h8 | h8 | h8
        · exact (hc.free m hlL' n hn n' hn' hnn.symm).2 (hS.pred _ _ _ h6 h7 h8)
        · exact (hc.free m hlL' n hn n' hn' hnn.symm).1 h8
        · exact (hc.free m hlL' n' hn' n hn hnn).2 (hS.pred _ _ _ h7 h6 h8)
      · subst h'
        exact ZFSet.mem_irrefl _ (hS.lt _ _ hyz).1
      · have h3 := hsp hlk hn' h2 h1 h'
        have h4 := hc.node n' hn' m hlk
        exact ZFSet.mem_asymm (hS.lt _ _ hyz).1
          ((ho.mem (hsl.apply_mem (hJO (hc.mem n' hn')))).isTransitive.mem_trans h3 h4)
  obtain ⟨E', hE', hEE, hu, D, hD, h⟩ := key L fun _ h ↦ h
  obtain ⟨n, hn, hnD⟩ : ∃ n < n₀, n ∉ D := by
    by_contra! h'
    have := Finset.card_le_card (fun n hn ↦ h' n (Finset.mem_range.mp hn) : Finset.range n₀ ⊆ D)
    rw [Finset.card_range] at this
    omega
  have hEZ' : E' ⊆ Z := fun _ h ↦ hE₁Z (hEE h)
  have hsi := hs i hi
  refine ⟨img J (x n) E', himg hn hE', ZFSet.sep_subset, fun γ hγ ↦ ?_, fun y hy z hz hyz ↦ ?_,
    fun l hl ↦ h l hl n hn hnD⟩
  · obtain ⟨e, he, hγe⟩ := hu γ hγ
    have hc := hxe e (hEZ' he)
    exact ⟨_, (mem_img (hx n hn).2 hEZ').mpr ⟨e, he, rfl⟩,
      (ho.mem (hJO (hc.mem n hn))).isTransitive.mem_trans hγe (hc.large n hn)⟩
  · obtain ⟨e, he, rfl⟩ := (mem_nodes_img hsi hJO (hx n hn).2 hEZ').mp hy
    obtain ⟨e', he', rfl⟩ := (mem_nodes_img hsi hJO (hx n hn).2 hEZ').mp hz
    have h1 := hEE₁ (hEE he)
    have h2 := hEE₁ (hEE he')
    have h3 := hS.trans _ _ _ ((hxe e (hEZ' he)).above n hn) hyz
    have h4 := (hxe e' (hEZ' he')).above n hn
    rcases (ho.mem (hEO h1)).mem_trichotomous (ho.mem (hEO h2)) with h' | h' | h'
    · exact hEf e h1 e' h2 (hS.pred _ _ _ h3 h4 h')
    · subst h'
      exact ZFSet.mem_irrefl _ (hS.lt _ _ hyz).1
    · exact hEf e' h2 e h1 (hS.pred _ _ _ h4 h3 h')

assert_standard_axioms exists_next_indices

end TopologyByExample.Forcing.PnRows
