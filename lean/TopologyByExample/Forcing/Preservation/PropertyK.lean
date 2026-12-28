/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.OnePoint
public import TopologyByExample.Forcing.Poset.Product
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Property (K) and the countable chain condition of products

A poset has property (K) if every sequence of `ω₁` conditions has an uncountable subsequence of
pairwise compatible conditions. This holds if the poset is the union of countably many sets of
pairwise compatible conditions, or of countably many sets with antichains of bounded finite size.

* `HasCCC.countable_of_incompatible`: a set which is mapped to pairwise incompatible conditions of
  a ccc poset is countable.
* `HasCCC.of_relation`: the ccc is inherited along a map which preserves incompatibility.
* `CoherentTree.prod_hasCCC_comm`, `hasCCC_of_prod`: the ccc of a product does not depend on the
  order of the factors, and it implies the ccc of the factors.
* `HasPropertyKIn.prod_hasCCC`: the product of a poset with property (K) and a ccc poset is ccc.
* `hasPropertyKIn_of_cover`, `exists_uncountable_linked`: sufficient conditions for property (K).

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q T : ForcingPoset M}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Let `P` be ccc. If a definable relation assigns conditions to the members of `W`, and different
members of `W` have incompatible conditions, then `W` is countable. -/
theorem HasCCC.countable_of_incompatible (hP : HasCCC M P) {W : ZFSet.{u}} (hW : W ∈ M)
    (hR : Definable2 M R) (h : ∀ x ∈ W, ∃ p ∈ P.P, R x p)
    (hc : ∀ x ∈ W, ∀ y ∈ W, ∀ p ∈ P.P, ∀ q ∈ P.P, R x p → R y q → P.Compat p q → x = y) :
    IsCountableIn M W := by
  obtain ⟨A, hA, ha, hi⟩ := exists_antichain_hasInjectionIn P hW hR h hc
  exact hasInjectionIn_trans hW hA omega_mem hi (hP A hA ha)

/-- Transfer the countable chain condition along an internal choice of
incompatibility-preserving images. -/
theorem HasCCC.of_relation (h : HasCCC M Q) (hr : Definable2 M R)
    (ht : ∀ p ∈ P.P, ∃ q ∈ Q.P, R p q)
    (hc : ∀ a ∈ P.P, ∀ b ∈ P.P, ∀ x ∈ Q.P, ∀ y ∈ Q.P, R a x → R b y →
      Q.Compat x y → P.Compat a b) : HasCCC M P := fun _ hA ha ↦
  h.countable_of_incompatible hA hr (fun p hp ↦ ht p (ha.1 hp)) fun a ha' b hb x hx y hy h h' hxy ↦
    by_contra fun hne ↦ ha.2 a ha' b hb hne (hc a (ha.1 ha') b (ha.1 hb) x hx y hy h h' hxy)

/-- The chain condition of a product does not depend on the order of the factors. -/
theorem CoherentTree.prod_hasCCC_comm (h : HasCCC M (prodPoset P T)) :
    HasCCC M (prodPoset T P) := by
  have hP := P.P_mem
  have hT := T.P_mem
  refine h.of_relation
    (R := fun x y ↦ ∃ p ∈ P.P, ∃ t ∈ T.P, x = ZFSet.pair t p ∧ y = ZFSet.pair p t) (by zfdef)
    (fun x hx ↦ ?_) ?_
  · obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, p, hp, t, ht, rfl, rfl⟩
  · rintro _ - _ - _ - _ - ⟨p, hp, t, ht, rfl, rfl⟩ ⟨q, hq, s, hs, rfl, rfl⟩ hc
    exact (prodPoset_compat_iff ht hp hs hq).mpr ((prodPoset_compat_iff hp ht hq hs).mp hc).symm

/-- The first factor of a ccc product is ccc. -/
theorem hasCCC_of_prod (hp : HasCCC M (prodPoset Q T)) : HasCCC M Q := by
  have h1 := T.one_mem
  refine hp.of_relation (R := fun q x ↦ x = ZFSet.pair q T.one) (by zfdef)
    (fun q hq ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, T.one_mem_P⟩, rfl⟩) ?_
  rintro p hp q hq _ - _ - rfl rfl hc
  exact ((prodPoset_compat_iff hp T.one_mem_P hq T.one_mem_P).mp hc).1

/-- The poset with one condition is ccc. -/
theorem pointPoset_hasCCC : HasCCC M (pointPoset M) := fun _ hA h ↦
  isCountableIn_of_subset hA (pointPoset M).P_mem h.1 (isCountableIn_singleton (empty_mem M))

/-- Every sequence of `ω₁` conditions in the model has an uncountable subsequence of pairwise
compatible conditions. -/
@[expose] def HasPropertyKIn (M : Set ZFSet.{u}) [TransitiveModel M] (P : ForcingPoset M) : Prop :=
  ∀ ρ ∈ M, ZFSet.IsFunc (aleph1In M) P.P ρ → ∃ A ∈ M, A ⊆ aleph1In M ∧ ¬ IsCountableIn M A ∧
    ∀ c ∈ A, ∀ c' ∈ A, P.Compat (apply ρ c) (apply ρ c')

/-- The product of a poset with property (K) and a ccc poset is ccc. -/
theorem HasPropertyKIn.prod_hasCCC (hP : HasPropertyKIn M P) (hQ : HasCCC M Q) :
    HasCCC M (prodPoset P Q) := by
  intro A hA hanti
  by_contra hu
  have hO := aleph1In_mem (M := M)
  have hPM := P.P_mem
  have hQM := Q.P_mem
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hfA {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) := apply_mem_codomain hff hξ
  -- the first coordinates
  obtain ⟨ρ, hρ, hρf, hρs⟩ := exists_selector_of_definable hO hPM
    (P := fun ξ p ↦ ∃ q ∈ Q.P, apply f ξ = ZFSet.pair p q) (by zfdef) fun ξ hξ ↦ by
      obtain ⟨p, hp, q, hq, he⟩ := ZFSet.mem_prod.mp (hanti.1 (hfA hξ))
      exact ⟨p, hp, q, hq, he⟩
  obtain ⟨B, hB, hBs, hBc, hBK⟩ := hP ρ hρ hρf
  -- the second coordinates of the chosen subsequence are pairwise incompatible
  refine hBc (hQ.countable_of_incompatible hB
    (R := fun ξ q ↦ apply f ξ = ZFSet.pair (apply ρ ξ) q) (by zfdef)
    (fun ξ hξ ↦ hρs ξ (hBs hξ)) fun ξ hξ η hη p hp q hq h h' hc ↦ ?_)
  refine IsInjection.apply_inj ⟨hff, hfi⟩ (hBs hξ) (hBs hη) (by_contra fun hne ↦ ?_)
  refine hanti.2 _ (hfA (hBs hξ)) _ (hfA (hBs hη)) hne ?_
  rw [h, h']
  exact (prodPoset_compat_iff (apply_mem_codomain hρf (hBs hξ)) hp
    (apply_mem_codomain hρf (hBs hη)) hq).mpr ⟨hBK ξ hξ η hη, hc⟩

/-- A poset with property (K) is ccc. -/
theorem HasPropertyKIn.hasCCC (hP : HasPropertyKIn M P) : HasCCC M P :=
  hasCCC_of_prod (hP.prod_hasCCC pointPoset_hasCCC)

/-- A poset has property (K) if it is the union of countably many sets of pairwise compatible
conditions. The sets are the sections of a definable relation. -/
theorem hasPropertyKIn_of_cover {I : ZFSet.{u}} (hI : I ∈ M) (hc : IsCountableIn M I)
    (hR : Definable2 M R) (h : ∀ p ∈ P.P, ∃ i ∈ I, R i p)
    (hl : ∀ i ∈ I, ∀ p ∈ P.P, ∀ q ∈ P.P, R i p → R i q → P.Compat p q) : HasPropertyKIn M P := by
  intro ρ hρ hρf
  have hO := aleph1In_mem (M := M)
  obtain ⟨i, hi, hu⟩ := exists_uncountable_fibre (R := fun i ξ ↦ R i (apply ρ ξ)) hO hI
    not_isCountableIn_aleph1In hc (by zfdef [hR]) fun ξ hξ ↦ h _ (apply_mem_codomain hρf hξ)
  have hiM := trans hI hi
  refine ⟨_, sep_mem_of_definable (by zfdef [hR]) hO, ZFSet.sep_subset, hu, fun c hc c' hc' ↦ ?_⟩
  obtain ⟨hc, h⟩ := ZFSet.mem_sep.mp hc
  obtain ⟨hc', h'⟩ := ZFSet.mem_sep.mp hc'
  exact hl i hi _ (apply_mem_codomain hρf hc) _ (apply_mem_codomain hρf hc') h h'

/-- A countable poset has property (K). -/
theorem hasPropertyKIn_of_isCountableIn (h : IsCountableIn M P.P) : HasPropertyKIn M P :=
  hasPropertyKIn_of_cover P.P_mem h (R := fun i p ↦ p = i) (by zfdef)
    (fun p hp ↦ ⟨p, hp, rfl⟩) <| by
    rintro _ hi _ - _ - rfl rfl
    exact .refl hi

/-- The product of the poset with one condition and a ccc poset is ccc. -/
theorem pointPoset_prod_hasCCC (hQ : HasCCC M Q) : HasCCC M (prodPoset (pointPoset M) Q) :=
  (hasPropertyKIn_of_isCountableIn (isCountableIn_singleton (empty_mem M))).prod_hasCCC hQ

/-- Let `R` be a definable symmetric relation such that among any `k + 1` different members of an
uncountable set `W` there are two related ones. Then `W` has an uncountable subset of which any two
different members are related. -/
theorem exists_uncountable_linked (hR : Definable2 M R) (hs : ∀ x y, R x y → R y x) (k : ℕ) :
    ∀ {W : ZFSet.{u}}, W ∈ M → ¬ IsCountableIn M W →
      (∀ S : Finset ZFSet.{u}, S.card = k + 1 → (∀ x ∈ S, x ∈ W) →
        ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ R x y) →
    ∃ B ∈ M, B ⊆ W ∧ ¬ IsCountableIn M B ∧ ∀ x ∈ B, ∀ y ∈ B, x ≠ y → R x y := by
  induction k with
  | zero =>
    intro W _ hWc h
    obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty W).resolve_left fun he ↦
      hWc (he ▸ isCountableIn_of_isFiniteIn (empty_mem M) isFiniteIn_empty)
    obtain ⟨y, hy, z, hz, hne, -⟩ := h {x} (Finset.card_singleton x) fun y hy ↦
      Finset.mem_singleton.mp hy ▸ hx
    exact (hne ((Finset.mem_singleton.mp hy).trans (Finset.mem_singleton.mp hz).symm)).elim
  | succ k ih =>
    intro W hW hWc h
    have hWa {a : ZFSet.{u}} (ha : a ∈ W) : ZFSet.sep (fun x ↦ x ≠ a ∧ ¬ R a x) W ∈ M :=
      have haM := trans hW ha
      sep_mem_of_definable (by zfdef [hR]) hW
    by_cases hex : ∃ a ∈ W, ¬ IsCountableIn M (ZFSet.sep (fun x ↦ x ≠ a ∧ ¬ R a x) W)
    · -- the members not related to `a` satisfy the hypothesis for `k`
      obtain ⟨a, ha, hac⟩ := hex
      obtain ⟨B, hB, hBs, hBc, hBR⟩ := ih (hWa ha) hac fun S hS hSW ↦ by
        classical
        have hSa {x : ZFSet.{u}} (hx : x ∈ S) := (ZFSet.mem_sep.mp (hSW x hx)).2
        obtain ⟨x, hx, y, hy, hne, hxy⟩ := h (insert a S)
          (by rw [Finset.card_insert_of_notMem fun h ↦ (hSa h).1 rfl, hS]) fun x hx ↦ by
            rcases Finset.mem_insert.mp hx with rfl | hx
            exacts [ha, (ZFSet.mem_sep.mp (hSW x hx)).1]
        rcases Finset.mem_insert.mp hx with rfl | hx' <;>
          rcases Finset.mem_insert.mp hy with rfl | hy'
        · exact (hne rfl).elim
        · exact ((hSa hy').2 hxy).elim
        · exact ((hSa hx').2 (hs _ _ hxy)).elim
        · exact ⟨x, hx', y, hy', hne, hxy⟩
      exact ⟨B, hB, fun x hx ↦ (ZFSet.mem_sep.mp (hBs hx)).1, hBc, hBR⟩
    · -- a maximal set of related members is uncountable
      push Not at hex
      obtain ⟨B, hB, -, hBW, hBR, hmax⟩ := exists_maximal_pairwise hW (empty_mem M) hR hs
        (ZFSet.empty_subset _) fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      refine ⟨B, hB, hBW, fun hBc ↦ hWc ?_, hBR⟩
      refine hasInjectionIn_of_cover (R := fun a x ↦ x = a ∨ ¬ R a x) omega_mem isCardinalIn_omega
        subset_rfl hW hB hBc (by zfdef [hR]) (fun x hx ↦ ?_) fun a ha ↦ ?_
      · rcases hmax x hx with hxB | ⟨a, ha, hxa⟩
        · exact ⟨x, hxB, .inl rfl⟩
        · exact ⟨a, ha, .inr fun h ↦ hxa (hs _ _ h)⟩
      · have haM := trans hB ha
        refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hR]) hW)
          (insert_mem haM (hWa (hBW ha))) (fun x hx ↦ ?_)
          (isCountableIn_insert haM (hWa (hBW ha)) (hex a (hBW ha)))
        obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
        by_cases he : x = a
        · exact ZFSet.mem_insert_iff.mpr (.inl he)
        · exact ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_sep.mpr ⟨hx, he, h.resolve_left he⟩))

end TopologyByExample.Forcing
