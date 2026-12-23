/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.QuotientCardinality
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.TinyBundle031

/-!
# Counting regular open profiles in homeomorphism orbits

It suffices to have a countable family of nonempty open sets refining the
closures of nonempty open sets. Record, for each member, a member refining
the closure of its image. Equal records force the images of each nonempty
open set to meet, the criterion used in Deklan Webster's
`SemiHausdorffOrbits` following work by David R. MacIver. Here we only
need to separate the points being counted by ambient regular open sets.

This applies to any space containing a dense copy of βℕ. The ambient
space needs no separation axioms.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RegularOpenOrbitCodes

universe u v

variable {X : Type u} [TopologicalSpace X]

private theorem meet {A B C : Set X} (ha : IsOpen A) (hc : IsOpen C) (hne : C.Nonempty)
    (hs : C ⊆ closure A) (ht : C ⊆ closure B) : (A ∩ B).Nonempty := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨x, hxc, hxa⟩ := mem_closure_iff.mp (hs hz) C hc hz
  obtain ⟨y, hy, hyb⟩ := mem_closure_iff.mp (ht hxc) (C ∩ A) (hc.inter ha) ⟨hxc, hxa⟩
  exact ⟨y, hy.2, hyb⟩

private theorem representatives {B : Set (Set X)} (hcount : B.Countable)
    (hb : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (href : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ B, U ⊆ closure V)
    (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X) :
    ∃ S : Set X, S.Countable ∧ ∀ x : X, ∃ s ∈ S, ∃ f : X ≃ₜ X, f s = x := by
  rcases h with h | h
  · obtain ⟨S, hs, hS⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
    exact ⟨S, hs.countable, hS⟩
  have : Countable B := hcount.to_subtype
  choose d hd using fun b : B ↦ (hb _ b.property).2
  refine ⟨range d, countable_range d, fun x ↦ ?_⟩
  obtain ⟨U, hu, hs⟩ := href _ (h.out x) ⟨x, Homeomorph.refl X, rfl⟩
  let b : B := ⟨U, hu⟩
  obtain ⟨_, ⟨f, rfl⟩, g, hg⟩ := mem_closure_iff.mp (hs (hd b)) _ (h.out (d b))
    ⟨Homeomorph.refl X, rfl⟩
  exact ⟨_, mem_range_self b, f.trans g.symm, by
    change g.symm (f (d b)) = x
    rw [← hg, g.symm_apply_apply]⟩

/-- The points being counted only need to be separated from each other by regular opens. -/
theorem bound {Y : Type v} (i : Y → X)
    (hsep : ∀ p q, (∀ V : Set X, IsRegularOpen V → (i p ∈ V ↔ i q ∈ V)) → p = q)
    {B : Set (Set X)} (hcount : B.Countable) (hb : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (href : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ B, U ⊆ closure V)
    (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X) : #Y ≤ 𝔠 := by
  have pick (f : X ≃ₜ X) (U : B) : ∃ W : B, W.val ⊆ closure (f '' U.val) := by
    obtain ⟨ho, hn⟩ := hb _ U.property
    obtain ⟨W, hw, hs⟩ := href _ (f.isOpenMap _ ho) (hn.image f)
    exact ⟨⟨W, hw⟩, hs⟩
  choose c hc using pick
  have overlap (f g : X ≃ₜ X) (heq : c f = c g) (V : Set X) (ho : IsOpen V)
      (hn : V.Nonempty) : (f '' V ∩ g '' V).Nonempty := by
    obtain ⟨U, hu, hs⟩ := href V ho hn
    let W := c f ⟨U, hu⟩
    obtain ⟨hU, -⟩ := hb _ hu
    obtain ⟨hW, hnW⟩ := hb _ W.property
    have hint : (f '' U ∩ g '' U).Nonempty := by
      refine meet (f.isOpenMap _ hU) hW hnW (hc f ⟨U, hu⟩) ?_
      dsimp only [W]
      rw [heq]
      exact hc g ⟨U, hu⟩
    refine meet (f.isOpenMap _ ho) ((f.isOpenMap _ hU).inter (g.isOpenMap _ hU)) hint ?_ ?_
    · rw [← f.image_closure]
      exact inter_subset_left.trans (image_mono hs)
    · rw [← g.image_closure]
      exact inter_subset_right.trans (image_mono hs)
  have transfer (f g : X ≃ₜ X) (heq : c f = c g) (V : Set X) (hv : IsRegularOpen V) :
      f ⁻¹' V ⊆ g ⁻¹' V := by
    have ho := hv.isOpen.preimage f.continuous
    have hsub : f ⁻¹' V ⊆ g ⁻¹' closure V := by
      intro x hx
      by_contra hno
      obtain ⟨_, ⟨a, ha, rfl⟩, b, hb', he⟩ := overlap _ _ heq _
        (ho.inter (isClosed_closure.isOpen_compl.preimage g.continuous)) ⟨x, hx, hno⟩
      apply hb'.2
      rw [he]
      exact subset_closure ha.1
    intro x hx
    change g x ∈ V
    rw [← isRegularOpen_iff.mp hv]
    exact interior_maximal (image_subset_iff.mpr hsub) (g.isOpenMap _ ho) (mem_image_of_mem g hx)
  obtain ⟨S, hs, hS⟩ := representatives hcount hb href h
  have reps (p : Y) : ∃ s : S, ∃ f : X ≃ₜ X, f s.val = i p := by
    obtain ⟨s, hmem, f, hf⟩ := hS (i p)
    exact ⟨⟨s, hmem⟩, f, hf⟩
  choose s f hf using reps
  let code (p : Y) := (s p, c (f p))
  have hinj : Function.Injective code := by
    intro p q he
    have hs' : s p = s q := congrArg Prod.fst he
    have hc' : c (f p) = c (f q) := congrArg Prod.snd he
    apply hsep p q
    intro V hv
    rw [← hf p, ← hf q, ← hs']
    exact ⟨fun hmem ↦ transfer _ _ hc' V hv hmem, fun hmem ↦ transfer _ _ hc'.symm V hv hmem⟩
  have hsmall : #B ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hcount
  have hcsize : #(B → B) ≤ 𝔠 := by
    rw [mk_arrow, lift_id]
    exact (power_le_power_right (hsmall.trans aleph0_le_continuum)).trans
      ((power_le_power_left continuum_ne_zero hsmall).trans_eq continuum_power_aleph0)
  have hss : #S ≤ 𝔠 := (le_aleph0_iff_set_countable.mpr hs).trans aleph0_le_continuum
  have hsize : #(S × (B → B)) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hss hcsize).trans_eq continuum_mul_self
  exact lift_le_continuum.mp ((lift_mk_le'.mpr ⟨⟨_, hinj⟩⟩).trans (lift_le_continuum.mpr hsize))

variable [CountablePiWeight X]

private theorem of_pi (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X)
    {Y : Type v} (i : Y → X)
    (hsep : ∀ p q, (∀ V : Set X, IsRegularOpen V → (i p ∈ V ↔ i q ∈ V)) → p = q) :
    #Y ≤ 𝔠 := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := CountablePiWeight.out (X := X)
  refine bound i hsep hc ho ?_ h
  intro V hv hn
  obtain ⟨U, hu, hs⟩ := hr V hv hn
  exact ⟨U, hu, hs.trans subset_closure⟩

private theorem semi [SemiHausdorffSpace X] (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X) :
    CardinalityAtMostContinuum X := by
  apply of_pi h (id : X → X)
  intro p q he
  by_contra hn
  obtain ⟨V, hv, hp, hq⟩ := SemiHausdorffSpace.out hn
  exact hq ((he V hv).mp hp)

/-- A countable π-base controls all orbits, without assuming that homeomorphisms commute. -/
theorem cardinality [FinitelyManyOrbitsSpace X] [SemiHausdorffSpace X] :
    CardinalityAtMostContinuum X := semi (.inl inferInstance)

/-- Open orbits suffice because each contains a point of a fixed countable dense set. -/
theorem cardinality_open [OpenOrbitsSpace X] [SemiHausdorffSpace X] :
    CardinalityAtMostContinuum X := semi (.inr inferInstance)

variable [SemiregularSpace X]

/-- Under semiregularity we can count any family of distinguishable points. -/
theorem distinguishable (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X)
    {Y : Type v} (i : Y → X) (hi : ∀ p q, Inseparable (i p) (i q) → p = q) : #Y ≤ 𝔠 := by
  apply of_pi h i
  intro p q he
  exact hi p q (SemiregularSpace.isTopologicalBasis.inseparable_iff.mpr he)

/-- Count the Kolmogorov quotient and use the bound on each fibre. -/
theorem of_countable_classes (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : CardinalityAtMostContinuum X := by
  refine QuotientCardinality.lift_bound aleph0_le_continuum ?_ hf
  choose r hr using SeparationQuotient.surjective_mk (X := X)
  apply distinguishable h r
  intro p q he
  rw [← hr p, ← hr q]
  exact SeparationQuotient.mk_eq_mk.mpr he

private theorem no_beta (h : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X) :
    ¬ContainsBetaNat X := by
  rintro ⟨i, hi⟩
  have hs := distinguishable h i (fun _ _ he ↦ (hi.isInducing.inseparable_iff.mp he).eq)
  rw [UltrafilterCardinalities.stoneCech] at hs
  exact (Cardinal.cantor 𝔠).not_ge hs

section FiniteOrbits

variable [FinitelyManyOrbitsSpace X]

/-- T₀ suffices for the cardinal bound under semiregularity. -/
theorem t0 [T0Space X] : CardinalityAtMostContinuum X :=
  distinguishable (.inl inferInstance) (id : X → X) (fun _ _ h ↦ h.eq)

/-- Torsion makes the remaining indistinguishability classes finite. -/
theorem torsion [TorsionHomeomorphismGroup X] : CardinalityAtMostContinuum X :=
  of_countable_classes (.inl inferInstance) NetworkMultiplicity.torsion

/-- Each class has at most one point outside a dispersion set. -/
theorem dispersion [HasCountableDispersionSet X] : CardinalityAtMostContinuum X :=
  of_countable_classes (.inl inferInstance) NetworkMultiplicity.dispersion

/-- An infinite class would contain a nontrivial convergent sequence. -/
theorem sequence (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  of_countable_classes (.inl inferInstance) (NetworkMultiplicity.sequence hs)

/-- Even a copy of βℕ with empty interior is ruled out. -/
theorem not_containsBetaNat : ¬ContainsBetaNat X := no_beta (.inl inferInstance)

end FiniteOrbits

section OpenOrbits

variable [OpenOrbitsSpace X]

/-- The corresponding T₀ bound with open orbits. -/
theorem t0_open [T0Space X] : CardinalityAtMostContinuum X :=
  distinguishable (.inr inferInstance) (id : X → X) (fun _ _ h ↦ h.eq)

/-- The corresponding torsion bound with open orbits. -/
theorem torsion_open [TorsionHomeomorphismGroup X] : CardinalityAtMostContinuum X :=
  of_countable_classes (.inr inferInstance) NetworkMultiplicity.torsion

/-- Countable dispersion and open orbits. -/
theorem dispersion_open [HasCountableDispersionSet X] : CardinalityAtMostContinuum X :=
  of_countable_classes (.inr inferInstance) NetworkMultiplicity.dispersion

/-- The same obstruction from sequences applies to open orbits. -/
theorem sequence_open (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  of_countable_classes (.inr inferInstance) (NetworkMultiplicity.sequence hs)

/-- Open orbits also obstruct embedded copies of βℕ. -/
theorem not_containsBetaNat_open : ¬ContainsBetaNat X := no_beta (.inr inferInstance)

end OpenOrbits

/-- No ambient separation axiom is required. -/
theorem dense_betaNat {Z : Type u} [TopologicalSpace Z] {i : Ultrafilter ℕ → Z}
    (hi : IsEmbedding i) (hd : DenseRange i) :
    ¬(FinitelyManyOrbitsSpace Z ∨ OpenOrbitsSpace Z) := by
  intro h
  have hsep (p q : Ultrafilter ℕ) (hne : p ≠ q) :
      ∃ V : Set Z, IsRegularOpen V ∧ i p ∈ V ∧ i q ∉ V := by
    obtain ⟨U, W, hu, hw, hp, hq, hdisj⟩ := t2_separation hne
    obtain ⟨A, ha, rfl⟩ := hi.isInducing.isOpen_iff.mp hu
    obtain ⟨B, hb, rfl⟩ := hi.isInducing.isOpen_iff.mp hw
    refine ⟨_, isRegularOpen_interior_closure A, interior_maximal subset_closure ha hp, ?_⟩
    intro hmem
    obtain ⟨y, hyb, hya⟩ := mem_closure_iff.mp (interior_subset hmem) B hb hq
    obtain ⟨_, hz, z, rfl⟩ := (show Dense (range i) from hd).inter_open_nonempty _
      (ha.inter hb) ⟨y, hya, hyb⟩
    exact disjoint_left.mp hdisj (show z ∈ i ⁻¹' A from hz.1) hz.2
  let d (n : ℕ) := i (pure n)
  have hD : Dense (range d) := hd.comp denseRange_pure hi.continuous
  have isol (n : ℕ) : ∃ U : Set Z, IsOpen U ∧ d n ∈ U ∧ ∀ m, d m ∈ U → m = n := by
    obtain ⟨U, hu, he⟩ := hi.isInducing.isOpen_iff.mp (ultrafilter_isOpen_basic ({n} : Set ℕ))
    refine ⟨U, hu, ?_, ?_⟩
    · change pure n ∈ i ⁻¹' U
      rw [he]
      exact Ultrafilter.mem_pure.mpr rfl
    · intro m hm
      change pure m ∈ i ⁻¹' U at hm
      rw [he] at hm
      exact Ultrafilter.mem_pure.mp hm
  choose U hu using isol
  apply (Cardinal.cantor 𝔠).not_ge
  rw [← UltrafilterCardinalities.stoneCech]
  refine bound i ?_ (countable_range U) ?_ ?_ h
  · intro p q he
    by_contra hn
    obtain ⟨V, hv, hp, hq⟩ := hsep p q hn
    exact hq ((he V hv).mp hp)
  · rintro _ ⟨n, rfl⟩
    exact ⟨(hu n).1, _, (hu n).2.1⟩
  · intro V hv hn
    obtain ⟨_, hdv, n, rfl⟩ := hD.inter_open_nonempty _ hv hn
    refine ⟨U n, mem_range_self n, ?_⟩
    intro x hx
    apply mem_closure_iff.mpr
    intro W hw hxw
    obtain ⟨_, hm, m, rfl⟩ := hD.inter_open_nonempty _ ((hu n).1.inter hw) ⟨x, hx, hxw⟩
    obtain rfl := (hu n).2.2 m hm.1
    exact ⟨_, hm.2, hdv⟩

end TopologyByExample.RegularOpenOrbitCodes
