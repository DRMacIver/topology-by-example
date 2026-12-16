/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Lucas Wiman (adapted portions), David R. MacIver,
  Deklan Webster
-/
module

import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02
public import TopologyByExample.OpenProblems.Resolved.GeneralAndOrderedPart02
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart03
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart04
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart15
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part04
public import TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart02
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveysPart02
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Theorems.BanachCK.Miljutin
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart11
public import TopologyByExample.Theorems.Consolidated.TbeOp1608
public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.CountableMetrizableTotallyDisconnected
public import TopologyByExample.Theorems.CountablyParacompactSeparation
public import TopologyByExample.Theorems.HausdorffPathImage
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart16`

Consolidated from 34 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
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
    simp [hr]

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
    have hn' : {n} ∈ (r x).map h := by rw [hn]; simp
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
    simpa using congrArg (fun t ↦ (Nat.unpair t).2) h
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  simp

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

-- Source: TbeOp0532.lean
section _Consolidated_002

/-!
# Nyikos’s questions about strong ω-boundedness

The dense union of the compact graph slices has noncompact closure. Finitely many false-bit
charts cannot cover it because sufficiently late rows for a finite set of ordinals have a common
extension.

L. F. Aurichi, “Examples from trees, related to discrete subsets, pseudo-radiality and
ω-boundedness”, Topology Appl. 156 (2009), 775–782, doi:10.1016/j.topol.2008.09.015, answered
this question using an Aronszajn tree. We checked the abstract for this attribution. I. Juhász,
J. van Mill and W. Weiss, “Variations on ω-boundedness”, Israel J. Math. 194 (2013), 745–766,
doi:10.1007/s11856-012-0062-8, Theorems 3.4 and 4.1–4.3, give a compactification construction
and stronger properties. The proof here uses their strategy of compactifying countably many
compact slices and retaining bounded points of the remainder. The finite words, graph closure,
and compact-chart arguments are our direct construction.

For #1695 the counterexample exists in ZFC itself. Countable compactness follows from
ω-boundedness, so the same space refutes the proposed universal assertion in every model of ZFC.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hi : Injective m) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The finite-time graph as a map into the example. -/
noncomputable def liftGraph (n : ℕ) (z : Seq D) : X m :=
  ⟨⟨graph m n z, subset_closure (mem_iUnion.mpr ⟨n,mem_range_self _⟩)⟩, graph_mem m hi n z⟩

include hm in
omit [T2Space D] in
/-- Each finite-time slice is compact. -/
theorem compact_slice (n : ℕ) : IsCompact (range (liftGraph m hi n)) :=
  isCompact_range (((cont_graph m hm n).subtype_mk _).subtype_mk _)

omit [CompactSpace D] [T2Space D] in
/-- The union of the finite-time slices remains dense after deleting the full cuts. -/
theorem dense_slices : Dense (⋃ n, range (liftGraph m hi n)) := by
  intro x
  rw [closure_subtype,closure_subtype]
  apply closure_mono _ x.val.property
  intro p h
  obtain ⟨n,z,rfl⟩ := mem_iUnion.mp h
  exact ⟨(liftGraph m hi n z).val,⟨liftGraph m hi n z,mem_iUnion.mpr ⟨n,mem_range_self _⟩,rfl⟩,rfl⟩

include hi in
omit [CompactSpace D] [T2Space D] in
/-- No finite family of the false-bit charts covers the example. -/
theorem not_compact : ¬CompactSpace (X m) := by
  classical
  intro h
  have open' (a : OmegaOne) : IsOpen (inChart m a) :=
    (clopen_chart m a).isOpen.preimage continuous_subtypeVal
  have cover : (univ : Set (X m)) ⊆ ⋃ a, inChart m a := by
    rintro x _
    obtain ⟨a,ha⟩ := x.property
    exact mem_iUnion.mpr ⟨a,ha⟩
  obtain ⟨t,ht⟩ := isCompact_univ.elim_finite_subcover _ open' cover
  let b := t.sup id
  have incl (a : t) : ∀ᶠ n in atTop, Tower.row a n <+: Tower.row b n := by
    have hab : a.val ≤ b := Finset.le_sup (f := id) a.property
    rcases hab.lt_or_eq with h|h
    · exact Tower.eventually_prefix _ _ h
    · exact Filter.Eventually.of_forall fun _ ↦ by simp [h]
  obtain ⟨n,hn⟩ := ((Filter.eventually_all).mpr incl).exists
  obtain ⟨z,hz⟩ := cyl_nonempty m (Tower.row b n)
  let x := liftGraph m hi n z
  obtain ⟨a,ha,hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  have pos : code m n z a = true := (Set.mem_iff_boolIndicator _ _).mp
    (cyl_mono m (hn ⟨a,ha⟩) hz)
  change code m n z a = false at hx
  exact nomatch (pos.symm.trans hx : true = false)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532
open OpenProblems.Opit2Ch18To37 OpenProblems.Opit1SetTheoretic

/-- Nyikos’s first-countable ω-bounded example is not strongly ω-bounded (#0532). -/
theorem example_exists : NyikosFirstCountableOmegaBoundedNotStronglyOmegaBounded := by
  obtain ⟨D,t,c,h,f,m,hi,hm⟩ := Markers.exists_markers
  refine ⟨Graph.X m,inferInstance,inferInstance,Graph.space_fc m hm,
    Graph.omega_bounded m hm hi,?_⟩
  intro contra
  have comp := contra (fun n ↦ range (Graph.liftGraph m hi n))
    (Graph.compact_slice m hi hm)
  rw [(Graph.dense_slices m hi).closure_eq] at comp
  exact Graph.not_compact m hi (isCompact_univ_iff.mp comp)

/-- Strong ω-boundedness need not follow from first countability and ω-boundedness (#2963). -/
theorem not_universal : ¬NyikosOmegaBoundedFirstCountableStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f o _ ⟨K,hK,rfl⟩

/-- Even countable compactness with first countability does not suffice (#1695). -/
theorem not_countably_compact_universal :
    ¬NyikosFirstCountableCountablyCompactStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f (countablyCompactSpace_of_omegaBounded o) _ ⟨K,hK,rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0532

end
end _Consolidated_002

-- Source: TbeOp1070.lean
section _Consolidated_003

/-!
# TBE-OP-1070: a Lindelöf space that is closed in no Lindelöf locally convex space

We prove `disproved : ¬ EveryLindelofClosedInLindelofLctvs`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0632.disproved` it is not a closed subspace of any Lindelöf
Hausdorff locally convex real topological vector space (a corollary of `TbeOp0688.disproved`: the
Sorgenfrey line is not a closed subspace of any Lindelöf topological group). No published source
recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1070

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff locally convex
real topological vector space: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofLctvs := fun h =>
  TbeOp0632.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1070

end
end _Consolidated_003

-- Source: SorgenfreyProducts.lean
section _Consolidated_004

/-!
# No normal topological group contains a closed copy of the Sorgenfrey line

Suppose that e embeds the Sorgenfrey line as a closed subspace of G.
For 0 ≤ t ≤ 1 consider the products e(t)e(−t). As in Lucas Wiman's solution
of TBE-OP-0688, no free ultrafilter on the interval can make these products
converge. The two orientations force exactly one factor to converge, whereas
group operations would then give convergence of both factors.

This shows that every subset of the product image is closed, and that each
fiber is finite. Hence we have a closed discrete set of size continuum.
It lies in the closure of a separable subspace, the continuous image of the
Sorgenfrey plane under multiplication of the two embedded factors. Jones's
lemma on that closed separable subspace contradicts normality.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
The imported one-sided ultrafilter lemma and the free abelian group lemma
are due to Lucas Wiman's contributions. Parts of the cancellation argument
and the reductions to additive groups adapt his Lean proofs.
-/

open Filter Set Topology TopologicalSpace Cardinal Function
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.SorgenfreyProducts

private abbrev K := Icc (0 : ℝ) 1

private theorem lift_limit {G : Type} [TopologicalSpace G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) {F : Ultrafilter ℝ}
    {u : ℝ → SorgenfreyLine} {y : G} (hy : Tendsto (e ∘ u) F (𝓝 y)) :
    ∃ x, Tendsto u F (𝓝 x) := by
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
    (Eventually.of_forall fun t => mem_range_self (u t))
  exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- The anti-diagonal product can only converge along a principal ultrafilter. -/
private theorem principal {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) (F : Ultrafilter ℝ)
    (hF : (F : Filter ℝ) ≤ 𝓟 K) (y : G)
    (hy : Tendsto (fun t : ℝ => e (toReal.symm t) * e (toReal.symm (-t))) F (𝓝 y)) :
    ∃ x : ℝ, ({x} : Set ℝ) ∈ (F : Filter ℝ) := by
  by_contra h
  have hfree (x : ℝ) : ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ) :=
    (F.mem_or_compl_mem {x}).resolve_left fun hx => h ⟨x, hx⟩
  obtain ⟨a, _, ha⟩ := isCompact_Icc.ultrafilter_le_nhds F hF
  let P (t : ℝ) := e (toReal.symm t)
  let N (t : ℝ) := e (toReal.symm (-t))
  rcases TbeOp0688.one_sided F a ha hfree with ⟨hp, hn⟩ | ⟨hn, hp⟩
  · have hP : Tendsto P F (𝓝 (P a)) := (he.continuous.tendsto _).comp hp
    have hN : Tendsto N F (𝓝 ((P a)⁻¹ * y)) := by
      simpa only [P, N, inv_mul_cancel_left] using hP.inv.mul hy
    obtain ⟨z, hz⟩ := lift_limit he hN
    exact hn z hz
  · have hN : Tendsto N F (𝓝 (N a)) := (he.continuous.tendsto _).comp hn
    have hP : Tendsto P F (𝓝 (y * (N a)⁻¹)) := by
      simpa only [P, N, mul_inv_cancel_right] using hy.mul hN.inv
    obtain ⟨z, hz⟩ := lift_limit he hP
    exact hp z hz

variable {X : Type} [TopologicalSpace X]

private def OnlyPrincipal (f : ℝ → X) := ∀ (F : Ultrafilter ℝ), (F : Filter ℝ) ≤ 𝓟 K →
  ∀ y, Tendsto f F (𝓝 y) → ∃ x : ℝ, ({x} : Set ℝ) ∈ (F : Filter ℝ)

private theorem closed_image [T2Space X] {f : ℝ → X} (h : OnlyPrincipal f)
    {s : Set ℝ} (hs : s ⊆ K) : IsClosed (f '' s) := by
  apply isClosed_of_closure_subset
  intro y hy
  have hm : MapClusterPt y (𝓟 s) f := by
    rw [MapClusterPt, map_principal]
    exact mem_closure_iff_clusterPt.mp hy
  obtain ⟨F, hF, hf⟩ := mapClusterPt_iff_ultrafilter.mp hm
  obtain ⟨x, hx⟩ := h F (hF.trans (principal_mono.mpr hs)) y hf
  have he : ∀ᶠ z in (F : Filter ℝ), z = x := hx
  have hb : ∀ᶠ z in (F : Filter ℝ), z ∈ s := le_principal_iff.mp hF
  obtain ⟨_, rfl, hx'⟩ := (he.and hb).exists
  exact ⟨_, hx', tendsto_nhds_unique (tendsto_const_nhds.congr' (he.mono fun z hz =>
    congrArg f hz.symm)) hf⟩

private theorem finite_fiber {f : ℝ → X} (h : OnlyPrincipal f) (y : X) :
    {x ∈ K | f x = y}.Finite := by
  let s := {x ∈ K | f x = y}
  by_contra hn
  have : NeBot (cofinite ⊓ 𝓟 s) := by
    apply frequently_mem_iff_neBot.mp
    intro he
    apply hn
    simpa [s] using mem_cofinite.mp (show sᶜ ∈ cofinite from he)
  obtain ⟨F, hF⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 s)
  have hs : ∀ᶠ z in (F : Filter ℝ), z ∈ s := le_principal_iff.mp (hF.trans inf_le_right)
  obtain ⟨x, hx⟩ := h F (le_principal_iff.mpr (hs.mono fun _ hz => hz.1)) y
    (tendsto_const_nhds.congr' (hs.mono fun _ hz => hz.2.symm))
  have hne : ∀ᶠ z in (F : Filter ℝ), z ≠ x :=
    (hF.trans inf_le_left) (show {x}ᶜ ∈ cofinite by simp)
  exact (hne.and (show ∀ᶠ z in (F : Filter ℝ), z = x from hx)).exists.elim
    fun _ hz => hz.1 hz.2

private theorem large_image {f : ℝ → X} (h : OnlyPrincipal f) : 𝔠 ≤ #(f '' K) := by
  have count (y : X) : Countable {x ∈ K | f x = y} := (finite_fiber h y).countable
  choose u hu using fun y => Countable.exists_injective_nat ↥{x ∈ K | f x = y}
  let g (x : K) : ↥(f '' K) × ℕ := (⟨f x, mem_image_of_mem f x.property⟩,
    u (f x) ⟨x.val, x.property, rfl⟩)
  have hg : Injective g := by
    intro x z he
    have e : f x = f z := congrArg (fun p => p.1.val) he
    have eq : ∀ (x : K) (y : X) (ey : f x = y), (g x).2 = u y ⟨x.val, x.property, ey⟩ :=
      by rintro x _ rfl; rfl
    have he' : (g x).2 = (g z).2 := congrArg Prod.snd he
    rw [eq x _ e, eq z _ rfl] at he'
    have hval := congrArg Subtype.val (hu _ he')
    exact Subtype.ext hval
  have hc := mk_le_of_injective hg
  rw [mk_Icc_real zero_lt_one, mk_prod, lift_id, lift_id, mk_nat] at hc
  exact (le_max_iff.mp (hc.trans (mul_le_max_of_aleph0_le_right le_rfl))).resolve_right
    aleph0_lt_continuum.not_ge

private theorem discrete_image [T2Space X] {f : ℝ → X} (h : OnlyPrincipal f) :
    IsDiscrete (f '' K) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro y hy
  have hc : IsClosed (f '' K \ {y}) := by
    rw [← image_sdiff_preimage]
    exact closed_image h sdiff_subset
  refine ⟨_, hc.isOpen_compl, ?_⟩
  ext x
  by_cases hxy : x = y
  · simp [hxy, hy]
  · simp [hxy]

/-- Apply Jones's lemma inside the closure of a countable set. -/
private theorem jones [NormalSpace X] {s : Set X}
    (hs : IsSeparable s) (hc : IsClosed s) (hd : IsDiscrete s) (hl : 𝔠 ≤ #s) : False := by
  obtain ⟨c, hcount, hsub⟩ := hs
  have : Countable c := hcount
  have : SeparableSpace (closure c) :=
    ((denseRange_inclusion_iff (subset_closure (s := c))).mpr subset_rfl).separableSpace
      (continuous_inclusion _)
  have : NormalSpace (closure c) := isClosed_closure.isClosedEmbedding_subtypeVal.normalSpace
  let D := (Subtype.val : closure c → X) ⁻¹' s
  let e (x : s) : D := ⟨⟨x.val, hsub x.property⟩, x.property⟩
  exact not_normalSpace_of_exists_closed_discrete_continuum_le
    ⟨D, hc.preimage continuous_subtypeVal,
      hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective,
      hl.trans (mk_le_of_injective (show Injective e from fun _ _ h =>
        Subtype.ext (congrArg (fun t => t.val.val) h)))⟩ ‹_›

open ArhangelskiiTkachenkoGroups1 ArhangelskiiTkachenkoGroups2
open Opit1MobiOrderedCpMauldin CpTheoryAndFunctionSpaces

/-- The Sorgenfrey line has no closed embedding into a normal Hausdorff group. -/
public theorem op0310 : ¬ At192SorgenfreyLineClosedInNormalGroup := by
  rintro ⟨G, _, _, e, _, _, _, he⟩
  let m (p : SorgenfreyLine × SorgenfreyLine) := e p.1 * e p.2
  let f (t : ℝ) := m (toReal.symm t, toReal.symm (-t))
  have h : OnlyPrincipal f := principal he
  have hm : Continuous m := (he.continuous.comp continuous_fst).mul
    (he.continuous.comp continuous_snd)
  have hs : IsSeparable (f '' K) := (isSeparable_range hm).mono (by
    rintro _ ⟨t, _, rfl⟩
    exact ⟨_, rfl⟩)
  exact jones hs (closed_image h subset_rfl) (discrete_image h) (large_image h)

/-! ## Consequences for closed embeddings -/

/-- Even a perfectly normal example cannot always be embedded as requested. -/
public theorem op0230 : ¬ At191NormalSpaceClosedInNormalGroup := by
  intro h
  exact op0310 (h SorgenfreyLine inferInstance inferInstance)

/-- Paracompactness of both spaces does not suffice either. -/
public theorem op0231 : ¬ At193ParacompactSpaceClosedInParacompactGroup := by
  intro h
  obtain ⟨G, g, t, e, hg, ht, _, he⟩ := h SorgenfreyLine inferInstance inferInstance
  exact op0310 ⟨G, g, t, e, hg, ht, inferInstance, he⟩

/-- In particular, the prescribed topology on the abstract free abelian group
need not exist. -/
public theorem op1940 : ¬ FreeAbelianGroupNormalSpaceNormalTopologyClosed := by
  intro h
  obtain ⟨t, ht, h₂, hn, he⟩ := h SorgenfreyLine _ _ inferInstance inferInstance
    (TbeOp1139.isAbstractFreeAbelianGroup_abelianization_freeGroup _)
  exact op0310 ⟨Group.Abelianization (FreeGroup SorgenfreyLine),
    inferInstance, t, _, ht, h₂, hn, he⟩

/-- Pointwise addition gives the same obstruction in every normal Cₚ space. -/
public theorem op1067 : ¬ SorgenfreyLineClosedInNormalCp := by
  rintro ⟨X, _, f, _, hn, hf⟩
  let A : AddSubgroup (X → ℝ) :=
    { carrier := {g | Continuous g}
      zero_mem' := continuous_const
      add_mem' := fun hx hy => hx.add hy
      neg_mem' := fun hx => hx.neg }
  have ht : IsTopologicalGroup (Multiplicative A) :=
    { continuous_mul := (continuous_add : Continuous fun p : A × A => p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : A => -x) }
  exact op0310 ⟨Multiplicative A, inferInstance, inferInstance, f, ht,
    inferInstanceAs (T2Space A), hn, hf⟩

private theorem no_tvs {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {f : SorgenfreyLine → E} (ht : IsRealTvs E) (hn : NormalSpace E)
    (hf : IsClosedEmbedding f) : False := by
  have hg : IsTopologicalGroup (Multiplicative E) :=
    { continuous_mul := ht.2.1
      continuous_inv := ht.2.2.1 }
  exact op0310 ⟨Multiplicative E, inferInstance, inferInstance, f, hg, ht.1, hn, hf⟩

/-- The universal embedding assertion fails for normal linear spaces. -/
public theorem op1426 : ¬ EveryNormalClosedInNormalTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hn, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  exact no_tvs ht hn hf

/-- The universal embedding assertion fails for normal locally convex spaces. -/
public theorem op1425 : ¬ EveryNormalClosedInNormalLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hn, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  exact no_tvs ht.1 hn hf

/-- The universal embedding assertion fails for paracompact linear spaces. -/
public theorem op1428 : ¬ EveryParacompactClosedInParacompactTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, _, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  have : T2Space E := ht.1
  exact no_tvs ht inferInstance hf

/-- The universal embedding assertion fails for paracompact locally convex spaces. -/
public theorem op1427 : ¬ EveryParacompactClosedInParacompactLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, _, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  have : T2Space E := ht.1.1
  exact no_tvs ht.1 inferInstance hf

private theorem line_cwn : IsCollectionwiseNormal SorgenfreyLine := by
  have : CollectionwiseNormalSpace SorgenfreyLine := collectionwiseNormalSpace_of_paracompactSpace
  intro ι H hc hd
  obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H hc hd
  exact ⟨U, fun i => ⟨ho i, hs i⟩, hp⟩

private theorem normal_of_cwn (h : IsCollectionwiseNormal X) : NormalSpace X := by
  have : CollectionwiseNormalSpace X := by
    constructor
    intro s hc hd
    obtain ⟨U, ho, hp⟩ := h s (fun x => x.val) (fun x => hc _ x.property) hd
    exact ⟨U, fun i => (ho i).1, fun i => (ho i).2, hp⟩
  infer_instance

/-- The universal embedding assertion fails for collectionwise normal linear spaces. -/
public theorem op1870 : ¬ EveryCwnClosedInCwnTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hc, hf⟩ := h SorgenfreyLine inferInstance line_cwn
  exact no_tvs ht (normal_of_cwn hc) hf

/-- The same holds for collectionwise normal locally convex spaces. -/
public theorem op2284 : ¬ EveryCwnClosedInCwnLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hc, hf⟩ := h SorgenfreyLine inferInstance line_cwn
  exact no_tvs ht.1 (normal_of_cwn hc) hf

/-- Collectionwise normality does not guarantee a closed embedding in a normal Cₚ. -/
public theorem op2285 : ¬ EveryCwnClosedInNormalCp := by
  intro h
  exact op1067 (h SorgenfreyLine inferInstance line_cwn)

end TopologyByExample.OpenProblems.Solutions.SorgenfreyProducts

end _Consolidated_004

-- Source: Glasner/Results.lean
section _Consolidated_005

/-!
# Glasner's monothetic group question and syndetic difference sets

An integer witness gives a counterexample on the infinite cyclic group itself.
Each continuous character is trivial, because each neighborhood of every point
meets every Bohr neighborhood of zero. The missed translate precludes extreme
amenability by the criterion for syndetic difference sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open scoped Pointwise

namespace TopologyByExample.Glasner

/-- The fixed point criterion for a topological group with a dense cyclic subgroup. -/
theorem extremely_iff {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k}) :
    IsExtremelyAmenable G ↔ ∀ S : Set ℤ, (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) →
      Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y}) :=
  ⟨dense_differences_of_extremely a ha, extremely_of_dense_differences a⟩

private abbrev Z := Multiplicative ℤ

@[instance_reducible]
private def basis {U : ℕ → Set ℤ} (h : IntegerBasis U) : GroupFilterBasis Z := by
  let B (n : ℕ) := {x : Z | x.toAdd ∈ U n}
  have anti : Antitone B := by
    apply antitone_nat_of_succ_le
    intro n x hx
    change x.toAdd ∈ U n
    simpa only [add_zero] using h.add n x.toAdd 0 hx (h.zero _)
  refine groupFilterBasisOfComm (range B) (range_nonempty B) ?_ ?_ ?_ ?_
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact ⟨_, ⟨max i j, rfl⟩, subset_inter (anti (le_max_left _ _)) (anti (le_max_right _ _))⟩
  · rintro _ ⟨n, rfl⟩
    exact h.zero n
  · rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n + 1, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact h.add n x.toAdd y.toAdd hx hy
  · rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, fun x hx ↦ h.neg n x.toAdd hx⟩

private theorem trivial {U : ℕ → Set ℤ} (h : IntegerBasis U) (χ : Z →* Circle)
    (hc : @Continuous Z Circle (basis h).topology _ χ) (x : Z) : χ x = 1 := by
  let := (basis h).topology
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hone, hd⟩ := t2_separation hn
  have he : (fun z : Z ↦ χ (x * z)) ⁻¹' V ∈ 𝓝 1 :=
    (hv.preimage (hc.comp (continuous_const.mul continuous_id))).mem_nhds (by simpa using hx)
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := (basis h).nhds_one_hasBasis.mem_iff.mp he
  let : TopologicalSpace ℤ := addBohrTopology ℤ
  let f (k : ℤ) := χ (.ofAdd k)
  have hf : Continuous f :=
    continuous_iff_le_induced.mpr (iInf_le _
      (⟨f, fun i j ↦ χ.map_mul (.ofAdd i) (.ofAdd j)⟩ :
        {f : ℤ → Circle // ∀ i j, f (i + j) = f i * f j}))
  have hD : f ⁻¹' W ∈ @nhds ℤ (addBohrTopology ℤ) 0 :=
    hf.continuousAt.preimage_mem_nhds (hw.mem_nhds (show χ 1 ∈ W by rwa [map_one]))
  obtain ⟨k, hk, hm⟩ := h.meets n x.toAdd _ hD
  have hm' : χ (x * (x⁻¹ * .ofAdd k)) ∈ V := hsub
    (show x⁻¹ * .ofAdd k ∈ {y : Z | y.toAdd ∈ U n} from
      show -x.toAdd + k ∈ U n by rwa [add_comm, ← sub_eq_add_neg])
  rw [mul_inv_cancel_left] at hm'
  exact disjoint_left.mp hd hm' hk

/-- TBE-OP-0079 is equivalent to a condition on sets of integers. -/
theorem glasner_iff_integerWitness : GlasnerMonotheticMapNotExtremelyAmenable ↔ IntegerWitness := by
  refine ⟨witness_of_glasner, ?_⟩
  rintro ⟨U, S, d, hu, hs, hmiss⟩
  let := (basis hu).topology
  have ht : T2Space Z := by
    apply IsTopologicalGroup.t2Space_of_one_sep
    intro x hx
    obtain ⟨n, hn⟩ := hu.separates x.toAdd hx
    exact ⟨_, (basis hu).mem_nhds_one (show {y : Z | y.toAdd ∈ U n} ∈ basis hu from
      ⟨n, rfl⟩), hn⟩
  let a : Z := .ofAdd 1
  have hp (k : ℤ) : (a ^ k).toAdd = k := by simp [a, toAdd_zpow]
  have ha : Dense {g : Z | ∃ k : ℤ, g = a ^ k} := by
    intro g
    exact subset_closure ⟨g.toAdd, Multiplicative.toAdd.injective (hp _).symm⟩
  refine ⟨Z, inferInstance, inferInstance, a, inferInstance, ht, ha, trivial hu, ?_⟩
  intro he
  have hd := (extremely_iff a ha).mp he S hs
  have hv : (fun y : Z ↦ a ^ d * y) '' {y : Z | y.toAdd ∈ U 0} ∈ 𝓝 (a ^ d) :=
    ((basis hu).nhds_hasBasis _).mem_of_mem ⟨0, rfl⟩
  obtain ⟨_, ⟨z, hz, heq⟩, _, ⟨x, hx, y, hy, rfl⟩, rfl⟩ :=
    mem_closure_iff_nhds.mp (hd _) _ hv
  have heq' : d + z.toAdd = x - y := by
    have := congrArg Multiplicative.toAdd heq
    simpa only [toAdd_mul, hp] using this
  exact hmiss x hx y hy (by rwa [← heq', add_comm, add_sub_cancel_right])

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0050. -/
theorem not_pestov_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  obtain ⟨U, S, d, hu, hs, hmiss⟩ := witness_of_glasner h
  intro hp
  obtain ⟨_, ⟨x, hx, y, hy, rfl⟩, hm⟩ := hu.meets 0 d _ (hp S hs)
  exact hmiss x hx y hy hm

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0078. -/
theorem not_abelian_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ GlasnerMinimallyAlmostPeriodicAbelianFixedPoint := by
  obtain ⟨G, g, t, a, htop, ht, _, hc, hn⟩ := h
  intro he
  apply hn
  intro X tx act hcompact ht₂ hne ha
  exact he G htop ht hc X act hne hcompact ht₂ ha

end TopologyByExample.Glasner

end
end _Consolidated_005

-- Source: TbeOp1757/CantorCovers.lean
section _Consolidated_006

/-!
# Covers of subsets of the Cantor space by cylinders

Bookkeeping for the Haar null sets `IsCantorNull` of `{0, 1}^ℕ` used in the catalogue statement
`TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor` (TBE-OP-1757).
A cylinder `cyl s v` is the set of sequences agreeing with `v` on the finite set `s`; it has
measure `2⁻ᶜᵃʳᵈ ˢ`. `CylCover N r` says that `N` is covered by a sequence of cylinders all of
whose partial sums of measures are at most `r`. We prove

* `cylCover_iUnion` and `isCantorNull_iUnion`: countable unions;
* `IsCantorNull.exists_frequently`: a null set is covered by one sequence of cylinders with
  summable measures, each of its points lying in cylinders of arbitrarily large index;
* `isCantorNull_of_frequently`: a set lying in infinitely many of the sets `W n`, where `W n` is
  covered by finitely many cylinders of total measure at most `2⁻ⁿ`, is null.

This is the standard elementary measure theory of cylinders, proved directly, in parallel with
the file `Boxes` of the TBE-OP-1003 machinery (whose two generic summation lemmas we reuse).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (sum_range_unpair_le
  sum_finset_le_of_rows)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The cylinder of sequences agreeing with `v` on the finite set `s`. -/
def cyl (s : Finset ℕ) (v : ℕ → Bool) : Set (ℕ → Bool) := {x | ∀ i ∈ s, x i = v i}

/-- `CylCover N r`: `N` is covered by cylinders `cyl (s n) (v n)` all of whose partial sums of
measures `2⁻ᶜᵃʳᵈ ˢ ⁿ` are at most `r`. -/
def CylCover (N : Set (ℕ → Bool)) (r : ℝ) : Prop :=
  ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), N ⊆ ⋃ n, cyl (s n) (v n) ∧
    ∀ k : ℕ, ∑ n ∈ range k, (1 / 2 : ℝ) ^ (s n).card ≤ r

/-- Covers pass to subsets and to larger bounds. -/
theorem CylCover.mono {N N' : Set (ℕ → Bool)} {r r' : ℝ} (H : CylCover N r) (hN : N' ⊆ N)
    (hr : r ≤ r') : CylCover N' r' := by
  obtain ⟨s, v, hcov, hsum⟩ := H
  exact ⟨s, v, hN.trans hcov, fun k => (hsum k).trans hr⟩

/-- `IsCantorNull` in terms of `CylCover`. -/
theorem isCantorNull_iff_cylCover {N : Set (ℕ → Bool)} :
    IsCantorNull N ↔ ∀ ε : ℝ, 0 < ε → CylCover N ε := by
  constructor
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H ε hε
    exact ⟨s, v, hcov, fun k => (hsum k).le⟩
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H (ε / 2) (by positivity)
    exact ⟨s, v, hcov, fun k => (hsum k).trans_lt (by linarith)⟩

/-- Null sets pass to subsets. -/
theorem IsCantorNull.mono {N N' : Set (ℕ → Bool)} (H : IsCantorNull N) (hN : N' ⊆ N) :
    IsCantorNull N' :=
  isCantorNull_iff_cylCover.2 fun ε hε => (isCantorNull_iff_cylCover.1 H ε hε).mono hN le_rfl

/-- Covers of countably many sets with summable bounds `r m` combine into a cover of the union
with bound `∑' m, r m`. -/
theorem cylCover_iUnion {N : ℕ → Set (ℕ → Bool)} {r : ℕ → ℝ} (H : ∀ m, CylCover (N m) (r m))
    (hr : Summable r) (hr0 : ∀ m, 0 ≤ r m) : CylCover (⋃ m, N m) (∑' m, r m) := by
  choose s v hcov hsum using H
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun k => ?_⟩
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov m hm)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa [Nat.unpair_pair] using hi⟩
  · exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) r hr hr0 (fun m k => hsum m k)) k

/-- A countable union of null subsets of the Cantor space is null. -/
theorem isCantorNull_iUnion {S : ℕ → Set (ℕ → Bool)} (H : ∀ m, IsCantorNull (S m)) :
    IsCantorNull (⋃ m, S m) := by
  refine isCantorNull_iff_cylCover.2 fun ε hε => ?_
  have hsum : Summable fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, ε / 4 * (1 / 2 : ℝ) ^ m = ε / 2 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  have := cylCover_iUnion (r := fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m)
    (fun m => isCantorNull_iff_cylCover.1 (H m) _ (by positivity)) hsum (fun m => by positivity)
  exact this.mono subset_rfl (by rw [htsum]; linarith)

/-- A null subset of the Cantor space is covered by a single sequence of cylinders with summable
measures such that every point of the set lies in cylinders of arbitrarily large index. -/
theorem IsCantorNull.exists_frequently {N : Set (ℕ → Bool)} (H : IsCantorNull N) :
    ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), Summable (fun n => (1 / 2 : ℝ) ^ (s n).card) ∧
      ∀ t ∈ N, ∀ J : ℕ, ∃ j ≥ J, t ∈ cyl (s j) (v j) := by
  have H' := fun m : ℕ => isCantorNull_iff_cylCover.1 H ((1 / 2 : ℝ) ^ m) (by positivity)
  choose s v hcov hsum using H'
  have hgeo : Summable fun m : ℕ => (1 / 2 : ℝ) ^ m :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun t ht J => ?_⟩
  · refine summable_of_sum_range_le (c := ∑' m : ℕ, (1 / 2 : ℝ) ^ m)
      (fun j => by positivity) fun k => ?_
    exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) _ hgeo (fun m => by positivity)
        (fun m k => hsum m k)) k
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov J ht)
    exact ⟨Nat.pair J i, Nat.left_le_pair J i, by simpa [Nat.unpair_pair] using hi⟩

/-- Splitting a sum of an `if` at a threshold `M`. -/
theorem sum_range_ite_le (a b : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (M k : ℕ) :
    ∑ i ∈ range k, (if i < M then a i else b i) ≤
      ∑ i ∈ range M, a i + ∑ i ∈ range k, b i := by
  rw [Finset.sum_ite]
  gcongr ?_ + ?_
  · refine Finset.sum_le_sum_of_subset_of_nonneg (fun i hi => ?_) fun i _ _ => ha i
    simp only [Finset.mem_filter, Finset.mem_range] at hi ⊢
    exact hi.2
  · exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      fun i _ _ => hb i

/-- The padding sum `∑_{i<k} 2^-(n+i+1) ≤ 2⁻ⁿ`. -/
theorem sum_range_pow_succ_le (n k : ℕ) :
    ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) ≤ (1 / 2 : ℝ) ^ n := by
  have h : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) =
      (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← pow_add]; congr 1; omega
  rw [h]
  calc (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i ≤ (1 / 2 : ℝ) ^ (n + 1) * 2 :=
        by gcongr; exact sum_geometric_two_le k
    _ = (1 / 2 : ℝ) ^ n := by rw [pow_succ]; ring

/-- **Borel–Cantelli for cylinders.** If each `W n` is covered by the finitely many cylinders
`cyl (s n i) (v n i)`, `i < M n`, of total measure at most `2⁻ⁿ`, then every set lying, for every
`n₀`, in some `W n` with `n ≥ n₀` is null. -/
theorem isCantorNull_of_frequently {S : Set (ℕ → Bool)} {W : ℕ → Set (ℕ → Bool)} (M : ℕ → ℕ)
    (s : ℕ → ℕ → Finset ℕ) (v : ℕ → ℕ → ℕ → Bool)
    (hW : ∀ n, W n ⊆ ⋃ i ∈ range (M n), cyl (s n i) (v n i))
    (hM : ∀ n, ∑ i ∈ range (M n), (1 / 2 : ℝ) ^ (s n i).card ≤ (1 / 2 : ℝ) ^ n)
    (hS : ∀ z ∈ S, ∀ n₀, ∃ n ≥ n₀, z ∈ W n) : IsCantorNull S := by
  classical
  refine isCantorNull_iff_cylCover.2 fun δ hδ => ?_
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (by positivity : 0 < δ / 4)
    (by norm_num : (1 / 2 : ℝ) < 1)
  -- row `m` lists the cylinders of `W (n₀ + m)`, padded by small cylinders
  let s' : ℕ → ℕ → Finset ℕ := fun m i =>
    if i < M (n₀ + m) then s (n₀ + m) i else range (n₀ + m + i + 1)
  let v' : ℕ → ℕ → ℕ → Bool := fun m i => if i < M (n₀ + m) then v (n₀ + m) i else fun _ => false
  have hrow : ∀ m, CylCover (W (n₀ + m)) (2 * (1 / 2 : ℝ) ^ (n₀ + m)) := by
    intro m
    refine ⟨s' m, v' m, fun z hz => ?_, fun k => ?_⟩
    · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hW _ hz)
      have hi' : i < M (n₀ + m) := Finset.mem_range.1 hi
      exact mem_iUnion.2 ⟨i, by simpa [s', v', hi'] using hzi⟩
    · have hk : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (s' m i).card = ∑ i ∈ range k,
          (if i < M (n₀ + m) then (1 / 2 : ℝ) ^ (s (n₀ + m) i).card
            else (1 / 2 : ℝ) ^ (n₀ + m + i + 1)) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        by_cases hi : i < M (n₀ + m) <;> simp [s', hi]
      rw [hk]
      refine (sum_range_ite_le _ _ (fun _ => by positivity) (fun _ => by positivity) _ _).trans ?_
      have := sum_range_pow_succ_le (n₀ + m) k
      linarith [hM (n₀ + m)]
  have hsum : Summable fun m : ℕ => 2 * (1 / 2 : ℝ) ^ (n₀ + m) := by
    simp_rw [pow_add]
    exact ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _).mul_left _
  have htsum : ∑' m : ℕ, 2 * (1 / 2 : ℝ) ^ (n₀ + m) = 4 * (1 / 2 : ℝ) ^ n₀ := by
    simp_rw [pow_add]
    rw [tsum_mul_left, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    ring
  refine (cylCover_iUnion hrow hsum (fun m => by positivity)).mono (fun z hz => ?_)
    (by rw [htsum]; linarith)
  obtain ⟨n, hn, hzn⟩ := hS z hz n₀
  exact mem_iUnion.2 ⟨n - n₀, by rwa [Nat.add_sub_cancel' hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end
end _Consolidated_006

-- Source: TbeOp1972And2401.lean
section _Consolidated_007

/-!
# Resolutions of `TBE-OP-1972` and `TBE-OP-2401`

Refutes Dikranjan–Shakhmatov Question 7 (`OPIT II`, Ch. 41, Question 7, p. 390) in both the
general (`TBE-OP-1972`) and abelian (`TBE-OP-2401`) weight-`τ` forms at `τ = ℵ₀`, `n = 1` in ZFC:

1. Every normal space `X` with `CoveringDimLe n X` satisfies `CozeroCoveringDimLe n X`
   (`CoveringDimLe n (StoneCech X)`), via finite shrinking on `StoneCech X`, pullback to `X`,
   preservation of empty finite intersections of closed sets under `closure ∘ (stoneCechUnit '' ·)`
   (by Urysohn's lemma and `stoneCechExtend`), and finite swelling on `StoneCech X`.
   In particular, `Multiplicative ℝ` and `Circle` both satisfy `CozeroCoveringDimLe 1` and have
   `topWeight ≤ ℵ₀`.
2. If both `Multiplicative ℝ` and `Circle` embed as topological subgroups of a Hausdorff
   topological group `H`, then `[0, 1]²` embeds as a closed subspace of `H` (`TbeOp0460`). Since
   every Hausdorff topological group is completely regular (`IsTopologicalGroup.rightUniformSpace`),
   `stoneCechUnit : H → StoneCech H` is injective, so `stoneCechUnit ∘ f` is a closed embedding of
   `[0, 1]²` into `StoneCech H`, contradicting `CozeroCoveringDimLe 1 H`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478
open TopologyByExample.OpenProblems.Solutions.TbeOp0460

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401

/-! ### Finite shrinking and swelling lemmas on normal spaces -/

/-- Every finite open cover of a normal space admits an open shrinking whose closures refine it. -/
private theorem finite_shrinking {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {k : ℕ} (U : Fin k → Set X) (hUopen : ∀ i, IsOpen (U i)) (hUcov : ⋃ i, U i = Set.univ) :
    ∃ W : Fin k → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      ⋃ i, W i = Set.univ := by
  have hstep : ∀ r ≤ k, ∃ W : Fin k → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i = Set.univ) ∧
      (∀ i, i.val < r → closure (W i) ⊆ U i) ∧ (∀ i, r ≤ i.val → W i = U i) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, hUopen, hUcov, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl⟩
    | succ r ih =>
      intro hr
      obtain ⟨W, hWopen, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hr)
      let i₀ : Fin k := ⟨r, hr⟩
      let C : Set X := (⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j)ᶜ
      have hCcl : IsClosed C :=
        (isOpen_biUnion fun j _ ↦ hWopen j).isClosed_compl
      have hCsub : C ⊆ U i₀ := by
        intro x hx
        have hmem : x ∈ ⋃ j, W j := hWcov.symm ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hmem
        by_cases hji : j = i₀
        · subst hji; rwa [hWge i₀ le_rfl] at hj
        · exact False.elim (hx (mem_biUnion hji hj))
      obtain ⟨V, hVopen, hCV, hVcl⟩ := normal_exists_closure_subset hCcl (hUopen i₀) hCsub
      refine ⟨Function.update W i₀ V, ?_, ?_, ?_, ?_⟩
      · intro j
        by_cases hji : j = i₀
        · subst hji; simpa using hVopen
        · simpa [Function.update, hji] using hWopen j
      · apply eq_univ_of_forall
        intro x
        by_cases hx : x ∈ ⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j
        · obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.1 hx
          refine mem_iUnion.2 ⟨j, ?_⟩
          rw [Function.update_of_ne hji]
          exact hxj
        · refine mem_iUnion.2 ⟨i₀, ?_⟩
          simpa [Function.update] using hCV hx
      · intro j hj
        by_cases hji : j = i₀
        · subst hji; simpa [Function.update] using hVcl
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hji (Fin.ext h)
          simpa [Function.update, hji] using hWlt j hjlt
      · intro j hj
        have hji : j ≠ i₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hji] using hWge j (Nat.le_of_succ_le hj)
  obtain ⟨W, hWopen, hWcov, hWlt, _⟩ := hstep k le_rfl
  exact ⟨W, hWopen, fun i ↦ hWlt i i.isLt, hWcov⟩

/-- Every finite closed cover of a normal space with order at most `n + 1`, refining an open family
`U`, can be swollen to an open cover refining `U` of the same order at most `n + 1`. -/
private theorem finite_swelling {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {m n : ℕ} (K U : Fin m → Set X) (hKcl : ∀ j, IsClosed (K j)) (hUopen : ∀ j, IsOpen (U j))
    (hKU : ∀ j, K j ⊆ U j) (hKcov : ⋃ j, K j = Set.univ)
    (hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅) :
    ∃ V : Fin m → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ U j) ∧ (⋃ j, V j = Set.univ) ∧
      ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, V j = ∅ := by
  have hstep : ∀ r ≤ m, ∃ (V L : Fin m → Set X),
      (∀ j, j.val < r → IsOpen (V j) ∧ K j ⊆ V j ∧ closure (V j) ⊆ U j ∧ L j = closure (V j)) ∧
      (∀ j, r ≤ j.val → L j = K j) ∧
      (∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, L j = ∅) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, K, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl, hKord⟩
    | succ r ih =>
      intro hr
      obtain ⟨V, L, hVlt, hLge, hLord⟩ := ih (Nat.le_of_succ_le hr)
      have hLcl : ∀ j, IsClosed (L j) := fun j ↦ by
        by_cases hj : j.val < r
        · rw [(hVlt j hj).2.2.2]; exact isClosed_closure
        · rw [hLge j (Nat.le_of_not_lt hj)]; exact hKcl j
      let j₀ : Fin m := ⟨r, hr⟩
      let badIdx : Finset (Finset (Fin m)) :=
        Finset.univ.filter fun I ↦ j₀ ∉ I ∧ n + 1 ≤ I.card
      let Bad : Set X := ⋃ I ∈ badIdx, ⋂ l ∈ I, L l
      have hBadcl : IsClosed Bad :=
        (Finset.finite_toSet badIdx).isClosed_biUnion fun I _ ↦
          isClosed_biInter fun l _ ↦ hLcl l
      have hKsub : K j₀ ⊆ U j₀ \ Bad := by
        intro x hx
        refine ⟨hKU j₀ hx, fun hxBad ↦ ?_⟩
        obtain ⟨I, hIbad, hxI⟩ := mem_iUnion₂.1 hxBad
        simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and] at hIbad
        have hcard : n + 2 ≤ (insert j₀ I).card := by
          rw [Finset.card_insert_of_notMem hIbad.1]; omega
        have hxIns : x ∈ ⋂ l ∈ insert j₀ I, L l := by
          refine mem_biInter fun l hl ↦ ?_
          rcases Finset.mem_insert.1 hl with rfl | hlI
          · rw [hLge j₀ le_rfl]; exact hx
          · exact mem_iInter₂.1 hxI l hlI
        rw [hLord (insert j₀ I) hcard] at hxIns
        exact hxIns
      obtain ⟨W, hWopen, hKW, hWcl⟩ :=
        normal_exists_closure_subset (hKcl j₀) ((hUopen j₀).sdiff hBadcl) hKsub
      refine ⟨Function.update V j₀ W, Function.update L j₀ (closure W), ?_, ?_, ?_⟩
      · intro j hj
        by_cases hjj : j = j₀
        · subst hjj
          simp only [Function.update_self]
          exact ⟨hWopen, hKW, hWcl.trans sdiff_subset, trivial⟩
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hjj (Fin.ext h)
          simpa [Function.update, hjj] using hVlt j hjlt
      · intro j hj
        have hjj : j ≠ j₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hjj] using hLge j (Nat.le_of_succ_le hj)
      · intro I hIcard
        by_cases hj₀I : j₀ ∈ I
        · let I' := I.erase j₀
          have hI'bad : I' ∈ badIdx := by
            simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and]
            refine ⟨Finset.notMem_erase j₀ I, ?_⟩
            have hce := Finset.card_erase_add_one hj₀I
            dsimp only [I']
            omega
          ext x
          simp only [mem_iInter, mem_empty_iff_false, iff_false]
          intro hx
          have hxW : x ∈ closure W := by
            have := hx j₀ hj₀I
            simpa [Function.update_self] using this
          have hxBad : x ∈ Bad := by
            refine mem_iUnion₂.2 ⟨I', hI'bad, mem_biInter fun l hl ↦ ?_⟩
            have hlj : l ≠ j₀ := (Finset.mem_erase.1 hl).1
            have := hx l (Finset.erase_subset j₀ I hl)
            simpa [Function.update, hlj] using this
          exact (hWcl hxW).2 hxBad
        · have hEq : (⋂ j ∈ I, Function.update L j₀ (closure W) j) = ⋂ j ∈ I, L j := by
            refine iInter₂_congr fun j hj ↦ ?_
            have hjj : j ≠ j₀ := fun h ↦ hj₀I (h ▸ hj)
            simp [Function.update, hjj]
          rw [hEq]
          exact hLord I hIcard
  obtain ⟨V, L, hVlt, _, hLord⟩ := hstep m le_rfl
  refine ⟨V, fun j ↦ (hVlt j j.isLt).1, fun j ↦ subset_closure.trans (hVlt j j.isLt).2.2.1, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hKcov.symm ▸ trivial : x ∈ ⋃ j, K j)
    exact mem_iUnion.2 ⟨j, (hVlt j j.isLt).2.1 hj⟩
  · intro I hIcard
    apply eq_empty_of_subset_empty
    rw [← hLord I hIcard]
    refine iInter₂_mono fun j _ ↦ ?_
    rw [(hVlt j j.isLt).2.2.2]
    exact subset_closure

/-! ### Stone–Čech preservation of covering dimension on normal spaces -/

/-- Two disjoint closed subsets of a normal space have disjoint closures in `StoneCech X`. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hfA, hfB, hf01⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x ↦ ⟨f x, hf01 x⟩
  have hg : Continuous g := f.continuous.subtype_mk hf01
  let G : StoneCech X → unitInterval := stoneCechExtend hg
  have hGcont : Continuous G := continuous_stoneCechExtend hg
  have hGA : closure (stoneCechUnit '' A) ⊆ G ⁻¹' {(0 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfA hx)
  have hGB : closure (stoneCechUnit '' B) ⊆ G ⁻¹' {(1 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfB hx)
  refine disjoint_left.2 fun y hyA hyB ↦ ?_
  have h0 : G y = 0 := hGA hyA
  have h1 : G y = 1 := hGB hyB
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

/-- Any finite family of closed subsets of a normal space with empty intersection has empty
intersection of closures in `StoneCech X`. -/
private theorem biInter_closure_stoneCechUnit_eq_empty {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {ι : Type*} (I : Finset ι) (F : ι → Set X)
    (hFcl : ∀ i ∈ I, IsClosed (F i)) (hempty : ⋂ i ∈ I, F i = ∅) :
    ⋂ i ∈ I, closure (stoneCechUnit '' F i) = ∅ := by
  classical
  induction I using Finset.induction_on generalizing F with
  | empty =>
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ] at hempty
    have : IsEmpty X := isEmpty_iff.2 fun x ↦ by
      have : x ∈ (univ : Set X) := trivial
      rw [hempty] at this
      exact this
    ext y
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ, mem_univ, mem_empty_iff_false,
      iff_false]
    have hcl : closure (range (stoneCechUnit : X → StoneCech X)) = ∅ := by
      rw [range_eq_empty_iff.2 ‹IsEmpty X›, closure_empty]
    rw [denseRange_stoneCechUnit.closure_eq] at hcl
    have : y ∈ (Set.univ : Set (StoneCech X)) := trivial
    rw [hcl] at this
    exact fun _ ↦ this
  | @insert a s has ih =>
    by_cases hs : s.Nonempty
    · have hdisj : Disjoint (F a) (⋂ i ∈ s, F i) := by
        refine disjoint_left.2 fun x hxa hxs ↦ ?_
        have : x ∈ ⋂ i ∈ insert a s, F i := by
          refine mem_biInter fun i hi ↦ ?_
          rcases Finset.mem_insert.1 hi with rfl | his
          · exact hxa
          · exact mem_iInter₂.1 hxs i his
        rw [hempty] at this
        exact this
      have hFa : IsClosed (F a) := hFcl a (Finset.mem_insert_self a s)
      have hFs : IsClosed (⋂ i ∈ s, F i) :=
        isClosed_biInter fun i hi ↦ hFcl i (Finset.mem_insert_of_mem hi)
      obtain ⟨V, hVopen, hFaV, hVcl⟩ :=
        normal_exists_closure_subset hFa hFs.isOpen_compl hdisj.subset_compl_right
      have hempty' : ⋂ i ∈ s, (F i ∩ closure V) = ∅ := by
        ext x
        simp only [mem_iInter, mem_inter_iff, mem_empty_iff_false, iff_false]
        intro hx
        obtain ⟨i₀, hi₀⟩ := hs
        have hxV : x ∈ closure V := (hx i₀ hi₀).2
        have hxs : x ∈ ⋂ i ∈ s, F i := mem_biInter fun i hi ↦ (hx i hi).1
        exact hVcl hxV hxs
      have hIH := ih (fun i ↦ F i ∩ closure V)
        (fun i hi ↦ (hFcl i (Finset.mem_insert_of_mem hi)).inter isClosed_closure) hempty'
      ext y
      simp only [mem_iInter, mem_empty_iff_false, iff_false]
      intro hy
      have hya : y ∈ closure (stoneCechUnit '' F a) := hy a (Finset.mem_insert_self a s)
      have hys : y ∈ ⋂ i ∈ s, closure (stoneCechUnit '' (F i ∩ closure V)) := by
        refine mem_biInter fun i hi ↦ ?_
        have hyi : y ∈ closure (stoneCechUnit '' F i) := hy i (Finset.mem_insert_of_mem hi)
        have hFi_sub : F i ⊆ (F i ∩ closure V) ∪ (F i \ V) := fun x hx ↦ by
          by_cases hxV : x ∈ V
          · exact Or.inl ⟨hx, subset_closure hxV⟩
          · exact Or.inr ⟨hx, hxV⟩
        have hcl_sub : closure (stoneCechUnit '' F i) ⊆
            closure (stoneCechUnit '' (F i ∩ closure V)) ∪
            closure (stoneCechUnit '' (F i \ V)) := by
          rw [← closure_union, ← image_union]
          exact closure_mono (image_mono hFi_sub)
        rcases hcl_sub hyi with hy1 | hy2
        · exact hy1
        · have hdisj_i : Disjoint (F a) (F i \ V) :=
            disjoint_left.2 fun x hxa hxi ↦ hxi.2 (hFaV hxa)
          have hdisj_cl := disjoint_closure_stoneCechUnit_of_disjoint hFa
            ((hFcl i (Finset.mem_insert_of_mem hi)).sdiff hVopen) hdisj_i
          exact False.elim (disjoint_left.1 hdisj_cl hya hy2)
      rw [hIH] at hys
      exact hys
    · rw [Finset.not_nonempty_iff_eq_empty] at hs
      subst hs
      simp only [Finset.mem_insert, Finset.notMem_empty, or_false,
        iInter_iInter_eq_left] at hempty ⊢
      rw [hempty, image_empty, closure_empty]

/-- Every normal space of covering dimension at most `n` has `CozeroCoveringDimLe n` (i.e., its
Stone–Čech compactification has covering dimension at most `n`). -/
theorem cozeroCoveringDimLe_of_normal_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe n X) : CozeroCoveringDimLe n X := by
  intro k U hUopen hUcov
  obtain ⟨W, hWopen, hWcl, hWcov⟩ := finite_shrinking U hUopen hUcov
  let A : Fin k → Set X := fun i ↦ stoneCechUnit ⁻¹' W i
  have hAopen : ∀ i, IsOpen (A i) := fun i ↦ (hWopen i).preimage continuous_stoneCechUnit
  have hAcov : ⋃ i, A i = Set.univ := by
    rw [← preimage_iUnion, hWcov, preimage_univ]
  obtain ⟨m, B, hBprop, hBcov, hBord⟩ := hdim k A hAopen hAcov
  obtain ⟨B', hB'open, hB'cl, hB'cov⟩ := finite_shrinking B (fun j ↦ (hBprop j).1) hBcov
  let F : Fin m → Set X := fun j ↦ closure (B' j)
  have hFcl : ∀ j, IsClosed (F j) := fun _ ↦ isClosed_closure
  have hFsubB : ∀ j, F j ⊆ B j := hB'cl
  have hFcov : ⋃ j, F j = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hB'cov.symm ▸ trivial : x ∈ ⋃ j, B' j)
    exact mem_iUnion.2 ⟨j, subset_closure hj⟩
  choose idx hidx using fun j ↦ (hBprop j).2
  let K : Fin m → Set (StoneCech X) := fun j ↦ closure (stoneCechUnit '' F j)
  have hKcl : ∀ j, IsClosed (K j) := fun _ ↦ isClosed_closure
  have hKU : ∀ j, K j ⊆ U (idx j) := fun j ↦ by
    have hsub : stoneCechUnit '' F j ⊆ W (idx j) := by
      rintro _ ⟨x, hx, rfl⟩
      exact hidx j (hFsubB j hx)
    exact (closure_mono hsub).trans (hWcl (idx j))
  have hKcov : ⋃ j, K j = Set.univ := by
    have h1 : (⋃ j, K j) = closure (⋃ j, stoneCechUnit '' F j) :=
      (closure_iUnion_of_finite (f := fun j ↦ stoneCechUnit '' F j)).symm
    rw [h1, ← image_iUnion, hFcov, image_univ, denseRange_stoneCechUnit.closure_eq]
  have hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅ := fun I hIcard ↦ by
    refine biInter_closure_stoneCechUnit_eq_empty I F (fun j _ ↦ hFcl j) ?_
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hx
    have hsub : (I : Set (Fin m)) ⊆ {j : Fin m | x ∈ B j} := fun j hj ↦ hFsubB j (hx j hj)
    have hcard : I.card ≤ {j : Fin m | x ∈ B j}.ncard := by
      have h1 := Set.ncard_le_ncard hsub (Set.toFinite _)
      simpa [Set.ncard_coe_finset] using h1
    have hle := hBord x
    omega
  obtain ⟨V, hVopen, hVU, hVcov, hVord⟩ :=
    finite_swelling K (fun j ↦ U (idx j)) hKcl (fun j ↦ hUopen (idx j)) hKU hKcov hKord
  refine ⟨m, V, fun j ↦ ⟨hVopen j, idx j, hVU j⟩, hVcov, fun y ↦ ?_⟩
  classical
  by_contra hgt
  push Not at hgt
  let I : Finset (Fin m) := Finset.univ.filter fun j ↦ y ∈ V j
  have hIcard : n + 2 ≤ I.card := by
    have hEq : (I : Set (Fin m)) = {j : Fin m | y ∈ V j} := by
      ext j; simp [I]
    have : I.card = {j : Fin m | y ∈ V j}.ncard := by
      rw [← hEq, Set.ncard_coe_finset]
    omega
  have hyI : y ∈ ⋂ j ∈ I, V j :=
    mem_biInter fun j hj ↦ (Finset.mem_filter.1 hj).2
  rw [hVord I hIcard] at hyI
  exact hyI

/-! ### Weight and Stone–Čech embedding helpers -/

private theorem topWeight_le_aleph0_of_secondCountable (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] : topWeight X ≤ ℵ₀ := by
  obtain ⟨B, hBcnt, _, hBbas⟩ := TopologicalSpace.exists_countable_basis X
  have hle : topWeight X ≤ #B := csInf_le (OrderBot.bddBelow _) ⟨B, hBbas, rfl⟩
  exact hle.trans (Cardinal.mk_le_aleph0_iff.2 hBcnt.to_subtype)

private theorem stoneCechUnit_injective_of_t2_topGroup {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] : Function.Injective (stoneCechUnit : H → StoneCech H) := by
  let _ : UniformSpace H := IsTopologicalGroup.rightUniformSpace H
  have _ : CompletelyRegularSpace H := inferInstance
  intro x y hxy
  by_contra hne
  obtain ⟨f, hfc, hfx, hfy⟩ :=
    CompletelyRegularSpace.completely_regular (K := {y}) (x := x) isClosed_singleton hne
  have h0 : stoneCechExtend hfc (stoneCechUnit x) = 0 :=
    (congrFun (stoneCechExtend_extends hfc) x).trans hfx
  have h1 : stoneCechExtend hfc (stoneCechUnit y) = 1 :=
    (congrFun (stoneCechExtend_extends hfc) y).trans (hfy rfl)
  rw [hxy] at h0
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

/-! ### Resolutions of `TBE-OP-1972` and `TBE-OP-2401` -/

/-- Refutation of `TBE-OP-1972`: there is no universal 1-dimensional Hausdorff topological group of
weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

/-- Refutation of `TBE-OP-2401`: there is no universal 1-dimensional Hausdorff abelian topological
group of weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalAbelianGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalAbelianGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401

end
end _Consolidated_007

-- Source: WeakDimension/Signs.lean
section _Consolidated_008

/-!
# A single map for the zero-dimensional fiber question

Every light map of compact metrizable spaces embeds into coordinatewise absolute value
on real sequences. A clopen partition of one fiber gives a signed coordinate. Its
absolute value comes from a continuous function on the base that vanishes wherever
the sign can change. Countably many coordinates separate points in both spaces.

Thus TBE-OP-0699 is equivalent to preservation of weak infinite-dimensionality under
taking all possible coordinatewise signs of a compact subset of the Hilbert cube.
The absolute-value map from this signed space onto the original compact set admits
a continuous section through each prescribed domain point. Multiplying the domain by
Cantor space makes each fiber homeomorphic to Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Coordinatewise absolute value on real sequences. -/
noncomputable def coordAbs (x : ℕ → ℝ) : ℕ → ℝ := fun n ↦ |x n|

/-- Coordinatewise absolute value is continuous for the product topology. -/
theorem continuous_coordAbs : Continuous coordAbs :=
  continuous_pi fun n ↦ (continuous_apply n).abs

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def signPairs (f : X → Y) : Set (C(X, ℝ) × C(Y, ℝ)) :=
  {p | (∀ x, |p.1 x| = p.2 (f x)) ∧ ∀ y, p.2 y ∈ Icc (0 : ℝ) 1}

variable [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y] {f : X → Y}

omit [CompactSpace X] [MetrizableSpace X] in
private theorem base_coordinate (hf : Continuous f) {a b : Y} (hab : a ≠ b) :
    ∃ p : signPairs f, p.val.2 a ≠ p.val.2 b := by
  obtain ⟨w, ha, hb, hw⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hab)
  refine ⟨⟨(⟨w ∘ f, w.continuous.comp hf⟩, w), fun x ↦ abs_of_nonneg (hw (f x)).1, hw⟩, ?_⟩
  change w a ≠ w b
  rw [show w a = 0 from ha (mem_singleton _), show w b = 1 from hb (mem_singleton _)]
  exact zero_ne_one

private theorem fiber_coordinate (hf : Continuous f) {a b : X} (hab : a ≠ b)
    (he : f a = f b) (hd : CoveringDimLe 0 ↥(f ⁻¹' {f a})) :
    ∃ p : signPairs f, p.val.1 a ≠ p.val.1 b := by
  classical
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  let y : S := ⟨b, he.symm⟩
  have hxy : x ≠ y := fun e ↦ hab (congrArg Subtype.val e)
  obtain ⟨F, hF, hx, hy⟩ := Solutions.TbeOp2421.exists_isClopen_of_coveringDimLe_zero hd
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hxy)
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, V, hU, hV, hFU, hFV, hUV⟩ := normal_separation
    (hc _ hF.isClosed) (hc _ hF.compl.isClosed) hdis
  have ha : a ∈ U := hFU (mem_image_of_mem _ (hx (mem_singleton x)))
  have hb : b ∈ V := hFV ⟨y, disjoint_singleton_right.mp hy, rfl⟩
  have hmiss : f a ∉ f '' (U ∪ V)ᶜ := by
    rintro ⟨z, hz, hez⟩
    let q : S := ⟨z, hez⟩
    by_cases hq : q ∈ F
    · exact hz (Or.inl (hFU (mem_image_of_mem _ hq)))
    · exact hz (Or.inr (hFV (mem_image_of_mem _ (show q ∈ Fᶜ from hq))))
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ (hU.union hV).isClosed_compl) isClosed_singleton
    (disjoint_singleton_right.mpr hmiss)
  let u (z : X) := if z ∈ U then w (f z) else -w (f z)
  have hu : Continuous u := by
    refine Continuous.if ?_ (w.continuous.comp hf) (w.continuous.comp hf).neg
    intro z hz
    change z ∈ frontier U at hz
    have hzc : z ∈ (U ∪ V)ᶜ := by
      rintro (h | h)
      · exact hz.2 (hU.interior_eq.symm ▸ h)
      · obtain ⟨t, htv, htu⟩ := mem_closure_iff.mp hz.1 V hV h
        exact disjoint_left.mp hUV htu htv
    have hz0 : w (f z) = 0 := hw₀ (mem_image_of_mem _ hzc)
    change w (f z) = -w (f z)
    rw [hz0, neg_zero]
  refine ⟨⟨(⟨u, hu⟩, w), fun z ↦ ?_, hw⟩, ?_⟩
  · change |u z| = w (f z)
    simp only [u]
    split <;> simp [abs_of_nonneg (hw (f z)).1]
  · change u a ≠ u b
    have hbu : b ∉ U := disjoint_left.mp hUV.symm hb
    have hw1 : w (f a) = 1 := hw₁ (mem_singleton _)
    norm_num [u, ha, hbu, ← he, hw1]


/-- A continuous map with zero-dimensional fibers between compact metrizable spaces
is the restriction of coordinatewise absolute value after embedding both spaces. -/
theorem exists_sign_embeddings [CompactSpace Y] (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    ∃ (u : X → ℕ → ℝ) (w : Y → ℕ → ℝ), IsClosedEmbedding u ∧ IsClosedEmbedding w ∧
      (∀ y n, w y n ∈ Icc (0 : ℝ) 1) ∧ ∀ x, coordAbs (u x) = w (f x) := by
  have : Nonempty ↥(signPairs f) :=
    ⟨⟨(0, 0), fun _ ↦ abs_zero, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩⟩
  let P := (X × X) ⊕ (Y × Y)
  let S : Set P := {q | Sum.elim (fun r : X × X ↦ r.1 ≠ r.2)
    (fun r : Y × Y ↦ r.1 ≠ r.2) q}
  let O (p : signPairs f) : Set P := {q | Sum.elim
    (fun r : X × X ↦ p.val.1 r.1 ≠ p.val.1 r.2)
    (fun r : Y × Y ↦ p.val.2 r.1 ≠ p.val.2 r.2) q}
  have ho (p : signPairs f) : IsOpen (O p) := by
    refine isOpen_sum_iff.mpr ⟨?_, ?_⟩
    · exact (isClosed_eq (p.val.1.continuous.comp continuous_fst)
        (p.val.1.continuous.comp continuous_snd)).isOpen_compl
    · exact (isClosed_eq (p.val.2.continuous.comp continuous_fst)
        (p.val.2.continuous.comp continuous_snd)).isOpen_compl
  have hcover : S ⊆ ⋃ p, O p := by
    rintro (⟨a, b⟩ | ⟨a, b⟩) hab
    · by_cases he : f a = f b
      · exact mem_iUnion.mpr (fiber_coordinate hf hab he (hd _))
      obtain ⟨p, hp⟩ := base_coordinate hf he
      refine mem_iUnion.mpr ⟨p, fun e ↦ hp ?_⟩
      rw [← p.property.1 a, ← p.property.1 b, e]
    · exact mem_iUnion.mpr (base_coordinate hf hab)
  obtain ⟨p, hp⟩ := (HereditarilyLindelofSpace.isLindelof S).indexed_countable_subcover
    O ho hcover
  let u (x : X) (n : ℕ) := (p n).val.1 x
  let w (y : Y) (n : ℕ) := (p n).val.2 y
  have hu : Continuous u := continuous_pi fun n ↦ (p n).val.1.continuous
  have hw : Continuous w := continuous_pi fun n ↦ (p n).val.2.continuous
  refine ⟨u, w, hu.isClosedEmbedding ?_, hw.isClosedEmbedding ?_,
    fun y n ↦ (p n).property.2 y, fun x ↦ funext fun n ↦ (p n).property.1 x⟩
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inl (a, b) ∈ S from hne))
    exact hn (congrFun e n)
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inr (a, b) ∈ S from hne))
    exact hn (congrFun e n)

/-- Every fiber is totally disconnected since each coordinate has at most two values. -/
theorem coordAbs_fiber_totallyDisconnected (y : ℕ → ℝ) :
    IsTotallyDisconnected (coordAbs ⁻¹' {y}) := by
  intro C hc hconn x hx z hz
  funext n
  have he (a : ℕ → ℝ) (ha : a ∈ C) : |a n| = y n :=
    congrFun (mem_singleton_iff.mp (hc ha)) n
  rcases abs_eq_abs.mp ((he x hx).trans (he z hz).symm) with e | e
  · exact e
  have hzero : ∃ a ∈ C, a n = 0 := by
    rcases le_total (x n) 0 with h | h
    · exact hconn.intermediate_value hx hz (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (x n) (z n) from ⟨h, by linarith⟩)
    · exact hconn.intermediate_value hz hx (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (z n) (x n) from ⟨by linarith, h⟩)
  obtain ⟨a, ha, h⟩ := hzero
  have ey := he a ha
  rw [h, abs_zero] at ey
  exact (abs_eq_zero.mp ((he x hx).trans ey.symm)).trans
    (abs_eq_zero.mp ((he z hz).trans ey.symm)).symm

/-- Taking all coordinatewise signs of a compact subset of the Hilbert cube
gives a compact subset of the symmetric cube. -/
theorem isCompact_coordAbs_preimage {K : Set (ℕ → ℝ)} (hk : IsCompact K)
    (hbound : ∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) : IsCompact (coordAbs ⁻¹' K) := by
  have hc : IsCompact (univ.pi fun _ : ℕ ↦ Icc (-1 : ℝ) 1) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hc.of_isClosed_subset (hk.isClosed.preimage continuous_coordAbs) ?_
  intro x hx n _
  exact abs_le.mp (hbound (coordAbs x) hx n).2

/-- The sign question for compact subsets of the Hilbert cube. -/
def SignsPreserveWeak : Prop :=
  ∀ K : Set (ℕ → ℝ), IsCompact K → (∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) →
    IsWeaklyInfiniteDimensional K → IsWeaklyInfiniteDimensional ↥(coordAbs ⁻¹' K)

/-- Restrict the light-map question to open surjections with Cantor fibers and a
continuous section through every point of the domain. -/
def OpenCantorPreservesWeak : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    [MetrizableSpace X] [CompactSpace Y] [MetrizableSpace Y] (g : X → Y),
    Continuous g → Function.Surjective g → IsOpenMap g →
    (∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x) →
    (∀ y, Nonempty (↥(g ⁻¹' {y}) ≃ₜ (ℕ → Bool))) →
    IsWeaklyInfiniteDimensional Y → IsWeaklyInfiniteDimensional X

private theorem openCantor_of_0699
    (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    OpenCantorPreservesWeak := by
  intro X Y _ _ _ _ _ _ g hg hs _ _ hc hw
  refine weak_iff_partitions.mpr (h X Y inferInstance inferInstance inferInstance inferInstance
    g hg hs ?_ (weak_iff_partitions.mp hw))
  intro y
  obtain ⟨e⟩ := hc y
  have : TotallyDisconnectedSpace ↥(g ⁻¹' {y}) := e.symm.totallyDisconnectedSpace
  have : CompactSpace ↥(g ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥(g ⁻¹' {y})))

private theorem cantor_product_fiber {g : X → Y} (hg : Continuous g) (hs : Function.Surjective g)
    (y : Y) [TotallyDisconnectedSpace ↥(g ⁻¹' {y})] :
    Nonempty (↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ (ℕ → Bool)) := by
  let T := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  obtain ⟨x, hx⟩ := hs y
  have : Nonempty T := ⟨⟨x, hx⟩⟩
  let e : ↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ T × (ℕ → Bool) :=
    { toFun := fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
      invFun := fun p ↦ ⟨(p.1.val, p.2), p.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun :=
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _ }
  have hn : ¬HasIsolatedPoint (T × (ℕ → Bool)) :=
    fun hp ↦ PolishSpaces.piNat_not_hasIsolatedPoint
      (PolishSpaces.prod_hasIsolatedPoint_iff.mp hp).2
  obtain ⟨d⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hn
  exact ⟨e.trans d⟩

private theorem weak_of_sections [CompactSpace Y] (h : OpenCantorPreservesWeak)
    (hf : Continuous f) (hs : Function.Surjective f)
    (hsec : ∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s f ∧ s (f x) = x)
    (ht : ∀ y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})) (hw : IsWeaklyInfiniteDimensional Y) :
    IsWeaklyInfiniteDimensional X := by
  have ho : IsOpenMap f := by
    intro U hu
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨s, hsc, he, hx'⟩ := hsec x
    exact ⟨s ⁻¹' U, fun y hy ↦ ⟨s y, hy, he y⟩, hu.preimage hsc, by
      change s (f x) ∈ U
      rwa [hx']⟩
  let g := (f ∘ Prod.fst : X × (ℕ → Bool) → Y)
  have hgs : Function.Surjective g := hs.comp Prod.fst_surjective
  have hsec' (x : X × (ℕ → Bool)) :
      ∃ s : Y → X × (ℕ → Bool), Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x := by
    obtain ⟨s, hsc, he, hx⟩ := hsec x.1
    exact ⟨fun y ↦ (s y, x.2), hsc.prodMk continuous_const, he,
      Prod.ext hx rfl⟩
  have hp := h _ Y g (hf.comp continuous_fst) hgs (ho.comp isOpenMap_fst) hsec'
    (fun y ↦ @cantor_product_fiber X Y _ _ _ _ _ f hf hs y (ht y)) hw
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hp
  have hi : Continuous (fun x : X ↦ (x, fun _ : ℕ ↦ false)) := continuous_id.prodMk continuous_const
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (hi.isClosedEmbedding fun _ _ e ↦ congrArg Prod.fst e))

private theorem signs_of_openCantor (h : OpenCantorPreservesWeak) : SignsPreserveWeak := by
  intro K hk hbound hw
  let S := coordAbs ⁻¹' K
  have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_coordAbs_preimage hk hbound)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let g : S → K := fun x ↦ ⟨coordAbs x.val, x.property⟩
  have hg : Continuous g := (continuous_coordAbs.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro y
    have he : coordAbs y.val = y.val := funext fun n ↦ abs_of_nonneg (hbound _ y.property n).1
    have hy : y.val ∈ S := show coordAbs y.val ∈ K by
      rw [he]
      exact y.property
    exact ⟨⟨y.val, hy⟩, Subtype.ext he⟩
  refine weak_of_sections h hg hsurj ?_ ?_ hw
  · intro x
    let v (y : K) (n : ℕ) := if 0 ≤ x.val n then y.val n else -y.val n
    have hv : Continuous v := by
      refine continuous_pi fun n ↦ ?_
      have hc : Continuous (fun y : K ↦ y.val n) :=
        (continuous_apply n).comp continuous_subtypeVal
      by_cases hn : 0 ≤ x.val n
      · simpa only [v, hn, ↓reduceIte] using hc
      · simpa only [v, hn, ↓reduceIte, Pi.neg_def] using hc.neg
    have he (y : K) : coordAbs (v y) = y.val := by
      funext n
      change |v y n| = y.val n
      unfold v
      split <;> simp [abs_of_nonneg (hbound _ y.property n).1]
    have hm (y : K) : v y ∈ S := by
      change coordAbs (v y) ∈ K
      rw [he]
      exact y.property
    refine ⟨fun y ↦ ⟨v y, hm y⟩, hv.subtype_mk _, fun y ↦ Subtype.ext (he y), Subtype.ext ?_⟩
    funext n
    change (if 0 ≤ x.val n then |x.val n| else -|x.val n|) = x.val n
    split
    · exact abs_of_nonneg ‹_›
    · rw [abs_of_neg (lt_of_not_ge ‹_›), neg_neg]
  intro y
  let T := g ⁻¹' {y}
  have hsub : Subtype.val '' T ⊆ coordAbs ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact congrArg Subtype.val (mem_singleton_iff.mp hx)
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hc ↦ coordAbs_fiber_totallyDisconnected y.val C (hc.trans hsub)
  exact totallyDisconnectedSpace_subtype_iff.mpr
    (IsEmbedding.subtypeVal.isTotallyDisconnected htd)

/-- TBE-OP-0699 implies the sign question by restricting the absolute-value map. -/
theorem signsPreserveWeak_of_0699 (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    SignsPreserveWeak :=
  signs_of_openCantor (openCantor_of_0699 h)

/-- TBE-OP-0699 is equivalent to testing just the sign choices over compact subsets
of the Hilbert cube. -/
theorem tbe_op_0699_iff_signs :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ SignsPreserveWeak := by
  refine ⟨signsPreserveWeak_of_0699, ?_⟩
  intro h X Y _ _ _ _ _ _ f hf _ hd hw
  obtain ⟨u, w, hu, hw', hb, he⟩ := exists_sign_embeddings hf hd
  have hK := (weak_iff_of_homeomorph hw'.isEmbedding.toHomeomorph).mp (weak_iff_partitions.mpr hw)
  have hS := h (range w) (isCompact_range hw'.continuous)
    (by rintro _ ⟨y, rfl⟩; exact hb y) hK
  let g : X → ↥(coordAbs ⁻¹' range w) := fun x ↦ ⟨u x, f x, (he x).symm⟩
  have hg : Continuous g := hu.continuous.subtype_mk _
  have hi : Function.Injective g := fun _ _ e ↦ hu.injective (congrArg Subtype.val e)
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hS
  exact weak_iff_partitions.mp (weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hi)))

/-- It suffices in TBE-OP-0699 to test open maps with Cantor fibers and a global
continuous section through every point. -/
theorem tbe_op_0699_iff_openCantor :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ OpenCantorPreservesWeak :=
  ⟨openCantor_of_0699, fun h ↦ tbe_op_0699_iff_signs.mpr (signs_of_openCantor h)⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_008

-- Source: TbeOp2945.lean
section _Consolidated_009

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
end _Consolidated_009

-- Source: TypeBEasyHalves.lean
section _Consolidated_010

/-!
# One side of four catalogue statements from known results

Each theorem below proves one direction of a catalogue statement under a hypothesis certified
consistent with ZFC, by applying a known result:

* TBE-OP-1257, under `CH`: a closed discrete subset of a separable countably paracompact space
  has cardinality less than `𝔠` (Fleissner), so it is countable;
* TBE-OP-3444, under `MA(σ-centred) + ¬CH`: the Gruenhage–Nyikos space `D(Q)` over a symmetric
  set `Q` of size `ℵ₁` is a nonmetrizable compactum with completely normal square;
* TBE-OP-1726, under `CH`: a Tychonoff space of weight less than `𝔠 = ℵ₁` is second countable,
  hence a dense subspace of a metrizable compactum;
* TBE-OP-3412, from a Souslin tree: a compact interval of a Souslin line is a compact, hence
  Lindelöf paracompact `p`-space, which is ccc and first countable but not separable;
* the conclusion of the follow-up TBE-OP-11160 (TBE-OP-1257 with collectionwise normality as
  the conclusion), refuted under `MA(σ-centred) + ¬CH`: in a separable collectionwise normal `T₁`
  space every closed discrete set is countable, so the Niemytzki plane over a `Q`-set of size
  `ℵ₁` is not collectionwise normal. TBE-OP-11160 itself asks whether `2^{ℵ₀} < 2^{ℵ₁}` implies
  the conclusion, which this does not answer (the model has `2^{ℵ₀} = 2^{ℵ₁}`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves

open TopologyByExample.SetTheory TopologyByExample.SuslinLine

/-! ### TBE-OP-1257 under `CH` -/

/-- TBE-OP-1257: under `CH`, every closed discrete subset of a separable countably paracompact
space is countable. -/
theorem op1257 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EncyclopediaAndHandbook.JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete
    := by
  intro X _ _ _ _ _ D hDc hDd
  have := hDd.to_subtype
  have h := hDc.mk_lt_continuum_of_countablyParacompactSpace
  rw [hCH] at h
  exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 h)

/-! ### TBE-OP-3444 under `MA(σ-centred) + ¬CH` -/

/-- TBE-OP-3444: under `MA(σ-centred) + ¬CH` there is a nonmetrizable compact Hausdorff space
whose square is completely normal. -/
theorem op3444 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    CompactaAndHomogeneity.GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizable := by
  open GruenhageNyikos in
  have hQ := gapQ_sub
  have : CompactSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.compactSpace hQ
  have : SeparableSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.separableSpace hQ
  refine ⟨PartialDoubleArrow gapQ, inferInstance, inferInstance, inferInstance, fun hm ↦ ?_,
    completelyNormalSpace_sq h.2.1 h.2.2.1 hQ gapQ_symm gapQ_card.le⟩
  have : SecondCountableTopology (PartialDoubleArrow gapQ) := by
    let := metrizableSpaceMetric (PartialDoubleArrow gapQ)
    infer_instance
  exact (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq hQ gapQ_symm
    gapQ_uncountable).2 CompactHausdorff.secondCountable_hereditarilySeparable

/-! ### TBE-OP-1726 under `CH` -/

/-- A space whose weight is countable is second countable. -/
theorem secondCountableTopology_of_topWeight_le {X : Type} [TopologicalSpace X]
    (h : topWeight X ≤ ℵ₀) : SecondCountableTopology X := by
  have hne : {κ : Cardinal | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hBk⟩ := csInf_mem hne
  have hc : B.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, hBk]
    exact h
  exact hB.secondCountableTopology hc

/-- TBE-OP-1726: under `CH`, every first-countable Tychonoff space of weight less than `𝔠`
embeds densely in a first-countable countably compact Tychonoff space. -/
theorem op1726 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  intro X _ _ _ hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  obtain ⟨F, hF⟩ := HilbertCube.exists_isEmbedding X
  let Y := closure (range F)
  have : CompactSpace Y := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let := metrizableSpaceMetric (ℕ → unitInterval)
  refine ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x ↦ ⟨F x, subset_closure (mem_range_self x)⟩, ?_, ?_⟩
  · exact hF.codRestrict _ _
  · rw [DenseRange, Subtype.dense_iff]
    rw [← range_comp]
    exact subset_rfl

/-! ### TBE-OP-3412 from a Souslin tree -/

/-- A space satisfying the countable chain condition has countable cellularity. -/
theorem topCellularity_le_aleph0 {X : Type} [TopologicalSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hd, rfl⟩
  exact Cardinal.le_aleph0_iff_set_countable.2 (h 𝒰 h𝒰 hd)

/-- A compact Hausdorff space is a paracompact `p`-space: the map to a point is perfect. -/
theorem isParacompactPSpace_of_compactSpace {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty X] : PearlTopologyProceedings2.IsParacompactPSpace X :=
  ⟨inferInstance, Unit, inferInstance, fun _ ↦ (), inferInstance, continuous_const,
    fun _ _ ↦ (Set.toFinite _).isClosed, fun _ ↦ ⟨Classical.arbitrary X, rfl⟩,
    fun _ ↦ isClosed_univ.isCompact.of_isClosed_subset (by
      convert isClosed_univ (X := X)
      ext; simp) (subset_univ _)⟩

/-- TBE-OP-3412: if there is a Souslin tree, some Lindelöf ccc paracompact `p`-space of countable
tightness is not separable. -/
theorem not_op3412 (h : ExistsBinarySouslinTree) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS32MaNotChLindelofCccPSpaceCountablyTightSeparable := by
  intro hQ
  let X := SuslinProductCone.Interval h
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact SuslinProductCone.interval_not_separable h
    (hQ X inferInstance isParacompactPSpace_of_compactSpace
      (topCellularity_le_aleph0 countableChainCondition_of_hereditarilyLindelofSpace)
      inferInstance)

/-! ### TBE-OP-11160 under `MA(σ-centred) + ¬CH` -/

/-- The singletons of a closed discrete subset of a space form a discrete family. -/
theorem isDiscreteFamily_singleton {X : Type} [TopologicalSpace X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D) :
    IsDiscreteFamily (fun d : D ↦ ({(d : X)} : Set X)) := by
  have := hDd.to_subtype
  intro x
  by_cases hx : x ∈ D
  · obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 (isOpen_discrete {(⟨x, hx⟩ : D)})
    refine ⟨U, hU, ?_, ?_⟩
    · have : (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' U := hUx ▸ rfl
      exact this
    · have key : ∀ i : D, (U ∩ {(i : X)}).Nonempty → i = ⟨x, hx⟩ := by
        rintro i ⟨y, hyU, rfl⟩
        have : i ∈ Subtype.val ⁻¹' U := hyU
        rw [hUx] at this
        exact this
      exact fun i j hi hj ↦ (key i hi).trans (key j hj).symm
  · refine ⟨Dᶜ, hDc.isOpen_compl, hx, ?_⟩
    rintro i j ⟨y, hy, rfl⟩
    exact absurd i.property hy

/-- In a separable collectionwise normal `T₁` space every closed discrete set is countable. -/
theorem countable_of_isCollectionwiseNormal {X : Type} [TopologicalSpace X] [T1Space X]
    [SeparableSpace X] (hX : IsCollectionwiseNormal X) {D : Set X} (hDc : IsClosed D)
    (hDd : IsDiscrete D) : D.Countable := by
  obtain ⟨U, hU, hdisj⟩ := hX D (fun d ↦ {(d : X)}) (fun _ ↦ isClosed_singleton)
    (isDiscreteFamily_singleton hDc hDd)
  have := NiemytzkiQSet.countable_of_separated U
    (fun d ↦ ⟨(hU d).1, (hU d).2 (mem_singleton _)⟩) hdisj
  exact Cardinal.le_aleph0_iff_set_countable.1 this

/-- The conclusion of TBE-OP-11160 fails in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`: some
regular separable countably paracompact space is not collectionwise normal. -/
theorem not_op11160 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ EncyclopediaAndHandbook.TallCountablyParacompactSeparableCollectionwiseNormal := by
  intro hQ
  refine NiemytzkiQSet.not_op1257 h fun X _ hr ht hs hcp D hDc hDd ↦ ?_
  have := hs
  exact countable_of_isCollectionwiseNormal (hQ X hr ht hs hcp) hDc hDd

end TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves

end
end _Consolidated_010

-- Source: TbeOp3467.lean
section _Consolidated_011

/-!
# TBE-OP-3467: no compactified `Ψ`-space of size `ℵ₁` has a square of degree four

We prove `disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour`. For every family
`A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the one-point compactification of `Ψ(A)` is an
`LΣ(≤ 3)`-space by `TbeOp3468.psi_square_degree_three`, so it is never outside `LΣ(≤ 3)`.

The lemma `TbeOp3468.psi_square_degree_three` was written by OpenAI's Codex (GPT-6.2 Astra) and
checked by Claude agents and by Lean; this reduction was written by Claude.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3467

open TopologyByExample.OpenProblems.Opit2Ch01To17

/-- No almost disjoint family of size `ℵ₁` makes the square of the one-point compactification
of its `Ψ`-space fail to be `LΣ(≤ 3)`. -/
public theorem disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour := by
  rintro ⟨A, -, hA, hn⟩
  exact hn (TbeOp3468.psi_square_degree_three A hA).1

end TopologyByExample.OpenProblems.Solutions.TbeOp3467

end _Consolidated_011

-- Source: PlaneFixedPoint/Boundary.lean
section _Consolidated_012

/-!
# Reduction of the plane fixed-point problem to tree-like continua and invariant sets

An affirmative answer to the plane problem implies the tree-like case by nonseparation.
Conversely, a fixed-point-free map would restrict to one on any invariant tree-like
subcontinuum. Thus, in the presence of the tree-like case, the remaining question is
whether such an invariant subcontinuum must exist. Rogers's question asks for one
that is also indecomposable and contained in the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open TreeLike OpenProblems OpenProblems.ContinuaAndDimension
open OpenProblems.Opit1GeneralContinuaAlgCp

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (e : X ≃ₜ Y) (ht : HasTreeRefinements X) : HasTreeRefinements Y := by
  apply hasTreeRefinements_of_treeCovers
  intro n W ho hc
  obtain ⟨ι, t, G, U, hu, hr⟩ := hasTreeCovers_of_hasTreeRefinements ht n
    (fun i ↦ e ⁻¹' W i) (fun i ↦ (ho i).preimage e.continuous) (by
      rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, t, G, _, hu.preimage e.symm.continuous e.symm.surjective, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hr j
  exact ⟨i, fun y hy ↦ by simpa using (show e (e.symm y) ∈ W i from hi hy)⟩

/-- Under the tree-like fixed-point assertion, any invariant tree-like subcontinuum of a
plane set contains a fixed point of the given map. No boundary hypothesis is needed. -/
theorem fixed_of_invariant (h : PlanarTreeLikeContinuumFPP) {K : Set (ℝ × ℝ)}
    {f : K → K} (hf : Continuous f) {L : Set K} (ht : IsTreeLikeContinuum L)
    (hinv : f '' L ⊆ L) : ∃ x ∈ L, f x = x := by
  let e := (Topology.IsEmbedding.subtypeVal (p := fun x ↦ x ∈ K)).homeomorphImage L
  let Y := Subtype.val '' L
  have hnt : Nontrivial L := ht.1.1.1
  have : Nontrivial Y := e.injective.nontrivial
  have : CompactSpace L := ht.1.1.2.1
  have : ConnectedSpace L := ht.1.1.2.2.1
  have hY : IsMetricContinuum Y :=
    ⟨⟨inferInstance, e.compactSpace, e.connectedSpace_iff.mp inferInstance, inferInstance⟩,
      inferInstance⟩
  let g : L → L := fun x ↦ ⟨f x, hinv (mem_image_of_mem _ x.property)⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨y, hy⟩ := h Y hY (transfer e ht.2) (e ∘ g ∘ e.symm)
    (e.continuous.comp (hg.comp e.symm.continuous))
  have he : g (e.symm y) = e.symm y := e.injective (hy.trans (e.apply_symm_apply y).symm)
  exact ⟨_, (e.symm y).property, congrArg Subtype.val he⟩

/-- TBE-OP-0004 is equivalent to the conjunction of TBE-OP-0055 and TBE-OP-1607. -/
theorem plane_iff_tree_and_boundary : NonseparatingPlaneContinuumFPP ↔
    PlanarTreeLikeContinuumFPP ∧ RogersBellSiekluckiTreeLikeBoundary := by
  refine ⟨fun h ↦ ⟨planarTreeLike_of_plane h, ?_⟩, ?_⟩
  · intro K hK f hf hn
    obtain ⟨x, hx⟩ := h K hK f hf
    exact (hn x hx).elim
  · rintro ⟨ht, hb⟩ K hK f hf
    by_contra! hn
    obtain ⟨L, _, _, _, _, hi, _, hl⟩ := hb K hK f hf hn
    obtain ⟨x, _, hx⟩ := fixed_of_invariant ht hf hl hi
    exact hn x hx

end TopologyByExample.PlaneFixedPoint

end
end _Consolidated_012

-- Source: TreeLike/NaturalExtension.lean
section _Consolidated_013

/-!
# The natural extension of a self-map

For a continuous self-map `f` of a space `X`, the *natural extension* `natExt f` is the inverse
limit of the constant inverse sequence `X ← X ← X ← ⋯` with every bonding map `f`, and the *shift*
`(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` is a self-homeomorphism of it, with inverse
`(x 0, x 1, …) ↦ (x 1, x 2, …)` (`shift`). The coordinate `0` of the `n`-th iterate of the shift is
`f^[n]` of the coordinate `0` (`proj_zero_iterate_shift`), so a periodic point of the shift
gives a periodic point of `f`. If `X` is a tree-like continuum and `f` is surjective, the natural
extension is again a tree-like continuum (`treeLike_natExt`), by the inverse-limit theorem
`treeLike_limit`.

Consequently a surjective self-map of a tree-like continuum without periodic points yields a
self-homeomorphism of a tree-like continuum without periodic points, and hence negative answers to
the self-map and homeomorphism forms of Edwards's periodic-point question and to the
Cook–Ingram–Lelek periodic-point problem (`PeriodicPoint.not_all_three_of_surjective_ppf`). The same
shift device, credited there to Fugate and Mohler, turns maps into homeomorphisms in P. Minc,
*A periodic point free homeomorphism of a tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996),
Definition 2.8, where these questions are answered negatively. This file is a conditional
reduction: it constructs no map without periodic points, and none of the three questions is
settled here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : Type*} [TopologicalSpace X] (f : C(X, X))

/-- The constant inverse sequence `X ← X ← ⋯` with every bonding map `f`. -/
abbrev constSys : ∀ n : ℕ, C((fun _ : ℕ ↦ X) (n + 1), (fun _ : ℕ ↦ X) n) := fun _ ↦ f

/-- The natural extension of `f`: the inverse limit of `X ← X ← ⋯` with every bonding map `f`. -/
abbrev natExt : Type _ := Limit (X := fun _ : ℕ ↦ X) (constSys f)

/-- The coordinate projections of the natural extension. -/
abbrev proj (n : ℕ) : C(natExt f, X) := projection (X := fun _ : ℕ ↦ X) (constSys f) n

/-- Consecutive coordinates of a point of the natural extension are related by `f`. -/
theorem proj_succ (n : ℕ) (x : natExt f) : f (proj f (n + 1) x) = proj f n x :=
  bonding_projection (X := fun _ : ℕ ↦ X) (constSys f) n x

/-- The coordinate maps of the shift: `f` of coordinate `0`, then coordinate `n` at `n + 1`. -/
def shiftCoord : ∀ _ : ℕ, C(natExt f, X)
  | 0 => f.comp (proj f 0)
  | n + 1 => proj f n

/-- The shift `(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` of the natural extension. -/
def shiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (shiftCoord f) fun n x ↦ by
    cases n with
    | zero => rfl
    | succ n => exact proj_succ f n x

/-- The inverse shift `(x 0, x 1, …) ↦ (x 1, x 2, …)` of the natural extension. -/
def unshiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (fun n ↦ proj f (n + 1)) fun n x ↦
    proj_succ f (n + 1) x

/-- The shift is a self-homeomorphism of the natural extension. -/
def shift : natExt f ≃ₜ natExt f where
  toFun := shiftMap f
  invFun := unshiftMap f
  left_inv x := Subtype.ext (funext fun _ ↦ rfl)
  right_inv x := Subtype.ext (funext fun n ↦ by
    cases n with
    | zero => exact x.property 0
    | succ n => rfl)
  continuous_toFun := (shiftMap f).continuous
  continuous_invFun := (unshiftMap f).continuous

/-- The coordinate `0` of the shift. -/
@[simp] theorem proj_zero_shift (x : natExt f) :
    proj f 0 (shift f x) = f (proj f 0 x) := rfl

/-- The coordinate `0` of the `n`-th iterate of the shift is `f^[n]` of the coordinate `0`. -/
theorem proj_zero_iterate_shift (n : ℕ) (x : natExt f) :
    proj f 0 ((⇑(shift f))^[n] x) = (⇑f)^[n] (proj f 0 x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', proj_zero_shift, ih]

/-- A periodic point of the shift projects to a periodic point of `f`. -/
theorem iterate_eq_of_iterate_shift_eq {n : ℕ} {x : natExt f} (h : (⇑(shift f))^[n] x = x) :
    (⇑f)^[n] (proj f 0 x) = proj f 0 x := by
  rw [← proj_zero_iterate_shift, h]

/-- The natural extension of a surjective self-map of a tree-like continuum is a tree-like
continuum (in the unfolded form of the catalogue predicate). -/
theorem treeLike_natExt
    (hX : ((Nontrivial X ∧ CompactSpace X ∧ ConnectedSpace X ∧ T2Space X) ∧ MetrizableSpace X) ∧
      HasTreeRefinements X)
    (hf : Function.Surjective f) :
    ((Nontrivial (natExt f) ∧ CompactSpace (natExt f) ∧ ConnectedSpace (natExt f) ∧
      T2Space (natExt f)) ∧ MetrizableSpace (natExt f)) ∧ HasTreeRefinements (natExt f) := by
  obtain ⟨⟨⟨hnt, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  exact treeLike_limit (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf)
    (fun _ ↦ hasTreeCovers_of_hasTreeRefinements htr)
    ((surjective_projection (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf) 0).nontrivial)

namespace PeriodicPoint

open TopologyByExample.OpenProblems

/-- If some tree-like continuum carries a continuous surjection without periodic points, then not
every self-homeomorphism of a tree-like continuum has a periodic point: the shift of the natural
extension is a counterexample. -/
theorem not_homeo_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint := by
  obtain ⟨X, _, f, hX, hfc, hfs, hper⟩ := h
  intro H
  let F : C(X, X) := ⟨f, hfc⟩
  obtain ⟨n, x, hn, hx⟩ := H (natExt F) (shift F) (treeLike_natExt F hX hfs)
  exact hper n hn _ (iterate_eq_of_iterate_shift_eq F hx)

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the self-map form. -/
theorem not_selfMap_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  fun H ↦ h fun X _ g hX ↦ H X g hX g.continuous

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the Cook–Ingram–Lelek periodic-point problem. -/
theorem not_cookIngramLelek_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  intro H
  apply h
  intro X _ g hX
  obtain ⟨x, n, hn, hx⟩ := H X hX g g.continuous
  exact ⟨n, x, hn, hx⟩

/-- A continuous surjection without periodic points on a tree-like continuum gives negative
answers to all three catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  have h' := not_homeo_of_surjective_ppf h
  ⟨h', not_selfMap_of_not_homeo h', not_cookIngramLelek_of_not_homeo h'⟩

end PeriodicPoint

end TopologyByExample.TreeLike

end
end _Consolidated_013

-- Source: WeakDimension/Reduction.lean
section _Consolidated_014

/-!
# A finite word formulation of the weak dimension question

TBE-OP-0090 and TBE-OP-0091 ask whether every weakly infinite-dimensional compact
metrizable space has property C. The equivalent statement `BinaryImpliesFull`
uses only equivalence relations on binary streams, finite words and graph colorings.

One direction uses the compact metrizable quotient associated to a relation.
For the converse the Hausdorff–Alexandroff theorem realizes every nonempty compact
metrizable space as a continuous image of binary streams.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

open Words

/-- If every pair of equally long prefixes admits related extensions,
the streams themselves are related. -/
def PrefixClosed (R : Bits → Bits → Prop) : Prop :=
  ∀ x y, (∀ n, Touch R (initial n x) (initial n y)) → R x y

/-- The combinatorial problem. The tests with two labels per row are assumed,
and the conclusion asks for the tests with distinct labels in each row. -/
def BinaryImpliesFull : Prop :=
  ∀ R : Bits → Bits → Prop, Equivalence R → PrefixClosed R →
    (wordDiagram R).Binary → (wordDiagram R).Full

private theorem closed_of_prefixClosed {R : Bits → Bits → Prop} (h : PrefixClosed R) :
    IsClosed {p : Bits × Bits | R p.1 p.2} := by
  let T (n : ℕ) := {p : Word n × Word n | Touch R p.1 p.2}
  let f (n : ℕ) (p : Bits × Bits) := (initial n p.1, initial n p.2)
  have he : {p : Bits × Bits | R p.1 p.2} = ⋂ n, f n ⁻¹' T n := by
    ext p
    exact ⟨fun hr ↦ mem_iInter.mpr fun _ ↦ ⟨p.1, p.2, rfl, rfl, hr⟩,
      fun hp ↦ h _ _ (mem_iInter.mp hp)⟩
  rw [he]
  exact isClosed_iInter fun n ↦ (isClosed_discrete (T n)).preimage
    (((initial_continuous n).comp continuous_fst).prodMk
      ((initial_continuous n).comp continuous_snd))

private theorem t2_of_closed_kernel {Y : Type} [TopologicalSpace Y] {q : Bits → Y}
    (hq : IsQuotientMap q) (h : IsClosed {p : Bits × Bits | q p.1 = q p.2}) :
    T2Space Y := by
  have hc : IsClosedMap q := by
    intro S hs
    apply hq.isCoinducing.isClosed_preimage.mp
    have he : q ⁻¹' (q '' S) =
        Prod.snd '' ((Prod.fst ⁻¹' S) ∩ {p : Bits × Bits | q p.1 = q p.2}) := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        exact ⟨(y, x), ⟨hy, he⟩, rfl⟩
      · rintro ⟨⟨y, z⟩, ⟨hy, he⟩, rfl⟩
        exact ⟨y, hy, he⟩
    rw [he]
    exact ((hs.preimage continuous_fst).inter h).isCompact.image continuous_snd |>.isClosed
  have hf (z : Y) : IsClosed (q ⁻¹' {z}) := by
    obtain ⟨x, rfl⟩ := hq.surjective z
    exact h.preimage (continuous_id.prodMk (continuous_const (y := x)))
  refine ⟨fun x y hxy ↦ ?_⟩
  have hd : Disjoint (q ⁻¹' {x}) (q ⁻¹' {y}) :=
    Set.disjoint_left.mpr fun _ hx hy ↦ hxy (Eq.trans (Eq.symm hx) hy)
  obtain ⟨A, B, ha, hb, hxa, hyb, hdab⟩ := normal_separation (hf x) (hf y) hd
  refine ⟨(q '' Aᶜ)ᶜ, (q '' Bᶜ)ᶜ, (hc _ ha.isClosed_compl).isOpen_compl,
    (hc _ hb.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hz (hxa he)
  · rintro ⟨z, hz, he⟩
    exact hz (hyb he)
  · apply Set.disjoint_left.mpr
    intro z hz₁ hz₂
    obtain ⟨a, rfl⟩ := hq.surjective z
    exact Set.disjoint_left.mp hdab (Classical.byContradiction fun hn ↦ hz₁ ⟨a, hn, rfl⟩)
      (Classical.byContradiction fun hn ↦ hz₂ ⟨a, hn, rfl⟩)

/-- A prefix-closed equivalence relation has a compact metrizable realization. -/
theorem quotient_realization {R : Bits → Bits → Prop} (he : Equivalence R)
    (hr : PrefixClosed R) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : Bits → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ Continuous q ∧ Function.Surjective q ∧
      R = Function.onFun (· = ·) q := by
  let s : Setoid Bits := ⟨R, he⟩
  let q : Bits → Quotient s := Quotient.mk'
  have hq : IsQuotientMap q := isQuotientMap_quotient_mk'
  have hk : R = Function.onFun (· = ·) q :=
    funext fun x ↦ funext fun y ↦ propext (@Quotient.eq' Bits s x y).symm
  have hc := closed_of_prefixClosed hr
  rw [hk] at hc
  have := t2_of_closed_kernel hq hc
  have := secondCountable_of_compact_surjection hq.continuous hq.surjective
  exact ⟨Quotient s, inferInstance, q, inferInstance, metrizableSpace_of_t3_secondCountable _,
    hq.continuous, hq.surjective, hk⟩

/-- Kernel equivalence of a continuous map into a metrizable space is
determined by the pairs of words that have equivalent extensions. -/
theorem prefixClosed_of_continuous [MetrizableSpace X] {q : Bits → X} (hq : Continuous q) :
    PrefixClosed (Function.onFun (· = ·) q) := by
  let := metrizableSpaceMetric X
  intro x y h
  change q x = q y
  by_contra hn
  obtain ⟨n, hdist⟩ := small_prefix hq (half_pos (dist_pos.mpr hn))
  obtain ⟨a, b, ha, hb, he⟩ := h n
  change q a = q b at he
  have h₁ := hdist x a ha.symm
  have h₂ := hdist b y hb
  rw [he] at h₁
  linarith [dist_triangle (q x) (q b) (q y)]

/-- TBE-OP-0091 is equivalent to the binary word problem. -/
theorem tbe_op_0091_iff : WeaklyInfiniteDimCompactMetricIsCSpace ↔ BinaryImpliesFull := by
  constructor
  · intro h R he hr
    obtain ⟨Y, t, q, hc, hm, hq, hs, rfl⟩ := quotient_realization he hr
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact fun hb ↦ h₂.mp (h Y hc hm (h₁.mpr hb))
  · intro h Y t hc hm hw
    rcases isEmpty_or_nonempty Y with he | hne
    · exact fun _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
    obtain ⟨q, hq, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact h₂.mpr (h _ (Setoid.ker q).iseqv (prefixClosed_of_continuous hq) (h₁.mp hw))

/-- The two versions of the open-cover conclusion differ only in the
arrangement of the openness, refinement and pairwise disjointness conditions. -/
theorem propertyC_iff_isCSpace : RecentProgress2.HasPropertyC X ↔ IsCSpace X := by
  constructor
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ⟨(hv n).1 v hmv, (hv n).2.1 v hmv⟩, ?_⟩, hcov⟩
    intro v hvm w hwm hne
    exact (hv n).2.2 (i := ⟨v, hvm⟩) (j := ⟨w, hwm⟩) (fun e ↦ hne (congrArg Subtype.val e))
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ((hv n).1 v hmv).1, fun v hmv ↦ ((hv n).1 v hmv).2,
      ?_⟩, hcov⟩
    intro v w hne
    exact (hv n).2 v.property w.property (fun e ↦ hne (Subtype.ext e))

/-- TBE-OP-0090 is equivalent to the same binary word problem. -/
theorem tbe_op_0090_iff :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimCompactHasPropertyC ↔ BinaryImpliesFull := by
  rw [← tbe_op_0091_iff]
  exact ⟨fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mp (h X hc hm hw),
    fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mpr (h X hc hm hw)⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_014

-- Source: WeakDimension/NoCurves.lean
section _Consolidated_015

/-!
# Compacta without one-dimensional subcompacta

A closed subspace of a weakly infinite-dimensional compactum gives a witness for
TBE-OP-0490 if it fails property C and each of its compact C-subspaces is totally
disconnected. Finite-dimensional compacta have property C, and totally
disconnected metrizable compacta have covering dimension zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- A closed non-C subspace of a weakly infinite-dimensional compact metrizable space
witnesses TBE-OP-0490 if each of its compact C-subspaces is totally disconnected. -/
theorem tbe_op_0490_of_no_C_pieces {X : Type} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) (hn : ¬ RecentProgress3Part1.IsCSpace S)
    (ht : ∀ K : Set X, K ⊆ S → IsCompact K →
      RecentProgress3Part1.IsCSpace K → IsTotallyDisconnected K) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  have : CompactSpace ↥S := isCompact_iff_compactSpace.mp hs.isCompact
  refine ⟨↥S, inferInstance, inferInstance, inferInstance,
    fun hdim ↦ hn (propertyC_of_coveringDimLe hdim),
    weak_iff_partitions.mp (weak_of_isClosed hw hs), ?_⟩
  intro K hk hdim
  let M : Set X := Subtype.val '' K
  have hMS : M ⊆ S := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hMc : IsCompact M := hk.image continuous_subtypeVal
  have : CompactSpace ↥M := isCompact_iff_compactSpace.mp hMc
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  let e : ↥K ≃ₜ ↥M := IsEmbedding.subtypeVal.homeomorphImage K
  have hMdim : CoveringDimLe 1 ↥M :=
    Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      (TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph e
        (Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hdim.1))
  have htd : IsTotallyDisconnected M := ht M hMS hMc (propertyC_of_coveringDimLe hMdim)
  have : TotallyDisconnectedSpace ↥K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact hdim.2 (Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K)))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_015

-- Source: TbeOp2616.lean
section _Consolidated_016

/-!
# Countably compact Hausdorff spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2616 (Gutev, *Selections and hyperspaces*, in *Recent Progress in General
Topology III*, Problem 3.10, Hausdorff case, credited there to Artico, Marconi, Pelant, Rotter
and Tkachenko) asks whether every countably compact Hausdorff space with a continuous weak
selection is weakly orderable. Motooka proved that it is (K. Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 1.5; read in full), answering the question
in the form posed by Buhagiar and Gutev (Math. Slovaca 63 (2013), Question 1). Motooka notes
that the variant for separately continuous weak selections remains open; the problem formalized
here asks for a continuous one.

A space is weakly orderable when some linear order has all its open rays open, that is, when
its order topology is coarser than the given topology; this is the definition used by Artico et
al. and by Motooka. The hypothesis `HasWeakSelection` asks for a continuous symmetric selection
on `X × X`; the source asks for continuity on the hyperspace of at most two-point sets with the
Vietoris topology. Since `(x, y) ↦ {x, y}` is continuous, the source's hypothesis implies ours,
and the proof uses only continuity on `X × X`.

The proof follows Motooka's, with these departures:

* `WeakSelections/SeqCompact.lean`: the space is sequentially compact (van Douwen's theorem, as
  quoted by Motooka; van Douwen's paper was not read, and the proof there is a reconstruction
  made for this file, by the infinite Ramsey theorem for pairs);
* `WeakSelections/RayUniform.lean`: Motooka's Lemma 3.1, proved only for neighbourhoods that are
  open rays, without the regularity of the selection topology (Gutev and Nogura) that Motooka
  uses;
* `WeakSelections/Order.lean`: Motooka and Yamauchi's construction of a coarser linear order
  from (ray-)local uniformity, read only in the authors' RIMS Kôkyûroku announcement, where one
  step (Fact 3.4) is only sketched; its proof there is a reconstruction from the sketch.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2616

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.WeakSelections

/-- **Motooka.** A countably compact Hausdorff space with a continuous weak selection is weakly
orderable. -/
theorem isWeaklyOrderable_of_countablyCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [CountablyCompactSpace X] (h : HasWeakSelection X) : IsWeaklyOrderable X := by
  obtain ⟨R, hR, hS⟩ := exists_tourn_sep h
  have := seqCompactSpace_of_tourn hR hS
  exact isWeaklyOrderable_of_rayLU hR (hS.isClosed_ge hR) (hS.isClosed_le hR) (rayLU hR hS)
    (rayLU_flip hR hS)

/-- TBE-OP-2616 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ h
  exact isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2616

end
end _Consolidated_016

-- Source: TbeOp0027.lean
section _Consolidated_017

/-!
# Covering dimension of t-equivalent compact Hausdorff spaces

This is the compact Hausdorff case of Arhangel'skii's Problem 20, Chapter 31 of
*Open Problems in Topology* (1990), p. 608. For each finite output coordinate family
we construct paired countable coordinate images. They remain t-equivalent, and the
input image inherits the original dimension bound. The compact metrizable theorem
then bounds the output image, which suffices to refine the given finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0027

open CpDimensionQuotients

/-- Descend the t-equivalence to a countable pair of evaluation images while
preserving the input dimension bound and any prescribed finite output coordinates. -/
theorem cofinal_compatible {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] {n : ℕ}
    (h : AreTEquivalent X Y) (hx : CoveringDimLe n X) (S : Set (CpSpace Y)) (hS : S.Finite) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
      S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B) := by
  obtain ⟨e⟩ := h
  obtain ⟨A, B, hA, hB, upA, upB, incl, nextA, nextB, extraA, hmap⟩ :=
    paired_tower e.toEquiv S hS.countable
      (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul
      (enlarge hx) (enlarge_countable hx)
  obtain ⟨ar, aa, am⟩ := union_algebra _ _ _ A upA nextA
  obtain ⟨br, ba, bm⟩ := union_algebra _ _ _ B upB nextB
  refine ⟨⋃ i, A i, ⋃ i, B i, countable_iUnion hA, countable_iUnion hB,
    incl.trans (subset_iUnion B 0), dim_limit hx A hA upA extraA, ?_⟩
  apply quotient_t_equivalent _ _ (quotient_project _) (quotient_project _) e
  rw [← closed_hull_eq _ ar aa am, ← closed_hull_eq _ br ba bm, e.image_closure]
  exact congrArg closure hmap

/-- Covering dimension is preserved by t-equivalence of compact Hausdorff spaces. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact :=
  compact_of_paired_models fun e h S hS ↦ cofinal_compatible e h S hS
end TopologyByExample.OpenProblems.Solutions.TbeOp0027

end
end _Consolidated_017

-- Source: TbeOp0562/Internal.lean
section _Consolidated_018

/-!
# The two cube bounds in a transitive model

The small cube map for the internal resolution uses an uncountable subfamily
of the ordinary binary coordinates on the internal power set of `ω₁`.
We verify the pattern condition for these coordinates. When `2^ℵ₁ = 𝔠`, the
larger cube is ruled out by a diagonal argument in the same model.

This reduces the negative model problem to constructing a compact Hausdorff
topology with the required coordinates and no converging sequence on the
internal power set of `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T D P I κ : ZFSet.{0}}

/-- A family realizing every pattern cannot be as large as the carrier.
Separate the diagonal pattern inside the model. -/
theorem FamilyIn.no_injection (hx : X ∈ M) (hd : D ∈ M) (h : FamilyIn M X T D) :
    ¬ HasInjectionIn M X D := by
  rintro ⟨f, hf, hi⟩
  let diag := fun U : ZFSet.{0} ↦ ∃ y ∈ X, ZFSet.pair y U ∈ f ∧ y ∉ U
  let A := ZFSet.sep diag D
  have hdef : Definable1 M diag :=
    (Delta0Pred.bex_const trans hx ((Delta0Pred.pair_mem_const trans nonempty hf 0 1).and
      (Delta0Pred.mem nonempty 0 1).not)).toDefinable
  have ha : A ∈ M := sep_mem_of_definable hdef hd
  obtain ⟨O, _, _, hp⟩ := h.2
  obtain ⟨x, hx', _, he⟩ := hp A ha ZFSet.sep_subset
  obtain ⟨U, hu, -⟩ := hi.1.2 x hx'
  have hd' : U ∈ D := (ZFSet.pair_mem_prod.mp (hi.1.1 hu)).2
  have hn : x ∉ U := by
    intro hmem
    obtain ⟨_, y, hy, hpair, hnot⟩ := ZFSet.mem_sep.mp ((he U hd').mp hmem)
    exact hnot (hi.2 x hx' y hy U hd' hu hpair ▸ hmem)
  exact hn ((he U hd').mpr (ZFSet.mem_sep.mpr ⟨hd', x, hx', hu, hn⟩))

/-- On any internally small enough space the large cube image is impossible. -/
theorem not_cubeIn_of_injection (hx : X ∈ M) (hp : P ∈ M) (h : HasInjectionIn M X P) :
    ¬ CubeIn M X T P true := by
  rintro ⟨D, hd, hD, hinj⟩
  exact hD.no_injection hx hd (hasInjectionIn_trans hx hp hd h hinj)

/-- The positive side of binary coordinate `i` on a set of subsets. -/
def coordinate (X i : ZFSet.{0}) := ZFSet.sep (fun y ↦ i ∈ y) X

private theorem coordinate_definable (hx : X ∈ M) :
    Definable2 M (fun i U ↦ U = coordinate X i) := by
  have hd : Delta0Pred M (fun ρ ↦
      (∀ y ∈ ρ 1, y ∈ X ∧ ρ 0 ∈ y) ∧ (∀ y ∈ X, ρ 0 ∈ y → y ∈ ρ 1)) :=
    (Delta0Pred.ball trans 1 ((Delta0Pred.mem_const hx 0).and
      (Delta0Pred.mem nonempty 1 0))).and (Delta0Pred.ball_const trans hx
        ((Delta0Pred.mem nonempty 1 0).imp (Delta0Pred.mem nonempty 0 2)))
  refine hd.toDefinable.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sep.mpr (h y hy),
      fun hy ↦ h' y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2⟩
  · intro he
    rw [he]
    exact ⟨fun _ hy ↦ ZFSet.mem_sep.mp hy, fun _ hy hi ↦ ZFSet.mem_sep.mpr ⟨hy, hi⟩⟩

/-- Clopen coordinates indexed by `I`. -/
def ClopenCoordinates (X T I : ZFSet.{0}) : Prop :=
  ∀ i ∈ I, coordinate X i ∈ T ∧ X \ coordinate X i ∈ T

/-- Any uncountable collection of ordinary clopen coordinates on an internal
power set gives the smaller cube image. -/
theorem cubeIn_of_clopen_coordinates (hk : κ ∈ M) (ht : T ∈ M) (hi : I ∈ M)
    (hsub : I ⊆ κ) (hunc : ¬ IsCountableIn M I)
    (htop : IsTopologyIn M (powersetIn M κ) T)
    (hc : ClopenCoordinates (powersetIn M κ) T I) :
    CubeIn M (powersetIn M κ) T P false := by
  let X := powersetIn M κ
  have hx : X ∈ M := powersetIn_mem hk
  obtain ⟨f, hf, hfun, hdom, he⟩ := mkFuncIn_mem hi
    (fun i h ↦ trans ht (hc i h).1) (coordinate_definable hx)
  have hF : ZFSet.IsFunc I (ran f) f := hdom ▸ hfun.isFunc_dom_ran
  have hrange : ∀ U ∈ ran f, ∃ i ∈ I, U = coordinate X i := by
    intro U hu
    obtain ⟨i, hpair⟩ := mem_ran.mp hu
    have hi' : i ∈ I := hdom ▸ mem_dom.mpr ⟨U, hpair⟩
    exact ⟨i, hi', (apply_eq_of_mem hfun hpair).symm.trans (he i hi')⟩
  have hInj : HasInjectionIn M I (ran f) := by
    refine ⟨f, hf, isInjection_of_apply_inj hF fun i hi' j hj hij ↦ ?_⟩
    rw [he i hi', he j hj] at hij
    have hc' : ({i} : ZFSet.{0}) ∈ X :=
      (mem_powersetIn hk).mpr ⟨singleton_mem (trans hi hi'),
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hsub hi'⟩
    have hmem : ({i} : ZFSet.{0}) ∈ coordinate X j :=
      hij ▸ ZFSet.mem_sep.mpr ⟨hc', ZFSet.mem_singleton.mpr rfl⟩
    exact (ZFSet.mem_singleton.mp (ZFSet.mem_sep.mp hmem).2).symm
  refine ⟨ran f, ran_mem hf, ?_, fun h ↦
    hunc (isCountableIn_of_hasInjectionIn hi (ran_mem hf) hInj h)⟩
  obtain ⟨O, ho, hO⟩ := htop.2.2.2 ∅ (empty_mem M) (ZFSet.empty_subset T)
  refine ⟨?_, O, ho, ?_, ?_⟩
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact (hc i hi').1
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact ⟨_, (hc i hi').2, fun x hx' _ ↦ ZFSet.mem_sdiff.trans (and_iff_right hx')⟩
  · intro A ha _
    let B := ZFSet.sep (fun i ↦ ∃ U ∈ A, ZFSet.pair i U ∈ f) I
    have hb : B ∈ M := by
      apply sep_mem_of_definable _ hi
      exact (Delta0Pred.bex_const trans ha
        (Delta0Pred.pair_mem_const trans nonempty hf 1 0)).toDefinable
    have hbX : B ∈ X := (mem_powersetIn hk).mpr ⟨hb, ZFSet.sep_subset.trans hsub⟩
    refine ⟨B, hbX, fun h ↦ ?_, fun U hu ↦ ?_⟩
    · obtain ⟨V, hv, -⟩ := (hO B hbX).mp h
      exact ZFSet.notMem_empty V hv
    · obtain ⟨i, hi', rfl⟩ := hrange U hu
      have hei : apply f i = coordinate X i := he i hi'
      conv_lhs => unfold coordinate
      rw [ZFSet.mem_sep, and_iff_right hbX, ZFSet.mem_sep, and_iff_right hi']
      constructor
      · rintro ⟨V, hv, hpair⟩
        rwa [← hei, apply_eq_of_mem hfun hpair]
      · intro hmem
        exact ⟨_, hmem, hei ▸ pair_apply_mem hfun (hdom ▸ hi')⟩

/-- The topological input needed inside the negative model. The carrier consists
of the internal subsets of `ω₁` and an uncountable set of the ordinary coordinates
is continuous in the proposed topology. -/
def HasResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ HausdorffIn X T ∧
    ¬ ConvergesIn M X T ∧ ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ClopenCoordinates X T I

/-- At `2^ℵ₁ = 𝔠`, a resolution in the model refutes the first-order sentence. -/
theorem not_satisfies_sentence_of_resolution (hpow : PowerAleph1EqContinuumIn M)
    (h : HasResolutionIn M) : ¬ Satisfies M sentence := by
  obtain ⟨T, ht, htop, hk, hT, hn, I, hi, hsub, hunc, hc⟩ := h
  have hx := powersetIn_mem (M := M) aleph1In_mem
  intro hs
  exact not_cubeIn_of_injection hx (powersetIn_mem omega_mem) hpow
    (satisfies_sentence.mp hs _ hx T ht htop hk hT hn
      (cubeIn_of_clopen_coordinates aleph1In_mem ht hi hsub hunc htop hc))

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_018

-- Source: TbeOp1062.lean
section _Consolidated_019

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
end _Consolidated_019

-- Source: TbeOp1416.lean
section _Consolidated_020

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
end _Consolidated_020

-- Source: TbeOp2253/Power.lean
section _Consolidated_021

/-!
# The countable power of Johnstone's dcpo is `C_σ`-determined

`isCSigmaDetermined_jPow`: the countable power `ℕ → J` of Johnstone's dcpo `J` (coordinatewise
order) is `C_σ`-determined. This is the case `I = ℕ` of Theorem 4.7 of Chen and He
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
read directly), which answers Problem 9 of Zhao's problem list in Questions and Answers in
General Topology 40(2) (2022).

We verify the two hypotheses of `isCSigmaDetermined_of_gen`:

* the point `x` is the supremum of the increasing sequence `trunc n x`, which agrees with `x`
  truncated at height `n` in the coordinates `i < n` and is the minimal point `(col (x i), 0)`
  in the others; each `trunc n x` has a finite principal ideal (Chen–He use the finite-coordinate
  truncations `x^H` instead, whose principal ideals are quasicontinuous);
* a bounded irreducible set has a supremum: its coordinate projections are bounded irreducible
  sets of `J`, which have suprema (Chen–He, Proposition 4.5 and the strong completeness of the
  factors).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt
open TopologyByExample.OpenProblems.Solutions.TbeOp2253.JPt

/-- The coordinate projection of a directed set is directed. -/
theorem directedOn_eval {d : Set (ℕ → JPt)} (hdir : DirectedOn (· ≤ ·) d) (i : ℕ) :
    DirectedOn (· ≤ ·) (Function.eval i '' d) :=
  directedOn_image_of_monotone (Function.monotone_eval i) hdir

/-- The countable power of Johnstone's dcpo is a dcpo. -/
theorem isDcpo_jPow : IsDcpo (ℕ → JPt) := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' d) s := fun i ↦ by
    obtain ⟨s, hs1, hs2⟩ := JPt.isDcpo _ (hne.image _) fun x hx y hy ↦ directedOn_eval hdir i
      x hx y hy
    exact ⟨s, fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
  choose s hs using h
  have hlub : IsLUB d s := isLUB_pi.2 hs
  exact ⟨s, fun x hx ↦ hlub.1 hx, fun u hu ↦ hlub.2 hu⟩

/-- Inverse images of Scott-closed sets under coordinate projections are Scott-closed. -/
theorem scottClosed_preimage_eval {F : Set JPt} (hF : ScottClosed F) (i : ℕ) :
    ScottClosed (Function.eval i ⁻¹' F : Set (ℕ → JPt)) := by
  refine ⟨fun a b hba ha ↦ hF.1 (hba i) ha, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _) (directedOn_eval hdir i) (isLUB_pi.1 ha i)

/-- Bounded irreducible sets of the countable power have suprema. -/
theorem exists_isLUB_jPow {A : Set (ℕ → JPt)} (hA : OrdIrred A) {z : ℕ → JPt}
    (hz : A ⊆ Iic z) : ∃ a, IsLUB A a := by
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' A) s := by
    intro i
    refine JPt.exists_isLUB_of_ordIrred ⟨hA.1.image _, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
      (u := z i) ?_
    · have hsub' : A ⊆ Function.eval i ⁻¹' F₁ ∪ Function.eval i ⁻¹' F₂ := fun x hx ↦
        hsub (mem_image_of_mem _ hx)
      rcases hA.2 _ _ (scottClosed_preimage_eval h₁ i) (scottClosed_preimage_eval h₂ i)
        hsub' with h | h
      · exact Or.inl (image_subset_iff.2 h)
      · exact Or.inr (image_subset_iff.2 h)
    · rintro _ ⟨x, hx, rfl⟩
      exact hz hx i
  choose s hs using h
  exact ⟨s, isLUB_pi.2 hs⟩

/-- Truncation of a point of `J` at height `n`. -/
def tr (n : ℕ) : JPt → JPt
  | fin m k => fin m (min k n)
  | inf m => fin m n

/-- The generators: coordinates `i < n` truncated at height `n`, the others minimal. -/
def trunc (n : ℕ) (x : ℕ → JPt) : ℕ → JPt := fun i ↦
  if i < n then tr n (x i) else fin (x i).col 0

/-- `(col y, 0)` lies below `y`. -/
theorem fin_col_zero_le (y : JPt) : fin y.col 0 ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le k⟩
  | inf m => exact Or.inl rfl

/-- `(col y, 0)` lies below every truncation of `y`. -/
theorem fin_col_zero_le_tr (n : ℕ) (y : JPt) : fin y.col 0 ≤ tr n y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le _⟩
  | inf m => exact ⟨rfl, Nat.zero_le _⟩

/-- Truncations are below the point. -/
theorem tr_le (n : ℕ) (y : JPt) : tr n y ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_left k n⟩
  | inf m => exact Or.inl rfl

/-- Truncations increase with the height. -/
theorem tr_mono {n n' : ℕ} (h : n ≤ n') (y : JPt) : tr n y ≤ tr n' y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_min_left k h⟩
  | inf m => exact ⟨rfl, h⟩

/-- The generators increase with `n`. -/
theorem trunc_mono (x : ℕ → JPt) : Monotone fun n ↦ trunc n x := by
  intro n n' h i
  simp only [trunc]
  by_cases hi : i < n
  · simp only [hi, lt_of_lt_of_le hi h, ↓reduceIte]
    exact tr_mono h _
  · simp only [hi, ↓reduceIte]
    by_cases hi' : i < n'
    · simp only [hi', ↓reduceIte]; exact fin_col_zero_le_tr _ _
    · simp only [hi', ↓reduceIte]; exact le_refl _

/-- The generators lie below the point. -/
theorem trunc_le (n : ℕ) (x : ℕ → JPt) : trunc n x ≤ x := by
  intro i
  simp only [trunc]
  split_ifs
  · exact tr_le _ _
  · exact fin_col_zero_le _

/-- A point is the supremum of its generators. -/
theorem isLUB_trunc (x : ℕ → JPt) : IsLUB (range fun n ↦ trunc n x) x := by
  refine ⟨?_, fun u hu ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩; exact trunc_le n x
  intro i
  have hu' : ∀ n, trunc n x i ≤ u i := fun n ↦ hu ⟨n, rfl⟩ i
  cases hxi : x i with
  | fin m k =>
    have := hu' (max k i + 1)
    have hlt : i < max k i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    rwa [min_eq_left (by omega)] at this
  | inf m =>
    refine le_of_eq (eq_inf_of_unbounded fun N ↦ ⟨max N i + 1, by omega, ?_⟩).symm
    have := hu' (max N i + 1)
    have hlt : i < max N i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    exact this

/-- The generators have finite principal ideals. -/
theorem finite_Iic_trunc (n : ℕ) (x : ℕ → JPt) : (Iic (trunc n x)).Finite := by
  let r : (ℕ → JPt) → (Fin n → JPt) := fun f i ↦ f i
  have hfin : (univ.pi fun i : Fin n ↦ Iic (trunc n x i)).Finite := by
    refine Set.Finite.pi fun i ↦ ?_
    simp only [trunc, i.isLt, ↓reduceIte]
    cases x i with
    | fin m k => exact finite_Iic_fin _ _
    | inf m => exact finite_Iic_fin _ _
  refine Set.Finite.of_finite_image (f := r) (hfin.subset ?_) ?_
  · rintro _ ⟨f, hf, rfl⟩ i -
    exact hf i
  · intro f hf g hg hfg
    funext i
    by_cases hi : i < n
    · exact congrFun hfg ⟨i, hi⟩
    · have h1 := hf i
      have h2 := hg i
      simp only [trunc, hi, ↓reduceIte] at h1 h2
      rw [eq_of_le_fin_zero h1, eq_of_le_fin_zero h2]

/-- **Chen–He, Theorem 4.7 for `I = ℕ`.** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem isCSigmaDetermined_jPow : IsCSigmaDetermined (ℕ → JPt) := by
  refine isCSigmaDetermined_of_gen isDcpo_jPow (fun x ↦ ?_) fun A _ hA z hz ↦
    exists_isLUB_jPow hA hz
  refine ⟨range fun n ↦ trunc n x, range_nonempty _, ?_, isLUB_trunc x, ?_⟩
  · exact directedOn_range.2 (trunc_mono x).directed_le
  · rintro _ ⟨n, rfl⟩; exact finite_Iic_trunc n x

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end
end _Consolidated_021

-- Source: TbeOp0311.lean
section _Consolidated_022

/-!
# Dense Fréchet–Urysohn subspaces of compact groups

For each continuous real function, the kernel of its two-sided translates gives
a compact metric quotient. These are the normal subgroups of
`TbeOp3236.NormalGauges`. The joint kernel is trivial. The coordinate theorem
therefore embeds a finite-support product densely into the group.

This answers Arhangel'skii's Problem 10.21(b) in Recent Progress II,
Arhangel'skii and Tkachenko's Problems 4.1.1 and 4.1.2, and the compact group
question in §2.2 of Arhangel'skii's Topology Proceedings survey.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Topology TopologicalSpace Filter Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

open TbeOp3236

private theorem metrizable_quotient {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] (f : C(G, ℝ)) :
    MetrizableSpace (G ⧸ gaugeKernel f) := by
  let a : C(G, C(G × G, ℝ)) :=
    ContinuousMap.curry ⟨fun z => f (z.2.1 * z.1 * z.2.2), by fun_prop⟩
  have he (x y : G) : a x = a y ↔ x⁻¹ * y ∈ gaugeKernel f := by
    constructor
    · intro h u v
      have ht : f (u * x⁻¹ * x * v) = f (u * x⁻¹ * y * v) :=
        ContinuousMap.congr_fun h (u * x⁻¹, v)
      simpa only [← mul_assoc, inv_mul_cancel_right] using ht.symm
    · intro h
      ext ⟨u, v⟩
      change f (u * x * v) = f (u * y * v)
      simpa only [← mul_assoc, mul_inv_cancel_right] using (h (u * x) v).symm
  let b : G ⧸ gaugeKernel f → C(G × G, ℝ) :=
    Quotient.lift (s := QuotientGroup.leftRel (gaugeKernel f)) a
      fun x y h => (he x y).mpr (QuotientGroup.leftRel_apply.mp h)
  have hb : Continuous b :=
    (QuotientGroup.isQuotientMap_mk (gaugeKernel f)).continuous_iff.mpr a.continuous
  have hin : Injective b := by
    intro x y
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
    obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective y
    exact fun h => QuotientGroup.eq.mpr ((he x y).mp h)
  exact (hb.isClosedEmbedding hin).isEmbedding.metrizableSpace

private theorem frechet_of_tests {I G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] {M : I → Type}
    [∀ i, Group (M i)] [∀ i, MetricSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    [∀ i, CompactSpace (M i)] (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := @WellOrderingRel I)
  exact frechet_of_coordinates q hq hsep

/-- TBE-OP-1565. Every compact Hausdorff group has a dense Fréchet–Urysohn subspace. -/
theorem denseFrechet : RecentProgress2.ArhangelskiiCompactGroupDenseFrechetSubspace := by
  classical
  intro G _ _ hg hc ht
  let M (f : C(G, ℝ)) := G ⧸ gaugeKernel f
  let q (f : C(G, ℝ)) : G →* M f := QuotientGroup.mk' _
  let : ∀ f, MetrizableSpace (M f) := fun f => metrizable_quotient f
  let : ∀ f, MetricSpace (M f) := fun f => metrizableSpaceMetric _
  refine frechet_of_tests (M := M) q (fun _ => QuotientGroup.continuous_mk) ?_
  intro x y he
  exact inv_mul_eq_one.mp (eq_one_of_mem_gaugeKernel fun f => QuotientGroup.eq.mp (he f))

/-- TBE-OP-0311. The dense Fréchet–Urysohn subspace is sequential. -/
theorem denseSequential :
    ArhangelskiiTkachenkoGroups1.At412CompactGroupDenseSequentialSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  exact ⟨X, hx, inferInstance⟩

/-- TBE-OP-0161. The range of each witnessing sequence gives countable tightness. -/
theorem denseCountablyTight :
    ArhangelskiiTkachenkoGroups1.At411CompactGroupDenseCountablyTightSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  refine ⟨X, hx, ⟨fun A x ha => ?_⟩⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
  exact ⟨range u, range_subset_iff.mpr hu, countable_range _,
    mem_closure_of_tendsto ht (Eventually.of_forall fun n => mem_range_self n)⟩

/-- TBE-OP-2842. In particular, the sequential conclusion holds for infinite groups. -/
theorem infiniteDenseSequential :
    PearlTopologyProceedings2.ArhangelskiiS22CompactGroupDenseSequentialSubspace :=
  fun G _ _ _ hg hc ht => denseSequential G hg hc ht

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end
end _Consolidated_022

-- Source: TbeOp0101.lean
section _Consolidated_023

/-!
# TBE-OP-0101: a Hausdorff space with a weak selection need not be weakly orderable

We disprove `SetTheoreticFlagship.VanMillWattelWeakSelection`, the question of van Mill and
Wattel whether every Hausdorff space admitting a continuous weak selection is weakly orderable.
The negative answer is due to M. Hrušák and I. Martínez-Ruiz, *Selections and weak orderability*,
Fund. Math. 203 (2009), Theorem 2.7: a certain Ψ-space of an almost disjoint family on `ℕ` is
Hausdorff (indeed locally compact and separable), has a continuous weak selection, and is not
weakly orderable. That space is formalized in `TbeOp0906`, and this file only applies it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0101

open TopologyByExample.OpenProblems Solutions.TbeOp0906

/-- **TBE-OP-0101** fails: the Hrušák–Martínez-Ruiz Ψ-space is a Hausdorff space with a
continuous weak selection that is not weakly orderable. -/
theorem disproved : ¬ SetTheoreticFlagship.VanMillWattelWeakSelection := fun h ↦
  not_isWeaklyOrderable_counterexample
    (@h _ _ t2Space_counterexample hasWeakSelection_counterexample)

end TopologyByExample.OpenProblems.Solutions.TbeOp0101

end
end _Consolidated_023

-- Source: TbeOp4285.lean
section _Consolidated_024

/-!
# TBE-OP-4285: a space weakly determined by selections need not be weakly orderable

We disprove `HrusakMartinezRuizWdsImpliesWeaklyOrderable`. A space is *weakly determined by
selections* (wDS) if its topology is the selection topology `τ_f` of some weak selection `f`
(Hrušák and Martínez-Ruiz, *Spaces determined by selections*, Topology Appl. 157 (2010),
Definition 3.2); `τ_f` is generated by the strict rays `{y | y ≠ x ∧ f (y, x) = y}` and
`{y | y ≠ x ∧ f (x, y) = x}`.

The argument combines two published results.

* If `f` is a continuous weak selection on a Hausdorff space `(X, τ)`, then `τ_f ⊆ τ`
  (Gutev and Nogura, 2001; quoted as Proposition 3.1 in the paper above). We prove this
  directly: each strict ray of `f` is `τ`-open (`isOpen_ray_left`, `isOpen_ray_right`).
* Hrušák and Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203 (2009),
  Theorem 2.7) construct a Hausdorff space with a continuous weak selection that is not weakly
  orderable; it is formalised in `TbeOp0906`.

A linear order whose open rays are `τ_f`-open has `τ`-open rays. So if `(X, τ)` is not weakly
orderable, neither is `(X, τ_f)`, which is wDS by definition (`not_isWeaklyOrderable_selection`).
The paper of 2010 assumes all spaces Hausdorff; the selection topology of any weak selection is
Hausdorff (`t2Space_selectionTopology`; the paper proves that it is even Tychonoff, Theorem 2.7),
so the example also meets that assumption (`exists_t2Space_isWdsSpace_not_isWeaklyOrderable`).

The 2010 paper records a negative answer, through its Example 3.6; the route here is different.
The combination above is not stated in the sources we read: it is the agents' own argument, not
claimed as new (it may well be known), and it has not been checked by a human. Both papers of
Hrušák and Martínez-Ruiz were read directly; the papers of Gutev and Nogura were not.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4285

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

variable {X : Type*} [TopologicalSpace X]

/-- For a continuous weak selection on a Hausdorff space, the left strict ray
`{y | y ≠ x ∧ f (y, x) = y}` is open. -/
theorem isOpen_ray_left [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) (x : X) :
    IsOpen {y : X | y ≠ x ∧ f (y, x) = y} := by
  refine isOpen_iff_mem_nhds.mpr fun y₀ ⟨hne, hy₀⟩ => ?_
  obtain ⟨U, V, hU, hV, hy₀U, hxV, hUV⟩ := t2_separation hne
  have hc : Continuous fun y : X => f (y, x) := hf.comp (Continuous.prodMk_left x)
  have h1 : ∀ᶠ y in 𝓝 y₀, f (y, x) ∈ U :=
    hc.continuousAt.preimage_mem_nhds (by rw [hy₀]; exact hU.mem_nhds hy₀U)
  have h2 : ∀ᶠ y in 𝓝 y₀, y ∈ U := hU.mem_nhds hy₀U
  filter_upwards [h1, h2] with y hy1 hy2
  have hxU : x ∉ U := fun h => Set.disjoint_left.mp hUV h hxV
  refine ⟨fun h => hxU (h ▸ hy2), ?_⟩
  rcases hsel y x with h | h
  · exact h
  · exact absurd (h ▸ hy1) hxU

/-- For a continuous weak selection on a Hausdorff space, the right strict ray
`{y | y ≠ x ∧ f (x, y) = x}` is open. -/
theorem isOpen_ray_right [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) (x : X) :
    IsOpen {y : X | y ≠ x ∧ f (x, y) = x} := by
  have hc : Continuous fun y : X => f (x, y) := hf.comp (Continuous.prodMk_right x)
  refine isOpen_iff_mem_nhds.mpr fun y₀ ⟨hne, hy₀⟩ => ?_
  obtain ⟨U, V, hU, hV, hy₀U, hxV, hUV⟩ := t2_separation hne
  have h1 : ∀ᶠ y in 𝓝 y₀, f (x, y) ∈ V :=
    hc.continuousAt.preimage_mem_nhds (by rw [hy₀]; exact hV.mem_nhds hxV)
  have h2 : ∀ᶠ y in 𝓝 y₀, y ∈ U := hU.mem_nhds hy₀U
  filter_upwards [h1, h2] with y hy1 hy2
  have hyV : y ∉ V := fun h => Set.disjoint_left.mp hUV hy2 h
  refine ⟨fun h => hyV (h ▸ hxV), ?_⟩
  rcases hsel x y with h | h
  · exact h
  · exact absurd (h ▸ hy1) hyV

/-- (Gutev–Nogura.) The selection topology of a continuous weak selection on a Hausdorff space
is coarser than the given topology. -/
theorem le_selectionTopology [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) :
    ‹TopologicalSpace X› ≤ selectionTopology f := by
  refine le_generateFrom fun S hS => ?_
  rcases hS with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact isOpen_ray_left hf hsel x
  · exact isOpen_ray_right hf hsel x

omit [TopologicalSpace X] in
/-- For a weak selection `f` and `x ≠ y` with `f (x, y) = x`, there are disjoint `τ_f`-open sets
containing `x` and `y`: either no point lies strictly between them and the rays below `y` and
above `x` work, or the rays below and above such an intermediate point `z` do. -/
theorem exists_disjoint_rays {f : X × X → X} (hf : IsWeakSelectionMap f) {x y : X}
    (hxy : x ≠ y) (hfx : f (x, y) = x) :
    ∃ u v : Set X, IsOpen[selectionTopology f] u ∧ IsOpen[selectionTopology f] v ∧ x ∈ u ∧
      y ∈ v ∧ Disjoint u v := by
  have hL : ∀ z, IsOpen[selectionTopology f] {w : X | w ≠ z ∧ f (w, z) = w} := fun z ↦
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨z, rfl⟩)
  have hR : ∀ z, IsOpen[selectionTopology f] {w : X | w ≠ z ∧ f (z, w) = z} := fun z ↦
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨z, rfl⟩)
  by_cases hz : ∃ z, (z ≠ x ∧ f (x, z) = x) ∧ (z ≠ y ∧ f (z, y) = z)
  · obtain ⟨z, ⟨hzx, hxz⟩, hzy, hzy'⟩ := hz
    refine ⟨_, _, hL z, hR z, ⟨hzx.symm, hxz⟩, ⟨hzy.symm, hzy'⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro w ⟨hwz, hw⟩ ⟨-, hw'⟩
    exact hwz (hw.symm.trans ((hf.1 w z).trans hw'))
  · refine ⟨_, _, hL y, hR x, ⟨hxy, hfx⟩, ⟨hxy.symm, hfx⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro w hwy hwx
    exact hz ⟨w, hwx, hwy⟩

omit [TopologicalSpace X] in
/-- The selection topology of a weak selection is Hausdorff. -/
theorem t2Space_selectionTopology {f : X × X → X} (hf : IsWeakSelectionMap f) :
    @T2Space X (selectionTopology f) := by
  let _ := selectionTopology f
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases hf.2 x y with h | h
  · exact exists_disjoint_rays hf hxy h
  · obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ :=
      exists_disjoint_rays hf hxy.symm ((hf.1 y x).trans h)
    exact ⟨v, u, hv, hu, hxv, hyu, huv.symm⟩

/-- If a Hausdorff space `X` has a continuous weak selection but is not weakly orderable, then
`X` with the selection topology of that selection is a Hausdorff wDS space that is not weakly
orderable. -/
theorem not_isWeaklyOrderable_selection [T2Space X] (hX : HasWeakSelection X)
    (hno : ¬ IsWeaklyOrderable X) :
    ∃ t : TopologicalSpace X, @T2Space X t ∧ @IsWdsSpace X t ∧ ¬ @IsWeaklyOrderable X t := by
  obtain ⟨f, hf, hsym, hsel⟩ := hX
  refine ⟨selectionTopology f, t2Space_selectionTopology ⟨hsym, hsel⟩, ⟨f, ⟨hsym, hsel⟩, rfl⟩,
    fun ⟨o, ho⟩ => hno ⟨o, fun a => ?_⟩⟩
  have hle := le_selectionTopology hf hsel
  exact ⟨hle _ (ho a).1, hle _ (ho a).2⟩

/-- There is a Hausdorff space weakly determined by selections that is not weakly orderable. -/
theorem exists_t2Space_isWdsSpace_not_isWeaklyOrderable :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ IsWdsSpace Y ∧ ¬ IsWeaklyOrderable Y := by
  have := TbeOp0906.t2Space_counterexample
  obtain ⟨t, ht2, hw, hno⟩ := not_isWeaklyOrderable_selection
    TbeOp0906.hasWeakSelection_counterexample TbeOp0906.not_isWeaklyOrderable_counterexample
  exact ⟨_, t, ht2, hw, hno⟩

/-- **TBE-OP-4285** fails: there is a space weakly determined by selections that is not weakly
orderable. -/
theorem disproved : ¬ HrusakMartinezRuizWdsImpliesWeaklyOrderable := by
  intro h
  obtain ⟨Y, t, -, hw, hno⟩ := exists_t2Space_isWdsSpace_not_isWeaklyOrderable
  exact hno (@h Y t hw)

end TopologyByExample.OpenProblems.Solutions.TbeOp4285

end
end _Consolidated_024

-- Source: TbeOp1757/CantorCore.lean
section _Consolidated_025

/-!
# Box-null subsets of the Cantor space are null-additive

The sufficiency half of the covering characterization of null-additive subsets of the Cantor
group `({0, 1}^ℕ, xor)`, in the box-counting form `CantorBoxNull`: for every sequence of levels
`ℓ k` and every sequence of bounds `B k → ∞`, the set is a countable union of pieces each of
which, for all large `k`, has at most `B k` restrictions to the first `ℓ k` coordinates. We prove

* `isCantorNull_xor_core`: the Borel–Cantelli core;
* `isCantorNull_xor_of_cantorBoxNull`: if `CantorBoxNull Y`, then `Y ⊕ N` is null for every
  null `N` (with `⊕` the coordinatewise xor, written out as in the catalogue statement of
  TBE-OP-1757).

This is the Cantor-space form of the easy direction of Shelah's characterization of
null-additive sets (S. Shelah, *Every null-additive set is meager-additive*), and corresponds to
(i) ⇒ (ii) of Theorem 5.1 in O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283), which argues there through Hausdorff measure of products. The proof here is
our own direct argument, the Cantor-space twin of `TbeOp1003.isNull2_add_core`: from a null set
take one sequence of cylinders with summable measures covering each of its points infinitely
often, cut the indices into finite blocks of measure at most `2⁻ⁿ / (h n + 1)`, and take `ℓ n`
beyond every coordinate fixed by the cylinders of block `n`. A translate of such a cylinder by a
point agreeing with a centre `y` on the first `ℓ n` coordinates is the translate by `y`, so no
enlargement is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (exists_block)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The xor-sum `Z ⊕ N` of two subsets of the Cantor space, written as in the catalogue
statement of TBE-OP-1757. -/
def xorSet (Z N : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Z, ∃ y ∈ N, ∀ n, z n = Bool.xor (x n) (y n)}

/-- `CantorBoxNull Y`: for all levels `ℓ k` and all bounds `B k → ∞`, `Y` is covered by
countably many pieces `S j`, each of which, for all large `k`, is covered by at most `B k`
sequences in the sense of agreement on the first `ℓ k` coordinates. -/
def CantorBoxNull (Y : Set (ℕ → Bool)) : Prop :=
  ∀ ℓ : ℕ → ℕ, ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set (ℕ → Bool), Y ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset (ℕ → Bool), F.card ≤ B k ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m

/-- Indexing `i < H`, `k < L` by `i * L + k < H * L`. -/
theorem mul_add_lt_mul {H L i k : ℕ} (hi : i < H) (hk : k < L) : i * L + k < H * L := by
  calc i * L + k < i * L + L := by omega
    _ = (i + 1) * L := by ring
    _ ≤ H * L := Nat.mul_le_mul_right _ hi

/-- A sum over `range (H * L)` of a function of `idx % L` is `H` times the sum over `range L`. -/
theorem sum_range_mul_mod (f : ℕ → ℝ) (H L : ℕ) :
    ∑ idx ∈ range (H * L), f (idx % L) = H * ∑ k ∈ range L, f k := by
  induction H with
  | zero => simp
  | succ H ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih]
    have : ∑ x ∈ range L, f ((H * L + x) % L) = ∑ k ∈ range L, f k :=
      Finset.sum_congr rfl fun x hx => by
        rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (Finset.mem_range.1 hx)]
    rw [this]; push_cast; ring

/-- **The Borel–Cantelli core.** For a null set `N` and a bound `h` there are levels `ℓ n` such
that `Z ⊕ N` is null whenever every point of `Z` agrees, for all large `n`, on the first `ℓ n`
coordinates with one of the points `y n i`, `i < h n`. -/
theorem isCantorNull_xor_core (h : ℕ → ℕ) {N : Set (ℕ → Bool)} (hN : IsCantorNull N) :
    ∃ ℓ : ℕ → ℕ, ∀ (Z : Set (ℕ → Bool)) (y : ℕ → ℕ → ℕ → Bool),
      (∀ z ∈ Z, ∀ᶠ n in atTop, ∃ i < h n, ∀ m < ℓ n, z m = y n i m) →
      IsCantorNull (xorSet Z N) := by
  classical
  obtain ⟨s, v, hsumm, hfreq⟩ := IsCantorNull.exists_frequently hN
  set α : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ (s j).card with hα_def
  have hα0 : ∀ j, 0 ≤ α j := fun j => by positivity
  -- block boundaries
  set cn : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ n / ((h n : ℝ) + 1) with hcn_def
  have hcn : ∀ n, 0 < cn n := fun n => by positivity
  have htail : ∀ n, ∃ g : ℕ, ∀ m ≥ g, ∑' k, α (k + m) ≤ cn n := fun n =>
    eventually_atTop.1 ((tendsto_sum_nat_add α).eventually (ge_mem_nhds (hcn n)))
  choose g hg using htail
  set jb : ℕ → ℕ := fun n => n + ∑ i ∈ range (n + 1), g i with hjb_def
  have hjb : StrictMono jb := strictMono_nat_of_lt_succ fun n => by
    simp only [jb, Finset.sum_range_succ _ (n + 1)]; omega
  have hjbg : ∀ n, g n ≤ jb n := fun n => by
    have := Finset.single_le_sum (f := g) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
    simp only [jb]; omega
  set L : ℕ → ℕ := fun n => jb (n + 1) - jb n with hL_def
  have hblock : ∀ n, ∑ k ∈ range (L n), α (jb n + k) ≤ cn n := by
    intro n
    calc ∑ k ∈ range (L n), α (jb n + k) = ∑ k ∈ range (L n), α (k + jb n) := by
          simp_rw [add_comm (jb n)]
      _ ≤ ∑' k, α (k + jb n) :=
          ((summable_nat_add_iff (jb n)).2 hsumm).sum_le_tsum _ fun k _ => hα0 _
      _ ≤ cn n := hg n (jb n) (hjbg n)
  -- the levels
  set ℓ : ℕ → ℕ := fun n => ((range (L n)).sup fun k => (s (jb n + k)).sup id) + 1 with hℓ_def
  have hℓ : ∀ n, ∀ k < L n, ∀ m ∈ s (jb n + k), m < ℓ n := by
    intro n k hk m hm
    have h1 : m ≤ (s (jb n + k)).sup id := Finset.le_sup (f := id) hm
    have h2 : (s (jb n + k)).sup id ≤ (range (L n)).sup fun k => (s (jb n + k)).sup id :=
      Finset.le_sup (f := fun k => (s (jb n + k)).sup id) (Finset.mem_range.2 hk)
    simp only [ℓ]; omega
  refine ⟨ℓ, fun Z y hy => ?_⟩
  -- the translated cylinders, indexed by `idx = i * L n + k`
  let W : ℕ → Set (ℕ → Bool) := fun n => {z | ∃ i < h n, ∃ k < L n,
    z ∈ cyl (s (jb n + k)) (fun m => Bool.xor (y n i m) (v (jb n + k) m))}
  refine isCantorNull_of_frequently (W := W) (fun n => h n * L n)
    (fun n idx => s (jb n + idx % L n))
    (fun n idx m => Bool.xor (y n (idx / L n) m) (v (jb n + idx % L n) m)) ?_ ?_ ?_
  · rintro n z ⟨i, hi, k, hk, hz⟩
    refine mem_iUnion₂.2 ⟨i * L n + k, Finset.mem_range.2 (mul_add_lt_mul hi hk), ?_⟩
    have hL : 0 < L n := by omega
    have e1 : (i * L n + k) / L n = i := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ hL, Nat.div_eq_of_lt hk, zero_add]
    have e2 : (i * L n + k) % L n = k := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hk]
    simpa only [e1, e2] using hz
  · intro n
    calc ∑ idx ∈ range (h n * L n), (1 / 2 : ℝ) ^ (s (jb n + idx % L n)).card
        = h n * ∑ k ∈ range (L n), α (jb n + k) :=
          sum_range_mul_mod (fun k => α (jb n + k)) (h n) (L n)
      _ ≤ h n * cn n := by gcongr; exact hblock n
      _ = (1 / 2 : ℝ) ^ n * ((h n : ℝ) / ((h n : ℝ) + 1)) := by
          simp only [cn]; field_simp
      _ ≤ (1 / 2 : ℝ) ^ n :=
          mul_le_of_le_one_right (by positivity) (div_le_one_of_le₀ (by linarith)
            (by positivity))
  · rintro _ ⟨q, hq, t, ht, hzq⟩ n₀
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hy q hq)
    obtain ⟨j, hj, htj⟩ := hfreq t ht (jb (max n₀ N₁))
    obtain ⟨n, hn, hjn₁, hjn₂⟩ := exists_block hjb hj
    obtain ⟨i, hi, hqy⟩ := hN₁ n ((le_max_right _ _).trans hn)
    have hjk : jb n + (j - jb n) = j := Nat.add_sub_cancel' hjn₁
    have hkL : j - jb n < L n := by simp only [L]; omega
    refine ⟨n, (le_max_left _ _).trans hn, i, hi, j - jb n, hkL, fun m hm => ?_⟩
    rw [hjk] at hm ⊢
    have hm' : m < ℓ n := hℓ n (j - jb n) hkL m (by rwa [hjk])
    rw [hzq m, hqy m hm', htj m hm]

/-- **Box-null subsets of the Cantor space are null-additive.** If `CantorBoxNull Y`, then
`Y ⊕ N` is null for every null set `N`. -/
theorem isCantorNull_xor_of_cantorBoxNull {Y N : Set (ℕ → Bool)} (hY : CantorBoxNull Y)
    (hN : IsCantorNull N) : IsCantorNull (xorSet Y N) := by
  classical
  obtain ⟨ℓ, hcore⟩ := isCantorNull_xor_core (fun k => k + 1) hN
  obtain ⟨S, hYS, hS⟩ := hY ℓ (fun k => k + 1) (tendsto_add_atTop_nat 1)
  have hpiece : ∀ j, IsCantorNull (xorSet (S j) N) := by
    intro j
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hS j)
    have hex : ∀ k, ∃ F : Finset (ℕ → Bool), K ≤ k → F.card ≤ k + 1 ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m := by
      intro k
      by_cases hk : K ≤ k
      · obtain ⟨F, hF⟩ := hK k hk
        exact ⟨F, fun _ => hF⟩
      · exact ⟨∅, fun h' => absurd h' hk⟩
    choose G hG using hex
    refine hcore (S j) (fun k i => (G k).toList.getD i fun _ => false) fun z hz => ?_
    filter_upwards [eventually_ge_atTop K] with k hk
    obtain ⟨w, hw, hzw⟩ := (hG k hk).2 z hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
    refine ⟨i, lt_of_lt_of_le (by simpa using hi) (hG k hk).1, fun m hm => ?_⟩
    rw [List.getD_eq_getElem _ _ hi]
    exact hzw m hm
  refine IsCantorNull.mono (isCantorNull_iUnion hpiece) ?_
  rintro _ ⟨q, hq, t, ht, hz⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hYS hq)
  exact mem_iUnion.2 ⟨j, q, hj, t, ht, hz⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end
end _Consolidated_025

-- Source: DowSelection.lean
section _Consolidated_026

/-!
# An undetermined dense-set selection game in ZFC

On Dow's countable regular space the adaptive diagonal selection defeats
ONE. The uncountable π-weight defeats TWO. The children of every node
converge to it, so the space is crowded. It is Tychonoff since it is
countable, regular and T₁. The two formulations differ only in how they
encode finite histories and which separation properties they require.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open Opit2Ch01To17 TbeOp1292

private abbrev Tree := DowSpace boundingDowScale

private theorem crowded : IsCrowded Tree := by
  intro t ht
  have h := finite_cons_not_mem ht (mem_singleton t)
  apply (infinite_univ : (univ : Set ℕ).Infinite)
  refine h.subset fun j _ hj ↦ ?_
  have he : j :: (t : List ℕ) = t := mem_singleton_iff.mp hj
  exact not_cons_suffix_self j t ⟨[], he⟩

private theorem games :
    ¬ OneWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} ∧
    ¬ TwoWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} := by
  refine ⟨?_, no_two Tree aleph0_lt_topPiWeight⟩
  rintro ⟨σ, hσ, hw⟩
  obtain ⟨x, hx, hd⟩ := selection boundingDowScale σ hσ
  exact hw x hx hd

/-- TBE-OP-0200. Neither player has a winning strategy on Dow’s space. -/
public theorem op0200 : BernerJuhaszUndeterminedPointPickingGameZfc :=
  ⟨Tree, inferInstance, inferInstance, inferInstance, crowded, games⟩

private theorem prefix_eq {α : Type} (x : ℕ → α) (n : ℕ) :
    List.ofFn (fun i : Fin n ↦ x i.val) = (List.range n).map x := by
  apply List.ext_getElem (by simp)
  intro i _ _
  simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]

/-- TBE-OP-2636. The same example is Tychonoff and works with list histories. -/
public theorem op2636 : SpmAndArxivSurveys.TsabanZfcSpaceUndeterminedDenseSelectionGame := by
  refine ⟨Tree, inferInstance, inferInstance, ?_, ?_⟩
  · rintro ⟨σ, hσ, hw⟩
    apply games.1
    refine ⟨fun _ h ↦ σ (List.ofFn h), fun _ h ↦ hσ (List.ofFn h), ?_⟩
    intro x hx
    exact hw x (fun n ↦ by simpa only [prefix_eq] using hx n)
  · rintro ⟨τ, hτ⟩
    apply games.2
    refine ⟨fun _ h ↦ τ (List.ofFn h), ?_⟩
    intro A hA
    simp only [prefix_eq]
    exact hτ A hA

end TopologyByExample.OpenProblems.Solutions.DowGame

end _Consolidated_026

-- Source: TbeOp1608.lean
section _Consolidated_027

/-!
# A continuous decomposition of the plane with no hereditarily indecomposable element

This formalizes the negative answer of Carl R. Seaquist, *A continuous decomposition of the
plane into acyclic continua each of which contains an arc*, Topology Proceedings 25 (2000),
277–284, Theorem 1.1. We use normalized coordinates for the alternating shears in §§2–3.
Successive pairs are global charts. The points with uniformly bounded coordinate
differences form a class given by nested closed rectangles in those charts. Matching
the phase of the triangular wave gives openness of the quotient map. Two different
initial phases on the same affine branches give the endpoints of a segment in each fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

/-- The decomposition with a segment in each fiber answers Rogers's question negatively. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable :=
  disprove_of_classes Rel rel_equivalence saturation_open saturation_closed
    class_compact class_connected class_compl class_segment

/-- Lewis's question has the same negative answer. -/
theorem lewis_disproved :
    ¬ PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement :=
  disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_027

-- Source: TbeOp1012.lean
section _Consolidated_028

/-!
# TBE-OP-1012 under the Continuum Hypothesis

Koszmider's question asks whether, for every compact Hausdorff space `K` of weight less than `𝔠`,
the space `C(K)` is Banach-isomorphic to `C(L)` for some totally disconnected compact Hausdorff
space `L`. The source poses it under `MA + ¬CH`; the catalogue statement drops that hypothesis.
Under `CH` the answer is yes, by a classical argument:

* weight less than `𝔠 = ℵ₁` means countable weight, so `K` is second countable, hence
  metrizable;
* a countable compact metrizable space is totally disconnected, and one takes `L = K`;
* for an uncountable compact metrizable `K`, Miljutin's theorem gives
  `C(K) ≃L C(ℕ → Bool)`, and the Cantor space is totally disconnected.

This establishes the consistency of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1012

open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- TBE-OP-1012: under `CH`, for every compact Hausdorff space `K` of weight less than `𝔠`,
`C(K)` is Banach-isomorphic to `C(L)` for a totally disconnected compact Hausdorff `L`. -/
theorem op1012 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    KoszmiderMaNotChSmallWeightCkBoolean := by
  intro K _ hc hT hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := Solutions.TypeBEasyHalves.secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace K := metrizableSpace_of_t3_secondCountable K
  by_cases hK : Countable K
  · have := totallyDisconnectedSpace_of_countable_metrizable K
    exact ⟨K, inferInstance, hc, hT, this,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE (ContinuousLinearEquiv.refl ℝ _)⟩
  · obtain ⟨e⟩ := BanachCK.nonempty_continuousLinearEquiv_cantorSpace (K := K) hK
    exact ⟨ℕ → Bool, inferInstance, inferInstance, inferInstance, inferInstance,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE e⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1012

end
end _Consolidated_028

-- Source: TbeOp2536.lean
section _Consolidated_029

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
end _Consolidated_029

-- Source: TbeOp0843.lean
section _Consolidated_030

/-!
# Countability and infinite cardinality from the second pointwise function space

We prove the countability case of Tkachuk's Problem 4.6.7 in volume 1
and the infinite-cardinal statement of Problem 4.5.11 in volume 4.
We bound the character on a countable cover by finite witness tests inspired
by Krupski's *On the t-equivalence relation* (arXiv:1207.6699, Theorem 2.2).
Baire category converts the character bound to a cardinal bound. To separate
finite from infinite spaces, transfer σ-compactness directly by the same tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Infinite upper bounds on cardinality pass across a homeomorphism of second
pointwise function spaces. -/
theorem mk_le_of_homeo [T35Space X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) {κ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hy : #Y ≤ κ) : #X ≤ κ := by
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  apply mk_le_of_cover hk (fun i : ℕ × ℕ ↦
    Stratum e.symm (1 / ((i.1 : ℝ) + 1)) i.2)
  · exact fun _ ↦ character_stratum _ hk (by positivity) (character_cp Y hk hy) _
  · intro f
    obtain ⟨m, n, h⟩ := mem_stratum e.symm f
    exact ⟨(m, n), h⟩

/-- A finite space cannot have the same second pointwise function space,
up to homeomorphism, as an infinite one. -/
theorem finite_of_homeo [T35Space X] [T35Space Y] [Finite X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) : Finite Y := by
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  have : Nonempty (CpSpace X) := ⟨zero X⟩
  have := sigma_of_finite X
  have := sigma_of_homeo e
  exact finite_of_sigma

/-- TBE-OP-0843. -/
theorem countability : TkachukCpOpenProblems.DoubleCpHomeoPreservesCountability := by
  rintro X Y _ _ _ _ hY ⟨e⟩
  exact mk_le_aleph0_iff.mp (mk_le_of_homeo e le_rfl mk_le_aleph0)

/-- TBE-OP-1475. -/
theorem cardinality : TkachukCpVol4.CpCpHomeoPreservesCardinality := by
  rintro X Y _ _ κ _ _ hk ⟨e⟩ rfl
  have : Infinite X := by
    by_contra! hf
    exact (not_finite_iff_infinite.mpr (aleph0_le_mk_iff.mp hk)) (finite_of_homeo e)
  exact le_antisymm (mk_le_of_homeo e hk le_rfl) (mk_le_of_homeo e.symm (aleph0_le_mk X) le_rfl)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843

end
end _Consolidated_030

-- Source: TbeOp0502/Projection.lean
section _Consolidated_031

/-!
# Hereditary indecomposability from nesting under iterates

The projection argument in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Proposition 2.9, can be separated from the geometry
of the arcs. To detect two incomparable intersecting subcontinua it suffices to project
them to a common level. It then suffices to rule out their realization as images of
intersecting subcontinua under a suitable iterate of the bonding map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

variable {X : Type} [TopologicalSpace X]

/-- It suffices to check that intersecting subcontinua are nested. -/
theorem hereditary_of_nested (hX : IsContinuum X)
    (h : ∀ A B : Set X, IsCompact A → IsConnected A → IsCompact B → IsConnected B →
      (A ∩ B).Nonempty → A ⊆ B ∨ B ⊆ A) : IsHereditarilyIndecomposable X := by
  have : T2Space X := hX.2.2.2
  refine ⟨hX, fun K hc hk hn => ⟨⟨nontrivial_coe_sort.mpr hn, isCompact_iff_compactSpace.mp hc,
    isConnected_iff_connectedSpace.mp hk, inferInstance⟩, ?_⟩⟩
  rintro ⟨_, A, B, ha, hca, na, hb, hcb, nb, hab⟩
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hk
  obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ A B
    ha.isClosed hb.isClosed hab.ge (by simpa using hca.nonempty) (by simpa using hcb.nonempty)
  have au : A ⊆ B ∨ B ⊆ A := by
    have hi := h _ _ (ha.image continuous_subtypeVal)
      (hca.image _ continuous_subtypeVal.continuousOn)
      (hb.image continuous_subtypeVal) (hcb.image _ continuous_subtypeVal.continuousOn)
      ⟨z.val, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
    simpa only [image_subset_image_iff Subtype.val_injective] using hi
  rcases au with h | h
  · exact nb ((union_eq_self_of_subset_left h).symm.trans hab)
  · exact na ((union_eq_self_of_subset_right h).symm.trans hab)

variable (f : C(X, X))

/-- Points outside a closed set are separated from it at every sufficiently late level. -/
theorem separate_projection {A : Set (natExt f)} (ha : IsClosed A) {x : natExt f} (hx : x ∉ A) :
    ∃ n, ∀ k ≥ n, proj f k x ∉ proj f k '' A := by
  obtain ⟨n, U, ho, hu, hs⟩ := exists_projection_nhds (X := fun _ => X) (constSys f)
    ha.isOpen_compl (show x ∈ Aᶜ from hx)
  refine ⟨n, fun k hk => ?_⟩
  obtain ⟨V, -, he⟩ := exists_open_preimage_projection (X := fun _ => X) (constSys f) hk ho
  rw [he] at hu hs
  rintro ⟨y, hy, hyx⟩
  exact hs (show proj f k y ∈ V from hyx.symm ▸ (show proj f k x ∈ V from hu)) hy

/-- A projection factors through any later level. -/
theorem image_iterate_projection (A : Set (natExt f)) (k n : ℕ) :
    f^[n] '' (proj f (k + n) '' A) = proj f k '' A := by
  rw [image_image]
  suffices ∀ x, f^[n] (proj f (k+n) x) = proj f k x from by simp [this]
  intro x
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, ← Nat.add_assoc, proj_succ, ih]

/-- The pair lifts to intersecting subcontinua through every iterate. -/
def CanLift (A B : Set X) : Prop :=
  ∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
    (C ∩ D).Nonempty ∧ f^[n] '' C = A ∧ f^[n] '' D = B

/-- Nesting for pairs with lifts which themselves lift through every iterate.
The two successive lifting steps allow us first to shrink the height span and
then to test nesting of the projected intervals. -/
def NestedImages : Prop :=
  ∀ A B : Set X, IsCompact A → IsCompact B →
    (∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
      (C ∩ D).Nonempty ∧ CanLift f C D ∧ f^[n] '' C = A ∧ f^[n] '' D = B) → A ⊆ B ∨ B ⊆ A

/-- The criterion gives hereditary indecomposability of the natural extension. -/
theorem hereditary_natExt (hc : IsContinuum (natExt f)) (hn : NestedImages f) :
    IsHereditarilyIndecomposable (natExt f) := by
  have : T2Space (natExt f) := hc.2.2.2
  apply hereditary_of_nested hc
  rintro A B ha hca hb hcb ⟨z, hz, hz'⟩
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨m, hm⟩ := separate_projection f hb.isClosed hx'
  obtain ⟨n, hnn⟩ := separate_projection f ha.isClosed hy'
  let k := max m n
  have ov (j : ℕ) : (proj f j '' A ∩ proj f j '' B).Nonempty :=
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩
  have can (j : ℕ) : CanLift f (proj f j '' A) (proj f j '' B) := fun i =>
    ⟨_, _, ha.image (proj f (j+i)).continuous, hca.image _ (proj f (j+i)).continuous.continuousOn,
      hb.image (proj f (j+i)).continuous, hcb.image _ (proj f (j+i)).continuous.continuousOn, ov _,
      image_iterate_projection f A j i, image_iterate_projection f B j i⟩
  have H := hn _ _ (ha.image (proj f k).continuous) (hb.image (proj f k).continuous) fun i =>
    ⟨_, _, ha.image (proj f (k+i)).continuous, hca.image _ (proj f (k+i)).continuous.continuousOn,
      hb.image (proj f (k+i)).continuous, hcb.image _ (proj f (k+i)).continuous.continuousOn, ov _,
      can _, image_iterate_projection f A k i, image_iterate_projection f B k i⟩
  rcases H with h | h
  · exact hm k (le_max_left _ _) (h (mem_image_of_mem _ hx))
  · exact hnn k (le_max_right _ _) (h (mem_image_of_mem _ hy))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end _Consolidated_031

-- Source: TreeLike/SimplicialLadder.lean
section _Consolidated_032

/-!
# Ladders of finite trees

A *simplicial ladder* (`SimplicialLadder`) is a sequence of finite trees `G n` on vertex types
`V n` with two families of vertex maps `φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices
or edges, surjective on vertices and on edges, and commuting: `φ n ∘ ψ (n + 1) = ψ n ∘ φ (n + 1)`.
Some tree has an edge.

The inverse limit `L.Limit` of the geometric realizations with the simplicial bonding maps of the
`φ n` is a tree-like continuum (`isTreeLikeContinuum_limit`), and the simplicial maps of the `ψ n`
induce a continuous surjection `L.map` of it (`surjective_map`). Its iterates are computed from
the composite vertex maps, so by the description of coincidence points of simplicial maps
(`exists_simplicialMap_eq_iff`) it has no periodic point as soon as the combinatorial
condition `NoPeriodicCondition` holds: for every `k > 0` there is a level `n` at which the
`k`-fold composites of the `φ`'s and of the `ψ`'s, maps `V (n + k) → V n`, agree at no vertex and
exchange the endpoints of no edge (`not_periodic_map`).

Combined with the natural-extension reduction `PeriodicPoint.not_all_three_of_surjective_ppf`, a
single ladder satisfying `NoPeriodicCondition` would give negative answers to the three catalogue
forms of the periodic-point question for tree-like continua (`SimplicialLadder.not_all_three`). This
file thus gives a sufficient condition for the existence of a tree-like continuum with a
periodic-point-free surjection: a combinatorial condition on ladders of finite trees, consisting
of one finite check for each period. It is a conditional reduction: no ladder
satisfying `NoPeriodicCondition` is constructed here, and none of the three questions is settled
here. They are answered negatively by P. Minc (Trans. Amer. Math. Soc. 348 (1996)), whose
construction uses building blocks taken from his 1992 paper, itself a modification of
D. P. Bellamy's 1980 tree-like continuum without the fixed-point property; those two papers could
not be obtained, and the construction is not formalized. Hernández-Gutiérrez and Hoehn
(arXiv:1608.08094) construct a fixed-point-free map of a tree-like continuum as an inverse limit of
finite trees; they treat fixed points only. Simple attempts to design a ladder satisfying
`NoPeriodicCondition` directly were not successful.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

/-! ### Surjectivity of induced maps -/

section Surjective

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable {f g : ∀ n, C(X (n + 1), X n)}

/-- For nonempty compact Hausdorff coordinate spaces with surjective bonding maps, a ladder of
surjective maps induces a surjective self-map of the limit. -/
theorem surjective_inducedMap [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Surjective (f n)) (hg : ∀ n, Surjective (g n))
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) :
    Surjective (inducedMap f g hc) := by
  intro y
  let S : ℕ → Set (Limit f) :=
    fun n ↦ {x | projection f n (inducedMap f g hc x) = projection f n y}
  have hanti : Antitone S := by
    refine antitone_nat_of_succ_le fun n x hx ↦ ?_
    change projection f n _ = projection f n y
    rw [← bonding_projection, ← bonding_projection f n y]
    exact congrArg (f n) hx
  have hclosed (n : ℕ) : IsClosed (S n) :=
    isClosed_eq ((projection f n).continuous.comp (inducedMap f g hc).continuous)
      continuous_const
  have hne (n : ℕ) : (S n).Nonempty := by
    obtain ⟨z, hz⟩ := hg n (projection f n y)
    obtain ⟨x, rfl⟩ := surjective_projection f hsurj (n + 1) z
    exact ⟨x, hz⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hanti.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  exact ⟨x, Subtype.ext (funext fun n ↦ mem_iInter.mp hx n)⟩

end Surjective

/-! ### Ladders of finite trees -/

/-- A ladder of finite trees: trees `G n` with two commuting families of vertex maps
`φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices or edges and surjective on vertices
and on edges, with an edge in some tree. -/
structure SimplicialLadder where
  /-- The vertex types. -/
  V : ℕ → Type
  /-- The vertex types are finite. -/
  [instFintype : ∀ n, Fintype (V n)]
  /-- The vertex types have decidable equality. -/
  [instDecEq : ∀ n, DecidableEq (V n)]
  /-- The trees. -/
  G : ∀ n, SimpleGraph (V n)
  /-- Each graph is a tree. -/
  isTree : ∀ n, (G n).IsTree
  /-- The bonding vertex maps. -/
  φ : ∀ n, V (n + 1) → V n
  /-- The ladder vertex maps. -/
  ψ : ∀ n, V (n + 1) → V n
  /-- The bonding maps send edges to vertices or edges. -/
  φ_adj : ∀ n a b, (G (n + 1)).Adj a b → φ n a = φ n b ∨ (G n).Adj (φ n a) (φ n b)
  /-- The ladder maps send edges to vertices or edges. -/
  ψ_adj : ∀ n a b, (G (n + 1)).Adj a b → ψ n a = ψ n b ∨ (G n).Adj (ψ n a) (ψ n b)
  /-- The bonding maps are surjective on vertices. -/
  φ_surj : ∀ n, Surjective (φ n)
  /-- Every edge is the image of an edge under the bonding map. -/
  φ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ φ n a = c ∧ φ n b = d
  /-- The ladder maps are surjective on vertices. -/
  ψ_surj : ∀ n, Surjective (ψ n)
  /-- Every edge is the image of an edge under the ladder map. -/
  ψ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ ψ n a = c ∧ ψ n b = d
  /-- The bonding maps and the ladder maps commute. -/
  comm : ∀ n x, φ n (ψ (n + 1) x) = ψ n (φ (n + 1) x)
  /-- Some tree has an edge. -/
  nontrivial : ∃ n a b, (G n).Adj a b

namespace SimplicialLadder

attribute [instance] instFintype instDecEq

variable (L : SimplicialLadder)

/-- The vertex types of a ladder are nonempty, since trees are connected. -/
instance instNonemptyV (n : ℕ) : Nonempty (L.V n) := (L.isTree n).connected.nonempty

/-- The realizations of the trees of a ladder are connected. -/
instance instConnectedSpace (n : ℕ) : ConnectedSpace (Realization (L.G n)) :=
  connectedSpace_realization (L.isTree n).connected

/-- The coordinate spaces: the geometric realizations of the trees. -/
abbrev X (n : ℕ) : Type := Realization (L.G n)

/-- The bonding maps: the simplicial maps of the `φ n`. -/
def bond (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.φ n) (L.φ_adj n)

/-- The ladder maps: the simplicial maps of the `ψ n`. -/
def rung (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.ψ n) (L.ψ_adj n)

/-- The inverse limit of the realizations of the trees under the bonding maps. -/
abbrev Limit : Type := SequentialInverseLimit.Limit L.bond

/-- The bonding maps of a ladder are surjective. -/
theorem surjective_bond (n : ℕ) : Surjective (L.bond n) :=
  simplicialMap_surjective (L.φ_surj n) (L.φ_edge n)

/-- The ladder maps of a ladder are surjective. -/
theorem surjective_rung (n : ℕ) : Surjective (L.rung n) :=
  simplicialMap_surjective (L.ψ_surj n) (L.ψ_edge n)

/-- The bonding maps and the ladder maps of the realizations commute. -/
theorem bond_rung (n : ℕ) (y : L.X (n + 2)) :
    L.bond n (L.rung (n + 1) y) = L.rung n (L.bond (n + 1) y) := by
  refine Subtype.ext ?_
  change pushforward (L.φ n) (pushforward (L.ψ (n + 1)) y) =
    pushforward (L.ψ n) (pushforward (L.φ (n + 1)) y)
  rw [pushforward_pushforward, pushforward_pushforward]
  congr 1
  funext x
  exact L.comm n x

/-- The self-map of the limit induced by the ladder maps. -/
def map : C(L.Limit, L.Limit) := inducedMap L.bond L.rung L.bond_rung

/-- The inverse limit of a ladder is a tree-like continuum. -/
theorem isTreeLikeContinuum_limit :
    OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum L.Limit := by
  obtain ⟨n, a, b, hab⟩ := L.nontrivial
  have : Nontrivial (L.X n) := nontrivial_realization hab
  exact treeLike_limit L.bond L.surjective_bond (fun n ↦ hasTreeCovers_realization (L.isTree n))
    (surjective_projection L.bond L.surjective_bond n).nontrivial

/-- The self-map of the limit induced by the ladder maps is surjective. -/
theorem surjective_map : Surjective L.map :=
  surjective_inducedMap L.surjective_bond L.surjective_rung L.bond_rung

/-- The combinatorial condition excluding periodic points: for every `k > 0` there is a level `n`
at which the `k`-fold composite vertex maps `V (n + k) → V n` of the bonding maps and of the
ladder maps agree at no vertex and exchange the endpoints of no edge. -/
def NoPeriodicCondition : Prop :=
  ∀ k, 0 < k → ∃ n, (∀ v, vIter L.φ k n v ≠ vIter L.ψ k n v) ∧
    ∀ a b, (L.G (n + k)).Adj a b →
      ¬ (vIter L.φ k n a = vIter L.ψ k n b ∧ vIter L.φ k n b = vIter L.ψ k n a)

/-- Under `NoPeriodicCondition`, the self-map of the limit induced by the ladder maps has no
periodic point. -/
theorem not_periodic_map (hL : L.NoPeriodicCondition) (k : ℕ) (hk : 0 < k) (x : L.Limit) :
    (⇑L.map)^[k] x ≠ x := by
  refine not_periodic_inducedMap L.bond_rung (fun k hk ↦ ?_) x k hk
  obtain ⟨n, hv, he⟩ := hL k hk
  refine ⟨n, fun y hy ↦ ?_⟩
  have hφ := iter_simplicialMap (G := L.G) (h := L.φ) L.φ_adj k n
  have hψ := iter_simplicialMap (G := L.G) (h := L.ψ) L.ψ_adj k n
  have hy' : simplicialMap (vIter L.φ k n) (vIter_adj L.φ_adj k n) y =
      simplicialMap (vIter L.ψ k n) (vIter_adj L.ψ_adj k n) y := by
    rw [← hφ, ← hψ]
    exact hy
  rcases (exists_simplicialMap_eq_iff _ _).mp ⟨y, hy'⟩ with ⟨v, hv'⟩ | ⟨a, b, hab, h1, h2⟩
  · exact hv v hv'
  · exact he a b hab ⟨h1, h2⟩

/-- A ladder of finite trees satisfying `NoPeriodicCondition` gives negative answers to the three
catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three (hL : L.NoPeriodicCondition) :
    ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  PeriodicPoint.not_all_three_of_surjective_ppf ⟨L.Limit, inferInstance, L.map,
    L.isTreeLikeContinuum_limit, L.map.continuous, L.surjective_map,
    fun k hk x ↦ L.not_periodic_map hL k hk x⟩

end SimplicialLadder

end TopologyByExample.TreeLike

end
end _Consolidated_032

-- Source: TbeOp2617.lean
section _Consolidated_033

/-!
# Regular countably compact spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2617 (Gutev, *Recent Progress in General Topology III*, Problem 3.10, regular
case) asks whether every regular `T₁` countably compact space with a continuous weak selection is
weakly orderable. A regular `T₁` space is Hausdorff, so this is a special case of TBE-OP-2616,
Motooka's theorem (K. Motooka, *Weak selections and countable compactness*, Topology Proc. 53
(2019), Thm 1.5; his Thm 1.6 even gives suborderability in the regular case).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2617

open TopologyByExample.OpenProblems

/-- TBE-OP-2617 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactRegularWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ _ h
  exact TbeOp2616.isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2617

end
end _Consolidated_033

-- Source: TbeOp4883.lean
section _Consolidated_034

/-!
# TBE-OP-4883: a first-countable $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact`: there is a
first-countable $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4883

open TopologyByExample.OpenProblems

/-- TBE-OP-4883 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
first-countable $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.t0Space (Y := ℚ),
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.firstCountableTopology (Y := ℚ),
    SmythRat.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4883

end
end _Consolidated_034
