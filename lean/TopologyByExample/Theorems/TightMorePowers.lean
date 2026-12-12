/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Theorems.SmallClasses

/-!
# Tightness of discrete powers and compact sets in the strong ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal Ordinal

private theorem omega_coords : Nonempty (OmegaOne ↪ unitInterval) := by
  apply (Cardinal.le_def _ _).mp
  change #(ω₁ : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, mk_unitInterval]
  exact aleph_one_le_continuum

private theorem excluded_power {I : Type} (e : OmegaOne ↪ I) :
    ¬ CountablyTightSpace (I → ℕ) ∧ ¬ RadialSpace (I → ℕ) := by
  obtain ⟨g,hg⟩ := e.injective.hasLeftInverse
  let f : (OmegaOne → Bool) → I → ℕ := fun u i ↦ (u (g i)).toNat
  let r : (I → ℕ) → OmegaOne → Bool := fun v j ↦ decide (v (e j) ≠ 0)
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.toNat)).comp (continuous_apply (g i))
  have hr : Continuous r := continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := fun n : ℕ ↦ decide (n ≠ 0))).comp (continuous_apply (e j))
  have hid : Function.LeftInverse r f := by
    intro u
    funext j
    simp only [r,f,hg j]
    cases u j <;> rfl
  constructor
  · intro h
    apply CompactHausdorff.not_countablyTight_cantorCube_omegaOne
    constructor
    intro A x hx
    obtain ⟨C, hs, hc, hm⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨r '' C, ?_, hc.image _, image_closure_subset_closure_image hr ⟨f x,hm,hid x⟩⟩
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨z,hz,rfl⟩ := hs hy
    rwa [hid z]
  · intro h
    apply CompactHausdorff.not_radial_cantorCube_omegaOne
    apply RadialSpace.of_net
    intro A x hx
    obtain ⟨S, hn, hl, hw, hs, ht⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨S,hn,hl,hw,r ∘ Subtype.val, ?_, ?_⟩
    · intro i
      obtain ⟨z,hz,he⟩ := hs i.property
      rwa [Function.comp_apply, ← he, hid z]
    · simpa only [hid x] using (hr.tendsto _).comp ht

/-- A continuum power contains the Cantor cube of weight ℵ₁ as a retract. -/
theorem NaturalsContinuumPower.not_tight : ¬ CountablyTightSpace NaturalsContinuumPower :=
  (excluded_power omega_coords.some).1

/-- The larger power also contains that retract. -/
theorem NaturalsSupercontinuumPower.not_tight :
    ¬ CountablyTightSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).1

/-- A retraction onto the Cantor cube of weight ℵ₁ rules out radiality. -/
theorem NaturalsSupercontinuumPower.not_radial : ¬ RadialSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).2

namespace StrongUltrafilter

private theorem thin_one {A : Set ℕ} (ha : A.Infinite) (F : Free) :
    ∃ B ⊆ A, B.Infinite ∧ B ∉ F.val := by
  have := ha.to_subtype
  let e := Infinite.natEmbedding A
  let f : ℕ → ℕ := fun n ↦ e n
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let g : ℕ → ℕ := fun n ↦ f (2*n)
  let k : ℕ → ℕ := fun n ↦ f (2*n+1)
  have hg : (range g).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  have hk : (range k).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  by_cases h : range g ∈ F.val
  · refine ⟨range k, range_subset_iff.mpr (fun n ↦ (e (2*n+1)).property), hk, ?_⟩
    intro h'
    obtain ⟨x,⟨n,rfl⟩,m,hm⟩ := Filter.nonempty_of_mem (inter_mem h h')
    have he : 2*m+1 = 2*n := hf hm
    omega
  exact ⟨range g, range_subset_iff.mpr (fun n ↦ (e (2*n)).property), hg, h⟩

private theorem thin {A : Set ℕ} (ha : A.Infinite) {s : Set Free} (hs : s.Finite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ F ∈ s, B ∉ F.val := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨A,Subset.rfl,ha,by simp⟩
  | @insert F s _ _ ih =>
    obtain ⟨B,hb,hb',hh⟩ := ih
    obtain ⟨C,hc,hc',hg⟩ := thin_one hb' F
    refine ⟨C,hc.trans hb,hc',?_⟩
    rintro G (rfl|hg')
    · exact hg
    · exact fun h ↦ hh G hg' (mem_of_superset h hc)

/-- A compact set contains only finitely many free ultrafilters. An infinite
natural part could be thinned to a closed discrete subset avoiding them all. -/
theorem anticompact : AnticompactSpace StrongUltrafilter := by
  constructor
  intro K hk
  have hc : IsClosed (range free) :=
    isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  have hs : (K ∩ range free).Finite := by
    apply (hk.inter_right hc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨hF, F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext x
    constructor
    · rintro ⟨h, -, G, rfl⟩
      rcases h with he | ⟨n, hn⟩
      · exact he
      · exact (nat_ne_free n G hn).elim
    · rintro rfl
      exact ⟨Or.inl rfl,hF,mem_range_self _⟩
  have hfin : (free ⁻¹' K).Finite :=
    (hs.preimage free_injective.injOn).subset fun F hF ↦ ⟨hF,mem_range_self F⟩
  have ht : (nat ⁻¹' K).Finite := by
    by_contra hin
    obtain ⟨B,hb,hi,ha⟩ := thin hin hfin
    have hd : (K ∩ clopenSet B).Finite := by
      apply (hk.inter_right (isClopen_clopenSet B).1).finite
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rw [forall_iff]
      constructor
      · intro n hn
        exact ⟨_, isOpen_singleton_nat n, by simp [hn]⟩
      · intro F hF
        exact (ha F hF.1 hF.2).elim
    exact hi ((hd.preimage nat_injective.injOn).subset fun n hn ↦ ⟨hb hn, hn⟩)
  apply ((ht.image nat).union hs).subset
  rw [Set.subset_def, forall_iff]
  exact ⟨fun n hn ↦ Or.inl ⟨n,hn,rfl⟩,fun F hF ↦ Or.inr ⟨hF,mem_range_self _⟩⟩

end StrongUltrafilter

end TopologyByExample
