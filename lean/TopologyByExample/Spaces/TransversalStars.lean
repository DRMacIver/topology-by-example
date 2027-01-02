/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Blocks
public import TopologyByExample.Theorems.Transversal.Stars.Full
public import TopologyByExample.Theorems.AlphaFilterTraces
public import TopologyByExample.Theorems.ReznichenkoIndexed
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Spaces of stars and branches

The two topologies have the same compact sets. Removing the minimal
omitted words ending in zero gives a common k-cover witnessing that neither
space is k-Lindelöf. In the coarser topology the Fσ neighbourhood filters
give both countable fan tightness and the Reznichenko property. Choosing
singletons fails already on the stars at level one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.TransversalStars

open CoverGames

/-- The original space is countably infinite. -/
theorem cardinality : Cardinal.mk Point = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

namespace Coarse

/-- The antichain topology has the same countably infinite carrier. -/
theorem cardinality : Cardinal.mk Loose = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

/-- The Fσ topology gives a winning Markov strategy for finite selections
at every point. -/
theorem markov (x : Loose) : Games.FanMarkov .fin x := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Loose) := nonempty_equiv_of_countable
  exact Games.fanMarkov_fin_iff.mpr
    (sigmaCompact_neighbourhoodCodes_of_opens e.surjective (sigmaCompact_openCodes e) x)

/-- The coarser space has countable fan tightness. -/
theorem fanTightness : FanTightness .fin Loose := Games.fanTightness markov

/-- Choosing one edge from each star at the first level gives a single
test, which the apex can omit. -/
theorem not_strong : ¬FanTightness .one Loose := by
  let S (n : ℕ) : Set Loose := star [n]
  have hc (n) : apex ∈ closure (S n) := by
    apply mem_closure_iff.mpr
    intro U hu h
    by_contra hn
    exact infinite_star [n] (((open_original hu) h _ (generator_star [n])).subset
      fun x hx ↦ ⟨hx, fun hm ↦ hn ⟨x, hm, hx⟩⟩)
  intro h
  obtain ⟨B, hs, ho, ha⟩ := h.out apex S hc
  have ht : Test (⋃ n, B n) := by
    intro x y hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    obtain ⟨k, rfl⟩ := hs i hi
    obtain ⟨l, rfl⟩ := hs j hj
    refine ⟨List.cons_ne_nil _ _, fun hn ↦ ⟨?_, ?_⟩⟩
    · exact fun he ↦ hn (he.elim (fun ha ↦ ha.eq_of_length rfl)
        fun ha ↦ (ha.eq_of_length rfl).symm)
    intro he
    have hij : i = j := (List.cons.inj he).1
    subst j
    obtain ⟨z, hz⟩ := ho i
    rw [hz] at hi hj
    exact hn ((show _ = z from hi).trans (show _ = z from hj).symm)
  obtain ⟨x, hx, hm⟩ := mem_closure_iff.mp ha _ ht.open_compl ht.notMem
  exact hx hm

/-- Remove an initial segment of an enumeration and use every earlier
inning's response. The resulting blocks are point-finite and eventually
meet each neighbourhood. -/
theorem reznichenko : ReznichenkoSpace Loose := by
  apply ReznichenkoSpace.of_pointFinite
  intro A x hc hn
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Loose) := nonempty_equiv_of_countable
  obtain ⟨σ, hs, hw⟩ := Games.fanMarkov_iff.mp (markov x)
  let S n := A \ (e '' Iic n)
  have hS (n) : x ∈ closure (S n) := by
    have hf := ((finite_Iic n).image e).inter_of_right A
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨y, ⟨hy, hy'⟩, hm⟩ := mem_closure_iff.mp hc _ (hu.inter hf.isClosed.isOpen_compl)
      ⟨hx, fun h ↦ hn h.1⟩
    exact ⟨y, hy, hm, fun h ↦ hy' ⟨hm, h⟩⟩
  let B (n : ℕ) := ⋃ i ∈ Iic n, (σ i ⟨S n, hS n⟩ : Set Loose)
  have sub (n) : B n ⊆ S n := iUnion₂_subset fun i _ ↦ (hs i ⟨S n, hS n⟩).1
  refine ⟨B, fun n ↦ ⟨(finite_Iic n).biUnion fun _ _ ↦ Finset.finite_toSet _,
    (sub n).trans sdiff_subset⟩, ?_, ?_⟩
  · intro y
    obtain ⟨i, rfl⟩ := e.surjective y
    filter_upwards [eventually_ge_atTop i] with n hn using
      fun h ↦ (sub n h).2 (mem_image_of_mem e hn)
  intro U ho hx
  obtain ⟨i, hi⟩ := hw U (ho.mem_nhds hx)
  filter_upwards [eventually_ge_atTop i] with n hn
  obtain ⟨y, hy, hm⟩ := hi ⟨S n, hS n⟩
  exact ⟨y, mem_iUnion₂.mpr ⟨i, hn, hm⟩, hy⟩

end Coarse

private theorem compact_core {X : Type*} [TopologicalSpace X] {x : X}
    (ho : ∀ y ≠ x, IsOpen ({y} : Set X)) (K : Set X) :
    IsCompact K ↔ K.Finite ∨ x ∈ K ∧ Converges x K := by
  have fin {S : Set X} (hk : IsCompact S) (hn : x ∉ S) : S.Finite := by
    obtain ⟨t, ht⟩ := hk.elim_nhds_subcover' (fun y _ ↦ {y})
      fun y hy ↦ (ho y fun e ↦ hn (e ▸ hy)).mem_nhds rfl
    exact (t.finite_toSet.biUnion fun _ _ ↦ finite_singleton _).subset ht
  constructor
  · intro hk
    by_cases hx : x ∈ K
    · refine .inr ⟨hx, fun U hu ↦ ?_⟩
      obtain ⟨V, hv, hv', hxv⟩ := mem_nhds_iff.mp hu
      exact (fin (hk.diff hv') fun h ↦ h.2 hxv).subset (sdiff_subset_sdiff_right hv)
    exact .inl (fin hk hx)
  rintro (hf | ⟨hx, h⟩)
  · exact hf.isCompact
  have ht : Tendsto (Subtype.val : K → X) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((h U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  simpa only [Subtype.range_coe, insert_eq_of_mem hx] using ht.isCompact_insert_range_of_cofinite

/-- Compact sets are finite or contain the root and lie in a finite
union of generators. -/
theorem compact_iff (K : Set Point) : IsCompact K ↔ K.Finite ∨ root ∈ K ∧ Covered K := by
  rw [compact_core isolated, converges_iff]

/-- Passing to the coarser topology preserves and reflects compactness. -/
theorem Coarse.compact_iff (K : Set Loose) :
    IsCompact K ↔ IsCompact (show Set Point from K) := by
  rw [compact_core Coarse.isolated, Coarse.converges_iff]
  exact (compact_core TransversalStars.isolated (show Set Point from K)).symm

private def marked : Set Point := range fun v : Point ↦ 0 :: v

/-- The minimal marked words outside a given set. -/
private def cut (K : Set Point) : Set Point :=
  {x | x ∈ marked \ K ∧ ∀ y ∈ marked \ K, y <:+ x → y = x}

private theorem cut_test (K : Set Point) : Coarse.Test (cut K) := by
  intro x y hx hy
  obtain ⟨v, rfl⟩ := hx.1.1
  obtain ⟨w, rfl⟩ := hy.1.1
  refine ⟨List.cons_ne_nil _ _, fun hn ↦ ⟨?_, fun he ↦ hn (congrArg (List.cons 0) he)⟩⟩
  exact fun h ↦ hn (h.elim (hy.2 _ hx.1) fun hs ↦ (hx.2 _ hy.1 hs).symm)

private theorem cut_below {K : Set Point} {x : Point} (hx : x ∈ marked \ K) :
    ∃ y ∈ cut K, y <:+ x := by
  obtain ⟨y, ⟨hy, hs⟩, hm⟩ := exists_minimalFor_of_wellFoundedLT
    (fun y ↦ y ∈ marked \ K ∧ y <:+ x) List.length ⟨x, hx, List.suffix_refl _⟩
  exact ⟨y, ⟨hy, fun z hz hu ↦ hu.eq_of_length_le (hm ⟨hz, hu.trans hs⟩ hu.length_le)⟩, hs⟩

private theorem missing {K : Set Point} (hk : IsCompact K) (v : Point) :
    ∃ k : ℕ, 0 :: k :: v ∉ K := by
  by_contra! hall
  apply infinite_star v
  have hc : Converges root K := by
    rcases (compact_core isolated K).mp hk with hf | ⟨_, h⟩
    · exact fun _ _ ↦ hf.sdiff
    exact h
  refine (finite_level_stars hc (List.length v + 1)).subset ?_
  rintro _ ⟨k, rfl⟩
  exact ⟨rfl, _, ⟨0, rfl⟩, hall k⟩

/-- A single compact chain meets the cut of every member of a countable
family of compact sets. -/
private theorem diagonal (K : ℕ → Set Point) (hk : ∀ n, IsCompact (K n)) :
    ∃ A : Set Point, IsCompact A ∧ ∀ n, (A ∩ cut (K n)).Nonempty := by
  choose d hd using fun n ↦ missing (hk n)
  let s : ℕ → Point := Nat.rec root fun n v ↦ 0 :: d n v :: v
  have hs {i j : ℕ} (h : i ≤ j) : s i <:+ s j := by
    induction h with
    | refl => exact List.suffix_refl _
    | step _ ih => exact (ih.trans (List.suffix_cons _ _)).trans (List.suffix_cons _ _)
  let A : Set Point := {x | ∃ i, x <:+ s i}
  have hc : Chain A := by
    rintro x y ⟨i, hi⟩ ⟨j, hj⟩
    have hx := hi.trans (hs (le_max_left i j))
    have hy := hj.trans (hs (le_max_right i j))
    exact (le_total (List.length x) (List.length y)).imp
      (List.suffix_of_suffix_length_le hx hy) (List.suffix_of_suffix_length_le hy hx)
  refine ⟨A, (compact_core isolated A).mpr (.inr ⟨⟨0, List.suffix_refl _⟩,
    Generator.converges (.inl hc)⟩), fun n ↦ ?_⟩
  obtain ⟨y, hy, hys⟩ := cut_below (show s (n+1) ∈ marked \ K n from
    ⟨⟨_, rfl⟩, hd n (s n)⟩)
  exact ⟨y, ⟨n+1, hys⟩, hy⟩

private theorem no_subcover {X : Type} [TopologicalSpace X] (e : Point ≃ X)
    (ho : ∀ T, Coarse.Test T → IsOpen (e '' T)ᶜ)
    (hk : ∀ K, IsCompact (e '' K) ↔ IsCompact K) :
    ¬CountableSubcover .compact X := by
  intro h
  let V (K : Set Point) := (e '' cut K)ᶜ
  let U := V '' {K | IsCompact K}
  have hu : Legal .compact U := by
    refine ⟨⟨_, ∅, isCompact_empty, rfl⟩, ?_, ?_, ?_⟩
    · rintro _ ⟨K, _, rfl⟩
      exact ho _ (cut_test K)
    · rintro _ ⟨K, hK, he⟩
      obtain ⟨k, hmiss⟩ := missing hK root
      obtain ⟨y, hy, -⟩ := cut_below (show 0 :: k :: root ∈ marked \ K from ⟨⟨_, rfl⟩, hmiss⟩)
      exact (show e y ∈ V K from he.symm ▸ mem_univ _) (mem_image_of_mem e hy)
    intro A ha
    have hc : IsCompact (e ⁻¹' A) := (hk _).mp (by rwa [image_preimage_eq _ e.surjective])
    refine ⟨_, ⟨_, hc, rfl⟩, ?_⟩
    rintro _ ha' ⟨y, hy, rfl⟩
    exact hy.1.2 ha'
  obtain ⟨W, hw, hct, hcov⟩ := h.out U hu
  obtain ⟨w, hw', _⟩ := hcov _ isCompact_empty
  have : Nonempty W := ⟨⟨w, hw'⟩⟩
  have : Countable W := hct
  obtain ⟨u, hsurj⟩ := exists_surjective_nat W
  choose K hK he using fun n ↦ hw (u n).property
  obtain ⟨A, ha, had⟩ := diagonal K hK
  obtain ⟨v, hv, hs⟩ := hcov _ ((hk A).mpr ha)
  obtain ⟨n, hn⟩ := hsurj ⟨v, hv⟩
  obtain ⟨y, hy, hm⟩ := had n
  have hsub : e '' A ⊆ V (K n) := by rw [he, hn]; exact hs
  exact hsub (mem_image_of_mem e hy) (mem_image_of_mem e hm)

/-- The open complements of the cuts form a k-cover with no countable
k-subcover in the original space. -/
theorem not_kLindelof : ¬CountableSubcover .compact Point := by
  apply no_subcover (Equiv.refl Point)
  · intro T ht
    rw [show Equiv.refl Point '' T = T from image_id _]
    exact Coarse.open_original ht.open_compl
  intro K
  rw [show Equiv.refl Point '' K = K from image_id _]

/-- The same k-cover works in the coarser space. -/
theorem Coarse.not_kLindelof : ¬CountableSubcover .compact Coarse.Loose := by
  apply no_subcover Coarse.shift
  · intro T ht
    rw [show Coarse.shift '' T = (show Set Coarse.Loose from T) from image_id _]
    exact ht.open_compl
  intro K
  rw [show Coarse.shift '' K = (show Set Coarse.Loose from K) from image_id _]
  exact Coarse.compact_iff _

end TopologyByExample.Alpha.TransversalStars
