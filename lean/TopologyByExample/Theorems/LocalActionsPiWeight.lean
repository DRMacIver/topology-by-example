/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PiBases

/-!
# Periods in a hyperconnected space of countable π-weight

Successively fixing the action on proper closed sets gives a limiting homeomorphism.
Strong local homogeneity lets us exclude each finite period along the way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private structure Stage (X : Type*) [TopologicalSpace X] where
  f : X ≃ₜ X
  c : Set X
  hc : IsClosed c
  hn : cᶜ.Nonempty

variable [PreirreducibleSpace X] [T1Space X] [Infinite X] [StronglyLocallyHomogeneousSpace X]

private theorem extend_nonreturn (s : Stage X) (p : X) (hp : p ∉ s.f '' s.c) (n : ℕ) :
    ∃ f : X ≃ₜ X, EqOn f s.f s.c ∧ ∀ i : ℕ, 0 < i → i ≤ n → f^[i] p ≠ p := by
  induction n with
  | zero => exact ⟨s.f, fun _ _ ↦ rfl, fun i hi h ↦ by omega⟩
  | succ n ih =>
    obtain ⟨f, hf, hn⟩ := ih
    by_cases hr : f^[n + 1] p = p
    · let A := (fun i : ℕ ↦ f^[i] p) '' Icc 1 n
      have hpA : p ∉ A := by
        rintro ⟨i, hi, he⟩
        exact hn i hi.1 hi.2 he
      have ho : IsOpen ((s.f '' s.c)ᶜ \ A) :=
        (s.f.isClosedMap _ s.hc).isOpen_compl.sdiff ((finite_Icc _ _).image _).isClosed
      obtain ⟨V, hv, hpv, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho ⟨hp, hpA⟩
      obtain ⟨q, hq, hne⟩ := nonempty_preirreducible_inter hv
        (isClosed_singleton (x := p)).isOpen_compl ⟨p, hpv⟩ (finite_singleton p).exists_notMem
      obtain ⟨k, hk, hfix⟩ := hm p hpv q hq
      refine ⟨f.trans k, ?_, ?_⟩
      · intro x hx
        rw [Homeomorph.trans_apply, hf hx]
        exact hfix _ fun he ↦ (hsub he).1 (mem_image_of_mem _ hx)
      have same (i : ℕ) (hi : i ≤ n) : (f.trans k)^[i] p = f^[i] p := by
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [iterate_succ_apply', ih (by omega), iterate_succ_apply', Homeomorph.trans_apply]
          exact hfix _ fun he ↦ (hsub he).2
            ⟨i + 1, ⟨by omega, hi⟩, iterate_succ_apply' _ _ _⟩
      intro i hi hle
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · rw [iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← iterate_succ_apply' (f : X → X) n p, hr, hk]
        exact hne
      · rw [same i (by omega)]
        exact hn i hi (by omega)
    · refine ⟨f, hf, fun i hi hle ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · exact hr
      exact hn i hi (by omega)

omit [Infinite X] [StronglyLocallyHomogeneousSpace X] [T1Space X] in
private theorem proper_union {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hna : Aᶜ.Nonempty) (hnb : Bᶜ.Nonempty) : (A ∪ B)ᶜ.Nonempty := by
  rw [compl_union]
  exact nonempty_preirreducible_inter ha.isOpen_compl hb.isOpen_compl hna hnb

private theorem next_stage (s : Stage X) (K : Set X) (hk : IsClosed K)
    (hn : Kᶜ.Nonempty) (n : ℕ) :
    ∃ t : Stage X, s.c ⊆ t.c ∧ EqOn t.f s.f s.c ∧ K ⊆ t.c ∧ t.f ⁻¹' K ⊆ t.c ∧
      ∀ g : X → X, EqOn g t.f t.c → g^[n + 1] ≠ id := by
  obtain ⟨a, ha⟩ := s.hn
  have hp : s.f a ∉ s.f '' s.c := fun h ↦ ha ((s.f.injective.mem_set_image).mp h)
  let p := s.f a
  obtain ⟨f, hf, hr⟩ := extend_nonreturn s p hp (n + 1)
  let A := (fun i : ℕ ↦ f^[i] p) '' Iic n
  have hA : A.Finite := (finite_Iic n).image _
  have hC := hk.preimage f.continuous
  have hNC : (f ⁻¹' K)ᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    exact ⟨f.symm x, fun h ↦ hx (f.apply_symm_apply x ▸ (show f (f.symm x) ∈ K from h))⟩
  let C := (s.c ∪ K) ∪ ((f ⁻¹' K) ∪ A)
  have hc : IsClosed C := (s.hc.union hk).union (hC.union hA.isClosed)
  have hnc : Cᶜ.Nonempty := proper_union (s.hc.union hk) (hC.union hA.isClosed)
    (proper_union s.hc hk s.hn hn) (proper_union hC hA.isClosed hNC hA.exists_notMem)
  refine ⟨⟨f, C, hc, hnc⟩, fun x h ↦ .inl (.inl h), hf, fun x h ↦ .inl (.inr h),
    fun x h ↦ .inr (.inl h), fun g hg hper ↦ ?_⟩
  have he (i : ℕ) (hi : i ≤ n + 1) : g^[i] p = f^[i] p := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih (by omega), iterate_succ_apply']
      exact hg (.inr (.inr ⟨i, show i ≤ n by omega, rfl⟩))
  exact hr _ (by omega) le_rfl ((he _ le_rfl).symm.trans (congrFun hper p))

omit [PreirreducibleSpace X] [StronglyLocallyHomogeneousSpace X] in
private theorem limit_stage (s : ℕ → Stage X) (hm : ∀ n, (s n).c ⊆ (s (n + 1)).c)
    (he : ∀ n, EqOn (s (n + 1)).f (s n).f (s n).c)
    (hc : ∀ K : Set X, IsClosed K → Kᶜ.Nonempty →
      ∃ n, K ⊆ (s n).c ∧ (s n).f ⁻¹' K ⊆ (s n).c) :
    ∃ f : X ≃ₜ X, ∀ n, EqOn f (s n).f (s n).c := by
  classical
  have hmono : Monotone (fun n ↦ (s n).c) := monotone_nat_of_le_succ hm
  have hag {n m : ℕ} (h : n ≤ m) : EqOn (s m).f (s n).f (s n).c := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih => exact ((he m).mono (hmono h)).trans ih
  have cover (x : X) : ∃ n, x ∈ (s n).c := by
    obtain ⟨n, hn, -⟩ := hc {x} isClosed_singleton (finite_singleton x).exists_notMem
    exact ⟨n, hn rfl⟩
  choose N hN using cover
  let f (x : X) := (s (N x)).f x
  have h (n : ℕ) : EqOn f (s n).f (s n).c := by
    intro x hx
    rcases le_total (N x) n with hl | hl
    · exact (hag hl (hN x)).symm
    · exact hag hl hx
  have hi : Injective f := by
    intro x y hxy
    let n := max (N x) (N y)
    rw [h n (hmono (le_max_left _ _) (hN x)), h n (hmono (le_max_right _ _) (hN y))] at hxy
    exact (s n).f.injective hxy
  have hs : Surjective f := by
    intro x
    obtain ⟨n, -, hn⟩ := hc {x} isClosed_singleton (finite_singleton x).exists_notMem
    obtain ⟨y, hy⟩ := (s n).f.surjective x
    exact ⟨y, (h n (hn hy)).trans hy⟩
  have hcl : IsClosedMap f := by
    intro K hk
    by_cases hu : K = univ
    · rw [hu, image_univ, hs.range_eq]
      exact isClosed_univ
    obtain ⟨n, hn, -⟩ := hc K hk (nonempty_compl.mpr hu)
    rw [image_congr (fun _ hx ↦ h n (hn hx))]
    exact (s n).f.isClosedMap _ hk
  have hct : Continuous f := by
    refine continuous_iff_isClosed.mpr fun K hk ↦ ?_
    by_cases hu : K = univ
    · rw [hu, preimage_univ]
      exact isClosed_univ
    obtain ⟨n, -, hn⟩ := hc K hk (nonempty_compl.mpr hu)
    have e : f ⁻¹' K = (s n).f ⁻¹' K := by
      ext x
      change f x ∈ K ↔ (s n).f x ∈ K
      constructor
      · intro hx
        obtain ⟨y, hy⟩ := (s n).f.surjective (f x)
        have hey : (s n).f y ∈ K := hy.symm ▸ hx
        exact hi ((h n (hn hey)).trans hy) ▸ hey
      · intro hx
        rw [h n (hn hx)]
        exact hx
    rw [e]
    exact hk.preimage (s n).f.continuous
  exact ⟨(Equiv.ofBijective f ⟨hi, hs⟩).toHomeomorphOfContinuousClosed hct hcl, h⟩

private theorem avoid_stage (s : Stage X) (K : Set X) (hk : IsClosed K)
    (hn : Kᶜ.Nonempty) (n : ℕ) (k : X ≃ₜ X) :
    ∃ t : Stage X, s.c ⊆ t.c ∧ EqOn t.f s.f s.c ∧ K ⊆ t.c ∧ t.f ⁻¹' K ⊆ t.c ∧
      ∀ g : X → X, EqOn g t.f t.c → (k.symm ∘ g)^[n + 1] ≠ id := by
  have hn' : (k ⁻¹' K)ᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨y, rfl⟩ := k.surjective x
    exact ⟨y, hx⟩
  obtain ⟨t, ht, hf, -, hp, hr⟩ := next_stage {s with f := s.f.trans k.symm}
    (k ⁻¹' K) (hk.preimage k.continuous) hn' n
  refine ⟨⟨t.f.trans k, t.c ∪ K, t.hc.union hk, proper_union t.hc hk t.hn hn⟩,
    fun x hx ↦ .inl (ht hx), ?_, fun x hx ↦ .inr hx, fun x hx ↦ .inl (hp hx), ?_⟩
  · intro x hx
    exact (congrArg k (hf hx)).trans (k.apply_symm_apply _)
  · intro g hg
    apply hr
    intro x hx
    exact (congrArg k.symm (hg (.inl hx))).trans (k.symm_apply_apply _)

private theorem diagonal [CountablePiWeight X] (k : ℕ → X ≃ₜ X) :
    ∃ f : X ≃ₜ X, ∀ n : ℕ, ((k n).symm ∘ f)^[n + 1] ≠ id := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := CountablePiWeight.out (X := X)
  obtain ⟨a, ha, -⟩ := hr _ isOpen_univ univ_nonempty
  have : Nonempty B := ⟨⟨a, ha⟩⟩
  have := hn.to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat B
  let K (n : ℕ) := (u n).valᶜ
  have ho (n : ℕ) := hb _ (u n).property
  choose step hsub he hk hp hper using fun n s ↦ avoid_stage s (K n)
    (ho n).1.isClosed_compl (by simpa [K] using (ho n).2) n (k n)
  let init : Stage X := ⟨Homeomorph.refl X, ∅, isClosed_empty, by simp⟩
  let s : ℕ → Stage X := fun n ↦ Nat.rec init step n
  have hc (C : Set X) (hC : IsClosed C) (hne : Cᶜ.Nonempty) :
      ∃ n, C ⊆ (s n).c ∧ (s n).f ⁻¹' C ⊆ (s n).c := by
    obtain ⟨V, hv, hvs⟩ := hr _ hC.isOpen_compl hne
    obtain ⟨n, hnv⟩ := hu ⟨V, hv⟩
    have hck : C ⊆ K n := by
      unfold K
      rw [hnv]
      exact subset_compl_comm.mpr hvs
    exact ⟨n + 1, hck.trans (hk n (s n)), (preimage_mono hck).trans (hp n (s n))⟩
  obtain ⟨f, hf⟩ := limit_stage s (fun n ↦ hsub n (s n)) (fun n ↦ he n (s n)) hc
  exact ⟨f, fun n ↦ hper n (s n) f (hf (n + 1))⟩

omit [Infinite X] in
/-- An infinite hyperconnected T₁ space of countable π-weight admitting transitive local
motions has a homeomorphism of infinite order. -/
theorem finite_of_preirreducible_piWeight_slh_torsion [CountablePiWeight X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨f, hf⟩ := diagonal fun _ ↦ Homeomorph.refl X
  obtain ⟨n, hn, hn'⟩ := TorsionHomeomorphismGroup.out f
  cases n with
  | zero => omega
  | succ n => exact hf n hn'

omit [Infinite X] in
/-- Such an infinite space has uncountably many homeomorphisms. -/
theorem finite_of_preirreducible_piWeight_slh_countable [CountablePiWeight X]
    [CountableHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨k, hk⟩ := exists_surjective_nat (X ≃ₜ X)
  obtain ⟨f, hf⟩ := diagonal k
  obtain ⟨n, rfl⟩ := hk f
  have he : (k n).symm ∘ k n = id := funext (k n).symm_apply_apply
  exact hf n (by rw [he, iterate_id])

end TopologyByExample.HomeoGroups
