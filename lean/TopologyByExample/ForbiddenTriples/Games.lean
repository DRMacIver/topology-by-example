/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.General.Bundle13
import TopologyByExample.Theorems.General.Bundle15
import TopologyByExample.Theorems.Compactness.Bundle03
import TopologyByExample.Theorems.Compactness

/-!
# Cover games and neighbourhood assignments

The compact and finite tests on a cover can be related using countable
networks, cofinal compacta, and the coincidence of the two tests on
anticompact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames CompactTests

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A countable cofinal family of targets gives one move per target. -/
private theorem markov_of_cofinal {k : Kind} (K : ℕ → Set X)
    (hk : ∀ n, k.target (K n)) (hc : ∀ s : Set X, k.target s → ∃ n, s ⊆ K n) :
    Wins k .one .current X := by
  classical
  choose! f hf hsub using fun n U (h : Legal k U) ↦ h.2.2.2 (K n) (hk n)
  refine ⟨fun U n ↦ {f n (U n)}, fun U V n h ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · simp only [h n rfl]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf n _ (hu n)), _, rfl⟩
  · intro s hs
    obtain ⟨n, hn⟩ := hc s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn.trans (hsub n _ (hu n))⟩

/-- Hemicompactness supplies a Markov strategy in the k-Rothberger game. -/
theorem k1_1 (hc : Hemicompact X) (h : ¬ Wins .compact .one .current X) : False := by
  obtain ⟨K, hk, hcov⟩ := hc.out
  exact h (markov_of_cofinal X K hk hcov)

/-- If a set fits in no compactum, opens missing part of it form a k-cover. -/
private theorem escaping_cover (s : Set X) (hs : ¬ ∃ K, IsCompact K ∧ s ⊆ K) :
    Legal .compact {U : Set X | IsOpen U ∧ ¬ s ⊆ U} := by
  have h (K : Set X) (hk : IsCompact K) : ∃ U, (IsOpen U ∧ ¬ s ⊆ U) ∧ K ⊆ U := by
    by_contra! hn
    apply hs
    refine ⟨K ∪ s, isCompact_of_finite_subcover fun {ι} U ho hcov ↦ ?_, subset_union_right⟩
    obtain ⟨F, hF⟩ := hk.elim_finite_subcover U ho (subset_union_left.trans hcov)
    refine ⟨F, union_subset hF ?_⟩
    by_contra hm
    exact hn _ ⟨isOpen_biUnion fun i _ ↦ ho i, hm⟩ hF
  obtain ⟨U, hu, _⟩ := h ∅ isCompact_empty
  exact ⟨⟨U, hu⟩, fun _ hv ↦ hv.1, fun _ hv ↦ hv.2 (subset_univ _), h⟩

/-- A Markov k-Rothberger strategy supplies countably many cofinal compacta. -/
theorem k1_2 (h : Wins .compact .one .current X) (hn : ¬ Hemicompact X) : False := by
  obtain ⟨F, hg, hw⟩ := h.out
  let S (n : ℕ) := {x : X | ∀ U, Legal .compact U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have bound (n : ℕ) : ∃ K, IsCompact K ∧ S n ⊆ K := by
    by_contra hb
    have hu := escaping_cover X _ hb
    obtain ⟨hsub, v, hv⟩ := (hw (fun _ ↦ _) fun _ ↦ hu).1 n
    refine (hsub (hv.symm ▸ mem_singleton v)).2 fun x hx ↦ ?_
    simpa only [hv, sUnion_singleton] using hx _ hu
  choose K hk hsub using bound
  apply hn
  refine ⟨K, hk, fun A ha ↦ ?_⟩
  by_contra! hm
  have miss (n : ℕ) : ∃ U, Legal .compact U ∧ ¬ A ⊆ ⋃₀ F (fun _ ↦ U) n := by
    by_contra! hf
    exact hm n (fun x hx ↦ hsub n fun U hu ↦ hf U hu hx)
  choose U hu hmiss using miss
  obtain ⟨v, hv, ha'⟩ := (hw _ hu).2 _ ha
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  rw [hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi] at hn
  exact hmiss n (ha'.trans (subset_sUnion_of_mem hn))

/-- Finite unions of members of an open cover swallow all compact sets. -/
private theorem lindelof_of_subcover {k : Kind} (h : CountableSubcover k X)
    (hsmall : ∀ K : Set X, k.target K → IsCompact K)
    (hsingle : ∀ x : X, k.target {x}) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  let V : Set (Set X) := {v | ∃ F : Finset ι, (⋃ i ∈ F, U i) = v}
  by_cases hv : univ ∈ V
  · obtain ⟨F, hF⟩ := hv
    exact ⟨F, F.countable_toSet, hF.ge⟩
  have hl : Legal k V := by
    refine ⟨⟨_, ∅, rfl⟩, ?_, fun _ ↦ hv, ?_⟩
    · rintro _ ⟨F, rfl⟩
      exact isOpen_biUnion fun i _ ↦ ho i
    · intro s hs
      obtain ⟨F, hF⟩ := (hsmall s hs).elim_finite_subcover U ho ((subset_univ s).trans hc)
      exact ⟨_, ⟨F, rfl⟩, hF⟩
  obtain ⟨W, hW, hw, hcov⟩ := h.out V hl
  choose! F hF using fun v (h : v ∈ W) ↦ hW h
  refine ⟨⋃ v ∈ W, (F v : Set ι), hw.biUnion (fun v _ ↦ (F v).countable_toSet), ?_⟩
  intro x _
  obtain ⟨v, hv, hx⟩ := hcov _ (hsingle x)
  have hx' := hx (mem_singleton _)
  rw [← hF v hv] at hx'
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx'
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨v, hv, hi⟩, hxi⟩

/-- Every k-Lindelöf space is Lindelöf. -/
theorem k2_1 (h : CountableSubcover .compact X) (hn : ¬ LindelofSpace X) : False :=
  hn (lindelof_of_subcover X h (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton))

/-- Every ω-Lindelöf space is Lindelöf. -/
theorem k2_2 (h : CountableSubcover .omega X) (hn : ¬ LindelofSpace X) : False :=
  hn (lindelof_of_subcover X h (fun _ hs ↦ Set.Finite.isCompact hs) finite_singleton)

/-- A countable space admits ω-Rothberger selections. -/
theorem k3_1 (h : Countable X) (hn : ¬ Wins .omega .one .sequence X) : False := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset X)
  apply hn
  apply Wins.selection
  apply Wins.strategic
  refine markov_of_cofinal X (fun n ↦ (f n : Set X)) (fun n ↦ (f n).finite_toSet) ?_
  intro s hs
  change s.Finite at hs
  obtain ⟨n, he⟩ := hf hs.toFinset
  exact ⟨n, by rw [he, Set.Finite.coe_toFinset]⟩

/-- The countable pseudobase supplied by a countable base thins any k-cover. -/
theorem k4_1 (h : SecondCountableTopology X) (hn : ¬ CountableSubcover .compact X) : False := by
  classical
  have := CountableKNetwork.of_secondCountable (X := X)
  obtain ⟨N, hc, hN⟩ := CountableKNetwork.pseudobase (X := X)
  apply hn
  constructor
  intro U hU
  let B := {v ∈ N | ∃ u ∈ U, v ⊆ u}
  choose! f hf hs using fun v (hv : v ∈ B) ↦ hv.2
  refine ⟨f '' B, image_subset_iff.mpr hf, (hc.mono (sep_subset _ _)).image f, ?_⟩
  intro K hk
  obtain ⟨u, hu, hKu⟩ := hU.2.2.2 K hk
  obtain ⟨v, hv, hKv, hvu⟩ := hN K hk u (hU.2.1 u hu) hKu
  have hb : v ∈ B := ⟨hv, u, hu, hvu⟩
  exact ⟨_, mem_image_of_mem _ hb, hKv.trans (hs _ hb)⟩

/-- A closed discrete kernel is countable in a space of countable extent. -/
theorem k5_1 (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hd : VanDouwenDSpace X) (hn : ¬ LindelofSpace X) : False := by
  apply hn
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  choose f hf using fun x : X ↦ mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨D, hcl, hdisc, hcov⟩ := hd (fun x ↦ U (f x)) fun x ↦ ⟨hf x, ho _⟩
  refine ⟨f '' D, (countableExtent_iff.mp h D hcl hdisc).image _, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hcov.ge hx)
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hd, hxd⟩

/-- Every point in a D-space specializes to some closed point. -/
private theorem closed_specialization (hd : VanDouwenDSpace X) (x : X) :
    ∃ y : X, IsClosed ({y} : Set X) ∧ y ∈ closure ({x} : Set X) := by
  classical
  let C := closure ({x} : Set X)
  let N (y : X) := if y ∈ C then (univ : Set X) else Cᶜ
  have hN (y : X) : y ∈ N y ∧ IsOpen (N y) := by
    by_cases h : y ∈ C
    · rw [show N y = univ from ite_eq_left h]
      exact ⟨trivial, isOpen_univ⟩
    · rw [show N y = Cᶜ from ite_eq_right h]
      exact ⟨h, isClosed_closure.isOpen_compl⟩
  obtain ⟨D, hc, hd', he⟩ := hd N hN
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (he.ge (mem_univ x))
  refine ⟨y, isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hy) hd' hc, ?_⟩
  by_contra hn
  rw [show N y = Cᶜ from ite_eq_right hn] at hxy
  exact hxy (subset_closure (mem_singleton x))

/-- A D-space with symmetric specialization is T₁. -/
theorem k12_1 (h : R0Space X) (hd : VanDouwenDSpace X) (hn : ¬ T1Space X) : False := by
  apply hn
  constructor
  intro x
  obtain ⟨y, hy, hxy⟩ := closed_specialization X hd x
  have hx := specializes_iff_mem_closure.mp (specializes_iff_mem_closure.mpr hxy).symm
  rw [hy.closure_eq, mem_singleton_iff] at hx
  exact hx.symm ▸ hy

/-- A homogeneous D-space is T₁. -/
theorem k12_2 (h : HomogeneousSpace X) (hd : VanDouwenDSpace X)
    (hn : ¬ T1Space X) : False := by
  apply hn
  constructor
  intro x
  obtain ⟨y, hy, _⟩ := closed_specialization X hd x
  obtain ⟨e, he⟩ := h.out y x
  simpa only [image_singleton, he] using e.isClosedMap _ hy

/-- Nonempty D-spaces contain a closed point. -/
theorem k12_3 (hd : VanDouwenDSpace X) (h : ¬ IsEmpty X) (hn : ¬ HasClosedPoint X) : False := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  obtain ⟨y, hy, _⟩ := closed_specialization X hd x
  exact hn ⟨y, hy⟩

/-- In a discrete space the whole space is a kernel. -/
theorem k12_4 (h : DiscreteTopology X) (hn : ¬ VanDouwenDSpace X) : False := by
  apply hn
  intro N hN
  exact ⟨univ, isClosed_univ, IsDiscrete.univ,
    eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨x, trivial, (hN x).1⟩⟩

/-- On an anticompact space finite and compact tests on covers coincide. -/
private theorem anticompact_games (ha : AnticompactSpace X) (r : Size) (m : Memory) :
    Wins .omega r m X ↔ Wins .compact r m X := by
  have hc (U : Set (Set X)) : Covers .omega U ↔ Covers .compact U :=
    ⟨fun h s hs ↦ h s (ha.finite_of_isCompact s hs),
     fun h s hs ↦ h s (Set.Finite.isCompact hs)⟩
  have hl (U : Set (Set X)) : Legal .omega U ↔ Legal .compact U := by
    simp [Legal, hc]
  constructor
  · rintro ⟨F, hg, hw⟩
    refine ⟨F, hg, fun U hu ↦ ?_⟩
    obtain ⟨hs, hw⟩ := hw U (fun i ↦ (hl _).mpr (hu i))
    exact ⟨hs, (hc _).mp hw⟩
  · rintro ⟨F, hg, hw⟩
    refine ⟨F, hg, fun U hu ↦ ?_⟩
    obtain ⟨hs, hw⟩ := hw U (fun i ↦ (hl _).mp (hu i))
    exact ⟨hs, (hc _).mpr hw⟩

/-- The ω-Menger selection property implies k-Menger on an anticompact space. -/
theorem k13_1 (ha : AnticompactSpace X) (h : Wins .omega .fin .sequence X)
    (hn : ¬ Wins .compact .fin .sequence X) : False :=
  hn ((anticompact_games X ha _ _).mp h)

/-- The ω-Rothberger selection property implies k-Rothberger on an anticompact space. -/
theorem k13_2 (ha : AnticompactSpace X) (h : Wins .omega .one .sequence X)
    (hn : ¬ Wins .compact .one .sequence X) : False :=
  hn ((anticompact_games X ha _ _).mp h)

/-- The k-Rothberger selection property implies ω-Rothberger on an anticompact space. -/
theorem k13_3 (ha : AnticompactSpace X) (h : Wins .compact .one .sequence X)
    (hn : ¬ Wins .omega .one .sequence X) : False :=
  hn ((anticompact_games X ha _ _).mpr h)

open SelectionPrinciples in
/-- Rothberger selection follows by passing to block covers of finite sets. -/
theorem k13_4 (h : Wins .omega .one .sequence X) (hn : ¬ Wins .point .one .sequence X) :
    False := by
  classical
  apply hn
  apply CoverGames.of_choices
  intro U hu
  by_cases he : ∃ n, univ ∈ U n
  · obtain ⟨n, hmem⟩ := he
    choose f hf using fun i ↦ (hu i).1
    refine ⟨fun i ↦ if i = n then univ else f i, fun i ↦ ?_, fun x ↦ ⟨n, by simp⟩⟩
    dsimp only
    split
    · subst i
      exact hmem
    · exact hf i
  have hU (n : ℕ) : IsOpenCover (U n) :=
    ⟨⟨(hu n).1, fun x ↦ CoverGames.pick x _ (hu n), fun hv ↦ he ⟨n, hv⟩⟩, (hu n).2.1⟩
  suffices hs : SOne (omegaCovers X) (omegaCovers X) by
    obtain ⟨V, hv, hc⟩ := rothberger_of_sOne_omega_omega hs U hU
    refine ⟨V, hv, fun x ↦ ?_⟩
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := hc.covers x
    exact ⟨i, hx⟩
  intro W hW
  have hl (n : ℕ) : Legal .omega (W n) := by
    refine ⟨(hW n).1.nonempty, (hW n).1.isOpen, fun _ ↦ (hW n).1.not_univ, ?_⟩
    intro s hs
    change s.Finite at hs
    simpa using (hW n).2.finite_subset hs.toFinset
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw W hl
  choose f hf using fun n ↦ (hs n).2
  have hmem (i : ℕ) : f i ∈ W i := (hs i).1 ((hf i).symm ▸ mem_singleton _)
  refine ⟨f, hmem, ?_⟩
  apply CoverGames.legal_omega
  refine ⟨range_nonempty _, forall_mem_range.mpr fun i ↦ (hW i).1.isOpen _ (hmem i), ?_, ?_⟩
  · rintro _ ⟨i, hi⟩
    exact (hW i).1.not_univ (hi ▸ hmem i)
  · intro s hfin
    obtain ⟨v, hv, hs⟩ := hc s hfin
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    rw [hf n, mem_singleton_iff] at hn
    exact ⟨v, ⟨n, hn.symm⟩, hs⟩

end TopologyByExample.ForbiddenTriples
