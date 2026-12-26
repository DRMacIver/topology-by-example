/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.ClosureCoverImages
public import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Feeble compactness and Čech completeness in countable products

In each feebly compact factor with compact neighbourhoods, a subsequence
of a sequence of nonempty open sets meets a fixed compact set. A diagonal
argument suffices for countable products. Complete neighbourhood covers
can be tested one coordinate at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]
variable {A : ℕ → Type*} [∀ i, TopologicalSpace (A i)]

namespace FeeblyCompactSpace

/-- Thinning to an infinite family meeting one compact set. -/
theorem frequently_compact [WeaklyLocallyCompactSpace X] (h : FeeblyCompactSpace X)
    {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty)
    {S : Set ℕ} (hs : S.Infinite) :
    ∃ K : Set X, IsCompact K ∧ {n ∈ S | (K ∩ U n).Nonempty}.Infinite := by
  let e := hs.natEmbedding S
  obtain ⟨x, hx⟩ := h (fun n ↦ U (e n)) (fun _ ↦ ho _) (fun _ ↦ hn _)
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
  have hi := Nat.frequently_atTop_iff_infinite.mp (hx K hm)
  refine ⟨K, hk, (hi.image (Subtype.val_injective.comp e.injective).injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(e n).property, hn⟩

/-- The product of two feebly compact spaces is feebly compact if one of them has
compact neighbourhoods. -/
theorem prod_of_weaklyLocallyCompact {Y : Type*} [TopologicalSpace Y]
    (h : FeeblyCompactSpace X) (h' : FeeblyCompactSpace Y) (hl : WeaklyLocallyCompactSpace Y) :
    FeeblyCompactSpace (X × Y) := by
  intro U ho hn
  obtain ⟨K, hk, hi⟩ := h'.frequently_compact (fun n ↦ isOpenMap_snd _ (ho n))
    (fun n ↦ (hn n).image _) infinite_univ
  choose g hg hgt using fun n ↦ hi.exists_gt n
  have ht : Tendsto g atTop atTop := tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id
  let e (p : X × K) : X × Y := (p.1, p.2.val)
  have he : Continuous e := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have hv (n : ℕ) : (e ⁻¹' U (g n)).Nonempty := by
    obtain ⟨_, hy, ⟨x, y⟩, hxy, rfl⟩ := (hg n).2
    exact ⟨(x, ⟨y, hy⟩), hxy⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨p, hp⟩ := (h.prod_quasiHClosed (.of_compact (X := K)))
    _ (fun n ↦ (ho (g n)).preimage he) hv
  refine ⟨e p, fun V hV ↦ ht.frequently ?_⟩
  exact (hp _ (he.continuousAt.preimage_mem_nhds hV)).mono fun _ hne ↦
    ⟨e hne.choose, hne.choose_spec.1, hne.choose_spec.2⟩

private theorem diagonal [∀ i, WeaklyLocallyCompactSpace (A i)]
    (h : ∀ i, FeeblyCompactSpace (A i)) (U : ℕ → ∀ i, Set (A i))
    (ho : ∀ n i, IsOpen (U n i)) (hn : ∀ n i, (U n i).Nonempty) :
    ∃ g : ℕ → ℕ, Tendsto g atTop atTop ∧ ∃ K : ∀ i, Set (A i),
      (∀ i, IsCompact (K i)) ∧ ∀ n i, (K i ∩ U (g n) i).Nonempty := by
  let P := {S : Set ℕ // S.Infinite}
  choose C hc hi using fun (i : ℕ) (S : P) ↦
    (h i).frequently_compact (U := fun n ↦ U n i) (fun n ↦ ho n i) (fun n ↦ hn n i) S.property
  let S (n : ℕ) : P := Nat.rec ⟨univ, infinite_univ⟩
    (fun i T ↦ ⟨_, hi i T⟩) n
  have ha : Antitone (fun n ↦ (S n).val) := antitone_nat_of_succ_le fun _ _ hx ↦ hx.1
  choose g hg hgt using fun n ↦ (S (n + 1)).property.exists_gt n
  choose a ha' using hn
  let K (i : ℕ) := C i (S i) ∪ (fun n ↦ a (g n) i) '' Iio i
  refine ⟨g, tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id, K,
    fun i ↦ (hc i (S i)).union (((finite_Iio i).image _).isCompact), fun n i ↦ ?_⟩
  rcases le_or_gt i n with hle | hlt
  · have hm : g n ∈ (S (i + 1)).val := ha (Nat.succ_le_succ hle) (hg n)
    obtain ⟨y, hy, hu⟩ := hm.2
    exact ⟨y, .inl hy, hu⟩
  exact ⟨a (g n) i, .inr ⟨n, hlt, rfl⟩, ha' _ _⟩

/-- Feeble compactness of countable products of feebly compact spaces with compact
neighbourhoods. -/
theorem pi_of_weaklyLocallyCompact [∀ i, WeaklyLocallyCompactSpace (A i)]
    (h : ∀ i, FeeblyCompactSpace (A i)) : FeeblyCompactSpace (∀ i, A i) := by
  classical
  intro W hw hn
  choose a ha using hn
  choose F V hv hs using fun n ↦ isOpen_pi_iff.mp (hw n) _ (ha n)
  let U (n i : ℕ) : Set (A i) := if i ∈ F n then V n i else univ
  have ho (n i) : IsOpen (U n i) := by
    unfold U
    split
    · exact (hv n i ‹_›).1
    exact isOpen_univ
  have hne (n i) : (U n i).Nonempty := by
    refine ⟨a n i, ?_⟩
    unfold U
    split
    · exact (hv n i ‹_›).2
    exact trivial
  obtain ⟨g, hg, K, hk, ht⟩ := diagonal h U ho hne
  choose f hf hu using ht
  have hm : ∀ᶠ n in atTop, f n ∈ univ.pi K :=
    Eventually.of_forall fun n i _ ↦ hf n i
  obtain ⟨x, -, hx⟩ := (isCompact_univ_pi hk).exists_mapClusterPt_of_frequently hm.frequently
  refine ⟨x, fun B hb ↦ hg.frequently ?_⟩
  refine (mapClusterPt_iff_frequently.mp hx _ hb).mono fun n hn ↦ ⟨f n, hn, hs _ ?_⟩
  intro i hi
  simpa only [U, ite_eq_left (show i ∈ F (g n) from hi)] using hu n i

/-- Countable powers preserve feeble compactness for spaces with compact neighbourhoods. -/
theorem power_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] (h : FeeblyCompactSpace X) :
    FeeblyCompactSpace (ℕ → X) :=
  pi_of_weaklyLocallyCompact fun _ ↦ h

end FeeblyCompactSpace

namespace CechCompleteSpace

/-- Complete covers in countably many factors give complete covers of the product. -/
theorem pi [h : ∀ i, CechCompleteSpace (A i)] : CechCompleteSpace (∀ i, A i) := by
  have : ∀ i, T35Space (A i) := fun i ↦ (h i).t35
  choose U hu hc using fun i ↦ (h i).covers
  let e := Nat.pairEquiv.symm
  let V (n : ℕ) (x : ∀ i, A i) :=
    (Function.eval (e n).1) ⁻¹' U (e n).1 (e n).2 (x (e n).1)
  refine ⟨inferInstance, V, fun n x ↦
    (continuous_apply _).continuousAt.preimage_mem_nhds (hu _ _ _), ?_⟩
  intro f hf
  choose a ha using hf
  have hp (b : ℕ × ℕ) : ∃ z, U b.1 b.2 z ∈ f.map (Function.eval b.1) := by
    obtain ⟨n, rfl⟩ := e.surjective b
    exact ⟨a n (e n).1, Ultrafilter.mem_map.mpr (ha n)⟩
  have hw (i j : ℕ) : ∃ z, U i j z ∈ f.map (Function.eval i) := hp (i, j)
  choose x hx using fun i ↦ hc i (f.map (Function.eval i)) (hw i)
  exact ⟨x, by rw [nhds_pi]; exact Filter.le_pi.mpr hx⟩

/-- A countable power is Čech complete exactly when the original space is. -/
theorem power_iff : CechCompleteSpace (ℕ → X) ↔ CechCompleteSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ pi (A := fun _ ↦ X)⟩
  have := h.t35
  let e : X → ℕ → X := fun x _ ↦ x
  have he : Continuous e := continuous_pi fun _ ↦ continuous_id
  have hi : IsEmbedding e := IsEmbedding.of_comp he (continuous_apply 0) IsEmbedding.id
  have : T2Space X := hi.t2Space
  have hr : range e = {x | e (x 0) = x} := by
    ext x
    exact ⟨by rintro ⟨x, rfl⟩; rfl, fun hx ↦ ⟨_, hx⟩⟩
  refine of_closedEmbedding ⟨hi, ?_⟩
  rw [hr]
  exact isClosed_eq (he.comp (continuous_apply 0)) continuous_id

end CechCompleteSpace
end TopologyByExample
