/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghLayers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin011
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.EMetricSpace.Paracompact
import all TopologyByExample.Theorems.SparseTwin011

/-!
# A symmetric diagonal transformation with countable sets avoided

Balogh's diagonal transformation can be chosen with two more properties. Each countable set of
indices meets some transformed set, for a cut through any given index, in a finite set. Moreover
all transformed sets are invariant under a permutation that exchanges a set of indices with its
complement.

## Main definitions

* `TopologyByExample.Balogh.Diagonal`: the diagonal property.
* `TopologyByExample.Balogh.AvoidsCountable`: the property for countable sets.
* `TopologyByExample.Balogh.Symmetric`: the invariance.

## Main results

* `TopologyByExample.Balogh.exists_symmetric_diagonal`: a transformation with all three.
* `TopologyByExample.Balogh.isClosed_of_countable`, `anticompactSpace_of_avoidsCountable`,
  `not_countablyTightSpace_of`, `not_extremallyDisconnected_of`: the consequences for the layered
  space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.Balogh

variable {ι : Type*}

/-- Every colouring with finite sets of tests and of exclusions has two indices of one colour, the
second passing the tests of the first and outside its exclusions. -/
def Diagonal (d : Set ι → Set ι) : Prop :=
  ∀ (f : ι → ℕ) (g : ι → Finset (Set ι)) (h : ι → Finset ι), ∃ a b, a ≠ b ∧ f a = f b ∧
    b ∉ h a ∧ ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c)

/-- For every countable set and every index, some set contains the index and has a transform that
meets the countable set in a finite set. -/
def AvoidsCountable (d : Set ι → Set ι) : Prop :=
  ∀ (C : Set ι) (a : ι), C.Countable → ∃ s, a ∈ s ∧ (d s ∩ C).Finite

/-- Every transformed set is invariant under one permutation, which exchanges some set with its
complement. -/
def Symmetric (d : Set ι → Set ι) : Prop :=
  ∃ (e : ι ≃ ι) (A : Set ι), (∀ b, e b ∈ A ↔ b ∉ A) ∧ ∀ s b, (e b ∈ d s ↔ b ∈ d s)

/-! ### Existence -/

/-- The diagonal property also holds for countable sets of exclusions. -/
theorem exists_countable_diagonal : ∃ d : Set Index → Set Index, ∀ (f : Index → ℕ)
    (g : Index → Finset (Set Index)) (H : Index → Set Index), (∀ a, (H a).Countable) →
      ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ H a ∧ ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c) := by
  let code := exists_code.some
  refine ⟨fun c ↦ {b | ∃ k t, code (k, t) = b ∧ value k b c}, fun f g H hH ↦ ?_⟩
  obtain ⟨X, M, A, hX, hM, hA, haX, -, hpair, hcover⟩ := exists_rawCatalogue f g fun _ ↦ ∅
  obtain ⟨k, hk⟩ := local_catalogue hM hA hpair hcover
  obtain ⟨t, ht⟩ := exists_outside code k (hX.union (hA.biUnion fun a _ ↦ hH a))
  rw [mem_union, not_or] at ht
  obtain ⟨a, ha, hfa, htest⟩ := hk _ ht.1
  refine ⟨a, code (k, t), fun he ↦ ht.1 (he ▸ haX ha), hfa,
    fun h ↦ ht.2 (mem_iUnion₂.2 ⟨a, ha, h⟩), fun c hc ↦ Iff.trans ?_ (htest c hc)⟩
  constructor
  · rintro ⟨k', t', he, hv⟩
    simpa only [show k' = k from congrArg Prod.fst (code.injective he)] using hv
  · exact fun hv ↦ ⟨k, t, rfl, hv⟩

/-- There is a transformation with the diagonal property that avoids countable sets and is
symmetric. -/
theorem exists_symmetric_diagonal :
    ∃ d : Set Index → Set Index, Diagonal d ∧ AvoidsCountable d ∧ Symmetric d := by
  classical
  obtain ⟨d, hd⟩ := exists_countable_diagonal
  obtain ⟨e⟩ : Nonempty (Index ≃ Index × Bool) := by
    rw [← Cardinal.eq]
    simp
  -- remove from the transform of a set with countable complement that complement
  let d₁ (s : Set Index) : Set Index := {b | b ∈ d s ∧ (sᶜ.Countable → b ∈ s)}
  let z (s : Set Index) : Set Index := {x | e.symm (x, false) ∈ s}
  refine ⟨fun s ↦ {b | (e b).1 ∈ d₁ (z s)}, fun f g h ↦ ?_, fun C a hC ↦ ?_, ?_⟩
  · obtain ⟨a, b, hab, hf, hb, hc⟩ := hd (fun a ↦ f (e.symm (a, false)))
      (fun a ↦ (g (e.symm (a, false))).image z)
      (fun a ↦ {b | e.symm (b, false) ∈ h (e.symm (a, false))} ∪
        ⋃ c ∈ (g (e.symm (a, false))).image z, {b | (cᶜ).Countable ∧ b ∉ c}) fun a ↦ by
        refine .union (((h _).finite_toSet.preimage fun x _ y _ hxy ↦
          congrArg Prod.fst (e.symm.injective hxy)).countable) ?_
        refine (Finset.countable_toSet _).biUnion fun c _ ↦ ?_
        by_cases hc : (cᶜ).Countable
        · exact hc.mono fun b hb ↦ hb.2
        · simp [hc]
    simp only [mem_union, mem_iUnion, not_or, not_exists] at hb
    refine ⟨e.symm (a, false), e.symm (b, false),
      fun he ↦ hab (congrArg Prod.fst (e.symm.injective he)), hf, hb.1, fun c hcg ↦ ?_⟩
    have hz := Finset.mem_image_of_mem z hcg
    have h1 : b ∈ d₁ (z c) ↔ b ∈ d (z c) :=
      and_iff_left fun hcc ↦ by_contra fun hn ↦ hb.2 _ hz ⟨hcc, hn⟩
    simpa [z] using h1.trans (hc _ hz)
  · let B : Set Index := (fun b ↦ (e b).1) '' C \ {(e a).1}
    have hB : B.Countable := (hC.image _).mono sdiff_subset
    refine ⟨{b | (e b).1 ∉ B}, fun h ↦ h.2 rfl, ?_⟩
    have hz : z {b | (e b).1 ∉ B} = Bᶜ := by
      ext
      simp [z]
    refine ((toFinite ({(e a).1} ×ˢ (univ : Set Bool))).preimage e.injective.injOn).subset ?_
    rintro b ⟨hb, hbC⟩
    have h1 : (e b).1 ∉ B := by
      have := hb.2
      rw [hz, compl_compl] at this
      exact this hB
    exact ⟨by_contra fun hn ↦ h1 ⟨⟨b, hbC, rfl⟩, hn⟩, mem_univ _⟩
  · refine ⟨e.trans (((Equiv.refl _).prodCongr
        (Function.Involutive.toPerm not Bool.not_not)).trans e.symm),
      {b | (e b).2 = true}, fun b ↦ ?_, fun s b ↦ ?_⟩
    · change (e (e.symm ((e b).1, !(e b).2))).2 = true ↔ ¬(e b).2 = true
      simp
    · change (e (e.symm ((e b).1, !(e b).2))).1 ∈ d₁ (z s) ↔ (e b).1 ∈ d₁ (z s)
      simp

/-! ### Consequences for the layered space -/

variable {d : Set ι → Set ι}

/-- If the transformation avoids countable sets, then countable sets are closed. -/
theorem isClosed_of_countable (hd : AvoidsCountable d) {C : Set (Layers d)} (hC : C.Countable) :
    IsClosed C := by
  refine isOpen_compl_iff.1 ((isOpen_iff d _).2 fun a n _ ↦ ?_)
  obtain ⟨s, has, hs⟩ := hd {b | (⟨b, n⟩ : Layers d) ∈ C} a
    (hC.preimage fun b c h ↦ congrArg Layers.index h)
  have hf : ∀ᶠ b in traceFilter d a, b ∉ d s ∩ {b | (⟨b, n⟩ : Layers d) ∈ C} :=
    (inf_le_left : traceFilter d a ≤ cofinite) hs.eventually_cofinite_notMem
  filter_upwards [eventually_cut d a s, hf] with b hb hbf hbC
  exact hbf ⟨hb.2 has, hbC⟩

/-- If the transformation avoids countable sets, then compact sets are finite. -/
theorem anticompactSpace_of_avoidsCountable (hd : AvoidsCountable d) :
    AnticompactSpace (Layers d) := by
  refine ⟨fun K hK ↦ by_contra fun hinf ↦ ?_⟩
  obtain ⟨C, hCK, hC, hCi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have hCc : IsCompact C := hK.of_isClosed_subset (isClosed_of_countable hd hC) hCK
  have hCd : DiscreteTopology C := discreteTopology_iff_forall_isClosed.2 fun B ↦ by
    have hB := isClosed_of_countable hd (hC.mono (Subtype.coe_image_subset C B))
    simpa [preimage_image_eq _ Subtype.val_injective] using
      hB.preimage (continuous_subtypeVal (p := (· ∈ C)))
  exact hCi (hCc.finite (isDiscrete_iff_discreteTopology.2 hCd))

/-- If the transformation avoids countable sets and has the diagonal property, then the layered
space does not have countable tightness. -/
theorem not_countablyTightSpace_of (h : Diagonal d) (hd : AvoidsCountable d) :
    ¬CountablyTightSpace (Layers d) := by
  intro ht
  have hcl (A : Set (Layers d)) : IsClosed A := by
    refine closure_subset_iff_isClosed.1 fun x hx ↦ ?_
    obtain ⟨C, hCA, hC, hxC⟩ := ht.out A x hx
    exact hCA ((isClosed_of_countable hd hC).closure_eq ▸ hxC)
  have : DiscreteTopology (Layers d) := discreteTopology_iff_forall_isClosed.2 hcl
  let := TopologicalSpace.metrizableSpaceMetric (Layers d)
  exact not_countablyMetacompactSpace_of_diagonal d h inferInstance

/-- If the transformation is symmetric and has the diagonal property, then the layered space is
not extremally disconnected. -/
theorem not_extremallyDisconnected_of (h : Diagonal d) (hs : Symmetric d) :
    ¬ExtremallyDisconnected (Layers d) := by
  intro hE
  obtain ⟨e, A, heA, hed⟩ := hs
  -- the diagonal property gives a proper filter
  obtain ⟨a, ha⟩ : ∃ a, (traceFilter d a).NeBot := by
    by_contra! hno
    have hb (a : ι) : ∅ ∈ traceFilter d a := by rw [hno a]; exact mem_bot
    choose g h' hg using fun a ↦ traceFilter_constraints d (hb a)
    obtain ⟨a, b, -, -, hbh, hbg⟩ := h (fun _ ↦ 0) g h'
    exact hg a b hbh hbg
  have hmap : Tendsto e (traceFilter d a) (traceFilter d a) := by
    refine tendsto_inf.2 ⟨e.injective.tendsto_cofinite.mono_left inf_le_left,
      tendsto_iInf.2 fun s ↦ tendsto_principal.2 ?_⟩
    filter_upwards [eventually_cut d a s] with b hb
    exact (hed s b).trans hb
  have key (B : Set ι) (hB : ∀ b, e b ∈ B ↔ b ∉ B) :
      (⟨a, 1⟩ : Layers d) ∈ closure {x : Layers d | x.height = 0 ∧ x.index ∈ B} := by
    refine mem_closure_iff.2 fun W hW haW ↦ ?_
    by_contra hne
    have hWa : ∀ᶠ b in traceFilter d a, b ∉ B := by
      filter_upwards [(isOpen_iff d _).1 hW a 0 haW] with b hb hbB
      exact hne ⟨_, hb, rfl, hbB⟩
    obtain ⟨b, hb, hb'⟩ := (hWa.and (hmap.eventually hWa)).exists
    exact hb' ((hB b).2 hb)
  have hopen (B : Set ι) : IsOpen {x : Layers d | x.height = 0 ∧ x.index ∈ B} :=
    (isOpen_iff d _).2 fun _ _ hx ↦ absurd hx.1 (Nat.succ_ne_zero _)
  have hdisj : Disjoint {x : Layers d | x.height = 0 ∧ x.index ∈ A}
      {x : Layers d | x.height = 0 ∧ x.index ∈ Aᶜ} :=
    Set.disjoint_left.2 fun x hx hx' ↦ hx'.2 hx.2
  exact Set.disjoint_left.1
    (hE.disjoint_closure_of_disjoint_isOpen hdisj (hopen A) (hopen Aᶜ)) (key A heA)
    (key Aᶜ fun b ↦ by simp [heA])

end TopologyByExample.Balogh
