/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.StrongLocalCones

/-!
# Countable actions and strict specialisation

On the part of a strongly locally homogeneous space where every point
has a strict generalisation, preservation of the specialisation relation
in both directions suffices for continuity. A back-and-forth construction
there rules out a countable homeomorphism group on a countable space
unless specialisation is symmetric.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CountableActions

variable {X : Type*} [TopologicalSpace X]

private def region (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∃ z, SpecLE x z ∧ ¬SpecLE z x}

private theorem mem_region (e : X ≃ₜ X) {x : X} (hx : x ∈ region X) : e x ∈ region X := by
  obtain ⟨z, hxz, hzx⟩ := hx
  exact ⟨e z, hxz.map e.continuous, fun h ↦ hzx ((Homeomorph.specLE_iff e).mp h)⟩

variable [StronglyLocallyHomogeneousSpace X]

private theorem clopen_region : IsClopen (region X) := by
  have local_eq (x : X) : ∀ᶠ y in 𝓝 x, y ∈ region X ↔ x ∈ region X := by
    obtain ⟨U, hu, hx, _, ht⟩ :=
      StronglyLocallyHomogeneousSpace.out x _ isOpen_univ (mem_univ x)
    filter_upwards [hu.mem_nhds hx] with y hy
    obtain ⟨e, rfl, _⟩ := ht x hx y hy
    exact ⟨fun h ↦ (e.symm_apply_apply x) ▸ mem_region e.symm h, mem_region e⟩
  exact ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦
    (local_eq x).mono fun _ h hy ↦ hx (h.mp hy)),
    isOpen_iff_mem_nhds.mpr fun x hx ↦ (local_eq x).mono fun _ h ↦ h.mpr hx⟩

private theorem continuous_of_spec (f : Equiv.Perm X)
    (h : ∀ x y, SpecLE (f x) (f y) ↔ SpecLE x y)
    (hf : ∀ x, x ∉ region X → f x = x) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  change f x ∈ U at hx
  by_cases ha : x ∈ region X
  · obtain ⟨z, hxz, hzx⟩ := ha
    obtain ⟨y, hy, hyx, hxy, _⟩ :=
      StrongLocalCones.upper_neighbourhood ((h _ _).mpr hxz) (mt (h _ _).mp hzx) hu hx
    obtain ⟨V, hv, hxv, hsub, ht⟩ :=
      StronglyLocallyHomogeneousSpace.out x (closure {f.symm y})ᶜ isClosed_closure.isOpen_compl
        (show ¬SpecLE x (f.symm y) from fun h' ↦
          hxy (by simpa only [Equiv.apply_symm_apply] using (h _ _).mpr h'))
    have hn : f.symm y ∉ V := fun hm ↦ hsub hm (subset_closure (mem_singleton _))
    refine mem_of_superset (hv.mem_nhds hxv) fun t ht' ↦ ?_
    obtain ⟨e, he, hfix⟩ := ht x hxv t ht'
    have hb : SpecLE (f.symm y) x :=
      (h _ _).mp (by rwa [Equiv.apply_symm_apply])
    have hm := hb.map e.continuous
    rw [hfix _ hn, he] at hm
    have hm' := (h _ _).mpr hm
    rw [Equiv.apply_symm_apply] at hm'
    exact specLE_iff_forall_isOpen.mp hm' U hu hy
  · rw [hf x ha] at hx
    filter_upwards [hu.mem_nhds hx, clopen_region.compl.isOpen.mem_nhds ha] with y hy hyn
    exact show f y ∈ U by rwa [hf y hyn]

private theorem avoid (ha : (region X).Nonempty) {S : Set X} (hs : S.Finite) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ W ⊆ region X ∧ Disjoint W S := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, clopen_region.isOpen, ha, Subset.rfl, disjoint_empty _⟩
  | @insert x S _ _ ih =>
    obtain ⟨W, hw, hne, hsub, hd⟩ := ih
    by_cases hx : x ∈ W
    · obtain ⟨z, hxz, hzx⟩ := hsub hx
      refine ⟨W ∩ (closure {x})ᶜ, hw.inter isClosed_closure.isOpen_compl,
        ⟨z, specLE_iff_forall_isOpen.mp hxz W hw hx, hzx⟩, fun _ ht ↦ hsub ht.1,
        disjoint_left.mpr ?_⟩
      rintro t ht (rfl | h)
      · exact ht.2 (subset_closure (mem_singleton _))
      · exact disjoint_left.mp hd ht.1 h
    · refine ⟨W, hw, hne, hsub, disjoint_left.mpr ?_⟩
      rintro t ht (rfl | h)
      · exact hx ht
      · exact disjoint_left.mp hd ht h

private abbrev Action (X : Type*) [TopologicalSpace X] :=
  {f : X ≃ₜ X // ∀ x, x ∉ region X → f x = x}

private theorem perturb (ha : (region X).Nonempty) {S : Set X} (hs : S.Finite)
    (f : Action X) (g : X ≃ₜ X) :
    ∃ p : Action X, EqOn p.val f.val S ∧ ∃ x, p.val x ≠ g x := by
  by_cases h : ∀ x, f.val x = g x
  · obtain ⟨W, hw, ⟨x, hx⟩, hsub, hd⟩ := avoid ha hs
    obtain ⟨z, hxz, hzx⟩ := hsub hx
    obtain ⟨V, hv, hxv, hvw, ht⟩ := StronglyLocallyHomogeneousSpace.out x W hw hx
    obtain ⟨e, he, hfix⟩ := ht x hxv z (specLE_iff_forall_isOpen.mp hxz V hv hxv)
    refine ⟨⟨e.trans f.val, fun y hy ↦ ?_⟩, fun y hy ↦ ?_, x, ?_⟩
    · change f.val (e y) = y
      rw [hfix y (fun h' ↦ hy (hsub (hvw h'))), f.property y hy]
    · change f.val (e y) = f.val y
      rw [hfix y (fun h' ↦ disjoint_left.mp hd (hvw h') hy)]
    · change f.val (e x) ≠ g x
      rw [he, ← h x]
      exact fun h' ↦ hzx (f.val.injective h' ▸ specLE_refl _)
  · push Not at h
    exact ⟨f, fun _ _ ↦ rfl, h⟩

private abbrev Stage (X : Type*) [TopologicalSpace X] :=
  Action X × {S : Set X // S.Finite}

private theorem diagonal (ha : (region X).Nonempty) (a : ℕ → X) (g : ℕ → X ≃ₜ X) :
    ∃ F : ℕ → Action X, ∃ S : ℕ → Set X, ∀ n,
      S n ⊆ S (n+1) ∧ EqOn (F (n+1)).val (F n).val (S n) ∧
      a n ∈ S (n+1) ∧ (F (n+1)).val.symm (a n) ∈ S (n+1) ∧
      ∃ x ∈ S (n+1), (F (n+1)).val x ≠ g n x := by
  classical
  have step (n : ℕ) (s : Stage X) : ∃ t : Stage X, s.2.val ⊆ t.2.val ∧
      EqOn t.1.val s.1.val s.2.val ∧ a n ∈ t.2.val ∧ t.1.val.symm (a n) ∈ t.2.val ∧
      ∃ x ∈ t.2.val, t.1.val x ≠ g n x := by
    obtain ⟨f, hf, x, hx⟩ := perturb ha s.2.property s.1 (g n)
    refine ⟨⟨f, ⟨_, (((s.2.property.insert x).insert (f.val.symm (a n))).insert (a n))⟩⟩,
      fun _ hy ↦ .inr (.inr (.inr hy)), hf, .inl rfl, .inr (.inl rfl),
      x, .inr (.inr (.inl rfl)), hx⟩
  choose nextStage hnext using step
  let r : ℕ → Stage X := Nat.rec
    (motive := fun _ ↦ Stage X) (⟨⟨Homeomorph.refl _, fun _ _ ↦ rfl⟩,
    ⟨∅, finite_empty⟩⟩) nextStage
  exact ⟨fun n ↦ (r n).1, fun n ↦ (r n).2.val, fun n ↦ hnext n (r n)⟩

private theorem contradiction_of_nonempty [Countable X] [CountableHomeomorphismGroup X]
    (ha : (region X).Nonempty) : False := by
  classical
  have : Nonempty X := ha.to_subtype.map Subtype.val
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨a, ha'⟩ := exists_surjective_nat X
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  obtain ⟨F, S, h⟩ := diagonal ha a g
  have hmono : Monotone S := monotone_nat_of_le_succ fun n ↦ (h n).1
  have hstable {x : X} {n m : ℕ} (hx : x ∈ S n) (hn : n ≤ m) :
      (F m).val x = (F n).val x := by
    induction m, hn using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((h m).2.1 (hmono hm hx)).trans ih
  have cover (x : X) : ∃ n, x ∈ S n := by
    obtain ⟨n, rfl⟩ := ha' x
    exact ⟨n+1, (h n).2.2.1⟩
  choose k hk using cover
  let f : X → X := fun x ↦ (F (k x)).val x
  have hagree {x : X} {n : ℕ} (hx : x ∈ S n) : f x = (F n).val x :=
    (hstable (hk x) (le_max_left _ n)).symm.trans (hstable hx (le_max_right (k x) _))
  have hpair (x y : X) : ∃ e : X ≃ₜ X, f x = e x ∧ f y = e y :=
    ⟨(F (max (k x) (k y))).val, hagree (hmono (le_max_left _ _) (hk x)),
      hagree (hmono (le_max_right _ _) (hk y))⟩
  have hi : Function.Injective f := by
    intro x y hxy
    obtain ⟨e, hx, hy⟩ := hpair x y
    exact e.injective (hx.symm.trans (hxy.trans hy))
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨n, rfl⟩ := ha' x
    exact ⟨_, (hagree (h n).2.2.2.1).trans (Homeomorph.apply_symm_apply _ _)⟩
  let p := Equiv.ofBijective f ⟨hi, hs⟩
  have hp (x y : X) : SpecLE (p x) (p y) ↔ SpecLE x y := by
    change SpecLE (f x) (f y) ↔ _
    obtain ⟨e, hx, hy⟩ := hpair x y
    rw [hx, hy, Homeomorph.specLE_iff e]
  have hfix (x : X) (hx : x ∉ region X) : p x = x := (F (k x)).property x hx
  let e : X ≃ₜ X := ⟨p, continuous_of_spec p hp hfix, continuous_of_spec p.symm
    (fun x y ↦ by simpa only [Equiv.apply_symm_apply] using (hp (p.symm x) (p.symm y)).symm)
    (fun x hx ↦ p.symm_apply_eq.mpr (hfix x hx).symm)⟩
  obtain ⟨n, hn⟩ := hg e
  obtain ⟨x, hx, hne⟩ := (h n).2.2.2.2
  apply hne
  rw [hn]
  exact (hagree hx).symm

/-- Countable strongly locally homogeneous spaces with countably many
homeomorphisms have symmetric specialisation. -/
theorem r0 [Countable X] [CountableHomeomorphismGroup X] : R0Space X := by
  refine ⟨⟨fun z x h ↦ ?_⟩⟩
  by_contra hn
  exact contradiction_of_nonempty (X := X)
    ⟨x, z, specLE_iff_specializes.mpr h, mt specLE_iff_specializes.mp hn⟩

end TopologyByExample.CountableActions
