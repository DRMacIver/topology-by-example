/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Data.Bool.Set
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Instances.ENat
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer033
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer063
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part04
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part05
public import TopologyByExample.OpenProblems.Resolved.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.RecentProgress2Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer065`

DAG-level domain-clustered bundle of 19 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Comfort.lean
section _Consolidated_001

/-!
# The group and space preorders for ultrafilter compactness differ

We give negative answers to Comfort’s Questions 1A.4 and 1A.5 in *Open Problems
in Topology* (1990), Ch. 21, p. 318. The witness is βℕ with one weak P-point p
deleted. This is q-compact whenever no map on ℕ carries q to p. It fails to be
p-compact, as witnessed by the sequence of principal ultrafilters.

The key is to arrange that every q-compact group is p-compact despite this
obstruction. Enumerate all words in countably many generators, repeating every
word infinitely often. For each pair failing the group implication choose a
witness sequence and evaluate the words in the compact completion of its group.
Closing the diagonal image of the free group in the product gives a separable
compact group B. Write d for the word sequence in B and s for the generators.
If the q-limit of d is the p-limit of s, that pair cannot have a witness.

We choose p so that *every* point of B is a q-limit of d for some q admitting
no map to p. A maximal filter of sets with dense image gives a choice of free
ultrafilter r(x) above each point x. For each A in r(x), arbitrarily near x
there are open patches on which A belongs to every chosen ultrafilter. Average
this choice along translates of one ultrafilter u approaching the identity
through all dense open sets. For any map h on ℕ the projected ultrafilters on
an open patch may be constant principal ultrafilters. On the union of these
patches the values are determined by countably many traces on d. Outside its
closure they are free, so any weak P-point attained as their limit must occur
already on the countable dense sequence. These two cases exclude at most
continuum many weak P-points, simultaneously for all translations and all h.

The proof uses the linked matrix in LinkedFilters, the weak P-point lemmas of
TbeOp0276, and the compact completion of TbeOp0898. For background on comparing
the space and Rudin–Keisler preorders see S. García-Ferreira, *Three orderings
on β(ω) ∖ ω*, Topology Appl. 50 (1993), 199–216 (abstract consulted).

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Comfort
open TopologyByExample.SetTheory TbeOp0276

section WeakPoints
open LinkedFilters LinkedMatrix

/-- The row construction can realize any prescribed ultrafilter on the row indices.
The linked matrix realizes every admissible pattern infinitely often on every row. -/
private theorem project_weak (e : Ground ≃ ℕ) (v : Ultrafilter ℕ) :
    ∃ p : Ultrafilter ℕ, IsWeakPUltra p ∧ p.map (Prod.fst ∘ e.symm) = v := by
  let F := (v : Filter ℕ).bind fun r ↦ map (Prod.mk r) (cofinite : Filter Node)
  have hF : Independent rowEntry F univ := by
    intro p _
    apply frequently_mem_iff_neBot.mp
    apply frequently_iff_forall_eventually_exists_and.mpr
    intro q hq
    change ∀ᶠ r in (v : Filter ℕ), {z : Node | q (r, z)}ᶜ.Finite at hq
    obtain ⟨r, hr⟩ := hq.exists
    obtain ⟨z, hz, hzq⟩ :=
      ((row_pattern_infinite r p.columns p.rows p.degree p.admissible).sdiff hr).nonempty
    exact ⟨(r,z), hz, by simpa using hzq⟩
  obtain ⟨u, hu, hOK⟩ := exists_ok_ultrafilter rowEntry (fun x y _ _ h ↦ rowEntry_mono x y h)
    row_finite_excess_intersection F hF cardinal_index
  have : Uncountable Index := aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact aleph0_lt_continuum)
  refine ⟨u.map e, ⟨?_, IsOKUltrafilter.exists_mem_not_mem (hOK.map_equiv e)⟩, ?_⟩
  · intro s hs
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), ((e ∘ Prod.mk r) ⁻¹' s)ᶜ.Finite
    exact Eventually.of_forall fun r ↦ by
      simpa only [preimage_compl] using
        (mem_cofinite.mp hs).preimage (e.injective.comp (Prod.mk_right_injective r)).injOn
  · rw [Ultrafilter.map_map, comp_assoc, Equiv.symm_comp_self, comp_id]
    apply Ultrafilter.eq_of_le
    intro s hs
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), {z : Node | r ∈ s}ᶜ.Finite
    filter_upwards [hs] with r hr
    simp only [hr, ofPred_true, compl_univ, finite_empty]

/-- No family of at most continuum many ultrafilters exhausts the weak P-points. -/
private theorem fresh_weak {ι : Type} (hι : #ι ≤ 𝔠) (bad : ι → Ultrafilter ℕ) :
    ∃ p : Ultrafilter ℕ, IsWeakPUltra p ∧ ∀ i, bad i ≠ p := by
  let e : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm))
  have hns : ¬ Surjective fun i ↦ (bad i).map (Prod.fst ∘ e.symm) := by
    intro hs
    have h := (mk_le_of_surjective hs).trans hι
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
    exact (cantor 𝔠).not_ge h
  unfold Surjective at hns
  push Not at hns
  obtain ⟨v, hv⟩ := hns
  obtain ⟨p, hp, he⟩ := project_weak e v
  exact ⟨p, hp, fun i hi ↦ hv i (hi ▸ he)⟩

end WeakPoints

section Section
variable {B : Type} [TopologicalSpace B]

/-- A maximal filter all of whose members have dense image. -/
private theorem dense_filter (d : ℕ → B)
    (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ F : Filter ℕ, F ≤ cofinite ∧
      Minimal (fun F : Filter ℕ ↦ ∀ S ∈ F, Dense (d '' S)) F := by
  refine zorn_ge_nonempty₀ {F : Filter ℕ | ∀ S ∈ F, Dense (d '' S)} ?_ cofinite ?_
  · intro c hc hchain y hy
    have : Nonempty c := ⟨⟨y, hy⟩⟩
    have hdir : Directed (· ≥ ·) (fun g : c ↦ g.val) := by
      intro i j
      rcases hchain.total i.property j.property with hij | hji
      · exact ⟨j, hij, le_rfl⟩
      · exact ⟨i, le_rfl, hji⟩
    refine ⟨⨅ g : c, g.val, ?_, fun z hz ↦ iInf_le (fun g : c ↦ g.val) ⟨z, hz⟩⟩
    intro S hS
    obtain ⟨g, hg⟩ := (mem_iInf_of_directed hdir S).mp hS
    exact hc g.property S hg
  · intro S hS
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨n, hn, hnS⟩ := ((hd U hU hne).sdiff (mem_cofinite.mp hS)).nonempty
    exact ⟨d n, hn, n, by simpa using hnS, rfl⟩

/-- A section of the extension to βℕ can be chosen so that inverse images of
clopens have dense interior relative to their closure. -/
private theorem dense_section (d : ℕ → B)
    (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ r : B → Ultrafilter ℕ, (∀ x, IsFreeUltrafilter (r x)) ∧
      (∀ x, Tendsto d (r x : Filter ℕ) (𝓝 x)) ∧
      ∀ A : Set ℕ, {x | A ∈ r x} ⊆ closure (interior {x | A ∈ r x}) := by
  obtain ⟨F, hF, hden, hmin⟩ := dense_filter d hd
  have aux (x : B) : ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ F ⊓ comap d (𝓝 x) := by
    apply exists_ultrafilter_iff.mpr
    apply inf_neBot_iff.mpr
    intro S hS T hT
    obtain ⟨U, hU, hu⟩ := hT
    obtain ⟨_, ⟨n, hn, rfl⟩, hdn⟩ := (hden S hS).inter_nhds_nonempty hU
    exact ⟨n, hn, hu hdn⟩
  choose r hr using aux
  have ht (x) : Tendsto d (r x : Filter ℕ) (𝓝 x) :=
    map_le_iff_le_comap.mpr ((hr x).trans inf_le_right)
  have hf (x) : (r x : Filter ℕ) ≤ F := (hr x).trans inf_le_left
  refine ⟨r, fun x ↦ (hf x).trans hF, ht, ?_⟩
  intro A x hx
  apply mem_closure_iff.mpr
  intro U hU hxU
  let T := A ∩ d ⁻¹' U
  have hT : T ∈ r x := inter_mem hx (ht x (hU.mem_nhds hxU))
  have hfail : ¬ ∀ S ∈ F ⊓ 𝓟 Tᶜ, Dense (d '' S) := by
    intro h
    have hl := hmin h inf_le_left
    exact compl_notMem hT (hf x (hl (mem_inf_of_right (mem_principal_self _))))
  push Not at hfail
  obtain ⟨S, hS, hs⟩ := hfail
  rw [dense_iff_inter_open] at hs
  push Not at hs
  obtain ⟨V, hV, hne, hVS⟩ := hs
  have hsub (y) (hy : y ∈ V) : T ∈ r y := by
    apply mem_of_superset (inter_mem (hf y (mem_inf_principal.mp hS))
      (show d ⁻¹' V ∈ r y from ht y (hV.mem_nhds hy)))
    intro n hn
    by_contra hnt
    exact (not_nonempty_iff_eq_empty.mpr hVS) ⟨d n, hn.2, n, hn.1 hnt, rfl⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨n, hn, hdV⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hsub y hy)
    (show d ⁻¹' V ∈ r y from ht y (hV.mem_nhds hy)))
  exact ⟨d n, hn.2, mem_interior_iff_mem_nhds.mpr
    (mem_of_superset (hV.mem_nhds hdV) fun z hz ↦ mem_of_superset (hsub z hz) inter_subset_left)⟩

/-- A fixed ultrafilter approaching a point through every dense open set. -/
private theorem through_dense (a : B) : ∃ u : Ultrafilter B,
    (u : Filter B) ≤ 𝓝 a ∧ ∀ U : Set B, IsOpen U → Dense U → U ∈ u := by
  let F : Filter B := {
    sets := {S | ∃ U : Set B, IsOpen U ∧ Dense U ∧ U ⊆ S}
    univ_sets := ⟨univ, isOpen_univ, dense_univ, Subset.rfl⟩
    sets_of_superset := by
      rintro S T ⟨U, hU, hu, huS⟩ hST
      exact ⟨U, hU, hu, huS.trans hST⟩
    inter_sets := by
      rintro S T ⟨U, hU, hu, huS⟩ ⟨V, hV, hv, hvT⟩
      exact ⟨U ∩ V, hU.inter hV, hu.inter_of_isOpen_left hv hU, inter_subset_inter huS hvT⟩ }
  have hF : (F ⊓ 𝓝 a).NeBot := by
    apply inf_neBot_iff.mpr
    rintro _ ⟨U, _, hu, hUS⟩ T hT
    exact (hu.inter_nhds_nonempty hT).mono (inter_subset_inter hUS Subset.rfl)
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hF
  exact ⟨u, hu.trans inf_le_right, fun U hU h ↦
    (hu.trans inf_le_left) (show U ∈ F from ⟨U, hU, h, Subset.rfl⟩)⟩

/-- Any pairwise disjoint family of open sets can be labelled correctly on its
union from only the traces of the sets on a countable dense sequence. -/
private def decode (d : ℕ → B) (C : ℕ → Set ℕ) (x : B) : ℕ := by
  classical
  exact if h : ∃ n, x ∈ closure (d '' C n) then h.choose else 0

private theorem decode_open {d : ℕ → B} (hd : DenseRange d) (V : ℕ → Set B)
    (ho : ∀ i, IsOpen (V i)) (hsep : ∀ i j x, x ∈ V i → x ∈ V j → i = j)
    {n : ℕ} {x : B} (hx : x ∈ V n) :
    decode d (fun i ↦ d ⁻¹' V i) x = n := by
  classical
  have hex : ∃ i, x ∈ closure (d '' (d ⁻¹' V i)) := by
    refine ⟨n, ?_⟩
    rw [image_preimage_eq_inter_range]
    exact (ho n).inter_closure ⟨hx, hd x⟩
  unfold decode
  rw [dite_eq_left hex]
  obtain ⟨y, hy, m, hm, rfl⟩ := mem_closure_iff.mp hex.choose_spec (V n) (ho n) hx
  exact hsep _ n _ hm hy

private theorem dense_or_outside (V : Set B) : Dense (V ∪ (closure V)ᶜ) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  by_cases h : x ∈ closure V
  · exact (mem_closure_iff.mp h _ hU hx).mono (inter_subset_inter Subset.rfl subset_union_left)
  · exact ⟨x, hx, .inr h⟩

/-- Translate a single ultrafilter through the section. A projection h on the
naturals may be locally constant on part of the base. On that part its limit is
coded by countably many traces on d. Outside the closure of that part, it varies
among free ultrafilters and weak P-points must occur already on d. -/
private theorem avoid_projection (d : ℕ → B) (hd : DenseRange d)
    (r : B → Ultrafilter ℕ)
    (hr : ∀ A : Set ℕ, {x | A ∈ r x} ⊆ closure (interior {x | A ∈ r x}))
    (u : Ultrafilter B) (hu : ∀ U : Set B, IsOpen U → Dense U → U ∈ u)
    (p : Ultrafilter ℕ) (hp : IsWeakPUltra p)
    (hc : ∀ C, u.map (decode d C) ≠ p)
    (h : ℕ → ℕ) (hb : ∀ n, (r (d n)).map h ≠ p) (e : B ≃ₜ B) :
    (u.bind (r ∘ e)).map h ≠ p := by
  classical
  intro he
  let V (i : ℕ) := interior {x | h ⁻¹' {i} ∈ r x}
  let W := ⋃ i, V i
  have ho : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_interior
  have hval (x) (i) (hx : x ∈ V i) : (r x).map h = pure i := by
    apply Ultrafilter.eq_of_le
    intro S hS
    exact mem_of_superset (show {i} ∈ (r x).map h from
      show x ∈ {z | h ⁻¹' {i} ∈ r z} from interior_subset hx)
      (singleton_subset_iff.mpr hS)
  have hsep (i j : ℕ) (x : B) (hi : x ∈ e ⁻¹' V i) (hj : x ∈ e ⁻¹' V j) : i = j :=
    Ultrafilter.pure_injective ((hval _ _ hi).symm.trans (hval _ _ hj))
  by_cases hW : e ⁻¹' W ∈ u
  · apply hc (fun i ↦ d ⁻¹' (e ⁻¹' V i))
    rw [← he]
    apply Ultrafilter.eq_of_le
    intro S hS
    change {x | S ∈ (r (e x)).map h} ∈ u at hS
    apply mem_of_superset (inter_mem hW hS)
    rintro x ⟨hx, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    have hs' : S ∈ (r (e x)).map h := hs
    rw [hval _ i hi] at hs'
    change decode d (fun i ↦ d ⁻¹' (e ⁻¹' V i)) x ∈ S
    rw [decode_open hd (fun i ↦ e ⁻¹' V i)
      (fun _ ↦ isOpen_interior.preimage e.continuous) hsep (n := i) hi]
    exact hs'
  have hout : e ⁻¹' (closure W)ᶜ ∈ u := by
    rw [preimage_compl, e.preimage_closure]
    have hU := hu _ ((ho.preimage e.continuous).union isClosed_closure.isOpen_compl)
      (dense_or_outside (e ⁻¹' W))
    exact (Ultrafilter.union_mem_iff.mp hU).resolve_left hW
  have hfree (x) (hx : x ∈ (closure W)ᶜ) : IsFreeUltrafilter ((r x).map h) := by
    apply (free_or_pure _).resolve_right
    rintro ⟨n, hn⟩
    have hn' : {n} ∈ (r x).map h := by rw [hn]; simp only [Ultrafilter.mem_pure, mem_singleton_iff]
    exact hx (closure_mono (subset_iUnion V n) (hr (h ⁻¹' {n}) hn'))
  obtain ⟨y, hy⟩ := Ultrafilter.nonempty_of_mem hout
  obtain ⟨m, hm⟩ := hd.exists_mem_open isClosed_closure.isOpen_compl
    (show (closure W)ᶜ.Nonempty from ⟨e y, hy⟩)
  let a (n : ℕ) := if d n ∈ (closure W)ᶜ then n else m
  have ha (n : ℕ) : d (a n) ∈ (closure W)ᶜ := by unfold a; split <;> assumption
  obtain ⟨S, hS, hmiss⟩ := hp.2 (fun n ↦ (r (d (a n))).map h)
    (fun n ↦ ⟨hfree _ (ha n), hb _⟩)
  rw [← he] at hS
  change {x | h ⁻¹' S ∈ r (e x)} ∈ u at hS
  obtain ⟨z, hz, hzs⟩ := Ultrafilter.nonempty_of_mem (inter_mem hout hS)
  obtain ⟨n, hn, hns⟩ := hd.exists_mem_open
    (isClosed_closure.isOpen_compl.inter isOpen_interior)
    (mem_closure_iff.mp (hr (h ⁻¹' S) hzs) (closure W)ᶜ isClosed_closure.isOpen_compl hz)
  have hbad := hmiss n
  rw [show a n = n from ite_eq_left hn] at hbad
  exact hbad (show d n ∈ {x | h ⁻¹' S ∈ r x} from interior_subset hns)

end Section

private def groupImp (p q : BetaNatRemainder) : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∀ t : ℕ → G, ∃ y : G, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
    ∀ t : ℕ → G, ∃ y : G, Tendsto t (p.val : Filter ℕ) (𝓝 y)

/-- If the implication fails, the generators and the enumerated words cannot
have the same respective limits in the compact completion of a counterexample. -/
private theorem separate {p q : BetaNatRemainder} (h : ¬groupImp p q)
    (w : ℕ → FreeGroup ℕ) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : FreeGroup ℕ →* K),
      ∀ b : K, Tendsto (fun n ↦ f (FreeGroup.of n)) (p.val : Filter ℕ) (𝓝 b) →
        Tendsto (fun n ↦ f (w n)) (q.val : Filter ℕ) (𝓝 b) → False := by
  unfold groupImp at h
  push Not at h
  obtain ⟨G, _, _, _, _, hq, t, ht⟩ := h
  have hc : CountablyCompactSpace G := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨z, hz⟩ := hq u
    exact ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
      ⟨q.val, Nat.cofinite_eq_atTop ▸ q.property, hz⟩⟩
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  let F := FreeGroup.lift t
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    i.comp F, fun b hp hq' ↦ ?_⟩
  obtain ⟨z, hz⟩ := hq (fun n ↦ F (w n))
  have he : b = i z := tendsto_nhds_unique hq' ((hi.continuous.tendsto z).comp hz)
  subst b
  apply ht z
  exact hi.tendsto_nhds_iff.mpr (by simpa only [MonoidHom.comp_apply, F,
    FreeGroup.lift_apply_of, comp_def] using hp)

private theorem enumerate_words : ∃ w : ℕ → FreeGroup ℕ,
    ∀ g : FreeGroup ℕ, {n | w n = g}.Infinite := by
  have : Countable (FreeGroup ℕ) := FreeGroup.toWord_injective.countable
  obtain ⟨e, he⟩ := exists_surjective_nat (FreeGroup ℕ)
  refine ⟨fun n ↦ e (Nat.unpair n).1, fun g ↦ ?_⟩
  obtain ⟨i, rfl⟩ := he g
  have hi : Injective (Nat.pair i) := by
    intro m n h
    simpa only [Nat.unpair_pair] using congrArg (fun t ↦ (Nat.unpair t).2) h
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  simp only [mem_ofPred_eq, Nat.unpair_pair]

/-- One compact group suffices to test all pairs. Take one separating coordinate
for each failing pair and close the image of the free group in their product. -/
private theorem universal_group :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (d s : ℕ → B),
      IsTopologicalGroup B ∧ CompactSpace B ∧ T2Space B ∧
      (∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) ∧
      ∀ (p q : BetaNatRemainder) (b : B), Tendsto s (p.val : Filter ℕ) (𝓝 b) →
        Tendsto d (q.val : Filter ℕ) (𝓝 b) → ∀ (G : Type) [Group G] [TopologicalSpace G],
        IsTopologicalGroup G → T2Space G →
        (∀ t : ℕ → G, ∃ y : G, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
        ∀ t : ℕ → G, ∃ y : G, Tendsto t (p.val : Filter ℕ) (𝓝 y) := by
  classical
  obtain ⟨w, hw⟩ := enumerate_words
  let I := {r : BetaNatRemainder × BetaNatRemainder // ¬groupImp r.1 r.2}
  choose K gk tk hk ck sk f hf using fun r : I ↦ separate r.property w
  let F : FreeGroup ℕ →* ∀ i, K i := MonoidHom.pi f
  let B := F.range.topologicalClosure
  have : CompactSpace B :=
    isCompact_iff_compactSpace.mp F.range.isClosed_topologicalClosure.isCompact
  let u : FreeGroup ℕ → B := inclusion subset_closure ∘ rangeFactorization F
  have hu : DenseRange u :=
    ((denseRange_inclusion_iff subset_closure).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  refine ⟨B, inferInstance, inferInstance, u ∘ w, u ∘ FreeGroup.of, inferInstance,
    inferInstance, inferInstance, ?_, ?_⟩
  · intro U hU hne
    obtain ⟨b, hb⟩ := hne
    obtain ⟨z, hz, g, rfl⟩ := mem_closure_iff.mp (hu b) U hU hb
    refine (hw g).mono ?_
    intro n hn
    change w n = g at hn
    change u (w n) ∈ U
    rwa [hn]
  · intro p q b hp hq
    change groupImp p q
    by_contra h
    let i : I := ⟨(p, q), h⟩
    have hcont : Continuous (fun z : B ↦ z.val i) :=
      (continuous_apply i).comp continuous_subtypeVal
    exact hf i (b.val i) ((hcont.tendsto b).comp hp) ((hcont.tendsto b).comp hq)

/-- Delete the weak P-point. Principal ultrafilters witness failure of p-compactness.
A q-limit at the missing point would give a Rudin–Keisler reduction. -/
private theorem not_space_imp {p q : BetaNatRemainder} (hp : IsWeakPUltra p.val)
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val) :
    ¬ ∀ (X : Type) [TopologicalSpace X], T35Space X →
      (∀ t : ℕ → X, ∃ y : X, Tendsto t (q.val : Filter ℕ) (𝓝 y)) →
      ∀ t : ℕ → X, ∃ y : X, Tendsto t (p.val : Filter ℕ) (𝓝 y) := by
  classical
  intro H
  let X := {u : Ultrafilter ℕ // u ≠ p.val}
  have hq (t : ℕ → X) : ∃ y : X, Tendsto t (q.val : Filter ℕ) (𝓝 y) := by
    let u (n : ℕ) := (t n).val
    have hn : q.val.bind u ≠ p.val := by
      intro he
      rcases weakP_bind_cases hp he.symm with h₁ | h₂
      · obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem h₁
        exact (t n).property hn
      let f (n : ℕ) := if e : ∃ k, u n = pure k then e.choose else 0
      apply h f
      rw [← he]
      have hf : q.val.map f = q.val.bind fun n ↦ pure (f n) := Ultrafilter.ext fun _ ↦ Iff.rfl
      rw [hf]
      refine TbeOp0276.bind_congr (Filter.mem_of_superset h₂ fun n hn ↦ ?_)
      have e : ∃ k, u n = pure k := hn
      exact (show pure (f n) = u n by simp only [f, e, dite_true]; exact e.choose_spec.symm)
    refine ⟨⟨q.val.bind u, hn⟩, tendsto_subtype_rng.mpr ?_⟩
    change Tendsto u (q.val : Filter ℕ) (𝓝 (q.val.bind u))
    rw [Tendsto, ← Ultrafilter.coe_map, ultrafilter_converges_iff]
    exact Ultrafilter.ext fun _ ↦ Iff.rfl
  let t : ℕ → X := fun n ↦ ⟨pure n, (ne_pure_of_free p.property n).symm⟩
  obtain ⟨y, hy⟩ := H X inferInstance hq t
  exact y.property (tendsto_nhds_unique (tendsto_subtype_rng.mp hy) p.val.tendsto_pure_self)

private theorem lift_order {B : Type} [Group B] [TopologicalSpace B] [IsTopologicalGroup B]
    (d : ℕ → B) (hd : ∀ U : Set B, IsOpen U → U.Nonempty → (d ⁻¹' U).Infinite) :
    ∃ p : BetaNatRemainder, IsWeakPUltra p.val ∧ ∀ b : B,
      ∃ q : BetaNatRemainder, Tendsto d (q.val : Filter ℕ) (𝓝 b) ∧
        ∀ f : ℕ → ℕ, q.val.map f ≠ p.val := by
  obtain ⟨r, hfree, ht, hr⟩ := dense_section d hd
  obtain ⟨u, h1, hu⟩ := through_dense (1 : B)
  let I := (ℕ → Set ℕ) ⊕ ((ℕ → ℕ) × ℕ)
  have hI : #I ≤ 𝔠 := by
    unfold I
    rw [mk_sum, mk_prod, lift_id, lift_id, lift_id, lift_id, mk_nat]
    calc
      _ ≤ 𝔠 + 𝔠 * ℵ₀ := add_le_add LinkedFilters.sequences_cardinal_le
        (mul_le_mul_left selfMaps_cardinal_le _)
      _ = _ := by rw [continuum_mul_aleph0, add_eq_self aleph0_le_continuum]
  let bad : I → Ultrafilter ℕ := Sum.elim (fun C ↦ u.map (decode d C))
    (fun v ↦ (r (d v.2)).map v.1)
  obtain ⟨p, hp, hb⟩ := fresh_weak hI bad
  refine ⟨⟨p, hp.1⟩, hp, fun b ↦ ?_⟩
  let e := Homeomorph.mulLeft b
  let q := u.bind (r ∘ e)
  have hq : IsFreeUltrafilter q := by
    intro S hS
    change ∀ᶠ x in (u : Filter B), S ∈ r (e x)
    exact Eventually.of_forall fun x ↦ hfree _ hS
  have hd' : DenseRange d := by
    intro x
    apply mem_closure_iff.mpr
    intro U hU hx
    obtain ⟨n, hn⟩ := (hd U hU ⟨x, hx⟩).nonempty
    exact ⟨d n, hn, mem_range_self n⟩
  refine ⟨⟨q, hq⟩, ?_, fun f ↦ avoid_projection d hd' r hr u hu p hp
    (fun C ↦ hb (.inl C)) f (fun n ↦ hb (.inr (f, n))) e⟩
  intro S hS
  obtain ⟨U, hUS, hU, hbU⟩ := mem_nhds_iff.mp hS
  have hU' : e ⁻¹' U ∈ u :=
    h1 ((hU.preimage e.continuous).mem_nhds (show e 1 ∈ U by simpa [e] using hbU))
  change ∀ᶠ x in (u : Filter B), d ⁻¹' S ∈ r (e x)
  filter_upwards [hU'] with x hx
  exact ht _ (mem_of_superset (hU.mem_nhds hx) hUS)

open TopologicalGroups

/-- The group implication holds for a pair for which the space implication fails. -/
theorem op0689 : ¬ ComfortSpaceOrderEqualsGroupOrder := by
  intro H
  obtain ⟨B, _, _, d, s, _, _, _, hd, h⟩ := universal_group
  obtain ⟨p, hp, hq⟩ := lift_order d hd
  obtain ⟨q, hlim, hf⟩ := hq (p.val.map s).lim
  exact not_space_imp hp (q := q) hf (H p q (h p q _ (p.val.map s).le_nhds_lim hlim))

/-- The same pair rules out closed embeddings into q-compact groups. -/
theorem op2448 : ¬ ComfortClosedEmbeddingIntoQCompactGroup := by
  intro H
  apply op0689
  intro p q h X _ hX hq t
  obtain ⟨G, _, _, ht, hT, hG, f, hf⟩ := H q X hX hq
  obtain ⟨z, hz⟩ := h G ht hT hG (f ∘ t)
  obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto hz
    (Eventually.of_forall fun n ↦ mem_range_self (t n))
  exact ⟨x, hf.tendsto_nhds_iff.mpr hz⟩

/-- Question 1A.6 is conditional on equality of the preorders. The counterexample
to 1A.4 rules out that hypothesis. No embedding theorem is asserted here. -/
theorem op3260 :
    Opit1GeneralContinuaAlgCp.ComfortSpaceOrderEqGroupOrderImpliesClosedEmbedding :=
  fun h ↦ (op0689 h).elim

end TopologyByExample.OpenProblems.Solutions.Comfort

end

end _Consolidated_001

-- Source: TbeOp0421.lean
section _Consolidated_002

/-!
# TBE-OP-0421: Michael's selection theorem fails for convex `G_δ` targets

Filippov's counterexample (Comment. Math. Univ. Carolin. 45 (2004), 735–737), in the
product-of-simplices variant formalized in `Solutions/TbeOp0153.lean`, refutes both
`MichaelSelectionConvexGDelta` and its compact-metric variant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0421

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0153

/-- Convexity in the `t • x + (1 - t) • y` form, from the `(1 - t) • x + t • y` form. -/
theorem convex_swap {V : Type} [AddCommGroup V] [Module ℝ V] {C : Set V}
    (h : RecentProgress2.IsRealConvex C) : Opit1GeneralContinuaAlgCp.IsRealConvex C := by
  intro x hx y hy t h0 h1
  have := h x hx y hy (1 - t) (by linarith) (by linarith)
  simpa only [sub_sub_cancel] using this

/-- Verified resolution of TBE-OP-0421. -/
public theorem disproved : ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

/-- The compact metrizable variant (Remark 3.5) fails by the same example. -/
public theorem disproved_compactMetric :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDeltaCompactMetric := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0421

end _Consolidated_002

-- Source: TbeOp0627.lean
section _Consolidated_003

/-!
# A realcompact non-Lindelöf space with Lindelöf function space

Masami Sakai constructed a variable-height subspace of the product of a second-countable
space and the first uncountable ordinal. Finite-tuple approximation by ordinal truncation
yields the Lindelöf property for its pointwise function space. Since the domain is
realcompact, its identity map also realizes its Hewitt realcompactification.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0627

open Topology Set Function

/-- The pointwise function space of Sakai's domain is Lindelöf for any height function. -/
theorem lindelof_cp (φ : ℝ → OmegaOne) : LindelofSpace (CpSpace (SakaiOrdinal.X φ)) := by
  let : Nonempty (SakaiOrdinal.X φ) := ⟨⟨(0, φ 0), le_rfl⟩⟩
  apply CpReflection.lindelof
  intro F
  obtain ⟨r, hr, -, E, hE⟩ := SakaiOrdinal.exists_reflection φ F
  exact ⟨r, hr, E, hE⟩

/-- Negative answer to TBE-OP-0627. -/
theorem disproved : ¬ CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof := by
  intro h
  obtain ⟨φ, hφ⟩ := SakaiOrdinal.exists_height
  have := SakaiOrdinal.realcompact φ
  exact SakaiOrdinal.not_lindelof φ hφ (h _ inferInstance this (lindelof_cp φ))

/-- The same realcompact domain disproves TBE-OP-0841, taking its identity embedding. -/
theorem disproved_hewitt :
    ¬ TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof := by
  intro h
  apply disproved
  intro X _ hX hR hL
  exact h X X id hX hL hX hR IsEmbedding.id (by simp) (fun f => ⟨f, fun _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0627

end

end _Consolidated_003

-- Source: TbeOp0809.lean
section _Consolidated_004

/-!
# Normality of the Wijsman hyperspace

A nonseparable metric space would contain an uncountable uniformly separated set.
The obstruction proved in the supporting files applies to such a set with *all*
ambient distance probes. For the metrizability conclusion we restrict the distance
functions to a countable dense set.

The questions are from Jiling Cao, *Three open problems on the Wijsman topology*,
Problems 2.1 and 2.2 and Question 2.5. See the tails argument of Hernández-Gutiérrez
and Szeptycki (arXiv:1312.1705) for related results under additional hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Metric Set Topology TopologicalSpace Filter Function

/-- If there is no separated family indexed by the countable ordinals, there are
countable nets at arbitrarily small radii. -/
theorem separable_of_no_net (X : Type) [MetricSpace X] (h : Spaced O X → False) :
    SeparableSpace X := by
  have nets (r : ℝ) (hr : 0 < r) :
      ∃ N : Set X, N.Countable ∧ ∀ x, ∃ y ∈ N, dist x y < r := by
    by_contra! hn
    obtain ⟨a, ha⟩ := select (fun x : X ↦ {x}) (fun _ ↦ countable_singleton _)
      (fun _ N x ↦ ∀ y ∈ N, r ≤ dist x y) (fun _ N ↦ hn N)
    have sep {i j : O} (hij : i < j) : r ≤ dist (a j) (a i) :=
      ha j _ (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, rfl⟩⟩)
    refine h ⟨a, r, hr, ?_⟩
    intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · rw [dist_comm]
      exact sep h'
    · exact sep h'
  choose S hs hd using fun n : ℕ ↦ nets (1 / (n + 1)) (by positivity)
  refine ⟨⋃ n, S n, countable_iUnion hs, fun x ↦ Metric.mem_closure_iff.mpr ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨y, hy, hd'⟩ := hd n x
  exact ⟨y, mem_iUnion.mpr ⟨n, hy⟩, hd'.trans hn⟩

/-- TBE-OP-0809. Normality of the Wijsman hyperspace implies separability. -/
theorem normal_implies_separable : QagtPartQ2.CaoWijsmanNormalIffSeparableMetric := by
  intro X _ hn
  exact separable_of_no_net X (no_net hn)

/-- TBE-OP-1834. This specialization requires no extra use of uniform discreteness. -/
theorem uniformly_discrete :
    QagtPartQ2.CaoUniformlyDiscreteNonSeparableWijsmanNonNormal := by
  intro X _ _ h hn
  exact h (normal_implies_separable X hn)

/-- The coordinates indexed by a countable dense subset give a metrizable presentation. -/
theorem separable_metrizable (X : Type) [MetricSpace X] [SeparableSpace X] :
    @MetrizableSpace (VietorisHyperspace X) (QagtPartQ2.wijsmanTopology X) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  let φ (A : VietorisHyperspace X) (i : ↥D) := infDist i.val A.val
  have hφ : Injective φ := by
    intro A B h
    have hden : DenseRange (Subtype.val : ↥D → X) := by simpa only [DenseRange,
        Subtype.range_coe_subtype, ofPred_mem_eq] using hd
    have eq := hden.equalizer (continuous_infDist_pt A.val) (continuous_infDist_pt B.val) h
    apply Subtype.ext
    ext x
    rw [A.property.1.mem_iff_infDist_zero A.property.2,
      B.property.1.mem_iff_infDist_zero B.property.2, congrFun eq x]
  let t := induced φ inferInstance
  have eqt : QagtPartQ2.wijsmanTopology X = t := by
    apply le_antisymm
    · let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
      exact continuous_iff_le_induced.mp (continuous_pi fun i : ↥D ↦ eval_cont i.val)
    · let : TopologicalSpace (VietorisHyperspace X) := t
      apply continuous_iff_le_induced.mp
      apply continuous_pi
      intro x
      let ev (y : X) (A : VietorisHyperspace X) := infDist y A.val
      have hu : TendstoUniformly ev (ev x) (𝓝 x) := by
        apply Metric.tendstoUniformly_iff.mpr
        intro ε hε
        filter_upwards [ball_mem_nhds x hε] with y hy
        intro A
        apply lt_of_le_of_lt ((lipschitz_infDist_pt A.val).dist_le_mul x y)
        simpa only [NNReal.coe_one, one_mul, dist_comm] using (mem_ball.mp hy)
      have hv : Continuous (ev x) := hu.continuous
        ((mem_closure_iff_frequently.mp (hd x)).mono fun y hy ↦
          (continuous_apply (⟨y, hy⟩ : ↥D)).comp (continuous_induced_dom (f := φ)))
      exact hv.congr fun A ↦ ((isGLB_infDist A.property.2).csInf_eq (A.property.2.image _)).symm
  rw [eqt]
  exact (IsEmbedding.induced hφ).metrizableSpace

/-- TBE-OP-0725. Normality of the Wijsman hyperspace is equivalent to metrizability. -/
theorem normal_iff_metrizable :
    SpmAndArxivSurveys.CaoDiMaioMeccarielloWijsmanNormalIffMetrizable := by
  intro X _
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  obtain ⟨e⟩ := TbeOp2536.same_hyperspace X
  constructor
  · intro hn
    have := normal_implies_separable X e.symm.normalSpace
    have := separable_metrizable X
    exact e.symm.isEmbedding.metrizableSpace
  · intro h
    infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end

end _Consolidated_004

-- Source: TbeOp1062.lean
section _Consolidated_005

/-!
# A complete Boolean algebra whose Scott space is not sober

Problem TBE-OP-1062 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Topology Appl. 301 (2021), Question 3.7) asks whether there is a complete Boolean algebra whose
Scott space is not sober. Xi, Shen and Zhao (*The complete Boolean algebra of regular open subsets
in the real line is not sober*, arXiv:2608.00408, preprint) answered yes: the regular open
algebra of `ℝ` is one (their Theorem 3.10), and so is its square (their Theorem 3.7).

The witness here is the regular open algebra of `ℝ`
(`TopologyByExample.OpenProblems.Solutions.ScottBool.Real`).

## Main result

* `proved`: the statement of the problem.

The arXiv version (v1) of the paper of Xi, Shen and Zhao and the statement of Question 3.7 in the
arXiv version of Xu and Zhao's paper were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1062

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.ScottBool

/-- **TBE-OP-1062** holds: the regular open algebra of `ℝ` is a complete Boolean algebra whose
Scott topology is not sober. -/
theorem proved : SpmAndArxivSurveys.XuZhaoCompleteBooleanAlgebraNonSoberScott :=
  ⟨RegOpen ℝ, inferInstance, scottTop _, isCompleteBooleanLattice_regOpenReal,
    isScottTopology_scottTop, not_isSoberSpace_regOpenReal isScottTopology_scottTop⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1062

end

end _Consolidated_005

-- Source: TbeOp1415.lean
section _Consolidated_006

/-!
# TBE-OP-1415: the product of two Scott-sober dcpos need not be Scott-sober

Question 4.6 of X. Xu and D. Zhao, *Some open problems on well-filtered spaces and sober
spaces* (arXiv:2005.00539, read directly), asks: if `P` and `Q` are
dcpos whose Scott spaces are sober, must the Scott space of the product poset `P × Q` be sober?
This is the same question as TBE-OP-0221 (Zhao's Problem 10 in Questions Answers Gen. Topology
40 (2022)), answered in the negative by H. Miao, X. Xi, X. Jia, Q. Li and D. Zhao, *Products
of two sober dcpo's need not be sober* (arXiv:2408.08587). The formalization of their example
is `TopologyByExample.OpenProblems.Solutions.TbeOp0221`.

The catalogue states the two questions with different definitions: here a dcpo is given by
`IsLUB`, and the Scott topology is any topology whose open sets are exactly the Scott-open
sets. **This file contains no new mathematics:** it proves that the generated topology
`scottTop` of TBE-OP-0221 is such a topology and that a dcpo in the sense used there is one in
the sense used here, and transfers the counterexample of
`TopologyByExample.OpenProblems.Solutions.TbeOp0221`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1415

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {P : Type} [PartialOrder P]

/-- The generated Scott topology `scottTop` has exactly the Scott-open sets as open sets. -/
theorem isScottTopology_scottTop :
    SpmAndArxivSurveys.IsScottTopology (QagtPartQ3.scottTop P) := by
  intro U
  rw [scottTop_eq]
  let : TopologicalSpace P := Topology.scott P univ
  have : Topology.IsScott P univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a ha b hab ↦ h hab ha, fun h a b hab ha ↦ h a ha b hab⟩ ?_
  exact ⟨fun h D hD hdir s hs hsU ↦ h hD hdir hs hsU,
    fun h d hd hdir a ha haU ↦ h d hd hdir a ha haU⟩

/-- A dcpo in the sense of TBE-OP-0221 is a dcpo in the sense of TBE-OP-1415. -/
theorem isDCPO_of_isDcpo (h : QagtPartQ3.IsDcpo P) : SpmAndArxivSurveys.IsDCPO P := by
  intro D hD hdir
  obtain ⟨s, hs₁, hs₂⟩ := h D hD hdir
  exact ⟨s, fun a ha ↦ hs₁ a ha, fun u hu ↦ hs₂ u fun a ha ↦ hu ha⟩

/-- **TBE-OP-1415** fails: the product of two dcpos with sober Scott spaces need not have a
sober Scott space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoProductTwoScottSoberDcpos := fun h ↦
  not_sober_prod (h P₁ P₂ (QagtPartQ3.scottTop P₁) (QagtPartQ3.scottTop P₂)
    (QagtPartQ3.scottTop (P₁ × P₂)) (isDCPO_of_isDcpo (Ext.isDcpo σ₁_injective))
    (isDCPO_of_isDcpo (Ext.isDcpo σ₂_injective)) isScottTopology_scottTop
    isScottTopology_scottTop isScottTopology_scottTop P₁_sober P₂_sober)

end TopologyByExample.OpenProblems.Solutions.TbeOp1415

end

end _Consolidated_006

-- Source: TbeOp1416.lean
section _Consolidated_007

/-!
# The Scott space of the regular open algebra of the real line is not sober

Problem TBE-OP-1416 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Topology Appl. 301 (2021), Question 3.6, attributed there to Erné) asks whether the Scott space
of the complete Boolean algebra of regular open subsets of `ℝ` is sober. Xi, Shen and Zhao
(*The complete Boolean algebra of regular open subsets in the real line is not sober*,
arXiv:2608.00408, preprint, Theorem 3.10) answered no.

The regular open algebra `C` is isomorphic to `B × B` for a complete Boolean algebra `B` with
their countable vanishing-base property (`ScottBool.Real`; we take for `B` the regular open
sets inside `(-∞, 0)`, which differs from their route, see that file). In `B × B` the pairs of
disjoint elements form an irreducible Scott-closed set with no greatest element
(`ScottBool.Basic`, their Theorem 3.3, Proposition 3.4, Theorem 3.5 and Proposition 3.6).

## Main result

* `disproved`: the statement of the problem is false.

The arXiv version (v1) of the paper of Xi, Shen and Zhao and the statement of Question 3.6 in the
arXiv version of Xu and Zhao's paper were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1416

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.ScottBool

/-- **TBE-OP-1416** is false: the Scott topology of the regular open algebra of `ℝ` is not
sober. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoRegularOpenRealAlgebraSoberScott := fun h ↦
  not_isSoberSpace_of_orderIso hasCountableVanishingBase_iic
    (RegOpen.subtypeOrderIso.trans regOpenRealOrderIso) isScottTopology_scottTop
    (h _ isScottTopology_scottTop)

end TopologyByExample.OpenProblems.Solutions.TbeOp1416

end

end _Consolidated_007

-- Source: TbeOp1438.lean
section _Consolidated_008

/-!
# TBE-OP-1438: cofinally Polish `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-1438 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 87; text read) asks: if `C_p(X, [0, 1])` is cofinally Polish, must it be
pseudocompact?

The answer is yes. This is the implication (5) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full), which states that the theorem answers Problems 87–90 of
the survey. Some steps of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115
(2021), Theorem 3.3; T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4). The formal proof does not follow those steps: it is the agents' own
argument (see `TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1438

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is cofinally Polish, it is pseudocompact. -/
theorem proved : QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isCofinallyPolish h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1438

end

end _Consolidated_008

-- Source: TbeOp2503.lean
section _Consolidated_009

/-!
# TBE-OP-2503: a hereditarily normal space with `dim = 1` that is not a union of two
zero-dimensional subspaces

We prove `Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim`, recorded from
V. A. Chatyrko's problem list in *Open Problems in Topology II* (2007), Chapter 57, Question 12.
That page was not read: whether the statement records the question as asked (which dimension
function is meant for `X` and for the pieces, "hereditarily normal", any set-theoretic
qualifier) has not been checked against the source. What is proved is the statement as written:
there are a completely normal `T₁` space `X` and a natural number `d ≥ 1` with `dim X = d`
(`dim X ≤ d` and not `dim X ≤ d - 1`, for the Čech–Lebesgue covering dimension) such that, for
every cover of `X` by `d + 1` subsets, some member has covering dimension greater than `0` as a
subspace. Here `d` is existentially quantified and the witness has `d = 1`; nothing is proved
about larger `d`. Since `X` is completely normal, every subspace is normal, so the covering
dimension of the pieces is the usual one.

The witness is the cosmic space of M. G. Charalambous (*Resolving a question of
Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76), formalized in `TbeOp1242`: it is regular,
completely normal and hereditarily Lindelöf, with `dim = 1` and `Ind = 2`. The reduction is
`largeInductiveDimLe_one_of_union_two`: in a completely normal, regular, hereditarily Lindelöf
space, a union `S₀ ∪ S₁` of two subspaces of covering dimension `0` has `Ind ≤ 1`. This is the
case `0 + 0 + 1` of the Urysohn inequality `Ind (A ∪ B) ≤ Ind A + Ind B + 1`; here it is derived
from the separation lemma `TbeOp1242.largeInductiveDimLe_succ_of_closed_disjoint` with `Z = S₀`,
since a closed set disjoint from `S₀` is a closed subspace of `S₁`, hence has covering dimension
`0` and so `Ind = 0`.

Charalambous remarks that cosmic spaces satisfy the Urysohn inequality but does not state this
consequence, and no published source stating it was found; the short argument above is our own
and is not claimed as new (it may well be known).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2503

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A closed set contained in a subspace of covering dimension `0` has covering dimension `0`. -/
theorem coveringDimLe_zero_of_isClosed_subset {S F : Set X}
    (hS : OpenProblems.CoveringDimLe 0 S) (hF : IsClosed F) (hFS : F ⊆ S) :
    OpenProblems.CoveringDimLe 0 F := by
  have h : OpenProblems.CoveringDimLe 0 ((Subtype.val : S → X) ⁻¹' F) :=
    coveringDimLe_subspace_of_isClosed hS (hF.preimage continuous_subtypeVal)
  have himg : Subtype.val '' ((Subtype.val : S → X) ⁻¹' F) = F := by
    rw [Subtype.image_preimage_coe, inter_eq_right.2 hFS]
  have e := subspaceImageHomeomorph S ((Subtype.val : S → X) ⁻¹' F)
  rw [himg] at e
  exact coveringDimLe_of_homeomorph e h

/-- In a completely normal, regular, hereditarily Lindelöf space, a union of two subspaces of
covering dimension `0` has large inductive dimension at most `1`. -/
theorem largeInductiveDimLe_one_of_union_two [CompletelyNormalSpace X] [RegularSpace X]
    [HereditarilyLindelofSpace X] {S₀ S₁ : Set X} (hcov : S₀ ∪ S₁ = univ)
    (h₀ : OpenProblems.CoveringDimLe 0 S₀) (h₁ : OpenProblems.CoveringDimLe 0 S₁) :
    LargeInductiveDimLe 1 X := by
  have : ZeroDimensionalSpace S₀ :=
    zeroDimensionalSpace_of_largeInductiveDimLe_zero
      (largeInductiveDimLe_zero_of_coveringDimLe_zero h₀)
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 0) S₀ fun F hF hFZ ↦ ?_
  have hFS : F ⊆ S₁ := fun x hx ↦ by
    have hx' : x ∈ S₀ ∪ S₁ := hcov ▸ mem_univ x
    exact hx'.resolve_left fun h ↦ hFZ.notMem_of_mem_left hx h
  exact largeInductiveDimLe_zero_of_coveringDimLe_zero
    (coveringDimLe_zero_of_isClosed_subset h₁ hF hFS)

/-- Reduction of TBE-OP-2503: a completely normal, regular, hereditarily Lindelöf `T₁` space with
`dim X ≤ 1`, `dim X ≠ 0` and `Ind X > 1` witnesses the statement (with `d = 1`). -/
theorem chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of (X : Type)
    [TopologicalSpace X] [CompletelyNormalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X]
    [T1Space X] (h1 : OpenProblems.CoveringDimLe 1 X) (h0 : ¬ OpenProblems.CoveringDimLe 0 X)
    (hInd : ¬ LargeInductiveDimLe 1 X) :
    Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim := by
  refine ⟨X, inferInstance, 1, inferInstance, inferInstance, le_rfl, h1, h0, fun S hS ↦ ?_⟩
  by_contra! hall
  refine hInd (largeInductiveDimLe_one_of_union_two (S₀ := S 0) (S₁ := S 1) ?_ (hall 0) (hall 1))
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hS ▸ mem_univ x : x ∈ ⋃ i, S i)
  fin_cases i
  · exact Or.inl hi
  · exact Or.inr hi

/-- The statement of TBE-OP-1242 (a cosmic space with `dim = 1` and `ind = Ind = 2`) implies the
statement of TBE-OP-2503. -/
theorem chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of_delistathisWatson
    (h : RecentProgress2.DelistathisWatsonZfcCosmicSpaceDimOneIndTwo) :
    Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim := by
  obtain ⟨X, _, hX, h1, h0, -, -, -, hInd⟩ := h
  have := hX.1
  have := hX.2.1
  have := completelyNormalSpace_of_isCosmicSpace hX
  have := hereditarilyLindelofSpace_of_isCosmicSpace hX
  exact chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of X h1 h0 hInd

/-- **TBE-OP-2503** (with `d = 1`): Charalambous's cosmic space is a completely normal `T₁` space
with `dim = 1` that is not the union of two subspaces of covering dimension `0`. -/
theorem proved : Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim :=
  chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of_delistathisWatson TbeOp1242.proved

end TopologyByExample.OpenProblems.Solutions.TbeOp2503

end

end _Consolidated_009

-- Source: TbeOp2536.lean
section _Consolidated_010

/-!
# Strong Choquet Wijsman hyperspaces in the survey presentation

Cao's Question 3.10 (strongly Choquet form) appears twice in the catalogue, with two
presentations of the Wijsman hyperspace and of the strong Choquet game. The two hyperspaces are
homeomorphic by the identity on closed sets and a strategy for list histories gives one for tuple
histories (`TbeOp2536.Presentations`), so the answer of `TbeOp2248` transfers.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2536

/-- Strong Choquet favorability for every compatible Wijsman topology implies that the
original space admits a complete compatible metric. -/
theorem proved : SpmAndArxivSurveys.CaoWijsmanAlwaysStronglyChoquetImpliesCompletelyMetrizable := by
  intro X t hm h
  apply TbeOp2248.proved X hm
  intro m he
  subst t
  obtain ⟨e⟩ := @same_hyperspace X m
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  exact TbeOp2248.stronglyChoquet_of_embedding e.isEmbedding
    (e.surjective.range_eq ▸ IsGδ.univ) (tuple_strategy (h m rfl))

end TopologyByExample.OpenProblems.Solutions.TbeOp2536

end

end _Consolidated_010

-- Source: TbeOp2945.lean
section _Consolidated_011

/-!
# Baire Wijsman hyperspaces for all compatible metrics force a Baire space (survey form)

Zsilinszky's question (Question 4.7 of J. Cao, *Three open problems on the Wijsman topology*)
asks whether a metrizable space `X` is Baire whenever its Wijsman hyperspace of nonempty closed
sets is Baire for every compatible metric. The catalogue records it twice, with two presentations
of the Wijsman hyperspace: `QagtPartQ2.CaoZsilinszkyAllWijsmanBaireImpliesBaire` (answered in
`TbeOp1835`) and `SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesSpaceBaire`, treated here. The
two hyperspaces are homeomorphic by the identity on underlying closed sets
(`TbeOp2536.same_hyperspace`), so the answer transfers.

The argument of `TbeOp1835` was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean; this file only transports it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2945

/-- A metrizable space whose Wijsman hyperspace (in the survey presentation) is Baire for every
compatible metric is itself Baire. -/
theorem proved : SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesSpaceBaire := by
  intro X t hm h
  apply TbeOp1835.proved X hm
  intro m he
  subst t
  obtain ⟨e⟩ := @TbeOp2536.same_hyperspace X m
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  have := h m rfl
  exact e.isOpenEmbedding.baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2945

end

end _Consolidated_011

-- Source: TbeOp3134.lean
section _Consolidated_012

/-!
# TBE-OP-3134: closed countable sets do not make `C_p(X, [0, 1])` cofinally Polish

Problem TBE-OP-3134 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 89; text read) asks: if all countable subsets of a Tychonoff space `X` are
closed, must `C_p(X, [0, 1])` be cofinally Polish?

The answer is no. Example 6.4 of A. V. Osipov, *On properties close to Polish cofinality in spaces
of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint (read in full),
together with Osipov's Theorem 4.3, is stated there to answer Problems 89 and 90 of the survey; the
preprint attributes its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use
the following subspace of `(ω₂ + 1) × (ω + 1)`, a variant of the space described there
(`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed`): the points
`(β, n)` with `β < ω₂` a successor and `n < ω`, the points `(α, ω)` with `α < ω₂` of cofinality
`ω₁`, and the points `(ω₂, n)` with `n < ω`. All of its countable subsets are closed, but the
function equal to the parity of `n` at `(ω₂, n)` does not extend to a continuous function into
`[0, 1]`, so `C(X, [0, 1])` is not `ω`-full in `[0, 1]^X`; by
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main` (the agents' own replacement
for the steps of Osipov's proof that rest on papers we did not read) `C_p(X, [0, 1])` is not
cofinally Polish. The proofs are the agents' own. The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3134

open TopologyByExample.CpIntervalPseudocompact

/-- Some Tychonoff space has all countable subsets closed while `C_p(X, [0, 1])` is not cofinally
Polish. -/
theorem disproved : ¬ QagtPartQ3.TkachukAllCountableClosedImpliesCpICofinallyPolish :=
  fun h ↦ CountableClosed.not_omegaFull
    (omegaFull_of_isCofinallyPolish (h _ inferInstance CountableClosed.isClosed_of_countable))

end TopologyByExample.OpenProblems.Solutions.TbeOp3134

end

end _Consolidated_012

-- Source: TbeOp3135.lean
section _Consolidated_013

/-!
# TBE-OP-3135: closed countable sets do not give a dense cofinally Polish subspace

Problem TBE-OP-3135 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 90; text read) asks: if all countable subsets of a Tychonoff space `X` are
closed, must `C_p(X, [0, 1])` have a dense cofinally Polish subspace?

The answer is no. Example 6.4 of A. V. Osipov, *On properties close to Polish cofinality in spaces
of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint (read in full),
together with Osipov's Theorem 4.3, is stated there to answer Problems 89 and 90 of the survey; the
preprint attributes its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use
the following subspace of `(ω₂ + 1) × (ω + 1)`, a variant of the space described there
(`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CountableClosed`): the points
`(β, n)` with `β < ω₂` a successor and `n < ω`, the points `(α, ω)` with `α < ω₂` of cofinality
`ω₁`, and the points `(ω₂, n)` with `n < ω`. All of its countable subsets are closed, but the
function equal to the parity of `n` at `(ω₂, n)` does not extend to a continuous function into
`[0, 1]`, so `C(X, [0, 1])` is not `ω`-full in `[0, 1]^X`; by
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main` (the agents' own replacement
for the steps of Osipov's proof that rest on papers we did not read) `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. The proofs are the agents' own. The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3135

open TopologyByExample.CpIntervalPseudocompact

/-- Some Tychonoff space has all countable subsets closed while `C_p(X, [0, 1])` has no dense
cofinally Polish subspace. -/
theorem disproved : ¬ QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish :=
  fun h ↦ by
    obtain ⟨_, hD, hDc⟩ := h _ inferInstance CountableClosed.isClosed_of_countable
    exact CountableClosed.not_omegaFull (omegaFull_of_dense_isCofinallyPolish hD hDc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3135

end

end _Consolidated_013

-- Source: TbeOp3146.lean
section _Consolidated_014

/-!
# TBE-OP-3146: a dense cofinally Polish subspace makes `C_p(X, [0, 1])` pseudocompact

Problem TBE-OP-3146 (V. V. Tkachuk, "`C_p`-theory in 2022", Quest. Answers Gen. Topology 41(2)
(2023), 75–133, Problem 88; text read) asks: if `C_p(X, [0, 1])` has a dense cofinally Polish
subspace, must `C_p(X, [0, 1])` be pseudocompact?

The answer is yes. This is the implication (6) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full), which states that the theorem answers Problems 87–90 of
the survey. Some steps of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115
(2021), Theorem 3.3; T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4). The formal proof does not follow those steps: it is the agents' own
argument (see `TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3146

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` has a dense cofinally Polish subspace, it is pseudocompact. -/
theorem proved : QagtPartQ3.TkachukCpIDenseCofinallyPolishImpliesPseudocompact :=
  fun _ _ _ ⟨_, hD, hDc⟩ ↦
    pseudocompactSpace_of_omegaFull (omegaFull_of_dense_isCofinallyPolish hD hDc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3146

end

end _Consolidated_014

-- Source: TbeOp3286.lean
section _Consolidated_015

/-!
# TBE-OP-3286: a non-discrete minimal Hausdorff P-group

Arhangel'skii (*Recent Progress in General Topology II*, p. 46, as indexed in the catalogue) asks
whether there is a non-discrete minimal Hausdorff topological group in which every `G_δ` set is open
(catalogue statement `ArhangelskiiMinimalPGroupExists`). There is: the affine group `K ⋊ K*` over
the hyperreals `K = ℝ^ℕ / 𝒰` with the order topology.

Every sequence of positive hyperreals has a positive lower bound, so the order topology on `K` is a
non-discrete P-space topology, and so is the product `K × K*`
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Pspace`). An ordered field is strictly minimal
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Strict`), so the affine group is minimal by
`TopologyByExample.OpenProblems.Solutions.TbeOp4194.proved`. The witness is non-abelian; the
catalogue statement does not ask for an abelian group, and the abelian case is not addressed.

The construction and proof were found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra)
and checked by Claude agents and by Lean. The printed source was not read. No published source
recording this answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

private abbrev K := Hyperreal
private abbrev NZ := {x : K // x ≠ 0}
private def Aff := K × NZ

private def product (x y : Aff) : Aff :=
  (x.1 + x.2.val * y.1, ⟨x.2.val * y.2.val, mul_ne_zero x.2.property y.2.property⟩)

private def inverse (x : Aff) : Aff :=
  (-(x.2.val⁻¹ * x.1), ⟨x.2.val⁻¹, inv_ne_zero x.2.property⟩)

private instance : Group Aff where
  one := (0, ⟨1, one_ne_zero⟩)
  mul := product
  inv := inverse
  mul_assoc x y z := by
    apply Prod.ext
    · change (x.1 + x.2.val * y.1) + (x.2.val * y.2.val) * z.1 =
        x.1 + x.2.val * (y.1 + y.2.val * z.1)
      ring
    · exact Subtype.ext (mul_assoc ..)
  one_mul x := by
    apply Prod.ext
    · change 0 + 1 * x.1 = x.1
      simp only [one_mul, zero_add]
    · exact Subtype.ext (one_mul _)
  mul_one x := by
    apply Prod.ext
    · change x.1 + x.2.val * 0 = x.1
      simp only [ne_eq, mul_zero, add_zero]
    · exact Subtype.ext (mul_one _)
  inv_mul_cancel x := by
    apply Prod.ext
    · exact neg_add_cancel _
    · exact Subtype.ext (inv_mul_cancel₀ x.2.property)

private instance : TopologicalSpace Aff := inferInstanceAs (TopologicalSpace (K × NZ))

private def coords : Aff ≃ₜ K × NZ := Homeomorph.refl _

private instance : IsTopologicalGroup Aff where
  continuous_mul := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    exact ((b.comp continuous_fst).add
      ((a.comp continuous_fst).mul (b.comp continuous_snd))).prodMk
        (((a.comp continuous_fst).mul (a.comp continuous_snd)).subtype_mk _)
  continuous_inv := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    have ai := a.inv₀ (fun x ↦ x.2.property)
    exact (ai.mul b).neg.prodMk (ai.subtype_mk _)

private theorem nondiscrete : ¬ DiscreteTopology K := by
  intro hd
  have h := (isOpen_discrete ({0} : Set K)).mem_nhds (mem_singleton (0 : K))
  obtain ⟨r, hr, hs⟩ := (nhds_basis_abs_sub_lt (0 : K)).mem_iff.mp h
  have hp : 0 < r / 2 := by positivity
  have bad := hs (a := r / 2) (by
    change |r / 2 - 0| < r
    rw [sub_zero, abs_of_pos hp]
    linarith)
  exact hp.ne' bad

/-- The affine group over the ordered hyperreals is a nondiscrete minimal Hausdorff P-group. -/
theorem proved : RecentProgress2.ArhangelskiiMinimalPGroupExists := by
  have hm : IsMinimalGroup Aff := TbeOp4194.proved K inferInstance nondiscrete
    continuous_add continuous_neg continuous_mul
    (fun _ hx ↦ (continuousAt_inv₀ hx).continuousWithinAt)
    (ordered_strict K) Aff coords inferInstance (fun _ _ ↦ ⟨rfl, rfl⟩)
  refine ⟨Aff, inferInstance, inferInstance, hm.1, hm.2.1, hm, ?_, ?_⟩
  · exact induced_p coords.isInducing
      (prod_p hyperreal_p (induced_p (f := (Subtype.val : NZ → K))
        ⟨rfl⟩ hyperreal_p))
  · intro hd
    let f (x : K) : Aff := (x, ⟨1, one_ne_zero⟩)
    have hf : Continuous f := continuous_id.prodMk continuous_const
    have hopen := (isOpen_discrete ({f 0} : Set Aff)).preimage hf
    have eqn : f ⁻¹' {f 0} = {0} := by
      ext x
      exact ⟨fun h ↦ congrArg (fun a : Aff ↦ a.1) h, fun h ↦ congrArg f h⟩
    rw [eqn] at hopen
    exact nondiscrete (discreteTopology_of_isOpen_singleton_zero hopen)

end TopologyByExample.OpenProblems.Solutions.TbeOp3286

end

end _Consolidated_015

-- Source: TbeOp3385.lean
section _Consolidated_016

/-!
# Cao's Question 4.9 in the presentation by subbasic sets

This is J. Cao's Question 4.9 (*Three open problems on the Wijsman topology*): must a metrizable
space whose Vietoris hyperspace `(CL(X), T_V)` is Baire have a Baire Wijsman hyperspace
`(CL(X), T_W(d))` for every compatible metric `d`? It is the question of
`TopologyByExample.OpenProblems.Solutions.TbeOp2703`, stated with the hyperspace `NonemptyClosed X`
and the Wijsman and Vietoris topologies given by subbasic sets. The two Vietoris presentations are
homeomorphic by the identity on closed sets (`vietoris_same`), as are the two Wijsman presentations
(`TbeOp2536.same_hyperspace`), so the counterexample `TbeOp2703.Whole` answers this form
negatively as well (`disproved`).

The counterexample is the one of `TbeOp2703.lean`, written in part by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and completed by Claude. No published source recording this answer was found; it
is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3385

open TopologyByExample.OpenProblems TbeOp2703

/-- The two presentations of the Vietoris hyperspace are homeomorphic by the identity on closed
sets. -/
theorem vietoris_same (X : Type) [TopologicalSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (SpmAndArxivSurveys.NonemptyClosed X)
      _ (SpmAndArxivSurveys.vietorisClosedTopology X)) := by
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.vietorisClosedTopology X
  refine ⟨{ toFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            invFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact WijsmanBaire.isOpen_upper hU
    · exact WijsmanBaire.isOpen_lower hU
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)

/-- Cao's Question 4.9, in the subbasic presentation, has a negative answer. -/
theorem disproved : ¬ SpmAndArxivSurveys.CaoVietorisBaireImpliesWijsmanAlwaysBaire := by
  intro h
  obtain ⟨hV⟩ := vietoris_same Whole
  obtain ⟨hW⟩ := TbeOp2536.same_hyperspace Whole
  have hb : @BaireSpace _ (SpmAndArxivSurveys.vietorisClosedTopology Whole) := by
    let := SpmAndArxivSurveys.vietorisClosedTopology Whole
    have := baireSpace_vietoris_whole
    exact hV.isOpenQuotientMap.baireSpace
  have hw := h Whole inferInstance hb inferInstance rfl
  let : TopologicalSpace (VietorisHyperspace Whole) := QagtPartQ2.wijsmanTopology Whole
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed Whole) :=
    SpmAndArxivSurveys.wijsmanTopology Whole
  have := hw
  exact not_baire_wijsman hW.symm.isOpenQuotientMap.baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3385

end

end _Consolidated_016

-- Source: TbeOp3912.lean
section _Consolidated_017

/-!
# TBE-OP-3912: pseudocomplete `C_p(X, [0, 1])` is pseudocompact

Problem TBE-OP-3912 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces*,
Springer 2011, Open Problem 4.2.10; the book was not available to us, and only the catalogue's
statement was read) asks: if `C_p(X, [0, 1])` is pseudocomplete, must it be pseudocompact?
Pseudocompleteness is taken in Oxtoby's sense, without a separate regularity clause, which only
weakens the hypothesis.

The answer is yes. This is the implication (1) ⇒ (2) of Theorem 4.3 of A. V. Osipov, *On properties
close to Polish cofinality in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1
(2026), an arXiv preprint (read in full); the preprint does not mention the problem book. Some steps
of Osipov's proof cite papers we did not read (V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3;
T. Banakh and O. Hryniv; T. Banakh and S. Gabriyelyan; V. V. Tkachuk, Topology Appl. 22 (1986),
Lemma 3.4). The formal proof does not follow those steps: it is the agents' own argument (see
`TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Main`), showing that
`C(X, [0, 1])` is `ω`-full in `[0, 1]^X` and that `ω`-fullness implies pseudocompactness. The result
is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3912

open TopologyByExample.CpIntervalPseudocompact

/-- If `C_p(X, [0, 1])` is pseudocomplete, it is pseudocompact. -/
theorem proved : TkachukCpOpenProblems.CpUnitIntervalPseudocompleteImpliesPseudocompact :=
  fun _ _ _ h ↦ pseudocompactSpace_of_omegaFull (omegaFull_of_isPseudocomplete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3912

end

end _Consolidated_017

-- Source: WeakDimension/Graphs.lean
section _Consolidated_018

/-!
# Coloring the intersection graphs of a cofinal sequence of covers

Fix a sequence of finite open covers such that every open cover is refined by
some term. Retain only the finite intersection graph of each term and the
containments of individual members between terms.

Choose a sequence of terms, allowing repetitions. Label each member of each
chosen term. One succeeds if there is a single finite graph in the original
sequence whose vertices can be assigned containing members of the chosen terms,
subject to a rule for each edge. When the two assigned members belong to the
same row, they must have the same label.

Testing all binary labelings detects weak infinite-dimensionality. Testing the
injective labelings detects property C. Both tests use the same graph data.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type}

variable {m : ℕ → ℕ} {B : ∀ k, Fin (m k) → Set X}

/-- A sequence of open covers cofinal under refinement. -/
def Cofinal (B : ∀ k, Fin (m k) → Set X) : Prop :=
  Covers B ∧ ∀ W : Set (Set X), (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
    ∃ k, ∀ i, ∃ w ∈ W, B k i ⊆ w

/-- A sequence of finite covers by balls of radii tending to zero suffices. -/
theorem exists_cofinal (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] : ∃ (m : ℕ → ℕ) (B : ∀ k, Fin (m k) → Set X), Cofinal B := by
  let := TopologicalSpace.metrizableSpaceMetric X
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have aux (n : ℕ) : ∃ (m : ℕ) (c : Fin m → X), ∀ x, ∃ i, x ∈ Metric.ball (c i) (r n) := by
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ Metric.ball x (r n))
      (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr
        ⟨x, Metric.mem_ball_self (by unfold r; positivity)⟩)
    refine ⟨s.card, fun i ↦ (s.equivFin.symm i).val, fun x ↦ ?_⟩
    obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨s.equivFin ⟨c, hc⟩, by simpa using hx⟩
  choose m c hc using aux
  refine ⟨m, fun n i ↦ Metric.ball (c n i) (r n),
    fun n ↦ ⟨fun _ ↦ Metric.isOpen_ball, hc n⟩, ?_⟩
  intro W ho hcov
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hcov.ge)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, fun i ↦ ?_⟩
  obtain ⟨w, hw⟩ := hl (c n i) (mem_univ _)
  exact ⟨w.val, w.property, (Metric.ball_subset_ball hn.le).trans hw⟩

/-- Discrete data of the cover sequence, with loops allowed. -/
structure Diagram (m : ℕ → ℕ) where
  /-- Intersection within one row. -/
  meet : ∀ k, Fin (m k) → Fin (m k) → Prop
  /-- Inclusion from one row to another. -/
  inside : ∀ k l, Fin (m k) → Fin (m l) → Prop

/-- Record the graphs and containments of a sequence of set families. -/
def diagram (B : ∀ k, Fin (m k) → Set X) : Diagram m where
  meet k i j := (B k i ∩ B k j).Nonempty
  inside k l i j := B k i ⊆ B l j

/-- Assign each vertex of one graph to a containing target.
On edges assigned to the same row the labels must agree. -/
def Diagram.Fits (D : Diagram m) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) : Prop :=
  ∃ (k : ℕ) (f : Fin (m k) → Σ n, Fin (m (d n))),
    (∀ i, D.inside k (d (f i).1) i (f i).2) ∧
    ∀ i j, D.meet k i j → (f i).1 = (f j).1 →
      label (f i).1 (f i).2 = label (f j).1 (f j).2

/-- Each chosen row is split into two groups. -/
def Diagram.Binary (D : Diagram m) : Prop :=
  ∀ (d : ℕ → ℕ) (label : ∀ n, Fin (m (d n)) → Bool), D.Fits d label

/-- Each member of each chosen row has its own label in that row. -/
def Diagram.Full (D : Diagram m) : Prop :=
  ∀ d : ℕ → ℕ, D.Fits d (fun _ i ↦ i.val)

private theorem fits_of_selects (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L)
    (h : Selects (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i)) :
    (diagram B).Fits d label := by
  obtain ⟨V, N, hv, hd, hc⟩ := h
  let W (p : Σ n, Fin (m (d n))) := B (d p.1) p.2 ∩ V p.1 (label p.1 p.2)
  have hopen : ∀ w ∈ range W, IsOpen w := by
    rintro _ ⟨p, rfl⟩
    exact ((hb.1 _).1 _).inter (hv _ _).1
  have hcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, _, l, hxl⟩ := hc x
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp ((hv n l).2 hxl)
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := W) ⟨n, i⟩, hi, hxl⟩
  obtain ⟨k, hk⟩ := hb.2 _ hopen hcov
  have aux (i : Fin (m k)) : ∃ p, B k i ⊆ W p := by
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hk i
    exact ⟨p, hp⟩
  choose f hf using aux
  refine ⟨k, f, fun i ↦ (hf i).trans inter_subset_left, ?_⟩
  rintro i j ⟨x, hxi, hxj⟩ hij
  have hi := (hf i hxi).2
  have hj := (hf j hxj).2
  by_contra hn
  exact Set.disjoint_left.mp (hd (f i).1 hn) hi
    (show x ∈ V (f i).1 (label (f j).1 (f j).2) by rw [hij]; exact hj)

private theorem grouped_covers (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) :
    Covers (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i) := by
  refine fun n ↦ ⟨fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hb.1 _).1 i, ?_⟩
  intro x
  obtain ⟨i, hi⟩ := (hb.1 (d n)).2 x
  exact ⟨label n i, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

private theorem cofinal_refines (hb : Cofinal B) {U : ∀ n, ι n → Set X} (hu : Covers U) :
    ∃ (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n), ∀ n i, B (d n) i ⊆ U n (g n i) := by
  have aux (n : ℕ) : ∃ k, ∀ i, ∃ j, B k i ⊆ U n j := by
    obtain ⟨k, hk⟩ := hb.2 (range (U n))
      (by rintro _ ⟨j, rfl⟩; exact (hu n).1 j) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨i, hi⟩ := (hu n).2 x
        exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩)
    refine ⟨k, fun i ↦ ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hk i
    exact ⟨j, hj⟩
  choose d g hg using aux
  exact ⟨d, g, hg⟩

private theorem selects_of_fits {L : Type} (hb : Cofinal B) {U : ∀ n, ι n → Set X}
    (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n) (hg : ∀ n i, B (d n) i ⊆ U n (g n i))
    (label : ∀ n, Fin (m (d n)) → L)
    (hlabel : ∀ n i j, label n i = label n j → g n i = g n j)
    (h : (diagram B).Fits d label) : Selects U := by
  obtain ⟨k, f, hf, hadj⟩ := h
  let code (i : Fin (m k)) : Σ n, ι n := ⟨(f i).1, g (f i).1 (f i).2⟩
  let V (n : ℕ) (a : ι n) := ⋃ i, ⋃ _ : code i = ⟨n, a⟩, B k i
  have agree (i j : Fin (m k)) (hij : (B k i ∩ B k j).Nonempty)
      (he : (f i).1 = (f j).1) : code i = code j := by
    have hl := hadj i j hij he
    unfold code
    cases hi : f i with
    | mk ni ai =>
      cases hj : f j with
      | mk nj aj =>
        rw [hi, hj] at he hl
        change ni = nj at he
        subst nj
        exact congrArg (Sigma.mk ni) (hlabel ni ai aj hl)
  obtain ⟨b, hbound⟩ := (finite_range (fun i ↦ (f i).1)).bddAbove
  refine ⟨V, b + 1, fun n a ↦ ⟨isOpen_iUnion fun i ↦
    isOpen_iUnion fun _ ↦ (hb.1 k).1 i, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, he, hxi⟩ := mem_iUnion₂.mp hx
    have hci : x ∈ U (code i).1 (code i).2 := hg _ _ (hf i hxi)
    rw [he] at hci
    exact hci
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxa
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hxb
    have he : (code i).1 = (code j).1 := by rw [hi, hj]
    have hc := hi.symm.trans ((agree i j ⟨x, hxi, hxj⟩ he).trans hj)
    exact hab (eq_of_heq (Sigma.mk.inj hc).2)
  · intro x
    obtain ⟨i, hi⟩ := (hb.1 k).2 x
    exact ⟨(f i).1, Nat.lt_succ_of_le (hbound (mem_range_self i)), (code i).2,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

/-- Binary labeling of cofinal covers suffices to test weak infinite-dimensionality. -/
theorem weak_iff_binary [CompactSpace X] [NormalSpace X] (hb : Cofinal B) :
    IsWeaklyInfiniteDimensional X ↔ (diagram B).Binary := by
  rw [weak_iff_binaryTest]
  constructor
  · exact fun h d label ↦ fits_of_selects hb d label (h _ (grouped_covers hb d label))
  · intro h U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg g (fun _ _ _ e ↦ e) (h d g)

/-- Testing the ungrouped sequence of covers suffices for property C. -/
theorem propertyC_iff_full [CompactSpace X] (hb : Cofinal B) :
    IsCSpace X ↔ (diagram B).Full := by
  constructor
  · intro h d
    exact fits_of_selects hb d (fun _ i ↦ i.val)
      (selects_of_propertyC h (grouped_covers hb d _))
  · intro h
    apply propertyC_iff_finiteTest.mpr
    intro t U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg (fun _ i ↦ i.val)
      (fun n _ _ e ↦ congrArg (g n) (Fin.ext e)) (h d)

/-- Passing a labeling test transfers across a change of graphs if the new row
projects to an old row, preserving edges and the allowed targets. -/
theorem Diagram.Fits.transfer {D E : Diagram m} {L : Type} {d : ℕ → ℕ}
    {label : ∀ n, Fin (m (d n)) → L} (h : D.Fits d label)
    (tr : ∀ k, ∃ (l : ℕ) (p : Fin (m l) → Fin (m k)),
      (∀ i j, E.meet l i j → D.meet k (p i) (p j)) ∧
      ∀ i n j, D.inside k n (p i) j → E.inside l n i j) :
    E.Fits d label := by
  obtain ⟨k, f, hf, hadj⟩ := h
  obtain ⟨l, p, hp, hsub⟩ := tr k
  exact ⟨l, f ∘ p, fun i ↦ hsub i _ _ (hf (p i)),
    fun i j hij ↦ hadj (p i) (p j) (hp i j hij)⟩

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_018

-- Source: WeakDimension/Hierarchy.lean
section _Consolidated_019

/-!
# The finite-cover hierarchy of compact metrizable spaces

On compact metrizable spaces, weak infinite-dimensionality is the `2`-C condition.
We compare the two versions of `m`-C used by the catalogue and apply this comparison
to the hierarchy and product questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

variable {X : Type}

/-- Two refining sets containing the same point must be equal in a disjoint family. -/
private theorem pairwiseDisjoint_iff_encard (V : Set (Set X)) :
    V.PairwiseDisjoint id ↔ ∀ x : X, {v ∈ V | x ∈ v}.encard ≤ 1 := by
  constructor
  · intro h x
    apply encard_le_one_iff.mpr
    intro a b ha hb
    by_contra hne
    exact Set.disjoint_left.mp (h ha.1 hb.1 hne) ha.2 hb.2
  · intro h a ha b hb hne
    exact Set.disjoint_left.mpr fun x hxa hxb ↦
      hne (encard_le_one_iff.mp (h x) a b ⟨ha, hxa⟩ ⟨hb, hxb⟩)

variable [TopologicalSpace X] {m : ℕ}

/-- The two catalogue predicates for `m`-C agree. -/
theorem opit_mC_iff_qagt_mC : Opit2Ch57To70.IsMCSpace m X ↔ QagtPartQ1.IsMCSpace m X := by
  classical
  constructor
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU ↦ ?_⟩
    have hex := not_not.mp (h U hU)
    obtain ⟨V, hV, hc⟩ := hex
    exact ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mp (hV n).2⟩, hc⟩
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU hess ↦ ?_⟩
    obtain ⟨V, hV, hc⟩ := h U hU
    exact hess ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mpr (hV n).2⟩, hc⟩

private theorem exists_range_bool_eq {α : Type} {s : Set α} (hs : s.Finite)
    (hne : s.Nonempty) (hm : s.ncard ≤ 2) :
    ∃ f : Bool → α, range f = s := by
  classical
  by_cases htwo : s.ncard = 2
  · obtain ⟨a, b, _, rfl⟩ := ncard_eq_two.mp htwo
    exact ⟨fun i ↦ if i then b else a, by simp [Bool.range_eq]⟩
  · obtain h | ⟨a, h⟩ := (ncard_le_one_iff_eq hs).mp (by omega)
    · exact (hne.ne_empty h).elim
    · exact ⟨fun _ ↦ a, by simp [h]⟩

/-- Disjoint refinements can be indexed by the original covers. Compactness then
bounds the number of rows needed to cover the space. -/
private theorem selects_of_disjoint_refinement [CompactSpace X]
    {U : ℕ → Bool → Set X} {V : ℕ → Set (Set X)}
    (hV : ∀ n, (∀ v ∈ V n, IsOpen v ∧ ∃ u ∈ range (U n), v ⊆ u) ∧
        (V n).PairwiseDisjoint id) (hc : ⋃ n, ⋃₀ V n = univ) : Selects U := by
  have key (n : ℕ) (v : V n) : ∃ b, v.val ⊆ U n b := by
    obtain ⟨_, ⟨b, rfl⟩, hsub⟩ := ((hV n).1 _ v.property).2
    exact ⟨b, hsub⟩
  choose label hlabel using key
  let W (n : ℕ) (b : Bool) := ⋃ v : V n, ⋃ _ : label n v = b, v.val
  have hopen (n : ℕ) (b : Bool) : IsOpen (W n b) :=
    isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ ((hV n).1 _ v.property).1
  have hcover (x : X) : x ∈ ⋃ n, ⋃ b, W n b := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ V n)
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp hn
    exact mem_iUnion₂.mpr ⟨n, label n ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ ⋃ b, W n b)
    (fun n ↦ isOpen_iUnion (hopen n)) (fun x _ ↦ hcover x)
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  refine ⟨W, N + 1, fun n b ↦ ⟨hopen n b, ?_⟩, ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hx
    exact hlabel n v hv
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hxa
    obtain ⟨w, rfl, hw⟩ := mem_iUnion₂.mp hxb
    exact Set.disjoint_left.mp
      ((hV n).2 v.property w.property (fun h ↦ hab (congrArg (label n) (Subtype.ext h)))) hv hw
  · obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact ⟨n, Nat.lt_succ_of_le (hN hn), mem_iUnion.mp hx⟩

/-- On compact spaces, `m`-C with `m ≥ 2` implies weak infinite-dimensionality. -/
theorem weak_of_opit_mC [CompactSpace X] (hm : 2 ≤ m)
    (h : Opit2Ch57To70.IsMCSpace m X) : IsWeaklyInfiniteDimensional X := by
  classical
  let := h.1
  apply weak_of_binaryTest
  intro U hU
  have hcov (n : ℕ) : ⋃₀ range (U n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, hb⟩ := (hU n).2 x
    exact mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩
  have hcard (n : ℕ) : (range (U n)).ncard ≤ 2 := by
    rw [Bool.range_eq]
    simpa using ncard_insert_le (U n false) {U n true}
  have hex := not_not.mp (h.2.2 (fun n ↦ range (U n)) (fun n ↦
    ⟨by rintro _ ⟨b, rfl⟩; exact (hU n).1 b, hcov n, finite_range _, (hcard n).trans hm⟩))
  obtain ⟨V, hV, hc⟩ := hex
  exact selects_of_disjoint_refinement hV hc

/-- On compact normal `T₁` spaces, weak infinite-dimensionality implies `2`-C. -/
theorem opit_twoC_of_weak [CompactSpace X] [NormalSpace X] [T1Space X]
    (h : IsWeaklyInfiniteDimensional X) : Opit2Ch57To70.IsMCSpace 2 X := by
  classical
  refine ⟨inferInstance, inferInstance, fun U hU hess ↦ hess ?_⟩
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
  · have hne (n : ℕ) : (U n).Nonempty := by
      obtain ⟨x⟩ := hNonempty
      obtain ⟨u, hu, _⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      exact ⟨u, hu⟩
    choose W hW using fun n ↦ exists_range_bool_eq (hU n).2.2.1 (hne n) (hU n).2.2.2
    have hopen : Covers W := by
      intro n
      refine ⟨fun b ↦ (hU n).1 _ (hW n ▸ mem_range_self b), fun x ↦ ?_⟩
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      obtain ⟨b, rfl⟩ := (show u ∈ range (W n) from (hW n).symm ▸ hu)
      exact ⟨b, hx⟩
    obtain ⟨V, N, hV, hd, hc⟩ := binaryTest_of_weak h W hopen
    refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨b, rfl⟩
      exact ⟨(hV n b).1, W n b, hW n ▸ mem_range_self b, (hV n b).2⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
      exact hd n (fun he ↦ hab (congrArg (V n) he))
    · obtain ⟨n, _, b, hb⟩ := hc x
      exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩⟩

/-- The `2`-C predicate in OPIT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem opit_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    Opit2Ch57To70.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  ⟨weak_of_opit_mC le_rfl, opit_twoC_of_weak⟩

/-- The `2`-C predicate in QAGT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem qagt_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    QagtPartQ1.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  opit_mC_iff_qagt_mC.symm.trans opit_twoC_iff_weak

/-- The two catalogue predicates for property C agree. -/
theorem opit_C_iff : Opit2Ch57To70.IsCSpace X ↔ IsCSpace X := by
  classical
  exact ⟨fun h U hU ↦ not_not.mp (h U hU), fun h U hU hess ↦ hess (h U hU)⟩

/-- A normal `T₁` space with property C satisfies every `m`-C condition. -/
theorem opit_mC_of_propertyC [NormalSpace X] [T1Space X] (h : IsCSpace X) :
    Opit2Ch57To70.IsMCSpace m X :=
  ⟨inferInstance, inferInstance, fun U hU ↦ opit_C_iff.mpr h U fun n ↦ ⟨(hU n).1, (hU n).2.1⟩⟩

/-- TBE-OP-0091 is equivalent to the conjunction of TBE-OP-1643 and TBE-OP-1644. -/
theorem tbe_op_0091_iff_hierarchy :
    WeaklyInfiniteDimCompactMetricIsCSpace ↔
      Opit2Ch57To70.FedorchukCompactMetricCEqOmegaC ∧
      Opit2Ch57To70.FedorchukCompactMetricMCStability := by
  constructor
  · intro h
    constructor
    · intro X t hc hm hmc
      exact opit_C_iff.mpr (h X hc hm (weak_of_opit_mC le_rfl (hmc 2 le_rfl)))
    · intro m hm X t hc hmet hmc
      exact opit_mC_of_propertyC (h X hc hmet (weak_of_opit_mC hm hmc))
  · rintro ⟨heq, hstep⟩ X t hc hm hw
    apply opit_C_iff.mp
    refine heq X hc hm fun m h₂ ↦ ?_
    induction m, h₂ using Nat.le_induction with
    | base => exact opit_twoC_of_weak hw
    | succ m h₂ ih => exact hstep m h₂ X hc hm ih

/-- TBE-OP-0086 and TBE-OP-3651 are equivalent, as the latter includes `m = 2`. -/
theorem tbe_op_0086_iff_tbe_op_3651 :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta ↔
      QagtPartQ1.FedorchukProductMCAndWidCompacta := by
  constructor
  · intro h m X Y tx ty hm hcX hmX hcY hmY hmc hwY
    have hwX := weak_of_opit_mC hm (opit_mC_iff_qagt_mC.mpr hmc)
    exact weak_iff_partitions.mpr
      (h X Y hcX hmX hcY hmY (weak_iff_partitions.mp hwX) (weak_iff_partitions.mp hwY))
  · intro h X Y tx ty hcX hmX hcY hmY hpX hpY
    exact weak_iff_partitions.mp
      (h 2 X Y le_rfl hcX hmX hcY hmY (qagt_twoC_iff_weak.mpr (weak_iff_partitions.mpr hpX))
        (weak_iff_partitions.mpr hpY))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_019
