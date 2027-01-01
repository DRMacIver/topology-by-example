/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottAntichainLayers
import all TopologyByExample.Wip.ScottPrincipalIdeals
import all TopologyByExample.Wip.ScottUniversalSequence

/-!
# Compact antichains without countable order tests

In a first-countable locally compact Scott dcpo with an unbounded
sequence converging to every point, each sufficiently late term
dominates a compact antichain of size at least continuum in any given
nonempty open set, on which countably many opens cannot detect the order.

The countable ordinal ranks and finite-chain selection are adapted from
He and Zhang as in `ScottPrincipalIdeals`. Here we restrict the points
at each layer and let their upper cones cover a later layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SecondScott

namespace TopologyByExample.OpenProblems.Scott6120.Antichains

variable {X : Type} [TopologicalSpace X]

variable [DSpace X] [ScottTopologySpace X] [FirstCountableTopology X]

/-- One point per layer suffices, provided every large compact
antichain below that point in the given open set admits countable tests. -/
theorem nested {V : Set X} (K : ℕ → Set X) (hk : ∀ i, IsCompact (K i))
    (ht : ∀ i, K (i + 1) ⊆ interior (K i)) (hv : ∀ i, K i ⊆ V)
    (hne : ∀ i, ∃ x ∈ K i, ¬ Obstruction V x) :
    ∃ p, ∀ i, p ∈ saturation (K i) := by
  classical
  have : T0Space X := DSpace.t0
  choose c hc hgood using hne
  choose M a C D hsub hcov ha hC hcmp hmem hcut using layer K hk ht hv c hgood
  have hmin (i) : ∀ x ∈ K (i + 2) ∩ pool c, ∃ y ∈ M i, SpecLE y x :=
    fun _ h ↦ mem_saturation_iff.mp (hcov i h)
  have hm (i) : (M i).Nonempty := by
    obtain ⟨x, hx, -⟩ := hmin i (c (i + 2)) ⟨hc _, _, specLE_refl _⟩
    exact ⟨x, hx⟩
  have h0 (α) := ScottIdeals.ranks c K M hk ht hm
    (fun i _ hx ↦ ⟨(hsub i hx).1.1, (hsub i hx).2⟩) 2 hmin α 0
  obtain ⟨b, ho, hget⟩ := flatten a ha
  -- A recorded open is missed by the current entry. Its complement
  -- forces the desired memberships at every possible minimal limit.
  have record (i j : ℕ) (x : X) : ∃ n : ℕ, x ∈ M i →
      x ∉ C i n ∧ ∀ z ∈ mins (K i), z ∉ C i n → z ∈ D i j ∧ (x ∈ b j → z ∈ b j) := by
    by_cases hx : x ∈ M i
    · by_cases h : x ∈ b j
      · obtain ⟨n, hn, hs⟩ := hcut i x hx j _ (ho j) h
        exact ⟨n, fun _ ↦ ⟨hn, fun _ hz h' ↦ ⟨(hs ⟨hz,h'⟩).1, fun _ ↦ (hs ⟨hz,h'⟩).2⟩⟩⟩
      obtain ⟨n, hn, hs⟩ := hcut i x hx j _ isOpen_univ (mem_univ x)
      exact ⟨n, fun _ ↦ ⟨hn, fun _ hz h' ↦ ⟨(hs ⟨hz,h'⟩).1, fun h' ↦ (h h').elim⟩⟩⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  choose s hs using record
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (ℕ × Bool)
  let cert i j x := e (s i j x, decide (x ∈ b j))
  obtain ⟨k, f, hki, hf, hc'⟩ := fusion SpecLE M cert (survivors M) (survivors_antitone M)
    h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i + 1))
  have lim (i : ℕ) : ∃ z ∈ M (k i), ∀ j, z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j := by
    have hev : ∀ᶠ n in atTop, f n i ∈ mins (K (k i)) :=
      (hf i).mono fun _ h ↦ (hsub _ h.1).1
    obtain ⟨z, hz, hcl⟩ := (compact_mins (hk (k i))).exists_mapClusterPt_of_frequently
      hev.frequently
    have agree (j) : z ∈ D (k i) j ∧ (z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j) := by
      obtain ⟨_, hcj⟩ := hc' i j
      obtain ⟨r, hr, hr'⟩ := ((hf i).and hcj).exists
      have fixed : ∀ᶠ n in atTop, s (k i) j (f n i) = s (k i) j (f r i) ∧
          (f n i ∈ b j ↔ f r i ∈ b j) := by
        filter_upwards [hcj] with n hn
        simpa only [Prod.mk.injEq, decide_eq_decide] using he (hn.trans hr'.symm)
      have hout : z ∉ C (k i) (s (k i) j (f r i)) := by
        intro h
        have hit := mapClusterPt_iff_frequently.mp hcl _ ((hC _ _).mem_nhds h)
        obtain ⟨n, hn, hfn, hn'⟩ := (hit.and_eventually ((hf i).and fixed)).exists
        exact (hs _ j _ hfn.1).1 (hn'.1.symm ▸ hn)
      obtain ⟨hd, hb⟩ := (hs _ j _ hr.1).2 z hz hout
      refine ⟨hd, fun h ↦ ?_, fun h ↦ ?_⟩
      · have hit := mapClusterPt_iff_frequently.mp hcl _ ((ho j).mem_nhds h)
        obtain ⟨n, hn, hn'⟩ := (hit.and_eventually fixed).exists
        exact fixed.mono fun _ h' ↦ h'.2.mpr (hn'.2.mp hn)
      obtain ⟨_, h₁, h₂⟩ := (h.and fixed).exists
      exact hb (h₂.2.mp h₁)
    exact ⟨z, hmem _ _ hz (fun j ↦ (agree j).1), fun j ↦ (agree j).2⟩
  choose z hz hz' using lim
  have row (i j : ℕ) (hij : i ≤ j) : ∀ᶠ n in atTop, SpecLE (f n i) (f n j) := by
    induction hij with
    | refl => exact Eventually.of_forall fun _ ↦ specLE_refl _
    | @step j _ ih => exact (ih.and (hf j)).mono fun _ h ↦ h.1.trans h.2.2
  have bound (i j : ℕ) (h : k i ≤ j) : SpecLE (z i) (z j) := by
    refine hcmp _ _ (hz i) _ (h.trans (hki j)) _ (hsub _ (hz j)) fun n hn ↦ ?_
    obtain ⟨l, hl⟩ := hget (k i) n
    rw [← hl] at hn ⊢
    refine (hz' j l).mpr ?_
    filter_upwards [row i j ((hki i).trans h), (hz' i l).mp hn] with r hr hr'
    exact specLE_iff_forall_isOpen.mp hr _ (ho l) hr'
  have hdir : DirectedOn SpecLE (range z) :=
    directedOn_range.mpr fun i j ↦
      ⟨max (k i) (k j), bound _ _ (le_max_left _ _), bound _ _ (le_max_right _ _)⟩
  obtain ⟨p, hp, -⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hdir
  have hant : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  exact ⟨p, fun i ↦ mem_saturation_iff.mpr
    ⟨z i, hant (hki i) (hsub _ (hz i)).1.1, hp.1 _ (mem_range_self _)⟩⟩

variable [LocallyCompactSpace X]

omit [DSpace X] [ScottTopologySpace X] in
/-- Compact sets with nonempty interiors, nested inside the given open
set and eventually inside each nonempty open set. -/
theorem compact_layers (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ K : ℕ → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, K (i+1) ⊆ interior (K i)) ∧
      (∀ i, K i ⊆ V) ∧ (∀ i, (interior (K i)).Nonempty) ∧
      ∀ W : Set X, IsOpen W → W.Nonempty → ∃ i, K i ⊆ W := by
  obtain ⟨U, hu, hn, hf⟩ := ScottLowerBounds.tests p
  let C := {K : Set X // IsCompact K ∧ K ⊆ V ∧ (interior K).Nonempty}
  have shrink (W : Set X) (hw : IsOpen W) (hs : W ⊆ V) (hne : W.Nonempty) (i : ℕ) :
      ∃ K : C, K.val ⊆ W ∩ U i := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨y, -, hy⟩ := hn i
    obtain ⟨j, hj⟩ := (((hp x).eventually (hw.mem_nhds hx)).and
      ((hp y).eventually ((hu i).mem_nhds hy))).exists
    obtain ⟨K, hK, hsub, hk⟩ := LocallyCompactSpace.local_compact_nhds _ _
      ((hw.inter (hu i)).mem_nhds (show p j ∈ W ∩ U i from hj))
    exact ⟨⟨K, hk, hsub.trans (inter_subset_left.trans hs), _,
      mem_interior_iff_mem_nhds.mpr hK⟩, hsub⟩
  obtain ⟨k, hk⟩ := shrink V hv Subset.rfl hne 0
  choose step hstep using fun (i : ℕ) (K : C) ↦
    shrink _ isOpen_interior (interior_subset.trans K.property.2.1) K.property.2.2 (i + 1)
  let K : ℕ → C := Nat.rec k step
  refine ⟨fun i ↦ (K i).val, fun i ↦ (K i).property.1,
    fun i _ hx ↦ (hstep i (K i) hx).1, fun i ↦ (K i).property.2.1,
    fun i ↦ (K i).property.2.2, ?_⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨j, hj⟩ := ((hp x).eventually (hw.mem_nhds hx)).exists
  obtain ⟨i, hi⟩ := hf W hw ⟨_, subset_closure (mem_range_self j), hj⟩
  refine ⟨i, Subset.trans ?_ hi⟩
  cases i with
  | zero => exact fun _ hx ↦ (hk hx).2
  | succ i => exact fun _ hx ↦ (hstep i (K i) hx).2

/-- Every nonempty open set contains a nonempty open set of upper
bounds of large compact antichains lacking countable tests. -/
theorem open_obstruction (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ x ∈ W, Obstruction V x := by
  obtain ⟨K, hk, ht, hV, hn, hf⟩ := compact_layers p hp hv hne
  by_contra! h
  have good (i) : ∃ c ∈ K i, ¬ Obstruction V c := by
    obtain ⟨c, hc, hgood⟩ := h _ (interior_subset.trans (hV i)) isOpen_interior (hn i)
    exact ⟨c, interior_subset hc, hgood⟩
  obtain ⟨z, hz⟩ := nested K hk ht hV good
  refine hb ⟨z, fun i ↦ specLE_iff_forall_isOpen.mpr ?_⟩
  intro W hw hx
  obtain ⟨j, hj⟩ := hf W hw ⟨_, hx⟩
  exact hz j W ⟨hw, hj⟩

/-- The same compact antichain witnesses both the cardinality lower bound
and failure of countable tests. In particular it is not second-countable. -/
theorem eventually_obstruction (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, ∃ A : Set X, IsCompact A ∧ A ⊆ V ∩ closure {p i} ∧
      IsAntichain SpecLE A ∧ continuum ≤ #A ∧ ¬ Tests A ∧ ¬ SecondCountableTopology A := by
  obtain ⟨W, -, hw, ⟨x, hx⟩, h⟩ := open_obstruction p hp hb hv hne
  filter_upwards [(hp x).eventually (hw.mem_nhds hx)] with i hi
  obtain ⟨A, hk, hs, ha, hsize, hn⟩ := h _ hi
  exact ⟨A, hk, hs, ha, hsize, hn, fun _ ↦ hn (tests_of_secondCountable ha)⟩

/-- A first-countable locally compact Scott dcpo is sober provided every
bounded compact antichain of size at least continuum admits countable
tests for its specialisation order. -/
theorem soberSpace (h : ∀ A : Set X, IsCompact A → IsAntichain SpecLE A →
    (∃ x, ∀ y ∈ A, SpecLE y x) → continuum ≤ #A → Tests A) : SoberSpace X := by
  by_contra hs
  obtain ⟨S, -, hi, _, _, _, _, _, htop, -⟩ := ScottLowerBounds.separable_counterexample hs
  have : IrreducibleSpace S := Subtype.irreducibleSpace hi
  obtain ⟨x, p, -, -, hp, -⟩ := ScottLowerBounds.universal_obstruction htop
  have hb : ¬ ∃ z, ∀ i, SpecLE (p i) z := by
    rintro ⟨z, hz⟩
    exact htop ⟨z, fun y ↦ isClosed_closure.mem_of_tendsto (hp y) (Eventually.of_forall hz)⟩
  obtain ⟨i, A, hk, hsub, ha, hsize, hn, -⟩ :=
    (eventually_obstruction p hp hb isOpen_univ ⟨x, mem_univ _⟩).exists
  have hanti : IsAntichain SpecLE (Subtype.val '' A) := by
    rintro _ ⟨a, ha', rfl⟩ _ ⟨b, hb', rfl⟩ hne hab
    exact ha ha' hb' (fun he ↦ hne (congrArg Subtype.val he)) (specLE_iff_specializes.mpr
      (IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hab)))
  have hbound : ∃ z : X, ∀ y ∈ Subtype.val '' A, SpecLE y z := by
    refine ⟨(p i).val, ?_⟩
    rintro _ ⟨a, ha', rfl⟩
    exact (show SpecLE a (p i) from (hsub ha').2).map continuous_subtypeVal
  obtain ⟨b, ho, he⟩ := h _ (hk.image continuous_subtypeVal) hanti hbound
    (by rwa [mk_image_eq Subtype.val_injective])
  exact hn ⟨fun n ↦ Subtype.val ⁻¹' b n, fun n ↦ (ho n).preimage continuous_subtypeVal,
    fun _ ha _ hb hxy ↦ Subtype.ext (he _ (mem_image_of_mem _ ha) _ (mem_image_of_mem _ hb) hxy)⟩

end TopologyByExample.OpenProblems.Scott6120.Antichains
