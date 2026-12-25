/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.BranchSpace
import TopologyByExample.OpenProblems.Resolved.BranchFamily
import TopologyByExample.OpenProblems.Resolved.BranchRegular

/-!
# Cosmic covers without locally separable models under Martin's axiom

Under Martin's axiom for `ℵ₁` dense sets there is a sequential space `X` with a countable network,
regular and `T₁`, that has a point-star network of point-finite `cs*`-covers and is not a quotient
`s`-image of a locally separable metric space. In particular it is not a pseudo-sequence-covering
compact image of such a space. The members of the covers are cosmic, as subspaces of `X`.

The points of `X` are `ℵ₁` sequences in the Cantor set and their finite initial segments, and `X`
is regular by a `σ`-centred forcing argument. The covers consist of basic open sets of nodes, basic
open sets of branches, and the sets of all points that extend a given initial segment.

This gives one direction of Questions 4.8 and 4.10(1) in the survey of S. Lin and J. Zhang on
point-countable covers, for cosmic spaces that are regular by definition (the survey does not
require regularity): a negative answer is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CosmicCovers

open SpmAndArxivSurveys BranchSpace

variable {I : Type} {t : I → ℕ → ℕ → Bool}

/-! ### The covers -/

/-- The nodes close to a sequence. -/
private def nodeBox (t : I → ℕ → ℕ → Bool) (n : ℕ) (σ : ℕ → ℕ → Bool) : Set (Pt t) :=
  Pt.node '' {z | Agree n z.val σ}

/-- The branches close to a sequence. -/
private def branchBox (t : I → ℕ → ℕ → Bool) (n : ℕ) (σ : ℕ → ℕ → Bool) : Set (Pt t) :=
  Pt.br '' {c | Agree n c.val σ}

/-- The points with the same first `n` terms as a sequence. -/
private def cone (t : I → ℕ → ℕ → Bool) (n : ℕ) (σ : ℕ → ℕ → Bool) : Set (Pt t) :=
  {p | ∀ i < n, seq p i = σ i}

/-- The cover of level `n`. -/
private def cover (t : I → ℕ → ℕ → Bool) (n : ℕ) : Set (Set (Pt t)) :=
  range (fun y : Node t ↦ nodeBox t n y.val) ∪ range (fun b : Branch t ↦ branchBox t n b.val) ∪
    range fun b : Branch t ↦ cone t n b.val

private theorem Agree.trans_symm {n : ℕ} {x y z : ℕ → ℕ → Bool} (h : Agree n x z)
    (h' : Agree n y z) : Agree n x y := fun i hi j hj ↦ (h i hi j hj).trans (h' i hi j hj).symm

private theorem agree_congr {n : ℕ} {x y : ℕ → ℕ → Bool} (h : Agree n x y) :
    (Agree n · x) = (Agree n · y) :=
  funext fun _ ↦ propext ⟨fun h1 i hi j hj ↦ (h1 i hi j hj).trans (h i hi j hj),
    fun h1 i hi j hj ↦ (h1 i hi j hj).trans (h i hi j hj).symm⟩

private theorem pointFinite (n : ℕ) : IsPointFiniteFamily (cover t n) := by
  intro x
  refine (((finite_singleton (nodeBox t n (seq x))).insert (branchBox t n (seq x))).insert
    (cone t n (seq x))).subset ?_
  rintro _ ⟨(⟨y, rfl⟩ | ⟨b, rfl⟩) | ⟨b, rfl⟩, hx⟩
  · obtain ⟨z, hz, rfl⟩ := hx
    exact .inr (.inr (congrArg (fun P : (ℕ → ℕ → Bool) → Prop ↦
      Pt.node '' {z : Node t | P z.val}) (agree_congr hz).symm))
  · obtain ⟨c, hc, rfl⟩ := hx
    exact .inr (.inl (congrArg (fun P : (ℕ → ℕ → Bool) → Prop ↦
      Pt.br '' {c : Branch t | P c.val}) (agree_congr hc).symm))
  · refine .inl (Set.ext fun p ↦ forall₂_congr fun i hi ↦ ?_)
    rw [hx i hi]

private theorem exists_star {U : Set (Pt t)} (hU : IsOpen U) {x : Pt t} (hx : x ∈ U) :
    ∃ n, ∀ P ∈ cover t n, x ∈ P → P ⊆ U := by
  obtain ⟨h1, h2, h3⟩ := isOpen_pt.mp hU
  cases x with
  | node y =>
    obtain ⟨n, hn⟩ := exists_agree h1 (y := y) hx
    obtain ⟨k, hk⟩ := y.exists_length
    refine ⟨max n (k + 1), ?_⟩
    rintro _ ((⟨z, rfl⟩ | ⟨b, rfl⟩) | ⟨b, rfl⟩) hP
    · obtain ⟨w, hw, h⟩ := hP
      obtain rfl := node_injective h
      rintro _ ⟨w', hw', rfl⟩
      exact hn w' ((Agree.trans_symm hw' hw).mono (le_max_left _ _))
    · obtain ⟨c, _, h⟩ := hP
      cases h
    · exact (not_pre (b := b) hk (lt_max_of_lt_right (Nat.lt_succ_self k)) hP).elim
  | br b =>
    obtain ⟨n, hn⟩ := exists_agree h2 (y := b) hx
    obtain ⟨m, hm⟩ := h3 b hx
    refine ⟨max n m, ?_⟩
    rintro _ ((⟨z, rfl⟩ | ⟨c, rfl⟩) | ⟨c, rfl⟩) hP
    · obtain ⟨w, _, h⟩ := hP
      cases h
    · obtain ⟨d, hd, h⟩ := hP
      obtain rfl := Pt.br.inj h
      rintro _ ⟨d', hd', rfl⟩
      exact hn d' ((Agree.trans_symm hd' hd).mono (le_max_left _ _))
    · have hc (i : ℕ) (hi : i < max n m) : b.val i = c.val i := hP i hi
      rintro (z | d) hz
      · exact hm z fun i hi ↦ (hz i (lt_max_of_lt_right hi)).trans
          (hc i (lt_max_of_lt_right hi)).symm
      · refine hn d fun i hi j _ ↦ congrFun ?_ j
        exact (hz i (lt_max_of_lt_left hi)).trans (hc i (lt_max_of_lt_left hi)).symm

private theorem exists_frequent (n : ℕ) {s : ℕ → Pt t} {x : Pt t} (hs : Tendsto s atTop (𝓝 x)) :
    ∃ P ∈ cover t n, x ∈ P ∧ {j | s j ∈ P}.Infinite := by
  have hinf {P : Set (Pt t)} (h : ∃ᶠ j in atTop, s j ∈ P) : {j | s j ∈ P}.Infinite :=
    Nat.frequently_atTop_iff_infinite.mp h
  cases x with
  | node y =>
    refine ⟨_, .inl (.inl ⟨y, rfl⟩), ⟨y, fun _ _ _ _ ↦ rfl, rfl⟩, hinf ?_⟩
    have h1 : IsOpen (nodeBox t n y.val) := ?_
    · exact (hs.eventually (h1.mem_nhds ⟨y, fun _ _ _ _ ↦ rfl, rfl⟩)).frequently
    refine isOpen_pt.mpr ⟨?_, ?_, ?_⟩
    · rw [nodeBox, node_injective.preimage_image]
      exact (isClopen_agree n y.val).isOpen
    · convert isOpen_empty using 1
      refine eq_empty_of_forall_notMem fun b ↦ ?_
      rintro ⟨z, _, hz⟩
      cases hz
    · rintro b ⟨z, -, hz⟩
      cases hz
  | br b =>
    by_cases h : ∃ᶠ j in atTop, s j ∈ range Pt.node
    · refine ⟨_, .inr ⟨b, rfl⟩, fun _ _ ↦ rfl, ?_⟩
      obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop h
      choose w hw using hφs
      have h1 : Tendsto (fun j ↦ Pt.node (w j)) atTop (𝓝 (.br b)) := by
        simp only [hw]
        exact hs.comp hφ.tendsto_atTop
      obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_pre h1 n)
      refine ((Ici_infinite N).image hφ.injective.injOn).mono ?_
      rintro _ ⟨j, hj, rfl⟩
      change s (φ j) ∈ cone t n b.val
      rw [← hw]
      exact hN j hj
    · refine ⟨_, .inl (.inr ⟨b, rfl⟩), ⟨b, fun _ _ _ _ ↦ rfl, rfl⟩, hinf (Eventually.frequently ?_)⟩
      have h1 : IsOpen (range Pt.node ∪ branchBox t n b.val) := by
        refine isOpen_pt.mpr ⟨?_, ?_, fun c _ ↦ ⟨0, fun z _ ↦ .inl ⟨z, rfl⟩⟩⟩
        · convert isOpen_univ using 1
          exact eq_univ_of_forall fun z ↦ .inl ⟨z, rfl⟩
        · convert (isClopen_agree (p := fun b ↦ ∃ d, b = branch t d) n b.val).isOpen using 1
          ext c
          constructor
          · rintro (⟨z, hz⟩ | ⟨d, hd, h⟩)
            · cases hz
            · obtain rfl := Pt.br.inj h
              exact hd
          · exact fun hc ↦ .inr ⟨c, hc, rfl⟩
      filter_upwards [not_frequently.mp h, hs.eventually (h1.mem_nhds
        (.inr ⟨b, fun _ _ _ _ ↦ rfl, rfl⟩))] with j hj hj'
      exact hj'.resolve_left hj

/-! ### The subspaces are cosmic -/

private theorem isCosmicSpace [RegularSpace (Pt t)] (P : Set (Pt t)) : IsCosmicSpace P := by
  have hsc (p : (ℕ → ℕ → Bool) → Prop) : SecondCountableTopology (Subtype p) :=
    TopologicalSpace.Subtype.secondCountableTopology {x | p x}
  let 𝒩 : Set (Set (Pt t)) := image Pt.node '' countableBasis (Node t) ∪
    image Pt.br '' countableBasis (Branch t)
  have h𝒩 {U : Set (Pt t)} (hU : IsOpen U) {x : Pt t} (hx : x ∈ U) :
      ∃ W ∈ 𝒩, x ∈ W ∧ W ⊆ U := by
    cases x with
    | node y =>
      obtain ⟨B, hB, h1, h2⟩ := (isBasis_countableBasis (Node t)).exists_subset_of_mem_open
        (show y ∈ Pt.node ⁻¹' U from hx) (hU.preimage continuous_node)
      exact ⟨_, .inl ⟨B, hB, rfl⟩, ⟨y, h1, rfl⟩, image_subset_iff.mpr h2⟩
    | br b =>
      obtain ⟨B, hB, h1, h2⟩ := (isBasis_countableBasis (Branch t)).exists_subset_of_mem_open
        (show b ∈ Pt.br ⁻¹' U from hx) (hU.preimage continuous_br)
      exact ⟨_, .inr ⟨B, hB, rfl⟩, ⟨b, h1, rfl⟩, image_subset_iff.mpr h2⟩
  refine ⟨inferInstance, inferInstance, preimage Subtype.val '' 𝒩,
    (((countable_countableBasis _).image _).union ((countable_countableBasis _).image _)).image _,
    fun U hU x hx ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨W, hW, hxW, hWV⟩ := h𝒩 hV hx
  exact ⟨_, ⟨W, hW, rfl⟩, hxW, preimage_mono hWV⟩

/-! ### The results -/

/-- Under Martin's axiom for `ℵ₁` dense sets some space of nodes and branches is regular and is
not a quotient `s`-image of a locally separable metric space. -/
private theorem exists_space (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ∃ (I : Type) (t : I → ℕ → ℕ → Bool), RegularSpace (Pt t) ∧
      ∀ (M : Type) (_ : MetricSpace M) (f : M → Pt t), IsLocallySeparable M →
        ¬ IsQuotientSMap f := by
  obtain ⟨I, t, hI, ht⟩ := BranchFamily.exists_family
  exact ⟨I, t, regularSpace hMA hI.le, fun M _ f hM hf ↦ not_quotient ht hM hf⟩

/-- **TBE-OP-4135 under Martin's axiom for `ℵ₁` dense sets.** A sequential space with a
point-countable `cs*`-network of cosmic subspaces need not be a quotient `s`-image of a locally
separable metric space. -/
public theorem op4135_of_ma (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ LinZhangSeqPointCountableCsStarCosmicIsQuotientSLocSep := fun h ↦ by
  obtain ⟨I, t, _, hno⟩ := exists_space hMA
  refine absurd (h (Pt t) ⟨⋃ n, cover t n, fun x ↦ ?_, fun s x U hs hU hx ↦ ?_,
    fun P _ ↦ isCosmicSpace P⟩) fun ⟨M, _, f, hM, hf⟩ ↦ hno M _ f hM hf
  · refine (countable_iUnion fun n ↦ (pointFinite n x).countable).mono ?_
    rintro P ⟨hP, hxP⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hP
    exact mem_iUnion.mpr ⟨n, hn, hxP⟩
  · obtain ⟨n, hn⟩ := exists_star hU hx
    obtain ⟨P, hP, hxP, hinf⟩ := exists_frequent n hs
    exact ⟨P, mem_iUnion.mpr ⟨n, hP⟩, hxP, hn P hP hxP, hinf⟩

/-- Pseudo-sequence-covering maps with compact fibres on metric spaces are quotient `s`-maps if
the range is Hausdorff and sequential. -/
private theorem isQuotientSMap {M X : Type} [MetricSpace M] [TopologicalSpace X] [T2Space X]
    [SequentialSpace X] {f : M → X} (hf : IsPseudoSequenceCoveringMap f)
    (hc : IsCompactFiberMap f) : IsQuotientSMap f := by
  refine ⟨isQuotientMap_iff_isClosed.mpr ⟨hf.2.1, fun A ↦ ⟨fun h ↦ h.preimage hf.1, fun h ↦ ?_⟩⟩,
    fun y ↦ (hc y).isSeparable.separableSpace⟩
  refine IsSeqClosed.isClosed fun s x hs hx ↦ ?_
  obtain ⟨K, hK, hKs⟩ := hf.2.2 s x hx
  have h1 : IsClosed (f '' (K ∩ f ⁻¹' A)) := ((hK.inter_right h).image hf.1).isClosed
  obtain ⟨z, ⟨-, hz⟩, rfl⟩ := h1.mem_of_tendsto hx (Eventually.of_forall fun n ↦ by
    obtain ⟨z, hz, hzs⟩ := hKs.ge (.inl (mem_range_self n))
    exact ⟨z, ⟨hz, by rw [mem_preimage, hzs]; exact hs n⟩, hzs⟩)
  exact hz

/-- **TBE-OP-4556 under Martin's axiom for `ℵ₁` dense sets.** A space with a point-star network of
point-finite `cs*`-covers by cosmic subspaces need not be a pseudo-sequence-covering compact image
of a locally separable metric space. -/
public theorem op4556_of_ma (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ LinZhangPointStarPointFiniteCsStarCosmicCompactImage := fun h ↦ by
  obtain ⟨I, t, _, hno⟩ := exists_space hMA
  have hcov (n : ℕ) (x : Pt t) : ∃ P ∈ cover t n, x ∈ P := by
    obtain ⟨P, hP, hx, -⟩ := exists_frequent n (tendsto_const_nhds (x := x) (f := atTop))
    exact ⟨P, hP, hx⟩
  have hcov' (n : ℕ) : ⋃₀ cover t n = univ := eq_univ_of_forall fun x ↦ hcov n x
  refine absurd (h (Pt t) ⟨cover t, ⟨hcov', fun x U hU hx ↦ ?_⟩, fun n ↦
    ⟨pointFinite n, ⟨hcov' n, fun s x hs ↦ ?_⟩, fun P _ ↦ isCosmicSpace P⟩⟩)
      fun ⟨M, _, f, hM, hf, hfc⟩ ↦ hno M _ f hM (isQuotientSMap hf hfc)
  · obtain ⟨n, hn⟩ := exists_star hU hx
    refine ⟨n, ?_⟩
    rintro y ⟨P, ⟨hP, hxP⟩, hy⟩
    exact hn P hP hxP hy
  · obtain ⟨P, hP, -, hinf⟩ := exists_frequent n hs
    exact ⟨P, hP, hinf⟩

end TopologyByExample.OpenProblems.Resolved.CosmicCovers
