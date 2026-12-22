/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.FilteredCoincidences
import all TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.SparseTwin051
import TopologyByExample.Theorems.CoherentPaths
import Mathlib.Tactic.TypeStar

/-!
# Simultaneous neighbourhood games in well-filtered spaces

In an irreducible closed set of a W-space one can play neighbourhood games
at two prescribed points and at every point played so far. The resulting
sequence converges to each such point. Its tails are compact, as in the
first-countable argument of `FirstCountableWellFilteredSober`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X]

/-- In an irreducible set of a W-space, two given points can be approached
by a sequence in the set which also converges to every one of its terms. -/
theorem simultaneous_limits [WSpace X] {F : Set X} (hF : IsIrreducible F)
    {a b : X} (ha : a ∈ F) (hb : b ∈ F) :
    ∃ s : ℕ → X, (∀ n, s n ∈ F) ∧ Tendsto s atTop (𝓝 a) ∧
      Tendsto s atTop (𝓝 b) ∧ ∀ j, Tendsto s atTop (𝓝 (s j)) := by
  choose U hn hw using WSpace.out (X := X)
  let V (x : X) (n : ℕ) (t : Fin n → X) := interior (U x n t)
  let W (n : ℕ) (t : Fin n → X) (j : Fin n) :=
    V (t j) n fun i ↦ if i.val ≤ j.val then t j else t i
  let L (n : ℕ) (t : Fin n → X) := V a n t :: V b n t :: List.ofFn (W n t)
  have hV {x : X} (hx : x ∈ F) (n : ℕ) (t) :
      IsOpen (V x n t) ∧ (F ∩ V x n t).Nonempty :=
    ⟨isOpen_interior, x, hx, mem_interior_iff_mem_nhds.mpr (hn x n t)⟩
  let A (n : ℕ) (t : Fin n → F) := {x : F | ∀ u ∈ L n (Subtype.val ∘ t), x.val ∈ u}
  have hA (n) (t) : (A n t).Nonempty := by
    suffices (F ∩ {x | ∀ u ∈ L n (Subtype.val ∘ t), x ∈ u}).Nonempty by
      obtain ⟨x, hx, h⟩ := this
      exact ⟨⟨x, hx⟩, h⟩
    refine (FirstCountableWellFilteredSober.preirreducible_inter_list
      hF.isPreirreducible hF.nonempty _ ?_).2
    intro u hu
    simp only [L, List.mem_cons, List.mem_ofFn] at hu
    rcases hu with rfl | rfl | ⟨j, rfl⟩
    · exact hV ha _ _
    · exact hV hb _ _
    exact hV (t j).property _ _
  obtain ⟨f, hf⟩ := play A hA
  let s := Subtype.val ∘ f
  have hs (n : ℕ) : ∀ u ∈ L n (past s n), s n ∈ u := hf n
  refine ⟨s, fun n ↦ (f n).property, hw a _ (fun n ↦ interior_subset
    (hs n _ List.mem_cons_self)), hw b _ (fun n ↦ interior_subset
    (hs n _ (List.mem_cons_of_mem _ List.mem_cons_self))), fun j ↦ ?_⟩
  let g (i : ℕ) := if i ≤ j then s j else s i
  have hg : Tendsto g atTop (𝓝 (s j)) := by
    apply hw
    intro n
    by_cases h : n ≤ j
    · rw [show g n = s j from ite_eq_left h]
      exact mem_of_mem_nhds (hn (s j) n (past g n))
    have hm : W n (past s n) ⟨j, lt_of_not_ge h⟩ ∈ L n (past s n) :=
      List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_ofFn.mpr (mem_range_self _)))
    rw [show g n = s n from ite_eq_right h]
    exact interior_subset (hs n _ hm)
  exact hg.congr' ((eventually_gt_atTop j).mono fun _ h ↦ ite_eq_right h.not_ge)

variable [WellFilteredSpace X]

private theorem meet_closed {F : Set X} (hc : IsClosed F) {ι : Type*} [Nonempty ι]
    (K : ι → Set X) (hd : Directed (· ⊇ ·) K) (hk : ∀ i, IsCompact (K i))
    (hs : ∀ i, IsSaturated (K i)) (hm : ∀ i, (K i ∩ F).Nonempty) :
    ∃ z ∈ F, ∀ i, z ∈ K i := by
  by_contra! hn
  obtain ⟨_, ⟨i, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    (range K) (range_nonempty K) (directedOn_range.mpr hd)
    (by rintro _ ⟨i, rfl⟩; exact ⟨hk i, hs i⟩) Fᶜ hc.isOpen_compl fun z hz hzF ↦ by
      obtain ⟨i, hi⟩ := hn z hzF
      exact hi (hz _ (mem_range_self i))
  obtain ⟨x, hx, hxF⟩ := hm i
  exact h hx hxF

variable [WSpace X]

private theorem directed {F : Set X} (hF : IsIrreducible F) (hc : IsClosed F)
    (a b : F) : ∃ p ∈ F, SpecLE a.val p ∧ SpecLE b.val p := by
  obtain ⟨s, hs, ha, hb, hlim⟩ := simultaneous_limits hF a.property b.property
  let T (n : ℕ) := s '' Ici n
  let K (n : ℕ) := saturation (T n)
  have hm : Antitone K := fun _ _ h _ hz V hv ↦
    hz V ⟨hv.1, (image_mono (Ici_subset_Ici.mpr h)).trans hv.2⟩
  have hk (n) : IsCompact (K n) := by
    apply IsCompact.saturation
    have ht : Tendsto (fun i ↦ s (n + i)) atTop (𝓝 (s n)) :=
      (hlim n).comp (tendsto_atTop_mono (fun i ↦ Nat.le_add_left i n) tendsto_id)
    have h := ht.isCompact_insert_range
    rw [insert_eq_of_mem (mem_range.mpr ⟨0, by simp⟩)] at h
    have he : T n = range fun i ↦ s (n + i) := by
      ext y
      constructor
      · rintro ⟨i, hi, rfl⟩
        exact ⟨i - n, congrArg s (Nat.add_sub_cancel' hi)⟩
      rintro ⟨i, rfl⟩
      exact ⟨_, Nat.le_add_right n i, rfl⟩
    exact he.symm ▸ h
  obtain ⟨p, hp, hpk⟩ := meet_closed hc K hm.directed_ge hk
    (fun n ↦ isSaturated_saturation _) fun n ↦
    ⟨s n, subset_saturation _ (mem_image_of_mem s (mem_Ici.mpr le_rfl)), hs n⟩
  have key {x} (ht : Tendsto s atTop (𝓝 x)) : SpecLE x p := by
    apply specLE_iff_forall_isOpen.mpr
    intro U hu hx
    obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually (hu.eventually_mem hx))
    exact hpk n _ ⟨hu, image_subset_iff.mpr fun _ h ↦ hn _ h⟩
  exact ⟨p, hp, key ha, key hb⟩

/-- A well-filtered W-space is quasi-sober. -/
theorem quasiSober : QuasiSober X := by
  refine ⟨fun {F} hF hc ↦ ?_⟩
  have := hF.nonempty.to_subtype
  let K (x : F) := saturation ({x.val} : Set X)
  have hd : Directed (· ⊇ ·) K := by
    intro a b
    obtain ⟨p, hp, ha, hb⟩ := directed hF hc a b
    refine ⟨⟨p, hp⟩, ?_, ?_⟩ <;> intro z hz <;>
      simp only [K, saturation_singleton_eq, mem_ofPred_eq] at hz ⊢
    · exact ha.trans hz
    exact hb.trans hz
  obtain ⟨z, hz, hu⟩ := meet_closed hc K hd (fun _ ↦ isCompact_saturation_singleton _)
    (fun _ ↦ isSaturated_saturation _) fun x ↦ ⟨x.val, mem_saturation_singleton _, x.property⟩
  refine ⟨z, subset_antisymm (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr hz))
    fun x hx ↦ ?_⟩
  simpa only [K, saturation_singleton_eq, mem_ofPred_eq, SpecLE] using hu ⟨x, hx⟩

omit [WellFilteredSpace X] in
/-- Unique sequential limits suffice for a W-space to be Hausdorff. -/
theorem hausdorff [UniqueSequentialLimitsSpace X] : T2Space X := by
  have := WSpace.prod (X := X) (Y := X) inferInstance inferInstance
  have : FrechetUrysohnSpace (X × X) := WSpace.frechet
  refine t2_iff_isClosed_diagonal.mpr (IsSeqClosed.isClosed fun s x hs ht ↦ ?_)
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht.fst_nhds
    (ht.snd_nhds.congr fun i ↦ (mem_diagonal_iff.mp (hs i)).symm)

/-- A coherent well-filtered R₀ W-space is R₁. -/
theorem preregular [CoherentSpace X] [R0Space X] : R1Space X := by
  have := WSpace.prod (X := X) (Y := X) inferInstance inferInstance
  have : FrechetUrysohnSpace (X × X) := WSpace.frechet
  let D := {p : X × X | Inseparable p.1 p.2}
  have hc : IsClosed D := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦
    isClosed_inseparable_of_coherent_wellFiltered hf.fst hf.snd
  refine r1Space_iff_inseparable_or_disjoint_nhds.mpr fun x y ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hm : (diagonal X)ᶜ ∈ 𝓝 (x, y) :=
    mem_of_superset (hc.isOpen_compl.mem_nhds hn) fun p hp h ↦
      hp (show Inseparable p.1 p.2 from (mem_diagonal_iff.mp h) ▸ Inseparable.refl _)
  rwa [nhds_prod_eq, compl_diagonal_mem_prod] at hm

end TopologyByExample.WSpace
