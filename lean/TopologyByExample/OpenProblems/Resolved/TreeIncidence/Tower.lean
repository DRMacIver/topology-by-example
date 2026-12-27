/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Rare

/-!
# Successive refinement for finitely many readings and coordinates

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


local notation "w" => ZFSet.omega

variable {K : Set Z} [TransitiveModel K] {κ T F A U V : Z}

omit [TransitiveModel K] in
/-- Avoidance persists under further pointwise refinement. -/
theorem Avoids.refine (h : Avoids K w κ T F U) (hu : Tower K w U) (hv : Refines K w U V) :
    Avoids K w κ T F V := by
  obtain ⟨δ, hd, h⟩ := h
  refine ⟨δ, hd, fun b hb X hx hbx ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := h b hb X hx hbx
  obtain ⟨D, hd, hn', -⟩ := hu.2.1 _ hn
  exact ⟨n, hn, fun E hE he' p hp ↦ he D hd hn' p (hv n hn E hE D hd he' hn' hp)⟩

variable {ι : Type*} {s : Set ι} {t f : ι → Z}

private theorem refine_all (hs : s.Finite) (ha : A ∈ K) (hc : ¬ IsCountableIn K A)
    (ht : ∀ i ∈ s, Admissible K w κ (t i))
    (hf : ∀ i ∈ s, f i ∈ K ∧ IsFunction (f i)) :
    ∃ V ∈ K, Tower K w V ∧ (∀ n ∈ w, ∀ D ∈ K, ZFSet.pair n D ∈ V → D ⊆ A) ∧
      ∀ i ∈ s, Avoids K w κ (t i) (f i) V := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    let V := ZFSet.prod w {A}
    have h : ZFSet.IsFunc w {A} V := by
      refine ⟨fun _ h ↦ h, fun n hn ↦ ⟨A, ZFSet.pair_mem_prod.mpr ⟨hn, by simp⟩, ?_⟩⟩
      exact fun y hy ↦ by simpa using (ZFSet.pair_mem_prod.mp hy).2
    have eq (n D) (h : ZFSet.pair n D ∈ V) : D = A :=
      by simpa using (ZFSet.pair_mem_prod.mp h).2
    exact ⟨_, prod_mem omega_mem (singleton_mem ha), ⟨isFunction_of_isFunc h,
      fun n hn ↦ ⟨A, ha, ZFSet.pair_mem_prod.mpr ⟨hn, by simp⟩, hc⟩,
      fun n _ m _ D _ E _ hd he ↦ by rw [eq _ _ hd, eq _ _ he]⟩,
      fun n _ D _ hd ↦ by rw [eq _ _ hd], by simp⟩
  | @insert i s _ _ ih =>
    obtain ⟨U, hu, hu', hsub, he⟩ := ih (fun j hj ↦ ht j (.inr hj))
      (fun j hj ↦ hf j (.inr hj))
    obtain ⟨hfm, hff⟩ := hf i (Set.mem_insert _ _)
    obtain ⟨V, hv, hv', hr, hi⟩ := (ht i (Set.mem_insert _ _)).2.2 _ hfm hff U hu hu'
    refine ⟨V, hv, hv', ?_, ?_⟩
    · intro n hn D hd hdv x hx
      obtain ⟨E, he, heu, -⟩ := hu'.2.1 _ hn
      exact hsub n hn E he heu (hr _ hn _ hd _ he hdv heu hx)
    intro j hj
    rcases hj with rfl | hj
    · exact hi
    exact (he j hj).refine hu' hr

/-- Choose a sequence descending along a tower and avoiding a given countable
exceptional set. -/
private theorem select_sequence {P : Z → Prop} (ha : A ∈ K) (hv : V ∈ K)
    (ht : Tower K w V) (hs : ∀ n ∈ w, ∀ D ∈ K, ZFSet.pair n D ∈ V → D ⊆ A)
    (hp : Rare K A P) :
    ∃ z ∈ K, ZFSet.IsFunc w A z ∧ (∀ m p, ZFSet.pair m p ∈ z → ¬ P p) ∧
      ∀ n ∈ w, ∀ D ∈ K, ZFSet.pair n D ∈ V →
        ∀ m p, ZFSet.pair m p ∈ z → n ∈ m → p ∈ D := by
  obtain ⟨E, he, hc, he'⟩ := hp
  let R (m p : Z) := p ∉ E ∧ ∃ D ∈ ran V, ZFSet.pair m D ∈ V ∧ p ∈ D
  have hr : Definable2 K R := ((DefinablePred.mem_const he 1).not.and
    (DefinablePred.bex_const trans (ran_mem hv)
      ((Delta0Pred.pair_mem_const trans nonempty hv 1 0).toDefinable.and
        (DefinablePred.mem nonempty 2 0)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨z, hz, hz', hzr⟩ := Singular.select_rel omega_mem ha hr (fun m hm ↦ by
    obtain ⟨D, hd, hmd, hu⟩ := ht.2.1 m hm
    have h : ∃ p ∈ D, p ∉ E := by
      by_contra! hn
      exact hu (isCountableIn_of_subset hd he hn hc)
    obtain ⟨p, hpd, hpe⟩ := h
    exact ⟨p, hs _ hm _ hd hmd hpd, hpe, D, mem_ran.mpr ⟨_, hmd⟩, hmd, hpd⟩)
  refine ⟨z, hz, hz', fun m p h hp ↦
    (hzr _ _ h).1 (he' p (ZFSet.pair_mem_prod.mp (hz'.1 h)).2 hp), ?_⟩
  intro n _ D hd hnd m p hmp hnm
  obtain ⟨-, W, hw, hmw, hp⟩ := hzr _ _ hmp
  exact ht.2.2 _ (ZFSet.pair_mem_prod.mp (hz'.1 hmp)).1 _ hnm _
    (trans (ran_mem hv) hw) _ hd hmw hnd hp

/-- For finitely many readings, simultaneously avoid every fixed column
eventually, and stay outside any given small set of conditions. -/
theorem diagonal_sequence {P : Z → Prop} (hs : s.Finite) (ha : A ∈ K)
    (hc : ¬ IsCountableIn K A) (hp : Rare K A P)
    (ht : ∀ i ∈ s, Admissible K w κ (t i))
    (hf : ∀ i ∈ s, f i ∈ K ∧ IsFunction (f i))
    (hl : ∀ i ∈ s, ∀ δ ∈ κ, Rare K A (fun p ↦ ∃ a ∈ δ, ZFSet.pair p a ∈ f i)) :
    ∃ z ∈ K, ZFSet.IsFunc w A z ∧ (∀ m p, ZFSet.pair m p ∈ z → ¬ P p) ∧
      ∀ i ∈ s, ∀ b ∈ κ, ∀ X ∈ K, ZFSet.pair b X ∈ t i → ∃ n ∈ w,
        ∀ m p, ZFSet.pair m p ∈ z → n ∈ m → ∀ a ∈ X, ZFSet.pair p a ∉ f i := by
  classical
  obtain ⟨V, hv, ht', hs', he⟩ := refine_all hs ha hc ht hf
  choose! δ hd hδ using he
  obtain ⟨z, hz, hfz, hnone, hmem⟩ := select_sequence ha hv ht' hs' (hp.or
    (rare_finite hs fun i hi ↦ hl i hi _ (hd i hi)))
  refine ⟨z, hz, hfz, fun _ _ h hp ↦ hnone _ _ h (.inl hp), ?_⟩
  intro i hi b hb X hx hbx
  obtain ⟨n, hn, he⟩ := hδ i hi _ hb _ hx hbx
  obtain ⟨D, hd, hnd, -⟩ := ht'.2.1 _ hn
  exact ⟨n, hn, fun m p h hnm a ha hpa ↦ hnone m p h (.inr
    ⟨i, hi, a, he D hd hnd p (hmem _ hn _ hd hnd m p h hnm) a ha hpa, hpa⟩)⟩

end TopologyByExample.Forcing.Incidence
