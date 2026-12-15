/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovak
public import TopologyByExample.Spaces.TightNovak
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A large discrete subspace of the countable modification of Novák's space

Use a separable cube to separate every two disjoint countable sequences
of labels. After passing to the countable modification, arbitrary disjoint
sets of labels have disjoint closures. In particular there is an open cover
whose members see at most countably many labels each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace CountableModification

private abbrev Label := ℝ → Bool

private abbrev Test := (ℕ → ℕ → ℝ) × (ℕ → ℕ → ℕ → Bool)

private theorem mk_label : #Label = 2 ^ 𝔠 := by
  simp only [Label, mk_arrow, lift_id, mk_real, mk_bool]

private theorem mk_test : #Test = 𝔠 := by
  simp only [Test, mk_prod, mk_arrow, lift_id, mk_nat, mk_real, mk_bool, two_power_aleph0,
    continuum_power_aleph0, mul_eq_self aleph0_le_continuum]

private def record (a : Label) (t : Test) : Bool := by
  classical
  exact decide (∃ k, ∀ n m, a (t.1 n m) = t.2 k n m)

private theorem separates (a b : ℕ → Label) (h : ∀ n m, a n ≠ b m) :
    ∃ t, (∀ n, record (a n) t = true) ∧ ∀ m, record (b m) t = false := by
  classical
  choose q hq using fun n m ↦ Function.ne_iff.mp (h n m)
  refine ⟨(q, fun k n m ↦ a k (q n m)), fun n ↦ decide_eq_true ⟨n, fun _ _ ↦ rfl⟩,
    fun m ↦ decide_eq_false ?_⟩
  rintro ⟨k, hk⟩
  exact hq k m (hk k m).symm

private theorem exists_family :
    ∃ f : Label → Carrier, ∀ a b : ℕ → Label, (∀ n m, a n ≠ b m) →
      Disjoint (closure (range (f ∘ a))) (closure (range (f ∘ b))) := by
  have : Nonempty (CantorCube 𝔠) := ⟨fun _ ↦ false⟩
  obtain ⟨p, hp, hs⟩ := exists_surjection_ultrafilter (X := ℕ) (Y := CantorCube 𝔠)
    (CantorCube.density_le_of_le_two_pow (aleph0_le_mk ℕ) (by rw [mk_nat, two_power_aleph0]))
  obtain ⟨g, hg, hgs⟩ := novak_squareMap
  let k : Carrier → CantorCube 𝔠 := fun x ↦ p (g x.val).1
  have hk : Continuous k := hp.comp (hg.fst.comp continuous_subtypeVal)
  have hks : Function.Surjective k := by
    intro z
    obtain ⟨y, rfl⟩ := hs z
    obtain ⟨x, hx, he⟩ := hgs (y, y)
    exact ⟨⟨x, hx⟩, congrArg p (congrArg Prod.fst he)⟩
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_test.trans (mk_out _).symm)
  choose f hf using fun a ↦ hks (fun i ↦ record a (e.symm i))
  refine ⟨f, fun a b hab ↦ ?_⟩
  obtain ⟨t, ha, hb⟩ := separates a b hab
  let v (x : Carrier) := k x (e t)
  have hv : Continuous v := (continuous_apply (A := fun _ ↦ Bool) (e t)).comp hk
  have hval (a : Label) : v (f a) = record a t := by
    simp [v, hf]
  have hc (a : ℕ → Label) (d : Bool) (hd : ∀ n, record (a n) t = d) :
      closure (range (f ∘ a)) ⊆ v ⁻¹' {d} := by
    refine closure_minimal (range_subset_iff.mpr fun n ↦ ?_) (isClosed_singleton.preimage hv)
    exact (hval _).trans (hd n)
  exact disjoint_left.mpr fun x hA hB ↦ (show true ≠ false by decide)
    ((mem_singleton_iff.mp (hc a true ha hA)).symm.trans
      (mem_singleton_iff.mp (hc b false hb hB)))

private theorem sequence (f : Label → Carrier) {S : Set Label} {x : Carrier}
    (hx : of x ∈ closure ((of ∘ f) '' S)) :
    ∃ a : ℕ → Label, (∀ n, a n ∈ S) ∧ x ∈ closure (range (f ∘ a)) := by
  obtain ⟨C, hc, hcnt, hcl⟩ := CountableModification.mem_closure_iff.mp hx
  have hn : C.Nonempty := by
    by_contra he
    simp [not_nonempty_iff_eq_empty.mp he] at hcl
  obtain ⟨u, hu⟩ := hcnt.exists_eq_range hn
  have h (n : ℕ) : ∃ a ∈ S, f a = u n := by
    obtain ⟨a, ha, he⟩ := hc (hu.symm ▸ mem_range_self n)
    exact ⟨a, ha, of.injective he⟩
  choose a ha he using h
  have hue : f ∘ a = u := funext he
  exact ⟨a, ha, by rwa [hue, ← hu]⟩

/-- Disjoint sets of labels have disjoint closures in the modification. -/
theorem tightNovak_separated :
    ∃ z : (ℝ → Bool) → TightNovak.Space, ∀ A B, Disjoint A B →
      Disjoint (closure (z '' A)) (closure (z '' B)) := by
  obtain ⟨f, hf⟩ := exists_family
  refine ⟨of ∘ f, fun A B h ↦ disjoint_left.mpr ?_⟩
  intro y ha hb
  obtain ⟨x, rfl⟩ := of.surjective y
  obtain ⟨a, ha, hx⟩ := sequence f ha
  obtain ⟨b, hb, hy⟩ := sequence f hb
  exact disjoint_left.mp (hf a b (fun n m he ↦ disjoint_left.mp h
    (ha n) (he.symm ▸ hb m))) hx hy

theorem tightNovak_spread : (2 : Cardinal) ^ 𝔠 ≤ spread TightNovak.Space := by
  obtain ⟨z, hz⟩ := tightNovak_separated
  have h (a : Label) : z a ∉ closure (z '' {a}ᶜ) :=
    fun ha ↦ disjoint_left.mp (hz {a} _ disjoint_compl_right)
      (subset_closure (mem_image_of_mem _ (mem_singleton _))) ha
  have hi : Function.Injective z := fun a b he ↦ by_contra fun hn ↦
    h a (subset_closure ⟨b, Ne.symm hn, he.symm⟩)
  rw [← mk_label, ← mk_range_eq z hi]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨a, rfl⟩
  refine ⟨_, isClosed_closure.isOpen_compl, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨h a, mem_range_self _⟩)⟩
  rintro _ ⟨hn, b, rfl⟩
  exact congrArg z (by_contra fun he ↦ hn (subset_closure (mem_image_of_mem _ he)))

private theorem mk_le_of_open_countable {I X : Type} [TopologicalSpace X] {z : I → X}
    (h : ∀ y : X, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ (z ⁻¹' U).Countable) :
    #I ≤ lindelofDegree X := by
  let B := {U : Set X | IsOpen U ∧ (z ⁻¹' U).Countable}
  have hcov : ⋃₀ B = Set.univ := by
    refine eq_univ_iff_forall.mpr fun y ↦ ?_
    obtain ⟨U, ho, hy, hc⟩ := h y
    exact mem_sUnion.mpr ⟨U, ⟨ho, hc⟩, hy⟩
  obtain ⟨s, hs, hcnt, hS⟩ := exists_subcover_mk_le_lindelofDegree
    (fun U (hu : U ∈ B) ↦ hu.1) hcov
  let F (u : s) := z ⁻¹' u.val
  have sub : (Set.univ : Set I) ⊆ ⋃ u : s, F u := by
    intro a _
    obtain ⟨U, hu, hz⟩ := mem_sUnion.mp (show z a ∈ ⋃₀ s by rw [hS]; trivial)
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hz⟩
  have hf : ⨆ u, #(F u) ≤ ℵ₀ :=
    ciSup_le' fun u ↦ le_aleph0_iff_set_countable.mpr (hs u.property).2
  have hk := aleph0_le_lindelofDegree X
  calc
    #I = #(Set.univ : Set I) := mk_univ.symm
    _ ≤ #(⋃ u, F u) := mk_le_mk_of_subset sub
    _ ≤ #s * ⨆ u, #(F u) := mk_iUnion_le F
    _ ≤ lindelofDegree X * lindelofDegree X := mul_le_mul' hcnt (hf.trans hk)
    _ = lindelofDegree X := mul_eq_self hk

private theorem neighbourhood {X I : Type} [TopologicalSpace X]
    [ht : CountablyTightSpace X] {z : I → X}
    (hz : ∀ A B, Disjoint A B → Disjoint (closure (z '' A)) (closure (z '' B)))
    (y : X) : ∃ A : Set I, A.Countable ∧ y ∉ closure (z '' Aᶜ) := by
  by_cases hy : y ∈ closure (range z)
  · obtain ⟨C, hc, hcnt, hcl⟩ := ht.out _ _ hy
    choose a ha using fun c : C ↦ hc c.property
    have : Countable C := hcnt.to_subtype
    have hsub : C ⊆ z '' range a :=
      fun c hc ↦ ⟨_, mem_range_self (⟨c, hc⟩ : C), ha ⟨c, hc⟩⟩
    exact ⟨range a, countable_range _, fun hn ↦
      disjoint_left.mp (hz _ _ disjoint_compl_right) (closure_mono hsub hcl) hn⟩
  exact ⟨∅, countable_empty, by simpa using hy⟩

/-- In a countably tight space, disjoint closures of disjoint sets of
labels give a lower bound on the Lindelöf degree. -/
theorem mk_le_lindelofDegree_of_separated {X I : Type} [TopologicalSpace X]
    [CountablyTightSpace X] {z : I → X}
    (hz : ∀ A B, Disjoint A B → Disjoint (closure (z '' A)) (closure (z '' B))) :
    #I ≤ lindelofDegree X := by
  apply mk_le_of_open_countable (z := z)
  intro y
  obtain ⟨A, ha, hy⟩ := neighbourhood hz y
  exact ⟨_, isClosed_closure.isOpen_compl, hy, ha.mono fun a hn ↦
    by_contra fun he ↦ hn (subset_closure (mem_image_of_mem _ he))⟩

theorem tightNovak_lindelofDegree :
    (2 : Cardinal) ^ 𝔠 ≤ lindelofDegree TightNovak.Space := by
  obtain ⟨z, hz⟩ := tightNovak_separated
  have := TightNovak.countablyTightSpace
  exact mk_label.ge.trans (mk_le_lindelofDegree_of_separated hz)

assert_standard_axioms tightNovak_lindelofDegree
assert_standard_axioms tightNovak_spread

end TopologyByExample.Cardinals.Standard
