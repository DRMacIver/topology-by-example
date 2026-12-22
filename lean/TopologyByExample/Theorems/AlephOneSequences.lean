/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SparseTwin047
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.OrdinalCardinalities
import all TopologyByExample.Theorems.CompactGameBounds
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Coherence and the strong Choquet game at cardinality ℵ₁

Thin the indices of a sequence through ω₁ stages, deciding one point at
each stage. For a sequence none of whose terms is a cluster point, the
common cluster set is directed by coherence. Play open sets way below the
opponent's moves. They have a common point unless all are dense in one of
them. In this last case Baire category or regular openness suffices. In Lindelöf
spaces the same thinning gives convergent subsequences in relatively
compact sets, and compact bounds under two k-cover game hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SequenceLimits

open CardinalCharacteristics

private def Decided (u : ℕ → X) (x : X) (s : Indices) : Prop :=
  x ∉ omitted u s → ∀ W : Set X, IsOpen W → x ∈ W → s.val ⊆* u ⁻¹' W

private theorem thin (u : ℕ → X) (x : X) (P : Set Indices) (hc : P.Countable)
    (hp : ∀ s ∈ P, ∀ t ∈ P, s.val ⊆* t.val ∨ t.val ⊆* s.val) :
    ∃ t : Indices, (∀ s ∈ P, t.val ⊆* s.val) ∧ Decided u x t := by
  classical
  have hi : HasSFIP (Subtype.val '' P) := by
    intro F hf
    rcases P.eq_empty_or_nonempty with rfl | ⟨s₀, hs₀⟩
    · simp only [image_empty, subset_empty_iff, Finset.coe_eq_empty] at hf
      simpa [hf] using (infinite_univ : (univ : Set ℕ).Infinite)
    have hmin : ∃ s ∈ P, ∀ a ∈ F, s.val ⊆* a := by
      induction F using Finset.induction_on with
      | empty => exact ⟨s₀, hs₀, by simp⟩
      | @insert a F _ ih =>
        obtain ⟨t, ht, rfl⟩ := hf (Finset.mem_insert_self a F)
        obtain ⟨s, hs, hsub⟩ := ih (fun _ h ↦ hf (Finset.mem_insert_of_mem h))
        rcases hp s hs t ht with h | h
        · exact ⟨s, hs, (Finset.forall_mem_insert _ _ _).mpr ⟨h, hsub⟩⟩
        exact ⟨t, ht, (Finset.forall_mem_insert _ _ _).mpr
          ⟨.rfl, fun b hb ↦ h.trans (hsub b hb)⟩⟩
    obtain ⟨s, -, hs⟩ := hmin
    exact (almostSubset_biInter F.finite_toSet hs).infinite s.property
  obtain ⟨t, ht, ht'⟩ := hasPseudoIntersection_of_countable hi (hc.image Subtype.val)
  by_cases h : ∀ W : Set X, IsOpen W → x ∈ W → t ⊆* u ⁻¹' W
  · exact ⟨⟨t, ht⟩, fun s hs ↦ ht' _ (mem_image_of_mem _ hs), fun _ ↦ h⟩
  push Not at h
  obtain ⟨W, ho, hx, hbad⟩ := h
  refine ⟨⟨t \ u ⁻¹' W, fun hf ↦ hbad (almostSubset_iff.mpr hf)⟩,
    fun s hs ↦ (almostSubset_of_subset sdiff_subset).trans (ht' _ (mem_image_of_mem _ hs)), ?_⟩
  exact fun hn ↦ (hn ⟨W, ho, hx, almostSubset_of_subset (fun _ hi ↦ hi.2)⟩).elim

private theorem decide_points (u : ℕ → X) (hsize : Cardinal.mk X = Cardinal.aleph 1) :
    ∃ A : OmegaOne → Indices, (∀ ⦃a b⦄, a ≤ b → (A b).val ⊆* (A a).val) ∧
      ∀ x, ∃ a, Decided u x (A a) := by
  classical
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ X) := Cardinal.lift_mk_eq'.mp (by
    rw [OrdinalCardinalities.omegaOne, hsize, Cardinal.lift_aleph, Cardinal.lift_aleph,
      Ordinal.lift_one, Ordinal.lift_one])
  have : Nonempty Indices := ⟨⟨univ, infinite_univ⟩⟩
  choose! f hf hd using fun a P hc hp ↦ thin u (e a) P hc hp
  let A : OmegaOne → Indices := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ f a (range fun b : Iio a ↦ rec b b.property))
  have ha (a : OmegaOne) : A a = f a (A '' Iio a) := by
    have he : A a = f a (range fun b : Iio a ↦ A b) := WellFounded.fix_eq _ _ _
    rw [he, image_eq_range]
  have hstep (a : OmegaOne) :
      (∀ b < a, (A a).val ⊆* (A b).val) ∧ Decided u (e a) (A a) := by
    induction a using WellFounded.induction (wellFounded_lt (α := OmegaOne)) with
    | h a ih =>
      have hc := (OmegaOne.countable_Iio a).image A
      have hp : ∀ s ∈ A '' Iio a, ∀ t ∈ A '' Iio a, s.val ⊆* t.val ∨ t.val ⊆* s.val := by
        rintro _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
        rcases lt_trichotomy b c with h | rfl | h
        · exact .inr ((ih c hc).1 b h)
        · exact .inl .rfl
        · exact .inl ((ih b hb).1 c h)
      rw [ha a]
      exact ⟨fun b hb ↦ hf a _ hc hp _ (mem_image_of_mem _ hb), hd a _ hc hp⟩
  refine ⟨A, ?_, ?_⟩
  · intro a b hab
    rcases hab.eq_or_lt with rfl | h
    · exact .rfl
    exact (hstep b).1 a h
  intro x
  obtain ⟨a, rfl⟩ := e.surjective x
  exact ⟨a, (hstep a).2⟩

private theorem meet {O : OmegaOne → Set X} (ho : ∀ a, IsOpen (O a)) (hm : Monotone O)
    {V U : Set X} (h : WayBelowOpen V U) (he : ∀ a, ∃ x ∈ V, x ∉ O a) :
    ∃ x ∈ U, x ∈ (⋃ a, O a)ᶜ := by
  by_contra! hn
  have hc : U ⊆ ⋃₀ range O := by
    rw [sUnion_range]
    exact fun x hx ↦ not_not.mp (hn x hx)
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 _ (forall_mem_range.mpr ho) hc
  choose f hidx using fun W : F ↦ hf W.property
  let : Fintype F := hfin.fintype
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨x, hx, hno⟩ := he a
  obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hcov hx)
  apply hno
  apply hm (ha (mem_range_self (⟨W, hw⟩ : F)))
  rw [hidx]
  exact hxw

private theorem avoid_indices {φ : ℕ → ℕ} (hφ : StrictMono φ) (T : Set ℕ) (ht : T.Finite) :
    ∀ᶠ n in atTop, φ n ∉ T := by
  apply hφ.tendsto_atTop.eventually (p := fun n ↦ n ∉ T)
  rw [← Nat.cofinite_eq_atTop]
  exact ht.compl_mem_cofinite

private theorem not_omitted {u : ℕ → X} {s : Indices} {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hφs : ∀ n, φ n ∈ s.val) {x : X} (hx : MapClusterPt x atTop (u ∘ φ)) :
    x ∉ omitted u s := by
  rintro ⟨W, hw, hxw, hfin⟩
  obtain ⟨i, hi, hn⟩ := ((mapClusterPt_iff_frequently.mp hx W (hw.mem_nhds hxw)).and_eventually
    (avoid_indices hφ _ (almostSubset_iff.mp hfin))).exists
  exact hn ⟨hφs i, fun h ↦ h hi⟩

private theorem subsequence_at_decided {u : ℕ → X} {x : X} {s : Indices}
    (ha : Decided u x s) (hx : x ∉ omitted u s) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨φ, hφ, hφa⟩ :=
    extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 s.property)
  refine ⟨φ, hφ, tendsto_nhds.mpr fun W hw hxw ↦ ?_⟩
  have hsub := ha hx W hw hxw
  exact (avoid_indices hφ _ (almostSubset_iff.mp hsub)).mono fun n hn ↦
    by_contra fun h ↦ hn ⟨hφa n, h⟩

private theorem compact_wayBelow {H : Set X} (hc : IsCompact H) : WayBelowOpen H H := by
  refine ⟨subset_rfl, fun B ho hcov ↦ ?_⟩
  rw [sUnion_eq_biUnion] at hcov
  obtain ⟨F, hf, hfin, hsub⟩ := hc.elim_finite_subcover_image (c := id) ho hcov
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩

/-- In a Lindelöf space of size ℵ₁, sequences in relatively compact sets
have subsequences converging in the ambient space. -/
theorem subsequence_of_alephOne [LindelofSpace X] (hsize : Cardinal.mk X = Cardinal.aleph 1)
    {B : Set X} (hb : WayBelowOpen B univ) {u : ℕ → X} (hu : ∀ n, u n ∈ B) :
    ∃ x : X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨A, hA, hdec⟩ := decide_points u hsize
  have hex : ∃ x, x ∈ (⋃ a, omitted u (A a))ᶜ := by
    by_contra h
    have hcov : univ ⊆ ⋃ a, omitted u (A a) := fun x _ ↦
      by_contra fun hx ↦ h ⟨x, hx⟩
    obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
      (fun a ↦ omitted u (A a)) (fun _ ↦ omitted_open _ _) hcov
    obtain ⟨b, hb'⟩ := OmegaOne.bddAbove_of_countable hs
    obtain ⟨φ, hφ, hφb⟩ :=
      extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 (A b).property)
    obtain ⟨z, -, hz⟩ := hb.exists_mapClusterPt (s := u ∘ φ) (Eventually.of_forall fun _ ↦ hu _)
    obtain ⟨a, ha, hz'⟩ := mem_iUnion₂.mp (hc (mem_univ z))
    exact not_omitted hφ hφb hz (omitted_mono _ (hA (hb' ha)) hz')
  obtain ⟨x, hx⟩ := hex
  obtain ⟨a, ha⟩ := hdec x
  exact ⟨x, subsequence_at_decided ha (fun h ↦ hx (mem_iUnion.mpr ⟨a, h⟩))⟩

/-- Compact spaces of size ℵ₁ are sequentially compact. -/
theorem seqCompact_of_alephOne [CompactSpace X] (hsize : Cardinal.mk X = Cardinal.aleph 1) :
    SeqCompactSpace X := by
  refine ⟨fun {u} hu ↦ ?_⟩
  obtain ⟨x, hx⟩ := subsequence_of_alephOne hsize (compact_wayBelow isCompact_univ) hu
  exact ⟨x, mem_univ x, hx⟩

private theorem directed_common [CoherentSpace X] (u : ℕ → X)
    (hmiss : ∀ i, ¬ MapClusterPt (u i) atTop u) (A : OmegaOne → Indices)
    (ha : ∀ ⦃a b⦄, a ≤ b → (A b).val ⊆* (A a).val)
    (hd : ∀ x, ∃ a, Decided u x (A a)) :
    DirectedOn SpecLE (⋃ a, omitted u (A a))ᶜ := by
  intro x hx y hy
  let H := saturation ({x} : Set X) ∩ saturation ({y} : Set X)
  have hc : IsCompact H := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
  have hm : Monotone (fun a ↦ omitted u (A a)) := fun _ _ h ↦ omitted_mono _ (ha h)
  suffices ∃ z ∈ H, z ∈ (⋃ a, omitted u (A a))ᶜ by
    obtain ⟨z, hz, hz'⟩ := this
    unfold H at hz
    simp only [saturation_singleton_eq, mem_inter_iff, mem_ofPred_eq] at hz
    exact ⟨z, hz', hz⟩
  apply meet (fun _ ↦ omitted_open _ _) hm (compact_wayBelow hc)
  intro b
  obtain ⟨i, hi⟩ := hd x
  obtain ⟨j, hj⟩ := hd y
  let a := max b (max i j)
  obtain ⟨φ, hφ, hφa⟩ :=
    extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 (A a).property)
  let s := u ∘ φ
  have lim (p : X) (hp : p ∈ (⋃ r, omitted u (A r))ᶜ)
      (r : OmegaOne) (hr : Decided u p (A r)) (hra : r ≤ a) : Tendsto s atTop (𝓝 p) := by
    refine tendsto_nhds.mpr fun W hw hpw ↦ ?_
    have hsub := (ha hra).trans (hr (fun h ↦ hp (mem_iUnion.mpr ⟨r, h⟩)) W hw hpw)
    exact (avoid_indices hφ _ (almostSubset_iff.mp hsub)).mono fun n hn ↦
      by_contra fun h ↦ hn ⟨hφa n, h⟩
  have hx' := lim x hx i hi (le_trans (le_max_left _ _) (le_max_right _ _))
  have hy' := lim y hy j hj (le_trans (le_max_right _ _) (le_max_right _ _))
  let B (p : X) := saturation (insert p (range s))
  have hk : IsCompact (B x ∩ B y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation hx'.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hy'.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (n : ℕ) : s n ∈ B p := subset_saturation _ (Or.inr (mem_range_self n))
  obtain ⟨z, hz, hcl⟩ := hk.exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun n ↦ ⟨hall x n, hall y n⟩))
  have above (p : X) (hp : z ∈ B p) : z ∈ saturation ({p} : Set X) := by
    obtain ⟨_, (rfl | ⟨n, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact mem_saturation_iff.mpr ⟨_, mem_singleton _, he⟩
    exfalso
    apply hmiss (φ n)
    refine MapClusterPt.of_comp hφ.tendsto_atTop ?_
    refine mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, ho, hpv⟩ := mem_nhds_iff.mp hu
    exact mapClusterPt_iff_frequently.mp hcl U
      (mem_of_superset (ho.mem_nhds (specLE_iff_forall_isOpen.mp he V ho hpv)) hv)
  exact ⟨z, ⟨above x hz.1, above y hz.2⟩,
    fun h ↦ not_omitted hφ hφa hcl (hm (le_max_left b (max i j)) h)⟩

/-- A sequence eventually in each of a chain of opens way below one another
has a cluster point in their intersection if none of its terms clusters. -/
theorem common_cluster_of_sequence [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n))
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n))
    (u : ℕ → X) (he : ∀ n, ∀ᶠ k in atTop, u k ∈ V n)
    (hmiss : ∀ i, ¬ MapClusterPt (u i) atTop u) :
    ∃ p, MapClusterPt p atTop u ∧ ∀ n, p ∈ V n := by
  obtain ⟨A, hA, hdec⟩ := decide_points u hsize
  let D := (⋃ a, omitted u (A a))ᶜ
  have hmeet (n) : ∃ z ∈ V n, z ∈ D := by
    apply meet (fun _ ↦ omitted_open _ _) (fun _ _ h ↦ omitted_mono _ (hA h)) (hw n)
    intro a
    obtain ⟨φ, hφ, hφa⟩ :=
      extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 (A a).property)
    obtain ⟨z, hz, hc⟩ := (hw (n + 1)).exists_mapClusterPt (s := u ∘ φ)
      (hφ.tendsto_atTop.eventually (he (n + 2)))
    exact ⟨z, hz, not_omitted hφ hφa hc⟩
  obtain ⟨p, -, hp⟩ := hmeet 0
  obtain ⟨q, hq, hqD⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩
    (directed_common u hmiss A hA hdec)
  have hc : IsClosed D := (isOpen_iUnion fun _ ↦ omitted_open _ _).isClosed_compl
  rw [hc.closure_eq] at hqD
  refine ⟨q, ?_, fun n ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hdec q
    obtain ⟨φ, hφ, ht⟩ := subsequence_at_decided ha (fun h ↦ hqD (mem_iUnion.mpr ⟨a, h⟩))
    exact ht.mapClusterPt.of_comp hφ.tendsto_atTop
  obtain ⟨z, hz, hzd⟩ := hmeet n
  exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) _ (ho n) hz

/-- A sequence none of whose terms are cluster points, eventually in each
of a sequence of opens way below one another, gives a common point. -/
theorem common_point_of_sequence [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n))
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n))
    (u : ℕ → X) (he : ∀ n, ∀ᶠ k in atTop, u k ∈ V n)
    (hmiss : ∀ i, ¬ MapClusterPt (u i) atTop u) :
    ∃ p, ∀ n, p ∈ V n := by
  obtain ⟨p, -, hp⟩ := common_cluster_of_sequence hsize V ho hw u he hmiss
  exact ⟨p, hp⟩

/-- Along a chain of opens way below one another, decreasing closed sets
with no common point in all the opens eventually stop losing points
inside the corresponding opens. -/
theorem eventual_stability [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n))
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n))
    (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n)) (ha : Antitone F)
    (hempty : ¬ ∃ p, ∀ n, p ∈ V n ∩ F n) :
    ∃ N, ∀ n ≥ N, V n ∩ F n ⊆ F (n + 1) := by
  have hv : Antitone V := antitone_nat_of_succ_le fun n ↦ (hw n).1
  by_contra! h
  have hstep (i : ℕ) : ∃ x, x ∈ V i ∩ F i ∧ ∃ k, x ∉ F k := by
    obtain ⟨j, hj, hbad⟩ := h i
    obtain ⟨x, ⟨hxv, hf⟩, hx⟩ := not_subset.mp hbad
    exact ⟨x, ⟨hv hj hxv, ha hj hf⟩, j + 1, hx⟩
  choose u hu hm using hstep
  have he (n) : ∀ᶠ k in atTop, u k ∈ V n :=
    (eventually_ge_atTop n).mono fun k hk ↦ hv hk (hu k).1
  have hf (n) : ∀ᶠ k in atTop, u k ∈ F n :=
    (eventually_ge_atTop n).mono fun k hk ↦ ha hk (hu k).2
  have hmiss (i) : ¬ MapClusterPt (u i) atTop u := by
    obtain ⟨k, hk⟩ := hm i
    exact fun h ↦ hk ((hc k).mem_of_mapClusterPt h (hf k))
  obtain ⟨p, hp, hvp⟩ := common_cluster_of_sequence hsize V ho hw u he hmiss
  exact hempty ⟨p, fun n ↦ ⟨hvp n, (hc n).mem_of_mapClusterPt hp (hf n)⟩⟩

/-- For nested opens with each term way below the preceding one,
either all terms meet at a point or all are dense in one of the terms. -/
theorem common_point_or_dense [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n)) (ha : Antitone V)
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n)) :
    (∃ p, ∀ n, p ∈ V n) ∨ ∃ n, ∀ m, V n ⊆ closure (V m) := by
  apply or_iff_not_imp_right.mpr
  intro hsep
  push Not at hsep
  have step (n : ℕ) : ∃ z ∈ V n, ∃ m, z ∉ closure (V m) := by
    obtain ⟨m, hbad⟩ := hsep n
    obtain ⟨z, hz, hz'⟩ := not_subset.mp hbad
    exact ⟨z, hz, m, hz'⟩
  choose u hu hsep using step
  have he (n : ℕ) : ∀ᶠ k in atTop, u k ∈ V n :=
    eventually_atTop.mpr ⟨n, fun k hk ↦ ha hk (hu k)⟩
  apply common_point_of_sequence hsize V ho hw u he
  intro i h
  obtain ⟨m, hm⟩ := hsep i
  obtain ⟨k, hk, hk'⟩ := ((mapClusterPt_iff_frequently.mp h _
    (isClosed_closure.isOpen_compl.mem_nhds hm)).and_eventually (he m)).exists
  exact hk (subset_closure hk')

end SequenceLimits

/-- A semiregular coherent core-compact d-space of size ℵ₁ is strongly Choquet. -/
theorem StronglyChoquetSpace.of_coherent_alephOne [CoherentSpace X] [DSpace X]
    [CoreCompactSpace X] [SemiregularSpace X] (hsize : Cardinal.mk X = Cardinal.aleph 1) :
    StronglyChoquetSpace X := by
  apply StronglyChoquetSpace.tactic (fun _ _ U V ↦ IsOpen V ∧ interior (closure V) = V ∧
    WayBelowOpen V (interior U))
  · intro _ x U hu
    obtain ⟨A, ho, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
      (mem_interior_iff_mem_nhds.mpr hu)
    obtain ⟨V, hV, hxv, hv⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
    have hop := SemiregularSpace.isTopologicalBasis.isOpen hV
    exact ⟨V, hop.mem_nhds hxv, hv.trans (hw.1.trans interior_subset), hop, hV,
      WayBelowOpen.mono hv hw subset_rfl⟩
  intro x U _ _ h
  choose V hv hsub hr hn using h
  have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hsub (n + 1)).trans (hn n)
  have hw (n) := WayBelowOpen.mono subset_rfl (hr (n + 1)).2.2 (interior_subset.trans (hn n))
  rcases SequenceLimits.common_point_or_dense hsize V (fun n ↦ (hr n).1) ha hw with
    ⟨p, hp⟩ | ⟨n, hd⟩
  · exact ⟨p, fun n ↦ hsub n (hp n)⟩
  refine ⟨x n, fun m ↦ hsub m ?_⟩
  rw [← (hr m).2.1]
  exact interior_maximal (hd m) (hr n).1 (mem_of_mem_nhds (hv n))

/-- In a Baire coherent core-compact d-space of size ℵ₁, playing open sets way
below the opponent's moves wins the strong Choquet game. -/
theorem StronglyChoquetSpace.of_baire_alephOne [CoherentSpace X] [DSpace X]
    [CoreCompactSpace X] [BaireSpace X] (hsize : Cardinal.mk X = Cardinal.aleph 1) :
    StronglyChoquetSpace X := by
  apply StronglyChoquetSpace.tactic (fun _ _ U V ↦ IsOpen V ∧ WayBelowOpen V (interior U))
  · intro _ x U hu
    obtain ⟨V, ho, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
      (mem_interior_iff_mem_nhds.mpr hu)
    exact ⟨V, ho.mem_nhds hx, hw.1.trans interior_subset, ho, hw⟩
  intro x U _ _ h
  choose V hv hsub hr hn using h
  have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hsub (n + 1)).trans (hn n)
  have hw (n) := WayBelowOpen.mono subset_rfl (hr (n + 1)).2 (interior_subset.trans (hn n))
  rcases SequenceLimits.common_point_or_dense hsize V (fun n ↦ (hr n).1) ha hw with
    ⟨p, hp⟩ | ⟨n, hd⟩
  · exact ⟨p, fun n ↦ hsub n (hp n)⟩
  let W (m : ℕ) := V m ∪ (closure (V n))ᶜ
  have dense (m : ℕ) : Dense (W m) := by
    intro y
    by_cases hy : y ∈ closure (V n)
    · exact closure_mono subset_union_left (closure_minimal (hd m) isClosed_closure hy)
    exact subset_closure (Or.inr hy)
  have hd' := dense_iInter_of_isOpen_nat (f := W)
    (fun m ↦ (hr m).1.union isClosed_closure.isOpen_compl) dense
  obtain ⟨p, hp, hp'⟩ := hd'.inter_open_nonempty _ (hr n).1 ⟨x n, mem_of_mem_nhds (hv n)⟩
  exact ⟨p, fun m ↦ hsub m ((mem_iInter.mp hp' m).resolve_right
    fun hn' ↦ hn' (subset_closure hp))⟩

namespace CoverGames.CompactBounds

/-- At cardinality ℵ₁ the k-cover hypotheses supply Lindelöfness, allowing
the sequence argument to bound every relatively compact subset. -/
theorem of_alephOne (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    CompactBounds X := by
  have : LindelofSpace X := menger_lindelof
    (point_of_finite_choices (k := .compact) (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton)
      (fun _ ↦ le_rfl) hm).selection
  intro B hb
  exact compact_of_sequence_bounds hr.finite.countable fun f hf ↦
    compact_of_tall_traces hm hr f (compactTraces.tall hf fun _ ↦
      SequenceLimits.subsequence_of_alephOne hsize hb)

/-- Compact neighbourhoods from the k-cover hypotheses at size ℵ₁. -/
theorem core_of_alephOne [CoreCompactSpace X] (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    WeaklyLocallyCompactSpace X :=
  (of_alephOne hsize hm hr).localCompact

/-- A countable cover by compact sets from relatively compact pieces at size ℵ₁. -/
theorem sigma_of_alephOne [SigmaRelative X] (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    SigmaCompactSpace X :=
  (of_alephOne hsize hm hr).sigma

/-- A Markov strategy yields a cofinal sequence of compact sets at size ℵ₁. -/
theorem hemi_of_alephOne (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (hm : Wins .compact .fin .current X) (hr : Wins .compact .one .sequence X) :
    CompactTests.Hemicompact X :=
  (of_alephOne hsize hm.strategic hr).hemi hm

end CoverGames.CompactBounds

end TopologyByExample
