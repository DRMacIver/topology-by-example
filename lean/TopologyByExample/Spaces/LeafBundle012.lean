/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.ReverseNatExtensionBernstein
public import TopologyByExample.Spaces.ReverseNatExtensionCantor
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.SparseTwin040
public import TopologyByExample.Spaces.SparseTwin056
import all TopologyByExample.Spaces.SparseTwin056
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.BranchMarking
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts

/-!
# `TopologyByExample.Spaces.LeafBundle012`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BranchVectors
section _Consolidated_001

/-!
# Branch indicators with uniform convergence on selected branches

A real vector topology need not be cozero complemented. The topology
controls a branch indicator uniformly along a family of aleph one branches
of the binary tree. The marking lemma removes the need for Martin's axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.BranchVectors

/-- Branches of the binary tree. -/
abbrev Branch := ℕ → Bool

/-- There are aleph one marked branches. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).out

instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff, show #Index = ℵ₁ from mk_out _]
  exact aleph0_lt_aleph_one

/-- Markings chosen for the simultaneous local constancy property. -/
def label : Index ↪ Branch := BranchMarking.label

section Category

variable {P : Type} [TopologicalSpace P] [SecondCountableTopology P]

/-- Under Martin's axiom at aleph one, aleph one dense open subsets of a
nonempty compact second countable Hausdorff space have a common point. -/
theorem meet_dense [T2Space P] [CompactSpace P] [Nonempty P]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (G : Index → Set P)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) : ∃ x, ∀ i, x ∈ G i := by
  let Q := {s : Set P // IsOpen s ∧ s.Nonempty}
  let W (q : Qᵒᵈ) : Set P := (OrderDual.ofDual q).val
  have op (q) : IsOpen (W q) := (OrderDual.ofDual q).property.1
  have ne (q) : (W q).Nonempty := (OrderDual.ofDual q).property.2
  have : Nonempty Qᵒᵈ := ⟨OrderDual.toDual ⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have ccc : SetTheory.CCC Qᵒᵈ := by
    intro A hA
    have dis : A.PairwiseDisjoint W := by
      intro a ha b hb hn
      refine disjoint_left.mpr fun x hx hy ↦ hA a ha b hb hn ?_
      exact ⟨OrderDual.toDual ⟨W a ∩ W b, (op a).inter (op b), x, hx, hy⟩,
        inter_subset_left, inter_subset_right⟩
    exact dis.countable_of_isOpen (fun i _ ↦ op i) (fun i _ ↦ ne i)
  let D (i : Index) := {q | closure (W q) ⊆ G i}
  have co (i) : IsCofinal (D i) := by
    intro q
    obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (hd i) _ (op q) (ne q)
    obtain ⟨V, hv, hxv, hs⟩ := normal_exists_closure_subset
      isClosed_singleton ((op q).inter (ho i)) (singleton_subset_iff.mpr ⟨hx, hx'⟩)
    exact ⟨OrderDual.toDual ⟨V, hv, x, hxv rfl⟩, hs.trans inter_subset_right,
      subset_closure.trans (hs.trans inter_subset_left)⟩
  obtain ⟨H, ⟨hne, hdir, _⟩, hmeet⟩ :=
    (SetTheory.martinsAxiomKappa_iff_cofinal _).mp hMA _ ccc (range D)
      (forall_mem_range.mpr co) (mk_range_le.trans (mk_out _).le)
  have : Nonempty H := hne.to_subtype
  have hdir' : Directed (· ⊇ ·) (fun q : H ↦ closure (W q.val)) := by
    intro a b
    obtain ⟨c, hc, ha, hb⟩ := hdir a.val a.property b.val b.property
    exact ⟨⟨c, hc⟩, closure_mono ha, closure_mono hb⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hdir' (fun q ↦ (ne q.val).mono subset_closure) (fun _ ↦ isClosed_closure.isCompact)
    (fun _ ↦ isClosed_closure)
  refine ⟨x, fun i ↦ ?_⟩
  obtain ⟨q, hq, hqi⟩ := hmeet _ (mem_range_self i)
  exact hqi (mem_iInter.mp hx ⟨q, hq⟩)

private theorem core (S : Set P) (hs : ¬S.Countable) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧
      ∀ V : Set P, IsOpen V → (V ∩ K).Nonempty → ¬(V ∩ S ∩ K).Countable := by
  let J := {V : Set P // IsOpen V ∧ (V ∩ S).Countable}
  let U := ⋃ j : J, j.val
  have ho : IsOpen U := isOpen_iUnion fun j ↦ j.property.1
  obtain ⟨a, ha, hcov⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    (fun j : J ↦ j.val) (fun j ↦ j.property.1) (Subset.refl U)
  have hc : (U ∩ S).Countable := by
    refine (ha.biUnion (fun j _ ↦ j.property.2)).mono fun x hx ↦ ?_
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx.1)
    exact mem_iUnion₂.mpr ⟨j, hj, hxj, hx.2⟩
  refine ⟨Uᶜ, ho.isClosed_compl, ?_, ?_⟩
  · by_contra h
    have hsub : S ⊆ U ∩ S := fun x hx ↦ ⟨Classical.byContradiction fun hn ↦ h ⟨x, hn⟩, hx⟩
    exact hs (hc.mono hsub)
  · rintro V hv ⟨x, hx, hx'⟩ hh
    have ci : (V ∩ S).Countable := by
      apply (hh.union hc).mono
      intro y hy
      exact (em (y ∈ U)).elim (fun h ↦ Or.inr ⟨h, hy.2⟩) fun h ↦ Or.inl ⟨hy, h⟩
    exact hx' (mem_iUnion.mpr ⟨⟨V, hv, ci⟩, hx⟩)

private theorem generic [T2Space P] [CompactSpace P] (label : Index ↪ Branch)
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁ ∨ label = BranchMarking.label)
    (S : Set P) (hs : ¬S.Countable)
    (t : P → Branch) (ht : Continuous t) (hit : InjOn t S)
    {m : ℕ} (b : Fin m → P → Branch) (hb : ∀ i, Continuous (b i)) :
    ∃ K : Set P, ∃ p : K, p ∈ closure (Subtype.val ⁻¹' S : Set K) ∧
      t p.val ∉ range label ∧ ∀ i, b i p.val ∈ range label →
        ∀ᶠ q : K in 𝓝 p, b i q.val = b i p.val := by
  obtain ⟨K, hk, hne, hK⟩ := core S hs
  have : Nonempty K := hne.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have hd (V : Set K) (hv : IsOpen V) (hne : V.Nonempty) :
      ¬(V ∩ (Subtype.val ⁻¹' S)).Countable := by
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨x, hx⟩ := hne
    intro hc
    refine hK W hw ⟨x.val, hx, x.property⟩ ((hc.image Subtype.val).mono ?_)
    rintro y ⟨⟨hy, hy'⟩, hyk⟩
    exact ⟨⟨y, hyk⟩, ⟨hy, hy'⟩, rfl⟩
  let F (a : Index) (i : Fin m) := {x : K | b i x.val = label a}
  let G (a : Index) (i : Fin m) := (F a i)ᶜ ∪ interior (F a i)
  have go (a i) : IsOpen (G a i) :=
    (isClosed_eq ((hb i).comp continuous_subtypeVal) continuous_const).isOpen_compl.union
      isOpen_interior
  have gd (a i) : Dense (G a i) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_cases h : V ⊆ F a i
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, Or.inr (interior_maximal h hv hx)⟩
    obtain ⟨x, hx, h'⟩ := not_subset.mp h
    exact ⟨x, hx, Or.inl h'⟩
  let T (a : Index) := {x : K | t x.val ≠ label a}
  have to' (a) : IsOpen (T a) :=
    (isClosed_eq (ht.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have td (a) : Dense (T a) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_contra hn
    apply hd V hv hne
    have hx (x : K) (h : x ∈ V) : t x.val = label a :=
      Classical.byContradiction fun he ↦ hn ⟨x, h, he⟩
    exact Set.Subsingleton.countable fun x hi y hj ↦ Subtype.ext
      (hit hi.2 hj.2 ((hx x hi.1).trans (hx y hj.1).symm))
  have hex : ∃ p : K, ∀ a, p ∈ T a ∩ ⋂ i, G a i := by
    rcases hMA with hMA | hl
    · refine meet_dense hMA _ (fun a ↦ (to' a).inter (isOpen_iInter_of_finite (go a))) ?_
      intro a
      apply dense_iff_inter_open.mpr
      intro V hv hne
      obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (td a) V hv hne
      obtain ⟨y, h1, h2⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen (go a) (gd a))
        _ (hv.inter (to' a)) ⟨x, hx, hx'⟩
      exact ⟨y, h1.1, h1.2, h2⟩
    · let v (n : ℕ) : K → Branch :=
        if h : n < m then b ⟨n, h⟩ ∘ Subtype.val else t ∘ Subtype.val
      have cv (n) : Continuous (v n) := by
        unfold v
        split
        · exact (hb _).comp continuous_subtypeVal
        · exact ht.comp continuous_subtypeVal
      obtain ⟨p, hp⟩ := BranchMarking.exists_good v cv
      refine ⟨p, fun a ↦ ⟨?_, mem_iInter.mpr fun i ↦ ?_⟩⟩
      · intro ht'
        have he : v m p = BranchMarking.label a := by simpa [v, ← hl] using ht'
        obtain ⟨q, hq, hqa⟩ := mem_closure_iff_nhds.mp (td a p) _ (hp m ⟨a, he.symm⟩)
        apply hqa
        simpa [v, ← hl] using (show v m q = v m p from hq).trans he
      · by_cases he : b i p.val = label a
        · right
          have hv : v i.val p = BranchMarking.label a := by simpa [v, ← hl] using he
          apply mem_interior_iff_mem_nhds.mpr
          filter_upwards [hp i.val ⟨a, hv.symm⟩] with q hq
          change b i q.val = label a
          simpa [v, ← hl] using hq.trans hv
        · exact Or.inl he
  obtain ⟨p, hp⟩ := hex
  refine ⟨K, p, mem_closure_iff.mpr (fun V hv hx ↦ ?_), ?_, ?_⟩
  · exact ne_empty_iff_nonempty.mp fun he ↦ hd V hv ⟨p, hx⟩ (he.symm ▸ countable_empty)
  · rintro ⟨a, he⟩
    exact (hp a).1 he.symm
  · rintro i ⟨a, he⟩
    have h : p ∈ interior (F a i) := (mem_iInter.mp (hp a).2 i).resolve_left
      (fun hn ↦ hn he.symm)
    exact (eventually_mem_set.mpr (mem_interior_iff_mem_nhds.mp h)).mono fun q hq ↦
      Eq.trans hq he

end Category

/-- Finite binary strings indexed by length. -/
abbrev Node := Σ n : ℕ, Fin n → Bool

/-- A branch restricted to its first n bits. -/
def pref (t : Branch) (n : ℕ) : Fin n → Bool := fun i ↦ t i.val

private theorem pref_eq {t s : Branch} {n : ℕ} :
    pref t n = pref s n ↔ ∀ i < n, t i = s i := by
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h _ i.isLt⟩

private theorem pref_cont (n : ℕ) : Continuous (fun t ↦ pref t n) :=
  continuous_pi fun i ↦ continuous_apply i.val

/-- The value of a branch indicator at a node. -/
def mass (t : Branch) (q : Node) : ℝ := if pref t q.1 = q.2 then 1 else 0

private theorem mass_cont (q : Node) : Continuous (fun t ↦ mass t q) := by
  have h : Continuous (fun u : Fin q.1 → Bool ↦ if u = q.2 then (1 : ℝ) else 0) :=
    continuous_of_discreteTopology
  exact h.comp (pref_cont q.1)

/-- The indicator read on another branch, as a bounded sequence. -/
def along (t a : Branch) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound
    ⟨fun n ↦ mass t ⟨n, pref a n⟩, continuous_of_discreteTopology⟩ 1 (by
      intro n m
      simp only [Real.dist_eq, ContinuousMap.coe_mk, mass]
      split_ifs <;> norm_num)

private theorem along_cont (t a : Branch) (hne : t ≠ a) :
    ContinuousAt (fun s ↦ along s a) t := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have he : ∀ᶠ s in 𝓝 t, pref s (i + 1) = pref t (i + 1) :=
    (pref_cont _).continuousAt.eventually ((isOpen_discrete {_}).eventually_mem rfl)
  have he' : ∀ᶠ s in 𝓝 t, along s a = along t a := by
    filter_upwards [he] with s hs
    ext n
    change mass s ⟨n, pref a n⟩ = mass t ⟨n, pref a n⟩
    have h : pref s n = pref a n ↔ pref t n = pref a n := by
      by_cases hn : n ≤ i + 1
      · rw [show pref s n = pref t n from
          pref_eq.mpr fun k hk ↦ pref_eq.mp hs k (hk.trans_le hn)]
      have hlt : i < n := by omega
      exact iff_of_false
        (fun h ↦ hi ((pref_eq.mp hs i (Nat.lt_succ_self i)).symm.trans (pref_eq.mp h i hlt)))
        (fun h ↦ hi (pref_eq.mp h i hlt))
    simp only [mass, h]
  exact tendsto_const_nhds.congr' (he'.mono fun _ h ↦ h.symm)

/-- One product coordinate for each node and one bounded sequence for each marked branch. -/
abbrev Ambient := (Node → ℝ) × (Index → ℕ →ᵇ ℝ)

/-- The indicator of a single branch together with its traces. -/
def atom (t : Branch) : Ambient := (mass t, fun i ↦ along t (label i))

/-- The span of branch indicators in the product space. -/
abbrev Space := ↥(Submodule.span ℝ (range atom))

/-- The individual branch indicator in the span. -/
def e (t : Branch) : Space := ⟨atom t, Submodule.subset_span (mem_range_self _)⟩

/-- The topology is induced from a product of real topological vector spaces. -/
theorem tvs : RealVectorTopologySpace Space := vectorTopology

instance : Nontrivial Space :=
  ⟨e (fun _ ↦ true), 0, fun h ↦ by
    have he := congrArg (fun x : Space ↦ x.val.1 ⟨0, pref (fun _ ↦ true) 0⟩) h
    change mass (fun _ ↦ true) ⟨0, pref (fun _ ↦ true) 0⟩ = 0 at he
    simp only [mass, ↓reduceIte, one_ne_zero] at he⟩

private theorem e_cont {t : Branch} (ht : t ∉ range label) : ContinuousAt e t := by
  apply tendsto_subtype_rng.mpr
  exact (continuous_pi mass_cont).continuousAt.prodMk_nhds
    (continuousAt_pi.mpr fun i ↦ along_cont _ _ (fun h ↦ ht ⟨i, h.symm⟩))

/-- Read the mass assigned to the length n prefix of a branch. -/
def read (x : Space) (t : Branch) (n : ℕ) := x.val.1 ⟨n, pref t n⟩

private theorem cont_read (n : ℕ) :
    Continuous (fun p : Space × Branch ↦ read p.1 p.2 n) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have he : ∀ᶠ z : Space × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
    ((pref_cont _).comp continuous_snd).continuousAt.eventually
      ((isOpen_discrete {_}).eventually_mem rfl)
  have h : Continuous (fun z : Space × Branch ↦ read z.1 p.2 n) :=
    (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst).fst
  exact (h.tendsto p).congr' (he.mono fun z hz ↦ by simp only [read, hz])

private theorem trace (x : Space) (i : Index) (n : ℕ) : x.val.2 i n = read x (label i) n := by
  obtain ⟨x, hx⟩ := x
  change x.2 i n = x.1 ⟨n, pref (label i) n⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨t, rfl⟩ := h; rfl
  | zero => rfl
  | add x y _ _ hx hy => exact congrArg₂ (· + ·) hx hy
  | smul a x _ hx => exact congrArg (a * ·) hx

private theorem child {t u s : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    mass s ⟨n, pref t n⟩ =
      mass s ⟨n + 1, pref t (n + 1)⟩ + mass s ⟨n + 1, pref u (n + 1)⟩ := by
  have step (a : Branch) : pref s (n + 1) = pref a (n + 1) ↔ pref s n = pref a n ∧ s n = a n := by
    simp only [pref_eq, Nat.lt_succ_iff]
    exact ⟨fun h ↦ ⟨fun i hi ↦ h i hi.le, h n le_rfl⟩,
      fun h i hi ↦ hi.eq_or_lt.elim (fun he ↦ he.symm ▸ h.2) (fun he ↦ h.1 i he)⟩
  simp only [mass, step, ← hp]
  have h : s n = t n ∨ s n = u n := by
    cases hs : s n <;> cases ht : t n <;> cases hu : u n <;> simp_all
  rcases h with h | h
  · simp only [h, and_true, hn, and_false, ↓reduceIte, add_zero]
  · simp only [h, hn.symm, and_false, ↓reduceIte, and_true, zero_add]

private theorem split_mass (x : Space) {t u : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    read x t n = read x t (n + 1) + read x u (n + 1) := by
  obtain ⟨x, hx⟩ := x
  change x.1 ⟨n, pref t n⟩ = x.1 ⟨n + 1, pref t (n + 1)⟩ + x.1 ⟨n + 1, pref u (n + 1)⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, rfl⟩ := h; exact child hp hn
  | zero => exact (zero_add _).symm
  | add x y _ _ hx hy => exact (congrArg₂ (· + ·) hx hy).trans (add_add_add_comm _ _ _ _)
  | smul a x _ hx => exact (congrArg (a * ·) hx).trans (mul_add _ _ _)

private def Good (x : Space) (t : Branch) : Prop :=
  ∀ n, read x t n ∈ Icc (11 / 8 : ℝ) (13 / 8)

private def obstacle : Set Space := {x | ∃ t, ∀ n, 1 ≤ read x t n}ᶜ

private theorem cozero : IsCozero obstacle := by
  let F : Set ((Node → ℝ) × Branch) := {p | ∀ n, 1 ≤ p.1 ⟨n, pref p.2 n⟩}
  have hf : IsClosed F := by
    unfold F
    rw [ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_le continuous_const ?_
    apply continuous_iff_continuousAt.mpr
    intro p
    have he : ∀ᶠ z : (Node → ℝ) × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
      ((pref_cont _).comp continuous_snd).continuousAt.eventually
        ((isOpen_discrete {_}).eventually_mem rfl)
    exact (((continuous_apply ⟨n, pref p.2 n⟩).comp continuous_fst).tendsto p).congr'
      (he.mono fun z hz ↦ by simp only [Function.comp_apply, hz])
  have hz := isZeroSet_of_closed_perfectlyNormal (isClosedMap_fst_of_compactSpace _ hf)
  unfold IsCozero obstacle
  rw [compl_compl]
  convert hz.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ Submodule.span ℝ (range atom))).fst
    using 1
  ext x
  exact ⟨fun ⟨t, ht⟩ ↦ ⟨(x.val.1, t), ht, rfl⟩,
    by rintro ⟨⟨y, t⟩, h, he⟩; change y = x.val.1 at he; subst y; exact ⟨t, h⟩⟩

private theorem chosen {V : Set Space} (hd : Dense (obstacle ∪ V)) (a : Index) :
    ∃ x ∈ V, Good x (label a) := by
  let y := (3 / 2 : ℝ) • e (label a)
  let f (x : Space) := x.val.2 a
  have hf : Continuous f := (continuous_apply a).comp continuous_subtypeVal.snd
  let W := f ⁻¹' Metric.ball (f y) (1 / 8)
  have hw : IsOpen W := Metric.isOpen_ball.preimage hf
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp hd W hw ⟨y, Metric.mem_ball_self (by norm_num)⟩
  have hg : Good x (label a) := by
    intro n
    have h := (BoundedContinuousFunction.dist_coe_le_dist n).trans_lt
      (show dist (f x) (f y) < 1 / 8 from hx)
    have he : f y n = 3 / 2 := by
      change (3 / 2 : ℝ) * mass (label a) ⟨n, pref (label a) n⟩ = _
      simp only [mass, ↓reduceIte, mul_one]
    rw [he, Real.dist_eq, abs_lt] at h
    rw [← trace]
    change f x n ∈ Icc (11 / 8 : ℝ) (13 / 8)
    constructor <;> linarith [h.1, h.2]
  refine ⟨x, hx'.resolve_left (fun hn ↦ hn ⟨label a, fun n ↦ ?_⟩), hg⟩
  exact le_trans (by norm_num) (hg n).1

private def flipBit (t : Branch) (n : ℕ) : Branch := Function.update t n (!t n)

private theorem flip_ne (t : Branch) (n : ℕ) :
    pref (flipBit t n) (n + 1) ≠ pref t (n + 1) := by
  intro h
  have he := pref_eq.mp h n (Nat.lt_succ_self n)
  simp only [flipBit, Function.update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self] at he

private def shift (x : Space) (t : Branch) (n : ℕ) :=
  x + (2 / 3 : ℝ) • (e (flipBit t n) - e t)

private theorem shift_read (x : Space) (t s : Branch) (n k : ℕ) :
    read (shift x t n) s k = read x s k +
      2 / 3 * (mass (flipBit t n) ⟨k, pref s k⟩ - mass t ⟨k, pref s k⟩) := rfl

private theorem shift_mem {x : Space} {t : Branch} (hg : Good x t) (n : ℕ) :
    shift x t n ∈ obstacle := by
  rintro ⟨u, hu⟩
  by_cases h : ∃ j ≤ n, t j ≠ u j
  · let i := Nat.find h
    obtain ⟨hi, hne⟩ : i ≤ n ∧ t i ≠ u i := Nat.find_spec h
    have hp : pref t i = pref u i := pref_eq.mpr fun j hj ↦
      Classical.byContradiction fun hn ↦ Nat.find_min h hj ⟨hj.le.trans hi, hn⟩
    have he := split_mass x hp hne
    have hu' := hu (i + 1)
    rw [shift_read] at hu'
    have hb : read x u (i + 1) ≤ 1 / 4 := by
      linarith [(hg i).2, (hg (i + 1)).1]
    have hm : mass (flipBit t n) ⟨i + 1, pref u (i + 1)⟩ ≤ 1 := by
      unfold mass; split <;> norm_num
    have hp' : 0 ≤ mass t ⟨i + 1, pref u (i + 1)⟩ := by
      unfold mass; split <;> norm_num
    linarith
  · have hp : pref t (n + 1) = pref u (n + 1) := by
      push Not at h
      exact pref_eq.mpr fun i hi ↦ h i (Nat.le_of_lt_succ hi)
    have hu' := hu (n + 1)
    rw [shift_read, show read x u (n + 1) = read x t (n + 1) by simp only [read, hp]] at hu'
    simp only [mass, ← hp, ite_eq_right (flip_ne t n), ite_true] at hu'
    linarith [(hg (n + 1)).2]

private theorem contAdd (E : Type) [TopologicalSpace E] [AddCommGroup E] [IsTopologicalAddGroup E] :
    ContinuousAdd E := inferInstance

local instance : ContinuousAdd Space := contAdd Space

private theorem shift_limit {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] {f : ℕ → E} {y : E}
    (x : E) (h : Tendsto f atTop (𝓝 y)) :
    Tendsto (fun n ↦ x + (2 / 3 : ℝ) • (f n - y)) atTop (𝓝 x) := by
  simpa only [sub_self, smul_zero, add_zero] using
    (tendsto_const_nhds (x := x)).add
      ((tendsto_const_nhds (x := (2 / 3 : ℝ))).smul (h.sub (tendsto_const_nhds (x := y))))

private theorem unmarked {x : Space} {t : Branch} (ht : t ∉ range label) (hg : Good x t) :
    x ∈ closure obstacle := by
  have hf : Tendsto (flipBit t) atTop (𝓝 t) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  have hh : Tendsto (shift x t) atTop (𝓝 x) :=
    shift_limit x ((e_cont ht).tendsto.comp hf)
  exact mem_closure_of_tendsto hh (Eventually.of_forall (shift_mem hg))

private theorem represent (x : Space) :
    ∃ m : ℕ, ∃ c : Fin m → ℝ, ∃ b : Fin m → Branch, ∑ i, c i • e (b i) = x := by
  classical
  obtain ⟨z, hz, he⟩ := Submodule.mem_span_set.mp x.property
  let f := Fintype.equivFin ↥z.support
  choose b hb using fun y : z.support ↦ (show ∃ t, atom t = y.val from hz y.property)
  refine ⟨_, fun i ↦ z (f.symm i).val, fun i ↦ b (f.symm i), Subtype.ext ?_⟩
  rw [Submodule.coe_sum]
  simp only [Submodule.coe_smul_of_tower, e, hb]
  exact (f.symm.sum_comp (fun y ↦ z y.val • y.val)).trans
    ((Finset.sum_finset_coe _ z.support).trans he)

private abbrev Params (m M : ℕ) := Branch × (Fin m → Icc (-(M : ℝ)) (M : ℝ)) × (Fin m → Branch)

private def eval {m M : ℕ} (p : Params m M) : Space :=
  ∑ i, (p.2.1 i).val • e (p.2.2 i)

private theorem param (t : Branch) (x : Space) :
    ∃ k : ℕ × ℕ, ∃ p : Params k.1 k.2, p.1 = t ∧ eval p = x := by
  obtain ⟨m, c, b, hc⟩ := represent x
  obtain ⟨M, hM⟩ := exists_nat_gt (∑ i, |c i|)
  have hb (i : Fin m) : c i ∈ Icc (-(M : ℝ)) (M : ℝ) :=
    abs_le.mp ((Finset.single_le_sum (fun j _ ↦ abs_nonneg (c j))
      (Finset.mem_univ i)).trans hM.le)
  exact ⟨(m, M), (t, (fun i ↦ ⟨_, hb i⟩), b), rfl, hc⟩

private theorem parameters (hMA : SetTheory.MartinsAxiomKappa ℵ₁ ∨ label = BranchMarking.label)
    {m M : ℕ} {S : Set (Params m M)} (hs : ¬S.Countable) (hit : InjOn Prod.fst S)
    {F : Set Space} (hf : IsClosed F) (h : ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1) :
    (F ∩ closure obstacle).Nonempty := by
  let b (i : Fin m) (p : Params m M) := p.2.2 i
  have hb (i) : Continuous (b i) := (continuous_apply i).comp continuous_snd.snd
  obtain ⟨K, p, hp, ht, hloc⟩ :=
    generic label hMA S hs Prod.fst continuous_fst hit b hb
  have he : ContinuousAt (fun q : K ↦ eval q.val) p := by
    refine tendsto_finsetSum _ (f := fun i (q : K) ↦
      (q.val.2.1 i).val • e (b i q.val)) (a := fun i ↦ (p.val.2.1 i).val • e (b i p.val))
      (fun i _ ↦ ?_)
    have hc : Continuous (fun q : K ↦ (q.val.2.1 i).val) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal.snd.fst)
    refine (hc.tendsto _).smul ?_
    by_cases ha : b i p.val ∈ range label
    · exact tendsto_const_nhds.congr' ((hloc i ha).mono fun q hq ↦ congrArg e hq.symm)
    exact (e_cont ha).tendsto.comp (((hb i).comp continuous_subtypeVal).tendsto p)
  refine ⟨eval p.val, hf.closure_subset (he.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).1)), unmarked ht ?_⟩
  intro n
  have hread : ContinuousAt (fun q : K ↦ read (eval q.val) q.val.1 n) p :=
    (cont_read n).continuousAt.comp (he.prodMk_nhds continuous_subtypeVal.fst.continuousAt)
  exact isClosed_Icc.closure_subset (hread.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).2 n))

private theorem choose_params {V : Set Space} (hv : IsCozero V) (hd : Dense (obstacle ∪ V)) :
    ∃ m M : ℕ, ∃ S : Set (Params m M), ¬S.Countable ∧ InjOn Prod.fst S ∧
      ∃ F : Set Space, IsClosed F ∧ F ⊆ V ∧ ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1 := by
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
  have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hh (a : Index) : ∃ k : ℕ × ℕ × ℕ, ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1 := by
    obtain ⟨x, hx, hx'⟩ := chosen hd a
    obtain ⟨k, p, ha, he⟩ := param (label a) x
    rw [he'] at hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨(i, k), p, ha, by rwa [he], by rwa [he, ha]⟩
  let S (k : ℕ × ℕ × ℕ) := {a : Index | ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1}
  have hex : ∃ k, ¬(S k).Countable := by
    by_contra! h
    exact not_countable_univ (α := Index) ((countable_iUnion h).mono
      fun a _ ↦ mem_iUnion.mpr (hh a))
  obtain ⟨k, hk⟩ := hex
  choose p hp using fun a : S k ↦ a.property
  have hi : Function.Injective p := by
    intro a b he
    apply Subtype.ext
    apply label.injective
    rw [← (hp a).1, ← (hp b).1, he]
  refine ⟨k.2.1, k.2.2, range p, ?_, ?_, (W k.1)ᶜ, (ho k.1).isClosed_compl, ?_, ?_⟩
  · intro hc
    have : Countable (range p) := hc.to_subtype
    have : Countable (S k) := (hi.codRestrict (fun a ↦ mem_range_self a)).countable
    exact hk (countable_coe_iff.mp this)
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have he : a = b := Subtype.ext (label.injective ((hp a).1.symm.trans (h.trans (hp b).1)))
    rw [he]
  · exact (subset_iUnion _ k.1).trans he'.symm.le
  · exact forall_mem_range.mpr fun a ↦ (hp a).2

private theorem obstruction (hMA : SetTheory.MartinsAxiomKappa ℵ₁ ∨ label = BranchMarking.label) :
    ¬CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hden⟩ := h.out _ cozero
  obtain ⟨_, _, _, hs, hi, _, hf, hs', h⟩ := choose_params hv hden
  obtain ⟨x, hx, hc⟩ := parameters hMA hs hi hf h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc V hv.isOpen (hs' hx)
  exact disjoint_left.mp hd hy' hy

/-- Under Martin's axiom the choice of marking need not be used. -/
theorem not_cozero (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬CozeroComplementedSpace Space :=
  obstruction (.inl hMA)

/-- With the chosen marking the branch space fails cozero complementation in ZFC. -/
theorem not_cozero_of_marking : ¬CozeroComplementedSpace Space :=
  obstruction (.inr rfl)

private theorem nocut {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] (f : Bool → E)
    (h : ∀ a b : ℝ, a • f true + b • f false = 0 → a = 0 ∧ b = 0) : ¬HasCutPoint E := by
  have hl : LinearIndependent ℝ f := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg b
    rw [Fintype.sum_bool] at hg
    cases b
    · exact (h _ _ hg).2
    · exact (h _ _ hg).1
  exact CutMore.vector (lt_of_lt_of_le (by simp) hl.cardinal_le_rank)

/-- The indicators of the two constant branches are linearly independent. -/
theorem no_cut : ¬HasCutPoint Space := by
  apply nocut (fun b ↦ e (fun _ ↦ b))
  intro a b h
  have he (d : Bool) :=
    congrArg (fun x : Space ↦ x.val.1 ⟨1, pref (fun _ ↦ d) 1⟩) h
  have he' (d : Bool) : a * mass (fun _ ↦ true) ⟨1, pref (fun _ ↦ d) 1⟩ +
      b * mass (fun _ ↦ false) ⟨1, pref (fun _ ↦ d) 1⟩ = 0 := he d
  have hn : pref (fun _ ↦ true) 1 ≠ pref (fun _ ↦ false) 1 := by
    intro he
    exact (by decide : true ≠ false) (congrFun he 0)
  exact ⟨by simpa [mass, hn.symm] using he' true, by simpa [mass, hn] using he' false⟩

end TopologyByExample.BranchVectors

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CopiesCoherence
section _Consolidated_002

/-!
# Failure of coherence for countably many copies of the Hofmann–Lawson space

A section over a subset of a principal upper set becomes compact on adding
any one higher-index copy of the lower bound. Coherence would therefore
force every subset of a principal upper set to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CopiesCoherence

open OpenProblems.Solutions.TbeOp4888

private theorem section_tendsto {X : Type} [TopologicalSpace X] {x : X} {S : Set X}
    (hs : ∀ y ∈ S, SpecLE x y) (n : ℕ) :
    Tendsto (fun y : S ↦ (⟨y.val, 0⟩ : Copies X)) cofinite (𝓝 ⟨x, n⟩) := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (congrArg Copies.base h)
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨U, hu, F, hf, rfl⟩ hx
  refine mem_of_superset (hf.preimage hi.injOn).compl_mem_cofinite ?_
  intro y hy
  exact ⟨specLE_iff_forall_isOpen.mp (hs y.val y.property) U hu hx.1, hy⟩

/-- Coherence of the space of copies forces every subset of a principal upper set
of the original space to be compact. -/
theorem compact_of_coherent {X : Type} [TopologicalSpace X] [CoherentSpace (Copies X)]
    {x : X} {S : Set X} (hs : ∀ y ∈ S, SpecLE x y) : IsCompact S := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hc (n : ℕ) : IsCompact (insert (⟨x, n⟩ : Copies X) (range f)) := by
    apply Tendsto.isCompact_insert_range_of_cofinite
    exact section_tendsto hs n
  have hk := CoherentSpace.isCompact_inter _ _ (hc 1) (SmythPowerdomain.isSaturated_of_t1Space _)
    (hc 2) (SmythPowerdomain.isSaturated_of_t1Space _)
  have he : insert (⟨x, 1⟩ : Copies X) (range f) ∩ insert ⟨x, 2⟩ (range f) = range f := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    have : (⟨x, 1⟩ : Copies X) ≠ ⟨x, 2⟩ := by simp only [ne_eq, Copies.mk.injEq,
        OfNat.one_ne_ofNat, and_false, not_false_eq_true]
    grind
  rw [he] at hk
  have hm : Copies.base '' range f = S := by
    rw [← range_comp]
    exact Subtype.range_val
  simpa only [hm] using hk.image isOpenQuotientMap_base.continuous

/-- The space of copies of Hofmann–Lawson is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨p⟩ := (inferInstance : Nonempty HofmannLawsonSpace)
  let S := {q : HofmannLawsonSpace | p.val.1 = q.val.1 ∧ q.val.2.val.val < p.val.2.val.val}
  have higher {a : ℝ} (ha : 0 ≤ a) (hp : a < p.val.2.val.val) :
      ∃ q ∈ S, a < q.val.2.val.val := by
    obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit p.val.1.val ha hp
      p.val.2.val.property.2.le
    exact ⟨⟨(p.val.1, z), he⟩, ⟨rfl, hz'⟩, hz⟩
  have hc : IsCompact S := compact_of_coherent (x := p)
    fun _ hq ↦ HofmannLawsonSpace.specLE_iff.mpr ⟨hq.1, hq.2.le⟩
  obtain ⟨q, hq, _⟩ := higher le_rfl p.val.2.val.property.1
  have ht := continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous
  obtain ⟨_, ⟨z, hz, rfl⟩, hm⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hc.image ht) ((show S.Nonempty from ⟨q, hq⟩).image _)
  obtain ⟨r, hr, hzr⟩ := higher z.val.2.val.property.1.le hz.2
  exact hzr.not_ge (hm _ (mem_image_of_mem _ hr))

/-- The projection onto the Hofmann–Lawson space is surjective. -/
theorem not_countable : ¬Countable (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_countable isOpenQuotientMap_base.surjective.countable

/-- The continuous projection has noncompact image. -/
theorem not_compactSpace : ¬CompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_compactSpace
    (isOpenQuotientMap_base.surjective.compactSpace isOpenQuotientMap_base.continuous)

/-- Baireness descends along the open quotient projection. -/
theorem not_baireSpace : ¬BaireSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_baireSpace isOpenQuotientMap_base.baireSpace

private theorem exists_outside : ∃ x : Set.Icc (0 : ℝ) 1, x.val ∉ hofmannLawsonDiagSet := by
  obtain ⟨a, ha⟩ := hlParam_surjective hlParamDefault
  let z := (BernsteinRecursion.pairs hlInterval mk_hlInterval a).2
  have hz : z ∈ Set.Icc (0 : ℝ) 1 := by
    have hmem : z ∈ hlInterval a := (BernsteinRecursion.pairs_spec hlInterval mk_hlInterval a).2.1
    simpa only [hlInterval, ha, hlParamDefault, Rat.cast_zero, Rat.cast_one] using hmem
  refine ⟨⟨z, hz⟩, ?_⟩
  rintro ⟨b, hb, _⟩
  exact disjoint_left.mp (BernsteinRecursion.disjoint_ranges hlInterval mk_hlInterval)
    (show z ∈ range (fun i ↦ (BernsteinRecursion.pairs hlInterval mk_hlInterval i).1)
      from ⟨b, hb.symm⟩) ⟨a, rfl⟩

/-- A countable neighbourhood base at a copy would force countably many
generizations of the original point. Irrational vertical fibres rule this out. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨x, hx⟩ := exists_outside
  obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  let p : HofmannLawsonSpace := ⟨(x, z), he⟩
  let S := {q : HofmannLawsonSpace | SpecLE p q}
  have ht := section_tendsto (S := S) (x := p) (fun _ hq ↦ hq) 1
  have hc := ht.countable_compl_preimage_ker
  rw [ker_nhds] at hc
  have hu : (univ : Set S).Countable := by
    apply hc.mono
    intro q _
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff, Copies.mk.injEq, zero_ne_one,
        and_false, not_false_eq_true]
  have : Countable S := countable_univ_iff.mp hu
  have hs := (countable_range fun q : S ↦ q.val.val.2.val.val).union
    (countable_range fun r : ℚ ↦ (r : ℝ))
  apply hz.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply hs.mono
  intro t ht
  by_cases hr : ∃ q : ℚ, (q : ℝ) = t
  · exact .inr hr
  let q : HofmannLawsonSpace := ⟨(x, ⟨⟨t, ht.1, ht.2.trans hz'⟩⟩), iff_of_false hx hr⟩
  exact .inl ⟨⟨q, HofmannLawsonSpace.specLE_iff.mpr ⟨rfl, ht.2.le⟩⟩, rfl⟩

end TopologyByExample.CopiesCoherence

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableRank
section _Consolidated_003

/-!
# A countable ordinal space of infinite Cantor–Bendixson rank

The first point surviving each finite derivative of the space of
countable ordinals already belongs to a common countable open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableRank

/-- Every finite derivative of the first uncountable ordinal is nonempty. -/
theorem nonempty (n : ℕ) : (cbDerivedSetIter n (univ : Set OmegaOne)).Nonempty :=
  ne_empty_iff_nonempty.mp fun h ↦ OmegaOne.not_finiteRank ⟨n, h⟩

/-- The least countable ordinal surviving the nth derivative. -/
def first (n : ℕ) : OmegaOne :=
  wellFounded_lt.min _ (nonempty n)

/-- The supremum of the countably many chosen ordinals. -/
def bound : OmegaOne := sSup (range first)

/-- The closed initial segment ending at this supremum. -/
abbrev Space := ↥(Iic bound)

private theorem first_le (n : ℕ) : first n ≤ bound :=
  le_csSup (OmegaOne.bddAbove_of_countable (countable_range first)) (mem_range_self _)

/-- A bounded initial segment is countable. -/
theorem countable : Countable Space := (OmegaOne.countable_Iic bound).to_subtype

/-- The inherited topology is the order topology of a well-order. -/
theorem ordinal : OrdinalTopologySpace Space :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- Open subspaces inherit all points of finite derived sets which they contain. -/
theorem finite_derivative {X : Type*} [TopologicalSpace X] {U : Set X}
    (ho : IsOpen U) (n : ℕ) : Subtype.val ⁻¹' cbDerivedSetIter n (univ : Set X) ⊆
    cbDerivedSetIter n (univ : Set U) := by
  induction n with
  | zero => exact subset_univ _
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1, closure_mono ?_
      (ho.isOpenMap_subtypeVal.preimage_closure_subset_closure_preimage hx.2)⟩
    exact fun y hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (congrArg Subtype.val he)⟩

/-- Every finite derivative of the chosen interval remains nonempty. -/
theorem infinite_rank : ¬FiniteCantorBendixsonRankSpace Space := by
  rintro ⟨n, hn⟩
  let x : Space := ⟨first n, first_le n⟩
  have hx : x ∈ cbDerivedSetIter n (univ : Set Space) :=
    finite_derivative (OmegaOne.isOpen_Iic _) n (wellFounded_lt.min_mem _ (nonempty n))
  exact hn.subset hx

/-- A finite T₀ space would have finite rank. -/
theorem infinite : Infinite Space :=
  not_finite_iff_infinite.mp fun _ ↦
    infinite_rank finiteCantorBendixsonRankSpace_of_finite_of_t0Space

/-- The interval has exactly countably many points. -/
theorem size : Cardinal.mk Space = Cardinal.aleph0 := by
  have := countable
  have := infinite
  exact Cardinal.mk_eq_aleph0 _

end TopologyByExample.CountableRank

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.EvaluationGlue
section _Consolidated_004

/-!
# A weak Hausdorff space with noncompact intersections of compact sets

In a large power of the one-point compactification of the rationals,
the evaluation points form an infinite discrete set meeting every image
of a compact Hausdorff space in a finite set. Glue two copies along
those points. The result is weak Hausdorff but not coherent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.EvaluationGlue

/-- A weak Hausdorff target has closed coincidence sets on compact Hausdorff sources. -/
theorem k_two {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    CompactTests.KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  let p : K ⊕ K → X := Sum.elim f g
  have hp : Continuous p := continuous_sum_dom.mpr ⟨hf, hg⟩
  have := CompactTests.hausdorff_image hp
  let a : K → range p := rangeFactorization p ∘ Sum.inl
  let b : K → range p := rangeFactorization p ∘ Sum.inr
  have he : {k | f k = g k} = {k | a k = b k} := by
    ext k
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  rw [he]
  exact isClosed_eq (hp.rangeFactorization.comp continuous_inl)
    (hp.rangeFactorization.comp continuous_inr)

/-- Arbitrary powers of a weak Hausdorff space are weak Hausdorff. -/
theorem power {X I : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    WeakHausdorffSpace (I → X) := by
  constructor
  intro K _ _ _ f hf
  let g (i : I) (k : K) := f k i
  have hg (i) : Continuous (g i) := (continuous_apply i).comp hf
  have : ∀ i, T2Space (range (g i)) := fun i ↦ CompactTests.hausdorff_image (hg i)
  let h (k : K) (i : I) : range (g i) := rangeFactorization (g i) k
  have hc : Continuous h := continuous_pi fun i ↦ (hg i).rangeFactorization
  let q (u : ∀ i, range (g i)) (i : I) := (u i).val
  have hq : IsClosedEmbedding q := IsClosedEmbedding.piMap fun i ↦
    (WeakHausdorffSpace.isClosed_range (hg i)).isClosedEmbedding_subtypeVal
  rw [show range f = q '' range h from range_comp q h]
  exact hq.isClosedMap _ (isCompact_range hc).isClosed

/-- The ambient power, indexed by all sequences in the given space. -/
abbrev Power (V : Type) := (ℕ → V) → V

/-- The point recording the nth term of every sequence. -/
def ev {V : Type} (n : ℕ) : Power V := fun g ↦ g n

variable {V : Type} [TopologicalSpace V]

/-- Every compact Hausdorff image meets only finitely many evaluations. -/
theorem meets [WeakHausdorffSpace V] [Countable V] (h : ¬ T2Space V)
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → Power V} (hf : Continuous f) :
    (range f ∩ range ev).Finite := by
  classical
  have : Nonempty V := by
    by_contra hn
    rw [not_nonempty_iff] at hn
    exact h inferInstance
  let A := ev ⁻¹' range f
  suffices A.Finite by
    rw [← image_preimage_eq_inter_range]
    exact this.image _
  by_contra ha
  have : Infinite A := infinite_coe_iff.mpr ha
  obtain ⟨a, hsur⟩ := exists_surjective_nat V
  let b : ℕ → ℕ := Subtype.val ∘ Infinite.natEmbedding A
  have hb : Injective b := Subtype.val_injective.comp (Infinite.natEmbedding A).injective
  let g := a ∘ invFun b
  have hs : Surjective (fun k ↦ f k g) := by
    intro v
    obtain ⟨n, rfl⟩ := hsur v
    obtain ⟨k, hk⟩ := (show ev (b n) ∈ range f from (Infinite.natEmbedding A n).property)
    exact ⟨k, by change f k g = _; rw [hk]; exact congrArg a (leftInverse_invFun hb n)⟩
  have hc : Continuous (fun k ↦ f k g) := (continuous_apply _).comp hf
  have ht := CompactTests.hausdorff_image hc
  rw [hs.range_eq] at ht
  exact h (_root_.Homeomorph.Set.univ V).t2Space

/-- The evaluation points form a noncompact subspace. -/
theorem ev_not_compact [T1Space V] [Nontrivial V] :
    ¬ IsCompact (range (ev (V := V))) := by
  classical
  obtain ⟨a,b,hab⟩ := exists_pair_ne V
  let g (n i : ℕ) := if i = n then a else b
  have hi : Injective (ev (V := V)) := by
    intro i j h
    by_contra hn
    exact hab (by simpa only [ev, ↓reduceIte, Ne.symm hn, g] using congrFun h (g i))
  have hd : IsDiscrete (range (ev (V := V))) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{x : Power V | x (g i) ≠ b},
      (isClosed_singleton.preimage (continuous_apply _)).isOpen_compl, ?_⟩
    ext x
    constructor
    · rintro ⟨hx, j, rfl⟩
      by_cases he : j = i
      · exact congrArg ev he
      exact False.elim (hx (ite_eq_right he))
    rintro rfl
    exact ⟨by change g i i ≠ b; simpa only [↓reduceIte, ne_eq, g] using hab, mem_range_self _⟩
  exact fun hk ↦ infinite_range_of_injective hi (hk.finite hd)

variable {B : Type} [TopologicalSpace B]

/-- Two copies of a space identified over a given subset. -/
@[ext] structure Double (S : Set B) where
  /-- The projection to the original space. -/
  base : B
  /-- The choice of copy, normalized on the intersection. -/
  side : Bool
  /-- A point on the intersection has a unique representative. -/
  common : base ∈ S → side = false

variable (S : Set B)

/-- The inclusion of either copy into the glued space. -/
def copy (i : Bool) (x : B) : Double S := by
  classical
  exact ⟨x, if x ∈ S then false else i, fun h ↦ ite_eq_left h⟩

instance : TopologicalSpace (Double S) where
  IsOpen U := ∀ i, IsOpen (copy S i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h g i := (h i).inter (g i)
  isOpen_sUnion U h i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u hu ↦ h u hu i

private theorem closed_iff {U : Set (Double S)} :
    IsClosed U ↔ ∀ i, IsClosed (copy S i ⁻¹' U) := by
  simp_rw [← isOpen_compl_iff]
  rfl

private theorem copy_cont (i : Bool) : Continuous (copy S i) :=
  continuous_def.mpr fun _ h ↦ h i

private theorem base_cont : Continuous (Double.base (S := S)) :=
  continuous_def.mpr fun _ h _ ↦ h

omit [TopologicalSpace B] in
private theorem copied {x : B} (i j : Bool) :
    copy S i x ∈ range (copy S j) ↔ i = j ∨ x ∈ S := by
  classical
  constructor
  · rintro ⟨y, hy⟩
    obtain rfl : y = x := congrArg Double.base hy
    by_cases h : y ∈ S
    · exact Or.inr h
    exact Or.inl (by simpa only [copy, h, ↓reduceIte] using congrArg Double.side hy.symm)
  rintro (rfl | h)
  · exact mem_range_self _
  exact ⟨x, Double.ext rfl (by simp only [copy, h, ↓reduceIte])⟩

/-- A gluing locus meeting every compact Hausdorff image finitely
preserves weak Hausdorffness on doubling. -/
theorem glued_weak [WeakHausdorffSpace B]
    (hS : ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
      (g : K → B), Continuous g → (range g ∩ S).Finite) :
    WeakHausdorffSpace (Double S) := by
  constructor
  intro K _ _ _ f hf
  let g := Double.base ∘ f
  have hg : Continuous g := (base_cont S).comp hf
  have : T1Space B := t1_of_weakHausdorff
  have hc : IsClosed (range g) := WeakHausdorffSpace.isClosed_range hg
  have hd : IsClosed (range g ∩ S) := (hS K g hg).isClosed
  apply (closed_iff S).mpr
  intro i
  let D := Double.base ⁻¹' range g ∩ range (copy S i)
  have hD : IsClosed D := by
    apply (closed_iff S).mpr
    intro j
    have eq : copy S j ⁻¹' D = if j = i then range g else range g ∩ S := by
      ext x
      change x ∈ range g ∧ copy S j x ∈ range (copy S i) ↔ _
      rw [copied]
      split <;> simp_all only [true_or, and_true, false_or, Set.mem_inter_iff]
    rw [eq]
    split <;> assumption
  have he : copy S i ⁻¹' range f = g '' (f ⁻¹' D) := by
    ext x
    constructor
    · rintro ⟨k,hk⟩
      have h : g k = x := congrArg Double.base hk
      exact ⟨k,⟨mem_range_self k, ⟨x,hk.symm⟩⟩,h⟩
    rintro ⟨k,⟨_,x,hx⟩, rfl⟩
    have h : x = g k := congrArg Double.base hx
    exact ⟨k, hx.symm.trans (congrArg (copy S i) h)⟩
  rw [he]
  exact WeakHausdorffSpace.isClosedMap hg _ (hD.preimage hf)

/-- Noncompact identification destroys coherence if the two copies are compact
and the double is weak Hausdorff. -/
theorem not_coherent [CompactSpace B] [WeakHausdorffSpace (Double S)]
    (hS : ¬ IsCompact S) : ¬ CoherentSpace (Double S) := by
  intro _
  have : T1Space (Double S) := t1_of_weakHausdorff
  have sat : ∀ A : Set (Double S), IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _
    (isCompact_range (copy_cont S true)) (sat _) (isCompact_range (copy_cont S false)) (sat _)
  have he : Double.base '' (range (copy S true) ∩ range (copy S false)) = S := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨y,rfl⟩, hy⟩,rfl⟩
      exact ((copied S _ _).mp hy).resolve_left (by decide)
    intro hx
    exact ⟨copy S true x, ⟨mem_range_self _, (copied S _ _).mpr (Or.inr hx)⟩,rfl⟩
  exact hS (he ▸ hc.image (base_cont S))

/-- The power of the one-point compactification of the rationals indexed by all its sequences. -/
abbrev Ambient := Power (OnePoint ℚ)

/-- The ambient power is weak Hausdorff. -/
theorem ambient_weak : WeakHausdorffSpace Ambient := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  exact power

/-- The evaluation double for the one-point compactification of the rationals. -/
abbrev Space := Double (range (ev (V := OnePoint ℚ)))

instance : Nontrivial Space := by
  have h : Surjective (Double.base (S := range (ev (V := OnePoint ℚ)))) :=
    fun b ↦ ⟨copy _ true b,rfl⟩
  exact h.nontrivial

/-- The doubled power is weak Hausdorff. -/
theorem weak : WeakHausdorffSpace Space := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have : WeakHausdorffSpace Ambient := ambient_weak
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  exact glued_weak _ fun _ _ _ _ _ hg ↦ meets hn hg

/-- The two compact copies have noncompact intersection. -/
theorem fails : ¬ CoherentSpace Space := by
  have : WeakHausdorffSpace Space := weak
  exact not_coherent _ ev_not_compact

/-- Two compact copies cover the glued space. -/
theorem compact [CompactSpace B] : CompactSpace (Double S) := by
  classical
  have he : univ = range (copy S false) ∪ range (copy S true) := by
    refine Set.eq_univ_of_forall (fun x ↦ ?_) |>.symm
    have h : copy S x.side x.base = x := by
      refine Double.ext ?_ ?_
      · rfl
      by_cases hx : x.base ∈ S
      · simpa only [copy, hx, ↓reduceIte, Bool.false_eq] using (x.common hx).symm
      simp only [copy, hx, ↓reduceIte]
    cases e : x.side
    · exact Or.inl ⟨x.base, e ▸ h⟩
    exact Or.inr ⟨x.base, e ▸ h⟩
  constructor
  rw [he]
  exact (isCompact_range (copy_cont S false)).union (isCompact_range (copy_cont S true))

/-- The evaluation double is compact. -/
theorem compactSpace : CompactSpace Space := compact _

end TopologyByExample.EvaluationGlue

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.EvaluationLevels
section _Consolidated_005

/-!
# Evaluation levels

A compact weak Hausdorff space failing well-filteredness. Each countable
ordinal carries a copy of the evaluation power. At a limit ordinal,
successive blocks of earlier levels map to successive evaluations.
Compact Hausdorff test images can meet only finitely many levels.
Requiring every nonempty open set to contain a tail of levels makes
the tails themselves compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.EvaluationLevels

open OrdinalCombinatorics

/-- Indices of levels. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- The compact weak Hausdorff space used at each level. -/
abbrev Fibre := EvaluationGlue.Ambient

/-- The evaluation points in each level. -/
def eval (n : ℕ) : Fibre := EvaluationGlue.ev n

/-- Fix a cofinal ladder below each countable limit ordinal. -/
def ladder (a : LimitStage) : Ladder a.val := (exists_ladder a).some

/-- The ladder blocks cover every lower ordinal. -/
theorem idx_exists (a : LimitStage) (b : Iio a.val) :
    ∃ n, b.val ≤ (ladder a).point n := by
  obtain ⟨n, hn⟩ := (ladder a).cofinal _ b.property
  exact ⟨n,hn.le⟩

/-- The block containing a given lower ordinal. -/
def idx (a : LimitStage) (b : Iio a.val) := Nat.find (idx_exists a b)

/-- Each block containing a nonzero limit ordinal contains a left neighbourhood of it. -/
private theorem left_block (a b : LimitStage) (h : b.val < a.val) :
    ∃ d < b.val, ∀ c (hc : c < b.val), d < c →
      idx a ⟨c,hc.trans h⟩ = idx a ⟨b.val,h⟩ := by
  let n := idx a ⟨b.val,h⟩
  have hn : b.val ≤ (ladder a).point n := Nat.find_spec (idx_exists a ⟨b.val,h⟩)
  cases he : n with
  | zero =>
    refine ⟨⊥, b.property.bot_lt, fun c hc _ ↦ ?_⟩
    change idx _ _ = n
    rw [he]
    rw [he] at hn
    exact Nat.eq_zero_of_le_zero (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn))
  | succ k =>
    have hkb : (ladder a).point k < b.val := by
      refine lt_of_not_ge fun hle ↦ ?_
      have hh : n ≤ k := Nat.find_min' (idx_exists a ⟨b.val,h⟩) hle
      omega
    refine ⟨_,hkb,fun c hc hkc ↦ ?_⟩
    change idx _ _ = n
    refine le_antisymm (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn)) ?_
    have hcl : c ≤ (ladder a).point (idx a ⟨c,hc.trans h⟩) :=
      Nat.find_spec (idx_exists a ⟨c,hc.trans h⟩)
    rw [he]
    exact (ladder a).strictMono.lt_iff_lt.mp (hkc.trans_le hcl)

/-- A fibre over each countable ordinal. -/
structure Space where
  /-- The ordinal level. -/
  rank : Stage
  /-- The point within the level. -/
  val : Fibre

instance : Nontrivial Space := by
  obtain ⟨a,ha⟩ := exists_gt (⊥ : Stage)
  exact ⟨⟨⊥,eval 0⟩, ⟨a,eval 0⟩, fun h ↦ ha.ne (congrArg Space.rank h)⟩

/-- All levels at and above the specified ordinal. -/
def tail (a : Stage) : Set Space := {x | a ≤ x.rank}

/-- The set of evaluations whose nearby lower levels are admitted to an open set. -/
def allowed (U : Set Space) (a : LimitStage) (b : Iio a.val) : Set Fibre :=
  {z | ∀ c : Iio a.val, b.val < c.val → eval (idx a c) = z → ∀ y, Space.mk c.val y ∈ U}

private theorem allowed_mono {U : Set Space} {a : LimitStage} {b d : Iio a.val} (h : b ≤ d) :
    allowed U a b ⊆ allowed U a d :=
  fun _ hz c hc ↦ hz c (lt_of_le_of_lt h hc)

instance : TopologicalSpace Space where
  IsOpen U := (∀ a, IsOpen (Space.mk a ⁻¹' U)) ∧
    (∀ (a : LimitStage) (y : Fibre), Space.mk a.val y ∈ U →
      ∃ b, allowed U a b ∈ 𝓝 y) ∧
    (U.Nonempty → ∃ b, tail b ⊆ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,fun a _ _ ↦
    ⟨⟨⊥,a.property.bot_lt⟩,Eventually.of_forall fun _ _ _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨⊥,subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun a ↦ (hu.1 a).inter (hv.1 a), ?_, ?_⟩
    · intro a y hy
      obtain ⟨b,hb⟩ := hu.2.1 a y hy.1
      obtain ⟨c,hc⟩ := hv.2.1 a y hy.2
      refine ⟨max b c, mem_of_superset (inter_mem hb hc) ?_⟩
      exact fun _ hz d hd he v ↦
        ⟨allowed_mono (le_max_left b c) hz.1 d hd he v,
          allowed_mono (le_max_right b c) hz.2 d hd he v⟩
    rintro ⟨x,hx⟩
    obtain ⟨b,hb⟩ := hu.2.2 ⟨x,hx.1⟩
    obtain ⟨c,hc⟩ := hv.2.2 ⟨x,hx.2⟩
    exact ⟨max b c,fun x h ↦ ⟨hb ((le_max_left b c).trans (show max b c ≤ x.rank from h)),
      hc ((le_max_right b c).trans (show max b c ≤ x.rank from h))⟩⟩
  isOpen_sUnion U hu := by
    refine ⟨fun a ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1 a
    · rintro a y ⟨V,hv,hy⟩
      obtain ⟨b,hb⟩ := (hu _ hv).2.1 a y hy
      exact ⟨b,mem_of_superset hb fun _ hz c h e t ↦ mem_sUnion_of_mem (hz c h e t) hv⟩
    rintro ⟨x,V,hv,hx⟩
    obtain ⟨b,hb⟩ := (hu _ hv).2.2 ⟨x,hx⟩
    exact ⟨b,hb.trans (subset_sUnion_of_mem hv)⟩

private theorem fibre_cont (a : Stage) : Continuous (Space.mk a) :=
  continuous_def.mpr fun _ hu ↦ hu.1 a

private theorem closed_initial (a : Stage) : IsClosed {x : Space | x.rank ≤ a} := by
  apply isOpen_compl_iff.mp
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b ≤ a
    · simp only [preimage, mem_compl_iff, mem_ofPred_eq, h, not_true_eq_false, ofPred_false,
        isOpen_empty]
    simp only [preimage, mem_compl_iff, mem_ofPred_eq, h, not_false_eq_true, ofPred_true,
        isOpen_univ]
  · intro b y hy
    have h : a < b.val := lt_of_not_ge hy
    exact ⟨⟨a,h⟩, Eventually.of_forall fun _ _ hc _ _ ↦ hc.not_ge⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b, fun _ h ↦ (hb.trans_le h).not_ge⟩

private theorem fibre_closed (a : Stage) : IsClosedMap (Space.mk a) := by
  intro S hs
  apply isOpen_compl_iff.mp
  have hne (b : Stage) (h : b ≠ a) (z : Fibre) : Space.mk b z ∉ Space.mk a '' S :=
    by rintro ⟨_, _, he⟩; exact h (congrArg Space.rank he.symm)
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b = a
    · subst b
      have hi : Function.Injective (Space.mk a) := fun _ _ h ↦ congrArg Space.val h
      rw [preimage_compl, hi.preimage_image]
      exact hs.isOpen_compl
    have he : Space.mk b ⁻¹' (Space.mk a '' S)ᶜ = univ :=
      Set.eq_univ_of_forall (hne b h)
    rw [he]
    exact isOpen_univ
  · intro b _ _
    by_cases h : a < b.val
    · exact ⟨⟨a,h⟩, Eventually.of_forall fun _ c hc _ t ↦ hne c.val hc.ne' t⟩
    exact ⟨⟨⊥,b.property.bot_lt⟩, Eventually.of_forall fun _ c _ _ t ↦
      hne c.val (c.property.trans_le (le_of_not_gt h)).ne t⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b,fun x h ↦ hne x.rank (hb.trans_le h).ne' x.val⟩

/-- Projection on the closed initial segment through a limit level. -/
def project (a : LimitStage) (x : {x : Space // x.rank ≤ a.val}) : Fibre :=
  if h : x.val.rank < a.val then eval (idx a ⟨x.val.rank,h⟩) else x.val.val

/-- Projection to the fibre of a limit level is continuous on its initial segment. -/
theorem project_cont (a : LimitStage) : Continuous (project a) := by
  classical
  apply continuous_def.mpr
  intro W hw
  let U : Set Space := {x | if h : x.rank < a.val then eval (idx a ⟨x.rank,h⟩) ∈ W
    else x.rank = a.val → x.val ∈ W}
  have hu : IsOpen U := by
    refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
    · rcases lt_trichotomy b a.val with h|rfl|h
      · by_cases he : eval (idx a ⟨b,h⟩) ∈ W
        · have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
            change Space.mk b x ∈ U
            simpa only [mem_ofPred_eq, h, ↓reduceDIte, U] using he
          rw [this]
          exact isOpen_univ
        have : Space.mk b ⁻¹' U = ∅ := Set.eq_empty_of_forall_notMem fun x ↦ by
          change Space.mk b x ∉ U
          simpa only [mem_ofPred_eq, h, ↓reduceDIte, U] using he
        rw [this]
        exact isOpen_empty
      · simpa [Set.preimage, U] using hw
      have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
        change Space.mk b x ∈ U
        simp only [mem_ofPred_eq, h.not_gt, ↓reduceDIte, h.ne', IsEmpty.forall_iff, U]
      rw [this]
      exact isOpen_univ
    · intro b y hy
      rcases lt_trichotomy b.val a.val with h|he|h
      · obtain ⟨d,hd,he⟩ := left_block a b h
        have hi : eval (idx a ⟨b.val,h⟩) ∈ W := by simpa [U,h] using hy
        refine ⟨⟨d,hd⟩, Eventually.of_forall fun _ c hc _ t ↦ ?_⟩
        simp only [mem_ofPred_eq, c.property.trans h, ↓reduceDIte, he c.val c.property hc, hi, U]
      · obtain rfl : b = a := Subtype.ext he
        have hw' : y ∈ W := by simpa [U] using hy
        refine ⟨⟨⊥,b.property.bot_lt⟩, mem_of_superset (hw.mem_nhds hw') ?_⟩
        rintro _ hv c _ rfl t
        simpa [U,show c.val < b.val from c.property] using hv
      exact ⟨⟨a.val,h⟩, Eventually.of_forall fun _ c hc _ _ ↦ by
        simp only [mem_ofPred_eq, hc.not_gt, ↓reduceDIte, hc.ne', IsEmpty.forall_iff, U]⟩
    obtain ⟨b,hb⟩ := exists_gt a.val
    refine ⟨b,fun x hx ↦ ?_⟩
    have h : a.val < x.rank := hb.trans_le hx
    simp only [mem_ofPred_eq, h.not_gt, ↓reduceDIte, h.ne', IsEmpty.forall_iff, U]
  apply isOpen_induced_iff.mpr
  refine ⟨U,hu,?_⟩
  ext x
  rcases lt_or_eq_of_le x.property with h|h <;> simp [U,project,h]

private theorem below {a b : Stage} (h : b < a) {U : Set Space} (ho : IsOpen U)
    (ha : ∀ y, Space.mk a y ∈ U) :
    ∃ d < a, ∀ x : Space, d < x.rank → x.rank < a → x ∈ U := by
  by_cases hl : IsSuccLimit a
  · let c : LimitStage := ⟨a,hl⟩
    let V (d : Iio a) := interior (allowed U c d)
    have : Nonempty (Iio a) := ⟨b,h⟩
    have hu : univ ⊆ ⋃ d, V d := by
      intro y _
      obtain ⟨d,hd⟩ := ho.2.1 c y (ha y)
      exact mem_iUnion.mpr ⟨d,mem_interior_iff_mem_nhds.mpr hd⟩
    have hd : Directed (· ⊆ ·) V := fun i j ↦ ⟨max i j,
      interior_mono (allowed_mono (le_max_left _ _)),
      interior_mono (allowed_mono (le_max_right _ _))⟩
    obtain ⟨d,hd⟩ := isCompact_univ.elim_directed_cover V (fun _ ↦ isOpen_interior) hu hd
    refine ⟨d.val,d.property,fun x hx hx' ↦ ?_⟩
    have he : eval (idx c ⟨x.rank,hx'⟩) ∈ allowed U c d := interior_subset (hd trivial)
    exact he ⟨x.rank,hx'⟩ hx rfl x.val
  rcases not_isSuccLimit_iff.mp hl with hm | hn
  · exact (h.not_ge (hm h.le)).elim
  obtain ⟨d,hd⟩ := not_isSuccPrelimit_iff.mp hn
  exact ⟨d,hd.lt,fun x hx hy ↦ (hd.2 hx hy).elim⟩

/-- Every bounded closed interval of levels is compact. -/
theorem interval (b a : Stage) : IsCompact {x : Space | b ≤ x.rank ∧ x.rank ≤ a} := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases h : b < a
    · apply isCompact_iff_finite_subcover.mpr
      intro ι U ho hu
      have hh : range (Space.mk a) ⊆ ⋃ i, U i := by
        rintro _ ⟨y,rfl⟩
        exact hu ⟨h.le,le_rfl⟩
      obtain ⟨t,ht⟩ := (isCompact_range (fibre_cont a)).elim_finite_subcover U ho hh
      obtain ⟨d,hd,he⟩ := below h (isOpen_biUnion fun i _ ↦ ho i)
        (fun y ↦ ht (mem_range_self y))
      obtain ⟨s,hs⟩ := (ih d hd).elim_finite_subcover U ho
        (fun _ hx ↦ hu ⟨hx.1,hx.2.trans hd.le⟩)
      refine ⟨s ∪ t,fun x hx ↦ ?_⟩
      by_cases hc : x.rank ≤ d
      · obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp (hs ⟨hx.1,hc⟩)
        exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_left _ hi,hi'⟩
      have hx' : x ∈ ⋃ i ∈ t, U i := by
        rcases hx.2.eq_or_lt with h|h
        · exact ht ⟨x.val,by rw [← h]⟩
        exact he x (lt_of_not_ge hc) h
      obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_right _ hi,hi'⟩
    rcases (le_of_not_gt h).eq_or_lt with rfl|hh
    · have he : {x : Space | a ≤ x.rank ∧ x.rank ≤ a} = range (Space.mk a) := by
        ext x
        constructor
        · intro hx
          exact ⟨x.val, by rw [le_antisymm hx.1 hx.2]⟩
        rintro ⟨y,rfl⟩
        exact ⟨le_rfl,le_rfl⟩
      rw [he]
      exact isCompact_range (fibre_cont a)
    have he : {x : Space | b ≤ x.rank ∧ x.rank ≤ a} = ∅ :=
      Set.eq_empty_of_forall_notMem fun _ hx ↦ hh.not_ge (hx.1.trans hx.2)
    rw [he]
    exact isCompact_empty

/-- Every final segment of levels is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (show Space.mk b (eval 0) ∈ tail b from (le_refl b)))
  obtain ⟨a,ha⟩ := (ho i).2.2 ⟨_,hi⟩
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho (fun _ hx ↦ hu hx.1)
  refine ⟨insert i t,fun x hx ↦ ?_⟩
  rcases le_total a x.rank with h|h
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,ha h⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht ⟨hx,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The whole space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa only [tail, bot_le, ofPred_true] using compact_tail ⊥

private theorem eval_inj : Function.Injective eval := by
  obtain ⟨x,y,h⟩ := exists_pair_ne (OnePoint ℚ)
  intro i j e
  by_contra hn
  apply h
  simpa only [eval, EvaluationGlue.ev, ↓reduceIte,
      Ne.symm hn] using congrFun e (fun n ↦ if n = i then x else y)

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {f : K → Space}

/-- A compact Hausdorff image misses some final interval immediately below
each nonzero limit level. -/
theorem gap (hf : Continuous f) (a : LimitStage) :
    ∃ b < a.val, ∀ k, (f k).rank < a.val → (f k).rank ≤ b := by
  let D := {k | (f k).rank ≤ a.val}
  have hD : IsClosed D := (closed_initial a.val).preimage hf
  have : CompactSpace D := isCompact_iff_compactSpace.mp hD.isCompact
  let g (k : D) : {x : Space // x.rank ≤ a.val} := ⟨f k,k.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  have hm := EvaluationGlue.meets hn ((project_cont a).comp hg)
  obtain ⟨m,hb⟩ := (hm.preimage eval_inj.injOn).bddAbove
  refine ⟨(ladder a).point m, (ladder a).below m, fun k hk ↦ ?_⟩
  let c : Iio a.val := ⟨(f k).rank,hk⟩
  have hl : idx a c ≤ m := by
    apply hb
    refine ⟨⟨⟨k,hk.le⟩, ?_⟩, mem_range_self _⟩
    simp only [Function.comp_apply, project, hk, ↓reduceDIte, g, c]
  exact (Nat.find_spec (idx_exists a c)).trans ((ladder a).strictMono.monotone hl)

private theorem finite_below (hf : Continuous f) (a : Stage) :
    (range (Space.rank ∘ f) ∩ Iic a).Finite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have below : a = ⊥ ∨ ∃ b < a, ∀ k, (f k).rank < a → (f k).rank ≤ b := by
      by_cases h : IsSuccLimit a
      · exact Or.inr (gap hf ⟨a,h⟩)
      rcases not_isSuccLimit_iff.mp h with hm|hn
      · exact Or.inl (le_bot_iff.mp (hm bot_le))
      obtain ⟨b,hb⟩ := not_isSuccPrelimit_iff.mp hn
      exact Or.inr ⟨b,hb.lt,fun _ hk ↦ le_of_not_gt fun h ↦ hb.2 h hk⟩
    rcases below with rfl|⟨b,hb,he⟩
    · exact (Set.finite_singleton ⊥).subset (fun _ hx ↦ le_bot_iff.mp hx.2)
    apply ((ih b hb).insert a).subset
    rintro _ ⟨⟨k,rfl⟩, hk⟩
    rcases (show (f k).rank ≤ a from hk).eq_or_lt with h|h
    · exact Or.inl h
    exact Or.inr ⟨mem_range_self _,he k h⟩

/-- Every compact Hausdorff test image meets only finitely many levels. -/
theorem finite_ranks (hf : Continuous f) : (range (Space.rank ∘ f)).Finite := by
  by_contra hn
  let I := range (Space.rank ∘ f)
  have : Infinite I := infinite_coe_iff.mpr hn
  let e : ℕ → Stage := Subtype.val ∘ Infinite.natEmbedding I
  have hi : Function.Injective e :=
    Subtype.val_injective.comp (Infinite.natEmbedding I).injective
  obtain ⟨a,ha⟩ := exists_bound_of_countable (countable_range e)
  apply infinite_range_of_injective hi
  exact (finite_below hf a).subset (by
    rintro _ ⟨n,rfl⟩
    exact ⟨(Infinite.natEmbedding I n).property,(show e n < a from ha (mem_range_self n)).le⟩)

private theorem closed_trace (hf : Continuous f) (a : Stage) :
    IsClosed (range f ∩ range (Space.mk a)) := by
  have hi : IsClosedEmbedding (Space.mk a) :=
    .of_continuous_injective_isClosedMap (fibre_cont _)
      (fun _ _ he ↦ congrArg Space.val he) (fibre_closed _)
  let D := f ⁻¹' range (Space.mk a)
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hi.isClosed_range.preimage hf).isCompact
  let g (k : D) := (f k).val
  have he : Space.mk a ∘ g = f ∘ (Subtype.val : D → K) := by
    funext k
    obtain ⟨y,hy⟩ := k.property
    change Space.mk a (f k).val = f k
    rw [← hy]
  have hg : Continuous g := hi.isInducing.continuous_iff.mpr
    (he.symm ▸ hf.comp continuous_subtypeVal)
  have : WeakHausdorffSpace Fibre := EvaluationGlue.ambient_weak
  have hc := fibre_closed a _ (WeakHausdorffSpace.isClosed_range hg)
  rw [← range_comp,he,range_comp,Subtype.range_coe] at hc
  simpa [D,image_preimage_eq_inter_range,inter_comm] using hc

/-- Compact Hausdorff test images are closed. -/
theorem weak : WeakHausdorffSpace Space := by
  constructor
  intro K _ _ _ f hf
  have he : range f = ⋃ a ∈ range (Space.rank ∘ f), range f ∩ range (Space.mk a) := by
    ext x
    constructor
    · rintro ⟨k,rfl⟩
      exact mem_iUnion₂.mpr ⟨_,mem_range_self k,mem_range_self k,⟨(f k).val,rfl⟩⟩
    intro hx
    obtain ⟨_,_,hi⟩ := mem_iUnion₂.mp hx
    exact hi.1
  rw [he]
  exact (finite_ranks hf).isClosed_biUnion fun a _ ↦ closed_trace hf a

/-- The nonempty compact tails are filtered with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have : WeakHausdorffSpace Space := weak
  have : T1Space Space := t1_of_weakHausdorff
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),fun x hx ↦ (le_max_left a b).trans
      (show max a b ≤ x.rank from hx),fun x hx ↦ (le_max_right a b).trans
      (show max a b ≤ x.rank from hx)⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨b,hb⟩ := exists_gt x.rank
    exact (hb.not_ge (mem_sInter.mp hx _ (mem_range_self b))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (show Space.mk b (eval 0) ∈ tail b from le_refl b)

end TopologyByExample.EvaluationLevels

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.ExtensionCardinality
section _Consolidated_006

/-!
# Cardinalities of natural number extensions and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.ExtensionCardinality

private theorem sum_nat {A : Type} (ha : #A = 𝔠) : #(A ⊕ ℕ) = 𝔠 := by
  rw [mk_sum, lift_id, lift_id, ha, mk_nat, Cardinal.add_eq_left aleph0_le_continuum
    aleph0_le_continuum]

private theorem double {A : Type} (ha : #A = 𝔠) : #(A × WithTopology Bool ⊤) = 𝔠 := by
  have hb : #(WithTopology Bool ⊤) = 2 := by
    rw [mk_congr (WithTopology.equiv _ _), mk_bool]
  rw [mk_prod, lift_id, lift_id, ha, hb,
    Cardinal.mul_eq_left aleph0_le_continuum (by
      simpa using (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum) two_ne_zero]

/-- The open-natural extension of the double Bernstein set has size continuum. -/
theorem open_bernstein : #OpenNatBernsteinIndiscrete = 𝔠 :=
  sum_nat (double BernsteinPlane.cardinal_carrier)

/-- The open-natural extension of the double Cantor space has size continuum. -/
theorem open_cantor : #OpenNatCantorIndiscrete = 𝔠 :=
  sum_nat (double (A := ℕ → Bool) (by simp))

/-- The reverse-natural extension of the Bernstein set has size continuum. -/
theorem reverse_bernstein : #ReverseNatExtensionBernstein = 𝔠 :=
  sum_nat BernsteinPlane.cardinal_carrier

/-- The reverse-natural extension of Cantor space has size continuum. -/
theorem reverse_cantor : #ReverseNatExtensionCantor = 𝔠 :=
  sum_nat (A := ℕ → Bool) (by simp)

/-- The reverse-natural extension contains all countable ordinals. -/
theorem reverse_ordinal : ¬ Countable ReverseNatExtensionOmegaOne := fun _ ↦
  not_countable (ReverseNatExtension.inl_injective.countable : Countable OmegaOne)

/-- Countable ordinals inject into the Khalimsky summand. -/
theorem open_khalimsky : ¬ Countable OpenNatKhalimskyOmegaOne := fun _ ↦
  not_countable ((OpenNatExtension.inl_injective.comp
    KhalimskyOmegaOne.ofOrd_injective).countable : Countable OmegaOne)

/-- A horizontal edge of the plank contains all countable ordinals. -/
theorem open_plank : ¬ Countable OpenNatTychonoffPlank := by
  intro h
  have hi : Function.Injective (fun x : OmegaOne ↦
      (OpenNatExtension.inl ((x : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) :
        OpenNatTychonoffPlank)) := by
    intro x y he
    exact OnePoint.coe_injective (congrArg Prod.fst (OpenNatExtension.inl_injective he))
  exact not_countable (hi.countable : Countable OmegaOne)

open HewittBernsteinTPD

/-- The modification leaves the ordinary points unchanged. -/
theorem modified : #KModifiedHewittBernsteinTPD.Space = 𝔠 := by
  let e : KModifiedHewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toBase.toPoint, fun x ↦ ⟨⟨x⟩⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (mk_congr e).trans cardinal_point

/-- Splitting the origin adds only one point to the ordinary point set. -/
theorem split : #SplitOriginHewittBernsteinTPD.Space = 𝔠 := by
  classical
  let e : SplitOriginHewittBernsteinTPD.Space ≃ Option HewittBernsteinTPD.Space := {
    toFun := fun
      | .old z => some z.val
      | .posOrigin => some ⟨basePt⟩
      | .negOrigin => none
    invFun := fun
      | none => .negOrigin
      | some z => if h : z = ⟨basePt⟩ then .posOrigin else .old ⟨z, h⟩
    left_inv := by
      rintro (z | _ | _)
      · simp only [ne_eq, z.property, ↓reduceDIte, Subtype.coe_eta]
      · simp only [↓reduceDIte]
      · rfl
    right_inv := by
      rintro (_ | z)
      · rfl
      · by_cases h : z = ⟨basePt⟩ <;> simp [h]
  }
  let f : HewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toPoint, fun x ↦ ⟨x⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_congr f, cardinal_point]
  exact Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

open Spaces.RationalIntervalsUpperSetSpace

/-- Both endpoints are rational and determine the interval. -/
theorem rational_intervals : Countable Interval :=
  Function.Injective.countable (f := fun x : Interval ↦ (x.l, x.r))
    (fun _ _ he ↦ endpoints (congrArg Prod.fst he) (congrArg Prod.snd he))

end TopologyByExample.ExtensionCardinality

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.GluedRoot
section _Consolidated_007

/-!
# Gluing two points of a rigid dendrite

There is an arc connected rigid space that is not coherent.

Let `D` be a compact Hausdorff space without isolated points and `p, a, b ∈ D` distinct. Coarsen
the topology of `D`: an open set of `D` stays open when, if it contains `p`, it also contains a
punctured neighbourhood of `a` and one of `b`.

* The new topology is coarser, so injective paths of `D` remain injective paths, and it is `T₁`.
* Off `p` nothing changes. If `C` is a closed neighbourhood of `a` missing `p`, then `C` and
  `{p} ∪ (C \ {a})` are compact, but their intersection `C \ {a}` is not, as `a` lies in its
  closure in `D`.
* Two points other than `p` are separated by open sets of `D` missing `p`, while `p` cannot be
  separated from `a` or from `b`. So `p` is the only point that cannot be separated from two
  others, and a homeomorphism fixes `p` and restricts to a homeomorphism of `D \ {p}`.

With `D` the rigid dendrite and `p` its root, `D \ {p}` is rigid.

The declarations are in the namespace `TopologyByExample.GluedRoot`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample

namespace TopologyByExample.GluedRoot

variable {D : Type} [TopologicalSpace D]

/-- `D` with the point `p` glued to the punctured neighbourhoods of `a` and `b`. -/
def Glued (_p _a _b : D) : Type := D

variable (p a b : D)

/-- The identity from `D`. -/
def ofD (x : D) : Glued p a b := x

/-- The identity to `D`. -/
def toD (x : Glued p a b) : D := x

/-- Open sets of `D` that, when they contain `p`, contain punctured neighbourhoods of `a` and
`b`. -/
instance : TopologicalSpace (Glued p a b) where
  IsOpen U := IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ_mem' fun _ ↦ Or.inr trivial,
    univ_mem' fun _ ↦ Or.inr trivial⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ by
    have h1 := hU.2 h.1
    have h2 := hV.2 h.2
    refine ⟨?_, ?_⟩
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.1 h2.1
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.2 h2.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hpU⟩ := h
      have h' := (hS U hU).2 hpU
      have hsub : ofD p a b ⁻¹' U ⊆ ofD p a b ⁻¹' ⋃₀ S := preimage_mono (subset_sUnion_of_mem hU)
      exact ⟨mem_of_superset h'.1 (insert_subset_insert hsub),
        mem_of_superset h'.2 (insert_subset_insert hsub)⟩

variable {p a b}

/-- The open sets of the glued topology. -/
theorem isOpen_iff {U : Set (Glued p a b)} : IsOpen U ↔ IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b) :=
  Iff.rfl

/-- The glued topology is coarser. -/
theorem continuous_ofD : Continuous (ofD p a b) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

/-- Open sets of `D` missing `p` stay open. -/
theorem isOpen_of {U : Set D} (hU : IsOpen U) (hp : p ∉ U) :
    IsOpen (toD p a b ⁻¹' U) :=
  isOpen_iff.2 ⟨hU, fun h ↦ (hp h).elim⟩

/-- The glued space is `T₁`. -/
theorem t1Space [T1Space D] : T1Space (Glued p a b) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨isOpen_compl_singleton (x := toD p a b x), fun _ ↦ ⟨?_, ?_⟩⟩
  · by_cases hx : toD p a b x = a
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = a
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)
  · by_cases hx : toD p a b x = b
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = b
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)

/-- Injective paths of `D` remain injective paths. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace D] :
    InjectivelyPathConnectedSpace (Glued p a b) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (toD p a b x) (toD p a b y) hxy
  exact ⟨γ.map continuous_ofD, fun s t hst ↦ hγ hst⟩

/-- Two points can be separated by disjoint open sets. -/
def Sep {Y : Type} [TopologicalSpace Y] (x y : Y) : Prop :=
  ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

/-- Separation is preserved by homeomorphisms. -/
theorem sep_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x y : Y} (hs : Sep x y) :
    Sep (h x) (h y) := by
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := hs
  exact ⟨h '' U, h '' V, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hx,
    mem_image_of_mem _ hy, (disjoint_image_iff h.injective).2 hd⟩

/-- Points other than `p` are separated. -/
theorem sep_of_ne [T2Space D] {x y : Glued p a b} (hx : toD p a b x ≠ p) (hy : toD p a b y ≠ p)
    (hxy : x ≠ y) : Sep x y := by
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation (x := toD p a b x) (y := toD p a b y) hxy
  refine ⟨toD p a b ⁻¹' (U \ {p}), toD p a b ⁻¹' (V \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl,
    isOpen_of (hV.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ⟨hxU, hx⟩, ⟨hyV, hy⟩, ?_⟩
  exact Set.disjoint_left.2 fun z hz hz' ↦ Set.disjoint_left.1 hd hz.1 hz'.1

/-- `p` cannot be separated from a point `c` whose punctured neighbourhoods it sees. -/
theorem not_sep {c : D} (hiso : ¬IsOpen ({c} : Set D))
    (hcab : (∀ U : Set (Glued p a b), IsOpen U → ofD p a b p ∈ U →
      insert c (ofD p a b ⁻¹' U) ∈ 𝓝 c)) :
    ¬Sep (ofD p a b p) (ofD p a b c) := by
  rintro ⟨U, V, hU, hV, hpU, hcV, hd⟩
  have h1 := hcab U hU hpU
  have h2 : ofD p a b ⁻¹' V ∈ 𝓝 c := (isOpen_iff.1 hV).1.mem_nhds hcV
  obtain ⟨t, hts, hto, hct⟩ := mem_nhds_iff.1 (inter_mem h1 h2)
  have : ¬t ⊆ {c} := fun h ↦ hiso (by
    rwa [show t = {c} from Subset.antisymm h (singleton_subset_iff.2 hct)] at hto)
  obtain ⟨y, hyt, hyc⟩ := not_subset.1 this
  obtain ⟨hy1, hy2⟩ := hts hyt
  exact Set.disjoint_left.1 hd (hy1.resolve_left hyc) hy2

/-- `p` cannot be separated from `a`. -/
theorem not_sep_a (hiso : ¬IsOpen ({a} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b a) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).1

/-- `p` cannot be separated from `b`. -/
theorem not_sep_b (hiso : ¬IsOpen ({b} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b b) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).2

/-- On the points other than `p`, the identity to `D` is continuous. -/
theorem continuous_toD_sub [T1Space D] :
    Continuous (fun x : {y : Glued p a b // y ≠ ofD p a b p} ↦ toD p a b x.val) := by
  refine continuous_def.2 fun U hU ↦ isOpen_induced_iff.2 ⟨toD p a b ⁻¹' (U \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ?_⟩
  ext x
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, x.property⟩⟩

/-- The glued space is rigid when `D \ {p}` is. -/
theorem rigidSpace [T2Space D] (hap : a ≠ p) (hbp : b ≠ p) (hab : a ≠ b)
    (hia : ¬IsOpen ({a} : Set D)) (hib : ¬IsOpen ({b} : Set D))
    [RigidSpace {x : D // x ≠ p}] : RigidSpace (Glued p a b) := by
  have hfix : ∀ h : Glued p a b ≃ₜ Glued p a b, h (ofD p a b p) = ofD p a b p := by
    intro h
    by_contra hne
    have ka : h (ofD p a b a) = ofD p a b p := by
      by_contra hka
      exact not_sep_a hia (by
        simpa using sep_map h.symm (sep_of_ne hne hka fun heq ↦ hap (h.injective heq).symm))
    have kb : h (ofD p a b b) = ofD p a b p := by
      by_contra hkb
      exact not_sep_b hib (by
        simpa using sep_map h.symm (sep_of_ne hne hkb fun heq ↦ hbp (h.injective heq).symm))
    exact hab (h.injective (ka.trans kb.symm))
  have hmaps : ∀ (h : Glued p a b ≃ₜ Glued p a b) (x : D), x ≠ p →
      toD p a b (h (ofD p a b x)) ≠ p := fun h x hx heq ↦
    hx (h.injective ((hfix h).symm ▸ heq : h (ofD p a b x) = h (ofD p a b p)))
  have hcont : ∀ h : Glued p a b ≃ₜ Glued p a b,
      Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩ : {x : D // x ≠ p})) := by
    intro h
    refine Continuous.subtype_mk ?_ _
    have hc : Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨h (ofD p a b x.val), hmaps h x.val x.property⟩ : {y : Glued p a b // y ≠ ofD p a b p})) :=
      (h.continuous.comp (continuous_ofD.comp continuous_subtypeVal)).subtype_mk _
    exact continuous_toD_sub.comp hc
  refine ⟨fun h ↦ ?_⟩
  let e : {x : D // x ≠ p} ≃ₜ {x : D // x ≠ p} :=
    { toFun := fun x ↦ ⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩
      invFun := fun x ↦ ⟨toD p a b (h.symm (ofD p a b x.val)), hmaps h.symm x.val x.property⟩
      left_inv := fun x ↦ Subtype.ext (h.symm_apply_apply (ofD p a b x.val))
      right_inv := fun x ↦ Subtype.ext (h.apply_symm_apply (ofD p a b x.val))
      continuous_toFun := hcont h
      continuous_invFun := hcont h.symm }
  have he := RigidSpace.out e
  ext x : 1
  change h x = x
  by_cases hx : toD p a b x = p
  · have : x = ofD p a b p := hx
    rw [this, hfix]
  · have := congrArg Subtype.val (DFunLike.congr_fun he ⟨toD p a b x, hx⟩)
    exact this

/-- Compact sets missing `p` are compact in `D`. -/
theorem isCompact_toD [T1Space D] {K : Set (Glued p a b)} (hK : IsCompact K)
    (hp : ofD p a b p ∉ K) :
    IsCompact (ofD p a b ⁻¹' K) := by
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  have hcov : K ⊆ ⋃ i, toD p a b ⁻¹' (U i \ {p}) := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hx)
    exact mem_iUnion.2 ⟨i, hi, fun h ↦ hp (by
      have : x = ofD p a b p := h
      exact this ▸ hx)⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover _
    (fun i ↦ isOpen_of ((hUo i).sdiff isClosed_singleton) fun h ↦ h.2 rfl) hcov
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
  exact mem_iUnion₂.2 ⟨i, hi, hxi.1⟩

/-- The glued space is not coherent. -/
theorem not_coherentSpace [T2Space D] [CompactSpace D] (hap : a ≠ p)
    (hia : ¬IsOpen ({a} : Set D)) : ¬CoherentSpace (Glued p a b) := by
  intro hcoh
  have : T1Space (Glued p a b) := t1Space
  have hsat : ∀ S : Set (Glued p a b), IsSaturated S := fun S ↦
    Subset.antisymm (fun y hy ↦ by
      by_contra hyS
      exact (mem_sInter.1 hy {y}ᶜ ⟨isOpen_compl_singleton,
        fun z hz h ↦ hyS (mem_singleton_iff.1 h ▸ hz)⟩) rfl) (subset_saturation S)
  obtain ⟨C, hCa, hCc, hCp⟩ :=
    exists_mem_nhds_isClosed_subset (isOpen_compl_singleton.mem_nhds hap)
  have hCk : IsCompact C := hCc.isCompact
  let K₁ : Set (Glued p a b) := insert (ofD p a b p) (toD p a b ⁻¹' (C \ {a}))
  let K₂ : Set (Glued p a b) := ofD p a b '' C
  have hK₂ : IsCompact K₂ := hCk.image continuous_ofD
  have hK₁ : IsCompact K₁ := by
    classical
    refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hsU (mem_insert _ _))
    obtain ⟨W, hWs, hWo, haW⟩ := mem_nhds_iff.1 (((isOpen_iff.1 (hUo i₀)).2 hi₀).1)
    obtain ⟨t, ht⟩ := (hCk.diff hWo).elim_finite_subcover (fun i ↦ ofD p a b ⁻¹' U i)
      (fun i ↦ (isOpen_iff.1 (hUo i)).1) (fun x hx ↦ by
        have hx' : ofD p a b x ∈ K₁ := Or.inr ⟨hx.1, fun h ↦ hx.2 (by
          have : x = a := h
          exact this ▸ haW)⟩
        exact mem_iUnion.1 (hsU hx') |>.elim fun i hi ↦ mem_iUnion.2 ⟨i, hi⟩)
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with hx | ⟨hxC, hxa⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx ▸ hi₀⟩
    · by_cases hxW : toD p a b x ∈ W
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          (hWs hxW).resolve_left fun h ↦ hxa (mem_singleton_iff.2 h)⟩
      · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hxC, hxW⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
  have hint := hcoh.isCompact_inter K₁ K₂ hK₁ (hsat _) hK₂ (hsat _)
  have hpK : ofD p a b p ∉ K₁ ∩ K₂ := fun h ↦ by
    obtain ⟨y, hyC, hy⟩ := h.2
    exact hCp hyC (by exact hy)
  have hD := isCompact_toD hint hpK
  have heq : ofD p a b ⁻¹' (K₁ ∩ K₂) = C \ {a} := by
    ext x
    refine ⟨fun h ↦ ?_, fun h ↦ ⟨Or.inr h, x, h.1, rfl⟩⟩
    rcases h.1 with h1 | h1
    · have hxp : x = p := h1
      obtain ⟨y, hyC, hy⟩ := h.2
      have hyx : y = x := hy
      exact (hCp hyC (hyx.trans hxp : y = p)).elim
    · exact h1
  rw [heq] at hD
  have hcl : a ∈ closure (C \ {a}) := by
    refine mem_closure_iff_nhds.2 fun N hN ↦ ?_
    obtain ⟨t, hts, hto, hat⟩ := mem_nhds_iff.1 (inter_mem hN hCa)
    have : ¬t ⊆ {a} := fun h ↦ hia (by
      rwa [show t = {a} from Subset.antisymm h (singleton_subset_iff.2 hat)] at hto)
    obtain ⟨y, hyt, hya⟩ := not_subset.1 this
    exact ⟨y, (hts hyt).1, (hts hyt).2, hya⟩
  exact (hD.isClosed.closure_subset hcl).2 rfl

end TopologyByExample.GluedRoot

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.PuncturedTori
section _Consolidated_008

/-!
# A two-manifold with infinitely many homeomorphism orbits

For compact Hausdorff spaces with a basis of neighbourhoods connected
after deleting their centre, recover the number of punctures in a dense
cofinite subspace. Apply this to tori punctured along one meridian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PuncturedTori

section Complements

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open neighbourhoods which stay preconnected on deleting their centre form a basis. -/
def PuncturedBasis (T : Type*) [TopologicalSpace T] : Prop :=
  ∀ x : T, ∀ U : Set T, IsOpen U → x ∈ U →
    ∃ V : Set T, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPreconnected (V \ {x})

private theorem send_complement [CompactSpace X] [T2Space Y] {A : Set X} {B : Set Y}
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) {U : Set X} (hu : IsOpen U) (ha : A ⊆ U) :
    ∃ W : Set Y, IsOpen W ∧ B ⊆ W ∧ ∀ x : (Aᶜ : Set X), (h x).val ∈ W → x.val ∈ U := by
  let K : Set (Aᶜ : Set X) := Subtype.val ⁻¹' Uᶜ
  have hk : IsCompact K := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    unfold K
    rw [image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact compl_subset_compl.mpr ha)]
    exact hu.isClosed_compl.isCompact
  let f : (Aᶜ : Set X) → Y := Subtype.val ∘ h
  have hc := hk.image (continuous_subtypeVal.comp h.continuous)
  refine ⟨(f '' K)ᶜ, hc.isClosed.isOpen_compl, ?_, ?_⟩
  · rintro _ hb ⟨x, _, rfl⟩
    exact (h x).property hb
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

private theorem unique_piece {ι : Type*} {V : ι → Set X} {T : Set X}
    (ho : ∀ i, IsOpen (V i)) (hd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    (ht : IsPreconnected T) (hs : T ⊆ ⋃ i, V i) {i j : ι}
    (hi : (T ∩ V i).Nonempty) (hj : (T ∩ V j).Nonempty) : i = j := by
  by_contra hne
  let W := ⋃ k, ⋃ (_ : i ≠ k), V k
  have hw : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _
  have hu : T ⊆ V i ∪ W := by
    intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hs hx)
    by_cases e : i = k
    · exact Or.inl (e.symm ▸ hk)
    · exact Or.inr (mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨e, hk⟩⟩)
  obtain ⟨x, hx, hx'⟩ := hj
  obtain ⟨z, _, hz, hz'⟩ := ht _ _ (ho i) hw hu hi
    ⟨x, hx, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hne, hx'⟩⟩⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hz'
  obtain ⟨e, hz''⟩ := mem_iUnion.mp hk
  exact disjoint_left.mp (hd e) hz hz''

private theorem card_le [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hd : Dense Aᶜ) (hp : PuncturedBasis Y) (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) :
    A.ncard ≤ B.ncard := by
  obtain ⟨U, hu, hud⟩ := ha.t2_separation
  let V : A → Set X := fun a ↦ U a.val
  have hver (a : A) : IsOpen (V a) := (hu _).2
  have hdis : Pairwise fun a b ↦ Disjoint (V a) (V b) :=
    fun a b hab ↦ hud a.property b.property (fun he ↦ hab (Subtype.ext he))
  obtain ⟨O, ho, hbo, hj⟩ := send_complement h (isOpen_iUnion hver) (by
    intro a ha'
    exact mem_iUnion.mpr ⟨⟨a, ha'⟩, (hu a).1⟩)
  have hbasis (b : B) := hp b.val (O \ (B \ {b.val}))
    (ho.sdiff (hb.sdiff).isClosed) ⟨hbo b.property, fun e ↦ e.2 rfl⟩
  choose W hw hw' hwo hc using hbasis
  let T : B → Set X := fun b ↦
    (Subtype.val ∘ h.symm) '' (Subtype.val ⁻¹' (W b \ {b.val}))
  have ht (b : B) : IsPreconnected (T b) := by
    apply IsPreconnected.image _ _ (continuous_subtypeVal.comp h.symm.continuous).continuousOn
    rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset]
    · exact hc b
    rw [Subtype.range_val]
    exact fun y hy hy' ↦ (hwo b hy.1).2 ⟨hy', hy.2⟩
  have hts (b : B) : T b ⊆ ⋃ a, V a := by
    rintro _ ⟨y, hy, rfl⟩
    apply hj (h.symm y)
    rw [h.apply_symm_apply]
    exact (hwo b hy.1).1
  obtain ⟨P, hp', hap, hk⟩ := send_complement h.symm (isOpen_iUnion hw) (by
    intro b hb'
    exact mem_iUnion.mpr ⟨⟨b, hb'⟩, hw' _⟩)
  have hit (a : A) : ∃ b : B, (T b ∩ V a).Nonempty := by
    obtain ⟨x, ⟨hx, hx'⟩, hx''⟩ := hd.inter_open_nonempty _ (hp'.inter (hver a))
      ⟨a.val, hap a.property, (hu _).1⟩
    let y := h ⟨x, hx''⟩
    have he : (h.symm y).val = x := by simp only [Homeomorph.symm_apply_apply, y]
    obtain ⟨b, hb'⟩ := mem_iUnion.mp (hk y (by rwa [he]))
    refine ⟨b, x, ⟨y, ⟨hb', ?_⟩, he⟩, hx'⟩
    intro hn
    exact y.property ((mem_singleton_iff.mp hn).symm ▸ b.property)
  choose f hf using hit
  have := hb.to_subtype
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq]
  apply Nat.card_le_card_of_injective f
  intro i j e
  exact unique_piece hver hdis (ht (f i)) (hts _) (hf i) (by rw [e]; exact hf j)

/-- A homeomorphism between dense cofinite subspaces preserves the number of missing points. -/
theorem card_eq [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hda : Dense Aᶜ) (hdb : Dense Bᶜ) (hp : PuncturedBasis X) (hq : PuncturedBasis Y)
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) : A.ncard = B.ncard :=
  le_antisymm (card_le ha hb hda hq h) (card_le hb ha hdb hp h.symm)

end Complements

private theorem circle_dense (x : Circle) : Dense ({x}ᶜ : Set Circle) := by
  rw [dense_compl_singleton_iff_not_open]
  intro h
  have h' := (show IsClopen {x} from ⟨isClosed_singleton, h⟩).eq_univ (singleton_nonempty _)
  have he (y : Circle) : y = x := mem_singleton_iff.mp (by rw [h']; exact mem_univ _)
  exact Circle.one_ne_neg_one ((he 1).trans (he (-1)).symm)

/-- Open rectangles of connected arcs give connected punctured neighbourhoods on the torus. -/
theorem torus_basis : PuncturedBasis (Circle × Circle) := by
  rintro ⟨x, y⟩ O ho hxy
  obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
  obtain ⟨U, ⟨hu, hx, hc⟩, hup⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hp
  obtain ⟨V, ⟨hv, hy, hd⟩, hvq⟩ := (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp hq
  refine ⟨U ×ˢ V, hu.prod hv, ⟨hx, hy⟩, (prod_mono hup hvq).trans hpq, ?_⟩
  obtain ⟨a, ha, ha'⟩ := (circle_dense x).inter_open_nonempty _ hu ⟨x, hx⟩
  obtain ⟨b, hb, hb'⟩ := (circle_dense y).inter_open_nonempty _ hv ⟨y, hy⟩
  have col (s : Circle) (hs : s ∈ U) (hsx : s ≠ x) :
      {s} ×ˢ V ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨z, t⟩ ⟨hz, ht⟩
    change z = s at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hsx (congrArg Prod.fst e)⟩
  have row (t : Circle) (ht : t ∈ V) (hty : t ≠ y) :
      U ×ˢ {t} ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨s, z⟩ ⟨hs, hz⟩
    change z = t at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hty (congrArg Prod.snd e)⟩
  apply isPreconnected_of_forall (a, b)
  rintro ⟨s, t⟩ ⟨⟨hs, ht⟩, hst⟩
  by_cases he : s = x
  · have hty : t ≠ y := fun h ↦ hst (Prod.ext he h)
    exact ⟨_, union_subset (col a ha ha') (row t ht hty), Or.inl ⟨rfl, hb⟩, Or.inr ⟨hs, rfl⟩,
      (isPreconnected_singleton.prod hd.2).union (a, t) ⟨rfl, ht⟩ ⟨ha, rfl⟩
        (hc.2.prod isPreconnected_singleton)⟩
  · exact ⟨_, union_subset (row b hb hb') (col s hs he), Or.inl ⟨ha, rfl⟩, Or.inr ⟨rfl, ht⟩,
      (hc.2.prod isPreconnected_singleton).union (s, b) ⟨hs, rfl⟩ ⟨rfl, hb⟩
        (isPreconnected_singleton.prod hd.2)⟩

/-- A fixed sequence of distinct points on one meridian. -/
def mark (k : ℕ) : Circle × Circle :=
  (1, (@Infinite.natEmbedding Circle Circle.infinite) k)

/-- The first n punctures. -/
def holes (n : ℕ) : Set (Circle × Circle) :=
  range (fun i : Fin n ↦ mark i.val)

private theorem holes_finite (n : ℕ) : (holes n).Finite := finite_range _

private theorem holes_card (n : ℕ) : (holes n).ncard = n := by
  have hi : Function.Injective (fun i : Fin n ↦ mark i.val) := fun i j e ↦
    Fin.ext ((@Infinite.natEmbedding Circle Circle.infinite).injective (congrArg Prod.snd e))
  exact (ncard_range_of_injective hi).trans (Nat.card_fin _)

/-- The torus with n punctures. -/
abbrev Torus (n : ℕ) := ↥(holes n)ᶜ

/-- The manifold formed by the countable sum of the punctured tori. -/
abbrev Space := Σ n : ℕ, Torus n

private theorem avoids (n : ℕ) : {1}ᶜ ×ˢ (univ : Set Circle) ⊆ (holes n)ᶜ := by
  rintro _ hx ⟨i, rfl⟩
  exact hx.1 rfl

private theorem dense (n : ℕ) : Dense (holes n)ᶜ :=
  ((circle_dense 1).prod dense_univ).mono (avoids n)

/-- The once-punctured circle times a circle is a dense connected subset of every summand. -/
theorem connected (n : ℕ) : ConnectedSpace (Torus n) := by
  apply isConnected_iff_connectedSpace.mp
  have hs := (_root_.Circle.isPathConnected_compl_singleton 1).isConnected.prod
    (isConnected_univ (α := Circle))
  apply hs.subset_closure (avoids n)
  exact fun _ _ ↦ ((circle_dense 1).prod dense_univ) _

/-- The compactification by finitely many punctures distinguishes the summands. -/
theorem distinguish {m n : ℕ} (h : Torus m ≃ₜ Torus n) : m = n := by
  have he := card_eq (holes_finite m) (holes_finite n) (dense m) (dense n) torus_basis torus_basis h
  rwa [holes_card, holes_card] at he

/-- The sum is a Hausdorff second-countable two-manifold. -/
theorem manifold : LocalModels.Manifold false Space := by
  refine ⟨⟨2, ?_⟩, inferInstance, inferInstance⟩
  rintro ⟨n, z⟩
  have h := ((LocalModels.circle.out z.val.1).prod (LocalModels.circle.out z.val.2)).change
    _root_.Homeomorph.finTwoArrow.symm
  have ha : LocalModels.At z (Fin 2 → ℝ) :=
    LocalModels.At.pull (holes_finite n).isClosed.isOpen_compl.isOpenEmbedding_subtypeVal h
  exact ha.push IsOpenEmbedding.sigmaMk

private def point (n : ℕ) : Space :=
  ⟨n, (connected n).toNonempty.some⟩

/-- Distinct indices give distinct points. -/
theorem nontrivial : Nontrivial Space :=
  ⟨point 0, point 1, fun e ↦ Nat.zero_ne_one (congrArg Sigma.fst e)⟩

private def component (n : ℕ) : Set Space := range (Sigma.mk n)

private theorem maps_component (h : Space ≃ₜ Space) (x : Space) :
    h '' component x.1 ⊆ component (h x).1 := by
  have := connected x.1
  have hc : IsPreconnected (component x.1) := isPreconnected_range continuous_sigmaMk
  have hm : h x ∈ h '' component x.1 := ⟨x, ⟨x.2, rfl⟩, rfl⟩
  exact ((hc.image h h.continuous.continuousOn).subset_connectedComponent hm).trans
    (isClopen_range_sigmaMk.connectedComponent_subset ⟨(h x).2, rfl⟩)

/-- Every homeomorphism preserves each summand. -/
theorem preserves (h : Space ≃ₜ Space) (x : Space) : x.1 = (h x).1 := by
  have he : h '' component x.1 = component (h x).1 := by
    refine Subset.antisymm (maps_component h x) ?_
    have hs := maps_component h.symm (h x)
    rw [h.symm_apply_apply] at hs
    exact fun y hy ↦ ⟨h.symm y, hs ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  have e (n : ℕ) : Torus n ≃ₜ component n := IsEmbedding.sigmaMk.toHomeomorph
  exact distinguish (((e x.1).trans (h.image _)).trans
    ((_root_.Homeomorph.setCongr he).trans (e (h x).1).symm))

/-- A finite set meets only finitely many of the invariant summands. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image Sigma.fst).bddAbove
  obtain ⟨s, hs', u, hu⟩ := he (point (n+1))
  have hm : s.1 ≤ n := hn ⟨s, hs', rfl⟩
  rw [preserves u s, hu] at hm
  exact Nat.not_succ_le_self n hm

end TopologyByExample.PuncturedTori

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.StationaryLimits
section _Consolidated_009

/-!
# Stationary second limits on the countable ordinals

Give every ordinal a stationary set of limit ordinals whose approaching
sequences converge to it as well. Compact Hausdorff subspaces detect
closedness, the only proper retracts are singletons, and final segments
witness failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.StationaryLimits

open OrdinalCombinatorics

/-- Indices are the countable ordinals. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- A labelling of the countable ordinals with stationary fibres. -/
theorem exists_labels : ∃ f : Stage → Stage, ∀ x, IsStationary {a | f a = x} := by
  classical
  have hex (a : Stage) : ∃ n, IsStationary (ulamCell univ a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club IsStationary.univ (isClub_Ioi a)
  choose row hrow using hex
  obtain ⟨n, hn⟩ := Cardinal.infinite_pigeonhole row
    (by rw [RudinDowker.cardinal_index]; exact Cardinal.aleph0_le_aleph _)
    (by simp)
  let e := (Cardinal.eq.mp hn.symm).some
  let T (x : Stage) := ulamCell univ (e x).val n
  have hT (x : Stage) : IsStationary (T x) := by
    have h : row (e x).val = n := (e x).property
    simpa only [h] using hrow (e x).val
  let f (a : Stage) := if h : ∃ x, a ∈ T x then h.choose else ⊥
  refine ⟨f, fun x ↦ (hT x).mono fun a ha ↦ ?_⟩
  change f a = x
  dsimp only [f]
  split_ifs with h
  · apply e.injective
    apply Subtype.ext
    by_contra he
    exact disjoint_left.mp (ulamCell_disjoint univ n he) h.choose_spec ha
  exact (h ⟨x,ha⟩).elim

/-- Fix stationary labels. -/
def label : Stage → Stage := exists_labels.choose

/-- Countable ordinals with two prescribed limits per ladder. -/
def Space := Stage

/-- The point corresponding to an ordinal. -/
def point : Stage ≃ Space := Equiv.refl Stage

instance : Nontrivial Space := point.symm.surjective.nontrivial

instance : TopologicalSpace Space where
  IsOpen U := ∀ (a : LimitStage) (L : Ladder a.val) (x : Stage),
    (x = a.val ∨ x = label a.val) → point x ∈ U →
      ∀ᶠ n in atTop, point (L.point n) ∈ U
  isOpen_univ _ _ _ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ h g a L x hx hy := (h a L x hx hy.1).and (g a L x hx hy.2)
  isOpen_sUnion _ h a L x hx hy := by
    obtain ⟨U,hU,hxU⟩ := hy
    exact (h U hU a L x hx hxU).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem conv {a : LimitStage} (L : Ladder a.val) {x : Stage}
    (hx : x = a.val ∨ x = label a.val) :
    Tendsto (point ∘ L.point) atTop (𝓝 (point x)) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho a L x hx hu

private theorem avoid {a : Stage} (L : Ladder a) (x : Stage) :
    ∀ᶠ n in atTop, L.point n ≠ x := by
  by_cases h : x < a
  · obtain ⟨k,hk⟩ := L.cofinal x h
    exact (eventually_ge_atTop k).mono fun _ h ↦ (hk.trans_le (L.strictMono.monotone h)).ne'
  exact Eventually.of_forall fun i hi ↦ h (hi ▸ L.below i)

instance : T1Space Space := by
  constructor
  intro x
  obtain ⟨x,rfl⟩ := point.surjective x
  apply isOpen_compl_iff.mp
  intro a L _ _ _
  exact (avoid L x).mono fun _ h ↦ fun he ↦ h (point.injective he)

private theorem miss {a b : Stage} (L : Ladder a) (M : Ladder b) (h : a ≠ b) :
    ∀ᶠ n in atTop, M.point n ∉ range L.point := by
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨k,hk⟩ := M.cofinal a h
    filter_upwards [eventually_ge_atTop k] with n hn
    rintro ⟨m,hm⟩
    exact (hk.trans_le (M.strictMono.monotone hn)).not_ge (hm ▸ (L.below m).le)
  obtain ⟨k,hk⟩ := L.cofinal b h
  have hi (i : ℕ) : ∀ᶠ n in atTop, ∀ m < i, M.point n ≠ L.point m := by
    induction i with
    | zero => exact Eventually.of_forall fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
    | succ i ih =>
      filter_upwards [ih, avoid M (L.point i)] with n hn hv
      intro m hm
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with h|rfl
      · exact hn m h
      exact hv
  filter_upwards [hi k] with n hn
  rintro ⟨m,hm⟩
  exact hn m (L.strictMono.lt_iff_lt.mp ((hm ▸ M.below n).trans hk)) hm.symm

private theorem hull {a : Stage} (L : Ladder a) (A : Set Stage) (hA : A ⊆ range L.point) :
    IsClosed (point '' (insert a (insert (label a) A))) := by
  apply isOpen_compl_iff.mp
  intro b M x hx hv
  have h : a ≠ b.val := by
    intro he
    apply hv
    refine mem_image_of_mem _ ?_
    rw [he]
    exact hx.imp_right fun h ↦ Or.inl h
  filter_upwards [avoid M a, avoid M (label a), miss L M h] with n hn hn' hs
  intro he
  rcases point.injective.mem_set_image.mp he with h|h|h
  · exact hn h
  · exact hn' h
  exact hs (hA h)

private theorem test {a : LimitStage} (L : Ladder a.val) (x : Stage)
    (hx : x = a.val ∨ x = label a.val) :
    ∃ K : Set Space, IsCompact K ∧ T2Space K ∧ point x ∈ K ∧
      ∀ᶠ n in atTop, point (L.point n) ∈ K := by
  classical
  let S := range L.point \ {a.val, label a.val}
  let K := insert (point x) (point '' S)
  have ht : Tendsto (point ∘ L.point) atTop (𝓝 (point x)) := conv L hx
  have ho (z : K) (hz : z.val ≠ point x) : IsOpen ({z} : Set K) := by
    let H := point '' insert a.val (insert (label a.val) (S \ {point.symm z.val}))
    have hc : IsClosed H := hull L _ (sdiff_subset.trans sdiff_subset)
    have eq : ({z} : Set K) = (Subtype.val ⁻¹' Hᶜ) := by
      ext y
      change y = z ↔ y.val ∉ H
      constructor
      · rintro rfl
        obtain ⟨s,hs,he⟩ := (mem_insert_iff.mp y.property).resolve_left hz
        intro hy
        rw [← he] at hy
        rcases point.injective.mem_set_image.mp hy with h|h|h
        · exact hs.2 (Or.inl h)
        · exact hs.2 (Or.inr h)
        exact h.2 (by simp only [← he, Equiv.symm_apply_apply, mem_singleton_iff])
      intro hy
      by_contra h
      apply hy
      rcases y.property with hy | ⟨s,hs,he⟩
      · rw [hy]
        exact mem_image_of_mem _ (hx.imp_right fun h ↦ Or.inl h)
      exact ⟨s,Or.inr (Or.inr ⟨hs,fun h' ↦ h (Subtype.ext
        (he.symm.trans (point.eq_symm_apply.mp h')))⟩),he⟩
    rw [eq]
    exact hc.isOpen_compl.preimage continuous_subtypeVal
  have h2 : T2Space K := by
    constructor
    intro y z h
    by_cases he : y.val = point x
    · have hz : z.val ≠ point x := fun e ↦ h (Subtype.ext (he.trans e.symm))
      exact ⟨{z}ᶜ, {z}, isClosed_singleton.isOpen_compl, ho z hz, h, rfl, disjoint_compl_left⟩
    exact ⟨{y}, {y}ᶜ, ho y he, isClosed_singleton.isOpen_compl, rfl, h.symm,
      disjoint_compl_right⟩
  have hk : IsCompact K := by
    have hsub : K ⊆ insert (point x) (range (point ∘ L.point)) := by
      rintro _ (h|⟨s,⟨⟨n,rfl⟩,_⟩,rfl⟩)
      · exact Or.inl h
      exact Or.inr (mem_range_self n)
    have hg : ∀ᶠ n in atTop, point (L.point n) ∈ K := by
      filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
      exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)
    let f (n : ℕ) := if point (L.point n) ∈ K then point (L.point n) else point x
    have hf : Tendsto f atTop (𝓝 (point x)) :=
      ht.congr' (hg.mono fun _ hn ↦ (ite_eq_left hn).symm)
    have he : K = insert (point x) (range f) := by
      ext z
      constructor
      · intro hz
        rcases hsub hz with h|⟨n,rfl⟩
        · exact Or.inl h
        exact Or.inr ⟨n,ite_eq_left hz⟩
      rintro (rfl|⟨n,rfl⟩)
      · exact mem_insert _ _
      dsimp only [f]
      split
      · assumption
      exact mem_insert _ _
    exact he.symm ▸ hf.isCompact_insert_range
  refine ⟨K,hk,h2,mem_insert _ _,?_⟩
  filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
  exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)

/-- The two prescribed limits are both witnessed by compact Hausdorff subspaces. -/
theorem three : CompactTests.KThree Space := by
  constructor
  intro A hA
  apply isOpen_compl_iff.mp
  intro a L x hx hu
  obtain ⟨K,hk,h2,hxk,ht⟩ := test L x hx
  have ho := (hA K hk h2).isOpen_compl
  obtain ⟨U,hU,he⟩ := isOpen_induced_iff.mp ho
  have hxU : point x ∈ U := by
    change (⟨point x,hxk⟩ : K) ∈ Subtype.val ⁻¹' U
    rw [he]
    exact hu
  filter_upwards [ht, hU a L x hx hxU] with n hn hv
  have hh : (⟨point (L.point n),hn⟩ : K) ∈ Subtype.val ⁻¹' U := hv
  rw [he] at hh
  exact hh

/-- Any uncountable set contains ladders with prescribed label
above any given bound. -/
theorem ladder {A : Set Space} (hA : ¬ A.Countable) (x b : Stage) :
    ∃ (a : LimitStage) (L : Ladder a.val),
      b < a.val ∧ label a.val = x ∧ range (point ∘ L.point) ⊆ A := by
  have hu : ¬ (point ⁻¹' A).Countable := fun h ↦ hA (by
    simpa [image_preimage_eq_of_subset (show A ⊆ range point by simp)] using h.image point)
  have hex (c : Stage) : ∃ d ∈ point ⁻¹' A, c < d := by
    obtain ⟨c',h⟩ := exists_gt c
    obtain ⟨d,hd,he⟩ := isCofinal_of_uncountable hu c'
    exact ⟨d,hd,h.trans_le he⟩
  choose f hf using hex
  have hc : IsClub {a : Stage | ∀ c < a, f c < a} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun c ↦ isClub_Ioi (f c)
  obtain ⟨a, he, ha, hlt, hb⟩ := exists_labels.choose_spec x
    (hc.inter omegaOne_cof_ne_aleph0 (isClub_limitStages.inter_Ioi b))
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hlt⟩
    (A := Iio a ∩ point ⁻¹' A) inter_subset_left
    (fun c h ↦ ⟨f c,⟨ha c h,(hf c).1⟩,(hf c).2⟩)
  refine ⟨⟨a,hlt⟩,L,hb,he,?_⟩
  rintro _ ⟨n,rfl⟩
  exact (hL (mem_range_self n)).2

/-- Every proper closed subset is countable. -/
theorem closed_countable {A : Set Space} (hA : IsClosed A) (he : A ≠ univ) :
    A.Countable := by
  by_contra h
  apply he
  apply Set.eq_univ_of_forall
  intro z
  obtain ⟨x,rfl⟩ := point.surjective z
  obtain ⟨a,L,_,hl,hL⟩ := ladder h x x
  exact hA.mem_of_tendsto (conv (a := a) L (Or.inr hl.symm))
    (Eventually.of_forall fun i ↦ hL (mem_range_self i))

private theorem below {a b : Stage} (h : b < a) {U : Set Space}
    (ho : IsOpen U) (ha : point a ∈ U) :
    ∃ c < a, ∀ d, c < d → d ≤ a → point d ∈ U := by
  by_contra! hn
  have he (c : Stage) (hc : c < a) : ∃ d ∈ Iio a ∩ point ⁻¹' Uᶜ, c < d := by
    obtain ⟨d,hd,hda,hdU⟩ := hn c hc
    exact ⟨d,⟨hda.lt_of_ne (fun eq ↦ hdU (eq ▸ ha)),hdU⟩,hd⟩
  have hl : IsSuccLimit a := by
    refine ⟨fun hm ↦ h.not_ge (hm h.le), ?_⟩
    apply isSuccPrelimit_iff_forall_lt_nonempty_Ioo.mpr
    intro c hc
    obtain ⟨d,hd,hcd⟩ := he c hc
    exact ⟨d,hcd,hd.1⟩
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hl⟩ inter_subset_left he
  obtain ⟨n,hn⟩ := (ho ⟨a,hl⟩ L _ (Or.inl rfl) ha).exists
  exact (hL (mem_range_self n)).2 hn

private theorem interval (b a : Stage) : IsCompact (point '' Icc b a) := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases lt_trichotomy a b with h|rfl|h
    · rw [Icc_eq_empty_of_lt h, image_empty]
      exact isCompact_empty
    · simp only [Icc_self, image_singleton, finite_singleton, Finite.isCompact]
    apply isCompact_iff_finite_subcover.mpr
    intro ι U ho hu
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (right_mem_Icc.mpr h.le)))
    obtain ⟨c,hc,he⟩ := below h (ho i) hi
    obtain ⟨t,ht⟩ := (ih c hc).elim_finite_subcover U ho
      ((image_mono (Icc_subset_Icc_right hc.le)).trans hu)
    refine ⟨insert i t,?_⟩
    rintro _ ⟨d,hd,rfl⟩
    by_cases hh : c < d
    · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,he d hh hd.2⟩
    obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd.1,le_of_not_gt hh⟩))
    exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The upper segment starting at a given countable ordinal. -/
def tail (b : Stage) := point '' Ici b

/-- Each final segment is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (self_mem_Ici (a := b))))
  have hc := closed_countable (ho i).isClosed_compl (fun he ↦
    (show point b ∈ (U i)ᶜ by rw [he]; exact mem_univ _) hi)
  obtain ⟨a,ha⟩ := exists_bound_of_countable (hc.preimage point.injective)
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho
    ((image_mono Icc_subset_Ici_self).trans hu)
  refine ⟨insert i t,?_⟩
  rintro _ ⟨d,hd,rfl⟩
  by_cases hh : point d ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,hh⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd,(ha hh).le⟩))
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa only [tail, Ici_bot, image_univ, EquivLike.range_eq_univ] using compact_tail ⊥

/-- The final segments are compact saturated sets with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),image_mono (Ici_subset_Ici.mpr (le_max_left _ _)),
      image_mono (Ici_subset_Ici.mpr (le_max_right _ _))⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨a,rfl⟩ := point.surjective x
    obtain ⟨b,hb⟩ := exists_gt a
    exact (hb.not_ge (point.injective.mem_set_image.mp
      (mem_sInter.mp hx _ (mem_range_self b)))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (mem_image_of_mem _ (self_mem_Ici (a := b)))

/-- A retraction has singleton image or is the identity. -/
theorem retractions (f : Space → Space) (hf : Continuous f)
    (hi : ∀ z, f (f z) = f z) : (∃ z, ∀ x, f x = z) ∨ f = id := by
  by_cases hc : (range f).Countable
  · left
    by_contra! h
    have hk (z : Space) : (f ⁻¹' {z}).Countable := by
      apply closed_countable (isClosed_singleton.preimage hf)
      obtain ⟨x,hx⟩ := h z
      exact fun he ↦ hx (show x ∈ f ⁻¹' {z} by rw [he]; trivial)
    have hu : (univ : Set Space).Countable := by
      apply (hc.biUnion (fun z _ ↦ hk z)).mono
      exact fun x _ ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl⟩
    exact uncountable_of_isStationary IsStationary.univ (by
      simpa only [preimage_univ] using hu.preimage point.injective)
  right
  funext z
  obtain ⟨x,rfl⟩ := point.surjective z
  have hc' : ¬ (range f \ {f (point x)}).Countable := by
    intro h
    exact hc ((h.insert _).mono (fun y hy ↦ (em (y = f (point x))).imp_right fun he ↦
      ⟨hy,he⟩))
  obtain ⟨a,L,ha,he,hL⟩ := ladder hc' x (point.symm (f (point x)))
  have ht := (hf.tendsto _).comp (conv (a := a) L (Or.inr he.symm))
  have hm : f (point x) ∈ point '' insert a.val (insert (label a.val) (range L.point)) := by
    apply (hull L _ Subset.rfl).mem_of_tendsto ht
    refine Eventually.of_forall fun i ↦ ?_
    obtain ⟨y,hy⟩ := (hL (mem_range_self i)).1
    change f ((point ∘ L.point) i) ∈ _
    rw [← hy, hi, hy]
    exact mem_image_of_mem _ (Or.inr (Or.inr (mem_range_self i)))
  obtain ⟨y,hy,h⟩ := hm
  rcases hy with rfl | rfl | ⟨i,rfl⟩
  · exact (ha.ne (point.eq_symm_apply.mpr h).symm).elim
  · exact h.symm.trans (congrArg point he)
  exact ((hL (mem_range_self i)).2 h).elim

/-- All retracts are closed. -/
theorem closed_retracts : ClosedRetracts Space := by
  constructor
  intro A f hf ha h
  rcases retractions f hf (fun x ↦ h (ha x)) with ⟨z,hz⟩ | rfl
  · have he : A = {z} := by
      ext x
      exact ⟨fun hx ↦ (h hx).symm.trans (hz x), fun hx ↦ by
        have : x = z := hx
        exact (hz x).trans this.symm ▸ ha x⟩
    rw [he]
    exact isClosed_singleton
  rw [Set.eq_univ_of_forall ha]
  exact isClosed_univ

end TopologyByExample.StationaryLimits

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.SumOfFiniteIndiscreteSpaces
section _Consolidated_010

/-!
# Disjoint sum of indiscrete spaces of all finite sizes

The disjoint union `Σ n : ℕ, Fin (n + 1)` where the `n`-th summand carries the indiscrete
topology of size `n + 1`. Every homeomorphism preserves closures of singletons and hence their
cardinalities, so the homeomorphism orbits are precisely the individual summands. Thus the space
has open orbits, infinitely many orbits, and is not `T₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatW2SumFiniteIndiscrete

/-- A point in the disjoint sum of indiscrete spaces of sizes `1, 2, 3, ...`. -/
@[ext]
structure Space where
  /-- Index `n` of the `(n + 1)`-point indiscrete summand. -/
  size : ℕ
  /-- Coordinate within the `(size + 1)`-point summand. -/
  pt : Fin (size + 1)
deriving DecidableEq

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨0, 0⟩, ⟨1, 0⟩, fun h ↦ by cases h⟩⟩

instance : TopologicalSpace Space :=
  TopologicalSpace.induced Space.size (⊥ : TopologicalSpace ℕ)

/-- A set is open iff it is a union of summands. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x y : Space, x.size = y.size → x ∈ U → y ∈ U := by
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨S, -, rfl⟩ x y hxy hx
    simpa only [mem_preimage, hxy] using hx
  · intro h
    refine ⟨Space.size '' U, isOpen_discrete _, ?_⟩
    ext y
    simp only [mem_preimage, mem_image]
    exact ⟨fun ⟨x, hx, hxy⟩ ↦ h x y hxy hx, fun hy ↦ ⟨y, hy, rfl⟩⟩

/-- Every summand `{y | y.size = n}` is open. -/
theorem isOpen_fibre (n : ℕ) : IsOpen {y : Space | y.size = n} := by
  rw [isOpen_iff]
  intro x y hxy hx
  exact hxy.symm.trans hx

/-- Every summand `{y | y.size = n}` is closed. -/
theorem isClosed_fibre (n : ℕ) : IsClosed {y : Space | y.size = n} := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro x y hxy hx hy
  exact hx (hxy.trans hy)

/-- The closure of a singleton `{x}` is its entire summand. -/
theorem closure_singleton (x : Space) :
    closure ({x} : Set Space) = {y : Space | y.size = x.size} := by
  apply subset_antisymm
  · exact closure_minimal (by simp) (isClosed_fibre x.size)
  · intro y hy
    rw [mem_closure_iff]
    intro U hU hyU
    exact ⟨x, isOpen_iff.mp hU y x hy hyU, rfl⟩

/-- The `n`-th summand is in bijection with `Fin (n + 1)`. -/
def fibreEquiv (n : ℕ) : ({y : Space | y.size = n} : Set Space) ≃ Fin (n + 1) where
  toFun y := y.property ▸ y.val.pt
  invFun i := ⟨⟨n, i⟩, rfl⟩
  left_inv y := by
    rcases y with ⟨⟨m, j⟩, rfl⟩
    rfl
  right_inv i := rfl

/-- Every autohomeomorphism preserves the summand index. -/
theorem homeomorph_size_eq (h : Space ≃ₜ Space) (x : Space) : (h x).size = x.size := by
  have himg : h '' closure ({x} : Set Space) = closure ({h x} : Set Space) := by
    rw [h.image_closure, image_singleton]
  rw [closure_singleton, closure_singleton] at himg
  let heq : ({y : Space | y.size = x.size} : Set Space) ≃
      ({y : Space | y.size = (h x).size} : Set Space) :=
    { toFun := fun y ↦ ⟨h y.val, himg ▸ mem_image_of_mem h y.property⟩
      invFun := fun y ↦ ⟨h.symm y.val, by
        have hy : y.val ∈ h '' {z : Space | z.size = x.size} := himg.symm ▸ y.property
        rcases hy with ⟨z, hz, hzy⟩
        rw [← hzy, h.symm_apply_apply]
        exact hz⟩
      left_inv := fun y ↦ Subtype.ext (h.symm_apply_apply y.val)
      right_inv := fun y ↦ Subtype.ext (h.apply_symm_apply y.val) }
  have hfin : Fin (x.size + 1) ≃ Fin ((h x).size + 1) :=
    (fibreEquiv x.size).symm.trans (heq.trans (fibreEquiv (h x).size))
  have hcard := Fintype.card_congr hfin
  simp only [Fintype.card_fin] at hcard
  omega

/-- Any two points in the same summand are related by an autohomeomorphism. -/
theorem exists_homeomorph_of_size_eq {x y : Space} (hxy : x.size = y.size) :
    ∃ h : Space ≃ₜ Space, h x = y := by
  let σ : Equiv.Perm (Fin (x.size + 1)) := Equiv.swap x.pt (hxy ▸ y.pt)
  let f : Space → Space := fun z ↦
    if hz : z.size = x.size then ⟨x.size, σ (hz ▸ z.pt)⟩ else z
  have hf_size : ∀ z, (f z).size = z.size := by
    intro z
    dsimp only [f]
    split_ifs with hz
    · exact hz.symm
    · rfl
  have hf_invol : Function.Involutive f := by
    intro z
    by_cases hz : z.size = x.size
    · rcases z with ⟨m, j⟩
      dsimp only at hz
      subst hz
      simp only [↓reduceDIte, Equiv.swap_apply_self, f, σ]
    · simp only [hz, ↓reduceDIte, f]
  let e : Space ≃ Space := ⟨f, f, hf_invol, hf_invol⟩
  have hcont : Continuous f := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff] at hU ⊢
    intro a b hab ha
    exact hU (f a) (f b) ((hf_size a).trans (hab.trans (hf_size b).symm)) ha
  refine ⟨⟨e, hcont, hcont⟩, ?_⟩
  change f x = y
  dsimp only [dite_eq_ite, f]
  simp only [σ, Equiv.swap_apply_left]
  cases y
  cases hxy
  rfl

/-- Every homeomorphism orbit is a single summand and hence open. -/
instance openOrbitsSpace : OpenOrbitsSpace Space := by
  constructor
  intro x
  have horb : {y : Space | ∃ h : Space ≃ₜ Space, h x = y} = {y : Space | y.size = x.size} := by
    ext y
    constructor
    · rintro ⟨h, rfl⟩
      exact homeomorph_size_eq h x
    · intro hy
      exact exists_homeomorph_of_size_eq hy.symm
  rw [horb]
  exact isOpen_fibre x.size

/-- The space has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Space := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hS, hcov⟩
  have huniv : Space.size '' S = Set.univ := by
    ext n
    simp only [mem_image, mem_univ, iff_true]
    obtain ⟨s, hs, h, hh⟩ := hcov ⟨n, 0⟩
    refine ⟨s, hs, ?_⟩
    have := homeomorph_size_eq h s
    rw [hh] at this
    exact this.symm
  exact Set.infinite_univ (huniv ▸ hS.image Space.size)

/-- The space is not `T₁`, since the two-point summand is indiscrete. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  let a : Space := ⟨1, ⟨0, by omega⟩⟩
  let b : Space := ⟨1, ⟨1, by omega⟩⟩
  have hmem : b ∈ closure ({a} : Set Space) := by
    rw [closure_singleton]
    rfl
  rw [IsClosed.closure_eq isClosed_singleton] at hmem
  have : (1 : ℕ) = 0 := congrArg (fun z : Space ↦ z.pt.val) hmem
  omega

end TopologyByExample.SatW2SumFiniteIndiscrete

end
end _Consolidated_010
