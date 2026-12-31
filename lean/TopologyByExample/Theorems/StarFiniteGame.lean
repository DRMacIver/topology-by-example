/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CompactRadialOrbits
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Star-finite refinements from the strategic k-Menger game

Repeatedly enlarge a decreasing sequence of closed sets with empty intersection.
The strategy selects a diagonal that eventually avoids every compact set.
Under either compact coherence or pseudoradiality, suitable unions along that
diagonal are closed. Their complements exhaust the space, each with closure
inside the next, and yield a star-finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

/-- Finite selections covering each compact set in every sufficiently late inning. -/
theorem eventual_compact_selection (h : Wins .compact .fin .history X)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, ∃ W ∈ V n, K ⊆ W := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  let I (n : ℕ) := Fin (n + 1)
  let play (n : ℕ) (i : I n) (a : I n → I n) (j : ℕ) :=
    if h : j < i.val then U (a ⟨j, h.trans i.isLt⟩).val else U n
  let V (n : ℕ) := ⋃ i : I n, ⋃ a : I n → I n, F (play n i a) i.val
  have hs (n : ℕ) (i : I n) (a : I n → I n) :
      F (play n i a) i.val ⊆ U n ∧ (F (play n i a) i.val).Finite := by
    have hl (j : ℕ) : Legal .compact (play n i a j) := by
      unfold play
      split <;> exact hu _
    obtain ⟨hsub, hf⟩ := (hw _ hl).1 i.val
    exact ⟨by simpa [play] using hsub, hf⟩
  refine ⟨V, fun n ↦ ⟨iUnion_subset fun i ↦ iUnion_subset fun a ↦ (hs n i a).1,
    finite_iUnion fun i ↦ finite_iUnion fun a ↦ (hs n i a).2⟩, fun K hk ↦ ?_⟩
  by_contra hn
  obtain ⟨φ, hφ, hmiss⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨W, hv, hkw⟩ := (hw (U ∘ φ) fun _ ↦ hu _).2 K hk
  obtain ⟨m, hm⟩ := mem_iUnion.mp hv
  let i : I (φ m) := ⟨m, Nat.lt_succ_of_le (hφ.id_le m)⟩
  let a : I (φ m) → I (φ m) := fun j ↦
    ⟨min (φ j.val) (φ m), Nat.lt_succ_of_le (min_le_right ..)⟩
  have eq : F (U ∘ φ) m = F (play (φ m) i a) m := by
    apply he
    intro j hj
    rcases (show j ≤ m from hj).eq_or_lt with rfl | hj
    · simp [play, i]
    simp [play, i, hj, a, min_eq_left (hφ.monotone hj.le)]
  exact hmiss m ⟨W, mem_iUnion₂.mpr ⟨i, a, eq ▸ hm⟩, hkw⟩

variable (hsel : ∀ U : ℕ → Set (Set X), (∀ n, Legal .compact (U n)) →
  ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
    ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, ∃ W ∈ V n, K ⊆ W)

include hsel in
private theorem closed_diagonal
    (E : ℕ → ℕ → Set X) (hc : ∀ n m, IsClosed (E n m)) (ha : ∀ n, Antitone (E n))
    (he : ∀ n, ⋂ m, E n m = ∅) (hm : ∀ i j, i ≤ j → ∀ m, E i m ⊆ E j m) :
    ∃ f : ℕ → ℕ, ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ (E n (f n))ᶜ := by
  classical
  by_cases h0 : ∀ n, ∃ m, E n m = ∅
  · choose f hf using h0
    exact ⟨f, fun K _ ↦ Eventually.of_forall fun n ↦ by simp [hf]⟩
  push Not at h0
  obtain ⟨r, hr⟩ := h0
  let W (n m : ℕ) := (E (n + r) m)ᶜ
  have hw (n) : Monotone (W n) := fun _ _ hle ↦ compl_subset_compl.mpr (ha _ hle)
  have hu (n) : Legal .compact (range (W n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun _ ↦ (hc ..).isOpen_compl, ?_, ?_⟩
    · rintro _ ⟨m, hm'⟩
      obtain ⟨x, hx⟩ := hr m
      exact (show x ∈ W n m from hm'.symm ▸ mem_univ x)
        (hm r _ (Nat.le_add_left ..) m hx)
    intro K hk
    obtain ⟨m, hs⟩ := IsCompact.elim_directed_cover hk (W n)
      (fun _ ↦ (hc ..).isOpen_compl)
      (by simp only [W, ← compl_iInter, he, compl_empty, subset_univ]) (hw n).directed_le
    exact ⟨_, mem_range_self m, hs⟩
  obtain ⟨V, hv, hcov⟩ := hsel _ hu
  have bound (n) : ∃ m, ∀ v ∈ V n, v ⊆ W n m := by
    choose! i hi using fun v hv' ↦ show ∃ i, W n i = v from (hv n).1 hv'
    obtain ⟨m, hle⟩ := ((hv n).2.image i).bddAbove
    refine ⟨m, fun v hv' ↦ ?_⟩
    exact (hi v hv').symm.subset.trans (hw n (hle (mem_image_of_mem _ hv')))
  choose f hf using bound
  refine ⟨f, fun K hk ↦ ?_⟩
  filter_upwards [hcov K hk] with n hn
  obtain ⟨v, hv', hs⟩ := hn
  exact (hs.trans (hf n _ hv')).trans (compl_subset_compl.mpr (hm n _ (Nat.le_add_right ..) _))

private theorem closed_union_of_finite_trace
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (F : ℕ → Set X) (hc : ∀ j, IsClosed (F j))
    (ha : ∀ K : Set X, IsCompact K → ∀ᶠ j in atTop, K ⊆ (F j)ᶜ) :
    IsClosed (⋃ j, F j) := by
  have trace (K : Set X) (hk : IsCompact K) :
      ∃ C : Set X, IsClosed C ∧ C ⊆ ⋃ j, F j ∧ ∀ x ∈ K, x ∈ ⋃ j, F j → x ∈ C := by
    obtain ⟨m, hm⟩ := eventually_atTop.mp (ha K hk)
    refine ⟨⋃ j ∈ Iio m, F j, (Set.finite_Iio m).isClosed_biUnion fun j _ ↦ hc j,
      iUnion₂_subset fun j _ ↦ subset_iUnion F j, fun x hx h ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge fun hle ↦ hm j hle hx hj, hj⟩
  rcases ht with h | h
  · apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    obtain ⟨C, hC, hs, hr⟩ := trace K hk
    have he : (Subtype.val : K → X) ⁻¹' (⋃ j, F j) = Subtype.val ⁻¹' C :=
      Subset.antisymm (fun x hx ↦ hr _ x.property hx) (preimage_mono hs)
    rw [he]
    exact hC.preimage continuous_subtypeVal
  apply CompactRadialOrbits.closed_of_countable_union F hc
  intro u x hu hlim
  obtain ⟨C, hC, hs, hr⟩ := trace _ hlim.isCompact_insert_range
  exact hs (hC.mem_of_tendsto hlim (Eventually.of_forall fun i ↦
    hr _ (Or.inr (mem_range_self i)) (hu i)))

variable [CountablyParacompactSpace X]

private theorem closed_expansions (A : ℕ → Set X) (hc : ∀ m, IsClosed (A m))
    (ha : Antitone A) (he : ⋂ m, A m = ∅) :
    ∃ E : ℕ → ℕ → Set X, E 0 = A ∧ (∀ n m, IsClosed (E n m)) ∧
      (∀ n, Antitone (E n)) ∧ (∀ n, ⋂ m, E n m = ∅) ∧
      ∀ n m, E n m ⊆ interior (E (n + 1) m) := by
  let Row := {F : ℕ → Set X // (∀ m, IsClosed (F m)) ∧ Antitone F ∧ ⋂ m, F m = ∅}
  have expand (F : Row) : ∃ G : Row, ∀ m, F.val m ⊆ interior (G.val m) := by
    obtain ⟨G, ho, hs, hm, hem⟩ :=
      CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
        F.property.1 F.property.2.1 F.property.2.2
    exact ⟨⟨fun m ↦ closure (G m), fun _ ↦ isClosed_closure,
      fun _ _ hle ↦ closure_mono (hm hle), hem⟩, fun m ↦
      (hs m).trans (interior_maximal subset_closure (ho m))⟩
  choose next hn using expand
  let R : ℕ → Row := Nat.rec ⟨A, hc, ha, he⟩ fun _ F ↦ next F
  exact ⟨fun n ↦ (R n).val, rfl, fun n ↦ (R n).property.1,
    fun n ↦ (R n).property.2.1, fun n ↦ (R n).property.2.2, fun n ↦ hn (R n)⟩

include hsel in
private theorem open_exhaustion (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hu : univ ⊆ ⋃ n, U n) :
    ∃ (O : ℕ → Set X) (f : ℕ → ℕ), (∀ n, IsOpen (O n)) ∧ (∀ x, ∃ n, x ∈ O n) ∧
      (∀ n, closure (O n) ⊆ O (n + 1)) ∧ ∀ n, O n ⊆ ⋃ i ≤ f n, U i := by
  let A (m : ℕ) := (⋃ i ≤ m, U i)ᶜ
  have hc (m) : IsClosed (A m) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i).isClosed_compl
  have ha : Antitone A := fun _ _ hle ↦ compl_subset_compl.mpr
    (iUnion₂_subset fun i hi ↦ subset_iUnion₂ (s := fun i _ ↦ U i) i (le_trans hi hle))
  have he : ⋂ m, A m = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hu (mem_univ x))
    exact mem_iInter.mp hx m (mem_iUnion₂.mpr ⟨m, le_rfl, hm⟩)
  obtain ⟨E, h0, hc', ha', he', hs⟩ := closed_expansions A hc ha he
  have hm (m) : Monotone (fun n ↦ E n m) := monotone_nat_of_le_succ
    fun n ↦ (hs n m).trans interior_subset
  obtain ⟨f, hf⟩ := closed_diagonal hsel E hc' ha' he' (fun _ _ hle m ↦ hm m hle)
  let D (n : ℕ) := ⋃ j, E j (f (n + j))
  have hd (n) : IsClosed (D n) := by
    apply closed_union_of_finite_trace ht _ (fun j ↦ hc' ..)
    intro K hk
    obtain ⟨m, hm'⟩ := eventually_atTop.mp (hf K hk)
    exact eventually_atTop.mpr ⟨m, fun j hj ↦
      (hm' _ (hj.trans (Nat.le_add_left j n))).trans
        (compl_subset_compl.mpr (hm _ (Nat.le_add_left ..)))⟩
  refine ⟨fun n ↦ (D n)ᶜ, f, fun n ↦ (hd n).isOpen_compl, fun x ↦ ?_, fun n ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨m, hm'⟩ := eventually_atTop.mp (hf {x} isCompact_singleton)
    refine ⟨m, fun hx ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    exact hm' _ (Nat.le_add_right m j) rfl (hm _ (Nat.le_add_left j m) hj)
  · rw [closure_compl, compl_subset_compl]
    refine iUnion_subset fun j ↦ ?_
    rw [Nat.add_right_comm n 1 j, Nat.add_assoc]
    exact (hs j _).trans (interior_mono (subset_iUnion (fun i ↦ E i (f (n + i))) (j + 1)))
  · intro x hx
    by_contra hx'
    exact hx (mem_iUnion.mpr ⟨0, by rw [h0, Nat.add_zero]; exact hx'⟩)

include hsel in
/-- Eventual compact selections give star-finite refinements in a countably
paracompact Lindelöf space with either compact coherence or pseudoradiality. -/
theorem stronglyParacompact_of_eventual_selections [LindelofSpace X]
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X) : StronglyParacompactSpace X := by
  classical
  constructor
  intro U ho hc
  rcases U.eq_empty_or_nonempty with rfl | hu
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨ho, hc, by simp⟩, by simp⟩
  have : Nonempty U := hu.to_subtype
  obtain ⟨u, hu'⟩ := isLindelof_univ.indexed_countable_subcover (fun u : U ↦ u.val)
    (fun u ↦ ho _ u.property) (by rw [← sUnion_eq_iUnion, hc])
  obtain ⟨O, f, hO, hcov, hcl, hsub⟩ := open_exhaustion hsel ht _
    (fun n ↦ ho _ (u n).property) hu'
  have hm : Monotone O := monotone_nat_of_le_succ fun n ↦ subset_closure.trans (hcl n)
  let C (n : ℕ) := if 2 ≤ n then closure (O (n - 2)) else ∅
  have hC (n) : IsClosed (C n) := by
    unfold C
    split
    · exact isClosed_closure
    · exact isClosed_empty
  let V (p : ℕ × ℕ) := if p.2 ≤ f p.1 then (O p.1 ∩ (u p.2).val) \ C p.1 else ∅
  have hV {p : ℕ × ℕ} {x : X} (hx : x ∈ V p) :
      p.2 ≤ f p.1 ∧ x ∈ O p.1 ∧ x ∈ (u p.2).val ∧ x ∉ C p.1 := by
    unfold V at hx
    split at hx
    · exact ⟨by assumption, hx.1.1, hx.1.2, hx.2⟩
    exact hx.elim
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    unfold V
    split
    · exact ((hO _).inter (ho _ (u _).property)).sdiff (hC _)
    exact isOpen_empty
  · refine eq_univ_of_forall fun x ↦ ?_
    let n := Nat.find (hcov x)
    have hn : x ∈ O n := Nat.find_spec (hcov x)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub n hn)
    refine mem_sUnion.mpr ⟨_, mem_range_self (f := V) (n, i), ?_⟩
    change x ∈ if i ≤ f n then (O n ∩ (u i).val) \ C n else ∅
    rw [ite_eq_left hi]
    refine ⟨⟨hn, hxi⟩, ?_⟩
    unfold C
    split
    · intro hx
      have hsmall : n ≤ n - 2 + 1 := Nat.find_min' (hcov x) (hcl (n - 2) hx)
      omega
    exact fun hx ↦ hx.elim
  · rintro _ ⟨p, rfl⟩
    exact ⟨_, (u p.2).property, fun _ hx ↦ (hV hx).2.2.1⟩
  rintro _ ⟨p, rfl⟩
  obtain ⟨M, hM⟩ := ((Set.finite_Iic (p.1 + 1)).image f).bddAbove
  refine (((Set.finite_Iic (p.1 + 1)).prod (Set.finite_Iic M)).image V).subset ?_
  rintro _ ⟨⟨q, rfl⟩, x, hxq, hxp⟩
  have hq : q.1 ≤ p.1 + 1 := by
    by_contra hn
    have hc' : C q.1 = closure (O (q.1 - 2)) := ite_eq_left (by omega)
    exact (hV hxq).2.2.2 (hc'.symm ▸ subset_closure (hm (by omega : p.1 ≤ q.1 - 2) (hV hxp).2.1))
  exact ⟨q, ⟨hq, (hV hxq).1.trans (hM (mem_image_of_mem f hq))⟩, rfl⟩

private theorem star_refinement (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) : StronglyParacompactSpace X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  exact stronglyParacompact_of_eventual_selections (eventual_compact_selection h) ht

/-- The k-Menger strategy gives star-finite refinements in a countably
paracompact compactly coherent space. -/
theorem stronglyParacompact_of_kOne [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .history X) : StronglyParacompactSpace X :=
  star_refinement (.inl inferInstance) h

/-- The same conclusion holds under pseudoradiality. -/
theorem stronglyParacompact_of_pseudoradial [RadialMore.Pseudo X]
    (h : Wins .compact .fin .history X) : StronglyParacompactSpace X :=
  star_refinement (.inr inferInstance) h

end TopologyByExample.CoverGames
