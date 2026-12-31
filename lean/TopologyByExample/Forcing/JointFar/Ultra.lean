/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.FarRelationRows.Setting
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.IndependentSplitting.Covering

/-!
# Extending filters to ultrafilters inside a model

Let `F` be a set of sets of natural numbers in a model of the continuum hypothesis which is closed
under intersections and does not contain the empty set. We decide the sets of natural numbers one
after the other, and find an ultrafilter of the model which contains `F`. The ultrafilter may be
principal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C F L X e r z α β : ZFSet.{u}}

/-- The set `z` is an ultrafilter of the model on the natural numbers, perhaps a principal one. -/
structure IsUltra (V : Set ZFSet.{u}) [TransitiveModel V] (z : ZFSet.{u}) : Prop where
  /-- The ultrafilter consists of sets of natural numbers. -/
  sub : z ⊆ realsIn V
  /-- The empty set is not a member. -/
  empty : ∅ ∉ z
  /-- The ultrafilter is closed under intersections. -/
  inter : ∀ A ∈ z, ∀ C ∈ z, A ∩ C ∈ z
  /-- One of each set and its complement belongs to the ultrafilter. -/
  ultra : ∀ A ∈ realsIn V, A ∈ z ∨ co A ∈ z

theorem IsUltra.up (h : IsUltra V z) (hA : A ∈ z) (hC : C ∈ realsIn V) (hs : A ⊆ C) : C ∈ z := by
  refine (h.ultra C hC).resolve_right fun h' ↦ h.empty ?_
  convert h.inter A hA _ h'
  symm
  rw [ZFSet.eq_empty]
  exact fun n hn ↦ (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (hs (ZFSet.mem_inter.mp hn).1)

theorem IsUltra.of_union (h : IsUltra V z) (hA : A ∈ realsIn V) (hC : C ∈ realsIn V)
    (hu : A ∪ C ∈ z) : A ∈ z ∨ C ∈ z := by
  refine (h.ultra A hA).imp_right fun h' ↦ h.up (h.inter _ hu _ h') hC fun n hn ↦ ?_
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact (ZFSet.mem_union.mp h1).resolve_left (mem_co.mp h2).2

/-- One step: the set `y` or its complement has the number `α`, and `y` is consistent with finitely
many earlier sets and a member of `F`. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (e F α r y : ZFSet.{u}) : Prop :=
  (∃ A ∈ realsIn V, ZFSet.pair α A ∈ e ∧ (y = A ∨ y = co A)) ∧
    ∀ L ∈ finSubsetsIn V (aleph1In V), L ⊆ α → ∀ X ∈ F, ∃ n ∈ X, n ∈ y ∧
      ∀ ξ ∈ L, ∀ C ∈ realsIn V, ZFSet.pair ξ C ∈ r → n ∈ C

private theorem next_def (he : e ∈ V) (hF : F ∈ V) : Definable3 V (Next V e F) := by
  have h1 := realsIn_mem (V := V)
  have h2 := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold Next
  zfdef [definable_co]

private theorem next_exists (he : ZFSet.IsFunc (aleph1In V) (realsIn V) e)
    (hFs : F ⊆ realsIn V) (hFi : ∀ A ∈ F, ∀ C ∈ F, A ∩ C ∈ F) (hα : α ∈ aleph1In V)
    (h : ∀ L ∈ finSubsetsIn V (aleph1In V), L ⊆ α → ∀ X ∈ F, ∃ n ∈ X,
      ∀ ξ ∈ L, ∀ C ∈ realsIn V, ZFSet.pair ξ C ∈ r → n ∈ C) :
    ∃ y ∈ realsIn V, Next V e F α r y := by
  have h1 := aleph1In_mem (M := V)
  have hA := apply_mem_codomain he hα
  have hp : ZFSet.pair α (apply e α) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc he) ((dom_eq_of_isFunc he).symm ▸ hα)
  by_contra! hno
  have h2 := hno _ hA
  have h3 := hno _ (co_mem hA)
  unfold Next at h2 h3
  push Not at h2 h3
  obtain ⟨L, hL, hLα, X, hX, h2⟩ := h2 ⟨_, hA, hp, .inl rfl⟩
  obtain ⟨L', hL', hLα', X', hX', h3⟩ := h3 ⟨_, hA, hp, .inr rfl⟩
  obtain ⟨M, hM, hMm⟩ := exists_mem_finSubsetsIn h1 ((finite_of_mem_finSubsetsIn h1 hL).union
    (finite_of_mem_finSubsetsIn h1 hL')) fun x hx ↦ hx.elim
      (((mem_finSubsetsIn h1).mp hL).2.1 ·) (((mem_finSubsetsIn h1).mp hL').2.1 ·)
  obtain ⟨n, hn, h4⟩ := h M hM (fun x hx ↦ ((hMm x).mp hx).elim (hLα ·) (hLα' ·)) _
    (hFi X hX X' hX')
  obtain ⟨hn, hn'⟩ := ZFSet.mem_inter.mp hn
  by_cases hnA : n ∈ apply e α
  · obtain ⟨ξ, hξ, C, hC, h5, h6⟩ := h2 n hn hnA
    exact h6 (h4 ξ ((hMm ξ).mpr (.inl hξ)) C hC h5)
  · obtain ⟨ξ, hξ, C, hC, h5, h6⟩ := h3 n hn' (mem_co.mpr ⟨sub_omega (hFs hX) hn, hnA⟩)
    exact h6 (h4 ξ ((hMm ξ).mpr (.inr hξ)) C hC h5)

/-- **Ultrafilters.** Under the continuum hypothesis a family of sets of natural numbers which is
closed under intersections and does not contain the empty set is contained in an ultrafilter of the
model. -/
theorem exists_isUltra (hCH : CHIn V) (hF : F ∈ V) (hFs : F ⊆ realsIn V)
    (hFi : ∀ A ∈ F, ∀ C ∈ F, A ∩ C ∈ F) (hF0 : ∅ ∉ F) (hFn : ∃ X, X ∈ F) :
    ∃ z ∈ V, IsUltra V z ∧ F ⊆ z := by
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hP := realsIn_mem (V := V)
  have hω := omega_reals (V := V)
  obtain ⟨X₀, hX₀⟩ := hFn
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hP h1 hω hCH
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hP hω (next_def he hF)
    fun α hα r _ hrf hprev ↦ next_exists hef hFs hFi hα fun L hL hLα X hX ↦ by
      have hLf := finite_of_mem_finSubsetsIn h1 hL
      rcases Set.eq_empty_or_nonempty {x | x ∈ L} with h0 | hne
      · obtain ⟨n, hn⟩ := (ZFSet.eq_empty_or_nonempty X).resolve_left fun h ↦ hF0 (h ▸ hX)
        exact ⟨n, hn, fun ξ hξ ↦ (h0.le hξ).elim⟩
      obtain ⟨μ, hμ, hmax⟩ := Set.exists_max_image _ ZFSet.rank hLf hne
      have hLo {ξ} (hξ : ξ ∈ L) := ((mem_finSubsetsIn h1).mp hL).2.1 hξ
      obtain ⟨L', hL', hm⟩ := exists_mem_finSubsetsIn h1 (S := {x | x ∈ L ∧ x ≠ μ})
        (hLf.subset fun x h ↦ h.1) fun x hx ↦ hLo hx.1
      have hlt {x} (hx : x ∈ L) (hxμ : x ≠ μ) : x ∈ μ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem (hLo hx)) (hO.mem (hLo hμ)) with
          h | h | h
        exacts [h, (hxμ h).elim, ((hmax x hx).not_gt (ZFSet.rank_lt_of_mem h)).elim]
      obtain ⟨n, hn, hnμ, h⟩ := (hprev μ (hLα hμ)).2 L' hL'
        (fun x hx ↦ hlt ((hm x).mp hx).1 ((hm x).mp hx).2) X hX
      refine ⟨n, hn, fun ξ hξ C hC hp ↦ ?_⟩
      by_cases hξμ : ξ = μ
      · subst hξμ
        exact apply_eq_of_mem (isFunction_of_isFunc hrf) hp ▸ hnμ
      · exact h ξ ((hm ξ).mpr ⟨hξ, hξμ⟩) C hC (pair_mem_restrict.mpr ⟨hp, hlt hξ hξμ⟩)
  obtain ⟨hf, hff⟩ := (mem_funsIn h1 hP).mp hf
  have hfF := isFunction_of_isFunc hff
  have hfp {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply f α) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hα)
  have hfm {α} (hα : α ∈ aleph1In V) : apply f α ∈ realsIn V := apply_mem_codomain hff hα
  -- finitely many of the sets and a member of `F` have a common element
  have hcon (s : Set ZFSet.{u}) (hs : s.Finite) (hso : ∀ x ∈ s, x ∈ aleph1In V) (X) (hX : X ∈ F) :
      ∃ n ∈ X, ∀ ξ ∈ s, n ∈ apply f ξ := by
    obtain ⟨L, hL, hm⟩ := exists_mem_finSubsetsIn h1 hs hso
    obtain ⟨β, hβ, hb⟩ : ∃ β ∈ aleph1In V, ∀ x ∈ L, x ∈ β := by
      rcases s.eq_empty_or_nonempty with rfl | hne
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx ↦ ((hm x).mp hx).elim⟩
      obtain ⟨μ, hμ, hmax⟩ := Set.exists_max_image s ZFSet.rank hs hne
      refine ⟨insert μ μ, isLimitOrdinal_aleph1In.2.2 μ (hso μ hμ), fun x hx ↦
        ZFSet.mem_insert_iff.mpr ?_⟩
      have hx := (hm x).mp hx
      rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem (hso x hx)) (hO.mem (hso μ hμ)) with
        h | h | h
      exacts [.inr h, .inl h, ((hmax x hx).not_gt (ZFSet.rank_lt_of_mem h)).elim]
    obtain ⟨n, hn, -, h⟩ := (hstep β hβ).2 L hL hb X hX
    exact ⟨n, hn, fun ξ hξ ↦ h ξ ((hm ξ).mpr hξ) _ (hfm (hso ξ hξ))
      (pair_mem_restrict.mpr ⟨hfp (hso ξ hξ), hb ξ ((hm ξ).mpr hξ)⟩)⟩
  have hdec {A} (hA : A ∈ realsIn V) : ∃ α ∈ aleph1In V, apply f α = A ∨ apply f α = co A := by
    obtain ⟨α, hα, hp⟩ := hes A hA
    obtain ⟨⟨C, -, hC, h⟩, -⟩ := hstep α hα
    obtain rfl := (isFunction_of_isFunc hef).2 α _ _ hC hp
    exact ⟨α, hα, h⟩
  let z := ZFSet.sep (fun X ↦ ∃ α ∈ aleph1In V, ZFSet.pair α X ∈ f) (realsIn V)
  have hz : z ∈ V := sep_mem_of_definable (by zfdef) hP
  have hm {X} : X ∈ z ↔ ∃ α ∈ aleph1In V, apply f α = X := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, α, hα, h⟩ ↦ ⟨α, hα, apply_eq_of_mem hfF h⟩, ?_⟩
    rintro ⟨α, hα, rfl⟩
    exact ⟨hfm hα, α, hα, hfp hα⟩
  refine ⟨z, hz, ⟨ZFSet.sep_subset, fun h ↦ ?_, fun A hA C hC ↦ ?_, fun A hA ↦ ?_⟩, fun X hX ↦ ?_⟩
  · obtain ⟨α, hα, h⟩ := hm.mp h
    obtain ⟨n, -, hn⟩ := hcon {α} (Set.finite_singleton _) (fun x hx ↦ hx ▸ hα) X₀ hX₀
    exact ZFSet.notMem_empty n (h ▸ hn α rfl)
  · obtain ⟨α, hα, rfl⟩ := hm.mp hA
    obtain ⟨β, hβ, rfl⟩ := hm.mp hC
    obtain ⟨γ, hγ, h⟩ := hdec (inter_reals (hfm hα) (hfm hβ))
    refine hm.mpr ⟨γ, hγ, h.resolve_right fun h ↦ ?_⟩
    obtain ⟨n, -, hn⟩ := hcon {α, β, γ} (by simp) (fun x hx ↦ by
      rcases hx with rfl | rfl | rfl
      exacts [hα, hβ, hγ]) X₀ hX₀
    have h3 := hn γ (by simp)
    rw [h] at h3
    exact (mem_co.mp h3).2 (ZFSet.mem_inter.mpr ⟨hn α (by simp), hn β (by simp)⟩)
  · obtain ⟨α, hα, h⟩ := hdec hA
    exact h.imp (fun h ↦ hm.mpr ⟨α, hα, h⟩) fun h ↦ hm.mpr ⟨α, hα, h⟩
  · obtain ⟨α, hα, h⟩ := hdec (hFs hX)
    refine hm.mpr ⟨α, hα, h.resolve_right fun h ↦ ?_⟩
    obtain ⟨n, hnX, hn⟩ := hcon {α} (Set.finite_singleton _) (fun x hx ↦ hx ▸ hα) X hX
    exact (mem_co.mp (h ▸ hn α rfl)).2 hnX

end TopologyByExample.Forcing.FarRelationRows.Joint
