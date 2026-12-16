/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardStoneCompact
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.Cardinals.StandardStoneValues
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.NovakSquare
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.UltrafilterCofinite

/-!
# `TopologyByExample.Cardinals.StandardNovakDouble`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardNovak
section _Consolidated_001

/-!
# Tightness and spread of Novák's space

The three-coordinate argument for uncountable tightness transfers the full
tightness of the ambient Stone–Čech compactification. Two of the coordinates
alone suffice for spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

private abbrev K := Ultrafilter ℕ

/-- Every infinite closed subset of βℕ contains another point of Novák's
space even after any specified point is removed. -/
theorem novak_meets {F : Set (Ultrafilter ℕ)} (hf : IsClosed F) (hi : F.Infinite)
    (x : Ultrafilter ℕ) : ∃ y ∈ underlying, y ∈ F ∧ y ≠ x := by
  obtain ⟨B, hB, hc, hb⟩ := hi.exists_subset_countable_infinite
  let C := B ∪ ({x} ∩ F)
  have hs : C ⊆ F := union_subset hB inter_subset_right
  have hC : C.Countable := hc.union ((countable_singleton _).mono inter_subset_left)
  obtain ⟨y, hy, hcl, hn⟩ := meets_accumulation ⟨C, hC, hb.mono subset_union_left⟩
  have hF := closure_minimal hs hf hcl
  exact ⟨y, Or.inr hy, hF, fun he ↦ hn (Or.inr ⟨he, hF⟩)⟩

private theorem infinite_of_full {F : Set K} {f : K → K}
    (h : ∀ y, ∃ x ∈ F, f x = y) : F.Infinite := by
  intro hf
  exact principals_infinite ((hf.image f).subset (fun y _ ↦ h y))

theorem novak_squareMap : ∃ g : Ultrafilter ℕ → Ultrafilter ℕ × Ultrafilter ℕ, Continuous g ∧
    ∀ y, ∃ x ∈ underlying, g x = y := by
  have : SeparableSpace K := StoneCechNaturals.separableSpace
  obtain ⟨f, hf, hs⟩ := exists_surjection_ultrafilter (Y := (K × K) × K)
    (X := ℕ) (by rw [mk_nat, density_eq_aleph0_iff.mpr inferInstance])
  refine ⟨fun x ↦ (f x).1, hf.fst, fun y ↦ ?_⟩
  have hi : ((fun x ↦ (f x).1) ⁻¹' {y}).Infinite := by
    apply infinite_of_full (f := fun x ↦ (f x).2)
    intro z
    obtain ⟨x, hx⟩ := hs (y, z)
    exact ⟨x, congrArg Prod.fst hx, congrArg Prod.snd hx⟩
  obtain ⟨x, hx, he, -⟩ := novak_meets (isClosed_singleton.preimage hf.fst) hi y.1
  exact ⟨x, hx, he⟩

theorem novak_spread : 𝔠 ≤ spread Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_spread.trans (spread_le_of_continuous_surjective
    (hg.fst.comp (continuous_subtypeVal (p := fun x ↦ x ∈ underlying))) ?_)
  intro y
  obtain ⟨x, hx, he⟩ := hp (y, y)
  exact ⟨⟨x, hx⟩, congrArg Prod.fst he⟩

theorem novak_tightness : 𝔠 ≤ tightness Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_tightness.trans ?_
  rw [tightness_le_iff (aleph0_le_tightness _)]
  intro A p hA
  let B := {x : Carrier | (g x.val).1 ∈ A}
  let L := closure (Subtype.val '' B)
  have hL : IsClosed L := isClosed_closure
  have hcov : A ×ˢ (univ : Set K) ⊆ g '' L := by
    rintro ⟨a, z⟩ ⟨ha, -⟩
    obtain ⟨x, hx, hxg⟩ := hp (a, z)
    refine ⟨x, subset_closure ⟨⟨x, hx⟩, ?_, rfl⟩, hxg⟩
    change (g x).1 ∈ A
    rwa [hxg]
  let F := L ∩ (fun x ↦ (g x).1) ⁻¹' {p}
  have hF : F.Infinite := by
    apply infinite_of_full (f := fun x ↦ (g x).2)
    intro z
    have hz : (p, z) ∈ closure (A ×ˢ (univ : Set K)) := by
      rw [closure_prod_eq, closure_univ]
      exact ⟨hA, trivial⟩
    obtain ⟨x, hx, hxg⟩ := closure_minimal hcov (hL.isCompact.image hg).isClosed hz
    exact ⟨x, ⟨hx, congrArg Prod.fst hxg⟩, congrArg Prod.snd hxg⟩
  obtain ⟨x, hx, ⟨hxL, hxp⟩, -⟩ :=
    novak_meets (hL.inter (isClosed_singleton.preimage hg.fst)) hF p
  have hcl : (⟨x, hx⟩ : Carrier) ∈ closure B := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hxL
  obtain ⟨C, hc, hcnt, hmem⟩ := (tightness_le_iff
    (X := Carrier) (aleph0_le_tightness _)).mp le_rfl _ _ hcl
  let k : Carrier → K := fun y ↦ (g y.val).1
  refine ⟨k '' C, image_subset_iff.mpr hc, mk_image_le.trans hcnt, ?_⟩
  have he : k ⟨x, hx⟩ = p := hxp
  rw [← he]
  exact image_closure_subset_closure_image (hg.fst.comp continuous_subtypeVal)
    (mem_image_of_mem k hmem)

/-- The principal points in Novák's space. -/
def novakNat (n : ℕ) : Carrier := ⟨pure n, Or.inl (mem_range_self n)⟩

theorem novakNat_open (n : ℕ) : IsOpen ({novakNat n} : Set Carrier) := by
  have he : ({novakNat n} : Set Carrier) = Subtype.val ⁻¹' {pure n} := by
    ext x
    exact Subtype.val_injective.eq_iff.symm
  rw [he]
  exact (isOpen_singleton_pure ℕ n).preimage continuous_subtypeVal

theorem novakNat_dense : DenseRange novakNat := by
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact closure_mono (show principals ⊆ Subtype.val '' range novakNat by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self n, rfl⟩) (denseRange_pure x.val)

theorem novak_piWeight : piWeight Carrier ≤ ℵ₀ := by
  rw [piWeight_le_iff le_rfl]
  refine ⟨range fun n : ℕ ↦ ({novakNat n} : Set Carrier), ⟨?_, ?_⟩,
    mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨novakNat_open n, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ho hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

assert_standard_axioms novak_spread
assert_standard_axioms novak_tightness
assert_standard_axioms novak_piWeight

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardTightNovak
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardStoneCofinite
section _Consolidated_003

/-!
# A cofinite core and an isolated ultrafilter copy

The isolated copy is dense. At each core point its traces alone determine
the size of the local base, since the core has countable character.
This persists after adjoining a cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterCofinite

/-- Singletons from the indicated sequence form a countable π-base. -/
theorem piWeight_le_of_sequence {X : Type} [TopologicalSpace X] (ι : ℕ → X)
    (ho : ∀ n, IsOpen ({ι n} : Set X))
    (hd : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n, ι n ∈ U) :
    piWeight X ≤ ℵ₀ := by
  refine (piWeight_le_iff le_rfl).mpr
    ⟨range (fun n ↦ ({ι n} : Set X)), ⟨?_, ?_⟩, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, singleton_nonempty _⟩
  intro U hu hn
  obtain ⟨n, hm⟩ := hd _ hu hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

private def basic (S A : Set ℕ) := core '' S ∪ isolated '' A

private theorem basic_core (S A : Set ℕ) : core ⁻¹' basic S A = S := by
  ext n
  simp [basic]

private theorem basic_isolated (S A : Set ℕ) : isolated ⁻¹' basic S A = A := by
  ext n
  simp [basic]

private theorem basic_open {S A : Set ℕ} (hs : S ∈ cofinite) (ha : A ∈ hyperfilter ℕ) :
    IsOpen (basic S A) := by
  intro n _
  rw [basic_core, basic_isolated]
  exact ⟨hs, ha⟩

private theorem isolated_open (n : ℕ) : IsOpen ({isolated n} : Set UltrafilterCofinite) :=
  fun _ h ↦ by simp at h

private theorem isolated_mem (U : Set UltrafilterCofinite) (ho : IsOpen U)
    (hn : U.Nonempty) : ∃ n, isolated n ∈ U := by
  obtain ⟨n | n, hm⟩ := hn
  · exact Ultrafilter.nonempty_of_mem (ho n hm).2
  exact ⟨n, hm⟩

theorem ultraCofinite_piWeight : piWeight UltrafilterCofinite ≤ ℵ₀ :=
  piWeight_le_of_sequence isolated isolated_open isolated_mem

theorem ultraCofinite_character : character UltrafilterCofinite = hyperCharacter := by
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace (hyperfilter ℕ) isolated (core 0)
    (fun _ ho hx ↦ (ho 0 hx).2) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    rintro (n | n)
    · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp
        (le_refl hyperCharacter)
      let S := fun F : Finset ℕ ↦ insert n (↑F : Set ℕ)ᶜ
      let V := fun p : Finset ℕ × B ↦ basic (S p.1) p.2.val
      refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
      · rintro _ ⟨⟨F, b⟩, rfl⟩
        exact ⟨basic_open (mem_of_superset F.finite_toSet.compl_mem_cofinite
          (subset_insert _ _)) (hb _ b.property), Or.inl (mem_image_of_mem _ (mem_insert _ _))⟩
      · intro U ho hx
        obtain ⟨hu, hv⟩ := ho n hx
        obtain ⟨b, hB, hsub⟩ := hs _ hv
        let F := (mem_cofinite.mp hu).toFinset
        refine ⟨_, mem_range_self (F, (⟨b, hB⟩ : B)),
          union_subset (image_subset_iff.mpr (insert_subset hx ?_))
            (image_subset_iff.mpr hsub)⟩
        simp [F]
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_hyperCharacter) hc).trans_eq
        (mul_eq_self aleph0_le_hyperCharacter)
    exact ⟨{{isolated n}}, by simpa using isolated_open n,
      fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
        aleph0_le_hyperCharacter⟩
  intro A hA
  exact ⟨_, basic_open univ_mem hA, Or.inl (mem_image_of_mem _ (mem_univ _)),
    (basic_isolated _ _).subset⟩

open CofinitePoint

theorem extraUltraCofinite_character :
    character (CofinitePoint UltrafilterCofinite) = hyperCharacter := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  have : T1Space (CofinitePoint UltrafilterCofinite) := t1Space_iff.mpr inferInstance
  refine le_antisymm ?_ (ultraCofinite_character.ge.trans
    ((character_homeomorph he.isEmbedding.toHomeomorph).trans_le (character_subtype_le _)))
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro (_ | x)
  · exact local_base_of_cofinite aleph0_le_hyperCharacter fun _ ho hx ↦ ho.2 hx
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff aleph0_le_hyperCharacter).mp
    ultraCofinite_character.le x
  refine ⟨Set.image base '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨he.isOpenMap _ (hb _ hv).1, mem_image_of_mem _ (hb _ hv).2⟩
  intro U ho hx
  obtain ⟨V, hv, hsub⟩ := hs _ ho.1 hx
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hsub⟩

theorem extraUltraCofinite_piWeight : piWeight (CofinitePoint UltrafilterCofinite) ≤ ℵ₀ := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  apply piWeight_le_of_sequence (base ∘ isolated)
  · intro n
    simpa using he.isOpenMap _ (isolated_open n)
  intro U ho hn
  obtain ⟨_ | x, hx⟩ := hn
  · by_contra! h
    have hi : Function.Injective (base ∘ isolated) := by
      intro i j hij
      simpa using hij
    exact infinite_range_of_injective hi ((ho.2 hx).subset (by
      rintro _ ⟨i, rfl⟩
      exact h i))
  exact isolated_mem _ ho.1 ⟨x, hx⟩

assert_standard_axioms extraUltraCofinite_character
assert_standard_axioms extraUltraCofinite_piWeight

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardNovakCharacter
section _Consolidated_004

/-!
# Pseudocharacter and Lindelöf degree of Novák's space

A closed set meeting Novák's space in at most one point is finite. This
allows us to lift isolating families to the compactification, and to
isolate omitted points by covers of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakInvolution

private abbrev KU := Ultrafilter ℕ

private theorem shrink {U : Set KU} {x : KU} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set KU, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨_, ⟨A, rfl⟩, hA, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
  exact ⟨_, ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩, hA, hs⟩

private theorem isolate {k : Cardinal.{0}} (hk : ℵ₀ ≤ k) (x : KU) {I : Type}
    (hi : #I ≤ k) (V : I → Set KU) (ho : ∀ i, IsClopen (V i)) (hx : ∀ i, x ∈ V i)
    (hs : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x) :
    ∃ B : Set (Set KU), (∀ b ∈ B, IsClopen b) ∧ ⋂₀ B = {x} ∧ #B ≤ k := by
  let F := ⋂ i, V i
  have hf : F.Finite := by
    by_contra h
    obtain ⟨y, hy, hyF, hn⟩ := novak_meets (isClosed_iInter fun i ↦ (ho i).1) h x
    exact hn (hs y hy (mem_iInter.mp hyF))
  obtain ⟨W, hw, hW, ht⟩ := shrink
    (hf.sdiff (t := {x})).isClosed.isOpen_compl (show x ∈ (F \ {x})ᶜ from fun h ↦ h.2 rfl)
  refine ⟨insert W (range V), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_range_le.trans hi) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨i, rfl⟩)
    · exact hw
    · exact ho i
  rw [sInter_insert, sInter_range]
  exact Subset.antisymm (fun _ h ↦ by_contra fun hn ↦ ht h.1 ⟨h.2, hn⟩)
    (singleton_subset_iff.mpr ⟨hW, mem_iInter.mpr hx⟩)

private theorem novak_character_le : character Carrier ≤ pseudocharacter Carrier := by
  have hk := aleph0_le_pseudocharacter Carrier
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := Carrier) hk).mp le_rfl x
  have hm : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have h (b : B) : ∃ V : Set KU, IsClopen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V ⊆ b.val := by
    obtain ⟨W, hw, heq⟩ := isOpen_induced_iff.mp (ho _ b.property)
    have hx : x.val ∈ W := (show x ∈ Subtype.val ⁻¹' W by
      rw [heq]
      exact mem_sInter.mp hm _ b.property)
    obtain ⟨V, hv, hxV, hs⟩ := shrink hw hx
    exact ⟨V, hv, hxV, (preimage_mono hs).trans heq.subset⟩
  choose V hv hxv hs using h
  have heq : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x.val := by
    intro y hy hyV
    have hym : (⟨y, hy⟩ : Carrier) ∈ ⋂₀ B :=
      mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (hyV _)
    rw [he, mem_singleton_iff] at hym
    exact congrArg Subtype.val hym
  obtain ⟨C, hc, hC, hcnt⟩ := isolate hk x.val hb V hv hxv heq
  let W (F : Finset C) : Set Carrier := Subtype.val ⁻¹' (⋂ c ∈ F, c.val)
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 C).trans (max_le hk hcnt))⟩
  · rintro _ ⟨F, rfl⟩
    have hx : x.val ∈ ⋂₀ C := hC.symm ▸ mem_singleton _
    exact ⟨(isOpen_biInter_finset fun c _ ↦ (hc _ c.property).2).preimage
      continuous_subtypeVal, mem_iInter₂.mpr fun c _ ↦ mem_sInter.mp hx _ c.property⟩
  intro U hU hxU
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  have hcov : Oᶜ ⊆ ⋃ c : C, c.valᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ C := mem_sInter.mpr fun c hc ↦ by_contra fun hn ↦
      h (mem_iUnion.mpr ⟨⟨c, hc⟩, hn⟩)
    rw [hC, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ (show x.val ∈ O from hxU))
  obtain ⟨F, hF⟩ := hO.isClosed_compl.isCompact.elim_finite_subcover
    (fun c : C ↦ c.valᶜ) (fun c ↦ (hc _ c.property).1.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨c, hF, hY⟩ := mem_iUnion₂.mp (hF (show y.val ∈ Oᶜ from hn))
  exact hY (mem_iInter₂.mp hy c hF)

theorem novak_pseudocharacter : 𝔠 ≤ pseudocharacter Carrier :=
  novak_tightness.trans ((tightness_le_character _).trans novak_character_le)

private theorem isolate_omitted (x : KU) (hx : x ∉ underlying) :
    ∃ B : Set (Set KU), (∀ b ∈ B, IsOpen b) ∧ ⋂₀ B = {x} ∧ #B ≤ lindelofDegree Carrier := by
  have h (y : Carrier) : ∃ V : Set KU, IsClopen V ∧ x ∈ V ∧ V ⊆ {y.val}ᶜ :=
    shrink isClosed_singleton.isOpen_compl (fun he ↦ hx (he.symm ▸ y.property))
  choose V hv hxv hs using h
  let U := fun y : Carrier ↦ (Subtype.val ⁻¹' (V y)ᶜ : Set Carrier)
  have hcov : (⋃ y, U y) = Set.univ := eq_univ_iff_forall.mpr fun y ↦
    mem_iUnion.mpr ⟨y, fun h ↦ hs y h rfl⟩
  obtain ⟨s, hcnt, he⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun y ↦ (hv y).1.isOpen_compl.preimage continuous_subtypeVal) hcov
  rw [lift_id, lift_id] at hcnt
  obtain ⟨B, ho, hB, hb⟩ := isolate (aleph0_le_lindelofDegree _) x hcnt
    (fun y : s ↦ V y.val) (fun y ↦ hv _) (fun y ↦ hxv _) (by
      intro z hz hzV
      obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp
        (show (⟨z, hz⟩ : Carrier) ∈ ⋃ y ∈ s, U y by rw [he]; trivial)
      exact (hm (hzV ⟨y, hy⟩)).elim)
  exact ⟨B, fun b h ↦ (ho b h).2, hB, hb⟩

theorem novak_lindelofDegree : 𝔠 ≤ lindelofDegree Carrier := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans ?_))
  rw [pseudocharacter_le_iff (aleph0_le_lindelofDegree _)]
  intro x
  by_cases hx : x ∈ underlying
  · rcases hx with ⟨n, rfl⟩ | hx
    · exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
        sInter_singleton _, (le_aleph0_iff_set_countable.mpr
          (countable_singleton _)).trans (aleph0_le_lindelofDegree _)⟩
    have he : extension x ∉ underlying := by
      rintro (h | h)
      · exact disjoint_left.mp selected_disjoint_principals hx
          ((extension_mem_principals_iff _).mp h)
      · exact disjoint_left.mp selected_disjoint_image h ⟨x, hx, rfl⟩
    obtain ⟨B, ho, hB, hb⟩ := isolate_omitted (extension x) he
    refine ⟨Set.preimage extension '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact (ho _ h).preimage continuous_extension
    rw [sInter_image, ← preimage_sInter, hB]
    ext y
    exact extension_involutive.injective.eq_iff
  exact isolate_omitted x hx

assert_standard_axioms novak_pseudocharacter
assert_standard_axioms novak_lindelofDegree

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardNovakDouble
section _Consolidated_005

/-!
# Doubling points of the two Novák spaces

The two open sheets transfer the local bases and the isolating families.
In the countable modification, the original character is still a lower
bound. Trace a neighbourhood on a countable dense set, take its old
closure, and then its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open WithOrigins CountableModification NovakSpace

section

variable {X : Type} [TopologicalSpace X]

/-- Character cannot decrease under countable modification of a regular separable space. -/
theorem character_le_modification [RegularSpace X] {D : Set X} (hd : Dense D)
    (hc : D.Countable) : character X ≤ character (CountableModification X) := by
  have hk := aleph0_le_character (CountableModification X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := CountableModification X) hk).mp le_rfl (of x)
  let V (b : Set (CountableModification X)) := interior (closure (D ∩ of ⁻¹' b))
  refine ⟨V '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, hB, rfl⟩
    have hn : x ∉ closure (D \ (of ⁻¹' b)) := by
      intro h
      exact (ho b hB).1 (D \ (of ⁻¹' b)) (hc.mono sdiff_subset)
        (fun _ hm ↦ hm.2) h (ho b hB).2
    refine ⟨isOpen_interior, interior_maximal ?_ isClosed_closure.isOpen_compl hn⟩
    intro y hy
    have ht : D ⊆ (D ∩ of ⁻¹' b) ∪ (D \ (of ⁻¹' b)) := by
      intro z hz
      exact (em (of z ∈ b)).imp (fun h ↦ ⟨hz, h⟩) (fun h ↦ ⟨hz, h⟩)
    have h := closure_mono ht (hd y)
    rw [closure_union] at h
    exact h.resolve_right hy
  intro U hU hx
  obtain ⟨W, hw, hW, hs⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  have hix : x ∈ interior W := mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨b, hB, hbs⟩ := hr (of.symm ⁻¹' interior W)
    (isOpen_interior.preimage continuous_symm) hix
  refine ⟨V b, mem_image_of_mem _ hB, interior_subset.trans ((closure_minimal ?_ hW).trans hs)⟩
  exact fun y hy ↦ interior_subset (hbs hy.2)

omit [TopologicalSpace X] in
private theorem mk_double {p : X} {k : Cardinal} (hk : ℵ₀ ≤ k) (hx : #X = k) :
    #(WithOrigins X p Bool) = k := by
  refine le_antisymm ?_ (hx.ge.trans (mk_le_of_injective (chart_injective false)))
  have h : Function.Surjective (fun q : X × Bool ↦ (mk q.1 q.2 : WithOrigins X p Bool)) := by
    intro x
    obtain ⟨y, i, rfl⟩ := exists_mk x
    exact ⟨(y, i), rfl⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_prod, lift_id, lift_id, hx]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

theorem lindelofDegree_le_double {p : X} :
    lindelofDegree X ≤ lindelofDegree (WithOrigins X p Bool) :=
  lindelofDegree_le_of_continuous_surjective continuous_proj fun x ↦ ⟨mk x false, rfl⟩

variable [T1Space X] {p : X}

theorem double_character : character (WithOrigins X p Bool) = character X := by
  refine le_antisymm ?_ (character_le_inducing (isOpenEmbedding_chart false).isInducing)
  have hk := aleph0_le_character X
  rw [character_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := X) hk).mp le_rfl y
  refine ⟨Set.image (chart i) '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨isOpenMap_chart i _ (ho _ h).1, mem_image_of_mem _ (ho _ h).2⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

theorem double_pseudocharacter :
    pseudocharacter (WithOrigins X p Bool) = pseudocharacter X := by
  refine le_antisymm ?_ (pseudocharacter_le_of_injective
    (continuous_chart false) (chart_injective false))
  have hk := aleph0_le_pseudocharacter X
  rw [pseudocharacter_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl y
  let f : X → WithOrigins X p Bool := chart i
  refine ⟨insert (range f) (Set.image f '' B), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_image_le.trans hb) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact (isOpenEmbedding_chart _).isOpen_range
    · exact isOpenMap_chart _ _ (ho _ h)
  rw [sInter_insert]
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_range_self y, mem_sInter.mpr ?_⟩)
  · rintro _ ⟨⟨z, rfl⟩, hz⟩
    apply congrArg f
    rw [← mem_singleton_iff, ← he]
    refine mem_sInter.mpr fun b h ↦ ?_
    obtain ⟨w, hw, heq⟩ := mem_sInter.mp hz _ (mem_image_of_mem _ h)
    exact chart_injective i heq ▸ hw
  · rintro _ ⟨b, h, rfl⟩
    exact mem_image_of_mem f (mem_sInter.mp (he.symm ▸ mem_singleton y) _ h)

theorem double_piWeight_le {k : Cardinal} (hw : piWeight X ≤ k) :
    piWeight (WithOrigins X p Bool) ≤ k := by
  have hk := (aleph0_le_piWeight X).trans hw
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piWeight_le_iff hk).mp hw
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set (WithOrigins X p Bool))
  refine (piWeight_le_iff hk).mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact ⟨isOpenMap_chart q.1 _ (ho _ q.2.property).1, (ho _ q.2.property).2.image _⟩
  · intro U hu hn
    obtain ⟨x, hx⟩ := hn
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) ⟨y, hx⟩
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans hk) hb).trans_eq (mul_eq_self hk)

end

theorem novak_weight : weight Carrier ≤ 𝔠 :=
  (weight_subtype_le _).trans (by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ)

private theorem hp : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

theorem doubleNovak_size : #DoubleNovak.Space = 2 ^ 𝔠 := mk_double hp cardinal_carrier

theorem doubleNovak_spread : 𝔠 ≤ spread DoubleNovak.Space :=
  novak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_tightness : 𝔠 ≤ tightness DoubleNovak.Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_lindelofDegree : 𝔠 ≤ lindelofDegree DoubleNovak.Space :=
  novak_lindelofDegree.trans lindelofDegree_le_double

theorem doubleNovak_pseudocharacter : 𝔠 ≤ pseudocharacter DoubleNovak.Space :=
  novak_pseudocharacter.trans_eq double_pseudocharacter.symm

theorem doubleNovak_weight : weight DoubleNovak.Space ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set DoubleNovak.Space)
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact isOpenMap_chart q.1 _ (hb.isOpen q.2.property)
  · intro x U hx ho
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ chart i ⁻¹' U from hx) (ho.preimage (continuous_chart i))
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hc).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem doubleNovak_piWeight : piWeight DoubleNovak.Space ≤ ℵ₀ :=
  double_piWeight_le novak_piWeight

theorem tightNovak_size : #TightNovak.Space = 2 ^ 𝔠 := cardinal_carrier

theorem tightNovak_character : 𝔠 ≤ character TightNovak.Space :=
  novak_tightness.trans ((tightness_le_character _).trans
    (character_le_modification novakNat_dense (countable_range _)))

theorem tightNovak_pseudocharacter : pseudocharacter TightNovak.Space ≤ 𝔠 :=
  (pseudocharacter_le_of_injective continuous_symm of.symm.injective).trans
    ((pseudocharacter_le_character _).trans ((character_le_weight _).trans novak_weight))

theorem tightNovak_piWeight : piWeight TightNovak.Space ≤ ℵ₀ := by
  apply piWeight_le_of_sequence (of ∘ novakNat)
  · intro n
    have he : of.symm ⁻¹' {novakNat n} = ({of (novakNat n)} : Set TightNovak.Space) := by
      ext x
      exact of.symm_apply_eq
    rw [Function.comp_apply, ← he]
    exact (novakNat_open n).preimage continuous_symm
  intro U ho hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, rfl⟩ := of.surjective x
  have h := (mem_closure_countable (countable_range novakNat)).mpr (novakNat_dense y)
  obtain ⟨_, hu, _, ⟨n, rfl⟩, rfl⟩ := mem_closure_iff.mp h U ho hx
  exact ⟨n, hu⟩

theorem doubleTightNovak_size : #DoubleTightNovak.Space = 2 ^ 𝔠 := mk_double hp tightNovak_size

theorem doubleTightNovak_character : 𝔠 ≤ character DoubleTightNovak.Space :=
  tightNovak_character.trans_eq double_character.symm

theorem doubleTightNovak_pseudocharacter : pseudocharacter DoubleTightNovak.Space ≤ 𝔠 :=
  double_pseudocharacter.le.trans tightNovak_pseudocharacter

theorem doubleTightNovak_piWeight : piWeight DoubleTightNovak.Space ≤ ℵ₀ :=
  double_piWeight_le tightNovak_piWeight

theorem doubleTightNovak_spread : (2 : Cardinal) ^ 𝔠 ≤ spread DoubleTightNovak.Space :=
  tightNovak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleTightNovak_lindelofDegree :
    (2 : Cardinal) ^ 𝔠 ≤ lindelofDegree DoubleTightNovak.Space :=
  tightNovak_lindelofDegree.trans lindelofDegree_le_double

assert_standard_axioms doubleNovak_weight
assert_standard_axioms doubleTightNovak_pseudocharacter
assert_standard_axioms doubleTightNovak_character
assert_standard_axioms doubleTightNovak_piWeight

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_005
