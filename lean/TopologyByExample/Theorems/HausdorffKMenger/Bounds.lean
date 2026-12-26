/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactTraceStrategy
public import TopologyByExample.Theorems.HausdorffKMenger.Tuples
import TopologyByExample.Theorems.HausdorffKMenger.Antichain
import TopologyByExample.Theorems.HausdorffKMenger.CompactTests
import TopologyByExample.Theorems.HausdorffKMenger.Tree
import TopologyByExample.Theorems.HausdorffKMenger.Stability
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.HausdorffKMenger.MinimalLift

/-!
# Uniform compact bounds on an open set of parameters

The strategy provides closed tests on compact parameters of countable
π-weight. Compact traces on countable sets force the associated open
relations to disappear under pruning. If no nonempty open region had
a uniform compact bound, a binary tree of compact sets could then be
labelled so that each branch has a compact transversal but each antichain
is compact-finite. Compact coherence and k-Lindelöfness rule out such a tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

private theorem countable_bounds [CompactlyCoherentSpace X] [Nonempty X]
    (hm : Wins .compact .fin .history X) {P : Set X} (hp : P.Countable) :
    ∃ L : ℕ → Set X, (∀ n, IsCompact (L n)) ∧
      ∀ C : Set X, IsCompact C → ∃ n, C ∩ P ⊆ L n := by
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hp
  obtain ⟨A, ha, hc⟩ := (compactTraces.analytic_iff_countablyGenerated hm.selection).mp
    (compactTraces.analytic_of_strategy hm f)
  choose L hl hs using fun n ↦ (show ∃ C : Set X, IsCompact C ∧ f '' A n ⊆ C from ha n)
  refine ⟨L, hl, fun C hC ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc (f ⁻¹' C) ⟨C, hC, image_preimage_subset _ _⟩
  refine ⟨n, ?_⟩
  rintro x ⟨hx, hx'⟩
  obtain ⟨i, rfl⟩ := hf hx'
  exact hs n (mem_image_of_mem f (hn hx))

private theorem joint_continuous {x : ℕ → Z → X} (hx : ∀ n, Continuous (x n)) :
    Continuous (fun p : ℕ × Z ↦ x p.1 p.2) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨n, z⟩ hz
  refine ⟨{n} ×ˢ (x n ⁻¹' U), ?_, (isOpen_discrete _).prod (hu.preimage (hx n)), rfl, hz⟩
  rintro ⟨m, w⟩ ⟨hm, hw⟩
  change m = n at hm
  subst m
  exact hw

/-- A pointwise compactly bounded sequence of continuous functions on a
nonempty compact Hausdorff space of countable π-weight is uniformly
compactly bounded on some nonempty open set. -/
theorem local_bound [T2Space X] [CompactlyCoherentSpace X]
    [T2Space Z] [CompactSpace Z] [CountablePiWeight Z] [Nonempty Z]
    (hm : Wins .compact .fin .history X) {x : ℕ → Z → X}
    (hx : ∀ n, Continuous (x n))
    (hb : ∀ z, ∃ K : Set X, IsCompact K ∧ ∀ n, x n z ∈ K) :
    ∃ V : Set Z, IsOpen V ∧ V.Nonempty ∧
      ∃ K : Set X, IsCompact K ∧ ∀ n, ∀ z ∈ V, x n z ∈ K := by
  by_contra! hu
  let f (p : ℕ × Z) := x p.1 p.2
  have : Nonempty X := ⟨x 0 (Classical.arbitrary Z)⟩
  have : CountablePiWeight (ℕ × Z) := countable_pi_copies
  have hf : Continuous f := joint_continuous hx
  obtain ⟨T⟩ := closed_tests hm hf
  have ht : T.Pruned := T.stable_empty hf (fun _ hs ↦ countable_bounds hm hs)
  obtain ⟨S⟩ := T.scheme hf ht hu
  refine antichain_contradiction hm.selection.countable S.imageAt ?_ ?_ S.antichain
  · exact fun t ↦ (S.compact_core t).image (hx (S.label t))
  intro b
  obtain ⟨z, h⟩ := S.branch b
  obtain ⟨K, hk, hs⟩ := hb z
  exact ⟨K, hk, fun n ↦ ⟨_, mem_image_of_mem _ (h n), hs (S.label (word b n))⟩⟩

end TopologyByExample.CoverGames.Hausdorff

/-!
## Countably many compact bounds for binary choices

Record a sequence of binary choices by a point of Cantor space. A closed
test on finite tuples gives a closed family of admissible choices. Lift
any closed part of this family to a minimal compact set of parameters.
Local boundedness on those parameters gives a single bound on a nonempty
open part. Second countability then gives countably many bounds.
-/

open Set TopologicalSpace

namespace TopologyByExample.CoverGames.Hausdorff

private theorem countable_of_pieces {I Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    (Q : I → Set Y) {H : Set Y} (hh : IsClosed H)
    (hp : ∀ K ⊆ H, IsClosed K → K.Nonempty →
      ∃ i, ∃ U : Set Y, IsOpen U ∧ (K ∩ U).Nonempty ∧ K ∩ U ⊆ Q i) :
    ∃ S : Set I, S.Countable ∧ H ⊆ ⋃ i ∈ S, Q i := by
  classical
  let G := {U : Set Y | IsOpen U ∧ ∃ S : Set I, S.Countable ∧ H ∩ U ⊆ ⋃ i ∈ S, Q i}
  obtain ⟨A, ha, hs, he⟩ := isOpen_sUnion_countable G fun _ h ↦ h.1
  choose! f hf hb using fun U hu ↦ (hs hu : U ∈ G).2
  let S := ⋃ U ∈ A, f U
  have hc : S.Countable := ha.biUnion hf
  have hsub : H ∩ ⋃₀ G ⊆ ⋃ i ∈ S, Q i := by
    rw [← he]
    rintro y ⟨hy, U, hu, hm⟩
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hb U hu ⟨hy, hm⟩)
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨U, hu, hi⟩, h⟩
  refine ⟨S, hc, ?_⟩
  by_cases hall : H ⊆ ⋃₀ G
  · exact fun _ hy ↦ hsub ⟨hy, hall hy⟩
  exfalso
  obtain ⟨y, hy, hm⟩ := not_subset.mp hall
  have ho : IsOpen (⋃₀ G) := isOpen_sUnion fun _ h ↦ h.1
  obtain ⟨i, U, hu, ⟨z, hz, hzu⟩, hU⟩ := hp (H ∩ (⋃₀ G)ᶜ) inter_subset_left
    (hh.inter ho.isClosed_compl) ⟨y, hy, hm⟩
  refine hz.2 (mem_sUnion.mpr ⟨U, ⟨hu, insert i S, hc.insert i, ?_⟩, hzu⟩)
  rintro w ⟨hw, hwU⟩
  by_cases hg : w ∈ ⋃₀ G
  · obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hsub ⟨hw, hg⟩)
    exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hj'⟩
  exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hU ⟨⟨hw, hg⟩, hwU⟩⟩

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactlyCoherentSpace X]

/-- Countably many compact sets suffice to meet all the obstacles for
each admissible binary sequence, one compact set per sequence. -/
theorem mask_bounds (hm : Wins .compact .fin .history X)
    {D : (n : ℕ) → Set (Fin n → X)} (hd : ∀ n, IsClosed (D n))
    (he : ∀ n m (e : Fin n → Fin m), ∀ v ∈ D m, v ∘ e ∈ D n)
    (hb : ∀ g : ℕ → X, (∀ n, (fun i : Fin n ↦ g i) ∈ D n) →
      ∃ C : Set X, IsCompact C ∧ ∀ i, g i ∈ C)
    {H : ℕ → Set X} (hc : ∀ n, IsCompact (H n)) (hmono : Monotone H)
    {U : ℕ → Bool → Set X} (hu : ∀ n i, IsOpen (U n i)) :
    ∃ L : Set {C : Set X // IsCompact C}, L.Countable ∧
      ∀ s : ℕ → Bool, (s, id) ∈ initialTests D H U →
        ∃ C ∈ L, ∀ n, ∃ y ∈ C.val, y ∉ U n (s n) := by
  let A := {s : ℕ → Bool | (s, id) ∈ initialTests D H U}
  have ha : IsClosed A := (isClosed_initialTests D H U).preimage
    (continuous_id.prodMk continuous_const)
  let Q (C : {C : Set X // IsCompact C}) :=
    {s : ℕ → Bool | ∀ n, ∃ y ∈ C.val, y ∉ U n (s n)}
  suffices ∃ L : Set {C : Set X // IsCompact C}, L.Countable ∧ A ⊆ ⋃ C ∈ L, Q C by
    obtain ⟨L, hl, hs⟩ := this
    refine ⟨L, hl, fun s h ↦ ?_⟩
    obtain ⟨C, hC, hv⟩ := mem_iUnion₂.mp (hs h)
    exact ⟨C, hC, hv⟩
  apply countable_of_pieces Q ha
  intro K hs hk hne
  obtain ⟨P, hp, hsurj, ht⟩ := compact_test_witnesses hd he hc hmono hu hk.isCompact
    (b := id) fun s h ↦ ⟨id, hs h, fun _ ↦ le_rfl⟩
  have : CompactSpace P := isCompact_iff_compactSpace.mp hp
  have : CountablePiWeight K := CountablePiWeight.of_second
  let p : P → K := fun a ↦ a.val.1
  have hcont : Continuous p := continuous_fst.comp continuous_subtypeVal
  obtain ⟨Z, hz, honto, hpi, hopen⟩ := compact_pi_lift hcont hsurj
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hz.isCompact
  obtain ⟨z₀, _⟩ := honto hne.to_subtype.some
  have : Nonempty Z := ⟨z₀⟩
  let x (n : ℕ) (z : Z) := z.val.val.2 n
  have hx (n) : Continuous (x n) :=
    (continuous_apply n).comp (continuous_snd.comp
      (continuous_subtypeVal.comp continuous_subtypeVal))
  obtain ⟨V, hv, hV, C, hC, hbound⟩ := local_bound hm hx
    (fun z ↦ hb _ (ht _ z.val.property).1)
  obtain ⟨W, hw, ⟨s, hsw⟩, hsub⟩ := hopen V hv hV
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hw
  refine ⟨⟨C, hC⟩, O, ho, ⟨s.val, s.property, hsw⟩, ?_⟩
  rintro t ⟨htk, hto⟩ n
  obtain ⟨z, hz⟩ := honto ⟨t, htk⟩
  have hzv : z ∈ V := hsub (show p z.val ∈ _ from hz.symm ▸
    (show (⟨t, htk⟩ : K) ∈ Subtype.val ⁻¹' O from hto))
  have heq : z.val.val.1.val n = t n := congrArg (fun w : K ↦ w.val n) hz
  exact ⟨x n z, hbound n z hzv, heq ▸ (ht _ z.val.property).2 n⟩

end TopologyByExample.CoverGames.Hausdorff
