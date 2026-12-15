/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.StrategicSelectionGames

/-!
# Regular strategically Menger spaces in which closed sets are `Gδ` are σ-compact

For a winning strategy `σ` of the second player in the Menger game, and a history `s`, the set
`K_s` of points lying in the closure of the response `σ(s, U)` for every open cover `U` is closed,
and compact in a regular space. If closed sets are `Gδ` and the space is Lindelöf, countably many
covers `U` already suffice to show that a point outside `K_s` is missed by a response. Following
these covers along a countable tree of histories shows that the compact sets `K_s` cover the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X]

/-- The points covered by the response to the cover `U` at turn `n` after the history `p`. -/
def resp (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ)
    (U : Set (Set X)) : Set X :=
  ⋃₀ F (extend p n U) n

/-- The points in the closure of the response to every cover. -/
def kset (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) : Set X :=
  ⋂ U : {U : Set (Set X) // CoverGames.Legal .point U}, closure (resp F p n U.val)

theorem isClosed_kset (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) :
    IsClosed (kset F p n) :=
  isClosed_iInter fun _ ↦ isClosed_closure

theorem extend_legal {p : ℕ → Set (Set X)} {n : ℕ} {U : Set (Set X)}
    (hp : ∀ i < n, CoverGames.Legal .point (p i)) (hU : CoverGames.Legal .point U) (i : ℕ) :
    CoverGames.Legal .point (extend p n U i) := by
  by_cases hi : i < n
  · rw [extend_of_lt hi]
    exact hp i hi
  · rw [extend_of_le (not_lt.mp hi)]
    exact hU

theorem legal_range {O : X → Set X} (hne : Nonempty X) (hO : ∀ x, IsOpen (O x))
    (hx : ∀ x, x ∈ O x) : CoverGames.Legal .point (range O) := by
  refine ⟨⟨_, ⟨hne.some, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hO x
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, ⟨x, rfl⟩, singleton_subset_iff.mpr (hx x)⟩

theorem exists_open_closure_subset [RegularSpace X] {x : X} {W : Set X} (hW : IsOpen W)
    (hx : x ∈ W) : ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ closure O ⊆ W := by
  obtain ⟨s, hs, hsc, hsW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    (closure_minimal interior_subset hsc).trans hsW⟩

/-- The set `K_s` is compact in a regular space. -/
theorem isCompact_kset [RegularSpace X] (hne : Nonempty X)
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hw : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ (F U n).Finite))
    {p : ℕ → Set (Set X)} {n : ℕ} (hp : ∀ i < n, CoverGames.Legal .point (p i)) :
    IsCompact (kset F p n) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
  by_cases hk : (kset F p n) = ∅
  · exact ⟨∅, by simp [hk]⟩
  obtain ⟨x0, hx0⟩ := Set.ne_empty_iff_nonempty.mp hk
  obtain ⟨i0, -⟩ := mem_iUnion.mp (hcov hx0)
  have hex : ∀ x : X, ∃ (i : ι) (O : Set X), IsOpen O ∧ x ∈ O ∧
      (x ∈ kset F p n → closure O ⊆ W i) ∧ (x ∉ kset F p n → closure O ⊆ (kset F p n)ᶜ) := by
    intro x
    by_cases hx : x ∈ kset F p n
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      obtain ⟨O, hO, hxO, hOW⟩ := exists_open_closure_subset (hWo i) hi
      exact ⟨i, O, hO, hxO, fun _ ↦ hOW, fun h ↦ (h hx).elim⟩
    · obtain ⟨O, hO, hxO, hOW⟩ := exists_open_closure_subset (isClosed_kset F p n).isOpen_compl hx
      exact ⟨i0, O, hO, hxO, fun h ↦ (hx h).elim, fun _ ↦ hOW⟩
  choose ii O hOo hxO hO1 hO2 using hex
  have hL : CoverGames.Legal .point (range O) := legal_range hne hOo hxO
  obtain ⟨hs, -⟩ : (∀ n, _) ∧ True :=
    ⟨hw (extend p n (range O)) (extend_legal hp hL), trivial⟩
  have hFsub : F (extend p n (range O)) n ⊆ range O := by
    simpa [extend_of_le le_rfl] using (hs n).1
  have hFfin := (hs n).2
  have hK : kset F p n ⊆ closure (resp F p n (range O)) :=
    iInter_subset (fun U : {U : Set (Set X) // CoverGames.Legal .point U} ↦
      closure (resp F p n U.val)) ⟨range O, hL⟩
  choose! y hy using fun w (hw : w ∈ F (extend p n (range O)) n) ↦ hFsub hw
  have hT : (y '' F (extend p n (range O)) n).Finite := hFfin.image y
  refine ⟨hT.toFinset.image ii, fun z hz ↦ ?_⟩
  have hz' := hK hz
  rw [resp, hFfin.closure_sUnion] at hz'
  obtain ⟨w, hwF, hzw⟩ := mem_iUnion₂.mp hz'
  have hyw : O (y w) = w := hy w hwF
  by_cases hyk : y w ∈ kset F p n
  · refine mem_iUnion₂.mpr ⟨ii (y w), Finset.mem_image_of_mem _
      (hT.mem_toFinset.mpr (mem_image_of_mem _ hwF)), ?_⟩
    exact hO1 (y w) hyk (by rw [hyw]; exact hzw)
  · exact absurd hz (hO2 (y w) hyk (by rw [hyw]; exact hzw))

/-- Countably many covers suffice to see that a point is not in `K_s`. -/
theorem exists_countable_covers [GDeltaSpace X] [LindelofSpace X]
    (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) :
    ∃ e : ℕ → Set (Set X), (∀ k, CoverGames.Legal .point (e k)) ∧
      (kset F p n)ᶜ ⊆ ⋃ k, (closure (resp F p n (e k)))ᶜ := by
  classical
  have hL1 : CoverGames.Legal .point ({univ} : Set (Set X)) := by
    refine ⟨⟨_, rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ rfl
      exact isOpen_univ
    · intro s _
      exact ⟨univ, rfl, subset_univ _⟩
  have : Nonempty {U : Set (Set X) // CoverGames.Legal .point U} := ⟨⟨_, hL1⟩⟩
  obtain ⟨G, hGo, hG⟩ := (GDeltaSpace.out (isClosed_kset F p n)).eq_iInter_nat
  have hLind : IsLindelof (kset F p n)ᶜ := by
    have : (kset F p n)ᶜ = ⋃ k, (G k)ᶜ := by rw [hG, compl_iInter]
    rw [this]
    exact isLindelof_iUnion fun k ↦ (hGo k).isClosed_compl.isLindelof
  obtain ⟨r, hr, hcov⟩ := hLind.elim_countable_subcover
    (fun U : {U : Set (Set X) // CoverGames.Legal .point U} ↦ (closure (resp F p n U.val))ᶜ)
    (fun U ↦ isClosed_closure.isOpen_compl) (by
      intro x hx
      simp only [mem_compl_iff, kset, mem_iInter, not_forall] at hx
      obtain ⟨U, hU⟩ := hx
      exact mem_iUnion.mpr ⟨U, hU⟩)
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.mp hr
  refine ⟨fun k ↦ (f k).val, fun k ↦ (f k).property, fun x hx ↦ ?_⟩
  obtain ⟨U, hUr, hxU⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨k, rfl⟩ := hf hUr
  exact mem_iUnion.mpr ⟨k, hxU⟩

theorem node_legal {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    (hc : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) → CoverGames.Legal .point (c p n k)) :
    ∀ (s : List ℕ) (i : ℕ), i < s.length → CoverGames.Legal .point (node c s i) := by
  intro s
  induction s with
  | nil => intro i hi; simp at hi
  | cons k s ih =>
    intro i hi
    by_cases his : i < s.length
    · rw [node_cons_of_lt his]
      exact ih i his
    · have : i = s.length := by simp at hi; omega
      subst this
      rw [node_cons_self]
      exact hc _ _ _ ih

/-- **Telgársky's theorem.** A regular, strategically Menger space in which every closed set is a
`Gδ` is σ-compact. -/
theorem sigmaCompact_of_strategicallyMenger [RegularSpace X] [GDeltaSpace X]
    (h : CoverGames.Wins .point .fin .history X) : SigmaCompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  have : LindelofSpace X := CoverGames.menger_lindelof h.selection
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  have hw' : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ (F U n).Finite) := fun U hU ↦ (hw U hU).1
  choose es hel hspec using exists_countable_covers F
  have hel' : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) →
      CoverGames.Legal .point (es p n k) := fun p n k _ ↦ hel p n k
  have hcomp : ∀ s : List ℕ, IsCompact (kset F (node es s) s.length) := fun s ↦
    isCompact_kset hX hw' (node_legal hel' s)
  refine isSigmaCompact_univ_iff.mp ?_
  have hcover : (univ : Set X) = ⋃ s : List ℕ, kset F (node es s) s.length := by
    refine eq_univ_of_forall (fun x ↦ ?_) |>.symm
    by_contra hx
    simp only [mem_iUnion, not_exists] at hx
    have hk : ∀ s : List ℕ,
        ∃ k, x ∉ closure (resp F (node es s) s.length (es (node es s) s.length k)) := by
      intro s
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hspec (node es s) s.length (hx s))
      exact ⟨k, hk⟩
    choose g hg using hk
    have hlegal : ∀ n, CoverGames.Legal .point (play es g n) := play_legal g hel'
    obtain ⟨-, hcov⟩ := hw (play es g) hlegal
    obtain ⟨u, hu, hxu⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [response_play hF', play_def (c := es) (g := g) (n := n)] at hn
    have := hg (path g n)
    rw [length_path] at this
    exact this (subset_closure ⟨u, hn, hxu rfl⟩)
  rw [hcover]
  exact isSigmaCompact_iUnion_of_isCompact _ hcomp

end TopologyByExample.SatE
